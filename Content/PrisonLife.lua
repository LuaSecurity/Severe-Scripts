--! optimize 2

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Functions
local function LoadLibrary()
    local Bytecode = game:HttpGet("https://raw.githubusercontent.com/DCHARLESAKAMRGREEN/Severe-Luas/main/Libraries/Pseudosynonym.lua")
    local Load = luau.load(Bytecode)
    return Load()
end

local Library = LoadLibrary()
local LocalPlayer = Players.LocalPlayer

-- Data
local TPS_LOCATIONS = {
    {"Yard", Vector3.new(784.12, 98, 2460.25)},
    {"Nexus", Vector3.new(875.78, 100, 2392.21)},
    {"Cafeteria", Vector3.new(901.37, 99.99, 2299.91)},
    {"Guard Station", Vector3.new(829.99, 99.99, 2295.10)},
    {"Armory", Vector3.new(830.47, 99.98, 2228.66)},
    {"Prison Cells", Vector3.new(917.76, 99.99, 2454.43)},
    {"Roof", Vector3.new(990.18, 118.99, 2324.80)},
    {"Criminal Base", Vector3.new(-936.75, 94.13, 2054.35)},
}

local WEAPON_POSITIONS = {
    ["MP5"] = Vector3.new(813.349609, 100.940002, 2228.259766),
    ["Remington 870"] = Vector3.new(-939.051147, 94.308517, 2038.193848),
    ["AK-47"] = Vector3.new(-932.034058, 94.368423, 2038.104858),
    ["M4A1"] = Vector3.new(847.501465, 100.735428, 2228.376465),
}

-- Utility Functions
local function GetRootPart()
    local Character = LocalPlayer.Character
    return Character and Character:FindFirstChild("HumanoidRootPart")
end

local function Teleport(Position)
    local Root = GetRootPart()
    if Root then
        Root.Position = Position
    end
end

local function HasWeapon(WeaponName)
    local Backpack = LocalPlayer:FindFirstChild("Backpack")
    local Character = LocalPlayer.Character
    return (Backpack and Backpack:FindFirstChild(WeaponName)) or (Character and Character:FindFirstChild(WeaponName))
end

local function SpawnWeapon(WeaponName, Position)
    local Root = GetRootPart()
    if not Root then return end

    local OriginalPosition = Root.Position
    local StartTime = tick()
    
    task.spawn(function()
        while not HasWeapon(WeaponName) and (tick() - StartTime) < 2 do
            Teleport(Position)
            task.wait(0.1)
        end
        Teleport(OriginalPosition)
    end)
end

-- UI Initialization
local Window = Library:CreateWindow({
    Title = "Arcane Hub",
    Tag = "Prison Life",
    Keybind = "F1",
    AutoShow = true
})

local MainTab = Window:AddTab({ Name = "Main" })

-- Weapons Container
local WeaponsContainer = MainTab:AddContainer({ Name = "Prison Life", Side = "Left", AutoSize = true })

for Name, Pos in pairs(WEAPON_POSITIONS) do
    WeaponsContainer:AddButton({
        Name = "Get " .. Name,
        Callback = function()
            SpawnWeapon(Name, Pos)
        end
    })
end

-- Teleports Container
local TPContainer = MainTab:AddContainer({ Name = "TPs", Side = "Right", AutoSize = true })

for _, Data in ipairs(TPS_LOCATIONS) do
    local Name = Data[1]
    local Pos = Data[2]
    TPContainer:AddButton({
        Name = "Teleport to " .. Name,
        Callback = function()
            Teleport(Pos)
        end
    })
end

-- Settings Tab
local SettingsTab = Window:AddTab({ Name = "Settings" })
local MenuContainer = SettingsTab:AddContainer({ Name = "Menu", Side = "Left", AutoSize = true })

MenuContainer:AddMenuBind({})
MenuContainer:AddWatermark({
    Watermark = "Arcane Hub | Prison Life",
    ShowFPS = true
})

MenuContainer:AddButton({ 
    Name = "Unload", 
    Unsafe = true, 
    Callback = function() 
        Library:Unload() 
    end 
})
