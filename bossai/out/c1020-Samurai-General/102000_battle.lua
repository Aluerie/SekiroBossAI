RegisterTableGoal(GOAL_SamuraiTaisho_102000_Battle, "GOAL_SamuraiTaisho_102000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_SamuraiTaisho_102000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    ai:DeleteObserve(0)
    ai:DeleteObserve(1)
    ai:DeleteObserve(2)
    ai:DeleteObserve(3)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 90)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 109220)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 109221)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local f2_local3 = ai:GetNinsatsuNum()
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local maxDistance = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f2_local9 = Check_ReachAttack(ai, 4)
    local eventRequest = ai:GetEventRequest()
    local thinkParam = ai:GetNpcThinkParamID()
    local f2_local12 = 0
    local f2_local13 = 1
    local f2_local14 = 0
    if ai:IsTargetGuard(TARGET_ENE_0) then
        f2_local12 = 3
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 109012) then
        f2_local13 = 0
    else
        f2_local13 = 1
    end
    local f2_local15 = 0
    if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
        f2_local15 = 1
    end
    if f2_local3 <= 1 or ai:HasSpecialEffectId(TARGET_SELF, 200051) then
        f2_local14 = 1
    end
    if Common_ActivateAct(ai, goal) then
    elseif f2_local9 ~= POSSIBLE_ATTACK then
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            probabilities[27] = 100
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            probabilities[27] = 100
        elseif f2_local9 == UNREACH_ATTACK then
            probabilities[27] = 100
        elseif f2_local9 == REACH_ATTACK_TARGET_HIGH_POSITION then
            if ai:IsVisibleCurrTarget() then
                probabilities[1] = 100
                probabilities[4] = 100
                probabilities[7] = 100
                probabilities[27] = 100
            else
                probabilities[27] = 100
            end
        elseif f2_local9 == REACH_ATTACK_TARGET_LOW_POSITION then
            if ai:IsVisibleCurrTarget() then
                probabilities[1] = 100
                probabilities[27] = 100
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
    else
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) and maxDistance < 3 then
            probabilities[21] = 100
        elseif ai:GetNumber(3) == 0 and thinkParam == 10200020 then
            probabilities[3] = 100
        elseif not ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToB, maxDistance) then
            probabilities[1] = 100
            probabilities[6] = 100
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) then
            if maxDistance >= 1 then
                probabilities[8] = 100
            else
                probabilities[5] = 100
            end
        elseif ai:GetNumber(10) == 0 then
            probabilities[31] = 100
        elseif staminaRatioSelf >= 0.5 then
            if maxDistance >= 7 then
                probabilities[1] = 0
                probabilities[2] = 100
                probabilities[3] = 100
                probabilities[4] = 100
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 200
                if ai:IsFinishTimer(0) == true then
                    probabilities[9] = 800
                end
            elseif maxDistance >= 5 then
                probabilities[1] = 0
                probabilities[2] = 100
                probabilities[3] = 100
                probabilities[4] = 100
                probabilities[5] = 0
                probabilities[6] = 0
                probabilities[7] = 150
                if ai:IsFinishTimer(0) == true then
                    probabilities[9] = 800
                end
            elseif maxDistance > 3 then
                probabilities[1] = 200
                probabilities[2] = 50
                probabilities[3] = 100
                probabilities[4] = 200
                probabilities[5] = 0
                probabilities[6] = 100
                probabilities[7] = 0
                if ai:IsFinishTimer(3) == true then
                    probabilities[24] = 50
                end
            elseif maxDistance > 0.8 then
                probabilities[1] = 200
                probabilities[2] = 50
                probabilities[3] = 20
                probabilities[4] = 0
                probabilities[5] = 30
                probabilities[6] = 20
                probabilities[7] = 0
                if ai:IsFinishTimer(3) == true then
                    probabilities[24] = 50
                end
            else
                probabilities[1] = 0
                probabilities[2] = 0
                probabilities[3] = 0
                probabilities[4] = 100
                probabilities[5] = 100
                probabilities[6] = 200
                probabilities[7] = 0
                probabilities[23] = 1
                if ai:IsFinishTimer(3) == true then
                    probabilities[24] = 50
                end
                if ai:IsFinishTimer(1) == true then
                    probabilities[25] = 100
                end
            end
        elseif maxDistance >= 5 then
            probabilities[2] = 100 * f2_local14
            probabilities[7] = 100
            if f2_local15 == 0 then
                probabilities[16] = 400
            else
                probabilities[16] = 100
            end
        else
            probabilities[1] = 100
            probabilities[3] = 100
            probabilities[6] = 100
            if f2_local15 == 0 then
                probabilities[16] = 200
            else
                probabilities[16] = 100
            end
        end
        if thinkParam == 10200020 then
            probabilities[7] = 0
            probabilities[9] = 0
        end
        if f2_local14 == 0 then
            probabilities[2] = 0
            probabilities[9] = 0
        end
        if f2_local12 > 0 then
            probabilities[2] = probabilities[2] * f2_local12
            probabilities[5] = probabilities[5] * f2_local12
            probabilities[6] = probabilities[6] * f2_local12
        end
        if f2_local13 == 1 then
        else
            probabilities[4] = 1
            probabilities[6] = 1
        end
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 109220) or ai:HasSpecialEffectId(TARGET_ENE_0, 109221) then
        probabilities[6] = 0
    end
    if ai:IsFinishTimer(2) == false or ai:IsFinishTimer(3) == false then
        probabilities[23] = 1
    end
    if ai:GetNumber(11) == 1 then
        ai:SetNumber(11, 0)
        if staminaRatioSelf >= 0.5 then
            probabilities[23] = 10000
        end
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
    probabilities[2] = SetCoolTime(ai, goal, 3003, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3004, 5, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3006, 5, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3007, 5, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3008, 8, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3010, 5, probabilities[7], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3020, 10, probabilities[16], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[5] = REGIST_FUNC(ai, goal, self.Act05)
    acts[6] = REGIST_FUNC(ai, goal, self.Act06)
    acts[7] = REGIST_FUNC(ai, goal, self.Act07)
    acts[8] = REGIST_FUNC(ai, goal, self.Act08)
    acts[9] = REGIST_FUNC(ai, goal, self.Act09)
    acts[10] = REGIST_FUNC(ai, goal, self.Act10)
    acts[11] = REGIST_FUNC(ai, goal, self.Act11)
    acts[16] = REGIST_FUNC(ai, goal, self.Act16)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 5
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3000
    local animationId_2 = 3001
    local animationId_3 = 3002
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 5.8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0.5
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, successDist_2, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Act02 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 10
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3003
    local turnTime = 0.5
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act03 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 10
    local thinkParam = ai:GetNpcThinkParamID()
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3004
    local animationId_2 = 3005
    local successDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0.5
    local turnFaceAngle = 90
    if not thinkParam == 10200020 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    ai:SetNumber(3, 1)
    return 0
end

Goal.Act04 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 10
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3006
    local turnTime = 0.5
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
end

Goal.Act05 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 5
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3007
    local turnTime = 0.5
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act06 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 2.5
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3008
    local animationId_2 = 3009
    local animationId_3 = 3067
    local successDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0.5
    local turnFaceAngle = 90
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 40 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    end
    return 0
end

Goal.Act07 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 6.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 6.5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 6.5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 10
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3010
    local turnTime = 0.5
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act08 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 5
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3012
    local turnTime = 0.5
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act09 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 10.4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10.4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 10.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 10
    local goalLife = 3
    local turnTime = 0.5
    if stopDist + 1 < distanceEnemy then
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    elseif stopDist < distanceEnemy then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    elseif distanceEnemy < 5 and SpaceCheck(ai, goal, 180, 4) == true then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5211, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(3, 6, UPDATE_SUCCESS)
    end
    local animationId = 3014
    local successDist = 5.2 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime_2 = 0.5
    local turnFaceAngle = 90
    local f11_local14 = 90
    local f11_local15 = 5.2 - ai:GetMapHitRadius(TARGET_SELF) + ai:GetMapHitRadius(TARGET_SELF)
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f11_local14, f11_local15)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime_2, turnFaceAngle, 0, 0):TimingSetTimer(0, 15, UPDATE_SUCCESS)
    return 0
