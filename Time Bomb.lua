local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local fugirLigado = false

game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        fugirLigado = not fugirLigado
        print("Fugir:", fugirLigado)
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
