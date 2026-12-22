
local oldMove = Move.GetTargetArea
function Move:GetTargetArea(p, ...)
	local mover = Board:GetPawn(p)
	if mover then
		local weapons = mover:GetPoweredWeapons()
		local canWarpFromWeapon = false
		for i = 1, #weapons do
			if _G[weapons[i]].TeleportToFriendly then canWarpFromWeapon = true end
		end
		if canWarpFromWeapon then
			local ret = oldMove(self, p, ...)
			for i = 0, 2 do
				if Board:GetPawn(i) and i ~= mover:GetId() then
					for dir = DIR_START, DIR_END do
						local curr = Board:GetPawn(i):GetSpace() + DIR_VECTORS[dir]
						if not Board:IsBlocked(curr, mover:GetPathProf()) then
							ret:push_back(curr)
						end
					end
				end
			end
			return ret
		end
	end
	return oldMove(self, p, ...)
end

local oldMove = Move.GetSkillEffect
function Move:GetSkillEffect(p1, p2, ...)
	local ret = SkillEffect()
	local mover = Board:GetPawn(p1)
	if mover then
		local weapons = mover:GetPoweredWeapons()
		local canWarpFromWeapon = false
		for i = 1, #weapons do
			if _G[weapons[i]].TeleportToFriendly then canWarpFromWeapon = true end
		end
		local isMovingToFriendly = false
		for dir = DIR_START, DIR_END do
			local curr = p2 + DIR_VECTORS[dir]
			if Board:GetPawn(curr) and Board:GetPawn(curr):IsMech() and Board:GetPawn(curr):GetId() ~= mover:GetId() then isMovingToFriendly = true end
		end
		if canWarpFromWeapon and isMovingToFriendly and Board:GetDistance(p1, p2, mover:GetPathProf()) > mover:GetMoveSpeed() then
			local moverWasTeleporter = mover:IsTeleporter()
			mover:SetTeleporter(true)
			ret = oldMove(self, p1, p2, ...)
			mover:SetTeleporter(moverWasTeleporter)
			return ret
		end
	end
	return oldMove(self, p1, p2, ...)
end


Move.TwoClick = true

function Move:IsTwoClickException(p1, p2)
	if not Pawn then return true end
	--Check pawn's weapons can two click move
	local weapons = Pawn:GetPoweredWeapons()
	for i = 1, #weapons do
		if _G[weapons[i]].GetCanTwoClickMove ~= nil then return not _G[weapons[i]].GetCanTwoClickMove(p1, p2) end
		if _G[weapons[i]].CanTwoClickMove ~= nil then return not _G[weapons[i]].CanTwoClickMove end
	end
	return true
end

function Move:GetSecondTargetArea(p1, p2)
	if not Pawn then return PointList() end
	local weapons = Pawn:GetPoweredWeapons()
	for i = 1, #weapons do
		if _G[weapons[i]].GetCanTwoClickMove then return _G[weapons[i]].GetTwoClickMoveSecondTargetArea(p1, p2) end
		if _G[weapons[i]].CanTwoClickMove then return _G[weapons[i]].GetTwoClickMoveSecondTargetArea(p1, p2) end
	end
	return PointList()
end

function Move:GetFinalEffect(p1, p2, p3)
	if not Pawn then return SkillEffect() end
	local weapons = Pawn:GetPoweredWeapons()
	for i = 1, #weapons do
		if _G[weapons[i]].GetCanTwoClickMove then return _G[weapons[i]].GetTwoClickMoveFinalEffect(p1, p2, p3) end
		if _G[weapons[i]].CanTwoClickMove then return _G[weapons[i]].GetTwoClickMoveFinalEffect(p1, p2, p3) end
	end
	return SkillEffect()
end