end

Goal.Act10 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = ATT3016_DIST_MAX
    local canRunDist = ATT3016_DIST_MAX + 0
    local forceRunMinDist = ATT3016_DIST_MAX + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 5
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3016
    local turnTime = 0.5
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act11 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = ATT3017_DIST_MAX
    local canRunDist = ATT3017_DIST_MAX + 0
    local forceRunMinDist = ATT3017_DIST_MAX + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 5
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3102000) or distanceEnemy <= stopDist + 1 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        Approach_Act_Flex(ai, goal, stopDist + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5200, TARGET_ENE_0, 0, AI_DIR_TYPE_F, 3)
    end
    local animationId = 3017
    local turnTime = 0.5
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act16 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local f14_local2 = 0.5
    local animationId = 3020
    local turnTime = 0.5
    local turnFaceAngle = 90
    if distanceEnemy < 5 and ai:IsFinishTimer(3) == true then
        if SpaceCheck(ai, goal, 180, 4) == true then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5211, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(3, 6, UPDATE_SUCCESS)
        elseif SpaceCheck(ai, goal, 180, 4) == true then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(3, 6, UPDATE_SUCCESS)
        end
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act21 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    if ai:IsTargetGuard(TARGET_SELF) then
        goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, 9910, GOAL_RESULT_Success, true)
    else
        goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, -1, GOAL_RESULT_Success, true)
    end
    return 0
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f16_local2 = 20
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    if f16_local2 <= staminaSelf and random <= 0 then
        guardStateId = 9910
    end
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                direction = 1
            else
                direction = 0
            end
        else
            direction = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        direction = 1
    else
    end
    local goalLife = nil
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local f16_local7 = 90
    local f16_local8 = 2.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    if distanceEnemy <= 5 then
        goalLife = ai:GetRandam_Float(1, 2)
    elseif distanceEnemy <= 8 then
        goalLife = ai:GetRandam_Float(2, 3)
    else
        goalLife = ai:GetRandam_Float(3, 4)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, direction, angleThreshold, true, true, guardStateId)
    ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f16_local7, f16_local8)
    ai:SetTimer(2, 4)
    return 0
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
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(3, 6, AI_TIMING_SET__ACTIVATE):TimingSetNumber(11, 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2, 4)
    local stopDist = ai:GetRandam_Float(1, 3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local guardStateId = -1
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId)
    ai:SetTimer(1, 10)
    return 0
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
    return 0
