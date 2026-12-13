<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use App\Helpers\DatabaseManager;
use App\Services\NotificationService;

class CheckAndNotifyUnread extends Command
{
    /**
     * The name and signature of the console command.
     */
    protected $signature = 'notifications:check-unread {--school= : Optional specific school_code to check}';

    /**
     * The console command description.
     */
    protected $description = 'Check for new unread attendance/messages and send push notifications automatically';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('Checking for new unread records...');

        $schoolFilter = $this->option('school');

        // Build list of school codes to check without querying users_main.push_devices
        $schoolCodes = collect();

        if ($schoolFilter) {
            $schoolCodes = collect([$schoolFilter]);
        } else {
            // Discover active school codes from users_main.users (distinct school_code)
            try {
                $schoolCodes = DB::connection('users_main')
                    ->table('users')
                    ->whereNotNull('school_code')
                    ->where('school_code', '!=', '')
                    ->distinct()
                    ->pluck('school_code');
            } catch (\Exception $e) {
                Log::warning('CheckAndNotifyUnread: Could not fetch school codes from users_main.users: ' . $e->getMessage());
            }

            // Fallback to idrs_school.school_id if needed
            if ($schoolCodes->isEmpty()) {
                $schoolCodes = DB::connection('idrs_school')
                    ->table('school_id')
                    ->whereNotNull('school_code')
                    ->where('school_code', '!=', '')
                    ->distinct()
                    ->pluck('school_code');
            }
        }

        if ($schoolCodes->isEmpty()) {
            $this->info('No schools found to check. Skipping.');
            return;
        }

        $totalNotificationsSent = 0;

        foreach ($schoolCodes as $schoolCode) {
            if (!$schoolCode) {
                continue;
            }

            // Try to fetch friendly school name from idrs_school (non-fatal if unreachable)
            $schoolName = 'New Message';
            try {
                $normalizedCode = preg_replace('/_sd$/i', '', $schoolCode);
                $schoolRecord = DB::connection('idrs_school')
                    ->table('school_id')
                    ->whereIn('school_code', array_unique([$schoolCode, $normalizedCode, strtoupper($schoolCode), strtoupper($normalizedCode)]))
                    ->first();
                if ($schoolRecord && !empty($schoolRecord->school_name)) {
                    $schoolName = $schoolRecord->school_name;
                }
            } catch (\Exception $e) {
                Log::warning("CheckAndNotifyUnread: Could not fetch school_name for {$schoolCode} from idrs_school: " . $e->getMessage());
            }

            $databaseName = DatabaseManager::generateDatabaseName($schoolCode);

            try {
                // Connect to this school's database
                $schoolDb = DatabaseManager::connect($databaseName);

                // Fetch all users with active push devices from this school's push_devices table
                $usersWithDevices = $schoolDb->table('push_devices')
                    ->where('is_active', true)
                    ->select('user_id', 'school_code')
                    ->distinct()
                    ->get();

                if ($usersWithDevices->isEmpty()) {
                    continue;
                }

                foreach ($usersWithDevices as $userDevice) {
                    $userId = $userDevice->user_id;

                    // --- Check for new unread ATTENDANCE records ---
                    // Excluded as per requirement: only send notifications for messages, not attendance.
                    // $totalNotificationsSent += $this->checkAttendance($schoolDb, $userId, $schoolCode);

                    // --- Check for new unread MESSAGES ---
                    $totalNotificationsSent += $this->checkMessages($schoolDb, $userId, $schoolCode, $schoolName);
                }
            } catch (\Exception $e) {
                Log::error("CheckAndNotifyUnread: Error processing school {$schoolCode} ({$databaseName}): " . $e->getMessage());
                $this->error("Error processing school {$schoolCode} ({$databaseName}): " . $e->getMessage());
            } finally {
                DatabaseManager::disconnect($databaseName);
            }
        }

