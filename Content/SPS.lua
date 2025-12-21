--! optimize 2

-- Services
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

-- Functions
local function LoadLibrary()
    local Bytecode = game:HttpGet("https://raw.githubusercontent.com/DCHARLESAKAMRGREEN/Severe-Luas/main/Libraries/Pseudosynonym.lua")
    local Load = luau.load(Bytecode)
    return Load()
end

local Library = LoadLibrary()
local LocalPlayer = Players.LocalPlayer

-- Configuration
local ORB_PART_NAME = "0"
local ORBS_PATH_SEGMENTS = {"Map", "Stages", "Boosts"}

-- State Management
local AutoFarmEnabled = false
local OrbsPerSecond = 60

-- Utility Functions
local function GetRootPart()
    local Character = LocalPlayer.Character
    return Character and Character:FindFirstChild("HumanoidRootPart")
end

local function FindOrbContainer()
    local Container = Workspace
    for _, Name in ipairs(ORBS_PATH_SEGMENTS) do
        Container = Container:FindFirstChild(Name)
        if not Container then return nil end
    end
    return Container
end

local function FindBestOrb()
    local Leaderstats = LocalPlayer:FindFirstChild("leaderstats")
    local WorldVal = Leaderstats and Leaderstats:FindFirstChild("WORLD")
    if not WorldVal then return nil end

    local OrbParent = FindOrbContainer()
    if not OrbParent then return nil end

    local CurrentWorldFolder = OrbParent:FindFirstChild(tostring(WorldVal.Value))
    if not CurrentWorldFolder then return nil end

    local BestPriority = -1
    local BestOrbPart = nil

    for _, OrbModel in ipairs(CurrentWorldFolder:GetChildren()) do
        local PriorityStr = string.match(OrbModel.Name, "(%d+)$")
        local Priority = tonumber(PriorityStr) or 0

        if Priority > BestPriority then
            local TargetPart = OrbModel:FindFirstChild(ORB_PART_NAME)
            if TargetPart then
                BestPriority = Priority
                BestOrbPart = TargetPart
            end
        end
    end

    return BestOrbPart
end

-- Teleport Logic
local function TeleportToOrb(TargetPart)
    local HRP = GetRootPart()
    if HRP and TargetPart then
        HRP.Position = TargetPart.Position
    end
end

-- Initialization
local Window = Library:CreateWindow({
    Title = "Arcane Hub",
    Tag = "Strongest Punch",
    Keybind = "F1",
    AutoShow = true
})

local MainTab = Window:AddTab({ Name = "Arcane" })
local FarmContainer = MainTab:AddContainer({ Name = "Strongest Punch Man Simulator", Side = "Left", AutoSize = true })

FarmContainer:AddToggle({
    Name = "Auto Farm",
    Value = false,
    Callback = function(Value)
        AutoFarmEnabled = Value
        if AutoFarmEnabled then
            task.spawn(function()
                while AutoFarmEnabled do
                    local Target = FindBestOrb()
                    if Target then
                        TeleportToOrb(Target)
                        local Delay = 1 / math.clamp(OrbsPerSecond, 1, 60)
                        task.wait(Delay)
                    else
                        task.wait(0.5)
                    end
                end
            end)
        end
    end
})

FarmContainer:AddSlider({
    Name = "Orbs Per Second",
    Min = 1,
    Max = 60,
    Default = 60,
    Rounding = 1,
    Callback = function(Value)
        OrbsPerSecond = Value
    end
})

local SettingsTab = Window:AddTab({ Name = "Settings" })
local MenuContainer = SettingsTab:AddContainer({ Name = "Menu", Side = "Left", AutoSize = true })

MenuContainer:AddMenuBind({})
MenuContainer:AddWatermark({
    Watermark = "Arcane Hub | Strongest Punch",
    ShowFPS = true
})

MenuContainer:AddButton({ 
    Name = "Unload", 
    Unsafe = true, 
    Callback = function() 
        AutoFarmEnabled = false
        Library:Unload() 
    end 
})
