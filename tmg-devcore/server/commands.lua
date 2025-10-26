RegisterCommand("id", function(src)
    local license = nil
    for _, id in pairs(GetPlayerIdentifiers(src)) do if string.find(id, "license:") then license = id break end end
    if not license then return end
    local row = exports['tmg-devcore']:LoadPlayerByLicense(license)
    if row then
        TriggerClientEvent('chat:addMessage', src, { args = {"[TMG-DevCore]", "Your TMG ID: " .. tostring(row.tmg_id)} })
    end
end)
