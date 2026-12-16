if ( !marauth.language:Wants("zh-cn") ) then return end

marauth.language:Register("zh-cn", {
    ["welcome.command.name"] = "欢迎",
    ["welcome.command.description"] = "再次显示服务器的欢迎信息。",
    ["welcome.message"] = "欢迎来到服务器！按 F1 获取帮助。",
})
