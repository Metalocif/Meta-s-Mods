
Brute_TC_RicochetRemix = TankDefault:new{ 
	Name = "Sonic Rocket",
	Description = "Fires a pushing projectile. Mid-flight, it produces sonic waves laterally that affect Vek nervous systems, flipping their attack directions and rendering them bloodthirsty.",
	Icon = "advanced/weapons/Brute_TC_Ricochet.png",
	Class = "Brute",
	LaunchSound = "/weapons/modified_cannons",
	Exploart = "explopush1_",
	ImpactSound = "",
	Damage = 1,
	BloodthirstAmount = 5,
	ZoneTargeting = ZONE_DIR,
	BuildingDamage = true,
	AllyDamage = true,
	Upgrades = 2,
	UpgradeCost = {3, 1},
	UpgradeList = {"+1 Damage", "Bloodthirst"},
	TipImage = {
		Unit = Point(1,3),
		Enemy = Point(1,1),
		Enemy2 = Point(3,1),
		Target = Point(1,1),
		Second_Click = Point(3,1),
	}
}

function Brute_TC_RicochetRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)

	local target = GetProjectileEnd(p1,p2,PATH_PROJECTILE)  
	local damage = SpaceDamage(target, self.Damage, dir)
	damage.sSound = "/impact/generic/ricochet"
	damage.sAnimation = self.Exploart..dir
	ret:AddProjectile(p1, damage, self.ProjectileArt, NO_DELAY)
	ret:AddDelay(0.06*p1:Manhattan(p2))
	
	ret:AddSound("/enemy/psion_attack")
	local targetFlip1 = GetProjectileEnd(p2, p2+DIR_VECTORS[(dir+1)%4], PATH_PROJECTILE)
	local targetFlip2 = GetProjectileEnd(p2, p2+DIR_VECTORS[(dir+3)%4], PATH_PROJECTILE)
	local damageFlip1 = SpaceDamage(targetFlip1, 0, DIR_FLIP)
	local damageFlip2 = SpaceDamage(targetFlip2, 0, DIR_FLIP)
	damageFlip1.iBloodthirsty = self.BloodthirstAmount
	damageFlip2.iBloodthirsty = self.BloodthirstAmount
	ret:AddProjectile(p2, damageFlip1, "effects/sonicwave", NO_DELAY)
	ret:AddProjectile(p2, damageFlip2, "effects/sonicwave", NO_DELAY)
	return ret
end

Brute_TC_RicochetRemix_A = Brute_TC_RicochetRemix:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, Exploart = "explopush2_",}
Brute_TC_RicochetRemix_B = Brute_TC_RicochetRemix:new{ UpgradeDescription = "Greatly increases how much bloodthirsty Vek will prioritize units over buildings.", BloodthirstAmount = 15, }
Brute_TC_RicochetRemix_AB = Brute_TC_RicochetRemix:new{ Damage = 2, Exploart = "explopush2_", BloodthirstAmount = 15,}


DeployUnit_Aracnoid = Pawn:new{
	Health = 1,
	DefaultTeam = TEAM_PLAYER,
	MoveSpeed = 3,
	Image = "Arachnoid",
	SkillList = { "DeployUnit_AracnoidAtk" },
	SoundLocation = "/mech/distance/arachnoid/",
	DefaultTeam = TEAM_PLAYER,
	ImpactMaterial = IMPACT_METAL,
	Corpse = false,
}
DeployUnit_AracnoidAtk = Skill:new{  
	Icon = "advanced/weapons/DeployUnit_AracnoidAtk.png",
	LaunchSound = "/weapons/arachnoidatk",
	Range = 1,
	PathSize = 1,
	Damage = 1,
	SelfDamage = DAMAGE_DEATH,
	Acid = 0,
	TipImage =  {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "DeployUnit_Aracnoid",
	}
}
function DeployUnit_AracnoidAtk:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)

	local damage = SpaceDamage(p2, self.Damage, dir)
	damage.sAnimation = "explopunch1_"..dir
	damage.iAcid = self.Acid 
	ret:AddMelee(p1, damage)
	
	ret:AddDamage(SpaceDamage(p1,self.SelfDamage))
	
	return ret
	
end

DeployUnit_AracnoidB = DeployUnit_Aracnoid:new{ SkillList = { "DeployUnit_AracnoidAtkB" },}
DeployUnit_AracnoidAtkB = DeployUnit_AracnoidAtk:new{ Acid = 1, }

