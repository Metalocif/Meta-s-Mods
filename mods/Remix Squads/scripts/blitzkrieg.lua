local mod = modApi:getCurrentMod()
local path = mod_loader.mods[modApi.currentMod].resourcePath

ANIMS.floatingrock1 = 	ANIMS.rock1:new{ }
ANIMS.floatingrock1a = 	ANIMS.BaseUnit:new{ Image = "units/player/floatingrock.png", PosX = -18, PosY = -6, NumFrames=4, Frames={0,1,2,3,2,1,0}, Height=1 }
ANIMS.floatingrock1d = 	ANIMS.rock1d:new{ }

Prime_LightningRemix=Skill:new{
	Class = "Prime",
	Icon = "weapons/prime_lightning.png",	
	Rarity = 3,
	Name = "Lightning Whips",
	Description = "Strike two nearby tiles with lightning. Shocks the target and adjacent tiles.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	MinDamage = 0,
	OuterDamage = DAMAGE_ZERO,
	Range = 0,
	PathSize = 1,
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = { "Chain", "+1 Damage" },
	UpgradeCost = { 1, 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 3),
		Second_Origin = Point(2,3),
		Second_Target = Point(1,2),
		Second_Click = Point(2,3),
	}
}
Prime_LightningRemix_A=Prime_LightningRemix:new{ UpgradeDescription = "Chains through and damages shocked units.", Chain = true }
Prime_LightningRemix_B=Prime_LightningRemix:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 3 }
Prime_LightningRemix_AB=Prime_LightningRemix:new{ Chain = true, Damage = 3 }

function Prime_LightningRemix:GetTargetArea(point)
	local ret = PointList()
	local targets = extract_table(general_DiamondTarget(point, 3)) 
	for i = 1, #targets do
		local curr = targets[i]
		ret:push_back(curr)
	end
	return ret
end

function Prime_LightningRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local targets = extract_table(general_DiamondTarget(p1, 3)) 
	for i = 1, #targets do
		local curr = targets[i]
		if curr:Manhattan(p2) > 1 then ret:push_back(curr) end
	end
	return ret
end

