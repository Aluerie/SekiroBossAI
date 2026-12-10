function CommonNPC_ChangeWepL1(f1_arg0, goal)
    local f1_local0 = f1_arg0:GetEquipWeaponIndex(ARM_L)
    if WEP_Primary ~= f1_local0 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_L1, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepR1(f2_arg0, goal)
    local f2_local0 = f2_arg0:GetEquipWeaponIndex(ARM_R)
    if WEP_Primary ~= f2_local0 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_R1, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepL2(f3_arg0, goal)
    local f3_local0 = f3_arg0:GetEquipWeaponIndex(ARM_L)
    if WEP_Secondary ~= f3_local0 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_L2, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_ChangeWepR2(f4_arg0, goal)
    local f4_local0 = f4_arg0:GetEquipWeaponIndex(ARM_R)
    if WEP_Secondary ~= f4_local0 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_ChangeWep_R2, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_SwitchBothHandMode(f5_arg0, goal)
    if not f5_arg0:IsBothHandMode(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_SwitchWep, TARGET_NONE, DIST_None)
    end
end

function CommonNPC_SwitchOneHandMode(f6_arg0, goal)
    if f6_arg0:IsBothHandMode(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_SwitchWep, TARGET_NONE, DIST_None)
    end
end

function NPC_Approach_Act(ai, goal, stopDist, f7_arg3, f7_arg4)
    ai:EndDash()
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f7_arg4 then
        guardStateId = 4
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if f7_arg3 <= distanceEnemy then
        ai:StartDash()
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, false, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, stopDist, TARGET_SELF, false, guardStateId)
    end
end

function NPC_KATATE_Switch(f8_arg0, goal)
    if f8_arg0:IsBothHandMode(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_NonspinningComboAttack, 10, NPC_ATK_SwitchWep, TARGET_ENE_0, DIST_None, 0)
    end
end

function NPC_RYOUTE_Switch(f9_arg0, goal)
    if not f9_arg0:IsBothHandMode(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_NonspinningComboAttack, 10, NPC_ATK_SwitchWep, TARGET_ENE_0, DIST_None, 0)
    end
end

function Damaged_StepCount_NPCPlayer(ai, goal, f10_arg2, f10_arg3, f10_arg4, animationId, f10_arg6, f10_arg7, f10_arg8)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy < f10_arg2 and random <= f10_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f10_arg6 then
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepB, TARGET_ENE_0, DIST_None, 0)
        elseif random_2 <= f10_arg6 + f10_arg7 then
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepL, TARGET_ENE_0, DIST_None, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepR, TARGET_ENE_0, DIST_None, 0)
        end
        if random_3 <= f10_arg4 then
            goal:AddSubGoal(GOAL_COMMON_ComboAttack, 10, animationId, TARGET_ENE_0, DIST_Middle, 0)
        end
        return true
    end
end

function FindAttack_Step_NPCPlayer(ai, goal, f11_arg2, f11_arg3, f11_arg4, f11_arg5, f11_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f11_arg2 and random <= f11_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f11_arg4 then
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepB, TARGET_ENE_0, DIST_None, 0)
        elseif random_2 <= f11_arg4 + f11_arg5 then
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepL, TARGET_ENE_0, DIST_None, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, NPC_ATK_StepR, TARGET_ENE_0, DIST_None, 0)
        end
        return true
    end
end