--  The actual artillery weapon
Ranged_ArachnoidRemix = ArtilleryDefault:new{
	Name = "Arachnoid Implanter",
	Description = "Damage target. It will spawn a friendly robot spider when slain.",
	MyPawn = "DeployUnit_Aracnoid",  
	Class = "Ranged",
	Icon = "advanced/weapons/Ranged_Arachnoid.png",
	Projectile = "advanced/effects/shotup_deploybomb.png",
	PowerCost = 0,
	Damage = 1,
	LaunchSound = "/weapons/ranged_arachnoid",
	ImpactSound = "/impact/generic/arachnoid",
	KOSound = "/weapons/arachnoid_ko",
	Upgrades = 2,
	UpgradeCost = {2,1},
	UpgradeList = {"+1 Damage", "Acidic"},
	OnKill = "Ranged_Arachnoid_OnKill",
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy1 = Point(2,1),
		Enemy2 = Point(3,1),
		CustomEnemy = "Leaper1",
		Second_Origin = Point(2,1),
		Second_Target = Point(3,1),
		Length = 6,
	},
}
function Ranged_ArachnoidRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	
	ret:AddBounce(p1, 1)
	
	local damage = SpaceDamage(p2,self.Damage)
	damage.sAnimation = ""
	damage.bKO_Effect = Board:IsDeadly(damage, Pawn)
	if not damage.bKO_Effect then damage.iBrood = self.MyPawn end
	ret:AddArtillery(damage,self.Projectile)
	if damage.bKO_Effect then
		ret:AddAnimation(damage.loc,"Arachnoide", ANIM_NO_DELAY)
	end
	ret:AddAnimation(damage.loc, "ExploArt1", ANIM_NO_DELAY)
	ret:AddBounce(p2, 2)
	
	if Board:IsDeadly(damage, Pawn) then
		ret:AddSound(self.KOSound)
		ret:AddDelay(1.1)
		local damage = SpaceDamage(p2)
		damage.sPawn = self.MyPawn
		damage.bKO_Effect = true
		ret:AddDamage(damage)
	end
	
	return ret
end

Ranged_ArachnoidRemix_A = Ranged_ArachnoidRemix:new{
	UpgradeDescription = "Deals 1 more damage.",
	Damage = 2,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy1 = Point(2,1),
		Enemy2 = Point(3,1),
		CustomEnemy = "Digger1",
		Second_Origin = Point(2,1),
		Second_Target = Point(3,1),
		Length = 6,
	},
}

Ranged_ArachnoidRemix_B = Ranged_ArachnoidRemix:new{
	UpgradeDescription = "Adds Acid to the attack of the Arachnoid.",
	MyPawn = "DeployUnit_AracnoidB",
}

Ranged_ArachnoidRemix_AB = Ranged_ArachnoidRemix:new{
	Damage = 2,
	MyPawn = "DeployUnit_AracnoidB",
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy1 = Point(2,1),
		Enemy2 = Point(3,1),
		CustomEnemy = "Digger1",
		Second_Origin = Point(2,1),
		Second_Target = Point(3,1),
		Length = 6,
	},
}



Science_MassShiftRemix = Skill:new{
	Name = "Paradigm Shift",
	Description = "Target unit becomes targeted, making it more attractive to hit for Vek. All Vek within 3 tiles, if possible, retarget their weapons at it.",
	Class = "Science",
	Icon = "advanced/weapons/Science_MassShift.png",
	LaunchSound = "/weapons/mass_shift",
	Damage = 0,
	PathSize = 1,
	PowerCost = 0,
	Limited = 0,
	TargetAmount = 5,
	Area = 3,
	Upgrades = 2,
	UpgradeCost = { 1, 2 },
	UpgradeList = { "More targeted", "+1 Area"},
	TipImage = StandardTips.Ranged,
}

function Science_MassShiftRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 2, 7 do
			local curr = point + DIR_VECTORS[dir] * i
			if Board:GetPawn(curr) then ret:push_back(curr) end
		end
	end
	return ret
end
	
function Science_MassShiftRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	
	local damage = SpaceDamage(p2)
	damage.iTargeted = self.TargetAmount
	ret:AddArtillery(p1, damage, "advanced/effects/shotup_swapother.png", PROJ_DELAY)
	
	local tiles = extract_table(general_DiamondTarget(p2, self.Area))
	for k = 1, #tiles do
		local pawn = Board:GetPawn(tiles[k])
		if pawn and pawn:GetTeam() == TEAM_ENEMY and pawn:GetWeaponCount() >= 1 then
			local weapon = pawn:GetQueuedWeapon() or pawn:GetEquippedWeapons()[1]
			local targetArea = _G[weapon]:GetTargetArea(tiles[k])
			LOG(pawn:GetType().." ".. #extract_table(targetArea))
			for _, point in ipairs(extract_table(targetArea)) do
				if point == p2 then
					local marker = SpaceDamage(tiles[k], 0, DIR_FLIP)
					marker.sImageMark = "combat/icons/icon_mind_glow.png"
					ret:AddDamage(marker)
					ret:AddScript(string.format("Board:GetPawn(%s):FireWeapon(%s, Board:GetPawn(%s):GetQueuedWeaponId())", pawn:GetId(), p2:GetString(), pawn:GetId()))
				end
			end
		end
	end
	return ret
end

Science_MassShiftRemix_A = Science_MassShiftRemix:new{ UpgradeDescription = "Greatly increases how much Vek will prefer to hit the target.", TargetAmount = 15}
Science_MassShiftRemix_B = Science_MassShiftRemix:new{ UpgradeDescription = "Affects all Vek within 4 tiles of the target.", Area = 4}
Science_MassShiftRemix_AB = Science_MassShiftRemix:new{ TargetAmount = 15, Area = 4 }

BulkMech.SkillList = {"Brute_TC_RicochetRemix"}
ScorpioMech.SkillList = {"Ranged_ArachnoidRemix"}
FourwayMech.SkillList = {"Science_MassShiftRemix"}