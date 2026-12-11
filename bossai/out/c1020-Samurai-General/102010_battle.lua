RegisterTableGoal(GOAL_SamuraiTaisho_102010_Battle, "GOAL_SamuraiTaisho_102010_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_SamuraiTaisho_102010_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    if ai:GetNumber(1) > 0 then
        ai:SetStringIndexedNumber("FirstAttackFlag", 1)
    end
    Set_ConsecutiveGuardCount_Interrupt(ai)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f2_local5 = Check_ReachAttack(ai, 0)
    local f2_local6 = ai:GetNinsatsuNum()
    if Common_ActivateAct(ai, goal) then
    elseif f2_local5 ~= POSSIBLE_ATTACK then
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            probabilities[27] = 100
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            probabilities[27] = 100
        elseif f2_local5 == UNREACH_ATTACK then
            probabilities[27] = 100
        elseif f2_local5 == REACH_ATTACK_TARGET_HIGH_POSITION then
            probabilities[1] = 100
            probabilities[4] = 100
        elseif f2_local5 == REACH_ATTACK_TARGET_LOW_POSITION then
            probabilities[1] = 100
        else
            probabilities[27] = 100
        end
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        KankyakuAct(ai, goal)
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        TorimakiAct(ai, goal, -1, 0)
    elseif ai:GetNumber(2) == 0 and f2_local6 == 2 then
        probabilities[1] = 100
    elseif ai:GetNumber(3) == 0 and f2_local6 == 1 then
        probabilities[1] = 100
    elseif ai:GetNumber(1) > 0 then
        probabilities[23] = 100
        if distanceEnemy <= 2 then
            probabilities[24] = 200
            probabilities[25] = 300
        end
        probabilities[1] = 1
    elseif distanceEnemy >= 7 then
        probabilities[1] = 100
        probabilities[2] = 200
        probabilities[3] = 200
        probabilities[4] = 0
    elseif distanceEnemy >= 5 then
        probabilities[1] = 100
        probabilities[2] = 100
        probabilities[3] = 100
        probabilities[4] = 0
    elseif distanceEnemy > 2 then
        probabilities[1] = 100
        probabilities[2] = 0
        probabilities[3] = 100
        probabilities[4] = 150
    else
        probabilities[1] = 150
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 150
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -90, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, 2) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 200215) or ai:HasSpecialEffectId(TARGET_SELF, 200216) then
        probabilities[23] = 0
        probabilities[24] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 5, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3003, 8, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3006, 5, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3007, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3008, 8, probabilities[5], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5201, 6, probabilities[24], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5211, 6, probabilities[24], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local f3_local8 = ai:GetNinsatsuNum()
    if ai:GetStringIndexedNumber("FirstAttackFlag") == 0 then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3000
    local animationId_2 = 3001
    local animationId_3 = 3002
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 5.8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    if f3_local8 == 2 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE):TimingSetNumber(2, 1, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE):TimingSetNumber(3, 1, AI_TIMING_SET__ACTIVATE)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, successDist_2, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 3, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act02 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 5 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if ai:GetStringIndexedNumber("FirstAttackFlag") == 0 then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3003
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 3, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act03 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if ai:GetStringIndexedNumber("FirstAttackFlag") == 0 then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3006
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 3, AI_TIMING_SET__ACTIVATE)
end

Goal.Act04 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if ai:GetStringIndexedNumber("FirstAttackFlag") == 0 then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3007
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act05 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if ai:GetStringIndexedNumber("FirstAttackFlag") == 0 then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3008
    local animationId_2 = 3009
    local animationId_3 = 3067
    local successDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    if random <= 40 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    end
    return 0
end

