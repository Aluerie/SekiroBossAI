RegisterTableGoal(GOAL_EnemyBeforeAttack, "GOAL_EnemyBeforeAttack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyBeforeAttack, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 1, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 2, "?õT?A?N?V???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 3, "???????s????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 4, "???????s????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 5, "???s?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 6, "?h??m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 7, "??X?e?b?v?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 8, "?O?X?e?b?v?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 9, "?X?e?b?v??u", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyBeforeAttack, 10, "??????", 0)

Goal.Activate = function (self, ai, goal)
    local f1_local0 = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    local f1_local2 = goal:GetParam(2)
    local f1_local3 = goal:GetParam(3)
    local f1_local4 = goal:GetParam(4)
    local f1_local5 = goal:GetParam(5)
    local f1_local6 = goal:GetParam(6)
    local f1_local7 = goal:GetParam(7)
    local f1_local8 = goal:GetParam(8)
    local f1_local9 = goal:GetParam(9)
    local f1_local10
    if goal:GetParam(10) == true then
        f1_local10 = 1
    else
        f1_local10 = 0
    end
    ai:TurnTo(TARGET_SELF)
    local f1_local11 = ai:GetAIAttackParam(f1_local2, AI_ATTACK_PARAM_TYPE__MIN_ARRIVE_DISTANCE)
    local f1_local12 = ai:GetAIAttackParam(f1_local2, AI_ATTACK_PARAM_TYPE__MAX_ARRIVE_DISTANCE)
    goal:AddSubGoal(GOAL_EnemyFlexibleApproach, goal:GetLife(), f1_local0, f1_local1, f1_local11, f1_local12, f1_local3, f1_local4, f1_local5, f1_local6, f1_local7, f1_local8, f1_local9, f1_local10)
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyAfterAttack, "GOAL_EnemyAfterAttack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyAfterAttack, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAttack, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAttack, 1, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAttack, 2, "???s?m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAttack, 3, "?h??m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAttack, 4, "???S????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAttack, 5, "???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAttack, 6, "????m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAttack, 7, "?????u", 0)

