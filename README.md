# Dragon Flight

**Jogo 3D de dragão em mundo procedural infinito - Desktop App (Electron)**

![Dragon Flight](assets/banner.png)

## 🎮 Sobre

Dragon Flight é um jogo onde você controla um dragão voando em um mundo infinito gerado proceduralmente. Escolha entre 12 espécies únicas, cada uma com atributos de voo, pouso e movimento completamente diferentes.

### ✨ Características Principais

- **12 Espécies de Dragão** - Cada uma com stats únicos: Wyvern Verdejante (equilibrado), Dragão das Brasas (pesado/potente), Serpente Celeste (planador), Dragão Glacial (alta altitude), Wyrm das Dunas (rápido no chão), Dragão Tempestade (mais rápido), Dragão do Pântano (muita stamina/água), Dragão Cristalino (pequeno/ágil), Dragão Ancião (gigante/planagem), Dragão Sombrio (furtivo), Dragão Coral (nadador), Wyvern Rochoso (escala encostas)
- **Mundo Procedural Infinito** - Terreno determinístico (mesma seed = mesmo mundo), biomas contínuos, decoração por chunks
- **Física de Voo Realista** - Timestep fixo 120Hz, sustentação baseada em velocidade, ar rarefeito em altitude, mergulho e pouso assistido
- **Sistema de Pouso/Decolagem** - Máquina de estados simples, pouso assistido (tecla S perto do chão), decolagem com stamina
- **Gráficos 3D Otimizados** - WebGL2, instancing de tiles de terreno, heightmap em textura GPU, shaders customizados, partículas
- **Detecção de Hardware** - Aplica preset de qualidade automático (Low/Medium/High/Ultra) baseado em GPU/CPU/RAM
- **App Desktop Nativo** - Electron com auto-update, installer NSIS (Windows), DMG (macOS), AppImage (Linux)

## 🎯 Controles

| Ação | Teclado | Gamepad |
|------|---------|---------|
| Mover horizontal | A/D ou ←/→ | Left Stick |
| Bater asas / Decolar | W, ↑ ou Espaço (segurar) | A (segurar) |
| Descer / Mergulho / Pouso assistido | S ou ↓ | B |
| Trocar dragão | Q / E | LB / RB |
| Novo mundo (nova seed) | R | - |
| Debug overlay | F3 | - |
| Pausar | P | Start |
| Capturar tela | F12 | - |
| Zoom câmera | = / - | DPad ↑/↓ |
| Modo câmera | C | - |

## 🛠️ Desenvolvimento

### Pré-requisitos

- Node.js 18+
- npm 9+

### Instalação

```bash
# Clone o repositório
git clone https://github.com/dragonflight/dragon-flight.git
cd dragon-flight

# Instale dependências
npm ci

# Desenvolvimento (com hot reload)
npm run dev

# Build para produção
npm run build

# Build para plataforma específica
npm run build:win    # Windows (NSIS + Portable)
npm run build:mac    # macOS (DMG + ZIP)
npm run build:linux  # Linux (AppImage + DEB)
```

### Estrutura do Projeto

```
dragon-flight/
├── electron/           # Processo principal Electron
│   ├── main.js         # Entry point, window management, IPC
│   ├── preload.js      # Secure bridge (contextBridge)
│   └── hardware.js     # Hardware detection & quality presets
├── src/                # Renderer process (game)
│   ├── game.js         # Main game loop, initialization
│   ├── world.js        # Procedural world, heightmap, terrain tiles
│   ├── dragon.js       # Dragon geometry, species variations
│   ├── player.js       # Physics, flight, landing, ground movement
│   ├── camera.js       # 3D camera with smooth follow
│   ├── renderer.js     # WebGL2 rendering pipeline
│   ├── input.js        # Keyboard, gamepad, touch input
│   ├── ui.js           # Menus, HUD, toasts, modals
│   ├── settings.js     # Persistent configuration
│   ├── dragon-species.js # 12 species definitions
│   └── utils.js        # Math, random, noise, pools
├── assets/             # Icons, license, banners
├── build/              # Installer configs (NSIS, entitlements)
└── scripts/            # Build automation
```

