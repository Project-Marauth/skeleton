if ( !marauth.language:Wants("it") ) then return end

marauth.language:Register("it", {
    ["welcome.command.name"] = "Benvenuto",
    ["welcome.command.description"] = "Mostra di nuovo il messaggio di benvenuto del server.",
    ["welcome.message"] = "Benvenuto sul server! Premi F1 per l'aiuto.",
})
