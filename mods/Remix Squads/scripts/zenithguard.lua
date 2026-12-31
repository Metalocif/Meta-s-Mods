ANIMS.LaserBounce = Animation:new{ 	
	Image = "effects/laserbounce.png",
	PosX = -27, PosY = 2,
	NumFrames = 8,
	Time = 0.06,
	Loop = false,
}


Prime_LasermechRemix = LaserDefault:new{
	Name="Refracting Beam",
	Description="Fire a powerful laser beam. When hitting a shield, it can bounce off or focus energy inside, destroying the contents.",
	Class = "Prime",
	Icon = "weapons/prime_lasermech.png",
	Rarity = 3,
	Explosion = "",
	Sound = "",
	Damage = 3,
	PowerCost = 0, --AE Change
	MinDamage = 1,
	FriendlyDamage = true,
	TwoClick = true,
	ZoneTargeting = ZONE_DIR,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2,3 },
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Friendly = Point(2,1),
		Target = Point(2,2),
		Mountain = Point(2,0),
		Second_Click = Point(2,2),
	}
}


function Prime_LasermechRemix:AddLaser(ret,point,direction,forced_end,dist,doNotDamageShield)
	local minDamage = self.MinDamage or 1
	local damage = math.max(self.Damage - (dist or 0), minDamage)
	local start = point - DIR_VECTORS[direction]
	while Board:IsValid(point) do
		local dam = SpaceDamage(point, damage)
		if (Board:IsShield(point) or (Board:GetPawn(point) and Board:GetPawn(point):IsShield())) and doNotDamageShield then dam.iDamage = 0 end
		if forced_end == point or Board:IsBuilding(point) or Board:GetTerrain(point) == TERRAIN_MOUNTAIN or not Board:IsValid(point + DIR_VECTORS[direction]) then
			ret:AddProjectile(start,dam,self.LaserArt,FULL_DELAY)
			break
		else
			ret:AddDamage(dam) 
		end
		damage = damage - 1
		if damage < minDamage then damage = minDamage end
		point = point + DIR_VECTORS[direction]	
	end
end

function Prime_LasermechRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		local curr = point + DIR_VECTORS[dir]
		while Board:IsValid(curr) do
			ret:push_back(curr)
			if Board:GetTerrain(curr) == TERRAIN_MOUNTAIN or Board:IsBuilding(curr) or Board:IsShield(curr) or (Board:GetPawn(curr) and Board:GetPawn(curr):IsShield()) then break end
			curr = curr + DIR_VECTORS[dir]
		end
	end
	return ret
end

function Prime_LasermechRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local target = p1 + DIR_VECTORS[direction]
	local shieldPoint = nil
	local curr = p1 + DIR_VECTORS[direction]
	while Board:IsValid(curr) do
		if Board:GetTerrain(curr) == TERRAIN_MOUNTAIN or Board:IsBuilding(curr) then break end

		if Board:IsShield(curr) or (Board:GetPawn(curr) and Board:GetPawn(curr):IsShield()) then
			shieldPoint = curr
			break
		end

		curr = curr + DIR_VECTORS[direction]
	end
	self:AddLaser(ret, target, direction, shieldPoint)
	
	return ret
end

function Prime_LasermechRemix:IsTwoClickException(p1, p2)
	local dir = GetDirection(p2 - p1)
	local curr = p1 + DIR_VECTORS[dir]
	while Board:IsValid(curr) do
		if Board:IsShield(curr) or (Board:GetPawn(curr) and Board:GetPawn(curr):IsShield()) then return false end
		if Board:GetTerrain(curr) == TERRAIN_MOUNTAIN or Board:IsBuilding(curr) then break end
		curr = curr + DIR_VECTORS[dir]
	end
	return true
end

