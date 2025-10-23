# 99 Nights in the Forest - Script Lua Local

Este é um projeto Lua localizado que contém todos os scripts necessários para executar o script "99 Nights in the Forest" sem dependências externas.

## 📁 Estrutura do Projeto

```
99/
├── lib/                    # Bibliotecas externas
│   └── rayfield.lua       # Biblioteca Rayfield UI (versão local)
├── src/                    # Código fonte principal
│   └── main.lua           # Script principal do jogo
├── config/                 # Arquivos de configuração
│   └── settings.lua       # Configurações do script
├── init.lua               # Arquivo de inicialização
├── 99.lua                 # Script original (com dependências externas)
├── 991.lua                # Biblioteca Rayfield original
└── README.md              # Este arquivo
```

## 🚀 Como Usar

### Opção 1: Usar o Script Local (Recomendado)
1. Execute o arquivo `init.lua` no seu ambiente Lua/Roblox
2. Todas as dependências serão carregadas localmente

### Opção 2: Usar o Script Principal
1. Execute o arquivo `src/main.lua` diretamente
2. Certifique-se de que a biblioteca Rayfield está no caminho correto

### Opção 3: Script Original
1. Execute o arquivo `99.lua` (requer conexão com internet para baixar Rayfield)

## ⚙️ Configurações

Todas as configurações podem ser modificadas no arquivo `config/settings.lua`:

- **ESP Settings**: Configurações de ESP para itens e NPCs
- **Aimbot Settings**: Configurações do sistema de aimbot
- **Auto Farm Settings**: Configurações de farm automático
- **Movement Settings**: Configurações de movimento e velocidade
- **Anti Death Settings**: Configurações de proteção contra morte
- **Visual Settings**: Configurações visuais (neblina, etc.)

## 🎮 Funcionalidades

### 🏠 Home Tab
- **Teleport to Campfire**: Teleporta para a fogueira
- **Teleport to Grinder**: Teleporta para o triturador
- **Speedhack**: Controle de velocidade de movimento
- **Item ESP**: Mostra itens no mapa
- **NPC ESP**: Mostra NPCs no mapa
- **Auto Tree Farm**: Farm automático de árvores pequenas
- **Auto Log Farm**: Farm automático de troncos
- **Aimbot**: Sistema de mira automática (botão direito)
- **Fly**: Sistema de voo (WASD + Space + Shift)
- **Anti Death Teleport**: Teleporte automático quando próximo de inimigos
- **No Fog**: Remove a neblina do jogo

### 🧲 Teleport Tab
- Botões para teleportar para todos os itens disponíveis no jogo

### 🌳 Log Farm Tab
- **Use Old Sack**: Usa saco velho (5 troncos)
- **Use Good Sack**: Usa saco bom (15 troncos)

### 🛡️ Anti Death Tab
- **Detection Radius**: Raio de detecção de inimigos
- **Avoid [NPC]**: Toggles para evitar NPCs específicos

## 🔧 Controles

- **Q**: Ativar/Desativar voo
- **Botão Direito**: Ativar aimbot (quando habilitado)
- **WASD**: Movimento (normal e voo)
- **Space**: Subir (no voo)
- **Shift**: Descer (no voo)

## 📋 Requisitos

- Roblox Studio ou Roblox Client
- Interpretador Lua compatível
- Acesso ao jogo "99 Nights in the Forest"

## 🛠️ Desenvolvimento

### Adicionando Novas Funcionalidades
1. Modifique o arquivo `src/main.lua`
2. Adicione configurações em `config/settings.lua` se necessário
3. Teste as funcionalidades

### Modificando a Interface
1. Edite as funções de criação de UI no arquivo `src/main.lua`
2. A biblioteca Rayfield está em `lib/rayfield.lua`

### Atualizando Configurações
1. Modifique `config/settings.lua`
2. Reinicie o script para aplicar as mudanças

## ⚠️ Avisos

- Este script é para fins educacionais
- Use com responsabilidade
- Respeite os termos de serviço do Roblox
- Algumas funcionalidades podem ser detectadas como cheats

## 📝 Changelog

### v1.0.0
- Versão inicial com todas as funcionalidades
- Biblioteca Rayfield localizada
- Sistema de configuração modular
- Documentação completa

## 🤝 Contribuições

Para contribuir com o projeto:
1. Faça um fork do projeto
2. Crie uma branch para sua feature
3. Faça commit das mudanças
4. Abra um Pull Request

## 📄 Licença

Este projeto é fornecido "como está" sem garantias. Use por sua própria conta e risco.

## 👨‍💻 Autor

**Raygull** - Desenvolvedor original do script

---

*Última atualização: 23/10/2025*
