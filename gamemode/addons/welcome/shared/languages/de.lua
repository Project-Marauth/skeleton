if ( !marauth.language:Wants("de") ) then return end

marauth.language:Register("de", {
    ["welcome.command.name"] = "Willkommen",
    ["welcome.command.description"] = "Zeigt die Willkommensnachricht des Servers erneut an.",
    ["welcome.message"] = "Willkommen auf dem Server! Drücke F1 für Hilfe.",
})
