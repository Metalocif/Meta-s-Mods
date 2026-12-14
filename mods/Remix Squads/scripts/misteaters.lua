Ranged_SmokeFireRemix = LineArtillery:new{
	Name = "Fog Shells",
	Description = "Damage and push a tile. If fired from fog, also fire at laterally adjacent tiles. If fired at fog, heals and pushes tiles laterally adjacent to the user.",
	Class = "Ranged",
	Icon = "advanced/weapons/Ranged_SmokeFire.png",
	UpShot = "effects/shotup_smokeblast_missile.png",
	Exploart = "ExploArt2",
	Explosion = "",
	PowerCost = 1,
	Double = false,
	Damage = 2,
	LaunchSound = "/weapons/artillery_volley",
	ImpactSound = "/impact/generic/explosion",
	SelfDamage = 0,
	Upgrades = 2,
	UpgradeCost = {2,3},
	UpgradeList = {"More Tiles", "+1 Damage"},
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Enemy2 = Point(3,1),
		Target = Point(2,1),
	},
	
}

function Ranged_SmokeFireRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	
	if Weathers.TileHasWeather(p1, "Fog") then
		for i = DIR_START, DIR_END do
			local sideDamage = SpaceDamage(p2 + DIR_VECTORS[i], self.Damage, dir)
			sideDamage.sAnimation = self.Exploart
			if i == (dir+1)%4 or i == (dir+3)%4 or self.Double then
				ret:AddArtillery(p1, sideDamage, self.UpShot, NO_DELAY)
			end
		end
	end
	local damage = SpaceDamage(p2, self.Damage, dir)
	damage.sAnimation = self.Exploart
	ret:AddArtillery(p1, damage, self.UpShot, PROJ_DELAY)
	
	if Weathers.TileHasWeather(p2, "Fog") then
		ret:AddArtillery(p2, SpaceDamage(p1, -1), self.UpShot, PROJ_DELAY)
		for i = DIR_START, DIR_END do
			local pushDamage = SpaceDamage(p1 + DIR_VECTORS[i], 0, i)
			pushDamage.sAnimation = "airpush_"..i
			if i == (dir+1)%4 or i == (dir+3)%4 or self.Double then
				ret:AddDamage(pushDamage)
			end
		end
	end
	return ret
end

Ranged_SmokeFireRemix_A = Ranged_SmokeFireRemix:new{
	Double = true,
	UpgradeDescription = "Bonus effects hits all four adjacent tiles.",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Enemy2 = Point(3,1),
		Enemy3 = Point(2,2),
		Target = Point(2,1),
	},
}

Ranged_SmokeFireRemix_B = Ranged_SmokeFireRemix:new{
	UpgradeDescription = "Deals 1 more damage.",
	Damage = 3,
	Exploart = "explo_fire1",
}

Ranged_SmokeFireRemix_AB = Ranged_SmokeFireRemix:new{
	Double = true,
	Damage = 3,
	Exploart = "explo_fire1",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Enemy2 = Point(3,1),
		Enemy3 = Point(2,2),
		Target = Point(2,1),
	},
}


Brute_KickBackRemix = Skill:new{
	Name = "Blast Thrusters",
	Description = "Push and deal damage to a tile while dashing away, dealing damage equal to distance moved. If fired from fog, has more range. If fired into fog, pushes adjacent tiles on arrival.",
	Class = "Brute",
	Icon = "advanced/weapons/Brute_KickBack.png",
	Range = 2,
	SelfDamage = 1,
	MinDamage = 1,
	Damage = 2,
	AnimDelay = 0.2,
	Smoke = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeCost = {1,3},
	UpgradeList = {"+1 Range", "+1 Range"},
	BombSound = "/impact/generic/explosion",
	LaunchSound = "/weapons/bomb_strafe",
	ImpactSound = "/impact/generic/explosion",
	TipImage = {
		Unit = Point(2,1),
		Enemy = Point(2,0),
		Target = Point(2,3)
	},
}