function Prime_LasermechRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local dir = GetDirection(p2 - p1)
	local curr = p1 + DIR_VECTORS[dir]
	local shieldPoint = nil
	while Board:IsValid(curr) do
		if Board:IsShield(curr) or (Board:GetPawn(curr) and Board:GetPawn(curr):IsShield()) then
			shieldPoint = curr
			break
		end
		if Board:GetTerrain(curr) == TERRAIN_MOUNTAIN or Board:IsBuilding(curr) then break end
		curr = curr + DIR_VECTORS[dir]
	end

	if not shieldPoint then return ret end
	ret:push_back(shieldPoint)

	-- reflect left or right.
	for offset = -1, 1, 2 do
		local reflectDir = (dir + offset) % 4
		local vector = DIR_VECTORS[reflectDir]
		local curr = shieldPoint + vector

		while Board:IsValid(curr) do
			ret:push_back(curr)

			if Board:GetTerrain(curr) == TERRAIN_MOUNTAIN
			or Board:IsBuilding(curr)
			or Board:IsShield(curr) or (Board:GetPawn(curr) and Board:GetPawn(curr):IsShield()) then
				break
			end

			curr = curr + vector
		end
	end

	return ret
end

function Prime_LasermechRemix:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local vector = DIR_VECTORS[direction]
	local shieldPoint = nil
	local curr = p1 + vector

	while Board:IsValid(curr) do
		if Board:IsShield(curr) or (Board:GetPawn(curr) and Board:GetPawn(curr):IsShield()) then shieldPoint = curr break end
		if Board:GetTerrain(curr) == TERRAIN_MOUNTAIN or Board:IsBuilding(curr) then break end
		curr = curr + vector
	end

	self:AddLaser(ret, p1 + vector, direction, shieldPoint, 0, true)

	if not shieldPoint then return ret end

	if p3 == shieldPoint then
		local killDamage = SpaceDamage(shieldPoint)
		killDamage.sAnimation = "LaserBounce"
		ret:AddDamage(killDamage)
		ret:AddDelay(0.48)
		ret:AddDamage(SpaceDamage(shieldPoint, DAMAGE_DEATH))
	else
		local reflectDir = GetDirection(p3 - shieldPoint)
		local reflectVector = DIR_VECTORS[reflectDir]
		self:AddLaser(ret, shieldPoint + reflectVector, reflectDir, nil, p1:Manhattan(shieldPoint))
	end

	return ret
end
			
Prime_LasermechRemix_A = Prime_LasermechRemix:new{Damage = 4,UpgradeDescription = "Deals 1 more damage."}
Prime_LasermechRemix_B = Prime_LasermechRemix:new{Damage = 4, UpgradeDescription = "Deals 1 more damage."}
Prime_LasermechRemix_AB = Prime_LasermechRemix:new{Damage = 5,}


Science_PullmechRemix = Skill:new{
	Name="Attracting Protector",
	Description="Fire a projectile that pulls and shields its target.",
	Class = "Science",
	Icon = "weapons/science_pullmech.png",
	Rarity = 3,
	Sound = "",
	Damage = 0,
	Range = RANGE_PROJECTILE,
	PathSize = INT_MAX,
	Explosion = "",
	Acid = 0,
	Shield = 1,
	Push = 1,--TOOLTIP
	PowerCost = 0,
	LaunchSound = "/weapons/enhanced_tractor",
	ImpactSound = "/impact/generic/tractor_beam",
	Upgrades = 2,
	UpgradeCost = {1,2},
	UpgradeList = { "Shield Self", "Pierce" },
	TipImage = {
		Unit = Point(2,4),
		Enemy1 = Point(2,0),
		Enemy2 = Point(2,1),
		Target = Point(2,1)
	},
	ZoneTargeting = ZONE_DIR,
	
}
			
function Science_PullmechRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	if self.ShieldUser then
		local selfShield = SpaceDamage(p1)
		selfShield.iShield = 1
		ret:AddDamage(selfShield)
	end
	local target = GetProjectileEnd(p1,p2)  
	local damage = SpaceDamage(target, self.Damage)
	if target:Manhattan(p1) > 1 then damage.iPush = GetDirection(p1 - p2) end
	damage.iShield = self.Shield
	ret:AddProjectile(damage,"effects/shot_pull", NO_DELAY)
		
	local temp = p1 
	while temp ~= target do 
		ret:AddDelay(0.06)
		ret:AddBounce(temp,-1)
		temp = temp + DIR_VECTORS[direction]
	end
	
	if self.Pierce then
		local target2 = GetProjectileEnd(target,target+DIR_VECTORS[direction])  
		if target2 == target then return ret end
		
		local damage2 = SpaceDamage(target2, self.Damage, GetDirection(p1 - p2))
		damage.iShield = self.Shield
		damage2.iShield = self.Shield
		ret:AddProjectile(target, damage2,"effects/shot_pull", NO_DELAY)
		
		local temp = target
		while temp ~= target2 do 
			ret:AddDelay(0.06)
			ret:AddBounce(temp,-1)
			temp = temp + DIR_VECTORS[direction]
		end
	end
	return ret