function FindAttack_Act(ai, f12_arg1, f12_arg2, f12_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f12_arg2 and random <= f12_arg3 then
        f12_arg1:ClearSubGoal()
        return true
    end
    return false
end

function FindAttack_Step(ai, goal, f13_arg2, f13_arg3, f13_arg4, f13_arg5, f13_arg6, f13_arg7)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f13_local3 = GET_PARAM_IF_NIL_DEF(f13_arg4, 50)
    local f13_local4 = GET_PARAM_IF_NIL_DEF(f13_arg5, 25)
    local f13_local5 = GET_PARAM_IF_NIL_DEF(f13_arg6, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f13_arg7, 3)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f13_arg2 and random <= f13_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f13_local3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
        elseif random_2 <= f13_local3 + f13_local4 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
        end
        return true
    end
end

function FindAttack_Guard(ai, goal, f14_arg2, f14_arg3, f14_arg4, f14_arg5, f14_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f14_local3 = GET_PARAM_IF_NIL_DEF(f14_arg4, 40)
    local goalLife = GET_PARAM_IF_NIL_DEF(f14_arg5, 4)
    local stopDist = GET_PARAM_IF_NIL_DEF(f14_arg6, 3)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f14_arg2 and random <= f14_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f14_local3 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
        else
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, 9910)
        end
        return true
    end
end

function FindAttack_Step_or_Guard(ai, goal, f15_arg2, f15_arg3, f15_arg4, f15_arg5, f15_arg6, f15_arg7, f15_arg8, f15_arg9, f15_arg10, f15_arg11)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local f15_local4 = GET_PARAM_IF_NIL_DEF(f15_arg5, 50)
    local f15_local5 = GET_PARAM_IF_NIL_DEF(f15_arg6, 25)
    local f15_local6 = GET_PARAM_IF_NIL_DEF(f15_arg7, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f15_arg8, 3)
    local f15_local8 = GET_PARAM_IF_NIL_DEF(f15_arg9, 40)
    local goalLife = GET_PARAM_IF_NIL_DEF(f15_arg10, 4)
    local stopDist = GET_PARAM_IF_NIL_DEF(f15_arg11, 3)
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f15_arg2 and random <= f15_arg3 then
        if random_2 <= f15_arg4 then
            goal:ClearSubGoal()
            if random_3 <= f15_local4 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
            elseif random_3 <= f15_local4 + f15_local5 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
            end
            return true
        else
            goal:ClearSubGoal()
            if random_3 <= f15_local8 then
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
            else
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
                goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, 9910)
            end
            return true
        end
    end
end

function Damaged_Act(ai, f16_arg1, f16_arg2, f16_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy < f16_arg2 and random <= f16_arg3 then
        f16_arg1:ClearSubGoal()
        return true
    end
    return false
end

function Damaged_Guard(ai, goal, f17_arg2, f17_arg3, f17_arg4, f17_arg5, f17_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f17_local3 = GET_PARAM_IF_NIL_DEF(f17_arg4, 40)
    local goalLife = GET_PARAM_IF_NIL_DEF(f17_arg5, 4)
    local stopDist = GET_PARAM_IF_NIL_DEF(f17_arg6, 3)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy <= f17_arg2 and random <= f17_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f17_local3 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
        else
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, 9910)
        end
        return true
    end
end

function Damaged_Step(ai, goal, f18_arg2, f18_arg3, f18_arg4, f18_arg5, f18_arg6, f18_arg7)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f18_local3 = GET_PARAM_IF_NIL_DEF(f18_arg4, 50)
    local f18_local4 = GET_PARAM_IF_NIL_DEF(f18_arg5, 25)
    local f18_local5 = GET_PARAM_IF_NIL_DEF(f18_arg6, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f18_arg7, 3)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy <= f18_arg2 and random <= f18_arg3 then
        goal:ClearSubGoal()
        if random_2 <= f18_local3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
        elseif random_2 <= f18_local3 + f18_local4 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
        end
        return true
    end
end

function Damaged_Step_or_Guard(ai, goal, f19_arg2, f19_arg3, f19_arg4, f19_arg5, f19_arg6, f19_arg7, f19_arg8, f19_arg9, f19_arg10, f19_arg11)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local f19_local4 = GET_PARAM_IF_NIL_DEF(f19_arg5, 50)
    local f19_local5 = GET_PARAM_IF_NIL_DEF(f19_arg6, 25)
    local f19_local6 = GET_PARAM_IF_NIL_DEF(f19_arg7, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f19_arg8, 3)
    local f19_local8 = GET_PARAM_IF_NIL_DEF(f19_arg9, 40)
    local goalLife = GET_PARAM_IF_NIL_DEF(f19_arg10, 4)
    local stopDist = GET_PARAM_IF_NIL_DEF(f19_arg11, 3)
    if ai:IsInterupt(INTERUPT_Damaged) and distanceEnemy <= f19_arg2 and random <= f19_arg3 then
        if random_2 <= f19_arg4 then
            goal:ClearSubGoal()
            if random_3 <= f19_local4 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
            elseif random_3 <= f19_local4 + f19_local5 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
            end
            return true
        else
            goal:ClearSubGoal()
            if random_3 <= f19_local8 then
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
            else
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, 9910)
                goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, 9910)
            end
            return true
        end
    end
end

function GuardBreak_Act(ai, f20_arg1, f20_arg2, f20_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_GuardBreak) and distanceEnemy <= f20_arg2 and random <= f20_arg3 then
        f20_arg1:ClearSubGoal()
        return true
    end
    return false
end

