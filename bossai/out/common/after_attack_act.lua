RegisterTableGoal(GOAL_COMMON_AfterAttackAct, "AfterAttackAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_AfterAttackAct, true)

Goal.Activate = function (self, ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy < ai:GetStringIndexedNumber("DistMin_AAA") or ai:GetStringIndexedNumber("DistMax_AAA") < distanceEnemy or ai:IsInsideTarget(TARGET_ENE_0, ai:GetStringIndexedNumber("BaseDir_AAA"), ai:GetStringIndexedNumber("Angle_AAA")) == false then
    else
        local guardStateId = -1
        if ai:GetRandam_Int(1, 100) <= ai:GetStringIndexedNumber("Odds_Guard_AAA") then
            guardStateId = 9910
        end
        local right = ai:GetRandam_Int(0, 1)
        local f1_local3 = ai:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L, TARGET_ENE_0, 4)
        local f1_local4 = ai:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_R, TARGET_ENE_0, 4)
        if f1_local4 < f1_local3 then
            right = 1
        elseif f1_local3 < f1_local4 then
            right = 0
        end
        local max = ai:GetStringIndexedNumber("Odds_NoAct_AAA") + ai:GetStringIndexedNumber("Odds_BackAndSide_AAA") + ai:GetStringIndexedNumber("Odds_Back_AAA") + ai:GetStringIndexedNumber("Odds_Backstep_AAA") + ai:GetStringIndexedNumber("Odds_Sidestep_AAA") + ai:GetStringIndexedNumber("Odds_BitWait_AAA") + ai:GetStringIndexedNumber("Odds_BsAndSide_AAA") + ai:GetStringIndexedNumber("Odds_BsAndSs_AAA")
        local f1_local6 = 0 + ai:GetStringIndexedNumber("Odds_NoAct_AAA")
        local f1_local7 = f1_local6 + ai:GetStringIndexedNumber("Odds_BackAndSide_AAA")
        local f1_local8 = f1_local7 + ai:GetStringIndexedNumber("Odds_Back_AAA")
        local f1_local9 = f1_local8 + ai:GetStringIndexedNumber("Odds_Backstep_AAA")
        local f1_local10 = f1_local9 + ai:GetStringIndexedNumber("Odds_Sidestep_AAA")
        local f1_local11 = f1_local10 + ai:GetStringIndexedNumber("Odds_BitWait_AAA")
        local f1_local12 = f1_local11 + ai:GetStringIndexedNumber("Odds_BsAndSide_AAA")
        local f1_local13 = f1_local12 + ai:GetStringIndexedNumber("Odds_BsAndSs_AAA")
        local random = ai:GetRandam_Int(1, max)
        if random > 0 and random <= f1_local6 then
        elseif f1_local6 < random and random <= f1_local7 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, ai:GetStringIndexedNumber("BackAndSide_BackLife_AAA"), TARGET_ENE_0, ai:GetStringIndexedNumber("BackAndSide_BackDist_AAA"), TARGET_ENE_0, true, guardStateId):SetTargetRange(30, ai:GetStringIndexedNumber("DistMin_Inter_AAA"), ai:GetStringIndexedNumber("DistMax_Inter_AAA")):SetTargetAngle(30, ai:GetStringIndexedNumber("BaseAng_Inter_AAA"), ai:GetStringIndexedNumber("Ang_Inter_AAA"))
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetStringIndexedNumber("BackAndSide_SideLife_AAA"), TARGET_ENE_0, right, ai:GetStringIndexedNumber("BackAndSide_SideDir_AAA"), true, true, guardStateId):SetTargetRange(30, ai:GetStringIndexedNumber("DistMin_Inter_AAA"), ai:GetStringIndexedNumber("DistMax_Inter_AAA")):SetTargetAngle(30, ai:GetStringIndexedNumber("BaseAng_Inter_AAA"), ai:GetStringIndexedNumber("Ang_Inter_AAA"))
        elseif f1_local7 < random and random <= f1_local8 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, ai:GetStringIndexedNumber("BackLife_AAA"), TARGET_ENE_0, ai:GetStringIndexedNumber("BackDist_AAA"), TARGET_ENE_0, true, guardStateId)
        elseif f1_local8 < random and random <= f1_local9 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, ai:GetStringIndexedNumber("Dist_BackStep"))
        elseif f1_local9 < random and random <= f1_local10 then
            goal:AddSubGoal(GOAL_EnemyStepLR, 5, TARGET_ENE_0, ai:GetStringIndexedNumber("Dist_SideStep"))
        elseif f1_local10 < random and random <= f1_local11 then
            goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.5, 1), 0, 0, 0, 0)
        elseif f1_local11 < random and random <= f1_local12 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, ai:GetStringIndexedNumber("Dist_BackStep"))
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetStringIndexedNumber("BsAndSide_SideLife_AAA"), TARGET_ENE_0, right, ai:GetStringIndexedNumber("BsAndSide_SideDir_AAA"), true, true, guardStateId):SetTargetRange(30, ai:GetStringIndexedNumber("DistMin_Inter_AAA"), ai:GetStringIndexedNumber("DistMax_Inter_AAA")):SetTargetAngle(30, ai:GetStringIndexedNumber("BaseAng_Inter_AAA"), ai:GetStringIndexedNumber("Ang_Inter_AAA"))
        elseif f1_local12 < random and random <= f1_local13 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, ai:GetStringIndexedNumber("Dist_BackStep"))
            goal:AddSubGoal(GOAL_EnemyStepLR, 5, TARGET_ENE_0, ai:GetStringIndexedNumber("Dist_SideStep"))
        else
        end
    end
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    if goal:GetLife() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

Goal.Interrupt_TargetOutOfRange = function (f3_arg0, f3_arg1, f3_arg2, f3_arg3)
    if f3_arg3 == 30 then
        f3_arg2:ClearSubGoal()
        return true
    end
    return false
end

Goal.Interrupt_TargetOutOfAngle = function (f4_arg0, f4_arg1, f4_arg2, f4_arg3)
    if f4_arg3 == 30 then
        f4_arg2:ClearSubGoal()
        return true
    end
    return false
end

