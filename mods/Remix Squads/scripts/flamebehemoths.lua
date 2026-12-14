local weaponPreview = require(mod_loader.mods.meta_mods.scriptPath.."libs/weaponPreview")

ANIMS.beacon = 	ANIMS.MechUnit:new{ Image = "units/player/beacon.png", PosX = -7, PosY = 6, NumFrames=1, Height=1 }
ANIMS.beacona = ANIMS.MechUnit:new{ Image = "units/player/beacon_a.png", PosX = -7, PosY = 6, NumFrames=2, Time = 1, Height=1 }

SkillEffect["AddQueuedDropper"] = function(self, ...)
	local fx = SkillEffect()
	fx["AddDropper"](fx, ...)
	self.q_effect:push_back(fx.effect:index(1))
end

Prime_FlamethrowerRemix = Skill:new{  
	Name = "Flamespreaders",
	Description = "Push target tiles and light tiles on fire. Each tile affected decreases remaining uses by 1.",
	Class = "Prime",
	Icon = "weapons/prime_flamethrower.png",
	Rarity = 3,
	Explosion = "",
	Range = 1, -- Tooltip?
	PathSize = 3,
	Damage = 0,
	Push = 1, 
	Limited = 6,
	TwoClick = true,
	PowerCost = 0, --AE Change
	Upgrades = 2,
	UpgradeList = { "+2 Uses",  "+4 Uses"  },
	UpgradeCost = { 1 , 2 },
	TipImage = StandardTips.Melee,
	LaunchSound = "/weapons/flamethrower"
}

function Prime_FlamethrowerRemix:GetTargetArea(point)
	local ret = PointList()
	-- each tile affected costs one use, so the line can't be longer than the uses left
	local size = self.PathSize
	for i = 1, Pawn:GetWeaponCount() do
		if Pawn:GetWeaponBaseType(i) == "Prime_FlamethrowerRemix" then
			size = math.min(size, Pawn:GetWeaponLimitedRemaining(i))
			break
		end
	end
	
	for i = DIR_START, DIR_END do
		for k = 1, size do
			local curr = DIR_VECTORS[i]*k + point
			if not Board:IsValid(curr) then break end
			ret:push_back(curr)
		end
	end
	
	return ret
end

function Prime_FlamethrowerRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local direction = GetDirection(p2 - p1)
	
	ret:push_back(p1)
	-- the first line has already spent p1:Manhattan(p2) uses
	local size = self.PathSize
	for i = 1, Pawn:GetWeaponCount() do
		if Pawn:GetWeaponBaseType(i) == "Prime_FlamethrowerRemix" then
			size = math.min(size, Pawn:GetWeaponLimitedRemaining(i) - p1:Manhattan(p2))
			break
		end
	end
	
	for dir = DIR_START, DIR_END do
		if dir ~= direction then
			for k = 1, size do
				local curr = p1 + DIR_VECTORS[dir]*k
				if not Board:IsValid(curr) then break end
				ret:push_back(curr)
			end
		end
	end
	
	return ret
end
				
-- p3 is only passed in by GetFinalEffect
function Prime_FlamethrowerRemix:GetSkillEffect(p1, p2, p3)
	local ret = SkillEffect()
	local user = Board:GetPawn(p1)
	if not user then return ret end
	local uses = 0
	
	local targets = { p2 }
	if p3 and p3 ~= p1 then table.insert(targets, p3) end

	for _, target in ipairs(targets) do
		local direction = GetDirection(target - p1)
		local distance = p1:Manhattan(target)
		uses = uses + distance
		
		for i = 1, distance do
			local curr = p1 + DIR_VECTORS[direction]*i
			local push = (i == distance) and direction*self.Push or DIR_NONE
			local damage = SpaceDamage(curr, 0, push)
			damage.iFire = EFFECT_CREATE
			if i == distance then 	
				damage.sAnimation = "flamethrower"..distance.."_"..direction 
			end
			ret:AddDamage(damage)
		end
	end
	
	for i = 1, user:GetWeaponCount() do
		if user:GetWeaponBaseType(i) == "Prime_FlamethrowerRemix" then
			ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetWeaponLimitedRemaining(%s, %s) end)", user:GetId(), i, math.max(0, user:GetWeaponLimitedRemaining(i) - uses)))
			break
		end
	end

	return ret
end	

function Prime_FlamethrowerRemix:GetFinalEffect(p1, p2, p3)
	return self:GetSkillEffect(p1, p2, p3)
end

Prime_FlamethrowerRemix_A = Prime_FlamethrowerRemix:new{
	Limited = 8,
	TipImage = StandardTips.Ranged,
}

Prime_FlamethrowerRemix_B = Prime_FlamethrowerRemix:new{
	Limited = 10,
	TipImage = StandardTips.Ranged,
}

