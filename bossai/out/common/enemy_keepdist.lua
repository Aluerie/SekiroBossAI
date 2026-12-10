RegisterTableGoal(GOAL_EnemyKeepDist, "GOAL_EnemyKeepDist")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyKeepDist, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 1, "??????", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 2, "???????s????", 2)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 3, "???????s????", 3)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 4, "???s??", 4)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 5, "?h??", 5)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 6, "????X?e?b?v?m??", 6)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 7, "?O???X?e?b?v?m??", 7)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 8, "?X?e?b?v???s?m?F??u", 8)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 9, "??}???????", 8)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 10, "??}????m??", 8)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyKeepDist, 11, "??}????m?F??u", 8)

Goal.Activate = function (self, ai, goal)
    if not ai:IsAIAttackParam(7006) then
        return
    end
    local distTarget = goal:GetParam(0)
    local moveTarget = goal:GetParam(1)
    local f1_local2 = goal:GetParam(2)
    local f1_local3 = goal:GetParam(3)
    local f1_local4 = goal:GetParam(4)
    local guardOdds = goal:GetParam(5)
    local f1_local6 = goal:GetParam(6)
    local f1_local7 = goal:GetParam(7)
    local f1_local8 = goal:GetParam(8)
    local minDist = ai:GetAIAttackParam(7006, AI_ATTACK_PARAM_TYPE__MIN_ARRIVE_DISTANCE)
    local maxDist = ai:GetAIAttackParam(7006, AI_ATTACK_PARAM_TYPE__MAX_ARRIVE_DISTANCE)
    if minDist < 0 then
        minDist = 0
    end
    local distance = ai:GetDist(distTarget)
    if ai:GetRandam_Float(0, 100) < guardOdds then
        goal:SetNumber(1, 9910)
    else
        goal:SetNumber(1, -1)
    end
    ai:StartIdTimerSpecifyTime(GOAL_EnemyKeepDist, ai:GetRandam_Float(0, 5 / 2))
    if distance < minDist or maxDist < distance then
        goal:AddSubGoal(GOAL_EnemyFlexibleApproach, goal:GetLife(), distTarget, moveTarget, (minDist + maxDist) / 2, (minDist + maxDist) / 2, f1_local2, f1_local3, f1_local4, GuradRate, f1_local6, f1_local7, f1_local8, 1)
    end
    goal:AddSubGoal(GOAL_COMMON_FlexibleSideWayMove, goal:GetLife(), ai:GetRandam_Float(1, 100), ai:GetRandam_Float(1, 100), moveTarget, 3, 90, guardOdds, minDist, maxDist):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    local distTarget = goal:GetParam(0)
    local f2_local1 = goal:GetParam(1)
    local f2_local2 = goal:GetParam(2)
    local f2_local3 = goal:GetParam(3)
    local f2_local4 = goal:GetParam(4)
    local f2_local5 = goal:GetParam(5)
    local f2_local6 = goal:GetParam(6)
    local f2_local7 = goal:GetParam(7)
    local f2_local8 = goal:GetParam(8)
    local minDist = ai:GetAIAttackParam(7006, AI_ATTACK_PARAM_TYPE__MIN_ARRIVE_DISTANCE)
    local maxDist = ai:GetAIAttackParam(7006, AI_ATTACK_PARAM_TYPE__MAX_ARRIVE_DISTANCE)
    if minDist < 0 then
        minDist = 0
    end
    local f2_local11 = goal:GetParam(9)
    local f2_local12 = goal:GetParam(10)
    local f2_local13 = goal:GetParam(11)
    local distance = ai:GetDist(distTarget)
    if f2_local11 ~= nil and distance <= f2_local11 then
        PassTime = ai:GetIdTimer(1 + 1)
        if 0 >= PassTime then
            PassTime = f2_local13
        end
        if f2_local13 ~= nil and f2_local13 <= PassTime then
            ai:StartIdTimer(1 + 1)
            if f2_local12 ~= nil and ai:GetRandam_Float(0, 100) < f2_local12 then
                goal:ClearSubGoal()
                ai:TurnTo(TRAGET_SELF)
                goal:AddSubGoal(GOAL_EnemyStepBLR, goal:GetLife(), distTarget, 5)
                goal:AddSubGoal(GOAL_EnemyFlexibleApproach, goal:GetLife(), distTarget, f2_local1, (minDist + maxDist) / 2, (minDist + maxDist) / 2, f2_local2, f2_local3, f2_local4, GuradRate, f2_local6, f2_local7, f2_local8, 1)
                goal:AddSubGoal(GOAL_COMMON_FlexibleSideWayMove, goal:GetLife(), ai:GetRandam_Float(1, 100), ai:GetRandam_Float(1, 100), TARGET_ENE_0, 3, ai:GetRandam_Float(30, 70), goal:GetParam(5), minDist, maxDist):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
                return GOAL_RESULT_Continue
            end
        end
    end
    if not (not (distance < minDist) or ai:HasGoal(GOAL_COMMON_LeaveTarget)) or maxDist < distance and not ai:HasGoal(GOAL_COMMON_ApproachTarget) then
        goal:ClearSubGoal()
        ai:TurnTo(TRAGET_SELF)
        goal:AddSubGoal(GOAL_EnemyFlexibleApproach, goal:GetLife(), distTarget, f2_local1, (minDist + maxDist) / 2, (minDist + maxDist) / 2, f2_local2, f2_local3, f2_local4, GuradRate, f2_local6, f2_local7, f2_local8, 1)
        goal:AddSubGoal(GOAL_COMMON_FlexibleSideWayMove, goal:GetLife(), ai:GetRandam_Float(1, 100), ai:GetRandam_Float(1, 100), TARGET_ENE_0, 3, ai:GetRandam_Float(30, 70), goal:GetParam(5), minDist, maxDist):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    end
    return GOAL_RESULT_Continue
end