function Prime_LightningRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	
	local hash = function(point) return point.x + point.y*10 end
	local explored = {[hash(p1)] = true}
	local todo = {p2, p2+Point(0,1), p2+Point(1,0), p2+Point(-1,0), p2+Point(0,-1)}
	local origin = { [hash(p2)] = false,[hash(p2+Point(0,1))] = p2,[hash(p2+Point(1,0))] = p2,[hash(p2+Point(-1,0))] = p2,[hash(p2+Point(0,-1))] = p2, }
	
	ret:AddAnimation(p2, "LightningBolt0")
	while #todo ~= 0 do
		local current = pop_back(todo)
		
		if not explored[hash(current)] then
			explored[hash(current)] = true
			local victim = Board:GetPawn(current)
			if victim then
				local damage = SpaceDamage(current, self.OuterDamage)
				if current == p2 or (self.Chain and Status.GetStatus(victim:GetId(), "Shocked")) then damage.iDamage = self.Damage end
				if origin[hash(current)] then
					damage.sAnimation = "Lightning_Attack_"..GetDirection(current - origin[hash(current)])
				end
				damage.iShocked = 1
				ret:AddDamage(damage)
				ret:AddAnimation(current,"Lightning_Hit")
				
				if self.Chain then
					for i = DIR_START, DIR_END do
						local neighbor = current + DIR_VECTORS[i]
						if Board:GetPawn(neighbor) and Status.GetStatus(Board:GetPawn(neighbor):GetId(), "Shocked") and not explored[hash(neighbor)] then
							todo[#todo + 1] = neighbor
							origin[hash(neighbor)] = current
						end
					end
				end
			end		
		end
	end
	return ret
end

function Prime_LightningRemix:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	
	local hash = function(point) return point.x + point.y*10 end
	local explored = {[hash(p1)] = true}
	local todo = {p2, p2+Point(0,1), p2+Point(1,0), p2+Point(-1,0), p2+Point(0,-1), p3, p3+Point(0,1), p3+Point(1,0), p3+Point(-1,0), p3+Point(0,-1)}
	local origin = { [hash(p2)] = false,[hash(p2+Point(0,1))] = p2,[hash(p2+Point(1,0))] = p2,[hash(p2+Point(-1,0))] = p2,[hash(p2+Point(0,-1))] = p2,
					 [hash(p3)] = false,[hash(p3+Point(0,1))] = p3,[hash(p3+Point(1,0))] = p3,[hash(p3+Point(-1,0))] = p3,[hash(p3+Point(0,-1))] = p3,	}
	
	ret:AddAnimation(p2, "LightningBolt0")
	ret:AddAnimation(p3, "LightningBolt0")
	while #todo ~= 0 do
		local current = pop_back(todo)
		
		if not explored[hash(current)] then
			explored[hash(current)] = true
			local victim = Board:GetPawn(current)
			if victim then
				local damage = SpaceDamage(current, self.OuterDamage)
				if current == p2 or current == p3 or (self.Chain and Status.GetStatus(victim:GetId(), "Shocked")) then damage.iDamage = self.Damage end
				if origin[hash(current)] then
					damage.sAnimation = "Lightning_Attack_"..GetDirection(current - origin[hash(current)])
				end
				damage.iShocked = 1
				ret:AddDamage(damage)
				ret:AddAnimation(current,"Lightning_Hit")
				
				if self.Chain then
					for i = DIR_START, DIR_END do
						local neighbor = current + DIR_VECTORS[i]
						if Board:GetPawn(neighbor) and Status.GetStatus(Board:GetPawn(neighbor):GetId(), "Shocked") and not explored[hash(neighbor)] then
							todo[#todo + 1] = neighbor
							origin[hash(neighbor)] = current
						end
					end
				end
			end		
		end
	end
	return ret
end



Ranged_RockthrowRemix = Skill:new{
	Name = "Magnetite Catapult",
	Description = "Launch a rock at a tile, pushing tiles to the left and right. When these rocks are shocked, they become controllable.",
	Icon = "weapons/ranged_rockthrow.png",
	Rarity = 3,
	Sound = "",
	ArtilleryStart = 2,
	ArtillerySize = 8,
	PowerCost = 0, --AE Change
	Push = 1,
	Damage = 2,
	Class = "Ranged",
	Upgrades = 2,
	UpgradeCost = {2,2}, --AE Change 2 2
	UpgradeList = { "+1 Rock", "+1 Damage" },
	LaunchSound = "/weapons/boulder_throw",
	ImpactSound = "/impact/dynamic/rock",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Target = Point(2,2)
	}
}

function Ranged_RockthrowRemix:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 7 do
			ret:push_back(point + DIR_VECTORS[i] * j)
		end
	end
	return ret
end

function Ranged_RockthrowRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	
	local user = Board:GetPawn(p1)
	if not user then return ret end
	
	for i = 0, (self.SecondRock and 1 or 0) do
		if not Board:IsValid(p2 + DIR_VECTORS[dir] * i) then break end
		local damage = SpaceDamage(p2 + DIR_VECTORS[dir] * i, self.Damage)
		if Board:IsValid(damage.loc) and (Board:IsDeadly(damage, user) or not Board:IsBlocked(damage.loc, PATH_PROJECTILE)) then
			damage.sPawn = "RockThrown_Magnetite"
			damage.sAnimation = ""
		else 
			damage.sAnimation = "rock1d" 
		end
		ret:AddArtillery(damage,"effects/shotdown_rock.png")
		ret:AddBounce(damage.loc, self.Damage)
		ret:AddBoardShake(0.15)
		
		local damagepush = SpaceDamage(damage.loc + DIR_VECTORS[(dir+1)%4], 0, (dir+1)%4)
		damagepush.sAnimation = "airpush_"..((dir+1)%4)
		ret:AddDamage(damagepush) 
		damagepush = SpaceDamage(damage.loc + DIR_VECTORS[(dir-1)%4], 0, (dir-1)%4)
		damagepush.sAnimation = "airpush_"..((dir-1)%4)
		ret:AddDamage(damagepush)
	end
	return ret
end

Ranged_RockthrowRemix_A = Ranged_RockthrowRemix:new{
	SecondRock = true,
	UpgradeDescription = "Fires a rock at the next tile as well.",
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Building2 = Point(3,2),
		Enemy3 = Point(2,1),
		Target = Point(2,2)
	}	
}