function GuardBreak_Attack(ai, goal, f21_arg2, f21_arg3, animationId)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_GuardBreak) and distanceEnemy <= f21_arg2 and random <= f21_arg3 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_Middle, 0)
        return true
    end
    return false
end

function MissSwing_Int(ai, f22_arg1, f22_arg2, f22_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_MissSwing) and distanceEnemy <= f22_arg2 and random <= f22_arg3 then
        f22_arg1:ClearSubGoal()
        return true
    end
    return false
end

function MissSwing_Attack(ai, goal, f23_arg2, f23_arg3, animationId)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_MissSwing) and distanceEnemy <= f23_arg2 and random <= f23_arg3 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_Middle, 0)
        return true
    end
    return false
end

function UseItem_Act(ai, f24_arg1, f24_arg2, f24_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_UseItem) and distanceEnemy <= f24_arg2 and random <= f24_arg3 then
        f24_arg1:ClearSubGoal()
        return true
    end
    return false
end

function Shoot_1kind(ai, f25_arg1, f25_arg2, f25_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local f25_local2 = GET_PARAM_IF_NIL_DEF(bkStepPer, 50)
    local f25_local3 = GET_PARAM_IF_NIL_DEF(leftStepPer, 25)
    local f25_local4 = GET_PARAM_IF_NIL_DEF(rightStepPer, 25)
    local f25_local5 = GET_PARAM_IF_NIL_DEF(safetyDist, 3)
    if ai:IsInterupt(INTERUPT_Shoot) and distanceEnemy <= f25_arg2 and random <= f25_arg3 then
        f25_arg1:ClearSubGoal()
        return true
    end
    return false
end

function Shoot_2dist(ai, f26_arg1, f26_arg2, f26_arg3, f26_arg4, f26_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Shoot) then
        if distanceEnemy <= f26_arg2 then
            if random <= f26_arg4 then
                f26_arg1:ClearSubGoal()
                return 1
            end
        elseif distanceEnemy <= f26_arg3 then
            if random <= f26_arg5 then
                f26_arg1:ClearSubGoal()
                return 2
            end
        else
            return 0
        end
    end
    return 0
end

function MissSwingSelf_Step(ai, goal, f27_arg2, f27_arg3, f27_arg4, f27_arg5, f27_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f27_local3 = GET_PARAM_IF_NIL_DEF(f27_arg3, 50)
    local f27_local4 = GET_PARAM_IF_NIL_DEF(f27_arg4, 25)
    local f27_local5 = GET_PARAM_IF_NIL_DEF(f27_arg5, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f27_arg6, 3)
    if ai:IsInterupt(INTERUPT_MissSwingSelf) and random <= f27_arg2 then
        goal:ClearSubGoal()
        if random_2 <= f27_local3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
        elseif random_2 <= f27_local3 + f27_local4 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
        end
        return true
    end
end

function RebByOpGuard_Step(ai, goal, f28_arg2, f28_arg3, f28_arg4, f28_arg5, f28_arg6)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f28_local3 = GET_PARAM_IF_NIL_DEF(f28_arg3, 50)
    local f28_local4 = GET_PARAM_IF_NIL_DEF(f28_arg4, 25)
    local f28_local5 = GET_PARAM_IF_NIL_DEF(f28_arg5, 25)
    local distSpaceCheck = GET_PARAM_IF_NIL_DEF(f28_arg6, 3)
    if ai:IsInterupt(INTERUPT_ReboundByOpponentGuard) and random <= f28_arg2 then
        goal:ClearSubGoal()
        if random_2 <= f28_local3 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, distSpaceCheck)
        elseif random_2 <= f28_local3 + f28_local4 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 702, TARGET_ENE_0, 0, AI_DIR_TYPE_L, distSpaceCheck)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 703, TARGET_ENE_0, 0, AI_DIR_TYPE_R, distSpaceCheck)
        end
        return true
    end
end

function SuccessGuard_Act(ai, f29_arg1, f29_arg2, f29_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_SuccessGuard) and distanceEnemy <= f29_arg2 and random <= f29_arg3 then
        f29_arg1:ClearSubGoal()
        return true
    end
    return false
end

function SuccessGuard_Attack(ai, goal, f30_arg2, f30_arg3, animationId)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_SuccessGuard) and distanceEnemy <= f30_arg2 and random <= f30_arg3 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_Middle, 0)
        return true
    end
    return false
end

function FarDamaged_Act(ai, f31_arg1, f31_arg2, f31_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Damaged) and f31_arg2 <= distanceEnemy and random <= f31_arg3 then
        f31_arg1:ClearSubGoal()
        return true
    end
    return false
