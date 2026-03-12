local QBCore = exports['qb-core']:GetCoreObject()
local spawnedPlants = 0
local FarmPlants = {}
local wheatPed = nil
local sellPed = nil
local bucketZone = nil
local farmshopPed = nil
local islandfarmshopPed = nil
local islandsellPed = nil

-- Shop

RegisterNetEvent('mt-farm:client:MenuShop', function(data)
    exports['qb-menu']:openMenu({
        {
            header = "Farm shop",
            isMenuHeader = true,
        },
        {
            header = "< Close Menu",
            params = {
                event = "qb-menu:closeMenu",
            }
        },
        {
            header = "Buy Accessories",
            txt = "",
            params = {
                event = "mt-farm:client:MenuAccessories",
            }
        },
        {
            header = "Buy Seeds",
            txt = "",
            params = {
                event = "mt-farm:client:MenuSeeds",
            }
        },
    })
end)

RegisterNetEvent('mt-farm:client:MenuAccessories', function(data)
    exports['qb-menu']:openMenu({
        {
            header = "Farm shop - Accessories",
            isMenuHeader = true,
        },
        {
            header = "< Back",
            params = {
                event = "mt-farm:client:MenuShop",
            }
        },
        {
            header = "Buy Fertilizer",
            txt = "Price: "..tostring(Config.FertilizerPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyFertilizer",
            }
        },
        {
            header = "Buy Empty Water Can",
            txt = "Price: "..tostring(Config.WateringCanPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyWateringCan",
            }
        },
        {
            header = "Buy Shovel",
            txt = "Price: "..tostring(Config.ShovelPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyShovel",
            }
        },
        {
            header = "Buy Scissors",
            txt = "Price: "..tostring(Config.ScissorsPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyScissors",
            }
        },
        {
            header = "Buy Paring Knife",
            txt = "Price: "..tostring(Config.ParingKnifePrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyParingKnife",
            }
        },
    })
end)

RegisterNetEvent('mt-farm:client:MenuSeeds', function()
    exports['qb-menu']:openMenu({
        {
            header = "Farm shop - Seeds",
            isMenuHeader = true,
        },
        {
            header = "< Back",
            params = {
                event = "mt-farm:client:MenuShop",
            }
        },
        {
            header = "Buy Tomato Seeds",
            txt = "Price: "..tostring(Config.TomatoSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyTomato",
            }
        },
        {
            header = "Buy Wheat Seeds",
            txt = "Price: "..tostring(Config.WheatSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyWheat",
            }
        },
        {
            header = "Buy Potato Seeds",
            txt = "Price: "..tostring(Config.PotatoSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyPotatoes",
            }
        },
        {
            header = "Buy Cucumber Seeds",
            txt = "Price: "..tostring(Config.CucumberSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyCucumber",
            }
        },
        {
            header = "Buy Onion Seeds",
            txt = "Price: "..tostring(Config.OnionSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyOnion",
            }
        },
        {
            header = "Buy Cabbage Seeds",
            txt = "Price: "..tostring(Config.CabbageSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyCabbage",
            }
        },
        {
            header = "Buy Lettuce Seeds",
            txt = "Price: "..tostring(Config.LettuceSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyLettuce",
            }
        },
        {
            header = "Buy Carrot Seeds",
            txt = "Price: "..tostring(Config.CarrotSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyCarrot",
            }
        },
        {
            header = "Buy Beet Seeds",
            txt = "Price: "..tostring(Config.BeetSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyBeet",
            }
        },
        {
            header = "Buy Turnip Seeds",
            txt = "Price: "..tostring(Config.TurnipSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyTurnip",
            }
        },
        {
            header = "Buy Mushroom Seeds",
            txt = "Price: "..tostring(Config.MushroomSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyMushroom",
            }
        },
        {
            header = "Buy Hot Pepper Seeds",
            txt = "Price: "..tostring(Config.HotPepperSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyHotPepper",
            }
        },
        {
            header = "Buy Corn Seeds",
            txt = "Price: "..tostring(Config.CornSeedPrice).."$ per 1",
            params = {
                event = "mt-farm:client:BuyCorn",
            }
        },
    })
end)

RegisterNetEvent('mt-farm:client:BuyFertilizer', function()
    TriggerServerEvent('mt-farm:server:BuyFertilizer')
    TriggerEvent('mt-farm:client:MenuAccessories')
end)

RegisterNetEvent('mt-farm:client:BuyTomato', function()
    TriggerServerEvent('mt-farm:server:BuyTomato')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyWheat', function()
    TriggerServerEvent('mt-farm:server:BuyWheat')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyPotatoes', function()
    TriggerServerEvent('mt-farm:server:BuyPotatoes')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyCucumber', function()
    TriggerServerEvent('mt-farm:server:BuyCucumber')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyCorn', function()
    TriggerServerEvent('mt-farm:server:BuyCorn')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyOnion', function()
    TriggerServerEvent('mt-farm:server:BuyOnion')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyCabbage', function()
    TriggerServerEvent('mt-farm:server:BuyCabbage')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyLettuce', function()
    TriggerServerEvent('mt-farm:server:BuyLettuce')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyCarrot', function()
    TriggerServerEvent('mt-farm:server:BuyCarrot')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyBeet', function()
    TriggerServerEvent('mt-farm:server:BuyBeet')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyTurnip', function()
    TriggerServerEvent('mt-farm:server:BuyTurnip')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyMushroom', function()
    TriggerServerEvent('mt-farm:server:BuyMushroom')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyHotPepper', function()
    TriggerServerEvent('mt-farm:server:BuyHotPepper')
    TriggerEvent('mt-farm:client:MenuSeeds')
end)

RegisterNetEvent('mt-farm:client:BuyWateringCan', function()
    TriggerServerEvent('mt-farm:server:BuyWateringCan')
    TriggerEvent('mt-farm:client:MenuAccessories')
end)

RegisterNetEvent('mt-farm:client:BuyShovel', function()
    TriggerServerEvent('mt-farm:server:BuyShovel')
    TriggerEvent('mt-farm:client:MenuAccessories')
end)

RegisterNetEvent('mt-farm:client:BuyScissors', function()
    TriggerServerEvent('mt-farm:server:BuyScissors')
    TriggerEvent('mt-farm:client:MenuAccessories')
end)

RegisterNetEvent('mt-farm:client:BuyParingKnife', function()
    TriggerServerEvent('mt-farm:server:BuyParingKnife')
    TriggerEvent('mt-farm:client:MenuAccessories')
end)



RegisterNetEvent('mt-farm:client:FillWateringCan', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"mechanic3"})
    QBCore.Functions.Progressbar('name_here', 'FILLING WATER CAN...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:FillWateringCan')
    end)
end)

