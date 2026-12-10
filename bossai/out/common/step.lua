REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Step, 0, "EzState???", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Step, 0, 0)

function Step_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    ai:SetAttackRequest(f1_local0)
end

function Step_Update(ai, goal)
    local f2_local0 = goal:GetParam(0)
    local f2_local1 = false
    if ai:IsEnableComboAttack() == true then
        f2_local1 = true
    end
    if ai:IsFinishAttack() == true then
        f2_local1 = true
    end
    if f2_local1 == true then
        return GOAL_RESULT_Success
    end
    if ai:IsStartAttack() == false then
        ai:SetAttackRequest(f2_local0)
    end
    return GOAL_RESULT_Continue
end

function Step_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Step, true)

function Step_Interupt(ai, goal)
    return false
end

