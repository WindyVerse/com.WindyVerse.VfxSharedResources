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
├── Procedural Worlds/Gaia/              Gaia 水体交互辅助资源
├── Template-Vehicle/FireSound/          武器音效模板
├── VFX--------/
│   ├── 0VFX-resource/MGI-VFX…/          ★ 391 个 Prefab —— 生产级主特效库
│   ├── WaterSplash/                     6 个 Prefab —— 载具入水水花
│   └── 付费-*/、EffectExamples…、…      原始第三方资源包（无 Prefab）
└── VFX------------/VF-X/Hovl Studio/    Hovl Studio 原始资源（无 Prefab）
```

> 以长横线命名的目录（`VFX--------`、`VFX------------`）是**有意保留的历史路径**。它们被原样保留，以确保《装甲纷争》主项目与所有已发布 MOD 对这些资源 GUID 的引用仍然有效。**请不要"整理"它们。**

### 3.1 概览 —— Prefab 到底存在哪里

仓库里有 **398 个 Prefab**，但它们**并不是均匀分布**在各子目录里。几乎所有 Prefab 都集中在一个文件夹下；其他目录要么是单一用途的专项内容，要么只有原始素材：

| 位置 | Prefab 数 | 作用 |
|---|---:|---|
| `VFX--------/0VFX-resource/MGI-VFX…/` | **391** | **MGI VFX** —— 主游戏和 MOD 共用的自研生产级特效库 |
| `VFX--------/WaterSplash/` | 6 | 独立的水花变体 |
| `Template-Vehicle/FireSound/特效包音效/` | 1 | Wwise 击杀音效触发 Prefab |
| 其他 `VFX--------/付费-…`、`EffectExamples…`、`ErbGameArt…`、`FT_ExplosionMaster…`、以及 `VFX------------/VF-X/Hovl Studio/` | 0 | **原始第三方资源包** —— 只有贴图、材质、FBX、Shader |

> **各资源包之间是相互隔离的。** MGI 的 Prefab **不会**引用第三方资源包里的任何内容，第三方资源包彼此之间也不互相引用。如果你想在 MOD 里使用 KriptoFX 的火花或 FT 的爆炸模型，需要**自己**基于这些原始素材制作 Prefab。

### 3.2 `0VFX-resource/MGI-VFX…/` —— 生产级主特效库（391 个 Prefab）

自研主特效库按"**武器类型 × 作用表面**"组织，每个类别内部再提供尺寸变体：

| 子目录 | 用途 |
|---|---|
| `VFX——坦克爆炸—————/` | 坦克爆炸 |
| `VFX——坦克着火—————/` | 坦克着火 / 燃烧状态 |
| `VFX——导弹———————/` | 导弹发射 / 尾焰 |
| `VFX——机炮和爆炸————/` | 机炮 / 小口径连发爆炸 |
| `VFX——炮口烟雾—————/` | 炮口火光与烟雾 |
| `VFX——炮弹地面爆炸———/` | 炮弹命中 —— 地面 |
| `VFX——炮弹水面爆炸———/` | 炮弹命中 —— 水面 |
| `VFX——炮弹装甲爆炸———/` | 炮弹命中 —— 装甲 |
| `VFX——通用炮弹—————/` | 通用 / 共享的炮弹特效 |
| `VFX——特殊武器—————/` | 特殊武器（激光等） |
| `拖尾——尾尘/` | 弹道拖尾 / 扬尘 |
| `VFX模型资源———————/` | 被特效 Prefab 引用的模型 |
| `!Distortion(Delete for Mobile)/` | 热扰动特效 —— **移动端打包时请整个删除** |

**尺寸分级。** 在每个类别内，Prefab 与材质使用以下后缀表示尺寸：

- `-B` —— Big（大）
- `-M` —— Medium（中，同时也是**移动端优化档**）
- `-S` —— Small（小）

例：同一种穿甲弹地面命中特效会提供 `AP-HitOnGround-B.prefab` / `-M.prefab` / `-S.prefab` 三个尺寸。

**共享的 Shader Graph 基础。** 所有 MGI Prefab 都渲染自 `0VFX-resource/0MGIVFX/!MGI-Shaders/` 目录下的 5 个自研 Shader Graph：

| Shader | 用途 |
|---|---|
| `MGIParticlePublic.shadergraph` | 通用粒子基础 |
| `MGIExplosivePublic.shadergraph` | 主要爆炸粒子 |
| `MGIExplosiveWave.shadergraph` | 冲击波扭曲 |
| `MGILaserShaderGraph.shadergraph` | 激光 / 光束 |
| `MGIPBRMetallic.shadergraph` | 碎片模型 PBR |

如果你想把某个 MGI Prefab 移植到其他项目，这 5 个 Shader 是必须一起带过去的硬依赖。

### 3.3 `VFX--------/WaterSplash/` （6 个 Prefab）

独立的载具入水水花变体，提供大 / 中 / 小三种尺寸的飞溅与涟漪效果。材质与贴图位于 `WaterSplash/FBX/Materials/`，**只**被这 6 个 Prefab 使用。

### 3.4 `Template-Vehicle/FireSound/特效包音效/` （1 个 Prefab + 音频）

供载具 MOD 直接引用的武器反馈音效模板，省去每个 MOD 重复打包相同音频：

- `击杀音效.prefab` —— 击杀音效触发 Prefab，触发 Wwise 事件 `event:/MGI_VFX_effects/Other/KillSound`，可通过 `VfxSize` 参数调节规模
- `通用暴击音效.mp3` —— 通用暴击音效

（另有一个 `Hit_FX_Gauss_v1.wav` 位于 Sci-Fi 原始资源包中，详见 §3.5。）

### 3.5 原始第三方资源包（无 Prefab）

这些目录**只包含原始素材** —— 贴图、材质、FBX、偶尔还有 Shader —— 来自《装甲纷争》生态中以前付费 MOD 使用过的第三方资源包。没有在其上构建任何 Prefab，保留它们是为了给想基于原始素材自制特效的 MOD 作者提供参考素材。

| 目录 | 来源 | 内容 |
|---|---|---|
| `VFX--------/付费-SciFi-VFX/` | Forge3D / Sci-Fi RTS 片段 | 爆炸贴图；`Hit_FX_Gauss_v1.wav` |
| `VFX--------/付费-VFXModernGunEffects/` | 现代武器炮口 / 命中特效包 | 贴图、材质 |
| `VFX--------/付费-nuclear核弹/` | Hovl Studio —— 大型爆炸 | 模型、材质、2 个 Shader Graph（`URP_Add_CG`、`URP_SoftNoise`） |
| `VFX--------/付费-星球大战火花KriptoFX/` | KriptoFX Realistic Effects Pack v4 | 火花贴图、1 个传统 `.shader`（`RFX4_LightningMobile`） |
| `VFX--------/EffectExamples导弹尾焰，坦克火19.12.25/` | 社区导弹 / 坦克火焰样例 | 贴图 + 材质 |
| `VFX--------/ErbGameArt优秀/` | ErbGameArt 精选 | 贴图 |
| `VFX--------/FT_ExplosionMaster_Vol01-ra特效/` | FT Explosion Master Vol. 01 | FBX 模型 + 贴图 |
| `VFX------------/VF-X/Hovl Studio/` | Hovl Studio —— 3D Fire & Realistic Explosions | 材质、贴图、1 个传统 Shader、FBX |

> 子目录前缀 `付费-`（字面意思是 *"paid-"*）只是**历史命名**：这些目录以它们当年服务的付费 MOD 命名。本仓库中的所有内容均以 GPL-3.0 协议开源，无论前缀是什么，**都无需付费即可使用**。

### 3.6 `ModManager/` —— MOD 构建管线配置

《装甲纷争》Mod Manager 在构建 AssetBundle / MOD 时使用的配置资源。

| 资源 | 用途 |
|---|---|
| `ShaderCollectionData.asset` | 声明 MOD 需要一并打包的 Shader 集合，确保共享材质在运行时能正确渲染。构建 MOD 时请引用该资源，避免共享 Shader 被剔除。 |
| `VFX-SoundBankBuildPiplineData.asset` | 声明共享特效所依赖的音频 SoundBank 列表，MOD 音频打包流程会读取该资源来决定需要打包哪些 Bank。 |

### 3.7 `Procedural Worlds/Gaia/`

源自 Procedural Worlds **Gaia** 工具链的水体交互辅助资源，被水花 / 地形水体渲染引用。自身不包含任何 Prefab，只是被其他 Prefab 使用的材质与贴图。

### 3.8 值得了解的命名约定

- **`!` 前缀**（目录或 Prefab）—— 特殊 / 条件性目录。例如 `!MGI-Shaders/` 存放依赖 Shader，`!Distortion(Delete for Mobile)/` 是移动端剥离标记。
- **`0` 前缀** —— 强制在 Project 窗口里按字母序排到最前面（如 `0VFX-resource/`、`0MGIVFX/`）。
- **中文目录里的破折号 `——`** 只是视觉分隔符，不是结构上的分隔符。
- **Prefab / 材质后缀 `-B` / `-M` / `-S`** —— Big / Medium / Small 三档尺寸。`-M` 同时也是移动端优化档。
- **顶层路径里的长横线**（`VFX--------`、`VFX------------`）是历史遗留 GUID 路径 —— 请原样保留。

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