RegisterNetEvent('mt-farm:client:FillWaterCan', function()
    local ped = PlayerPedId()
    if IsEntityInWater(ped) then
        TriggerEvent('animations:client:EmoteCommandStart', {"mechanic3"})
        QBCore.Functions.Progressbar('name_here', 'FILLING WATER CAN...', 5000, false, true, {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
            }, {}, {}, {}, function()
            TriggerEvent('animations:client:EmoteCommandStart', {"c"})
            TriggerServerEvent('mt-farm:server:FillWateringCan')
        end)
    else
        QBCore.Functions.Notify("Need to fill from a source of water.", "error")
    end
end)

-- Threads
local function cleanUp()
    if wheatPed then
        DeletePed(wheatPed)
        wheatPed = nil
    end
    if sellPed then
        DeletePed(sellPed)
        sellPed = nil
    end
    if farmshopPed then
        DeletePed(farmshopPed)
        farmshopPed = nil
    end
    if islandfarmshopPed then
        DeletePed(islandfarmshopPed)
        islandfarmshopPed = nil
    end
    if islandsellPed then
        DeletePed(islandsellPed)
        islandsellPed = nil
    end
end


local function createPeds()
    CreateThread(function()
        RequestModel('a_m_m_farmer_01')
          while not HasModelLoaded('a_m_m_farmer_01') do
          Wait(1)
        end
          farmshopPed = CreatePed(2, 'a_m_m_farmer_01', Config.ShopPed, false, false)
          SetPedFleeAttributes(farmshopPed, 0, 0)
          SetPedDiesWhenInjured(farmshopPed, false)
          TaskStartScenarioInPlace(farmshopPed, "missheistdockssetup1clipboard@base", 0, true)
          SetPedKeepTask(farmshopPed, true)
          SetBlockingOfNonTemporaryEvents(farmshopPed, true)
          SetEntityInvincible(farmshopPed, true)
          FreezeEntityPosition(farmshopPed, true)
    
        exports['qb-target']:AddTargetEntity(farmshopPed, {
            options = {
                {
                    event = "mt-farm:client:MenuShop",
                    icon = "fas fa-farm",
                    label = "Talk to Farmer",
                },
            },
            distance = 1.5
        })
    end)

    CreateThread(function()
        RequestModel('a_m_m_farmer_01')
          while not HasModelLoaded('a_m_m_farmer_01') do
          Wait(1)
        end
          islandfarmshopPed = CreatePed(2, 'a_m_m_farmer_01', Config.IslandShopPed, false, false)
          SetPedFleeAttributes(islandfarmshopPed, 0, 0)
          SetPedDiesWhenInjured(islandfarmshopPed, false)
          TaskStartScenarioInPlace(islandfarmshopPed, "missheistdockssetup1clipboard@base", 0, true)
          SetPedKeepTask(islandfarmshopPed, true)
          SetBlockingOfNonTemporaryEvents(islandfarmshopPed, true)
          SetEntityInvincible(islandfarmshopPed, true)
          FreezeEntityPosition(islandfarmshopPed, true)
    
        exports['qb-target']:AddTargetEntity(islandfarmshopPed, {
            options = {
                {
                    event = "mt-farm:client:MenuShop",
                    icon = "fas fa-farm",
                    label = "Talk to Farmer",
                },
            },
            distance = 1.5
        })
    end)

    local farmerHash = GetHashKey('a_m_m_farmer_01')
    RequestModel(farmerHash)
      while not HasModelLoaded(farmerHash) do
      Wait(1)
    end
    Citizen.CreateThread(function()
        wheatPed = exports['rep-talkNPC']:CreateNPC({
            npc = 'a_m_m_farmer_01',
            coords = Config.FlourPed,
            heading = Config.FlourPed.w,
            name = "Johnny O'Toole",
            animScenario = "WORLD_HUMAN_CLIPBOARD",
            tag = "Breast Man",
            color = "#339A00",
            startMSG = 'Ow\'s she going today then?'
        }, {
            [1] = {
                label = "I need to grind some wheat",
                shouldClose = false,
                action = function()
                    
                    exports['rep-talkNPC']:changeDialog("How much wheat you got?",
                        {
                            [1] = {
                                label = "1 Wheat.",
                                shouldClose = false,
                                action = function()
                                    if QBCore.Functions.HasItem("farm_wheat_harvested", 1) then
                                        TriggerEvent('rep-talkNPC:client:close')
                                        QBCore.Functions.Progressbar('grinding_wheat', 'PROCESSING WHEAT...', 3000*1, false, true, {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        }, { }, {}, {}, function()  
                                        TriggerServerEvent("mt-farm:server:RemoveItem", "farm_wheat_harvested", 1)
                                        TriggerServerEvent("mt-farm:server:AddItem", "farm_flour", 1*Config.WheatConversion)
                                        end)
                                    else
                                        exports['rep-talkNPC']:updateMessage("Looks like you don't have 1 wheat on you.")
                                    end
                                end
                            },
                            [2] = {
                                label = "5 Wheat.",
                                shouldClose = false,
                                action = function()
                                    if QBCore.Functions.HasItem("farm_wheat_harvested", 5) then
                                        TriggerEvent('rep-talkNPC:client:close')
                                        QBCore.Functions.Progressbar('grinding_wheat', 'PROCESSING WHEAT...', 3000*5, false, true, {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        }, { }, {}, {}, function()
                                        TriggerServerEvent("mt-farm:server:RemoveItem", "farm_wheat_harvested", 5)
                                        TriggerServerEvent("mt-farm:server:AddItem", "farm_flour", 5*Config.WheatConversion)
                                        end)
                                    else
                                        exports['rep-talkNPC']:updateMessage("Looks like you don't have 5 wheat on you.")
                                    end
                                end
                            },
                            [3] = {
                                label = "10 Wheat.",
                                shouldClose = false,
                                action = function()
                                    if QBCore.Functions.HasItem("farm_wheat_harvested", 10) then
                                        TriggerEvent('rep-talkNPC:client:close')
                                        QBCore.Functions.Progressbar('grinding_wheat', 'PROCESSING WHEAT...', 3000*10, false, true, {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        }, { }, {}, {}, function()
                                        TriggerServerEvent("mt-farm:server:RemoveItem", "farm_wheat_harvested", 10)
                                        TriggerServerEvent("mt-farm:server:AddItem", "farm_flour", 10*Config.WheatConversion)
                                        end)
                                    else
                                        exports['rep-talkNPC']:updateMessage("Looks like you don't have 10 wheat on you.")
                                    end
                                end
                            },
                            [4] = {
                                label = "25 Wheat.",
                                shouldClose = false,
                                action = function()
                                    if QBCore.Functions.HasItem("farm_wheat_harvested", 25) then
                                        TriggerEvent('rep-talkNPC:client:close')
                                        QBCore.Functions.Progressbar('grinding_wheat', 'PROCESSING WHEAT...', 3000*25, false, true, {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        }, { }, {}, {}, function()
                                        TriggerServerEvent("mt-farm:server:RemoveItem", "farm_wheat_harvested", 25)
                                        TriggerServerEvent("mt-farm:server:AddItem", "farm_flour", 25*Config.WheatConversion)
                                        end)
                                    else
                                        exports['rep-talkNPC']:updateMessage("Looks like you don't have 25 wheat on you.")
                                    end
                                end
                            },
                            [5] = {
                                label = "Never mind.",
                                shouldClose = false,
                                action = function()
                                    TriggerEvent('rep-talkNPC:client:close')
                                end
                            },
                        })
                end
            },
            [2] = {
                label = "I need to grind some corn",
                shouldClose = false,
                action = function()
                    
                    exports['rep-talkNPC']:changeDialog("How much corn you got?",
                        {
                            [1] = {
                                label = "1 Corn.",
                                shouldClose = false,
                                action = function()
                                    if QBCore.Functions.HasItem("farm_wheat_harvested", 1) then
                                        TriggerEvent('rep-talkNPC:client:close')
                                        QBCore.Functions.Progressbar('grinding_corn', 'PROCESSING CORN...', 3000*1, false, true, {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        }, { }, {}, {}, function()  
                                        TriggerServerEvent("mt-farm:server:RemoveItem", "farm_corn_harvested", 1)
                                        TriggerServerEvent("mt-farm:server:AddItem", "farm_cornmeal", 1*Config.CornConversion)
                                        end)
                                    else
                                        exports['rep-talkNPC']:updateMessage("Looks like you don't have 1 corn on you.")
                                    end
                                end
                            },
                            [2] = {
                                label = "5 Corn.",
                                shouldClose = false,
                                action = function()
                                    if QBCore.Functions.HasItem("farm_corn_harvested", 5) then
                                        TriggerEvent('rep-talkNPC:client:close')
                                        QBCore.Functions.Progressbar('grinding_corn', 'PROCESSING CORN...', 3000*5, false, true, {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        }, { }, {}, {}, function()
                                        TriggerServerEvent("mt-farm:server:RemoveItem", "farm_corn_harvested", 5)
                                        TriggerServerEvent("mt-farm:server:AddItem", "farm_cornmeal", 5*Config.CornConversion)
                                        end)
                                    else
                                        exports['rep-talkNPC']:updateMessage("Looks like you don't have 5 corn on you.")
                                    end
                                end
                            },
                            [3] = {
                                label = "10 Corn.",
                                shouldClose = false,
                                action = function()
                                    if QBCore.Functions.HasItem("farm_corn_harvested", 10) then
                                        TriggerEvent('rep-talkNPC:client:close')
                                        QBCore.Functions.Progressbar('grinding_corn', 'PROCESSING CORN...', 3000*10, false, true, {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        }, { }, {}, {}, function()
                                        TriggerServerEvent("mt-farm:server:RemoveItem", "farm_corn_harvested", 10)
                                        TriggerServerEvent("mt-farm:server:AddItem", "farm_cornmeal", 10*Config.CornConversion)
                                        end)
                                    else
                                        exports['rep-talkNPC']:updateMessage("Looks like you don't have 10 corn on you.")
                                    end
                                end
                            },
                            [4] = {
                                label = "25 Corn.",
                                shouldClose = false,
                                action = function()
                                    if QBCore.Functions.HasItem("farm_corn_harvested", 25) then
                                        TriggerEvent('rep-talkNPC:client:close')
                                        QBCore.Functions.Progressbar('grinding_corn', 'PROCESSING CORN...', 3000*25, false, true, {
                                            disableMovement = true,
                                            disableCarMovement = true,
                                            disableMouse = false,
                                            disableCombat = true,
                                        }, { }, {}, {}, function()
                                        TriggerServerEvent("mt-farm:server:RemoveItem", "farm_corn_harvested", 25)
                                        TriggerServerEvent("mt-farm:server:AddItem", "farm_cornmeal", 25*Config.CornConversion)
                                        end)
                                    else
                                        exports['rep-talkNPC']:updateMessage("Looks like you don't have 25 corn on you.")
                                    end
                                end
                            },
                            [5] = {
                                label = "Never mind.",
                                shouldClose = false,
                                action = function()
                                    TriggerEvent('rep-talkNPC:client:close')
                                end
                            },
                        })
                end
            },
            [3] = {
                label = "Goodbye",
                shouldClose = true,
                action = function()
                    TriggerEvent('rep-talkNPC:client:close')
                end
            }
        })
    end)

    CreateThread(function()
        RequestModel('a_m_m_farmer_01')
          while not HasModelLoaded('a_m_m_farmer_01') do
          Wait(1)
        end
          sellPed = CreatePed(2, 'a_m_m_farmer_01', Config.SellPed, false, false)
          SetPedFleeAttributes(sellPed, 0, 0)
          SetPedDiesWhenInjured(sellPed, false)
          TaskStartScenarioInPlace(sellPed, "missheistdockssetup1clipboard@base", 0, true)
          SetPedKeepTask(sellPed, true)
          SetBlockingOfNonTemporaryEvents(sellPed, true)
          SetEntityInvincible(sellPed, true)
          FreezeEntityPosition(sellPed, true)
    
        exports['qb-target']:AddTargetEntity(sellPed, {
            options = {
                {
                    event = "mt-farm:client:SellAll",
                    icon = "fas fa-farm",
                    label = "Talk to Farmer",
                },
            },
            distance = 1.5
        })
    end)

    CreateThread(function()
        RequestModel('a_m_m_farmer_01')
          while not HasModelLoaded('a_m_m_farmer_01') do
          Wait(1)
        end
          islandsellPed = CreatePed(2, 'a_m_m_farmer_01', Config.IslandSellPed, false, false)
          SetPedFleeAttributes(islandsellPed, 0, 0)
          SetPedDiesWhenInjured(islandsellPed, false)
          TaskStartScenarioInPlace(islandsellPed, "missheistdockssetup1clipboard@base", 0, true)
          SetPedKeepTask(islandsellPed, true)
          SetBlockingOfNonTemporaryEvents(islandsellPed, true)
          SetEntityInvincible(islandsellPed, true)
          FreezeEntityPosition(islandsellPed, true)
    
        exports['qb-target']:AddTargetEntity(islandsellPed, {
            options = {
                {
                    event = "mt-farm:client:SellAll",
                    icon = "fas fa-farm",
                    label = "Talk to Farmer",
                },
            },
            distance = 1.5
        })
    end)
