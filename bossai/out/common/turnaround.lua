REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_TurnAround, 0, "??????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_TurnAround, 1, "????????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_TurnAround, 2, "?p?x?y?x?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_TurnAround, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_TurnAround, 4, "??????????H", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_TurnAround, 5, "?K?[?hEzState???", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_TurnAround, 0.1, 0.2)

function TurnAround_Activate(ai, goal)
    local turnTarget = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    local f1_local2 = goal:GetParam(3)
    local guardStateId = goal:GetParam(5)
    if guardStateId > 0 then
        goal:AddSubGoal(GOAL_COMMON_Guard, goal:GetLife(), guardStateId, turnTarget, 0, 0)
    end
    ai:TurnTo(turnTarget)
    local f1_local4 = ai:GetTurnAroundOptimizedDirection(turnTarget, f1_local1)
    ai:SetMoveLROnly(true)
    ai:MoveTo(TARGET_SELF, f1_local4, 10, f1_local2, 0)
    if f1_local4 == AI_DIR_TYPE_L then
        goal:AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_L, turnTarget, 0)
    elseif f1_local4 == AI_DIR_TYPE_R then
        goal:AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_R, turnTarget, 0)
    end
end

function TurnAround_Update(ai, goal, dT)
    local f2_local0 = goal:GetParam(1)
    local f2_local1 = goal:GetParam(2)
    local f2_local2 = goal:GetParam(4)
    local f2_local3 = 999
    if ai:IsInsideTargetEx(targetType, TARGET_SELF, f2_local0, f2_local1, f2_local3) then
        return GOAL_RESULT_Success
    end
    if f2_local2 ~= 0 and goal:GetLife() <= 0 then
        return GOAL_RESULT_Success
    end
    if ai:CannotMove() then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function TurnAround_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_TurnAround, true)

function TurnAround_Interupt(ai, goal)
    return false
end

