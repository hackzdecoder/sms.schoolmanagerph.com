<?php

namespace App\Helpers;

use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Config;
use Illuminate\Support\Facades\DB;
use RuntimeException;
use Throwable;

class DatabaseManager
{
    const ENV_DEVELOPMENT = 'dev';
    const ENV_STAGING = 'staging';
    const ENV_PRODUCTION = 'production';

    /**
     * Connect dynamically to a school's database.
     */
    public static function connect(?string $databaseName = null)
    {
        $databaseName = $databaseName ?: self::detectDatabaseName();

        // Validate database name before using it.
        if (!preg_match('/^[A-Za-z0-9_]+$/', $databaseName)) {
            throw new RuntimeException('Invalid database name.');
        }

        $connectionKey = "database.connections.{$databaseName}";

        // Reuse an existing valid connection.
        if (Config::has($connectionKey)) {
            try {
                $connection = DB::connection($databaseName);
                $connection->getPdo();

                return $connection;
            } catch (Throwable $e) {
                DB::purge($databaseName);
            }
        }

        // Get credentials and create a fresh connection.
        $credentials = self::getCredentials($databaseName);

        DB::purge($databaseName);

        Config::set($connectionKey, $credentials);

        try {
            $connection = DB::connection($databaseName);
            $connection->getPdo();

            return $connection;
        } catch (Throwable $e) {
            DB::purge($databaseName);

            throw new RuntimeException(
                "Could not connect to database '{$databaseName}'. Error: "
                . $e->getMessage(),
                0,
                $e
            );
        }
    }

    /**
     * Detect database name using authenticated user.
     */
    private static function detectDatabaseName(): string
    {
        $schoolCode = self::detectSchoolCode();

        if (!$schoolCode) {
            throw new RuntimeException(
                'Could not detect school code for database connection.'
            );
        }

        return self::generateDatabaseName($schoolCode);
    }

    /**
     * Detect school code from authenticated user.
     */
    private static function detectSchoolCode(): ?string
    {
        $user = Auth::user();

        if (!$user) {
            return null;
        }

        // Priority 1: Authenticated user's school_code.
        if (!empty($user->school_code)) {
            return self::normalizeSchoolCode($user->school_code);
        }

        // Priority 2: Retrieve school_code from users_main.
        try {
            $userRecord = DB::connection('users_main')
                ->table('users')
                ->where('id', $user->id)
                ->value('school_code');

            if (!empty($userRecord)) {
                return self::normalizeSchoolCode($userRecord);
            }
        } catch (Throwable $e) {
            throw new RuntimeException(
                'Could not retrieve school code from users_main. Error: '
                . $e->getMessage(),
                0,
                $e
            );
        }

        return null;
    }

    /**
     * Normalize and validate school code.
     */
    private static function normalizeSchoolCode(string $schoolCode): string
    {
        $schoolCode = strtoupper(trim($schoolCode));

        if (!preg_match('/^[A-Z0-9_]+$/', $schoolCode)) {
            throw new RuntimeException('Invalid school code.');
        }

        return $schoolCode;
    }

    /**
     * Generate school database name.
     */
    public static function generateDatabaseName(string $schoolCode): string
    {
        $schoolCode = strtolower(
            self::normalizeSchoolCode($schoolCode)
        );

        if (app()->environment(self::ENV_DEVELOPMENT)) {
            return 'sm_' . $schoolCode . '_dev';
        }

        if (app()->environment(self::ENV_STAGING)) {
            $normalized = preg_replace('/_sd$/', '', $schoolCode);

            return 'u141085058_' . $normalized . '_sd';
        }

        if (app()->environment(self::ENV_PRODUCTION)) {
            return 'u141085058_' . $schoolCode;
        }

        throw new RuntimeException(
            'Unsupported application environment: ' . app()->environment()
        );
    }

    /**
     * Get credentials for a dynamic school database.
     */
    private static function getCredentials(string $databaseName): array
    {
        $environment = app()->environment();

        // Use existing database.php configuration.
        $mainConnection = config('database.connections.users_main');

        if (!$mainConnection) {
            throw new RuntimeException(
                'The users_main database connection is not configured.'
            );
        }

        $schoolCode = self::extractSchoolCodeFromDatabaseName(
            $databaseName
        );

        // Development.
        if ($environment === self::ENV_DEVELOPMENT) {
            $username = $mainConnection['username'];
            $password = $mainConnection['password'];
        }

        // Staging.
        elseif ($environment === self::ENV_STAGING) {
            $username = 'u141085058_sm_' . $schoolCode . '_sd';
            $password = $mainConnection['password'];
        }

        // Production.
        elseif ($environment === self::ENV_PRODUCTION) {
            throw new RuntimeException(
                'Production school database credentials must be configured '
                . 'separately before enabling dynamic production connections.'
            );
        }

        else {
            throw new RuntimeException(
                'Unsupported application environment: ' . $environment
            );
        }

        if (empty($password)) {
            throw new RuntimeException(
                'School database password is not configured.'
            );
        }

        return [
            'driver' => 'mysql',
            'host' => $mainConnection['host'],
            'port' => $mainConnection['port'],
            'database' => $databaseName,
            'username' => $username,
            'password' => $password,
            'charset' => $mainConnection['charset'] ?? 'utf8mb4',
            'collation' => $mainConnection['collation'] ?? 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
            'options' => $mainConnection['options'] ?? [],
        ];
    }

    /**
     * Extract school code from database name.
     */
    private static function extractSchoolCodeFromDatabaseName(
        string $databaseName
    ): string {
        if (str_starts_with($databaseName, 'u141085058_')) {
            $schoolCode = substr($databaseName, strlen('u141085058_'));
        } elseif (str_starts_with($databaseName, 'sm_')) {
            $schoolCode = substr($databaseName, strlen('sm_'));
        } else {
            throw new RuntimeException(
                'Unrecognized school database naming convention.'
            );
        }

        $schoolCode = preg_replace('/_(dev|sd)$/', '', $schoolCode);

        return $schoolCode;
    }

    /**
     * Disconnect a school database.
     */
    public static function disconnect(?string $databaseName = null): void
    {
        $databaseName = $databaseName ?: self::detectDatabaseName();

        DB::purge($databaseName);

        Config::forget("database.connections.{$databaseName}");
    }

    /**
     * Get current school database name.
     */
    public static function getCurrentDatabaseName(): string
    {
        return self::detectDatabaseName();
    }

    /**
     * Get current school code.
     */
    public static function getCurrentSchoolCode(): ?string
    {
        return self::detectSchoolCode();
    }
}
