if ( !marauth.language:Wants("uk") ) then return end

marauth.language:Register("uk", {
    ["welcome.command.name"] = "Вітання",
    ["welcome.command.description"] = "Знову показує вітальне повідомлення сервера.",
    ["welcome.message"] = "Ласкаво просимо на сервер! Натисніть F1, щоб отримати допомогу.",
})
