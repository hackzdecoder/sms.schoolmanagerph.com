<?php

return [
    'default' => env('DB_CONNECTION', 'users_main'),

    'connections' => [

        // ====================================================
        // SMS School Manager Database
        // ====================================================
        'users_main' => [
            'driver' => 'mysql',
            'host' => env('DB_HOST', '127.0.0.1'),
            'port' => env('DB_PORT', '3306'),

            'database' => match (env('APP_ENV')) {
                'dev' => env('DB_USERS_DEV_DATABASE'),
                'staging' => env('DB_USERS_STG_DATABASE'),
                'production' => env('DB_USERS_PROD_DATABASE'),
                default => env('DB_USERS_DEV_DATABASE'),
            },

            'username' => match (env('APP_ENV')) {
                'dev' => env('DB_USERS_DEV_USERNAME'),
                'staging' => env('DB_USERS_STG_USERNAME'),
                'production' => env('DB_USERS_PROD_USERNAME'),
                default => env('DB_USERS_DEV_USERNAME'),
            },

            'password' => match (env('APP_ENV')) {
                'dev' => env('DB_USERS_DEV_PASSWORD'),
                'staging' => env('DB_USERS_STG_PASSWORD'),
                'production' => env('DB_USERS_PROD_PASSWORD'),
                default => env('DB_USERS_DEV_PASSWORD'),
            },

            'charset' => 'utf8mb4',
            'collation' => 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
            'options' => [
                \PDO::MYSQL_ATTR_INIT_COMMAND =>
                    'SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci',
            ],
        ],

        // ====================================================
        // IDRS Database
        // ====================================================
        'idrs_school' => [
            'driver' => 'mysql',
            'host' => env('DB_HOST', '127.0.0.1'),
            'port' => env('DB_PORT', '3306'),

            'database' => match (env('APP_ENV')) {
                'dev' => env('DB_IDRS_DEV_DATABASE'),
                'staging' => env('DB_IDRS_STG_DATABASE'),
                'production' => env('DB_IDRS_PROD_DATABASE'),
                default => env('DB_IDRS_DEV_DATABASE'),
            },

            'username' => match (env('APP_ENV')) {
                'dev' => env('DB_IDRS_DEV_USERNAME'),
                'staging' => env('DB_IDRS_STG_USERNAME'),
                'production' => env('DB_IDRS_PROD_USERNAME'),
                default => env('DB_IDRS_DEV_USERNAME'),
            },

            'password' => match (env('APP_ENV')) {
                'dev' => env('DB_IDRS_DEV_PASSWORD'),
                'staging' => env('DB_IDRS_STG_PASSWORD'),
                'production' => env('DB_IDRS_PROD_PASSWORD'),
                default => env('DB_IDRS_DEV_PASSWORD'),
            },

            'charset' => 'utf8mb4',
            'collation' => 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
            'options' => [
                \PDO::MYSQL_ATTR_INIT_COMMAND =>
                    'SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci',
            ],
        ],

        // ====================================================
        // Trademarks Database
        // ====================================================
        'trademarks' => [
            'driver' => 'mysql',
            'host' => env('DB_HOST', '127.0.0.1'),
            'port' => env('DB_PORT', '3306'),

            'database' => match (env('APP_ENV')) {
                'dev' => env('DB_TRADEMARKS_DEV_DATABASE'),
                'staging' => env('DB_TRADEMARKS_STG_DATABASE'),
                'production' => env('DB_TRADEMARKS_PROD_DATABASE'),
                default => env('DB_TRADEMARKS_DEV_DATABASE'),
            },

            'username' => match (env('APP_ENV')) {
                'dev' => env('DB_TRADEMARKS_DEV_USERNAME'),
                'staging' => env('DB_TRADEMARKS_STG_USERNAME'),
                'production' => env('DB_TRADEMARKS_PROD_USERNAME'),
                default => env('DB_TRADEMARKS_DEV_USERNAME'),
            },

            'password' => match (env('APP_ENV')) {
                'dev' => env('DB_TRADEMARKS_DEV_PASSWORD'),
                'staging' => env('DB_TRADEMARKS_STG_PASSWORD'),
                'production' => env('DB_TRADEMARKS_PROD_PASSWORD'),
                default => env('DB_TRADEMARKS_DEV_PASSWORD'),
            },

            'charset' => 'utf8mb4',
            'collation' => 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
            'options' => [
                \PDO::MYSQL_ATTR_INIT_COMMAND =>
                    'SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci',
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