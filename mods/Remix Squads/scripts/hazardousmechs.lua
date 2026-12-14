local mod = mod_loader.mods[modApi.currentMod]
local scriptPath = mod.scriptPath
local taunt = require(scriptPath.."taunt/taunt")


Prime_LeapRemix = Leap_Attack:new{
	Name = "Distracting Legs",
	Description = "Leap to a tile, damaging self and adjacent tiles, taunting enemies.",
	Class = "Prime",
	Icon = "weapons/prime_leap.png",	
	Rarity = 1,
	Range = 7,
	Cost = "med",
	Cost = 1,
	Damage = 2,
	SelfDamage = 1,
	Limited = 0,
	PowerCost = 0, --AE Change
	Upgrades = 2,
	UpgradeCost = {1,2},
	UpgradeList = { "+1 Damage Each", "+1 Damage Each" },
	LaunchSound = "/weapons/leap",
	ImpactSound = "/impact/generic/mech",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Target = Point(2,2)
	}
}

function Prime_LeapRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddBurst(p1,"Emitter_Burst_$tile",DIR_NONE)
	ret:AddLeap(move, FULL_DELAY)
	ret:AddBurst(p2,"Emitter_Burst_$tile",DIR_NONE)
	
	for i = DIR_START, DIR_END do
		taunt.addTauntEffectSpace(ret, p2 + DIR_VECTORS[i], p2, self.Damage)
	end

	local damage = SpaceDamage(p2, self.SelfDamage)
	damage.sAnimation = "ExploAir1"
	if self.SelfDamage ~= 0 then ret:AddDamage(damage) end
	ret:AddBounce(p2,3)
	return ret
	
end

Prime_LeapRemix_A = Prime_LeapRemix:new{	
	UpgradeDescription = "Deal 1 more damage to targets and the user.",
	Damage = 3,
	SelfDamage = 2,
	SelfAnimation = "ExploAir2",
}
Prime_LeapRemix_B = Prime_LeapRemix:new{
	UpgradeDescription = "Deal 1 more damage to targets and the user.",
	Damage = 3,
	SelfDamage = 2,
	SelfAnimation = "ExploAir2",
}
Prime_LeapRemix_AB = Prime_LeapRemix:new{
	Damage = 4,
	SelfDamage = 3,
	SelfAnimation = "ExploAir2",
}



Brute_UnstableRemix = TankDefault:new{
	Name = "Syringe Cannon",
	Description = "Fires a projectile that triggers toxin when hitting pawns with toxin.",
	Class = "Brute",
	Icon = "weapons/brute_unstable.png",
	Sound = "/general/combat/explode_small",
	Damage = 2,
	PushBack = 1,
	Push = 1,
	PowerCost = 0, --AE Change
	ProjectileArt = "effects/shot_syringe",
	Upgrades = 2,
	UpgradeCost = {2,2},
	UpgradeList = { "+1 Damage", "Pierce" },
	LaunchSound = "/weapons/unstable_cannon",
	ImpactSound = "/impact/generic/explosion",
	TipImage = StandardTips.Ranged,
	ZoneTargeting = ZONE_DIR,
}

function Brute_UnstableRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local target = GetProjectileEnd(p1,p2,PATH_PROJECTILE)  
	local damage = SpaceDamage(target, self.Damage)
	damage.sAnimation = self.Explo..direction
	ret:AddDamage(SpaceDamage(p1, 0, (direction+2)%4))
	if Board:GetPawn(target) and Status.GetStatus(Board:GetPawn(target):GetId(), "Toxin") then
		damage.sImageMark = "libs/status/toxin_icon_trigger.png"
		damage.sScript = string.format("modApi:runLater(function() Status.TriggerToxin(%s) end)", Board:GetPawn(target):GetId())
	end
	ret:AddProjectile(damage, self.ProjectileArt, PROJ_DELAY)
	
	local target2 = GetProjectileEnd(target,target+DIR_VECTORS[direction],PATH_PROJECTILE)  
	if self.Pierce and target2 ~= target then
		local damage2 = SpaceDamage(target, self.Damage)
		damage2.sAnimation = self.Explo..direction
		if Board:GetPawn(target) and Status.GetStatus(Board:GetPawn(target):GetId(), "Toxin") then
			damage2.sImageMark = "libs/status/toxin_icon_trigger.png"
			damage2.sScript = string.format("modApi:runLater(function() Status.TriggerToxin(%s) end)", Board:GetPawn(target2):GetId())
		end
		ret:AddProjectile(damage2, self.ProjectileArt, PROJ_DELAY)
	end
	return ret
