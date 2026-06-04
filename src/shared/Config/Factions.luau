--!strict
-- Faction metadata: display name, team color, starting reinforcement (ticket) pool.
-- Display names match the in-game UI (Republic / Confederacy).
-- Testing!!
return table.freeze({
	Republic = {
		displayName = "Galactic Republic",
		color = Color3.fromRGB(120, 170, 235),
		startingReinforcements = 200,
	},
	CIS = {
		displayName = "Confederacy",
		color = Color3.fromRGB(210, 120, 90),
		startingReinforcements = 200,
	},
})
