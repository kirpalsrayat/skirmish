# Project: Initium — Star Wars: Skirmish

A recreation of the 2005 *Star Wars: Battlefront II* experience in Roblox.
This folder holds the **code**, synced into Studio live by Rojo. Art, maps, GUIs,
meshes, and animations live in Studio / as uploaded assets — not in here.

## Layout
```
src/
  shared/   -> ReplicatedStorage.Shared    (rules + config both sides read)
    Config/   Weapons, Classes, Factions, Awards, GameSettings
    Net/      Remotes (every RemoteEvent/RemoteFunction)
    Enums.luau, Util/
  server/   -> ServerScriptService.Server   (AUTHORITATIVE half)
    init.server.luau, Services/ (Weapon, Combat, CommandPost, ...)
  client/   -> StarterPlayer.StarterPlayerScripts.Client  (presentation + intent)
    init.client.luau, Controllers/ (Input, Weapon, Camera, Hud, ...)
```
The one rule that keeps it un-exploitable: **the server decides, the client asks.**

## Run it (Rojo)
1. `rokit install`  (installs Rojo, pinned in rokit.toml)
2. `rojo plugin install`  (installs the Rojo Studio plugin)
3. `rojo serve`  — then in Studio, open the Rojo plugin and click **Connect**.
Rojo only manages the three code branches above; your Workspace maps, models, and
GUIs stay untouched in Studio.

## Next
Combat core: server-authoritative projectile weapon framework + DC-15A + a command-post
spawn. Drops into WeaponService / CombatService / WeaponController.
