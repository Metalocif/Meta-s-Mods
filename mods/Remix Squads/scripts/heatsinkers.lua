-- ===== Dispersal =====
Prime_FlamespreaderRemix = Skill:new{
	Name = "Dispersal",
	Description = "Set up to two tiles in a line on fire. Push and dry tiles to the left and right of them.",
	Class = "Prime",
	Icon = "weapons/Prime_Flamespreader.png", 
	LaunchSound = "/weapons/flamethrower",
	Range = 2,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeCost = {1, 2},
	UpgradeList = {"+1 Range", "+1 Range"},
	TipImage = StandardTips.Ranged,
}

Prime_FlamespreaderRemix_A=Prime_FlamespreaderRemix:new{UpgradeDescription = "Increases range by 1.", Range = 3}
Prime_FlamespreaderRemix_B=Prime_FlamespreaderRemix:new{UpgradeDescription = "Increases range by 1.", Range = 3}
Prime_FlamespreaderRemix_AB=Prime_FlamespreaderRemix:new{Range = 4}

function Prime_FlamespreaderRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 1, self.Range do
			local curr = point + DIR_VECTORS[dir] * i
			if not Board:IsValid(curr) then break end
			ret:push_back(curr)
		end
	end
	return ret
end

function Prime_FlamespreaderRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local distance = p1:Manhattan(p2)
	
	for i = 1, distance do
		local damage = SpaceDamage(p1 + DIR_VECTORS[dir] * i, 0)
		damage.iFire = EFFECT_CREATE
		if i == distance then
			damage.sAnimation = "flamethrower"..distance.."_"..dir
		end
		ret:AddDamage(damage)
		local push1 = SpaceDamage(p1 + DIR_VECTORS[dir] * i + DIR_VECTORS[(dir+1)%4], 0, (dir+1)%4)
		push1.iDry = 1
		push1.sAnimation = "airpush_"..(dir+1)%4
		ret:AddDamage(push1)
		local push2 = SpaceDamage(p1 + DIR_VECTORS[dir] * i + DIR_VECTORS[(dir-1)%4], 0, (dir-1)%4)
		push2.iDry = 1
		push2.sAnimation = "airpush_"..(dir-1)%4
		ret:AddDamage(push2)
	end
	
	return ret
end



-- ===== Quick-fire =====
Brute_TC_DoubleShotRemix = TankDefault:new{
	Name = "Quick-fire",
	Description = "Fire a projectile in each of two directions, pushing and applying powder to what they hit.",
	Class = "Brute",
	Icon = "weapons/Brute_TC_DoubleShot.png", 
	ProjectileArt = "effects/shot_mechtank",
	LaunchSound = "/weapons/mirror_shot",
	ImpactSound = "/impact/generic/explosion",
	TwoClick = true,
	PowerCost = 0,
	Upgrades = 1,
	UpgradeCost = {2},
	UpgradeList = {"More projectiles"},
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,0),
		Enemy2 = Point(4,2),
		Target = Point(2,0),
		Second_Click = Point(4,2),
		Length = 7,
	},
}

Brute_TC_DoubleShotRemix_A=Brute_TC_DoubleShotRemix:new{UpgradeDescription = "Can also fire in three or four directions.", MoreShots = true}

function Brute_TC_DoubleShotRemix:GetTargetArea(p1)
	local ret = PointList()
	if self.MoreShots then ret:push_back(p1) end
	for dir = DIR_START, DIR_END do
		for i = 1, 8 do
			local curr = p1 + DIR_VECTORS[dir] * i
			if not Board:IsValid(curr) then break end
			ret:push_back(curr)
			if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
		end
	end
	return ret
end

function Brute_TC_DoubleShotRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local first = DIR_NONE
	if p1 ~= p2 then first = GetDirection(p2 - p1) end
	if self.MoreShots then ret:push_back(p1) end
	for dir = DIR_START, DIR_END do
		if dir ~= first then
			for i = 1, 8 do
				local curr = p1 + DIR_VECTORS[dir] * i
				if not Board:IsValid(curr) then break end
				ret:push_back(curr)
				if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
			end
		end
	end
	return ret
end

