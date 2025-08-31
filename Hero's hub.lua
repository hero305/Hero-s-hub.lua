-- LocalScript (coloque em StarterPlayerScripts ou rode pelo executor)

-- Criando a ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Criando o Frame principal
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 500, 0, 300)
MainFrame.Position = UDim2.new(0.25, 0, 0.25, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true

-- UICorner para bordas arredondadas
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Título
local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.Text = "Exemplo"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 20

-- UICorner do título
local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

-- ScrollingFrame da esquerda (categorias)
local LeftFrame = Instance.new("ScrollingFrame")
LeftFrame.Parent = MainFrame
LeftFrame.Size = UDim2.new(0.3, 0, 0.85, 0)
LeftFrame.Position = UDim2.new(0, 0, 0.15, 0)
LeftFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
LeftFrame.ScrollBarThickness = 6
LeftFrame.BorderSizePixel = 0

-- UIListLayout para organizar botões na esquerda
local LeftLayout = Instance.new("UIListLayout")
LeftLayout.Parent = LeftFrame
LeftLayout.SortOrder = Enum.SortOrder.LayoutOrder
LeftLayout.Padding = UDim.new(0, 5)

-- Categorias
local categorias = {"Farm", "Esp", "Dungeon", "Player", "Visual", "Menu", "Config"}

-- ScrollingFrame da direita (ações)
local RightFrame = Instance.new("ScrollingFrame")
RightFrame.Parent = MainFrame
RightFrame.Size = UDim2.new(0.7, 0, 0.85, 0)
RightFrame.Position = UDim2.new(0.3, 0, 0.15, 0)
RightFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
RightFrame.ScrollBarThickness = 6
RightFrame.BorderSizePixel = 0

local RightLayout = Instance.new("UIListLayout")
RightLayout.Parent = RightFrame
RightLayout.SortOrder = Enum.SortOrder.LayoutOrder
RightLayout.Padding = UDim.new(0, 5)

-- Função para criar botões
local function criarBotao(nome, parent, callback)
    local Btn = Instance.new("TextButton")
    Btn.Parent = parent
    Btn.Size = UDim2.new(1, -10, 0, 30)
    Btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Btn.Text = nome
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.SourceSans
    Btn.TextSize = 18

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 8)
    BtnCorner.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)

    return Btn
end

-- Criar botões da esquerda (categorias)
for _, nome in ipairs(categorias) do
    criarBotao(nome, LeftFrame, function()
        -- Limpar os botões da direita antes de adicionar novos
        for _, child in ipairs(RightFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end

        -- Criar botões de ação para cada categoria
        for i = 1, 5 do
            criarBotao(nome .. " Ação " .. i, RightFrame, function()
                print("Categoria: " .. nome .. " | Ação: " .. i)
            end)
        end
    end)
end
