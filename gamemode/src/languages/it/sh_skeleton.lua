if ( !marauth.language:Wants("it") ) then return end

marauth.language:Register("it", {
    ["skeleton.class.citizen_unemployed.description"] = "La classe predefinita della fazione Cittadino. Copia questo file per aggiungere lavori; ogni classe appartiene a una sola fazione.",
    ["skeleton.faction.citizen.description"] = "La fazione predefinita. Tutti iniziano qui. I cittadini non hanno accessi speciali; sono la tela bianca su cui costruire il tuo roleplay.",
    ["skeleton.faction.staff.description"] = "Un esempio di seconda fazione con accesso limitato. Decidi chi può entrare con le whitelist; il file della fazione definisce solo la squadra.",
    ["skeleton.item.example_water.name"] = "Bottiglia d'acqua",
    ["skeleton.item.example_water.description"] = "Una semplice bottiglia d'acqua. Un oggetto minimo e funzionante da copiare per crearne di tuoi.",
    ["skeleton.intro.title"] = "SCHEMA BASE",
    ["skeleton.intro.subtitle"] = "SOSTITUISCI CON LA TUA INTRODUZIONE",
})
