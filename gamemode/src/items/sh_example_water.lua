-- An example drink. The item ID comes from the filename (`sh_example_water.lua` becomes `example_water`), and code refers to it by that ID, as in `client:GiveItem("example_water")`.
ITEM.name = "Bottle of Water"
ITEM.description = "A plain bottle of water. A minimal, working item you can copy to build your own."

ITEM.base = "base_food"
ITEM.category = MARAUTH_ITEM_PROVISION
ITEM.model = "models/props_junk/garbage_plasticbottle003a.mdl"

ITEM.stackable = true
ITEM.maxStack = 8
ITEM.dropOnDeath = true

ITEM.thirst = 25

ITEM.iconCamData = {
    pos = Vector(0, 0, 12),
    ang = Angle(0, 0, 0),
    entAng = Angle(0, -180, 0),
    fov = 12,
}
