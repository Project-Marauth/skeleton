if ( !marauth.language:Wants("fr") ) then return end

marauth.language:Register("fr", {
    ["welcome.command.name"] = "Bienvenue",
    ["welcome.command.description"] = "Affiche à nouveau le message de bienvenue du serveur.",
    ["welcome.message"] = "Bienvenue sur le serveur ! Appuyez sur F1 pour obtenir de l'aide.",
})
