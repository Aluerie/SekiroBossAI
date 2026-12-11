RegisterTableGoal(GOAL_Genpeimusya_naginata_131010_Battle, "GOAL_Genpeimusya_naginata_131010_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Genpeimusya_naginata_131010_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local maxDistance = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local f2_local7 = Check_ReachAttack(ai, 0)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    ai:DeleteObserve(0)
    ai:DeleteObserve(1)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if Common_ActivateAct(ai, goal, 1) then
    elseif f2_local7 ~= POSSIBLE_ATTACK then
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            probabilities[27] = 100
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            probabilities[27] = 100
        elseif f2_local7 == UNREACH_ATTACK then
            probabilities[27] = 100
        elseif f2_local7 == REACH_ATTACK_TARGET_HIGH_POSITION then
            probabilities[2] = 100
            probabilities[27] = 100
        elseif f2_local7 == REACH_ATTACK_TARGET_LOW_POSITION then
            probabilities[1] = 100
            probabilities[2] = 100
            probabilities[27] = 100
        else
            probabilities[27] = 100
        end
    elseif not ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToB, maxDistance) and maxDistance >= 3 then
        probabilities[29] = 100
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            if KankyakuAct(ai, goal, -1, 70) then
                probabilities[15] = 300
                probabilities[17] = 200
            end
        else
            KankyakuAct(ai, goal)
        end
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            if TorimakiAct(ai, goal, -1, 70) then
                probabilities[15] = 300
                probabilities[17] = 200
            end
        elseif TorimakiAct(ai, goal) then
            probabilities[7] = 100
        end
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[21] = 100
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) then
        probabilities[6] = 100
    elseif ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 120, 9999) then
        if maxDistance >= 9 then
            probabilities[29] = 100
        elseif maxDistance >= 7 then
            probabilities[23] = 100
            if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
                probabilities[15] = 200
                probabilities[17] = 200
            end
        elseif maxDistance >= 5 then
            probabilities[23] = 300
            if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
                probabilities[15] = 200
                probabilities[16] = 200
            end
        elseif maxDistance > 4 then
            probabilities[3] = 100
            probabilities[6] = 100
            probabilities[23] = 100
            if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
                probabilities[15] = 150
                probabilities[16] = 150
            end
        elseif maxDistance > 3 then
            probabilities[1] = 100
            probabilities[2] = 100
            probabilities[3] = 100
            probabilities[6] = 100
            probabilities[23] = 50
            if ai:GetNumber(1) >= 2 then
                probabilities[9] = 500
            end
            if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
                probabilities[15] = 300
                probabilities[16] = 300
            end
        else
            probabilities[1] = 100
            probabilities[2] = 100
            probabilities[3] = 100
            probabilities[6] = 100
            if ai:GetNumber(1) >= 2 then
                probabilities[5] = 100
                probabilities[9] = 100
            end
            if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
                probabilities[15] = 300
                probabilities[16] = 300
            end
        end
    elseif maxDistance > 9 then
        probabilities[29] = 100
    elseif maxDistance > 7 then
        probabilities[4] = 100
        probabilities[29] = 100
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            probabilities[15] = 100
            probabilities[17] = 100
        end
    elseif maxDistance >= 5 then
        probabilities[4] = 100
        probabilities[23] = 100
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            probabilities[15] = 100
            probabilities[16] = 150
            probabilities[17] = 100
        end
    else
        probabilities[1] = 100
        probabilities[2] = 100
        probabilities[3] = 100
        probabilities[6] = 100
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            probabilities[16] = 400
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
        probabilities[3] = 0
        probabilities[4] = 0
    end
    if SpaceCheck(ai, goal, 45, 2) == false and SpaceCheck(ai, goal, -45, 2) == false then
        probabilities[9] = 0
        probabilities[22] = 0
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -90, 1) == false then
        probabilities[23] = 1
    end
    if SpaceCheck(ai, goal, 180, 2) == false then
        probabilities[9] = 0
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 15, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3009, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3002, 15, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3003, 15, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3006, 15, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3010, 20, probabilities[6], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3020, 20, probabilities[6], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3045, 20, probabilities[6], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3005, 20, probabilities[15], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3008, 20, probabilities[16], 1)
    probabilities[17] = SetCoolTime(ai, goal, 3004, 20, probabilities[17], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[5] = REGIST_FUNC(ai, goal, self.Act05)
    acts[6] = REGIST_FUNC(ai, goal, self.Act06)
    acts[7] = REGIST_FUNC(ai, goal, self.Act07)
    acts[9] = REGIST_FUNC(ai, goal, self.Act09)
    acts[10] = REGIST_FUNC(ai, goal, self.Act10)
    acts[15] = REGIST_FUNC(ai, goal, self.Act15)
    acts[16] = REGIST_FUNC(ai, goal, self.Act16)
    acts[17] = REGIST_FUNC(ai, goal, self.Act17)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[29] = REGIST_FUNC(ai, goal, self.Act29)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 4.7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.7 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 4.7 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3002, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 12 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 12 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local f7_local0 = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f7_local1 = 2.5 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local f7_local2 = 2.5 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local f7_local3 = 0
    local f7_local4 = 0
    local f7_local5 = 1.5
    local f7_local6 = 3
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(1, 0)
    ai:SetNumber(0, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    if ai:GetDist(TARGET_ENE_0) <= 4 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    else
        local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
        local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 99
        local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 100
        local runProbability = 0
        local guardProbability = 0
        local walkLife = 1.5
        local runLife = 3
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        local turnTime = 0
        local turnFaceAngle = 0
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 2, AI_TIMING_SET__ACTIVATE)
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
end

Goal.Act07 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3045, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3045, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    ai:SetNumber(1, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if distanceEnemy >= 7 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3042, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3040, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3009, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3044, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    local stopDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 8 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    local stopDist = 6.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 6.2 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 6.2 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3008, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    local stopDist = 18 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 18 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 18 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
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

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f16_local2 = 20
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
    if distanceEnemy >= 7 then
        goalLife = 1
    elseif distanceEnemy >= 3 then
        goalLife = 1
    else
        goalLife = 1
    end
    local f16_local8 = 90
    local f16_local9 = 4 - ai:GetMapHitRadius(TARGET_SELF) + 1
    ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f16_local8, f16_local9)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    ai:SetNumber(0, 0)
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
    local f19_local2 = SpaceCheck_SidewayMove(ai, goal, 1)
    if f19_local2 == 0 then
        right = 0
    elseif f19_local2 == 1 then
        right = 1
    elseif f19_local2 == 2 then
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

Goal.Act29 = function (ai, goal, paramTbl)
    local goalLife = 3
    local maxDistance = ai:GetDist(TARGET_ENE_0)
    if not ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToB, maxDistance) then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, 3, TARGET_SELF, false, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, 7, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f22_local3 = 90
    local f22_local4 = 3.1 - ai:GetMapHitRadius(TARGET_SELF)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return Common_Parry(ai, goal, 50, 0, -1)
    end
    if Interupt_PC_Break(ai) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(1) then
        if ai:GetNumber(2) >= 2 then
            ai:SetNumber(2, 0)
            ai:Replanning()
        elseif random <= 33 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 5, 3009, TARGET_ENE_0, 9999, 0, 0)
            ai:SetNumber(2, ai:GetNumber(2) + 1)
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 3, 3011, TARGET_ENE_0, 9999, 0, 0)
            ai:SetNumber(2, ai:GetNumber(2) + 1)
        end
        ai:DeleteObserve(1)
        return true
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) and self.ShootReaction(ai, goal) then
        return true
    end
    return false
