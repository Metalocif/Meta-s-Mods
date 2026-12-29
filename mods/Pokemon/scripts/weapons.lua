local resourcePath = mod_loader.mods[modApi.currentMod].resourcePath
local artilleryArc = require(mod_loader.mods.meta_mods.scriptPath.."libs/artilleryArc")
local weaponArmed = require(mod_loader.mods.meta_mods.scriptPath.."libs/weaponArmed")
-- local weaponPreview = require(mod_loader.mods.meta_mods.scriptPath.."libs/weaponPreview")
local customAnim = require(mod_loader.mods.meta_mods.scriptPath.."libs/customAnim")
require(mod_loader.mods.meta_mods.scriptPath.."libs/status")

modApi:appendAssets("img/weapons/", "img/weapons/")
modApi:appendAssets("img/effects/", "img/effects/")
modApi:appendAssets("img/combat/", "img/combat/")


local tiles = {
	"tile_normal.png",
	"tile_electric.png",
	"tile_fairy.png",
	"tile_fire.png",
	"tile_grass.png",
	"tile_ground.png",
	"tile_ice.png",
	"tile_poison.png",
	"tile_water.png",
	"tile_fighting.png",
	"tile_flying.png",
	"tile_bug.png",
	"tile_dragon.png",
	"tile_ghost.png",
	"tile_dark.png",
	"tile_steel.png",
	"tile_rock.png",
}
for _, tile in ipairs(tiles) do
	Location["effects/"..tile] = Point(-27,3)
end

local effects = {
	"laser_hyperbeam_R.png",
	"laser_hyperbeam_R1.png",
	"laser_hyperbeam_R2.png",
	-- "laser_hyperbeam_start.png",
	"laser_hyperbeam_U.png",
	"laser_hyperbeam_U1.png",
	"laser_hyperbeam_U2.png",
}
for _, effect in ipairs(effects) do
	Location["effects/"..effect] = Point(-12,3)
end
local effects = {
	"laser_solarbeam_R.png",
	"laser_solarbeam_R1.png",
	"laser_solarbeam_R2.png",
	-- "laser_solarbeam_start.png",
	"laser_solarbeam_U.png",
	"laser_solarbeam_U1.png",
	"laser_solarbeam_U2.png",
}
for _, effect in ipairs(effects) do
	Location["effects/"..effect] = Point(-12,3)
end
local effects = {
	"waterlaser_R.png",
	"waterlaser_R1.png",
	"waterlaser_R2.png",
	-- "waterlaser_start.png",
	"waterlaser_U.png",
	"waterlaser_U1.png",
	"waterlaser_U2.png",
}
for _, effect in ipairs(effects) do
	Location["effects/"..effect] = Point(-12,3)
end
local effects = {
	"vinewhiplaser_R.png",
	"vinewhiplaser_R1.png",
	"vinewhiplaser_R2.png",
	-- "vinewhiplaser_start.png",
	"vinewhiplaser_U.png",
	"vinewhiplaser_U1.png",
	"vinewhiplaser_U2.png",
}
for _, effect in ipairs(effects) do
	Location["effects/"..effect] = Point(-12,3)
end
local effects = {
	"laser_SpatialRift_R.png",
	"laser_SpatialRift_R1.png",
	"laser_SpatialRift_R2.png",
	-- "laser_SpatialRift_start.png",
	"laser_SpatialRift_U.png",
	"laser_SpatialRift_U1.png",
	"laser_SpatialRift_U2.png",
}
for _, effect in ipairs(effects) do
	Location["effects/"..effect] = Point(-12,3)
end

ANIMS.evolutionAnim = Animation:new{ 	
	Image = "effects/evolution.png",
	PosX = -10, PosY = -5,
	NumFrames = 4,
	Time = 0.2,
	Loop = false,
	Frames = {0, 1, 2, 3, 2, 1, 0}
}

ANIMS.roaroftimeAnim = Animation:new{ 	
	Image = "effects/roaroftime.png",
	PosX = -50, PosY = -40,
	NumFrames = 18,
	Time = 0.1,
	Loop = false,
}
ANIMS.spatialriftAnim = Animation:new{ 	
	Image = "effects/SpatialRift.png",
	PosX = -30, PosY = -30,
	NumFrames = 10,
	Time = 0.1,
	Loop = false,
}

ANIMS.confusionAnim = Animation:new{ 	
	Image = "effects/confusion.png",
	PosX = -10, PosY = -5,
	NumFrames = 8,
	Time = 0.1,
	Loop = false,
}
ANIMS.twisterAnim = Animation:new{ 	
	Image = "effects/twister.png",
	PosX = -10, PosY = -5,
	NumFrames = 5,
	Time = 0.1,
	Loop = false,
}
ANIMS.boomAnim = Animation:new{ 	
	Image = "effects/simpleBoom.png",
	PosX = -33, PosY = -10,
	NumFrames = 5,
	Time = 0.15,
	Loop = false,
}
ANIMS.bigBoomAnim = Animation:new{ 	
	Image = "effects/hugeexplosion.png",
	PosX = -35, PosY = -20,
	NumFrames = 9,
	Time = 0.1,
	Loop = false,
}

ANIMS.darkpulseAnim = Animation:new{Image = "effects/darkpulse.png",NumFrames = 8,Time = 0.1,PosX = -32,PosY = -20}
ANIMS.explo_viridian = Animation:new{Image = "effects/explo_viridian.png",NumFrames = 8,Time = 0.06,PosX = -22,PosY = 1}
ANIMS.explo_gold = Animation:new{Image = "effects/explo_gold.png",NumFrames = 8,Time = 0.06,PosX = -12,PosY = 1}
ANIMS.moonblastAnim = Animation:new{
	Image = "effects/moonblastanim.png",
	NumFrames = 3,
	Frames = {2, 1, 0, 0, 0, 0, 1, 2},
	Time = 0.1,
	PosX = -27,
	PosY = -15
}
ANIMS.petalblizzardAnim = Animation:new{Image = "effects/petalblizzardanim.png",NumFrames = 5,Time = 0.1,PosX = -42,PosY = -30}

ANIMS.clockAnim = Animation:new{
	Image = "effects/clockanim.png",
	NumFrames = 12,
	Frames = {0,1,2,3,4,5,6,7,8,9,10,11,0,1,2,3,4,5,6,7,8,9,10,11,1,3,5,7,9,11,2,5,8,11,3,7,11,5,11},
	Time = 0.06,
	PosX = -32,
	PosY = -32
}
ANIMS.clockAnimRev = Animation:new{
	Image = "effects/clockanim.png",
	NumFrames = 12,
	-- Frames = {0,11,10,9,8,7,6,5,4,3,2,1,0,11,10,9,8,7,6,5,4,3,2,1,11,9,7,5,3,1,10,7,4,1,9,5,1,7,1},
	Frames = {0,1,2,3,4,5,6,7,8,9,10,11,0,0,1,1,2,2,3,3,4,4,4,5,5,5,6,6,6,6,7,7,7,7,7,7,7,7,7,6,6,6,6,5,5,5,4,4,4,3,3,2,2,1,1,0,0,11,10,9,8,7,6,5,4,3,2,1,0},
	Time = 0.06,
	PosX = -32,
	PosY = -32
}
ANIMS.wormholeAnim = Animation:new{
	Image = "effects/wormhole.png",
	NumFrames = 8,
	Time = 0.1,
	PosX = -64,
	PosY = -64
}

local a = ANIMS

a.bite_0 = a.explopunch1_0:new{ Image = "effects/bite_0.png", NumFrames = 5, PosX = -19, PosY = -5 }
a.bite_1 = a.explopunch1_1:new{ Image = "effects/bite_1.png", NumFrames = 5, PosX = -14, PosY = -2,  }
a.bite_2 = a.explopunch1_2:new{ Image = "effects/bite_2.png", NumFrames = 5, PosX = -10, PosY = -2,  }
a.bite_3 = a.explopunch1_3:new{ Image = "effects/bite_3.png", NumFrames = 5, PosX = -7, PosY = -5 }

a.metalclawanim_0 = a.explopunch1_0:new{ Image = "effects/metalclaw_D.png", NumFrames = 6, PosX = -19, PosY = -15 }
a.metalclawanim_1 = a.explopunch1_1:new{ Image = "effects/metalclaw_R.png", NumFrames = 6, PosX = -20, PosY = -12 }

a.metalpunch1_0 = a.explopunch1_0:new{ Image = "effects/metalpunch1_U.png", Time = 0.03}
a.metalpunch1_1 = a.explopunch1_1:new{ Image = "effects/metalpunch1_R.png", Time = 0.03}
a.metalpunch1_2 = a.explopunch1_2:new{ Image = "effects/metalpunch1_D.png", Time = 0.03}
a.metalpunch1_3 = a.explopunch1_3:new{ Image = "effects/metalpunch1_L.png", Time = 0.03}

a.metalpunch2_0 = a.explopunch1_0:new{ Image = "effects/metalpunch2_U.png", Time = 0.03}
a.metalpunch2_1 = a.explopunch1_1:new{ Image = "effects/metalpunch2_R.png", Time = 0.03}
a.metalpunch2_2 = a.explopunch1_2:new{ Image = "effects/metalpunch2_D.png", Time = 0.03}
a.metalpunch2_3 = a.explopunch1_3:new{ Image = "effects/metalpunch2_L.png", Time = 0.03}

a.alienwhip0_0 = Animation:new{Image = "effects/alienwhip0_U.png",NumFrames = 6,Time = 0.07,PosX = -46,PosY = -7}
a.alienwhip1_0 = Animation:new{Image = "effects/alienwhip1_U.png",NumFrames = 6,Time = 0.07,PosX = -46,PosY = -7}
a.alienwhip2_0 = Animation:new{Image = "effects/alienwhip2_U.png",NumFrames = 6,Time = 0.07,PosX = -46,PosY = -7}
a.alienwhip3_0 = Animation:new{Image = "effects/alienwhip3_U.png",NumFrames = 6,Time = 0.07,PosX = -46,PosY = -7}

a.alienwhip0_1 = Animation:new{Image = "effects/alienwhip0_R.png",NumFrames = 6,Time = 0.07,PosX = -42,PosY = -27}
a.alienwhip1_1 = Animation:new{Image = "effects/alienwhip1_R.png",NumFrames = 6,Time = 0.07,PosX = -42,PosY = -27}
a.alienwhip2_1 = Animation:new{Image = "effects/alienwhip2_R.png",NumFrames = 6,Time = 0.07,PosX = -42,PosY = -27}
a.alienwhip3_1 = Animation:new{Image = "effects/alienwhip3_R.png",NumFrames = 6,Time = 0.07,PosX = -42,PosY = -27}

a.alienwhip0_2 = Animation:new{Image = "effects/alienwhip0_D.png",NumFrames = 6,Time = 0.07,PosX = -22,PosY = -22}
a.alienwhip1_2 = Animation:new{Image = "effects/alienwhip1_D.png",NumFrames = 6,Time = 0.07,PosX = -22,PosY = -22}
a.alienwhip2_2 = Animation:new{Image = "effects/alienwhip2_D.png",NumFrames = 6,Time = 0.07,PosX = -22,PosY = -22}
a.alienwhip3_2 = Animation:new{Image = "effects/alienwhip3_D.png",NumFrames = 6,Time = 0.07,PosX = -22,PosY = -22}

a.alienwhip0_3 = Animation:new{Image = "effects/alienwhip0_L.png",NumFrames = 6,Time = 0.07,PosX = -18,PosY = -8}
a.alienwhip1_3 = Animation:new{Image = "effects/alienwhip1_L.png",NumFrames = 6,Time = 0.07,PosX = -18,PosY = -8}
a.alienwhip2_3 = Animation:new{Image = "effects/alienwhip2_L.png",NumFrames = 6,Time = 0.07,PosX = -18,PosY = -8}
a.alienwhip3_3 = Animation:new{Image = "effects/alienwhip3_L.png",NumFrames = 6,Time = 0.07,PosX = -18,PosY = -8}

a.psychocut_0 = Animation:new{Image = "effects/psychocut_U.png",NumFrames = 6,Time = 0.07,PosX = -46,PosY = -7}
a.psychocut_1 = Animation:new{Image = "effects/psychocut_R.png",NumFrames = 6,Time = 0.07,PosX = -42,PosY = -27}
a.psychocut_2 = Animation:new{Image = "effects/psychocut_D.png",NumFrames = 6,Time = 0.07,PosX = -22,PosY = -22}
a.psychocut_3 = Animation:new{Image = "effects/psychocut_L.png",NumFrames = 6,Time = 0.07,PosX = -18,PosY = -8}

a.sacredswordanim_0 = a.explosmash_0:new{Image = "effects/smash_U.png",NumFrames = 13,Time = 0.07,PosX = -35,PosY = -11,Frames={0,1,2}}
a.sacredswordanim_1 = a.explosmash_1:new{Image = "effects/smash_R.png",NumFrames = 13,Time = 0.07,PosX = -24,PosY = -18,Frames={0,1,2}}
a.sacredswordanim_2 = a.explosmash_2:new{Image = "effects/smash_D.png",NumFrames = 13,Time = 0.07,PosX = -22,PosY = -18,Frames={0,1,2}}
a.sacredswordanim_3 = a.explosmash_3:new{Image = "effects/smash_L.png",NumFrames = 13,Time = 0.07,PosX = -22,PosY = -10,Frames={0,1,2}}

a.tendril_0 = Animation:new{Image = "effects/tendril_R.png",NumFrames = 7,Time = 0.1,PosX = -35,PosY = -1,}
a.tendril_1 = Animation:new{Image = "effects/tendril_D.png",NumFrames = 7,Time = 0.1,PosX = -10,PosY = -3}
a.tendril_2 = Animation:new{Image = "effects/tendril_L.png",NumFrames = 7,Time = 0.1,PosX = 0,PosY = -1,}
a.tendril_3 = Animation:new{Image = "effects/tendril_U.png",NumFrames = 7,Time = 0.1,PosX = -6,PosY = 19}

a.sandAnim_front = Animation:new{Image = "effects/sandanim_front.png",NumFrames = 1,Loop=true,Layer = LAYER_FRONT, PosX = -28, PosY = 1}
a.sandAnim_back = Animation:new{Image = "effects/sandanim_back.png",NumFrames = 1,Loop=true,Layer = LAYER_BACK, PosX = -28, PosY = 1}


local function isMemhackAvailableAndEnabled()
	local initData = mod_loader.mods["redactedrice_memhack"]
	local settingData = modApi:getCurrentModConfiguration()["redactedrice_memhack"]
	return initData and initData.initialized and settingData and settingData.enabled
end

Poke_Pound = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Pound.png",	
	Rarity = 3,
	Name = "Pound",
	Description = "Strike a target and push it back.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 1,	--automatically makes a target area?
	ToSpawn = "",
	PowerCost = 0,
	Upgrades = 0,
	LaunchSound = "/weapons/charge",
	ImpactSound = "/weapons/charge_impact",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,3),
		Target = Point(2,3),
		CustomPawn = "Poke_Abra",
	}
}
			
function Poke_Pound:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local damage = SpaceDamage(p2, 1, direction)
	damage.sAnimation = "explopunch1_"..direction
	ret:AddMelee(p1, damage)
	return ret
end

Poke_Slam = Brute_Beetle:new{
	Class = "TechnoVek",
	Icon = "weapons/Slam.png",	
	Rarity = 3,
	Name = "Slam",
	Description = "Strike a target and push it back.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	SelfDamage = 0,
	PathSize = 3,
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "Poke_Dratini",
	}
}

function Poke_Slam:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, self.PathSize do
			local curr = point + DIR_VECTORS[i] * j
			ret:push_back(curr)
			if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
		end
	end
	return ret
end

function Poke_Slam:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)

	local pathing = PATH_PROJECTILE
	local doDamage = true
	local target = p2
	local distance = p1:Manhattan(target)
	
	if not Board:IsBlocked(target,pathing) then -- dont attack an empty edge square, just run to the edge
		doDamage = false
		target = target + DIR_VECTORS[direction]
	end

	local damage = SpaceDamage(target, self.Damage, direction)
	damage.sSound = self.ImpactSound
	
	if distance == 1 and doDamage then
		ret:AddMelee(p1,damage, NO_DELAY)
	else
		ret:AddCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[direction]), NO_DELAY)--FULL_DELAY)

		local temp = p1 
		while temp ~= target  do 
			temp = temp + DIR_VECTORS[direction]
			if temp ~= target then
				ret:AddDelay(0.06)
			end
		end
		
		if doDamage then ret:AddDamage(damage) end
	
	end
	

	return ret
end

Poke_Protect = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Protect.png",	
	Rarity = 3,
	Name = "Protect",
	Description = "Shield a target.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 1,	--automatically makes a target area?
	ToSpawn = "",
	PowerCost = 0,
	Upgrades = 1,
	UpgradeList = { "Free Action" },
	UpgradeCost = { 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,3),
		Target = Point(2,3),
		CustomPawn = "Poke_Mew",
	}
}
Poke_Protect_A=Poke_Protect:new{ UpgradeDescription = "Can be used for free once per turn.", FreeShield = true }


function Poke_Protect:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	for i = DIR_START, DIR_END do
		for j = 1, 8 do
			local curr = point + DIR_VECTORS[i] * j
			if Board:GetPawn(curr) or Board:IsBuilding(curr) then ret:push_back(curr) end
		end
	end
	return ret
end
	
function Poke_Protect:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local mission = GetCurrentMission()        
	local damage = SpaceDamage(p2)
	if not Board:GetPawn(p1) then return ret end
	damage.iShield = EFFECT_CREATE
	ret:AddDamage(damage)
	if mission and Game and self.FreeShield and not Board:IsTipImage() then
		if not mission.LastProtectTurn then mission.LastProtectTurn = -1 end
		if mission.LastProtectTurn ~= Game:GetTurnCount() then
			ret:AddDelay(0.3)
			ret:AddScript([[modApi:runLater(function() 
				local pos = ]]..p1:GetString()..[[;
				Board:GetPawn(pos):SetActive(true);
				Game:TriggerSound("/ui/map/flyin_rewards");
				Board:Ping(pos, GL_Color(255, 255, 255));
				GetCurrentMission().LastProtectTurn = Game:GetTurnCount();
				end)
			]])
		end
		ret:AddScript("GetCurrentMission().LastProtectTurn = Game:GetTurnCount()")
	end
	
	return ret
end

Poke_Psywave = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Psywave.png",	
	Rarity = 3,
	Name = "Psywave",
	Description = "Send out a psychic projectile. It splits in two when it hits a shield.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 1,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "Crush Shields" },
	UpgradeCost = { 2, 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Target = Point(2,2),
		Enemy1 = Point(1,2),
		Enemy2 = Point(3,2),
		CustomPawn = "Poke_Mew",
	}
}
Poke_Psywave_A=Poke_Psywave:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_Psywave_B=Poke_Psywave:new{ UpgradeDescription = "Damages shielded enemies.", CrushShields = true }
Poke_Psywave_AB=Poke_Psywave:new{ Damage = 3, CrushShields = true }


function Poke_Psywave:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, 8 do
			local curr = point + DIR_VECTORS[i] * j
			ret:push_back(curr)
			if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
		end
	end
	return ret
end

function Poke_Psywave:SplitOnShieldHit(ret, p1, p2, depth)
	if not depth then depth = 0 end
	local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	local damage = SpaceDamage(target, self.Damage)
	local direction = GetDirection(p2-p1)
	local crushShield
	if Board:IsShield(target) then damage.iDamage = 0 end
	if Board:GetPawn(target) and Board:GetPawn(target):IsShield() then
		if self.CrushShields then crushShield = true else damage.iDamage = 0 end
	end
	local delay = NO_DELAY
	if depth == 0 then delay = PROJ_DELAY end
	if crushShield then ret:AddScript(string.format("Board:RemoveShield(%s)", target:GetString())) end
	ret:AddProjectile(p1, damage, "effects/psywave", delay)
	
	if (damage.iDamage == 0 or crushShield) and depth < 3 then 
		self:SplitOnShieldHit(ret, target, target + DIR_VECTORS[(direction+1)%4], depth + 1) 
		self:SplitOnShieldHit(ret, target, target + DIR_VECTORS[(direction+3)%4], depth + 1) 
		ret:AddDelay(-1)
	end
	return ret
end
	
function Poke_Psywave:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	if Board:GetSize() == Point(6,6) then Board:AddShield(Point(2,2)) end
	-- local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	self:SplitOnShieldHit(ret, p1, p2, 0)
	return ret
end



Poke_DragonRage = LineArtillery:new{
	Class = "TechnoVek",
	Icon = "weapons/DragonRage.png",	
	Rarity = 3,
	Name = "Dragon Rage",
	Description = "Throw a damaging projectile.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2,3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Target = Point(2,1),
		Enemy = Point(2,1),
		CustomPawn = "Poke_Dratini",
	}
}
Poke_DragonRage_A=Poke_DragonRage:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_DragonRage_B=Poke_DragonRage:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_DragonRage_AB=Poke_DragonRage:new{ Damage = 3 }

function Poke_DragonRage:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "ExploArt1"
	ret:AddArtillery(p1, damage, "effects/shotup_dragonrage.png", PROJ_DELAY)
	return ret
end
	
Poke_Twister = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Twister.png",	
	Rarity = 3,
	Name = "Twister",
	Description = "Cast a tornado, dealing damage to a target and pushing adjacent tiles clockwise.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 1,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "Wind Mastery" },
	UpgradeCost = { 2,2 },
	LaunchSound = "/weapons/support_wind",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1,2),
		Enemy2 = Point(3,2),
		CustomPawn = "Poke_Dratini",
	}
}
Poke_Twister_A=Poke_Twister:new{ UpgradeDescription = "Increases damage by 1 and damages adjacent tiles.", Damage = 2 }
Poke_Twister_B=Poke_Twister:new{ UpgradeDescription = "Lets you choose whether to push clockwise, counterclockwise, or focus the damage on the center tile and flip it.", TwoClick = true }
Poke_Twister_AB=Poke_Twister:new{ Damage = 2, TwoClick = true }

function Poke_Twister:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, 8 do
			local curr = point + DIR_VECTORS[i] * j
			ret:push_back(curr)
		end
	end
	return ret
end

function Poke_Twister:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	ret:push_back(p2)
	if p1 ~= p2 then
		ret:push_back(p2 + DIR_VECTORS[GetDirection(p2-p1)])
		ret:push_back(p2 + DIR_VECTORS[GetDirection(p1-p2)])
	end
	return ret
end
	
function Poke_Twister:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "twisterAnim"
	damage.sSound = self.LaunchSound
	if Board:IsBuilding(p2) then damage.iDamage = 0 end
	ret:AddDamage(damage)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local pushDamage = SpaceDamage(curr, math.max(self.Damage-1, 0), (i+1)%4)
		if Board:IsBuilding(curr) then pushDamage.iDamage = 0 end
		ret:AddDamage(pushDamage)
	end
	return ret
end

function Poke_Twister:GetFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "twisterAnim"
	damage.sSound = self.LaunchSound
	if Board:IsBuilding(p2) then damage.iDamage = 0 end
	if p2 == p3 then 
		damage.iDamage = damage.iDamage + 1
		damage.iPush = DIR_FLIP
	else
		local rotation = 1
		if GetDirection(p3-p2) == GetDirection(p2-p1) then rotation = 3 end
		for i = DIR_START, DIR_END do
			local curr = p2 + DIR_VECTORS[i]
			local pushDamage = SpaceDamage(curr, math.max(self.Damage-1, 0), (i+rotation)%4)
			if Board:IsBuilding(curr) then pushDamage.iDamage = 0 end
			ret:AddDamage(pushDamage)
		end
	end
	ret:AddDamage(damage)
	return ret
end

Poke_Confusion = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Confusion.png",	
	Rarity = 3,
	Name = "Confusion",
	Description = "Strike a target with psychic powers, confusing it into changing its attack direction.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 1,	--automatically makes a target area?
	ToSpawn = "",
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2,3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 2),
		CustomPawn = "Poke_Abra",
	}
}
Poke_Confusion_A=Poke_Confusion:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_Confusion_B=Poke_Confusion:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_Confusion_AB=Poke_Confusion:new{ Damage = 4 }


function Poke_Confusion:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, 8 do
			local curr = point + DIR_VECTORS[i] * j
			if Board:GetPawn(curr) or 
			(self.HitSides and (Board:GetPawn(curr + DIR_VECTORS[(i + 1)%4]) or Board:GetPawn(curr + DIR_VECTORS[(i + 3)%4]))) then 
				ret:push_back(curr) 
			end
		end
	end
	return ret
end

function Poke_Confusion:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2-p1)
	local damage = SpaceDamage(p2, self.Damage, DIR_FLIP)
	damage.sAnimation = "confusionAnim"
	ret:AddSafeDamage(damage)
	if self.HitSides then
		damage.loc = p2 + DIR_VECTORS[(direction + 1)%4]
		if Board:GetPawn(damage.loc) then ret:AddSafeDamage(damage) end
		damage.loc = p2 + DIR_VECTORS[(direction + 3)%4]
		if Board:GetPawn(damage.loc) then ret:AddSafeDamage(damage) end
	end
	return ret
end

Poke_Psychic=Poke_Confusion:new{
	Icon = "weapons/Psychic.png",	
	Rarity = 3,
	Name = "Psychic",
	Description = "Strike several targets with psychic powers, confusing them into changing their attack directions.",
	HitSides = true,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2,3 },
}
Poke_Psychic_A=Poke_Psychic:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_Psychic_B=Poke_Psychic:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_Psychic_AB=Poke_Psychic:new{ Damage = 4 }


Poke_Fly=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Fly.png",	
	Rarity = 3,
	Name = "Fly",
	Description = "Fly up, then swoop down on a target for massive damage.",
	Push = false,--TOOLTIP HELPER
	Damage = 3,
	PathSize = 1,	--automatically makes a target area?
	TwoClick = true,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "Global", "Push" },
	UpgradeCost = { 2,2 },
	ZoneTargeting = ZONE_DIR,
	ArtilleryHeight = 50,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(1, 1),
		Second_Click = Point(2,1),
		Second_Origin = Point(2,4),
		Second_Target = Point(2,1),
		CustomPawn = "Poke_Dratini",
	}
}
Poke_Fly_A=Poke_Fly:new{ UpgradeDescription = "Can target any tile.", Global = true }
Poke_Fly_B=Poke_Fly:new{ UpgradeDescription = "Pushes adjacent tiles, except the target's, on landing.", Push = true }
Poke_Fly_AB=Poke_Fly:new{ Global = true, Push = true }

function Poke_Fly:GetTargetArea(p1)
	local ret = PointList()
	if self.Global then
		for _, tile in ipairs(Board) do
			local unblocked = false
			if Board:IsBlocked(tile, PATH_PROJECTILE) then
				for i = DIR_START, DIR_END do
					local curr = tile + DIR_VECTORS[i]
					if not Board:IsBlocked(curr, PATH_PROJECTILE) then unblocked = true break end
				end
				if unblocked then ret:push_back(tile) end
			else
				ret:push_back(tile)
			end
		end
	else
		for dir = DIR_START, DIR_END do
			for i = 1,7 do
				local tile = p1 + DIR_VECTORS[dir]*i
				if Board:IsBlocked(tile, PATH_PROJECTILE) then
					for j = DIR_START, DIR_END do
						local curr = tile + DIR_VECTORS[j]
						if not Board:IsBlocked(curr, PATH_PROJECTILE) then unblocked = true break end
					end
					if unblocked then ret:push_back(tile) end
				else
					ret:push_back(tile)
				end
			end
		end
	end
	return ret
end

function Poke_Fly:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	if not Board:GetPawn(p2) then return ret end
	--We only do two click weapon stuff if there is a pawn to strike in the target tile.
	for i = DIR_START,DIR_END do
		--for each tile adjacent to the pawn
		local curr = p2 + DIR_VECTORS[i]
		if Board:IsValid(curr) and not Board:IsBlocked(curr, PATH_PROJECTILE) then 
			--if valid and something the user can stand on, we return it
			ret:push_back(curr) 
		end
	end
	
	return ret	
end

function Poke_Fly:IsTwoClickException(p1,p2)
	return not Board:IsBlocked(p2, PATH_PROJECTILE)	--we only do two click weapon stuff if there is a pawn in p2
end

function Poke_Fly:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local pawn = Board:GetPawn(p1)
	local distance = p1:Manhattan(p2)
	local direction = GetDirection(p2 - p1)
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddBurst(p1,"Emitter_Burst_$tile",DIR_NONE)
	ret:AddLeap(move, FULL_DELAY)
	ret:AddBurst(p2,"Emitter_Burst_$tile",DIR_NONE)
	if self.Push and not Board:IsBlocked(p2, PATH_PROJECTILE) then
		for i = DIR_START, DIR_END do
			local dam = SpaceDamage(p2 + DIR_VECTORS[i], 0)
			 dam.iPush = i
			dam.sAnimation = PUSH_ANIMS[i]
			ret:AddDamage(dam)
		end
	end
	return ret
end

function Poke_Fly:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	
	local move = PointList()
	move:push_back(p1)
	move:push_back(p3)
	ret:AddBurst(p1,"Emitter_Burst_$tile",DIR_NONE)
	ret:AddLeap(move, FULL_DELAY)
	ret:AddBurst(p3,"Emitter_Burst_$tile",DIR_NONE)
	ret:AddDamage(SpaceDamage(p2, self.Damage))
	if self.Push then
		for i = DIR_START, DIR_END do
			local dam = SpaceDamage(p3 + DIR_VECTORS[i], 0)
			dam.iPush = i
			dam.sAnimation = PUSH_ANIMS[i]
			if dam.loc ~= p2 then ret:AddDamage(dam) end
		end
	end
	return ret
end

Poke_Kinesis=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Kinesis.png",	
	Rarity = 3,
	Name = "Kinesis",
	Description = "Use psychic powers to shove a target in any direction.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 8,	--automatically makes a target area?
	TwoClick = true,
	PowerCost = 0,
	Upgrades = 1,
	UpgradeList = { "Fling" },
	UpgradeCost = { 3 },
	LaunchSound = "/weapons/charge",
	ImpactSound = "/weapons/charge_impact",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,3),
		Target = Point(2,2),
		Enemy = Point(2,2),
		Water = Point(2,1),
		Second_Click = Point(2,1),
		Second_Origin = Point(2,4),
		Second_Target = Point(2,1),
		CustomPawn = "Poke_Abra",
	}
}
Poke_Kinesis_A=Poke_Kinesis:new{ UpgradeDescription = "Can fling targets as far as possible.", Push = 2 }


function Poke_Kinesis:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 1,7 do
			local point2 = p1 + DIR_VECTORS[dir]*i
			if Board:GetPawn(point2) and not Board:GetPawn(point2):IsGuarding() then ret:push_back(point2) end
		end
	end
	return ret
end

function Poke_Kinesis:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	if not Board:GetPawn(p2) then return ret end
	for i = DIR_START,DIR_END do
		for j = 1, self.Push do
			local curr = p2 + DIR_VECTORS[i] * j
			if Board:IsValid(curr) then ret:push_back(curr) end
			if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
		end
	end
	
	return ret	
end

function Poke_Kinesis:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2-p1)
	ret:AddDamage(SpaceDamage(p2, 0, direction))
	return ret
end

function Poke_Kinesis:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local direction = GetDirection(p3-p2)
	local distance = p2:Manhattan(p3)
	if distance == 1 then
		ret:AddDamage(SpaceDamage(p2, 0, direction))
	else
		local target = GetProjectileEnd(p2, p3)
		local hurt = true
		if not Board:IsBlocked(target, PATH_PROJECTILE) then hurt = false else target = target - DIR_VECTORS[direction] end
		ret:AddCharge(Board:GetSimplePath(p2, target), FULL_DELAY)
		if hurt then
			ret:AddSafeDamage(SpaceDamage(target, 1))
			ret:AddSafeDamage(SpaceDamage(target + DIR_VECTORS[direction], 1))
		end
	end
	return ret
end

Poke_HyperBeam = LaserDefault:new{
	Class = "TechnoVek",
	Icon = "weapons/HyperBeam.png",
	Name = "Hyper Beam",
	Description = "Cast a devastating beam of energy. Completely exhausts the user; they must spend one turn asleep to recuperate.",
	Rarity = 4,
	Explosion = "",
	LaunchSound = "/props/final_bomb_explode",
	Damage = 3,
	PowerCost = 0,
	MinDamage = 3,
	FriendlyDamage = true,
	ZoneTargeting = ZONE_DIR,
	LaserArt = "effects/laser_hyperbeam",
	-- LaserArt = "effects/laser1",
	Upgrades = 0,
--	UpgradeList = { "Ally Immune", "+1 Damage" },
	-- UpgradeCost = { 1,3 },
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Friendly = Point(2,1),
		Target = Point(2,2),
		Mountain = Point(2,0),
		CustomPawn = "Poke_Dratini",
	}
}
function Poke_HyperBeam:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local target = p1 + DIR_VECTORS[direction]
	ret:AddAnimation(p1, "PulseBlast", ANIM_REVERSE)
	ret:AddDelay(1)
	ret:AddScript("Board:StartShake(2)")
	self:AddLaser(ret, target, direction)
	ret:AddDelay(1)
	local sleepDamage = SpaceDamage(p1)
	sleepDamage.iSleep = 1
	ret:AddDamage(sleepDamage)
	return ret
end

-------------------
--LEGENDARY BIRDS--
-------------------

Poke_IcyWind = Skill:new{
	Name = "Icy Wind",
	Class = "TechnoVek",
	Icon = "weapons/IcyWind.png",
	PathSize = 8,
	Damage = 1,
	Description = "Deals damage, removes fire, and chills enemies that are not on fire. Pierces through up to one target. Will freeze an already chilled target.",
	ProjectileArt = "effects/icywind",
	Upgrades = 2,
	UpgradeCost = {2,3},
	UpgradeList = { "Freeze Buildings", "+2 Damage"  },
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Building = Point(2,0),
		Target = Point(2,2),
		CustomPawn = "Poke_Articuno"
	}
}

Poke_IcyWind_A = Poke_IcyWind:new{ UpgradeDescription = "Freezes buildings instead of damaging them.", FreezeBuildings = true, }
Poke_IcyWind_B = Poke_IcyWind:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3, }
Poke_IcyWind_AB = Poke_IcyWind:new{ FreezeBuildings = true, Damage = 3, }

function Poke_IcyWind:GetSkillEffect(p1,p2)	
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local first_tar = GetProjectileEnd(p1,p2,PATH_PROJECTILE)  
	local second_tar = GetProjectileEnd(first_tar,first_tar+DIR_VECTORS[dir],PATH_PROJECTILE)  
		
	if Board:IsValid(second_tar) and second_tar ~= first_tar then
		
		local damage = SpaceDamage(second_tar, self.Damage)
		damage.iFire = EFFECT_REMOVE
		if Board:GetPawn(second_tar) then
			damage.iChill = 1
			ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", Board:GetPawn(second_tar):GetId()))
		elseif self.FreezeBuildings and Board:IsBuilding(second_tar) then
			damage.iDamage = 0
			damage.iFrozen = 1
		end
		ret:AddProjectile(damage, self.ProjectileArt, NO_DELAY)
		
		-- local distance = first_tar:Manhattan(p1)
		-- ret:AddDelay(distance*0.1 + 0.2)
		local first_damage = SpaceDamage(first_tar, self.Damage)
		first_damage.iFire = EFFECT_REMOVE
		if Board:GetPawn(first_tar) then
			first_damage.iChill = 1
			ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", Board:GetPawn(first_tar):GetId()))
		elseif self.FreezeBuildings and Board:IsBuilding(first_tar) then
			first_damage.iDamage = 0
			first_damage.iFrozen = 1
		end
		ret:AddDamage(first_damage)
	else
		local damage = SpaceDamage(first_tar, self.Damage)
		damage.iFire = EFFECT_REMOVE
		if Board:GetPawn(first_tar) then
			damage.iChill = 1
			ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", Board:GetPawn(first_tar):GetId()))
		elseif self.FreezeBuildings and Board:IsBuilding(first_tar) then
			damage.iDamage = 0
			damage.iFrozen = 1
		end
		ret:AddProjectile(damage, self.ProjectileArt)
	end
	return ret
end



Poke_Blizzard = Skill:new{
	Name = "Blizzard",
	Class = "TechnoVek",
	Icon = "weapons/Blizzard.png",
	PathSize = 8,
	Damage = 2,
	Limited = 1,
	Description = "Deals damage and chills every enemy on the map. Will freeze an already chilled target.",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Building = Point(2,0),
		Target = Point(2,2),
		CustomPawn = "Poke_Articuno"
	}
}

function Poke_Blizzard:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end


function Poke_Blizzard:GetSkillEffect(p1,p2)		--do chill
	local ret = SkillEffect()
	ret:AddScript("Board:SetWeather(10,"..RAIN_SNOW..",Point(0, 0),Point(8, 8),2)")
	ret:AddDelay(1)
	for _, tile in ipairs(Board) do
		if Board:GetPawn(tile) and Board:GetPawn(tile):GetTeam() == TEAM_ENEMY then
			local damage = SpaceDamage(tile, self.Damage)
			damage.iChill = 1
			ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", Board:GetPawn(tile):GetId()))
			ret:AddDamage(damage)
		end
	end
	
	return ret
end



