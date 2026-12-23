local mod = modApi:getCurrentMod()
local path = mod_loader.mods[modApi.currentMod].resourcePath


local function RiftwalkerCanTwoClickMove(p1, p2)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		if Board:GetPawn(curr) and Board:GetPawn(curr):IsMech() and curr ~= p1 then return true end
	end
	return false
end

local function RiftwalkerGetSecondTargetArea(p1, p2)
	local ret = PointList()
	if not Board then return ret end
	local flag = false
	local mover = Board:GetPawn(p1)
	if not mover then return ret end
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		if Board:GetPawn(curr) and Board:GetPawn(curr):IsMech() and curr ~= p1 then flag = true end
	end
	if not flag then return ret end
	ret:push_back(p2)
	-- if Board:GetDistance(p1, p2, mover:GetPathProf()) <= mover:GetMoveSpeed() then ret:push_back(p2) end
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		if Board:GetPawn(curr) and curr ~= p1 then ret:push_back(curr) end
	end
	return ret
end

local function RiftwalkerMoveFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
	local mover = Board:GetPawn(p1)
	if p2 == p3 then
		return Move:GetSkillEffect(p1, p2)
	else
		local direction = GetDirection(p3 - p2)
		local moverWasTeleporter = mover:IsTeleporter()
		mover:SetTeleporter(true)
		ret = Move:GetSkillEffect(p1, p2)
		mover:SetTeleporter(moverWasTeleporter)
		local pushDamage = SpaceDamage(p3, 0, direction)
		pushDamage.sAnimation = "airpush_"..direction
		ret:AddDamage(pushDamage)
		if mover and Board:GetPawn(p3) and not Board:GetPawn(p3):IsGuarding() then
			ret:AddScript("Board:GetPawn("..mover:GetId().."):ClearUndoMove()")
		end
	end
	return ret
end

Prime_PunchmechRemix = Skill:new{  
	Name = "Rift Fist",
	Description = "Punch an adjacent tile, damaging and exchanging positions with it.\nPassive: when moving, can teleport next to another mech and push an adjacent tile.",
	Class = "Prime",
	Icon = "weapons/prime_punchmech.png",
	Rarity = 3,
	Explosion = "",
	LaunchSound = "/weapons/titan_fist",
	Range = 1,
	PathSize = 1,
	Damage = 2,
	PushBack = false,
	Flip = false,
	Dash = false,
	Shield = false,
	Projectile = false,
	Push = 1, 
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "Teleport",  "+2 Damage"  },
	UpgradeCost = { 1 , 3 },
	TipImage = StandardTips.Melee,
	
	TeleportToFriendly = true,
	GetCanTwoClickMove = RiftwalkerCanTwoClickMove,
	GetTwoClickMoveSecondTargetArea = RiftwalkerGetSecondTargetArea,
	GetTwoClickMoveFinalEffect = RiftwalkerMoveFinalEffect,
}

function Prime_PunchmechRemix:GetTargetArea(point)
	local ret = PointList()
	local user = Board:GetPawn(point)
	if not user then return ret end
	if self.TwoClick and not user:IsGrappled() then
		local targets = extract_table(general_DiamondTarget(point, user:GetMoveSpeed())) 
		for i = 1, #targets do
			local curr = targets[i]
			if not Board:IsBlocked(curr, user:GetPathProf()) then ret:push_back(curr) end
		end
	else
		for i = DIR_START, DIR_END do
			ret:push_back(point+DIR_VECTORS[i])
		end
	end
	return ret
end	

				
function Prime_PunchmechRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local user = Board:GetPawn(p1)
	if not user then return ret end
	local direction = GetDirection(p2 - p1)

	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "explopunch1_"..direction
		
    if self.TwoClick and p1:Manhattan(p2) > 1 and not user:IsGrappled() then
		ret:AddTeleport(p1,p2, FULL_DELAY)
	else
		ret:AddMelee(p1, damage)
		if Board:GetTerrain(p2) ~= TERRAIN_BUILDING and Board:GetTerrain(p2) ~= TERRAIN_MOUNTAIN then
			local delay = Board:IsPawnSpace(p2) and 0 or 0.5
			ret:AddTeleport(p1,p2, delay)
			
			if delay ~= 0.5 then
				ret:AddTeleport(p2,p1, FULL_DELAY)
			end
		end
	end
	return ret
