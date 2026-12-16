local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

local fugirLigado = false

-- CRIAR O BOTÃO NA TELA
local Botao = Instance.new("TextButton")
Botao.Parent = CoreGui
Botao.Size = UDim2.new(0, 150, 0, 60)
Botao.Position = UDim2.new(0.05, 0, 0.7, 0)
Botao.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Botao.Text = "OFF"
Botao.TextColor3 = Color3.fromRGB(255, 255, 255)
Botao.Font = Enum.Font.GothamBold
Botao.TextSize = 22

Botao.MouseButton1Down:Connect(function()
    fugirLigado = not fugirLigado
    if fugirLigado then
        Botao.Text = "ON"
        Botao.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
    else
        Botao.Text = "OFF"
        Botao.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end
end)

while task.wait(0.1) do
    if not fugirLigado then continue end
    
    local meuPersonagem = LocalPlayer.Character
    if meuPersonagem and meuPersonagem:FindFirstChild("HumanoidRootPart") and meuPersonagem:FindFirstChild("Humanoid") then
        local minhaRaiz = meuPersonagem.HumanoidRootPart
        local meuHumanoid = meuPersonagem.Humanoid
        
        local distanciaMinima = 15
        local alguemPerto = false
        local direcaoAfastar = Vector3.new(0, 0, 0)
        
        for _, jogador in pairs(Players:GetPlayers()) do
            if jogador ~= LocalPlayer and jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart") then
                local raizInimigo = jogador.Character.HumanoidRootPart
                local distancia = (minhaRaiz.Position - raizInimigo.Position).Magnitude
                
                if distancia < distanciaMinima then
                    alguemPerto = true
                    direcaoAfastar = direcaoAfastar + (minhaRaiz.Position - raizInimigo.Position).Unit
                end
            end
        end
        
        if alguemPerto then
            direcaoAfastar = Vector3.new(direcaoAfastar.X, 0, direcaoAfastar.Z).Unit
            meuHumanoid:MoveTo(minhaRaiz.Position + direcaoAfastar * 8)
        end
    end
end
