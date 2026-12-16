if ( !marauth.language:Wants("pl") ) then return end

marauth.language:Register("pl", {
    ["welcome.command.name"] = "Powitanie",
    ["welcome.command.description"] = "Ponownie pokazuje wiadomość powitalną serwera.",
    ["welcome.message"] = "Witaj na serwerze! Naciśnij F1, aby uzyskać pomoc.",
})
