local mod = modApi:getCurrentMod()
local path = mod_loader.mods[modApi.currentMod].resourcePath
local scriptPath = mod.scriptPath
local taunt = require(scriptPath.."taunt/taunt")

local function JudokaCanTwoClickMove(p1, p2)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		if Board:GetPawn(curr) and Board:GetPawn(curr):GetWeaponCount() > 0 and not Board:GetPawn(curr):IsMech() then return true end
	end
	return false
end

local function JudokaGetSecondTargetArea(p1, p2)
	local ret = PointList()
	if not Board then return ret end
	ret:push_back(p2)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		if Board:GetPawn(curr) and Board:GetPawn(curr):GetWeaponCount() > 0 and not Board:GetPawn(curr):IsMech() then ret:push_back(curr) end
	end
	return ret
end

local function JudokaMoveFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
	local mover = Board:GetPawn(p1)
	if p2 == p3 then
		ret:AddMove(Board:GetPath(p1, p2, mover:GetPathProf()), FULL_DELAY)
	else
		ret:AddMove(Board:GetPath(p1, p2, mover:GetPathProf()), FULL_DELAY)
		taunt.addTauntEffectSpace(ret, p3, p2, 0)
		ret:AddScript("Board:GetPawn("..mover:GetId().."):ClearUndoMove()")
	end
	return ret
end


Prime_ShiftRemix=Skill:new{
	Class = "Prime",
	Icon = "weapons/prime_shift.png",	
	Rarity = 3,
	Name = "Virtue Fist",
	Description = "Pushes an adjacent unit. If it is targeting the user, deals damage equal to its damage. Self-target to push all adjacent tiles.\nPassive: after moving, can taunt an adjacent enemy.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	Range = 0,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "Throw", "+2 Damage" },
	UpgradeCost = { 1, 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 3),
	},
	
	GetCanTwoClickMove = JudokaCanTwoClickMove,
	GetTwoClickMoveSecondTargetArea = JudokaGetSecondTargetArea,
	GetTwoClickMoveFinalEffect = JudokaMoveFinalEffect,
}
Prime_ShiftRemix_A=Prime_ShiftRemix:new{ UpgradeDescription = "Can also throw diagonally.", Throw = true }
Prime_ShiftRemix_B=Prime_ShiftRemix:new{ UpgradeDescription = "Deals 2 more damage.", Damage = 3 }
Prime_ShiftRemix_AB=Prime_ShiftRemix:new{ Throw = true, Damage = 3 }

function Prime_ShiftRemix:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	for i = DIR_START, DIR_END do
		ret:push_back(point+DIR_VECTORS[i])
		ret:push_back(point+DIR_VECTORS[i]*2)
		if self.Throw then
			if not Board:IsBlocked(point+DIR_VECTORS[i]*2+DIR_VECTORS[(i+1)%4], PATH_GROUND) then ret:push_back(point+DIR_VECTORS[i]*2+DIR_VECTORS[(i+1)%4]) end
			if not Board:IsBlocked(point+DIR_VECTORS[i]*2+DIR_VECTORS[(i+1)%4], PATH_GROUND) then ret:push_back(point+DIR_VECTORS[i]*2+DIR_VECTORS[(i-1)%4]) end
		end
	end
	return ret
end

