-- An addon keeps its own phrases in shared/languages/<code>.lua, so the text travels with the addon.
if ( !marauth.language:Wants("en") ) then return end

marauth.language:Register("en", {
    ["welcome.command.name"] = "Welcome",
    ["welcome.command.description"] = "Shows the server's welcome message again.",
    ["welcome.message"] = "Welcome to the server! Press F1 for help.",
})
