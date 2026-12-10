function GetKengekiSpecialEffect(f1_arg0, f1_arg1, f1_arg2)
    if f1_arg2 == 200200 or f1_arg2 == 200201 or f1_arg2 == 200205 or f1_arg2 == 200206 or f1_arg2 == 200210 or f1_arg2 == 200211 or f1_arg2 == 200215 or f1_arg2 == 200216 or f1_arg2 == 200225 or f1_arg2 == 200226 or f1_arg2 == 200227 or f1_arg2 == 200228 or f1_arg2 == 200229 then
        return true
    end
    return false
end

function ReturnKengekiSpecialEffect(ai)
    if ai:HasSpecialEffectId(TARGET_SELF, 200200) then
        return 200200
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200201) then
        return 200201
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200205) then
        return 200205
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200206) then
        return 200206
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200210) then
        return 200210
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200211) then
        return 200211
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200215) then
        return 200215
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200216) then
        return 200216
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200225) then
        return 200225
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200226) then
        return 200226
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200227) then
        return 200227
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200228) then
        return 200228
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200229) then
        return 200229
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200300) then
        return 200300
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200301) then
        return 200301
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200305) then
        return 200305
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200306) then
        return 200306
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200400) then
        return 200400
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200401) then
        return 200401
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200405) then
        return 200405
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200406) then
        return 200406
    end
    return 0
end

function Check_KugutsuActState(ai)
    local f3_local0 = false
    if ai:HasSpecialEffectId(TARGET_SELF, 220020) and ai:IsFindState() == false and ai:IsBattleState() == false then
        f3_local0 = true
    end
    return f3_local0
end

function YousumiAct_TopGoal(ai, goal, f4_arg2, f4_arg3, f4_arg4)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    local stopDist = 1
    local f4_local3 = 30
    local stopDist_2 = distanceYEnemy / math.sin(math.rad(f4_arg3))
    local stopDist_3 = distanceYEnemy / math.sin(math.rad(f4_arg4))
    local random = ai:GetRandam_Int(0, 1)
    local f4_local7 = true
    ai:SetNumber(10, random)
    local turnTarget = TARGET_ENE_0
    if ai:GetCurrTargetType() == AI_TARGET_TYPE__MEMORY_ENEMY then
        turnTarget = TARGET_SELF
    end
    if ai:GetStringIndexedNumber("Reach_EndOnFailedPath") == 1 then
        ai:SetStringIndexedNumber("Reach_EndOnFailedPath", 0)
        return true
    elseif distanceEnemy <= stopDist then
        if SpaceCheck(ai, goal, 180, 1) == true then
            ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, stopDist, turnTarget, true, -1)
            f4_local7 = false
        end
    elseif f4_local3 <= distanceEnemy then
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 1.5, TARGET_ENE_0, f4_local3 - 0.5, TARGET_SELF, false, -1)
        f4_local7 = false
    elseif distanceYEnemy > 0 then
        if stopDist_2 <= stopDist then
            stopDist_2 = stopDist
        end
        if f4_local3 <= stopDist_3 then
            stopDist_3 = f4_local3
        end
        if stopDist_3 <= distanceEnemy then
            if distanceEnemy - stopDist_3 >= 5 and f4_arg2 == false then
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 1.5, TARGET_ENE_0, stopDist_3, TARGET_SELF, false, -1)
                f4_local7 = false
            else
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, stopDist_3, TARGET_SELF, true, -1)
                f4_local7 = false
            end
        elseif distanceEnemy <= stopDist_2 then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
                if SpaceCheck(ai, goal, 180, 0.5) == true then
                    ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, stopDist_2, turnTarget, true, -1)
                    f4_local7 = false
                end
            elseif SpaceCheck(ai, goal, 0, 0.5) == true then
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, stopDist_2, turnTarget, true, -1)
                f4_local7 = false
            else
                ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 0, 0, 0, 0)
            end
        elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 0, 0, 0, 0)
        end
    else
        local moveTarget = TARGET_ENE_0
        if ai:CheckDoesExistPathWithSetPoint(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
            moveTarget = POINT_UnreachTerminate
        end
        if SpaceCheck(ai, goal, 0, 4) == true and f4_arg2 == false then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 1.5, moveTarget, 0.5, TARGET_SELF, false, -1)
            f4_local7 = false
        elseif SpaceCheck(ai, goal, 0, 3) == true then
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 3, moveTarget, 0.5, TARGET_SELF, true, -1)
            f4_local7 = false
        elseif SpaceCheck(ai, goal, 0, 0.5) == false then
            ai:AddTopGoal(GOAL_COMMON_LeaveTarget, 2, moveTarget, 50, turnTarget, true, -1)
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 0, 0, 0, 0)
            f4_local7 = false
        end
    end
    return f4_local7
