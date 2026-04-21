-- TEMPLATE — migrations/NNNNNN_<slug>.up.sql
-- TODO: replace <entity_name_snake>, <TABLE_NAME_PLURAL>, <perm_module>.
-- Always idempotent. Always paired with a .down.sql.

BEGIN;

CREATE TABLE IF NOT EXISTS <TABLE_NAME_PLURAL> (
    id         UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    code       VARCHAR(30)  NOT NULL UNIQUE,
    name       VARCHAR(500) NOT NULL,
    status     VARCHAR(30)  NOT NULL DEFAULT 'draft',

    -- Foreign keys (example)
    -- user_id    UUID NOT NULL,
    -- CONSTRAINT fk_<TABLE_NAME_PLURAL>_user_id FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT,

    -- Audit / soft-delete (project convention)
    created_by UUID,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,
    is_deleted BOOLEAN   NOT NULL DEFAULT FALSE
);

CREATE INDEX IF NOT EXISTS idx_<TABLE_NAME_PLURAL>_code       ON <TABLE_NAME_PLURAL>(code);
CREATE INDEX IF NOT EXISTS idx_<TABLE_NAME_PLURAL>_status     ON <TABLE_NAME_PLURAL>(status);
CREATE INDEX IF NOT EXISTS idx_<TABLE_NAME_PLURAL>_is_deleted ON <TABLE_NAME_PLURAL>(is_deleted);
CREATE INDEX IF NOT EXISTS idx_<TABLE_NAME_PLURAL>_created_at ON <TABLE_NAME_PLURAL>(created_at DESC);

-- Seed the sequences row (only if your repo uses code generation)
INSERT INTO sequences (entity_name, last_code, updated_at)
VALUES ('<TABLE_NAME_PLURAL>', '', NOW())
ON CONFLICT (entity_name) DO NOTHING;

-- Permissions (if this entity introduces a new module)
INSERT INTO permissions (id, name, display_name, module, description, created_at)
VALUES
    (uuid_generate_v4(), '<perm_module>.view',   'View <ENTITY_NAME_PASCAL>',   '<perm_module>', 'Can view <entity_name_snake>s', NOW()),
    (uuid_generate_v4(), '<perm_module>.create', 'Create <ENTITY_NAME_PASCAL>', '<perm_module>', 'Can create <entity_name_snake>s', NOW()),
    (uuid_generate_v4(), '<perm_module>.edit',   'Edit <ENTITY_NAME_PASCAL>',   '<perm_module>', 'Can edit <entity_name_snake>s', NOW()),
    (uuid_generate_v4(), '<perm_module>.delete', 'Delete <ENTITY_NAME_PASCAL>', '<perm_module>', 'Can delete <entity_name_snake>s', NOW())
ON CONFLICT (name) DO NOTHING;

-- Grant to superadmin + admin
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM   roles r
JOIN   permissions p ON p.name IN (
        '<perm_module>.view','<perm_module>.create','<perm_module>.edit','<perm_module>.delete'
       )
WHERE  r.name IN ('superadmin','admin')
ON CONFLICT DO NOTHING;

COMMIT;
