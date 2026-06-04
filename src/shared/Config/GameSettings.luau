--!strict
-- Global tunables for a match. All starting points; tune by feel.

return table.freeze({
	matchDurationSeconds = 900,
	respawnDelaySeconds = 4,
	friendlyFire = false,

	ticketLossPerDeath = 1,

	captureRadiusStuds = 18,
	captureTimeSeconds = 8,
	contestPausesCapture = true,
	enableTicketBleed = true,
	bleedIntervalSeconds = 1.0,
	bleedAmountPerInterval = 1,
	allPostsLocksSpawning = true,

	supplyRadiusStuds = 14,
	supplyTickSeconds = 0.5,
	healthPerTick = 6,
	ammoFractionPerTick = 0.15,
	gonkDeathDamage = 25,
	gonkDeathRadiusStuds = 8,
	pickupHealAmount = 35,
	pickupAmmoMagazines = 1,

	pointsPerKill = 1,
	pointsPerCapture = 3,
	pointsPerAssist = 1,
})
