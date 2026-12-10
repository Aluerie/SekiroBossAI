REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SpecialTurn, 0, "EzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SpecialTurn, 1, "?U?????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SpecialTurn, 2, "????p?x", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_SpecialTurn, 0, 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_SpecialTurn, true)

function SpecialTurn_Activate(ai, goal)
    local animationId = goal:GetParam(0)
    local target = goal:GetParam(1)
    local f1_local2 = goal:GetParam(2)
    if ai:IsLookToTarget(target, f1_local2) then
        goal:SetNumber(0, 1)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, goal:GetLife(), animationId, target, DIST_None, 0, -1)
    end
end

function SpecialTurn_Update(ai, goal)
    if goal:GetNumber(0) == 1 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function SpecialTurn_Terminate(ai, goal)
end

function SpecialTurn_Interupt(ai, goal)
    return false
end

