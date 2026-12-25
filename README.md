# Marauth Skeleton

The official starting point for building a schema on the [marauth](https://project-marauth.com) Garry's Mod roleplay framework. It boots as-is on stock Garry's Mod content, so you can launch it, check that it works, then rename it and build your own roleplay on top.

## Requirements

- Garry's Mod with a dedicated or listen server.
- The marauth framework, installed as `garrysmod/gamemodes/marauth`. Get it from <https://github.com/Project-Marauth/framework>. The folder has to be called `marauth`.

Both the framework and this skeleton are MIT licensed, so you may copy, rename and publish schemas made from them, as long as you keep the licence notices. Some files bundled with the framework belong to others; its readme lists them.

## Quick start

1. Copy this folder into `garrysmod/gamemodes/` beside `marauth`, named `marauth-<yourname>`.
2. Rename the schema:
   - `marauth-skeleton.txt`: rename the file to match the folder, and change its first line, `title` and `author`.
   - `gamemode/init.lua`: the database prefix, so your tables stay apart from other schemas.
   - `gamemode/src/boot.lua`: the `SCHEMA` name, description, author and version, and the `marauth.skeleton` namespace.
   - `content/materials/marauth-skeleton/`: the folder your own icons and materials go in.
3. Start the server with `+gamemode marauth-<yourname>`.
4. To give players the framework's fonts, icons and sounds, add `resource.AddWorkshop("3735785184")` to `gamemode/src/config/sv_general.lua`.
5. Look for `Skeleton schema loaded` in the console. It comes from `SCHEMA:OnSchemaLoaded` in `gamemode/src/hooks/sh_hooks.lua`.

## What is in it

```
marauth-skeleton.txt           gamemode manifest, base "marauth"
gamemode/
  init.lua, cl_init.lua        derive from marauth, database prefix, stage watermark
  src/
    boot.lua                   SCHEMA metadata and the schema's own namespace
    core/sh_colors.lua         faction colours
    config/
      sh_general.lua           default faction, whitelist gate
      sv_general.lua           server-only secrets
      maps/gm_construct.lua    loads only on that map: intro text and map setup
    factions/                  Citizen (default) and Staff (whitelisted)
    classes/                   Unemployed, the Citizen default class
    items/                     a bottle of water, built on the framework's food base
    hooks/                     SCHEMA hooks per realm (sh_, sv_, cl_)
  addons/
    welcome/                   example folder addon: greeting on join and /welcome
content/
  materials/marauth-skeleton/  your own content
```

### How the schema loads

The framework loads `src/boot.lua` first, then `libraries/`, `meta/`, `core/`, `hooks/`, `networking/` and `interface/`, then any other folder in `src/`. Factions, classes, items and addons follow, and `config/` loads last, so it can read the faction and class constants. Inside `src/`, a file's prefix decides where it runs: `sh_` on both, `sv_` on the server, `cl_` on clients.

Every function on `SCHEMA` becomes a hook, the schema's version of `GM:Event`. Keep helper functions in your own namespace, or they become hooks too.

### Factions, classes and items

- A faction file sets `FACTION` fields and exports its index as a `FACTION_*` constant. Factions with a `whitelistId` are closed to characters without that whitelist.
- A class belongs to one faction through `CLASS.faction` and exports a `CLASS_*` constant.
- An item's ID is its filename without the prefix: `sh_example_water.lua` is `example_water`. Base an item on a framework base such as `base_food` to inherit its behaviour.

### Addons

New gameplay goes in `gamemode/addons/<name>/` as a folder addon, not in `src/`. An addon has a `boot.lua` with its name and description, then `shared/`, `server/` and `client/` folders. The folder decides where a file runs, so files inside them carry no prefix. Functions on `ADDON` become hooks, the same way as on `SCHEMA`. Return `false` from `boot.lua` to skip loading the addon, for example when a dependency is missing.

## Rules of the road

- Register data through the framework's APIs, such as `marauth.faction`, `marauth.command` and `marauth.introText`.
- Network with `net` on registered `marauth.*` strings, load files through `marauth.util:Include`, and save data through `marauth.database` or `marauth.util:WriteJSON`.
- Treat everything a client sends as hostile, and check it again on the server.
- Follow the GLua style in [STYLE.md](STYLE.md).

## Documentation

The framework's manuals and API reference are at <https://wiki.project-marauth.com>.

## License

[MIT](LICENSE). The framework has its own copy of the same license.
