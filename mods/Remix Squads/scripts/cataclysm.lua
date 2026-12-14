Science_KO_CrackRemix = Skill:new{
	Name = "Tectonic Capacitor",
	Description = "Deal 1 damage and rotate the target's attack direction clockwise.",
	OnKill = "Spawn Mountain",
	Class = "Science",
	Icon = "weapons/Science_KO_Crack.png",
	LaunchSound = "/weapons/titan_fist",
	ImpactSound = "/impact/generic/explosion",
	Damage = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeCost = {3, 3},
	UpgradeList = {"+1 Use", "+1 Damage"},
	ExtraUses = 0, -- how many more times it can fire each turn after the first
	BonusShotID = "Science_KO_CrackRemix",
	TipImage = StandardTips.Melee,
}

Science_KO_CrackRemix_A = Science_KO_CrackRemix:new{ UpgradeDescription = "Can be used twice per turn.", ExtraUses = 1,}
Science_KO_CrackRemix_B = Science_KO_CrackRemix:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2,}
Science_KO_CrackRemix_AB = Science_KO_CrackRemix:new{ ExtraUses = 1, Damage = 2}

function Science_KO_CrackRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		ret:push_back(point + DIR_VECTORS[dir])
	end
	return ret
end

function Science_KO_CrackRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local pawn = Board:GetPawn(p2)
	local damage = SpaceDamage(p2, self.Damage)
	if pawn then
		damage = ffrg_Rotate.RotateDamage(p2,0,{damage = self.Damage})
		damage.bKO_Effect = Board:IsDeadly(damage, pawn)
	end
	-- no corpse, since a mountain is about to rise there
	if damage.bKO_Effect then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCorpse(false)", pawn:GetId()))
		damage.iTerrain = TERRAIN_MOUNTAIN
		local tileset = modApi:getCurrentTileset() or "grass"
		local image = "combat/tiles_"..tileset.."/mountain_0.png"
		Location[image] = Point(-28, -25)
		damage.sImageMark = image
	end
	
	ret:AddMelee(p1, damage)
	
	-- on kill, a mountain rises in its place (and replaces any Vek spawn planned there)
	if damage.bKO_Effect then
		ret:AddScript(string.format("local mission = GetCurrentMission() if mission then mission:RemoveSpawnPoint(%s) end", p2:GetString()))
	end
	
	-- bonus shots: after firing, the user is reactivated until its extra uses run out
	if not Board:IsTipImage() then
		ret:AddScript(string.format([[
	local mission = GetCurrentMission()
	local userID = Board:GetPawn(%s):GetId()
	mission.BonusShot = mission.BonusShot or {}
	if mission.BonusShot[userID] then
		if mission.BonusShot[userID].Turn ~= Game:GetTurnCount() then
			mission.BonusShot[userID] = nil
		elseif mission.BonusShot[userID].ExtraUses then
			mission.BonusShot[userID].ExtraUses = mission.BonusShot[userID].ExtraUses - 1
		end 
	end
	if mission.BonusShot[userID] and mission.BonusShot[userID].ExtraUses <= 0 then
		mission.BonusShot[userID] = nil					
	else
		if mission.BonusShot[userID] == nil then
			mission.BonusShot[userID] = {ExtraUses = %s, ID = %q, Turn = Game:GetTurnCount()}
		end
		Board:GetPawn(userID):SetActive(true)
		Board:GetPawn(userID):ClearUndoMove()
		Board:GetPawn(userID):SetBonusMove(Board:GetPawn(userID):GetMoveSpeed())
	end]], p1:GetString(), self.ExtraUses, self.BonusShotID))
	end
	
	return ret
end



ANIMS.TC_ThrownMountaina = ANIMS.BaseUnit:new{ Image = "combat/tiles_grass/mountain_0.png", PosX = -28, PosY = -25, NumFrames = 1, Time = 0.07, Loop = false, Height = 1 }
ANIMS.TC_ThrownMountain = ANIMS.BaseUnit:new{ Image = "combat/tiles_grass/mountain_0.png", PosX = -28, PosY = -25, NumFrames = 1, Time = 0.07, Loop = false, Height = 1 }

TC_ThrownMountain = Pawn:new{
	Name = "Mountain",
	Health = 1,
	Neutral = true,
	MoveSpeed = 0,
	Image = "TC_ThrownMountain",
	SoundLocation = "/support/rock/",
	IsPortrait = false,
	DefaultTeam = TEAM_NONE,
	ImpactMaterial = IMPACT_ROCK,
	Corpse = false,
}
AddPawn("TC_ThrownMountain")