end	

function Prime_PunchmechRemix:IsTwoClickException(p1, p2)
	return Board:GetPawn(p1) and Board:GetPawn(p1):IsGrappled()
end	

function Prime_PunchmechRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local user = Board:GetPawn(p1)
	if not user or user:IsGrappled() then return ret end
	for i = DIR_START, DIR_END do
		ret:push_back(p2+DIR_VECTORS[i])
	end
	return ret
end	

function Prime_PunchmechRemix:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local dir1 = GetDirection(p2 - p1)
	local dir2 = GetDirection(p3 - p2)

	local damage = SpaceDamage(p3, self.Damage)
	damage.sAnimation = "explopunch1_"..dir2
		
	ret:AddTeleport(p1,p2, FULL_DELAY)
	ret:AddMelee(p2, damage)
	if Board:GetTerrain(p3) ~= TERRAIN_BUILDING and Board:GetTerrain(p3) ~= TERRAIN_MOUNTAIN then
		local delay = Board:IsPawnSpace(p3) and 0 or 0.5
		ret:AddTeleport(p2,p3, delay)
		if delay ~= 0.5 then ret:AddTeleport(p3,p2, FULL_DELAY) end
	end
	return ret
end	

Prime_PunchmechRemix_A = Prime_PunchmechRemix:new{
	UpgradeDescription="Can teleport to a location within movement range before attacking.",
	PathSize = INT_MAX, 
	ZoneTargeting = ZONE_DIR,
	TwoClick = true,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Target = Point(2,2),
		Second_Click = Point(2,1),
		Water = Point(2,2),
	}
}

Prime_PunchmechRemix_B = Prime_PunchmechRemix:new{	UpgradeDescription="Increases damage by 2.",Damage = 4, }
Prime_PunchmechRemix_AB = Prime_PunchmechRemix:new{TwoClick = true,Damage = 4,TipImage = Prime_PunchmechRemix_A.TipImage}



Brute_TankmechRemix = Skill:new	{
	Name = "Libra Cannon",
	Description = "Fire a powerful projectile that damages its target and exchanges its position with the user.\nPassive: when moving, can teleport next to another mech and push an adjacent tile.",
	Class = "Brute",
	Icon = "weapons/brute_tankmech.png",
	Explo = "explopush1_",
	Sound = "/general/combat/explode_small",
	Damage = 1,
	PowerCost = 0, --AE Change
	Upgrades = 2,
	UpgradeCost = {2,3},
	UpgradeList = { "+1 Damage",  "+1 Damage"  },
	LaunchSound = "/weapons/modified_cannons",
	ImpactSound = "/impact/generic/explosion",
	TipImage = StandardTips.Ranged,
	ZoneTargeting = ZONE_DIR,
	
	TeleportToFriendly = true,
	GetCanTwoClickMove = RiftwalkerCanTwoClickMove,
	GetTwoClickMoveSecondTargetArea = RiftwalkerGetSecondTargetArea,
	GetTwoClickMoveFinalEffect = RiftwalkerMoveFinalEffect,
}

function Brute_TankmechRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local target = GetProjectileEnd(p1,p2,PATH_PROJECTILE)  
	local damage = SpaceDamage(target, self.Damage)
	damage.sAnimation = self.Explo..direction
	ret:AddProjectile(damage, "effects/shot_mechtank")
	if Board:GetTerrain(target) ~= TERRAIN_BUILDING and Board:GetTerrain(target) ~= TERRAIN_MOUNTAIN then
		local delay = Board:IsPawnSpace(target) and 0 or 0.5
		if (Board:IsPawnSpace(target) and not Board:GetPawn(target):IsGuarding()) or not Board:IsBlocked(target, PATH_PROJECTILE) then 
			ret:AddTeleport(p1,target, delay)
			ret:AddTeleport(target,p1, FULL_DELAY)
		end
	end
	return ret
