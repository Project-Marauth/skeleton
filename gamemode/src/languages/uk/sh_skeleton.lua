if ( !marauth.language:Wants("uk") ) then return end

marauth.language:Register("uk", {
    ["skeleton.class.citizen_unemployed.description"] = "Клас за замовчуванням у фракції Громадянин. Скопіюйте цей файл, щоб додати професії; кожен клас належить рівно одній фракції.",
    ["skeleton.faction.citizen.description"] = "Фракція за замовчуванням. Тут починають усі. Громадяни не мають особливого доступу; це чисте полотно для вашої рольової гри.",
    ["skeleton.faction.staff.description"] = "Приклад другої, закритої фракції. Визначайте, хто може приєднатися, через білі списки; файл фракції лише задає команду.",
    ["skeleton.item.example_water.name"] = "Пляшка води",
    ["skeleton.item.example_water.description"] = "Звичайна пляшка води. Мінімальний робочий предмет, який можна скопіювати для власних.",
    ["skeleton.intro.title"] = "ШАБЛОННА СХЕМА",
    ["skeleton.intro.subtitle"] = "ЗАМІНІТЬ ЦЕ ВЛАСНИМ ВСТУПОМ",
})
