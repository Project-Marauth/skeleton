if ( !marauth.language:Wants("pt-br") ) then return end

marauth.language:Register("pt-br", {
    ["welcome.command.name"] = "Boas-vindas",
    ["welcome.command.description"] = "Mostra novamente a mensagem de boas-vindas do servidor.",
    ["welcome.message"] = "Bem-vindo ao servidor! Pressione F1 para ajuda.",
})