function Prime_ShiftRemix:GetSkillEffect(p1, p2)
	--for each enemy, look at their queued skill, generate a skill effect targeting the same tile, loop on it, if it targets the Reflect tile, reflect
	local ret = SkillEffect()
	local pawn = Board:GetPawn(p2)
	local dist = p1:Manhattan(p2)
	if dist == 0 then
		for dir = DIR_START, DIR_END do
			ret:AddDamage(SpaceDamage(p1 + DIR_VECTORS[dir], 0, dir))
		end
	elseif dist == 1 then
		if pawn and pawn:GetQueuedTarget() ~= Point(-1, -1) and _G[pawn:GetQueuedWeapon()] then
			local fx = _G[pawn:GetQueuedWeapon()]:GetSkillEffect(pawn:GetSpace(), pawn:GetQueuedTarget())
			local incomingDamage = 0
			for _, spaceDamage in ipairs(extract_table(fx.q_effect)) do
				if spaceDamage.loc == p1 then incomingDamage = spaceDamage.iDamage + (pawn:IsBoosted() and 1 or 0) end
			end
			if incomingDamage > 0 then 
				local reflectDamage = incomingDamage + self.Damage - 1
				ret:AddMelee(p1, SpaceDamage(p2, reflectDamage, GetDirection(p2-p1)))
			else
				ret:AddMelee(p1, SpaceDamage(p2, self.Damage, GetDirection(p2-p1)))
			end
		else
			ret:AddMelee(p1, SpaceDamage(p2, self.Damage, GetDirection(p2-p1)))
		end
	elseif dist == 2 then
		ret:AddMelee(p1, SpaceDamage(p1 + DIR_VECTORS[GetDirection(p2-p1)], self.Damage, GetDirection(p2-p1)))
	elseif dist == 3 then
		local dir 
		if (p2.x - p1.x) == 2 then dir = DIR_RIGHT end
		if (p2.y - p1.y) == 2 then dir = DIR_DOWN end
		if (p2.x - p1.x) == -2 then dir = DIR_LEFT end
		if (p2.y - p1.y) == -2 then dir = DIR_UP end
		local move = PointList()
		move:push_back(p1+DIR_VECTORS[dir])
		move:push_back(p2)
		ret:AddMelee(p1, SpaceDamage(p1+DIR_VECTORS[dir]))
		ret:AddLeap(move, FULL_DELAY)
		ret:AddBounce(p2, 2)
		ret:AddDamage(SpaceDamage(p2, self.Damage))
	end
	return ret
end


Ranged_DefensestrikeRemix = Skill:new{
	Name = "Twin Artillery",
	Description = "Fire two missiles that push and damage targets. Cannot be aimed at adjacent locations.",
	Icon = "weapons/ranged_defensestrike.png",
	Rarity = 3,
	Sound = "/general/combat/explode_small",
	UpShot = "effects/shotup_dstrike_missile.png",
	ArtilleryStart = 2,
	ArtillerySize = 8,
	BuildingDamage = true,
	PowerCost = 0, --AE Change
	Push = 1,
	DamageOuter = 1,
	Damage = 1,---USED FOR TOOLTIPS
	DamageCenter = 0,
	Class = "Ranged",
	BounceAmount = 0,
	BounceOuterAmount = 2, 
	ExplosionCenter = "ExploRepulse2",
	ExplosionOuter = 1,
	OuterAnimation = "explopush1_",
	Upgrades = 2,
	UpgradeCost = {1,3}, --AE Change 2 2
	UpgradeList = { "Flip", "+1 Damage"   },
	LaunchSound = "/weapons/defense_strike",
	ImpactSound = "/impact/generic/explosion",
	
	TwoClick = true,
	
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Target = Point(2,1),
		SecondTarget = Point(3, 2)
	}
}

function Ranged_DefensestrikeRemix:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 7 do
			ret:push_back(point + DIR_VECTORS[i] * j)
			ret:push_back(point + DIR_VECTORS[i] * j + DIR_VECTORS[(i+1)%4])
			ret:push_back(point + DIR_VECTORS[i] * j + DIR_VECTORS[(i-1)%4])
		end
	end
	return ret
end

function Ranged_DefensestrikeRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 7 do
			if p2:Manhattan(p1 + DIR_VECTORS[i] * j) > 1 then ret:push_back(p1 + DIR_VECTORS[i] * j) end
			if p2:Manhattan(p1 + DIR_VECTORS[i] * j + DIR_VECTORS[(i+1)%4]) > 1 then ret:push_back(p1 + DIR_VECTORS[i] * j + DIR_VECTORS[(i+1)%4]) end
			if p2:Manhattan(p1 + DIR_VECTORS[i] * j + DIR_VECTORS[(i-1)%4]) > 1 then ret:push_back(p1 + DIR_VECTORS[i] * j + DIR_VECTORS[(i-1)%4]) end
		end
	end
	return ret
end

function Ranged_DefensestrikeRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir
	for i = DIR_START, DIR_END do
		for j = 2, 7 do
			local curr = p1 + DIR_VECTORS[i] * j
			if curr:Manhattan(p2) <= 1 then dir = i end
		end
	end
	local damage = SpaceDamage(p2, self.Damage, dir)
	if self.Flip then damage.iPush = DIR_FLIP else damage.sAnimation = self.OuterAnimation..dir end
	ret:AddArtillery(damage, self.UpShot)
	return ret
