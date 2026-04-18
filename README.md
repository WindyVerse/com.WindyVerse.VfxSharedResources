# Panzer War — VFX Shared Resources

[English](README.md) · [简体中文](README.zh-CN.md)

[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-blue.svg)](LICENSE)
![Unity 2021.3+](https://img.shields.io/badge/Unity-2021.3%2B-black)
![Render Pipeline: URP / HDRP](https://img.shields.io/badge/Render%20Pipeline-URP%20%7C%20HDRP-lightgrey)

A Unity Package (UPM) that bundles the shared visual effects, audio-build-pipeline configuration, shader collections, and template assets used by **Panzer War** (《装甲纷争》) and its mod ecosystem.

> **This package contains no runtime scripts.** It is a pure asset package — ScriptableObject configs, prefabs, particle systems, textures, materials and audio — whose purpose is to keep asset GUIDs stable across the main game and every community mod.

---

## Contents

1. [Requirements](#1-requirements)
2. [Installation](#2-installation)
3. [Package layout](#3-package-layout)
4. [Using the assets in a mod](#4-using-the-assets-in-a-mod)
5. [Do not rename or regenerate GUIDs](#5-do-not-rename-or-regenerate-guids)
6. [License](#6-license)
7. [Contact](#7-contact)

---

## 1. Requirements

| Requirement | Value |
|---|---|
| Unity version | 2021.3 LTS or newer (match the Panzer War main project when building mods) |
| Render pipeline | **URP** or **HDRP** — shaders are authored in Shader Graph, so the Built-in pipeline (BIRP) is not supported |
| Git | Required only if installing via Git URL |

Package ID: `com.windyverse.vfxsharedresources`

## 2. Installation

### Option A — Git URL (recommended)

In Unity open `Window → Package Manager`, click the `+` button, choose **Add package from git URL…** and paste:

```
https://github.com/WindyVerse/com.WindyVerse.VfxSharedResources.git
```

### Option B — Local disk

```bash
git clone https://github.com/WindyVerse/com.WindyVerse.VfxSharedResources.git
```

Then in Package Manager choose **Add package from disk…** and select `package.json` at the repository root.

### Option C — Edit `Packages/manifest.json`

```json
{
  "dependencies": {
    "com.windyverse.vfxsharedresources": "https://github.com/WindyVerse/com.WindyVerse.VfxSharedResources.git"
  }
}
```

Once resolved, the package mounts at `Packages/Panzer War VFX Shared Resources/` in the Project window.

## 3. Package layout

```
VFXSharedResources/
├── package.json                         UPM manifest
├── LICENSE                              GPL-3.0 full text
├── ModManager/                          Mod build-pipeline configs
├── Procedural Worlds/Gaia/              Water-interaction helpers
├── Template-Vehicle/FireSound/          Weapon-feedback audio templates
├── VFX--------/
│   ├── 0VFX-resource/MGI-VFX…/          ★ 391 prefabs — production library
│   ├── WaterSplash/                     6 prefabs — vehicle-water splashes
│   └── 付费-*/, EffectExamples…, …      Raw source asset packs (no prefabs)
└── VFX------------/VF-X/Hovl Studio/    Hovl Studio raw assets (no prefabs)
```

> The folder names with long runs of dashes (`VFX--------`, `VFX------------`) are intentional legacy paths, preserved verbatim so every asset GUID referenced by the main Panzer War project and by existing mods continues to resolve. **Do not tidy them up.**

### 3.1 At a glance — where the prefabs actually live

The repository ships **398 prefabs**, but they are not evenly spread across the sub-folders. One folder holds the production library; the rest is either specialised single-purpose content or raw source material:

| Location | Prefabs | Role |
|---|---:|---|
| `VFX--------/0VFX-resource/MGI-VFX…/` | **391** | **MGI VFX** — the in-house production library used by the game and by mods |
| `VFX--------/WaterSplash/` | 6 | Self-contained water-splash variants |
| `Template-Vehicle/FireSound/特效包音效/` | 1 | Wwise kill-sound trigger prefab |
| All other `VFX--------/付费-…`, `EffectExamples…`, `ErbGameArt…`, `FT_ExplosionMaster…`, and `VFX------------/VF-X/Hovl Studio/` | 0 | **Raw source asset packs** — textures, materials, FBX, shaders only |

> **Asset packs are siloed.** MGI prefabs do **not** cross-reference assets from the third-party source packs, and the source packs do not reference each other either. If you want to use sparks from KriptoFX or an explosion mesh from FT in your mod, you will need to author your own prefab on top of the source assets.

### 3.2 `0VFX-resource/MGI-VFX…/` — the production library (391 prefabs)

The in-house library is organised **by weapon type and by impact surface**, with size variants inside each category.

| Sub-folder | Purpose |
|---|---|
| `VFX——坦克爆炸—————/` | Tank explosions |
| `VFX——坦克着火—————/` | Tank burning / on-fire states |
| `VFX——导弹———————/` | Missile launches & trails |
| `VFX——机炮和爆炸————/` | Autocannon / small-calibre bursts |
| `VFX——炮口烟雾—————/` | Muzzle flash & smoke |
| `VFX——炮弹地面爆炸———/` | Shell impact — ground |
| `VFX——炮弹水面爆炸———/` | Shell impact — water |
| `VFX——炮弹装甲爆炸———/` | Shell impact — armour |
| `VFX——通用炮弹—————/` | Generic / shared shell effects |
| `VFX——特殊武器—————/` | Special weapons (laser etc.) |
| `拖尾——尾尘/` | Projectile trails / dust |
| `VFX模型资源———————/` | Meshes referenced by the effect prefabs |
| `!Distortion(Delete for Mobile)/` | Heat-distortion effects — **delete this folder when building for mobile** |

**Size tiers.** Within each category, prefabs and materials use suffixes for scale:

- `-B` — Big
- `-M` — Medium (also the mobile-optimised tier)
- `-S` — Small

Example: `AP-HitOnGround-B.prefab` / `-M.prefab` / `-S.prefab` for the three scales of the same armour-piercing ground-hit effect.

**Shared Shader Graph base.** All MGI prefabs render through five in-house Shader Graph shaders in `0VFX-resource/0MGIVFX/!MGI-Shaders/`:

| Shader | Role |
|---|---|
| `MGIParticlePublic.shadergraph` | Generic particle base |
| `MGIExplosivePublic.shadergraph` | Main explosion particle shader |
| `MGIExplosiveWave.shadergraph` | Shockwave distortion |
| `MGILaserShaderGraph.shadergraph` | Laser / beam |
| `MGIPBRMetallic.shadergraph` | PBR for debris meshes |

If you port an MGI prefab into another project, these five shaders are the hard dependency set that must go with it.

### 3.3 `VFX--------/WaterSplash/` (6 prefabs)

Self-contained splash variants for vehicle-water interaction — Big / Medium / Small in both splash and ripple flavours. Materials and textures live under `WaterSplash/FBX/Materials/` and are used only by these six prefabs.

### 3.4 `Template-Vehicle/FireSound/特效包音效/` (1 prefab + audio)

Weapon-feedback audio templates that vehicle mods can reference directly instead of shipping their own copies:

- `击杀音效.prefab` — kill-sound event prefab; triggers the Wwise event `event:/MGI_VFX_effects/Other/KillSound` with a `VfxSize` parameter
- `通用暴击音效.mp3` — generic critical-hit sound

(A second audio clip, `Hit_FX_Gauss_v1.wav`, lives inside the Sci-Fi source pack — see §3.5.)

### 3.5 Source asset packs (no prefabs)

These folders contain **raw source material only** — textures, materials, FBX meshes, occasionally shaders — from third-party packs that were historically used inside paid Panzer War mods. No prefabs are authored on top; they are included as reference material for modders who want to build their own effects from the source assets.

| Folder | Origin | Contents |
|---|---|---|
| `VFX--------/付费-SciFi-VFX/` | Forge3D / Sci-Fi RTS fragments | Explosion textures; `Hit_FX_Gauss_v1.wav` |
| `VFX--------/付费-VFXModernGunEffects/` | Modern-gun muzzle / impact pack | Textures, materials |
| `VFX--------/付费-nuclear核弹/` | Hovl Studio — large-scale explosions | Models, materials, 2 Shader Graph shaders (`URP_Add_CG`, `URP_SoftNoise`) |
| `VFX--------/付费-星球大战火花KriptoFX/` | KriptoFX Realistic Effects Pack v4 | Spark textures, 1 legacy `.shader` (`RFX4_LightningMobile`) |
| `VFX--------/EffectExamples导弹尾焰，坦克火19.12.25/` | Community missile / tank-fire samples | Textures + materials |
| `VFX--------/ErbGameArt优秀/` | ErbGameArt curated | Textures |
| `VFX--------/FT_ExplosionMaster_Vol01-ra特效/` | FT Explosion Master Vol. 01 | FBX meshes + textures |
| `VFX------------/VF-X/Hovl Studio/` | Hovl Studio — 3D Fire & Realistic Explosions | Materials, textures, 1 standard shader, FBX |

> The `付费-` (literally *"paid-"*) prefix is **historical naming only** — the folders are named after the paid mods they originally served. Everything in this repository is released under GPL-3.0 regardless of prefix; you never need to pay to use any of it.

### 3.6 `ModManager/` — mod build-pipeline configs

Configuration assets consumed by the Panzer War Mod Manager when building AssetBundles / mods.

| Asset | Purpose |
|---|---|
| `ShaderCollectionData.asset` | Declares the shader set that must ship with every mod so shared materials render correctly at runtime. Reference it from your mod-build settings to prevent shared shaders from being stripped. |
| `VFX-SoundBankBuildPiplineData.asset` | Declares the audio SoundBanks the shared VFX depend on, so the mod audio pipeline packs the correct banks. |

### 3.7 `Procedural Worlds/Gaia/`

Water-interaction helpers derived from the Procedural Worlds **Gaia** toolset, referenced by the splash/terrain-water path. No prefabs of its own — just materials and textures consumed elsewhere.

### 3.8 Naming conventions worth knowing

- **`!` prefix** on folders or prefabs — special / conditional category (e.g. `!MGI-Shaders/` holds the dependency shaders; `!Distortion(Delete for Mobile)/` is the mobile-strip flag).
- **`0` prefix** — forces alphabetical sort to the top of the Project window (e.g. `0VFX-resource/`, `0MGIVFX/`).
- **Em-dashes (`——`)** in Chinese folder names are visual separators only, not structural delimiters.
- **Size suffixes `-B` / `-M` / `-S`** on prefab and material filenames — Big / Medium / Small. `-M` also functions as the mobile-optimised tier.
- **Long dashes in top-level paths** (`VFX--------`, `VFX------------`) are legacy GUID paths — preserve verbatim.

## 4. Using the assets in a mod

After the package is imported, reference the assets from your mod exactly like any other Unity asset — Prefabs, ScriptableObjects, Timelines, and scripts can point at them directly.

When building a mod, make sure to wire the two ModManager assets into your build pipeline:

1. Add `ModManager/ShaderCollectionData.asset` to your mod's shader-collection reference so shared shaders are not stripped.
2. Add `ModManager/VFX-SoundBankBuildPiplineData.asset` to your mod's audio build configuration so the correct SoundBanks are packed.

Skipping either step is the most common cause of "pink materials" or silent effects in a released mod.

## 5. Do not rename or regenerate GUIDs

Every `.meta` file in this repository carries a stable GUID that the Panzer War main project and every existing mod depends on. If you

- rename a folder or asset,
- delete a `.meta` file, or
- let Unity regenerate GUIDs on a fresh import,

then every reference from the main game and from every mod **will break silently** — prefabs lose their shaders, vehicles lose their fire sounds, and particles render as magenta placeholders.

If you fork this repo to add new content, **add** — never rename or reorganise the existing folders.

## 6. License

This repository is released under the **GNU General Public License v3.0 (GPL-3.0)** — see [`LICENSE`](LICENSE) for the full text.

GPL-3.0 is a **strong copyleft** license. In plain terms:

> If your game, mod, or project uses assets from this package — in whole or in part — your project must also be released under GPL-3.0 (or a compatible license), with complete corresponding source code made available to every user who receives it.

If this is not compatible with your use case, please do not use this package.

## 7. Contact

- **Author:** WindyVerse Pte. Ltd.
- **Website:** <https://www.windyverse.net>
- **Email:** <message@windyverse.net>
