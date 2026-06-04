# Star Wars: Skirmish — Project Memory

A Roblox recreation of *Star Wars: Battlefront II* (2005): Republic vs. Confederacy,
large-scale class-based blaster combat fleshed out with AI bots. Working title: Project Initium.

## How this project is built (read carefully)
- **All game code lives in `src/` files.** Rojo (`rojo serve`) syncs these files into Studio
  live. Edit the files — never paste scripts directly into Studio, or Rojo overwrites them on
  the next sync.
- **Use the Roblox Studio MCP for everything that is NOT script source:** inserting/adjusting
  models, terrain, lighting, spawns and command-post placement, running play-tests, and
  visually checking results via screenshots.
- **Server-authoritative, always.** The server validates and decides every gameplay outcome
  (hits, damage, ammo, points, captures). The client only sends intent and plays cosmetic
  effects. Never trust a value the client sends.

## Audience & performance (non-negotiable)
- Players skew young and on **low-end laptops and phones.** Optimize hard: raycast-simulated
  projectiles (never physics-part bolts), object pooling for effects, lean networking (no
  per-frame remotes), capped instance/particle counts, bot counts that scale to the server.
- Favor **legible** mechanics over clever complexity.

## Monetization
Cosmetic-only, forever. Sell skins and looks; never sell gameplay power, stats, or award weapons.

## Repo layout
- `src/shared/` -> ReplicatedStorage.Shared — rules + config both sides read.
  - `Config/` — Weapons, Classes, Factions, Awards, GameSettings. **These tables are the
    source of truth for game data; don't hard-code stats in logic.**
  - `Net/Remotes.luau` — every RemoteEvent/RemoteFunction.
  - `Enums.luau`, `Util/`.
- `src/server/` -> ServerScriptService.Server — the authoritative half. `init.server.luau`
  boots `Services/` (Weapon, Combat, CommandPost, Reinforcement, Class, Supply, Grenade,
  Award, Data, Bot).
- `src/client/` -> StarterPlayer.StarterPlayerScripts.Client — presentation + intent only.
  `init.client.luau` boots `Controllers/` (Input, Weapon, Camera, Hud, MorphMenu, Vfx, Sound).

## Conventions
- `--!strict` at the top of every Luau file.
- Each service/controller is a ModuleScript returning a table with a `.Start()` function;
  the bootstraps require and start them in dependency order.
- Class roles use faction-neutral keys (`Trooper`, `Heavy`, `Sharpshooter`, `Engineer`) so
  code can do `Classes[team][role]`.

## Full design
Before building any new system, read **`docs/DESIGN.md`** — it holds the full design (vision,
classes, the projectile hit-system architecture, command posts, awards, maps, assets,
roadmap). This file is the quick operating manual; DESIGN.md is the detail. (Referenced, not
imported, so it loads only when needed.)

## Current state
- Done: project scaffold, all `Config` tables, networking + bootstraps (every system is a
  documented stub returning `.Start()`).
- Next: the **projectile combat core** — server-authoritative weapon framework, the DC-15A
  firing with ammo / reload / range-falloff, and a basic command-post spawn. See
  `docs/DESIGN.md` -> "Hit System."
