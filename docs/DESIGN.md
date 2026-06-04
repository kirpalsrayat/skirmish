# Star Wars: Skirmish — Design

The full design reference. `CLAUDE.md` is the short operating manual; this is the detail.
Read the relevant section before building a system.

## 1. Vision & north stars
Recreate the feel of the 2005 *Battlefront II* in Roblox. What made the originals beloved,
and what we copy:
- **Scale = the magic.** It should feel like being one soldier in a huge war. The originals
  filled battles with AI bots; we must too, or low-population servers feel dead. Keep maps
  sized to the player + bot count — not sprawling.
- **Sound carries immersion.** Film-style music + iconic blaster effects. Wire the BF2 sound
  set in early.
- **Simple, tight gunplay** with class variety and a killstreak-style award loop — depth from
  variety, not mechanical complexity.
- **Command-post tug-of-war** + reinforcement tickets as the win-condition spine.

## 2. Factions & classes
Two factions, faction-neutral role keys. v1 ships **4 classes per side**.

Republic (Clones):
- Trooper — Phase2_Clone — DC15A + DC15S, thermal x4, 100 hp
- Heavy — Phase2_Clone_Heavy (retextured P2) — Z6 + DC15S, thermal x2, 120 hp
- Sharpshooter — Phase2_Clone_Sniper (retextured P2) — DC15X + DC15S, thermal x1, AutoTurret, 80 hp
- Engineer — Clone_Engineer (needs helmet model) — Shotgun + DC15S, Detpack x2, Fusioncutter + SupplyDispenser, 100 hp

Confederacy (Droids):
- Trooper — B1_Droid — E5 + DC15S, thermal x4, 90 hp
- Heavy — B2_SuperBattleDroid — B2ArmCannon (wrist, part of morph), 140 hp (premium tank)
- Sharpshooter — B1_Droid_Sniper (retextured B1) — E5Sniper + DC15S, thermal x1, AutoTurret, 75 hp
- Engineer — B1_Droid_Engineer — Shotgun_CIS + DC15S, Detpack x2, Fusioncutter + SupplyDispenser, 90 hp

Decisions:
- **B1 is the standard CIS trooper; B2 is the CIS Heavy** (premium-feeling tank). The B2's
  arm cannon lives on the morph, so no separate held-gun model.
- **Both Heavies use a high-DPS weapon, not a rocket.** No vehicles at launch = no
  anti-vehicle role = zero rocket-launcher models needed. Add a rocket option to the Heavy
  when vehicles arrive.
- Engineers carry a shotgun + sidearm, a Fusioncutter (repair tool), a SupplyDispenser, and
  Detpacks (remote charges) instead of thermal detonators.

Update units (post-launch, not v1): Clone Commander (Z-6 + rally; the Galactic Marine morph
can fill this slot), Jet Trooper, Magnaguard, Droideka. Jedi/Sith: an earned elite (high
battle-point unlock, 1-2 per team, lightsaber + a force ability), never purchasable for power;
the "Chosen One" robe is its skin.

## 3. Weapons
`src/shared/Config/Weapons.luau` is the source of truth for stats. Don't duplicate numbers
here. Falloff model: full damage to `falloffStart`, scaling down to `damage * minDamageMul`
at `falloffEnd`. `pellets > 1` = multiple rays per shot (shotguns). Snipers use a very high
`boltSpeed` so they feel near-instant.

## 4. Hit System (the projectile combat core — build this first)
Projectile, not hitscan: visible, dodgeable blaster bolts are core to the Star Wars feel.
The architecture, which must be both high-quality and phone-friendly:

- **Raycast-simulated projectiles, NOT physics parts.** Never spawn a real Part with velocity
  per bolt — that floods networking and tanks mobile FPS. Compute each bolt's position
  mathematically per frame and raycast between its previous and current position to detect
  hits (FastCast-style). The visible bolt is one cheap object you move yourself.
- **Object-pool the bolt visuals** — reuse, never Instance.new/Destroy per shot (avoids GC
  hitches; essential on mobile).
- **Client-predict + server-validate.** The firing client simulates its bolt and shows it
  instantly (responsiveness), then sends ONE fire event (origin, direction, time, seed). The
  server re-runs the same ray with lag compensation and applies the authoritative damage.
  Other clients render a cosmetic replicated bolt. The client never decides hits.
- **Bandwidth discipline.** Never stream per-frame bolt positions. One deterministic fire
  event; every client simulates the path locally.
- Reads from Config: damage falloff, headshots (raycast hit-part -> Head/Torso/Limb), spread
  cone, shotgun pellets (several rays per trigger), bolt speed.