Poke_Shockwave = Skill:new{
	Name = "Shockwave",
	Class = "TechnoVek",
	Icon = "weapons/Shockwave.png",
	PathSize = 8,
	MinDamage = 1,
	Damage = 2,
	Upgrades = 2,
	UpgradeCost = {2,3},
	UpgradeList = { "+1 Damage", "+1 Damage"  },
	Description = "Fires a projectile in all four directions, applying Shocked. Can be focused in a single direction for more damage. Can also steal power from the Grid to boost as a free action.",
	ProjectileArt = "effects/laser_elec",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Building = Point(2,0),
		Target = Point(2,2),
		CustomPawn = "Poke_Zapdos"
	}
}

Poke_Shockwave_A = Poke_Shockwave:new{ UpgradeDescription = "Increases damage by 1.", MinDamage = 2, Damage = 3,}

Poke_Shockwave_B = Poke_Shockwave:new{ UpgradeDescription = "Increases damage by 1.", MinDamage = 2, Damage = 3,}

Poke_Shockwave_AB = Poke_Shockwave:new{ MinDamage = 3, Damage = 4,}

function Poke_Shockwave:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(point + DIR_VECTORS[i] * j)
			if Board:IsBlocked(point + DIR_VECTORS[i] * j, PATH_PROJECTILE) then break end
		end
	end
	ret:push_back(point)
	return ret
end


function Poke_Shockwave:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	
	if Board:IsBuilding(p2) then
		ret:AddDelay(0.3)
		ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetBoosted(true) end)", p1:GetString()))
		ret:AddScript("Game:ModifyPowerGrid(-1)")
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 255, 200))", p1:GetString()))
		if Board:GetSize() ~= Point(6, 6) then ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetActive(true) end)", p1:GetString())) end
	elseif p1 ~= p2 then
		local target = GetProjectileEnd(p1, p2)
		local damage = SpaceDamage(target, self.Damage)
		damage.sAnimation = "LightningBolt0"
		damage.iShocked = 1
		ret:AddSound("/props/lightning_strike")
		ret:AddProjectile(damage, self.ProjectileArt, PROJ_DELAY)
	else
		for i = DIR_START, DIR_END do
			local curr = p1 + DIR_VECTORS[i]
			local target = GetProjectileEnd(p1, curr)
			if target ~= p1 then 
				local damage = SpaceDamage(target, self.MinDamage)
				damage.sAnimation = "LightningBolt0"
				damage.iShocked = 1
				ret:AddProjectile(damage, self.ProjectileArt, NO_DELAY)
			end
		end
		ret:AddSound("/props/lightning_strike")
	end
	return ret
end



Poke_Thunder = Skill:new{
	Name = "Thunder",
	Class = "TechnoVek",
	Icon = "weapons/Thunder.png",
	PathSize = 8,
	Damage = 4,
	Limited = 1,
	Description = "Calls down lightning on a single target, applying Shocked. Electricity then chains through adjacent units.",
	ProjectileArt = "effects/laser_elec",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Building = Point(2,0),
		Target = Point(2,2),
		CustomPawn = "Poke_Zapdos"
	}
}

function Poke_Thunder:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(point+ DIR_VECTORS[i] * j)
		end
	end
	return ret
end


function Poke_Thunder:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	
	local hash = function(point) return point.x + point.y*10 end
	local explored = {[hash(p1)] = true}
	local todo = {p2}
	local origin = { [hash(p2)] = p1 }
	
	while #todo ~= 0 do
		local current = pop_back(todo)
		
		if not explored[hash(current)] then
			explored[hash(current)] = true
			
			if Board:IsPawnSpace(current) or Board:IsBuilding(current) then
			
				local direction = GetDirection(current - origin[hash(current)])
				local damage = SpaceDamage(current,self.Damage)
				damage.sAnimation = "Lightning_Attack_"..direction
				damage.iDamage = Board:IsBuilding(current) and DAMAGE_ZERO or 2
				if current == p2 then 	--hacky but I couldn't figure out how to change this properly
					damage.iDamage = 4 
					damage.sAnimation = "LightningBoltBig"
					damage.iShocked = 1
				end		
				ret:AddDamage(damage)
				
				for i = DIR_START, DIR_END do
					local neighbor = current + DIR_VECTORS[i]
					if not explored[hash(neighbor)] then
						todo[#todo + 1] = neighbor
						origin[hash(neighbor)] = current
					end
				end
			end		
		end
	end
	return ret
end




Poke_HeatWave = Skill:new{
	Name = "Heat Wave",
	Class = "TechnoVek",
	Icon = "weapons/HeatWave.png",
	PathSize = 1,
	Damage = 0,
	Description = "Sends forth three projectiles that push and burn.",
	Upgrades = 2,
	UpgradeCost = {2,3},
	UpgradeList = { "Fan the Flames", "Roaring Fires"  },
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Building1 = Point(2,0),
		Target = Point(2,2),
		Building2 = Point(3,3),
		CustomPawn = "Poke_Moltres"
	}
}

Poke_HeatWave_A = Poke_HeatWave:new{ UpgradeDescription = "Damages targets that are already on fire.", Damage = 2, }

Poke_HeatWave_B = Poke_HeatWave:new{ UpgradeDescription = "Damages all units that are on fire and applies Dry to those that are not.", TriggerFires = true, }

Poke_HeatWave_AB = Poke_HeatWave:new{ Damage = 2, TriggerFires = true, }

function Poke_HeatWave:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		ret:push_back(point+ DIR_VECTORS[i])
	end
	return ret
end


function Poke_HeatWave:GetSkillEffect(p1,p2)		
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local offset = DIR_VECTORS[(dir+1)%4]
	for i = -1, 1 do
		local curr = p1 + offset * i
		local target = GetProjectileEnd(curr, p2 + offset * i)
		local damage = SpaceDamage(target, 0, dir)
		damage.iFire = 1
		if Board:IsFire(target) or (Board:GetPawn(target) and Board:GetPawn(target):IsFire()) then damage.iDamage = self.Damage end
		ret:AddProjectile(curr, damage, "effects/heatwave", NO_DELAY)
	end
	if self.TriggerFires then
		for _, tile in ipairs(Board) do	--this should iterate on GetPawns() but I couldn't remember the syntax
			if Board:GetPawn(tile) and not Board:GetPawn(tile):IsIgnoreFire() then 
				if Board:GetPawn(tile):IsFire() then
					ret:AddSafeDamage(SpaceDamage(tile, 1)) 
				else
					local dryDamage = SpaceDamage(tile)
					dryDamage.iDry = 1
					ret:AddDamage(dryDamage)
				end
			end
		end
	end
	return ret
end

Poke_FireBlast = Skill:new{
	Name = "Fire Blast",
	Class = "TechnoVek",
	Icon = "weapons/FireBlast.png",
	PathSize = 8,
	Damage = 3,
	Limited = 1,
	Description = "Fire a devastating fire explosion, pushing and burning adjacent tiles.",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Building1 = Point(2,0),
		Target = Point(2,2),
		Building2 = Point(3,3),
		CustomPawn = "Poke_MoltresBoss"
	}
}

function Poke_FireBlast:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(point+ DIR_VECTORS[i] * j)
		end
	end
	return ret
end

function Poke_FireBlast:GetSkillEffect(p1,p2)		
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local damage = SpaceDamage(p2, self.Damage)
	damage.iFire = 1
	ret:AddArtillery(damage, "effects/shotup_fireball.png", PROJ_DELAY)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, 0, i)
		damage.iFire = 1
		ret:AddDamage(damage)
	end
	return ret
end




Poke_ShadowBall=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/ShadowBall.png",	
	Rarity = 3,
	Name = "Shadow Ball",
	Self = "Poke_ShadowBall",
	Description = "Use psychic powers to shove a target in any direction, then fire two shadow projectiles.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 1,	--automatically makes a target area?
	TwoClick = true,
	Shots = 2,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+2 shots", "Fling" },
	UpgradeCost = { 2, 3 },
	LaunchSound = "/weapons/charge",
	ImpactSound = "/weapons/charge_impact",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,2),
		Enemy = Point(2,2),
		Second_Click = Point(2,1),
		Second_Origin = Point(2,4),
		-- Second_Target = Point(2,1),
		CustomPawn = "Poke_Mewtwo",
	}
}
Poke_ShadowBall_A=Poke_ShadowBall:new{ Description = "Use psychic powers to shove a target in any direction, then fire four shadow projectiles.", UpgradeDescription = "Fires two extra projectiles.", Shots = 4 }
Poke_ShadowBall_B=Poke_ShadowBall:new{ UpgradeDescription = "Can fling targets as far as possible.", Push = 2 }
Poke_ShadowBall_AB=Poke_ShadowBall:new{ Shots = 4, Push = 2 }

function Poke_ShadowBall:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 1,7 do
			local point2 = p1 + DIR_VECTORS[dir]*i
			if Board:GetPawn(point2) and not Board:GetPawn(point2):IsGuarding() then ret:push_back(point2) end
		end
	end
	return ret
end

function Poke_ShadowBall:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	if not Board:GetPawn(p2) then return ret end
	for i = DIR_START,DIR_END do
		for j = 1, self.Push do
			local curr = p2 + DIR_VECTORS[i] * j
			if Board:IsValid(curr) then ret:push_back(curr) end
			if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
		end
	end
	
	return ret	
end

function Poke_ShadowBall:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2-p1)
	ret:AddDamage(SpaceDamage(p2, 0, direction))
	return ret
end

function Poke_ShadowBall:GetFinalEffect(p1, p2, p3, remainingShots)
	local ret = SkillEffect()
	local direction = GetDirection(p3-p2)
	if not remainingShots then 
		remainingShots = self.Shots
		if p2:Manhattan(p3) == 1 then
			
			local pushDamage = SpaceDamage(p2, 0, direction)
			pushDamage.sImageMark = MultishotLib:getImageMark(1, remainingShots, p1, p2)
			ret:AddDamage(pushDamage)
		else
			local target = GetProjectileEnd(p2, p3)
			local hurt = true
			if not Board:IsBlocked(target, PATH_PROJECTILE) then hurt = false else target = target - DIR_VECTORS[direction] end
			ret:AddCharge(Board:GetSimplePath(p2, target), FULL_DELAY)
			if hurt then
				local pushDamage = SpaceDamage(target, 1)
				pushDamage.sImageMark = MultishotLib:getImageMark(1, remainingShots, p1, target)
				ret:AddSafeDamage(pushDamage)
				ret:AddSafeDamage(SpaceDamage(target + DIR_VECTORS[direction], 1))
			end
		end
		-- ret:AddDelay(1)
	else
		local target = GetProjectileEnd(p1,p2)
		local damage = SpaceDamage(target, 1)
		damage.sImageMark = MultishotLib:getImageMark(1, remainingShots, p1, target)
		ret:AddProjectile(p1, damage, "effects/shadowball", NO_DELAY)
		ret:AddDelay(0.1 + remainingShots * 0.05)
		remainingShots = remainingShots - 1
	end
	if remainingShots >= 1 then
		
		ret:AddScript(string.format([=[
			local fx = SkillEffect();
			fx:AddScript([[
				Board:AddEffect(_G[%q]:GetFinalEffect(%s, %s, %s, %s));
			]]);
			Board:AddEffect(fx);
		]=], self.Self, p1:GetString(), p2:GetString(), p3:GetString(), remainingShots))
	end
	return ret
end

Poke_Psystrike=Poke_Confusion:new{		--temp
	Icon = "weapons/Psystrike.png",	
	Rarity = 3,
	Name = "Psystrike",
	Description = "Strike several targets with psychic powers, confusing them into changing their attack directions. Strikes several times and ignores armor.",
	HitSides = true,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2,3 },
	Damage = 3,
}
Poke_Psystrike_A=Poke_Psystrike:new{ UpgradeDescription = "Increases damage by 1.", Damage = 4 }
Poke_Psystrike_B=Poke_Psystrike:new{ UpgradeDescription = "Increases damage by 1.", Damage = 4 }
Poke_Psystrike_AB=Poke_Psystrike:new{ Damage = 5 }

function Poke_Psystrike:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damageAmount = 1
	local direction = GetDirection(p2-p1)
	for i = -1, 1 do
		local curr = p2 + DIR_VECTORS[(direction+1)%4] * i
		if Board:GetPawn(curr) then
			local damageAmount = 1
			if Board:GetPawn(curr):IsArmor() and not Board:GetPawn(curr):IsAcid() then damageAmount = 2 end
			local damage = SpaceDamage(curr, damageAmount)
			damage.sImageMark = MultishotLib:getImageMark(damageAmount, self.Damage, p1, curr)
			for j = 1, self.Damage do
				if j == self.Damage then damage.iPush = DIR_FLIP end
				ret:AddArtillery(curr + DIR_VECTORS[math.random(0, 3)], damage, "effects/shotup_psystrike.png", NO_DELAY)
				ret:AddDelay(0.05)
			end
		end
		
	end
	return ret
end


Poke_DarkPulse = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/DarkPulse.png",	
	Rarity = 3,
	Name = "Dark Pulse",
	Description = "Damage all surrounding enemies.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 1,
	PowerCost = 0,
	ZoneTargeting = ZONE_DIR,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "Extend Sleep" },
	UpgradeCost = { 2, 2 },
	TipImage = {
		Unit = Point(2,3),
		Building = Point(2,3),
		Target = Point(2,3),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 2),
		CustomPawn = "Poke_Darkrai",
	}
}
Poke_DarkPulse_A=Poke_DarkPulse:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_DarkPulse_B=Poke_DarkPulse:new{ UpgradeDescription = "Sleeping targets will stay asleep for another turn.", ExtendSleep = true }
Poke_DarkPulse_AB=Poke_DarkPulse:new{ Damage = 3, ExtendSleep = true }


function Poke_DarkPulse:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end

function Poke_DarkPulse:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	ret:AddAnimation(p1, "darkpulseAnim")
	ret:AddDelay(0.2)
	local offsets = {DIR_VECTORS[0], DIR_VECTORS[0] + DIR_VECTORS[1], 
	DIR_VECTORS[1], DIR_VECTORS[1] + DIR_VECTORS[2],
	DIR_VECTORS[2], DIR_VECTORS[2] + DIR_VECTORS[3],
	DIR_VECTORS[3], DIR_VECTORS[3] + DIR_VECTORS[0]}
	for _, offset in ipairs(offsets) do
		local curr = p1 + offset
		local pawn = Board:GetPawn(curr)
		if pawn then 
			local damage = SpaceDamage(curr, self.Damage)
			if Status.GetStatus(pawn:GetId(), "Sleep") and self.ExtendSleep then
				damage.iSleep = {turns = 1, addTurns = true}
			end
			ret:AddDamage(damage) 
		end
	end
	for i = DIR_START, DIR_END do
		
	end
	return ret
end


Poke_FormChange = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/FormChange.png",	
	Rarity = 3,
	Name = "Form Change",
	Description = "Change forms and perform a different attack based on the target. \nSelf: taunt adjacent enemies and gain a shield. \nAdjacent: Strike front tiles several times. \nRanged: pull the target and strike it. \nOtherwise: phase to the location, pushing adjacent tiles.",
	Push = 1,--TOOLTIP HELPER
	MinDamage = 1,
	Damage = 2,
	PathSize = 1,
	PowerCost = 0,
	ZoneTargeting = ZONE_DIR,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2, 2 },
	TipImage = {
		Unit = Point(2,1),
		Building = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1,2),
		Enemy2 = Point(2,2),
		Enemy3 = Point(3,2),
		Water1 = Point(0,2),
		Water2 = Point(4,2),
		Second_Origin = Point(2,1),
		Second_Target = Point(2,4),
		Second_Click = Point(2,4),
		CustomPawn = "Poke_Deoxys",
	}
}
Poke_FormChange_A=Poke_FormChange:new{ UpgradeDescription = "Increases damage by 1.", MinDamage = 2, Damage = 3 }
Poke_FormChange_B=Poke_FormChange:new{ UpgradeDescription = "Increases damage by 1.", MinDamage = 2, Damage = 3 }
Poke_FormChange_AB=Poke_FormChange:new{ MinDamage = 3, Damage = 4 }

function Poke_FormChange:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	
	for i = DIR_START, DIR_END do
		local wasBlocked = false
		for j = 1, 8 do
			local curr = point + DIR_VECTORS[i] * j
			if not wasBlocked then ret:push_back(curr) end
			if wasBlocked and not Board:IsBlocked(curr, PATH_PROJECTILE) then ret:push_back(curr) end
			--we want to stop if it's at or past a blocking thing
			if Board:IsBlocked(curr, PATH_PROJECTILE) then wasBlocked = true end
		end
	end
	return ret
end

function Poke_FormChange:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	
	local distance = p1:Manhattan(p2)
	if p1 == p2 then 			--defense form
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_DeoxysD"))
		local shield = SpaceDamage(p1)
		shield.iShield = 1
		ret:AddDamage(shield)
		for i = DIR_START, DIR_END do
			local curr = p1 + DIR_VECTORS[i]
			local pawn = Board:GetPawn(curr)
			if pawn and pawn:GetTeam() == TEAM_ENEMY then
				local removeWeb = SpaceDamage(curr, 0, DIR_FLIP)
				removeWeb.bHide = true
				ret:AddDamage(removeWeb)
				ret:AddDamage(removeWeb)	--this flips the pawn twice, deleting webs
				ret:AddScript(string.format("Board:GetPawn(%s):FireWeapon(%s, 1)", pawn:GetId(), p1:GetString()))
			end
		end
	elseif distance == 1 then 	--attack form
		local direction = GetDirection(p2-p1)
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_DeoxysA"))
		local damage = SpaceDamage(p2, 1)
		for i = 1, self.Damage do
			damage.loc = p2 + DIR_VECTORS[(direction+1)%4]
			damage.sImageMark = MultishotLib:getImageMark(1, self.Damage, p1, p2 + DIR_VECTORS[(direction+1)%4])
			ret:AddDamage(damage)
			damage.loc = p2 + DIR_VECTORS[(direction-1)%4]
			damage.sImageMark = MultishotLib:getImageMark(1, self.Damage, p1, p2 + DIR_VECTORS[(direction-1)%4])
			ret:AddDamage(damage)
			damage.loc = p2
			damage.sImageMark = MultishotLib:getImageMark(1, self.Damage, p1, p2)
			ret:AddAnimation(p2, "alienwhip"..math.random(0, 3).."_"..direction, 1 + math.random(0, 1) + 4)	--either 1 or 5, normal or reverse
			ret:AddMelee(p1, damage)
			ret:AddSound("/enemy/starfish_1/attack")
			ret:AddDelay(0.35 - self.Damage * 0.05)			--makes it go faster when we hit more times
		end
	elseif GetProjectileEnd(p1, p2) == p2 and Board:IsBlocked(p2, PATH_PROJECTILE) then	--normal Form
		local direction = GetDirection(p2-p1)
		local target = GetProjectileEnd(p1, p2)
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_Deoxys"))
		
		local damage = SpaceDamage(target)
		damage.bHidePath = true
		ret:AddProjectile(damage,"effects/shot_grapple")
		
		if Board:IsPawnSpace(target) and not Board:GetPawn(target):IsGuarding() then	-- If it's a pawn
			ret:AddCharge(Board:GetSimplePath(target, p1 + DIR_VECTORS[direction]), FULL_DELAY)
			if Board:IsPawnTeam(target, TEAM_ENEMY) then
				ret:AddDamage(SpaceDamage(p1 + DIR_VECTORS[direction], self.MinDamage))
			end
		elseif Board:IsBlocked(target, PATH_PROJECTILE) then     --If it's an obstruction
			ret:AddCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[direction]), FULL_DELAY)	
			if Board:IsPawnTeam(target, TEAM_ENEMY) then
				ret:AddDamage(SpaceDamage(target, self.MinDamage))
			end
		end
	
	
	else	--speed Form
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_DeoxysS"))
		local dir = GetDirection(p2-p1)
		ret:AddCharge(Board:GetPath(p1, p2, PATH_FLYER), NO_DELAY)
		for i = 0, distance do
			ret:AddDelay(0.06)
			ret:AddBounce(p1 + DIR_VECTORS[dir]*i, -3)
			if i < distance and i > 0 then ret:AddDamage(SpaceDamage(p1 + DIR_VECTORS[dir]*i, 0)) end
			local damage = SpaceDamage(p1 + DIR_VECTORS[dir]*i + DIR_VECTORS[(dir+1)%4], 0, (dir+1)%4)
			damage.sAnimation = "exploout0_"..(dir+1)%4
			ret:AddDamage(damage)
			damage = SpaceDamage(p1 + DIR_VECTORS[dir]*i + DIR_VECTORS[(dir-1)%4], 0, (dir-1)%4)
			damage.sAnimation = "exploout0_"..(dir-1)%4
			ret:AddDamage(damage)
		end
	end
	return ret
end

Poke_Hypnosis=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Hypnosis.png",	
	Rarity = 3,
	Name = "Hypnosis",
	Description = "Use psychic powers to put a target to sleep.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 7,	
	PowerCost = 0, 
	SleepTurns = 1,
	LargeArea = false,
	Upgrades = 1,
	UpgradeList = { "+1 Turn" },
	UpgradeCost = { 1 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Building = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 2),
		CustomPawn = "Poke_Darkrai",
	}
}
Poke_Hypnosis_A=Poke_Hypnosis:new{ UpgradeDescription = "Puts targets to sleep for an extra turn.", SleepTurns = 2 }


function Poke_Hypnosis:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 1,self.PathSize do
			local point2 = p1 + DIR_VECTORS[dir]*i
			if Board:GetPawn(point2) and Board:GetPawn(point2):GetTeam() == TEAM_ENEMY then ret:push_back(point2) end		-- and Board:GetPawn(point2):IsPowered()
		end
	end
	return ret
end


function Poke_Hypnosis:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_ENEMY then
		local sleepDamage = SpaceDamage(p2)
		sleepDamage.iSleep = self.SleepTurns
		ret:AddDamage(sleepDamage)
	end
	if self.LargeArea then
		ret:AddAnimation(p2, "darkpulseAnim", ANIM_REVERSE)
		for i = DIR_START, DIR_END do
			local curr = p2 + DIR_VECTORS[i]
			if Board:GetPawn(curr) and Board:GetPawn(curr):GetTeam() == TEAM_ENEMY then
				local sleepDamage = SpaceDamage(curr)
				sleepDamage.iSleep = self.SleepTurns
				ret:AddDamage(sleepDamage)		
			end
		end
	end
	return ret
end

Poke_DarkVoid=Poke_Hypnosis:new{
	Icon = "weapons/DarkVoid.png",	
	Rarity = 3,
	Name = "Dark Void",
	Description = "Drag all targets in an area into the realm of nightmares.",
	LargeArea = true,
	SleepTurns = 1,
	Upgrades = 1,
	UpgradeList = { "+1 Turn" },
	UpgradeCost = { 2 },
	Damage = 0,
}
Poke_DarkVoid_A=Poke_DarkVoid:new{ UpgradeDescription = "Puts targets to sleep for an extra turn.", SleepTurns = 2 }

function Poke_DarkVoid:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for i = 1,self.PathSize do
			local point = p1 + DIR_VECTORS[dir]*i
			if Board:GetPawn(point) and Board:GetPawn(point):GetTeam() == TEAM_ENEMY then 
				ret:push_back(point)
			else
				for j = DIR_START, DIR_END do
					local point2 = p1 + DIR_VECTORS[dir]*i + DIR_VECTORS[j]
					if Board:GetPawn(point2) and Board:GetPawn(point2):GetTeam() == TEAM_ENEMY then ret:push_back(point) break end		-- and Board:GetPawn(point2):IsPowered()
				end
			end
		end
	end
	return ret
end

Poke_CosmicPower=SelfTarget:new{
	Class = "TechnoVek",
	Icon = "weapons/CosmicPower.png",	
	Rarity = 3,
	Name = "Cosmic Power",
	Description = "Gains a buff as a free action based on the user's current form.",
	Damage = 0,
	Limited = 1,
}

function Poke_CosmicPower:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local pawn = Board:GetPawn(p1)
	ret:AddDelay(0.3)
	if pawn:GetCustomAnim() == "Poke_DeoxysA" then		--attack form: boost
		ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetBoosted(true) end)", p1:GetString()))
	elseif pawn:GetCustomAnim() == "Poke_DeoxysS" then		--speed form: +MS
		ret:AddScript(string.format("Board:GetPawn(%s):SetMoveSpeed(%s)", p1:GetString(), pawn:GetMoveSpeed() + 2))
	elseif pawn:GetCustomAnim() == "Poke_DeoxysD" then		--defense form: +max HP
		ret:AddScript(string.format("Board:GetPawn(%s):SetMaxHealth(%s)", p1:GetString(), pawn:GetMaxHealth() + 2))
		ret:AddScript(string.format("Board:GetPawn(%s):SetHealth(%s)", p1:GetString(), pawn:GetHealth() + 2))
	else											--normal form: heal
		ret:AddDamage(SpaceDamage(p1, -2))
	end
	if Board:GetSize() ~= Point(6, 6) then ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetActive(true) end)", p1:GetString())) end
	return ret
end

Poke_PsychoBoost=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/PsychoBoost.png",	
	Rarity = 3,
	Name = "Psycho Boost",
	Description = "Fire the user's other weapon as a free action, then gains a buff based on the user's current form.",
	Damage = 0,
	Limited = 1,
}

function Poke_PsychoBoost:GetTargetArea(point)
	local pawn = Board:GetPawn(point)
	local index
	if pawn:GetWeaponBaseType(1) == "Poke_PsychoBoost" then index = 2 else index = 1 end
	return _G[pawn:GetWeaponBaseType(index)]:GetTargetArea(point)
end

function Poke_PsychoBoost:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local pawn = Board:GetPawn(p1)
	local index
	if pawn:GetWeaponBaseType(1) == "Poke_PsychoBoost" then index = 2 else index = 1 end
	ret.effect:AppendAll(_G[pawn:GetWeaponType(index)]:GetSkillEffect(p1,p2).effect)
	ret:AddDelay(0.3)
	if pawn:GetCustomAnim() == "Poke_DeoxysA" then			--attack form: boost
		ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetBoosted(true) end)", pawn:GetId()))
	elseif pawn:GetCustomAnim() == "Poke_DeoxysS" then		--speed form: +MS
		ret:AddScript(string.format("Board:GetPawn(%s):SetMoveSpeed(%s)", pawn:GetId(), pawn:GetMoveSpeed() + 2))
	elseif pawn:GetCustomAnim() == "Poke_DeoxysD" then		--defense form: +max HP
		ret:AddScript(string.format("Board:GetPawn(%s):SetMaxHealth(%s)", pawn:GetId(), pawn:GetMaxHealth() + 2))
		ret:AddScript(string.format("Board:GetPawn(%s):SetHealth(%s)", pawn:GetId(), pawn:GetHealth() + 2))
	else													--normal form: heal
		ret:AddDamage(SpaceDamage(p1, -2))
	end
	if Board:GetSize() ~= Point(6, 6) then ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetActive(true) end)", p1:GetString())) end
	return ret
end







Poke_TimeTravel=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/TimeTravel.png",	
	Rarity = 3,
	Name = "Time Travel",
	Description = "Manipulate the flow of time to bring the end of the current mission closer or farther away.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	SelfDamage = 1,
	PathSize = 1,	
	PowerCost = 0,
	Limited = 1,
	Upgrades = 1,
	UpgradeList = { "+1 Use" },
	UpgradeCost = { 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		CustomPawn = "Poke_Celebi",
	}
}
Poke_TimeTravel_A=Poke_TimeTravel:new{ UpgradeDescription = "Can be used one more time.", Limited = 2 }

function Poke_TimeTravel:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(Point(7, 0))
	ret:push_back(Point(6, 0))
	ret:push_back(Point(7, 1))
	
	ret:push_back(Point(0, 7))
	ret:push_back(Point(1, 7))
	ret:push_back(Point(0, 6))
	return ret
end

function Poke_TimeTravel:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	if Board:GetSize() == Point(6,6) then
		ret:AddAnimation(p1, "clockAnim")
	elseif GetCurrentMission() then
		if p2==Point(0, 7) or p2==Point(1, 7) or p2==Point(0, 6) then
			ret:AddScript("GetCurrentMission().TurnLimit = GetCurrentMission().TurnLimit + 1")
			ret:AddAnimation(p1, "clockAnimRev")
		else
			ret:AddScript("GetCurrentMission().TurnLimit = GetCurrentMission().TurnLimit - 1")
			-- ret:AddScript([[GetCurrentMission().TurnLimit = GetCurrentMission().TurnLimit - 1 
							-- if Game:GetTurnCount() >= GetCurrentMission().TurnLimit then 
								-- pcall(memhack.dll.dynamic.console.win) 
							-- end]])
			ret:AddAnimation(p1, "clockAnim")
		end
		ret:AddSafeDamage(SpaceDamage(p1, self.SelfDamage))
	end
	return ret
end

Poke_NaturePower=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/NaturePower.png",	
	Rarity = 3,
	Name = "Nature Power",
	Description = "Fire a projectile with limited range that increases in power for each forest in its path.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 3,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Range", "+2 Range" },
	UpgradeCost = { 1,2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Forest1 = Point(2,3),
		Forest2 = Point(2,2),
		Target = Point(2,1),
		Enemy = Point(2, 1),
		CustomPawn = "Poke_Celebi",
	}
}
Poke_NaturePower_A=Poke_NaturePower:new{ UpgradeDescription = "Can be fired at targets up to 4 tiles away.", PathSize = 4 }
Poke_NaturePower_B=Poke_NaturePower:new{ UpgradeDescription = "Can be fired at targets up to 6 tiles away.", PathSize = 6 }
Poke_NaturePower_AB=Poke_NaturePower:new{ PathSize = 7 }

-- function Poke_NaturePower:GetTargetArea(p1)
	-- local ret = PointList()
	-- ret:push_back(p1)
	-- for dir = DIR_START, DIR_END do
		-- ret:push_back(p1+DIR_VECTORS[dir])
	-- end
	-- return ret
-- end

function Poke_NaturePower:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	-- local target = GetProjectileEnd(p1, p2)
	local dir = GetDirection(p2-p1)
	local curr = p1
	local amount = 1
	repeat
		if Board:GetTerrain(curr) == TERRAIN_FOREST then amount = amount + 1 end
		if not Board:IsValid(curr + DIR_VECTORS[dir]) then break end
		curr = curr + DIR_VECTORS[dir]
	until Board:IsBlocked(curr, PATH_PROJECTILE) or p1:Manhattan(curr) >= self.PathSize
	ret:AddProjectile(SpaceDamage(curr, amount), "effects/naturepower")
	return ret
end



Poke_Bloom=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Bloom.png",	
	Rarity = 3,
	Name = "Bloom",
	Description = "Creates forests in an area, pushing units on the edge. Forests already present bloom with Gracidea, which empower allied units.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "Forest's Roots", "Forest's Wrath" },
	UpgradeCost = { 1, 2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Forest1 = Point(2,3),
		Target = Point(2, 2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 2),
		Forest2 = Point(2, 1),
		CustomPawn = "Poke_Shaymin",
	}
}
Poke_Bloom_A=Poke_Bloom:new{ UpgradeDescription = "An enemy on the center tile becomes rooted.", Roots = true }
Poke_Bloom_B=Poke_Bloom:new{ UpgradeDescription = "Damages enemies on forests. Will passively damage rooted enemies with both upgrades enabled.", Damage = 2 }
Poke_Bloom_AB=Poke_Bloom:new{ Roots = true, Damage = 2 }

function Poke_Bloom:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_Bloom:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2)
	if self.Roots and (Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_ENEMY) then damage.iRooted = self.Damage end
	if Board:GetTerrain(p2) == TERRAIN_FOREST then 
		if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_ENEMY and self.Damage > 0 then 
			ret:AddSafeDamage(SpaceDamage(p2, self.Damage))
		elseif not Board:GetPawn(p2) and Board:GetItem(p2) == "" then
			damage.sItem = "Poke_Gracidea" 
		end
	elseif Board:GetTerrain(p2) == TERRAIN_HOLE or Board:GetTerrain(p2) == TERRAIN_WATER or Board:GetTerrain(p2) == TERRAIN_MOUNTAIN or Board:GetTerrain(p2) == TERRAIN_BUILDING then
	else
		damage.iTerrain = TERRAIN_FOREST
	end
	damage.sAnimation = "explo_viridian"
	ret:AddDamage(damage)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		damage = SpaceDamage(curr, 0, i)
		if Board:GetTerrain(curr) == TERRAIN_FOREST then 
			damage.sItem = "Poke_Gracidea" 
		elseif Board:GetTerrain(curr) == TERRAIN_HOLE or Board:GetTerrain(curr) == TERRAIN_WATER or Board:GetTerrain(curr) == TERRAIN_MOUNTAIN or Board:GetTerrain(curr) == TERRAIN_BUILDING then
		else
			damage.iTerrain = TERRAIN_FOREST
		end
		ret:AddDamage(damage)
	end
	return ret
end



Poke_SeedFlare=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/SeedFlare.png",	
	Rarity = 3,
	Name = "Seed Flare",
	Description = "Fires a powerful explosive seed at a location. If nothing is there, it will remain on that tile until set off.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 1,
	UpgradeList = { "Burst of Gratitude" },
	UpgradeCost = { 2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,2),
		Enemy = Point(2, 2),
		Second_Origin = Point(2, 4),
		Second_Target = Point(2, 1),
		CustomPawn = "Poke_Shaymin",
	}
}
Poke_SeedFlare_A=Poke_SeedFlare:new{ UpgradeDescription = "When fired at a Gracidea, will damage all adjacent enemies.", Burst = true }

function Poke_SeedFlare:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_SeedFlare:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2)
	local revDir = GetDirection(p1-p2)
	local doBurst
	if not Board:IsBlocked(p2, PATH_PROJECTILE) then 
		if Board:GetItem(p2) == "Poke_Gracidea" and self.Burst then
			doBurst = true
		else
			damage.sItem = "Poke_SeedFlareItem"
		end
	else 
		damage.iDamage = 3 
		damage.iTerrain = TERRAIN_FOREST
		damage.sSound = "Science_KO_Crack_OnKill"
	end
	ret:AddDamage(SpaceDamage(p1, 0, revDir))		--this is here for opportunities to self-damage to enable Eternal Life
	ret:AddArtillery(p1, damage, "effects/shotup_seedflare.png", PROJ_DELAY)
	if doBurst then 
		for i = DIR_START, DIR_END do
			local curr = p2 + DIR_VECTORS[i]
			if Board:GetPawn(curr) and Board:GetPawn(curr):GetTeam() == TEAM_ENEMY then ret:AddDamage(SpaceDamage(curr, 3)) end
		end
	end
	return ret
end

Poke_PetalBlizzard=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/PetalBlizzard.png",	
	Rarity = 3,
	Name = "Petal Blizzard",
	Description = "Strikes and pushes all units in a two tiles radius in the chosen direction.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	Range = 2,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Range", "+1 Damage" },
	UpgradeCost = { 2, 2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 3),
		CustomPawn = "Poke_Xerneas",
	}
}
Poke_PetalBlizzard_A=Poke_PetalBlizzard:new{ UpgradeDescription = "Affects targets in a three tile radius.", Range = 3 }
Poke_PetalBlizzard_B=Poke_PetalBlizzard:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2 }
Poke_PetalBlizzard_AB=Poke_PetalBlizzard:new{ Range = 3, Damage = 2 }

-- function Poke_PetalBlizzard:GetTargetArea(p1)
	-- local ret = PointList()
	-- ret:push_back(p1)
	-- for dir = DIR_START, DIR_END do
		-- ret:push_back(p1+DIR_VECTORS[dir])
	-- end
	-- return ret
-- end

function Poke_PetalBlizzard:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local targets = extract_table(general_DiamondTarget(p1, self.Range))
	local dir = GetDirection(p2-p1)
	ret:AddAnimation(p1, "petalblizzardAnim")
	for i = self.Range, 1, -1 do
		for k = 1, #targets do
			if p1:Manhattan(targets[k]) == i then
			--we have to hit the furthest tiles first, so we just iterate on the entire area self.Range times
				if math.random(1, self.Range) == 1 then 
					local visual = SpaceDamage(targets[k] + DIR_VECTORS[dir] * math.random(2, 3))
					visual.bHide = true
					ret:AddProjectile(targets[k], visual, "effects/petal", NO_DELAY) 
				end
				if Board:GetPawn(targets[k]) and targets[k] ~= p1 then ret:AddSafeDamage(SpaceDamage(targets[k], self.Damage, dir)) end
			end
		end
		ret:AddDelay(-1)
	end
	return ret
end

Poke_Moonblast=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Moonblast.png",	
	Rarity = 3,
	Name = "Moonblast",
	Description = "Deal damage in an X-shaped zone.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 8,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2, 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(3,3),
		Target = Point(1,1),
		Enemy1 = Point(1, 1),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(0, 0),
		Enemy3 = Point(2, 0),
		Enemy3 = Point(0, 2),
		CustomPawn = "Poke_Xerneas",
	}
}
Poke_Moonblast_A=Poke_Moonblast:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 3 }
Poke_Moonblast_B=Poke_Moonblast:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 3 }
Poke_Moonblast_AB=Poke_Moonblast:new{ Damage = 4 }

function Poke_Moonblast:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(p1+DIR_VECTORS[dir]*j+DIR_VECTORS[(dir+1)%4]*j)
		end
	end
	return ret
end

function Poke_Moonblast:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "moonblastAnim"
	ret:AddDamage(damage)
	for dir = DIR_START, DIR_END do 
		damage.loc = p2+DIR_VECTORS[dir]+DIR_VECTORS[(dir+1)%4]
		ret:AddDamage(damage)
	end
	return ret
end



Poke_EternalLife=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/EternalLife.png",	
	Rarity = 3,
	Name = "Eternal Life",
	Description = "Heals all allies to full life by draining enemies. The effort puts the user to sleep for one turn.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	Range = 2,
	PathSize = 1,
	PowerCost = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 3),
		CustomPawn = "Poke_Xerneas",
	}
}