end

CreateThread(function()
    exports['qb-target']:AddBoxZone("buckets", Config.BucketLoc, 1, 0.65, {
        name="buckets",
        heading=280,
        debugPoly = false,
        minZ = Config.BucketLoc.z-0.5,
        maxZ = Config.BucketLoc.z+0.5,
    }, {
        options = {
            {
                event = "mt-farm:client:GrabBucket",
                icon = "fas fa-dewpoint",
                label = "Grab Bucket",
            },
        },
        distance = 1.5
    })
end)

CreateThread(function()
    exports['qb-target']:AddBoxZone("farmwater1", Config.WaterLoc1, 4, 4, {
        name="farmwater1",
        heading=0,
        debugpoly = false,
    }, {
        options = {
            {
                event = "mt-farm:client:FillWateringCan",
                icon = "fas fa-dewpoint",
                label = "Fill Water Can",
            },
        },
        distance = 1.5
    })
end)

CreateThread(function()
    exports['qb-target']:AddBoxZone("farmwater2", Config.WaterLoc2, 4, 4, {
        name="farmwater2",
        heading=0,
        debugpoly = false,
    }, {
        options = {
            {
                event = "mt-farm:client:FillWateringCan",
                icon = "fas fa-dewpoint",
                label = "Fill Water Can",
            },
        },
        distance = 1.5
    })
end)

