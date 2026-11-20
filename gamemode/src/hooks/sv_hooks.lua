--- Gives a Citizen a bottle of water on spawn when they are not already carrying one.
---@realm server
---@param client Player The player whose character is being loaded out.
---@param character table The character being loaded out.
function SCHEMA:OnCharacterLoadout(client, character)
    if ( !IsValid(client) ) then return end
    if ( client:Team() != FACTION_CITIZEN ) then return end
    if ( client:HasItem("example_water") ) then return end

    client:GiveItem("example_water")
end
