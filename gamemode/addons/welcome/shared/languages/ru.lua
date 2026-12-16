if ( !marauth.language:Wants("ru") ) then return end

marauth.language:Register("ru", {
    ["welcome.command.name"] = "Приветствие",
    ["welcome.command.description"] = "Снова показывает приветственное сообщение сервера.",
    ["welcome.message"] = "Добро пожаловать на сервер! Нажмите F1, чтобы получить помощь.",
})
