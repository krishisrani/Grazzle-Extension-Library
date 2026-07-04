--[[
	GazelleAnimationPack - Gazzele extension.

	The core's standalone animator path (NPCRenderer -> NPCAnimator.InitializeStandalone)
	does not carry per-NPC AnimationPack options for server-physics NPCs, so this script
	re-applies the pack through NPCAnimator's public Setup/Cleanup API.

	Only models carrying an "AnimationPack" string attribute (set by the spawner)
	are touched; every other NPC keeps its core-assigned animator.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local NPCAnimator = require(
	ReplicatedStorage.ClientSource.Client.NPC_Controller.Components.Others.Rendering.NPCAnimator
)

-- Give the core's standalone watcher time to finish its default Setup first,
-- so the Cleanup + Setup below deterministically replaces it
local REAPPLY_DELAY = 0.5
-- How long to wait for the spawner-set attribute to replicate
local ATTRIBUTE_TIMEOUT = 2

local function applyPack(npc)
	if not npc:IsA("Model") then
		return
	end
	task.spawn(function()
		local humanoid = npc:WaitForChild("Humanoid", 5)
		if not humanoid then
			return
		end

		local pack = npc:GetAttribute("AnimationPack")
		local deadline = os.clock() + ATTRIBUTE_TIMEOUT
		while not pack and os.clock() < deadline do
			task.wait(0.1)
			pack = npc:GetAttribute("AnimationPack")
		end
		if not pack then
			return -- not a tagged rig: leave the core's animator alone
		end

		task.wait(REAPPLY_DELAY)
		if not npc.Parent then
			return
		end
		NPCAnimator.Cleanup(npc)
		NPCAnimator.Setup(npc, nil, { animationPack = pack })
	end)
end

local charactersFolder = workspace:WaitForChild("Characters", 10)
local npcsFolder = charactersFolder and charactersFolder:WaitForChild("NPCs", 10)
if not npcsFolder then
	warn("[GazelleAnimationPack] workspace.Characters.NPCs not found")
	return
end

npcsFolder.ChildAdded:Connect(applyPack)
for _, npc in npcsFolder:GetChildren() do
	applyPack(npc)
end