end	

Brute_TankmechRemix_A = Brute_TankmechRemix:new{ UpgradeDescription="Increases damage by 1.", Damage = 2,}
Brute_TankmechRemix_B = Brute_TankmechRemix:new{UpgradeDescription="Increases damage by 1.",Damage = 2,}
Brute_TankmechRemix_AB = Brute_TankmechRemix:new{Damage = 3,Explo = "explopush2_",}


Ranged_ArtillerymechRemix = ArtilleryDefault:new{
	Name = "Apollo Artillery",
	Description = "Powerful artillery strike, damaging a single tile and exchanging the positions of adjacent tiles.\nPassive: when moving, can teleport next to another mech and push an adjacent tile.",
	Class = "Ranged",
	Icon = "weapons/ranged_artillery.png",
	Rarity = 3,
	UpShot = "effects/shotup_tribomb_missile.png",
	ArtilleryStart = 2,
	ArtillerySize = 8,
	BuildingDamage = true,
	Push = 1,
	DamageOuter = 0,
	DamageCenter = 1,
	PowerCost = 0, --AE Change
	Damage = 1,---USED FOR TOOLTIPS
	Explosion = "",
	ExplosionCenter = "ExploArt1",
	ExplosionOuter = "",
	Upgrades = 2,
	UpgradeCost = {1,3},
	UpgradeList = { "Buildings Immune", "+2 Damage"  },
	LaunchSound = "/weapons/artillery_volley",
	ImpactSound = "/impact/generic/explosion",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Enemy2 = Point(3,2),
		Enemy3 = Point(2,1),
		Target = Point(2,2),
		Mountain = Point(2,3)
	},
	
	TeleportToFriendly = true,
	GetCanTwoClickMove = RiftwalkerCanTwoClickMove,
	GetTwoClickMoveSecondTargetArea = RiftwalkerGetSecondTargetArea,
	GetTwoClickMoveFinalEffect = RiftwalkerMoveFinalEffect,
}

function Ranged_ArtillerymechRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.DamageCenter)
	damage.sAnimation = self.ExplosionCenter
	if Board:IsBuilding(p2) and not self.BuildingDamage then damage.iDamage = 0 end
	ret:AddArtillery(damage, self.UpShot)
	ret:AddBounce(p2, self.Damage)	
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local opposite = p2 - DIR_VECTORS[i]
		if Board:GetPawn(curr) and (not Board:GetPawn(curr):IsGuarding()) and not (Board:GetPawn(opposite) and Board:GetPawn(opposite):IsGuarding()) and 
		(Board:IsPawnSpace(opposite) or not Board:IsBlocked(opposite, PATH_PROJECTILE)) and
		Board:IsValid(opposite) then 
			ret:AddTeleport(curr,opposite, 0) 
		end
	end
	return ret
end
		
Ranged_ArtillerymechRemix_A = Ranged_ArtillerymechRemix:new{
	BuildingDamage = false,
	UpgradeDescription="Won't damage buildings.",
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Enemy2 = Point(3,2),
		Enemy3 = Point(2,1),
		Target = Point(2,2),
		Mountain = Point(2,3)
	}
}
	
Ranged_ArtillerymechRemix_B = Ranged_ArtillerymechRemix:new{
	DamageCenter = 3,
	Damage = 3,---USED FOR TOOLTIPS
	ExplosionCenter = "ExploArt2",
	UpgradeDescription="Increases damage by 2.",
}
			
Ranged_ArtillerymechRemix_AB = Ranged_ArtillerymechRemix:new{
	DamageCenter = 3,
	Damage = 3,---USED FOR TOOLTIPS
	ExplosionCenter = "ExploArt3",
	BuildingDamage = false,
}

PunchMech.SkillList = {"Prime_PunchmechRemix"}
TankMech.SkillList = {"Brute_TankmechRemix"}
ArtiMech.SkillList = {"Ranged_ArtillerymechRemix"}