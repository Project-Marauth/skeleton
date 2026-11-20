local ADDON = ADDON

--- Greets a player once their client has finished loading.
---@realm server
---@param client Player The player who finished loading.
function ADDON:PlayerReady(client)
    if ( !IsValid(client) ) then return end

    client:Notify(marauth.skeleton.welcome:GetMessage(client), MARAUTH_TYPE_INFO)
end