function Brute_KickBackRemix:GetTargetArea(point)
	local ret = PointList()
	local extraRange = Weathers.TileHasWeather(point, "Fog") and 1 or 0
	for i = DIR_START, DIR_END do
		for k = 1, self.Range + extraRange do
			if not Board:IsBlocked(DIR_VECTORS[i]*k + point, Pawn:GetPathProf()) then
				ret:push_back(DIR_VECTORS[i]*k + point)
			end
		end
	end
	return ret
end

function Brute_KickBackRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local move = PointList()
	local curr = p1
	
	while curr ~= p2 do
		move:push_back(curr)
		curr = curr + DIR_VECTORS[dir]
	end
	move:push_back(curr)
	local distance = p1:Manhattan(p2)

	ret:AddBounce(p1 - DIR_VECTORS[dir],3)
	local damage = SpaceDamage(p1 - DIR_VECTORS[dir], distance, (dir+2)%4)
	damage.sSound = self.BombSound
	damage.sAnimation = "explopush2_"..(dir+2)%4
	ret:AddDamage(damage)
	
	ret:AddDamage(SpaceDamage(p1, self.SelfDamage)) 
	
	ret:AddCharge(move, NO_DELAY) -- was FULL_DELAY
	local target = p1
	for i = 0, distance do
		ret:AddBounce(target, 3)
		target = target + DIR_VECTORS[dir]
		ret:AddDelay(0.07)
	end
	
	if Weathers.TileHasWeather(p2, "Fog") then
		for i = DIR_START, DIR_END do
			local pushDamage = SpaceDamage(p2+DIR_VECTORS[i], 0, i)
			pushDamage.sAnimation = "airpush_"..i 
			ret:AddDamage(pushDamage)
		end
	end
	
	return ret
end

Brute_KickBackRemix_A = Brute_KickBackRemix:new{
	Range = 3, Damage = 3,
	TipImage = {
		Unit = Point(2,1),
		Enemy = Point(2,0),
		Target = Point(2,4)
	},
}

Brute_KickBackRemix_B = Brute_KickBackRemix:new{
	Range = 3, Damage = 3,
	TipImage = {
		Unit = Point(2,1),
		Enemy = Point(2,0),
		Target = Point(2,4)
	},
}

Brute_KickBackRemix_AB = Brute_KickBackRemix:new{
	Range = 4, Damage = 4,
	TipImage = {
		Unit = Point(2,1),
		Enemy = Point(2,0),
		Target = Point(2,5)
	},
}


Science_TC_ControlRemix = Science_TC_Enrage:new{
	Name = "Confuse Shot",
	Description = "Flips a target's attack direction and confuses it. When aimed at fog, will affect all units in fog.",
	Class = "Science",
	Icon = "advanced/weapons/Science_TC_Control.png",
	LaunchSound = "/weapons/control_enrage",
	ImpactSound = "/impact/generic/control",
	-- MoveDistance = 2,
	PowerCost = 0,
	Damage = 0,
	TwoClick = false,
	Upgrades = 1,
	UpgradeCost = { 3 },
	UpgradeList = { "Choose Direction" },
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy = Point(2,2),
		Second_Click = Point(3,1),
	},
}

function Science_TC_ControlRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for range = 1, 8 do
			local curr = point + DIR_VECTORS[dir]*range
			ret:push_back(curr)
			if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
		end
	end
	return ret
end

function Science_TC_ControlRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		ret:push_back(p2+DIR_VECTORS[dir])
	end
	return ret
end

