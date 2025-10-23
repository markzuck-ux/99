-- Configuration file for 99 Nights Script
-- This file contains all the configurable settings for the script

local Settings = {
    -- General Settings
    General = {
        scriptName = "99 Nights in the Forest",
        version = "1.0.0",
        author = "Raygull",
        debugMode = false,
    },
    
    -- ESP Settings
    ESP = {
        enabled = false,
        npcEnabled = false,
        ignoreDistanceFrom = Vector3.new(0, 0, 0),
        minDistance = 50,
        billboardSize = UDim2.new(0, 50, 0, 20),
        billboardOffset = Vector3.new(0, 2, 0),
        highlightTransparency = 0.25,
        outlineTransparency = 0,
    },
    
    -- Aimbot Settings
    Aimbot = {
        enabled = false,
        fovRadius = 100,
        smoothness = 0.2,
        checkInterval = 0.02,
        fovColor = Color3.fromRGB(128, 255, 0),
        fovThickness = 1,
        fovTransparency = 0.5,
    },
    
    -- Auto Farm Settings
    AutoFarm = {
        treeFarmEnabled = false,
        logFarmEnabled = false,
        logDropType = "Campfire", -- "Campfire" or "Grinder"
        logBagType = "Old Sack", -- "Old Sack", "Good Sack", or "Auto"
        treeFarmTimeout = 12, -- seconds
        logPickupDelay = 0.13,
        logDropDelay = 2,
    },
    
    -- Movement Settings
    Movement = {
        flyEnabled = false,
        flySpeed = 60,
        walkSpeed = 16,
        maxWalkSpeed = 100,
        flyKey = Enum.KeyCode.Q,
    },
    
    -- Anti Death Settings
    AntiDeath = {
        enabled = false,
        radius = 50,
        checkInterval = 0.2,
        teleportLocation = CFrame.new(0, 10, 0),
        targets = {
            Alien = true,
            ["Alpha Wolf"] = true,
            Wolf = true,
            ["Crossbow Cultist"] = true,
            Cultist = true,
            Bear = true,
        },
    },
    
    -- Teleport Settings
    Teleport = {
        targets = {
            "Alpha Wolf", "Alpha Wolf Pelt", "Anvil Base", "Apple", "Bandage", "Bear", "Berry", 
            "Bolt", "Broken Fan", "Broken Microwave", "Bunny", "Bunny Foot", "Cake", "Carrot", "Chair Set", "Chest", "Chilli",
            "Coal", "Coin Stack", "Crossbow Cultist", "Cultist", "Cultist Gem", "Deer", "Fuel Canister", "Good Sack", "Good Axe", "Iron Body",
            "Item Chest", "Item Chest2", "Item Chest3", "Item Chest4", "Item Chest6", "Leather Body", "Log", "Lost Child",
            "Lost Child2", "Lost Child3", "Lost Child4", "Medkit", "Meat? Sandwich", "Morsel", "Old Car Engine", "Old Flashlight", "Old Radio", "Oil Barrel",
            "Revolver", "Revolver Ammo", "Rifle", "Rifle Ammo", "Riot Shield", "Sapling", "Seed Box", "Sheet Metal", "Spear",
            "Steak", "Stronghold Diamond Chest", "Tyre", "Washing Machine", "Wolf", "Wolf Corpse", "Wolf Pelt"
        },
        aimbotTargets = {"Alpha Wolf", "Wolf", "Crossbow Cultist", "Cultist", "Bunny", "Bear", "Polar Bear"},
    },
    
    -- Visual Settings
    Visual = {
        fogEnabled = false,
        defaultFogStart = nil, -- Will be set at runtime
        defaultFogEnd = nil, -- Will be set at runtime
        fogStartDisabled = 999999,
        fogEndDisabled = 1000000,
    },
    
    -- UI Settings
    UI = {
        windowName = "99 Nights",
        loadingTitle = "99 Nights Script",
        loadingSubtitle = "by Raygull",
        configurationSaving = {
            enabled = true,
            folderName = nil,
            fileName = "99NightsSettings"
        },
        discord = {
            enabled = false,
            invite = "",
            rememberJoins = true
        },
        keySystem = false,
    }
}

return Settings
