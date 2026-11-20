# GLua style guide

This repo uses a strict GLua style to keep code readable, reviewable, and not embarrassing.
If it works but violates this file, it still needs fixing.

---

## 1) Formatting

### Indentation
- **4 spaces**
- **No tabs**
- `end` is always on its own line

### Whitespace
- Spaces **inside condition parentheses only**: `if ( condition ) then`, `elseif ( condition ) then`, `while ( condition ) do`, `until ( condition )`. Calls inside conditions remain unpadded: `if ( !IsValid(client) ) then`.
- Spaces **around operators**
- No spaces **after** `(` or before `)` inside function calls: use `print(value)` and `panel:SetSize(width, height)`.
- No spaces inside empty function calls: `func()` not `func( )`, `tbl = {}` not `tbl = { }`, etc.
- No spaces inside function definitions: `function foo(arg1, arg2)` not `function foo( arg1, arg2 )`

```lua
- One statement per line

```lua
if ( a == b and c != d ) then
    total = total + 1
end
```

### Braces / blocks

* K&R-ish layout (same-line `then`, newline `end`)
* Prefer guard clauses over deep nesting

```lua
if ( !IsValid(client) ) then return end
if ( !client:Alive() ) then return end
```

### Vertical spacing

Group statements into paragraphs with one empty line between them:

* An empty line before and after every block that spans several lines (`if`, `for`, `while`, `do`, `repeat`, `function`, and calls that carry one, like `hook.Add(..., function() ... end)`).
* Exception: a one-line assignment stays glued to the block below it when the block uses what it assigned (`local observer = ...` then `if ( istable(observer) ) then`).
* An empty line after a run of one-line guards (`if ( ... ) then return end`); consecutive guards stay together, and a guard stays glued to the line that computed what it checks.
* An empty line before a function's closing `return` when at least two statements come before it.
* Never an empty line at the start of a block or before `end` / `else` / `elseif` / `until`. Comments stay attached to the statement below them.

```lua
local function ownsRow(inventory, rowID)
    if ( inventory.items[rowID] ) then return true end

    local owner = inventory:GetOwner()
    local character = IsValid(owner) and owner:GetCharacter() or nil
    if ( !istable(character) ) then return false end

    for _, _, _, id in character:IterEquipment() do
        if ( id == rowID ) then return true end
    end

    return false
end
```

---

## 2) Naming (camelCase is the default)

### Variables & fields (strongly encouraged)

* **lowerCamelCase** for locals, upvalues, table keys, and fields

```lua
local maxHealth = 100
local playerData = {}
playerData.steamId64 = "..."
```

### Functions / methods

* **PascalCase** for function names (public APIs especially)

```lua
function inventory:AddItem(itemData)
end

function inventory:GetAll()
end
```

### Booleans

* camelCase still, but **`b`-prefix is encouraged** when it improves clarity

```lua
local bNoNetworking = false
local bCaseSensitive = true
```

### Constants

* **SCREAMING_SNAKE_CASE** for true constants

```lua
local MAX_ITEMS = 32
```

### Files

* **lower_snake_case.lua**

`sh_inventory.lua`, `cl_hud.lua`, `sv_database.lua`

---

## 3) `:` vs `.`

* Use `:` when the function expects `self`
* Use `.` for static helpers

```lua
client:SetHealth(100)
util.ClampValue(5, 0, 10)
```

Do not mix both styles for the same API.

---

## 4) GLua conventions

### Operators

* Prefer GLua operators consistently:

  * `!` instead of `not`
  * `!=` instead of `~=`

```lua
if ( !success ) then return end
if ( value != nil ) then
end
```

### Type checks

Use GLua helpers where appropriate:

```lua
if ( !isstring(name) or name == "" ) then return end
if ( !istable(def) ) then return end
```

### Validity

Use `IsValid()` for entities. Don’t reinvent this wheel.

```lua
if ( !IsValid(ent) ) then return end
```

---

## 5) Tables

### Formatting

* Multi-line tables for anything non-trivial
* Trailing commas allowed

```lua
local config = {
    enabled = true,
    maxItems = 10,
}
```

### Access style

* Prefer dot access for known keys
* Use bracket access for dynamic keys

```lua
local value = tbl.someKey
local value2 = tbl[keyName]
```

---

## 6) Functions & control flow

### Early returns

Encouraged. Nesting is how bugs breed.

```lua
function addon:DoThing(client)
    if ( !IsValid(client) ) then return end
    if ( !client:IsPlayer() ) then return end

    -- real logic here
end
```

### No anonymous public APIs

Public behavior should live in named functions, not inside hooks and timers.

---

## 7) Hooks

* Named hook identifiers
* Hook body should delegate to a function

```lua
hook.Add("PlayerSpawn", "MyAddon.PlayerSpawn", function(client)
    myAddon:HandlePlayerSpawn(client)
end)
```

---

## 8) Networking (if used)

* Net strings are **namespaced**: `"myaddon.feature"`
* Validate everything server-side (clients lie for sport)

```lua
if ( SERVER ) then
    util.AddNetworkString("myaddon.runAction")
end
```

---

## 9) Errors & logging

* Prefer recoverable handling with useful messages
* `ErrorNoHalt` for non-fatal problems
* `error()` only when continuing would be worse

```lua
if ( !data ) then
    ErrorNoHalt("[MyAddon] Missing data in DoThing()\n")
    return
