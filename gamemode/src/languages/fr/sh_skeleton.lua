if ( !marauth.language:Wants("fr") ) then return end

marauth.language:Register("fr", {
    ["skeleton.class.citizen_unemployed.description"] = "La classe par défaut de la faction Citoyen. Copiez ce fichier pour ajouter des métiers ; chaque classe appartient à une seule faction.",
    ["skeleton.faction.citizen.description"] = "La faction par défaut. Tout le monde commence ici. Les citoyens n'ont aucun accès particulier ; ils sont la toile vierge de votre roleplay.",
    ["skeleton.faction.staff.description"] = "Exemple d'une seconde faction restreinte. Contrôlez qui peut la rejoindre avec des listes blanches ; le fichier de faction ne définit que l'équipe.",
    ["skeleton.item.example_water.name"] = "Bouteille d'eau",
    ["skeleton.item.example_water.description"] = "Une simple bouteille d'eau. Un objet minimal et fonctionnel à copier pour créer les vôtres.",
    ["skeleton.intro.title"] = "SCHÉMA DE BASE",
    ["skeleton.intro.subtitle"] = "REMPLACEZ CECI PAR VOTRE PROPRE INTRODUCTION",
})
