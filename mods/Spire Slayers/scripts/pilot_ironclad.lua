local this = {}

local mod = mod_loader.mods[modApi.currentMod]
local path = mod.scriptPath
-- local pilotSkill_tooltip = mod.libs.pilotSkill_tooltip
-- local repairApi = mod.libs.repairApi
local path2 = mod_loader.mods[modApi.currentMod].resourcePath
local personalities = require(path2 .."scripts/libs/personality")
local dialog = require(path2 .."scripts/dialog_ironclad")

local pilot = {
	Id = "Pilot_StSIronclad",
	Personality = "StSIronclad",
	Name = "Ironclad",
	Sex = SEX_MALE,
	Skill = "StSIroncladSkill",
	Voice = "/voice/archimedes",
	-- IgnoreFire = true,	we do this through a hook
	Blacklist = {"Thick"},
}

function this:init(mod)
	CreatePilot(pilot)
	modApi:setText("Pilot_StSIroncladSkill_Title", "Demonic Power")
	modApi:setText("Pilot_StSIroncladSkill_Text", "Heals 1 HP per turn. When damaged, sets adjacent tiles on fire.")
end

-- add personality.
local personality = personalities:new{ Label = "StSIronclad" }
personality:AddDialog(dialog)
Personality["StSIronclad"] = personality


return this