First build slice: server-authoritative WeaponService + the DC-15A end to end (fire, reload,
magazine/reserve, falloff, headshots) + a WeaponController (input, prediction, recoil, pooled
visuals) + a minimal test setup (one spawn command-post + dummy targets) to play-test.

## 5. Core systems
- **Command posts + reinforcement tickets** (win-condition spine). Posts are neutral-capturable
  spawn points; capturing takes time and is paused while contested. Each team has a ticket
  pool; deaths drain it; holding the majority of posts bleeds the enemy's pool; holding ALL
  posts locks the enemy out of respawning. Team at 0 tickets loses. Tunables in GameSettings.
- **Supply** — Gonk + medical droids heal/refill players in radius; droids are destructible
  (Gonk does a small AoE on death); players drop ammo/stamina/bacta on death.
- **Grenades** — physics-thrown to the aimed point; explosion routed through CombatService;
  ragdoll knockback for near-misses outside the kill radius.
- **Battle points + award weapons** — points from kills/captures/assists drive class unlocks
  and leveling. Awards use the originals' FAIR multiplayer model: feats tracked within a
  single life, reset to 0 on death, never purchasable; hitting the feat once unlocks the award
  weapon for that life. Keep it to a few legible medals (see Config/Awards).
- **Data persistence** — level, credits, unlocked cosmetics. Use the ProfileStore library
  (session locking + retries), not raw DataStore.
- **Bots** — must be GOOD, not bumbling: objective-driven (move to contested posts, defend
  owned ones) with believable aim (reaction delay + spread, neither laser-accurate nor
  brain-dead). Cheap navigation (a baked nav-node graph per map) over per-frame pathfinding,
  so many bots stay performant.

## 6. Maps
~6 total: 1 test map + 3 at launch + the rest as updates. Launch lean on existing assets —
Naboo Plains (test bed AND a launch map), Naboo Theed, and a third with a distinct feel
(Geonosis with dust storms, or Kamino, which has a platform/bridge start). Final-update
goal: Jedi Temple on Coruscant. Keep every map sized to the player + bot count.

## 7. Assets & morphs
Owned: a fully textured Phase-2 clone (standard); untextured B1, B2, and Galactic Marine
morphs; 4 Jedi robe colorways; props (command post, Gonk, medical droid, player turret, ammo/
stamina/bacta drops, thermal detonator); guns DC15A, DC15S, Z6, DC15X, E5, E5Sniper (modeled
+ textured).

- The textured P2 is high quality — reserve it as a premium "battle worn" skin and make a
  CLEAN base P2 the default issue (ties into a grime/wear progression).
- Clone morphs follow the standard R15 rig — they play default animations as-is. Droid morphs
  need a custom rig (R15 joint names placed on the droid's real anatomy, incl. the reverse
  knee) built from the source .blend; the engine then treats them as standard R15. Jedi robes
  want a skinned-mesh rig for a smooth cloth bend (the only place skinned mesh earns its keep;
  armored clones/droids stay on the segmented rig).
- Gaps to fill: a shotgun, a sidearm, the Clone Engineer helmet.
- Asset-generation routes: Studio's Assistant (Cube 3D) for hard-surface props/weapons;
  Blender via MCP for rigging and for retargeting library/Mixamo animations onto the rigs;
  human/commission/marketplace for hero character art and final texture polish.

## 8. Monetization
Cosmetic-only. Credits (earned + buyable with Robux) for skins; some skins Robux-exclusive.
Early-access gamepass for a new class is OK with guardrails: short window only, and each new
class is a sidegrade (not a straight upgrade) so it never reads as pay-to-win.

## 9. Roadmap
- **Alpha:** server-authoritative weapons -> command posts + tickets -> supply droids + pickups.
- **Beta:** grenades -> class/morph menu + the 4 loadouts -> main menu + HUD wiring -> basic bots.
- **Release:** leveling + battle points + award weapons -> credit/skin shop -> music + full SFX
  -> data persistence (ProfileStore).
- **Updates:** remaining maps + matching skins + special units (Commander, Jet Trooper,
  Magnaguard, Droideka), building toward the Jedi Temple finale; each major update ~ a new map
  + skins + a scripted system + perf/bugfix passes, optionally a limited-time XP boost.

## 10. Workflow & tooling
- Code lives in `src/` files; Rojo syncs them into Studio live (also gives Git history).
- The Studio MCP handles the Studio-side world (models, terrain, lighting, spawns, play-tests,
  screenshots). Rule: code in files (Rojo's lane), Studio-side work via the MCP.
- Server-authoritative for all gameplay outcomes; the client only sends intent + plays effects.
- Optimize for low-end devices throughout.
- UI is already largely built (HUD, class menu with point-gated unlocks, skin shop with credits,
  leaderboard, main-menu logo) — the UI work is mostly wiring it to the backend, not designing.
