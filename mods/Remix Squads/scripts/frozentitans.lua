ANIMS.icerock1 = 	ANIMS.BaseUnit:new{ Image = "units/player/icerock.png", PosX = -18, PosY = -6, NumFrames=1, Height=1 }
ANIMS.icerock1a = 	ANIMS.BaseUnit:new{ Image = "units/player/icerock.png", PosX = -18, PosY = -6, NumFrames=1, Height=1 }
ANIMS.icerock1e = 	ANIMS.BaseUnit:new{ Image = "units/player/icerock_e.png", PosX = -23, PosY = 2, NumFrames = 6, Time = 0.07, Loop = false, Height=1 }
ANIMS.icerock1d = 	ANIMS.BaseUnit:new{ Image = "units/player/icerock_d.png", PosX = -34, PosY = -9, NumFrames = 13, Time = 0.09, Loop = false, Height = 1}

IceRock = {
	Name = "Glacier",
	Health = 1,
	Neutral = true,
	MoveSpeed = 0,
	Image = "icerock1",
	SoundLocation = "/support/rock/",
	IsPortrait = false,
	DefaultTeam = TEAM_NONE,
	ImpactMaterial = IMPACT_ROCK,
}
AddPawn("IceRock")

Prime_ShieldBashRemix = Skill:new{  
	Name = "Ice Rampart",
	Description = "Spawns glaciers on several tiles in a row. If a pawn is present, damage and chill it instead.",
	Icon = "weapons/prime_shieldbash.png",
	LaunchSound = "/weapons/shield_bash",
	Range = 3,
	Damage = 1,
	Upgrades = 2,
	UpgradeCost = { 1 , 2 },
	UpgradeList = { "+1 Range", "+1 Damage" },
	CustomTipImage = "Prime_Shield_Bash_Tip"
}

Prime_ShieldBashRemix_A = Prime_ShieldBashRemix:new{ UpgradeDescription = "Can hit one more tile.", Range = 4,}
Prime_ShieldBashRemix_B = Prime_ShieldBashRemix:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Prime_ShieldBashRemix_AB = Prime_ShieldBashRemix:new{ Range = 4, Damage = 2,}

function Prime_ShieldBashRemix:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 1, self.Range do
			ret:push_back(point+DIR_VECTORS[dir]*i)
		end
	end
	return ret
end

function Prime_ShieldBashRemix:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	
	for i = 2, p1:Manhattan(p2) do
		local curr = p1 + DIR_VECTORS[dir]*i
		local damage = SpaceDamage(curr, self.Damage, DIR_FLIP)
		if Board:GetPawn(curr) then
			damage.iChill = 1
			damage.sAnimation = "icerock1d"
		elseif not Board:IsBlocked(curr, PATH_GROUND) then
			damage.sPawn = "IceRock"
			damage.iDamage = 0
			-- damage.sImageMark = "units/player/icerock.png"
		end
		ret:AddDamage(damage)
		ret:AddBounce(curr, self.Damage)
		ret:AddDelay(0.2)
	end
	return ret
end



Ranged_IceRemix = ArtilleryDefault:new{-- LineArtillery:new{
	Name = "Ice Shot",
	Description = "Freeze a target and the user. If this hits a glacier, this effect chains through all adjacent glaciers, chilling adjacent pawns.",
	Class = "Ranged",
	Icon = "weapons/ranged_ice.png",
	Sound = "",
	ArtilleryStart = 2,
	ArtillerySize = 8,
	Explosion = "ExplIce1",
	PowerCost = 1, --AE Change
	Damage = 0,
	SelfFreeze = 1,
	LaunchSound = "/weapons/ice_throw",
	ImpactSound = "/impact/generic/ice",
	Push = false,
	Upgrades = 0,
	--UpgradeCost = {2},
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Target = Point(2,1)
	}
}
					
