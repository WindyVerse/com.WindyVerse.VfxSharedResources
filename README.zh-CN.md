# 装甲纷争 — VFX 共享资源包

[English](README.md) · [简体中文](README.zh-CN.md)

[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-blue.svg)](LICENSE)
![Unity 2021.3+](https://img.shields.io/badge/Unity-2021.3%2B-black)
![渲染管线: URP / HDRP](https://img.shields.io/badge/%E6%B8%B2%E6%9F%93%E7%AE%A1%E7%BA%BF-URP%20%7C%20HDRP-lightgrey)

这是一个 Unity Package（UPM）扩展包，包含《装甲纷争》（Panzer War）项目及其 MOD 生态所共用的特效、音频构建管线配置、Shader 合集以及模板资源。

> **本资源包不包含任何运行时脚本**，是一个纯资源包 —— 由 ScriptableObject 配置、Prefab、粒子系统、贴图、材质和音频组成。它的核心作用是让主游戏与所有社区 MOD 共享同一套稳定的资源 GUID。

---

## 目录

1. [环境要求](#1-环境要求)
2. [安装方式](#2-安装方式)
3. [目录结构](#3-目录结构)
4. [在 MOD 中使用资源](#4-在-mod-中使用资源)
5. [请勿重命名或重新生成 GUID](#5-请勿重命名或重新生成-guid)
6. [开源协议](#6-开源协议)
7. [联系方式](#7-联系方式)

---

## 1. 环境要求

| 项目 | 要求 |
|---|---|
| Unity 版本 | 2021.3 LTS 或更高版本（制作 MOD 时建议与《装甲纷争》主项目保持一致） |
| 渲染管线 | **URP** 或 **HDRP** —— Shader 均使用 Shader Graph 制作，因此不支持 Built-in（BIRP）管线 |
| Git | 仅在通过 Git URL 安装时需要 |

包 ID：`com.windyverse.vfxsharedresources`

## 2. 安装方式

### 方式 A — Git URL（推荐）

在 Unity 中打开 `Window → Package Manager`，点击 `+` 按钮，选择 **Add package from git URL…**，粘贴：

```
https://github.com/WindyVerse/com.WindyVerse.VfxSharedResources.git
```

### 方式 B — 本地路径

```bash
git clone https://github.com/WindyVerse/com.WindyVerse.VfxSharedResources.git
```

然后在 Package Manager 中选择 **Add package from disk…**，选中仓库根目录下的 `package.json`。

### 方式 C — 直接编辑 `Packages/manifest.json`

```json
{
  "dependencies": {
    "com.windyverse.vfxsharedresources": "https://github.com/WindyVerse/com.WindyVerse.VfxSharedResources.git"
  }
}
```

解析完成后，资源包会挂载在 Project 窗口的 `Packages/Panzer War VFX Shared Resources/` 路径下。

## 3. 目录结构

```
VFXSharedResources/
├── package.json                         UPM 清单
├── LICENSE                              GPL-3.0 协议全文
├── ModManager/                          MOD 构建管线配置
├── Procedural Worlds/Gaia/Water/        Gaia 水体交互资源
├── Template-Vehicle/FireSound/          武器 / 开火音效模板
├── VFX--------/                         主特效库
└── VFX------------/VF-X/Hovl Studio/    Hovl Studio 特效
```

> 以长横线命名的目录（`VFX--------`、`VFX------------`）是**有意保留的历史路径**。它们被原样保留，以确保《装甲纷争》主项目与所有已发布 MOD 对这些资源 GUID 的引用仍然有效。**请不要"整理"它们。**

### 3.1 `ModManager/`

《装甲纷争》Mod Manager 在构建 AssetBundle / MOD 时所使用的配置资源。

| 资源 | 用途 |
|---|---|
| `ShaderCollectionData.asset` | 声明 MOD 需要一并打包的 Shader 集合，确保共享材质在运行时能正确渲染。构建 MOD 时请引用该资源，避免共享 Shader 被剔除。 |
| `VFX-SoundBankBuildPiplineData.asset` | 声明共享特效所依赖的音频 SoundBank 列表，MOD 音频打包流程会读取该资源来决定需要打包哪些 Bank。 |

### 3.2 `Procedural Worlds/Gaia/Water/`

源自 Procedural Worlds **Gaia** 工具链的水体交互资源，用于载具入水水花与地形水体渲染。

### 3.3 `Template-Vehicle/FireSound/`

武器 / 开火音效的模板资源，载具 MOD 可以直接引用，避免每个 MOD 都重复打包同一份音频。

### 3.4 `VFX--------/` — 主特效库

| 子目录 | 内容 |
|---|---|
| `0VFX-resource/` | **MGI VFX** —— 为《装甲纷争》自研的粒子特效与贴图。 |
| `EffectExamples导弹尾焰，坦克火19.12.25/` | 导弹尾焰与坦克开火等特效示例。 |
| `ErbGameArt优秀/` | 精选自 ErbGameArt 的特效。 |
| `FT_ExplosionMaster_Vol01-ra特效/` | 来自 FT Explosion Master Vol. 01 的爆炸特效。 |
| `WaterSplash/` | 用于载具入水 / 激起水花的粒子特效。 |
| `付费-SciFi-VFX/` | 以前在《装甲纷争》付费 MOD 中使用的科幻特效。 |
| `付费-VFXModernGunEffects/` | 现代武器的炮口 / 命中特效。 |
| `付费-nuclear核弹/` | 核爆 / 大型爆炸特效。 |
| `付费-星球大战火花KriptoFX/` | 来自 KriptoFX 的火花 / 能量特效。 |

> 子目录前缀 `付费-`（字面意思是 *"paid-"*）只是**历史命名**：这些资源过去曾在《装甲纷争》付费 MOD 中使用，保留前缀是为了维持 GUID 引用不变。它**不意味着需要付费才能使用** —— 本仓库中的所有内容均以 GPL-3.0 协议开源。

### 3.5 `VFX------------/VF-X/Hovl Studio/`

来自 **Hovl Studio** 的粒子特效，作为自研特效的补充。

## 4. 在 MOD 中使用资源

资源包导入后，可以像引用普通 Unity 资源一样引用其中的内容 —— 无论是 Prefab、ScriptableObject、Timeline 还是脚本，都可以直接指向它们。

制作 MOD 时，请记得把 ModManager 下的两个资源接入 MOD 构建流程：

1. 将 `ModManager/ShaderCollectionData.asset` 添加到 MOD 的 Shader 集合配置中，避免共享 Shader 被剔除。
2. 将 `ModManager/VFX-SoundBankBuildPiplineData.asset` 添加到 MOD 的音频构建配置中，确保正确的 SoundBank 被打包。

漏掉其中任一步，都是导致 MOD 发布后出现"粉色材质"或音效丢失最常见的原因。

## 5. 请勿重命名或重新生成 GUID

仓库中的每一个 `.meta` 文件都携带一个稳定的 GUID，主项目与所有已发布的 MOD 都依赖这些 GUID。如果你：

- 重命名了目录或资源，
- 删除了某个 `.meta` 文件，或者
- 在全新导入时让 Unity 重新生成了 GUID，

那么主游戏与所有 MOD 中对这些资源的引用都会**悄无声息地全部失效** —— Prefab 会丢 Shader、载具会丢开火音效、粒子会显示为粉色占位材质。

如果你想 Fork 本仓库添加新内容，请**新增**资源，**不要**重命名或重新整理已有目录。

## 6. 开源协议

本仓库采用 **GNU 通用公共许可证 v3.0（GPL-3.0）** 进行开源发布，完整协议文本见 [`LICENSE`](LICENSE)。

GPL-3.0 是一个**强 Copyleft（著佐权）**协议，通俗地说：

> 如果你的游戏、MOD 或项目使用了本资源包的任何内容（无论全部还是一部分），那么你的项目也必须以 GPL-3.0（或兼容协议）开源，并向每一位拿到你项目的用户完整提供对应的源代码。

如果这一条件与你的使用场景不兼容，请不要使用本资源包。

## 7. 联系方式

- **作者：** WindyVerse Pte. Ltd.
- **官网：** <https://www.windyverse.net>
- **邮箱：** <message@windyverse.net>