end

function YousumiAct_SubGoal(f5_arg0, goal, f5_arg2, f5_arg3, f5_arg4, f5_arg5)
    goal:AddSubGoal(GOAL_COMMON_YousumiAct, 10, f5_arg2, f5_arg3, f5_arg4, f5_arg5)
    return true
end

function TorimakiAct(ai, goal, stopDist, f6_arg3, f6_arg4)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = ai:GetRandam_Float(1, 2)
    local goalLife_2 = 1.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = 0
    local random = ai:GetRandam_Int(1, 100)
    local walk = true
    local random_2 = ai:GetRandam_Float(-1, 1)
    if stopDist == nil or stopDist == -1 then
        stopDist = 6
    end
    if f6_arg3 == nil or f6_arg3 == -1 then
        f6_arg3 = 10
    end
    if f6_arg4 == nil then
        f6_arg4 = false
    end
    if stopDist ~= 0 and distanceEnemy <= stopDist - 2 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife_2, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId)
    elseif stopDist ~= 0 and stopDist + 2 <= distanceEnemy then
        if not f6_arg4 and stopDist + 3 <= distanceEnemy then
            walk = false
        end
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, stopDist + random_2, TARGET_SELF, walk, -1)
    elseif f6_arg3 ~= nil and random <= f6_arg3 then
        return true
    elseif SpaceCheck(ai, goal, 90, 1) == true or SpaceCheck(ai, goal, -90, 1) == true then
        right = GetDirection_Sideway(ai)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    elseif SpaceCheck(ai, goal, 180, 1) == true then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife_2, TARGET_ENE_0, 999, TARGET_ENE_0, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
    end
    return false
end

function KankyakuAct(f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4)
    if f7_arg2 == nil or f7_arg2 == -1 then
        f7_arg2 = 10
    end
    if f7_arg3 == nil or f7_arg3 == -1 then
        f7_arg3 = 0
    end
    return TorimakiAct(f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4)
end

function Common_ActivateAct(ai, goal, f8_arg2, f8_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = ai:GetRandam_Float(1, 2)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = 0
    if f8_arg2 == nil then
        f8_arg2 = 0
    end
    if f8_arg3 == nil then
        f8_arg3 = 0
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110060) then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 45, -1, GOAL_RESULT_Success, true)
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110015) and ai:GetStringIndexedNumber("Steped") ~= 1 then
        if f8_arg2 == 0 and SpaceCheck(ai, goal, 180, ai:GetStringIndexedNumber("Dist_Step_Small")) == true then
            if (f8_arg3 == 0 or f8_arg3 == 2) and SpaceCheck(ai, goal, 180, ai:GetStringIndexedNumber("Dist_Step_Large")) == true then
                if f8_arg3 == 0 and distanceEnemy > 4 or f8_arg3 == 1 then
                    goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                else
                    goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5211, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                end
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            end
            ai:SetStringIndexedNumber("Steped", 1)
        elseif f8_arg2 <= 1 and (SpaceCheck(ai, goal, 90, 1) == true or SpaceCheck(ai, goal, -90, 1) == true) then
            right = GetDirection_Sideway(ai)
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
        else
            goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
        end
    elseif f8_arg2 <= 1 and (ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_REVIVAL_AFTER_1) or ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_REVIVAL_AFTER_2)) then
        KankyakuAct(ai, goal, 0)
    elseif f8_arg2 <= 1 and ai:HasSpecialEffectId(TARGET_ENE_0, 110030) then
        KankyakuAct(ai, goal, 0)
    else
        ai:SetStringIndexedNumber("Steped", 0)
        return false
    end
    return true
end

function GetDirection_Sideway(ai)
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                return 1
            else
                return 0
            end
        else
            return 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        return 1
    else
        return 0
    end
end

function Get_ConsecutiveGuardCount(f10_arg0)
    local f10_local0 = 0
    if f10_arg0:IsFinishTimer(13) then
        f10_local0 = 0
    else
        f10_local0 = f10_arg0:GetStringIndexedNumber("ConsecutiveGuardCount")
    end
    return f10_local0