CreateThread(function()
    exports['qb-target']:AddBoxZone("farmwater3", Config.WaterLoc3, 4, 4, {
        name="farmwater3",
        heading=0,
        debugpoly = false,
    }, {
        options = {
            {
                event = "mt-farm:client:FillWateringCan",
                icon = "fas fa-dewpoint",
                label = "Fill Water Can",
            },
        },
        distance = 1.5
    })
end)

CreateThread(function()
    exports['qb-target']:AddBoxZone("farmwater4", Config.WaterLoc4, 4, 4, {
        name="farmwater4",
        heading=0,
        debugpoly = false,
    }, {
        options = {
            {
                event = "mt-farm:client:FillWateringCan",
                icon = "fas fa-dewpoint",
                label = "Fill Water Can",
            },
        },
        distance = 1.5
    })
end)


CreateThread(function()
    exports['qb-target']:AddBoxZone("islandwater1", Config.WaterLoc5, 4, 4, {
        name="islandwater1",
        heading=0,
        debugpoly = false,
    }, {
        options = {
            {
                event = "mt-farm:client:FillWateringCan",
                icon = "fas fa-dewpoint",
                label = "Fill Water Can",
            },
        },
        distance = 1.5
    })
end)


-- Plantas

crop_type = {
    ["crop_stage"] = {
        stage_1 = {"prop_veg_crop_04_leaf", -1.05},
        stage_2 = {"prop_veg_crop_04_leaf", -1.05},
        stage_3 = {"prop_veg_crop_04_leaf", -1.05},
        stage_4 = {"prop_veg_crop_04_leaf", -1.05},
        stage_5 = {"prop_veg_crop_04_leaf", -1.05},
        stage_6 = {"prop_veg_crop_02", -1.05}
    }
}

Plants = {}
SpawnedPlants = {}
CurrentPlant = nil
CurrentPlantInfo = nil

local nearPlant = true
local shown = false

CreateThread(function(percent)
    while true do 
        if LocalPlayer.state.isLoggedIn then
            local ped = PlayerPedId() 
            local nPlant = nearPlant(ped)
            if nPlant ~= false then
                if not shown then
                    shown = true
                    QBCore.Functions.TriggerCallback("mt-farm:server:getPlant",function(info)
                        CurrentPlant = nPlant
                        CurrentPlantInfo = info
                        if CurrentPlantInfo.food and CurrentPlantInfo.water == 0 then
                            PlantMenuDead()
                        elseif CurrentPlantInfo.stage >= 100 then
                            PlantMenuHaverst()
                        else
                            PlantMenuAlive()
                        end
                    end,nPlant)
                end
            else
                if shown then
                    CurrentPlant = nil
                    CurrentPlantInfo = nil
                    exports['qb-menu']:closeMenu() 
                    shown = false
                end
            end
            if nPlant == false then
                Wait(1000)
            else
                Wait(1)
            end
        end
        Wait(100)
    end
end)

QBCore.Functions.TriggerCallback("mt-farm:server:getInfo",function(plants)
    Plants = plants
    for k, v in pairs(Plants) do
        spawnPlant(v.seed, v.coords, v.info.stage, k)
    end
end)

RegisterNetEvent("mt-farm:client:DeleteEntity",function(id)
    exports['qb-menu']:closeMenu() 
    Wait(2000)
    if SpawnedPlants[id] ~= nil then
        DeleteEntity(SpawnedPlants[id])
    end
    Plants[id] = nil
    SpawnedPlants[id] = nil
    CurrentPlant = nil
    CurrentPlantInfo = nil
    ClearPedTasks(ped)
    Wait(4000)
    action = false
    ClearPedTasksImmediately(ped)
end)

RegisterNetEvent("mt-farm:client:growPlant",function(id, percent)
    if Plants[id] ~= nil and SpawnedPlants[id] ~= nil then
        setPlant(id, percent)
    end
end)

RegisterNetEvent("mt-farm:client:growthUpdate",function()
    if CurrentPlantInfo ~= nil then
        CurrentPlantInfo.water = CurrentPlantInfo.water - (0.02 * CurrentPlantInfo.rate)
        CurrentPlantInfo.food = CurrentPlantInfo.food - (0.02 * CurrentPlantInfo.rate)
        CurrentPlantInfo.stage = CurrentPlantInfo.stage + (0.01 * CurrentPlantInfo.rate) 
    end
end)

function GetGroundHash(ped)
    local posped = GetEntityCoords(ped)
    local num =
        StartShapeTestCapsule(posped.x, posped.y, posped.z + 4, posped.x, posped.y, posped.z - 2.0, 2, 1, ped, 7)
    local arg1, arg2, arg3, arg4, arg5 = GetShapeTestResultEx(num)
    return arg5
end

