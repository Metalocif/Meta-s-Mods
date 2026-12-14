ANIMS.speedring_0 = Animation:new{ 	
	Image = "effects/speedring_U.png",
	PosX = -10, PosY = -4,
	NumFrames = 3,
	Time = 0.1,
	Loop = false,
}
ANIMS.speedring_1 = Animation:new{ 	
	Image = "effects/speedring_R.png",
	PosX = -10, PosY = 4,
	NumFrames = 3,
	Time = 0.1,
	Loop = false,
}
ANIMS.speedring_2 = Animation:new{ 	
	Image = "effects/speedring_D.png",
	PosX = -30, PosY = 4,
	NumFrames = 3,
	Time = 0.1,
	Loop = false,
}
ANIMS.speedring_3 = Animation:new{ 	
	Image = "effects/speedring_L.png",
	PosX = -30, PosY = -4,
	NumFrames = 3,
	Time = 0.1,
	Loop = false,
}

Brute_PierceShotRemix = TankDefault:new{ 
	Name = "Phase Cannon",
	Description = "Fires a projectile that phases through any number of targets. Increases damage by the number of units pierced.",
	OnKill = "Push Sides",
	Class = "Brute",
	Icon = "advanced/weapons/Brute_PierceShot.png",
	LaunchSound = "/weapons/pierce_shot",
	ImpactSound = "/impact/generic/explosion",
	ProjectileArt = "effects/shot_pierce",
	Damage = 1,
	BuildingDamage = true,
	FriendlyDamage = true,
	Upgrades = 2,
	UpgradeCost = {2, 2},
	UpgradeList = {"+1 Damage", "+1 Damage"},
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,3),
		Enemy2 = Point(2,1),
		Target = Point(2,3)
	}
}

function Brute_PierceShotRemix:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 1, 8 do
			local curr = p1 + DIR_VECTORS[dir] * i
			if not Board:IsValid(curr) then break end
			ret:push_back(curr)
		end
	end
	return ret
end


function Brute_PierceShotRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local user = Board:GetPawn(p1)
	if not user then return ret end
	local dir = GetDirection(p2 - p1)
	local last = p1
	local pierced = 0
	for i = 1, p1:Manhattan(p2)-1 do
		local curr = p1 + DIR_VECTORS[dir] * i
		if not Board:IsValid(curr) then break end
		if Board:GetPawn(curr) then pierced = pierced + 1 end
	end
	local damage = SpaceDamage(p2, self.Damage + pierced)
	damage.sAnimation = "ExploArt2"
	if Board:IsDeadly(damage, user) then damage.bKO_Effect = true end
	ret:AddProjectile(p1, damage, self.ProjectileArt, NO_DELAY)
	for i = 1, p1:Manhattan(p2)-1 do
		local curr = p1 + DIR_VECTORS[dir] * i
		ret:AddAnimation(curr, "speedring_"..dir, ANIM_NO_DELAY)
		ret:AddDelay(0.06)
	end
	if damage.bKO_Effect then
		local push1 = SpaceDamage(p2+DIR_VECTORS[(dir+1)%4])
		push1.sAnimation = "airpush_"..(dir+1)%4
		ret:AddDamage(push1)
		local push2 = SpaceDamage(p2+DIR_VECTORS[(dir-1)%4])
		push2.sAnimation = "airpush_"..(dir-1)%4
		ret:AddDamage(push2)
	end
	return ret
end

Brute_PierceShotRemix_A = Brute_PierceShotRemix:new{ Damage = 2,}
Brute_PierceShotRemix_B = Brute_PierceShotRemix:new{ Damage = 2,}
Brute_PierceShotRemix_AB = Brute_PierceShotRemix:new{ Damage = 3,}


DeployUnit_Bomby = Pawn:new{
	Health = 1,
	MoveSpeed = 3,
	Image = "Bombling",
	TempUnit = true,
	SkillList = { },
	SoundLocation = "/mech/distance/bombling/",
	DefaultTeam = TEAM_PLAYER,
	ImpactMaterial = IMPACT_METAL,
	Corpse = false,
	Explodes = true,
}

-- - Launch the Bombling
Ranged_DeployBombRemix = Deployable:new{
	Name = "Bomb Controller",
	Description = "Either deploy or kill a bombling. Bomblings explode on death. Can be used several times per turn.",
	Deployed = "DeployUnit_Bomby",
	Icon = "advanced/weapons/Ranged_DeployBomb.png",
	Projectile = "advanced/effects/shotup_bombling.png",
	Class = "Ranged",
	PowerCost = 0,
	PushAdj = false,
	Limited = 0,
	Damage = 1,
	ExtraUses = 2, -- how many more times it can fire each turn after the first
	BonusShotID = "Ranged_DeployBombRemix",
	LaunchSound = "/weapons/bombling_throw",
	ImpactSound = "/impact/generic/bombling_land",
	Upgrades = 2,
	UpgradeCost = {2, 3},
	UpgradeList = {"+1 Use", "+1 Use"},
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy = Point(2,0),
		Enemy2 = Point(3,1),
		Second_Origin = Point(2,1),
		Second_Target = Point(2,1),
	},
}
Ranged_DeployBombRemix_A=Ranged_DeployBombRemix:new{ UpgradeDescription = "Can be used one more time each turn.", ExtraUses = 3, }
Ranged_DeployBombRemix_B=Ranged_DeployBombRemix:new{ UpgradeDescription = "Can be used one more time each turn.", ExtraUses = 3, }
Ranged_DeployBombRemix_AB=Ranged_DeployBombRemix:new{ ExtraUses = 4 }

