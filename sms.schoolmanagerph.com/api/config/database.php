
<?php

return [
    'default' => env('DB_CONNECTION', 'users_main'),

    'connections' => [

        // ====================================================
        // SMS School Manager Database
        // ====================================================
        'users_main' => [
            'driver' => 'mysql',
            'host' => env('DB_HOST'),
            'port' => env('DB_PORT'),
            'database' => env('APP_ENV') === 'dev'
                ? env('DB_USERS_DEV_DATABASE')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_USERS_STG_DATABASE')
                    : env('DB_USERS_PROD_DATABASE')),
            'username' => env('APP_ENV') === 'dev'
                ? env('DB_USERS_DEV_USERNAME')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_USERS_STG_USERNAME')
                    : env('DB_USERS_PROD_USERNAME')),
            'password' => env('APP_ENV') === 'dev'
                ? env('DB_USERS_DEV_PASSWORD')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_USERS_STG_PASSWORD')
                    : env('DB_USERS_PROD_PASSWORD')),
            'charset' => 'utf8mb4',
            'collation' => 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
            'options' => [
                \PDO::MYSQL_ATTR_INIT_COMMAND => 'SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci',
            ],
        ],

        // ====================================================
        // IDRS Database
        // ====================================================
        'idrs_school' => [
            'driver' => 'mysql',
            'host' => env('DB_HOST'),
            'port' => env('DB_PORT'),
            'database' => env('APP_ENV') === 'dev'
                ? env('DB_IDRS_DEV_DATABASE')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_IDRS_STG_DATABASE')
                    : env('DB_IDRS_PROD_DATABASE')),
            'username' => env('APP_ENV') === 'dev'
                ? env('DB_IDRS_DEV_USERNAME')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_IDRS_STG_USERNAME')
                    : env('DB_IDRS_PROD_USERNAME')),
            'password' => env('APP_ENV') === 'dev'
                ? env('DB_IDRS_DEV_PASSWORD')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_IDRS_STG_PASSWORD')
                    : env('DB_IDRS_PROD_PASSWORD')),
            'charset' => 'utf8mb4',
            'collation' => 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
            'options' => [
                \PDO::MYSQL_ATTR_INIT_COMMAND => 'SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci',
            ],
        ],

        // ====================================================
        // Trademarks Database
        // ====================================================
        'trademarks' => [
            'driver' => 'mysql',
            'host' => env('DB_HOST'),
            'port' => env('DB_PORT'),
            'database' => env('APP_ENV') === 'dev'
                ? env('DB_TRADEMARKS_DEV_DATABASE')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_TRADEMARKS_DATABASE')
                    : env('DB_TRADEMARKS_PROD_DATABASE')),
            'username' => env('APP_ENV') === 'dev'
                ? env('DB_TRADEMARKS_DEV_USERNAME')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_TRADEMARKS_USERNAME')
                    : env('DB_TRADEMARKS_PROD_USERNAME')),
            'password' => env('APP_ENV') === 'dev'
                ? env('DB_TRADEMARKS_DEV_PASSWORD')
                : (env('APP_ENV') === 'staging'
                    ? env('DB_TRADEMARKS_PASSWORD')
                    : env('DB_TRADEMARKS_PROD_PASSWORD')),
            'charset' => 'utf8mb4',
            'collation' => 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
            'options' => [
                \PDO::MYSQL_ATTR_INIT_COMMAND => 'SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci',
            ],
        ],
    ],

    'migrations' => [
        'table' => 'migrations',
    ],

    'redis' => [
        'client' => env('REDIS_CLIENT', 'phpredis'),

        'default' => [
            'host' => env('REDIS_HOST', '127.0.0.1'),
            'password' => env('REDIS_PASSWORD'),
            'port' => env('REDIS_PORT', '6379'),
            'database' => env('REDIS_DB', '0'),
        ],

        'cache' => [
            'host' => env('REDIS_HOST', '127.0.0.1'),
            'password' => env('REDIS_PASSWORD'),
            'port' => env('REDIS_PORT', '6379'),
            'database' => env('REDIS_CACHE_DB', '1'),
        ],
    ],
];