end

function MissSwing_Act(ai, f32_arg1, f32_arg2, f32_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_MissSwing) and distanceEnemy <= f32_arg2 and random <= f32_arg3 then
        f32_arg1:ClearSubGoal()
        return true
    end
    return false
end

function FindGuardBreak_Act(ai, f33_arg1, f33_arg2, f33_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_GuardBreak) and distanceEnemy <= f33_arg2 and random <= f33_arg3 then
        f33_arg1:ClearSubGoal()
        return true
    end
    return false
end

function FindGuardFinish_Act(ai, f34_arg1, f34_arg2, f34_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_GuardFinish) and distanceEnemy <= f34_arg2 and random <= f34_arg3 then
        f34_arg1:ClearSubGoal()
        return true
    end
    return false
end

function FindShoot_Act(ai, f35_arg1, f35_arg2, f35_arg3, f35_arg4, f35_arg5, f35_arg6, f35_arg7)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInterupt(INTERUPT_Shoot) then
        if distanceEnemy <= f35_arg5 and random <= f35_arg2 then
            f35_arg1:ClearSubGoal()
            return 1
        elseif distanceEnemy <= f35_arg6 and random <= f35_arg3 then
            f35_arg1:ClearSubGoal()
            return 2
        elseif distanceEnemy <= f35_arg7 and random <= f35_arg4 then
            f35_arg1:ClearSubGoal()
            return 3
        else
            f35_arg1:ClearSubGoal()
            return 0
        end
    end
    return 0
end

function BusyApproach_Act(ai, goal, stopDist, f36_arg3, f36_arg4)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f36_arg4 then
        guardStateId = 9910
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if f36_arg3 <= distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, false, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 2, TARGET_ENE_0, stopDist, TARGET_SELF, true, guardStateId)
    end
end

function Approach_and_Attack_Act(ai, goal, stopDist, f37_arg3, f37_arg4, animationId, successDist, f37_arg7, f37_arg8)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f37_arg3 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f37_arg4 then
        guardStateId = 9910
    end
    local turnTime = GET_PARAM_IF_NIL_DEF(f37_arg7, 1.5)
    local turnFaceAngle = GET_PARAM_IF_NIL_DEF(f37_arg8, 20)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle)
end

function KeepDist_and_Attack_Act(ai, goal, minDist, maxDist, f38_arg4, f38_arg5, animationId, successDistance)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f38_arg4 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f38_arg5 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_KeepDist, 10, TARGET_ENE_0, minDist, maxDist, TARGET_ENE_0, walk, guardStateId)
    goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, successDistance, 0)
end

function Approach_and_GuardBreak_Act(ai, goal, stopDist, f39_arg3, f39_arg4, animationId, successDist, animationId_2, successDist_2)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f39_arg3 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f39_arg4 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
    goal:AddSubGoal(GOAL_COMMON_GuardBreakAttack, 10, animationId, TARGET_ENE_0, successDist, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, successDist_2, 0)
end

function GetWellSpace_Act(ai, goal, f40_arg2, f40_arg3, f40_arg4, f40_arg5, f40_arg6, f40_arg7)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f40_arg2 then
        guardStateId = 9910
    end
    local random_2 = ai:GetRandam_Int(1, 100)
    local right = ai:GetRandam_Int(0, 1)
    local f40_local4 = ai:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L + right, TARGET_ENE_0, 2)
    if random_2 <= f40_arg3 then
    elseif random_2 <= f40_arg3 + f40_arg4 and f40_local4 < 2 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 2, TARGET_ENE_0, true, guardStateId)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, guardStateId)
    elseif random_2 <= f40_arg3 + f40_arg4 + f40_arg5 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 3, TARGET_ENE_0, true, guardStateId)
    elseif random_2 <= f40_arg3 + f40_arg4 + f40_arg5 + f40_arg6 then
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.5, 1), 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 701, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 4)
    end
end