end

Goal.Act27 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    if YousumiAct_SubGoal(ai, goal, true, 60, 30) == false then
        GetWellSpace_Odds = 0
        return GetWellSpace_Odds
    end
    local right = 0
    local f20_local2 = SpaceCheck_SidewayMove(ai, goal, 1)
    if f20_local2 == 0 then
        right = 0
    elseif f20_local2 == 1 then
        right = 1
    elseif f20_local2 == 2 then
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
    return 0
end

Goal.Act28 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1.5
    local goalLife_2 = 1.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = 0
    local random = ai:GetRandam_Int(1, 100)
    if distanceEnemy <= 2 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife_2, TARGET_ENE_0, 6, TARGET_ENE_0, true, guardStateId)
    elseif distanceEnemy <= 6 then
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
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    elseif distanceEnemy <= 8 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 6, TARGET_SELF, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    end
end

Goal.Act31 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(3, 4)
    local stopDist = 8
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local guardStateId = -1
    local f22_local4 = 20
    local random = ai:GetRandam_Int(1, 100)
    ai:SetNumber(10, 1)
    local right = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                right = 0
            else
                right = 1
            end
        else
            right = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        right = 1
    else
    end
    local angleThreshold = ai:GetRandam_Int(30, 45)
    if distanceEnemy <= 14 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
    end
    ai:SetTimer(2, 8)
    return 0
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
    local f23_local5 = ai:GetNinsatsuNum()
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local thinkParam = ai:GetNpcThinkParamID()
    local f23_local9 = 0
    if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
        f23_local9 = 1
    end
    if f23_local9 == 0 and staminaRatioSelf <= 0.5 and ai:GetAttackPassedTime(3020) >= 10 then
        probabilities[50] = 1
    elseif kengekiEffect == 200200 then
        if distanceEnemy >= 3 then
        elseif distanceEnemy <= 0.2 then
            if ai:GetNumber(0) == 0 then
                probabilities[5] = 100
            else
                probabilities[6] = 100
            end
        else
            if ai:GetNumber(0) == 0 then
                probabilities[5] = 200
            else
                probabilities[6] = 200
            end
            probabilities[8] = 200
            if f23_local9 == 1 then
                probabilities[7] = 500
            end
        end
    elseif kengekiEffect == 200201 then
        if distanceEnemy >= 3 then
        elseif distanceEnemy <= 0.2 then
            if ai:GetNumber(1) == 0 then
                probabilities[9] = 100
            else
                probabilities[10] = 100
            end
            if f23_local9 == 1 then
                probabilities[11] = 200
            end
        else
            if ai:GetNumber(1) == 0 then
                probabilities[9] = 100
            elseif ai:GetNumber(1) == 1 then
                probabilities[10] = 100
            end
            probabilities[12] = 100
            if thinkParam == 10200020 then
                probabilities[12] = 500
            end
        end
    elseif kengekiEffect == 200205 then
        if staminaSelf < 0 then
            probabilities[24] = 100
        elseif distanceEnemy >= 3 then
        elseif distanceEnemy <= 0.2 then
            probabilities[24] = 100
        else
            probabilities[18] = 100
            if f23_local9 == 1 then
                probabilities[1] = 100
                probabilities[2] = 300
            else
                probabilities[1] = 300
            end
        end
    elseif kengekiEffect == 200206 then
        if staminaSelf < 0 then
            probabilities[24] = 100
        elseif distanceEnemy >= 3 then
        elseif distanceEnemy <= 0.2 then
            probabilities[4] = 200
            probabilities[24] = 100
        else
            probabilities[18] = 100
            probabilities[3] = 300
        end
    elseif kengekiEffect == 200210 then
        if distanceEnemy >= 3 then
        else
            probabilities[5] = 100
            probabilities[16] = 200
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy >= 3 then
        else
            probabilities[4] = 100
            probabilities[16] = 200
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 3 and false then
        end
    elseif kengekiEffect == 200216 and distanceEnemy >= 3 and false then
    else
    end
    probabilities[2] = SetCoolTime(ai, goal, 3054, 10, probabilities[2], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3062, 10, probabilities[7], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[2] = REGIST_FUNC(ai, goal, self.Kengeki02)
    acts[3] = REGIST_FUNC(ai, goal, self.Kengeki03)
    acts[4] = REGIST_FUNC(ai, goal, self.Kengeki04)
    acts[5] = REGIST_FUNC(ai, goal, self.Kengeki05)
    acts[6] = REGIST_FUNC(ai, goal, self.Kengeki06)
    acts[7] = REGIST_FUNC(ai, goal, self.Kengeki07)
    acts[8] = REGIST_FUNC(ai, goal, self.Kengeki08)
    acts[9] = REGIST_FUNC(ai, goal, self.Kengeki09)
    acts[10] = REGIST_FUNC(ai, goal, self.Kengeki10)
    acts[11] = REGIST_FUNC(ai, goal, self.Kengeki11)
    acts[12] = REGIST_FUNC(ai, goal, self.Kengeki12)
    acts[13] = REGIST_FUNC(ai, goal, self.Kengeki13)
    acts[14] = REGIST_FUNC(ai, goal, self.Kengeki14)
    acts[15] = REGIST_FUNC(ai, goal, self.Kengeki15)
    acts[16] = REGIST_FUNC(ai, goal, self.Kengeki16)
    acts[18] = REGIST_FUNC(ai, goal, self.Kengeki18)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3051, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3054, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3056, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3057, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    ai:SetNumber(0, 1)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3060, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    ai:SetNumber(0, 0)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3061, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3062, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3063, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    ai:SetNumber(1, 1)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3065, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    ai:SetNumber(1, 0)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3066, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3067, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki12 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3068, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki13 = function (ai, goal, paramTbl)
    ai:SetNumber(3, 0)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3071, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki14 = function (ai, goal, paramTbl)
    ai:SetNumber(3, 0)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3076, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki15 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3083, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki16 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3088, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki18 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3003, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.NoAction = function (ai, goal, paramTbl)
    return -1
end

Goal.Interrupt = function (self, ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local f42_local3 = 90
    local f42_local4 = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local thinkParam = ai:GetNpcThinkParamID()
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return self.Parry(ai, goal, 50, 0)
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) and self.ShootReaction(ai, goal) then
        return true
    end
    if Interupt_PC_Break(ai) and thinkParam ~= 10200020 then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if ai:GetSpecialEffectActivateInterruptType(0) == 90 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, 2, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
            ai:AddObserveArea(2, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f42_local3, f42_local4)
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 109220 or ai:GetSpecialEffectActivateInterruptType(0) == 109221 then
            ai:Replanning()
            return true
        end
        return false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 3102050) and Interupt_Use_Item(ai, 4, 10) then
        if distanceEnemy <= 5.6 - ai:GetMapHitRadius(TARGET_SELF) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3012, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            return true
        elseif distanceEnemy <= 6.5 - ai:GetMapHitRadius(TARGET_SELF) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3010, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            return true
        else
            ai:Replanning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_Outside_ObserveArea) and ai:GetAreaObserveSlot(AI_AREAOBSERVE_INTERRUPT__OUTSIDE, 2) == false then
        ai:DeleteObserve(2)
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, 0, TARGET_SELF, true, -1)
        ai:AddObserveArea(3, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f42_local3, f42_local4)
        return true
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) then
        return self.InObserveArea_Action(ai, goal)
    end
    if ai:IsInterupt(INTERUPT_LoseSightTarget) and ai:IsActiveGoal(GOAL_COMMON_SidewayMove) then
        if ai:GetNumber(10) == 0 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, 1, ai:GetRandam_Int(30, 45), true, true, -1)
            return true
        elseif ai:GetNumber(10) == 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, 0, ai:GetRandam_Int(30, 45), true, true, -1)
            return true
        end
    end
    return false
