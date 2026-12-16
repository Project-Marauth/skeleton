if ( !marauth.language:Wants("zh-cn") ) then return end

marauth.language:Register("zh-cn", {
    ["skeleton.class.citizen_unemployed.description"] = "公民阵营的默认职业。复制此文件即可添加职业；每个职业只属于一个阵营。",
    ["skeleton.faction.citizen.description"] = "默认阵营。所有人都从这里开始。公民没有特殊权限，是你搭建角色扮演的空白画布。",
    ["skeleton.faction.staff.description"] = "第二个受限阵营的示例。用白名单控制谁能加入；阵营文件只定义队伍。",
    ["skeleton.item.example_water.name"] = "一瓶水",
    ["skeleton.item.example_water.description"] = "一瓶普通的水。一个最简单的可用物品，可复制它来制作你自己的物品。",
    ["skeleton.intro.title"] = "骨架模式",
    ["skeleton.intro.subtitle"] = "请替换为你自己的开场",
})
