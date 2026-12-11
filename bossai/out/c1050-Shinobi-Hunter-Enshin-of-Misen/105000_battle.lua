RegisterTableGoal(GOAL_Yarisouhei_105000_Battle, "GOAL_Yarisouhei_105000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Yarisouhei_105000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f2_local5 = Check_ReachAttack(ai, 4)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110111)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110112)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110113)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110114)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110115)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110116)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110117)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110118)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110120)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110121)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107710)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, 45, 4)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if Common_ActivateAct(ai, goal) then
    elseif f2_local5 ~= POSSIBLE_ATTACK then
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            probabilities[27] = 100
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            probabilities[27] = 100
        elseif f2_local5 == UNREACH_ATTACK then
            probabilities[27] = 100
        elseif f2_local5 == REACH_ATTACK_TARGET_HIGH_POSITION then
            if ai:IsVisibleCurrTarget() then
                probabilities[2] = 100
            else
                probabilities[27] = 100
            end
        elseif f2_local5 == REACH_ATTACK_TARGET_LOW_POSITION then
            if ai:IsVisibleCurrTarget() then
                probabilities[2] = 100
            else
                probabilities[27] = 100
            end
        else
            probabilities[27] = 100
        end
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        KankyakuAct(ai, goal)
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        TorimakiAct(ai, goal, -1, 0)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        if distanceEnemy <= 3 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
            probabilities[5] = 100
        else
            probabilities[21] = 100
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) then
        if distanceEnemy >= 5 then
            probabilities[6] = 100
        else
            probabilities[2] = 100
        end
    elseif distanceEnemy >= 10 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 100
        probabilities[6] = 100
        probabilities[7] = 800
        probabilities[23] = 20
    elseif distanceEnemy >= 6.5 then
        probabilities[1] = 100
        probabilities[2] = 0
        probabilities[3] = 100
        probabilities[4] = 400
        probabilities[6] = 200
        probabilities[7] = 300
        probabilities[23] = 50
    elseif distanceEnemy >= 2 then
        probabilities[1] = 200
        probabilities[2] = 0
        probabilities[3] = 300
        probabilities[4] = 150
        probabilities[6] = 200
        probabilities[7] = 500
        probabilities[23] = 50
    else
        probabilities[1] = 0
        probabilities[2] = 350
        probabilities[3] = 350
        probabilities[4] = 200
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 45, 4) == false and SpaceCheck(ai, goal, -45, 4) == false then
        probabilities[22] = 0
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
    probabilities[1] = SetCoolTime(ai, goal, 3000, 5, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3001, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3002, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3009, 15, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3012, 10, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3017, 30, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3020, 40, probabilities[7], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5201, 7, probabilities[24], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5211, 7, probabilities[24], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[5] = REGIST_FUNC(ai, goal, self.Act05)
    acts[6] = REGIST_FUNC(ai, goal, self.Act06)
    acts[7] = REGIST_FUNC(ai, goal, self.Act07)
    acts[10] = REGIST_FUNC(ai, goal, self.Act10)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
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
    local stopDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 2.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.9 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 2.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 2.9 - ai:GetMapHitRadius(TARGET_SELF)
    local f5_local8 = 4.6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3002, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f6_local1 = 9.4 - ai:GetMapHitRadius(TARGET_SELF)
    local f6_local2 = 9.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f6_local3 = 9.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f6_local4 = 100
    local f6_local5 = 0
    local f6_local6 = 1.5
    local f6_local7 = 3
    local turnTime = 0
    local turnFaceAngle = 0
    if distanceEnemy <= 5 then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5211, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local stopDist = 5.7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.7 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5.7 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f8_local7 = 4.9 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3015, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 13 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 13 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy_2 = ai:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    if distanceEnemy_2 <= 7 and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_B, 2) then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 3, 5211, TARGET_ENE_0, 999, 0, 0, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 3, 5211, TARGET_ENE_0, 9999, 0)
    end
    local f9_local9 = 0
    local f9_local10 = 0
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local stopDist = 0.1 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 0.1 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 0.1 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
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