function Poke_EternalLife:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	return ret
end

function Poke_EternalLife:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local enemies = Board:GetPawns(TEAM_ENEMY)
	local allies = Board:GetPawns(TEAM_PLAYER)
	local enemyList = {}
	local allyList = {}
	for _, i in ipairs(extract_table(enemies)) do
		enemyList[#enemyList + 1] = {id = i, hp = Board:GetPawn(i):GetHealth()}
	end
	for _, i in ipairs(extract_table(allies)) do
		if Board:GetPawn(i):IsDamaged() then allyList[#allyList + 1] = {id = i, hp = Board:GetPawn(i):GetMaxHealth() - Board:GetPawn(i):GetHealth()} end
	end
	LOG(#enemyList, #allyList)
	if #enemyList == 0 or #allyList == 0 then return ret end
	while #enemyList > 0 and #allyList > 0 do
		local randAlly = 1 --math.random(#allyList)
		local randEnemy = 1 --math.random(#enemyList)
		local randAllyId = allyList[randAlly].id
		local randEnemyId = enemyList[randEnemy].id
		ret:AddArtillery(Board:GetPawn(randEnemyId):GetSpace(), SpaceDamage(Board:GetPawn(randAllyId):GetSpace(), -1), "effects/shotup_grid.png", NO_DELAY)
		ret:AddSafeDamage(SpaceDamage(Board:GetPawn(randEnemyId):GetSpace(), 1))
		allyList[randAlly].hp = allyList[randAlly].hp - 1
		if allyList[randAlly].hp == 0 then table.remove(allyList, randAlly) end
		enemyList[randEnemy].hp = enemyList[randEnemy].hp - 1
		if Board:GetPawn(randEnemyId):IsAcid() then enemyList[randEnemy].hp = enemyList[randEnemy].hp - 1 end
		if enemyList[randEnemy].hp == 0 then table.remove(enemyList, randEnemy) end
		ret:AddDelay(0.1)
	end
	ret:AddDelay(1)
	local sleepDamage = SpaceDamage(p1)
	sleepDamage.iSleep = 1
	ret:AddDamage(sleepDamage)
	ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_Xerneas_special_sleep"))
	return ret
end



Poke_Reflect=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Reflect.png",	
	Rarity = 3,
	Name = "Reflect",
	Description = "Reflects all queued attacks currently targeting the user.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	Range = 0,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+2 Range", "+4 Range" },
	UpgradeCost = { 1, 2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 3),
		CustomPawn = "Poke_ArmoredMewtwo",
	}
}
Poke_Reflect_A=Poke_Reflect:new{ UpgradeDescription = "Can reflect from tiles within a 2 tile radius.", Range = 2 }
Poke_Reflect_B=Poke_Reflect:new{ UpgradeDescription = "Can reflect from tiles within a 4 tile radius.", Range = 4 }
Poke_Reflect_AB=Poke_Reflect:new{ Range = 6 }

function Poke_Reflect:GetTargetArea(p1)
	local ret = PointList()
	local targets = extract_table(general_DiamondTarget(p1, self.Range))
	if self.Range == 0 then
		ret:push_back(p1)
	-- for dir = DIR_START, DIR_END do
		-- ret:push_back(p1+DIR_VECTORS[dir])
	else	
		for _, tile in ipairs(targets) do
			ret:push_back(tile)
		end
	end
	return ret
end

function Poke_Reflect:GetSkillEffect(p1, p2)
	--for each enemy, look at their queued skill, generate a skill effect targeting the same tile, loop on it, if it targets the Reflect tile, reflect
	local ret = SkillEffect()
	ret:AddAnimation(p2, "ExploRepulse1")
	for _, id in ipairs(extract_table(Board:GetPawns(TEAM_ENEMY))) do
		local pawn = Board:GetPawn(id)
		if pawn and pawn:GetQueuedTarget() ~= Point(-1, -1) and _G[pawn:GetQueuedWeapon()] then
			local fx = _G[pawn:GetQueuedWeapon()]:GetSkillEffect(pawn:GetSpace(), pawn:GetQueuedTarget())
			for _, spaceDamage in ipairs(extract_table(fx.q_effect)) do
				if spaceDamage.loc == p2 then 
					local reflectDamage = SpaceDamage(pawn:GetSpace(), spaceDamage.iDamage)
					if spaceDamage:GetType() == 2 then			--projectile
						ret:AddProjectile(p2, reflectDamage, spaceDamage:GetProjectileArt(), PROJ_DELAY)
					elseif spaceDamage:GetType() == 1 then		--artillery
						ret:AddArtillery(p2, reflectDamage, spaceDamage:GetProjectileArt(), PROJ_DELAY)
					elseif spaceDamage:GetMoveType() == 3 then	--melee
						ret:AddDamage(reflectDamage)
					else
						ret:AddDamage(reflectDamage)
					end
					ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", id))
				end
			end
		end
	end
	return ret
end



Poke_Teleport=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Teleport.png",	
	Rarity = 3,
	Name = "Teleport",
	Description = "Teleports a target to another location. Can target buildings to teleport the civilians to safety, evacuating the building fully.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	Range = 3,
	PathSize = 1,
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = { "+2 Range", "Shunt" },
	UpgradeCost = { 1, 2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,2),
		Enemy = Point(2, 2),
		Second_Origin = Point(2,3),
		Second_Target = Point(1,0),
		Second_Click = Point(1, 0),
		Water = Point(1,0),
		CustomPawn = "Poke_ArmoredMewtwo",
	}
}
Poke_Teleport_A=Poke_Teleport:new{ UpgradeDescription = "Can teleport targets two tiles further.", Range = 5 }
Poke_Teleport_B=Poke_Teleport:new{ UpgradeDescription = "Can teleport targets into mountains and buildings, killing them, or into units, dealing damage to both equal to the lowest health of the two.", Shunt = true }
--inspired by an ability from Fell Seal, great game
Poke_Teleport_AB=Poke_Teleport:new{ Range = 5, Shunt = true }

function Poke_Teleport:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	for i = DIR_START, DIR_END do
		local curr = p1 + DIR_VECTORS[i]
		if Board:IsBuilding(curr) or (Board:GetPawn(curr) and not Board:GetPawn(curr):IsGuarding()) then ret:push_back(curr) end
	end
	return ret
end

function Poke_Teleport:IsTwoClickException(p1,p2)
	return Board:IsBuilding(p2)
end

function Poke_Teleport:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	if Board:IsBuilding(p2) then return ret end
	local targets = extract_table(general_DiamondTarget(p2, self.Range))
	for k = 1, #targets do
		local tile = targets[k]
		if not Board:IsBlocked(tile, PATH_PROJECTILE) or self.Shunt and (Board:GetTerrain(tile) == TERRAIN_MOUNTAIN or Board:GetTerrain(tile) == TERRAIN_BUILDING or Board:GetPawn(tile)) then ret:push_back(tile) end
	end
	return ret
end

function Poke_Teleport:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	if Board:IsBuilding(p2) then
		ret:AddScript([[
			local p = ]].. p2:GetString() ..[[;
			Board:SetPopulated(false, p);
			Board:Ping(p, GL_Color(255,255,255,1));
			Game:TriggerSound("/ui/battle/population_points");
		]])
	else
		ret:AddDamage(SpaceDamage(p2))
	end
	return ret
end

function Poke_Teleport:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local moverHp = Board:GetPawn(p2):GetHealth()
	if Board:GetPawn(p2):IsArmor() and not Board:GetPawn(p2):IsAcid() then moverHp = moverHp + 1 end
	local targetHp = 100
	if Board:GetPawn(p3) then targetHp = Board:GetPawn(p3):GetHealth() end
	if Board:GetPawn(p2):IsArmor() and not Board:GetPawn(p2):IsAcid() then targetHp = targetHp + 1 end
	if (Board:GetTerrain(p3) == TERRAIN_MOUNTAIN and Board:GetHealth(p3) == 2) or (Board:GetTerrain(p3) == TERRAIN_BUILDING and Board:GetHealth(p3) > moverHp) then
		--we don't want corpses on the same tile as a mountain/building that will be standing 
		ret:AddScript(string.format("Board:GetPawn(%s):SetCorpse(false)", p2:GetString()))
	end
	ret:AddTeleport(p2, p3, FULL_DELAY)
	if Board:IsBlocked(p3, PATH_PROJECTILE) then 
		local hadShield = false
		local wasFrozen = false
		--make it go through shield and readd, otherwise one pawn survives
		if Board:IsShield(p3) then
			hadShield = true
			Board:SetShield(p3, false, true)
		end
		if Board:IsFrozen(p3) then
			wasFrozen = true
			Board:SetFrozen(p3, false, true)
		end
		ret:AddDamage(SpaceDamage(p3, math.min(moverHp, targetHp))) 
		if hadShield then Board:SetShield(p3, true, true) end
		if wasFrozen then Board:SetFrozen(p3, true, true) end
	end
	return ret
end



Poke_TakeDown = Brute_Beetle:new{
	Class = "TechnoVek",
	Icon = "weapons/TakeDown.png",	
	Rarity = 3,
	Name = "Take Down",
	Description = "Strike a target and push it back, taking damage equal to half the damage dealt, rounded down.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	SelfDamage = 1,
	PathSize = 4,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 3},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "Poke_Beldum",
	}
}

function Poke_TakeDown:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, self.PathSize do
			local curr = point + DIR_VECTORS[i] * j
			ret:push_back(curr)
			if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
		end
	end
	return ret
end

function Poke_TakeDown:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)

	local pathing = PATH_PROJECTILE
	local doDamage = true
	local target = p2
	local distance = p1:Manhattan(target)
	
	if not Board:IsBlocked(target,pathing) then -- dont attack an empty edge square, just run to the edge
		doDamage = false
		target = target + DIR_VECTORS[direction]
	end

	local damage = SpaceDamage(target, self.Damage, direction)
	damage.sSound = self.ImpactSound
	local amountDealt = self.Damage
	local pawnHit = Board:GetPawn(target)
	if pawnHit then
		if Board:GetPawn(p1) and Board:GetPawn(p1):IsBoosted() then amountDealt = amountDealt + 1 end
		if pawnHit:IsAcid() then
			amountDealt = amountDealt * 2
		elseif pawnHit:IsArmor() then
			amountDealt = amountDealt - 1
		end
		amountDealt = math.min(amountDealt, pawnHit:GetHealth())
	else
		amountDealt = 0
	end
	
	if distance == 1 and doDamage then
		ret:AddMelee(p1,damage, NO_DELAY)
	else
		ret:AddCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[direction]), NO_DELAY)--FULL_DELAY)

		local temp = p1 
		while temp ~= target  do 
			temp = temp + DIR_VECTORS[direction]
			if temp ~= target then
				ret:AddDelay(0.06)
			end
		end
		
		if doDamage then ret:AddDamage(damage) end
	
	end
	if doDamage then ret:AddDamage(SpaceDamage(target - DIR_VECTORS[direction], math.floor(amountDealt / 2))) end
	
	return ret
end

Poke_TakeDown_A=Poke_TakeDown:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_TakeDown_B=Poke_TakeDown:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_TakeDown_AB=Poke_TakeDown:new{ Damage = 4 }


Poke_ZenHeadbutt = Brute_Beetle:new{
	Class = "TechnoVek",
	Icon = "weapons/ZenHeadbutt.png",	
	Rarity = 3,
	Name = "Zen Headbutt",
	Description = "Strike a target and push it back, flipping adjacent enemies on both sides of the target.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	SelfDamage = 0,
	PathSize = 7,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 3},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,1),
		Enemy3 = Point(3,1),
		Target = Point(2,1),
		CustomPawn = "Poke_Beldum",
	}
}

function Poke_ZenHeadbutt:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, self.PathSize do
			local curr = point + DIR_VECTORS[i] * j
			ret:push_back(curr)
			if Board:IsBlocked(curr, PATH_PROJECTILE) then break end
		end
	end
	return ret
end

function Poke_ZenHeadbutt:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)

	local pathing = PATH_PROJECTILE
	local doDamage = true
	local target = p2
	local distance = p1:Manhattan(target)
	local user = Board:GetPawn(p1)
	if not user then return ret end
	local resetAnim
	if user:GetCustomAnim() == "Poke_Metagross" and (p1:Manhattan(p2) > 1 or not Board:IsBlocked(p2, PATH_PROJECTILE)) and not Board:IsTipImage() then
		resetAnim = true
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_Metagross_hover"))
	end
	ret:AddAnimation(p1, "ExploRepulseSmall", ANIM_REVERSE)
	ret:AddDelay(0.5)
	if not Board:IsBlocked(target,pathing) then -- dont attack an empty edge square, just run to the edge
		doDamage = false
		target = target + DIR_VECTORS[direction]
	end

	local damage = SpaceDamage(target, self.Damage, direction)
	damage.sSound = self.ImpactSound
	
	if distance == 1 and doDamage then
		ret:AddMelee(p1,damage, NO_DELAY)
	else
		ret:AddCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[direction]), NO_DELAY)--FULL_DELAY)

		local temp = p1 
		while temp ~= target do 
			temp = temp + DIR_VECTORS[direction]
			if temp ~= target then ret:AddDelay(0.06) end
		end
		
		if doDamage then ret:AddDamage(damage) end
	
	end

		local damage = SpaceDamage(p2 + DIR_VECTORS[(direction+1)%4], 0, DIR_FLIP)
		damage.sAnimation = "confusionAnim"
		ret:AddDamage(damage)
		damage.loc = p2 + DIR_VECTORS[(direction-1)%4]
		ret:AddDamage(damage)
	
	if resetAnim then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", (target - DIR_VECTORS[direction]):GetString(), "Poke_Metagross")) end
	return ret
end

Poke_ZenHeadbutt_A=Poke_ZenHeadbutt:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_ZenHeadbutt_B=Poke_ZenHeadbutt:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_ZenHeadbutt_AB=Poke_ZenHeadbutt:new{ Damage = 4 }


Poke_MetalClaw = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/MetalClaw.png",	
	Rarity = 3,
	Name = "Metal Claw",
	Description = "Strike a target two times with sharp claws. Each time this is used, it will strike one more time for the rest of the mission.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	SelfDamage = 0,
	PathSize = 1,
	PowerCost = 0,
	Strikes = 2,
	Upgrades = 2,
	UpgradeList = {"+1 Strike", "+1 Damage"},
	UpgradeCost = {2, 3},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,3),
		Target = Point(2,3),
		CustomPawn = "Poke_Beldum",
	}
}

function Poke_MetalClaw:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local strikes = self.Strikes
	if GetCurrentMission() then 
		if not GetCurrentMission().MetalClawUses then GetCurrentMission().MetalClawUses = 0 end
		strikes = self.Strikes + GetCurrentMission().MetalClawUses
	end
	local anim = Board:GetPawn(p1):GetCustomAnim()
	if anim == "Poke_Metang" and not Board:IsTipImage() then 
		-- Board:GetPawn(p1):SetCustomAnim("Poke_Metang_swipe") 
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_Metang_swipe"))
	end
	for i = 1, strikes do
		local damage = SpaceDamage(p2, self.Damage)
		damage.sImageMark = MultishotLib:getImageMark(self.Damage, strikes, p1, p2)
		damage.sAnimation = "metalclawanim_"..i%2
		ret:AddMelee(p1, damage)
	end
	if GetCurrentMission() and not Board:IsTipImage() then ret:AddScript("GetCurrentMission().MetalClawUses = "..GetCurrentMission().MetalClawUses + 1) end
	if anim == "Poke_Metang" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), anim)) end
	return ret
end

Poke_MetalClaw_A=Poke_MetalClaw:new{ UpgradeDescription = "Adds one more strike.", Strikes = 3 }
Poke_MetalClaw_B=Poke_MetalClaw:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_MetalClaw_AB=Poke_MetalClaw:new{ Strikes = 3, Damage = 2 }


Poke_MeteorMash = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/MeteorMash.png",	
	Rarity = 3,
	Name = "Meteor Mash",
	Description = "Strike a target three times with metal fists. Each time this is used, it will strike one more time for the rest of the mission. Pushes on the final hit. Can also self-target to hit all adjacent tiles once.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	SelfDamage = 0,
	PathSize = 1,
	PowerCost = 0,
	Strikes = 3,
	Upgrades = 2,
	UpgradeList = {"+1 Strike", "+1 Damage"},
	UpgradeCost = {2, 3},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,3),
		Target = Point(2,3),
		CustomPawn = "Poke_Beldum",
	}
}

function Poke_MeteorMash:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		ret:push_back(point + DIR_VECTORS[i])
	end
	ret:push_back(point)
	return ret
end

function Poke_MeteorMash:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	
	local strikes = self.Strikes
	if GetCurrentMission() then 
		if not GetCurrentMission().MeteorMashUses then GetCurrentMission().MeteorMashUses = 0 end
		strikes = self.Strikes + GetCurrentMission().MeteorMashUses
	end
	if p1 ~= p2 then
		local direction = GetDirection(p2 - p1)
		for i = 1, strikes do
			local damage = SpaceDamage(p2, self.Damage)
			if i == strikes then damage.iPush = direction end
			damage.sAnimation = "metalpunch"..((i%2)+1).."_"..direction
			damage.sImageMark = MultishotLib:getImageMark(self.Damage, strikes, p1, p2)
			ret:AddSound("/weapons/titan_fist")
			ret:AddMelee(p1, damage)
		end
	else
		for dir = DIR_START, DIR_END do
			local damage = SpaceDamage(p1 + DIR_VECTORS[dir], self.Damage, dir)
			damage.sAnimation = "metalpunch1_"..dir
			ret:AddDamage(damage)
		end
	end
	if GetCurrentMission() and not Board:IsTipImage() then ret:AddScript("GetCurrentMission().MeteorMashUses = "..GetCurrentMission().MeteorMashUses + 1) end
	return ret
end

Poke_MeteorMash_A=Poke_MeteorMash:new{ UpgradeDescription = "Adds one more strike.", Strikes = 4 }
Poke_MeteorMash_B=Poke_MeteorMash:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_MeteorMash_AB=Poke_MeteorMash:new{ Strikes = 4, Damage = 2 }


Poke_Bite = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Bite.png",	
	Rarity = 3,
	Name = "Bite",
	Description = "Bite a target with sharp fangs and drag it to an adjacent space.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	SelfDamage = 0,
	PathSize = 1,
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 3},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		-- Second_Origin = Point(2,2),
		-- Second_Target = Point(2,2),
		-- Second_Click = Point(2,2),
		CustomPawn = "Poke_Gible",
	}
}

function Poke_Bite:IsTwoClickException(p1,p2)
	if not Board:GetPawn(p2) then return true end
	if Board:GetPawn(p2):IsGuarding() then return true end
	if #extract_table(self:GetSecondTargetArea(p1,p2)) == 0 then return true end
	return false
end

function Poke_Bite:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local direction = GetDirection(p2 - p1)
	for i = DIR_START, DIR_END do
		if not Board:IsBlocked(p1 + DIR_VECTORS[i], Board:GetPawn(p1):GetPathProf()) and 
		   --not Board:IsBlocked(p2 + DIR_VECTORS[i], PATH_PROJECTILE) and
		   i ~= direction then ret:push_back(p2 + DIR_VECTORS[i]) end
		if i == (direction + 2)%4 and not Board:IsBlocked(p1 - DIR_VECTORS[direction], Board:GetPawn(p1):GetPathProf()) then ret:push_back(p1) end
	end
	return ret
end

function Poke_Bite:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "bite_"..direction
	ret:AddMelee(p1, damage)
	if Board:IsTipImage() then		--kept crashing when done the normal way for some reason
		ret:AddCharge(Board:GetSimplePath(p1, p1 - DIR_VECTORS[direction]), NO_DELAY)
		ret:AddCharge(Board:GetSimplePath(p2, p1), FULL_DELAY)
		ret:AddDelay(2)
	end
	return ret
end

function Poke_Bite:GetFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local direction2 = GetDirection(p3 - p2)
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "bite_"..direction
	if Board:IsBlocked(p2 + DIR_VECTORS[direction2], PATH_PROJECTILE) then 
		damage.iPush = direction2 
		ret:AddCharge(Board:GetSimplePath(p1, p1 + DIR_VECTORS[direction2]), NO_DELAY)
		ret:AddDamage(damage)
	else
		ret:AddMelee(p1, damage)
		ret:AddCharge(Board:GetSimplePath(p1, p1 + DIR_VECTORS[direction2]), NO_DELAY)
		ret:AddCharge(Board:GetSimplePath(p2, p2 + DIR_VECTORS[direction2]), FULL_DELAY)
	end
	return ret
end

Poke_Bite_A=Poke_Bite:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_Bite_B=Poke_Bite:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_Bite_AB=Poke_Bite:new{ Damage = 3 }


Poke_Crunch = Poke_Bite:new{
	Class = "TechnoVek",
	Icon = "weapons/Crunch.png",	
	Rarity = 3,
	Name = "Crunch",
	Description = "Crunch a target with sharp fangs and drag it to an adjacent space.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	SelfDamage = 0,
	PathSize = 1,
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 3},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		-- Second_Origin = Point(2,1),
		-- Second_Target = Point(2,3),
		-- Second_Click = Point(2, 2),
		CustomPawn = "Poke_Gible",
	}
}

Poke_Crunch_A=Poke_Crunch:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_Crunch_B=Poke_Crunch:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_Crunch_AB=Poke_Crunch:new{ Damage = 4 }


Poke_Earthquake=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Earthquake.png",	
	Rarity = 3,
	Name = "Earthquake",
	Description = "Damages all non-flying units in an area and flips their attack direction. Turns sand into smoke and breaks cracked tiles.",
	Push = 1,--TOOLTIP HELPER
	Damage = 3,
	PathSize = 8,	
	PowerCost = 0,
	Range = 1,
	HitBuildings = true,
	Upgrades = 2,
	UpgradeList = { "+1 Area", "Buildings immune" },
	UpgradeCost = { 2, 1 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy1 = Point(2,2),
		Enemy2 = Point(1,1),
		Building1 = Point(3,0),
		Building2 = Point(4,0),
		CustomPawn = "Poke_Gible",
		CustomEnemy = "Scorpion2",
	}
}
Poke_Earthquake_A=Poke_Earthquake:new{ UpgradeDescription = "Affects tiles in a larger radius.", Range = 2 }
Poke_Earthquake_B=Poke_Earthquake:new{ UpgradeDescription = "Doesn't affect buildings.", HitBuildings = false }
Poke_Earthquake_AB=Poke_Earthquake:new{ Range = 2, HitBuildings = false }

function Poke_Earthquake:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_Earthquake:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local targets = extract_table(general_DiamondTarget(p2, self.Range))
	ret:AddSound("/props/cataclysm")
	ret:AddScript("Board:StartShake(2)")
	for k = 1, #targets do
		local pawn = Board:GetPawn(targets[k])
		if (pawn and not pawn:IsFlying()) or (Board:IsBuilding(targets[k]) and self.HitBuildings) or Board:IsCracked(targets[k]) or Board:IsPod(targets[k]) then 
			ret:AddDamage(SpaceDamage(targets[k], self.Damage, DIR_FLIP)) 
		elseif Board:GetTerrain(targets[k]) == TERRAIN_SAND then
			local damage = SpaceDamage(targets[k])
			damage.iSmoke = 1
			damage.iTerrain = TERRAIN_ROAD
			ret:AddDamage(damage)
		else
			ret:AddDamage(SpaceDamage(targets[k], DAMAGE_ZERO))	--for UX, otherwise it's hard to understand the area it hits
		end
		ret:AddBounce(targets[k], 1 + self.Range * 2 - p2:Manhattan(targets[k]))
	end
	return ret
end


Poke_RockThrow=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/RockThrow.png",	
	Rarity = 3,
	Name = "Rock Throw",
	Description = "Throw a rock at a target, pushing it back.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 1,
	UpgradeList = {"+1 Damage"},
	UpgradeCost = {1},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy = Point(2, 1),
		CustomPawn = "Poke_Larvitar",
	}
}

Poke_RockThrow_A=Poke_RockThrow:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2 }

function Poke_RockThrow:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local target = GetProjectileEnd(p1, p1 + DIR_VECTORS[dir])
	ret:AddProjectile(SpaceDamage(target, self.Damage, dir), "effects/shot_mechrock")
	return ret
end


Poke_RockSlide=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/RockSlide.png",	
	Rarity = 3,
	Name = "Rock Slide",
	Description = "Causes rocks to fall down on the target and two adjacent tiles.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "Stealth Rocks"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy1 = Point(1, 1),
		Enemy2 = Point(3, 1),
		CustomPawn = "Poke_Larvitar",
	}
}

Poke_RockSlide_A=Poke_RockSlide:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 3 }
Poke_RockSlide_B=Poke_RockSlide:new{ UpgradeDescription = "Adds Stealth Rocks to hit tiles that are empty. Stealth Rocks deal 1 damage to units moving onto that tile, doubled against flying units.", StealthRocks = true }
Poke_RockSlide_AB=Poke_RockSlide:new{ Damage = 3, StealthRocks = true }

function Poke_RockSlide:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_RockSlide:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	for i = -1, 1 do
		local curr = p2 + DIR_VECTORS[(dir+1)%4] * i
		local pawn = Board:GetPawn(curr)
		local damage = SpaceDamage(curr, self.Damage)
		if self.StealthRocks and 
		   (not Board:IsBlocked(curr, PATH_PROJECTILE) or 
		   (pawn and Board:IsDeadly(damage, pawn) and Board:GetTerrain(curr) ~= TERRAIN_WATER and Board:GetTerrain(curr) ~= TERRAIN_HOLE)) then 
			if Board:IsTipImage() then
				damage.sItem = "Poke_StealthRock"
			else
				damage.sScript = string.format("modApi:runLater(function() Board:SetItem(%s, %q) end)", curr:GetString(), "Poke_StealthRock")
			end
		end
		ret:AddDropper(damage,"effects/shotdown_rock.png")
	end
	return ret
end


Poke_StoneEdge=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/StoneEdge.png",	
	Rarity = 3,
	Name = "Stone Edge",
	Description = "Strikes three tiles with a powerful blade of stone.",
	Push = 1,--TOOLTIP HELPER
	Damage = 3,
	PathSize = 8,	
	PowerCost = 0,
	Range = 1,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = {"+1 Range", "Stealth Rocks"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy1 = Point(1, 1),
		Enemy2 = Point(3, 1),
		Second_Origin = Point(2,3),
		Second_Target = Point(1,1),
		Second_Click = Point(1,1),
		CustomPawn = "Poke_Larvitar",
	}
}

Poke_StoneEdge_A=Poke_StoneEdge:new{ UpgradeDescription = "Hits up to five tiles.", Range = 2, Description = "Strikes up to five tiles with a powerful blade of stone.", }
Poke_StoneEdge_B=Poke_StoneEdge:new{ UpgradeDescription = "Adds Stealth Rocks to hit tiles that are empty. Stealth Rocks deal 1 damage to units moving onto that tile, doubled against flying units.", StealthRocks = true }
Poke_StoneEdge_AB=Poke_StoneEdge:new{ Range = 2, StealthRocks = true, Description = "Strikes up to five tiles with a powerful blade of stone.", }

Emitter_StoneEdgeRocks = Emitter:new{
	image = "effects/rock.png",
	variance = 35,
	y = -1,
	timer = 1,
	angle = -90,
	rot_speed = 0,
	angle_variance = 0,
	lifespan = 0.15,
	birth_rate = 3,
	speed = 10,
	seed = 4,
	min_alpha = 1,
	max_alpha = 1,
	gravity = false,
	layer = LAYER_FRONT,
}

Emitter_StoneEdgeLines = Emitter:new{
	image = "effects/stoneedgeline.png",
	variance = 0,
	variance_x = 15,
	variance_y = 5,
	timer = 0.5,
	y = 0,
	angle = 0,
	rot_speed = 0,
	angle_variance = 0,
	lifespan = 0.2,
	birth_rate = 2,
	speed = 0.1,
	seed = 4,
	min_alpha = 0.3,
	max_alpha = 0.8,
	gravity = false,
	random_rot = false,
	layer = LAYER_FRONT,
}

function Poke_StoneEdge:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_StoneEdge:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	for i = -1 * self.Range, self.Range do
		local curr = p2 + DIR_VECTORS[(dir+1)%4] * i
		local pawn = Board:GetPawn(curr)
		local damage = SpaceDamage(curr, self.Damage)
		if self.StealthRocks and 
		   (not Board:IsBlocked(curr, PATH_PROJECTILE) or 
		   (pawn and Board:IsDeadly(damage, pawn) and Board:GetTerrain(curr) ~= TERRAIN_WATER and Board:GetTerrain(curr) ~= TERRAIN_HOLE)) then 
			if Board:IsTipImage() then
				damage.sItem = "Poke_StealthRock"
			else
				damage.sScript = string.format("modApi:runLater(function() Board:SetItem(%s, %q) end)", curr:GetString(), "Poke_StealthRock")
			end
		end
		ret:AddDamage(damage)
		ret:AddEmitter(curr, "Emitter_StoneEdgeLines")
		ret:AddEmitter(curr, "Emitter_StoneEdgeRocks")
	end
	return ret
end

function Poke_StoneEdge:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local direction = GetDirection(p2 - p1)
	for i = DIR_START, DIR_END do
		for j = 1, self.Range do
			ret:push_back(p2 + DIR_VECTORS[i] * j)
		end
	end
	return ret
end

function Poke_StoneEdge:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local dir = GetDirection(p3-p2)
	local dist = p2:Manhattan(p3)
	for i = -1 * dist, dist do
		local curr = p2 + DIR_VECTORS[dir] * i
		local pawn = Board:GetPawn(curr)
		local damage = SpaceDamage(curr, self.Damage)
		if self.StealthRocks and (not Board:IsBlocked(curr, PATH_PROJECTILE) or (pawn and Board:IsDeadly(damage, pawn))) then 
			if Board:IsTipImage() then
				damage.sItem = "Poke_StealthRock"
			else
				damage.sScript = string.format("modApi:runLater(function() Board:SetItem(%s, %q) end)", curr:GetString(), "Poke_StealthRock")
			end
		end
		ret:AddDamage(damage)
		ret:AddEmitter(curr, "Emitter_StoneEdgeLines")
		ret:AddEmitter(curr, "Emitter_StoneEdgeRocks")
	end
	return ret
end


Poke_Sandstorm=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Sandstorm.png",	
	Rarity = 3,
	Name = "Sandstorm",
	Description = "Creates sand on grounded tiles in a large area.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 8,	
	PowerCost = 0,
	SetWeather = false,
	Range = 2,
	Upgrades = 1,
	UpgradeList = { "Set Weather" },
	UpgradeCost = { 3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,2),
		Enemy = Point(2, 2),
		CustomPawn = "Poke_Larvitar",
	}
}
Poke_Sandstorm_A=Poke_Sandstorm:new{ UpgradeDescription = "For the rest of the battle, damages all Vek for 1 HP at the start of the Vek's turn.", SetWeather = true }

-- Emitter_PermaWind_1 = Emitter_Wind_0:new{ timer = -1, x = -60, y = 0, angle = 40, burst_count = 200, max_particles = 600, min_alpha = 0.3, max_alpha = 0.5, layer = LAYER_FRONT}  --right

function Poke_Sandstorm:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_Sandstorm:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local targets = extract_table(general_DiamondTarget(p2, self.Range))
	for k = 1, #targets do
		local terrain = Board:GetTerrain(targets[k])
		if terrain == TERRAIN_ROAD or terrain == TERRAIN_FOREST or terrain == TERRAIN_RUBBLE or terrain == TERRAIN_ACID or terrain == TERRAIN_FIRE or terrain == TERRAIN_ICE then
			ret:AddScript(string.format("Board:SetTerrain(%s, %s)", targets[k]:GetString(), TERRAIN_SAND))
		elseif terrain == TERRAIN_MOUNTAIN or terrain == TERRAIN_BUILDING then
			ret:AddScript(string.format("CustomAnim:add(%s, %q)", targets[k]:GetString(), "sandAnim_front"))
			ret:AddScript(string.format("CustomAnim:add(%s, %q)", targets[k]:GetString(), "sandAnim_back"))
		end
	end
	if not self.SetWeather then 
		ret:AddEmitter(Point(3,3), "Emitter_Wind_1")
	elseif not Board:IsTipImage() then
		-- if GetCurrentMission() and (not GetCurrentMission().Weather or not GetCurrentMission().Weather == "Sandstorm") then 
			-- ret:AddEmitter(Point(3,3), "Emitter_PermaWind_1") 
		-- end
		-- ret:AddScript("GetCurrentMission().Weather = \"Sandstorm\"")
		-- ret:AddScript("Board:SetWeather(0,RAIN_ACID,Point(0,0),Point(8,8),-1)")
		-- ret:AddScript("Board:SetWeather(0,RAIN_NORMAL,Point(0,0),Point(8,8),-1)")
		-- ret:AddScript("Board:SetWeather(0,RAIN_SNOW,Point(0,0),Point(8,8),-1)")
		ret:AddScript(string.format("Weathers.AddWeather(%q, %s)", "Sandstorm", 1))
	end
	return ret
end


Poke_QuickAttack=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/QuickAttack.png",	
	Rarity = 3,
	Name = "Quick Attack",
	Description = "Dash or leap at a target, then dart away.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy1 = Point(2,1),
		Enemy2 = Point(2,4),
		-- Second_Origin = Point(2,1),
		Second_Target = Point(2,3),
		Second_Click = Point(2,3),
		CustomPawn = "Poke_Eevee",
	}
}

Poke_QuickAttack_A=Poke_QuickAttack:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_QuickAttack_B=Poke_QuickAttack:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_QuickAttack_AB=Poke_QuickAttack:new{ Damage = 3 }


function Poke_QuickAttack:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			-- if Board:GetPawn(p1+DIR_VECTORS[dir] * j) and not Board:IsBlocked(p1+DIR_VECTORS[dir] * (j-1), PATH_GROUND) then ret:push_back(p1+DIR_VECTORS[dir] * j) end
			if not (Board:IsBlocked(p1+DIR_VECTORS[dir] * j, PATH_PROJECTILE) and Board:IsBlocked(p1+DIR_VECTORS[dir] * (j-1), PATH_PROJECTILE)) then ret:push_back(p1+DIR_VECTORS[dir] * j) end
		end
	end
	return ret
end

function Poke_QuickAttack:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	if Board:IsBlocked(p2, PATH_PROJECTILE) then
		if p1:Manhattan(target) < p1:Manhattan(p2) then
			local move = PointList()
			move:push_back(p1)
			move:push_back(p2 - DIR_VECTORS[dir])
			ret:AddLeap(move, FULL_DELAY)
		else
			ret:AddCharge(Board:GetSimplePath(p1, p2 - DIR_VECTORS[dir]), FULL_DELAY)
		end
		ret:AddDamage(SpaceDamage(p2, self.Damage, dir))
	else
		if p1:Manhattan(target) < p1:Manhattan(p2) then
			local move = PointList()
			move:push_back(p1)
			move:push_back(p2)
			ret:AddLeap(move, FULL_DELAY)
		else
			ret:AddCharge(Board:GetSimplePath(p1, p2), FULL_DELAY)
		end
	end
	
	return ret
end

function Poke_QuickAttack:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local direction = GetDirection(p2 - p1)
	local curr = p2
	ret:push_back(p2)
	repeat
		curr = curr - DIR_VECTORS[direction]
		ret:push_back(curr)
	until (Board:IsBlocked(curr, PATH_MASSIVE) and curr ~= p1) or not Board:IsValid(curr)
	return ret
end

function Poke_QuickAttack:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	
	if not p3 or not Board:IsValid(p3) then p3 = p2 end
	
	local dir2 = GetDirection(p3-p2)
	local dir = GetDirection(p2-p1)
	local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	local moveTo = p2 - DIR_VECTORS[dir]
	if not Board:IsBlocked(p2, PATH_PROJECTILE) then moveTo = p2 end
	if p1:Manhattan(target) < p1:Manhattan(p2) then
		local move = PointList()
		move:push_back(p1)
		move:push_back(moveTo)
		ret:AddLeap(move, FULL_DELAY)
	else
		ret:AddCharge(Board:GetSimplePath(p1, moveTo), FULL_DELAY)
	end
	if moveTo ~= p2 then ret:AddDamage(SpaceDamage(p2, self.Damage, dir)) end
	if p2 == p3 then return ret end
	if Board:IsTipImage() then return ret end
	
	ret:AddDelay(0.1)
	if Board:IsBlocked(p3, PATH_PROJECTILE) then
		if moveTo:Manhattan(p3) == 1 and p3 ~= p1 then
			ret:AddMelee(moveTo, SpaceDamage(p3, self.Damage, dir2))
		elseif p3 == p1 then --p1 looks blocked apparently
			ret:AddCharge(Board:GetSimplePath(moveTo, p3), FULL_DELAY)
		else
			ret:AddCharge(Board:GetPath(moveTo, p3 - DIR_VECTORS[dir2], TEAM_PLAYER), FULL_DELAY)
			ret:AddDamage(SpaceDamage(p3, self.Damage, dir2))
		end
	else
		ret:AddCharge(Board:GetPath(moveTo, p3, TEAM_PLAYER), NO_DELAY)
		--GetSimplePath doesn't work if charging past p1 because p1 is still blocked
	end
	return ret
end


Poke_ZippyZap=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/ZippyZap.png",	
	Rarity = 3,
	Name = "Zippy Zap",
	Description = "Dash in up to 2 directions, phasing through terrain and units. Shocks and damages units. Can hit the same unit twice.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy1 = Point(2,2),
		Enemy1 = Point(2,3),
		-- Second_Origin = Point(2,1),
		Second_Target = Point(2,4),
		Second_Click = Point(2,4),
		CustomPawn = "Poke_Eevee",
	}
}