RegisterNetEvent("mt-farm:client:OpenFlourBag",function(item)
    QBCore.Functions.Progressbar("flourbag", "Opening Flour Bag", 3000, false, true, {
        disableMovement = false,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {
        animDict = "mini@repair",
        anim = "fixing_a_player",
        --task = "WORLD_HUMAN_WELDING",
        flags = 49,
    }, {}, {}, function()
        if QBCore.Functions.HasItem('flour_bag', 1) then
            TriggerServerEvent("mt-farm:server:RemoveItem", "flour_bag", 1)
            TriggerServerEvent("mt-farm:server:AddItem", "farm_flour", 10)                         
        end
    end, function()
        QBCore.Functions.Notify('Cancelled', 'error')
    end)
    
   
end)

RegisterNetEvent("mt-farm:client:OpenEggCarton",function(item)
    QBCore.Functions.Progressbar("eggcarton", "Opening Egg Carton", 3000, false, true, {
        disableMovement = false,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {
        animDict = "mini@repair",
        anim = "fixing_a_player",
        --task = "WORLD_HUMAN_WELDING",
        flags = 49,
    }, {}, {}, function()
        if QBCore.Functions.HasItem('egg_carton', 1) then
            TriggerServerEvent("mt-farm:server:RemoveItem", "egg_carton", 1)
            TriggerServerEvent("mt-farm:server:AddItem", "egg", 6)                         
        end
    end, function()
        QBCore.Functions.Notify('Cancelled', 'error')
    end)

    
end)


RegisterNetEvent("mt-farm:client:startPlanting",function(plant)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local HasItem = QBCore.Functions.HasItem('farm_shovel')

    if HasItem then
        local gh = GetGroundHash(ped)
        
        if gh == -1942898710 or gh == 1109728704 or gh == -1942898710 then
            TaskStartScenarioInPlace(PlayerPedId(), 'world_human_gardener_plant', 0, false)
            QBCore.Functions.Progressbar("plant_seeds", "PLANTING SEEDS..", 6500, false, true, {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
            }, {}, {}, {}, function()
                TriggerServerEvent("mt-farm:server:addPlantToDatabase", plant, coords)
            end)
        elseif gh == -1286696947 and coords.y > 1000.00 then
            TaskStartScenarioInPlace(PlayerPedId(), 'world_human_gardener_plant', 0, false)
            QBCore.Functions.Progressbar("plant_seeds", "PLANTING SEEDS..", 6500, false, true, {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
            }, {}, {}, {}, function()
                TriggerServerEvent("mt-farm:server:addPlantToDatabase", plant, coords)
            end)
        else
            QBCore.Functions.Notify('You are not at farm field...', 'error', 7500)
        end
    else
        QBCore.Functions.Notify('You need a Shovel to plant that...', 'error', 7500)
    end
end)

RegisterNetEvent("mt-farm:client:GrabBucket", function()
    TriggerServerEvent("mt-farm:server:AddItem", "farm_bucket", 1)
end)



RegisterNetEvent("mt-farm:client:addPlant",function(seed, coords, id)
    local entity = 'crop_stage'
    local ped = PlayerPedId()
    Plants[id] = {seed = seed, coords = coords}
    SpawnedPlants[id] = CreateObject(GetHashKey(crop_type[entity].stage_1[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_1[2],false,true,1)
    SetEntityAsMissionEntity(SpawnedPlants[id], true, true)  
end)

RegisterNetEvent('mt-farm:client:cropOptions', function(args, data)
    local args = tonumber(args)
	if args == 1 then
        local percent = Config.FertilizerQuantity
        QBCore.Functions.TriggerCallback('mt-farm:server:CheckItem', function(HasItem)
            if HasItem then
                QBCore.Functions.Notify("+"..percent.." fertilizer", "success")
                if percent > 0 then
                    CurrentPlantInfo.food = CurrentPlantInfo.food + percent
                    if CurrentPlantInfo.food > 100 then
                        CurrentPlantInfo.food = 100
                    end
                    TaskStartScenarioInPlace(PlayerPedId(), 'world_human_gardener_plant', 0, false)
                    QBCore.Functions.Progressbar('add_fertilizante', 'ADDING FERTILIZER...', 5000, false, true, {
                        disableMovement = true,
                        disableCarMovement = true,
                        disableMouse = false,
                        disableCombat = true,
                    }, { }, {}, {}, function()
                    TriggerServerEvent("mt-farm:server:updatePlant", CurrentPlant, CurrentPlantInfo)
                    TriggerServerEvent("mt-farm:server:RemoveItem", "farm_fertilizer", 1)
                    TriggerEvent("inventory:client:ItemBox", QBCore.Shared.Items["farm_fertilizer"], "remove", 1) 
                    PlantMenuStacic()
                    end)
                end
            else
                PlantMenuAlive()
                QBCore.Functions.Notify("You dont have any fertilizer", "error")
            end
        end, "farm_fertilizer")
    elseif args == 2 then
        local percent = Config.WaterQuantity
        QBCore.Functions.TriggerCallback('mt-farm:server:CheckItem', function(HasItem)
            if HasItem then
                QBCore.Functions.Notify("+"..percent.." Water", "success")
                if percent > 0 then
                    CurrentPlantInfo.water = CurrentPlantInfo.water + percent
                    if CurrentPlantInfo.water > 100 then
                        CurrentPlantInfo.water = 100
                    end
                    TriggerEvent('animations:client:EmoteCommandStart', {"mechanic3"})
                    QBCore.Functions.Progressbar('add_water', 'ADDING WATER...', 5000, false, true, {
                        disableMovement = true,
                        disableCarMovement = true,
                        disableMouse = false,
                        disableCombat = true,
                    }, { }, {}, {}, function()
                    TriggerEvent('animations:client:EmoteCommandStart', {"c"})
                    TriggerServerEvent("mt-farm:server:updatePlant", CurrentPlant, CurrentPlantInfo)
                    TriggerServerEvent("mt-farm:server:RemoveItem", "farm_full_wateringcan", 1)
                    TriggerServerEvent("mt-farm:server:AddItem", "farm_wateringcan", 1)
                    PlantMenuStacic()
                    end)
                end
            else
                PlantMenuAlive()
                QBCore.Functions.Notify("You dont have any water", "error")
            end
        end, "farm_full_wateringcan")
    elseif args == 3 then
        local ped = PlayerPedId()
        TaskStartScenarioInPlace(ped, "world_human_gardener_plant", 0, false)
        exports['qb-menu']:closeMenu() 
        QBCore.Functions.Progressbar('haverst_plant', 'HAVERSTING PLANT...', 5000, false, true, {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
        }, {}, {}, {}, function()
        if SpawnedPlants[CurrentPlant] ~= nil then
            DeleteEntity(SpawnedPlants[CurrentPlant])
        end
        TriggerServerEvent("mt-farm:server:deletePlant", CurrentPlant)
        TriggerServerEvent("mt-farm:server:addFood", Plants[CurrentPlant].seed, CurrentPlantInfo) 
        Plants[CurrentPlant] = nil
        SpawnedPlants[CurrentPlant] = nil
        CurrentPlant = nil
        CurrentPlantInfo = nil
        ClearPedTasks(ped)
        ClearPedTasksImmediately(ped)
    end)
    elseif args == 4 then
        local ped = PlayerPedId()
        TaskStartScenarioInPlace(ped, "world_human_gardener_plant", 0, false)
        exports['qb-menu']:closeMenu() 
        QBCore.Functions.Progressbar('delete_plant', 'DESTROYING PLANT...', 5000, false, true, {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
        }, {}, {}, {}, function()
        if SpawnedPlants[CurrentPlant] ~= nil then
            DeleteEntity(SpawnedPlants[CurrentPlant])
        end
        Plants[CurrentPlant] = nil
        SpawnedPlants[CurrentPlant] = nil
        TriggerServerEvent("mt-farm:server:deletePlant", CurrentPlant)
        CurrentPlant = nil
        CurrentPlantInfo = nil
        ClearPedTasks(ped)
        ClearPedTasksImmediately(ped)
    end)
    else
        exports['qb-menu']:closeMenu() 
        Wait(100)
        PlantMenuAlive()
    end
end)


RegisterNetEvent('cain-farming:client:OpenFillWaterMenu', function()
    exports['qb-menu']:openMenu({
        {
            header = "Close Menu",
            txt = "Close Menu",
            icon = 'fas fa-chevron-left',
            params = {
                event = 'qb-menu:closeMenu'
            }
        },
        {
            header = "Fill From Water Source",
            txt = "Fill using natural water",
            icon = 'fa-solid fa-oil-can',
            params = {
                event = 'mt-farm:client:FillWaterCan',
            }
        },
        {
            header = "Fill From Water Bottle",
            txt = "Fill using bottled water",
            icon = 'fa-solid fa-oil-can',
            params = {
                event = 'cain-farming:client:FillWater',
            }
        }
    })
end)

RegisterNetEvent('cain-farming:client:FillWater', function()

    local hasItem = QBCore.Functions.HasItem("water_bottle")
    
    if not hasItem then
        QBCore.Functions.Notify("You need a water bottle to do this...", 'error', 2500)
        return
    end

    QBCore.Functions.Progressbar('filling_water', "Filling Watering Can", 2000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerServerEvent('cain-farming:server:GetFullWateringCan')
    end, function() -- Cancel
        QBCore.Functions.Notify("Cancelled...", 'error', 2500)
    end)
end)


RegisterNetEvent('mt-farm:client:massDeletePlant', function(id)
    if SpawnedPlants[id] ~= nil then
        DeleteEntity(SpawnedPlants[id])
    end
    Plants[id] = nil
    SpawnedPlants[id] = nil
end)

function spawnPlant(plant, coords, percent, id)
    local entity = 'crop_stage'
    if percent < 20 then
        SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_1[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_1[2],false,true,1)
    elseif percent < 30 then
        SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_2[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_2[2],false,true,1)
    elseif percent < 45 then
        SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_3[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_3[2],false,true,1)
    elseif percent < 60 then
        SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_4[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_4[2],false,true,1)
    elseif percent < 85 then
        SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_5[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_5[2],false,true,1)
    elseif percent <= 100 then
        SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_6[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_6[2],false,true,1)
    end
    SetEntityAsMissionEntity(SpawnedPlants[id], true, true)
end

function setPlant(id, percent)
    local plant = Plants[id].type
    local entity = 'crop_stage'
    if SpawnedPlants[id] ~= nil then
        local coords = Plants[id].coords
        DeleteEntity(SpawnedPlants[id])
        if percent < 20 then
            SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_1[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_1[2],false,true,1)
        elseif percent < 30 then
            SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_2[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_2[2],false,true,1)
        elseif percent < 45 then
            SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_3[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_3[2],false,true,1)
        elseif percent < 60 then
            SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_4[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_4[2],false,true,1)
        elseif percent < 85 then
            SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_5[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_5[2],false,true,1)
        elseif percent <= 100 then
            SpawnedPlants[id] =CreateObject(GetHashKey(crop_type[entity].stage_6[1]),coords[1],coords[2],coords[3] + crop_type[entity].stage_6[2],false,true,1)
        end
        SetEntityAsMissionEntity(SpawnedPlants[id], true, true)
    else
        print("There was an error loading a plant!")
    end
end

function GetGroundHash(ped)
    local posped = GetEntityCoords(ped)
    local num = StartShapeTestCapsule(posped.x, posped.y, posped.z + 4, posped.x, posped.y, posped.z - 2.0, 2, 1, ped, 7)
    local arg1, arg2, arg3, arg4, arg5 = GetShapeTestResultEx(num)
    return arg5
end

function nearPlant(ped)
    for k, v in pairs(Plants) do
        if #(v.coords - GetEntityCoords(ped)) < 1.0 then
            return k
        end
    end
    return false
end

function PlantMenuDead()
    local str = CurrentPlantInfo.seed
    exports['qb-menu']:showHeader({
        {
            header = "Dead Plant: "..string.sub(str,6):gsub("^%l", string.upper),
            txt = "Stage: "..math.floor(CurrentPlantInfo.stage).."%", 
            isMenuHeader = true
        },
        {
            header = "Progress",
            txt = "Stage: "..math.floor(CurrentPlantInfo.stage).."%",
        },
        {
            header = "Destroy dead plant",
            txt = "",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 4
            }
        },
    })
end

function PlantMenuStacic()
    local str = CurrentPlantInfo.seed
    exports['qb-menu']:openMenu({
        { 
            header = "Plant: "..string.sub(str,6):gsub("^%l", string.upper),
            txt = "",
            isMenuHeader = true
        },
        {
            header = "Progress",
            txt = "Stage: "..math.floor(CurrentPlantInfo.stage).."%<p>Rate: "..math.floor(CurrentPlantInfo.rate).."%",
        },
        {
            header = "Fertilizer",
            txt = "Nutrition: "..math.floor(CurrentPlantInfo.food).."%",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 1
            }
        },
        {
            header = "Water",
            txt = "Water: "..math.floor(CurrentPlantInfo.water).."%",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 2
            }
        },
        {
            header = "Destroy",
            txt = "",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 4
            }
        },
        {
            header = "Return",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 5
            }
        },
    })