Prime_FlamethrowerRemix_AB = Prime_FlamethrowerRemix:new{
	Limited = 12,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Target = Point(2,1)
	}
}


MeteorBeacon = Pawn:new{
	Name = "Meteor Beacon",
	Health = 1,
	MoveSpeed = 0,
	Image = "beacon",
	SkillList = { "Ranged_IgniteRemix_Strike" },
	SoundLocation = "/support/rock/",
	IsPortrait = false,
	DefaultTeam = TEAM_PLAYER,
	ImpactMaterial = IMPACT_METAL,
	IgnoreFire = true,
	IgnoreSmoke = true,
}
AddPawn("MeteorBeacon")

MeteorBeacon_A = MeteorBeacon:new{ Health = 4,}
AddPawn("MeteorBeacon_A")
MeteorBeacon_B = MeteorBeacon:new{ SkillList = { "Ranged_IgniteRemix_Strike_B" },}
AddPawn("MeteorBeacon_B")
MeteorBeacon_AB = MeteorBeacon:new{ Health = 4, SkillList = { "Ranged_IgniteRemix_Strike_B" },}
AddPawn("MeteorBeacon_AB")

Ranged_IgniteRemix_Strike = Skill:new{
	Name = "Meteor Strike",
	Description = "Call down a meteor on this tile, then burn, push and damage everything around it.",
	Class = "Enemy",
	Icon = "weapons/ranged_ignite.png",
	UpShot = "effects/shotup_meteor.png",
	BuildingDamage = true,
	Damage = 2,
	MinDamage = 1,
	LaunchSound = "/weapons/fireball",
	ImpactSound = "/props/fire_damage",
}

function Ranged_IgniteRemix_Strike:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end

function Ranged_IgniteRemix_Strike:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local user = Board:GetPawn(p1)
	if not user then return ret end
	local mission = GetCurrentMission()
	if not mission then return ret end
	
	mission.FBBeaconStrikes = mission.FBBeaconStrikes or {}
	mission.FBBeaconStrikes[Game:GetTurnCount()..","..user:GetId()] = mission.FBBeaconStrikes[Game:GetTurnCount()..","..user:GetId()] or p2
	local damage = SpaceDamage(mission.FBBeaconStrikes[Game:GetTurnCount()..","..user:GetId()], self.Damage)
	damage.sAnimation = "ExploArt2"
	damage.iFire = EFFECT_CREATE
	ret:AddQueuedDropper(damage, self.UpShot)
	ret:AddQueuedDelay(1)
	for dir = DIR_START, DIR_END do
		local curr = mission.FBBeaconStrikes[Game:GetTurnCount()..","..user:GetId()] + DIR_VECTORS[dir]
		if Board:IsValid(curr) then
			damage = SpaceDamage(curr, self.MinDamage, dir)
			damage.iFire = EFFECT_CREATE
			damage.sAnimation = "airpush_"..dir
			ret:AddQueuedDamage(damage)
		end
	end
	
	return ret
end

Ranged_IgniteRemix_Strike_B = Ranged_IgniteRemix_Strike:new{
	Damage = 3,
	MinDamage = 2,
}

Ranged_IgniteRemix = Skill:new{
	Name = "Meteor Beacon",
	Description = "Deploys a beacon on a tile. The beacon will call down a powerful queued artillery shot on its tile every turn. If the beacon is moved, its target will not change.",
	Class = "Ranged",
	Icon = "weapons/ranged_ignite.png",
	Rarity = 3,
	UpShot = "effects/shotup_ignite_fireball.png",
	PowerCost = 0, --AE Change
	BounceAmount = 1,
	Damage = 2,
	MinDamage = 1,
	Beacon = "MeteorBeacon",
	Upgrades = 2,
	UpgradeCost = {1,3},
	UpgradeList = { "+3 Beacon HP", "+1 Damage" },
	LaunchSound = "/weapons/fireball",
	ImpactSound = "/props/fire_damage",
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Mountain = Point(2,2)
	}
}

-- a beacon can only be deployed on a free tile
function Ranged_IgniteRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			local curr = point + DIR_VECTORS[dir]*j
			if not Board:IsBlocked(curr, PATH_GROUND) then ret:push_back(curr) end
		end
	end
	return ret
end

