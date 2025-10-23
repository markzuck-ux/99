-- Script de teste para verificar se o projeto está funcionando corretamente
-- Execute este arquivo para testar todas as funcionalidades

print("=== TESTE DO PROJETO 99 NIGHTS ===")
print("Iniciando testes...")

-- Teste 1: Verificar se os arquivos existem
local function fileExists(path)
    local file = io.open(path, "r")
    if file then
        file:close()
        return true
    end
    return false
end

local filesToCheck = {
    "lib/rayfield.lua",
    "src/main.lua", 
    "config/settings.lua",
    "init.lua"
}

print("\n1. Verificando arquivos...")
for _, file in ipairs(filesToCheck) do
    if fileExists(file) then
        print("✓ " .. file .. " - OK")
    else
        print("✗ " .. file .. " - FALTANDO")
    end
end

-- Teste 2: Carregar configurações
print("\n2. Testando carregamento de configurações...")
local success, Settings = pcall(require, "config.settings")
if success then
    print("✓ Configurações carregadas com sucesso")
    print("  - Nome:", Settings.General.scriptName)
    print("  - Versão:", Settings.General.version)
    print("  - Autor:", Settings.General.author)
else
    print("✗ Erro ao carregar configurações:", Settings)
end

-- Teste 3: Carregar biblioteca Rayfield
print("\n3. Testando carregamento da biblioteca Rayfield...")
local success, Rayfield = pcall(require, "lib.rayfield")
if success then
    print("✓ Biblioteca Rayfield carregada com sucesso")
    
    -- Teste básico da biblioteca
    if type(Rayfield.CreateWindow) == "function" then
        print("✓ Função CreateWindow disponível")
    else
        print("✗ Função CreateWindow não encontrada")
    end
    
    if type(Rayfield.Notify) == "function" then
        print("✓ Função Notify disponível")
    else
        print("✗ Função Notify não encontrada")
    end
else
    print("✗ Erro ao carregar Rayfield:", Rayfield)
end

-- Teste 4: Carregar script principal
print("\n4. Testando carregamento do script principal...")
local success, MainScript = pcall(require, "src.main")
if success then
    print("✓ Script principal carregado com sucesso")
else
    print("✗ Erro ao carregar script principal:", MainScript)
end

-- Teste 5: Teste de integração
print("\n5. Testando integração completa...")
local success, result = pcall(dofile, "init.lua")
if success then
    print("✓ Inicialização completa bem-sucedida")
    
    -- Verificar se as variáveis globais foram definidas
    if _G.Rayfield then
        print("✓ Rayfield disponível globalmente")
    else
        print("✗ Rayfield não disponível globalmente")
    end
    
    if _G.Settings then
        print("✓ Settings disponível globalmente")
    else
        print("✗ Settings não disponível globalmente")
    end
    
    if _G.MainScript then
        print("✓ MainScript disponível globalmente")
    else
        print("✗ MainScript não disponível globalmente")
    end
else
    print("✗ Erro na inicialização completa:", result)
end

-- Teste 6: Verificar estrutura de pastas
print("\n6. Verificando estrutura de pastas...")
local folders = {"lib", "src", "config"}
for _, folder in ipairs(folders) do
    if fileExists(folder .. "/") then
        print("✓ Pasta " .. folder .. " existe")
    else
        print("✗ Pasta " .. folder .. " não existe")
    end
end

print("\n=== RESULTADO DOS TESTES ===")
print("Se todos os testes passaram, o projeto está funcionando corretamente!")
print("Você pode usar o arquivo 'init.lua' para inicializar o projeto.")
print("Para exemplos de uso, consulte 'example_usage.lua'")
print("Para documentação completa, consulte 'README.md'")