Poke_ZippyZap_A=Poke_ZippyZap:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_ZippyZap_B=Poke_ZippyZap:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_ZippyZap_AB=Poke_ZippyZap:new{ Damage = 3 }


function Poke_ZippyZap:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			if not Board:IsBlocked(p1+DIR_VECTORS[dir] * j, PATH_GROUND) then ret:push_back(p1+DIR_VECTORS[dir] * j) end
		end
	end
	return ret
end

function Poke_ZippyZap:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddCharge(move, NO_DELAY)
	local temp = p1 + DIR_VECTORS[dir]
	while temp ~= p2 do 
		local damage = SpaceDamage(temp, self.Damage)
		damage.iShocked = 1
		ret:AddDamage(damage)
		temp = temp + DIR_VECTORS[dir]
		if temp ~= p2 then ret:AddDelay(0.06) end
	end
	return ret
end

function Poke_ZippyZap:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	-- ret:push_back(p2)
	for dir = DIR_START, DIR_END do
		for i = 1, 8 do
			local curr = p2 + DIR_VECTORS[dir] * i
			if curr == p1 or not Board:IsBlocked(curr, PATH_MASSIVE) then ret:push_back(curr) end
		end
	end
	return ret
end

function Poke_ZippyZap:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local dir2 = GetDirection(p3-p2)
	local dir = GetDirection(p2-p1)
	local anim = Board:GetPawn(p1):GetCustomAnim()
	local userId = Board:GetPawn(p1):GetId()
	local tilesHit = {}
	if anim == "Poke_Jolteon" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_Jolteon_charge_"..dir)) end
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddCharge(move, NO_DELAY)
	local temp = p1 + DIR_VECTORS[dir]
	while temp ~= p2 do
		local damage = SpaceDamage(temp, self.Damage)
		damage.sAnimation = "Lightning_Attack_"..dir
		local pawn = Board:GetPawn(temp)
		if pawn and pawn:GetId() ~= userId then damage.iShocked = 1 end
		ret:AddDamage(damage)
		tilesHit[temp:GetString()] = true
		temp = temp + DIR_VECTORS[dir]
		if temp ~= p2 then ret:AddDelay(0.06) end
	end
	ret:AddAnimation(p2, "Lightning_Attack_"..dir)
	ret:AddDelay(0.3)
	if anim == "Poke_Jolteon" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p2:GetString(), "Poke_Jolteon_charge_"..dir2)) end
	move = PointList()
	move:push_back(p2)
	move:push_back(p3)
	ret:AddCharge(move, NO_DELAY)
	ret:AddAnimation(p2, "Lightning_Attack_"..dir2)
	temp = p2 + DIR_VECTORS[dir2]
	while temp ~= p3 do 
		local damage = SpaceDamage(temp, self.Damage)
		damage.sAnimation = "Lightning_Attack_"..dir2
		if tilesHit[temp:GetString()] then damage.sImageMark = MultishotLib:getImageMark(self.Damage, 2, p3, temp) end
		local pawn = Board:GetPawn(temp)
		if pawn and pawn:GetId() ~= userId then damage.iShocked = 1 end
		ret:AddDamage(damage)
		temp = temp + DIR_VECTORS[dir2]
		if temp ~= p3 then ret:AddDelay(0.06) end
	end
	ret:AddAnimation(p3, "Lightning_Attack_"..dir2)
	ret:AddDelay(0.3)
	if anim == "Poke_Jolteon" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p3:GetString(), anim)) end
	return ret
end


Poke_BouncyBubble=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/BouncyBubble.png",	
	Rarity = 3,
	Name = "Bouncy Bubble",
	Description = "Leap to a tile, splashing adjacent tiles with water, turning fires into smoke and making puddles on empty tiles. Wets units. Can leap again if the target is a puddle, water, or wet. Removes fire from the user.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Water = Point(2,1),
		Enemy1 = Point(2,2),
		Enemy2 = Point(2,3),
		-- Second_Origin = Point(2,1),
		Second_Target = Point(2,4),
		Second_Click = Point(2,4),
		CustomPawn = "Poke_Eevee",
	}
}

Poke_BouncyBubble_A=Poke_BouncyBubble:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_BouncyBubble_B=Poke_BouncyBubble:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_BouncyBubble_AB=Poke_BouncyBubble:new{ Damage = 3 }


function Poke_BouncyBubble:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			local curr = p1+DIR_VECTORS[dir] * j
			if (Board:GetPawn(curr) and Status.GetStatus(Board:GetPawn(curr):GetId(), "Wet")) or not Board:IsBlocked(curr, PATH_MASSIVE) then ret:push_back(curr) end
		end
	end
	return ret
end

function Poke_BouncyBubble:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local anim = Board:GetPawn(p1):GetCustomAnim()
	if Board:GetPawn(p1):IsFire() then
		local noFire = SpaceDamage(p1)
		noFire.iFire = EFFECT_REMOVE
		ret:AddDamage(noFire)
	end
	if anim == "Poke_Vaporeon" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_Vaporeon_bubble")) end
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, self.Damage)
		damage.iWet = 1
		ret:AddSafeDamage(damage)
	end
	if anim == "Poke_Vaporeon" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p2:GetString(), anim)) end
	return ret
end

function Poke_BouncyBubble:IsTwoClickException(p1, p2)
	return not (Board:GetItem(p2) == "Status_Puddle" or (Board:GetPawn(p2) and Status.GetStatus(Board:GetPawn(p2):GetId(), "Wet")) or (Board:IsTerrain(p2, TERRAIN_WATER) and not Board:IsTerrain(p2, TERRAIN_ACID) and not Board:IsTerrain(p2, TERRAIN_LAVA)))
end

function Poke_BouncyBubble:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	if Board:GetItem(p2) == "Status_Puddle" or (Board:GetPawn(p2) and Status.GetStatus(Board:GetPawn(p2):GetId(), "Wet")) or (Board:IsTerrain(p2, TERRAIN_WATER) and not Board:IsTerrain(p2, TERRAIN_ACID) and not Board:IsTerrain(p2, TERRAIN_LAVA)) then
		for dir = DIR_START, DIR_END do
			for j = 1, 8 do
				if not Board:IsBlocked(p2+DIR_VECTORS[dir] * j, PATH_MASSIVE) then ret:push_back(p2+DIR_VECTORS[dir] * j) end
			end
		end
	end
	return ret
end

function Poke_BouncyBubble:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local anim = Board:GetPawn(p1):GetCustomAnim()
	local wetPawn = Board:GetPawn(p2)
	if anim == "Poke_Vaporeon" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Poke_Vaporeon_bubble")) end
	if Board:GetPawn(p1):IsFire() then
		local noFire = SpaceDamage(p1)
		noFire.iFire = EFFECT_REMOVE
		ret:AddDamage(noFire)
	end
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, self.Damage)
		damage.iWet = 1
		ret:AddSafeDamage(damage)
	end
	if not wetPawn then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p2:GetString(), anim))
		ret:AddAnimation(p2, "Splash")
		ret:AddDelay(0.5)
		if anim == "Poke_Vaporeon" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p2:GetString(), "Poke_Vaporeon_bubble")) end
	end
	move = PointList()
	move:push_back(p2)
	move:push_back(p3)
	ret:AddLeap(move, FULL_DELAY)
	if wetPawn then ret:AddDamage(SpaceDamage(p2, self.Damage)) end
	for i = DIR_START, DIR_END do
		local curr = p3 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, self.Damage)
		damage.iWet = 1
		ret:AddSafeDamage(damage)
	end
	if anim == "Poke_Vaporeon" then ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p3:GetString(), anim)) end
	return ret
end



Poke_SizzlySlide=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/SizzlySlide.png",	
	Rarity = 3,
	Name = "Sizzly Slide",
	Description = "Charge at a target, setting all tiles along the way on fire. If used while on fire, heals 1 and deals 1 more damage.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Target = Point(2,1),
		Enemy1 = Point(2,1),
		CustomPawn = "Poke_Eevee",
	}
}

Poke_SizzlySlide_A=Poke_SizzlySlide:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 3, }
Poke_SizzlySlide_B=Poke_SizzlySlide:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 3, }
Poke_SizzlySlide_AB=Poke_SizzlySlide:new{ Damage = 4 }

function Poke_SizzlySlide:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	local damage = SpaceDamage(target, self.Damage, dir)
	damage.iFire = 1
	if Board:GetPawn(p1):IsFire() then 
		damage.iDamage = self.Damage + 1
		ret:AddDamage(SpaceDamage(p1, -1))
	end
	if p1:Manhattan(p2) > 1 then
		ret:AddCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[dir]), NO_DELAY)
		local temp = p1 
		while temp ~= target - DIR_VECTORS[dir]  do 
			temp = temp + DIR_VECTORS[dir]
			local fireDamage = SpaceDamage(temp)
			fireDamage.iFire = 1
			if temp ~= target - DIR_VECTORS[dir] then ret:AddDamage(fireDamage) ret:AddDelay(0.06) end
		end
		ret:AddDamage(damage)
	else
		ret:AddMelee(p1, damage)
	end
	return ret
end





Poke_GlitzyGlow=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/GlitzyGlow.png",	
	Rarity = 3,
	Name = "Glitzy Glow",
	Description = "Deal damage to enemies and shield allies in a five tiles area.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy = Point(2,1),
		Friendly = Point(2,2),
		Building = Point(1,1),
		CustomPawn = "Poke_Eevee",
	}
}

Poke_GlitzyGlow_A=Poke_GlitzyGlow:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_GlitzyGlow_B=Poke_GlitzyGlow:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_GlitzyGlow_AB=Poke_GlitzyGlow:new{ Damage = 3 }

function Poke_GlitzyGlow:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

Emitter_GlitzyGlow = Emitter:new{
	image = "effects/glitzyglow.png",
	variance = 35,
	y = -1,
	timer = 1,
	angle = -45,
	rot_speed = 600,
	angle_variance = 90,
	lifespan = 0.5,
	birth_rate = 0.1,
	speed = 7,
	seed = 4,
	min_alpha = 0.3,
	max_alpha = 0.5,
	gravity = true,
	random_rot = true,
	fade_in = true,
	layer = LAYER_FRONT,
}

function Poke_GlitzyGlow:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	
	local damage = SpaceDamage(p2)
	ret:AddArtillery(p1, damage, "effects/glitzyglow.png", PROJ_DELAY)
	ret:AddEmitter(p2, "Emitter_GlitzyGlow")
	local curr = p2
	for i = DIR_START, DIR_NONE do
		damage = SpaceDamage(curr)
		if Board:GetPawn(curr) then
			if Board:GetPawn(curr):GetTeam() == TEAM_ENEMY then damage.iDamage = self.Damage else damage.iShield = 1 end
		elseif Board:IsBuilding(curr) then
			damage.iShield = 1
		end
		ret:AddDamage(damage)
		if i ~= DIR_NONE then curr = p2 + DIR_VECTORS[i] end
	end
	
	return ret
end


Poke_BaddyBad=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/BaddyBad.png",	
	Rarity = 3,
	Name = "Baddy Bad",
	Description = "Leap to a tile, damaging adjacent tiles and reflecting queued enemy attacks targeting it.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "Friendly Immune"},
	UpgradeCost = {2, 1},
	HitFriendly = true,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy1 = Point(2,2),
		CustomPawn = "Poke_Eevee",
		CustomEnemy = "Scorpion2",
	}
}

Poke_BaddyBad_A=Poke_BaddyBad:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_BaddyBad_B=Poke_BaddyBad:new{ UpgradeDescription = "Will not damage time pods, friendly units, and buildings.", HitFriendly = false, }
Poke_BaddyBad_AB=Poke_BaddyBad:new{ Damage = 2, HitFriendly = false, }

function Poke_BaddyBad:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			if not Board:IsBlocked(p1+DIR_VECTORS[dir]*j, PATH_PROJECTILE) then ret:push_back(p1+DIR_VECTORS[dir] * j) end
		end
	end
	return ret
end

function Reflect(point)
	ret = SkillEffect()
	for _, id in ipairs(extract_table(Board:GetPawns(TEAM_ENEMY))) do
		local pawn = Board:GetPawn(id)		
		if pawn and pawn:GetQueuedTarget() ~= Point(-1, -1) and _G[pawn:GetQueuedWeapon()] then
			local fx = _G[pawn:GetQueuedWeapon()]:GetSkillEffect(pawn:GetSpace(), pawn:GetQueuedTarget())
			for _, spaceDamage in ipairs(extract_table(fx.q_effect)) do
				if spaceDamage.loc == point then 
					local reflectDamage = SpaceDamage(pawn:GetSpace(), spaceDamage.iDamage)
					if spaceDamage:GetType() == 2 then			--projectile
						ret:AddProjectile(point, reflectDamage, spaceDamage:GetProjectileArt(), PROJ_DELAY)
					elseif spaceDamage:GetType() == 1 then		--artillery
						ret:AddArtillery(point, reflectDamage, spaceDamage:GetProjectileArt(), PROJ_DELAY)
					elseif spaceDamage:GetMoveType() == 3 then	--melee
						reflectDamage.sAnimation = spaceDamage.sAnimation
						ret:AddDamage(reflectDamage)
					else
						reflectDamage.sAnimation = spaceDamage.sAnimation
						ret:AddDamage(reflectDamage)
					end
					ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", id))
				end
			end
		end
	end
	Board:AddEffect(ret)
end

function Poke_BaddyBad:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	
	if Board:IsTipImage() then Board:GetPawn(Point(2,2)):FireWeapon(Point(2,1), 1) end
	
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		if self.HitFriendly or not (Board:IsPod(curr) or Board:IsBuilding(curr) or (Board:GetPawn(curr) and Board:GetPawn(curr):GetTeam() == TEAM_PLAYER)) then
			ret:AddDamage(SpaceDamage(curr, self.Damage))
		end
	end
	ret:AddAnimation(p2, "ExploRepulse1")
	ret:AddDelay(0.1)
	ret:AddScript(string.format("Reflect(%s)",p2:GetString()))
	
	if Board:IsTipImage() then 
		-- Board:GetPawn(Point(2,2)):ClearQueued()
		local damage = SpaceDamage(Point(2,2), 3)
		damage.bHide = true
		ret:AddDamage(damage)
		ret:AddDelay(2)
	end

	return ret
end


Poke_SappySeed=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/SappySeed.png",	
	Rarity = 3,
	Name = "Sappy Seed",
	Description = "Apply the Sappy Seed status to hit enemies, leeching 1 HP from them at the beginning of their turn.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy1 = Point(2,1),
		Enemy2 = Point(2,2),
		CustomPawn = "Poke_Eevee",
	}
}

Poke_SappySeed_A=Poke_SappySeed:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_SappySeed_B=Poke_SappySeed:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_SappySeed_AB=Poke_SappySeed:new{ Damage = 3 }

function Poke_SappySeed:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_SappySeed:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_ENEMY then 
		damage.iLeechSeed = Board:GetPawn(p1):GetId()
	end
	ret:AddArtillery(damage, "effects/shotup_seedflare.png")
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local seedDamage = SpaceDamage(curr, DAMAGE_ZERO)
		if Board:GetPawn(curr) and Board:GetPawn(curr):GetTeam() == TEAM_ENEMY then 
			seedDamage.iLeechSeed = Board:GetPawn(p1):GetId()
			seedDamage.iDamage = self.Damage
		end
		ret:AddDamage(seedDamage)
	end
	
	return ret
end


Poke_FreezyFrost=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/FreezyFrost.png",	
	Rarity = 3,
	Name = "Freezy Frost",
	Description = "Leap to a tile, damaging and chilling adjacent enemies. Already chilled enemies are frozen instead.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"Freeze Buildings", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,1),
		Building = Point(3,1),
		CustomPawn = "Poke_Eevee",
	}
}

Poke_FreezyFrost_A=Poke_FreezyFrost:new{ UpgradeDescription = "Freezes hit buildings instead of damaging them.", FreezeBuildings = true, }
Poke_FreezyFrost_B=Poke_FreezyFrost:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_FreezyFrost_AB=Poke_FreezyFrost:new{ FreezeBuildings = true, Damage = 2 }

function Poke_FreezyFrost:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			if not Board:IsBlocked(p1+DIR_VECTORS[dir] * j, PATH_PROJECTILE) then ret:push_back(p1+DIR_VECTORS[dir] * j) end
		end
	end
	return ret
end

function Poke_FreezyFrost:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, self.Damage)
		local pawn = Board:GetPawn(curr)
		damage.iFire = EFFECT_REMOVE
		if pawn then
			damage.iChill = 1
		end
		if self.FreezeBuildings and Board:IsBuilding(curr) then
			damage.iDamage = 0
			damage.iFrozen = 1
		end
		ret:AddDamage(damage)
	end
	
	return ret
end


Poke_SparklySwirl=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/SparklySwirl.png",	
	Rarity = 3,
	Name = "Sparkly Swirl",
	Description = "Leap to a tile, damaging adjacent enemies and pushing clockwise. Allies are healed and cured of all status.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Friendly_Damaged = Point(1,1),
		Enemy1 = Point(3,1),
		CustomPawn = "Poke_Eevee",
	}
}

Poke_SparklySwirl_A=Poke_SparklySwirl:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_SparklySwirl_B=Poke_SparklySwirl:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2, }
Poke_SparklySwirl_AB=Poke_SparklySwirl:new{ Damage = 3 }

function Poke_SparklySwirl:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			if not Board:IsBlocked(p1+DIR_VECTORS[dir] * j, PATH_PROJECTILE) then ret:push_back(p1+DIR_VECTORS[dir] * j) end
		end
	end
	return ret
end

function Poke_SparklySwirl:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, self.Damage, (i+1)%4)
		local pawn = Board:GetPawn(curr)
		if pawn and pawn:GetTeam() == TEAM_PLAYER then damage.iDamage = -1 * self.Damage end
		ret:AddDamage(damage)
	end
	
	return ret
end



Poke_Synchronize=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Synchronize.png",	
	Rarity = 3,
	Name = "Synchronize",
	Description = "Forces a target to gain all the status effects of another unit. That unit gains the status effects of the target. When targeting two enemies, forces the second target to aim its attack in the same direction as the first.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 8,	
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 0,		--have an upgrade where allies don't gain status effects
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,3),
		Water = Point(2,1),
		Enemy1 = Point(1,1),
		Enemy2 = Point(2,3),
		Second_Origin = Point(2,4),
		Second_Target = Point(1,1),
		Second_Click = Point(1,1),
		CustomPawn = "Poke_Ralts",
	}
}


function Poke_Synchronize:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		local curr = p1 + DIR_VECTORS[dir]
		if Board:GetPawn(curr) then ret:push_back(curr) end
	end
	return ret
end

function Poke_Synchronize:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	ret:AddDamage(SpaceDamage(p2))
	return ret
end

function Poke_Synchronize:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			local curr = Point(i, j)
			if Board:GetPawn(curr) and curr ~= p2 then ret:push_back(curr) end
		end
	end
	return ret
end

function Poke_Synchronize:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local pawn1 = Board:GetPawn(p2)
	local pawn2 = Board:GetPawn(p3)
	
	--TipImages my beloathed
	if Board:IsTipImage() then 
		if not pawn1 or not pawn2 then return ret end
		pawn2:SetFrozen(true, true)
		pawn1:SetAcid(true, true)
		local freeze = SpaceDamage(p2) 
		freeze.iFrozen = 1 
		local acid = SpaceDamage(p3) 
		acid.iAcid = 1 
		ret:AddDelay(1)
		ret:AddDamage(freeze)
		ret:AddDamage(acid)
		ret:AddDelay(2)
		return ret
	end
	
	--Handle swapping statuses
	local synchro = SpaceDamage(p2)
	if pawn1:IsFire() or pawn2:IsFire() then synchro.iFire = 1 end
	if pawn1:IsAcid() or pawn2:IsAcid() then synchro.iAcid = 1 end
	if pawn1:IsFrozen() or pawn2:IsFrozen() then synchro.iFrozen = 1 end
	
	for _, status in ipairs(Status.List()) do
		if Status.GetStatus(pawn1:GetId(), status) then
			if status == "Rooted" then 
				ret:AddScript(string.format("Status[%q](%s, %s)", "ApplyRooted", pawn2:GetId(), Status.GetStatus(pawn2:GetId(), "Rooted").amount))
			elseif status == "Weaken" then 
				ret:AddScript(string.format("Status[%q](%s, %s)", "ApplyWeaken", pawn2:GetId(), tonumber(string.sub(pawn2:GetWeaponBaseType(1),1,1))))
			elseif status == "Chill" then
				ret:AddScript(string.format("Status[%q](%s)", "ApplyChill", pawn2:GetId()))
			else
				ret:AddScript(string.format("Status[%q](%s, %s)", "Apply"..status, pawn2:GetId(), tostring(Status.GetStatus(pawn2:GetId(), status))))
			end
		end
		if Status.GetStatus(pawn2:GetId(), status) then
			if status == "Rooted" then 
				ret:AddScript(string.format("Status[%q](%s, %s)", "ApplyRooted", pawn1:GetId(), Status.GetStatus(pawn1:GetId(), "Rooted").amount))
			elseif status == "Weaken" then 
				ret:AddScript(string.format("Status[%q](%s, %s)", "ApplyWeaken", pawn1:GetId(), tonumber(string.sub(pawn1:GetWeaponBaseType(1),1,1))))
			elseif status == "Chill" then
				ret:AddScript(string.format("Status[%q](%s)", "ApplyChill", pawn1:GetId()))
			else
				ret:AddScript(string.format("Status[%q](%s, %s)", "Apply"..status, pawn1:GetId(), tostring(Status.GetStatus(pawn1:GetId(), status))))
			end
		end
	end
	ret:AddSafeDamage(synchro)
	synchro.loc = p3
	ret:AddSafeDamage(synchro)
	
	--Swap attack directions
	if pawn1:GetQueuedTarget() ~= Point(-1, -1) and pawn2:GetQueuedTarget() ~= Point(-1, -1) then
		local dir1, dir2, dist1, dist2
		if pawn1:GetQueuedTarget() ~= p2 then 
			dir1 = GetDirection(pawn1:GetQueuedTarget() - p2) 
			dist1 = (pawn1:GetQueuedTarget()):Manhattan(p2)
		end
		if pawn2:GetQueuedTarget() ~= p3 then 
			dir2 = GetDirection(pawn2:GetQueuedTarget() - p3) 
			dist2 = (pawn2:GetQueuedTarget()):Manhattan(p3)
		end
		if dir1 and dir2 then
			local deleteWebs = SpaceDamage(p2, 0, DIR_FLIP)
			deleteWebs.bHide = true
			ret:AddDamage(deleteWebs)
			deleteWebs.loc = p3
			ret:AddDamage(deleteWebs)
			ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", pawn1:GetId()))
			ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", pawn2:GetId()))
			local target1 = p2 + DIR_VECTORS[dir2] * dist1
			local target2 = p3 + DIR_VECTORS[dir1] * dist2
			
			local arrows = {"arrow_off_up.png", "arrow_off_right.png", "arrow_off_down.png", "arrow_off_left.png",}
			synchro.sImageMark = "combat/"..arrows[dir2+1]
			synchro.loc = p2
			ret:AddDamage(synchro)
			synchro.loc = p3
			synchro.sImageMark = "combat/"..arrows[dir1+1]
			ret:AddDamage(synchro)
			
			ret:AddScript(string.format("Board:GetPawn(%s):FireWeapon(%s, %s)", pawn1:GetId(), target1:GetString(), pawn1:GetQueuedWeaponId()))
			ret:AddScript(string.format("Board:GetPawn(%s):FireWeapon(%s, %s)", pawn2:GetId(), target2:GetString(), pawn2:GetQueuedWeaponId()))
			if not Board:IsValid(target1) then ret:AddScript(string.format("Board:AddAlert(%s, %q)", p2:GetString(), "Attack Cancelled")) end
			if not Board:IsValid(target2) then ret:AddScript(string.format("Board:AddAlert(%s, %q)", p3:GetString(), "Attack Cancelled")) end
		end
	else
		local deleteWebs = SpaceDamage(p2, 0, DIR_FLIP)
		deleteWebs.bHide = true
		ret:AddDamage(deleteWebs)
		deleteWebs.loc = p3
		ret:AddDamage(deleteWebs)
		ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", pawn1:GetId()))
		ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", pawn2:GetId()))
	end
	return ret
end


Poke_FutureSight = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/FutureSight.png",	
	Rarity = 3,
	Name = "Future Sight",
	Description = "Conjure doom at a location, striking it at the start of the enemy turn. Can foretell the Vek that will spawn from a targeted location. If this would hit a tile from which a Vek will spawn, will instead damage the Vek as it spawns.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2,3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 2),
		CustomPawn = "Poke_Ralts",
	}
}
Poke_FutureSight_A=Poke_FutureSight:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_FutureSight_B=Poke_FutureSight:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_FutureSight_AB=Poke_FutureSight:new{ Damage = 4 }

function Poke_FutureSight:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 8 do
			local curr = point + DIR_VECTORS[i] * j
			ret:push_back(curr)
		end
	end
	return ret
end

function Poke_FutureSight:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2-p1)
	local damage = SpaceDamage(p2, self.Damage, DIR_FLIP)
	local amount = self.Damage
	if Board:GetPawn(p1) and Board:GetPawn(p1):IsBoosted() then amount = amount + 1 end
	if Board:IsSpawning(p2) then 
		damage = SpaceDamage(p2, DAMAGE_ZERO)
		damage.sItem = "Poke_FutureSightItem"..math.min(amount,5)
		damage.sAnimation = "" 
	end
	damage.sAnimation = "confusionAnim"
	ret:AddQueuedScript(string.format("Board:Ping(%s, GL_Color(255, 0, 255))", p1:GetString()))
	ret:AddQueuedDamage(damage)
	for i = DIR_START, DIR_END do
		if Board:IsSpawning(p2 + DIR_VECTORS[i]) then 
			damage = SpaceDamage(p2 + DIR_VECTORS[i], DAMAGE_ZERO)
			damage.sItem = "Poke_FutureSightItem"..math.min(amount,5)
			damage.sAnimation = "" 
		else 
			damage = SpaceDamage(p2 + DIR_VECTORS[i], self.Damage, DIR_FLIP)
			damage.sAnimation = "confusionAnim" 
		end
		ret:AddQueuedDamage(damage)
	end
	if GetCurrentMission() then
		local spawnData = GetCurrentMission():GetSpawnPointData(p2)
		if Board:IsSpawning(p2) and spawnData and (Pawn:GetWeaponBaseType(1) == "Poke_FutureSight" or Pawn:GetWeaponBaseType(2) == "Poke_FutureSight") then
		--this is because the game recalculates this queued skill effect whenever something changes so the alert keeps popping up otherwise
			Board:AddAlert(p2, _G[spawnData.type].Name) 
		end
	end
	return ret
end


Poke_PsychoCut = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/PsychoCut.png",	
	Rarity = 3,
	Name = "Psycho Cut",
	Description = "Slash a location with powerful psychic energy.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 8,	--automatically makes a target area?
	ToSpawn = "",
	PowerCost = 0,
	Upgrades = 1,
	UpgradeList = { "+1 Damage" },
	UpgradeCost = { 2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 2),
		Enemy3 = Point(3, 2),
		CustomPawn = "Poke_Ralts",
	}
}
Poke_PsychoCut_A=Poke_PsychoCut:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }

function Poke_PsychoCut:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2-p1)
	local damage = SpaceDamage(p2, self.Damage + 1, direction)
	damage.sAnimation = "psychocut_"..direction
	ret:AddDamage(damage)
	ret:AddDamage(SpaceDamage(p2 + DIR_VECTORS[(direction+1)%4], self.Damage, direction))
	ret:AddDamage(SpaceDamage(p2 + DIR_VECTORS[(direction+3)%4], self.Damage, direction))
	return ret
end


Poke_FuryCutter = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/FuryCutter.png",	
	Rarity = 3,
	Name = "Fury Cutter",
	Description = "Slash a target twice. If the first hit would kill, the second hit may target a different tile.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 1,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "Hemorrhage", "+1 Damage" },
	UpgradeCost = { 1, 3 },
	TwoClick = true,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,3),
		Enemy = Point(2,3),
		CustomPawn = "Poke_Scyther",
	}
}
Poke_FuryCutter_A=Poke_FuryCutter:new{ UpgradeDescription = "When an enemy would be healed, it takes damage instead. Removed when set on fire.", Hemorrhage = true }
Poke_FuryCutter_B=Poke_FuryCutter:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_FuryCutter_AB=Poke_FuryCutter:new{ Hemorrhage = true, Damage = 2 }

function Poke_FuryCutter:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local damagePerHit = self.Damage
	if Board:GetPawn(p1):IsBoosted() then damagePerHit = damagePerHit+1 end
	if Board:GetPawn(p2) and not Board:IsDeadly(SpaceDamage(p2, damagePerHit), Board:GetPawn(p2)) then return ret end 
	for i = DIR_START, DIR_END do
		local curr = p1 + DIR_VECTORS[i]
		if curr ~= p2 then ret:push_back(curr) end
	end
	return ret
end

function Poke_FuryCutter:IsTwoClickException(p1, p2)
	local damagePerHit = self.Damage
	if Board:GetPawn(p1):IsBoosted() then damagePerHit = damagePerHit+1 end
	if not Board:GetPawn(p2) then return false end
	LOG(damagePerHit, Board:GetPawn(p2):GetHealth(), Board:IsDeadly(SpaceDamage(p2, damagePerHit), Board:GetPawn(p1)))
	return not Board:IsDeadly(SpaceDamage(p2, damagePerHit), Board:GetPawn(p1))
end
	
function Poke_FuryCutter:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local damagePerHit = self.Damage
	if Board:GetPawn(p1):IsBoosted() then damagePerHit = damagePerHit+1 end
	local damage = SpaceDamage(p2, self.Damage)
	
	-- if Board:GetPawn(p2) and not Board:IsDeadly(SpaceDamage(p2, damagePerHit), Board:GetPawn(p2)) then
		damage.sImageMark = MultishotLib:getImageMark(self.Damage, 2, p1, p2) 
	-- end
	damage.sSound = "/weapons/sword"
	ret:AddAnimation(p2, "Swipe2Claw1", ANIM_NO_DELAY)
	ret:AddMelee(p1, damage)
	if Board:GetPawn(p2) and self.Hemorrhage then damage.iHemorrhage = 1 end
	ret:AddMelee(p1, damage)
	return ret
end

function Poke_FuryCutter:GetFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
	local damage1 = SpaceDamage(p2, self.Damage)
	damage1.sSound = "/weapons/sword"
	damage1.sAnimation = "SwipeClaw1"
	if Board:GetPawn(p2) and self.Hemorrhage then damage1.iHemorrhage = 1 end
	ret:AddMelee(p1, damage1)
	local damage2 = SpaceDamage(p3, self.Damage)
	damage2.sSound = "/weapons/sword"
	damage2.sAnimation = "SwipeClaw1"
	if Board:GetPawn(p3) and self.Hemorrhage then damage2.iHemorrhage = 1 end
	ret:AddMelee(p1, damage2)
	return ret
end


Poke_XScissor = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/XScissor.png",	
	Rarity = 3,
	Name = "X-Scissor",
	Description = "Strikes tiles in a cross shape.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 1,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "Hemorrhage", "+1 Damage" },
	UpgradeCost = { 1, 2 },
	LaunchSound = "/weapons/sword",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,3),
		Enemy = Point(2,3),
		CustomPawn = "Poke_Scyther",
	}
}

Poke_XScissor_A=Poke_XScissor:new{ UpgradeDescription = "When an enemy would be healed, it takes damage instead. Removed when set on fire.", Hemorrhage = true }
Poke_XScissor_B=Poke_XScissor:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_XScissor_AB=Poke_XScissor:new{ Damage = 3, Hemorrhage = true }

function Poke_XScissor:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "SwipeClaw2"
	if self.Hemorrhage then damage.iHemorrhage = 1 end
	ret:AddMelee(p1, damage)
	for i = DIR_START, DIR_END do
		local crossDamage = SpaceDamage(p2 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], self.Damage)
		crossDamage.sAnimation = "SwipeClaw2"
		if self.Hemorrhage then crossDamage.iHemorrhage = 1 end
		ret:AddDamage(crossDamage)
	end
	return ret
end


Poke_BulletPunch = Skill:new{
	Self = "Poke_BulletPunch",
	Class = "TechnoVek",
	Icon = "weapons/BulletPunch.png",	
	Rarity = 3,
	Name = "BulletPunch",
	Description = "Damages and pushes a ranged target.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Shot" },
	UpgradeCost = { 2, 3 },
	Shots = 1,
	LaunchSound = "/weapons/phase_shot",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy = Point(2,1),
		CustomPawn = "Poke_Scyther",
	}
}
Poke_BulletPunch_A=Poke_BulletPunch:new{ Self = "Poke_BulletPunch_A",UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_BulletPunch_B=Poke_BulletPunch:new{ Self = "Poke_BulletPunch_B",UpgradeDescription = "Fires a second projectile after the first.", Shots = 2 }
Poke_BulletPunch_AB=Poke_BulletPunch:new{ Self = "Poke_BulletPunch_AB",Damage = 2, Shots = 2 }

function Poke_BulletPunch:GetSkillEffect(p1,p2,remainingShots)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	local damage = SpaceDamage(target, self.Damage, dir)
	if remainingShots == nil then remainingShots = self.Shots end
	if remainingShots > 1 then damage.sImageMark = MultishotLib:getImageMark(self.Damage, remainingShots, p1, target) end
	ret:AddSound(self.LaunchSound)
	ret:AddProjectile(p1, damage, "effects/bulletpunch", PROJ_DELAY)
	if remainingShots > 1 then
		remainingShots = remainingShots - 1
		ret:AddScript(string.format([=[
			local fx = SkillEffect();
			fx:AddScript([[
				Board:AddEffect(_G[%q]:GetSkillEffect(%s, %s, %s));
			]]);
			Board:AddEffect(fx);
		]=], self.Self, p1:GetString(), p2:GetString(), remainingShots))
	end
	return ret
end




Poke_StoneAxe=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/StoneAxe.png",	
	Rarity = 3,
	Name = "Stone Axe",
	Description = "Throw a stone axe at a target. Creates Stealth Rocks at the location if deadly or empty.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "+1 Damage"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		CustomPawn = "Poke_Scyther",
	}
}

Poke_StoneAxe_A=Poke_StoneAxe:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 3, }
Poke_StoneAxe_B=Poke_StoneAxe:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 3, }
Poke_StoneAxe_AB=Poke_StoneAxe:new{ Damage = 4 }

function Poke_StoneAxe:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_StoneAxe:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	
	local damage = SpaceDamage(p2, self.Damage)
	if Board:IsTipImage() then damage.sItem = "Poke_StealthRock" end
	ret:AddArtillery(p1, damage, "effects/stoneaxe.png", FULL_DELAY)
	
	if not Board:IsTipImage() then
		if Board:GetPawn(p2) and Board:IsDeadly(damage, Board:GetPawn(p2)) then
			ret:AddDelay(1)
			ret:AddScript(string.format("modApi:runLater(function() Board:SetItem(%s, %q) end)", p2:GetString(), "Poke_StealthRock"))
		elseif not Board:IsBlocked(p2, PATH_PROJECTILE) then 
			ret:AddScript(string.format("modApi:runLater(function() Board:SetItem(%s, %q) end)", p2:GetString(), "Poke_StealthRock"))
		end
	end
	return ret
end


Poke_SacredSword=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/SacredSword.png",	
	Rarity = 3,
	Name = "Sacred Sword",
	Description = "Drains the health of the user and its adjacent allies to 1, then unleash a wave of energy that pierces through units, dealing damage increased by the total health drained. The amount dealt is reduced by the health of units pierced by the shockwave.",
	Push = 1,--TOOLTIP HELPER
	Damage = 3,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Friendly1 = Point(1,4),
		Friendly2 = Point(3,4),
		Enemy1 = Point(2,3),
		Enemy1 = Point(2,2),
		Enemy1 = Point(2,1),
		Enemy1 = Point(2,0),
		Target = Point(2,1),
		CustomPawn = "Poke_Ralts",
	}
}

function Poke_SacredSword:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

Emitter_SacredSword = Emitter:new{
	image = "effects/sacredsword.png",
	variance = 0,
	variance_x = 15,
	variance_y = 5,
	timer = 0.5,
	x = -5,
	angle = -90,
	rot_speed = 0,
	angle_variance = 0,
	lifespan = 0.5,
	birth_rate = 20,
	speed = 15,
	seed = 4,
	min_alpha = 0.3,
	max_alpha = 0.8,
	gravity = true,
	random_rot = false,
	layer = LAYER_FRONT,
}

