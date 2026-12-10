REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Fall, 0.1, 0.2)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Fall, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Fall, 0, "?^?[?Q?b?g?yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Fall, 1, "?????J?nEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Fall, 2, "??????~EzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Fall, 3, "??????~?}?[?W??[m]", 0)

function Fall_Activate(ai, goal)
    local distTarget = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    local distanceY = ai:GetDistYSigned(distTarget)
    if distanceY <= 0 then
        ai:SetAttackRequest(f1_local1)
    end
end

function Fall_Update(ai, goal)
    local distTarget = goal:GetParam(0)
    local f2_local1 = goal:GetParam(1)
    local f2_local2 = goal:GetParam(3)
    local distanceY = ai:GetDistYSigned(distTarget)
    if f2_local2 < distanceY then
        return GOAL_RESULT_Success
    else
        ai:SetAttackRequest(f2_local1)
    end
    return GOAL_RESULT_Continue
end

function Fall_Terminate(ai, goal)
    local f3_local0 = goal:GetParam(2)
    ai:SetAttackRequest(f3_local0)
end

function Fall_Interupt(ai, goal)
    return false
end

