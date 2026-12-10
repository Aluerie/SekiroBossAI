function Approach_Act_Flex(ai, goal, stopDist, f1_arg3, f1_arg4, f1_arg5, f1_arg6, f1_arg7, f1_arg8, f1_arg9)
    if f1_arg7 == nil then
        f1_arg7 = 3
    end
    if f1_arg8 == nil then
        f1_arg8 = 8
    end
    if f1_arg9 == nil then
        f1_arg9 = 0
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local walk = true
    if f1_arg4 <= distanceEnemy then
        walk = false
    elseif f1_arg3 <= distanceEnemy and random <= f1_arg5 then
        walk = false
    end
    if ai:IsInsideTargetRegion(TARGET_SELF, COMMON_REGION_FORCE_WALK_M11_0) or ai:IsInsideTargetRegion(TARGET_SELF, COMMON_REGION_FORCE_WALK_M11_1) then
        walk = true
    end
    local guardStateId = -1
    local random_2 = ai:GetRandam_Int(1, 100)
    if random_2 <= f1_arg6 then
        guardStateId = 9910
    end
    if walk == true then
        life = f1_arg7
    else
        life = f1_arg8
    end
    if stopDist <= distanceEnemy or f1_arg9 > 0 then
        if walk == true then
            stopDist = stopDist + ai:GetStringIndexedNumber("AddDistWalk")
        else
            stopDist = stopDist + ai:GetStringIndexedNumber("AddDistRun")
        end
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, life, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
    end
end

function SpaceCheck(ai, f2_arg1, angle, f2_arg3)
    local lineWidth = ai:GetMapHitRadius(TARGET_SELF)
    local distToMesh = ai:GetExistMeshOnLineDistSpecifyAngleEx(TARGET_SELF, angle, f2_arg3 + lineWidth, AI_SPA_DIR_TYPE_TargetF, lineWidth, 0)
    if f2_arg3 * 0.95 <= distToMesh then
        return true
    else
        return false
    end
end

function InsideRange(f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5)
    return YSD_InsideRangeEx(f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5)
end

function InsideDir(f4_arg0, f4_arg1, f4_arg2, f4_arg3)
    return YSD_InsideRangeEx(f4_arg0, f4_arg1, f4_arg2, f4_arg3, -999, 999)
end

function YSD_InsideRangeEx(ai, f5_arg1, f5_arg2, f5_arg3, f5_arg4, f5_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if f5_arg4 <= distanceEnemy and distanceEnemy <= f5_arg5 then
        local angleToEnemy = ai:GetToTargetAngle(TARGET_ENE_0)
        local f5_local2 = 0
        if f5_arg2 < 0 then
            f5_local2 = -1
        else
            f5_local2 = 1
        end
        if f5_arg2 + f5_arg3 / -2 <= angleToEnemy and angleToEnemy <= f5_arg2 + f5_arg3 / 2 or f5_arg2 + f5_arg3 / -2 <= angleToEnemy + 360 * f5_local2 and angleToEnemy + 360 * f5_local2 <= f5_arg2 + f5_arg3 / 2 then
            return true
        else
            return false
        end
    else
        return false
    end
end

function SetCoolTime(f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4, f6_arg5)
    if f6_arg4 <= 0 then
        return 0
    elseif f6_arg0:GetAttackPassedTime(f6_arg2) <= f6_arg3 then
        return f6_arg5
    end
    return f6_arg4
end

function SpaceCheckBeforeAct(ai, goal, angle, maxDistToWall, f7_arg4)
    if f7_arg4 <= 0 then
        return 0
    elseif SpaceCheck(ai, goal, angle, maxDistToWall) then
        return f7_arg4
    else
        return 0
    end
end

function Counter_Act(ai, goal, f8_arg2, f8_arg3)
    local goalLife = 0.5
    if f8_arg2 == nil then
        f8_arg2 = 4
    end
    local random = ai:GetRandam_Int(1, 100)
    local number15 = ai:GetNumber(15)
    if ai:IsInterupt(INTERUPT_Damaged) then
        ai:SetTimer(15, 5)
        if number15 == 0 then
            number15 = f8_arg2
        end
        ai:SetNumber(15, number15 * 2)
    end
    if number15 >= 100 then
        ai:SetNumber(15, 100)
    end
    if ai:IsInterupt(INTERUPT_Damaged) and random <= ai:GetNumber(15) and ai:GetTimer(14) <= 0 then
        ai:SetTimer(14, 3)
        ai:SetNumber(15, 0)
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, goalLife, f8_arg3, TARGET_ENE_0, DIST_None, 0, 180, 0, 0)
        return true
    end
    return false
end

