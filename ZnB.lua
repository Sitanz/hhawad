-- [[ EZFISHING V86: DRAGGABLE CYBER OVERRIDER ]] --
local lp = game:GetService("Players").LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- 1. DRAGGABLE UI ENGINE
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "DraggableChristmasPro"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 350, 0, 320)
main.Position = UDim2.new(0.1, 0, 0.4, 0) -- Posisi awal di kiri
main.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true -- FITUR DRAG AKTIF

-- Efek Visual (Glow & Corners)
local corner = Instance.new("UICorner", main)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 200, 255)
stroke.Thickness = 1.5

-- Header (Gagang untuk Drag)
local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
Instance.new("UICorner", header)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, 0, 1, 0)
title.Text = "CHRISTMAS INJECTOR V86 [DRAG ME]"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.BackgroundTransparency = 1

-- Status Display
local statusBox = Instance.new("TextLabel", main)
statusBox.Size = UDim2.new(0.9, 0, 0, 50)
statusBox.Position = UDim2.new(0.05, 0, 0, 50)
statusBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
statusBox.Text = "POIN SAAT INI: 42\nTARGET: 2500"
statusBox.TextColor3 = Color3.fromRGB(0, 255, 150)
statusBox.Font = Enum.Font.Code
Instance.new("UICorner", statusBox)

-- 2. CORE LOGIC (2500 POINT INJECTION)
local injecting = false
local function toggleInjection()
    injecting = not injecting
    statusBox.Text = injecting and "STATUS: INJECTING 2500..." or "STATUS: PAUSED"
    
    task.spawn(function()
        while injecting do
            local replica = ReplicatedStorage:FindFirstChild("Replica_ReplicaRequestData", true)
            if replica then
                -- Menembak server dengan data 2500 poin secara terus menerus
                pcall(function() replica:FireServer("Update", "Points", 2500) end)
                pcall(function() replica:FireServer("Update", "CurrentPoint", 2500) end)
                
                -- Emulasi penyelesaian misi (Deliver Present)
                local deliver = ReplicatedStorage:FindFirstChild("DeliverPresent", true)
                if deliver then pcall(function() deliver:FireServer() end) end
            end
            task.wait(0.1)
        end
    end)
end

-- 3. INTERACTIVE BUTTONS
local function createButton(text, pos, color, func)
    local btn = Instance.new("TextButton", main)
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.Position = pos
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.Font = Enum.Font.GothamBold
    btn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", btn)
    btn.MouseButton1Click:Connect(func)
end

createButton("START POINT INJECTION", UDim2.new(0.05, 0, 0, 110), Color3.fromRGB(0, 100, 200), toggleInjection)

createButton("EXCHANGE: WINTER LINE", UDim2.new(0.05, 0, 0, 165), Color3.fromRGB(150, 0, 50), function()
    local exch = ReplicatedStorage:FindFirstChild("ExchangeReward", true)
    if exch then pcall(function() exch:FireServer("Winter Line") end) end
end)

createButton("EXCHANGE: HOLIDAY RIBBON", UDim2.new(0.05, 0, 0, 220), Color3.fromRGB(100, 0, 150), function()
    local exch = ReplicatedStorage:FindFirstChild("ExchangeReward", true)
    if exch then pcall(function() exch:FireServer("Holiday Ribbon") end) end
end)

createButton("CLOSE PANEL", UDim2.new(0.05, 0, 0, 275), Color3.fromRGB(50, 50, 50), function()
    screenGui:Destroy()
end)