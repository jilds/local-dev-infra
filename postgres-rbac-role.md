# PostgreSQL RBAC Roles (Idempotent + Parameterized)

This script creates:

- `${ROLE_OWNER}`
- `${ROLE_READ_WRITE}`
- `${ROLE_READ_ONLY}`

And applies permissions to:

- Database: `${DB_NAME}`
- Schema:   `${SCHEMA_NAME}`

1. Variables

   Set these in your CI/CD pipeline or at the top of your SQL file:

    ```sql
    -- Variables (replace or export via CI/CD)
    \set DB_NAME       'mydb'
    \set SCHEMA_NAME   'public'

    \set ROLE_OWNER     'app_owner'
    \set ROLE_READWRITE 'app_readwrite'
    \set ROLE_READONLY  'app_readonly'
    ```

2. Create Roles (Idempotent)

    ```sql
    DO $$
    BEGIN
        IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'ROLE_OWNER') THEN
            EXECUTE format('CREATE ROLE %I NOLOGIN', :'ROLE_OWNER');
        END IF;

        IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'ROLE_READWRITE') THEN
            EXECUTE format('CREATE ROLE %I NOLOGIN', :'ROLE_READWRITE');
        END IF;

        IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = :'ROLE_READONLY') THEN
            EXECUTE format('CREATE ROLE %I NOLOGIN', :'ROLE_READONLY');
        END IF;
    END$$;
    ```

3. Database-Level Permissions (Idempotent)

    ```sql
    GRANT CONNECT ON DATABASE :DB_NAME TO :ROLE_OWNER, :ROLE_READWRITE, :ROLE_READONLY;
    ```

4. Scheme-Level Permissions (Idempotent)

    ```sql
    -- Ensure schema exists
    DO $$
    BEGIN
        IF NOT EXISTS (
            SELECT 1 FROM information_schema.schemata WHERE schema_name = :'SCHEMA_NAME'
        ) THEN
            EXECUTE format('CREATE SCHEMA %I', :'SCHEMA_NAME');
        END IF;
    END$$;

    -- Read‑only
    GRANT USAGE ON SCHEMA :SCHEMA_NAME TO :ROLE_READONLY;
    GRANT SELECT ON ALL TABLES IN SCHEMA :SCHEMA_NAME TO :ROLE_READONLY;

    -- Read/write
    GRANT USAGE ON SCHEMA :SCHEMA_NAME TO :ROLE_READWRITE;
    GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA :SCHEMA_NAME TO :ROLE_READWRITE;

    -- Owner
    GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA :SCHEMA_NAME TO :ROLE_OWNER;
    GRANT ALL PRIVILEGES ON SCHEMA :SCHEMA_NAME TO :ROLE_OWNER;
    ```

5. Default Privileges for Future Tables (Idempotent)

    ```sql
    ALTER DEFAULT PRIVILEGES IN SCHEMA :SCHEMA_NAME
    GRANT SELECT ON TABLES TO :ROLE_READONLY;

    ALTER DEFAULT PRIVILEGES IN SCHEMA :SCHEMA_NAME
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO :ROLE_READWRITE;

    ALTER DEFAULT PRIVILEGES IN SCHEMA :SCHEMA_NAME
    GRANT ALL PRIVILEGES ON TABLES TO :ROLE_OWNER;
    ```

6. Summary

    | Role       | Variable             | Purpose                                  |
    | ---------- | -------------------- | ---------------------------------------- |
    | Owner      | `${ROLE_OWNER}`      | Full Control, migrations, schema changes |
    | Read/Write | `${ROLE_READ_WRITE}` | CRUD operations                          |
    | Read-Only  | `${ROLE_READ_ONLY}`  | Select only                              |