        $this->info("Done. Sent {$totalNotificationsSent} notification(s).");
    }

    /**
     * Check for new unread attendance records and send notifications
     */
    private function checkAttendance($schoolDb, string $userId, string $schoolCode): int
    {
        $sent = 0;

        try {
            // Find unread attendance records for this user
            $unreadRecords = $schoolDb->table('attendance_records')
                ->where('user_id', $userId)
                ->where('school_code', $schoolCode)
                ->where('status', 'unread')
                ->select('id', 'full_name', 'time_in', 'time_out', 'date', 'created_at')
                ->get();

            foreach ($unreadRecords as $record) {
                // Check if we already notified about this record in the school's notification_logs
                $alreadyNotified = $schoolDb->table('notification_logs')
                    ->where('user_id', $userId)
                    ->where('school_code', $schoolCode)
                    ->where('record_type', 'attendance')
                    ->where('record_id', $record->id)
                    ->exists();

                if ($alreadyNotified) {
                    continue;
                }

                // Build notification message
                $studentName = $record->full_name ?? 'Your student';
                $timeIn = $record->time_in ?? '';
                $timeOut = $record->time_out ?? '';
                $date = $record->date ?? date('Y-m-d');

                $title = '📋 New Attendance Record';
                $message = "{$studentName} - {$date}";
                if ($timeIn) {
                    $message .= " | In: {$timeIn}";
                }
                if ($timeOut) {
                    $message .= " | Out: {$timeOut}";
                }

                // Send push notification using this school's DB connection
                $success = NotificationService::sendToUser(
                    $userId,
                    $title,
                    $message,
                    [
                        'type' => 'attendance',
                        'record_id' => $record->id,
                        'school_code' => $schoolCode,
                    ],
                    $schoolCode,
                    $schoolDb
                );

                // Log it in this school's notification_logs so we don't send again
                $schoolDb->table('notification_logs')->insert([
                    'user_id' => $userId,
                    'school_code' => $schoolCode,
                    'record_type' => 'attendance',
                    'record_id' => $record->id,
                    'sent_successfully' => $success,
                    'notified_at' => now(),
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);

                if ($success) {
                    $sent++;
                }
            }
        } catch (\Exception $e) {
            Log::error("CheckAndNotifyUnread: Attendance error for user {$userId}: " . $e->getMessage());
        }

        return $sent;
    }

    /**
     * Check for new unread messages and send notifications
     */
    private function checkMessages($schoolDb, string $userId, string $schoolCode, string $schoolName = 'New Message'): int
    {
        $sent = 0;

        try {
            // Find unread messages for this user
            $unreadRecords = $schoolDb->table('messages')
                ->where('user_id', $userId)
                ->where('school_code', $schoolCode)
                ->where('status', 'unread')
                ->select('id', 'subject', 'message', 'date', 'created_at')
                ->get();

            foreach ($unreadRecords as $record) {
                // Check if we already notified about this record in the school's notification_logs
                $alreadyNotified = $schoolDb->table('notification_logs')
                    ->where('user_id', $userId)
                    ->where('school_code', $schoolCode)
                    ->where('record_type', 'message')
                    ->where('record_id', $record->id)
                    ->exists();

                if ($alreadyNotified) {
                    continue;
                }

                // Build notification message
                $subject = $record->subject ?? 'New Message';
                $preview = $record->message ? substr($record->message, 0, 80) : '';

                $title = '💬 ' . $schoolName;
                $message = $subject;
                if ($preview) {
                    $message .= ": {$preview}";
                    if (strlen($record->message) > 80) {
                        $message .= '...';
                    }
                }

                // Send push notification using this school's DB connection
                $success = NotificationService::sendToUser(
                    $userId,
                    $title,
                    $message,
                    [
                        'type' => 'message',
                        'record_id' => $record->id,
                        'school_code' => $schoolCode,
                    ],
                    $schoolCode,
                    $schoolDb
                );

                // Log it in this school's notification_logs so we don't send again
                $schoolDb->table('notification_logs')->insert([
                    'user_id' => $userId,
                    'school_code' => $schoolCode,
                    'record_type' => 'message',
                    'record_id' => $record->id,
                    'sent_successfully' => $success,
                    'notified_at' => now(),
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);

                if ($success) {
                    $sent++;
                }
            }
        } catch (\Exception $e) {
            Log::error("CheckAndNotifyUnread: Messages error for user {$userId}: " . $e->getMessage());
        }

        return $sent;
    }
}
