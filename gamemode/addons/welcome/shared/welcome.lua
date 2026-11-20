---@class marauth.skeleton.welcome
marauth.skeleton.welcome = marauth.skeleton.welcome or {}

local welcome = marauth.skeleton.welcome

-- The greeting shown to players when they join and when they type /welcome.
MARAUTH_CONFIG_WELCOME_MESSAGE = "Welcome to the server! Press F1 for help."

--- Returns the greeting shown to a player.
---@realm shared
---@param client Player The player being greeted.
---@return string message
function welcome:GetMessage(client)
    return MARAUTH_CONFIG_WELCOME_MESSAGE
end
