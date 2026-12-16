marauth.command:Add("welcome", {
    displayName = "@welcome.command.name",
    description = "@welcome.command.description",
    category = "@command.category.general",
    OnRun = function(def, caller)
        return marauth.skeleton.welcome:GetMessage(caller)
    end,
})
