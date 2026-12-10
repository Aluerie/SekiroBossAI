RegisterTableGoal(GOAL_KugutsuAct_20000_Battle, "GOAL_KugutsuAct_20000_Battle")
REGISTER_DBG_GOAL_PARAM(GOAL_KugutsuAct_20000_Battle, 0, "???s??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_KugutsuAct_20000_Battle, 1, "???s?s??", 0)
REGISTER_GOAL_NO_UPDATE(GOAL_KugutsuAct_20000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    local f2_local0 = goal:GetParam(0)
    local f2_local1 = goal:GetParam(1)
    local distanceLocal = ai:GetDist(TARGET_LOCALPLAYER)
    if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 3, 201040, TARGET_SELF, 9999, 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 3, 1040, TARGET_SELF, 9999, 0, 0, 0, 0)
    end
    if distanceLocal >= 6 then
        if ai:CheckDoesExistPath(TARGET_LOCALPLAYER, AI_DIR_TYPE_F, 0, 0) == true then
            if f2_local1 == 1 then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_LOCALPLAYER, 5, TARGET_SELF, true, -1)
            else
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_LOCALPLAYER, 5, TARGET_SELF, false, -1)
            end
        elseif ai:IsInsideTarget(TARGET_LOCALPLAYER, AI_DIR_TYPE_F, 90) then
            goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF, 0, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Turn, 1, TARGET_LOCALPLAYER, 0, 0, 0)
        end
    elseif distanceLocal >= 3 then
        if ai:CheckDoesExistPath(TARGET_LOCALPLAYER, AI_DIR_TYPE_F, 0, 0) == true then
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_LOCALPLAYER, 2, TARGET_SELF, true, -1)
        elseif ai:IsInsideTarget(TARGET_LOCALPLAYER, AI_DIR_TYPE_F, 90) then
            goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF, 0, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Turn, 1, TARGET_LOCALPLAYER, 0, 0, 0)
        end
    elseif distanceLocal >= 1 then
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
    elseif SpaceCheck(ai, goal, 180, 1) == true then
        if f2_local0 == 1 then
            if ai:IsInsideTarget(TARGET_LOCALPLAYER, AI_DIR_TYPE_F, 90) then
                goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF, 0, 0, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_Turn, 1, TARGET_LOCALPLAYER, 0, 0, 0)
            end
        else
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 0.5, TARGET_LOCALPLAYER, 999, TARGET_LOCALPLAYER, true, -1)
        end
    elseif ai:IsInsideTarget(TARGET_LOCALPLAYER, AI_DIR_TYPE_F, 90) then
        goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_Turn, 1, TARGET_LOCALPLAYER, 0, 0, 0)
    end
end

Goal.Interrupt = function (self, ai, goal)
    return false
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