Goal.Activate = function (self, ai, goal)
    local distTarget = goal:GetParam(0)
    local f3_local1 = goal:GetParam(1)
    local distance = ai:GetDist(distTarget)
    local f3_local3 = goal:GetParam(2)
    local guardOdds = goal:GetParam(3)
    local walk = 1
    local f3_local6 = -1
    local distSpaceCheck = goal:GetParam(4)
    local f3_local8 = goal:GetParam(5)
    local f3_local9 = goal:GetParam(6)
    local f3_local10 = goal:GetParam(7)
    local max = 0
    local f3_local12 = {}
    if ai:GetRandam_Float(0, 100) < f3_local3 then
        walk = 0
    end
    if ai:GetRandam_Float(0, 100) < guardOdds then
        f3_local6 = 9910
    end
    for f3_local13 = 7000, 7008, 1 do
        f3_local12[f3_local13] = 0
        if ai:IsAIAttackParam(f3_local13) then
            if ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__INTERVAL_EXEC) <= ai:GetIdTimer(f3_local13 + 7100000) or ai:GetNumber(60) == 1 then
                if ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__DOES_SELECT_ON_OUT_RANGE) == 1 and ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__DOES_SELECT_ON_INNER_RANGE) == 1 or ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE) <= distance and distance <= ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE) then
                    if ai:IsOptimalAttackRangeH(distTarget, f3_local13) then
                        local f3_local16 = ai:GetIdTimer(f3_local13 + 7100000) - ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__INTERVAL_EXEC)
                        if f3_local16 < 0 then
                            f3_local16 = 1
                        end
                        print("?yAfter Action?z" .. "?I???m??[" .. f3_local13 .. "]?@" .. ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__SELECTION_TENDENCY) .. "?@?@" .. ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE))
                        f3_local12[f3_local13] = f3_local16 * ai:GetAIAttackParam(f3_local13, AI_ATTACK_PARAM_TYPE__SELECTION_TENDENCY) * GetAttackRateByDist(self, ai, goal, f3_local13, GetDistPos(self, ai, goal, distance))
                    else
                        print("?yAfter Action?z" .. "?p?x?O[" .. f3_local13 .. "]")
                    end
                else
                    print("?yAfter Action?z" .. "???O[" .. f3_local13 .. "]")
                end
            else
                print("?yAfter Action?z" .. "????O[" .. f3_local13 .. "]")
            end
        end
        max = max + f3_local12[f3_local13]
    end
    if max <= 0 then
        print("?yAfter Action?z" .. "????ç·????")
        return
    end
    local random = ai:GetRandam_Float(0.001, max)
    local f3_local14 = 9999999
    local f3_local15 = 0
    for f3_local16 = 7000, 7008, 1 do
        f3_local15 = f3_local15 + f3_local12[f3_local16]
        if random <= f3_local15 then
            f3_local14 = f3_local16
            goal:SetNumber(0, f3_local16)
            ai:StartIdTimer(f3_local16 + 7100000)
            break
        end
    end
    if f3_local14 == 7000 then
        print("?yAfter Action?z" .. "?K?[?h??@")
        goal:AddSubGoal(GOAL_COMMON_Guard, goal:GetLife(), 9910, distTarget, true, 0)
    elseif f3_local14 == 7001 then
        print("?yAfter Action?z" .. "???E???")
        goal:AddSubGoal(GOAL_COMMON_FlexibleSideWayMove, goal:GetLife(), ai:GetRandam_Float(1, 100), ai:GetRandam_Float(1, 100), distTarget, distSpaceCheck, ai:GetRandam_Float(45, 240), guardOdds, ai:GetAIAttackParam(7001, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE), ai:GetAIAttackParam(7001, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE))
    elseif f3_local14 == 7002 then
        print("?yAfter Action?z" .. "???")
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goal:GetLife(), distTarget, ai:GetAIAttackParam(7002, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE), distTarget, walk, GuardID, 1, true):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    elseif f3_local14 == 7003 then
        print("?yAfter Action?z" .. "???X?e?b?v")
        goal:AddSubGoal(GOAL_EnemyStepLR, goal:GetLife(), distTarget, distSpaceCheck)
    elseif f3_local14 == 7004 then
        print("?yAfter Action?z" .. "??X?e?b?v")
        goal:AddSubGoal(GOAL_EnemyStepBack, goal:GetLife(), distTarget, distSpaceCheck)
    elseif f3_local14 == 7006 then
        print("?yAfter Action?z" .. "???????")
        goal:AddSubGoal(GOAL_EnemyKeepDist, goal:GetLife(), distTarget, f3_local1, ai:GetAIAttackParam(7006, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE), ai:GetAIAttackParam(7006, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE), f3_local3, guardOdds, f3_local9, 0, f3_local8, f3_local9, f3_local10, distSpaceCheck):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    elseif f3_local14 == 7007 then
        print("?yAfter Action?z" .. "?O?????")
        local f3_local16 = ai:GetAIAttackParam(7007, AI_ATTACK_PARAM_TYPE__MIN_ARRIVE_DISTANCE)
        if f3_local16 < 0 then
            f3_local16 = 0
        end
        local f3_local17 = (f3_local16 + ai:GetAIAttackParam(7007, AI_ATTACK_PARAM_TYPE__MAX_ARRIVE_DISTANCE)) / 2
        if f3_local17 < 0 then
            f3_local17 = 0
        end
        goal:AddSubGoal(GOAL_EnemyFlexibleApproach, goal:GetLife(), distTarget, f3_local1, f3_local17, f3_local17, 0, 999, f3_local3, guardOdds, 0, 0, 0, 0)
    elseif f3_local14 == 7008 then
        print("?yAfter Action?z" .. "?O???X?e?b?v")
        goal:AddSubGoal(GOAL_EnemyStepFront, goal:GetLife(), distTarget, distSpaceCheck)
    else
        print("?yAfter Action?z" .. "?????????")
        goal:AddSubGoal(GOAL_COMMON_Turn, goal:GetLife(), distTarget, 45, 0, 0)
    end


