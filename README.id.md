<div align="center">

[![English](https://img.shields.io/badge/🌐%20English-Switch%20to%20EN-555555?style=for-the-badge)](README.md)
[![Bahasa Indonesia](https://img.shields.io/badge/🇮🇩%20Bahasa%20Indonesia-Aktif-2EA44F?style=for-the-badge)](README.id.md)

# 🧱 Infinite One Block

**Minecraft Java Edition Datapack — Endless Random One-Block Void Survival**

[![Minecraft](https://img.shields.io/badge/Minecraft-Java%2026.2-52A535?style=for-the-badge&logo=minecraft&logoColor=white)](https://www.minecraft.net/)
[![Pack Format](https://img.shields.io/badge/Pack%20Format-107.1-blue?style=for-the-badge)](#)
[![Type](https://img.shields.io/badge/Type-Datapack-orange?style=for-the-badge)](#)
[![The End](https://img.shields.io/badge/The%20End-Vanilla-purple?style=for-the-badge)](#)

*Bertahan hidup di dunia void dengan satu jalur blok tak terbatas yang terpisah 2 blok udara—terinspirasi dari seri **Infinite One Blocks** oleh Wisp & Henwy.*

[📸 Galeri Gameplay](#-galeri-gameplay) • [✨ Fitur Utama](#-fitur-utama) • [🔥 Zona Nether](#-peta-5-zona-biome-nether) • [⛏️ Portal Breaker](#-cara-mendapatkan--menggunakan-portal-breaker) • [📥 Instalasi](#-cara-instalasi)

<br>

<img src="assets/overworld-line.png" alt="Jalur Infinite One Block di Overworld" width="90%" />
<br />
<sub><i>Dimulai dari Grass Block (<code>8, 0, 8</code>), 700 jenis blok solid acak membentang lurus tanpa batas dengan jarak 2 blok udara.</i></sub>

</div>

---

## 📸 Galeri Gameplay

<table>
  <tr>
    <td align="center" width="50%">
      <img src="assets/milestone-overworld.png" alt="Milestone Jarak 300 Blok di Overworld" width="100%" />
      <br />
      <b>🏆 Milestone Jarak Overworld</b>
      <br />
      <sub>Notifikasi <i>Actionbar</i> otomatis setiap kelipatan 100 blok saat menjelajahi jalur tak terbatas.</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/nether-soul-sand-valley.jpg" alt="Transisi Zona Nether 3/5 Soul Sand Valley" width="100%" />
      <br />
      <b>🔥 5 Zona Biome Nether Dinamis</b>
      <br />
      <sub>Judul &amp; subjudul otomatis saat memasuki zona biome baru lengkap dengan biome asli dan palet blok bertema Nether.</sub>
    </td>
  </tr>
</table>

---

## ✨ Fitur Utama

- **🌌 Jalur One-Block Tak Terbatas (Jarak 2 Blok Kosong)**
  - Di **Overworld** dan **Nether**, jalur lurus membentang ke arah `+Z` (mulai dari `X = 8, Y = 0, Z = 8`) dengan jarak **2 blok udara** antar blok (`Z = 8, 11, 14, ...`).
  - Setiap blok yang dihancurkan dalam jangkauan akan langsung beregenerasi dengan jenis blok yang konsisten (deterministik berdasarkan seed world).
- **🎲 700 Blok Acak & 100% Bisa Diinjak (Overworld)**
  - Spawn awal di atas **Grass Block** (`8, 0, 8`).
  - Palet Overworld telah disaring ketat: **bebas dari blok Nether** dan **bebas dari blok non-solid** (seperti bunga, banner, torch, sign, button, sapling, vines, rail, dll.) sehingga setiap lompatan terasa adil dan solid.
- **🔥 5 Zona Biome Nether + Akhir Jalur Epik**
  - Biome asli diterapkan secara dinamis di area luas (`64×28×64` blok di sekitar pemain), sehingga platform mob farm di samping jalur tetap berada di biome asli (Piglin, Hoglin, Enderman, Skeleton, dll. bisa spawn secara alami!).
  - Di ujung jalur Nether tersedia **Netherite Block** dan **Blaze Spawner** untuk menyelesaikan progresi survival.
- **🟣 Nether Portal Otomatis di Sebelah Spawn Nether**
  - Di mana pun kamu membangun Nether Portal di Overworld, kamu akan selalu tiba di **Nether Portal tetap** yang menempel rapi tepat di sebelah **Netherrack pertama (`8, 0, 8`)**—tidak ada lagi portal melayang nyasar di tengah void!
- **⛏️ Portal Breaker (Ultimate Diamond Pickaxe)**
  - Hancurkan **Enchanting Table** yang muncul di jalur untuk mendapatkan **Portal Breaker** — pickaxe khusus yang mampu menghancurkan segala jenis blok secara instan dan menjatuhkan itemnya (termasuk **End Portal Frame** agar kamu bisa merakit End Portal sendiri!).
- **🏆 Milestone & Notifikasi Biome**
  - Judul (*Title & Subtitle*) otomatis muncul setiap kali memasuki zona biome baru di Nether, serta notifikasi *Actionbar* setiap kelipatan **100 blok** di Overworld.
- **🌐 Dukungan Bahasa In-Game (English & Bahasa Indonesia)**
  - Semua notifikasi di dalam game (milestone jarak, judul zona Nether, dan pesan Portal Breaker) mendukung **English** (default) dan **Bahasa Indonesia** per pemain!
  - Ubah bahasa kapan saja di dalam game dengan `/function gridblock:lang` (atau langsung `/function gridblock:lang/en` dan `/function gridblock:lang/id`).
- **🐉 The End Tetap Vanilla**
  - Dimensi The End dibiarkan 100% vanilla agar pertarungan melawan Ender Dragon tetap autentik.

---

## 🔥 Peta 5 Zona Biome Nether

Jalur Nether membentang dari `Z = 8` hingga `Z = 1013` dengan 5 zona biome berurutan yang memiliki palet blok solid & biome asli masing-masing:

| Zona | Biome | Koordinat `Z` | Highlight |
| :---: | :--- | :---: | :--- |
| **1/5** | 🟥 **Crimson Forest** | `8 .. 207` | Spawn Netherrack + Nether Portal tetap, Piglin & kayu Crimson |
| **2/5** | 🟦 **Warped Forest** | `208 .. 407` | Tempat terbaik untuk **Enderman** (farm Ender Pearl!) |
| **3/5** | 🟫 **Soul Sand Valley** | `408 .. 607` | Soul Sand, Soul Soil, Bone Block, & Ancient Debris |
| **4/5** | ⬛ **Basalt Deltas** | `608 .. 807` | Blackstone, Gilded Blackstone, Basalt, & Ancient Debris |
| **5/5** | 🟧 **Nether Wastes** | `808 .. 1007` | Quartz Ore, Nether Gold Ore, Glowstone, & Magma |
| **🏁** | ⭐ **Akhir Jalur Nether** | `1010 & 1013` | **Netherite Block** (`Z = 1010`) & **Blaze Spawner** (`Z = 1013`) |

---

## ⛏️ Cara Mendapatkan & Menggunakan Portal Breaker

1. **Cara Mendapatkan:** Temukan dan hancurkan **Enchanting Table** di jalur one-block. Kamu akan otomatis menerima **Portal Breaker** (`Diamond Pickaxe` khusus).
2. **Klik Kiri (Mine Biasa):** Menghancurkan **semua blok biasa** (termasuk Obsidian, Ancient Debris, Ore, Kayu, Batu, dll.) secara **instan (1 hit)** tanpa mengurangi durability dan langsung menjatuhkan itemnya.
3. **Klik Kanan (Arahkan ke Blok):** Menghancurkan **blok unbreakable & spesial** secara instan dan langsung menjatuhkan item aslinya:
   - `End Portal Frame` *(kumpulkan 12 buah untuk membuat End Portal!)*
   - `Bedrock`, `Barrier`, `Reinforced Deepslate`
   - `Monster Spawner`, `Trial Spawner`, `Vault`
   - `Command Block`, `Structure Block`, `Jigsaw`, `Budding Amethyst`, dan blok lainnya.

---

## 📥 Cara Instalasi

1. **Download** repository ini (klik tombol **Code → Download ZIP**, lalu ekstrak, atau clone via Git).
2. Buka **Minecraft Java Edition 26.2**.
3. Pilih **Singleplayer → Create New World**.
4. Masuk ke tab **More → Data Packs**, lalu seret (*drag & drop*) folder **`Infinite_One_Block`** (atau file `.zip`-nya) ke layar Minecraft dan pindahkan ke kolom **Selected**.
5. *(Opsional)* Di tab **World**, kamu juga dapat memilih World Type **`Grid Void`** (preset default `Normal` juga sudah otomatis terkonfigurasi ke dunia void Infinite One Block).
6. Klik **Create New World** dan selamat bermain!

> [!TIP]
> Jika kamu memperbarui file datapack di world yang sudah berjalan, cukup ketik `/reload` di dalam game.

---

## 🛠️ Struktur Singkat Datapack

```text
Infinite_One_Block/
├── pack.mcmeta
└── data/
    ├── gridblock/
    │   ├── advancement/
    │   │   ├── enter_nether.json         # Deteksi masuk Nether -> link ke portal tetap
    │   │   └── use_portal_breaker.json   # Deteksi klik kanan Portal Breaker
    │   ├── function/
    │   │   ├── load.mcfunction           # Inisialisasi config, palette, & portal Nether
    │   │   ├── tick.mcfunction           # Loop utama per tick
    │   │   ├── scan.mcfunction           # Window generator & repair blok jalur
    │   │   ├── place.mcfunction          # Penempatan blok deterministik per dimensi
    │   │   ├── palette.mcfunction        # 700 blok solid walkable Overworld
    │   │   ├── nether_palettes.mcfunction# 5 palet blok solid bertema biome Nether
    │   │   ├── biome_tick.mcfunction     # Fillbiome 64x28x64 sekitar pemain
    │   │   ├── milestone_*.mcfunction    # Notifikasi zona biome & milestone jarak
    │   │   ├── nether_portal/            # Pembuatan & relokasi Nether Portal tetap
    │   │   └── ultimate_pickaxe/         # Logika reward & raycast Portal Breaker
    │   └── worldgen/world_preset/        # Konfigurasi dunia void Overworld & Nether
    └── minecraft/
        ├── tags/function/                # Registrasi load & tick
        └── worldgen/world_preset/        # Override preset normal ke Infinite One Block
```

---

## 🙌 Inspirasi & Credits

- Dibuat oleh **[Dims-N](https://github.com/Dims-N)**
- Terinspirasi dari video **Minecraft, But It's Infinite One Blocks...** oleh **Wisp** & **Henwy**