function Poke_SacredSword:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local damageAmount = self.Damage
	local pawn = Board:GetPawn(p1)
	local amount = pawn:GetHealth() - 1
	if pawn:IsAcid() then amount = math.floor(amount/2) end
	damageAmount = damageAmount + amount
	if pawn:IsArmor() and not pawn:IsAcid() then amount = amount + 1 end
	ret:AddSafeDamage(SpaceDamage(p1, amount))
	for i = DIR_START, DIR_END do
		local pawn = Board:GetPawn(p1 + DIR_VECTORS[i])
		if pawn and pawn:IsMech() then
			local amount = pawn:GetHealth() - 1
			if pawn:IsAcid() then amount = math.floor(amount/2) end
			damageAmount = damageAmount + amount
			if pawn:IsArmor() and not pawn:IsAcid() then amount = amount + 1 end
			ret:AddSafeDamage(SpaceDamage(p1 + DIR_VECTORS[i], amount))
		end
	end
	ret:AddAnimation(p1, "sacredswordanim_"..dir)
	for i = 1, 7 do
		local curr = p1 + DIR_VECTORS[dir] * i
		ret:AddEmitter(curr, "Emitter_SacredSword")
		ret:AddBounce(curr, math.floor(damageAmount / 2))
		local pawn = Board:GetPawn(curr)
		local damageDealt = 0
		if pawn then
			damageDealt = pawn:GetHealth()
			if pawn:IsAcid() then
				damageDealt = math.floor(damageDealt / 2)
			elseif pawn:IsArmor() then
				damageDealt = damageDealt + 1
			end
		end
		ret:AddDamage(SpaceDamage(curr, damageAmount))
		damageAmount = damageAmount - damageDealt
		curr = curr + DIR_VECTORS[dir]
		if damageAmount <= 0 or Board:GetTerrain(curr) == TERRAIN_BUILDING or Board:GetTerrain(curr) == TERRAIN_MOUNTAIN or not Board:IsValid(curr) then break end
		ret:AddDelay(0.07)
	end
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_SacredSword" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end


Poke_LightOfRuin=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/LightOfRuin.png",	
	Rarity = 3,
	Name = "Light of Ruin",
	Description = "Obliterates everything in a massive area.",
	Push = 1,--TOOLTIP HELPER
	Damage = 2,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "Stealth Rocks"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy1 = Point(1, 1),
		Enemy2 = Point(3, 1),
		Building1 = Point(2,3),
		Building1 = Point(2,0),
		CustomPawn = "Poke_Ralts",
	}
}

function Poke_LightOfRuin:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end

function Poke_LightOfRuin:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, 5)
	ret:AddDropper(damage, "effects/lightofruin.png")
	ret:AddDelay(-1)
	ret:AddBounce(p2, 20)
	
	for i = DIR_START, DIR_END do
		ret:AddDamage(SpaceDamage(p2 + DIR_VECTORS[i], 4))
		ret:AddBounce(p2 + DIR_VECTORS[i], 16)
	end
	ret:AddDelay(0.1)
	for i = DIR_START, DIR_END do
		ret:AddDamage(SpaceDamage(p2 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], 3))
		ret:AddBounce(p2 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], 12)
	end
	ret:AddDelay(0.1)
	for i = DIR_START, DIR_END do
		ret:AddDamage(SpaceDamage(p2 + DIR_VECTORS[i] * 2, 2))
		ret:AddBounce(p2 + DIR_VECTORS[i] * 2, 8)
	end
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_LightOfRuin" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end


Poke_VanishingStrikes = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/VanishingStrikes.png",
	Description = "Teleports behind every enemy on the board to strike them.",
	Name = "Vanishing Strikes",
	Damage = 2,
	PathSize = 1,
	PowerCost = 0,
	Limited = 1,
	Upgrades = 0,
	ZoneTargeting = ZONE_CUSTOM,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
	}
}

function Poke_VanishingStrikes:GetTargetZone(piOrigin, p)
	local targets = self:GetTargetArea()
	local ret = PointList()
	for i = 1, targets:size() do
		if p == targets:index(i) then
			local start_index = math.floor((i-1) / 4)*4 + 1
			--LOG("Found target. Index = "..i.." Group index starts at "..start_index.."\n")
			for j = start_index, start_index + 3 do
				ret:push_back(targets:index(j))
			end
			return ret
		end
	end
	return ret
end

function Poke_VanishingStrikes:GetTargetArea(point)

	local ret = PointList()
	
	ret:push_back(Point(1,3))
	ret:push_back(Point(1,4))
	ret:push_back(Point(2,3))
	ret:push_back(Point(2,4))
	
	ret:push_back(Point(5,3))
	ret:push_back(Point(5,4))
	ret:push_back(Point(6,3))
	ret:push_back(Point(6,4))
	
	ret:push_back(Point(3,1))
	ret:push_back(Point(3,2))
	ret:push_back(Point(4,1))
	ret:push_back(Point(4,2))
	
	ret:push_back(Point(3,5))
	ret:push_back(Point(3,6))
	ret:push_back(Point(4,5))
	ret:push_back(Point(4,6))
	
	return ret
end
	
function Poke_VanishingStrikes:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = DIR_NONE
	
	if p2.x == 1 or p2.x == 2 then dir = DIR_LEFT
	elseif p2.x == 5 or p2.x == 6 then dir = DIR_RIGHT
	elseif p2.y == 1 or p2.y == 2 then dir = DIR_UP
	elseif p2.y == 5 or p2.y == 6 then dir = DIR_DOWN end
	
	local user = Board:GetPawn(p1)
	
	for i = 0, 7 do
		for j = 0, 7  do
			local point = Point(j,i) -- DIR_LEFT
			if dir == DIR_RIGHT then
				point = Point(7 - j, i)
			elseif dir == DIR_UP then
				point = Point(i,j)
			elseif dir == DIR_DOWN then
				point = Point(i,7-j)
			end
			
			if Board:IsPawnSpace(point) and Board:GetPawn(point):GetTeam() == TEAM_ENEMY then
				ret:AddScript(string.format("Board:GetPawn(%s):SetSpace(%s)", user:GetId(), Point(point - DIR_VECTORS[dir]):GetString()))
				local damage = SpaceDamage(point, self.Damage, dir)
				damage.sAnimation = "explopunch1_"..dir
				ret:AddMelee(point - DIR_VECTORS[dir], damage)
			end
		end
	end
	ret:AddScript(string.format("Board:GetPawn(%s):SetSpace(%s)", user:GetId(), p1:GetString()))
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_VanishingStrikes" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end


Poke_ShatteredPsyche = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/ShatteredPsyche.png",
	Description = "Forces every enemy on the board to queue their attacks at the worst possible target.",
	Name = "Shattered Psyche",
	Damage = 2,
	PathSize = 1,
	PowerCost = 0,
	Limited = 1,
	Upgrades = 0,
	ZoneTargeting = ZONE_CUSTOM,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
	}
}

function Poke_ShatteredPsyche:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end

function Skill:GetTargetScoreShatteredPsyche(p1, p2)
	local skillEffect = self:GetSkillEffect(p1,p2)
	local queued_score = self:ScoreListShatteredPsyche(skillEffect.q_effect,true,p1)
	local instant_score = self:ScoreListShatteredPsyche(skillEffect.effect,false,p1)
	if instant_score < -20 then return -100 end
	if skillEffect.q_effect:empty() then return instant_score end
	return queued_score
end

function Skill:ScoreListShatteredPsyche(list, queued, p1)
	local score = 0
	local posScore = 0
	local pawn = Board:GetPawn(p1)
	for i = 1, list:size() do
		local spaceDamage = list:index(i)
		local target = spaceDamage.loc
		local damage = spaceDamage.iDamage 
		local moving = spaceDamage:IsMovement() and spaceDamage:MoveStart() == pawn:GetSpace()
		
		if Board:IsValid(target) or moving then	
			if spaceDamage:IsMovement() then
				posScore = posScore + ScorePositioning(spaceDamage:MoveEnd(), pawn)
			elseif Board:IsPawnSpace(target) and Board:GetPawn(target):IsNonGridStructure() then
				score = score + self.ScoreBuilding
			elseif Board:GetPawnTeam(target) == pawn:GetTeam() and damage > 0 then
				if Board:IsFrozen(target) and not Board:IsTargeted(target) then
					score = score + self.ScoreEnemy
				else
					score = score + self.ScoreFriendlyDamage
				end
			elseif isEnemy(Board:GetPawnTeam(target),pawn:GetTeam()) then
				if Board:GetPawn(target):IsDead() or Board:GetPawn(target):IsTempUnit() then 
					score = self.ScoreNothing
				else
					score = score + self.ScoreEnemy
				end
			elseif Board:IsBuilding(target) and Board:IsPowered(target) and damage > 0 then
				score = score + self.ScoreBuilding
			elseif Board:IsPod(target) and not queued and (damage > 0 or spaceDamage.sPawn ~= "") then
				return 100	--flipped it so they wouldn't hit the pod
			else
				score = score + self.ScoreNothing
			end
		end
	end
	
	--if position is REALLY BAD don't do this (blocking friends, dying, etc.)
	if posScore < -5 then	
		return posScore 
	end
	
	return score
end
	
function Poke_ShatteredPsyche:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local enemies = Board:GetPawns(TEAM_ENEMY)
	for _, id in ipairs(extract_table(enemies)) do
		local worstTarget
		local worstScore = 100
		local pawn = Board:GetPawn(id)
		local pos = pawn:GetSpace()
		local weaponType = pawn:GetQueuedWeapon() or ""
		if pawn and pawn:GetQueuedTarget() ~= Point(-1, -1) and pawn:GetQueuedTarget() ~= pos then
			for _, p2 in ipairs(extract_table(_G[weaponType]:GetTargetArea(pos))) do
				local score = _G[weaponType]:GetTargetScoreShatteredPsyche(pos, p2)
				--had to tweak vanilla GetTargetScore function because it was using Mewtwo as the skill's user when checking for friendly damage
				--ie. hitting mechs was "bad" because they are allies, so enemies would retarged mechs
				if score < worstScore then 
					worstScore = score
					worstTarget = p2
				end
			end
			local preview = SpaceDamage(pos)
			local dir = GetDirection(worstTarget - pos)
			local arrows = {"arrow_off_up.png", "arrow_off_right.png", "arrow_off_down.png", "arrow_off_left.png",}
			preview.sImageMark = "combat/"..arrows[dir+1]
			ret:AddDamage(preview)
			ret:AddScript(string.format("Board:GetPawn(%s):FireWeapon(%s, %s)", id, worstTarget:GetString(), pawn:GetQueuedWeaponId()))
		end
	end
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_ShatteredPsyche" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	if Board:IsTipImage() then ret:AddDelay(2) end
	return ret
end


Poke_MindOverMatter = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/MindOverMatter.png",
	Description = "Swaps two terrains anywhere on the board, except buildings.",
	Name = "Mind over Matter",
	Damage = 0,
	PathSize = 1,
	PowerCost = 0,
	Limited = 1,
	Upgrades = 0,
	TwoClick = true,
	ZoneTargeting = ZONE_CUSTOM,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
	}
}

function Poke_MindOverMatter:GetTargetArea(point)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			if not Board:IsBuilding(Point(i, j)) then ret:push_back(Point(i,j)) end
		end
	end
	return ret
end

function Poke_MindOverMatter:GetSecondTargetArea(p1,p2)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			if not (Board:IsBuilding(Point(i, j)) or Point(i,j)==p1 or Board:GetTerrain(Point(i,j)) == Board:GetTerrain(p2)) then ret:push_back(Point(i,j)) end
		end
	end
	return ret
end
	
function Poke_MindOverMatter:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	ret:AddDamage(SpaceDamage(p2, 0))
	return ret
end

function Poke_MindOverMatter:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local terrain1 = Board:GetTerrain(p2)
	local terrain2 = Board:GetTerrain(p3)
	local damage1 = SpaceDamage(p2)
	local damage2 = SpaceDamage(p3)
	damage1.iTerrain = terrain2
	damage2.iTerrain = terrain1
	damage1.sAnimation = "UnitRift"
	damage2.sAnimation = "UnitRift"
	damage1.sImageMark = "advanced/combat/icons/icon_teleport_glow.png"
	damage2.sImageMark = "combat/rift.png"
	if terrain1 == TERRAIN_MOUNTAIN then damage2.iDamage = DAMAGE_DEATH end
	if terrain2 == TERRAIN_MOUNTAIN then damage1.iDamage = DAMAGE_DEATH end
	ret:AddDamage(damage1)
	ret:AddDamage(damage2)
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_MindOverMatter" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end


Poke_DracoMeteor = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/DracoMeteor.png",
	Description = "Summons a comet from the sky onto a target. The comet remains and boosts dragons every turn.",
	Name = "Draco Meteor",
	Damage = DAMAGE_DEATH,
	PathSize = 1,
	PowerCost = 0,
	Limited = 1,
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
	}
}

function Poke_DracoMeteor:GetTargetArea(point)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			ret:push_back(Point(i,j))
		end
	end
	return ret
end
	
function Poke_DracoMeteor:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sPawn = "Poke_DracoMeteorRock"
	ret:AddDropper(damage, "effects/DracoMeteor.png")
	ret:AddScript("Board:AddShake(0.5)")
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_DracoMeteor" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end


Poke_DracoMeteorRock = Pawn:new{
	Name = "Draco Meteor",
	Health = 3,
	Neutral = true,
	MoveSpeed = 0,
	Minor = true,
	IsPortrait = false,
	Image = "Poke_DracoMeteor",
	ImageOffset = 1,
	SoundLocation = "/support/rock/",
	SkillList = { "Poke_DracoMeteor_Boost" },
	DefaultTeam = TEAM_NONE,
	ImpactMaterial = IMPACT_ROCK,
}
AddPawn("Poke_DracoMeteorRock") 

Poke_DracoMeteor_Boost = SelfTarget:new{  
	Name = "Draconic Aura",
	Class = "TechnoVek",
	Icon = "weapons/DracoMeteor.png",
	Description = "Boosts all dragons on the board.",
	TipImage = {
		Unit = Point(2,2),
		Enemy1 = Point(2,3),
		Enemy2 = Point(1,2),
		Enemy3 = Point(3,2),
		Target = Point(2,1),
		CustomPawn = "Poke_DracoMeteorRock",
		CustomEnemy = "Firefly1",
	},
}

function Poke_DracoMeteor_Boost:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	for i = 0,7 do
		for j = 0,7 do
			local pawn = Board:GetPawn(Point(i,j))
			if pawn and _G[pawn:GetType()].IsDragon then ret:AddScript(string.format("Board:GetPawn(%s):SetBoosted(true)",pawn:GetId())) end
		end
	end
	return ret
end


Poke_DragonBreath = LineArtillery:new{
	Class = "TechnoVek",
	Icon = "weapons/DragonRage.png",	
	Rarity = 3,
	Name = "Dragon Breath",
	Description = "Throw up to 3 damaging projectiles.",
	TwoClick=true,
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Damage" },
	UpgradeCost = { 2,3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Target = Point(2,1),
		Enemy = Point(2,1),
		CustomPawn = "Poke_Dialga",
	}
}
Poke_DragonBreath_A=Poke_DragonBreath:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_DragonBreath_B=Poke_DragonBreath:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_DragonBreath_AB=Poke_DragonBreath:new{ Damage = 3 }

function Poke_DragonBreath:GetSecondTargetArea(p1,p2)
	local ret = PointList()
	local dir = GetDirection(p2 - p1)
	for i = DIR_START, DIR_END do
		ret:push_back(p2 + DIR_VECTORS[i])
	end
	ret:push_back(p2)
	return ret
end

function Poke_DragonBreath:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "ExploArt1"
	ret:AddArtillery(p1, damage, "effects/shotup_dragonrage.png", PROJ_DELAY)
	return ret
end

function Poke_DragonBreath:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	
	damage.sAnimation = "ExploArt1"
	
	if p2 ~= p3 then
		local dir2 = GetDirection(p3 - p2)
		damage.loc = p2 + DIR_VECTORS[dir2]
		ret:AddArtillery(p1, damage, "effects/shotup_dragonrage.png", NO_DELAY)
		damage.loc = p2 - DIR_VECTORS[dir2]
		ret:AddArtillery(p1, damage, "effects/shotup_dragonrage.png", NO_DELAY)
	else
		damage.iDamage = damage.iDamage + 1
	end
	damage.loc = p2
	ret:AddArtillery(p1, damage, "effects/shotup_dragonrage.png", PROJ_DELAY)
	return ret
end

Poke_FlashCannon = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/FlashCannon.png",
	Description = "Strikes a distant target with a bright flash of blinding light.",
	Name = "Flash Cannon",
	Damage = 2,
	PathSize = 1,
	PowerCost = 0,
	-- Upgrades = 2,
	-- make blind AoE
	-- +damage
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
		CustomPawn = "Poke_Dialga",
	}
}

function Poke_FlashCannon:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
		end
	end
	return ret
end
	
function Poke_FlashCannon:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	local dir = GetDirection(p2-p1)
	local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	local damage = SpaceDamage(target, self.Damage, dir)
	damage.iBlind = 1
	ret:AddSound(self.LaunchSound)
	ret:AddProjectile(p1, damage, "effects/flashcannon", PROJ_DELAY)
	ret:AddAnimation(target, "evolutionAnim")
	return ret
end


Poke_RoarOfTime = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/RoarOfTime.png",	
	Rarity = 3,
	Name = "Roar of Time",
	Description = "Damages all other tiles, except buildings and allies. Closer tiles take more damage. The user spends a turn recovering.",
	Push = 1,--TOOLTIP HELPER
	Damage = 5,
	PathSize = 8,
	PowerCost = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Target = Point(2,2),
		Enemy1 = Point(1, 2),
		Enemy2 = Point(2, 5),
		Enemy3 = Point(0, 2),
		Building = Point(2,1),
		CustomPawn = "Poke_Dialga",
	}
}

function Poke_RoarOfTime:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end

function Poke_RoarOfTime:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	if not Board:GetPawn(p1) then return ret end
	ret:AddAnimation(p1, "roaroftimeAnim")
	ret:AddDelay(2)
	for i = 1, 14 do
		local targets = extract_table(general_DiamondTarget(p1, i))
		for k = 1, #targets do
			if p1:Manhattan(targets[k]) == i then
				if (not Board:IsBlocked(targets[k], PATH_PROJECTILE)) or (Board:GetPawn(targets[k]) and Board:GetPawn(targets[k]):IsEnemy()) then ret:AddDamage(SpaceDamage(targets[k], math.max(self.Damage - i + 1, 1))) end
				ret:AddBounce(targets[k], math.max(10-i, 1))
			end
		end
		ret:AddDelay(0.05)
	end
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_RoarOfTime" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		local image = _G[user:GetType()].Image
		if _G[user:GetType()].EvoGraphics ~= nil then image = _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2] end
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), image))
	end	
	local sleepDamage = SpaceDamage(p1)
	sleepDamage.iSleep = 1
	ret:AddDamage(sleepDamage)
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end


Poke_Warpstrike = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Warpstrike.png",
	Description = "Swaps two adjacent tiles, including units, terrain, and spawns. Strikes units before teleporting them.",
	Name = "Warpstrike",
	Damage = 1,
	Range = 2,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Range", "+1 Damage" },
	UpgradeCost = { 1,2 },
	TwoClick = true,
	ZoneTargeting = ZONE_CUSTOM,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
	}
}
Poke_Warpstrike_A=Poke_Warpstrike:new{ UpgradeDescription = "Increases range by 1.", Range = 3 }
Poke_Warpstrike_B=Poke_Warpstrike:new{ UpgradeDescription = "Increases damage by 1.", Damage = 2 }
Poke_Warpstrike_AB=Poke_Warpstrike:new{ Range=3, Damage = 2 }

function Poke_Warpstrike:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		local curr = p1+DIR_VECTORS[dir]
		local pawn = Board:GetPawn(curr)
		if not (Board:IsBuilding(curr) or (pawn and pawn:IsGuarding())) then ret:push_back(curr) end
	end
	return ret
end

function Poke_Warpstrike:GetSecondTargetArea(p1,p2)
	local ret = PointList()
	local targets = extract_table(general_DiamondTarget(p2, self.Range))
	for k = 1, #targets do
		local pawn = Board:GetPawn(targets[k])
		if not (Board:IsBuilding(targets[k]) or (pawn and pawn:IsGuarding()) or (Board:IsSpawning(targets[k]) and Board:IsSpawning(p2))) then ret:push_back(targets[k]) end
	end
	return ret
end
	
function Poke_Warpstrike:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	ret:AddDamage(SpaceDamage(p2, 0))
	return ret
end

function Poke_Warpstrike:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local terrain1 = Board:GetTerrain(p2)
	local terrain2 = Board:GetTerrain(p3)
	local damage1 = SpaceDamage(p2)
	local damage2 = SpaceDamage(p3)
	local pawn1 = Board:GetPawn(p2)
	local pawn2 = Board:GetPawn(p3)
	local dir = GetDirection(p2 - p1)
	damage1.iTerrain = terrain2
	damage2.iTerrain = terrain1
	damage1.sAnimation = "UnitRift"
	damage2.sAnimation = "UnitRift"
	damage1.sImageMark = "combat/rift.png"
	damage2.sImageMark = "combat/rift.png"
	if pawn1 then
		damage1.iDamage = self.Damage
		ret:AddAnimation(p2, "sacredswordanim_"..dir, 1)
	end
	ret:AddDamage(damage1)
	ret:AddDamage(damage2)
	local delay = Board:IsBlocked(p2, PATH_PROJECTILE) and 0 or FULL_DELAY
	ret:AddTeleport(p2,p3, delay)
	if Board:IsSpawning(p2) then
		ret:AddScript(string.format("GetCurrentMission():MoveSpawnPoint(%s, %s)", p2:GetString(), p3:GetString()))
	end
	if Board:IsSpawning(p3) then
		ret:AddScript(string.format("GetCurrentMission():MoveSpawnPoint(%s, %s)", p3:GetString(), p2:GetString()))
	end
	if pawn2 then
		ret:AddTeleport(p3,p2, FULL_DELAY)
	end
	return ret
end


Poke_SpatialRift = LaserDefault:new{
	Class = "TechnoVek",
	Icon = "weapons/SpatialRift.png",
	Name = "Spatial Rift",
	Description = "Cast a devastating beam of energy, swapping the terrain of the first and tiles hit. Completely exhausts the user; they must spend one turn asleep to recuperate.",
	Rarity = 4,
	Explosion = "",
	LaunchSound = "/props/final_bomb_explode",
	Damage = 3,
	PowerCost = 0,
	MinDamage = 3,
	FriendlyDamage = true,
	ZoneTargeting = ZONE_DIR,
	LaserArt = "effects/laser_SpatialRift",
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Friendly = Point(2,1),
		Target = Point(2,2),
		Mountain = Point(2,0),
		CustomPawn = "Poke_Palkia",
	}
}

function Poke_SpatialRift:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		if Board:GetTerrain(p1+DIR_VECTORS[dir]) ~= TERRAIN_BUILDING then
			for j = 1, 8 do
				if Board:GetTerrain(p1+DIR_VECTORS[dir] * j) ~= TERRAIN_BUILDING then
					ret:push_back(p1+DIR_VECTORS[dir] * j)
				end
			end
		end
	end
	return ret
end
	
function Poke_SpatialRift:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local target = p1 + DIR_VECTORS[direction]
	ret:AddAnimation(p1, "spatialriftAnim")
	ret:AddDelay(1)
	ret:AddScript("Board:StartShake(2)")
	self:AddLaser(ret, target, direction)
	local swap1 = SpaceDamage(p2)
	local swap2 = SpaceDamage(p1 + DIR_VECTORS[direction])
	swap1.terrain = Board:GetTerrain(p1 + DIR_VECTORS[direction])
	swap2.terrain = Board:GetTerrain(p2)
	ret:AddDamage(swap1)
	ret:AddDamage(swap2)
	ret:AddDelay(1)
	
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_SpatialRift" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		local image = _G[user:GetType()].Image
		if _G[user:GetType()].EvoGraphics ~= nil then image = _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2] end
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), image))
	end	
	local sleepDamage = SpaceDamage(p1)
	sleepDamage.iSleep = 1
	ret:AddDamage(sleepDamage)
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end


Poke_ConfuseRay = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/ConfuseRay.png",
	Description = "Confuses a distant target.",
	Name = "Confuse Ray",
	Damage = 0,
	PathSize = 1,
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
	}
}

function Poke_ConfuseRay:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(p1+DIR_VECTORS[dir] * j)
			if Board:IsBlocked(p1+DIR_VECTORS[dir] * j, PATH_PROJECTILE) then break end
		end
	end
	return ret
end
	
function Poke_ConfuseRay:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	local dir = GetDirection(p2-p1)
	local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	local damage = SpaceDamage(target, self.Damage, DIR_FLIP)
	ret:AddSound(self.LaunchSound)
	ret:AddProjectile(p1, damage, "effects/confuseray", PROJ_DELAY)
	local confusionDamage = SpaceDamage(target)
	confusionDamage.iConfusion = 1
	ret:AddDamage(confusionDamage)
	return ret
end


Poke_DarkTendrils = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/DarkTendrils.png",
	Description = "Strike all tiles in a cross. Blinds units hit, making Vek unable to target anything more than two tiles away.",
	Name = "Dark Tendrils",
	Damage = 1,
	PathSize = 1,
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(1,2),
		Enemy2 = Point(3,4),
		Building = Point(3,2),
		Target = Point(2,3),
	}
}

function Poke_DarkTendrils:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	return ret
end
	
function Poke_DarkTendrils:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	for i = DIR_START, DIR_END do
		local curr = p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4]
		local pawn = Board:GetPawn(curr)
		local damage = SpaceDamage(curr, self.Damage)
		damage.sAnimation = "tendril_"..i
		if pawn then 
			damage.iBlind = 1
		elseif not (Board:IsBlocked(curr, PATH_GROUND) or Board:IsFire(curr) or (Board:GetItem(curr) ~= "" and Board:GetItem(curr) ~= "Poke_DarkTendrilsItem")) then
			damage.sItem = "Poke_DarkTendrilsItem"
		end
		--else, add item to tile, define item, make it cancel/recalc weapons?
		ret:AddDamage(damage)
	end
	return ret
end


Poke_ShadowForce = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/ShadowForce.png",
	Description = "Creates two shadow clones.",
	Name = "Shadow Force",
	Damage = 0,
	PowerCost = 0,
	Upgrades = 0,
	TwoClick = true,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
	}
}

function Poke_ShadowForce:GetTargetArea(p1)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			ret:push_back(Point(i,j))
		end 
	end
	return ret
end

function Poke_ShadowForce:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			if p1 ~= Point(i,j) then ret:push_back(Point(i,j)) end
		end 
	end
	return ret
end
	
function Poke_ShadowForce:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	ret:AddDamage(SpaceDamage(p1, 0))
	return ret
end

function Poke_ShadowForce:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2)
	damage.sPawn = "Poke_GiratinaShadow"
	ret:AddDamage(damage)
	damage.loc = p3
	ret:AddDamage(damage)
	return ret
end

Poke_GiratinaShadow = Pawn:new{
	Health = 1,
	MoveSpeed = 3,
	Image = "Poke_GiratinaShadow",
	Class = "TechnoVek",
	Name = "Shadow",
	GhostMovement = true,
	Minor = true,
	Neutral = true,
	IsPortrait = true,
	-- ImageOffset = 2,
	SkillList = { "Poke_ConfuseRay", "Poke_DarkTendrils" },
	-- SoundLocation = "/enemy/digger_1/",
	ImpactMaterial = IMPACT_NONE,
	DefaultTeam = TEAM_PLAYER,
	Flying = true,
}


Poke_Wither = LineArtillery:new{
	Class = "TechnoVek",
	Icon = "weapons/Wither.png",	
	Rarity = 3,
	Name = "Wither",
	Description = "Strike all enemies in an area and weaken them, causing their weapons to permanently deal -1 damage.",
	Damage = 2,
	Weaken = 1,
	PathSize = 8,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Damage", "+1 Weaken" },
	UpgradeCost = { 2,3 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Target = Point(2,1),
		Enemy = Point(2,1),
		CustomPawn = "Poke_Dialga",
	}
}
Poke_Wither_A=Poke_Wither:new{ UpgradeDescription = "Increases damage by 1.", Damage = 3 }
Poke_Wither_B=Poke_Wither:new{ UpgradeDescription = "Weakens their weapons by 2 instead of 1.", Weaken = 2 }
Poke_Wither_AB=Poke_Wither:new{ Damage = 3, Weaken = 2 }


function Poke_Wither:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local curr = p2
	for i = DIR_START, DIR_NONE do
		local damage = SpaceDamage(curr, self.Damage)
		if Board:GetPawn(curr) then
			damage.iWeaken = self.Weaken
			for j = 1, 20 do
				ret:AddEmitter(curr, "Emitter_Wither_"..math.random(1, 12))
			end
			ret:AddDamage(damage)
		end
		
		if i ~= DIR_NONE then curr = p2 + DIR_VECTORS[i] end
	end
	return ret
end

Emitter_Wither_Base = Emitter:new{
	variance = 0,
	variance_x = 15,
	variance_y = 5,
	timer = 0.5,
	x = -5,
	angle = -90,
	rot_speed = 0,
	angle_variance = 360,
	lifespan = 0.5,
	birth_rate = 20,
	speed = 5,
	seed = 4,
	min_alpha = 0.3,
	max_alpha = 0.8,
	gravity = false,
	random_rot = false,
	layer = LAYER_FRONT,
}
Emitter_Wither_1 = Emitter_Wither_Base:new{ image = "effects/wither_1.png" }
Emitter_Wither_2 = Emitter_Wither_Base:new{ image = "effects/wither_2.png" }
Emitter_Wither_3 = Emitter_Wither_Base:new{ image = "effects/wither_3.png" }
Emitter_Wither_4 = Emitter_Wither_Base:new{ image = "effects/wither_4.png" }
Emitter_Wither_5 = Emitter_Wither_Base:new{ image = "effects/wither_5.png" }
Emitter_Wither_6 = Emitter_Wither_Base:new{ image = "effects/wither_6.png" }
Emitter_Wither_7 = Emitter_Wither_Base:new{ image = "effects/wither_7.png" }
Emitter_Wither_8 = Emitter_Wither_Base:new{ image = "effects/wither_8.png" }
Emitter_Wither_9 = Emitter_Wither_Base:new{ image = "effects/wither_9.png" }
Emitter_Wither_10 = Emitter_Wither_Base:new{ image = "effects/wither_10.png" }
Emitter_Wither_11 = Emitter_Wither_Base:new{ image = "effects/wither_11.png" }
Emitter_Wither_12 = Emitter_Wither_Base:new{ image = "effects/wither_12.png" }



Poke_Judgment = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Judgment.png",
	Description = "Damages every pawn in a large area. Pushes pawns on the same row or column as the user.",
	Name = "Judgment",
	Damage = 2,
	Range = 3,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "More Types", "More Types" },
	UpgradeCost = { 1,1 },
	ZoneTargeting = ZONE_CUSTOM,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
		CustomPawn = "Poke_Arceus",
	}
}
Poke_Judgment_A=Poke_Judgment:new{ TwoClick = true, TypesA = true, BecomeWeapon = "Poke_JudgmentA", UpgradeDescription = "Unlocks the ability to switch between types by self-targeting. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin.", }
Poke_Judgment_B=Poke_Judgment:new{ TwoClick = true, TypesB = true, BecomeWeapon = "Poke_JudgmentB", UpgradeDescription = "Unlocks the ability to switch between types by self-targeting. Normal: pushes. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips.", }
Poke_Judgment_AB = Poke_Judgment:new{TwoClick = true,TypesA = true,TypesB = true,BecomeWeapon = "Poke_JudgmentAB"}

Poke_JudgmentA = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin.",
	TwoClick = true,
	TypesA = true,
	PowerCost = 1,
}

Poke_JudgmentA_A=Poke_Judgment:new{ TwoClick = true, TypesC = true, BecomeWeapon = "Poke_JudgmentAC", UpgradeDescription = "Unlocks new types. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.", }
Poke_JudgmentA_B=Poke_Judgment:new{ TwoClick = true, TypesB = true, BecomeWeapon = "Poke_JudgmentAB", UpgradeDescription = "Unlocks new types. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips.", }
Poke_JudgmentA_AB=Poke_Judgment:new{ TwoClick = true, TypesA = true, TypesB = true, TypesC = true, BecomeWeapon = "Poke_JudgmentABC" }

Poke_JudgmentB = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips.",
	TwoClick = true,
	TypesB = true,
	PowerCost = 1,
}

Poke_JudgmentB_A=Poke_Judgment:new{ TwoClick = true, TypesA = true, TypesB = true, BecomeWeapon = "Poke_JudgmentAB", UpgradeDescription = "Unlocks new types. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin.", }
Poke_JudgmentB_B=Poke_Judgment:new{ TwoClick = true, TypesB = true, TypesC = true, BecomeWeapon = "Poke_JudgmentBC", UpgradeDescription = "Unlocks new types. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.", }
Poke_JudgmentB_AB=Poke_Judgment:new{ TwoClick = true, TypesA = true, TypesB = true, TypesC = true, BecomeWeapon = "Poke_JudgmentABC" }

Poke_JudgmentAB = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips.",
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	PowerCost = 2,
}

Poke_JudgmentAC = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.",
	TwoClick = true,
	TypesA = true,
	TypesC = true,
	PowerCost = 2,
}

Poke_JudgmentAD = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
	TwoClick = true,
	TypesA = true,
	TypesD = true,
	PowerCost = 2,
}

Poke_JudgmentBC = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.",
	TwoClick = true,
	TypesB = true,
	TypesC = true,
	PowerCost = 2,
}

Poke_JudgmentBD = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
	TwoClick = true,
	TypesB = true,
	TypesD = true,
	PowerCost = 2,
}

Poke_JudgmentCD = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
	TwoClick = true,
	TypesC = true,
	TypesD = true,
	PowerCost = 2,
}

-- AB: can add C or D

Poke_JudgmentAB_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesC = true,
	BecomeWeapon = "Poke_JudgmentABC",
	UpgradeDescription = "Unlocks new types. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.",
}

Poke_JudgmentAB_B = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentABD",
	UpgradeDescription = "Unlocks new types. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
}

Poke_JudgmentAB_AB = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true, TypesB = true, TypesC = true, TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
}


-- AC: can add B or D

Poke_JudgmentAC_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesC = true,
	BecomeWeapon = "Poke_JudgmentABC",
	UpgradeDescription = "Unlocks new types. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips.",
}

Poke_JudgmentAC_B = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentACD",
	UpgradeDescription = "Unlocks new types. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
}

Poke_JudgmentAC_AB = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true, TypesB = true, TypesC = true, TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
}


-- AD: can add B or C

Poke_JudgmentAD_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentABD",
	UpgradeDescription = "Unlocks new types. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips.",
}

Poke_JudgmentAD_B = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentACD",
	UpgradeDescription = "Unlocks new types. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.",
}

Poke_JudgmentAD_AB = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true, TypesB = true, TypesC = true, TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
}


-- BC: can add A or D

Poke_JudgmentBC_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesC = true,
	BecomeWeapon = "Poke_JudgmentABC",
	UpgradeDescription = "Unlocks new types. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin.",
}

Poke_JudgmentBC_B = Poke_Judgment:new{
	TwoClick = true,
	TypesB = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentBCD",
	UpgradeDescription = "Unlocks new types. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
}

Poke_JudgmentBC_AB = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true, TypesB = true, TypesC = true, TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
}


-- BD: can add A or C

Poke_JudgmentBD_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentABD",
	UpgradeDescription = "Unlocks new types. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin.",
}

Poke_JudgmentBD_B = Poke_Judgment:new{
	TwoClick = true,
	TypesB = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentBCD",
	UpgradeDescription = "Unlocks new types. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.",
}

Poke_JudgmentBD_AB = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true, TypesB = true, TypesC = true, TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
}


-- CD: can add A or B

Poke_JudgmentCD_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentACD",
	UpgradeDescription = "Unlocks new types. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin.",
}

Poke_JudgmentCD_B = Poke_Judgment:new{
	TwoClick = true,
	TypesB = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentBCD",
	UpgradeDescription = "Unlocks new types. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips.",
}

Poke_JudgmentCD_AB = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true, TypesB = true, TypesC = true, TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
}

--Triples

Poke_JudgmentABC = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.",
	TwoClick = true,
	TypesA = true, TypesB = true, TypesC = true,
	PowerCost = 3,
	Upgrades = 1,
	UpgradeList = { "More Types" },
	UpgradeCost = { 1 },
}

Poke_JudgmentABD = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
	TwoClick = true,
	TypesA = true, TypesB = true, TypesD = true,
	PowerCost = 3,
	Upgrades = 1,
	UpgradeList = { "More Types" },
	UpgradeCost = { 1 },
}

Poke_JudgmentACD = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
	TwoClick = true,
	TypesA = true, TypesC = true, TypesD = true,
	PowerCost = 3,
	Upgrades = 1,
	UpgradeList = { "More Types" },
	UpgradeCost = { 1 },
}

Poke_JudgmentBCD = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
	TwoClick = true,
	TypesB = true, TypesC = true, TypesD = true,
	PowerCost = 3,
	Upgrades = 1,
	UpgradeList = { "More Types" },
	UpgradeCost = { 1 },
}

-- ABC: add D

Poke_JudgmentABC_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
	UpgradeDescription = "Unlocks new types. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
}


-- ABD: add C

Poke_JudgmentABD_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
	UpgradeDescription = "Unlocks new types. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful.",
}


-- ACD: add B

Poke_JudgmentACD_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
	UpgradeDescription = "Unlocks new types. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips.",
}


-- BCD: add A

Poke_JudgmentBCD_A = Poke_Judgment:new{
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesC = true,
	TypesD = true,
	BecomeWeapon = "Poke_JudgmentABCD",
	UpgradeDescription = "Unlocks new types. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin.",
}


