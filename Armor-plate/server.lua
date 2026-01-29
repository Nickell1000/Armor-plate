local QBCore = exports['qb-core']:GetCoreObject()

-- Normale Platte
QBCore.Functions.CreateUseableItem('platte', function(source)
    local Player = QBCore.Functions.GetPlayer(source)
    if Player then
        Player.Functions.RemoveItem('platte', 1)
        TriggerClientEvent('nickell:usePlatte', source)
    end
end)

-- Schwere Platte
QBCore.Functions.CreateUseableItem('schwere_platte', function(source)
    local Player = QBCore.Functions.GetPlayer(source)
    if Player then
        Player.Functions.RemoveItem('schwere_platte', 1)
        TriggerClientEvent('nickell:useSchwerePlatte', source)
    end
end)