end

Goal.Parry = function (ai, goal, f43_arg2, f43_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f43_local1 = GetDist_Parry(ai)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local random_4 = ai:GetRandam_Int(1, 100)
    local hasEffect109970 = ai:HasSpecialEffectId(TARGET_ENE_0, 109970)
    local hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH = ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_ATTACK_RUSH)
    local f43_local8 = -1
    if ai:HasSpecialEffectId(TARGET_SELF, 221000) then
        f43_local8 = 0
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221001) then
        f43_local8 = 1
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221002) then
        f43_local8 = 2
    end
    if ai:IsFinishTimer(AI_TIMER_PARRY_INTERVAL) == false then
        return false
    end
    if f43_local8 == -1 then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 220062) then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110450) or ai:HasSpecialEffectId(TARGET_ENE_0, 110501) or ai:HasSpecialEffectId(TARGET_ENE_0, 110500) then
        return false
    end
    ai:SetTimer(AI_TIMER_PARRY_INTERVAL, 0.1)
    if hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH and ai:HasSpecialEffectId(TARGET_SELF, 200229) and random_4 <= 50 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3088, TARGET_ENE_0, 9999, 0, 0)
        return true
    end
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f43_local1) then
        if hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3102, TARGET_ENE_0, 9999, 0)
            return true
        elseif hasEffect109970 then
            if ai:IsTargetGuard(TARGET_SELF) and ReturnKengekiSpecialEffect(ai) == false then
                return false
            elseif f43_local8 == 2 then
                return false
            elseif f43_local8 == 1 then
                if random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                    return true
                end
            elseif f43_local8 == 0 and random <= 100 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109980) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5211, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            return true
        elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f43_arg2 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    elseif f43_local1 <= 4 and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, 5) then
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

Goal.ShootReaction = function (f44_arg0, goal)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3102, TARGET_ENE_0, 9999, 0)
    return true
end

Goal.InObserveArea_Action = function (ai, goal)
    local f45_local0 = 3008
    local f45_local1 = 3009
    local f45_local2 = 3067
    local f45_local3 = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local f45_local4 = 0.5
    local f45_local5 = 90
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInsideObserve(0) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3015, TARGET_ENE_0, 9999, 0, 0)
        ai:DeleteObserve(0)
        return true
    elseif ai:IsInsideObserve(1) then
        if ai:HasSpecialEffectId(TARGET_ENE_0, 110015) == false and ai:IsStartAttack() == false then
            ai:Replanning()
            ai:DeleteObserve(1)
            return true
        end
    elseif ai:IsInsideObserve(3) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
        ai:DeleteObserve(3)
        return true
    end
    return false
end

Goal.ActAfter_AdjustSpace = function (ai, goal, paramTbl)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

