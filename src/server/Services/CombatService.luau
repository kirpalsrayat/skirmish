--!strict
-- CombatService
-- AUTHORITATIVE damage + death. The single chokepoint all damage flows through (weapons,
-- grenades, gonk death, turrets). Enforces friendly fire, handles deaths, notifies
-- ReinforcementService (tickets) and AwardService (feats).

local CombatService = {}

function CombatService.Start()
	-- TODO
end

return CombatService
