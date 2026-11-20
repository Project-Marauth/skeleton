FACTION.name = "Citizen"
FACTION.description = "The default faction. Everyone starts here. Citizens have no special access; they're the blank canvas your roleplay is built on."
FACTION.color = MARAUTH_COLOR_FACTION_CITIZEN
FACTION.abbreviation = "CIT"
FACTION.icon = Material("icon16/user.png")

-- Stock Half-Life 2 player models, so the skeleton runs with no extra content. Split them by gender with `{ male = {...}, female = {...} }`, as here, or give one flat list.
FACTION.models = {
    male = {
        Model("models/player/group01/male_01.mdl"),
        Model("models/player/group01/male_02.mdl"),
        Model("models/player/group01/male_04.mdl"),
        Model("models/player/group01/male_05.mdl"),
        Model("models/player/group01/male_06.mdl"),
        Model("models/player/group01/male_07.mdl"),
        Model("models/player/group01/male_08.mdl"),
        Model("models/player/group01/male_09.mdl"),
    },
    female = {
        Model("models/player/group01/female_01.mdl"),
        Model("models/player/group01/female_02.mdl"),
        Model("models/player/group01/female_03.mdl"),
        Model("models/player/group01/female_04.mdl"),
        Model("models/player/group01/female_06.mdl"),
    },
}

FACTION_CITIZEN = FACTION.index