function Ranged_DeployBombRemix:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 2, 8 do
			local curr = p1 + DIR_VECTORS[dir] * i
			if not Board:IsValid(curr) then break end
			if not Board:IsBlocked(curr, PATH_GROUND) then ret:push_back(curr) end
		end
	end
	for i = 0, 7 do
		for j = 0, 7 do
			local pawn = Board:GetPawn(Point(i, j))
			if (pawn and pawn:GetType() == self.Deployed) then ret:push_back(Point(i, j)) end
		end
	end
	return ret
end

function Ranged_DeployBombRemix:GetSkillEffect(p1, p2)	
	local ret = SkillEffect()	
	ret:AddBounce(p1, 2)
	local pawn = Board:GetPawn(p2)
	if pawn and pawn:GetType() == self.Deployed then
		ret:AddDamage(SpaceDamage(p2, DAMAGE_DEATH))
	else
		local damage = SpaceDamage(p2, 0)
		damage.sPawn = self.Deployed
		ret:AddArtillery(damage, self.Projectile)
		ret:AddBounce(p2, 3)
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

Science_TC_SwapOtherRemix = Skill:new{
	Name = "Force Control",
	Description = "Force an adjacent unit to swap attack directions with any other unit. Exchange their health amounts.",
	Class = "Science",
	Icon = "advanced/weapons/Science_TC_SwapOther.png",
	LaunchSound = "/weapons/enhanced_tractor",
	ImpactSound = "/weapons/force_swap",
	TwoClick = true,
	Range = 1,
	Acid = false,
	Heal = false,
	Hurt = false,
	UpShot = "advanced/effects/shotup_swapother.png",
	Damage = 0,
	PowerCost = 1,
	Upgrades = 2,
	UpgradeCost = { 1, 2 },
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy = Point(2,2),
		Friendly = Point(3,1),
		Second_Click = Point(3,1),
		Length = 7,
	},
}

function Science_TC_SwapOtherRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for range = 1, self.Range do
			local curr = point + DIR_VECTORS[dir]*range
			--if (Board:IsPawnSpace(curr) and not Board:GetPawn(curr):IsGuarding())
				--then --or not Board:IsBlocked(curr, PATH_FLYER) then
				ret:push_back(curr)
			--end
		end
	end
	
	return ret
end


function Science_TC_SwapOtherRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, 0)
	if not Board:IsPawnSpace(p2) then 
		damage.sImageMark = "advanced/combat/icons/icon_x_glow.png"
	elseif Board:GetPawn(p2):IsGuarding() then
		damage.sImageMark = "combat/icons/icon_guard_glow.png"
	else
		damage.sImageMark = "advanced/combat/icons/icon_teleport_glow.png"
	end
	ret:AddDamage(damage)
	if Board:IsPawnSpace(p2) and not Board:GetPawn(p2):IsGuarding() then
		for i = 0, 7 do
			for j = 0, 7  do
				local point = Point(i,j) -- DIR_LEFT
				if (Board:IsPawnSpace(point) and Board:GetPawn(point):IsGuarding()) and point ~= p2 and point ~= p1 then
					local damage2 = SpaceDamage(point, 0)
					damage2.sImageMark = "combat/icons/icon_guard_glow.png"
					ret:AddDamage(damage2)
				end
			end
		end
	end
	return ret
end	

function Science_TC_SwapOtherRemix:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	if not Board:IsPawnSpace(p2) then return ret end
	local board_size = Board:GetSize()
	for i = 0, 7 do
		for j = 0, 7  do
			local point = Point(i,j) -- DIR_LEFT
			if (Board:IsPawnSpace(point) and not Board:GetPawn(point):IsGuarding()) and point ~= p2 and point ~= p1 then
				ret:push_back(point)
			end
		end
	end
	return ret
end

