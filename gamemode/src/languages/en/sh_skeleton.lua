-- English text for the schema. Every player-facing string is a phrase: code and data refer to it as "@key", and marauth.language shows it in the language the player picked in Garry's Mod. Add a file beside this one per language (src/languages/de/sh_skeleton.lua registering "de", and so on) with the same keys.
if ( !marauth.language:Wants("en") ) then return end

marauth.language:Register("en", {
    ["skeleton.class.citizen_unemployed.description"] = "The default class inside the Citizen faction. Copy this file to add jobs; each class belongs to exactly one faction.",
    ["skeleton.faction.citizen.description"] = "The default faction. Everyone starts here. Citizens have no special access; they're the blank canvas your roleplay is built on.",
    ["skeleton.faction.staff.description"] = "An example of a second, restricted faction. Gate who may join it with whitelists; the faction file only defines the team.",
    ["skeleton.item.example_water.name"] = "Bottle of Water",
    ["skeleton.item.example_water.description"] = "A plain bottle of water. A minimal, working item you can copy to build your own.",
    ["skeleton.intro.title"] = "SKELETON SCHEMA",
    ["skeleton.intro.subtitle"] = "REPLACE THIS WITH YOUR OWN INTRO",
})