Poke_JudgmentABCD = Poke_Judgment:new{
	Class = "TechnoVek",
	Description = "Damages every pawn in a large area. Can change types. Normal: pushes. Fire: burns. Ice: applies Chill. Electric: applies Shocked. Poison: applies Toxin. Ground: cracks hit tiles. Grass: applies Rooted. Water: applies Wet. Psychic: flips. Fighting: +1 damage. Flying: applies smoke. Bug: Heals Vek, damages buildings. Dragon: become Dreadful. Ghost: confuses. Dark: blinds. Steel: +3 damage to armored. Rock: create Stealth Rocks on spawns.",
	PowerCost = 4,
	TwoClick = true,
	TypesA = true,
	TypesB = true,
	TypesC = true,
	TypesD = true,
	Upgrades = 0,
	UpgradeList = {},
	UpgradeCost = {},
}

function Poke_Judgment:GetTargetArea(p1)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			ret:push_back(Point(i,j))
		end 
	end
	return ret
end

function Poke_Judgment:IsTwoClickException(p1, p2)
	return p1 ~= p2
end

function Poke_Judgment:GetSecondTargetArea(p1,p2)
	local ret = PointList()
	ret:push_back(p1)
	if self.TypesA then
		for i = DIR_START, DIR_END do
			ret:push_back(p1 + DIR_VECTORS[i])
		end
	end
	if self.TypesB then
		for i = DIR_START, DIR_END do
			ret:push_back(p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4])
		end
	end
	if self.TypesC then
		for i = DIR_START, DIR_END do
			ret:push_back(p1 + DIR_VECTORS[i] * 2)
		end
	end
	if self.TypesD then
		for i = DIR_START, DIR_END do
			ret:push_back(p1 + (DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4]) * 2)
		end
	end
	return ret
end
	
function Poke_Judgment:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local customAnim = Board:GetPawn(p1) and Board:GetPawn(p1):GetCustomAnim() or ""
	if customAnim == "" then customAnim = "Poke_Arceus" end
	if p1 == p2 then ret:AddDamage(SpaceDamage(p1)) return ret end
	local targets = extract_table(general_DiamondTarget(p2, self.Range))
	for i = 16, 1, -1 do	--iterate backwards to hit things further away from Arceus first to avoid pushing things into each other
		local willDelay = false
		for k = 1, #targets do
			local pawn = Board:GetPawn(targets[k])
			local damage = SpaceDamage(targets[k], self.Damage)
			damage.sAnimation = "explo_gold"
			if p1:Manhattan(targets[k]) == i then
				local flag = false
				--base
				if customAnim == "Poke_Arceus" and (targets[k].x == p1.x or targets[k].y == p1.y) then
					damage.iPush = GetDirection(targets[k] - p1)
					willDelay = true
				end
				--first group
				if customAnim == "Poke_ArceusFire" then damage.iFire = 1 end
				if customAnim == "Poke_ArceusIce" then damage.iChill = 1 end
				if customAnim == "Poke_ArceusElectric" then damage.iShocked = 1 end
				if customAnim == "Poke_ArceusPoison" then damage.iToxin = 1 end
				--second group
				if customAnim == "Poke_ArceusGround" then damage.iCrack = 1 end
				if customAnim == "Poke_ArceusGrass" then damage.iRooted = 0 end
				if customAnim == "Poke_ArceusWater" then damage.iWet = 1 end
				if customAnim == "Poke_ArceusPsychic" then damage.iPush = DIR_FLIP end
				--third group
				if customAnim == "Poke_ArceusFighting" then damage.iDamage = self.Damage + 1 end
				if customAnim == "Poke_ArceusFlying" then damage.iSmoke = 1 end
				if customAnim == "Poke_ArceusBug" then 
					if Board:IsBuilding(targets[k]) then flag = true end
					if pawn and pawn:GetTeam() == TEAM_ENEMY then damage.iDamage = -self.Damage end
				end
				--if customAnim == "Poke_ArceusDragon" then HANDLED LATER end
				--fourth group
				if customAnim == "Poke_ArceusGhost" then damage.iConfusion = 1 end
				if customAnim == "Poke_ArceusDark" then damage.iBlind = 1 end
				if customAnim == "Poke_ArceusSteel" and pawn:IsArmor() then damage.iDamage = self.Damage + 3 end
				if customAnim == "Poke_ArceusRock" and Board:IsSpawning(targets[k]) then 
					flag = true
					damage.sItem = "Poke_StealthRock"
				end
				
				if pawn or flag then 
					ret:AddDropper(damage, "effects/judgment.png") 
				elseif p1:Manhattan(targets[k]) == i then
					ret:AddDamage(SpaceDamage(targets[k], DAMAGE_ZERO))
				end
			end
		end
		if willDelay then ret:AddDelay(0.1) end
	end
	if customAnim == "Poke_ArceusDragon" then
		local dreadfulDamage = SpaceDamage(p1)
		dreadfulDamage.iDreadful = -10
		ret:AddDamage(dreadfulDamage)
	end
	return ret
end

function Poke_Judgment:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local userId = Board:GetPawn(p1):GetId()
	if p1 == p2 and (self.TypesA or self.TypesB or self.TypesC or self.TypesD) then
		local normalMark = SpaceDamage(p1)
		normalMark.sImageMark = "effects/tile_normal.png"
		ret:AddDamage(normalMark)
		if self.TypesA then
			local fireMark = SpaceDamage(p1 + DIR_VECTORS[0])
			fireMark.sImageMark = "effects/tile_fire.png"
			ret:AddDamage(fireMark)
			local iceMark = SpaceDamage(p1 + DIR_VECTORS[1])
			iceMark.sImageMark = "effects/tile_ice.png"
			ret:AddDamage(iceMark)
			local electricMark = SpaceDamage(p1 + DIR_VECTORS[2])
			electricMark.sImageMark = "effects/tile_electric.png"
			ret:AddDamage(electricMark)
			local poisonMark = SpaceDamage(p1 + DIR_VECTORS[3])
			poisonMark.sImageMark = "effects/tile_poison.png"
			ret:AddDamage(poisonMark)
		end
		if self.TypesB then
			local groundMark = SpaceDamage(p1 + DIR_VECTORS[0] + DIR_VECTORS[1])
			groundMark.sImageMark = "effects/tile_ground.png"
			ret:AddDamage(groundMark)
			local grassMark = SpaceDamage(p1 + DIR_VECTORS[1] + DIR_VECTORS[2])
			grassMark.sImageMark = "effects/tile_grass.png"
			ret:AddDamage(grassMark)
			local waterMark = SpaceDamage(p1 + DIR_VECTORS[2] + DIR_VECTORS[3])
			waterMark.sImageMark = "effects/tile_water.png"
			ret:AddDamage(waterMark)
			local fairyMark = SpaceDamage(p1 + DIR_VECTORS[3] + DIR_VECTORS[0])
			fairyMark.sImageMark = "effects/tile_fairy.png"
			ret:AddDamage(fairyMark)
		end
		if self.TypesC then
			local fightingMark = SpaceDamage(p1 + DIR_VECTORS[0] * 2)
			fightingMark.sImageMark = "effects/tile_fighting.png"
			ret:AddDamage(fightingMark)
			local flyingMark = SpaceDamage(p1 + DIR_VECTORS[1] * 2)
			flyingMark.sImageMark = "effects/tile_flying.png"
			ret:AddDamage(flyingMark)
			local bugMark = SpaceDamage(p1 + DIR_VECTORS[2] * 2)
			bugMark.sImageMark = "effects/tile_bug.png"
			ret:AddDamage(bugMark)
			local dragonMark = SpaceDamage(p1 + DIR_VECTORS[3] * 2)
			dragonMark.sImageMark = "effects/tile_dragon.png"
			ret:AddDamage(dragonMark)
		end
		if self.TypesD then
			local ghostMark = SpaceDamage(p1 + (DIR_VECTORS[0] + DIR_VECTORS[1])*2)
			ghostMark.sImageMark = "effects/tile_ghost.png"
			ret:AddDamage(ghostMark)
			local darkMark = SpaceDamage(p1 + (DIR_VECTORS[1] + DIR_VECTORS[2])*2)
			darkMark.sImageMark = "effects/tile_dark.png"
			ret:AddDamage(darkMark)
			local steelMark = SpaceDamage(p1 + (DIR_VECTORS[2] + DIR_VECTORS[3])*2)
			steelMark.sImageMark = "effects/tile_steel.png"
			ret:AddDamage(steelMark)
			local rockMark = SpaceDamage(p1 + (DIR_VECTORS[3] + DIR_VECTORS[0])*2)
			rockMark.sImageMark = "effects/tile_rock.png"
			ret:AddDamage(rockMark)
		end
	end
	if p3 == p1 then	--normal
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_Arceus"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 255, 255))", p1:GetString()))
		
	elseif p3 == p1 + DIR_VECTORS[0] then	--fire
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusFire"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 84, 0))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[1] then	--ice
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusIce"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(91, 255, 255))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[2] then	--electric
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusElectric"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 255, 0))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[3] then	--poison
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusPoison"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(154, 45, 140))", p1:GetString()))
	
	elseif p3 == p1 + DIR_VECTORS[0] + DIR_VECTORS[1] then	--ground
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusGround"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(180, 110, 25))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[1] + DIR_VECTORS[2] then	--grass
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusGrass"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(0, 255, 0))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[2] + DIR_VECTORS[3] then	--water
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusWater"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(0, 169, 255))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[3] + DIR_VECTORS[0] then	--psychic
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusPsychic"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 140, 215))", p1:GetString()))
		
	elseif p3 == p1 + DIR_VECTORS[0]*2 then	--fighting
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusFighting"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(229, 145, 33))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[1]*2 then	--flying
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusFlying"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(200, 200, 255))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[2]*2 then	--bug
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusBug"))	--top 10 anime betrayals
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 255, 0))", p1:GetString()))
	elseif p3 == p1 + DIR_VECTORS[3]*2 then	--dragon
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusDragon"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(154, 45, 140))", p1:GetString()))
		
	elseif p3 == p1 + (DIR_VECTORS[0] + DIR_VECTORS[1])*2 then	--ghost
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusGhost"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(180, 110, 25))", p1:GetString()))
	elseif p3 == p1 + (DIR_VECTORS[1] + DIR_VECTORS[2])*2 then	--dark
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusDark"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(0, 255, 0))", p1:GetString()))
	elseif p3 == p1 + (DIR_VECTORS[2] + DIR_VECTORS[3])*2 then	--steel
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusSteel"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(0, 169, 255))", p1:GetString()))
	elseif p3 == p1 + (DIR_VECTORS[3] + DIR_VECTORS[0])*2 then	--rock
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", userId, "Poke_ArceusRock"))
		ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 140, 215))", p1:GetString()))
	end
	if Board:GetSize() ~= Point(6, 6) then ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetActive(true) end)", userId)) end
	return ret
end



Poke_Wormhole = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Wormhole.png",
	Description = "Teleports the caster and every surrounding pawn.",
	Name = "Wormhole",
	Range = 3,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Range", "+1 Range" },
	UpgradeCost = { 2,2 },
	ZoneTargeting = ZONE_CUSTOM,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
		CustomPawn = "Poke_Arceus",
	}
}
Poke_Wormhole_A=Poke_Wormhole:new{ UpgradeDescription = "Can teleport one tile further away.", Range = 4 }
Poke_Wormhole_B=Poke_Wormhole:new{ UpgradeDescription = "Can teleport one tile further away.", Range = 4 }
Poke_Wormhole_AB=Poke_Wormhole:new{ Range = 5 }

function Poke_Wormhole:GetTargetArea(p1)
	local ret = PointList()
	local targets = extract_table(general_DiamondTarget(p1, self.Range))
	for k = 1, #targets do	--skip p1
		local flag = true
		if targets[k] == p1 then flag = false end
		if Board:IsBlocked(targets[k], PATH_PROJECTILE) and 
		not (targets[k]:Manhattan(p1) <= 1 and Board:GetPawn(targets[k]) and not Board:GetPawn(targets[k]):IsGuarding()) then 
		--check whether location is blocked, except by a pawn that we would teleport away
			flag = false 
		end
		for i = DIR_START, DIR_END do
			local pawn = Board:GetPawn(p1 + DIR_VECTORS[i])
			if (Board:IsBlocked(targets[k] + DIR_VECTORS[i], PATH_PROJECTILE) and pawn and not pawn:IsGuarding()) and
			not (p1:Manhattan(targets[k] + DIR_VECTORS[i]) <= 1 and Board:GetPawn(targets[k] + DIR_VECTORS[i]) and not Board:GetPawn(targets[k] + DIR_VECTORS[i]):IsGuarding()) then 
				--this means the pawn cannot be teleported for complex reasons
				if targets[k] == p1 + DIR_VECTORS[i] then flag = false end	--because Arceus would overlap that unmoved pawn
			end
		end
		if flag then ret:push_back(targets[k]) end
	end
	return ret
end
	
function Poke_Wormhole:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local user = Board:GetPawn(p1) or Pawn
	local pawn0 = Board:GetPawn(p1 + DIR_VECTORS[0])
	local pawn1 = Board:GetPawn(p1 + DIR_VECTORS[1])
	local pawn2 = Board:GetPawn(p1 + DIR_VECTORS[2])
	local pawn3 = Board:GetPawn(p1 + DIR_VECTORS[3])
	
	if pawn0 then
	if pawn0:IsGuarding() or Board:IsBlocked(p2 + DIR_VECTORS[0], PATH_PROJECTILE) and not
	(p1:Manhattan(p2 + DIR_VECTORS[0]) <= 1 and Board:GetPawn(p2 + DIR_VECTORS[0]) and not Board:GetPawn(p2 + DIR_VECTORS[0]):IsGuarding()) then pawn0 = nil end end
	if pawn1 then
	if pawn1:IsGuarding() or Board:IsBlocked(p2 + DIR_VECTORS[1], PATH_PROJECTILE) and not
	(p1:Manhattan(p2 + DIR_VECTORS[1]) <= 1 and Board:GetPawn(p2 + DIR_VECTORS[1]) and not Board:GetPawn(p2 + DIR_VECTORS[1]):IsGuarding()) then pawn1 = nil end end
	if pawn2 then
	if pawn2:IsGuarding() or Board:IsBlocked(p2 + DIR_VECTORS[2], PATH_PROJECTILE) and not
	(p1:Manhattan(p2 + DIR_VECTORS[2]) <= 1 and Board:GetPawn(p2 + DIR_VECTORS[2]) and not Board:GetPawn(p2 + DIR_VECTORS[2]):IsGuarding()) then pawn2 = nil end end
	if pawn3 then
	if pawn3:IsGuarding() or Board:IsBlocked(p2 + DIR_VECTORS[3], PATH_PROJECTILE) and not
	(p1:Manhattan(p2 + DIR_VECTORS[3]) <= 1 and Board:GetPawn(p2 + DIR_VECTORS[3]) and not Board:GetPawn(p2 + DIR_VECTORS[3]):IsGuarding()) then pawn3 = nil end end
	
	local mark = SpaceDamage(p1)
	mark.sImageMark = "advanced/combat/icons/icon_teleport_glow.png"
	ret:AddDamage(mark)
	if pawn0 then mark.loc = p1 + DIR_VECTORS[0] ret:AddDamage(mark) mark.loc = p2 + DIR_VECTORS[0] ret:AddDamage(mark) end
	if pawn1 then mark.loc = p1 + DIR_VECTORS[1] ret:AddDamage(mark) mark.loc = p2 + DIR_VECTORS[1] ret:AddDamage(mark) end
	if pawn2 then mark.loc = p1 + DIR_VECTORS[2] ret:AddDamage(mark) mark.loc = p2 + DIR_VECTORS[2] ret:AddDamage(mark) end
	if pawn3 then mark.loc = p1 + DIR_VECTORS[3] ret:AddDamage(mark) mark.loc = p2 + DIR_VECTORS[3] ret:AddDamage(mark) end
	ret:AddAnimation(p1, "wormholeAnim")
	ret:AddDelay(0.2)
	ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(true)", user:GetId()))
	ret:AddDelay(0.6)
	if pawn0 then ret:AddTeleport(p1 + DIR_VECTORS[0], p2 + DIR_VECTORS[0], NO_DELAY) end
	if pawn1 then ret:AddTeleport(p1 + DIR_VECTORS[1], p2 + DIR_VECTORS[1], NO_DELAY) end
	if pawn2 then ret:AddTeleport(p1 + DIR_VECTORS[2], p2 + DIR_VECTORS[2], NO_DELAY) end
	if pawn3 then ret:AddTeleport(p1 + DIR_VECTORS[3], p2 + DIR_VECTORS[3], NO_DELAY) end
	if pawn0 then ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(true)", pawn0:GetId())) end
	if pawn1 then ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(true)", pawn1:GetId())) end
	if pawn2 then ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(true)", pawn2:GetId())) end
	if pawn3 then ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(true)", pawn3:GetId())) end
	ret:AddDelay(0.5)
	ret:AddAnimation(p2, "wormholeAnim", ANIM_REVERSE)
	
	if pawn0 then ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(false)", pawn0:GetId())) end
	if pawn1 then ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(false)", pawn1:GetId())) end
	if pawn2 then ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(false)", pawn2:GetId())) end
	if pawn3 then ret:AddScript(string.format("Board:GetPawn(%s):SetInvisible(false)", pawn3:GetId())) end
	ret:AddDelay(0.6)
	ret:AddScript(string.format("Board:GetPawn(%s):SetSpace(%s) Board:GetPawn(%s):SetInvisible(false)", user:GetId(), p2:GetString(), user:GetId()))
	return ret
end



Poke_Unmake = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Unmake.png",
	Description = "Deletes a tile and its contents.",
	Name = "Unmake",
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 0,
	Limited = 1,
	ZoneTargeting = ZONE_CUSTOM,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(3,2),
		Enemy3 = Point(0,2),
		Mountain = Point(3,1),
		Friendly = Point(1,2),
		Target = Point(3,2),
		CustomPawn = "Poke_Arceus",
	}
}

function Poke_Unmake:GetTargetArea(p1)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			ret:push_back(Point(i,j))
		end 
	end
	return ret
end

function Poke_Unmake:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, DAMAGE_DEATH)
	damage.iTerrain = TERRAIN_HOLE
	ret:AddDamage(damage)
	return ret
end


Poke_Trample=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Trample.png",	
	Rarity = 3,
	Name = "Trample",
	Description = "Dash to a location, crushing everything along the way.",
	Damage = 3,
	Crack = 0,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	Push = false,
	UpgradeList = { "Push Adjacent", "Crack" },
	UpgradeCost = { 2, 2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,5),
		Target = Point(2,1),
		Enemy = Point(2, 2),
		Mountain = Point(2,3),
		Building = Point(2,4),
		CustomPawn = "Poke_Metanitar",
	}
}
Poke_Trample_A=Poke_Trample:new{ UpgradeDescription = "On stopping, push adjacent tiles.", Push = true }
Poke_Trample_B=Poke_Trample:new{ UpgradeDescription = "Crack all tiles trampled.", Crack = 1 }
Poke_Trample_AB=Poke_Trample:new{ Push = true, Crack = 1 }


function Poke_Trample:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			local curr = p1+DIR_VECTORS[dir] * j
			if Board:GetTerrain(curr) == TERRAIN_HOLE then break end
			local pawn = Board:GetPawn(curr)
			if not ((pawn and (pawn:IsShield() or pawn:GetHealth() > self.Damage)) or (Board:IsBuilding(curr) and Board:GetHealth(curr) > self.Damage) or Board:GetTerrain(curr) == TERRAIN_WATER or Board:GetTerrain(curr) == TERRAIN_MOUNTAIN or Board:GetTerrain(curr) == TERRAIN_BUILDING) then
				ret:push_back(curr)
			end
		end
	end
	return ret
end

function Poke_Trample:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local dist = p1:Manhattan(p2)
	local curr = p1
	local targetPawn = Board:GetPawn(p2)
	ret:AddCharge(Board:GetPath(p1, p2, PATH_FLYER), NO_DELAY)
	for i = 0, dist do
		ret:AddSound("/support/earthmover/attack_first")
		ret:AddEmitter(curr, "Emitter_Dust")
		local damage = SpaceDamage(curr, self.Damage)
		damage.iCrack = self.Crack
		if i == dist - 1 and self.Push then damage.iPush = (dir+2)%4 end
		if Board:GetTerrain(curr) == TERRAIN_MOUNTAIN then ret:AddDamage(SpaceDamage(curr, 1)) end 		--to make sure we oneshot mountains
		if i > 0 and i < dist then ret:AddDamage(damage) end
		if i == dist and targetPawn then ret:AddScript(string.format("Board:GetPawn(%s):Kill(false)", targetPawn:GetId())) end
		ret:AddDelay(0.1)
		ret:AddBounce(curr, 2)
		curr = curr + DIR_VECTORS[dir]
	end
	if self.Push then
		for i = DIR_START, DIR_END do
			local pushDamage = SpaceDamage(p2 + DIR_VECTORS[i], 0, i)
			pushDamage.sAnimtion = PUSH_ANIMS[i]
			if i ~= (dir+2)%4 then ret:AddDamage(pushDamage) end
		end
	end
	return ret
end


Poke_PsychicTerror=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/PsychicTerror.png",	
	Rarity = 3,
	Name = "Psychic Terror",
	Description = "Cancel nearby enemies' queued actions if they have less health that the user.",
	Damage = 0,
	Range = 2,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Range", "Dreadful" },
	UpgradeCost = { 2, 2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2, 2),
		Building = Point(2,4),
		CustomPawn = "Poke_Metanitar",
	}
}
Poke_PsychicTerror_A=Poke_PsychicTerror:new{ UpgradeDescription = "Affect a larger area.", Range = 3 }
Poke_PsychicTerror_B=Poke_PsychicTerror:new{ UpgradeDescription = "Gain the Dreadful status, which prevents enemies from queueing actions next to this pawn.", Dreadful = true }
Poke_PsychicTerror_AB=Poke_PsychicTerror:new{ Range = 3, Dreadful = true }


function Poke_PsychicTerror:GetTargetArea(p1)
	local ret = PointList()
	ret:push_back(p1)
	return ret
end

function Poke_PsychicTerror:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local hitTiles = {}
	ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 0, 255))", p1:GetString()))
	for i = 1, self.Range do
		local targets = extract_table(general_DiamondTarget(p1, i))
		for k = 1, #targets do	
			if not hitTiles[targets[k]:GetString()] then
				ret:AddScript(string.format("Board:Ping(%s, GL_Color(255, 0, %s))", targets[k]:GetString(), 255 - 80 * i))
				local pawn = Board:GetPawn(targets[k])
				if pawn and pawn:GetHealth() < Board:GetPawn(p1):GetHealth() and pawn:GetTeam() == TEAM_ENEMY and pawn:GetQueuedTarget() ~= Point(-1, -1) then
					local mark = SpaceDamage(targets[k])
					mark.sImageMark = "combat/icons/icon_mind_glow.png"
					ret:AddDamage(mark)
					ret:AddScript(string.format("Board:GetPawn(%s):ClearQueued()", pawn:GetId()))
				end
			end
			hitTiles[targets[k]:GetString()] = true
		end
		ret:AddDelay(0.3)
	end
	if self.Dreadful then 
		local damage = SpaceDamage(p1)
		damage.iDreadful = 1
		ret:AddDamage(damage)
	end
	return ret
end


Poke_Present = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Present.png",
	Description = "Gifts a random weapon to an ally if it can equip any. Heals and boosts allies otherwise. Deals 1 damage to enemies.",
	Name = "Present",
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 0,
	Damage = 1,
	ZoneTargeting = ZONE_CUSTOM,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "Poke_DelibirdHelper",
	}
}

function Poke_Present:GetTargetArea(p1)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(p1 + DIR_VECTORS[i] * j)
		end 
	end
	return ret
end

function Poke_Present:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local pawn = Board:GetPawn(p2)
	local dir = GetDirection(p2-p1)
	ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Delibird_shoot_"..dir))
	ret:AddDelay(1)
	--anim lasts 2.2 seconds, so we add a delay at the end
	if pawn and pawn:GetTeam() == TEAM_PLAYER then
		if pawn:GetWeaponCount() < 2 then
			local validGifts = {}
			for id, enabled in pairs(modApi.weaponDeck) do
				local weapon = _G[id]
				if weapon.Class ~= "TechnoVek" and weapon.Class ~= "" and weapon.Class ~= "Enemy" and enabled and weapon.Passive == "" then 
				--no technovek weapons because it's funnier if you get gifted flamethrowers and stuff
					validGifts[#validGifts + 1] = id 
				end
			end
			if #validGifts == 0 then return ret end
			math.randomseed(Game:GetTurnCount())
			local roll = random_removal(validGifts)
			local damage = SpaceDamage(p2)
			damage.sImageMark = "effects/shotup_present.png"
			damage.sScript = string.format("Board:GetPawn(%s):AddWeapon(%q, true) DoSaveGame()", pawn:GetId(), roll)
			ret:AddArtillery(p1, damage, "effects/shotup_present.png", NO_DELAY)
		else
			local damage = SpaceDamage(p2, -1)
			damage.sScript = string.format("Board:GetPawn(%s):SetBoosted(true)", pawn:GetId())
			ret:AddArtillery(p1, damage, "effects/shotup_present.png", NO_DELAY)
		end
	else
		ret:AddArtillery(p1, SpaceDamage(p2, 1), "effects/shotup_present.png", NO_DELAY)
	end
	ret:AddDelay(1.21)
	ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), "Delibird"))
	return ret
end

Poke_ScorchingSands = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/ScorchingSands.png",
	Description = "Creates a sandstorm in a 3x3 area. Sets the center on fire. Pushes units on the edges.",
	Name = "Scorching Sands",
	Damage = 0,
	PathSize = 8,
	PowerCost = 0,
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy1 = Point(2,1),
		Enemy1 = Point(2,0),
		Target = Point(2,1),
		CustomPawn = "Poke_Tyrachomp",
	}
}

function Poke_ScorchingSands:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 8 do
			ret:push_back(point + DIR_VECTORS[i] * j)
		end 
	end
	return ret
end

Emitter_ScorchingSands = Emitter_Sandstorm_1:new{ variance_x = 20,variance_y = 14,y = -10, burst_count = 5, max_particles = 30, min_alpha = 0.2, max_alpha = 0.3, birth_rate = 0.05,speed=8, lifespan = 0.5}

	
function Poke_ScorchingSands:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	local dir = GetDirection(p2-p1)
	damage.iFire = 1
	ret:AddDamage(damage)
	ret:AddScript(string.format("Weathers.AddWeather(%q, %s, %s, %s)", "Sandstorm", 3, (p2 + Point(-1, -1)):GetString(), (p2 + Point(1, 1)):GetString()))
	for i = -1, 1 do
		for j = -1, 1 do
			-- damage.loc = p2 + Point(i, j)
			if not Board:IsTipImage() then ret:AddEmitter(p2 + Point(i, j), "Emitter_ScorchingSands") end
			-- ret:AddDamage(damage)
		end
	end
	ret:AddDamage(SpaceDamage(p2 + DIR_VECTORS[dir] + DIR_VECTORS[(dir+1)%4], 0, dir))
	ret:AddDamage(SpaceDamage(p2 + DIR_VECTORS[dir], 0, dir))
	ret:AddDamage(SpaceDamage(p2 + DIR_VECTORS[dir] + DIR_VECTORS[(dir-1)%4], 0, dir))
	
	ret:AddDamage(SpaceDamage(p2 - DIR_VECTORS[dir] + DIR_VECTORS[(dir+1)%4], 0, (dir+2)%4))
	ret:AddDamage(SpaceDamage(p2 - DIR_VECTORS[dir], 0, (dir+2)%4))
	ret:AddDamage(SpaceDamage(p2 - DIR_VECTORS[dir] + DIR_VECTORS[(dir-1)%4], 0, (dir+2)%4))
	return ret
end

Poke_DragonTail = Skill:new{  
	Class = "TechnoVek",
	Icon = "weapons/DragonTail.png",
	Description = "Sweeps three tiles in a line, pushing all targets hit.",
	Name = "Dragon Tail",
	Rarity = 1,
	PathSize = 1,
	Damage = 1,
	Range = 1,
	Cost = "high",
	PowerCost = 0,
	Upgrades = 2,
	UpgradeCost = { 1,3 },
	UpgradeList = { "Long Push", "+1 Damage" },
	LaunchSound = "/weapons/sword",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,2),
		Enemy2 = Point(3,2),
		Target = Point(2,2),
		CustomPawn = "Poke_Tyrachomp",
	}
}
Poke_DragonTail_A=Poke_DragonTail:new{ UpgradeDescription = "Can push enemies as far as possible.", Range = 2 }
Poke_DragonTail_B=Poke_DragonTail:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 2 }
Poke_DragonTail_AB=Poke_DragonTail:new{ Range = 2, Damage = 2 }

function Poke_DragonTail:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, self.Range do
			ret:push_back(point + DIR_VECTORS[i] * j)
		end 
	end
	return ret
end

function Poke_DragonTail:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1) 
	local point = p1 + DIR_VECTORS[direction]
	ret:AddDamage(SoundEffect(p2,self.LaunchSound))
	
	local centerdamage = SpaceDamage(point)
	centerdamage.sAnimation = "explosword_"..direction
	ret:AddDamage(centerdamage)
	
	for i = -1, 1 do
		local curr = point + DIR_VECTORS[(direction + 1)% 4] * i
		if Board:GetPawn(curr) then
			if p1:Manhattan(p2) == 1 then
				ret:AddDamage(SpaceDamage(curr, self.Damage, direction))
			else
				local target = GetProjectileEnd(curr, curr + DIR_VECTORS[direction])
				local hurt = true
				if not Board:IsBlocked(target, PATH_PROJECTILE) then hurt = false else target = target - DIR_VECTORS[direction] end
				ret:AddDamage(SpaceDamage(curr, self.Damage))
				ret:AddCharge(Board:GetSimplePath(curr, target), PROJ_DELAY)
				if hurt then
					ret:AddSafeDamage(SpaceDamage(target, 1))
					ret:AddSafeDamage(SpaceDamage(target + DIR_VECTORS[direction], 1))
				end
			end
		end
		ret:AddDelay(0.05)
	end 
	return ret
end	


Poke_MountainHurl = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/MountainHurl.png",
	Description = "Throws an adjacent mountain at a distant target, killing it.",
	Name = "Mountain Hurl",
	Damage = DAMAGE_DEATH,
	PathSize = 8,
	PowerCost = 0,
	Limited = 1,
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Mountain = Point(2,2),
		Target = Point(2,1),
		CustomPawn = "Poke_Larvitar",
	}
}

function Poke_MountainHurl:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		if Board:IsTerrain(point +  DIR_VECTORS[i], TERRAIN_MOUNTAIN) then
			for j = 2, 8 do
				ret:push_back(point + DIR_VECTORS[i] * j)
			end 
		end
	end
	return ret
end
	
function Poke_MountainHurl:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	local dir = GetDirection(p2-p1)
	damage.iTerrain = TERRAIN_MOUNTAIN
	local removeMountain = SpaceDamage(p1 + DIR_VECTORS[dir])
	removeMountain.iTerrain = TERRAIN_RUBBLE
	local tileset = GetCurrentMission().CustomTile
	if tileset == "" then tileset = Game:GetCorp().name:sub(1, -6) == "" and "grass" or _G[Game:GetCorp().name:sub(1, -6)].Tileset end
	LOG(tileset)
	-- ret:AddDropper(damage, "effects/shotdown_rock.png")
	ret:AddDamage(removeMountain)
	ret:AddArtillery(p1, damage, "combat/tiles_"..tileset.."/mountain_0.png", PROJ_DELAY)
	
	ret:AddScript("Board:AddShake(0.5)")
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_MountainHurl" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end



Poke_VineWhip = LaserDefault:new{
	Class = "TechnoVek",
	Icon = "weapons/VineWhip.png",	
	Rarity = 3,
	Name = "Vine Whip",
	Description = "Whip a target at a distance and drag it sideways or towards the user. Deals +1 damage to wet targets.",
	Push = 1,--TOOLTIP HELPER
	MinDamage = 1,
	Damage = 2,
	SelfDamage = 0,
	PathSize = 8,
	PowerCost = 0,
	TwoClick = true,
	Explosion = "",
	LaserArt = "effects/vinewhiplaser",
	LaunchSound = "/weapons/acid_shot",
	Upgrades = 2,
	UpgradeList = {"Extra Target", "+1 Damage"},
	UpgradeCost = {2, 3},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,0),
		Target = Point(2,0),
		Water = Point(1,0),
		Second_Origin = Point(2,2),
		Second_Target = Point(1,0),
		Second_Click = Point(1,0),
		CustomPawn = "Poke_Bulbasaur",
	}
}

function Poke_VineWhip:IsTwoClickException(p1, p2)
	if not Board:GetPawn(p2) then return false end
	return (Board:GetPawn(p2) and Board:GetPawn(p2):IsGuarding() and not self.DoubleWhip)
	--if trying to pull a stable pawn and we can't shoot in two directions, we don't need a second click
end

function Poke_VineWhip:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, 8 do
			ret:push_back(point + DIR_VECTORS[i] * j) 
			if Board:IsBlocked(point + DIR_VECTORS[i] * j, PATH_PROJECTILE) then break end
		end
	end
	return ret
end

function Poke_VineWhip:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local direction = GetDirection(p2 - p1)
	for i = DIR_START, DIR_END do
		if i ~= direction and p2 + DIR_VECTORS[i] ~= p1 and not (Board:GetPawn(p2) and Board:GetPawn(p2):IsGuarding()) then ret:push_back(p2 + DIR_VECTORS[i]) end
		if self.DoubleWhip then 
			for j = 1, 8 do
				ret:push_back(p1 + DIR_VECTORS[i] * j) 
				if Board:IsBlocked(p1 + DIR_VECTORS[i] * j, PATH_PROJECTILE) then break end
			end
		end
	end
	return ret
end

function Poke_VineWhip:AddLaser(ret,point,direction,forced_end,pushDirection)
	local start = point - DIR_VECTORS[direction]
	while Board:IsValid(point) do
		local dam = SpaceDamage(point, self.MinDamage)
		local pawn = Board:GetPawn(point)
		if pawn and Status.GetStatus(pawn:GetId(), "Wet") then dam.iDamage = self.Damage end
		if point == forced_end then dam.iPush = pushDirection end
		if forced_end == point or Board:IsBuilding(point) or Board:GetTerrain(point) == TERRAIN_MOUNTAIN or not Board:IsValid(point + DIR_VECTORS[direction]) then
			ret:AddProjectile(start,dam,self.LaserArt,FULL_DELAY)
			break
		end
					
		point = point + DIR_VECTORS[direction]	
	end
end

function Poke_VineWhip:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	self:AddLaser(ret, p1 + DIR_VECTORS[direction], direction, p2, DIR_NONE)
	return ret
end

function Poke_VineWhip:GetFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
	if p2:Manhattan(p3) == 1 then 
		self:AddLaser(ret, p1 + DIR_VECTORS[GetDirection(p2-p1)], GetDirection(p2-p1), p2, GetDirection(p3-p2))
	else
		self:AddLaser(ret, p1 + DIR_VECTORS[GetDirection(p2-p1)], GetDirection(p2-p1), p2, (GetDirection(p2-p1)+2)%4)
		self:AddLaser(ret, p1 + DIR_VECTORS[GetDirection(p3-p1)], GetDirection(p3-p1), p3, (GetDirection(p3-p1)+2)%4)
	end
	return ret
end

Poke_VineWhip_A=Poke_VineWhip:new{ UpgradeDescription = "Can throw another vine in another direction. When doing so, both targets are pulled.", DoubleWhip = true }
Poke_VineWhip_B=Poke_VineWhip:new{ UpgradeDescription = "Increases damage by 1.", MinDamage = 2, Damage=3 }
Poke_VineWhip_AB=Poke_VineWhip:new{ DoubleWhip = true, MinDamage = 2, Damage=3 }

Poke_Growth = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Growth.png",	
	Rarity = 3,
	Name = "Growth",
	Description = "Replace this weapon with another, depending on current conditions.\nWhen dry: Powder Puff (push and apply powder in an area; powder explodes when exposed to fire).\nWhen wet: Spore (put adjacent units to sleep).\nOtherwise: Bullet Seed (fire multiple projectiles, benefitting from being dry/wet).",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	SelfDamage = 0,
	PathSize = 8,
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Water = Point(2,1),
		Target = Point(2,2),
		CustomPawn = "Poke_Bulbasaur",
	}
}

function Poke_Growth:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end

function Poke_Growth:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local mission = GetCurrentMission()
	if not mission then return end
	local pawn = Board:GetPawn(p1)
	if not pawn then return end
	if Status.GetStatus(pawn:GetId(), "Dry") then
		Board:AddAlert(p1, "Powder Puff")
		ret:AddScript(string.format("Board:GetPawn(%s):AddWeapon(%q)", p1:GetString(), "Poke_PowderPuff"))
	elseif Status.GetStatus(pawn:GetId(), "Wet") then
		Board:AddAlert(p1, "Spore")
		ret:AddScript(string.format("Board:GetPawn(%s):AddWeapon(%q)", p1:GetString(), "Poke_Spore"))
	else
		Board:AddAlert(p1, "Bullet Seed")
		ret:AddScript(string.format("Board:GetPawn(%s):AddWeapon(%q)", p1:GetString(), "Poke_BulletSeed"))
	end
	ret:AddScript(string.format("Board:Ping(%s, GL_Color(50, 200, 50))", p1:GetString()))
	if Board:GetSize() ~= Point(6, 6) then 
		ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetActive(true) end)", pawn:GetId())) 
		for i = pawn:GetWeaponCount(), 1, -1 do
			if pawn:GetWeaponBaseType(i) == "Poke_Growth" then 
				ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", pawn:GetId(), i)) 
				break 
			end
		end
	end
	return ret
end