end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        ai:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    end
    local distTarget = goal:GetParam(0)
    local f4_local1 = goal:GetParam(1)
    local distance = ai:GetDist(distTarget)
    local number0 = goal:GetNumber(0)
    if number0 == 7000 then
        if (ai:GetAIAttackParam(number0, AI_ATTACK_PARAM_TYPE__DOES_SELECT_ON_OUT_RANGE) == 1 and ai:GetAIAttackParam(number0, AI_ATTACK_PARAM_TYPE__DOES_SELECT_ON_INNER_RANGE) == 1) == 0 and (distance < ai:GetAIAttackParam(number0, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE) or ai:GetAIAttackParam(number0, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE) < distance) then
            return GOAL_RESULT_Success
        end
    elseif number0 == 7002 then
    elseif number0 == 7003 then
    elseif number0 == 7004 then
    elseif number0 == 7001 then
    elseif number0 == 7006 then
    elseif number0 == 7007 then
    elseif number0 == 7008 then
    else
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyAfterAction, "GOAL_EnemyAfterAction")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyAfterAction, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 1, "??????", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 2, "?h?????m??", 2)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 3, "??@", 3)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 4, "?h???@", 4)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 5, "?????", 5)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 6, "???", 6)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 7, "???X?e?b?v", 7)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 8, "??X?e?b?v", 8)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 9, "???????", 9)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyAfterAction, 10, "?????????", 10)

Goal.Activate = function (self, ai, goal)
    local distTarget = goal:GetParam(0)
    local turnTarget = goal:GetParam(1)
    local distance = ai:GetDist(distTarget)
    local f5_local3 = goal:GetParam(2)
    local f5_local4 = goal:GetParam(3)
    local f5_local5 = goal:GetParam(4)
    local f5_local6 = goal:GetParam(5)
    local f5_local7 = goal:GetParam(6)
    local f5_local8 = goal:GetParam(7)
    local f5_local9 = goal:GetParam(8)
    local f5_local10 = goal:GetParam(9)
    local f5_local11 = goal:GetParam(10)
    local f5_local12 = goal:GetParam(11)
    local f5_local13 = goal:GetParam(12)
    local max = 0
    local f5_local15 = {f5_local5, f5_local6, f5_local7, f5_local8, f5_local9, f5_local11, f5_local10}
    for f5_local16 = 7000, 7006, 1 do
        if ai:GetAIAttackParam(f5_local16, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE) <= distance and distance <= ai:GetAIAttackParam(f5_local16, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE) then
        else
            f5_local15[f5_local16 - 7000 + 1] = 0
        end
        max = max + f5_local15[f5_local16 - 7000 + 1]
    end
    local random = ai:GetRandam_Float(0, max)
    local f5_local17 = 9999999
    local f5_local18 = 0
    for f5_local19 = 7000, 7006, 1 do
        f5_local18 = f5_local18 + f5_local15[f5_local19 - 7000 + 1]
        if random <= f5_local18 then
            f5_local17 = f5_local19
            break
        end
    end
    if max == 0 then
    elseif f5_local17 == 7002 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goal:GetLife(), distTarget, ai:GetAIAttackParam(7002, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE), turnTarget, IsWalk, GuardID, 1, true):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
        return
    elseif f5_local17 == 7003 then
        goal:AddSubGoal(GOAL_EnemyStepLR, goal:GetLife(), distTarget, 5)
        return
    elseif f5_local17 == 7004 then
        print("??X?e?b?v")
        goal:AddSubGoal(GOAL_EnemyStepBack, goal:GetLife(), distTarget, 5)
        return
    elseif f5_local17 == 7001 then
        goal:SetNumber(1, 2)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goal:GetLife(), distTarget, ai:GetRandam_Int(0, 1), ai:GetRandam_Float(30, 60), true, true, GuardID, 1)
        return
    elseif f5_local17 == 7000 then
        goal:SetNumber(1, 1)
        goal:AddSubGoal(GOAL_COMMON_Guard, goal:GetLife(), 9910, distTarget, true, 1)
    elseif f5_local17 == 7006 then
        goal:AddSubGoal(GOAL_EnemyKeepDist, goal:GetLife(), distTarget, turnTarget, f5_local12, f5_local13, 50, f5_local3, 30, 0, self.EmergencyDist, self.EmergencyEscapeRate, self.EmergencyEscapeInterval, self.EmergencyCheckDist):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    else
        goal:AddSubGoal(GOAL_COMMON_Turn, goal:GetLife(), distTarget, 90, 0, 0)
        return
    end


end

Goal.Update = function (self, ai, goal)
    local distTarget = goal:GetParam(0)
    local distance = ai:GetDist(distTarget)
    if goal:GetNumber(1) ~= 0 then
        local f6_local2 = -1
        if goal:GetNumber(1) == 1 then
            f6_local2 = 7000
        elseif goal:GetNumber(1) == 2 then
            f6_local2 = 7001
        end
        if distance < ai:GetAIAttackParam(f6_local2, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE) or ai:GetAIAttackParam(f6_local2, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE) < distance then
            ai:TurnTo(TARGET_SELF)
            return GOAL_RESULT_Success
        end
    end
    if goal:GetSubGoalNum() <= 0 then
        ai:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyApproachForAttack, "GOAL_EnemyApproachForAttack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyApproachForAttack, true)
