local QBCore = exports['qb-core']:GetCoreObject()

-- Eventos

RegisterNetEvent('mt-farm:server:BuyFertilizer', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_fertilizer'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.FertilizerPrice
    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyShovel', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_shovel'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.ShovelPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyParingKnife', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_paring_knife'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.ParingKnifePrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyTomato', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_tomato'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.TomatoSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyWheat', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_wheat'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.WheatSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyPotatoes', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_potato'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.PotatoSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyCucumber', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_cucumber'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.CucumberSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyCorn', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_corn'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.CornSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyOnion', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_onion'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.OnionSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyCabbage', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_cabbage'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.CabbageSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyLettuce', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_lettuce'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.LettuceSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyCarrot', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_carrot'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.CarrotSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyBeet', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_beet'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.BeetSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyTurnip', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_turnip'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.TurnipSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyMushroom', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_mushroom'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.MushroomSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyHotPepper', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_hotpepper'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.HotPepperSeedPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyWateringCan', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_wateringcan'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.WateringCanPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:BuyScissors', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_scissors'
    local dinheiro = 'bank'
    local quantidade = 1
    local preco = Config.ScissorsPrice

    if Player.Functions.RemoveMoney(dinheiro, preco) then
        Player.Functions.AddItem(item, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
    end
end)

RegisterNetEvent('mt-farm:server:FillWateringCan', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local farm_regador = Player.Functions.GetItemByName('farm_wateringcan')
    local item = 'farm_wateringcan'
    local item2 = 'farm_full_wateringcan'
    local quantidade = 1

    if farm_regador ~= nil then

        Player.Functions.RemoveItem(item, quantidade)
        Player.Functions.AddItem(item2, quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item2], "remove", quantidade)
    else
        TriggerClientEvent("QBCore:Notify", src, "You need a empty water can...", "error")
    end
end)

-- Items

QBCore.Functions.CreateUseableItem('farm_wheat', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_wheat') 
end)

QBCore.Functions.CreateUseableItem('farm_tomato', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_tomato') 
end)

QBCore.Functions.CreateUseableItem('farm_potato', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_potato') 
end)

QBCore.Functions.CreateUseableItem('farm_turnip', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_turnip') 
end)

QBCore.Functions.CreateUseableItem('farm_onion', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_onion') 
end)

QBCore.Functions.CreateUseableItem('farm_cabbage', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_cabbage') 
end)

QBCore.Functions.CreateUseableItem('farm_lettuce', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_lettuce') 
end)

QBCore.Functions.CreateUseableItem('farm_carrot', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_carrot') 
end)

QBCore.Functions.CreateUseableItem('farm_cucumber', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_cucumber') 
end)

QBCore.Functions.CreateUseableItem('farm_mushroom', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_mushroom') 
end)

QBCore.Functions.CreateUseableItem('farm_hotpepper', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_hotpepper') 
end)

QBCore.Functions.CreateUseableItem('farm_corn', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_corn') 
end)

QBCore.Functions.CreateUseableItem('farm_beet', function(source, item)
    TriggerClientEvent("mt-farm:client:startPlanting", source, 'farm_beet') 
end)

QBCore.Functions.CreateUseableItem('flour_bag', function(source, item)
    TriggerClientEvent("mt-farm:client:OpenFlourBag", source, 'flour_bag') 
end)

QBCore.Functions.CreateUseableItem('egg_carton', function(source, item)
    TriggerClientEvent("mt-farm:client:OpenEggCarton", source, 'egg_carton') 
end)

QBCore.Functions.CreateUseableItem("farm_wateringcan", function(source, item)
    TriggerClientEvent('cain-farming:client:OpenFillWaterMenu', source) 
end)

RegisterNetEvent('cain-farming:server:GetFullWateringCan', function(netId)
   
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if Player.Functions.RemoveItem("farm_wateringcan", 1, false) and Player.Functions.RemoveItem("water_bottle", 1, false) then
        TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items["farm_wateringcan"], 'remove', 1)
        TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items["water_bottle"], 'remove', 1)
        TriggerClientEvent('QBCore:Notify', src, "You've filled a watering can!", 'success', 2500)
        Player.Functions.AddItem("farm_full_wateringcan", 1, false)
        TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items["farm_full_wateringcan"], 'add', 1)
    end
end)

-- Plantas

CreateThread(function()
    updatePlants()
end)