Poke_Blossom = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Blossom.png",	
	Rarity = 3,
	Name = "Blossom",
	Description = "Replace this weapon with another, depending on current conditions.\nIn the sun: Solar Beam (deal damage in a line, queued if not sunny).\nIn the rain: Toxic Powder (apply toxin on adjacent units, damaging them after Vek actions).\nOtherwise: Mega Drain (damage adjacent and heal).",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	SelfDamage = 0,
	PathSize = 8,
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Water = Point(2,1),
		Target = Point(2,2),
		CustomPawn = "Poke_Bulbasaur",
	}
}

function Poke_Blossom:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end

function Poke_Blossom:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local mission = GetCurrentMission()
	local pawn = Board:GetPawn(p1)
	if not (mission and pawn) then return end
	if mission.Weather == "Sun" then
		Board:AddAlert(p1, "Solar Beam")
		ret:AddScript(string.format("Board:GetPawn(%s):AddWeapon(%q)", p1:GetString(), "Poke_SolarBeam"))
	elseif mission.Weather == "Rain" then
		Board:AddAlert(p1, "Toxic Powder")
		ret:AddScript(string.format("Board:GetPawn(%s):AddWeapon(%q)", p1:GetString(), "Poke_ToxicPowder"))
	else
		Board:AddAlert(p1, "Mega Drain")
		ret:AddScript(string.format("Board:GetPawn(%s):AddWeapon(%q)", p1:GetString(), "Poke_MegaDrain"))
	end
	for i = pawn:GetWeaponCount(), 1, -1 do
		if pawn:GetWeaponBaseType(i) == "Poke_Blossom" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", pawn:GetId(), i)) 
			break 
		end
	end
	ret:AddScript(string.format("Board:Ping(%s, GL_Color(50, 200, 50))", p1:GetString()))
	if Board:GetSize() ~= Point(6, 6) then ret:AddScript(string.format("modApi:runLater(function() Board:GetPawn(%s):SetActive(true) end)", pawn:GetId())) end
	return ret
end

Poke_Spore = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Spore.png",	
	Rarity = 3,
	Name = "Spore",
	Description = "Puts adjacent units to sleep for a turn, cancelling their attacks.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	SelfDamage = 0,
	PathSize = 8,
	PowerCost = 0,
	Duration = 1,
	Upgrades = 1,
	UpgradeList = {"+1 Turn"},
	UpgradeCost = {2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,2),
		Target = Point(2,2),
		CustomPawn = "Poke_Bulbasaur",
	}
}

function Poke_Spore:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end

function Poke_Spore:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	for i = DIR_START, DIR_END do
		local damage = SpaceDamage(p1 + DIR_VECTORS[i])
		damage.iSleep = self.Duration
		ret:AddDamage(damage)
	end
	return ret
end

Poke_Spore_A=Poke_Spore:new{ UpgradeDescription = "Targets sleep one turn longer.", Duration = 2 }

Poke_ToxicPowder = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/ToxicPowder.png",	
	Rarity = 3,
	Name = "Toxic Powder",
	Description = "Applies Toxin to adjacent units. After Vek actions, damaged units with Toxin take damage equal to their missing health; on death, toxin spreads to adjacent units.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	SelfDamage = 0,
	PathSize = 8,
	PowerCost = 0,
	Duration = 1,
	Upgrades = 1,
	UpgradeList = {"+1 Turn"},
	UpgradeCost = {2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,2),
		Target = Point(2,2),
		CustomPawn = "Poke_Bulbasaur",
	}
}

function Poke_ToxicPowder:GetTargetArea(point)
	local ret = PointList()
	ret:push_back(point)
	return ret
end

function Poke_ToxicPowder:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	for i = DIR_START, DIR_END do
		local damage = SpaceDamage(p1 + DIR_VECTORS[i])
		damage.iToxin = 1
		ret:AddDamage(damage)
	end
	return ret
end

Poke_ToxicPowder_A=Poke_ToxicPowder:new{ UpgradeDescription = "Deals damage to afflicted units.", Damage = 1 }

Poke_MegaDrain = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/MegaDrain.png",	
	Rarity = 3,
	Name = "Mega Drain",
	Description = "Deals damage to an adjacent pawn, healing if damage is dealt.",
	Push = 1,--TOOLTIP HELPER
	Damage = 3,
	SelfDamage = 0,
	PathSize = 8,
	PowerCost = 0, 
	Upgrades = 2,
	UpgradeList = {"+1 Damage", "Multitarget"},
	UpgradeCost = {2, 2},
	ZoneTargeting = ZONE_DIR,
	ArtilleryHeight = 0,
	TipImage = {
		Unit = Point(2,2),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,2),
		Target = Point(2,2),
		CustomPawn = "Poke_Bulbasaur",
	}
}

function Poke_MegaDrain:GetTargetArea(point)
	local ret = PointList()
	if self.Multitarget then ret:push_back(point) end
	for i = DIR_START, DIR_END do
		ret:push_back(point + DIR_VECTORS[i])
	end
	return ret
end

function Poke_MegaDrain:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	if p1 == p2 then
		local healing = 0
		for i = DIR_START, DIR_END do
			local curr = p1 + DIR_VECTORS[i]
			local pawn = Board:GetPawn(curr)
			if pawn and not (pawn:IsShield() or pawn:IsFrozen() or Board:GetCustomTile(curr) == "tosx_rocks_0.png") then  
				ret:AddDamage(SpaceDamage(curr, self.Damage))
				ret:AddArtillery(curr, SpaceDamage(p1), "effects/laser2_start.png", NO_DELAY)
				healing = healing + 1
			end
		end
		ret:AddDamage(SpaceDamage(curr, -healing))
	else
		ret:AddDamage(SpaceDamage(p2, self.Damage))
		local pawn = Board:GetPawn(p2)
		if pawn and not (pawn:IsShield() or pawn:IsFrozen() or Board:GetCustomTile(p2) == "tosx_rocks_0.png") then
			ret:AddArtillery(p2, SpaceDamage(p1, -1), "effects/laser2_start.png", NO_DELAY)
		end
	end
	return ret
end

Poke_MegaDrain_A=Poke_MegaDrain:new{ UpgradeDescription = "Deals 1 more damage.", Damage = 4 }
Poke_MegaDrain_B=Poke_MegaDrain:new{ UpgradeDescription = "Can self-target to hit all adjacent units at once.", Multitarget = true }
Poke_MegaDrain_AB=Poke_MegaDrain:new{ Damage = 4, Multitarget = true }

Poke_PowderPuff = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Powder.png",	
	Rarity = 3,
	Name = "Powder Puff",
	Description = "Throws powder to a nearby tile, pushing units adjacent to the target and applying Powder. Deals damage when thrown at a fire tile.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	SelfDamage = 0,
	PathSize = 8,
	PowerCost = 0,
	Range = 3,
	Upgrades = 1,
	UpgradeList = {"+2 Range"},
	UpgradeCost = {2},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,2),
		Target = Point(2,2),
		CustomPawn = "Poke_Bulbasaur",
	}
}

function Poke_PowderPuff:GetTargetArea(point)
	local ret = PointList()
	local targets = extract_table(general_DiamondTarget(point, self.Range))
	for k = 1, #targets do
		ret:push_back(targets[k])
	end
	return ret
end

function Poke_PowderPuff:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local explosionDamage = SpaceDamage(p2)
	local amount = 0
	local pushAnim = "airpush_"
	if Board:IsFire(p2) or (Board:GetPawn(p2) and Board:GetPawn(p2):IsFire()) then pushAnim = "explopush1_" end
	explosionDamage.iPowder = 1
	ret:AddArtillery(p1, explosionDamage, "effects/shotup_seedflare.png", PROJ_DELAY)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, amount, i)
		damage.iPowder = 1
		damage.sAnimation = pushAnim..i
		ret:AddDamage(damage)
	end
	return ret
end

Poke_PowderPuff_A=Poke_PowderPuff:new{ UpgradeDescription = "Increases range by two tiles.", Range = 5 }


Poke_FireTail = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/FireTail.png",	
	Rarity = 3,
	Name = "Fire Tail",
	Description = "Sweeps three tiles adjacent to the user, pushing one of them away.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 8,
	PowerCost = 0,
	Duration = 1,
	Upgrades = 0,
	TwoClick = true,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,2),
		Water = Point(2,0),
		Target = Point(1,1),
		Second_Origin = Point(2,2),
		Second_Target = Point(2,0),
		Second_Click = Point(2,0),
		CustomPawn = "Poke_Charmander",
	}
}

function Poke_FireTail:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		ret:push_back(point + DIR_VECTORS[i])
		ret:push_back(point + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4])
	end
	return ret
end

function Poke_FireTail:IsTwoClickException(p1,p2)
	--just here for convenience
	local hash = function(point) return point.x*10 + point.y end
	local locs = {}
	for i = DIR_START, DIR_END do
		locs[hash(p1 + DIR_VECTORS[i])] = { p1 + DIR_VECTORS[i], p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], p1 + DIR_VECTORS[i] + DIR_VECTORS[(i-1)%4]}
		locs[hash(p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4])] = { p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], p1 + DIR_VECTORS[i], p1 + DIR_VECTORS[(i+1)%4]}
	end
	local hasPushable1 = Board:GetPawn(locs[hash(p2)][1]) and not Board:GetPawn(locs[hash(p2)][1]):IsGuarding()
	local hasPushable2 = Board:GetPawn(locs[hash(p2)][2]) and not Board:GetPawn(locs[hash(p2)][2]):IsGuarding()
	local hasPushable3 = Board:GetPawn(locs[hash(p2)][3]) and not Board:GetPawn(locs[hash(p2)][3]):IsGuarding()
	return not (hasPushable1 or hasPushable2 or hasPushable3)
end

function Poke_FireTail:GetSecondTargetArea(p1,p2)
	local ret = PointList()
	local hash = function(point) return point.x*10 + point.y end
	local locs = {}
	for i = DIR_START, DIR_END do
		locs[hash(p1 + DIR_VECTORS[i])] = { 
		p1 + DIR_VECTORS[i] * 2, 
		p1 + DIR_VECTORS[i] * 2 + DIR_VECTORS[(i-1)%4], 
		p1 + DIR_VECTORS[i] * 2 + DIR_VECTORS[(i+1)%4], 
		p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4] * 2,
		p1 + DIR_VECTORS[i] + DIR_VECTORS[(i-1)%4] * 2
		}
		locs[hash(p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4])] = { 
		p1 + DIR_VECTORS[i] * 2 + DIR_VECTORS[(i+1)%4], 
		p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4] * 2, 
		p1 + DIR_VECTORS[(i+1)%4] * 2, 
		p1 + DIR_VECTORS[i] * 2, 
		}
	end
	for i = 1, #locs[hash(p2)] do
		ret:push_back(locs[hash(p2)][i])
	end
	return ret
end

function Poke_FireTail:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local hash = function(point) return point.x*10 + point.y end
	local locs = {}
	for i = DIR_START, DIR_END do
		locs[hash(p1 + DIR_VECTORS[i])] = { p1 + DIR_VECTORS[i], p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], p1 + DIR_VECTORS[i] + DIR_VECTORS[(i-1)%4]}
		locs[hash(p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4])] = { p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], p1 + DIR_VECTORS[i], p1 + DIR_VECTORS[(i+1)%4]}
	end
	local damage1 = SpaceDamage(locs[hash(p2)][1])
	damage1.iFire = 1
	local damage2 = SpaceDamage(locs[hash(p2)][2])
	damage2.iFire = 1
	local damage3 = SpaceDamage(locs[hash(p2)][3])
	damage3.iFire = 1
	ret:AddDamage(damage1)
	ret:AddDelay(0.1)
	ret:AddDamage(damage2)
	ret:AddDelay(0.1)
	ret:AddDamage(damage3)
	ret:AddDelay(0.1)
	return ret
end

function Poke_FireTail:GetFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
	local hash = function(point) return point.x*10 + point.y end
	local locs = {}
	for i = DIR_START, DIR_END do
		locs[hash(p1 + DIR_VECTORS[i])] = { p1 + DIR_VECTORS[i], p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], p1 + DIR_VECTORS[i] + DIR_VECTORS[(i-1)%4]}
		locs[hash(p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4])] = { p1 + DIR_VECTORS[i] + DIR_VECTORS[(i+1)%4], p1 + DIR_VECTORS[i], p1 + DIR_VECTORS[(i+1)%4]}
	end
	local damage1 = SpaceDamage(locs[hash(p2)][1])
	damage1.iFire = 1
	if locs[hash(p2)][1]:Manhattan(p3) == 1 then damage1.iPush = GetDirection(p3 - locs[hash(p2)][1]) end
	local damage2 = SpaceDamage(locs[hash(p2)][2])
	damage2.iFire = 1
	if locs[hash(p2)][2]:Manhattan(p3) == 1 then damage2.iPush = GetDirection(p3 - locs[hash(p2)][2]) end
	local damage3 = SpaceDamage(locs[hash(p2)][3])
	damage3.iFire = 1
	if locs[hash(p2)][3]:Manhattan(p3) == 1 then damage3.iPush = GetDirection(p3 - locs[hash(p2)][3]) end
	ret:AddDamage(damage1)
	ret:AddDelay(0.1)
	ret:AddDamage(damage2)
	ret:AddDelay(0.1)
	ret:AddDamage(damage3)
	ret:AddDelay(0.1)
	return ret
end


Poke_Withdraw = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Withdraw.png",	
	Rarity = 3,
	Name = "Withdraw",
	Description = "Withdraw into a shell, leaping to a location, pushing adjacent, then slide in a direction, pushing the first thing in that direction.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	PathSize = 8,
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 2,
	UpgradeList = {"Wet", "Stop"},
	UpgradeCost = {1, 1},
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,1),
		Target = Point(2,2),
		Water = Point(2,0),
		Building = Point(0,2),
		-- Second_Origin = Point(2,4),
		-- Second_Target = Point(1,2),
		Second_Click = Point(1,2),
		CustomPawn = "Poke_Squirtle",
	}
}

function Poke_Withdraw:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 2, 8 do
			if not Board:IsBlocked(point + DIR_VECTORS[i] * j, PATH_MASSIVE) then ret:push_back(point + DIR_VECTORS[i] * j) end
		end
	end
	return ret
end

function Poke_Withdraw:IsTwoClickException(p1, p2)
	return Board:IsBlocked(p2 + DIR_VECTORS[0], PATH_PROJECTILE) and Board:IsBlocked(p2 + DIR_VECTORS[1], PATH_PROJECTILE) and Board:IsBlocked(p2 + DIR_VECTORS[2], PATH_PROJECTILE) and Board:IsBlocked(p2 + DIR_VECTORS[3], PATH_PROJECTILE)
end

function Poke_Withdraw:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local direction = GetDirection(p2 - p1)
	for i = DIR_START, DIR_END do
		for j = 1, 8 do
			if Board:IsBlocked(p2 + DIR_VECTORS[i] * j, PATH_PROJECTILE) and p2 + DIR_VECTORS[i] * j ~= p1 then break end
			if Board:GetTerrain(p2 + DIR_VECTORS[i] * j) ~= TERRAIN_HOLE then ret:push_back(p2 + DIR_VECTORS[i] * j) end
		end
	end
	return ret
end

function Poke_Withdraw:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local pawnType = Board:GetPawn(p1):GetType()
	local id = Board:GetPawn(p1):GetId()
	local resetToCustomAnim = _G[pawnType].Image
	if GAME and GAME.Poke_Evolutions and Board:GetSize() ~= Point(6, 6) then
		
		local evo = GAME.Poke_Evolutions[id + 1]
		local branch = GAME.BranchingEvos and GAME.BranchingEvos[id + 1] or 1
		if pawnType == "Poke_Squirtle" then 
			resetToCustomAnim = _G[pawnType].EvoGraphics[branch][evo] or _G[pawnType].Image
			ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), resetToCustomAnim.."shell"))
		end
	end
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, 0, i)
		if self.Wet then  damage.iWet = 1 end
		ret:AddDamage(damage)
	end
	if GetCurrentMission() and GAME and Game and pawnType == "Poke_Squirtle" and Board:GetSize() ~= Point(6, 6) then
	
		ret:AddScript(string.format([[if not Game or not Game:GetTurnCount() then return end
					GetCurrentMission().LastWithdrawTurn = Game:GetTurnCount()
					modApi:conditionalHook(
						function() 
							return Game and GetCurrentMission() and 
							Game:GetTurnCount() and GetCurrentMission().LastWithdrawTurn and 
							Game:GetTurnCount() > GetCurrentMission().LastWithdrawTurn 
						end,
						function()
							Board:GetPawn(%s):SetCustomAnim(%q)
						end)
				  ]], id, resetToCustomAnim))
				  
	end
	return ret
end

function Poke_Withdraw:GetFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
	local direction = GetDirection(p3 - p2)
	local pawnType = Board:GetPawn(p1) and Board:GetPawn(p1):GetType() or ""
	local id = Board:GetPawn(p1) and Board:GetPawn(p1):GetId() or -1
	local resetToCustomAnim = Board:GetPawn(p1) and _G[pawnType].Image or ""
	if GAME and GAME.Poke_Evolutions and Board:GetSize() ~= Point(6, 6) then		
		local evo = GAME.Poke_Evolutions[id + 1]
		local branch = GAME.BranchingEvos[id + 1]
		if pawnType == "Poke_Squirtle" then 
			resetToCustomAnim = _G[pawnType].EvoGraphics[branch][evo] or _G[pawnType].Image
			ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", p1:GetString(), resetToCustomAnim.."shell"))
		end
	end
	local target = p2
	if self.Stop then 
		target = p3
	else
		for i = 0, 8 do
			if (Board:IsBlocked(target + DIR_VECTORS[direction], PATH_MASSIVE) and target + DIR_VECTORS[direction] ~= p1)
			or not Board:IsValid(target + DIR_VECTORS[direction]) then break end
			target = target + DIR_VECTORS[direction]
		end
	end
	
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	for i = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[i]
		local damage = SpaceDamage(curr, 0, i)
		damage.sAnimation = "exploout0_"..i
		if self.Wet then damage.iWet = 1 end
		ret:AddDamage(damage)
	end
	-- ret:AddDelay(-1)
	
	if target ~= p2 then ret:AddCharge(Board:GetSimplePath(p2, target), NO_DELAY) end
	for i = 0, p2:Manhattan(target) - 1 do
		ret:AddDelay(0.06)
		local curr = p2 + DIR_VECTORS[direction] * i
		if self.Wet then 
			local damage = SpaceDamage(curr)
			damage.iWet = 1
			ret:AddDamage(damage)
		end
	end
	ret:AddDamage(SpaceDamage(target + DIR_VECTORS[direction], 0, direction))
	if GetCurrentMission() and GAME and Game and Board:GetPawn(p1) and pawnType == "Poke_Squirtle" and Board:GetSize() ~= Point(6, 6) then
	
		ret:AddScript(string.format([[if not Game or not Game:GetTurnCount() then return end
					GetCurrentMission().LastWithdrawTurn = Game:GetTurnCount()
					modApi:conditionalHook(
						function() 
							return Game and GetCurrentMission() and 
							Game:GetTurnCount() and GetCurrentMission().LastWithdrawTurn and 
							Game:GetTurnCount() > GetCurrentMission().LastWithdrawTurn 
						end,
						function()
							Board:GetPawn(%s):SetCustomAnim(%q)
						end)
				  ]], id, resetToCustomAnim))
				  
	end
	return ret
end

Poke_Withdraw_A=Poke_Withdraw:new{ UpgradeDescription = "Wets adjacent tiles when landing and during the slide.", Wet = true }
Poke_Withdraw_B=Poke_Withdraw:new{ UpgradeDescription = "Can stop at any point during the slide.", Stop = true }
Poke_Withdraw_AB=Poke_Withdraw:new{ Wet = true, Stop = true }


Poke_BulletSeed = Skill:new{
	Self = "Poke_BulletSeed",
	Class = "TechnoVek",
	Icon = "weapons/BulletSeed.png",	
	Rarity = 3,
	Name = "Bullet Seed",
	Description = "Damages a ranged target. While wet, shoots an extra time. While dry, the final shot pushes.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	PathSize = 8,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Shot", "+1 Shot" },
	UpgradeCost = { 2, 3 },
	Shots = 2,
	LaunchSound = "/weapons/phase_shot",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy = Point(2,1),
		CustomPawn = "Poke_Bulbasaur",
	}
}
Poke_BulletSeed_A=Poke_BulletSeed:new{ Self = "Poke_BulletSeed_A",UpgradeDescription = "Fires an extra projectile.", Shots = 3 }
Poke_BulletSeed_B=Poke_BulletSeed:new{ Self = "Poke_BulletSeed_B",UpgradeDescription = "Fires an extra projectile.", Shots = 3 }
Poke_BulletSeed_AB=Poke_BulletSeed:new{ Self = "Poke_BulletSeed_AB", Shots = 4 }

function Poke_BulletSeed:GetSkillEffect(p1,p2,remainingShots)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local target = GetProjectileEnd(p1, p2, PATH_PROJECTILE)
	local damage = SpaceDamage(target, self.Damage)
	if remainingShots == nil then 
		remainingShots = self.Shots 
		if Status.GetStatus(Board:GetPawn(p1):GetId(), "Wet") then remainingShots = remainingShots + 1 end
	end
	if Status.GetStatus(Board:GetPawn(p1):GetId(), "Dry") and remainingShots == 1 then damage.iPush = dir end
	
	if remainingShots > 1 then damage.sImageMark = MultishotLib:getImageMark(self.Damage, remainingShots, p1, target) end
	ret:AddSound(self.LaunchSound)
	ret:AddProjectile(p1, damage, "effects/bulletseed", 0.1)
	if remainingShots > 1 then
		remainingShots = remainingShots - 1
		ret:AddScript(string.format([=[
			local fx = SkillEffect();
			fx:AddScript([[
				Board:AddEffect(_G[%q]:GetSkillEffect(%s, %s, %s));
			]]);
			Board:AddEffect(fx);
		]=], self.Self, p1:GetString(), p2:GetString(), remainingShots))
	end
	return ret
end

Poke_SolarBeam = LaserDefault:new{
	Class = "TechnoVek",
	Icon = "weapons/SolarBeam.png",
	Name = "Solar Beam",
	Description = "Cast a beam of solar energy. If the weather is not sunny, it deals 1 less damage and takes effect after the player's turn.",
	Rarity = 4,
	Explosion = "",
	Damage = 3,
	PowerCost = 0,
	MinDamage = 2,
	Damage = 3,
	FriendlyDamage = true,
	ZoneTargeting = ZONE_DIR,
	LaserArt = "effects/laser_solarbeam",
	Upgrades = 1,
	UpgradeList = { "+1 Damage" },
	UpgradeCost = { 3 },
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Friendly = Point(2,1),
		Target = Point(2,2),
		Mountain = Point(2,0),
		CustomPawn = "Poke_Bulbasaur",
	}
}
function Poke_SolarBeam:AddLaser(ret,point,direction,queued,forced_end)
	local queued = queued or false
	local damage = self.Damage
	if queued then damage = self.MinDamage end
	local start = point - DIR_VECTORS[direction]
	while Board:IsValid(point) do
		local dam = SpaceDamage(point, damage)
		if forced_end == point or Board:IsBuilding(point) or Board:GetTerrain(point) == TERRAIN_MOUNTAIN or not Board:IsValid(point + DIR_VECTORS[direction]) then
			if queued then 
				ret:AddQueuedProjectile(dam,self.LaserArt)
			else
				ret:AddProjectile(start,dam,self.LaserArt,FULL_DELAY)
			end
			break
		else
			if queued then
				ret:AddQueuedDamage(dam)  
			else
				ret:AddDamage(dam)
			end
		end
		point = point + DIR_VECTORS[direction]	
	end
end
function Poke_SolarBeam:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local target = p1 + DIR_VECTORS[direction]
	local mission = GetCurrentMission()
	if mission and mission.Weather == "Sun" then
		self:AddLaser(ret, target, direction)
	else
		self:AddQueuedLaser(ret, target, direction)
	end
	return ret
end

Poke_Scratch = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Scratch.png",	
	Rarity = 3,
	Name = "Scratch",
	Description = "Damage an adjacent target.",
	Damage = 2,
	SelfDamage = 0,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "Poke_Charmander",
	}
}
function Poke_Scratch:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sSound = "/weapons/sword"
	damage.sAnimation = "Swipe2Claw1"
	ret:AddMelee(p1, damage)
	return ret
end

Poke_WaterGun = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/WaterGun.png",	
	Rarity = 3,
	Name = "Water Gun",
	Description = "Shoot a weak pushing projectile with limited range that pushes and wets its target.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	SelfDamage = 0,
	PathSize = 3,
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Target = Point(2,2),
		Mountain = Point(2,1),
		CustomPawn = "Poke_Squirtle",
	}
}
function Poke_WaterGun:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local target
	for i = 1, self.PathSize do
		local curr = p1 + DIR_VECTORS[direction] * i
		target = curr
		if Board:IsBlocked(curr, PATH_PROJECTILE) or not Board:IsValid(curr + DIR_VECTORS[direction]) then break end
	end
	local pawn = Board:GetPawn(target)
	
	local damage = SpaceDamage(target, self.Damage, direction)
	damage.iWet = 1
	ret:AddProjectile(p1, damage, "effects/watergun", PROJ_DELAY)
	return ret
end

Poke_BubbleBeam = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/BubbleBeam.png",	
	Rarity = 3,
	Name = "Bubble Beam",
	Description = "Deals damage in a line and wets targets, pushing the last tile hit. Can self-target to set the current weather to Rain. While it rains, units become wet and fires turn to smoke.",
	Push = 1,--TOOLTIP HELPER
	Damage = 1,
	Range = 3,
	PathSize = 8,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "+1 Range", "+1 Range" },
	UpgradeCost = { 1, 2 },
	LaunchSound = "/weapons/phase_shot",
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy = Point(2,1),
		CustomPawn = "Poke_Squirtle",
	}
}
Poke_BubbleBeam_A=Poke_BubbleBeam:new{ Self = "Poke_BubbleBeam_A",UpgradeDescription = "Increases range.", Range = 4 }
Poke_BubbleBeam_B=Poke_BubbleBeam:new{ Self = "Poke_BubbleBeam_B",UpgradeDescription = "Increases range.", Range = 4 }
Poke_BubbleBeam_AB=Poke_BubbleBeam:new{ Self = "Poke_BubbleBeam_AB", Range = 5 }

function Poke_BubbleBeam:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, self.Range do
			ret:push_back(point + DIR_VECTORS[i] * j)
		end
	end
	ret:push_back(point)
	return ret
end

function Poke_BubbleBeam:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	if p1 == p2 then 		--using Rain Dance instead
		ret:AddScript(string.format("Weathers.AddWeather(%q)", "Rain"))
		return ret
	end
	local dir = GetDirection(p2-p1)
	for i = 1, p1:Manhattan(p2) do
		local curr = p1 + DIR_VECTORS[dir] * i
		local damage = SpaceDamage(curr, self.Damage)
		if curr == p2 then damage.iPush = dir end
		damage.iWet = 1
		damage.iDelay = 0.1
		ret:AddDamage(damage)
	end
	ret:AddEmitter(p1, "Emitter_BubbleBeam"..p1:Manhattan(p2).."_"..dir)
	return ret
end
Emitter_BubbleBeam1_0 = Emitter:new{
	image = "effects/bubble.png",
	variance = 0,
	variance_x = 5,
	variance_y = 5,
	timer = 0.5,
	x = 3, y = -2,
	angle = 330,
	rot_speed = 0,
	angle_variance = 5,
	lifespan = 0.4,
	birth_rate = 0.005,
	speed = 4,
	seed = 4,
	min_alpha = 0.6,
	max_alpha = 0.7,
	gravity = false,
	random_rot = true,
	layer = LAYER_FRONT,
}
Emitter_BubbleBeam1_1 = Emitter_BubbleBeam1_0:new{ angle = 30, x = 3, y = 8,}
Emitter_BubbleBeam1_2 = Emitter_BubbleBeam1_0:new{ angle = 150, x = -3, y = 8,}
Emitter_BubbleBeam1_3 = Emitter_BubbleBeam1_0:new{ angle = 210, x = -3, y = -2,}

Emitter_BubbleBeam2_0 = Emitter_BubbleBeam1_0:new{ speed = 8, }
Emitter_BubbleBeam2_1 = Emitter_BubbleBeam1_1:new{ speed = 8, }
Emitter_BubbleBeam2_2 = Emitter_BubbleBeam1_2:new{ speed = 8, }
Emitter_BubbleBeam2_3 = Emitter_BubbleBeam1_3:new{ speed = 8, }

Emitter_BubbleBeam3_0 = Emitter_BubbleBeam1_0:new{ speed = 12, }
Emitter_BubbleBeam3_1 = Emitter_BubbleBeam1_1:new{ speed = 12, }
Emitter_BubbleBeam3_2 = Emitter_BubbleBeam1_2:new{ speed = 12, }
Emitter_BubbleBeam3_3 = Emitter_BubbleBeam1_3:new{ speed = 12, }

Emitter_BubbleBeam4_0 = Emitter_BubbleBeam1_0:new{ speed = 16, }
Emitter_BubbleBeam4_1 = Emitter_BubbleBeam1_1:new{ speed = 16, }
Emitter_BubbleBeam4_2 = Emitter_BubbleBeam1_2:new{ speed = 16, }
Emitter_BubbleBeam4_3 = Emitter_BubbleBeam1_3:new{ speed = 16, }

Emitter_BubbleBeam5_0 = Emitter_BubbleBeam1_0:new{ speed = 20, }
Emitter_BubbleBeam5_1 = Emitter_BubbleBeam1_1:new{ speed = 20, }
Emitter_BubbleBeam5_2 = Emitter_BubbleBeam1_2:new{ speed = 20, }
Emitter_BubbleBeam5_3 = Emitter_BubbleBeam1_3:new{ speed = 20, }


Poke_Flamethrower = Skill:new{  
	Class = "TechnoVek",
	Icon = "weapons/Flame Thrower.png",
	Name = "Flamethrower",
	Description = "Deals damage in a line and burns targets. Can self-target to set the current weather to Sunny. While the weather is Sunny, applying fire to units deals 1 damage, ice melts, and wet units dry.",
	Rarity = 3,
	Explosion = "",
	LaunchSound = "/weapons/flamethrower",
	Range = 2, -- Tooltip?
	PathSize = 2,
	Damage = 2,
	Push = 1,
	PowerCost = 0,
	Upgrades = 2,
	UpgradeList = { "Dry",  "+1 Range"  },
	UpgradeCost = { 1 , 2 },
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,2),
		Enemy = Point(2,2),
		CustomPawn = "Poke_Charmander",
	}
	
}

function Poke_Flamethrower:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for k = 1, self.PathSize do
			local curr = DIR_VECTORS[i]*k + point
			ret:push_back(curr)
			if not Board:IsValid(curr) then break end
		end
	end
	ret:push_back(point)
	return ret
end
				
function Poke_Flamethrower:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	if p1 == p2 then 		--using Sunny Day instead
		ret:AddScript(string.format("Weathers.AddWeather(%q)", "Sun"))
		return ret
	end
	local direction = GetDirection(p2 - p1)
	local distance = p1:Manhattan(p2)

	for i = 1, distance do
		local curr = p1 + DIR_VECTORS[direction]*i
		local damage = SpaceDamage(curr,self.Damage)
		damage.iFire = EFFECT_CREATE
		if i == distance then 	
			damage.sAnimation = "flamethrower"..distance.."_"..direction 
		end
		ret:AddDamage(damage)
		if self.Dry then
			local damage1 = SpaceDamage(curr + DIR_VECTORS[(direction+1)%4])
			local damage2 = SpaceDamage(curr + DIR_VECTORS[(direction-1)%4])
			damage1.iDry = 1
			damage2.iDry = 1
			ret:AddDamage(damage1)
			ret:AddDamage(damage2)
		end
	end
	if self.Dry then
		local damage3 = SpaceDamage(p1 + DIR_VECTORS[direction]*(distance+1))
		damage3.iDry = 1
		ret:AddDamage(damage3)
	end
	return ret
end	

Poke_Flamethrower_A = Poke_Flamethrower:new{ UpgradeDescription = "Applies Dry to units adjacent to tiles hit. Dry units take more damage from fire.", Dry = true,}
Poke_Flamethrower_B = Poke_Flamethrower:new{ UpgradeDescription = "Increases range.", PathSize = 3, Range = 3,}
Poke_Flamethrower_AB = Poke_Flamethrower:new{ Dry = true, PathSize = 3, Range = 3,}

Poke_HydroPump = LaserDefault:new{
	Class = "TechnoVek",
	Icon = "weapons/HydroPump.png",
	Name = "Hydro Pump",
	Description = "Deals damage and wets units across any number of tiles in a direction, pushing the last tile hit.",
	Rarity = 4,
	Explosion = "",
	Damage = 2,
	PowerCost = 0,
	MinDamage = 2,
	FriendlyDamage = true,
	ZoneTargeting = ZONE_DIR,
	LaserArt = "effects/waterlaser",
	Upgrades = 2,
	UpgradeList = { "Wet", "+1 Damage" },
	UpgradeCost = { 1,3 },
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Friendly = Point(2,1),
		Target = Point(2,2),
		Mountain = Point(2,0),
		CustomPawn = "Poke_Squirtle",
	}
}
Poke_HydroPump_A = Poke_HydroPump:new{ UpgradeDescription = "Also wets adjacent tiles.", Wet = true,}
Poke_HydroPump_B = Poke_HydroPump:new{ UpgradeDescription = "Deals 1 more damage.", MinDamage = 3, Damage = 3,}
Poke_HydroPump_AB = Poke_HydroPump:new{ Wet = true, MinDamage = 3, Damage = 3,}

function Poke_HydroPump:GetTargetArea(point)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		local curr = point + DIR_VECTORS[dir]
		while Board:GetTerrain(curr) ~= TERRAIN_MOUNTAIN and not Board:IsBuilding(curr) and Board:IsValid(curr) do
			ret:push_back(curr)
			curr = curr + DIR_VECTORS[dir]
		end
		
		if Board:IsValid(curr) then ret:push_back(curr) end
	end
	ret:push_back(point)
	return ret
end
function Poke_HydroPump:AddLaser(ret,point,direction,forced_end)
	local queued = queued or false
	local minDamage = self.MinDamage or 1
	local damage = self.Damage
	local start = point - DIR_VECTORS[direction]
	while Board:IsValid(point) do
		local dam = SpaceDamage(point, damage)
		if point == forced_end then dam.iPush = direction end
		dam.iWet = 1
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
function Poke_HydroPump:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	if p1 == p2 then 		--using Rain Dance instead
		ret:AddScript(string.format("Weathers.AddWeather(%q)", "Rain"))
		return ret
	end
	local direction = GetDirection(p2 - p1)
	local target = p1 + DIR_VECTORS[direction]
	self:AddLaser(ret, target, direction, p2)
	if self.Wet then
		for i = DIR_START, DIR_END do
			if i ~= direction then 
				local damage = SpaceDamage(p1 + DIR_VECTORS[i])
				damage.iWet = 1
				ret:AddDamage(damage)
			end
		end
	end
	return ret
end

Poke_BlastBurn = Skill:new{
	Name = "Blast Burn",
	Description = "Select a tile within range 2. Damage surrounding tiles based on distance.",
	Class = "TechnoVek",
	Icon = "weapons/BlastBurn.png",
	Rarity = 3,
	PowerCost = 0,
	MinDamage = 2,
	Damage = 5,
	Range = 2,
	Upgrades = 0,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Friendly = Point(2,1),
		Target = Point(2,3),
		Mountain = Point(2,0),
		CustomPawn = "Poke_Charmander",
	}
}

function Poke_BlastBurn:GetTargetArea(p1)
	local ret = PointList()
	local targets = extract_table(general_DiamondTarget(p1, self.Range))
	for i = 1, #targets do
		ret:push_back(targets[i])
	end
	return ret
end

function Poke_BlastBurn:GetSkillEffect(p1, p2)
	local ret = SkillEffect()

	local euclid = function(p1, p2) return ((p1.x - p2.x)^2 + (p1.y - p2.y)^2)^0.5 end

	local amount
	if euclid(p1, p2) == 1 then
		amount = 5
	elseif euclid(p1, p2) == 2 then
		amount = 2
	else
		amount = 3
	end

	local targets = {}
	for i = 0, 7 do
		for j = 0, 7 do
			if euclid(p1, Point(i, j)) <= euclid(p1, p2) and Point(i, j) ~= p1 then targets[#targets+1]=Point(i,j) end
		end
	end

	while #targets > 0 do
		local curr = random_removal(targets)
		local damage = SpaceDamage(curr, amount)
		damage.iFire = 1
		damage.sAnimation = "boomAnim"
		damage.fDelay = 0.05 * amount
		ret:AddBounce(curr, amount*3)
		ret:AddDamage(damage)
	end

	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_BlastBurn" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	
	return ret
end

Poke_FlareBlitz=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/FlareBlitz.png",	
	Rarity = 3,
	Name = "Flare Blitz",
	Description = "Dash to a location, dealing damage to the target and adjacent tiles. Sets tiles on fire along the way and at the point of impact.",
	Damage = 5,
	SelfDamage = 1,
	Crack = 0,
	PathSize = 8,	
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,5),
		Target = Point(2,1),
		Enemy1 = Point(2, 1),
		Enemy2 = Point(2, 0),
		Enemy3 = Point(1, 1),
		CustomPawn = "Poke_Charmander",
	}
}

