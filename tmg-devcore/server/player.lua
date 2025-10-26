AddEventHandler('playerConnecting', function(name, setKickReason, deferrals)
    deferrals.defer()
    local src = source
    deferrals.update("Loading TMG-DevCore player data...")

    local license = nil
    for _, id in pairs(GetPlayerIdentifiers(src)) do
        if string.find(id, "license:") then license = id break end
    end

    if not license then
        deferrals.done("No license identifier found. Connect with a valid account.")
        return
    end

    local playerRow = exports['tmg-devcore']:LoadPlayerByLicense(license, name)
    if playerRow then
        deferrals.update("Welcome back, " .. (playerRow.name or name))
        deferrals.done()
    else
        deferrals.done("Failed to load player data.")
    end
end)

AddEventHandler('playerDropped', function(reason)
    local src = source
    local license = nil
    for _, id in pairs(GetPlayerIdentifiers(src)) do
        if string.find(id, "license:") then license = id break end
    end
    if license then
        exports['tmg-devcore']:SavePlayerByLicense(license)
        print("[TMG-DEVCORE] Saved player on disconnect: " .. tostring(license))
    end
end)