Goal.Act21 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, -1, GOAL_RESULT_Success, true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f9_local1 = ai:GetNinsatsuNum()
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    local right = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_R, 180, 999) then
                right = 1
            else
                right = 0
            end
        else
            right = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        right = 1
    else
    end
    local angleThreshold = ai:GetRandam_Int(30, 45)
    if f9_local1 <= 1 and random <= 50 then
        guardStateId = 9910
    end
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId):TimingSetNumber(1, 0, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local turnTime = 0
    local animationId = 5201
    local f10_local4 = ai:GetNinsatsuNum()
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    if SpaceCheck(ai, goal, 180, 2) ~= true or SpaceCheck(ai, goal, 180, 4) ~= true or distanceEnemy > 4 then
    else
        animationId = 5211
        if false then
        else
        end
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(1, 6, AI_TIMING_SET__ACTIVATE)
    local right = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_R, 180, 999) then
                right = 1
            else
                right = 0
            end
        else
            right = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        right = 1
    else
    end
    local angleThreshold = ai:GetRandam_Int(30, 45)
    ai:SetNumber(10, right)
    if f10_local4 <= 1 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId):TimingSetNumber(1, 0, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2, 4)
    local stopDist = ai:GetRandam_Float(5, 7)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f11_local3 = ai:GetNinsatsuNum()
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if f11_local3 <= 1 and random <= 50 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId):TimingSetNumber(1, 0, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0):TimingSetNumber(1, 0, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act27 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    if YousumiAct_SubGoal(ai, goal, true, 60, 30) == false then
        GetWellSpace_Odds = 0
        return GetWellSpace_Odds
    end
    local right = 0
    local f13_local2 = SpaceCheck_SidewayMove(ai, goal, 1)
    if f13_local2 == 0 then
        right = 0
    elseif f13_local2 == 1 then
        right = 1
    elseif f13_local2 == 2 then
        if random <= 50 then
            right = 0
        else
            right = 1
        end
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF, 0, 0, 0)
        GetWellSpace_Odds = 0
        return GetWellSpace_Odds
    end
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
    ai:SetNumber(1, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act28 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1.5
    local goalLife_2 = 1.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = ai:GetRandam_Int(0, 1)
    if distanceEnemy <= 3 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    elseif distanceEnemy <= 8 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 3, TARGET_SELF, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 8, TARGET_SELF, true, -1)
    end
    ai:SetNumber(1, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return self.Parry(ai, goal, 50, 0)
    end
    if ai:IsInterupt(INTERUPT_Shoot) then
        return self.ShootReaction(ai, goal)
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    return false
end

Goal.Parry = function (ai, goal, f16_arg2, f16_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f16_local1 = GetDist_Parry(ai)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local hasEffect109970 = ai:HasSpecialEffectId(TARGET_ENE_0, 109970)
    local hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH = ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_ATTACK_RUSH)
    local f16_local7 = -1
    if ai:HasSpecialEffectId(TARGET_SELF, 221000) then
        f16_local7 = 0
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221001) then
        f16_local7 = 1
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221002) then
        f16_local7 = 2
    end
    if ai:IsFinishTimer(AI_TIMER_PARRY_INTERVAL) == false then
        return false
    end
    if f16_local7 == -1 then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 220062) then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110450) or ai:HasSpecialEffectId(TARGET_ENE_0, 110501) or ai:HasSpecialEffectId(TARGET_ENE_0, 110500) then
        return false
    end
    ai:SetTimer(AI_TIMER_PARRY_INTERVAL, 0.1)
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f16_local1) then
        if hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3102, TARGET_ENE_0, 9999, 0)
            return true
        elseif hasEffect109970 then
            if ai:IsTargetGuard(TARGET_SELF) and ReturnKengekiSpecialEffect(ai) == false then
                return false
            elseif f16_local7 == 2 then
                return false
            elseif f16_local7 == 1 then
                if random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                    return true
                end
            elseif f16_local7 == 0 and random <= 100 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109980) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5211, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            return true
        elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f16_arg2 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    elseif f16_local1 <= 4 and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, 5) then
        if random_3 <= 67 and ai:GetNinsatsuNum() <= 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3007, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            return true
        else
            return false
        end
    end
    return false
end

Goal.Damaged = function (ai, goal, f17_arg2)
    local goalLife = 3
    if SpaceCheck(ai, goal, 180, 2) and ai:IsFinishTimer(1) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0):TimingSetTimer(1, 6, AI_TIMING_SET__ACTIVATE)
        return true
    end
    return false
end

Goal.ShootReaction = function (ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 20, 999) then
        if distanceEnemy <= 30 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 0.3, TARGET_SELF, 0, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    end
    return false
end

Goal.Kengeki_Activate = function (self, ai, goal)
    local kengekiEffect = ReturnKengekiSpecialEffect(ai)
    if kengekiEffect == 0 then
        return false
    end
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    if kengekiEffect == 200200 then
    elseif kengekiEffect == 200201 then
    elseif kengekiEffect == 200205 then
    elseif kengekiEffect == 200206 then
    elseif kengekiEffect == 200210 then
        if distanceEnemy >= 3 then
        else
            probabilities[5] = 300
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy >= 3 then
        else
            probabilities[9] = 300
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 3 then
        else
            probabilities[8] = 150
            probabilities[17] = 100
        end
    elseif kengekiEffect ~= 200216 or distanceEnemy >= 3 then
    else
        probabilities[16] = 150
        goto basicblock_27
    end
    probabilities[2] = SetCoolTime(ai, goal, 3054, 10, probabilities[2], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3062, 5, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3083, 5, probabilities[8], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3076, 5, probabilities[11], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3088, 5, probabilities[16], 1)
    probabilities[17] = SetCoolTime(ai, goal, 3063, 5, probabilities[17], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[3] = REGIST_FUNC(ai, goal, self.Kengeki03)
    acts[5] = REGIST_FUNC(ai, goal, self.Kengeki05)
    acts[6] = REGIST_FUNC(ai, goal, self.Kengeki06)
    acts[7] = REGIST_FUNC(ai, goal, self.Kengeki07)
    acts[8] = REGIST_FUNC(ai, goal, self.Kengeki08)
    acts[9] = REGIST_FUNC(ai, goal, self.Kengeki09)
    acts[10] = REGIST_FUNC(ai, goal, self.Kengeki10)
    acts[11] = REGIST_FUNC(ai, goal, self.Kengeki11)
    acts[16] = REGIST_FUNC(ai, goal, self.Kengeki16)
    acts[17] = REGIST_FUNC(ai, goal, self.Kengeki17)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3051, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3056, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3060, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3061, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3071, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3083, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3065, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3066, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3076, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki16 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3088, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki17 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3063, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.NoAction = function (ai, goal, paramTbl)
    return -1
end

Goal.ActAfter_AdjustSpace = function (ai, goal, paramTbl)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

