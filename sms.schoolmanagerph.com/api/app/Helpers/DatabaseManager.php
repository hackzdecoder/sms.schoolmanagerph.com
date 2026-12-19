<?php

namespace App\Helpers;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Config;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Log;

class DatabaseManager
{
    const ENV_DEVELOPMENT = 'dev';
    const ENV_STAGING = 'staging';
    const ENV_PRODUCTION = 'production';

    const CONNECTION_CACHE_KEY = 'database_connections';
    const CONNECTION_CACHE_TTL = 3600;

    /**
     * Connect to a database dynamically based on user/school.
     */
    public static function connect(?string $databaseName = null)
    {
        if (!$databaseName) {
            $databaseName = self::detectDatabaseName();
        }

        if (!preg_match('/^[A-Za-z0-9_]+$/', $databaseName)) {
            throw new \Exception('Invalid database name.');
        }

        // Check if an existing connection is valid.
        if (self::isValidConnection($databaseName)) {
            return DB::connection($databaseName);
        }

        // Get credentials and recreate connection.
        $credentials = self::getCredentials($databaseName);

        self::createConnection($databaseName, $credentials);

        return self::testAndCacheConnection($databaseName);
    }

    /**
     * Automatically detect database name based on authenticated user.
     */
    private static function detectDatabaseName(): string
    {
        $schoolCode = self::detectSchoolCode();

        if (!$schoolCode) {
            throw new \Exception(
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

        // Priority 1: Direct school_code attribute.
        if (!empty($user->school_code)) {
            return self::normalizeSchoolCode($user->school_code);
        }

        // Priority 2: From user_id pattern.
        if (!empty($user->user_id)) {
            if (preg_match('/^([A-Z]{2,5})/i', $user->user_id, $matches)) {
                return self::normalizeSchoolCode($matches[1]);
            }
        }

        // Priority 3: From username.
        if (!empty($user->username)) {
            if (preg_match('/^([A-Z]{2,5})/i', $user->username, $matches)) {
                return self::normalizeSchoolCode($matches[1]);
            }
        }

        // Priority 4: From email.
        if (!empty($user->email)) {
            if (preg_match('/\.([A-Z]{2,5})@/i', $user->email, $matches)) {
                return self::normalizeSchoolCode($matches[1]);
            }
        }

        // Priority 5: Query users_main database.
        try {
            $userRecord = DB::connection('users_main')
                ->table('users')
                ->where('id', $user->id)
                ->value('school_code');

            if (!empty($userRecord)) {
                return self::normalizeSchoolCode($userRecord);
            }
        } catch (\Throwable $e) {
            throw new \Exception(
                'Could not retrieve school code from users_main: '
                . $e->getMessage(),
                0,
                $e
            );
        }

        return null;
    }

    /**
     * Normalize school code.
     */
    private static function normalizeSchoolCode(string $schoolCode): string
    {
        $schoolCode = strtoupper(trim($schoolCode));

        if (!preg_match('/^[A-Z0-9_]+$/', $schoolCode)) {
            throw new \Exception('Invalid school code.');
        }

        return $schoolCode;
    }

    /**
     * Generate school database name based on environment.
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

        throw new \Exception(
            'Unsupported application environment: ' . app()->environment()
        );
    }

    /**
     * Test if an existing connection is valid.
     */
    private static function isValidConnection(string $databaseName): bool
    {
        if (!Config::has("database.connections.{$databaseName}")) {
            return false;
        }

        try {
            $connection = DB::connection($databaseName);
            $connection->getPdo();
            $connection->select('SELECT 1');

            return true;
        } catch (\Throwable $e) {
            DB::purge($databaseName);

            return false;
        }
    }

    /**
     * Get credentials for dynamic school database connections.
     *
     * Uses the existing users_main configuration for host,
     * port, password, charset, and connection options.
     */
    private static function getCredentials(string $databaseName): array
    {
        $environment = app()->environment();

        $mainConnection = config('database.connections.users_main');

        if (!$mainConnection) {
            throw new \Exception(
                'The users_main connection is not configured.'
            );
        }

        $schoolCode = self::extractSchoolCodeFromDatabaseName(
            $databaseName
        );

        if ($environment === self::ENV_DEVELOPMENT) {

            $username = $mainConnection['username'];
            $password = $mainConnection['password'];

        } elseif ($environment === self::ENV_STAGING) {

            $username = 'u141085058_sm_' . $schoolCode . '_sd';
            $password = $mainConnection['password'];

        } elseif ($environment === self::ENV_PRODUCTION) {
            // Production credentials are not configured in the
            // supplied database.php / .env.
            $username = 'u141085058_sm_' . $schoolCode;
            $password = $mainConnection['password'];

            throw new \Exception(
                'Production school database credentials are not configured.'
            );

        } else {
            throw new \Exception(
                'Unsupported application environment: ' . $environment
            );
        }

        if (
            $environment !== self::ENV_DEVELOPMENT &&
            ($password === null || $password === '')
        ) {
            throw new \Exception(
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
            $schoolCode = substr(
                $databaseName,
                strlen('u141085058_')
            );
        } elseif (str_starts_with($databaseName, 'sm_')) {
            $schoolCode = substr(
                $databaseName,
                strlen('sm_')
            );
        } else {
            throw new \Exception(
                'Unrecognized school database naming convention.'
            );
        }

        $schoolCode = preg_replace('/_(dev|sd)$/', '', $schoolCode);

        return $schoolCode;
    }

    /**
     * Create database connection configuration.
     */
    private static function createConnection(
        string $databaseName,
        array $config
    ): void {
        DB::purge($databaseName);

        Config::set(
            "database.connections.{$databaseName}",
            $config
        );
    }

    /**
     * Test and cache connection.
     */
    private static function testAndCacheConnection(string $databaseName)
    {
        try {
            $connection = DB::connection($databaseName);
            $connection->getPdo();

            self::addToCache($databaseName);

            return $connection;

        } catch (\Throwable $e) {
            DB::purge($databaseName);

            throw new \Exception(
                "Could not connect to database '{$databaseName}'. "
                . 'Error: ' . $e->getMessage(),
                0,
                $e
            );
        }
    }

    /**
     * Add connection to cache.
     */
    private static function addToCache(string $databaseName): void
    {
        $connections = Cache::get(self::CONNECTION_CACHE_KEY, []);

        $connections[$databaseName] = [
            'connected_at' => now()->toDateTimeString(),
        ];

        Cache::put(
            self::CONNECTION_CACHE_KEY,
            $connections,
            self::CONNECTION_CACHE_TTL
        );
    }

    /**
     * Remove connection from cache.
     */
    private static function removeFromCache(string $databaseName): void
    {
        $connections = Cache::get(self::CONNECTION_CACHE_KEY, []);

        unset($connections[$databaseName]);

        Cache::put(
            self::CONNECTION_CACHE_KEY,
            $connections,
            self::CONNECTION_CACHE_TTL
        );
    }

    /**
     * Disconnect from database.
     */
    
    public static function disconnect(string $connectionName): void
    {
        try {
            DB::disconnect($connectionName);
            DB::purge($connectionName);

            // Remove the dynamically registered connection configuration.
            Config::set("database.connections.{$connectionName}", null);

            Log::info("Database connection disconnected successfully.", [
                'connection' => $connectionName,
            ]);

        } catch (\Throwable $e) {
            Log::error("Failed to disconnect database connection: " . $e->getMessage(), [
                'connection' => $connectionName,
            ]);
        }
    }


    /**
     * Clear all cached connection metadata.
     */
    public static function clearCache(): void
    {
        Cache::forget(self::CONNECTION_CACHE_KEY);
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
