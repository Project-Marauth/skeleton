# AGENTS.md

This is a schema for the marauth Garry's Mod framework, which lives beside it in `../marauth`. Read the framework's own `AGENTS.md` and docs there before changing code; this repository only holds schema content.

- Follow [STYLE.md](STYLE.md) for all Lua.
- New gameplay goes in `gamemode/addons/<name>/` as a folder addon with a `boot.lua` and `shared/`, `server/`, `client/` realm folders. `gamemode/src/` holds schema data: factions, classes, items, config and `SCHEMA` hooks.
- Network through `marauth.net`, load files through `marauth.util:Include`, and save data through `marauth.database` or `marauth.util:WriteJSON`. No raw `net.Start`, `include` or `file.Write`.
- Hang schema code off the schema's namespace (`marauth.skeleton` until renamed). Do not create new top-level globals.
- Validate everything a client sends on the server.
- Never copy framework source into this repository. The framework is private; this skeleton is public.
