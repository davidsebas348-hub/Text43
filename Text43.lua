-- ======================
-- SBS HUB COMPLETO FINAL - ACTUALIZADO 3
-- ======================
if not game:IsLoaded() then game.Loaded:Wait() end

-- ======================
-- SERVICIOS
-- ======================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ======================
-- VARIABLES GENERALES
-- ======================
-- PLAYER ESP
local playerESPEnabled = false
local ESPs = {}

-- ======================
-- CREAR GUI PRINCIPAL
-- ======================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SBS_HUB"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0,500,0,350)
mainFrame.Position = UDim2.new(0.5,-250,0.5,-175)
mainFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = Color3.fromRGB(255,255,255)
stroke.Thickness = 2

-- ======================
-- DRAG GUI PRINCIPAL
-- ======================
do
    local dragging, dragStart, startPos, dragInput
    local function update(input)
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end

    mainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = mainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)

    mainFrame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then update(input) end
    end)
end

-- ======================
-- TITULO
-- ======================
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,50)
title.Position = UDim2.new(0,0,0,0)
title.BackgroundColor3 = Color3.fromRGB(0,0,0)
title.Text = "SBS HUB | COLOR OR DIE"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.TextWrapped = true
title.TextXAlignment = Enum.TextXAlignment.Center
title.TextYAlignment = Enum.TextYAlignment.Center
title.Parent = mainFrame

local line = Instance.new("Frame", mainFrame)
line.Size = UDim2.new(1,0,0,2)
line.Position = UDim2.new(0,0,0,50)
line.BackgroundColor3 = Color3.fromRGB(255,255,255)

-- ======================
-- FRAMES LATERALES
-- ======================
local leftFrame = Instance.new("Frame", mainFrame)
leftFrame.Size = UDim2.new(0,150,1,-52)
leftFrame.Position = UDim2.new(0,0,0,52)
leftFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)

local rightFrame = Instance.new("Frame", mainFrame)
rightFrame.Size = UDim2.new(1,-150,1,-52)
rightFrame.Position = UDim2.new(0,150,0,52)
rightFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)

local midLine = Instance.new("Frame", mainFrame)
midLine.Size = UDim2.new(0,2,1,-52)
midLine.Position = UDim2.new(0,150,0,52)
midLine.BackgroundColor3 = Color3.fromRGB(255,255,255)

-- ======================
-- FUNCION CREAR BOTONES
-- ======================
local function createButton(parent,text,y,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-20,0,30)
    b.Position = UDim2.new(0,10,0,y)
    b.BackgroundColor3 = Color3.fromRGB(20,20,20)
    b.TextColor3 = Color3.fromRGB(255,255,255)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.BorderSizePixel = 0
    b.Parent = parent
    b.MouseEnter:Connect(function() b.BackgroundColor3 = Color3.fromRGB(40,40,40) end)
    b.MouseLeave:Connect(function() b.BackgroundColor3 = Color3.fromRGB(20,20,20) end)
    b.MouseButton1Click:Connect(callback)
end

-- ======================
-- MENUS Y BOTONES
-- ======================
local menuOrder = {"MAIN","ESP","TP","YOUTUBE"}
local menuData = {
    ["MAIN"] = {"DESYNC","LOCALPLAYER","INVISIBLE","GODMODE"},
    ["ESP"] = {"ESP (Game)","ESP jugadores"},
    ["TP"] = {"MULTI TP","TP A JUGADORES"},
    ["YOUTUBE"] = {"YOUTUBE:SEBAS SCRIPT","SUSCRIBETE:)"}
}

local function clearFrame(frame)
    for _, v in pairs(frame:GetChildren()) do
        if v:IsA("TextButton") or v:IsA("TextLabel") then
            v:Destroy()
        end
    end
end

