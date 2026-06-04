--!strict
-- Shared enums. Plain string values so they survive RemoteEvent serialization cleanly.

return table.freeze({
	Team = table.freeze({
		Republic = "Republic",
		CIS = "CIS",
	}),

	WeaponClass = table.freeze({
		Rifle = "Rifle",
		Pistol = "Pistol",
		Sniper = "Sniper",
		Heavy = "Heavy",
		Shotgun = "Shotgun",
		Special = "Special",
	}),

	HitPart = table.freeze({
		Head = "Head",
		Torso = "Torso",
		Limb = "Limb",
	}),
})
