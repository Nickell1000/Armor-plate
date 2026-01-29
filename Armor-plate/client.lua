local QBCore = exports['qb-core']:GetCoreObject()

-- NORMALE PLATTE (+25)
RegisterNetEvent('nickell:usePlatte', function()
    local ped = PlayerPedId()
    local armor = GetPedArmour(ped)

    if armor >= 100 then
        QBCore.Functions.Notify("Du hast bereits volle Rüstung!", "error")
        return
    end

    QBCore.Functions.Progressbar("use_armor_plate", "Rüstung anlegen...", 5000, false, true, {
        disableMovement = false,
        disableCarMovement = false,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        local newArmor = armor + 25
        if newArmor > 100 then newArmor = 100 end
        SetPedArmour(ped, newArmor)
        QBCore.Functions.Notify("Du hast 25 Rüstung erhalten! ("..newArmor.."/100)", "success")
    end, function()
        QBCore.Functions.Notify("Abgebrochen!", "error")
    end)
end)

-- SCHWERE PLATTE (+50)
RegisterNetEvent('nickell:useSchwerePlatte', function()
    local ped = PlayerPedId()
    local armor = GetPedArmour(ped)

    if armor >= 100 then
        QBCore.Functions.Notify("Du hast bereits volle Rüstung!", "error")
        return
    end

    QBCore.Functions.Progressbar("use_heavy_armor_plate", "Schwere Rüstung anlegen...", 5000, false, true, {
        disableMovement = false,
        disableCarMovement = false,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        local newArmor = armor + 50
        if newArmor > 100 then newArmor = 100 end
        SetPedArmour(ped, newArmor)
        QBCore.Functions.Notify("Du hast 50 Rüstung erhalten! ("..newArmor.."/100)", "success")
    end, function()
        QBCore.Functions.Notify("Abgebrochen!", "error")
    end)
end)
