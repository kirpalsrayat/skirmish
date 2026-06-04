--!strict
-- Award (medal) system using the ORIGINAL GAME'S MULTIPLAYER MODEL: feats are tracked
-- within a single life, RESET TO 0 ON DEATH, and are never purchasable. Hitting the
-- threshold once unlocks the award weapon for the rest of that life.

export type Award = {
	displayName: string,
	feat: string,
	threshold: number,
	awardWeapon: string?,
}

local Awards: { [string]: Award } = {
	Frenzy = { displayName = "Frenzy", feat = "RifleKillsThisLife", threshold = 12, awardWeapon = "AwardRifle" },
	Gunslinger = { displayName = "Gunslinger", feat = "PistolKillsThisLife", threshold = 6, awardWeapon = "AwardPistol" },
	Marksman = { displayName = "Marksman", feat = "SniperHeadshotsThisLife", threshold = 6, awardWeapon = "AwardSniper" },
	Demolition = { displayName = "Demolition", feat = "ExplosiveKillsThisLife", threshold = 6, awardWeapon = "AwardLauncher" },
}

return table.freeze(Awards)