function Science_TC_ControlRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2,0)
	local dir = GetDirection(p2-p1)
	local target = p1 + DIR_VECTORS[dir]
	while Board:IsValid(target + DIR_VECTORS[dir]) and not Board:IsBlocked(target, PATH_PROJECTILE) do
		target = target + DIR_VECTORS[dir]
	end
	local targets = {}
	if Weathers.TileHasWeather(p2, "Fog") then
		local mission = GetCurrentMission()
		for i = mission.WeatherLoc1.x, mission.WeatherLoc2.x do
			for j = mission.WeatherLoc1.y, mission.WeatherLoc2.y do
				table.insert(targets, Point(i, j))
			end
		end
		target = p2
	end
	ret:AddProjectile(p1, SpaceDamage(target), "effects/shot_confuse", PROJ_DELAY)
	table.insert(targets, target)
	for _, tile in ipairs(targets) do
		local confusionDamage = SpaceDamage(tile, 0, DIR_FLIP)
		confusionDamage.iConfusion = 1
		ret:AddDamage(confusionDamage)
	end
	return ret
end

function Science_TC_ControlRemix:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2,0)
	local dir = GetDirection(p2-p1)
	local rotDir = DIR_NONE
	local target = p1 + DIR_VECTORS[dir]
	while Board:IsValid(target + DIR_VECTORS[dir]) and not Board:IsBlocked(target, PATH_PROJECTILE) do
		target = target + DIR_VECTORS[dir]
	end
	local targets = {}
	if Weathers.TileHasWeather(p2, "Fog") then
		local mission = GetCurrentMission()
		for i = mission.WeatherLoc1.x, mission.WeatherLoc2.x do
			for j = mission.WeatherLoc1.y, mission.WeatherLoc2.y do
				table.insert(targets, Point(i, j))
			end
		end
		target = p2
	end
	ret:AddProjectile(p1, SpaceDamage(target), "effects/shot_confuse", PROJ_DELAY)
	table.insert(targets, target)
	for _, tile in ipairs(targets) do
		local confusionDamage = SpaceDamage(tile, 0)
		if rotDir == 2 then confusionDamage.iPush = DIR_FLIP end
		if rotDir == 1 then confusionDamage = ffrg_Rotate.RotateDamage(tile,0,{damage = self.Damage}) end
		if rotDir == 3 then confusionDamage = ffrg_Rotate.RotateDamage(tile,1,{damage = self.Damage}) end
		confusionDamage.iConfusion = 1
		ret:AddDamage(confusionDamage)
	end
	return ret
end

Science_TC_ControlRemix_A = Science_TC_ControlRemix:new{
	UpgradeDescription = "Choose the direction in which to redirect queued attacks.",
	TwoClick = true,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,3),
		Enemy = Point(2,3),
		Second_Click = Point(3,1),
	},
}

Meta_Passive_Fog = Skill:new {
	Name = "Fog Engines",
	Description = "Passive: Mechs are immune to blind.\n\nActive: As a free action, create fog centered on the target tile. If fog already exists, move it instead. Fog blinds enemies.",
	-- Passive = "Meta_Passive_Fog",
	Icon = "weapons/passive_blindsmoke.png",
	PowerCost = 0,
	Upgrades = 2,
	UpgradeCost = { 1, 2 },
	UpgradeList = { "Mobility", "Healing" },
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,2),
		Target = Point(2,0),
		Smoke1 = Point(2,0),
	}
}

Meta_Passive_Fog_A = Meta_Passive_Fog:new{ UpgradeDescription = "Can move and create fog at greater ranges.", Mobility = true }
Meta_Passive_Fog_B = Meta_Passive_Fog:new{ UpgradeDescription = "Mechs in fog heal at the end of the player's turn.", Healing = true }
Meta_Passive_Fog_AB = Meta_Passive_Fog:new{ Mobility = true, Healing = true }

function Meta_Passive_Fog:GetTargetArea(p)
	local ret = PointList()
	local user = Board:GetPawn(p)
	if not user then return ret end
	local m = GetCurrentMission()
	
	for i = DIR_START, DIR_END do
		if m and m.Weather == "Fog" and m.WeatherLoc1 then 
			ret:push_back(m.WeatherLoc1 + Point(1, 1) + DIR_VECTORS[i])
			if self.Mobility then ret:push_back(m.WeatherLoc1 + Point(1, 1) + DIR_VECTORS[i] * 2) end
		else
			ret:push_back(p + DIR_VECTORS[i] * 2)
			if self.Mobility then ret:push_back(p + DIR_VECTORS[i] * 3) end
		end
	end
	return ret