Prime_TC_PuntRemix = Skill:new{
	Name = "Hydraulic Tosser",
	Description = "Throw an adjacent unit or mountain to a tile within 2 tiles of it or of the user. A thrown mountain kills whatever it lands on and stands there, preventing spawns.",
	Class = "Prime",
	Icon = "weapons/Prime_TC_Punt.png",
	LaunchSound = "/weapons/titan_fist",
	ImpactSound = "/impact/generic/explosion",
	TwoClick = true,
	Range = 2,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeCost = {2, 3},
	UpgradeList = {"+1 Range", "Push"},
	MinDamage = 1,
	Damage = DAMAGE_DEATH,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,2),
		Target = Point(2,2),
		Second_Click = Point(3,1),
		Length = 7,
	},
}

Prime_TC_PuntRemix_A = Prime_TC_PuntRemix:new{ UpgradeDescription = "Increases throw range by 1.", Range = 3,}
Prime_TC_PuntRemix_B = Prime_TC_PuntRemix:new{ UpgradeDescription = "Throwing a mountain also pushes adjacent tiles.", PushAdjacent = true,}
Prime_TC_PuntRemix_AB = Prime_TC_PuntRemix:new{ Range = 3, PushAdjacent = true}

function Prime_TC_PuntRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		local curr = point + DIR_VECTORS[dir]
		if (Board:GetPawn(curr) and not Board:GetPawn(curr):IsGuarding()) or Board:GetTerrain(curr) == TERRAIN_MOUNTAIN then
			ret:push_back(curr)
		end
	end
	return ret
end

function Prime_TC_PuntRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, 0)
	ret:AddDamage(damage)
	return ret
end

function Prime_TC_PuntRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local isPawn = Board:IsPawnSpace(p2)
	for x = 0, 7 do
		for y = 0, 7 do
			local curr = Point(x, y)
			if curr ~= p1 and curr ~= p2 and (curr:Manhattan(p1) <= self.Range or curr:Manhattan(p2) <= self.Range) then
				if isPawn then
					if not Board:IsBlocked(curr, PATH_PROJECTILE) then
						ret:push_back(curr)
					end
				else
					ret:push_back(curr)
				end
			end
		end
	end
	return ret
end

function Prime_TC_PuntRemix:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	
	local path = PointList()
	path:push_back(p2)
	path:push_back(p3)
	
	if Board:GetPawn(p2) and not Board:GetPawn(p2):IsGuarding() then
		ret:AddLeap(path, FULL_DELAY)
		ret:AddDamage(SpaceDamage(p3, self.MinDamage))
		ret:AddBounce(p3, 2)
	elseif Board:GetTerrain(p2) == TERRAIN_MOUNTAIN then
		-- throw the mountain: a dummy pawn wearing the mountain's sprite leaps in its place
		local damaged = Board:GetHealth(p2) < 2
		local victim = Board:GetPawn(p3)
		local tileset = modApi:getCurrentTileset() or "grass"
		local image = "combat/tiles_"..tileset.."/mountain_0"..(damaged and "_broken" or "")..".png"
		ANIMS.TC_ThrownMountaina = ANIMS.BaseUnit:new{ Image = image, PosX = -28, PosY = -25, NumFrames = 1, Time = 1, Loop = true, Height = 1 }
		ANIMS.TC_ThrownMountaind = ANIMS.BaseUnit:new{ Image = "combat/tiles_"..tileset.."/mountain_explode.png", PosX = -35, PosY = -13, NumFrames = 13, Time = 0.06, Loop = false, Height = 1 }
		ANIMS.TC_ThrownMountain = ANIMS.BaseUnit:new{ Image = image, PosX = -28, PosY = -25, NumFrames = 1, Time = 1, Loop = true, Height = 1 }
		Location[image] = Point(-28, -25)
		-- pick the mountain up and put the dummy in its place, remembering the dummy's ID
		if victim then
			-- no corpse, since a mountain is about to stand there
			ret:AddScript(string.format("Board:GetPawn(%s):SetCorpse(%s)", victim:GetId(), tostring(false)))
		end
		local pickup = SpaceDamage(p2, 0)
		pickup.iTerrain = TERRAIN_RUBBLE
		ret:AddDamage(pickup)
		local spawn = SpaceDamage(p2, 0)
		spawn.sPawn = "TC_ThrownMountain"
		spawn.bHide = true
		ret:AddDamage(spawn)
		ret:AddScript(string.format("Prime_TC_Punt.DummyID = Board:GetPawn(%s):GetId()", p2:GetString()))
		
		ret:AddLeap(path, FULL_DELAY)
		ret:AddBounce(p3, 4)
		-- on landing: remove the dummy, kill whatever is there, and stand the mountain up
		ret:AddScript("local dummy = Prime_TC_Punt.DummyID and Board:GetPawn(Prime_TC_Punt.DummyID) if dummy then Board:RemovePawn(dummy) end Prime_TC_Punt.DummyID = nil")
		
		
		local mountain = SpaceDamage(p3, DAMAGE_DEATH)
		mountain.iTerrain = TERRAIN_MOUNTAIN
		if Board:GetTerrain(p3) == TERRAIN_HOLE or Board:GetTerrain(p3) == TERRAIN_WATER then
			mountain.sAnimation = "TC_ThrownMountaind"
			mountain.iTerrain = TERRAIN_ROAD
		elseif not (damaged and victim) then 
			mountain.sImageMark = image 
		end
		ret:AddDamage(mountain)
		if damaged then ret:AddScript(string.format("modApi:runLater(function() if Board:GetTerrain(%s) == TERRAIN_MOUNTAIN then Board:DamageSpace(SpaceDamage(%s, 1)) end end)", p3:GetString(), p3:GetString())) end
		if victim then ret:AddScript(string.format("modApi:runLater(function() modApi:runLater(function() if Board:GetTerrain(%s) == TERRAIN_MOUNTAIN then Board:DamageSpace(SpaceDamage(%s, 1)) end end) end)", p3:GetString(), p3:GetString())) end
		
		ret:AddScript(string.format("local mission = GetCurrentMission() if mission and Board:GetTerrain(%s) == TERRAIN_MOUNTAIN then mission:RemoveSpawnPoint(%s) end", p3:GetString(), p3:GetString()))
		
		if self.PushAdjacent then
			for i = DIR_START, DIR_END do
				local pushDamage = SpaceDamage(p3+DIR_VECTORS[i], 0, i)
				pushDamage.sAnimation = "airpush_"..i 
				ret:AddDamage(pushDamage)
			end
		end
	end
	
	return ret
