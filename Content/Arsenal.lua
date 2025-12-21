--! optimize 2

-- Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- Functions
local function LoadLibrary()
    local Bytecode = game:HttpGet("https://raw.githubusercontent.com/DCHARLESAKAMRGREEN/Severe-Luas/main/Libraries/Pseudosynonym.lua")
    local Load = luau.load(Bytecode)
    return Load()
end

local Library = LoadLibrary()

-- State Management
local ArsenalConfig = {
    Rapidfire = false,
    FireRateValue = 0,
    AmmoModifier = false,
    AmmoValue = 255,
    InstantReload = false,
    ReloadTime = 0,
    InstantEquip = false,
    EquipTime = 0,
    AutomaticGuns = false,
    NoSpread = false,
    NoRecoil = false
}

local Window = Library:CreateWindow({
    Title = "Arcane Hub",
    Tag = "Arsenal",
    Keybind = "F1",
    AutoShow = true
})

local MainTab = Window:AddTab({ Name = "Arcane" })
local ModContainer = MainTab:AddContainer({ Name = "Arsenal", Side = "Left", AutoSize = true })

-- UI Elements
ModContainer:AddSlider({
    Name = "Fire Rate Value", Min = 0, Max = 100, Default = 0, Rounding = 1,
    Callback = function(v) ArsenalConfig.FireRateValue = v end
})
ModContainer:AddToggle({
    Name = "Rapidfire", Value = false,
    Callback = function(v) ArsenalConfig.Rapidfire = v end
})

ModContainer:AddSeparator()

ModContainer:AddSlider({
    Name = "Ammo Value", Min = 1, Max = 9999, Default = 255, Rounding = 1,
    Callback = function(v) ArsenalConfig.AmmoValue = v end
})
ModContainer:AddToggle({
    Name = "Ammo Modifier", Value = false,
    Callback = function(v) ArsenalConfig.AmmoModifier = v end
})

ModContainer:AddSeparator()

ModContainer:AddSlider({
    Name = "Reload Time", Min = 0, Max = 5, Default = 0, Rounding = 0.1,
    Callback = function(v) ArsenalConfig.ReloadTime = v end
})
ModContainer:AddToggle({
    Name = "Instant Reload", Value = false,
    Callback = function(v) ArsenalConfig.InstantReload = v end
})

ModContainer:AddSeparator()

ModContainer:AddSlider({
    Name = "Equip Time", Min = 0, Max = 5, Default = 0, Rounding = 0.1,
    Callback = function(v) ArsenalConfig.EquipTime = v end
})
ModContainer:AddToggle({
    Name = "Instant Equip", Value = false,
    Callback = function(v) ArsenalConfig.InstantEquip = v end
})

ModContainer:AddSeparator()

ModContainer:AddToggle({
    Name = "Automatic Guns", Value = false,
    Callback = function(v) ArsenalConfig.AutomaticGuns = v end
})
ModContainer:AddToggle({
    Name = "No Spread", Value = false,
    Callback = function(v) ArsenalConfig.NoSpread = v end
})
ModContainer:AddToggle({
    Name = "No Recoil", Value = false,
    Callback = function(v) ArsenalConfig.NoRecoil = v end
})

-- Logic Loop
RunService.Heartbeat:Connect(function()
    local WeaponsFolder = ReplicatedStorage:FindFirstChild("Weapons")
    if not WeaponsFolder then return end

    for _, instance in ipairs(WeaponsFolder:GetDescendants()) do
        if not instance:IsA("ValueBase") then continue end
        
        local name = instance.Name

        if ArsenalConfig.Rapidfire and name == "FireRate" then
            instance.Value = ArsenalConfig.FireRateValue
        end

        if ArsenalConfig.AmmoModifier and (name == "Ammo" or name == "StoredAmmo") then
            instance.Value = ArsenalConfig.AmmoValue
        end

        if ArsenalConfig.InstantReload and name == "ReloadTime" then
            instance.Value = ArsenalConfig.ReloadTime
        end
        
        if ArsenalConfig.InstantEquip and name == "EquipTime" then
            instance.Value = ArsenalConfig.EquipTime
        end
        
        if ArsenalConfig.AutomaticGuns and name == "Auto" then
            instance.Value = true
        end

        if ArsenalConfig.NoSpread and (name == "MaxSpread" or name == "SpreadRecovery") then
            instance.Value = 0
        end

        if ArsenalConfig.NoRecoil and name == "RecoilControl" then
            instance.Value = 0
        end
    end
end)

local SettingsTab = Window:AddTab({ Name = "Settings" })
local MenuContainer = SettingsTab:AddContainer({ Name = "Menu", Side = "Left", AutoSize = true })

MenuContainer:AddMenuBind({})
MenuContainer:AddWatermark({
    Watermark = "Arcane Hub | Arsenal",
    ShowFPS = true
})

MenuContainer:AddButton({ 
    Name = "Unload", 
    Unsafe = true, 
    Callback = function() 
        Library:Unload() 
    end 
})
