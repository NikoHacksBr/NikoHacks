--[[
    NIKO HACKS - Script Completo para Mobile
    Funcionalidades:
    - Speed/Jump ajustáveis
    - Fly (joystick nativo + direção da câmera)
    - Noclip
    - Multi Jump (pulo infinito no ar)
    - Teleport por Toque
    - ESP (ver jogadores)
    - Aimbot (mirar no mais próximo)
    - Invisível
    - Full Bright
    - Rejoin
    - Server Hop
    - Freecam
    - X-Ray
    - FreezeCam
    - Tracers
]]

local Player = game.Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Mouse = Player:GetMouse()
local Camera = workspace.CurrentCamera
local TeleportService = game:GetService("TeleportService")

-- ========== INTERFACE ==========
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NikoMenu"
ScreenGui.Parent = game.CoreGui

-- Frame principal (arrastável)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 400)
MainFrame.Position = UDim2.new(0.5, -140, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Sombra externa
local Shadow = Instance.new("UIStroke")
Shadow.Color = Color3.fromRGB(0, 0, 0)
Shadow.Thickness = 3
Shadow.Transparency = 0.5
Shadow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Shadow.Parent = MainFrame

-- Cantos arredondados
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

-- Borda vermelha interna
local Border = Instance.new("Frame")
Border.Size = UDim2.new(1, -4, 1, -4)
Border.Position = UDim2.new(0, 2, 0, 2)
Border.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
Border.BorderSizePixel = 0
Border.ZIndex = 0
Border.Parent = MainFrame

local BorderCorner = Instance.new("UICorner")
BorderCorner.CornerRadius = UDim.new(0, 10)
BorderCorner.Parent = Border

-- Fundo interno
local InnerFrame = Instance.new("Frame")
InnerFrame.Size = UDim2.new(1, -6, 1, -6)
InnerFrame.Position = UDim2.new(0, 3, 0, 3)
InnerFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
InnerFrame.BorderSizePixel = 0
InnerFrame.Parent = MainFrame

local InnerCorner = Instance.new("UICorner")
InnerCorner.CornerRadius = UDim.new(0, 8)
InnerCorner.Parent = InnerFrame

-- Título
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 35)
TitleBar.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = InnerFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleBar

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(0, 200, 1, 0)
TitleText.Position = UDim2.new(0, 10, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "NIKO HACKS"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 18
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

-- Botão fechar
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 28, 0, 28)
CloseButton.Position = UDim2.new(1, -34, 0, 4)
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CloseButton.BorderSizePixel = 0
CloseButton.Text = "✕"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 16
CloseButton.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

-- Botão minimizar
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 28, 0, 28)
MinimizeButton.Position = UDim2.new(1, -68, 0, 4)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Text = "−"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.TextSize = 20
MinimizeButton.Parent = TitleBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizeButton

-- Conteúdo
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -20, 1, -50)
ContentFrame.Position = UDim2.new(0, 10, 0, 40)
ContentFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ContentFrame.BorderSizePixel = 0
ContentFrame.Parent = InnerFrame

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 6)
ContentCorner.Parent = ContentFrame

local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(180, 0, 0)
ScrollingFrame.Parent = ContentFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollingFrame

-- ========== FUNÇÕES AUXILIARES ==========
local function CreateButton(text, parent)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.Parent = parent

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn

    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end)
    return btn
end

local function CreateLabel(text, parent)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -10, 0, 20)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 14
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent
    return lbl
end

local function CreateTextBox(labelText, placeholder, parent)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 50)
    frame.BackgroundTransparency = 1
    frame.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 18)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local tb = Instance.new("TextBox")
    tb.Size = UDim2.new(1, 0, 0, 28)
    tb.Position = UDim2.new(0, 0, 0, 22)
    tb.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    tb.BorderSizePixel = 0
    tb.Text = ""
    tb.PlaceholderText = placeholder
    tb.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
    tb.TextColor3 = Color3.fromRGB(255, 255, 255)
    tb.Font = Enum.Font.Gotham
    tb.TextSize = 14
    tb.ClearTextOnFocus = false
    tb.Parent = frame

    local tbCorner = Instance.new("UICorner")
    tbCorner.CornerRadius = UDim.new(0, 6)
    tbCorner.Parent = tb

    return tb