function Ranged_IgniteRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local user = Board:GetPawn(p1)
	if not user then return ret end
	--set palette for the beacon
	local offset0 = _G[self.Beacon].ImageOffset
	local colorid = Pawn:GetId() + 1
	if GAME and not Board:IsTipImage() then
		ret:AddScript(self.Beacon..".ImageOffset = Board:GetPawn("..colorid.."):GetImageOffset()")
	end
	--do everything in a script because we want a leap so the beacon has the right color
	ret:AddScript(string.format([[
		local beacon = PAWN_FACTORY:CreatePawn(%q)
		local p1, p2 = %s, %s
		local user = Board:GetPawn(%s)
		user:SetSpace(Point(-1, -1))
		Board:AddPawn(beacon, p1)
		local fx = SkillEffect()
		local move = PointList()
		move:push_back(p1)
		move:push_back(p2)
		fx:AddLeap(move, NO_DELAY)
		fx:AddDelay(-1)
		fx:AddScript("Board:GetPawn("..beacon:GetId().."):FireWeapon("..p2:GetString()..", 1)")
		Board:AddEffect(fx)
		user:SetSpace(p1)
	]], self.Beacon, p1:GetString(), p2:GetString(), user:GetId()))
	--preview the pawn and its queued attack
	local preview = SpaceDamage(p2, self.Damage)
	preview.iFire = 1
	preview.sPawn = self.Beacon
	preview:SetType(1)
	weaponPreview:AddDamage(preview)
	for i = DIR_START, DIR_END do
		local outerDamage = SpaceDamage(p2+DIR_VECTORS[i], self.MinDamage, i)
		outerDamage.iFire = 1
		weaponPreview:AddDamage(outerDamage)
	end
	--reset to base palette for the beacon
	if GAME and not Board:IsTipImage() then
		ret:AddScript(self.Beacon..".ImageOffset = "..offset0)
	end
	return ret
end

Ranged_IgniteRemix_A = Ranged_IgniteRemix:new{ Beacon = "MeteorBeacon_A",}
Ranged_IgniteRemix_B = Ranged_IgniteRemix:new{ Beacon = "MeteorBeacon_B", Damage = 3, MinDamage = 2,}
Ranged_IgniteRemix_AB = Ranged_IgniteRemix:new{ Beacon = "MeteorBeacon_AB", Damage = 3, MinDamage = 2,}


Science_SwapRemix = Skill:new{
	Name = "Polywarper",
	Description = "Teleports units in a line, swapping the position of each unit with the next.",
	Class = "Science",
	Icon = "weapons/science_swap.png",
	Rarity = 1,
	Explosion = "",
	Range = 3,
	Damage = 0,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Range",  "+2 Range"  },
	UpgradeCost = { 1 , 2 },
	TipImage = StandardTips.Melee,
	LaunchSound = "/weapons/swap"
	
}

function Science_SwapRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for range = 1, self.Range do
			local curr = point + DIR_VECTORS[dir]*range
			if (Board:IsPawnSpace(curr) and not Board:GetPawn(curr):IsGuarding())
				or not Board:IsBlocked(curr, PATH_FLYER) then
				ret:push_back(curr)
			end
		end
	end
	
	return ret
end

function Science_SwapRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	
	-- targeting an empty tile just warps the user there
	if not Board:IsPawnSpace(p2) then
		ret:AddTeleport(p1, p2, FULL_DELAY)
		return ret
	end
	
	-- the user plus every movable unit in the line; empty tiles and stable units are skipped
	local points = { p1 }
	for i = 1, p1:Manhattan(p2) do
		local curr = p1 + DIR_VECTORS[dir]*i
		if Board:IsPawnSpace(curr) and not Board:GetPawn(curr):IsGuarding() then
			table.insert(points, curr)
		end
	end
	
	-- each unit steps forward to the next unit's tile; the last one wraps around to the user's tile
	for i = 1, #points do
		local to = points[i % #points + 1]
		ret:AddTeleport(points[i], to, (i == #points) and FULL_DELAY or 0)
	end
	
	return ret
end	

Science_SwapRemix_A = Science_SwapRemix:new{
	Range = 4,
	TipImage = StandardTips.Ranged,
}

Science_SwapRemix_B = Science_SwapRemix:new{
	Range = 5,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Target = Point(2,1)
	},
}

Science_SwapRemix_AB = Science_SwapRemix:new{
	Range = 6,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,0),
		Target = Point(2,0)
	},
}

FlameMech.SkillList = {"Prime_FlamethrowerRemix", "Passive_FlameImmune"}
IgniteMech.SkillList = {"Ranged_IgniteRemix"}
TeleMech.SkillList = {"Science_SwapRemix"}




local function EVENT_onModsLoaded()
	modApi:addNextTurnHook(function(mission)
		for _, i in ipairs(extract_table(Board:GetPawns(TEAM_ANY))) do
			local pawn = Board:GetPawn(i)
			if pawn and not pawn:IsDead() and not pawn:IsFrozen() and pawn:IsPowered() and pawn:GetType():sub(1, 12) == "MeteorBeacon" then
				pawn:FireWeapon(pawn:GetSpace(), 1)
			end
		end
	end)
end
modApi.events.onModsLoaded:subscribe(EVENT_onModsLoaded)