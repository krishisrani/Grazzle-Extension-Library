# Gazelle Extension — Setup Instructions

Goal: add the Grizzel gazelle NPC (model + idle/walk/run animations + headbutt attack) on top of the NPC System. This extension modifies no NPC System, Combat System, or DamageHandler code — everything below is data registration through their public surfaces.

Already unpacked automatically by this package:
- `ReplicatedStorage/Assets/NPCs/Characters/Grizzel` — the gazelle rig (Studio)
- `src/StarterPlayer/StarterPlayerScripts/GazelleAnimationPack.client.lua` — applies the animation pack to tagged NPCs
- `src/ReplicatedStorage/SharedSource/Datas/Combat/PunchSettings.lua` — the attack data module

## 1) Register the "Grizzel" animation pack (MUST DO)

Open `src/ReplicatedStorage/ClientSource/Utilities/BetterAnimate/Presets/AnimationPacks.lua` and add this entry inside the returned table, after the last existing pack:

```lua
	Grizzel = {
		Run =	{ Run1 =	RUN_ID },
		Walk =	{ Walk1 =	WALK_ID },
		Jump =	{ Jump1 =	RUN_ID }, -- no dedicated jump clip: reuse run
		Fall =	{ Fall1 =	RUN_ID }, -- no dedicated fall clip: reuse run
		Idle = {
			Idle1 = { ID = IDLE_ID, Weight = 100 },
		},
	},
```

Replace the placeholders with the NUMERIC part (digits only, no `rbxassetid://` prefix) of these animation IDs:
- `RUN_ID` = the digits of rbxassetid://94481586305254
- `WALK_ID` = the digits of rbxassetid://121625981605910
- `IDLE_ID` = the digits of rbxassetid://70522732245658

## 2) Set the attack animation ID (MUST DO)

Open `src/ReplicatedStorage/SharedSource/Datas/Combat/PunchSettings.lua` (shipped by this package). Set the first entry of `AttackAnimations` to exactly:

```
rbxassetid://131158441552825
```

If the file already existed before this install (e.g. the game defines player punch animations in it), do not replace the file — add the ID above as an additional entry in its `AttackAnimations` array instead, and keep `DamagePerHit` as the game had it.

## 3) Spawning a gazelle

Spawn through the NPC System's normal API, then tag the model so the shipped client script applies the pack:

```lua
local gazelle = NPC_Service:SpawnNPC({
	Name = "Gazelle",
	ModelPath = game.ReplicatedStorage.Assets.NPCs.Characters.Grizzel,
	AnimationPack = "Grizzel",
	Position = spawnPosition,
	WalkSpeed = 22, -- above ~17 the run animation plays (charging gallop)
	MovementMode = "Melee",
	EnableMeleeAttack = true,
	AttackDamage = 10,
	AttackRange = 8,
	AttackCooldown = 5, -- rest between rams
	MeleeOffsetRange = 3, -- stop close enough that AttackRange always reaches
})
if typeof(gazelle) == "Instance" then
	gazelle:SetAttribute("AnimationPack", "Grizzel")
end
```

Optional fast headbutt: the NPC System plays attack animations slowed (0.4x). For a quick ram, retime the track from your spawner using the public animation API:

```lua
local humanoid = gazelle:FindFirstChildOfClass("Humanoid")
humanoid.AnimationPlayed:Connect(function(track)
	if track.Animation and track.Animation.AnimationId:find("131158441552825", 1, true) then
		track:AdjustSpeed(2)
	end
end)
```

Note: NPC-to-player knockback follows the Combat System's `CombatConfig.Knockback.NPCKnockbackPlayers` setting (default: false). Enable it there if rams should shove players.

## Acceptance

- A spawned gazelle plays the gazelle idle/walk animations while wandering and the run animation when moving above 17 studs/second.
- Standing within AttackRange of a Melee gazelle: it plays the headbutt animation and the target loses AttackDamage health per hit, once per AttackCooldown.
- `PunchSettings.AttackAnimations` contains the uploaded gazelle attack ID.
- No file under the NPC System, Combat System, or DamageHandler source was modified except the two data registrations above.
