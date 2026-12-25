# AGENTS.md

This is a schema for the marauth Garry's Mod framework, which lives beside it in `../marauth`. Read the framework's own `AGENTS.md` and docs there before changing code; this repository only holds schema content.

- Follow [STYLE.md](STYLE.md) for all Lua.
- New gameplay goes in `gamemode/addons/<name>/` as a folder addon with a `boot.lua` and `shared/`, `server/`, `client/` realm folders. `gamemode/src/` holds schema data: factions, classes, items, config and `SCHEMA` hooks.
- Network with stock `net`: one string per message, named `marauth.<feature>.<verb>` and registered with `util.AddNetworkString` on the server. Load files through `marauth.util:Include`, and save data through `marauth.database` or `marauth.util:WriteJSON`. No raw `include` or `file.Write`.
- Hang schema code off the schema's namespace (`marauth.skeleton` until renamed). Do not create new top-level globals.
- Write no player-facing text as a literal: put it in a phrase file (`gamemode/src/languages/<code>/sh_*.lua`, or `shared/languages/<code>.lua` inside an addon) and refer to it as `"@key"` in data or `marauth.language:Get("key")` in code, so it follows the language players pick in Garry's Mod. See the framework's `.claude/language.md`.
- Validate everything a client sends on the server.
- Never copy framework source into this repository. The framework is a separate repository that this skeleton derives from.