function Poke_FlareBlitz:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local user = Board:GetPawn(p1)
	local target = GetProjectileEnd(p1, p2)
	local dist = p1:Manhattan(target)
	local curr = p1
	local moveTo = target
	if Board:IsBlocked(moveTo, PATH_MASSIVE) then moveTo = moveTo - DIR_VECTORS[dir] end
	ret:AddCharge(Board:GetSimplePath(p1, moveTo), NO_DELAY)
	for i = 0, dist do
		-- ret:AddSound("/support/earthmover/attack_first")
		-- ret:AddEmitter(curr, "Emitter_Dust")
		-- ret:AddScript("worldConstants:setSpeed(
		curr = p1 + DIR_VECTORS[dir] * i
		local damage = SpaceDamage(curr)
		damage.iFire = 1
		ret:AddDamage(damage)
		ret:AddDelay(0.06)
	end
	local damage = SpaceDamage(target, self.Damage)
	damage.iFire = 1
	damage.sAnimation = "bigBoomAnim"
	ret:AddDamage(damage)
	for i = DIR_START, DIR_END do
		local p = target + DIR_VECTORS[i]
		if p ~= moveTo then
			local explosionDamage = SpaceDamage(p, self.Damage)
			explosionDamage.iFire = 1
			explosionDamage.sAnimation = "exploout2_"..i
			ret:AddDamage(explosionDamage)
		end
	end
	ret:AddDamage(SpaceDamage(moveTo, 1))
	
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_FlareBlitz" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	
	return ret
end


Poke_Splash = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Splash.png",	
	Rarity = 3,
	Name = "Splash",
	Description = "Exerts itself to push its pathetic body in a direction.",
	Push = 1,--TOOLTIP HELPER
	Damage = 0,
	SelfDamage = 0,
	PathSize = 1,
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,3),
		Target = Point(2,2),
		Mountain = Point(2,1),
		CustomPawn = "Poke_Magikarp",
	}
}

function Poke_Splash:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	ret:AddDamage(SpaceDamage(p1, 0, direction))
	return ret
end


Poke_Outrage = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Outrage.png",	
	Rarity = 3,
	Name = "Outrage",
	Description = "The user rampages, dealing damage in a large area. When this weapon runs out of uses, it recovers one use and the user becomes confused.",
	Push = 1,--TOOLTIP HELPER
	Damage = 3,
	Range = 3,
	SelfDamage = 0,
	PathSize = 1,
	PowerCost = 0,
	Limited = 2,
	Upgrades = 2,
	UpgradeList = { "+1 Range", "+1 Use" },
	UpgradeCost = { 1,2 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,3),
		Target = Point(2,2),
		Mountain = Point(2,1),
		CustomPawn = "Poke_Magikarp",
	}
}
Poke_Outrage_A = Poke_Outrage:new{ UpgradeDescription = "Increases range by one tile.", Range = 4,}
Poke_Outrage_B = Poke_Outrage:new{ UpgradeDescription = "Can be used one more time before confusion sets in.", Limited = 3,}	
Poke_Outrage_AB = Poke_Outrage:new{ Limited = 3, Range = 4,}

function Poke_Outrage:GetTargetArea(p1)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for j = 1, self.Range do
			ret:push_back(p1 + DIR_VECTORS[i]*j)
		end
	end
	return ret
end

function Poke_Outrage:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	for i = 1, p1:Manhattan(p2) do
		local curr = p1 + DIR_VECTORS[dir] * i
		local damage1 = SpaceDamage(curr, self.Damage)
		damage1.sAnimation = "boomAnim"
		ret:AddBounce(curr, 3)
		ret:AddDamage(damage1)
		ret:AddDelay(0.2)
		if i == p1:Manhattan(p2) then
			local damage2 = SpaceDamage(curr + DIR_VECTORS[(dir+1)%4], self.Damage)
			local damage3 = SpaceDamage(curr + DIR_VECTORS[(dir-1)%4], self.Damage)
			damage2.sAnimation = "boomAnim"
			damage3.sAnimation = "boomAnim"
			ret:AddBounce(curr + DIR_VECTORS[(dir+1)%4], 3)
			ret:AddBounce(curr + DIR_VECTORS[(dir-1)%4], 3)
			ret:AddDamage(damage2)
			ret:AddDamage(damage3)
		end
	end
	local pawn = Board:GetPawn(p1) 
	if not pawn then return ret end
	local weapons = pawn:GetEquippedWeapons() 
	for i = 1, pawn:GetWeaponCount() do
		if weapons[i] == "Poke_Outrage" and pawn:GetWeaponLimitedRemaining(i) <= 1 then
			ret:AddScript(string.format("Board:GetPawn(%s):SetWeaponLimitedRemaining(%s, 1)", pawn:GetId(), i))
			local confusion = SpaceDamage(p1)
			confusion.iConfusion = 2
			ret:AddDamage(confusion)
		end
	end
	return ret
end



Poke_PsychicDomain = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/PsychicDomain.png",	
	Rarity = 3,
	Name = "Psychic Domain",
	Description = "Deal 12 damage evenly spread in a rectangle. Its area must be a divisor of 12.",
	Push = 1,	
	MinDamage = 1,
	Damage = 12,
	PathSize = 8,
	PowerCost = 0,
	Duration = 1,
	Upgrades = 0,
	TwoClick = true,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,2),
		Water = Point(2,0),
		Target = Point(1,1),
		Second_Origin = Point(2,2),
		Second_Target = Point(2,0),
		Second_Click = Point(2,0),
		CustomPawn = "Poke_Beldum",
	}
}

function Poke_PsychicDomain:GetTargetArea(point)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			ret:push_back(Point(i, j))
		end
	end
	return ret
end

function Poke_PsychicDomain:GetSecondTargetArea(p1,p2)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			local area = (math.abs(p2.x - i)+1) * (math.abs(p2.y - j)+1)
			if 12 % area == 0 then ret:push_back(Point(i, j)) end
		end
	end
	return ret
end

function Poke_PsychicDomain:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	ret:AddDamage(SpaceDamage(p2, self.Damage))
	return ret
end

function Poke_PsychicDomain:GetFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
    local xMin, xMax = math.min(p2.x, p3.x), math.max(p2.x, p3.x)
    local yMin, yMax = math.min(p2.y, p3.y), math.max(p2.y, p3.y)
    local area = (xMax - xMin + 1) * (yMax - yMin + 1)
    
    local points = {}
    local visited = {}
    for i = xMin, xMax do
        visited[i] = {}
    end
    
    local x, y = xMin, yMin
    local dx, dy = 1, 0
    
    for _ = 1, area do
        table.insert(points, Point(x, y))
        visited[x][y] = true
        
        local nx, ny = x + dx, y + dy
        if nx < xMin or nx > xMax or ny < yMin or ny > yMax or visited[nx][ny] then
            dx, dy = -dy, dx
            nx, ny = x + dx, y + dy
        end
        x, y = nx, ny
    end
    
    -- Add spiral pings with a delay inversely proportional to the area size
    local delay = 0.6 / area
    for _, pt in ipairs(points) do
        ret:AddScript(string.format("Board:Ping(Point(%d, %d), GL_Color(255, 0, 255))", pt.x, pt.y))
        ret:AddDelay(delay)
    end
    
    -- Deal the damage across the area
    for _, pt in ipairs(points) do
		local damage = SpaceDamage(pt, math.floor(self.Damage / area))
		damage.sAnimation = "confusionAnim"
		ret:AddDamage(damage)
		ret:AddDelay(delay)
    end
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_PsychicDomain" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end

Poke_DraconicBuster = LineArtillery:new{
	Class = "TechnoVek",
	Icon = "weapons/DraconicBuster.png",	
	Rarity = 3,
	Name = "Draconic Buster",
	Description = "Throw a powerful projectile dealing 3 damage and cracking tiles in an area.",
	Push = 1,--TOOLTIP HELPER
	Damage = 3,
	PathSize = 8,	--automatically makes a target area?
	PowerCost = 0,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Building = Point(2,2),
		Target = Point(2,1),
		Enemy = Point(2,1),
		CustomPawn = "Poke_Gible",
	}
}
function Poke_DraconicBuster:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2, self.Damage)
	damage.sAnimation = "ExploArt1"
	damage.iCrack = 1
	ret:AddArtillery(p1, damage, "effects/shotup_dragonrage.png", PROJ_DELAY)
	for i = DIR_START, DIR_END do
		local outerDamage = SpaceDamage(p2+DIR_VECTORS[i], self.Damage)
		outerDamage.iCrack = 1
		ret:AddDamage(outerDamage)
	end
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_DraconicBuster" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end


Poke_ExtremeSpeed=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/ExtremeSpeed.png",	
	Rarity = 3,
	Name = "Extreme Speed",
	Description = "Dash in 2 directions, phasing through terrain and units. Deals damage equal to distance crossed and pushes.",
	Push = 1,--TOOLTIP HELPER
	MinDamage = 1,
	Damage = 8,
	PathSize = 8,	
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy1 = Point(2,2),
		Enemy1 = Point(2,3),
		-- Second_Origin = Point(2,1),
		Second_Target = Point(2,4),
		Second_Click = Point(2,4),
		CustomPawn = "Poke_Dratini",
	}
}

function Poke_ExtremeSpeed:GetTargetArea(p1)
	local ret = PointList()
	for dir = DIR_START, DIR_END do
		for j = 1, 8 do
			if not Board:IsBlocked(p1+DIR_VECTORS[dir] * j, PATH_PROJECTILE) then ret:push_back(p1+DIR_VECTORS[dir] * j) end
		end
	end
	return ret
end

function Poke_ExtremeSpeed:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	local prevDir = GetDirection(p2-p1)
	-- ret:push_back(p2)
	for dir = DIR_START, DIR_END do
		if dir ~= prevDir and dir ~= (prevDir+2)%4 then
			for i = 1, 8 do
				local curr = p2 + DIR_VECTORS[dir] * i
				if curr == p1 or not Board:IsBlocked(curr, PATH_PROJECTILE) then ret:push_back(curr) end
			end
		end
	end
	return ret
end

function Poke_ExtremeSpeed:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	local target = p2 + DIR_VECTORS[dir]
	ret:AddCharge(move, FULL_DELAY)
	if Board:IsValid(target) then ret:AddDamage(SpaceDamage(target, p1:Manhattan(p2), dir)) end
	return ret
end

function Poke_ExtremeSpeed:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local user = Board:GetPawn(p1)
	local dir1 = GetDirection(p2-p1)
	local move1 = PointList()
	move1:push_back(p1)
	move1:push_back(p2)
	local dir2 = GetDirection(p3-p2)
	local move2 = PointList()
	move2:push_back(p2)
	move2:push_back(p3)
	local target1 = p2 + DIR_VECTORS[dir1]
	local target2 = p3 + DIR_VECTORS[dir2]
	ret:AddCharge(move1, FULL_DELAY)
	if Board:IsValid(target1) then ret:AddDamage(SpaceDamage(target1, p1:Manhattan(p2), dir1)) end
	ret:AddCharge(move1, FULL_DELAY)
	if Board:IsValid(target2) then ret:AddDamage(SpaceDamage(target2, p2:Manhattan(p3), dir2)) end
	--reverse mega evo
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_ExtremeSpeed" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	if _G[user:GetType()].KeepAdding then user:AddWeapon(_G[user:GetType()].KeepAdding[2]) end
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end

Poke_AbyssalEnd = Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/AbyssalEnd.png",	
	Rarity = 3,
	Name = "Abyssal End",
	Description = "All sleeping enemy units are permanently moved to the Nightmare Realm.",
	Damage = DAMAGE_DEATH,
	PathSize = 8,
	PowerCost = 0,
	Duration = 1,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,2),
		Enemy1 = Point(2,1),
		Enemy2 = Point(1,2),
		Water = Point(2,0),
		Target = Point(1,1),
		Second_Origin = Point(2,2),
		Second_Target = Point(2,0),
		Second_Click = Point(2,0),
		CustomPawn = "Poke_Beldum",
	}
}

function Poke_AbyssalEnd:GetTargetArea(point)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			ret:push_back(Point(i, j))
		end
	end
	return ret
end

function Poke_AbyssalEnd:GetSkillEffect(p1, p2)
    local ret = SkillEffect()
    for i = 0, 7 do
        for j = 0, 7 do
            local point = Point(i, j)
            local pawn = Board:GetPawn(point)
            if pawn and pawn:GetTeam() == TEAM_ENEMY and Status.GetStatus(pawn:GetId(), "Sleep") and not pawn:IsDead() then
                local id = pawn:GetId()
                ret:AddScript(string.format([[
                    local function pingAndRemove(count, pawnId, pt)
                        local target = Board:GetPawn(pawnId)
                        if count > 0 then
                            Board:Ping(pt, GL_Color(0, 0, 0))
                            modApi:runLater(function()
                                pingAndRemove(count - 1, pawnId, pt)
                            end)
                        else
                            target:SetSpace(Point(-491, -491))
                        end
                    end
                    pingAndRemove(10, %s, Point(%s, %s))
                ]], id, i, j))
                ret:AddDamage(SpaceDamage(point, DAMAGE_ZERO))
            end
        end
    end
	--reverse mega evo
	local user = Board:GetPawn(p1)
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_AbyssalEnd" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), "Poke_Darkrai"))
	end	
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
    return ret
end


Poke_BlindRage=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/BlindRage.png",	
	Rarity = 3,
	Name = "Blind Rage",
	Description = "Leap twice, dealing 3 damage and pushing adjacent units each time. The user becomes blind afterwards.",
	Damage = 3,
	PathSize = 8,	
	PowerCost = 0,
	TwoClick = true,
	Upgrades = 0,
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,1),
		Enemy1 = Point(2,2),
		Enemy1 = Point(2,3),
		-- Second_Origin = Point(2,1),
		Second_Target = Point(2,4),
		Second_Click = Point(2,4),
		CustomPawn = "Poke_Magikarp",
	}
}

function Poke_BlindRage:GetTargetArea(p1)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			if p1:Manhattan(Point(i, j)) > 2 and p1:Manhattan(Point(i, j)) <= 5 and not Board:IsBlocked(Point(i, j), PATH_PROJECTILE) then ret:push_back(Point(i, j)) end
		end
	end
	return ret
end

function Poke_BlindRage:GetSecondTargetArea(p1, p2)
	local ret = PointList()
	for i = 0, 7 do
		for j = 0, 7 do
			if p2:Manhattan(Point(i, j)) > 2 and p2:Manhattan(Point(i, j)) <= 5 and not Board:IsBlocked(Point(i, j), PATH_PROJECTILE) then ret:push_back(Point(i, j)) end
		end
	end
	return ret
end

function Poke_BlindRage:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	for i = DIR_START, DIR_END do
		ret:AddDamage(SpaceDamage(p2+DIR_VECTORS[i], self.Damage, i))
	end
	local blind = SpaceDamage(p2)
	blind.iBlind = 1
	ret:AddDamage(blind)
	return ret
end

function Poke_BlindRage:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local user = Board:GetPawn(p1)
	local move = PointList()
	move:push_back(p1)
	move:push_back(p2)
	ret:AddLeap(move, FULL_DELAY)
	ret:AddBounce(p2, -3)
	for i = DIR_START, DIR_END do
		ret:AddDamage(SpaceDamage(p2+DIR_VECTORS[i], self.Damage, i))
	end
	local move = PointList()
	move:push_back(p2)
	move:push_back(p3)
	ret:AddLeap(move, FULL_DELAY)
	ret:AddBounce(p2, -3)
	for i = DIR_START, DIR_END do
		ret:AddDamage(SpaceDamage(p2+DIR_VECTORS[i], self.Damage, i))
	end
	local blind = SpaceDamage(p3)
	blind.iBlind = 1
	ret:AddDamage(blind)
	--reverse mega evo
	for i = user:GetWeaponCount(), 1, -1 do
		if user:GetWeaponBaseType(i) == "Poke_BlindRage" then 
			ret:AddScript(string.format("Board:GetPawn(%s):RemoveWeapon(%s)", user:GetId(), i)) 
			break 
		end
	end
	if GAME.BranchingEvos[user:GetId()+1] ~= nil then
		ret:AddScript(string.format("Board:GetPawn(%s):SetCustomAnim(%q)", user:GetId(), _G[user:GetType()].EvoGraphics[GAME.BranchingEvos[user:GetId()+1]][2]))
	end	
	if _G[user:GetType()].KeepAdding then user:AddWeapon(_G[user:GetType()].KeepAdding[2]) end
	ret:AddScript("GetCurrentMission().MegaEvolved = -1")
	return ret
end






Poke_Glitch=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Glitch.png",	
	Rarity = 3,
	Name = "Glitch",
	Description = "Use one of two randomly generated effects. Effects change each turn.",
	-- Damage = 3,
	-- PathSize = 8,	
	PowerCost = 0,
	TwoClick = true,
	EffectCount = 2,
	Upgrades = 2,
	UpgradeList = { "+1 Effect", "+1 Effect" },
	UpgradeCost = { 1,1 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,4),
		CustomPawn = "Poke_Missingno",
	}
}

Poke_Glitch_A = Poke_Glitch:new{ UpgradeDescription = "Generates another effect to choose from.", EffectCount = 3,}
Poke_Glitch_B = Poke_Glitch:new{ UpgradeDescription = "Generates another effect to choose from.", EffectCount = 3,}	
Poke_Glitch_AB = Poke_Glitch:new{ EffectCount = 4,}

function Poke_Glitch:GetTargetArea(p1)
	local ret = PointList()
	if not Board:GetPawn(p1) then return ret end
	if Board:IsTipImage() then 
		ret:push_back(p1)
		return ret
	end
	ret:push_back(p1+DIR_VECTORS[DIR_DOWN])
	ret:push_back(p1+DIR_VECTORS[DIR_UP])
	if self.EffectCount >= 3 then ret:push_back(p1+DIR_VECTORS[DIR_LEFT]) end
	if self.EffectCount >= 4 then ret:push_back(p1+DIR_VECTORS[DIR_RIGHT]) end
	return ret
end

function Poke_Glitch:GetSecondTargetArea(p1, p2)
	if not Board:GetPawn(p1) then return PointList() end
	if Board:IsTipImage() then 
		local ret = PointList()
		ret:push_back(p1)
		return ret
	end
	local offset = (GAME and GAME.TotalTurns or 0) * 8 + 1 + GetDirection(p2-p1)
	return _G["Poke_GlitchWeapon"..Board:GetPawn(p1):GetId() * 100 + offset]:GetTargetArea(p1)
end

function Poke_Glitch:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2)
	ret:AddDamage(damage)
	return ret
end

function Poke_Glitch:GetFinalEffect(p1, p2, p3)
	if not Board:GetPawn(p1) then return SkillEffect() end
	if Board:IsTipImage() then return SkillEffect() end
	local offset = (GAME and GAME.TotalTurns or 0) * 8 + 1 + GetDirection(p2-p1)
	return _G["Poke_GlitchWeapon"..Board:GetPawn(p1):GetId() * 100 + offset]:GetSkillEffect(p1, p3)
end

Poke_GlitchTwo=Skill:new{
	Class = "TechnoVek",
	Icon = "weapons/Glitch.png",	
	Rarity = 3,
	Name = "Glitch",
	Description = "Use one of two randomly generated effects. Effects change each turn.",
	-- Damage = 3,
	-- PathSize = 8,	
	PowerCost = 0,
	TwoClick = true,
	EffectCount = 2,
	Upgrades = 2,
	UpgradeList = { "+1 Effect", "+1 Effect" },
	UpgradeCost = { 1,1 },
	ZoneTargeting = ZONE_DIR,
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,4),
		CustomPawn = "Poke_Missingno",
	}
}

Poke_GlitchTwo_A = Poke_GlitchTwo:new{ UpgradeDescription = "Generates another effect to choose from.", EffectCount = 3,}
Poke_GlitchTwo_B = Poke_GlitchTwo:new{ UpgradeDescription = "Generates another effect to choose from.", EffectCount = 3,}	
Poke_GlitchTwo_AB = Poke_GlitchTwo:new{ EffectCount = 4,}

function Poke_GlitchTwo:GetTargetArea(p1)
	local ret = PointList()
	if not Board:GetPawn(p1) then return ret end
	if Board:IsTipImage() then 
		ret:push_back(p1)
		return ret
	end
	ret:push_back(p1+DIR_VECTORS[DIR_DOWN])
	ret:push_back(p1+DIR_VECTORS[DIR_UP])
	if self.EffectCount >= 3 then ret:push_back(p1+DIR_VECTORS[DIR_LEFT]) end
	if self.EffectCount >= 4 then ret:push_back(p1+DIR_VECTORS[DIR_RIGHT]) end
	return ret
end

function Poke_GlitchTwo:GetSecondTargetArea(p1, p2)
	if not Board:GetPawn(p1) then return PointList() end
	if Board:IsTipImage() then 
		local ret = PointList()
		ret:push_back(p1)
		return ret
	end
	local offset = (GAME and GAME.TotalTurns or 0) * 8 + 5 + GetDirection(p2-p1)
	return _G["Poke_GlitchWeapon"..Board:GetPawn(p1):GetId() * 1000 + offset]:GetTargetArea(p1)
end

function Poke_GlitchTwo:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local damage = SpaceDamage(p2)
	ret:AddDamage(damage)
	return ret
end

function Poke_GlitchTwo:GetFinalEffect(p1, p2, p3)
	if not Board:GetPawn(p1) then return SkillEffect() end
	if Board:IsTipImage() then return SkillEffect() end
	local offset = (GAME and GAME.TotalTurns or 0) * 8 + 5 + GetDirection(p2-p1)
	return _G["Poke_GlitchWeapon"..Board:GetPawn(p1):GetId() * 1000 + offset]:GetSkillEffect(p1, p3)
end

local function GenerateGlitchWeapons()
	local _, profile = next(modApi:getProfileList()) 
	LOG("  Glitch seed: "..profile.stat_tracker.games)
	math.randomseed(profile.stat_tracker.games)	--should be stable over a playthrough; reloading the game will generate the same weapons
	local explosions = {}
	local sounds = {}
	local projectiles = {}
	local upshots = {}
	for id, weapon in pairs(_G) do
		if weapon and type(weapon) == "table" and weapon.Class then
			if weapon.ImpactSound and weapon.ImpactSound ~= "" and type(weapon.ImpactSound) == "string" then sounds[#sounds+1] = weapon.ImpactSound end
			if weapon.LaunchSound and weapon.LaunchSound ~= "" and type(weapon.LaunchSound) == "string" then sounds[#sounds+1] = weapon.LaunchSound end
			if weapon.Explosion and weapon.Explosion ~= "" and type(weapon.Explosion) == "string" then explosions[#explosions+1] = weapon.Explosion end
			if weapon.Projectile and weapon.Projectile ~= "" and type(weapon.Projectile) == "string" then 
				if weapon.Projectile:sub(-4) == ".png" then	--it's an upshot
					upshots[#upshots+1] = weapon.Projectile 
				else
					projectiles[#projectiles+1] = weapon.Projectile
				end
			end
		end
	end 
	local targetingTypes =  {"Melee", "Melee", "Melee", "Artillery", "Artillery", "Projectile", "Projectile", "Laser", "Distance", "Any"}
	local targetingRestrictions =  {"NextToTerrain", "OnTerrain", "Damaged", "FullHealth", "NextToMech"}
	local targetingAdditions = {"None", "None", "None", "AdjacentToTarget", "OthersSameDistance", "AdjacentToUser"}
	local areaShapes =  {"Plus", "Square", "Point", "Point", "Point", "Row", "Column", "Chevron", "V", "X", "All"}
	local effectKeys = {"Fire", "Smoke", "Acid", "Frozen", "Shield", "Crack", "Fire", "Smoke", "Acid", "Frozen", "Shield", "Crack", "Fire", "Smoke", "Acid", "Shield", "Status", "Status"}
	local pushDirs = {DIR_DOWN, DIR_LEFT, DIR_UP, DIR_RIGHT, DIR_DOWN, DIR_LEFT, DIR_UP, DIR_RIGHT, DIR_FLIP, DIR_NONE, DIR_NONE, DIR_NONE} --, DIR_NONE, DIR_NONE, DIR_NONE, DIR_NONE, DIR_NONE, DIR_NONE, DIR_NONE}
	local pushType = {"Relative from p1", "Relative from p2", "Relative from p1", "Relative from p2", "Absolute"}
	local plausibleStatus = {"Blind","Bloodthirsty","Bonded","Chill","Confusion","Dreadful","Dry","Gunk","Hemorrhage","Necrosis","Powder","Reactive","Repulsive","Regen","Rooted","Shatterburst","Shocked","Targeted","Tough","Toxin","Wet"}
	local validTerrains = {TERRAIN_MOUNTAIN, TERRAIN_BUILDING, TERRAIN_ROAD, TERRAIN_WATER}
	
	
	for i = 1, 3000 do
		local damageAmount1 = math.random(0, 1) + math.random(-1, 1) + math.random(0, 1) * math.random(0, 1) + math.random(0, 1) * math.random(0, 1) * math.random(0, 1)
		local damageAmount2 = math.random(0, 1) + math.random(-1, 1) + math.random(0, 1) * math.random(0, 1) + math.random(0, 1) * math.random(0, 1) * math.random(0, 1)
		if i % 1000 > 200 then
			damageAmount1 = damageAmount1 + math.random(0, 1) * math.random(0, 1)
			damageAmount2 = damageAmount1 + math.random(0, 1) * math.random(0, 1)
		end
		if i % 1000 > 400 then
			damageAmount1 = damageAmount1 + math.random(0, 1) * math.random(0, 1)
			damageAmount2 = damageAmount1 + math.random(0, 1) * math.random(0, 1)
		end
		if i % 1000 > 600 then
			damageAmount1 = damageAmount1 + math.random(0, 1) * math.random(0, 1)
			damageAmount2 = damageAmount1 + math.random(0, 1) * math.random(0, 1)
		end
		if i % 1000 > 800 then
			damageAmount1 = damageAmount1 + math.random(0, 1) * math.random(0, 1)
			damageAmount2 = damageAmount1 + math.random(0, 1) * math.random(0, 1)
		end
		local willShield = math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1)
		local willSmoke = math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1)
		local willFreeze = math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1)
		local willFire = math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1)
		local willAcid = math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1)
		
		local centerEffect = effectKeys[math.random(#effectKeys)]
		local outerEffect = effectKeys[math.random(#effectKeys)]
		if (willShield == 1 and centerEffect == "Shield") or (willFreeze == 1 and centerEffect == "Frozen") then damageAmount1 = 0 end
		if (willShield == 1 and outerEffect == "Shield") or (willFreeze == 1 and outerEffect == "Frozen") then damageAmount2 = 0 end
		local pushDir = pushDirs[math.random(#pushDirs)]
		if pushDir == DIR_NONE and damageAmount1 >= 0 then damageAmount1 = damageAmount1+1 end
		if pushDir == DIR_NONE and damageAmount2 >= 0 then damageAmount2 = damageAmount2+1 end
		
		local targetingType = targetingTypes[math.random(#targetingTypes)]
		local projectile = (targetingType == "Artillery" or targetingType == "Distance") and upshots[math.random(#upshots)] or projectiles[math.random(#projectiles)]
		
		_G["Poke_GlitchWeapon"..i] = Skill:new{
			Name = "", --generateRandomName(),
			Description = "", --generateRandomDescription(),
			Icon = "weapons/Glitch.png",
			Class = "TechnoVek",
			Damage = damageAmount1,
			MinDamage = math.random(0, 1) + math.random(-1, 1) + math.random(0, 1) * math.random(0, 1) + math.random(0, 1) * math.random(0, 1) * math.random(0, 1),
			OuterDamage = damageAmount2,
			SelfDamage = math.random(0, 1) * math.random(0, 1) * math.random(0, 1),
			Range = 4 + math.random(0, 1) + math.random(0, 1) + math.random(0, 1),
			MinRange = math.random(1, 2),
			TargetingType = targetingType,
			TargetingRestriction = targetingRestrictions[math.random(#targetingRestrictions)],
			Terrain = validTerrains[math.random(#validTerrains)],
			Status = plausibleStatus[math.random(#plausibleStatus)],	--we can only pick status that can apply with the simplest syntax
			--Fire: 3/32 to occur, 1/32 to remove
			Fire = willFire,
			--Smoke: 3/32 to occur, 1/32 to remove
			Smoke = willSmoke,
			Acid = willAcid,
			Frozen = willFreeze,
			Shield = willShield,
			Push = pushDir,
			PushType = pushType[math.random(#pushType)],
			Crack = math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1) * math.random(0, 1),
			CenterEffect = centerEffect,
			OuterEffect = outerEffect,
			AoEShape = areaShapes[math.random(#areaShapes)],
			LaunchSound = sounds[math.random(#sounds)],
			ImpactSound = sounds[math.random(#sounds)],
			Explosion = explosions[math.random(#explosions)],
			Projectile = projectile,	--needs to check whether we are artillery or not
		}
		_G["Poke_GlitchWeapon"..i].GetTargetArea = function(self, point)
			local ret = PointList()
			if self.TargetingType == "Melee" then
				for dir = DIR_START, DIR_END do
					ret:push_back(point+DIR_VECTORS[dir])
				end
			elseif self.TargetingType == "Artillery" then
				for dir = DIR_START, DIR_END do
					for j = self.MinRange, self.Range do
						ret:push_back(point+DIR_VECTORS[dir]*j)
					end
				end
			elseif self.TargetingType == "Projectile" or self.TargetingType == "Laser" then
				for dir = DIR_START, DIR_END do
					for j = 1, self.Range do
						ret:push_back(point+DIR_VECTORS[dir]*j)
						if Board:IsBlocked(point+DIR_VECTORS[dir]*j, PATH_PROJECTILE) then break end
					end
				end
			elseif self.TargetingType == "Distance" then
				for x = 0, 7 do
					for y = 0, 7 do
						if Point(x, y):Manhattan(point) >= self.MinRange and Point(x, y):Manhattan(point) <= self.Range then
							ret:push_back(Point(x, y))
						end
					end
				end
			elseif self.TargetingType == "Any" then
				for x = 0, 7 do
					for y = 0, 7 do
						if Point(x, y) ~= point then ret:push_back(Point(x, y)) end
					end
				end
			end
			return ret
		end

		_G["Poke_GlitchWeapon"..i].GetSkillEffect = function(self, p1, p2)
			local ret = SkillEffect()
			local dir = p1 ~= p2 and GetDirection(p2-p1) or DIR_NONE	--won't work quite right for tiles at diagonals; this is glitchy so it's fine
			--Self-damage.
			if self.SelfDamage ~= 0 then ret:AddDamage(SpaceDamage(p1, self.SelfDamage)) end
			--Base damage on the target tile
			
			local target = p2
			if (self.TargetingType == "Projectile" or self.TargetingType == "Laser") and (p1.x == p2.x or p1.y == p2.y) then
				target = GetProjectileEnd(p1, p1+DIR_VECTORS[dir])
			end
			local damage = SpaceDamage(target, self.Damage)
			damage.sSound = self.ImpactSound
			damage.sAnimation = self.Explosion
			if self.CenterEffect == "Status" then
				damage["i"..self.Status] = 1
			else
				damage["i"..self.CenterEffect] = self[self.CenterEffect]
			end
			if self.Push ~= DIR_NONE then
				if self.PushType == "Absolute" or self.Push == DIR_FLIP then
					damage.iPush = self.Push
				else
					damage.iPush = (dir + self.Push)%4
				end
			end
			if self.TargetingType == "Melee" then
				ret:AddMelee(p1, damage)
			elseif self.TargetingType == "Artillery" then
				ret:AddArtillery(p1, damage, self.Projectile, PROJ_DELAY)
			elseif self.TargetingType == "Projectile" and (p1.x == p2.x or p1.y == p2.y) then
				ret:AddProjectile(p1, damage, self.Projectile, PROJ_DELAY)
			elseif self.TargetingType == "Laser" then
				for i = 1, p1:Manhattan(target) do
					damage.loc = p1 + DIR_VECTORS[dir] * i
					ret:AddDamage(damage)
					ret:AddDelay(0.15)
				end
			else
				ret:AddDamage(damage)
			end
			if self.AoEShape == "Point" or self.TargetingType == "Laser" then return ret end
			
			local outerTiles = {}
			--Extra damages on the other tiles
			for dir2 = DIR_START, DIR_END do
				if self.AoEShape == "Plus" or self.AoEShape == "Square" then
					if Board:IsValid(p2 + DIR_VECTORS[dir2]) and p2 + DIR_VECTORS[dir2] ~= p1 then outerTiles[#outerTiles+1] = p2 + DIR_VECTORS[dir2] end
				end
				if self.AoEShape == "X" or self.AoEShape == "Square" then
					if Board:IsValid(p2 + DIR_VECTORS[dir2] + DIR_VECTORS[(dir2+1)%4]) then outerTiles[#outerTiles+1] = p2 + DIR_VECTORS[dir2] + DIR_VECTORS[(dir2+1)%4] end
				end
			end
			if self.AoEShape == "Chevron" then 
				outerTiles[#outerTiles+1] = target + DIR_VECTORS[(dir+1)%4] + DIR_VECTORS[(dir+2)%4]
				outerTiles[#outerTiles+1] = target + DIR_VECTORS[(dir+2)%4] + DIR_VECTORS[(dir+3)%4]
			end
			if self.AoEShape == "V" then 
				outerTiles[#outerTiles+1] = target + DIR_VECTORS[(dir+1)%4] + DIR_VECTORS[dir]
				outerTiles[#outerTiles+1] = target + DIR_VECTORS[(dir+3)%4] + DIR_VECTORS[dir]
			end
			if self.AoEShape == "Row" then 
				outerTiles[#outerTiles+1] = target + DIR_VECTORS[(dir+1)%4]
				outerTiles[#outerTiles+1] = target + DIR_VECTORS[(dir+3)%4]
			end
			if self.AoEShape == "Column" then 
				outerTiles[#outerTiles+1] = target + DIR_VECTORS[(dir+2)%4]
				outerTiles[#outerTiles+1] = target + DIR_VECTORS[dir]
			end
			if self.AoEShape == "All" then
				for x = 0, 7 do
					for y = 0, 7 do
						local flag = true
						if Point(x, y) == target then flag = false end
						if self.TargetingRestriction == "NextToTerrain" then
							local adjacentToTerrain = false
							for dir2 = DIR_START, DIR_END do
								if Board:GetTerrain(Point(x, y) + DIR_VECTORS[dir2]) == self.Terrain then
									adjacentToTerrain = true
								end
							end
							if not adjacentToTerrain then flag = false end
						elseif self.TargetingRestriction == "OnTerrain" then
							if Board:GetTerrain(Point(x, y)) ~= self.Terrain then
								flag = false
							end
						elseif self.TargetingRestriction == "Damaged" then
							if not (Board:GetPawn(Point(x, y)) and Board:GetPawn(Point(x, y)):IsDamaged())  then
								flag = false
							end
						elseif self.TargetingRestriction == "FullHealth" then
							if not (Board:GetPawn(Point(x, y)) and not Board:GetPawn(Point(x, y)):IsDamaged())  then
								flag = false
							end
						elseif self.TargetingRestriction == "NextToMech" then
							local adjacentToMech = false
							for dir2 = DIR_START, DIR_END do
								if Board:GetPawn(Point(x, y) + DIR_VECTORS[dir2]) and Board:GetPawn(Point(x, y) + DIR_VECTORS[dir2]):IsMech() then
									adjacentToMech = true
								end
							end
							if not adjacentToMech then flag = false end
						end
						if flag then
							outerTiles[#outerTiles+1] = Point(x, y) 
						end
					end
				end
			elseif self.TargetingAdditions ~= "None" then
				if self.TargetingAdditions == "AdjacentToUser" then
					for dir2 = DIR_START, DIR_END do
						if p1 + DIR_VECTORS[dir2] ~= p2 then outerTiles[#outerTiles+1] = p1 + DIR_VECTORS[dir2] end
					end
				end
				if self.TargetingAdditions == "AdjacentToTarget" then
					for dir2 = DIR_START, DIR_END do
						if p1 + DIR_VECTORS[dir2] ~= target then outerTiles[#outerTiles+1] = target + DIR_VECTORS[dir2] end
					end
				end
				if self.TargetingAdditions == "OthersSameDistance" then
					for x = 0, 7 do
						for y = 0, 7 do
							if Point(x, y):Manhattan(p1) == p2:Manhattan(p1) and p2 ~= Point(x, y) then outerTiles[#outerTiles+1] = Point(x, y) end
						end
					end
				end
			end
			for index = 1, #outerTiles do
				local outerDamage = SpaceDamage(outerTiles[index], self.OuterDamage)
				outerDamage.sSound = self.ImpactSound
				outerDamage.sAnimation = self.Explosion
				if self.OuterEffect == "Status" then
					outerDamage["i"..self.Status] = 1
				else
					outerDamage["i"..self.OuterEffect] = self[self.OuterEffect]
				end
				if self.Push ~= DIR_NONE then
					if self.PushType == "Absolute" or self.Push == DIR_FLIP then
						outerDamage.iPush = self.Push
					elseif self.PushType == "Relative from p1" then
						outerDamage.iPush = (dir + self.Push)%4
					else --if self.PushType == "Relative from p2" then
						outerDamage.iPush = (GetDirection(outerTiles[index] - target) + self.Push)%4
					end
				end
				ret:AddDamage(outerDamage)
			end
			return ret
		end
	end
end


local function EVENT_onModsLoaded()
	modApi:addPostLoadGameHook(GenerateGlitchWeapons)
	modApi:addPreEnvironmentHook(function()
		GAME.TotalTurns = GAME.TotalTurns and GAME.TotalTurns + 1 or 1
	end)
	sdlext.addHangarExitedHook(GenerateGlitchWeapons)
end

modApi.events.onModsLoaded:subscribe(EVENT_onModsLoaded)