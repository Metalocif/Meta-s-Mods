Brute_JetmechRemix = Skill:new{
	Class = "Brute",
	Icon = "weapons/brute_jetmech.png",	
	Rarity = 3,
	Name = "Aerial Missiles",
	Description = "Dash in a direction, then another, firing smoke missiles at the midway point.",
	Damage = 1,
	Range = 0,
	PathSize = 1,
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2, 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(3, 3),
		-- Second_Origin = Point(2,3),
		Second_Target = Point(1,0),
		Second_Click = Point(1,0),
	}
}

function Brute_JetmechRemix:GetTargetArea(p1)
	local ret = PointList()
	local pawn = Board:GetPawn(p1)
	if not pawn then return ret end
	for i = DIR_START, DIR_END do
		for j = 1, 7 do
			local curr = p1 + DIR_VECTORS[i] * j
			if not Board:IsBlocked(curr, pawn:GetPathProf()) then ret:push_back(curr) end
		end
	end
	return ret
end

function Brute_JetmechRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local pawn = Board:GetPawn(p1)
	if not pawn then return ret end
	local dir = GetDirection(p2-p1)
	for i = DIR_START, DIR_END do
		if i ~= (dir+2)%4 then
			for j = 1, 7 do
				local curr = p2 + DIR_VECTORS[i] * j
				if not Board:IsBlocked(curr, pawn:GetPathProf()) then ret:push_back(curr) end
			end
		end
	end
	ret:push_back(p2) 
	return ret
end

function Brute_JetmechRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local pawn = Board:GetPawn(p1)
	if not pawn then return ret end

	local dir = GetDirection(p2-p1)
	ret:AddCharge(Board:GetPath(p1, p2, PATH_FLYER), FULL_DELAY)

	local missileDir1 = (dir+1)%4
	local missileDir2 = (dir+3)%4
	local target1, target2 = GetProjectileEnd(p2, p2 + DIR_VECTORS[missileDir1]), GetProjectileEnd(p2, p2 + DIR_VECTORS[missileDir2])
	local damage1, damage2 = SpaceDamage(target1, self.Damage), SpaceDamage(target2, self.Damage)
	damage1.iSmoke = 1
	damage2.iSmoke = 1
	if target1 ~= p2 then ret:AddProjectile(p2, damage1, "effects/shot_smokerocket", NO_DELAY) end
	if target2 ~= p2 then ret:AddProjectile(p2, damage2, "effects/shot_smokerocket", NO_DELAY) end
	return ret
end

function Brute_JetmechRemix:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local pawn = Board:GetPawn(p1)
	if not pawn then return ret end

	if p2 == p3 then return self:GetSkillEffect(p1, p2) end
	local dir1 = GetDirection(p2-p1)
	local dir2 = GetDirection(p3-p2)
	local missileDir1
	local missileDir2	
	ret:AddCharge(Board:GetPath(p1, p2, PATH_FLYER), FULL_DELAY)

	if dir1 == dir2 then
		missileDir1 = (dir1+1)%4
		missileDir2 = (dir1+3)%4
	else
		missileDir1 = dir1
		missileDir2 = (dir2+2)%4
	end
	local target1, target2 = GetProjectileEnd(p2, p2 + DIR_VECTORS[missileDir1]), GetProjectileEnd(p2, p2 + DIR_VECTORS[missileDir2])
	local damage1, damage2 = SpaceDamage(target1, self.Damage), SpaceDamage(target2, self.Damage)
	damage1.iSmoke = 1
	damage2.iSmoke = 1
	if target1 ~= p2 then ret:AddProjectile(p2, damage1, "effects/shot_smokerocket", NO_DELAY) end
	if target2 ~= p2 then ret:AddProjectile(p2, damage2, "effects/shot_smokerocket", NO_DELAY) end
	ret:AddCharge(Board:GetPath(p2, p3, PATH_FLYER), FULL_DELAY)
	return ret
end

Brute_JetmechRemix_A = Brute_JetmechRemix:new{ Damage = 2, UpgradeDescription = "Deals 1 more damage.",}
Brute_JetmechRemix_B = Brute_JetmechRemix:new{ Damage = 2, UpgradeDescription = "Deals 1 more damage.",}
Brute_JetmechRemix_AB = Brute_JetmechRemix:new{ Damage = 3,}

Science_RepulseRemix = Skill:new{
	Class = "Science",
	Range = 3,
	Icon = "weapons/science_repulse.png",	
	Rarity = 3,
	Name = "Pressure Pulse",
	Description = "Apply Repulsive to all units in an area, pushing smoke away from the central point.",
	Damage = 0,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Range", "+1 Range" },
	UpgradeCost = { 1, 1 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Smoke1 = Point(2,1),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(3, 3),
		Enemy3 = Point(2, 0),
	}
}

Location["combat/icons/icon_smoke.png"] = Point(1,10)

function Science_RepulseRemix:GetTargetArea(p1)
	local ret = PointList()
	local targets = extract_table(general_DiamondTarget(p1, self.Range))
	for i = 1, #targets do
		ret:push_back(targets[i])
	end
	return ret