function GetWellSpace_Act_IncludeSidestep(ai, goal, f41_arg2, f41_arg3, f41_arg4, f41_arg5, f41_arg6, f41_arg7, f41_arg8)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f41_arg2 then
        guardStateId = 9910
    end
    local random_2 = ai:GetRandam_Int(1, 100)
    local right = ai:GetRandam_Int(0, 1)
    local f41_local4 = ai:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L + right, TARGET_ENE_0, 2)
    if random_2 <= f41_arg3 then
    elseif random_2 <= f41_arg3 + f41_arg4 and f41_local4 < 2 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 2, TARGET_ENE_0, true, guardStateId)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, guardStateId)
    elseif random_2 <= f41_arg3 + f41_arg4 + f41_arg5 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 2.5, TARGET_ENE_0, 3, TARGET_ENE_0, true, guardStateId)
    elseif random_2 <= f41_arg3 + f41_arg4 + f41_arg5 + f41_arg6 then
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.5, 1), 0, 0, 0, 0)
    elseif random_2 <= f41_arg3 + f41_arg4 + f41_arg5 + f41_arg6 + f41_arg7 then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6001, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 4)
    else
        local random_3 = ai:GetRandam_Int(1, 100)
        if random_3 <= 50 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6002, TARGET_ENE_0, 0, AI_DIR_TYPE_L, 4)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 5, 6003, TARGET_ENE_0, 0, AI_DIR_TYPE_R, 4)
        end
    end
end

function Shoot_Act(f42_arg0, goal, animationId, animationId_2, f42_arg4)
    if f42_arg4 == 1 then
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_None, 0)
    elseif f42_arg4 >= 2 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttack, 10, animationId, TARGET_ENE_0, DIST_None, 0)
        if f42_arg4 >= 3 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, DIST_None, 0)
            if f42_arg4 >= 4 then
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, DIST_None, 0)
                if f42_arg4 >= 5 then
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, DIST_None, 0)
                end
            end
        end
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, DIST_None, 0)
    end
end

function Approach_Act(ai, goal, stopDist, f43_arg3, f43_arg4, goalLife)
    if goalLife == nil then
        goalLife = 10
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f43_arg3 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f43_arg4 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, guardStateId)
end

function Approach_or_Leave_Act(ai, goal, stopDist, stopDist_2, f44_arg4, f44_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if f44_arg4 ~= -1 and f44_arg4 <= distanceEnemy then
        walk = false
    end
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f44_arg5 then
        guardStateId = 9910
    end
    if stopDist <= distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, stopDist_2, TARGET_SELF, walk, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId)
    end
end

function Watching_Parry_Chance_Act(ai, goal)
    FirstDist = ai:GetRandam_Float(2, 4)
    SecondDist = ai:GetRandam_Float(2, 4)
    goal:AddSubGoal(GOAL_COMMON_KeepDist, 5, TARGET_ENE_0, FirstDist, FirstDist + 0.5, TARGET_ENE_0, true, 9920)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(3, 5), TARGET_ENE_0, ai:GetRandam_Int(0, 1), 180, true, true, 9920)
    goal:AddSubGoal(GOAL_COMMON_KeepDist, 5, TARGET_ENE_0, SecondDist, SecondDist + 0.5, TARGET_ENE_0, true, 9920)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(3, 5), TARGET_ENE_0, ai:GetRandam_Int(0, 1), 180, true, true, 9920)
end

function Parry_Act(ai, goal, f46_arg2, f46_arg3, f46_arg4, f46_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        if distanceEnemy <= f46_arg2 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, f46_arg3) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Parry, 1.25, 4000, TARGET_SELF, 0)
            return true
        end
    elseif ai:IsInterupt(INTERUPT_SuccessParry) and distanceEnemy <= f46_arg4 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, f46_arg5) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
        local goalLife = ai:GetRandam_Float(0.3, 0.6)
        goal:AddSubGoal(GOAL_COMMON_Wait, goalLife, TARGET_ENE_0)
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, 3110, TARGET_ENE_0, 3, 0)
        return true
    end
end

function ObserveAreaForBackstab(f47_arg0, f47_arg1, f47_arg2, f47_arg3, f47_arg4)
    f47_arg0:AddObserveArea(f47_arg2, TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_B, f47_arg4, f47_arg3)
end

function Backstab_Act(ai, goal, f48_arg2, stopDist, f48_arg4, f48_arg5)
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsThrowing() == false and ai:IsFinishTimer(f48_arg4) == true and ai:IsInsideObserve(f48_arg2) then
        ai:SetTimer(f48_arg4, f48_arg5)
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
        goal:AddSubGoal(GOAL_COMMON_Attack, 10, 3110, TARGET_ENE_0, 3, 0)
        return true
    end
end

function Torimaki_Act(ai, goal, f49_arg2)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f49_arg2 then
        guardStateId = 9910
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy >= 15 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 4.5, TARGET_SELF, true, -1)
    elseif distanceEnemy >= 6 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 4.5, TARGET_SELF, true, -1)
    elseif distanceEnemy >= 3 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 4, TARGET_ENE_0, true, guardStateId)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
