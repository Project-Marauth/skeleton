if ( !marauth.language:Wants("tr") ) then return end

marauth.language:Register("tr", {
    ["skeleton.class.citizen_unemployed.description"] = "Vatandaş fraksiyonunun varsayılan sınıfı. Meslek eklemek için bu dosyayı kopyalayın; her sınıf tam olarak bir fraksiyona aittir.",
    ["skeleton.faction.citizen.description"] = "Varsayılan fraksiyon. Herkes buradan başlar. Vatandaşların özel bir erişimi yoktur; rol yapınızın üzerine kurulduğu boş tuvaldir.",
    ["skeleton.faction.staff.description"] = "İkinci, kısıtlı bir fraksiyon örneği. Kimin katılabileceğini beyaz listelerle belirleyin; fraksiyon dosyası yalnızca takımı tanımlar.",
    ["skeleton.item.example_water.name"] = "Su şişesi",
    ["skeleton.item.example_water.description"] = "Sade bir şişe su. Kendi eşyalarınızı yapmak için kopyalayabileceğiniz en basit, çalışan eşya.",
    ["skeleton.intro.title"] = "İSKELET ŞEMA",
    ["skeleton.intro.subtitle"] = "BUNU KENDİ GİRİŞİNİZLE DEĞİŞTİRİN",
})