end

local function AddSeparator(parent)
    local sep = Instance.new("Frame")
    sep.Size = UDim2.new(1, -10, 0, 1)
    sep.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    sep.BorderSizePixel = 0
    sep.Parent = parent
end

-- ========== SEÇÕES DO MENU ==========
CreateLabel("MOVIMENTO", ScrollingFrame)
local SpeedTextBox = CreateTextBox("WalkSpeed", "16", ScrollingFrame)
local JumpPowerTextBox = CreateTextBox("JumpPower", "50", ScrollingFrame)

local ApplySpeedButton = CreateButton("Aplicar Speed/Jump", ScrollingFrame)
ApplySpeedButton.MouseButton1Click:Connect(function()
    local humanoid = Player.Character and Player.Character:FindFirstChild("Humanoid")
    if humanoid then
        local spd = tonumber(SpeedTextBox.Text)
        local jmp = tonumber(JumpPowerTextBox.Text)
        if spd and spd > 0 then humanoid.WalkSpeed = spd end
        if jmp and jmp > 0 then humanoid.JumpPower = jmp end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== FLY ==========
CreateLabel("FLY", ScrollingFrame)
local FlySpeedTextBox = CreateTextBox("Fly Speed", "50", ScrollingFrame)

local FlyButton = CreateButton("Ativar Fly", ScrollingFrame)
local flyEnabled = false
local flyConnection
local bodyVelocity, bodyGyro

-- Botões de altitude
local AltitudeControls = Instance.new("Frame")
AltitudeControls.Size = UDim2.new(0, 70, 0, 120)
AltitudeControls.Position = UDim2.new(1, -80, 0.5, -60)
AltitudeControls.BackgroundTransparency = 1
AltitudeControls.Visible = false
AltitudeControls.Parent = ScreenGui

local function CreateAltitudeButton(name, position, color, parent)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 56, 0, 56)
    btn.Position = position
    btn.BackgroundColor3 = color
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 28
    btn.AutoButtonColor = false
    btn.Parent = parent

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 12)
    btnCorner.Parent = btn

    return btn
end

local BtnUp = CreateAltitudeButton("▲", UDim2.new(0, 7, 0, 0), Color3.fromRGB(0, 150, 0), AltitudeControls)
local BtnDown = CreateAltitudeButton("▼", UDim2.new(0, 7, 0, 65), Color3.fromRGB(150, 0, 0), AltitudeControls)

local upPressed = false
local downPressed = false

BtnUp.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        upPressed = true
    end
end)
BtnUp.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        upPressed = false
    end
end)

BtnDown.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        downPressed = true
    end
end)
BtnDown.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        downPressed = false
    end
end)

