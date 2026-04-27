-- Set Variables
-- Database and schema
\set DB_NAME            'mydb'
\set SCHEMA_NAME        'public'

-- Roles
\set ROLE_OWNER         'role_owner'
\set ROLE_READ_WRITE    'role_read_write'
\set ROLE_READ_ONLY     'role_read_only'

-- Users
\set OWNER_USER         'app_owner'
\set OWNER_PASSWORD     'app_owner_password'
\set APP_USER           'app_user'
\set APP_PASSWORD       'app_user_password'


-- Create Database
CREATE DATABASE hi_dev;

-- Create Roles
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'role_owner') THEN
        EXECUTE format('CREATE ROLE %I NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION', 'role_owner');
    END IF;

    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'role_read_write') THEN
        EXECUTE format('CREATE ROLE %I NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION', 'role_read_write');
    END IF;

    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'role_read_only') THEN
        EXECUTE format('CREATE ROLE %I NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION', 'role_read_only');
    END IF;
END$$;


\connect hi_dev

-- Database-Level Permissions
GRANT CONNECT ON DATABASE hi_dev TO role_owner, role_read_write, role_read_only;

ALTER DATABASE hi_dev OWNER TO role_owner;
ALTER SCHEMA public OWNER TO role_owner;


--Create Owner User and App User
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'app_owner') THEN
        EXECUTE format('CREATE ROLE %I LOGIN NOSUPERUSER INHERIT NOCREATEDB NOCREATEROLE NOREPLICATION', 'app_owner');
    END IF;
    
    ALTER USER app_owner WITH PASSWORD 'app_owner_password';
    GRANT role_owner TO app_owner;

    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'app_user') THEN
        EXECUTE format('CREATE ROLE %I LOGIN NOSUPERUSER INHERIT NOCREATEDB NOCREATEROLE NOREPLICATION', 'app_user');
    END IF;

    ALTER USER app_user WITH PASSWORD 'app_user_password';
    GRANT role_read_write TO app_user;
END$$;

--Schema level Permissions
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.schemata WHERE schema_name = 'hi'
    ) THEN
        EXECUTE format('CREATE SCHEMA %I', 'hi');
    END IF;
END$$;