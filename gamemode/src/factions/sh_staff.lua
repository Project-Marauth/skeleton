FACTION.name = "Staff"
FACTION.description = "An example of a second, restricted faction. Gate who may join it with whitelists; the faction file only defines the team."
FACTION.color = MARAUTH_COLOR_FACTION_STAFF
FACTION.abbreviation = "STAFF"
FACTION.icon = Material("icon16/shield.png")

-- Characters need the "staff" whitelist to play this faction. Staff grant it with /grantwhitelist, and usergroups can hold it through the role.faction.staff privilege.
FACTION.whitelistId = "staff"

FACTION.models = {
    Model("models/player/combine_super_soldier.mdl"),
}

FACTION_STAFF = FACTION.index