local function GetDoubleShotRemixEffect(self, p1, p2, p3)
	local ret = SkillEffect()

	local targets = {}
	if p1 == p2 then
		for i = DIR_START, DIR_END do
			if p3 == p1 or GetDirection(p3-p1) ~= i then
				table.insert(targets, p1+DIR_VECTORS[i])
			end
		end
	else
		table.insert(targets, p2)
		if p3 then table.insert(targets, p3) end
	end

	for i, tar in ipairs(targets) do
		local dir = GetDirection(tar - p1)
		local target = GetProjectileEnd(p1, p1 + DIR_VECTORS[dir], PATH_PROJECTILE)
		local delay = (i == #targets) and PROJ_DELAY or NO_DELAY
		local damage = SpaceDamage(target, self.Damage, dir)
		damage.iPowder = 1
		ret:AddProjectile(p1, damage, self.ProjectileArt, delay)
	end
	return ret
end

function Brute_TC_DoubleShotRemix:GetSkillEffect(p1, p2, p3)
	return GetDoubleShotRemixEffect(self, p1, p2, p3)
end

function Brute_TC_DoubleShotRemix:GetFinalEffect(p1, p2, p3)
	return GetDoubleShotRemixEffect(self, p1, p2, p3)
end


Science_RainingFireRemix = ArtilleryDefault:new{
	Name = "Napalm",
	Description = "Launch a canister that sets a T-shaped area on fire.",
	Class = "Science",
	Icon = "weapons/Science_RainingFire.png",
	UpShot = "effects/shotup_ignite_fireball.png",
	LaunchSound = "/weapons/fireball",
	ImpactSound = "/props/fire_damage",
	ArtilleryStart = 2,
	ArtillerySize = 2,
	StemLength = 1, 
	PowerCost = 0,
	Upgrades = 2,
	UpgradeCost = {1, 2},
	UpgradeList = {"+1 Range", "+2 Range"},
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(3,2),
		Target = Point(2,2),
	},
}

Science_RainingFireRemix_A=Science_RainingFireRemix:new{UpgradeDescription = "Increases range by 1.", ArtillerySize = 3}
Science_RainingFireRemix_B=Science_RainingFireRemix:new{UpgradeDescription = "Increases range by 2.", ArtillerySize = 4}
Science_RainingFireRemix_AB=Science_RainingFireRemix:new{ArtillerySize = 5}

function Science_RainingFireRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	
	local center = SpaceDamage(p2, 0)
	center.iFire = EFFECT_CREATE
	center.sAnimation = "ExploArt2"
	ret:AddArtillery(p1, center, self.UpShot, NO_DELAY)
	
	for i = 1, p1:Manhattan(p2) - 1 do
		local fireDamage = SpaceDamage(p1+DIR_VECTORS[dir]*i)
		fireDamage.iFire = 1
		fireDamage.sAnimation = "ExploRaining1"
		ret:AddDamage(fireDamage)
		ret:AddDelay(0.12)
	end
	ret:AddDelay(-1)
	for i = 1, 3, 2 do
		local curr = p2 + DIR_VECTORS[(dir+i)%4]
		if Board:IsValid(curr) then
			local damage = SpaceDamage(curr, 0, (dir+i)%4)
			damage.iFire = EFFECT_CREATE
			damage.sAnimation = "ExploArt2"
			ret:AddDamage(damage)
		end
	end
	ret:AddBounce(p2, 2)
	return ret
end

Meta_Passive_FlameImmune_Spread = Skill:new {
	Name = "Ceramic Coating",
	Description = "Mechs are immune to fire. At the end of the player's turn, mechs on fire spread it to adjacent tiles.",
	Passive = "Meta_Passive_FlameImmune_Spread",
	Icon = "weapons/Passive_FireBoost.png",
	PowerCost = 0,
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,2),
		Target = Point(2,0),
		Fire1 = Point(2,3)
	}
}

local spreadFire = function(mission)
	if IsPassiveSkill("Meta_Passive_FlameImmune_Spread") then
		for i = 0, 2 do
			local pawn = Board:GetPawn(i)
			if pawn and Board:IsFire(pawn:GetSpace()) then
				for i = DIR_START, DIR_END do
					Board:SetFire(pawn:GetSpace() + DIR_VECTORS[i], true)
				end
			end
		end
	end
end

local function onModsLoaded()
	modApi:addPreEnvironmentHook(spreadFire)
end
modApi.events.onModsLoaded:subscribe(onModsLoaded)

InfernoMech.SkillList = {"Prime_FlamespreaderRemix"}
DoubletankMech.SkillList = {"Brute_TC_DoubleShotRemix"}
NapalmMech.SkillList = {"Science_RainingFireRemix", "Meta_Passive_FlameImmune_Spread"}