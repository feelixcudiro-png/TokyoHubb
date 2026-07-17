-- TOKYOHUB KEY SYSTEM
-- Tema Azul  Work.ink

local LINK = httpswork.ink2KuOkey
local KEY_CORRETA = TOKYO-2026 -- troque pela key que quiser

-- Remove GUI antiga
pcall(function()
    game.CoreGui.TokyoHubDestroy()
end)

local gui = Instance.new(ScreenGui, game.CoreGui)
gui.Name = TokyoHub
gui.ResetOnSpawn = false

-- Blur
local blur = Instance.new(BlurEffect, game.Lighting)
blur.Size = 18

-- Frame principal
local frame = Instance.new(Frame, gui)
frame.Size = UDim2.new(0, 420, 0, 250)
frame.Position = UDim2.new(0.5, -210, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(15, 25, 45)
frame.BorderSizePixel = 0

Instance.new(UICorner, frame).CornerRadius = UDim.new(0, 18)

-- Sombra fake
local stroke = Instance.new(UIStroke, frame)
stroke.Color = Color3.fromRGB(0, 170, 255)
stroke.Thickness = 2

-- Título
local title = Instance.new(TextLabel, frame)
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = TOKYOHUB
title.Font = Enum.Font.GothamBlack
title.TextSize = 28
title.TextColor3 = Color3.fromRGB(0, 200, 255)

-- Sub
local sub = Instance.new(TextLabel, frame)
sub.Size = UDim2.new(1, 0, 0, 20)
sub.Position = UDim2.new(0, 0, 0, 45)
sub.BackgroundTransparency = 1
sub.Text = Insira sua Key para continuar
sub.Font = Enum.Font.Gotham
sub.TextSize = 14
sub.TextColor3 = Color3.fromRGB(180, 190, 210)

-- Caixa da key
local box = Instance.new(TextBox, frame)
box.Size = UDim2.new(0.86, 0, 0, 42)
box.Position = UDim2.new(0.07, 0, 0.33, 0)
box.PlaceholderText = Digite a Key aqui...
box.Text = 
box.Font = Enum.Font.Gotham
box.TextSize = 16
box.TextColor3 = Color3.new(1,1,1)
box.BackgroundColor3 = Color3.fromRGB(25, 40, 65)
box.BorderSizePixel = 0
Instance.new(UICorner, box).CornerRadius = UDim.new(0, 10)

-- Botão GET KEY
local getKey = Instance.new(TextButton, frame)
getKey.Size = UDim2.new(0.41, 0, 0, 42)
getKey.Position = UDim2.new(0.07, 0, 0.57, 0)
getKey.Text = GET KEY
getKey.Font = Enum.Font.GothamBold
getKey.TextSize = 16
getKey.TextColor3 = Color3.new(1,1,1)
getKey.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
getKey.BorderSizePixel = 0
Instance.new(UICorner, getKey).CornerRadius = UDim.new(0, 10)

-- Botão COPY LINK
local copyBtn = Instance.new(TextButton, frame)
copyBtn.Size = UDim2.new(0.41, 0, 0, 42)
copyBtn.Position = UDim2.new(0.52, 0, 0.57, 0)
copyBtn.Text = COPY LINK
copyBtn.Font = Enum.Font.GothamBold
copyBtn.TextSize = 16
copyBtn.TextColor3 = Color3.new(1,1,1)
copyBtn.BackgroundColor3 = Color3.fromRGB(35, 55, 90)
copyBtn.BorderSizePixel = 0
Instance.new(UICorner, copyBtn).CornerRadius = UDim.new(0, 10)

-- Botão verificar
local check = Instance.new(TextButton, frame)
check.Size = UDim2.new(0.86, 0, 0, 45)
check.Position = UDim2.new(0.07, 0, 0.79, 0)
check.Text = VERIFY KEY
check.Font = Enum.Font.GothamBlack
check.TextSize = 18
check.TextColor3 = Color3.new(1,1,1)
check.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
check.BorderSizePixel = 0
Instance.new(UICorner, check).CornerRadius = UDim.new(0, 12)

-- Abrir link
getKey.MouseButton1ClickConnect(function()
    if setclipboard then
        setclipboard(LINK)
    end
    gameGetService(StarterGui)SetCore(SendNotification, {
        Title = TokyoHub,
        Text = Link copiado! Abra o navegador e pegue sua key.,
        Duration = 5
    })
end)

-- Copiar link
copyBtn.MouseButton1ClickConnect(function()
    if setclipboard then
        setclipboard(LINK)
        gameGetService(StarterGui)SetCore(SendNotification, {
            Title = TokyoHub,
            Text = Link do Work.ink copiado!,
            Duration = 4
        })
    end
end)

-- Verificar key
check.MouseButton1ClickConnect(function()
    if box.Text == KEY_CORRETA then
        check.Text = ACCESS GRANTED
        check.BackgroundColor3 = Color3.fromRGB(0, 200, 120)
        wait(1)

        -- Fecha GUI
        guiDestroy()
        blurDestroy()

        -- AQUI VOCÊ COLOCA SEU SCRIPT PRINCIPAL
        loadstring(gameHttpGet(httpsraw.githubusercontent.comSEUUSUARIOSEUREPOmainmain.lua))()

    else
        check.Text = INVALID KEY
        check.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
        wait(1.5)
        check.Text = VERIFY KEY
        check.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    end
end)