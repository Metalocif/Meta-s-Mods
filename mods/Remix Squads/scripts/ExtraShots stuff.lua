--This goes at the end of the weapon's skill effect. Replace ExtraUses with the number of times the weapon can fire again each turn.
--Make sure to provide a weapon ID.
	ret:AddScript(string.format([[
	local mission = GetCurrentMission()
	local userID = Board:GetPawn(%s):GetId()
	mission.BonusShot = mission.BonusShot or {}
	if mission.BonusShot[userID] then
		LOG(mission.BonusShot[userID].Turn, Game:GetTurnCount(), mission.BonusShot[userID].ExtraUses)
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
			mission.BonusShot[userID] = {ExtraUses = 2, ID = %q, Turn = Game:GetTurnCount()}
		end
		Board:GetPawn(userID):SetActive(true)
		Board:GetPawn(userID):SetBonusMove(Board:GetPawn(userID):GetMoveSpeed())
	end]], p1:GetString(), "REPLACE THIS WITH THE WEAPON'S ID, AS IN THE STRING"))
	
	--when selecting the pawn with bonus shots
	modApi.modLoaderDictionary["Pawn_Box_Shot"] = "Bonus Shot\nOnly"
	--when selecting anyone else
	modApi.modLoaderDictionary["Pawn_Box_Shot"] = "Bonus Move\nOnly"


--This goes wherever, it overrides movement to replace bonus move with a bonus shot.
local oldMove = Move.GetTargetArea
function Move:GetTargetArea(p, ...)
	local mover = Board:GetPawn(p)
	
	local mission = GetCurrentMission()
	if mission then
		mission.BonusShot = mission.BonusShot or {}
		if mission.BonusShot[mover:GetId()] then
			return _G[mission.BonusShot[mover:GetId()].ID]:GetTargetArea(p)
		end
	end
	return oldMove(self, p, ...)
end

local oldMove = Move.GetSkillEffect
function Move:GetSkillEffect(p1, p2, ...)
	local ret = SkillEffect()
	local mover = Board:GetPawn(p1)
	
	local mission = GetCurrentMission()
	if mission then
		mission.BonusShot = mission.BonusShot or {}
		if mission.BonusShot[mover:GetId()] then
			return _G[mission.BonusShot[mover:GetId()].ID]:GetSkillEffect(p1, p2)
		end
	end
	return oldMove(self, p1, p2, ...)
end