-- =====================================================
-- H HUB | Vortex & Nexus
-- COMPLETO: ESP, AIMBOT, AUTO-SHOT
-- =====================================================

-- SERVICES
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- =====================================================
-- SETTINGS
-- =====================================================
local Settings = {
    Aimbot = false,
    AutoShot = false,
    ESPLine = false,
    ESPBox = false,
    ESPSkeleton = false,

    AimPart = "Head",
    HSChance = 100,

    FOV = 120,
    Smooth = 10,
    Optimize = 5,
    AutoShotDistance = 45
}

-- =====================================================
-- FOV CIRCLE
-- =====================================================
local FOVCircle = Drawing.new("Circle")
FOVCircle.Color = Color3.fromRGB(255,0,0)
FOVCircle.Thickness = 2
FOVCircle.Filled = false
FOVCircle.Visible = true

-- =====================================================
-- GUI
-- =====================================================
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.ResetOnSpawn = false

local icon = Instance.new("TextButton", gui)
icon.Size = UDim2.fromOffset(55,55)
icon.Position = UDim2.new(0,20,0.5,-30)
icon.Text = "H"
icon.Font = Enum.Font.GothamBold
icon.TextSize = 24
icon.TextColor3 = Color3.fromRGB(170,0,255)
icon.BackgroundColor3 = Color3.fromRGB(25,25,25)
icon.BorderSizePixel = 0
Instance.new("UICorner",icon).CornerRadius = UDim.new(1,0)

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(420,500)
main.Position = UDim2.new(0.5,-210,0.5,-250)
main.BackgroundColor3 = Color3.fromRGB(18,18,18)
main.BorderSizePixel = 0
main.Visible = false
Instance.new("UICorner",main).CornerRadius = UDim.new(0,14)

icon.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

-- =====================================================
-- SCROLL + LAYOUT
-- =====================================================
local scroll = Instance.new("ScrollingFrame", main)
scroll.Size = UDim2.new(1,-20,1,-40)
scroll.Position = UDim2.fromOffset(10,10)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.ScrollBarImageTransparency = 0.3
scroll.BorderSizePixel = 0
scroll.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0,8)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- =====================================================
-- TOGGLE FUNCTION
-- =====================================================
local function Toggle(text,callback)
    local b = Instance.new("TextButton", scroll)
    b.Size = UDim2.new(1,0,0,34)
    b.Text = text.." : OFF"
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.fromRGB(35,35,35)
    b.BorderSizePixel = 0
    Instance.new("UICorner",b)

    local state = false
    b.MouseButton1Click:Connect(function()
        state = not state
        callback(state)
        if state then
            b.Text = text.." : ON"
            b.BackgroundColor3 = Color3.fromRGB(255,0,0)
        else
            b.Text = text.." : OFF"
            b.BackgroundColor3 = Color3.fromRGB(35,35,35)
        end
    end)
end

