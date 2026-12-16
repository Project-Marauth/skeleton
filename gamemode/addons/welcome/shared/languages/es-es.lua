if ( !marauth.language:Wants("es-es") ) then return end

marauth.language:Register("es-es", {
    ["welcome.command.name"] = "Bienvenida",
    ["welcome.command.description"] = "Vuelve a mostrar el mensaje de bienvenida del servidor.",
    ["welcome.message"] = "¡Bienvenido al servidor! Pulsa F1 para obtener ayuda.",
})