function updatePlants()
    SetTimeout(Config.GrowRate * 1000, function()
        updatePlants()
    end)
    --DEAD PLANTS
    MySQL.query("SELECT id FROM player_plants WHERE (water <= 0 OR food <= 0)",{},function(id)
        for _, v in ipairs(id) do
            MySQL.update('DELETE FROM player_plants WHERE id = ?', {v.id}, function()
                TriggerClientEvent("mt-farm:client:DeleteEntity", -1, v.id)  
            end)
        end
    end)
    -- ALIVE PLANT REDUCTION
    MySQL.update("UPDATE `player_plants` SET `stage`=`stage` + (0.01 * `rate`) , `food` = `food` - (0.02 * `rate`), `water` = `water` -  (0.02 * `rate`) WHERE water > 0 OR food > 0",{},
    function()
        TriggerClientEvent("mt-farm:client:growthUpdate", -1)
    end)
    -- GROW PLANTS
    MySQL.query("SELECT id, stage FROM player_plants WHERE (stage >= 30 AND stage <= 31) OR (stage >= 80 AND stage <= 81)",{},
    function(info)
        for _, v in ipairs(info) do
            TriggerClientEvent("mt-farm:client:growPlant", -1, v.id, v.stage)
        end
    end)
end

function addPlant(seed, coords, id)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local zone = nil
    MySQL.insert('INSERT INTO player_plants (coords, seed, stage, rate, water, food) VALUES (?, ?, ?, ?, ?, ?)',{
        json.encode({x = coords[1], y = coords[2], z = coords[3]}),
        seed,
        0,
        10,
        10,
        10
    },function(id)
        TriggerClientEvent("mt-farm:client:addPlant", -1, seed, coords, id)
    end)
end

RegisterNetEvent("mt-farm:server:addPlantToDatabase",function(seed, coords)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    addPlant(seed, coords, src)
    Player.Functions.RemoveItem(seed, 1)
	TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[seed], "remove", 1)
end)

RegisterNetEvent("mt-farm:server:deletePlant",function(id)
    MySQL.update('DELETE FROM player_plants WHERE id = ?', {id})
    TriggerClientEvent('mt-farm:client:massDeletePlant', -1, id)
end)

RegisterNetEvent("mt-farm:server:updatePlant",function(id, info)
    MySQL.update('UPDATE player_plants SET stage = ?, rate = ?, food = ?, water = ? WHERE id = ?',{info.stage, info.rate, info.food, info.water, id})
end)

QBCore.Functions.CreateCallback("mt-farm:server:getInfo",function(source, cb)
    MySQL.query('SELECT * FROM player_plants WHERE 1',{}, function(infoPlants)
        local plants = {}
        for _, v in ipairs(infoPlants) do
            local coords = json.decode(v.coords) or {x = 0, y = 0, z = 0}
            local data = {stage = v.stage, rate = v.rate, water = v.water, food = v.food} 
            coords = vector3(coords.x, coords.y, coords.z)
            plants[v.id] = {seed = v.seed, coords = coords, info = data}
        end
        cb(plants)
    end)
end)

QBCore.Functions.CreateCallback("mt-farm:server:getPlant",function(source, cb, id)
    MySQL.query("SELECT stage,seed,rate,food,water FROM player_plants WHERE id = @id LIMIT 1",{["@id"] = id},function(info)
        local data = {stage = info[1].stage, rate = info[1].rate, water = info[1].water, food = info[1].food, seed = info[1].seed}
        cb(data)
    end)
end)