## 🏗️ Arquitetura Técnica

### Renderer Pipeline (WebGL2)
- **Sky Shader** - Atmosfera procedural com sol, nuvens fBm, estrelas
- **Terrain Shader** - Heightmap sampling em vertex shader, biome blending em fragment
- **Mesh Shader** - Dragões, decorações com materiais (corpo, asa, chifre, olho, glow)
- **Water Shader** - Fresnel, ondas geradas, espuma
- **Particle Shader** - Point sprites com pool de 1500-3000 partículas

### Mundo Procedural
- **Heightmap Cache** - Textura 256×256 R32F atualizada por chunk
- **Terrain Tiles** - 49 tiles instanciados (7×7), mesh única 128×128
- **Biomes** - 6 biomas contínuos (floresta, deserto, tundra, pântano, rocha, pico nevado)
- **Decoration** - Instanced por tipo/bioma, culling por distância

### Física (120Hz Fixed Timestep)
- **Voo** - Horizontal: aceleração para target speed; Vertical: gravidade + sustentação (glide) + flap
- **Pouso** - Raycast contínuo, máquina de estados (flying ↔ grounded), pouso assistido
- **Chão** - Movimento relativo ao yaw, verificação de inclinação maxSlope
- **Anti-tunneling** - Velocidades clampadas, contato checado todo step

### Qualidade Adaptativa
| Preset | Terrain Tiles | Heightmap | Partículas | Sombras | Bloom | FXAA | MSAA |
|--------|---------------|-----------|------------|---------|-------|------|------|
| Low    | 64², R=2      | 128²      | 300        | ❌      | ❌    | ❌   | ❌   |
| Medium | 96², R=3      | 192²      | 800        | ❌      | ✅    | ✅   | ❌   |
| High   | 128², R=3     | 256²      | 1500       | ✅      | ✅    | ✅   | ✅   |
| Ultra  | 128², R=4     | 512²      | 3000       | ✅      | ✅    | ✅   | ✅   |

## 📦 Distribuição

### Windows
- **NSIS Installer** - `DragonFlight-Setup-1.0.0.exe` (com shortcuts, auto-start, firewall)
- **Portable** - `DragonFlight-1.0.0-portable.exe` (sem instalação)

### macOS
- **DMG** - `DragonFlight-1.0.0.dmg` (assinado, notarizado)
- **ZIP** - `DragonFlight-1.0.0-mac.zip`

### Linux
- **AppImage** - `DragonFlight-1.0.0.AppImage` (run anywhere)
- **DEB** - `dragonflight_1.0.0_amd64.deb` (apt install)

### Auto-Update
- Verificação a cada 4 horas
- Download em background
- Instalação na próxima inicialização

## 🧪 Testes

```bash
# Auto-teste completo (60 simulações: 12 espécies × 5 seeds × 60s)
# Abra no navegador: http://localhost:5173?test=1
# Ou no Electron: electron . --test

# Critérios de aceite:
# - Todas as 60 simulações: ok=true
# - Pelo menos 1 pouso na maioria
# - y >= groundAt(x,z) sempre
# - Sem NaN em posição/velocidade/stamina
```

## 📝 Scripts Disponíveis

```json
{
  "start": "electron .",
  "dev": "electron . --dev",
  "build": "node scripts/build.js",
  "build:win": "node scripts/build.js --win",
  "build:mac": "node scripts/build.js --mac",
  "build:linux": "node scripts/build.js --linux",
  "pack": "electron-builder --dir",
  "dist": "electron-builder"
}
```

## 🤝 Contribuindo

1. Fork o projeto
2. Crie branch (`git checkout -b feature/nova-feature`)
3. Commit (`git commit -am 'Adiciona nova feature'`)
4. Push (`git push origin feature/nova-feature`)
5. Pull Request

## 📄 Licença

MIT License - veja [LICENSE](LICENSE) ou [assets/license.txt](assets/license.txt)

## 🔗 Links

- **Issues**: https://github.com/dragonflight/issues
- **Discord**: https://discord.gg/dragonflight
- **Wiki**: https://github.com/dragonflight/wiki

---

**Dragon Flight** - voe livre em mundos infinitos! 🐉✨