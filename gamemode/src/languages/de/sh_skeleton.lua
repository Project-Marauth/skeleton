if ( !marauth.language:Wants("de") ) then return end

marauth.language:Register("de", {
    ["skeleton.class.citizen_unemployed.description"] = "Die Standardklasse der Bürger-Fraktion. Kopiere diese Datei, um Berufe hinzuzufügen; jede Klasse gehört zu genau einer Fraktion.",
    ["skeleton.faction.citizen.description"] = "Die Standardfraktion. Hier fangen alle an. Bürger haben keinen besonderen Zugang; sie sind die leere Leinwand, auf der dein Roleplay aufbaut.",
    ["skeleton.faction.staff.description"] = "Ein Beispiel für eine zweite, eingeschränkte Fraktion. Lege per Whitelist fest, wer beitreten darf; die Fraktionsdatei definiert nur das Team.",
    ["skeleton.item.example_water.name"] = "Wasserflasche",
    ["skeleton.item.example_water.description"] = "Eine einfache Flasche Wasser. Ein minimaler, funktionierender Gegenstand, den du als Vorlage für eigene kopieren kannst.",
    ["skeleton.intro.title"] = "SKELETT-SCHEMA",
    ["skeleton.intro.subtitle"] = "ERSETZE DIES DURCH DEIN EIGENES INTRO",
})
