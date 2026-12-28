local this = {}

local mod = mod_loader.mods[modApi.currentMod]
local path = mod.scriptPath
local repairApi = mod.libs.repairApi

local pilot = {
	Id = "Pilot_MonHun",
	Personality = "MonHun",
	Name = "Hunter",
	Sex = SEX_MALE,
	Skill = "MonHunSkill",
	Voice = "/voice/archimedes",
}

function this:init(mod)
	CreatePilot(pilot)
	modApi:setText("Pilot_MonHunSkill_Title", "Carve")
	modApi:setText("Pilot_MonHunSkill_Text", "Bosses leave corpses. Ending a mission next to one grants a Hunter Weapon. Hunter Weapons are stronger.")
	
	local options = mod_loader.currentModContent["Meta_CoolPilots"].options
	local tool = options and options.Meta_MonHunTool and options.Meta_MonHunTool.value
	
	repairApi:SetRepairSkill{
		Weapon = "Pilot_MonHunSkill_LinkA",
		Icon = "img/weapons/repair_MonHunToxicSmokeBomb.png",
		IsActive = function(pawn)
			if not GAME then return false end
			return pawn:IsAbility("MonHunSkill") and tool == "ToxicSmokeBomb" and (GetCurrentMission() and not GetCurrentMission().MonHunUsedTool)
		end
	}
	repairApi:SetRepairSkill{
		Weapon = "Pilot_MonHunSkill_LinkB",
		Icon = "img/weapons/repair_MonHunCleanser.png",
		IsActive = function(pawn)
			if not GAME then return false end
			return pawn:IsAbility("MonHunSkill") and tool == "Cleanser" and (GetCurrentMission() and not GetCurrentMission().MonHunUsedTool)
		end
	}
	repairApi:SetRepairSkill{
		Weapon = "Pilot_MonHunSkill_LinkC",
		Icon = "img/weapons/repair_MonHunDustOfLife.png",
		IsActive = function(pawn)
			if not GAME then return false end
			return pawn:IsAbility("MonHunSkill") and tool == "DustOfLife" and (GetCurrentMission() and not GetCurrentMission().MonHunUsedTool)
		end
	}
	repairApi:SetRepairSkill{
		Weapon = "Pilot_MonHunSkill_LinkD",
		Icon = "img/weapons/repair_MonHunShockTrap.png",
		IsActive = function(pawn)
			if not GAME then return false end
			return pawn:IsAbility("MonHunSkill") and tool == "ShockTrap" and (GetCurrentMission() and not GetCurrentMission().MonHunUsedTool)
		end
	}
	
	merge_table(TILE_TOOLTIPS, { MonHun_ShockTrapItem_Text = {"Shock Trap", "Shocks and stuns units that move into this tile."}, })	

	local shockDamage = SpaceDamage(0)
	shockDamage.iShock = 1
	MonHun_ShockTrapItem = { Image = "effects/shocktrap.png", Damage = shockDamage, Tooltip = "MonHun_ShockTrapItem_Text", Icon = "effects/shocktrap.png", UsedImage = ""}
	Location["effects/shocktrap.png"] = Point(-15,-5)

	Pilot_MonHunSkill_LinkA = Skill:new {
		Name = "Toxic Smoke Bomb",
		Description = "Once per battle, smokes an adjacent tile and applies Toxin.",
		Icon = "img/weapons/repair_MonHunToxicSmokeBomb.png",
		TipImage = {
			Unit = Point(2,3),
			Enemy = Point(2,2),
			Target = Point(2,2),
		},
	}
	Pilot_MonHunSkill_LinkB = Skill:new {
		Name = "Cleanser",
		Description = "Once per battle, as a free action, remove frost and webbing from the target.",
		Icon = "img/weapons/repair_MonHunCleanser.png",
		TipImage = {
			Unit = Point(2,3),
			Pawn = Point(2,2),
			Freeze = Point(2,2),
			Target = Point(2,2),
		},
	}
	Pilot_MonHunSkill_LinkC = Skill:new {
		Name = "Dust of Life",
		Description = "Once per battle, heal all units in an area for 2 damage.",
		Icon = "img/weapons/repair_MonHunDustOfLife.png",
		TipImage = {
			Unit = Point(2,3),
			Pawn1 = Point(2,2),
			Pawn = Point(3,3),
			Target = Point(2,2),
		},
	}
	Pilot_MonHunSkill_LinkD = Skill:new {
		Name = "Shock Trap",
		Description = "Once per battle, lay a Shock Trap on an adjacent empty tile. When a unit sets it off, they are shocked and stunned.",
		Icon = "img/weapons/repair_MonHunShockTrap.png",
		TipImage = {
			Unit = Point(2,3),
			Target = Point(2,2),
		},
	}

	function Pilot_MonHunSkill_LinkA:GetTargetArea(point)
		local ret = PointList()
		for i = DIR_START, DIR_END do
			local curr = point + DIR_VECTORS[i]
			ret:push_back(curr)
		end
		ret:push_back(point)
		return ret
	end
	
	function Pilot_MonHunSkill_LinkB:GetTargetArea(point)
		local ret = PointList()
		for i = DIR_START, DIR_END do
			local curr = point + DIR_VECTORS[i]
			local pawn = Board:GetPawn(curr)
			if pawn and (pawn:IsFrozen() or Status.GetStatus(pawn:GetId(), "Chill") or pawn:IsGrappled()) then ret:push_back(curr) end
		end
		local user = Board:GetPawn(point)
		if user and (user:IsFrozen() or Status.GetStatus(user:GetId(), "Chill") or user:IsGrappled()) then ret:push_back(point) end
		return ret
	end
	
	function Pilot_MonHunSkill_LinkC:GetTargetArea(point)
		local ret = PointList()
		for i = DIR_START, DIR_END do
			for j = 1, 3 do
				local curr = point + DIR_VECTORS[i] * j
				ret:push_back(curr)
			end
		end
		ret:push_back(point)
		return ret
	end
	
	function Pilot_MonHunSkill_LinkD:GetTargetArea(point)
		local ret = PointList()
		for i = DIR_START, DIR_END do
			local curr = point + DIR_VECTORS[i]
			if not Board:IsBlocked(curr, PATH_GROUND) and Board:GetItem(curr) == "" then ret:push_back(curr) end
		end
		ret:push_back(point)
		return ret
	end


	function Pilot_MonHunSkill_LinkA:GetSkillEffect(p1,p2)
		local ret = SkillEffect()
		local user = Board:GetPawn(p1)
		if p1==p2 then
			local damage = SpaceDamage(p2, -1)
			damage.iFire = -1
			damage.iAcid = -1
			ret:AddDamage(damage)
		else
			local damage = SpaceDamage(p2)
			damage.iSmoke = 1
			damage.iToxin = 1
			ret:AddDamage(damage)
			if not Board:IsTipImage() then ret:AddScript("GetCurrentMission().MonHunUsedTool = true") end
		end
		return ret
	end
	
	function Pilot_MonHunSkill_LinkB:GetSkillEffect(p1,p2)
		local ret = SkillEffect()
		local user = Board:GetPawn(p1)
		if not user then return ret end
		local damage = SpaceDamage(p2)
		damage.iFrozen = EFFECT_REMOVE
		if Board:GetPawn(p2) and Status.GetStatus(Board:GetPawn(p2):Getid(), "Chill") then damage.iChill = STATUS_REMOVE end
		if Board:GetPawn(p2) and Board:GetPawn(p2):IsGrappled() then
			for i = DIR_START, DIR_END do
				local curr = p2 + DIR_VECTORS[i]
				local pawn = Board:GetPawn(curr)
				if pawn then
					local spaceDamage = SpaceDamage(curr, 0,  DIR_FLIP)
					spaceDamage.bHide = true
					ret:AddDamage(spaceDamage)
					ret:AddDamage(spaceDamage)
				end
			end
		end
		ret:AddDamage(damage)
		if not Board:IsTipImage() then 
			ret:AddScript("GetCurrentMission().MonHunUsedTool = true")
			ret:AddScript("modApi:runLater(function() Board:GetPawn("..user:GetId().."):SetActive(true) end)")
		end
		return ret
	end

	function Pilot_MonHunSkill_LinkC:GetSkillEffect(p1,p2)
		local ret = SkillEffect()
		local user = Board:GetPawn(p1)
		local damage = SpaceDamage(p2, -2)
		damage.iFire = EFFECT_REMOVE
		damage.iAcid = EFFECT_REMOVE
		damage.iFrozen = EFFECT_REMOVE
		ret:AddDamage(damage)
		for i = DIR_START, DIR_END do
			local outerDamage = SpaceDamage(p2+DIR_VECTORS[i], -2)
			outerDamage.iFire = EFFECT_REMOVE
			outerDamage.iAcid = EFFECT_REMOVE
			outerDamage.iFrozen = EFFECT_REMOVE
			ret:AddDamage(outerDamage)
		end
		if not Board:IsTipImage() then ret:AddScript("GetCurrentMission().MonHunUsedTool = true") end
		return ret
	end

	function Pilot_MonHunSkill_LinkD:GetSkillEffect(p1,p2)
		local ret = SkillEffect()
		if p1==p2 then
			local damage = SpaceDamage(p2, -1)
			damage.iFire = -1
			damage.iAcid = -1
			ret:AddDamage(damage)
		else
			local damage = SpaceDamage(p2)
			damage.sItem = "MonHun_ShockTrapItem"
			damage.sImageMark = "MonHun_ShockTrapItem"
			ret:AddDamage(damage)
			if not Board:IsTipImage() then ret:AddScript("GetCurrentMission().MonHunUsedTool = true") end
		end
		return ret
	end
end

BoardEvents.onItemRemoved:subscribe(function(loc, removed_item)
	local ret = SkillEffect()
	local pawn = Board:GetPawn(loc)
    if pawn and removed_item == "MonHun_ShockTrapItem" then
		local damage = SpaceDamage(loc)
		damage.iShock = 1
		damage.sAnimation = "Lightning_Hit"
		Board:DamageSpace(damage)
		pawn:ClearQueued()
		pawn:SetActive(false)
	end
end)


return this
