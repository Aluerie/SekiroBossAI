REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_LiftOff, true)

function LiftOff_Activate(ai, goal)
    goal:AddSubGoal(GOAL_COMMON_Attack, 10, 9520, TARGET_NONE, DIST_None)
end

function LiftOff_Update(ai, goal)
    local f2_local0 = 5
    local distanceYEnemy = ai:GetDistY(TARGET_ENE_0)
    local f2_local2 = goal:GetLastSubGoalResult()
    if (f2_local2 == GOAL_RESULT_Success or f2_local2 == GOAL_RESULT_Failed) and (ai:IsLanding() or distanceYEnemy < f2_local0) then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, 9520, TARGET_NONE, DIST_None)
    end
    local f2_local3 = ai:IsLanding()
    if not f2_local3 and f2_local0 <= distanceYEnemy then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function LiftOff_Terminate(ai, goal)
end

function LiftOff_Interupt(ai, goal)
    return false
end

REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_Landing, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Landing, true)

function Landing_Activate(ai, goal)
    local f5_local0 = goal:GetParam(0)
    ai:SetAIFixedMoveTarget(f5_local0, TARGET_SELF, 0)
    local stopDist = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_Landing_Move, 10, stopDist)
    if ai:GetDistYSigned(TARGET_ENE_0) > 0 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_AI_FIXED_POS, 0.1, TARGET_SELF, false, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_Landing_Landing, 10)
    end
end

function Landing_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function Landing_Terminate(ai, goal)
end

function Landing_Interupt(ai, goal)
    return false
end

REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Landing_Move, 0.5, 0.5)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Landing_Move, true)

function Landing_Move_Activate(ai, goal)
    local stopDist = goal:GetParam(0)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_AI_FIXED_POS, stopDist, TARGET_SELF, false, -1)
end

function Landing_Move_Update(ai, goal)
    local distanceXZPOINT_AI_FIXED_POS = ai:GetDistXZ(POINT_AI_FIXED_POS)
    if distanceXZPOINT_AI_FIXED_POS < 1 then
        return GOAL_RESULT_Success
    end
    if ai:IsLanding() then
        return GOAL_RESULT_Failed
    end
    return GOAL_RESULT_Continue
end

function Landing_Move_Terminate(ai, goal)
end

function Landing_Move_Interupt(ai, goal)
    return false
end

REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Landing_Landing, 0.5, 0.5)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Landing_Landing, true)

function Landing_Landing_Activate(ai, goal)
    goal:AddSubGoal(GOAL_COMMON_Attack, goal:GetLife(), 9510, TARGET_NONE, DIST_None)
end

function Landing_Landing_Update(ai, goal)
    if ai:IsLanding() then
        local number0 = goal:GetNumber(0)
        if number0 > 10 then
            return GOAL_RESULT_Success
        else
            number0 = number0 + 1
            goal:SetNumber(0, number0)
        end
    end
    local f14_local0 = goal:GetLastSubGoalResult()
    if (f14_local0 == GOAL_RESULT_Success or f14_local0 == GOAL_RESULT_Failed) and not ai:IsLanding() then
        goal:AddSubGoal(GOAL_COMMON_Attack, goal:GetLife(), 9510, TARGET_NONE, DIST_None)
    end
    if ai:GetDistYSigned(POINT_AI_FIXED_POS) > 1 then
        ai:PrintText("[Landing_Landing_Update]?^?[?Q?b?g??????????????????B???s????????B")
        return GOAL_RESULT_Failed
    end
    return GOAL_RESULT_Continue
end

function Landing_Landing_Terminate(ai, goal)
end

function Landing_Landing_Interupt(ai, goal)
    return false
end