Goal.Act22 = function (ai, goal, paramTbl)
    local goalLife = 3
    local turnTime = 0
    local animationId = 5202
    if SpaceCheck(ai, goal, -45, 4) == true then
        if SpaceCheck(ai, goal, 45, 4) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                animationId = 5212
            else
                animationId = 5213
            end
        else
            animationId = 5212
        end
    elseif SpaceCheck(ai, goal, 45, 4) == true then
        animationId = 5213
    else
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f13_local2 = 20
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
    local goalLife = 3
    local angleThreshold = ai:GetRandam_Int(30, 45)
    ai:SetNumber(10, right)
    ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 3)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local turnTime = 0
    local animationId = 5201
    if SpaceCheck(ai, goal, 180, 2) ~= true or SpaceCheck(ai, goal, 180, 4) ~= true or distanceEnemy > 4 then
    else
        animationId = 5211
        if false then
        else
        end
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2, 4)
    local stopDist = ai:GetRandam_Float(5, 7)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local guardStateId = -1
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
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
    local f17_local2 = SpaceCheck_SidewayMove(ai, goal, 1)
    if f17_local2 == 0 then
        right = 0
    elseif f17_local2 == 1 then
        right = 1
    elseif f17_local2 == 2 then
        if random <= 50 then
            right = 0
        else
            right = 1
        end
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
        GetWellSpace_Odds = 0
        return GetWellSpace_Odds
    end
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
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
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local random = ai:GetRandam_Int(1, 100)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) and not ai:HasSpecialEffectId(TARGET_SELF, 5028) then
        return Common_Parry(ai, goal, 50, 0)
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    if Interupt_PC_Break(ai) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        local f19_local4 = 5210
        local f19_local5 = 5211
        local f19_local6 = 5212
        local f19_local7 = 5213
        if interruptEffect == 110111 or interruptEffect == 110115 or interruptEffect == 110116 then
            if ai:HasSpecialEffectId(TARGET_SELF, 5029) and distanceEnemy <= 6 then
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.5, 3003, TARGET_ENE_0, 9999, 0)
                    return true
                end
            elseif distanceEnemy <= 2 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, f19_local5, TARGET_ENE_0, 9999, 0)
                return true
            elseif distanceEnemy <= 5 then
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                    if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                        goal:ClearSubGoal()
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3003, TARGET_ENE_0, 9999, 0)
                        return true
                    end
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, f19_local5, TARGET_ENE_0, 9999, 0)
                end
                do
                    return true
                end
                if false then
                end
            end
        elseif interruptEffect == 110112 or interruptEffect == 110117 or interruptEffect == 110118 then
            if distanceEnemy <= 3 then
                if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3003, TARGET_ENE_0, 9999, 0)
                    return true
                end
                return true
            elseif distanceEnemy <= 8 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 2, f19_local4, TARGET_ENE_0, 9999, 0)
                ai:SetTimer(5, 2)
                if false then
                end
            end
        elseif interruptEffect == 110113 then
            if distanceEnemy <= 3 then
                if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3003, TARGET_ENE_0, 9999, 0)
                    return true
                end
            elseif distanceEnemy <= 10 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, f19_local7, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif interruptEffect == 110114 then
            if distanceEnemy <= 3 then
                if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3003, TARGET_ENE_0, 9999, 0)
                    return true
                end
            elseif distanceEnemy <= 10 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, f19_local6, TARGET_ENE_0, 9999, 0)
                return true
            end
        end
        if interruptEffect == 107710 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 2, 3024, TARGET_ENE_0, 9999, 0)
            return true
        end
        if interruptEffect == 5026 then
            if staminaRatioSelf <= 0.3 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 2, 3090, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif interruptEffect == 5027 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 2, 3021, TARGET_ENE_0, 9999, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) and self.ShootReaction(ai, goal) then
        return true
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) then
        if ai:IsInsideObserve(0) == true and ai:IsFinishTimer(0) == true then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3012, TARGET_ENE_0, 9999, 0)
            ai:SetTimer(0, 5)
            ai:DeleteObserve(0)
            return true
        elseif ai:IsInsideObserve(1) == true then
            ai:Replanning()
            ai:DeleteObserve(1)
            return true
        end
    end
    return false
end

Goal.Damaged = function (f20_arg0, f20_arg1, f20_arg2)
    local f20_local0 = 3
    return false
end

Goal.ShootReaction = function (ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 20, 999) then
        goal:ClearSubGoal()
        if distanceEnemy <= 7 then
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
        elseif SpaceCheck(ai, goal, -90, 2) == true then
            if SpaceCheck(ai, goal, 90, 2) == true then
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 5202, TARGET_ENE_0, 9999, 0)
                else
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 5203, TARGET_ENE_0, 9999, 0)
                end
            else
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 5202, TARGET_ENE_0, 9999, 0)
            end
        elseif SpaceCheck(ai, goal, 90, 2) == true then
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 5203, TARGET_ENE_0, 9999, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
        end
        return true
    end
end

Goal.Kengeki_Activate = function (self, ai, goal, f22_arg3)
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
    if staminaSelf <= 0 then
        probabilities[50] = 100
    elseif kengekiEffect == 200200 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        else
            probabilities[1] = 50
            probabilities[2] = 100
            probabilities[50] = 20
        end
    elseif kengekiEffect == 200201 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        else
            probabilities[3] = 50
            probabilities[50] = 20
        end
    elseif kengekiEffect == 200205 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        else
            probabilities[50] = 100
        end
    elseif kengekiEffect == 200206 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        else
            probabilities[50] = 100
        end
    elseif kengekiEffect == 200210 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        else
            probabilities[3] = 500
            probabilities[5] = 350
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        else
            probabilities[3] = 500
            probabilities[5] = 350
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        else
            probabilities[50] = 100
        end
    elseif kengekiEffect == 200216 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        else
            probabilities[50] = 100
        end
    else
        probabilities[50] = 100
    end
    if SpaceCheck(ai, goal, 45, 2) == false and SpaceCheck(ai, goal, -45, 2) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(ai, goal, 180, 2) == false then
        probabilities[24] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3070, 5, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3071, 5, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3075, 5, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3016, 5, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3017, 5, probabilities[5], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[2] = REGIST_FUNC(ai, goal, self.Kengeki02)
    acts[3] = REGIST_FUNC(ai, goal, self.Kengeki03)
    acts[4] = REGIST_FUNC(ai, goal, self.Kengeki04)
    acts[5] = REGIST_FUNC(ai, goal, self.Kengeki05)
    acts[10] = REGIST_FUNC(ai, goal, self.Kengeki10)
    acts[20] = REGIST_FUNC(ai, goal, self.Act02)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3070, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 3, 3071, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3013, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 3, 3075, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3013, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3016, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3017, TARGET_ENE_0, 9999, 0, 0)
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

