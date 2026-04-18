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
├── ModManager/                          Build-pipeline configs for mods
├── Procedural Worlds/Gaia/Water/        Water-interaction assets (Gaia)
├── Template-Vehicle/FireSound/          Shared weapon / fire sound templates
├── VFX--------/                         Main VFX library
└── VFX------------/VF-X/Hovl Studio/    Hovl Studio effects
```

> The folder names with long runs of dashes (`VFX--------`, `VFX------------`) are intentional legacy paths. They are preserved verbatim so that every asset GUID referenced by the main Panzer War project and by existing mods continues to resolve. **Do not tidy them up.**

### 3.1 `ModManager/`

Configuration assets consumed by the Panzer War Mod Manager when building AssetBundles / mods.

| Asset | Purpose |
|---|---|
| `ShaderCollectionData.asset` | Declares the shader set that must ship with every mod so that shared materials render correctly at runtime. Reference this asset in your mod-build settings to prevent shared shaders from being stripped. |
| `VFX-SoundBankBuildPiplineData.asset` | Declares the audio SoundBanks the shared VFX depend on, so that the mod audio pipeline packs the correct banks. |

### 3.2 `Procedural Worlds/Gaia/Water/`

Water-interaction assets derived from the Procedural Worlds **Gaia** toolset, used by vehicle-water splashes and terrain water rendering.

### 3.3 `Template-Vehicle/FireSound/`

Template weapon / fire-sound resources that vehicle mods can reference directly — so that every mod does not have to ship its own copy of the same audio.

### 3.4 `VFX--------/` — main VFX library

| Sub-folder | Contents |
|---|---|
| `0VFX-resource/` | **MGI VFX** — in-house particle effects and textures authored specifically for Panzer War. |
| `EffectExamples导弹尾焰，坦克火19.12.25/` | Missile trails and tank-fire effect samples. |
| `ErbGameArt优秀/` | Curated effects sourced from ErbGameArt. |
| `FT_ExplosionMaster_Vol01-ra特效/` | Explosions from FT Explosion Master Vol. 01. |
| `WaterSplash/` | Water-splash particles used by vehicle-water interactions. |
| `付费-SciFi-VFX/` | Sci-fi effects historically used in paid Panzer War mods. |
| `付费-VFXModernGunEffects/` | Modern-gun muzzle and impact effects. |
| `付费-nuclear核弹/` | Nuclear / large-scale explosion effects. |
| `付费-星球大战火花KriptoFX/` | Spark / energy effects from KriptoFX. |

> The `付费-` prefix (literally *"paid-"*) is **historical naming only**. These folders were originally used by paid mods inside the Panzer War ecosystem; the prefix is kept so that GUID references remain valid. It does **not** mean the content costs money to use — everything in this repository is released under GPL-3.0.

### 3.5 `VFX------------/VF-X/Hovl Studio/`

Particle effects from **Hovl Studio**, complementing the in-house library.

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
