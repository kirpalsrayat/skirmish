--!strict
-- WeaponService
-- AUTHORITATIVE. Validates FireWeapon requests, enforces fire-rate + ammo server-side,
-- raycasts on the server, reports confirmed hits to CombatService. The client only
-- requests to fire and plays cosmetic effects; it never decides hits or damage.

local WeaponService = {}

function WeaponService.Start()
	-- TODO
end

return WeaponService