end

function Science_RepulseRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local centerDamage = SpaceDamage(p2, DAMAGE_ZERO)
	if Board:GetPawn(p2) then centerDamage.iRepulsive = 0 end
	ret:AddDamage(centerDamage)
	
	for dir = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[dir]
		local damage = SpaceDamage(curr, DAMAGE_ZERO)
		if Board:GetPawn(curr) then
			damage.iRepulsive = 0
			local moveSmokeTo = curr + DIR_VECTORS[dir]
			if Board:IsSmoke(curr) and Board:IsValid(moveSmokeTo) then
				damage.iSmoke = EFFECT_REMOVE
				local smokeDamage = SpaceDamage(moveSmokeTo)
				smokeDamage.sImageMark = "combat/icons/icon_smoke.png"
				smokeDamage.bHidePath = true
				smokeDamage.sScript = string.format("Board:SetSmoke(%s, true, true)", moveSmokeTo:GetString())
				--fake it with icon and script so that we add it without an animation
				ret:AddProjectile(curr, smokeDamage, "effects/movingsmoke", NO_DELAY)
			end
		end
		ret:AddDamage(damage)
	end
	ret:AddAnimation(p2, "PulseBlast", ANIM_DELAY)
	return ret
end

Science_RepulseRemix_A = Science_RepulseRemix:new{Range = 4, UpgradeDescription = "Can target one further tile away.",}
Science_RepulseRemix_B = Science_RepulseRemix:new{Range = 4, UpgradeDescription = "Can target one further tile away.",}
Science_RepulseRemix_AB = Science_RepulseRemix:new{Range = 5,}

Ranged_RocketRemix = Skill:new{
	Class = "Ranged",
	Damage = 1,     
	Range = 3,
	Icon = "weapons/ranged_rocket.png",	
	Rarity = 3,
	Name = "Smokescreen Artillery",
	Description = "Fire a rocket that smokes its target. If the target is already smoked, remove it to smoke adjacent tiles instead.",
	Damage = 1,
	PathSize = 8,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2, 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy1 = Point(2, 1),
	}
}

function Ranged_RocketRemix.ClearTargetSmoke(point)
	Board:SetSmoke(point, false)
end

function Ranged_RocketRemix:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(point + DIR_VECTORS[i] * j)
		end
	end
	return ret
end

function Ranged_RocketRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local wasSmoked = Board:IsSmoke(p2)
	local damage = SpaceDamage(p2, self.Damage)
	damage.iSmoke = 1
	if wasSmoked then damage.iSmoke = EFFECT_REMOVE end
	ret:AddArtillery(p1, damage, "effects/shotup_smokeblast_missile.png", PROJ_DELAY)
	if wasSmoked then
		for dir = DIR_START, DIR_END do
			local smoke = SpaceDamage(p2 + DIR_VECTORS[dir])
			smoke.iSmoke = 1
			ret:AddDamage(smoke)
		end
	end
	return ret
end

Ranged_RocketRemix_A = Ranged_RocketRemix:new{Damage = 2, UpgradeDescription = "Deals 1 more damage."}
Ranged_RocketRemix_B = Ranged_RocketRemix:new{Damage = 2, UpgradeDescription = "Deals 1 more damage."}
Ranged_RocketRemix_AB = Ranged_RocketRemix:new{Damage = 3,}

Meta_Passive_ThickSmoke = PassiveSkill:new {
	Name = "Thick Smoke",
	Description = "Smoke blinds enemies, preventing them from targeting anything more than 2 tiles away.",
	Passive = "Meta_Passive_ThickSmoke",
	Icon = "weapons/passive_blindsmoke.png",
	PowerCost = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,2),
		Target = Point(2,0),
		Smoke1 = Point(2,0),
	}
}

function Meta_Passive_ThickSmoke:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	ret:AddDelay(1)
	ret:AddMove(Board:GetPath(Point(2,0), p2, PATH_GROUND), FULL_DELAY)
	ret.effect:back().bHide = true
	
	local damage = SpaceDamage(p2)
	damage.iBlind = EFFECT_CREATE
    damage.bHide = true
	ret:AddDamage(damage)
	ret:AddDelay(1)
	return ret
end

local updateHook = function(mission)
	if Board:IsBusy() or (not IsPassiveSkill("Meta_Passive_ThickSmoke")) then
		return
	end
    local foes = extract_table(Board:GetPawns(TEAM_ENEMY))
	for i, id in ipairs(foes) do
        if Board:IsSmoke(Board:GetPawnSpace(id)) and not Board:GetPawn(id):IsAcid() and not Board:GetPawn(id):IsShield() then
            Status.ApplyBlind(id, 1)
        end
    end
end

local function onModsLoaded()
	modApi:addMissionUpdateHook(updateHook)
end
	
modApi.events.onModsLoaded:subscribe(onModsLoaded)

JetMech.SkillList = {"Brute_JetmechRemix"}
RocketMech.SkillList = {"Ranged_RocketRemix", "Meta_Passive_ThickSmoke"}
PulseMech.SkillList = {"Science_RepulseRemix"}