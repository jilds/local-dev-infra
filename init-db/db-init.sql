-- Create Database
CREATE DATABASE app_db;
\connect app_db

--Create Schema
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.schemata WHERE schema_name = 'app_schema'
    ) THEN
        EXECUTE format('CREATE SCHEMA %I', 'app_schema');
    END IF;
END$$;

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

-- Database-Level Permissions
GRANT CONNECT ON DATABASE app_db TO app_owner, app_user;

ALTER DATABASE app_db OWNER TO app_owner;
ALTER SCHEMA public OWNER TO app_owner;
ALTER SCHEMA app_schema OWNER TO app_owner;


-- Read‑only
GRANT USAGE ON SCHEMA app_schema TO role_read_only;
GRANT SELECT ON ALL TABLES IN SCHEMA app_schema TO role_read_only;
--Default for future tables
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT SELECT ON TABLES TO role_read_only;

-- Read/write
GRANT USAGE ON SCHEMA app_schema TO role_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_schema TO role_read_write;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA app_schema TO role_read_write;
--Default for future tables
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO role_read_write;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT SELECT, USAGE ON SEQUENCES TO role_read_write;

-- Owner
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_schema TO role_owner;
GRANT ALL PRIVILEGES ON SCHEMA app_schema TO role_owner;
--Default for future tables
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT ALL PRIVILEGES ON TABLES TO role_owner;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT ALL PRIVILEGES ON SEQUENCES TO role_owner;