end
local function IsInsideArea(loc, startLoc, endLoc)
    return loc.x >= startLoc.x and loc.x <= endLoc.x and loc.y >= startLoc.y and loc.y <= endLoc.y
end

function Meta_Passive_Fog:GetSkillEffect(p1, p2)
    local ret = SkillEffect()
    local user = Board:GetPawn(p1)
    if not user then return ret end

    local mission = GetCurrentMission()

    local startLoc = Point(math.max(0, math.min(7, p2.x - 1)),math.max(0, math.min(7, p2.y - 1)))

    local endLoc = Point(math.max(0, math.min(7, p2.x + 1)),math.max(0, math.min(7, p2.y + 1)))
    local oldStart = mission and mission.Weather == "Fog" and mission.WeatherLoc1
    local oldEnd = mission and mission.Weather == "Fog" and mission.WeatherLoc2

    for x = 0, 7 do
        for y = 0, 7 do
            local loc = Point(x, y)
            local wasFoggy = oldStart and oldEnd and IsInsideArea(loc, oldStart, oldEnd) or false
            local willBeFoggy = IsInsideArea(loc, startLoc, endLoc)
            if wasFoggy ~= willBeFoggy then
                local damage = SpaceDamage(loc)
                damage.sImageMark = willBeFoggy and "libs/weather/icon_fog.png" or "libs/weather/icon_fog_off.png"
                ret:AddDamage(damage)
            end
        end
    end

    ret:AddScript(string.format([[Weathers.AddWeather("Fog", 3, %s, %s)]], startLoc:GetString(), endLoc:GetString()))

    if mission then
        local key = "LastPassiveFogTurn"..user:GetId()
        mission[key] = mission[key] or -1

        if mission[key] < Game:GetTurnCount() then
            ret:AddScript(string.format([[
                modApi:runLater(function()
                    local pawn = Board:GetPawn(%s)
                    if pawn then pawn:SetActive(true) end
                end)
                local mission = GetCurrentMission()
                if mission then mission[%q] = Game:GetTurnCount() end
            ]], user:GetId(), key))
        end
    end

    return ret
end

local function MechHasSkill(skill)
	for i = 0, 2 do
		local pawn = Board:GetPawn(i)
		if pawn then
			for j = 1, pawn:GetWeaponCount() do
				if pawn:GetPoweredWeapons()[j]:match(skill) then return true end
			end
		end
	end
end

local healFromFog = function(mission)
	for i = 0, 2 do
		local pawn = Board:GetPawn(i)
		if pawn and Weathers.TileHasWeather(pawn:GetSpace(), "Fog") and MechHasSkill("Meta_Passive_Fog_B") then
			pawn:ApplyDamage(SpaceDamage(pawn:GetSpace(), -1))
		end
	end
end

local function onModsLoaded()
	modApi:addPreEnvironmentHook(healFromFog)
end
	
modApi.events.onModsLoaded:subscribe(onModsLoaded)

local function onPawnAnimationAdded(pawnId, animId, suffix)		--status lib hook, kind of
	local pawn = Board:GetPawn(pawnId)
    if animId == "StatusBlind" and pawn and pawn:IsMech() and MechHasSkill("Meta_Passive_Fog") then
		Status.RemoveStatus(pawnId, "Blind")
	end
end
CustomAnim.events.onPawnAnimationAdded:subscribe(onPawnAnimationAdded)

SmokeMech.SkillList = {"Ranged_SmokeFireRemix", "Meta_Passive_Fog"}
NeedleMech.SkillList = {"Brute_KickBackRemix"}
SupermanMech.SkillList = {"Science_TC_ControlRemix"}