end

Science_PullmechRemix_A = Science_PullmechRemix:new{ShieldUser = true,UpgradeDescription = "Shields the user when used."}
Science_PullmechRemix_B = Science_PullmechRemix:new{Pierce = true, UpgradeDescription = "Also hits the next unit or terrain behind the first target."}
Science_PullmechRemix_AB = Science_PullmechRemix:new{ShieldUser = true, Pierce = true}


Brute_BeetleRemix = Skill:new{
	Name="Enshelled Engines",
	Description="Charge at a target, incurring self-damage. Gain a shield on direct kills. Deals +1 damage when shielded.",
	Class = "Brute",
	Icon = "weapons/brute_beetle.png",	
	Rarity = 3,
	Explosion = "ExploAir1",
	Push = 1,--TOOLTIP HELPER
	Fly = 1,
	MinDamage = 2,
	Damage = 3,
	SelfDamage = 1,
	OnKill = "Shield self",
	PathSize = INT_MAX,
	Cost = "med",
	PowerCost = 0, --AE Change
	Upgrades = 2,
	UpgradeCost = {1,3},
	UpgradeList =  {"+1 Damage Each", "+1 Damage"},
	LaunchSound = "/weapons/charge",
	ImpactSound = "/weapons/charge_impact",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Target = Point(2,1)
	}
}
			
function Brute_BeetleRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local user = Board:GetPawn(p1)
	local pathing = PATH_PROJECTILE
	local doDamage = true
	local target = GetProjectileEnd(p1,p2,pathing)
	local distance = p1:Manhattan(target)
	
	if not Board:IsBlocked(target,pathing) then -- dont attack an empty edge square, just run to the edge
		doDamage = false
		target = target + DIR_VECTORS[direction]
	end
	
	local damage = SpaceDamage(target, self.MinDamage, direction)
	damage.sAnimation = "ExploAir2"
	damage.sSound = self.ImpactSound
	if user:IsShield() then damage.iDamage = self.Damage end
	if Board:IsDeadly(damage, user) then damage.bKO_Effect = true end
	
	if distance == 1 and doDamage then
		ret:AddMelee(p1,damage, NO_DELAY)
		if doDamage and not (damage.bKO_Effect and user:IsShield()) then ret:AddDamage(SpaceDamage(target - DIR_VECTORS[direction], self.SelfDamage)) end
	else
		ret:AddCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[direction]), NO_DELAY)--FULL_DELAY)

		local temp = p1 
		while temp ~= target  do 
			ret:AddBounce(temp,-3)
			temp = temp + DIR_VECTORS[direction]
			if temp ~= target then
				ret:AddDelay(0.06)
			end
		end
		
		if doDamage then
			ret:AddDamage(damage)
			if not (damage.bKO_Effect and user:IsShield()) then 
				ret:AddDamage(SpaceDamage(target - DIR_VECTORS[direction], self.SelfDamage))
			end
		end
	
	end
	if damage.bKO_Effect and not user:IsShield() then
		local shield = SpaceDamage(target - DIR_VECTORS[direction])
		shield.iShield = 1
		ret:AddDamage(shield)
	end

	return ret
end

Brute_BeetleRemix_A = Brute_BeetleRemix:new{ MinDamage = 3,Damage = 4, SelfDamage = 2,UpgradeDescription = "Deals and takes 1 more damage."}
Brute_BeetleRemix_B = Brute_BeetleRemix:new{MinDamage = 3,Damage = 4,UpgradeDescription = "Deals 1 more damage."}
Brute_BeetleRemix_AB = Brute_BeetleRemix:new{MinDamage = 4,Damage = 5,SelfDamage = 2,}


LaserMech.SkillList = {"Prime_LasermechRemix"}
ChargeMech.SkillList = {"Brute_BeetleRemix"}
ScienceMech.SkillList = {"Science_PullmechRemix"}