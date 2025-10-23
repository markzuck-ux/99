-- Exemplo de uso do projeto 99 Nights
-- Este arquivo demonstra como usar o projeto local

-- Método 1: Carregar tudo através do init.lua
dofile("init.lua")

-- Método 2: Carregar componentes individuais
-- local Settings = require("config.settings")
-- local Rayfield = require("lib.rayfield")
-- local MainScript = require("src.main")

-- Exemplo de modificação de configurações
if Settings then
    print("Configurações carregadas:")
    print("- Nome do script:", Settings.General.scriptName)
    print("- Versão:", Settings.General.version)
    print("- Autor:", Settings.General.author)
    
    -- Modificar configurações em tempo de execução
    Settings.Movement.walkSpeed = 50
    Settings.ESP.enabled = true
    Settings.Aimbot.enabled = false
    
    print("Configurações modificadas com sucesso!")
end

-- Exemplo de uso da biblioteca Rayfield
if Rayfield then
    print("Biblioteca Rayfield carregada localmente!")
    
    -- Criar uma janela de exemplo
    local ExampleWindow = Rayfield:CreateWindow({
        Name = "Exemplo de Uso",
        LoadingTitle = "Carregando exemplo...",
        LoadingSubtitle = "Demonstração do projeto local"
    })
    
    -- Criar uma aba de exemplo
    local ExampleTab = ExampleWindow:CreateTab("Exemplo", 4483362458)
    
    -- Criar um botão de exemplo
    ExampleTab:CreateButton({
        Name = "Botão de Exemplo",
        Callback = function()
            Rayfield:Notify({
                Title = "Exemplo",
                Content = "Este é um exemplo de uso do projeto local!",
                Duration = 5
            })
        end
    })
    
    -- Criar um toggle de exemplo
    ExampleTab:CreateToggle({
        Name = "Toggle de Exemplo",
        CurrentValue = false,
        Callback = function(value)
            print("Toggle alterado para:", value)
        end
    })
    
    -- Criar um slider de exemplo
    ExampleTab:CreateSlider({
        Name = "Slider de Exemplo",
        Range = {0, 100},
        Increment = 1,
        Suffix = "%",
        CurrentValue = 50,
        Callback = function(value)
            print("Valor do slider:", value)
        end
    })
end

print("Exemplo de uso concluído!")
print("O projeto está funcionando corretamente com todas as dependências locais.")
