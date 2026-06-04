--!strict
-- Client bootstrap. Requires/starts each controller. Everything on the client is
-- presentation + intent only: it sends requests and plays effects, never decides outcomes.
local Controllers = script:WaitForChild("Controllers")
local START_ORDER = {
	"InputController", "CameraController", "WeaponController",
	"MorphMenuController", "HudController", "VfxController", "SoundController",
}

for _, name in START_ORDER do
	local moduleScript = Controllers:FindFirstChild(name)
	if not moduleScript then
		warn(("[Client] Missing controller: %s"):format(name)); continue
	end
	local ok, controller = pcall(require, moduleScript)
	if ok and type(controller) == "table" and type(controller.Start) == "function" then
		pcall(controller.Start)
		print(("[Client] Started %s"):format(name))
	else
		warn(("[Client] %s is not a valid controller module"):format(name))
	end
end
print("[Client] Project: Initium - client ready.")