-- =====================================================
-- SLIDER FUNCTION
-- =====================================================
local function Slider(text,min,max,callback)
    local frame = Instance.new("Frame", scroll)
    frame.Size = UDim2.new(1,0,0,50)
    frame.BackgroundTransparency = 1

    local lbl = Instance.new("TextLabel", frame)
    lbl.Size = UDim2.new(1,0,0,18)
    lbl.Text = text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextColor3 = Color3.new(1,1,1)
    lbl.BackgroundTransparency = 1

    local bar = Instance.new("Frame", frame)
    bar.Position = UDim2.fromOffset(0,26)
    bar.Size = UDim2.new(1,0,0,6)
    bar.BackgroundColor3 = Color3.fromRGB(60,60,60)
    Instance.new("UICorner",bar)

    local fill = Instance.new("Frame", bar)
    fill.Size = UDim2.new(0.4,0,1,0)
    fill.BackgroundColor3 = Color3.fromRGB(170,0,255)
    Instance.new("UICorner",fill)

    local dragging=false
    bar.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
            dragging=true
        end
    end)
    UIS.InputEnded:Connect(function() dragging=false end)
    UIS.InputChanged:Connect(function(i)
        if dragging then
            local x = math.clamp((i.Position.X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)
            fill.Size = UDim2.new(x,0,1,0)
            callback(math.floor(min+(max-min)*x))
        end
    end)
end

-- =====================================================
-- BUTTON FUNCTION
-- =====================================================
local function Button(text,callback)
    local b = Instance.new("TextButton", scroll)
    b.Size = UDim2.new(1,0,0,30)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.fromRGB(45,45,45)
    b.BorderSizePixel = 0
    Instance.new("UICorner",b)
    b.MouseButton1Click:Connect(callback)
end

-- =====================================================
-- TOGGLES
-- =====================================================
Toggle("AIMBOT",function(v) Settings.Aimbot=v end)
Toggle("AUTO SHOT",function(v) Settings.AutoShot=v end)
Toggle("ESP LINE",function(v) Settings.ESPLine=v end)
Toggle("ESP BOX",function(v) Settings.ESPBox=v end)
Toggle("ESP SKELETON",function(v) Settings.ESPSkeleton=v end)

-- =====================================================
-- SLIDERS
-- =====================================================
Slider("FOV (50-360)",50,360,function(v) Settings.FOV=v end)
Slider("HS % (50-100)",50,100,function(v) Settings.HSChance=v end)
Slider("SUAVIZAÇÃO",1,30,function(v) Settings.Smooth=v end)
Slider("OTIMIZAÇÃO",1,10,function(v) Settings.Optimize=v end)

-- =====================================================
-- AIMPART BUTTON (CABEÇA ⇄ PEITO ⇄ CABEÇA)
-- =====================================================
local AimModes = {
    {Name="CABEÇA", Part="Head"},
    {Name="PEITO", Part="Chest"}
}
local aimIndex = 1
local AimBtn = Instance.new("TextButton", scroll)
AimBtn.Size = UDim2.new(1,0,0,30)
AimBtn.Text = "PUXAR: CABEÇA"
AimBtn.Font = Enum.Font.GothamBold
AimBtn.TextSize = 13
AimBtn.TextColor3 = Color3.new(1,1,1)
AimBtn.BackgroundColor3 = Color3.fromRGB(45,45,45)
AimBtn.BorderSizePixel = 0
Instance.new("UICorner",AimBtn)

AimBtn.MouseButton1Click:Connect(function()
    aimIndex = aimIndex + 1
    if aimIndex > #AimModes then aimIndex = 1 end
    Settings.AimPart = AimModes[aimIndex].Part
    AimBtn.Text = "PUXAR: "..AimModes[aimIndex].Name
end)

-- =====================================================
-- FOV UPDATE
-- =====================================================
RunService.RenderStepped:Connect(function()
    local vp = Camera.ViewportSize
    FOVCircle.Position = Vector2.new(vp.X/2, vp.Y/2)
    FOVCircle.Radius = Settings.FOV
end)

-- =====================================================
-- ESP SYSTEM (LINE, BOX, SKELETON)
-- =====================================================
local ESPObjects = {}
local ESPColor = Color3.fromRGB(170,0,255)

local function ClearESP(player)
    if ESPObjects[player] then
        for _,obj in pairs(ESPObjects[player]) do
            if obj.Remove then obj:Remove() end
        end
        ESPObjects[player] = nil
    end
end

local function CreateESP(player)
    if player == LocalPlayer then return end
    ESPObjects[player] = {}

    -- LINE
    local line = Drawing.new("Line")
    line.Color = ESPColor
    line.Thickness = 1
    line.Visible = false

    -- BOX
    local box = {}
    for i=1,4 do
        local l = Drawing.new("Line")
        l.Color = ESPColor
        l.Thickness = 1
        l.Visible = false
        box[i]=l
    end

    -- SKELETON (simples)
    local skeleton = {}
    for i=1,2 do
        local l = Drawing.new("Line")
        l.Color = ESPColor
        l.Thickness = 1
        l.Visible = false
        skeleton[i]=l
    end

    ESPObjects[player] = {Line=line, Box=box, Skeleton=skeleton}
end

for _,p in pairs(Players:GetPlayers()) do CreateESP(p) end
Players.PlayerAdded:Connect(CreateESP)
Players.PlayerRemoving:Connect(ClearESP)

-- =====================================================
-- UPDATE ESP
-- =====================================================
RunService.RenderStepped:Connect(function()
    local center = Camera.ViewportSize/2
    for player,objs in pairs(ESPObjects) do
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        if not root or not hum or hum.Health<=0 then
            objs.Line.Visible=false
            for _,l in pairs(objs.Box) do l.Visible=false end
            for _,l in pairs(objs.Skeleton) do l.Visible=false end
            continue
        end

        local rootPos, onScreen = Camera:WorldToViewportPoint(root.Position)
        if not onScreen then
            objs.Line.Visible=false
            for _,l in pairs(objs.Box) do l.Visible=false end
            for _,l in pairs(objs.Skeleton) do l.Visible=false end
            continue
        end

        -- LINE (TOPO)
        if Settings.ESPLine then
            objs.Line.From = Vector2.new(center.X,0)
            objs.Line.To = Vector2.new(rootPos.X, rootPos.Y)
            objs.Line.Visible = true
        else
            objs.Line.Visible=false
        end

        -- BOX
        if Settings.ESPBox then
            local size = Vector3.new(4,6,0)
            local top = Camera:WorldToViewportPoint(root.Position + Vector3.new(0,size.Y/2,0))
            local bottom = Camera:WorldToViewportPoint(root.Position - Vector3.new(0,size.Y/2,0))
            local width = math.abs(top.Y-bottom.Y)/2
            local tl = Vector2.new(rootPos.X-width, top.Y)
            local tr = Vector2.new(rootPos.X+width, top.Y)
            local bl = Vector2.new(rootPos.X-width, bottom.Y)
            local br = Vector2.new(rootPos.X+width, bottom.Y)
            objs.Box[1].From, objs.Box[1].To = tl,tr
            objs.Box[2].From, objs.Box[2].To = tr,br
            objs.Box[3].From, objs.Box[3].To = br,bl
            objs.Box[4].From, objs.Box[4].To = bl,tl
            for _,l in pairs(objs.Box) do l.Visible=true end
        else
            for _,l in pairs(objs.Box) do l.Visible=false end
        end

        -- SKELETON
        if Settings.ESPSkeleton then
            local head = char:FindFirstChild("Head")
            local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
            if head and torso then
                local h = Camera:WorldToViewportPoint(head.Position)
                local t = Camera:WorldToViewportPoint(torso.Position)
                objs.Skeleton[1].From, objs.Skeleton[1].To = Vector2.new(h.X,h.Y), Vector2.new(t.X,t.Y)
                objs.Skeleton[1].Visible = true
            end
        else
            for _,l in pairs(objs.Skeleton) do l.Visible=false end
        end
    end
end)

-- =====================================================
-- AIMBOT + AUTO SHOT
-- =====================================================
local function IsEnemy(player)
    if not player or player==LocalPlayer then return false end
    if LocalPlayer.Team and player.Team then return player.Team~=LocalPlayer.Team end
    return true
end

local function GetClosestTarget()
    local closest,shortest = nil, math.huge
    local center = Camera.ViewportSize/2
    for _,player in pairs(Players:GetPlayers()) do
        if IsEnemy(player) then
            local char = player.Character
            local hum = char and char:FindFirstChild("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local part = char and char:FindFirstChild(Settings.AimPart)
            if hum and hum.Health>0 and root and part then
                local pos,onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local dist = (Vector2.new(pos.X,pos.Y)-center).Magnitude
                    if dist<=Settings.FOV and dist<shortest then
                        shortest = dist
                        closest = part
                    end
                end
            end
        end
    end
    return closest
end

local function Shoot()
    mouse1press()
    task.wait(0.03)
    mouse1release()
end

RunService.RenderStepped:Connect(function()
    local target = GetClosestTarget()
    if not target then return end

    if Settings.Aimbot then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
    end

    if Settings.AutoShot then
        local root = target.Parent:FindFirstChild("HumanoidRootPart")
        if root then
            local dist = (Camera.CFrame.Position - root.Position).Magnitude
            if dist<=Settings.AutoShotDistance then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
                Shoot()
            end
        end
    end
end)

-- =====================================================
-- FOOTER
-- =====================================================
local footer = Instance.new("TextLabel", main)
footer.Size = UDim2.new(1,0,0,20)
footer.Position = UDim2.new(0,0,1,-25)
footer.Text = "Criado por: Vortex & Nexus"
footer.Font = Enum.Font.GothamBold
footer.TextSize = 13
footer.TextColor3 = Color3.fromRGB(170,0,255)
footer.BackgroundTransparency = 1
footer.TextXAlignment = Enum.TextXAlignment.Center
