RegisterTableGoal(GOAL_Innsmouth_130000_Battle, "GOAL_Innsmouth_130000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Innsmouth_130000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local eventRequest = ai:GetEventRequest()
    ai:DeleteObserve(0)
    ai:DeleteObserve(1)
    ai:DeleteObserve(3)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3130000)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 9620)
    if ai:HasSpecialEffectId(TARGET_SELF, 5026) then
        probabilities[5] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 220020) then
        probabilities[2] = 10000
    elseif Common_ActivateAct(ai, goal, 1) then
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[21] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5020) then
        if not ai:IsVisibleTarget(TARGET_ENE_0) then
            if ai:HasSpecialEffectId(TARGET_SELF, 3130000) then
                if ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
                    probabilities[27] = 100
                elseif 3 - ai:GetMapHitRadius(TARGET_SELF) <= distanceEnemy then
                    probabilities[10] = 100
                    probabilities[28] = 1
                else
                    probabilities[11] = 100
                    probabilities[28] = 1
                end
            elseif ai:HasSpecialEffectId(TARGET_ENE_0, 9620) then
                probabilities[27] = 100
            elseif distanceEnemy >= 4 then
                probabilities[29] = 100
            else
                probabilities[26] = 100
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 3130000) then
            if ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
                probabilities[27] = 100
            elseif 3 - ai:GetMapHitRadius(TARGET_SELF) <= distanceEnemy then
                probabilities[10] = 100
                probabilities[28] = 1
            else
                probabilities[11] = 100
                probabilities[28] = 1
            end
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 9620) then
            if distanceEnemy >= 1 then
                probabilities[3] = 100
            else
                probabilities[2] = 500
                probabilities[3] = 100
            end
        elseif distanceEnemy >= 1 then
            probabilities[1] = 100
        else
            probabilities[1] = 100
            probabilities[2] = 10000
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            KankyakuAct(ai, goal)
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            TorimakiAct(ai, goal, -1, 0)
        elseif ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
            probabilities[27] = 100
        elseif distanceEnemy >= 10 then
            probabilities[5] = 100
            probabilities[27] = 100
        elseif distanceEnemy >= 6 then
            probabilities[5] = 200
            probabilities[4] = 200
            probabilities[27] = 100
        else
            probabilities[2] = 100
            probabilities[4] = 200
        end
    else
        probabilities[26] = 100
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -45, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    probabilities[2] = SetCoolTime(ai, goal, 3004, 15, probabilities[2], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3009, 8, probabilities[4], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3005, 10, probabilities[10], 0)
    probabilities[10] = SetCoolTime(ai, goal, 3006, 10, probabilities[10], 0)
    probabilities[11] = SetCoolTime(ai, goal, 3005, 10, probabilities[11], 0)
    probabilities[11] = SetCoolTime(ai, goal, 3006, 10, probabilities[11], 0)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[5] = REGIST_FUNC(ai, goal, self.Act05)
    acts[10] = REGIST_FUNC(ai, goal, self.Act10)
    acts[11] = REGIST_FUNC(ai, goal, self.Act11)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[29] = REGIST_FUNC(ai, goal, self.Act29)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 45 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 45 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local f3_local9 = 90
    local f3_local10 = 45 - ai:GetMapHitRadius(TARGET_SELF)
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f3_local9, f3_local10)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 45 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 45 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 45 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 45 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 45 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 45 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 1.7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 1.7 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 0
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 10
    local canRunDist = 10
    local forceRunMinDist = 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 4.1 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.1 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.1 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 4.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local f7_local0 = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 999
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, f7_local0 + 5, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local random = ai:GetRandam_Float(1, 2.5)
    local f7_local8 = 90
    local f7_local9 = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + random
    ai:AddObserveArea(3, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f7_local8, f7_local9)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3014, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3015, TARGET_ENE_0, 999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3015, TARGET_ENE_0, 999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3015, TARGET_ENE_0, 999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local stopDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f8_local7 = 90
    local f8_local8 = 1.5 - ai:GetMapHitRadius(TARGET_SELF)
    ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f8_local7, f8_local8)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local stopDist = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f9_local7 = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act21 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, -1, GOAL_RESULT_Success, true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_SELF, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act27 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    local stopDist = distanceYEnemy / math.tan(math.deg(30))
    local right = ai:GetRandam_Int(0, 1)
    local random = ai:GetRandam_Int(1, 100)
    local goalLife = ai:GetRandam_Float(3, 5)
    ai:SetNumber(10, right)
    if distanceYEnemy >= 3 then
        if stopDist + 1 <= distanceEnemy then
            if SpaceCheck(ai, goal, 0, 3) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
            end
        elseif distanceEnemy <= stopDist - 1 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
        end
    elseif SpaceCheck(ai, goal, 0, 3) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, 0, TARGET_SELF, true, -1)
    elseif SpaceCheck(ai, goal, 0, 1) == false then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 0.5, TARGET_ENE_0, 999, TARGET_ENE_0, true, -1)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
    if random <= 60 then
        goal:AddSubGoal(GOAL_COMMON_Wait, goalLife, TARGET_ENE_0, 0, 0, 0)
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
        ai:AddObserveArea(2, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 180, 1.7 - ai:GetMapHitRadius(TARGET_SELF))
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act28 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1.5
    local goalLife_2 = 1.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = 0
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 4
    if distanceEnemy <= 2 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife_2, TARGET_ENE_0, 6, TARGET_ENE_0, true, guardStateId)
    elseif distanceEnemy <= stopDist then
        if random <= 30 then
            if SpaceCheck(ai, goal, -90, 1) == true then
                if SpaceCheck(ai, goal, 90, 1) == true then
                    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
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
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, -1)
        elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0.5, 1), TARGET_SELF, 0, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 45, -1, GOAL_RESULT_Success, true)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
        ai:AddObserveArea(2, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 180, 1.7 - ai:GetMapHitRadius(TARGET_SELF))
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act29 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, 2, TARGET_SELF, true, -1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and interruptEffect == 9620 and ai:HasSpecialEffectId(TARGET_SELF, 5025) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3003, TARGET_ENE_0, 9999, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) then
        if ai:IsInsideObserve(1) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.5, 3008, TARGET_ENE_0, 9999, 0)
            ai:DeleteObserve(1)
            return true
        elseif ai:IsInsideObserve(2) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.5, 3004, TARGET_ENE_0, 9999, 0)
            ai:DeleteObserve(2)
            return true
        elseif ai:IsInsideObserve(3) and ai:HasSpecialEffectId(TARGET_SELF, 5026) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.5, 3016, TARGET_ENE_0, 9999, 0)
            ai:DeleteObserve(3)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_TargetOutOfRange) and not ai:HasSpecialEffectId(TARGET_SELF, 3130000) and not ai:HasSpecialEffectId(TARGET_ENE_0, 9620) and ai:HasSpecialEffectId(TARGET_SELF, 3130030) and ai:IsTargetOutOfRangeInterruptSlot(0) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3002, TARGET_ENE_0, 9999, 0)
        ai:DeleteObserve(0)
        return true
    end
    if ai:IsInterupt(INTERUPT_LoseSightTarget) and not ai:HasSpecialEffectId(TARGET_SELF, 3130000) and not ai:HasSpecialEffectId(TARGET_ENE_0, 9620) and ai:HasSpecialEffectId(TARGET_SELF, 3130030) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3002, TARGET_ENE_0, 9999, 0)
        return true
    else
    end
    return false
end

Goal.NoAction = function (ai, goal, paramTbl)
    ai:Replanning()
end

Goal.ActAfter_AdjustSpace = function (ai, goal, paramTbl)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

