if ( !marauth.language:Wants("es-es") ) then return end

marauth.language:Register("es-es", {
    ["skeleton.class.citizen_unemployed.description"] = "La clase por defecto de la facción Ciudadano. Copia este archivo para añadir oficios; cada clase pertenece a una sola facción.",
    ["skeleton.faction.citizen.description"] = "La facción por defecto. Todos empiezan aquí. Los ciudadanos no tienen acceso especial; son el lienzo en blanco sobre el que se construye tu rol.",
    ["skeleton.faction.staff.description"] = "Un ejemplo de una segunda facción restringida. Controla quién puede unirse con listas blancas; el archivo de la facción solo define el equipo.",
    ["skeleton.item.example_water.name"] = "Botella de agua",
    ["skeleton.item.example_water.description"] = "Una simple botella de agua. Un objeto mínimo y funcional que puedes copiar para crear los tuyos.",
    ["skeleton.intro.title"] = "ESQUEMA BASE",
    ["skeleton.intro.subtitle"] = "SUSTITUYE ESTO POR TU PROPIA INTRODUCCIÓN",
})
