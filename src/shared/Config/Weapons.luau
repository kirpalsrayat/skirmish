--!strict
-- Weapon stat tables. Every value is a STARTING POINT to be tuned by feel.
-- Damage falloff: full `damage` to `falloffStart` studs, scaling down linearly to
-- (`damage` * `minDamageMul`) at `falloffEnd` studs. `pellets` > 1 = multiple rays (shotguns).
-- SERVER reads these to validate + apply damage; CLIENT reads them only for presentation.

export type Weapon = {
	displayName: string,
	class: string,
	damage: number, -- per pellet if `pellets` > 1
	fireRate: number, -- rounds per second
	auto: boolean,
	magazine: number,
	reserve: number,
	reloadTime: number,
	falloffStart: number,
	falloffEnd: number,
	minDamageMul: number,
	spreadDeg: number,
	headshotMul: number,
	boltSpeed: number, -- studs/sec for the visual bolt
	pellets: number?,
}

local Weapons: { [string]: Weapon } = {
	-- ===== Galactic Republic =====
	DC15A = { displayName = "DC-15A Blaster Rifle", class = "Rifle", damage = 20, fireRate = 8, auto = true, magazine = 50, reserve = 200, reloadTime = 2.2, falloffStart = 120, falloffEnd = 280, minDamageMul = 0.55, spreadDeg = 0.8, headshotMul = 2.0, boltSpeed = 650 },
	DC15S = { displayName = "DC-15S Side Arm", class = "Pistol", damage = 16, fireRate = 5, auto = false, magazine = 12, reserve = 999, reloadTime = 1.4, falloffStart = 60, falloffEnd = 160, minDamageMul = 0.5, spreadDeg = 0.5, headshotMul = 2.0, boltSpeed = 600 },
	Z6 = { displayName = "Z-6 Rotary Cannon", class = "Heavy", damage = 18, fireRate = 14, auto = true, magazine = 150, reserve = 300, reloadTime = 4.0, falloffStart = 90, falloffEnd = 240, minDamageMul = 0.5, spreadDeg = 2.2, headshotMul = 1.5, boltSpeed = 600 },
	DC15X = { displayName = "DC-15X Sniper Rifle", class = "Sniper", damage = 85, fireRate = 1.1, auto = false, magazine = 5, reserve = 40, reloadTime = 2.8, falloffStart = 400, falloffEnd = 900, minDamageMul = 0.8, spreadDeg = 0.0, headshotMul = 2.0, boltSpeed = 1200 },
	Shotgun = { displayName = "Engineer Shotgun", class = "Shotgun", damage = 9, fireRate = 1.2, auto = false, magazine = 6, reserve = 36, reloadTime = 2.6, falloffStart = 15, falloffEnd = 50, minDamageMul = 0.25, spreadDeg = 3.5, headshotMul = 1.5, boltSpeed = 500, pellets = 8 },

	-- ===== Separatist Alliance (Confederacy) =====
	E5 = { displayName = "E-5 Blaster Rifle", class = "Rifle", damage = 19, fireRate = 7, auto = true, magazine = 45, reserve = 200, reloadTime = 2.4, falloffStart = 110, falloffEnd = 260, minDamageMul = 0.55, spreadDeg = 0.9, headshotMul = 2.0, boltSpeed = 600 },
	E5Sniper = { displayName = "E-5s Sniper Rifle", class = "Sniper", damage = 80, fireRate = 1.0, auto = false, magazine = 5, reserve = 40, reloadTime = 3.0, falloffStart = 380, falloffEnd = 880, minDamageMul = 0.8, spreadDeg = 0.0, headshotMul = 2.0, boltSpeed = 1150 },
	B2ArmCannon = { displayName = "B2 Wrist Blaster", class = "Heavy", damage = 14, fireRate = 12, auto = true, magazine = 60, reserve = 240, reloadTime = 3.0, falloffStart = 80, falloffEnd = 220, minDamageMul = 0.5, spreadDeg = 1.8, headshotMul = 1.5, boltSpeed = 600 },
	Shotgun_CIS = { displayName = "Droid Scattergun", class = "Shotgun", damage = 9, fireRate = 1.2, auto = false, magazine = 6, reserve = 36, reloadTime = 2.6, falloffStart = 15, falloffEnd = 50, minDamageMul = 0.25, spreadDeg = 3.5, headshotMul = 1.5, boltSpeed = 500, pellets = 8 },

	-- Deferred until vehicles exist: RocketLauncher / RocketLauncher_CIS (anti-vehicle).
	-- Detpack + Fusioncutter are gadgets (SupplyService / GrenadeService), not weapons.
}

return table.freeze(Weapons)
