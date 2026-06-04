--!strict
-- Central definition of every RemoteEvent / RemoteFunction.
-- The SERVER creates them under ReplicatedStorage/Net; CLIENTS wait for them.
-- Requiring this module from either side returns a table of the remote instances.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local EVENTS = {
	"FireWeapon", -- client -> server: request to fire (server validates + raycasts)
	"WeaponFired", -- server -> clients: a confirmed shot, for cosmetic bolt/sound
	"ReloadWeapon", -- client -> server
	"ThrowGrenade", -- client -> server
	"CapturePointUpdate", -- server -> clients: command post ownership / progress
	"ReinforcementUpdate", -- server -> clients: ticket counts per team
	"AwardEarned", -- server -> client: a medal / award weapon unlocked this life
}

local FUNCTIONS = {
	"RequestClass", -- client -> server: pick a class/morph; returns { ok: boolean, reason: string? }
}

local Remotes = {}

if RunService:IsServer() then
	local folder = ReplicatedStorage:FindFirstChild("Net")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "Net"
		folder.Parent = ReplicatedStorage
	end
	for _, name in EVENTS do
		local remote = folder:FindFirstChild(name)
		if not remote then
			remote = Instance.new("RemoteEvent")
			remote.Name = name
			remote.Parent = folder
		end
		Remotes[name] = remote
	end
	for _, name in FUNCTIONS do
		local remote = folder:FindFirstChild(name)
		if not remote then
			remote = Instance.new("RemoteFunction")
			remote.Name = name
			remote.Parent = folder
		end
		Remotes[name] = remote
	end
else
	local folder = ReplicatedStorage:WaitForChild("Net")
	for _, name in EVENTS do
		Remotes[name] = folder:WaitForChild(name)
	end
	for _, name in FUNCTIONS do
		Remotes[name] = folder:WaitForChild(name)
	end
end

return Remotes