function Ranged_IceRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	
	ret:AddBounce(p1, 1)
	
	if self.SelfFreeze == 1 then
		damage = SpaceDamage(p1, 0)
		damage.iFrozen = EFFECT_CREATE
		ret:AddDamage(damage)
	end
	
	local damage = SpaceDamage(p2, self.Damage)
	damage.iFrozen = EFFECT_CREATE
	ret:AddArtillery(damage,"effects/shotup_ice.png")
	
	ret:AddBounce(p2, 2)
	local hit = Board:GetPawn(p2)
	if hit and hit:GetType() == "IceRock" then
		local queue = { p2 }
		local seen = { [p2.x + p2.y * 8] = true }
		local head = 1
		while queue[head] do
			local curr = queue[head]
			head = head + 1
			for dir = DIR_START, DIR_END do
				local adj = curr + DIR_VECTORS[dir]
				local pawn = Board:IsValid(adj) and Board:GetPawn(adj)
				if pawn and not seen[adj.x + adj.y * 8] then
					seen[adj.x + adj.y * 8] = true
					local effect = SpaceDamage(adj, 0)
					if pawn:GetType() == "IceRock" then
						effect.iFrozen = EFFECT_CREATE
						table.insert(queue, adj)
					else
						effect.iChill = 1
					end
					ret:AddDamage(effect)
					ret:AddDelay(0.1)
				end
			end
		end
	end
	
	return ret
end


Brute_MirrorshotRemix = TankDefault:new{
	Name = "Janus Cannon",
	Description = "Fire a pushing damaging projectile in one direction and a pulling healing projectile in the opposite direction. Pierces through frozen tiles, pawns, and glaciers; if it does, the projectile chills.",
	Class = "Brute",
	Icon = "weapons/brute_mirror.png",
	Sound = "/general/combat/explode_small",
	Damage = 1,
	BackShot = 1,
	Push = 1,
	PowerCost = 0, --AE Change
	Upgrades = 2,
	UpgradeCost = {1,3},
	UpgradeList = { "+1 Damage", "+1 Damage" },
	LaunchSound = "/weapons/mirror_shot",
	ImpactSound = "/impact/generic/explosion",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(1,2),
		Enemy2 = Point(4,2),
		Target = Point(1,2)
	}
}

function Brute_MirrorshotRemix:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	for i = 0, 2, 2 do
		local chill = false
		local target = p1+DIR_VECTORS[(direction+i)%4]
		if Board:IsValid(target) then
			for k = 1, 7 do
				local curr = p1 + DIR_VECTORS[(direction+i)%4] * k
				if ((Board:GetPawn(curr) and (Board:GetPawn(curr):GetType() == "IceRock" or Board:GetPawn(curr):IsFrozen())) or 
				   ((Board:GetTerrain(curr) == TERRAIN_BUILDING or Board:GetTerrain(curr) == TERRAIN_MOUNTAIN) and Board:IsFrozen(curr))) and
				   Board:IsValid(target+DIR_VECTORS[(direction+i)%4]) then
				   -- pierce through frozen pawns, glaciers, frozen terrain; only chill if there is a tile after
					chill = true
				elseif Board:IsBlocked(curr, PATH_PROJECTILE) or not Board:IsValid(target+DIR_VECTORS[(direction+i)%4]) then
					break
				end
				target = target+DIR_VECTORS[(direction+i)%4]
			end
			local damage = SpaceDamage(target, self.Damage * (1-i), direction)
			if chill then damage.iChill = 1 end
			ret:AddProjectile(p1, damage, "effects/shot_mechtank", NO_DELAY)
		end
	end
	return ret
end

Brute_MirrorshotRemix_A = Brute_MirrorshotRemix:new{ Damage = 2, UpgradeDescription = "Deals 1 more damage.", }
Brute_MirrorshotRemix_B = Brute_MirrorshotRemix:new{ Damage = 2, UpgradeDescription = "Deals 1 more damage.", }
Brute_MirrorshotRemix_AB = Brute_MirrorshotRemix:new{ Damage = 3, Explo = "explopush2_",}


GuardMech.SkillList = {"Prime_ShieldBashRemix"}
MirrorMech.SkillList = {"Brute_MirrorshotRemix"}
IceMech.SkillList = {"Ranged_IceRemix"}