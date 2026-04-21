-- TEMPLATE — migrations/NNNNNN_<slug>.down.sql
-- Inverse of the .up.sql. Should always be possible to roll back cleanly.

BEGIN;

-- Remove role→permission links
DELETE FROM role_permissions WHERE permission_id IN (
    SELECT id FROM permissions WHERE name IN (
        '<perm_module>.view','<perm_module>.create','<perm_module>.edit','<perm_module>.delete'
    )
);

-- Remove permissions
DELETE FROM permissions WHERE name IN (
    '<perm_module>.view','<perm_module>.create','<perm_module>.edit','<perm_module>.delete'
);

-- Remove sequences row
DELETE FROM sequences WHERE entity_name = '<TABLE_NAME_PLURAL>';

-- Drop the table
DROP TABLE IF EXISTS <TABLE_NAME_PLURAL>;

COMMIT;
