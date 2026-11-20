-- Every function on `SCHEMA` is registered as a hook once the schema has loaded, the schema's equivalent of `GM:Event`. Keep helpers in `marauth.skeleton` instead, or they become hooks too.

--- Runs once the schema and all of its factions, classes, items and addons have loaded.
---@realm shared
function SCHEMA:OnSchemaLoaded()
    marauth.util:PrintSuccess("Skeleton schema loaded. Start editing gamemode/src to make it your own.")
end
