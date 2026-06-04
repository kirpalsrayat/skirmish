--!strict
-- Class definitions per faction. v1 ships FOUR standard classes per side.
--   * B1 = CIS standard trooper; B2 = CIS Heavy (premium tank).
--   * Both Heavies use a high-DPS weapon (no rockets at launch = no rocket models needed).
--   * Engineers carry a shotgun + sidearm, a Fusioncutter (repair) + SupplyDispenser,
--     and Detpacks in place of thermal detonators.
-- Update units (Clone Commander, Jet Trooper, Magnaguard, Droideka, Jedi/Sith) come later.
-- Inner keys are faction-neutral so code can do Classes[team][role].

export type Class = {
	displayName: string,
	morph: string,
	primary: string,
	secondary: string?,
	grenade: string?,
	grenadeCount: number,
	gadgets: { string },
	health: number,
	unlockCost: number,
}

local Classes: { [string]: { [string]: Class } } = {
	Republic = {
		Trooper = { displayName = "Clone Trooper", morph = "Phase2_Clone", primary = "DC15A", secondary = "DC15S", grenade = "ThermalDetonator", grenadeCount = 4, gadgets = {}, health = 100, unlockCost = 0 },
		Heavy = { displayName = "Clone Heavy", morph = "Phase2_Clone_Heavy", primary = "Z6", secondary = "DC15S", grenade = "ThermalDetonator", grenadeCount = 2, gadgets = {}, health = 120, unlockCost = 0 },
		Sharpshooter = { displayName = "Clone Sharpshooter", morph = "Phase2_Clone_Sniper", primary = "DC15X", secondary = "DC15S", grenade = "ThermalDetonator", grenadeCount = 1, gadgets = { "AutoTurret" }, health = 80, unlockCost = 0 },
		Engineer = { displayName = "Clone Engineer", morph = "Clone_Engineer", primary = "Shotgun", secondary = "DC15S", grenade = "Detpack", grenadeCount = 2, gadgets = { "Fusioncutter", "SupplyDispenser" }, health = 100, unlockCost = 0 },
	},

	CIS = {
		Trooper = { displayName = "B1 Battle Droid", morph = "B1_Droid", primary = "E5", secondary = "DC15S", grenade = "ThermalDetonator", grenadeCount = 4, gadgets = {}, health = 90, unlockCost = 0 },
		Heavy = { displayName = "B2 Super Battle Droid", morph = "B2_SuperBattleDroid", primary = "B2ArmCannon", grenadeCount = 0, gadgets = {}, health = 140, unlockCost = 0 },
		Sharpshooter = { displayName = "Assassin Droid", morph = "B1_Droid_Sniper", primary = "E5Sniper", secondary = "DC15S", grenade = "ThermalDetonator", grenadeCount = 1, gadgets = { "AutoTurret" }, health = 75, unlockCost = 0 },
		Engineer = { displayName = "Engineer Droid", morph = "B1_Droid_Engineer", primary = "Shotgun_CIS", secondary = "DC15S", grenade = "Detpack", grenadeCount = 2, gadgets = { "Fusioncutter", "SupplyDispenser" }, health = 90, unlockCost = 0 },
	},
}

return table.freeze(Classes)