Ranged_RockthrowRemix_B = Ranged_RockthrowRemix:new{
	UpgradeDescription = "Deals 1 more damage.",
	Damage = 3,
}
			
Ranged_RockthrowRemix_AB = Ranged_RockthrowRemix:new{
	SecondRock = true,
	Damage = 3,
}


RockThrown_Magnetite = {
	Name = "Rock",
	Health = 1,
	Neutral = true,
	MoveSpeed = 0,
	Image = "rockthrown",
	SoundLocation = "/support/rock/",
	IsPortrait = false,
	DefaultTeam = TEAM_NONE,
	ImpactMaterial = IMPACT_ROCK,
}
AddPawn("RockThrown_Magnetite")
RockThrown_MagnetiteActive = {
	Name = "Rock",
	Health = 1,
	MoveSpeed = 1,
	Image = "floatingrock1",
	SkillList = { "Magnetite_Push"},
	SoundLocation = "/support/rock/",
	Portrait = "player/floatingrock1",
	DefaultTeam = TEAM_PLAYER,
	ImpactMaterial = IMPACT_ROCK,
	SleepImmune = true,
}
AddPawn("RockThrown_MagnetiteActive")

Magnetite_Push = Skill:new{  
	Name = "Slam",
	Description = "Pushes an adjacent target.",
	Class = "",
	Icon = "weapons/prime_rockwall.png",
	Rarity = 1,
	PathSize = 1,
	Damage = 0,
	PowerCost = 0, --AE Change
	Limited = 0,
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,2),
		Target = Point(2,2)
	}
}

function Magnetite_Push:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	ret:AddMelee(p1, SpaceDamage(p2, 0, GetDirection(p2-p1)))
	return ret
end	

local function onPawnAnimationAdded(pawnId, animId, suffix)
	local pawn = Board:GetPawn(pawnId)
    if pawn and pawn:GetType() == "RockThrown_Magnetite" and animId == "StatusShocked" then 
		local wasFire, wasAcid, wasFrozen = pawn:IsFire(), pawn:IsAcid(), pawn:IsFrozen()
		local p = pawn:GetSpace()
		Board:RemovePawn(p)
		Board:AddPawn("RockThrown_MagnetiteActive", p)
		if wasFire then Board:GetPawn(p):SetFire(true) end
		if wasAcid then Board:GetPawn(p):SetAcid(true) end
		if wasFrozen then Board:GetPawn(p):SetFrozen(true) end
		Status.ApplyShocked(Board:GetPawn(p):GetId(), false)
	end
end

CustomAnim.events.onPawnAnimationAdded:subscribe(onPawnAnimationAdded)

-- Make shield ally baseline
-- Make free action upgrade
-- Check status lib shock correctly flips

Brute_GrappleRemix = Skill:new{
	Class = "Brute",
	Icon = "weapons/brute_grapple.png",
	Name = "Power Line Hook",
	Description = "Use a grapple to pull Mech towards immovable objects, or units to the Mech. If used on an ally unit or building while the user is shocked, expends shock to give the target a shield.",
	Sound = "",
	Explosion = "",
	PowerCost = 0,
	Damage = 0,
	Shield = 1,
	LaunchSound = "/weapons/grapple",
	ImpactSound = "/impact/generic/grapple",
	Upgrades = 1,
	UpgradeList = { "Recharge" },
	UpgradeCost = { 2 },
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,0),
		Target = Point(2,0)
	}
}
					
