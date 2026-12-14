local mod = {
	id = "Meta_RemixSquads",
	name = "B-Side Squads",
	version = "1.0.0",
	requirements = {},
	dependencies = { 
		modApiExt = "1.21",
		memedit = "1.1.4",
		easyEdit = "2.0.6",
	},
	modApiVersion = "2.9.7",
	icon = "img/mod_icon.png",
	description = "Completely changes all vanilla squads.",
}

function mod:init()
	self.libs = {}
	self.libs["rotate/rotate"] = require(self.scriptPath.."libs/rotate/rotate")
	
	modApi:appendAssets("img/portraits/player/", "img/portraits/player/")
	modApi:appendAssets("img/units/player/", "img/units/player/")
	modApi:appendAssets("img/effects/", "img/effects/")
	modApi:appendAssets("img/weapons/", "img/weapons/")
	require(self.scriptPath .."riftwalkers")
	require(self.scriptPath .."blitzkrieg")
	require(self.scriptPath .."rustinghulks")
	require(self.scriptPath .."steeljudoka")
	require(self.scriptPath .."zenithguard")
	require(self.scriptPath .."hazardousmechs")
	require(self.scriptPath .."flamebehemoths")
	require(self.scriptPath .."frozentitans")
	require(self.scriptPath .."secretsquad")
	
	require(self.scriptPath .."bombermechs")
	require(self.scriptPath .."cataclysm")
	require(self.scriptPath .."heatsinkers")
	require(self.scriptPath .."misteaters")
	require(self.scriptPath .."arachnophiles")
	
	require(self.scriptPath .."twoclickmovement")
end

function doEvolutionGraphics()
	if GetCurrentMission() ~= nil then DoSaveGame() end
	for id = 0, 2 do
		local pawn = Game:GetPawn(id)
		if pawn and _G[pawn:GetType()].EvolutionGraphics ~= nil and GameData ~= nil and GameData.current["pilot"..id] ~= nil and GameData.current["pilot"..id].level > 0 then 
			pawn:SetCustomAnim(_G[pawn:GetType()].EvolutionGraphics[GameData.current["pilot"..id].level])
		end
	end
end

function mod:load(options, version)
	modApi:addMissionStartHook(function(mission)	--need to reassign graphics at mission start since the game forgets otherwise
		doEvolutionGraphics()
    end)
	modApi:addPostLoadGameHook(function()
		--We are not immediately in a mission after resetting turn, so I add a temporary hook that'll only trigger once we are
		modApi:conditionalHook(function()
			return true and Game ~= nil and GAME ~= nil and GetCurrentMission() ~= nil and GetCurrentMission() ~= Mission_Test 
		end, 
		doEvolutionGraphics)
    end)
	modApi:addMissionNextPhaseCreatedHook(function()
		--We are not immediately in a mission after falling into the Volcanic Cave, so I add a temporary hook that'll only trigger once we are
		modApi:conditionalHook(function()
			return true and Game ~= nil and GAME ~= nil and GetCurrentMission() ~= nil and GetCurrentMission() ~= Mission_Test 
		end, 
		doEvolutionGraphics)
    end)
end

return mod