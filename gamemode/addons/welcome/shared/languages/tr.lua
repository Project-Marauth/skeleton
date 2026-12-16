if ( !marauth.language:Wants("tr") ) then return end

marauth.language:Register("tr", {
    ["welcome.command.name"] = "Hoş geldiniz",
    ["welcome.command.description"] = "Sunucunun hoş geldin mesajını yeniden gösterir.",
    ["welcome.message"] = "Sunucuya hoş geldiniz! Yardım için F1'e basın.",
})