function Brute_GrappleRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		local this_path = {}
		
		local target = point + DIR_VECTORS[dir]

		while not Board:IsBlocked(target, PATH_PROJECTILE) do
			this_path[#this_path+1] = target
			target = target + DIR_VECTORS[dir]
		end
		
		if Board:IsValid(target) and target:Manhattan(point) > 1 then
			this_path[#this_path+1] = target
			for i,v in ipairs(this_path) do 
				ret:push_back(v)
			end
		end
	end
	
	return ret
end

function Brute_GrappleRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local user = Board:GetPawn(p1)
	if not user then return ret end
	local direction = GetDirection(p2 - p1)

	local target = p1 + DIR_VECTORS[direction]
	
	while not Board:IsBlocked(target, PATH_PROJECTILE) do
		target = target + DIR_VECTORS[direction]
	end
	
	if not Board:IsValid(target) then return ret end
	local victim = Board:GetPawn(target)
	
	local damage = SpaceDamage(target)
	damage.bHidePath = true
	ret:AddProjectile(damage,"effects/shot_grapple")
	local victimWasShocked = victim and Status.GetStatus(victim:GetId(), "Shocked")
	local userWasShocked = Status.GetStatus(user:GetId(), "Shocked")
	if victim and not victim:IsGuarding() then	-- If it's a pawn
		ret:AddCharge(Board:GetSimplePath(target, p1 + DIR_VECTORS[direction]), FULL_DELAY)
		if Board:IsPawnTeam(target, TEAM_PLAYER) and userWasShocked then
			local shielddamage = SpaceDamage(p1 + DIR_VECTORS[direction],0)
			shielddamage.iShield = self.Shield
			ret:AddDamage(shielddamage)
			local removeShockDamage = SpaceDamage(p1, DAMAGE_ZERO)
			removeShockDamage.iShocked = STATUS_REMOVE
			ret:AddDamage(removeShockDamage)
		end
	elseif Board:IsBlocked(target, Pawn:GetPathProf()) then     --If it's an obstruction
		ret:AddCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[direction]), FULL_DELAY)	
		
		if userWasShocked and (Board:IsBuilding(target) or (victim and Board:IsPawnTeam(target,TEAM_PLAYER))) then
			local shielddamage = SpaceDamage(target)
			shielddamage.iShield = self.Shield
			ret:AddDamage(shielddamage)
			local removeShockDamage = SpaceDamage(target - DIR_VECTORS[direction], DAMAGE_ZERO)
			removeShockDamage.iShocked = STATUS_REMOVE
			ret:AddDamage(removeShockDamage)
		end
		
	end
	if victimWasShocked and self.FreeAction and not Board:IsTipImage() then 
		ret:AddScript(string.format([[
		modApi:runLater(function() 
			Board:GetPawn(%s):SetActive(true) 
			Game:TriggerSound("/ui/map/flyin_rewards");
			Board:Ping(Board:GetPawn(%s):GetSpace(), GL_Color(255, 255, 255));
			Status.RemoveStatus(%s, %q)
		end)]], user:GetId(), user:GetId(), victim:GetId(), "Shocked"))
	end
	return ret
end
Brute_GrappleRemix_A=Brute_GrappleRemix:new{ UpgradeDescription = "When used on a shocked unit, removes shocked and lets the user act again.", FreeAction = true }

ElectricMech.SkillList = {"Prime_LightningRemix"}
RockartMech.SkillList = {"Ranged_RockthrowRemix"}
WallMech.SkillList = {"Brute_GrappleRemix"}