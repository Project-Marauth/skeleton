SCHEMA.name = "Skeleton Schema"
SCHEMA.description = "A blank starter schema for the marauth framework. Rename it, swap the factions and models for your own, and build from here."
SCHEMA.author = "Your Name Here"
SCHEMA.version = "0.1.00"

-- A Steam Workshop collection ID. When set, joining players without its content are kicked with a link to it. Leave it nil while the schema runs on stock content.
SCHEMA.workshopCollection = nil

-- Namespace for everything this schema exposes. Hang your own tables off it instead of creating new globals, and rename it with the schema.
marauth.skeleton = marauth.skeleton or {}