end
```

---

## 10) Documentation

Public-facing functions, library tables, and meaningful fields use **GLuaLS** annotations (the LuaLS / EmmyLua `---@` dialect that the GLua Language Server understands). This gives editor hover, signature help, and type checking. Do **not** use the old ldoc tags (`-- @param`, `-- @tparam`, `-- @treturn`, `-- @string`, `-- @addon`, `-- @function`): they are not understood by GLuaLS.

Every line in a doc block is a `---` line: plain prose for the description, `---@tag` for annotations. (Note: GLuaLS needs three dashes on tag lines: `---@param`, not the ldoc `-- @param`.)

```lua
--- Adds an item to the player's inventory.
---@realm server
---@param client Player The target player.
---@param itemData table The item definition/data.
---@return boolean success Whether the item was added.
function inventory:AddItem(client, itemData)
end
```

### Library tables and fields

Annotate the backing table of a `marauth.*` subsystem with `---@class`, and document stored fields with `---@field`.

```lua
---@class marauth.fonts
--- Thin wrapper around `surface.CreateFont` that registers the gamemode's named fonts.
marauth.fonts = marauth.fonts or {}
```

### Tag reference (the subset we use)

- `---@class marauth.<name>`: on the subsystem/library table. Follow it with a `---` description line.
- `---@field <name> <type> <desc>`: a stored field on a class.
- `---@realm server|client|shared`: keep this; it's a custom tag but the realm matters across the codebase.
- `---@param <name> <type> <desc>`: one per argument. Mark optional args with `?`: `---@param additional? table ...`.
- `---@return <type> [name] <desc>`: one per return value.
- `---@type <type>`: for a typed local/field assignment when inference isn't enough.

Use real GLua types: `Player`, `Entity`, `Vector`, `Angle`, `Color`, `Panel`, `CMoveData`, plus `string`, `number`, `boolean`, `table`, `function`. Use unions (`string|nil`) and optional `?` where accurate.

### Migrating existing ldoc

When you touch a file that still has ldoc, convert it: `--- desc` summary stays prose; `-- @realm x` → `---@realm x`; `-- @param name desc` / `-- @string name desc` / `-- @tparam T name desc` → `---@param name <type> desc`; `-- @return T desc` / `-- @treturn T desc` → `---@return T desc`; drop `-- @addon` / `-- @function` (use `---@class` on the table instead, or omit). Leave no `-- @` tag lines behind.

### One-line rule for prose comments

The **description** at the top of a doc block: and any plain `--` prose comment above a function, method, field, or block: **must be a single line**, no matter how long. Do **not** hard-wrap prose across multiple lines. Editor soft-wrap handles display.

This applies only to the prose. `---@param`, `---@return`, `---@realm`, and other annotation lines still get one line each: they're separate items, not wrapped prose. A lone `---` line that separates paragraphs inside a block stays as-is; each paragraph collapses to its own single line.

Wrong:

```lua
-- Folds a query `result` into the cache and returns a flat array of the
-- cached records (ids included) so callers can iterate without a second
-- pass through `cache[id]`
function cache:Fold(result)
end
```

Right:

```lua
-- Folds a query `result` into the cache and returns a flat array of the cached records (ids included) so callers can iterate without a second pass through `cache[id]`.
function cache:Fold(result)
end
```

Right (GLuaLS block: description is one line, tags are one-per-line):

```lua
--- Folds a query `result` into the cache and returns a flat array of the cached records (ids included) so callers can iterate without a second pass through `cache[id]`.
---@realm server
---@param result table Raw query rows.
---@return table records Flat array of cached records.
function cache:Fold(result)
end
```

When editing nearby code, collapse any existing multi-line `--` prose blocks into a single line.

Docs must match behavior. If the doc lies, fix the code or the doc.

### No comments inside function bodies

Doc blocks sit **above** the function, method, or field they document. Nothing explanatory goes *inside* the body: no step-by-step narration, no "why this line does X" asides, no trailing `-- explains the call` on a code line, no commented-out code. Explanatory comments threaded through a function body read as AI-authored, which is exactly what this codebase is not.

The one thing that may live inside a body is a GLuaLS annotation typing a local, e.g. `---@type Panel`. That is documentation, not narration.

If a line looks like it needs justifying, it wants a better-named local, an extracted helper, or a guard clause. Otherwise put the reasoning in the doc block above the function, or leave it out.

Wrong:

```lua
function PANEL:FitCamera(camData)
    -- Bail out when the model has no bounds yet.
    if ( extent <= 0 ) then return end

    -- Distance at which a sphere of radius extent/2 fills the FOV, padded so the silhouette doesn't kiss the panel edges.
    local distance = ( extent * 0.5 ) / math.tan(math.rad(FIT_FOV * 0.5)) * FIT_DISTANCE_PADDING
end
```

Right:

```lua
--- Frames `camData` so the model's bounding sphere fills the panel, padded so the silhouette doesn't touch the edges.
---@realm client
---@param camData table Icon camera data to populate.
function PANEL:FitCamera(camData)
    if ( extent <= 0 ) then return end

    local distance = ( extent * 0.5 ) / math.tan(math.rad(FIT_FOV * 0.5)) * FIT_DISTANCE_PADDING
end
```

**Never strip comments from vendored third-party code.** In this repo that means `gamemode/src/external/` (alexgrist MySQL wrapper, CAMI, SFS, rndx, imgui, markup), the stock sandbox tools under `gamemode/addons/spawnmenu/entities/tools/`, `entities/weapons/gmod_camera.lua`, and `libraries/sh_rubat_extended_spawnmenu.lua`. Tab indentation is a reliable tell for upstream files, since marauth's own code is 4-space.

---

## 11) PR checklist (aka “how to not get your code roasted”)

* camelCase locals/fields ✅
* PascalCase functions/methods ✅
* Guard clauses > nesting ✅
* Hooks delegate to named functions ✅
* No mystery globals ✅
* Spacing rules followed ✅
* No comments inside function bodies; docs are `---@` blocks above ✅
