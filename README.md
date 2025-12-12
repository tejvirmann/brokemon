# BROKEMON

Brokémon, an instant hood classic. A Pokemon-style game available in two versions:
1. **TypeScript Web Version** - Custom game built with React and Canvas
2. **GBA Version** - Full Pokémon Emerald ROM hack for authentic retro gameplay

## 🎮 Quick Start

### TypeScript Web Version
```bash
npm install
npm start
```
Visit `http://localhost:5173` to play in your browser.

### GBA Version
```bash
# Build the ROM
./build-rom.sh

# Play locally with mGBA
brew install mgba
mgba pokeemerald/pokeemerald.gba

# Or transfer pokeemerald.gba to your phone for GBA4iOS/Delta
```

---

## 🕹️ GBA Development Guide

### How GBA Development Works

The GBA version is built from **pokeemerald**, a complete decompilation of Pokémon Emerald written in C. Here's the workflow:

1. **Edit Source Code** - Modify C files in `pokeemerald/src/`, data in `pokeemerald/data/`, or graphics in `pokeemerald/graphics/`
2. **Compile** - Run `./build-rom.sh` to compile C code into a `.gba` ROM file
3. **Test** - Load the ROM in an emulator (mGBA, VBA) or on real hardware
4. **Iterate** - Make changes and rebuild

### Development Environment

**Required Tools** (already installed):
- **devkitARM** - GBA C compiler toolchain
- **agbcc** - Custom GCC fork for GBA
- **Build tools** - scaninc, preproc, gbagfx, mapjson, wav2agb, etc.

**Environment Variables** (in `~/.zshrc`):
```bash
export DEVKITPRO=/opt/devkitpro
export DEVKITARM=$DEVKITPRO/devkitARM
export PATH="$DEVKITARM/bin:$PATH"
```

### Building the ROM

```bash
# Quick build (uses build script)
./build-rom.sh

# Manual build
cd pokeemerald
export DEVKITPRO=/opt/devkitpro
export DEVKITARM=$DEVKITPRO/devkitARM
make -j4

# Clean build (if things break)
make clean
make -j4
```

**Output:** `pokeemerald/pokeemerald.gba` (16MB file)

### Making Modifications

#### Change Title Screen Text
Edit `pokeemerald/data/text/intro_text.inc`:
```c
gText_PressStart:: @ 81DB3D8
    .string "BROKEMON EDITION\n"
    .string "PRESS START$"
```

#### Rename Pokémon
Edit `pokeemerald/src/data/pokemon/species_info.h`:
```c
[SPECIES_TREECKO] = {
    .baseHP = 40,
    .baseAttack = 45,
    .speciesName = _("GRASS-MON"),  // Changed from "TREECKO"
    // ...
}
```

#### Replace Graphics
1. Create new sprites (same dimensions as originals)
2. Replace files in `pokeemerald/graphics/pokemon/`
3. Rebuild ROM

### Testing

**Desktop Emulators:**
```bash
# mGBA (recommended)
brew install mgba
mgba pokeemerald/pokeemerald.gba

# VisualBoyAdvance
brew install visualboyadvance-m
vbam pokeemerald/pokeemerald.gba
```

**iOS:**
1. Transfer `pokeemerald.gba` to iPhone via AirDrop/Files
2. Open in GBA4iOS or Delta emulator
3. Play!

**Web (not yet implemented):**
- Will use a JavaScript GBA emulator (gbajs3, IodineGBA, or mGBA-WASM)
- ROM will be embedded in the React app
- See "Web Integration" section below

---

## 🌐 Web Integration (Coming Soon)

To embed the GBA ROM in your TypeScript website:

### Option 1: Use gbajs3 (Recommended)
```bash
npm install gbajs3
```