RegisterNetEvent("mt-farm:server:addFood", function(seed, info)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src) 
    local amount = 3 * tonumber(info.stage) / 100
    local semente = seed
    local quantidade = Config.PlantAlimentsQuantity
    
    if semente == 'farm_wheat' then
        Player.Functions.AddItem('farm_wheat_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_wheat_harvested'], "add", quantidade)
    elseif semente == 'farm_tomato' then
        Player.Functions.AddItem('farm_tomato_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_tomato_harvested'], "add", quantidade)
    elseif semente == 'farm_turnip' then
        Player.Functions.AddItem('farm_turnip_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_turnip_harvested'], "add", quantidade)
    elseif semente == 'farm_potato' then
        Player.Functions.AddItem('farm_potato_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_potato_harvested'], "add", quantidade)
    elseif semente == 'farm_cucumber' then
        Player.Functions.AddItem('farm_cucumber_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_cucumber_harvested'], "add", quantidade)
    elseif semente == 'farm_onion' then
        Player.Functions.AddItem('farm_onion_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_onion_harvested'], "add", quantidade)
    elseif semente == 'farm_cabbage' then
        Player.Functions.AddItem('farm_cabbage_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_cabbage_harvested'], "add", quantidade)
    elseif semente == 'farm_lettuce' then
        Player.Functions.AddItem('farm_lettuce_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_lettuce_harvested'], "add", quantidade)
    elseif semente == 'farm_carrot' then
        Player.Functions.AddItem('farm_carrot_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_carrot_harvested'], "add", quantidade)
    elseif semente == 'farm_mushroom' then
        Player.Functions.AddItem('farm_mushroom_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_mushroom_harvested'], "add", quantidade)
    elseif semente == 'farm_hotpepper' then
        Player.Functions.AddItem('farm_hotpepper_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_hotpepper_harvested'], "add", quantidade)
    elseif semente == 'farm_corn' then
        Player.Functions.AddItem('farm_corn_harvested', quantidade)
        TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items['farm_corn_harvested'], "add", quantidade)
    end
end)

-- Ordenhar Vacas

RegisterNetEvent('mt-farm:server:MilkingCows', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local Item = 'farm_milk'
    local quantidade = Config.MilkQuantity

    Player.Functions.AddItem(Item, quantidade)
    TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[Item], "add", quantidade)
end)

-- Processo

RegisterNetEvent('mt-farm:server:ProcessTomato', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_tomato_harvested'
    local item2 = 'farm_juice_tomato'
    local quantidade = 1
    local GetItem = Player.Functions.GetItemByName(item)
    if GetItem ~= nil then

        if GetItem.amount >= 1 then
            Player.Functions.RemoveItem(item, quantidade)
            Player.Functions.AddItem(item2, quantidade)
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        else
            TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
        end
    else
        TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
    end
end)

RegisterNetEvent('mt-farm:server:ProcessWheat', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_wheat_harvested'
    local item2 = 'farm_flour'
    local quantidade = 1
    local GetItem = Player.Functions.GetItemByName(item)
    if GetItem ~= nil then

        if GetItem.amount >= 1 then
            Player.Functions.RemoveItem(item, quantidade)
            Player.Functions.AddItem(item2, quantidade)
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        else
            TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
        end
    else
        TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
    end
end)

RegisterNetEvent('mt-farm:server:ProcessOranges', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_orange'
    local item2 = 'farm_juice_orange'
    local quantidade = 1
    local GetItem = Player.Functions.GetItemByName(item)
    if GetItem ~= nil then

        if GetItem.amount >= 1 then
            Player.Functions.RemoveItem(item, quantidade)
            Player.Functions.AddItem(item2, quantidade)
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        else
            TriggerClientEvent("QBCore:Notify", src, "You do not have the rigth items...", "error")
        end
    else
        TriggerClientEvent("QBCore:Notify", src, "You do not have the rigth items...", "error")
    end
end)

RegisterNetEvent('mt-farm:server:ProcessPeach', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_peach'
    local item2 = 'farm_juice_peach'
    local quantidade = 1
    local GetItem = Player.Functions.GetItemByName(item)
    if GetItem ~= nil then

        if GetItem.amount >= 1 then
            Player.Functions.RemoveItem(item, quantidade)
            Player.Functions.AddItem(item2, quantidade)
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        else
            TriggerClientEvent("QBCore:Notify", src, "You do not have the rigth items...", "error")
        end
    else
        TriggerClientEvent("QBCore:Notify", src, "You do not have the rigth items...", "error")
    end
end)

RegisterNetEvent('mt-farm:server:ProcessApple', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_apple'
    local item2 = 'farm_juice_apple'
    local quantidade = 1
    local GetItem = Player.Functions.GetItemByName(item)
    if GetItem ~= nil then

        if GetItem.amount >= 1 then
            Player.Functions.RemoveItem(item, quantidade)
            Player.Functions.AddItem(item2, quantidade)
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        else
            TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
        end
    else
        TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
    end
end)

RegisterNetEvent('mt-farm:server:ProcessMango', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_mango'
    local item2 = 'farm_juice_mango'
    local quantidade = 1
    local GetItem = Player.Functions.GetItemByName(item)
    if GetItem ~= nil then

        if GetItem.amount >= 1 then
            Player.Functions.RemoveItem(item, quantidade)
            Player.Functions.AddItem(item2, quantidade)
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        else
            TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
        end
    else
        TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
    end
end)