end

function Kankyaku_Act(ai, goal, f50_arg2)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if random <= f50_arg2 then
        guardStateId = 9910
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy >= 15 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 6.5, TARGET_SELF, true, -1)
    elseif distanceEnemy >= 8 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, TARGET_ENE_0, 6.5, TARGET_SELF, true, -1)
    elseif distanceEnemy >= 4 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, 6, TARGET_ENE_0, true, guardStateId)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, guardStateId)
end

function ClearTableParam(f51_arg0, f51_arg1)
    local f51_local0 = 50
    local f51_local1 = 1
    for f51_local2 = 1, f51_local0, 1 do
        f51_arg0[f51_local2] = 0
        f51_arg1[f51_local2] = {}
    end

end

function SelectOddsIndex(ai, f52_arg1)
    local f52_local0 = table.getn(f52_arg1)
    local f52_local1 = 0
    for f52_local2 = 1, f52_local0, 1 do
        f52_local1 = f52_local1 + f52_arg1[f52_local2]
    end
    local random = ai:GetRandam_Int(0, f52_local1 - 1)
    for f52_local3 = 1, f52_local0, 1 do
        local f52_local6 = f52_arg1[f52_local3]
        if random < f52_local6 then
            return f52_local3
        end
        random = random - f52_local6
    end
    return -1


end

function SelectFunc(ai, weightArray, f53_arg2)
    local selectedIndex = SelectOddsIndex(ai, weightArray)
    if selectedIndex < 1 then
        return nil
    end
    return f53_arg2[selectedIndex]
end

function SelectGoalFunc(f54_arg0, f54_arg1, f54_arg2)
    local f54_local0 = _GetGoalActFuncTable(f54_arg0)
    return SelectFunc(f54_arg1, f54_arg2, f54_local0)
end

function CallAttackAndAfterFunc(f55_arg0, ai, f55_arg2, weightArray, f55_arg4, f55_arg5)
    local selectedIndex = SelectOddsIndex(ai, weightArray)
    local f55_local1 = 0
    if selectedIndex >= 1 then
        local f55_local2 = _GetGoalActFuncTable(f55_arg0)
        local f55_local3 = nil
        if f55_arg4 ~= nil then
            f55_local3 = f55_arg4[selectedIndex]
        end
        f55_local1 = f55_local2[selectedIndex](f55_arg0, ai, f55_arg2, f55_local3)
    end
    local random = ai:GetRandam_Int(1, 100)
    if random <= f55_local1 then
        if f55_arg0.ActAfter ~= nil then
            f55_arg0.ActAfter(f55_arg0, ai, f55_arg2, f55_arg5)
        else
            HumanCommon_ActAfter_AdjustSpace(ai, f55_arg2, f55_arg5)
        end
    end
end

function _GetGoalActFuncTable(f56_arg0)
    return {f56_arg0.Act01, f56_arg0.Act02, f56_arg0.Act03, f56_arg0.Act04, f56_arg0.Act05, f56_arg0.Act06, f56_arg0.Act07, f56_arg0.Act08, f56_arg0.Act09, f56_arg0.Act10, f56_arg0.Act11, f56_arg0.Act12, f56_arg0.Act13, f56_arg0.Act14, f56_arg0.Act15, f56_arg0.Act16, f56_arg0.Act17, f56_arg0.Act18, f56_arg0.Act19, f56_arg0.Act20}
end

function GetTargetAngle(f57_arg0, f57_arg1)
    if f57_arg0:IsInsideTarget(f57_arg1, AI_DIR_TYPE_F, 90) then
        if f57_arg0:IsInsideTarget(f57_arg1, AI_DIR_TYPE_F, 90) then
            return TARGET_ANGLE_FRONT
        elseif f57_arg0:IsInsideTarget(f57_arg1, AI_DIR_TYPE_L, 180) then
            return TARGET_ANGLE_LEFT
        else
            return TARGET_ANGLE_RIGHT
        end
    end
    if f57_arg0:IsInsideTarget(f57_arg1, AI_DIR_TYPE_L, 90) then
        return TARGET_ANGLE_LEFT
    elseif f57_arg0:IsInsideTarget(f57_arg1, AI_DIR_TYPE_R, 90) then
        return TARGET_ANGLE_RIGHT
    else
        return TARGET_ANGLE_BACK
    end
end