Create `src/components/Brokemon/GBAEmulator.tsx`:
```tsx
import { useEffect, useRef } from 'react';

export const GBAEmulator = () => {
  const canvasRef = useRef<HTMLCanvasElement>(null);
  
  useEffect(() => {
    // Load emulator and ROM
    fetch('/roms/brokemon.gba')
      .then(res => res.arrayBuffer())
      .then(data => {
        // Initialize emulator with ROM data
        // (implementation details depend on chosen library)
      });
  }, []);

  return <canvas ref={canvasRef} width={240} height={160} />;
};
```

### Option 2: Use IodineGBA
Lightweight alternative, similar setup.

### Option 3: Use mGBA-WASM
Most accurate but larger file size.

**Deployment:**
1. Copy `pokeemerald.gba` to `public/roms/brokemon.gba`
2. Import emulator component in your app
3. Deploy to Vercel as usual

---

## 📁 Project Structure

```
brokemon/
├── pokeemerald/              # GBA ROM source code
│   ├── src/                  # C source files
│   ├── data/                 # Game data (Pokémon stats, maps, text)
│   ├── graphics/             # Sprites, tilesets, animations
│   ├── sound/                # Music and sound effects
│   ├── tools/                # Build tools (agbcc, gbagfx, etc.)
│   └── pokeemerald.gba       # Compiled ROM (16MB)
├── agbcc/                    # GBA C compiler
├── build-rom.sh              # ROM build script
├── src/                      # TypeScript web version
│   ├── components/
│   │   └── Brokemon/
│   │       ├── assets/       # Web game sprites
│   │       ├── data/         # Web game data
│   │       ├── BattleScene.tsx
│   │       ├── Overworld.tsx
│   │       └── index.tsx
│   ├── App.tsx
│   └── main.tsx
├── package.json
├── vite.config.ts
└── README.md
```

---

## 🎮 Game Controls

### TypeScript Version
- **Arrow Keys** or **WASD**: Move player
- **M**: Toggle minimap
- **Space** or **Enter**: Interact with NPCs
- **Mouse**: Click buttons in battle

### GBA Version
- **D-Pad**: Move
- **A Button**: Confirm/Interact
- **B Button**: Cancel/Run
- **Start**: Menu
- **Select**: (varies by context)

---

## 🛠️ Technologies

### TypeScript Web Version
- React 18
- TypeScript
- Vite
- Tailwind CSS
- Canvas API

### GBA Version
- C (ANSI C with GBA extensions)
- devkitARM toolchain
- agbcc compiler
- pokeemerald decompilation

---

## 📝 Development Workflow

### For TypeScript Changes
```bash
# Edit files in src/
npm start  # Hot reload
npm run build  # Production build
```

### For GBA Changes
```bash
# Edit files in pokeemerald/
./build-rom.sh  # Rebuild ROM
mgba pokeemerald/pokeemerald.gba  # Test
```

### For Both
```bash
# Run web version with embedded GBA emulator (future)
npm start
# Navigate to /brokemon to see both versions
```

---

## 🚀 Deployment

### Vercel (TypeScript Version)
```bash
git push  # Vercel auto-deploys
```

### GBA ROM Distribution
**Legal Note:** You can share the source code and patches, but not the compiled `.gba` file unless you've replaced all copyrighted assets (graphics, music, text, game design).

**Options:**
1. Share source code only
2. Share `.ips` or `.ups` patch files
3. Replace all assets and distribute the ROM

---

## 📚 Resources

### GBA Development
- [pokeemerald Documentation](https://github.com/pret/pokeemerald)
- [PRET Discord](https://pret.github.io/) - ROM hacking community
- [GBA Programming Tutorial](https://www.coranac.com/tonc/text/)

### Emulators
- [mGBA](https://mgba.io/) - Best accuracy
- [GBA4iOS](https://gba4iosapp.com/) - iOS
- [Delta Emulator](https://deltaemulator.com/) - iOS (App Store)

---

## ⚖️ License

**TypeScript Version:** Private project - All rights reserved

**GBA Version:** Based on pokeemerald (decompilation project). Source code modifications are yours, but the compiled ROM contains Nintendo/Game Freak copyrighted assets. See [pokeemerald license](https://github.com/pret/pokeemerald) for details.