Goal.Update = Update_FinishOnNoSubGoal

Goal.Activate = function (self, ai, goal)
    goal:AddSubGoal(GOAL_EnemyBeforeAttack, goal:GetLife(), goal:GetParam(0), goal:GetParam(1), goal:GetParam(2), goal:GetParam(3), goal:GetParam(4), goal:GetParam(5), nil, nil, nil)
end

RegisterTableGoal(GOAL_EnemyStepRight, "GOAL_EnemyStepRight")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyStepRight, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyStepRight, 0, "", 0)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local distSpaceCheck = goal:GetParam(1)
    ai:StartIdTimer(7110004)
    goal:AddSubGoal(GOAL_COMMON_StepSafety, 5, -1, -1, -1, 1, target, distSpaceCheck, 0, true)
end

RegisterTableGoal(GOAL_EnemyStepLeft, "GOAL_EnemyStepLeft")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyStepLeft, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyStepLeft, 0, "", 0)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local distSpaceCheck = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_StepSafety, goal:GetLife(), -1, -1, 1, -1, target, distSpaceCheck, 0, true)
end

RegisterTableGoal(GOAL_EnemyStepBack, "GOAL_EnemyStepBack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyStepBack, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyStepBack, 0, "", 0)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local distSpaceCheck = goal:GetParam(1)
    ai:StartIdTimer(7110004)
    goal:AddSubGoal(GOAL_COMMON_StepSafety, goal:GetLife(), -1, 1, -1, -1, target, distSpaceCheck, 0, true)
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        ai:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyStepLR, "GOAL_EnemyStepLR")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyStepLR, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyStepLR, 0, "", 0)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local distSpaceCheck = goal:GetParam(1)
    ai:StartIdTimer(7110004)
    goal:AddSubGoal(GOAL_COMMON_StepSafety, goal:GetLife(), -1, -1, ai:GetRandam_Float(1, 100), ai:GetRandam_Float(1, 100), target, distSpaceCheck, 0, true)
end

RegisterTableGoal(GOAL_EnemyStepBLR, "GOAL_EnemyStepBLR")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyStepBLR, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyStepBLR, 0, "", 0)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local distSpaceCheck = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_StepSafety, goal:GetLife(), -1, ai:GetRandam_Float(1, 100), ai:GetRandam_Float(1, 100), ai:GetRandam_Float(1, 100), target, distSpaceCheck, 0, true)
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        ai:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyStepFront, "GOAL_EnemyStepFront")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyStepFront, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyStepFront, 0, "", 0)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local distSpaceCheck = goal:GetParam(1)
    ai:StartIdTimer(7110004)
    goal:AddSubGoal(GOAL_COMMON_StepSafety, goal:GetLife(), 1, -1, -1, -1, target, distSpaceCheck, 0, true)
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        ai:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyMoveToPoint, "GOAL_EnemyMoveToPoint")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyMoveToPoint)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyMoveToPoint, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMoveToPoint, 0, "??W", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMoveToPoint, 1, "??????", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMoveToPoint, 2, "???B???•c??", 2)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMoveToPoint, 3, "??????", 3)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMoveToPoint, 4, "?K?[?h???", 4)

Goal.Activate = function (self, ai, goal)
    local f17_local0 = goal:GetParam(0)
    local turnTarget = goal:GetParam(1)
    local stopDist = goal:GetParam(2)
    local walk = goal:GetParam(3)
    local guardStateId = goal:GetParam(4)
    ai:SetEventMoveTarget(f17_local0)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goal:GetLife(), POINT_EVENT, stopDist, turnTarget, walk, guardStateId)
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        ai:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyFlexisbleMove, "GOAL_EnemyFlexisbleMove")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyFlexisbleMove, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyFlexisbleMove, 0, "", 0)

Goal.Activate = function (self, ai, goal)
    local f19_local0 = goal:GetParam(0)
    local f19_local1 = goal:GetParam(1)
    local f19_local2 = goal:GetParam(2)
    local f19_local3 = goal:GetParam(3)
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        ai:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

