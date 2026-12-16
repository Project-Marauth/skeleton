---@class marauth.skeleton.welcome
marauth.skeleton.welcome = marauth.skeleton.welcome or {}

local welcome = marauth.skeleton.welcome

-- The greeting shown to players when they join and when they type /welcome. A phrase reference, so each player reads it in their own language; plain text works too.
MARAUTH_CONFIG_WELCOME_MESSAGE = "@welcome.message"

--- Returns the greeting shown to a player.
---@realm shared
---@param client Player The player being greeted.
---@return string message
function welcome:GetMessage(client)
    return MARAUTH_CONFIG_WELCOME_MESSAGE
end
