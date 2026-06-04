--!strict
-- Server bootstrap. Creates network remotes, then requires/starts each service in order.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
require(ReplicatedStorage.Shared.Net.Remotes)

local Services = script:WaitForChild("Services")
local START_ORDER = {
	"DataService", "PlayerService", "ReinforcementService", "CommandPostService",
	"ClassService", "SupplyService", "WeaponService", "CombatService",
	"GrenadeService", "AwardService", "BotService",
}

for _, name in START_ORDER do
	local moduleScript = Services:FindFirstChild(name)
	if not moduleScript then
		warn(("[Server] Missing service: %s"):format(name)); continue
	end
	local ok, service = pcall(require, moduleScript)
	if ok and type(service) == "table" and type(service.Start) == "function" then
		if pcall(service.Start) then
			print(("[Server] Started %s"):format(name))
		else
			warn(("[Server] %s.Start() errored"):format(name))
		end
	else
		warn(("[Server] %s is not a valid service module"):format(name))
	end
end
print("[Server] Project: Initium - boot complete.")