FlyButton.MouseButton1Click:Connect(function()
    flyEnabled = not flyEnabled
    local char = Player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")

    if not (char and root and hum) then
        flyEnabled = false
        return
    end

    if flyEnabled then
        FlyButton.Text = "Desativar Fly"
        FlyButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        AltitudeControls.Visible = true

        hum.PlatformStand = true
        hum.AutoRotate = false

        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000)
        bodyVelocity.Velocity = Vector3.zero
        bodyVelocity.P = 10000
        bodyVelocity.Parent = root

        bodyGyro = Instance.new("BodyGyro")
        bodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        bodyGyro.P = 10000
        bodyGyro.CFrame = root.CFrame
        bodyGyro.Parent = root

        flyConnection = RunService.RenderStepped:Connect(function()
            if not (char and root and root.Parent and hum) then
                flyEnabled = false
                FlyButton.Text = "Ativar Fly"
                FlyButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                AltitudeControls.Visible = false
                if flyConnection then flyConnection:Disconnect() end
                if bodyVelocity then bodyVelocity:Destroy() end
                if bodyGyro then bodyGyro:Destroy() end
                return
            end

            local speed = tonumber(FlySpeedTextBox.Text) or 50
            local moveDir = Vector3.zero
            local camera = workspace.CurrentCamera

            if camera then
                local camLook = camera.CFrame.LookVector
                local camRight = camera.CFrame.RightVector

                local humMove = hum.MoveDirection
                if humMove.Magnitude > 0.1 then
                    local forwardProjected = camLook * Vector3.new(1,0,1)
                    if forwardProjected.Magnitude > 0.01 then
                        forwardProjected = forwardProjected.Unit
                    else
                        forwardProjected = Vector3.new(0,0,-1)
                    end

                    local rightProjected = camRight * Vector3.new(1,0,1)
                    if rightProjected.Magnitude > 0.01 then
                        rightProjected = rightProjected.Unit
                    else
                        rightProjected = Vector3.new(1,0,0)
                    end

                    local forwardAmount = humMove:Dot(forwardProjected)
                    local rightAmount = humMove:Dot(rightProjected)

                    moveDir += camLook * forwardAmount + camRight * rightAmount
                end

                if upPressed then
                    moveDir += Vector3.new(0, 1, 0)
                end
                if downPressed then
                    moveDir -= Vector3.new(0, 1, 0)
                end
            end

            if moveDir.Magnitude > 0 then
                bodyVelocity.Velocity = moveDir.Unit * speed
            else
                bodyVelocity.Velocity = Vector3.zero
            end

            bodyGyro.CFrame = root.CFrame
        end)
    else
        FlyButton.Text = "Ativar Fly"
        FlyButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        AltitudeControls.Visible = false

        if flyConnection then flyConnection:Disconnect() end
        if bodyVelocity then bodyVelocity:Destroy() end
        if bodyGyro then bodyGyro:Destroy() end
        if hum then
            hum.PlatformStand = false
            hum.AutoRotate = true
        end
        upPressed = false
        downPressed = false
    end
end)

AddSeparator(ScrollingFrame)

-- ========== MULTI JUMP ==========
CreateLabel("MULTI JUMP", ScrollingFrame)
local MultiJumpButton = CreateButton("Ativar Multi Jump", ScrollingFrame)
local multiJumpEnabled = false
local jumpRequestConnection

local function onJumpRequest()
    if not multiJumpEnabled then return end
    local char = Player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not root or not hum then return end

    local state = hum:GetState()
    if state ~= Enum.HumanoidStateType.Landed and state ~= Enum.HumanoidStateType.Running and state ~= Enum.HumanoidStateType.Seated then
        root.Velocity = Vector3.new(root.Velocity.X, 50, root.Velocity.Z)
    end
end

MultiJumpButton.MouseButton1Click:Connect(function()
    multiJumpEnabled = not multiJumpEnabled
    if multiJumpEnabled then
        MultiJumpButton.Text = "Desativar Multi Jump"
        MultiJumpButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        jumpRequestConnection = UserInputService.JumpRequest:Connect(onJumpRequest)
    else
        MultiJumpButton.Text = "Ativar Multi Jump"
        MultiJumpButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        if jumpRequestConnection then
            jumpRequestConnection:Disconnect()
            jumpRequestConnection = nil
        end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== TELEPORT ==========
CreateLabel("TELEPORT", ScrollingFrame)
local TeleportButton = CreateButton("Ativar Teleport", ScrollingFrame)
local teleportEnabled = false
local teleportConnection

TeleportButton.MouseButton1Click:Connect(function()
    teleportEnabled = not teleportEnabled
    if teleportEnabled then
        TeleportButton.Text = "Desativar Teleport"
        TeleportButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        teleportConnection = Mouse.Button1Down:Connect(function()
            if not teleportEnabled then return end
            local char = Player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                local targetPos = Mouse.Hit.Position
                root.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))
            end
        end)
    else
        TeleportButton.Text = "Ativar Teleport"
        TeleportButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        if teleportConnection then
            teleportConnection:Disconnect()
            teleportConnection = nil
        end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== NOCLIP ==========
