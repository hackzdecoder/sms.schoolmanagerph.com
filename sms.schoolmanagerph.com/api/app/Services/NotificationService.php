<?php

namespace App\Services;

use App\Helpers\DatabaseManager;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class NotificationService
{
    /**
     * Send a push notification via OneSignal to a specific user (targeting subscription IDs directly)
     * using the user's per-school database push_devices table.
     *
     * @param string $userId The user's ID
     * @param string $title Notification title
     * @param string $message Notification body
     * @param array $data Additional data payload
     * @param string|null $schoolCode School code for database routing
     * @param mixed $schoolDb Optional already-open school database connection
     * @return bool
     */
    public static function sendToUser(
        string $userId,
        string $title,
        string $message,
        array $data = [],
        ?string $schoolCode = null,
        $schoolDb = null
    ) {
        $resolvedSchoolCode = $schoolCode ?? ($data['school_code'] ?? null);
        $openedDatabaseName = null;

        try {
            if (!$schoolDb) {
                if (!$resolvedSchoolCode) {
                    Log::error("NotificationService: Missing school_code for user {$userId}. Cannot resolve school database.");
                    return false;
                }

                $openedDatabaseName = DatabaseManager::generateDatabaseName($resolvedSchoolCode);
                $schoolDb = DatabaseManager::connect($openedDatabaseName);
            }

            // Get all active subscription/player IDs for this user from the school's push_devices table
            $subscriptionIds = $schoolDb->table('push_devices')
                ->where('user_id', $userId)
                ->where('is_active', true)
                ->pluck('player_id')
                ->toArray();
        } catch (\Exception $e) {
            Log::error("NotificationService: Failed to fetch push_devices for user {$userId} (school: {$resolvedSchoolCode}): " . $e->getMessage());
            return false;
        } finally {
            if ($openedDatabaseName) {
                DatabaseManager::disconnect($openedDatabaseName);
            }
        }

        // If no devices registered, log and skip
        if (empty($subscriptionIds)) {
            Log::warning("NotificationService: No active devices found for user {$userId}. Skipping push notification.", [
                'user_id' => $userId,
                'school_code' => $resolvedSchoolCode,
                'title' => $title,
            ]);
            return false;
        }

        Log::info("NotificationService: Found " . count($subscriptionIds) . " active device(s) for user {$userId}. Sending push.", [
            'user_id' => $userId,
            'school_code' => $resolvedSchoolCode,
            'subscription_ids' => $subscriptionIds,
        ]);

        return self::sendOneSignal($subscriptionIds, $title, $message, $data);
    }

    /**
     * Send push notification directly to device subscription IDs via OneSignal
     */
    private static function sendOneSignal(array $subscriptionIds, string $title, string $message, array $data = [])
    {
        $appId = env('ONESIGNAL_APP_ID');
        $apiKey = env('ONESIGNAL_REST_API_KEY');

        if (empty($appId) || empty($apiKey)) {
            Log::warning('OneSignal credentials not configured.');
            return false;
        }

        try {
            $payload = [
                'app_id' => $appId,
                'include_player_ids' => $subscriptionIds,
                'headings' => ['en' => $title],
                'contents' => ['en' => $message],
                'data' => $data,
            ];

            Log::info('NotificationService: Sending OneSignal request', ['payload' => $payload]);

            $response = Http::withHeaders([
                'Authorization' => 'Basic ' . $apiKey,
                'Content-Type' => 'application/json; charset=utf-8',
            ])->post('https://onesignal.com/api/v1/notifications', $payload);

            if ($response->successful()) {
                Log::info('OneSignal push sent successfully', ['response' => $response->json()]);
                return true;
            } else {
                Log::error('OneSignal push failed', [
                    'status' => $response->status(),
                    'body' => $response->json()
                ]);
                return false;
            }
        } catch (\Exception $e) {
            Log::error('Exception while sending OneSignal push: ' . $e->getMessage());
            return false;
        }
    }
}