end

function PlantMenuAlive()
    local str = CurrentPlantInfo.seed
    exports['qb-menu']:showHeader({
        {
            header = "Plant: "..string.sub(str,6):gsub("^%l", string.upper),
            txt = "",
            isMenuHeader = true
        },
        {
            header = "Progress",
            txt = "Stage: "..math.floor(CurrentPlantInfo.stage).."%<p>Rate: "..math.floor(CurrentPlantInfo.rate).."%",
        },
        {
            header = "Fertilizer",
            txt = "Nutrition: "..math.floor(CurrentPlantInfo.food).."%",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 1
            }
        },
        {
            header = "Water",
            txt = "Water: "..math.floor(CurrentPlantInfo.water).."%",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 2
            }
        },
        {
            header = "Destroy",
            txt = "",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 4
            }
        },
    })
end

function PlantMenuHaverst()
    local str = CurrentPlantInfo.seed
    exports['qb-menu']:showHeader({
        {
            header = "Plant: "..string.sub(str,6):gsub("^%l", string.upper),
            txt = "",
            isMenuHeader = true
        },
        {
            header = "Progress",
            txt = "Stage: "..math.floor(CurrentPlantInfo.stage).."%<p>Rate: "..math.floor(CurrentPlantInfo.rate).."%",
        },
        {
            header = "Harvest",
            txt = "",
            params = {
                event = "mt-farm:client:cropOptions",
                args = 3
            }
        },
    })
