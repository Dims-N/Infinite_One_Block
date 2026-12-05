<div align="center">

[![English](https://img.shields.io/badge/🌐%20English-Active-2EA44F?style=for-the-badge)](README.md)
[![Bahasa Indonesia](https://img.shields.io/badge/🇮🇩%20Bahasa%20Indonesia-Ubah%20ke%20ID-555555?style=for-the-badge)](README.id.md)

# 🧱 Infinite One Block

**Minecraft Java Edition Datapack — Endless Random One-Block Void Survival**

[![Minecraft](https://img.shields.io/badge/Minecraft-Java%2026.2-52A535?style=for-the-badge&logo=minecraft&logoColor=white)](https://www.minecraft.net/)
[![Pack Format](https://img.shields.io/badge/Pack%20Format-107.1-blue?style=for-the-badge)](#)
[![Type](https://img.shields.io/badge/Type-Datapack-orange?style=for-the-badge)](#)
[![The End](https://img.shields.io/badge/The%20End-Vanilla-purple?style=for-the-badge)](#)

*Survive in an endless void world on a single infinite line of random blocks spaced 2 air blocks apart—inspired by the **Infinite One Blocks** series by Wisp & Henwy.*

[📸 Gameplay Gallery](#-gameplay-gallery) • [✨ Features](#-key-features) • [🔥 Nether Zones](#-5-nether-biome-zones-map) • [⛏️ Portal Breaker](#-how-to-get--use-the-portal-breaker) • [📥 Installation](#-installation)

<br>

<img src="assets/overworld-line.png" alt="Infinite One Block Overworld Line" width="90%" />
<br />
<sub><i>Starting from a single Grass Block (<code>8, 0, 8</code>), 700 solid random block types stretch infinitely straight ahead with 2-block air gaps.</i></sub>

</div>

---

## 📸 Gameplay Gallery

<table>
  <tr>
    <td align="center" width="50%">
      <img src="assets/milestone-overworld.png" alt="Overworld 300 Blocks Distance Milestone" width="100%" />
      <br />
      <b>🏆 Overworld Distance Milestones</b>
      <br />
      <sub>Automatic <i>Actionbar</i> notifications every 100 blocks as you venture further down the endless line.</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/nether-soul-sand-valley.jpg" alt="Nether Zone 3/5 Soul Sand Valley Transition" width="100%" />
      <br />
      <b>🔥 5 Dynamic Nether Biome Zones</b>
      <br />
      <sub>Automatic title &amp; subtitle announcements when entering a new biome zone, complete with real biomes and themed solid block palettes.</sub>
    </td>
  </tr>
</table>

---

## ✨ Key Features

- **🌌 Endless One-Block Line (2-Block Air Gaps)**
  - In both the **Overworld** and **Nether**, a straight line extends along `+Z` (starting at `X = 8, Y = 0, Z = 8`) with **2 air blocks** between each block (`Z = 8, 11, 14, ...`).
  - Any block broken within range immediately regenerates with the exact same block type (deterministic based on world seed).
- **🎲 700 Random & 100% Walkable Blocks (Overworld)**
  - Initial spawn right on top of a **Grass Block** (`8, 0, 8`).
  - Strictly curated Overworld palette: **no Nether blocks** and **no non-solid blocks** (such as flowers, banners, torches, signs, buttons, saplings, vines, rails, etc.), keeping every jump fair and solid.
- **🔥 5 Nether Biome Zones + Epic Finale**
  - Real biomes are dynamically applied across a wide `64×28×64` area around the player, allowing side mob-farm platforms to spawn native mobs naturally (Piglins, Hoglins, Endermen, Skeletons, etc.!).
  - Reach the end of the Nether line to find a **Netherite Block** and a **Blaze Spawner** to complete your survival progression.
- **🟣 Automatic Fixed Nether Portal Next to Spawn**
  - No matter where you build your Nether Portal in the Overworld, you will always arrive at a **fixed Nether Portal** neatly attached right beside the **first Netherrack (`8, 0, 8`)**—no more random floating portals in the middle of the void!
- **⛏️ Portal Breaker (Ultimate Diamond Pickaxe)**
  - Break an **Enchanting Table** along the line to obtain the **Portal Breaker** — a special pickaxe that instantly breaks any block and drops its item (including **End Portal Frames** so you can build your own End Portal!).
- **🏆 Milestones & Biome Announcements**
  - Automatic *Title & Subtitle* popups whenever you enter a new Nether biome zone, plus *Actionbar* milestone alerts every **100 blocks** in the Overworld.
- **🌐 Bilingual In-Game Support (English & Indonesian)**
  - All in-game notifications (milestones, Nether zone titles, and Portal Breaker messages) support both **English** (default) and **Bahasa Indonesia** per player!
  - Switch anytime in-game using `/function gridblock:lang` (or directly via `/function gridblock:lang/en` and `/function gridblock:lang/id`).
- **🐉 Vanilla The End**
  - The End dimension remains 100% vanilla for an authentic Ender Dragon boss fight.

---

## 🔥 5 Nether Biome Zones Map

The Nether line runs from `Z = 8` to `Z = 1013` across 5 sequential biome zones, each with its own real biome and solid themed block palette:

| Zone | Biome | `Z` Coordinates | Highlights |
| :---: | :--- | :---: | :--- |
| **1/5** | 🟥 **Crimson Forest** | `8 .. 207` | Spawn Netherrack + fixed Nether Portal, Piglins & Crimson wood |
| **2/5** | 🟦 **Warped Forest** | `208 .. 407` | Best zone for **Endermen** (Ender Pearl farming!) |
| **3/5** | 🟫 **Soul Sand Valley** | `408 .. 607` | Soul Sand, Soul Soil, Bone Blocks, & Ancient Debris |
| **4/5** | ⬛ **Basalt Deltas** | `608 .. 807` | Blackstone, Gilded Blackstone, Basalt, & Ancient Debris |
| **5/5** | 🟧 **Nether Wastes** | `808 .. 1007` | Quartz Ore, Nether Gold Ore, Glowstone, & Magma |
| **🏁** | ⭐ **End of the Nether Line** | `1010 & 1013` | **Netherite Block** (`Z = 1010`) & **Blaze Spawner** (`Z = 1013`) |

---

## ⛏️ How to Get & Use the Portal Breaker

1. **How to Obtain:** Find and break an **Enchanting Table** along the one-block line. You will automatically receive the **Portal Breaker** (a custom `Diamond Pickaxe`).
2. **Left-Click (Normal Mining):** Instantly breaks **all regular blocks** (including Obsidian, Ancient Debris, Ores, Wood, Stone, etc.) in **1 hit** with zero durability loss and drops the item directly.
3. **Right-Click (Aim at a Block):** Instantly breaks **unbreakable & special blocks** and drops their actual item:
   - `End Portal Frame` *(collect 12 to assemble your own End Portal!)*
   - `Bedrock`, `Barrier`, `Reinforced Deepslate`
   - `Monster Spawner`, `Trial Spawner`, `Vault`
   - `Command Block`, `Structure Block`, `Jigsaw`, `Budding Amethyst`, and more.

---

## 📥 Installation

1. **Download** this repository (click **Code → Download ZIP** and extract it, or clone via Git).
2. Launch **Minecraft Java Edition 26.2**.
3. Go to **Singleplayer → Create New World**.
4. Open the **More → Data Packs** tab, then drag & drop the **`Infinite_One_Block`** folder (or `.zip` file) onto the Minecraft window and move it into the **Selected** column.
5. *(Optional)* Under the **World** tab, you can also pick the **`Grid Void`** World Type (the default `Normal` preset is already pre-configured for the Infinite One Block void world).
6. Click **Create New World** and enjoy!

> [!TIP]
> If you update the datapack files in an existing world, simply run `/reload` in-game.

---

## 🛠️ Datapack Structure

```text
Infinite_One_Block/
├── pack.mcmeta
└── data/
    ├── gridblock/
    │   ├── advancement/
    │   │   ├── enter_nether.json         # Detect Nether entry -> link to fixed portal
    │   │   └── use_portal_breaker.json   # Detect Portal Breaker right-click
    │   ├── function/
    │   │   ├── load.mcfunction           # Initialize config, palettes, & Nether portal
    │   │   ├── tick.mcfunction           # Main per-tick loop
    │   │   ├── scan.mcfunction           # Window generator & line block repair
    │   │   ├── place.mcfunction          # Deterministic block placement per dimension
    │   │   ├── palette.mcfunction        # 700 solid walkable Overworld blocks
    │   │   ├── nether_palettes.mcfunction# 5 themed solid Nether biome palettes
    │   │   ├── biome_tick.mcfunction     # 64x28x64 fillbiome around the player
    │   │   ├── milestone_*.mcfunction    # Biome zone & distance milestone alerts
    │   │   ├── nether_portal/            # Fixed Nether Portal builder & relocator
    │   │   └── ultimate_pickaxe/         # Portal Breaker reward & raycast logic
    │   └── worldgen/world_preset/        # Void worldgen for Overworld & Nether
    └── minecraft/
        ├── tags/function/                # Load & tick function registration
        └── worldgen/world_preset/        # Override default preset to Infinite One Block
```

---

## 🙌 Inspiration & Credits

- Created by **[Dims-N](https://github.com/Dims-N)**
- Inspired by **Minecraft, But It's Infinite One Blocks...** by **Wisp** & **Henwy**