end



Ranged_CrackRemix = Skill:new{
	Name = "Triple Rocket",
	Description = "Fire a rocket at a tile 3 tiles away or at either side of it, dealing 1 damage and pushing. Can be used up to 3 times per turn.",
	Class = "Ranged",
	Icon = "weapons/Ranged_Crack.png", 
	UpShot = "effects/shotup_tricrack.png", 
	LaunchSound = "/weapons/fireball",
	ImpactSound = "/impact/generic/explosion",
	Range = 3,
	Damage = 1,
	PowerCost = 0,
	Upgrades = 1,
	UpgradeCost = {3},
	UpgradeList = {"+1 Damage"},
	ExtraUses = 2, -- how many more times it can fire each turn after the first
	BonusShotID = "Ranged_CrackRemix",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Target = Point(2,1),
	},
}

Prime_TC_PuntRemix_A = Ranged_CrackRemix:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2,}

function Ranged_CrackRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		local center = point + DIR_VECTORS[dir] * self.Range
		for side = -1, 1 do
			local curr = center + DIR_VECTORS[(dir+1)%4] * side
			ret:push_back(curr)
		end
	end
	return ret
end

function Ranged_CrackRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local offset = p2 - p1
	local dir
	if math.abs(offset.x) > math.abs(offset.y) then
		dir = GetDirection(Point(offset.x > 0 and 1 or -1, 0))
	else
		dir = GetDirection(Point(0, offset.y > 0 and 1 or -1))
	end
	
	local damage = SpaceDamage(p2, self.Damage, dir)
	damage.sAnimation = "ExploArt1"
	
	ret:AddBounce(p1, 2)
	ret:AddArtillery(damage, self.UpShot)
	ret:AddBounce(p2, 2)
	
	-- bonus shots: after firing, the user is reactivated until its extra uses run out
	if not Board:IsTipImage() then
		ret:AddScript(string.format([[
	local mission = GetCurrentMission()
	local userID = Board:GetPawn(%s):GetId()
	mission.BonusShot = mission.BonusShot or {}
	if mission.BonusShot[userID] then
		if mission.BonusShot[userID].Turn ~= Game:GetTurnCount() then
			mission.BonusShot[userID] = nil
		elseif mission.BonusShot[userID].ExtraUses then
			mission.BonusShot[userID].ExtraUses = mission.BonusShot[userID].ExtraUses - 1
		end 
	end
	if mission.BonusShot[userID] and mission.BonusShot[userID].ExtraUses <= 0 then
		mission.BonusShot[userID] = nil					
	else
		if mission.BonusShot[userID] == nil then
			mission.BonusShot[userID] = {ExtraUses = %s, ID = %q, Turn = Game:GetTurnCount()}
		end
		Board:GetPawn(userID):SetActive(true)
		Board:GetPawn(userID):ClearUndoMove()
		Board:GetPawn(userID):SetBonusMove(Board:GetPawn(userID):GetMoveSpeed())
	end]], p1:GetString(), self.ExtraUses, self.BonusShotID))
	end
	
	return ret
end

BottlecapMech.SkillList = {"Prime_TC_PuntRemix"}
TrimissileMech.SkillList = {"Ranged_CrackRemix"}
HydrantMech.SkillList = {"Science_KO_CrackRemix"}