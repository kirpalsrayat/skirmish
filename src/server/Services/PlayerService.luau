--!strict
-- PlayerService
-- Owns player join/leave lifecycle and per-player state (team, battle points, class).
-- Delegates spawning/morphing to ClassService. AUTHORITATIVE over per-player state.

local Players = game:GetService("Players")
local PlayerService = {}

function PlayerService.Start()
	Players.PlayerAdded:Connect(function(player)
		print(("[PlayerService] %s joined"):format(player.Name))
	end)
	Players.PlayerRemoving:Connect(function(player)
		print(("[PlayerService] %s left"):format(player.Name))
	end)
end

return PlayerService
