if ( !marauth.language:Wants("pl") ) then return end

marauth.language:Register("pl", {
    ["skeleton.class.citizen_unemployed.description"] = "Domyślna klasa frakcji Obywatel. Skopiuj ten plik, aby dodać zawody; każda klasa należy do dokładnie jednej frakcji.",
    ["skeleton.faction.citizen.description"] = "Domyślna frakcja. Tu zaczyna każdy. Obywatele nie mają specjalnego dostępu; to czyste płótno, na którym budujesz swój roleplay.",
    ["skeleton.faction.staff.description"] = "Przykład drugiej, ograniczonej frakcji. Decyduj, kto może dołączyć, za pomocą białych list; plik frakcji definiuje tylko drużynę.",
    ["skeleton.item.example_water.name"] = "Butelka wody",
    ["skeleton.item.example_water.description"] = "Zwykła butelka wody. Minimalny, działający przedmiot, który możesz skopiować, aby tworzyć własne.",
    ["skeleton.intro.title"] = "SZKIELET SCHEMATU",
    ["skeleton.intro.subtitle"] = "ZASTĄP TO WŁASNYM WSTĘPEM",
})
