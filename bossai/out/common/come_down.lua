REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_ComeDown, 0.5, 0.5)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComeDown, true)

function ComeDown_Activate(ai, goal)
    goal:AddSubGoal(GOAL_COMMON_Attack, goal:GetLife(), 9510, TARGET_NONE, DIST_None)
end

function ComeDown_Update(ai, goal)
    ai:SetNumber(0, 0)
    local f2_local0 = goal:GetParam(0)
    if ai:IsLanding() then
        return GOAL_RESULT_Failed
    end
    local f2_local1 = goal:GetLastSubGoalResult()
    if f2_local1 == GOAL_RESULT_Success or f2_local1 == GOAL_RESULT_Failed then
        local distanceYEnemy = ai:GetDistY(TARGET_ENE_0)
        if distanceYEnemy < f2_local0 then
            goal:AddSubGoal(GOAL_COMMON_Attack, goal:GetLife(), 9510, TARGET_NONE, DIST_None)
        end
    end
    local distanceYEnemy = ai:GetDistY(TARGET_ENE_0)
    if distanceYEnemy <= f2_local0 then
        ai:SetNumber(0, 1)
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function ComeDown_Terminate(ai, goal)
end

function ComeDown_Interupt(ai, goal)
    return false
end