CreateLabel("NOCLIP", ScrollingFrame)
local NoclipButton = CreateButton("Ativar Noclip", ScrollingFrame)
local noclipEnabled = false
local noclipConnection

NoclipButton.MouseButton1Click:Connect(function()
    noclipEnabled = not noclipEnabled
    if noclipEnabled then
        NoclipButton.Text = "Desativar Noclip"
        NoclipButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        noclipConnection = RunService.Stepped:Connect(function()
            if Player.Character then
                for _, v in ipairs(Player.Character:GetDescendants()) do
                    if v:IsA("BasePart") and v.CanCollide then
                        v.CanCollide = false
                    end
                end
            end
        end)
    else
        NoclipButton.Text = "Ativar Noclip"
        NoclipButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        if noclipConnection then noclipConnection:Disconnect() end
        if Player.Character then
            for _, v in ipairs(Player.Character:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.CanCollide = true
                end
            end
        end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== FREECAM ==========
CreateLabel("FREECAM", ScrollingFrame)
local FreecamButton = CreateButton("Ativar Freecam", ScrollingFrame)
local freecamEnabled = false
local freecamConnection
local freecamStartCFrame

FreecamButton.MouseButton1Click:Connect(function()
    freecamEnabled = not freecamEnabled
    if freecamEnabled then
        FreecamButton.Text = "Desativar Freecam"
        FreecamButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        
        local char = Player.Character
        if char then
            freecamStartCFrame = Camera.CFrame
        end
        
        local freecamSpeed = 50
        
        freecamConnection = RunService.RenderStepped:Connect(function()
            if not freecamEnabled then return end
            
            local moveDir = Vector3.zero
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                moveDir += Camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                moveDir -= Camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                moveDir -= Camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                moveDir += Camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                moveDir += Vector3.new(0, 1, 0)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                moveDir -= Vector3.new(0, 1, 0)
            end
            
            if moveDir.Magnitude > 0 then
                Camera.CFrame = Camera.CFrame + (moveDir.Unit * freecamSpeed * 0.05)
            end
            
            Camera.CameraType = Enum.CameraType.Scriptable
        end)
    else
        FreecamButton.Text = "Ativar Freecam"
        FreecamButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        
        Camera.CameraType = Enum.CameraType.Custom
        if freecamConnection then
            freecamConnection:Disconnect()
            freecamConnection = nil
        end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== X-RAY ==========
CreateLabel("X-RAY", ScrollingFrame)
local XRayButton = CreateButton("Ativar X-Ray", ScrollingFrame)
local xrayEnabled = false
local xrayConnection
local originalTransparencies = {}

XRayButton.MouseButton1Click:Connect(function()
    xrayEnabled = not xrayEnabled
    if xrayEnabled then
        XRayButton.Text = "Desativar X-Ray"
        XRayButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        
        -- Guarda transparências originais e aplica X-Ray
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Transparency < 1 then
                originalTransparencies[obj] = obj.Transparency
                obj.Transparency = 0.7
            end
        end
        
        -- Monitora novos objetos
        xrayConnection = workspace.DescendantAdded:Connect(function(obj)
            if obj:IsA("BasePart") and obj.Transparency < 1 then
                originalTransparencies[obj] = obj.Transparency
                obj.Transparency = 0.7
            end
        end)
    else
        XRayButton.Text = "Ativar X-Ray"
        XRayButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        
        if xrayConnection then
            xrayConnection:Disconnect()
            xrayConnection = nil
        end
        
        -- Restaura transparências
        for obj, originalTrans in pairs(originalTransparencies) do
            if obj and obj.Parent then
                obj.Transparency = originalTrans
            end
        end
        originalTransparencies = {}
    end
end)

AddSeparator(ScrollingFrame)

-- ========== FREEZECAM ==========
CreateLabel("FREEZECAM", ScrollingFrame)
local FreezeCamButton = CreateButton("Ativar FreezeCam", ScrollingFrame)
local freezecamEnabled = false
local freezecamConnection
local frozenCFrame

FreezeCamButton.MouseButton1Click:Connect(function()
    freezecamEnabled = not freezecamEnabled
    if freezecamEnabled then
        FreezeCamButton.Text = "Desativar FreezeCam"
        FreezeCamButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        
        frozenCFrame = Camera.CFrame
        
        freezecamConnection = RunService.RenderStepped:Connect(function()
            if not freezecamEnabled then return end
            Camera.CFrame = frozenCFrame
            Camera.CameraType = Enum.CameraType.Scriptable
        end)
    else
        FreezeCamButton.Text = "Ativar FreezeCam"
        FreezeCamButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        
        Camera.CameraType = Enum.CameraType.Custom
        if freezecamConnection then
            freezecamConnection:Disconnect()
            freezecamConnection = nil
        end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== ESP ==========
CreateLabel("ESP", ScrollingFrame)
local ESPButton = CreateButton("Ativar ESP", ScrollingFrame)
local espEnabled = false
local espConnections = {}

local function createESP(targetPlayer)
    local character = targetPlayer.Character
    if not character then return end
    
    local head = character:FindFirstChild("Head")
    local humanoid = character:FindFirstChild("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not head or not root then return end

    -- Billboard com nome e distância
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP_Billboard"
    billboard.Size = UDim2.new(0, 200, 0, 40)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 20)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = targetPlayer.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 14
    nameLabel.Parent = billboard

    local distanceLabel = Instance.new("TextLabel")
    distanceLabel.Size = UDim2.new(1, 0, 0, 20)
    distanceLabel.Position = UDim2.new(0, 0, 0, 20)
    distanceLabel.BackgroundTransparency = 1
    distanceLabel.Text = "0m"
    distanceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    distanceLabel.Font = Enum.Font.Gotham
    distanceLabel.TextSize = 12
    distanceLabel.Parent = billboard

    -- Box 3D ao redor do jogador
    local box = Instance.new("SelectionBox")
    box.Name = "ESP_Box"
    box.Color3 = Color3.fromRGB(255, 0, 0)
    box.LineThickness = 0.05
    box.Transparency = 0.5
    box.Adornee = root
    box.Parent = root

    -- Atualizar distância
    local connection = RunService.RenderStepped:Connect(function()
        if not character or not character.Parent then
            billboard:Destroy()
            box:Destroy()
            return
        end
        local myChar = Player.Character
        if myChar and myChar:FindFirstChild("HumanoidRootPart") then
            local dist = (myChar.HumanoidRootPart.Position - root.Position).Magnitude
            distanceLabel.Text = math.floor(dist) .. "m"
        end
    end)

    table.insert(espConnections, connection)
end

local function removeESP(targetPlayer)
    local character = targetPlayer.Character
    if not character then return end
    local billboard = character:FindFirstChild("Head") and character.Head:FindFirstChild("ESP_Billboard")
    if billboard then billboard:Destroy() end
    local root = character:FindFirstChild("HumanoidRootPart")
    if root then
        local box = root:FindFirstChild("ESP_Box")
        if box then box:Destroy() end
    end
end

ESPButton.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    if espEnabled then
        ESPButton.Text = "Desativar ESP"
        ESPButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        
        for _, p in ipairs(game.Players:GetPlayers()) do
            if p ~= Player then
                if p.Character then
                    createESP(p)
                end
                p.CharacterAdded:Connect(function()
                    if espEnabled then createESP(p) end
                end)
            end
        end
        
        game.Players.PlayerAdded:Connect(function(p)
            if espEnabled then
                p.CharacterAdded:Connect(function()
                    createESP(p)
                end)
            end
        end)
    else
        ESPButton.Text = "Ativar ESP"
        ESPButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        
        for _, p in ipairs(game.Players:GetPlayers()) do
            if p ~= Player then
                removeESP(p)
            end
        end
        
        for _, conn in ipairs(espConnections) do
            conn:Disconnect()
        end
        espConnections = {}
    end
end)

AddSeparator(ScrollingFrame)

-- ========== TRACERS ==========
CreateLabel("TRACERS", ScrollingFrame)
local TracersButton = CreateButton("Ativar Tracers", ScrollingFrame)
local tracersEnabled = false
local tracersConnection
local tracerLines = {}

TracersButton.MouseButton1Click:Connect(function()
    tracersEnabled = not tracersEnabled
    if tracersEnabled then
        TracersButton.Text = "Desativar Tracers"
        TracersButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        
        tracersConnection = RunService.RenderStepped:Connect(function()
            -- Limpa linhas antigas
            for _, line in ipairs(tracerLines) do
                line:Destroy()
            end
            tracerLines = {}
            
            local myChar = Player.Character
            if not myChar then return end
            local myRoot = myChar:FindFirstChild("HumanoidRootPart")
            if not myRoot then return end
            
            local screenPos = Camera:WorldToScreenPoint(myRoot.Position)
            
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= Player and p.Character then
                    local targetRoot = p.Character:FindFirstChild("HumanoidRootPart")
                    if targetRoot then
                        local targetScreenPos = Camera:WorldToScreenPoint(targetRoot.Position)
                        
                        if screenPos.Z > 0 and targetScreenPos.Z > 0 then
                            local line = Drawing.new("Line")
                            line.From = Vector2.new(screenPos.X, screenPos.Y)
                            line.To = Vector2.new(targetScreenPos.X, targetScreenPos.Y)
                            line.Color = Color3.fromRGB(255, 0, 0)
                            line.Thickness = 1
                            line.Transparency = 0.7
                            line.Visible = true
                            table.insert(tracerLines, line)
                        end
                    end
                end
            end
        end)
    else
        TracersButton.Text = "Ativar Tracers"
        TracersButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        
        if tracersConnection then
            tracersConnection:Disconnect()
            tracersConnection = nil
        end
        
        for _, line in ipairs(tracerLines) do
            line:Destroy()
        end
        tracerLines = {}
    end
end)

AddSeparator(ScrollingFrame)

-- ========== AIMBOT ==========
CreateLabel("AIMBOT", ScrollingFrame)
local AimbotButton = CreateButton("Ativar Aimbot", ScrollingFrame)
local aimbotEnabled = false
local aimbotConnection

AimbotButton.MouseButton1Click:Connect(function()
    aimbotEnabled = not aimbotEnabled
    if aimbotEnabled then
        AimbotButton.Text = "Desativar Aimbot
            "AimbotButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        
        aimbotConnection = RunService.RenderStepped:Connect(function()
            if not aimbotEnabled then return end
            local myChar = Player.Character
            if not myChar then return end
            local myRoot = myChar:FindFirstChild("HumanoidRootPart")
            if not myRoot then return end
            
            local closestPlayer = nil
            local closestDist = math.huge
            
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= Player and p.Character then
                    local head = p.Character:FindFirstChild("Head")
                    local root = p.Character:FindFirstChild("HumanoidRootPart")
                    if head and root then
                        local dist = (myRoot.Position - root.Position).Magnitude
                        if dist < closestDist then
                            closestDist = dist
                            closestPlayer = head
                        end
                    end
                end
            end
            
            if closestPlayer then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, closestPlayer.Position)
            end
        end)
    else
        AimbotButton.Text = "Ativar Aimbot"
        AimbotButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        if aimbotConnection then
            aimbotConnection:Disconnect()
            aimbotConnection = nil
        end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== INVISÍVEL ==========
CreateLabel("INVISÍVEL", ScrollingFrame)
local InvisibleButton = CreateButton("Ficar Invisível", ScrollingFrame)
local invisibleEnabled = false
local invisibleConnection

InvisibleButton.MouseButton1Click:Connect(function()
    invisibleEnabled = not invisibleEnabled
    if invisibleEnabled then
        InvisibleButton.Text = "Ficar Visível"
        InvisibleButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        
        invisibleConnection = RunService.RenderStepped:Connect(function()
            if Player.Character then
                for _, part in ipairs(Player.Character:GetDescendants()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.Transparency = 0.9
                    end
                end
            end
        end)
    else
        InvisibleButton.Text = "Ficar Invisível"
        InvisibleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        if invisibleConnection then
            invisibleConnection:Disconnect()
            invisibleConnection = nil
        end
        if Player.Character then
            for _, part in ipairs(Player.Character:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.Transparency = 0
                end
            end
        end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== FULL BRIGHT ==========
CreateLabel("FULL BRIGHT", ScrollingFrame)
local FullBrightButton = CreateButton("Ativar Full Bright", ScrollingFrame)
local fullBrightEnabled = false

FullBrightButton.MouseButton1Click:Connect(function()
    fullBrightEnabled = not fullBrightEnabled
    if fullBrightEnabled then
        FullBrightButton.Text = "Desativar Full Bright"
        FullBrightButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
        game.Lighting.Brightness = 3
        game.Lighting.ClockTime = 14
        game.Lighting.FogEnd = 100000
        game.Lighting.GlobalShadows = false
        game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    else
        FullBrightButton.Text = "Ativar Full Bright"
        FullBrightButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        game.Lighting.Brightness = 1
        game.Lighting.ClockTime = 14
        game.Lighting.FogEnd = 10000
        game.Lighting.GlobalShadows = true
        game.Lighting.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
    end
end)

AddSeparator(ScrollingFrame)

-- ========== REJOIN ==========
CreateLabel("SERVIDOR", ScrollingFrame)
local RejoinButton = CreateButton("Rejoin (Mesmo Servidor)", ScrollingFrame)
RejoinButton.MouseButton1Click:Connect(function()
    TeleportService:Teleport(game.PlaceId, Player)
end)

local ServerHopButton = CreateButton("Server Hop (Aleatório)", ScrollingFrame)
ServerHopButton.MouseButton1Click:Connect(function()
    local Http = game:GetService("HttpService")
    local servers = {}
    local success, result = pcall(function()
        return Http:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=100"))
    end)
    
    if success and result and result.data then
        for _, server in ipairs(result.data) do
            if server.playing < server.maxPlayers and server.id ~= game.JobId then
                table.insert(servers, server.id)
            end
        end
        
        if #servers > 0 then
            local randomServer = servers[math.random(1, #servers)]
            TeleportService:TeleportToPlaceInstance(game.PlaceId, randomServer, Player)
        end
    end
end)

AddSeparator(ScrollingFrame)

-- ========== RESET ==========
local ResetButton = CreateButton("Resetar Personagem", ScrollingFrame)
ResetButton.MouseButton1Click:Connect(function()
    if Player.Character then
        Player.Character:BreakJoints()
    end
end)

-- ========== MINIMIZAR / ABRIR ==========
local isMinimized = false
local originalSize = MainFrame.Size

local OpenButton = Instance.new("TextButton")
OpenButton.Size = UDim2.new(0, 48, 0, 48)
OpenButton.Position = UDim2.new(0, 20, 0.5, -24)
OpenButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
OpenButton.BorderSizePixel = 0
OpenButton.Text = "+"
OpenButton.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenButton.Font = Enum.Font.GothamBold
OpenButton.TextSize = 30
OpenButton.Visible = false
OpenButton.Parent = ScreenGui

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(0, 12)
OpenCorner.Parent = OpenButton

local OpenShadow = Instance.new("UIStroke")
OpenShadow.Color = Color3.fromRGB(0, 0, 0)
OpenShadow.Thickness = 2
OpenShadow.Transparency = 0.5
OpenShadow.Parent = OpenButton

MinimizeButton.MouseButton1Click:Connect(function()
    isMinimized = true
    ContentFrame.Visible = false
    MainFrame.Size = UDim2.new(0, 280, 0, 35)
    OpenButton.Visible = true
end)

OpenButton.MouseButton1Click:Connect(function()
    isMinimized = false
    ContentFrame.Visible = true
    MainFrame.Size = originalSize
    OpenButton.Visible = false
end)

CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenButton.Visible = true
end)

OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenButton.Visible = false
    if isMinimized then
        ContentFrame.Visible = false
        MainFrame.Size = UDim2.new(0, 280, 0, 35)
    else
        ContentFrame.Visible = true
        MainFrame.Size = originalSize
    end
end)

ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 1600)