function ReactBackstab_Act(ai, goal, f9_arg2, f9_arg3, f9_arg4)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local goalLife = 3
    local animationId = 6000
    local animationId_2 = 6002
    local animationId_3 = 6003
    if f9_arg3 == nil then
        f9_arg4 = 0
    end
    if ai:IsInterupt(INTERUPT_BackstabRisk) then
        if random <= f9_arg4 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_StabCounterAttack, goalLife, f9_arg3, TARGET_ENE_0, DIST_None, 0, 180, 0, 0)
        elseif f9_arg2 == 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_SELF, 0, AI_DIR_TYPE_F, 0)
        elseif f9_arg2 == 2 then
            goal:ClearSubGoal()
            if random_2 <= 50 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId_2, TARGET_SELF, 0, AI_DIR_TYPE_L, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId_3, TARGET_SELF, 0, AI_DIR_TYPE_R, 0)
            end
        elseif f9_arg2 == 3 then
            goal:ClearSubGoal()
            if random_2 <= 33 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_SELF, 0, AI_DIR_TYPE_F, 0)
            elseif random_2 <= 66 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId_2, TARGET_SELF, 0, AI_DIR_TYPE_L, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId_3, TARGET_SELF, 0, AI_DIR_TYPE_R, 0)
            end
        end
        return false
    end
end

function Init_Pseudo_Global(f10_arg0, f10_arg1)
    f10_arg0:SetStringIndexedNumber("Dist_SideStep", 5)
    f10_arg0:SetStringIndexedNumber("Dist_BackStep", 5)
    f10_arg0:SetStringIndexedNumber("AddDistWalk", 0)
    f10_arg0:SetStringIndexedNumber("AddDistRun", 0)
    Init_AfterAttackAct(f10_arg0, f10_arg1)
end

function Init_AfterAttackAct(ai, f11_arg1)
    ai:SetStringIndexedNumber("DistMin_AAA", -999)
    ai:SetStringIndexedNumber("DistMax_AAA", 999)
    ai:SetStringIndexedNumber("BaseDir_AAA", AI_DIR_TYPE_F)
    ai:SetStringIndexedNumber("Angle_AAA", 360)
    ai:SetStringIndexedNumber("Odds_Guard_AAA", 0)
    ai:SetStringIndexedNumber("Odds_NoAct_AAA", 0)
    ai:SetStringIndexedNumber("Odds_BackAndSide_AAA", 0)
    ai:SetStringIndexedNumber("Odds_Back_AAA", 0)
    ai:SetStringIndexedNumber("Odds_Backstep_AAA", 0)
    ai:SetStringIndexedNumber("Odds_Sidestep_AAA", 0)
    ai:SetStringIndexedNumber("Odds_BitWait_AAA", 0)
    ai:SetStringIndexedNumber("Odds_BsAndSide_AAA", 0)
    ai:SetStringIndexedNumber("Odds_BsAndSs_AAA", 0)
    ai:SetStringIndexedNumber("DistMin_Inter_AAA", -999)
    ai:SetStringIndexedNumber("DistMax_Inter_AAA", 999)
    ai:SetStringIndexedNumber("BaseAng_Inter_AAA", 0)
    ai:SetStringIndexedNumber("Ang_Inter_AAA", 360)
    ai:SetStringIndexedNumber("BackAndSide_BackLife_AAA", 2)
    ai:SetStringIndexedNumber("BackAndSide_SideLife_AAA", ai:GetRandam_Float(2.5, 3.5))
    ai:SetStringIndexedNumber("BackLife_AAA", ai:GetRandam_Float(2, 3))
    ai:SetStringIndexedNumber("BsAndSide_SideLife_AAA", ai:GetRandam_Float(2.5, 3.5))
    ai:SetStringIndexedNumber("BackAndSide_BackDist_AAA", 1.5)
    ai:SetStringIndexedNumber("BackDist_AAA", ai:GetRandam_Float(2.5, 3.5))
    ai:SetStringIndexedNumber("BackAndSide_SideDir_AAA", ai:GetRandam_Int(45, 60))
    ai:SetStringIndexedNumber("BsAndSide_SideDir_AAA", ai:GetRandam_Int(45, 60))
end

function Update_Default_NoSubGoal(f12_arg0, f12_arg1, f12_arg2)
    if f12_arg2:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function GuardGoalSubFunc_Activate(ai, goal, f13_arg2)
    if 0 < f13_arg2 then
        ai:DoEzAction(goal, f13_arg2)
    end
end

function GuardGoalSubFunc_Update(ai, goal, dT, f14_arg3, f14_arg4)
    if 0 < dT then
        if goal:GetNumber(0) ~= 0 then
            return GOAL_RESULT_Failed
        elseif goal:GetNumber(1) ~= 0 then
            return f14_arg3
        end
    end
    if goal:GetLife() <= 0 then
        if f14_arg4 then
            return GOAL_RESULT_Success
        else
            return GOAL_RESULT_Failed
        end
    end
    return GOAL_RESULT_Continue
end

function GuardGoalSubFunc_Interrupt(ai, f15_arg1, f15_arg2, f15_arg3)
    if 0 < f15_arg2 then
        if ai:IsInterupt(INTERUPT_Damaged) then
            f15_arg1:SetNumber(0, 1)
        elseif ai:IsInterupt(INTERUPT_SuccessGuard) and f15_arg3 ~= GOAL_RESULT_Continue then
            f15_arg1:SetNumber(1, 1)
        end
    end
    return false
end