end

function Set_ConsecutiveGuardCount(f11_arg0, f11_arg1)
    if f11_arg1 == 200215 or f11_arg1 == 200216 then
        if f11_arg0:IsFinishTimer(13) then
            f11_arg0:SetStringIndexedNumber("ConsecutiveGuardCount", 1)
        else
            f11_arg0:SetStringIndexedNumber("ConsecutiveGuardCount", f11_arg0:GetStringIndexedNumber("ConsecutiveGuardCount") + 1)
        end
        f11_arg0:SetTimer(13, 1)
    elseif f11_arg1 == 200210 or f11_arg1 == 200211 then
        f11_arg0:SetStringIndexedNumber("ConsecutiveGuardCount", 0)
        f11_arg0:SetTimer(13, 0)
    end
end

function Set_ConsecutiveGuardCount_Interrupt(ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200250)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200210)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200211)
end

function JuzuReaction(ai, f13_arg1, f13_arg2, f13_arg3, f13_arg4)
    local animationId = f13_arg3
    local f13_local1 = 400600
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    if f13_arg4 ~= nil and random <= 50 then
        animationId = f13_arg4
    end
    if f13_arg2 == 0 then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_NONE, 9999, 0, 0, 0, 0):TimingSetTimer(AI_TIMER_TEKIMAWASHI_REACTION, 0, AI_TIMING_SET__ACTIVATE)
    else
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_NONE, 9999, 0, 0, 0, 0):TimingSetTimer(AI_TIMER_TEKIMAWASHI_REACTION, 0, AI_TIMING_SET__ACTIVATE)
    end
    return true
end

function SpaceCheck_SidewayMove(ai, goal, maxDistToWall)
    local f14_local0 = nil
    if SpaceCheck(ai, goal, -90, maxDistToWall) == true then
        if SpaceCheck(ai, goal, 90, maxDistToWall) == true then
            f14_local0 = 2
        else
            f14_local0 = 0
        end
    elseif SpaceCheck(ai, goal, 90, maxDistToWall) == true then
        f14_local0 = 1
    else
        f14_local0 = 3
    end
    return f14_local0
end

function Common_Parry(ai, goal, f15_arg2, f15_arg3, f15_arg4, f15_arg5)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f15_local1 = GetDist_Parry(ai)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local hasEffect109970 = ai:HasSpecialEffectId(TARGET_ENE_0, 109970)
    local hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH = ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_ATTACK_RUSH)
    local f15_local7 = -1
    if ai:HasSpecialEffectId(TARGET_SELF, 221000) then
        f15_local7 = 0
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221001) then
        f15_local7 = 1
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221002) then
        f15_local7 = 2
    end
    if ai:IsFinishTimer(AI_TIMER_PARRY_INTERVAL) == false then
        return false
    end
    if f15_local7 == -1 then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 220062) then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110450) or ai:HasSpecialEffectId(TARGET_ENE_0, 110501) or ai:HasSpecialEffectId(TARGET_ENE_0, 110500) then
        return false
    end
    ai:SetTimer(AI_TIMER_PARRY_INTERVAL, 0.1)
    if f15_arg2 == nil then
        f15_arg2 = 50
    end
    if f15_arg3 == nil then
        f15_arg3 = 0
    end
    if f15_arg4 == nil then
        f15_arg4 = 0
    end
    if f15_arg5 == nil then
        f15_arg5 = 3100
    end
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f15_local1) then
        if hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, f15_arg5, TARGET_ENE_0, 9999, 0)
            return true
        elseif hasEffect109970 then
            if ai:IsTargetGuard(TARGET_SELF) and ReturnKengekiSpecialEffect(ai) == false then
                return false
            else
                if f15_local7 == 2 then
                    return false
                elseif f15_local7 == 1 then
                    if random <= 50 then
                        goal:ClearSubGoal()
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                        return true
                    end
                elseif f15_local7 == 0 and random <= 100 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                    return true
                end
                return false
            end
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109980) and f15_arg4 ~= -1 and f15_local7 == 0 then
            if f15_arg4 == 1 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5211, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                return true
            end
        elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f15_arg2 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    elseif ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f15_local1 + 1) then
        if f15_arg4 ~= -1 and random_3 <= f15_arg3 then
            if f15_arg4 == 1 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5211, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                return true
            end
        else
            return false
        end
    else
        return false
    end