end

-- Ordenhar vacas

RegisterNetEvent('mt-farm:client:MilkingCows', function()
    if QBCore.Functions.HasItem("farm_bucket") then
        TriggerEvent('animations:client:EmoteCommandStart', {"mechanic3"})
        QBCore.Functions.Progressbar('ordenhar_vaca', 'MILKING COW...', 5000, false, true, {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
        }, {}, {}, {}, function()
            if QBCore.Functions.HasItem("farm_bucket") then
                TriggerServerEvent("mt-farm:server:RemoveItem", "farm_bucket", 1)
                TriggerServerEvent('mt-farm:server:MilkingCows')
                ClearPedTasks(PlayerPedId())
                QBCore.Functions.Notify('You have milked an Cow!', 'success', 7500)
            else
                QBCore.Functions.Notify('You need a bucket to milk the cow!', 'error', 7500)
            end
        end)
    else
        QBCore.Functions.Notify('You need a bucket to milk the cow!', 'error', 7500)
    end
end)

-- Blips
--[[
Citizen.CreateThread(function()
    local blip = AddBlipForRadius(2884.94, 4645.27, 48.65, 100.0)
    
        SetBlipHighDetail(blip, true)
        SetBlipColour(blip, 37)
        SetBlipAlpha (blip, 128)
    
    local blip = AddBlipForCoord(2884.94, 4645.27, 48.65)
    
        SetBlipSprite (blip, 88)
        SetBlipDisplay(blip, 2)
        SetBlipScale  (blip, 0.9)
        SetBlipColour (blip, 37)
        SetBlipAsShortRange(blip, true)
    
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('Farm Field')
        EndTextCommandSetBlipName(blip)

    local blip = AddBlipForCoord(2931.6, 4624.6, 48.72)
    
        SetBlipSprite (blip, 88)
        SetBlipDisplay(blip, 2)
        SetBlipScale  (blip, 0.9)
        SetBlipColour (blip, 37)
        SetBlipAsShortRange(blip, true)
    
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('Farm Shop')
        EndTextCommandSetBlipName(blip)

    local blip = AddBlipForCoord(2386.51, 4716.06, 33.65)
    
        SetBlipSprite (blip, 88)
        SetBlipDisplay(blip, 2)
        SetBlipScale  (blip, 0.9)
        SetBlipColour (blip, 37)
        SetBlipAsShortRange(blip, true)
    
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('Fruit Trees Field')
        EndTextCommandSetBlipName(blip)

    local blip = AddBlipForCoord(2452.17, 4751.59, 34.3)
    
        SetBlipSprite (blip, 89)
        SetBlipDisplay(blip, 2)
        SetBlipScale  (blip, 0.9)
        SetBlipColour (blip, 37)
        SetBlipAsShortRange(blip, true)
    
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('Cows')
        EndTextCommandSetBlipName(blip)

    local blip = AddBlipForCoord(441.94, 6457.66, 35.86)
    
        SetBlipSprite (blip, 88)
        SetBlipDisplay(blip, 2)
        SetBlipScale  (blip, 0.9)
        SetBlipColour (blip, 37)
        SetBlipAsShortRange(blip, true)
    
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('Farm Process')
        EndTextCommandSetBlipName(blip)
		
    local blip = AddBlipForCoord(1469.82, 6550.53, 14.9)
    
        SetBlipSprite (blip, 88)
        SetBlipDisplay(blip, 2)
        SetBlipScale  (blip, 0.9)
        SetBlipColour (blip, 37)
        SetBlipAsShortRange(blip, true)
    
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('Farm Sell')
        EndTextCommandSetBlipName(blip)
        
end)
]]
-- Frutas

RegisterNetEvent('mt-farm:client:PickingApples', function()
    local quantidade = Config.FruitQuantity
    QBCore.Functions.TriggerCallback('mt-farm:server:CheckItem', function(HasItem)
        if HasItem then
            QBCore.Functions.Progressbar('pick_apple', 'PICKING APPLES...', 7500, false, true, {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            }, {
                animDict = 'anim@gangops@facility@servers@',
                anim = 'hotwire',
                flags = 16,
            }, {}, {}, function()
                ClearPedTasks(PlayerPedId())
                TriggerServerEvent('mt-farm:server:AddItem', "farm_apple", quantidade)
            end)
        else
            QBCore.Functions.Notify('You dont have a Scissors', 'error', 7500)
        end
    end, 'farm_scissors')
end)

RegisterNetEvent('mt-farm:client:PickingOranges', function()
    local quantidade = Config.FruitQuantity
    QBCore.Functions.TriggerCallback('mt-farm:server:CheckItem', function(HasItem)
        if HasItem then
            QBCore.Functions.Progressbar('pick_apple', 'PICKING ORANGES...', 7500, false, true, {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            }, {
                animDict = 'anim@gangops@facility@servers@',
                anim = 'hotwire',
                flags = 16,
            }, {}, {}, function()
                ClearPedTasks(PlayerPedId())
                TriggerServerEvent('mt-farm:server:AddItem', "farm_orange", quantidade)
            end)
        else
            QBCore.Functions.Notify('You dont have a Scissors', 'error', 7500)
        end
    end, 'farm_scissors')
end)

RegisterNetEvent('mt-farm:client:PickingLemons', function()
    local quantidade = Config.FruitQuantity
    QBCore.Functions.TriggerCallback('mt-farm:server:CheckItem', function(HasItem)
        if HasItem then
            QBCore.Functions.Progressbar('pick_apple', 'PICKING LEMONS...', 7500, false, true, {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            }, {
                animDict = 'anim@gangops@facility@servers@',
                anim = 'hotwire',
                flags = 16,
            }, {}, {}, function()
                ClearPedTasks(PlayerPedId())
                TriggerServerEvent('mt-farm:server:AddItem', "farm_lemon", quantidade)
            end)
        else
            QBCore.Functions.Notify('You dont have a Scissors', 'error', 7500)
        end
    end, 'farm_scissors')
end)