RegisterNetEvent('mt-farm:server:ProcessPear', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_pear'
    local item2 = 'farm_juice_pear'
    local quantidade = 1
    local GetItem = Player.Functions.GetItemByName(item)
    if GetItem ~= nil then

        if GetItem.amount >= 1 then
            Player.Functions.RemoveItem(item, quantidade)
            Player.Functions.AddItem(item2, quantidade)
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        else
            TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
        end
    else
        TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
    end
end)

RegisterNetEvent('mt-farm:server:ProcessLemon', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    local item = 'farm_lemon'
    local item2 = 'farm_juice_lemon'
    local quantidade = 1
    local GetItem = Player.Functions.GetItemByName(item)
    if GetItem ~= nil then

        if GetItem.amount >= 1 then
            Player.Functions.RemoveItem(item, quantidade)
            Player.Functions.AddItem(item2, quantidade)
            TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[item], "add", quantidade)
        else
            TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
        end
    else
        TriggerClientEvent("QBCore:Notify", src, "You do not have the right items...", "error")
    end
end)

-- venda

local ItemList = {
    ["farm_wheat_harvested"] =  Config.WheatPrice,
    ["farm_potato_harvested"] =  Config.PotatoPrice,
    ["farm_cucumber_harvested"] =  Config.CucumberPrice,
    ["farm_onion_harvested"] =  Config.OnionPrice,
    ["farm_cabbage_harvested"] =  Config.CabbagePrice,
    ["farm_lettuce_harvested"] =  Config.LettucePrice,
    ["farm_carrot_harvested"] =  Config.CarrotPrice,
    ["farm_beet_harvested"] =  Config.BeetPrice,
    ["farm_turnip_harvested"] =  Config.TurnipPrice,
    ["farm_mushroom_harvested"] =  Config.MushroomsPrice,
    ["farm_hotpepper_harvested"] =  Config.HotPepperPrice,
    ["farm_corn_harvested"] =  Config.CornPrice,
    ["farm_tomato_harvested"] =  Config.CornPrice,
}

RegisterNetEvent('mt-farm:server:SellAll', function()
    local src = source
    local price = 0
    local Player = QBCore.Functions.GetPlayer(src)
    if Player.PlayerData.items ~= nil and next(Player.PlayerData.items) ~= nil then
        for k, v in pairs(Player.PlayerData.items) do
            if Player.PlayerData.items[k] ~= nil then
                if ItemList[Player.PlayerData.items[k].name] ~= nil then
                    price = price + (ItemList[Player.PlayerData.items[k].name] * Player.PlayerData.items[k].amount)
                    Player.Functions.RemoveItem(Player.PlayerData.items[k].name, Player.PlayerData.items[k].amount, k)
                    TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[Player.PlayerData.items[k].name], "remove", Player.PlayerData.items[k].amount)
                end
            end
        end
        if price ~= 0 then
            Player.Functions.AddMoney("cash", price)
            TriggerClientEvent('QBCore:Notify', src, "You sell some food for $"..price)
        else
            TriggerClientEvent('QBCore:Notify', src, "You do not have any harvested goods to sell.")
        end
    else 
		TriggerClientEvent('QBCore:Notify', src, "You dont/'t have anything to sell..")
	end
end)

RegisterNetEvent('mt-farm:server:AddItem', function(ItemName, ItemAmount)
    local Player = QBCore.Functions.GetPlayer(source)

    Player.Functions.AddItem(ItemName, ItemAmount)
    TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[ItemName], "add", ItemAmount)
end)

RegisterNetEvent('mt-farm:server:RemoveItem', function(ItemName, ItemAmount)
    local Player = QBCore.Functions.GetPlayer(source)

    Player.Functions.RemoveItem(ItemName, ItemAmount)
    TriggerClientEvent('inventory:client:ItemBox', source, QBCore.Shared.Items[ItemName], "remove", ItemAmount)
end)


QBCore.Functions.CreateCallback('mt-farm:server:CheckItem', function(source, cb, item)
    local Player = QBCore.Functions.GetPlayer(source)

    if Player.Functions.GetItemByName(item) then
        cb(true)
    else
        cb(false)
    end
end)