function Science_TC_SwapOtherRemix:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local pawn1 = Board:GetPawn(p2)
	local pawn2 = Board:GetPawn(p3)
	if not pawn1 or not pawn2 then return ret end
	
	local first_damage = SpaceDamage(p2,0)
	first_damage.bHidePath = true
	ret:AddArtillery(first_damage, self.UpShot, NO_DELAY)
	local second_damage = SpaceDamage(p3,0)
	second_damage.bHidePath = true
	ret:AddArtillery(second_damage, self.UpShot)  --fire artillery
	
	-- exchange health amounts (a unit can't end up above its own max health)
	local health1 = math.min(pawn2:GetHealth(), pawn1:GetMaxHealth())
	local health2 = math.min(pawn1:GetHealth(), pawn2:GetMaxHealth())
	
	if Board:IsTipImage() then
		ret:AddDamage(SpaceDamage(p2, pawn1:GetHealth() - health1))
		ret:AddDamage(SpaceDamage(p3, pawn2:GetHealth() - health2))
	else
		ret:AddScript(string.format("Board:GetPawn(%s):SetHealth(%s, %s)", pawn1:GetId(), health1, pawn1:GetMaxHealth()))
		ret:AddScript(string.format("Board:GetPawn(%s):SetHealth(%s, %s)", pawn2:GetId(), health2, pawn2:GetMaxHealth()))
		
		-- swap attack directions, keeping each attack's own distance and weapon
		-- (only if both units are attacking, and neither is targeting its own tile)
		local queued1 = pawn1:GetQueuedTarget()
		local queued2 = pawn2:GetQueuedTarget()
		if queued1 ~= Point(-1, -1) and queued2 ~= Point(-1, -1) and queued1 ~= p2 and queued2 ~= p3 then
			local dir1 = GetDirection(queued1 - p2)
			local dir2 = GetDirection(queued2 - p3)
			local dist1 = queued1:Manhattan(p2)
			local dist2 = queued2:Manhattan(p3)
			
			ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", pawn1:GetId()))
			ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", pawn2:GetId()))
			local target1 = p2 + DIR_VECTORS[dir2] * dist1
			local target2 = p3 + DIR_VECTORS[dir1] * dist2
			
			local arrows = {"arrow_off_up.png", "arrow_off_right.png", "arrow_off_down.png", "arrow_off_left.png",}
			local mark = SpaceDamage(p2, 0)
			mark.sImageMark = "combat/"..arrows[dir2+1]
			ret:AddDamage(mark)
			mark.loc = p3
			mark.sImageMark = "combat/"..arrows[dir1+1]
			ret:AddDamage(mark)
			
			ret:AddScript(string.format("Board:GetPawn(%s):FireWeapon(%s, %s)", pawn1:GetId(), target1:GetString(), pawn1:GetQueuedWeaponId()))
			ret:AddScript(string.format("Board:GetPawn(%s):FireWeapon(%s, %s)", pawn2:GetId(), target2:GetString(), pawn2:GetQueuedWeaponId()))
			if not Board:IsValid(target1) then ret:AddScript(string.format("Board:AddAlert(%s, %q)", p2:GetString(), "Attack Cancelled")) end
			if not Board:IsValid(target2) then ret:AddScript(string.format("Board:AddAlert(%s, %q)", p3:GetString(), "Attack Cancelled")) end
		end
	end
	
	return ret
end	

Science_TC_SwapOtherRemix_A = Science_TC_SwapOtherRemix:new{
	Heal = true,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy = Point(2,2),
		Friendly_Damaged = Point(3,1),
		Second_Click = Point(3,1),
		Length = 7,
	},
}

Science_TC_SwapOtherRemix_B = Science_TC_SwapOtherRemix:new{
	Hurt = true,
}

Science_TC_SwapOtherRemix_AB = Science_TC_SwapOtherRemix:new{
	Heal = true,
	Hurt = true,
	Heal = true,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy = Point(2,2),
		Friendly_Damaged = Point(3,1),
		Second_Click = Point(3,1),
		Length = 7,
	},
}

PierceMech.SkillList = {"Brute_PierceShotRemix"}
BomblingMech.SkillList = {"Ranged_DeployBombRemix"}
ExchangeMech.SkillList = {"Science_TC_SwapOtherRemix"}

--Overrides movement to replace bonus move with a bonus shot.
local oldMove = Move.GetTargetArea
function Move:GetTargetArea(p, ...)
	local mover = Board:GetPawn(p)
	local mission = GetCurrentMission()
	if mover and mission then
		mission.BonusShot = mission.BonusShot or {}
		if mission.BonusShot[mover:GetId()] and mission.BonusShot[mover:GetId()].Turn == Game:GetTurnCount() then
			return _G[mission.BonusShot[mover:GetId()].ID]:GetTargetArea(p)
		end
	end
	return oldMove(self, p, ...)
end

local oldMove = Move.GetSkillEffect
function Move:GetSkillEffect(p1, p2, ...)
	local mover = Board:GetPawn(p1)
	local mission = GetCurrentMission()
	if mover and mission then
		mission.BonusShot = mission.BonusShot or {}
		if mission.BonusShot[mover:GetId()] and mission.BonusShot[mover:GetId()].Turn == Game:GetTurnCount() then
			return _G[mission.BonusShot[mover:GetId()].ID]:GetSkillEffect(p1, p2, ...)
		end
	end
	return oldMove(self, p1, p2, ...)
end