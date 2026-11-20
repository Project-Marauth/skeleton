DeriveGamemode("marauth")

-- Keeps this schema's characters, inventories and items in their own `marauth_skeleton_*` tables so schemas sharing one database never mix data. Rename the prefix with the schema.
MARAUTH_CONFIG_DATABASE = MARAUTH_CONFIG_DATABASE or {}
MARAUTH_CONFIG_DATABASE.prefix = "marauth_skeleton"