RegisterNetEvent('mt-farm:client:PickingPears', function()
    local quantidade = Config.FruitQuantity
    QBCore.Functions.TriggerCallback('mt-farm:server:CheckItem', function(HasItem)
        if HasItem then
            QBCore.Functions.Progressbar('pick_apple', 'PICKING PEARS...', 7500, false, true, {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            }, {
                animDict = 'anim@gangops@facility@servers@',
                anim = 'hotwire',
                flags = 16,
            }, {}, {}, function()
                ClearPedTasks(PlayerPedId())
                TriggerServerEvent('mt-farm:server:AddItem', "farm_pear", quantidade)
            end)
        else
            QBCore.Functions.Notify('You dont have a Scissors', 'error', 7500)
        end
    end, 'farm_scissors')
end)

RegisterNetEvent('mt-farm:client:PickingPeaches', function()
    local quantidade = Config.FruitQuantity
    QBCore.Functions.TriggerCallback('mt-farm:server:CheckItem', function(HasItem)
        if HasItem then
            QBCore.Functions.Progressbar('pick_apple', 'PICKING PEACHES...', 7500, false, true, {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            }, {
                animDict = 'anim@gangops@facility@servers@',
                anim = 'hotwire',
                flags = 16,
            }, {}, {}, function()
                ClearPedTasks(PlayerPedId())
                TriggerServerEvent('mt-farm:server:AddItem', "farm_peach", quantidade)
            end)
        else
            QBCore.Functions.Notify('You dont have a Scissors', 'error', 7500)
        end
    end, 'farm_scissors')
end)

RegisterNetEvent('mt-farm:client:PickingMangos', function()
    local quantidade = Config.FruitQuantity
    QBCore.Functions.TriggerCallback('mt-farm:server:CheckItem', function(HasItem)
        if HasItem then
            QBCore.Functions.Progressbar('pick_apple', 'PICKING MANGOS...', 7500, false, true, {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            }, {
                animDict = 'anim@gangops@facility@servers@',
                anim = 'hotwire',
                flags = 16,
            }, {}, {}, function()
                ClearPedTasks(PlayerPedId())
                TriggerServerEvent('mt-farm:server:AddItem', "farm_mango", quantidade)
            end)
        else
            QBCore.Functions.Notify('You dont have a Scissors', 'error', 7500)
        end
    end, 'farm_scissors')
end)

-- Processo

RegisterNetEvent('mt-farm:client:ProcessMenu', function()
    exports['qb-menu']:openMenu({
        {
            header = "Process Food",
            isMenuHeader = true,
        },
        {
            header = "< Close Menu",
            params = {
                event = "qb-menu:closeMenu",
            }
        },
        {
            header = "Make Tomato Juice",
            txt = "",
            params = {
                event = "mt-farm:client:ProcessTomato",
            }
        },
        {
            header = "Make Flour",
            txt = "",
            params = {
                event = "mt-farm:client:ProcessWheat",
            }
        },
        {
            header = "Make Orange Juice",
            txt = "",
            params = {
                event = "mt-farm:client:ProcessOranges",
            }
        },
        {
            header = "Make Peach Juice",
            txt = "",
            params = {
                event = "mt-farm:client:ProcessPeach",
            }
        },
        {
            header = "Make Apple Juice",
            txt = "",
            params = {
                event = "mt-farm:client:ProcessApple",
            }
        },
        {
            header = "Make Mango Juice",
            txt = "",
            params = {
                event = "mt-farm:client:ProcessMango",
            }
        },
        {
            header = "Make Pear Juice",
            txt = "",
            params = {
                event = "mt-farm:client:ProcessPear",
            }
        },
        {
            header = "Make Lemon Juice",
            txt = "",
            params = {
                event = "mt-farm:client:ProcessLemon",
            }
        },
    })
end)
--[[
CreateThread(function()
    RequestModel('a_m_m_farmer_01')
    while not HasModelLoaded('a_m_m_farmer_01') do
      Wait(1)
    end
      farmProcess = CreatePed(2, 'a_m_m_farmer_01', Config.ProcessPed, false, false)
      SetPedFleeAttributes(farmProcess, 0, 0)
      SetPedDiesWhenInjured(farmProcess, false)
      TaskStartScenarioInPlace(farmProcess, "missheistdockssetup1clipboard@base", 0, true)
      SetPedKeepTask(farmProcess, true)
      SetBlockingOfNonTemporaryEvents(farmProcess, true)
      SetEntityInvincible(farmProcess, true)
      FreezeEntityPosition(farmProcess, true)

    exports['qb-target']:AddBoxZone("farmProcess", Config.ProcessPedTarget, 1, 1, {
        name="farmProcess",
        heading=0,
        debugpoly = false,
    }, {
        options = {
            {
                event = "mt-farm:client:ProcessMenu",
                icon = "fas fa-farm",
                label = "Talk to farmer",
            },
        },
        distance = 1.5
    })
end)
]]

RegisterNetEvent('mt-farm:client:ProcessTomato', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING TOMATO JUICE...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:ProcessTomato')
    end)
end)

RegisterNetEvent('mt-farm:client:ProcessWheat', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING WHEAT FLOUR...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:ProcessWheat')
    end)
end)

RegisterNetEvent('mt-farm:client:ProcessOranges', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING ORANGE JUICE...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:ProcessOranges')
    end)
end)

RegisterNetEvent('mt-farm:client:ProcessPeach', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING PEACH JUICE...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:ProcessPeach')
    end)
end)

RegisterNetEvent('mt-farm:client:ProcessApple', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING APPLE JUICE...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:ProcessApple')
    end)
end)

RegisterNetEvent('mt-farm:client:ProcessMango', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING MANGO JUICE...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:ProcessMango')
    end)
end)

RegisterNetEvent('mt-farm:client:ProcessPear', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING PEAR JUICE...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:ProcessPear')
    end)
end)

RegisterNetEvent('mt-farm:client:ProcessLemon', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING LEMON JUICE...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
        TriggerServerEvent('mt-farm:server:ProcessLemon')
    end)
end)

AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
    createPeds()
end)

AddEventHandler('onResourceStart', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
      return
    end
    createPeds()
end)

AddEventHandler('onResourceStop', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then
      return
    end
    cleanUp()
end)




--[[
RegisterCommand("getGroundType", function()
    local ped = PlayerPedId()
    print(GetGroundHash(ped))
end)
]]

RegisterCommand("isInWater", function()
    local ped = PlayerPedId()
    print(IsEntityInWater(ped))
end)

-- Venda

RegisterNetEvent('mt-farm:client:SellAll', function()
    TriggerEvent('animations:client:EmoteCommandStart', {"clipboard2"})
    QBCore.Functions.Progressbar('name_here', 'MAKING A DEAL...', 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {}, {}, {}, function()
        TriggerEvent('animations:client:EmoteCommandStart', {"c"})
    TriggerServerEvent('mt-farm:server:SellAll')
    end)
end)