end


Brute_UnstableRemix_A = Brute_UnstableRemix:new{
	UpgradeDescription = "Deal 1 more damage to targets.",
	Damage = 3,
}

Brute_UnstableRemix_B = Brute_UnstableRemix:new{
	UpgradeDescription = "Pierces through the first target hit.",
	Pierce = true,
}

Brute_UnstableRemix_AB = Brute_UnstableRemix:new{
	Damage = 3,
	Pierce = true,
}



Science_AcidShotRemix = TankDefault:new {
	Name = "Toxin Projector",
	Description = "Fire a projectile that applies toxin and pushes.",
	Range = RANGE_PROJECTILE,
	Class = "Science",
	Icon = "weapons/mission_tankacid.png",
	Rarity = 1,
	Explosion = "",
	ProjectileArt = "effects/shot_tankacid",
	Damage = 0,
	Push = 1,
	PowerCost = 0,
	Upgrades = 1,
	UpgradeCost = {2},
	UpgradeList = { "Trigger Toxin" },
	LaunchSound = "/weapons/acid_shot",
	ImpactSound = "/impact/generic/acid_canister",
	TipImage = StandardTips.Ranged,
	ZoneTargeting = ZONE_DIR,
}

function Science_AcidShotRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)

	local target = GetProjectileEnd(p1,p2,PATH_PROJECTILE)  
	local victim = Board:GetPawn(target)
	local damage = SpaceDamage(target, self.Damage, direction)
	damage.iToxin = 1
	--show health bar preview by adding damage_death damage and then another anodine spacedamage on top
	damage.sAnimation = "ExploAcid1"
	if self.TriggerToxin and victim and victim:GetHealth() * 2 <= victim:GetMaxHealth() then
		ret:AddDamage(SpaceDamage(target, DAMAGE_DEATH))	--for preview
		damage.sImageMark = "libs/status/toxin_icon_trigger.png"
		damage.sScript = string.format("Status.TriggerToxin(%s)", Board:GetPawn(target):GetId())
	end
	ret:AddProjectile(damage, self.ProjectileArt, PROJ_DELAY)
	
	return ret
end

Science_AcidShotRemix_A = Science_AcidShotRemix:new{
	UpgradeDescription = "Applying toxin to a target that would die from toxin triggers Toxin instantly.",
	TriggerToxin = true,
}

Meta_Passive_SuperToxin = PassiveSkill:new {
	Name = "Nanotoxins",
	Description = "When mechs receive Toxin, they heal instead. When mechs die, they spread Toxin to adjacent units.",
	Passive = "Meta_Passive_SuperToxin",
	Icon = "weapons/passive_supertoxin.png",
	PowerCost = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,2),
		Target = Point(2,2),
	}
}

function Meta_Passive_SuperToxin:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	ret:AddDelay(1)
	ret:AddDamage(SpaceDamage(p1, DAMAGE_DEATH))
	local tox = SpaceDamage(p2)
	tox.iToxin = 1
	ret:AddDelay(1)
	ret:AddDamage(tox)
	ret:AddDelay(1)
	return ret
end

local function onModsLoaded()
	modapiext:addPawnKilledHook(function(mission, pawn)
		if not (mission and pawn and pawn:IsMech()) then return end
		if not IsPassiveSkill("Meta_Passive_SuperToxin") then return end
		local tile = pawn:GetSpace()
		if not tile then return end
		Status.TriggerToxin(tile)
	end)
end
modApi.events.onModsLoaded:subscribe(onModsLoaded)

local function onPawnAnimationAdded(pawnId, animId, suffix)		--status lib hook, kind of
	local pawn = Board:GetPawn(pawnId)
    if animId == "StatusToxin" and pawn and pawn:IsMech() and IsPassiveSkill("Meta_Passive_SuperToxin") then 
		Board:DamageSpace(SpaceDamage(pawn:GetSpace(), -1))
		if pawn:IsDead() then pawn:SetHealth(1) end
		Status.RemoveStatus(pawnId, "Toxin")
	end
end
CustomAnim.events.onPawnAnimationAdded:subscribe(onPawnAnimationAdded)

LeapMech.SkillList = {"Prime_LeapRemix"}
UnstableTank.SkillList = {"Brute_UnstableRemix"}
NanoMech.SkillList = {"Science_AcidShotRemix", "Meta_Passive_SuperToxin"}