end

function Ranged_DefensestrikeRemix:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local dir, dir2
	for i = DIR_START, DIR_END do
		for j = 2, 7 do
			local curr = p1 + DIR_VECTORS[i] * j
			if curr:Manhattan(p2) <= 1 then dir = i end
			if curr:Manhattan(p3) <= 1 then dir2 = i end
		end
	end
	local damage = SpaceDamage(p2, self.Damage, dir)
	if self.Flip then damage.iPush = DIR_FLIP else damage.sAnimation = self.OuterAnimation..dir end
	ret:AddArtillery(damage, self.UpShot)
	local damage2 = SpaceDamage(p3, self.Damage, dir2)
	damage2.sAnimation = self.OuterAnimation..dir2
	ret:AddArtillery(damage2, self.UpShot)
	return ret
end

Ranged_DefensestrikeRemix_A = Ranged_DefensestrikeRemix:new{
	Flip = true,
	UpgradeDescription = "The first shot flips instead of pushing.",
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Building2 = Point(3,2),
		Enemy3 = Point(2,1),
		Target = Point(2,2)
	}	
}

Ranged_DefensestrikeRemix_B = Ranged_DefensestrikeRemix:new{
	UpgradeDescription = "Deals 1 more damage.",
	DamageOuter = 2,
	Damage = 2,---USED FOR TOOLTIPS
	BounceOuterAmount = 3,
	OuterAnimation = "explopush2_",
}
			
Ranged_DefensestrikeRemix_AB = Ranged_DefensestrikeRemix:new{
	Flip = true,
	DamageOuter = 3,
	Damage = 3,---USED FOR TOOLTIPS
	BounceOuterAmount = 3,
	OuterAnimation = "explopush2_"
}



Science_GravwellRemix = LineArtillery:new{
	Class = "Science",
	Icon = "weapons/science_gravwell.png",
	Name = "Grav Crush",
	Description = "Kills targets over ice, water, lava, and cracked tiles. Otherwise, reduces the damage of enemy targets by 2.",
	Sound = "",
	Explosion = "",
	PowerCost = 0,
	Damage = 0,
	ArtilleryStart = 2,
	ArtillerySize = 8,
	Weaken = 2,
	Crack = 0,
	LaunchSound = "/weapons/gravwell",
	Upgrades = 2,
	UpgradeList = { "Crack", "+1 Weaken" },
	UpgradeCost = { 1, 2 },
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,0),
		Target = Point(2,0)
	}
}
					
function Science_GravwellRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	
	ret:AddBounce(p1,-2)
	local damage = SpaceDamage(p2)
	
	if Board:GetTerrain(p2) == TERRAIN_HOLE or Board:GetTerrain(p2) == TERRAIN_WATER or Board:GetTerrain(p2) == TERRAIN_LAVA then
		damage.sImageMark = "combat/icons/icon_kill.png"
		if Board:GetPawn(p2) then damage.sScript = string.format("Board:GetPawn(%s):Kill(true)", p2:GetString()) end
	elseif Board:GetTerrain(p2) == TERRAIN_ICE or Board:IsCracked(p2) then
		damage.iTerrain = TERRAIN_HOLE
		if Board:GetPawn(p2) then damage.sScript = string.format("Board:GetPawn(%s):Kill(true)", p2:GetString()) end
	else
		damage.iWeak = self.Weaken
		damage.iCrack = self.Crack
	end
	ret:AddArtillery(damage,"effects/shot_pull_U.png")
	ret:AddBounce(p2,5)
	return ret
end

Science_GravwellRemix_A=Science_GravwellRemix:new{ UpgradeDescription = "Cracks target tile if possible.", Crack = 1 }
Science_GravwellRemix_B=Science_GravwellRemix:new{ UpgradeDescription = "Lowers damage by 3.", Weaken = 3 }
Science_GravwellRemix_AB=Science_GravwellRemix:new{ Crack = 1, Weaken = 3 }

JudoMech.SkillList = {"Prime_ShiftRemix"}
DStrikeMech.SkillList = {"Ranged_DefensestrikeRemix"}
GravMech.SkillList = {"Science_GravwellRemix", "Passive_FriendlyFire"}