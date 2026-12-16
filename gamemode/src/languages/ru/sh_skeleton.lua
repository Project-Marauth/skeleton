if ( !marauth.language:Wants("ru") ) then return end

marauth.language:Register("ru", {
    ["skeleton.class.citizen_unemployed.description"] = "Класс по умолчанию во фракции Гражданин. Скопируйте этот файл, чтобы добавить профессии; каждый класс принадлежит ровно одной фракции.",
    ["skeleton.faction.citizen.description"] = "Фракция по умолчанию. Здесь начинают все. У граждан нет особого доступа; это чистый холст для вашего ролевого отыгрыша.",
    ["skeleton.faction.staff.description"] = "Пример второй, закрытой фракции. Решайте, кто может вступить, через белые списки; файл фракции лишь задаёт команду.",
    ["skeleton.item.example_water.name"] = "Бутылка воды",
    ["skeleton.item.example_water.description"] = "Обычная бутылка воды. Минимальный рабочий предмет, который можно скопировать для своих.",
    ["skeleton.intro.title"] = "ШАБЛОННАЯ СХЕМА",
    ["skeleton.intro.subtitle"] = "ЗАМЕНИТЕ ЭТО СВОИМ ВСТУПЛЕНИЕМ",
})
