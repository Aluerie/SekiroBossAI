RegisterTableGoal(GOAL_EnemyFlexibleApproach, "GOAL_EnemyFlexibleApproach")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyFlexibleApproach, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 1, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 2, "???B???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 3, "???B??™¦??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 4, "???????s????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 5, "???????s????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 6, "???s?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 7, "?h??m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 8, "??X?e?b?v?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 9, "?O?X?e?b?v?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 10, "?X?e?b?v??u", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexibleApproach, 11, "??????", 0)

Goal.Activate = function (self, ai, goal)
    local distTarget = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    local stopDist = goal:GetParam(2)
    local stopDist_2 = goal:GetParam(3)
    local f1_local4 = goal:GetParam(4)
    local f1_local5 = goal:GetParam(5)
    local f1_local6 = goal:GetParam(6)
    local f1_local7 = goal:GetParam(7)
    local f1_local8 = goal:GetParam(8)
    local f1_local9 = goal:GetParam(9)
    local f1_local10 = goal:GetParam(10)
    local f1_local11 = goal:GetParam(11)
    if f1_local11 == nil then
        f1_local11 = 0
    end
    if stopDist < 0 then
        stopDist = 0
    end
    local distance = ai:GetDist(distTarget)
    local guardStateId = -1
    local walk = true
    if ai:GetIdTimer(7110005) <= 0 then
        ai:StartIdTimerSpecifyTime(7110005, f1_local10)
    end
    if ai:GetRandam_Float(0.1, 100) < f1_local7 then
        guardStateId = 9910
    end
    local f1_local15 = (stopDist_2 + stopDist) / 2 + 1
    if distance < stopDist then
        if f1_local11 == 0 then
            return
        else
            if ai:IsAIAttackParam(7004) and IsValidEnemySelect(self, ai, goal, 7004, distTarget) and ai:GetAIAttackParam(7004, AI_ATTACK_PARAM_TYPE__INTERVAL_EXEC) < ai:GetIdTimer(7100000 + 7004) and f1_local10 < ai:GetIdTimer(7110005) and distance + stopDist_2 < 8 then
                ai:StartIdTimer(7110005)
                if ai:GetRandam_Float(0.1, 100) < f1_local8 then
                    ai:StartIdTimer(7100000 + 7004)
                    goal:AddSubGoal(GOAL_EnemyStepBack, goal:GetLife(), distTarget, 8)
                end
            end
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goal:GetLife(), distTarget, stopDist, TARGET_ENE_0, walk, guardStateId):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
            return
        end
    end
    if stopDist_2 < distance then
        if f1_local5 < distance or f1_local4 < distance and ai:GetRandam_Float(0.1, 100) < f1_local6 then
            walk = false
        end
        if ai:GetRandam_Float(0.1, 100) < f1_local9 and ai:IsAIAttackParam(7008) then
            local f1_local16 = ai:GetAIAttackParam(7008, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE)
            if stopDist < distance - f1_local16 and ai:GetAIAttackParam(7008, AI_ATTACK_PARAM_TYPE__INTERVAL_EXEC) < ai:GetIdTimer(7100000 + 7008) and f1_local10 < ai:GetIdTimer(7110005) then
                ai:StartIdTimer(7110005)
                ai:StartIdTimer(7100000 + 7008)
                goal:AddSubGoal(GOAL_EnemyStepFront, goal:GetLife(), distTarget, f1_local16)
            end
        end
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goal:GetLife(), distTarget, stopDist_2, TARGET_SELF, walk, guardStateId)
        if walk then
            goal:SetNumber(4, 1)
        end
    end
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    local distTarget = goal:GetParam(0)
    local f2_local1 = goal:GetParam(1)
    local stopDist = goal:GetParam(2)
    local stopDist_2 = goal:GetParam(3)
    local f2_local4 = goal:GetParam(5)
    local f2_local5 = goal:GetParam(7)
    local f2_local6 = goal:GetParam(8)
    local f2_local7 = goal:GetParam(9)
    local f2_local8 = goal:GetParam(10)
    local distance = ai:GetDist(distTarget)
    local guardStateId = -1
    local walk = false
    if ai:GetRandam_Float(0.1, 100) < f2_local5 then
        guardStateId = 9910
    end
    if ai:IsActiveGoal(GOAL_COMMON_ApproachTarget) and ai:IsAIAttackParam(7008) and f2_local8 < ai:GetIdTimer(7110005) then
        ai:StartIdTimer(7110005)
        if ai:GetAIAttackParam(7008, AI_ATTACK_PARAM_TYPE__INTERVAL_EXEC) < ai:GetIdTimer(7100000 + 7008) and stopDist < distance - ai:GetAIAttackParam(7008, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE) and ai:GetRandam_Float(0.1, 100) < f2_local7 then
            ai:StartIdTimer(7100000 + 7008)
            goal:AddSubGoal(GOAL_EnemyStepFront, goal:GetLife(), distTarget, 5)
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goal:GetLife(), distTarget, stopDist_2, TARGET_SELF, walk, guardStateId)
            return GOAL_RESULT_Continue
        end
    end
    if ai:IsActiveGoal(GOAL_COMMON_LeaveTarget) and ai:IsAIAttackParam(7004) and f2_local8 < ai:GetIdTimer(7110005) then
        ai:StartIdTimer(7110005)
        if IsValidEnemySelect(self, ai, goal, 7004, distTarget) and ai:GetAIAttackParam(7004, AI_ATTACK_PARAM_TYPE__INTERVAL_EXEC) < ai:GetIdTimer(7100000 + 7004) and ai:GetRandam_Float(0, 100) < f2_local6 then
            ai:StartIdTimer(7100000 + 7004)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_EnemyStepBack, goal:GetLife(), distTarget, 5)
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goal:GetLife(), distTarget, stopDist, TARGET_ENE_0, walk, guardStateId):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
        end
    end
    return GOAL_RESULT_Continue
end

