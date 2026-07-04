--[[
	PunchSettings - Gazzele extension combat data.

	Optional module the NPC System core loads from SharedSource/Datas/Combat.
	CombatBehavior plays AttackAnimations on every melee attack.
]]

return {
	AttackAnimations = {
		"rbxassetid://131158441552825", -- gazelle headbutt (updated by Instructions after animation upload)
	},

	-- Read by ClientPhysicsCombat for player punches on client-physics NPCs;
	-- must match the core's no-module fallback (10) so punch damage is unchanged
	DamagePerHit = 10,
}
