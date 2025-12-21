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

local farm_positions = {
    Vector3.new(-50.31, 44, 817.38),
    Vector3.new(-53.42, 44, 1996.92),
    Vector3.new(-62.30, 44, 2764.22),
    Vector3.new(-57.29, 44, 3572.89),
    Vector3.new(-50.01, 44, 4363.34),
    Vector3.new(-39.57, 44, 5137.95),
    Vector3.new(-47.36, 44, 5958.25),
    Vector3.new(-46.75, 44, 6711.18),
    Vector3.new(-45.88, 44, 7511.21),
    Vector3.new(-42.04, 44, 8261.71),
    Vector3.new(-58.36, -360.43, 9490.37)
}

local teamPositions = {
    ["Black Team"] = Vector3.new(-591.06, -9.74, -69.76),
    ["Green Team"] = Vector3.new(-590.48, -9.72, 293.16),
    ["Yellow Team"] = Vector3.new(-591.22, -9.72, 639.22),
    ["Magenta Team"] = Vector3.new(483.06, -9.72, 648),
    ["Blue Team"] = Vector3.new(484.32, -9.72, 301.48),
    ["Red Team"] = Vector3.new(485.22, -9.72, -65.09),
    ["White Team"] = Vector3.new(-48.90, -9.72, -608.51)
}

local function Teleport(pos)
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.Position = pos
    end
end

local Window = Library:CreateWindow({
    Title = "Arcane Hub",
    Tag = "BABFT",
    Keybind = "RightShift",
    AutoShow = true
})

local MainTab = Window:AddTab({ Name = "Main" })
local FarmContainer = MainTab:AddContainer({ Name = "Autofarm", Side = "Left", AutoSize = true })

local FarmActive = false
FarmContainer:AddToggle({
    Name = "Autofarm",
    Value = false,
    Callback = function(Value)
        FarmActive = Value
        if FarmActive then
            task.spawn(function()
                while FarmActive do
                    for _, pos in ipairs(farm_positions) do
                        if not FarmActive then break end
                        Teleport(pos)
                        task.wait(1.8)
                    end
                    if FarmActive then
                        task.wait(15)
                    end
                end
            end)
        end
    end
})

local TPContainer = MainTab:AddContainer({ Name = "TPs", Side = "Right", AutoSize = true })

for teamName, pos in pairs(teamPositions) do
    TPContainer:AddButton({
        Name = teamName,
        Callback = function()
            Teleport(pos)
        end
    })
end

local SettingsTab = Window:AddTab({ Name = "Settings" })
local MenuContainer = SettingsTab:AddContainer({ Name = "Menu", Side = "Left", AutoSize = true })

MenuContainer:AddMenuBind({})
MenuContainer:AddWatermark({
    Watermark = "Arcane Hub | BABFT",
    ShowFPS = true
})

MenuContainer:AddButton({ 
    Name = "Unload", 
    Unsafe = true, 
    Callback = function() 
        FarmActive = false
        Library:Unload() 
    end 
})