for _, menu in ipairs(menuOrder) do
    createButton(leftFrame, menu, 10 + (_-1)*35, function()
        clearFrame(rightFrame)

        local titleLabel = Instance.new("TextLabel", rightFrame)
        titleLabel.Size = UDim2.new(1,0,0,30)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Text = menu
        titleLabel.TextColor3 = Color3.fromRGB(255,255,255)
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.TextSize = 18

        local oy = 40
        for _, opt in ipairs(menuData[menu]) do
            createButton(rightFrame,opt,oy,function()
                -- MAIN
                if menu == "MAIN" then
                    if opt == "DESYNC" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text24/refs/heads/main/Text23.lua",true))()
                    elseif opt == "LOCALPLAYER" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text8/refs/heads/main/Text8.lua",true))()
                    elseif opt == "INVISIBLE" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text25/refs/heads/main/Text25.lua",true))()
                    elseif opt == "GODMODE" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text41/refs/heads/main/Text41.lua",true))()
                    end

                -- ESP
                elseif menu == "ESP" then
                    if opt == "ESP (Game)" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text40/refs/heads/main/Text40.lua", true))()
                    elseif opt == "ESP jugadores" then
                        playerESPEnabled = not playerESPEnabled
                    end

                -- TP
                elseif menu == "TP" then
                    if opt == "MULTI TP" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text39/refs/heads/main/Text39.lua", true))()
                    elseif opt == "TP A JUGADORES" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text42/refs/heads/main/Text42.lua", true))()
                    end

                -- YOUTUBE
                elseif menu == "YOUTUBE" then
                    if opt == "YOUTUBE:SEBAS SCRIPT" then
                        print("Botón YouTube ejecutado")
                    elseif opt == "SUSCRIBETE:)" then
                        print("Botón Suscribete ejecutado")
                    end
                end
            end)
            oy = oy + 40
        end
    end)
end

-- ======================
-- ICONO SBS PARA ABRIR/CERRAR
-- ======================
local toggle = Instance.new("TextButton", screenGui)
toggle.Size = UDim2.new(0,60,0,60)
toggle.Position = UDim2.new(1,-80,0,20)
toggle.BackgroundColor3 = Color3.fromRGB(20,20,20)
toggle.Text = "SBS"
toggle.TextColor3 = Color3.fromRGB(255,255,255)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 24
toggle.BorderSizePixel = 0

local corner = Instance.new("UICorner", toggle)
corner.CornerRadius = UDim.new(0.3,0)

local open = true
toggle.MouseButton1Click:Connect(function()
    open = not open
    mainFrame.Visible = open
end)

-- ======================
-- LOOP PRINCIPAL: PLAYER ESP
-- ======================
task.spawn(function()
    while task.wait(0.3) do
        if playerESPEnabled then
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer then
                    if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                        if not ESPs[plr] then
                            -- Crear Highlight
                            local hl = Instance.new("Highlight")
                            hl.Name = "PlayerESP_Highlight"
                            hl.Adornee = plr.Character
                            hl.FillColor = Color3.fromRGB(255,0,0)
                            hl.OutlineColor = Color3.fromRGB(255,255,255)
                            hl.FillTransparency = 0.5
                            hl.OutlineTransparency = 0
                            hl.Parent = plr.Character

                            -- Crear Billboard
                            local bill = Instance.new("BillboardGui")
                            bill.Name = "PlayerESP_Billboard"
                            bill.Adornee = plr.Character.HumanoidRootPart
                            bill.Size = UDim2.new(0,200,0,25)
                            bill.StudsOffset = Vector3.new(0,3,0)
                            bill.AlwaysOnTop = true
                            bill.Parent = plr.Character

                            local txt = Instance.new("TextLabel", bill)
                            txt.BackgroundTransparency = 1
                            txt.Size = UDim2.new(1,0,1,0)
                            txt.TextColor3 = Color3.new(1,1,1)
                            txt.TextStrokeTransparency = 0
                            txt.TextScaled = false
                            txt.Font = Enum.Font.SourceSansBold
                            txt.TextSize = 14
                            txt.Text = plr.DisplayName .. " (...)"

                            ESPs[plr] = {highlight=hl, billboard=bill, text=txt}
                        else
                            -- Actualizar distancia
                            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                            if hrp then
                                local localHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                                if localHRP then
                                    local dist = math.floor((localHRP.Position - hrp.Position).Magnitude)
                                    ESPs[plr].text.Text = string.format("%s | %d", plr.DisplayName, dist)
                                end
                            end
                        end
                    end
                end
            end
        else
            -- Destruir ESP si se desactiva
            for plr, data in pairs(ESPs) do
                if data.highlight then data.highlight:Destroy() end
                if data.billboard then data.billboard:Destroy() end
                ESPs[plr] = nil
            end
        end
    end
end)
