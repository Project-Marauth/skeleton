marauth.command:Add("welcome", {
    displayName = "Welcome",
    description = "Shows the server's welcome message again.",
    category = "General",
    OnRun = function(def, caller)
        return marauth.skeleton.welcome:GetMessage(caller)
    end,
})