end

function GetDist_Parry(ai)
    local f16_local0 = PC_ATTACK_DIST_STAND
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110271) then
        f16_local0 = PC_ATTACK_DIST_TESSEN
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110231) then
        f16_local0 = PC_ATTACK_DIST_AXE
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110250) then
        f16_local0 = PC_ATTACK_DIST_KODACHI
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110291) then
        f16_local0 = PC_ATTACK_DIST_LANCE_1
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110292) then
        f16_local0 = PC_ATTACK_DIST_LANCE_2
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110290) then
        f16_local0 = PC_ATTACK_DIST_LANCE_TYPE1_CHARGE
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110293) then
        f16_local0 = PC_ATTACK_DIST_LANCE_TYPE2_CHARGE
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110400) then
        f16_local0 = PC_ATTACK_DIST_SPIN
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110410) then
        f16_local0 = PC_ATTACK_DIST_JUMP_FRONT
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110411) then
        f16_local0 = PC_ATTACK_DIST_JUMP_BACK
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110420) then
        f16_local0 = PC_ATTACK_DIST_MEN_1
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110421) then
        f16_local0 = PC_ATTACK_DIST_MEN_2
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110430) then
        f16_local0 = PC_ATTACK_DIST_KENSEI_IAI
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110440) then
        f16_local0 = PC_ATTACK_DIST_IAI
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110450) then
        f16_local0 = PC_ATTACK_DIST_INVISIBLE_IAI_1
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110451) then
        f16_local0 = PC_ATTACK_DIST_INVISIBLE_IAI_2
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110460) then
        f16_local0 = PC_ATTACK_DIST_HASSOU
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110470) then
        f16_local0 = PC_ATTACK_DIST_HUSHIGIRI_LV1
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110480) then
        f16_local0 = PC_ATTACK_DIST_KICK_RUSH
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110490) then
        f16_local0 = PC_ATTACK_DIST_PUNCHI
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110501) then
        f16_local0 = PC_ATTACK_DIST_GATOTSU
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109970) then
        f16_local0 = PC_ATTACK_DIST_THRUST
    end
    return f16_local0
end

function RankCheck_Parry(ai, f17_arg1, f17_arg2)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f17_local1 = PC_ATTACK_DIST_STAND
    if f17_arg2 == 0 and ai:HasSpecialEffectId(TARGET_ENE_0, 109970) then
        return false
    else
        return true
    end
end

function Interupt_Use_Item(ai, f18_arg1, f18_arg2)
    local f18_local0 = false
    if ai:IsInterupt(INTERUPT_UseItem) and ai:IsStartAttack() == false then
        if f18_arg1 ~= nil then
            if ai:IsFinishTimer(f18_arg1) then
                f18_local0 = true
                ai:SetTimer(f18_arg1, f18_arg2)
            end
        else
            f18_local0 = true
        end
    end
    return f18_local0
end

function Interupt_PC_Break(ai, f19_arg1, f19_arg2)
    local f19_local0 = false
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:GetSpecialEffectActivateInterruptType(0) == COMMON_SP_EFFECT_PC_BREAK and ai:IsStartAttack() == false then
        if f19_arg1 ~= nil then
            if ai:IsFinishTimer(f19_arg1) then
                f19_local0 = true
                ai:SetTimer(f19_arg1, f19_arg2)
            end
        else
            f19_local0 = true
        end
    end
    return f19_local0
end

function Check_ReachAttack(ai, f20_arg1)
    local f20_local0 = POSSIBLE_ATTACK
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    if ai:CheckDoesExistPathWithSetPoint(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
        if f20_arg1 < distanceEnemy then
            f20_local0 = UNREACH_ATTACK
        elseif distanceYEnemy >= 0 then
            f20_local0 = REACH_ATTACK_TARGET_HIGH_POSITION
        else
            f20_local0 = REACH_ATTACK_TARGET_LOW_POSITION
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109220) or ai:HasSpecialEffectId(TARGET_ENE_0, 109221) then
        if f20_arg1 < distanceEnemy then
            f20_local0 = UNREACH_ATTACK
        elseif distanceYEnemy >= 0 then
            f20_local0 = REACH_ATTACK_TARGET_HIGH_POSITION
        else
            f20_local0 = REACH_ATTACK_TARGET_LOW_POSITION
        end
    end
    return f20_local0
end