end

Goal.Damaged = function (ai, goal, f23_arg2)
    local random = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy <= 4 - ai:GetMapHitRadius(TARGET_SELF) + 0.5 and random <= 50 and SpaceCheck(ai, goal, 180, 2) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, 3045, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        return true
    end
    return false
end

Goal.ShootReaction = function (f24_arg0, goal)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
    return true
end

Goal.Kengeki_Activate = function (self, ai, goal, f25_arg3)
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
    else
        if kengekiEffect == 200228 then
            if distanceEnemy >= 3 then
                probabilities[10] = 100
            elseif distanceEnemy <= 0.2 then
                probabilities[10] = 100
            else
                probabilities[10] = 100
            end
        elseif kengekiEffect == 200200 then
            if distanceEnemy >= 3 then
                probabilities[50] = 100
            elseif distanceEnemy <= 0.2 then
                probabilities[50] = 100
            elseif ai:GetNumber(1) >= 4 then
                probabilities[6] = 100
                probabilities[7] = 100
            else
                probabilities[2] = 100
                probabilities[9] = 100
            end
        elseif kengekiEffect == 200201 then
            if distanceEnemy >= 3 then
                probabilities[50] = 100
            elseif distanceEnemy <= 0.2 then
                probabilities[50] = 100
            elseif ai:GetNumber(1) >= 4 then
                probabilities[6] = 100
                probabilities[7] = 100
                probabilities[50] = 100
            else
                probabilities[4] = 100
                probabilities[9] = 100
                probabilities[50] = 100
            end
        elseif kengekiEffect == 200215 or kengekiEffect == 200216 then
            if distanceEnemy >= 3 then
                probabilities[50] = 100
            elseif distanceEnemy <= 0.2 then
                if ai:GetNumber(1) >= 4 then
                    probabilities[6] = 100
                    probabilities[7] = 50
                    probabilities[12] = 100
                else
                    probabilities[1] = 100
                    probabilities[2] = 100
                    probabilities[9] = 100
                end
            elseif ai:GetNumber(1) >= 4 then
                probabilities[6] = 100
                probabilities[7] = 50
                probabilities[12] = 100
            else
                probabilities[3] = 100
                probabilities[4] = 100
                probabilities[9] = 100
            end
        elseif kengekiEffect == 200210 or kengekiEffect == 200211 then
            if distanceEnemy >= 3 then
                probabilities[50] = 100
            else
                probabilities[11] = 100
                probabilities[12] = 150
            end
        else
            probabilities[50] = 100
        end
        probabilities[6] = 0
        probabilities[9] = 0
    end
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
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3062, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, ai:GetNumber(1) + 2)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3063, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
    ai:SetNumber(1, ai:GetNumber(1) + 2)
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, ai:GetNumber(1) + 2)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3065, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, ai:GetNumber(1) + 2)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, 0)
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3045, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, 0)
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3006, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, 0)
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3011, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, ai:GetNumber(1) + 4)
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3061, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(2, 0)
    ai:SetNumber(1, 0)
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, ai:GetNumber(1) + 4)
end

Goal.Kengeki12 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(1, ai:GetNumber(1) + 4)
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

