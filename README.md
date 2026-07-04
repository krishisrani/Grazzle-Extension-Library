# 🦌 Gazelle Extension v1.1.0

> **A premium NPC extension for the SuperBullet AI Marketplace**
> Adds a fully animated Gazelle (Grizzel) NPC to your Roblox game — complete with idle, walk, run, and headbutt attack animations.

![Version](https://img.shields.io/badge/version-1.1.0-blue?style=flat-square)
![Platform](https://img.shields.io/badge/platform-Roblox-red?style=flat-square)
![Created By](https://img.shields.io/badge/by-Superbullet-purple?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-green?style=flat-square)

---

## 📦 What's Included

| File / Folder | Description |
|---|---|
| `Unpack_On_Roblox_Studio/` | Gazelle rig model (`Grizzel.rbxm`) — place in `ReplicatedStorage/Assets/NPCs/Characters/` |
| `Unpack_On_Source/` | Lua source files: animation pack client script + combat punch settings |
| `To_Upload_By_User/Animations/` | 4 animation `.rbxm` files (Idle, Walk, Run, Attack) to upload to Roblox |
| `Instructions.md` | Step-by-step setup guide |
| `metadata.json` | Package metadata (name, version, author) |
| `relevant_systems.json` | Declares dependent systems (NPC System, Combat System, DamageHandler) |

---

## ✨ Features

- **Quadruped Gazelle Rig** — Custom `Grizzel` model ready for Roblox Studio
- **4 Animations** — Idle, Walk, Run (charging gallop), and Headbutt Attack
- **Non-Invasive** — Extension-only design. Does **not** modify NPC System, Combat System, or DamageHandler core files
- **Data-Driven** — Registers through public API surfaces with animation packs and combat settings
- **Configurable** — Adjustable walk speed, attack damage, attack range, cooldown, and more

---

## 🚀 Quick Start

### Prerequisites

- A Roblox game with the **NPC System**, **Combat System**, and **DamageHandler** already installed
- Roblox Studio

### Installation

1. **Import the Gazelle Rig**
   - Place `Grizzel.rbxm` from `Unpack_On_Roblox_Studio/` into `ReplicatedStorage/Assets/NPCs/Characters/`

2. **Add Source Files**
   - Copy `GazelleAnimationPack.client.lua` into `StarterPlayer/StarterPlayerScripts/`
   - Copy `PunchSettings.lua` into `ReplicatedStorage/SharedSource/Datas/Combat/`

3. **Upload Animations**
   - Upload the 4 `.rbxm` files from `To_Upload_By_User/Animations/` to Roblox

4. **Register the Animation Pack**
   - Open `AnimationPacks.lua` and add the `Grizzel` entry (see `Instructions.md` for details)

5. **Set the Attack Animation ID**
   - Update `PunchSettings.lua` with `rbxassetid://131158441552825`

> 📖 **Full setup details in [`Instructions.md`](./Instructions.md)**

---

## 🎮 Spawning a Gazelle

```lua
local gazelle = NPC_Service:SpawnNPC({
    Name = "Gazelle",
    ModelPath = game.ReplicatedStorage.Assets.NPCs.Characters.Grizzel,
    AnimationPack = "Grizzel",
    Position = spawnPosition,
    WalkSpeed = 22,
    MovementMode = "Melee",
    EnableMeleeAttack = true,
    AttackDamage = 10,
    AttackRange = 8,
    AttackCooldown = 5,
    MeleeOffsetRange = 3,
})
if typeof(gazelle) == "Instance" then
    gazelle:SetAttribute("AnimationPack", "Grizzel")
end
```

---

## 🎬 Animation IDs

| Animation | Roblox Asset ID |
|---|---|
| Idle | `rbxassetid://70522732245658` |
| Walk | `rbxassetid://121625981605910` |
| Run | `rbxassetid://94481586305254` |
| Attack (Headbutt) | `rbxassetid://131158441552825` |

---

## 📂 Project Structure

```
Gazelle_Extension_v1.1.0/
├── Instructions.md                  # Full setup guide
├── metadata.json                    # Package metadata
├── relevant_systems.json            # Required system dependencies
├── README.md                        # This file
│
├── To_Upload_By_User/
│   └── Animations/
│       ├── GazelleIdleAnimation.rbxm
│       ├── GazelleWalkAnimation.rbxm
│       ├── GazelleRunAnimation.rbxm
│       ├── GazelleAttackAnimation.rbxm
│       └── superbullet_metadata.json
│
├── Unpack_On_Roblox_Studio/
│   └── ReplicatedStorage/Assets/NPCs/Characters/
│       └── Grizzel.rbxm
│
└── Unpack_On_Source/
    ├── ReplicatedStorage/SharedSource/Datas/Combat/
    │   └── PunchSettings.lua
    └── StarterPlayer/StarterPlayerScripts/
        └── GazelleAnimationPack.client.lua
```

---

## 🔧 Configuration

| Parameter | Default | Description |
|---|---|---|
| `WalkSpeed` | `22` | Speed above ~17 triggers run animation |
| `AttackDamage` | `10` | Damage per headbutt hit |
| `AttackRange` | `8` | Range at which melee attack triggers |
| `AttackCooldown` | `5` | Seconds between attacks |
| `MeleeOffsetRange` | `3` | Stopping distance from target |

---

## 📝 Notes

- The NPC System plays attack animations at 0.4× speed by default. For a faster headbutt ram, adjust the track speed to `2` (see `Instructions.md`).
- NPC-to-player knockback follows `CombatConfig.Knockback.NPCKnockbackPlayers` (default: `false`). Enable it in the Combat System config if rams should shove players.

---

## 🏪 SuperBullet AI Marketplace

This extension is published on the **SuperBullet AI Marketplace**. Visit the marketplace for more NPC extensions, systems, and tools for your Roblox games.

---

## 📄 License

MIT License — free to use, modify, and distribute.

---

**Created by [Superbullet](https://github.com/superbullert) • v1.1.0**
