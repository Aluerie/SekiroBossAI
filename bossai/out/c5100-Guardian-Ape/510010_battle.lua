RegisterTableGoal(GOAL_Yasyazaru510010_Battle, "GOAL_Yasyazaru510010_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Yasyazaru510010_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
    ai:SetTimer(6, 50)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEvent = ai:GetDist(TARGET_EVENT)
    local hpRatioEvent = ai:GetHpRate(TARGET_EVENT)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local eventRequest = ai:GetEventRequest()
    local eventRequest_2 = ai:GetEventRequest(1)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    ai:AddObserveSpecialEffectAttribute(TARGET_EVENT, 3510900)
    ai:AddObserveSpecialEffectAttribute(TARGET_EVENT, 3510901)
    ai:DeleteObserve(0)
    if ai:GetTimer(5) <= 0 and ai:GetNumber(1) == 1 then
        ai:SetNumber(1, 0)
    end
    if ai:GetNumber(1) == 1 and hpRatioEvent <= 0 then
        ai:SetNumber(1, 0)
    end
    if eventRequest == 10 then
        ai:SetEventMoveTarget(1702871)
        if ai:IsInsideTarget(POINT_EVENT, AI_DIR_TYPE_B, 180) then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3017, POINT_EVENT, 9999, 0, 0, 0, 0)
        end
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, 2, TARGET_SELF, false, -1)
    elseif eventRequest == 11 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3018, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_Wait, 3, TARGET_SELF, 0, 0, 0)
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            probabilities[27] = 100
        else
            probabilities[21] = 100
        end
    elseif Common_ActivateAct(ai, goal, 1) then
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) and ai:GetNumber(1) == 0 then
        if 20 - ai:GetMapHitRadius(TARGET_SELF) <= distanceEnemy then
            probabilities[9] = 100
        else
            probabilities[4] = 100
        end
    elseif ai:GetNumber(1) == 1 or ai:HasSpecialEffectId(TARGET_ENE_0, 110030) then
        if ai:GetNumber(5) == 1 then
            probabilities[23] = 1
            probabilities[24] = 200
        elseif distanceEvent >= 10 then
            probabilities[30] = 100000
        elseif distanceEnemy >= 20 then
            probabilities[4] = 0
            probabilities[6] = 0
            probabilities[8] = 0
            probabilities[22] = 200
            probabilities[23] = 400
        elseif distanceEnemy >= 5 then
            probabilities[6] = 0
            probabilities[8] = 0
            probabilities[22] = 200
            probabilities[23] = 300
        elseif distanceEnemy >= 3 then
            probabilities[8] = 0
            probabilities[22] = 200
            probabilities[23] = 100
            probabilities[24] = 500
        else
            probabilities[4] = 0
            probabilities[7] = 0
            probabilities[22] = 50
            probabilities[24] = 400
        end
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        probabilities[22] = 100
        if distanceEnemy >= 10 then
            probabilities[4] = 100
            probabilities[21] = 50
        elseif distanceEnemy >= 3 then
            probabilities[4] = 100
            probabilities[22] = 100
        else
            probabilities[6] = 500
            probabilities[22] = 100
            probabilities[24] = 100
        end
    else
        if eventRequest == 20 then
            probabilities[12] = 500
        elseif distanceEnemy >= 20 then
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 50
            probabilities[6] = 0
            probabilities[7] = 60
            probabilities[8] = 0
            probabilities[9] = 0
            probabilities[10] = 100
        elseif distanceEnemy >= 10 then
            probabilities[5] = 60
            probabilities[6] = 0
            probabilities[7] = 50
            probabilities[8] = 0
            probabilities[9] = 0
            probabilities[10] = 120
            if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                probabilities[4] = 0
                probabilities[41] = 100
                probabilities[9] = 0
                probabilities[40] = 0
            end
        elseif distanceEnemy >= 3 then
            probabilities[1] = 100
            probabilities[4] = 50
            probabilities[5] = 100
            probabilities[6] = 100
            probabilities[7] = 100
            probabilities[8] = 0
            probabilities[9] = 50
            probabilities[22] = 100
            probabilities[24] = 100
            if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                probabilities[4] = 0
                probabilities[41] = 100
                probabilities[9] = 0
                probabilities[40] = 100
            end
        else
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[6] = 500
            probabilities[7] = 0
            probabilities[8] = 100
            probabilities[9] = 100
            probabilities[22] = 100
            probabilities[24] = 100
        end
        if ai:HasSpecialEffectId(TARGET_ENE_0, 109031) or ai:HasSpecialEffectId(TARGET_ENE_0, 110125) then
            probabilities[22] = 1
            probabilities[24] = 1
        end
    end
    if ai:IsFinishTimer(0) == false then
        probabilities[22] = 1
    end
    if ai:IsFinishTimer(1) == false and ai:GetNumber(1) == 0 then
        probabilities[24] = 1
    end
    if ai:GetNumber(1) == 1 then
        ai:SetNumber(5, 0)
    end
    if SpaceCheck(ai, goal, 45, 2) == false and SpaceCheck(ai, goal, -45, 2) == false then
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -90, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, 2) == false then
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3003, 8, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3004, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3005, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3006, 8, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3007, 12, probabilities[6], 0)
    probabilities[6] = SetCoolTime(ai, goal, 3050, 12, probabilities[6], 0)
    probabilities[7] = SetCoolTime(ai, goal, 3009, 8, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3011, 8, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3015, 8, probabilities[9], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3066, 8, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3012, 14, probabilities[10], 1)
    probabilities[40] = SetCoolTime(ai, goal, 3067, 8, probabilities[40], 1)
    probabilities[41] = SetCoolTime(ai, goal, 3067, 14, probabilities[41], 1)
    probabilities[41] = SetCoolTime(ai, goal, 3005, 14, probabilities[41], 1)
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
    acts[12] = REGIST_FUNC(ai, goal, self.Act12)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[30] = REGIST_FUNC(ai, goal, self.Act30)
    acts[40] = REGIST_FUNC(ai, goal, self.Act40)
    acts[41] = REGIST_FUNC(ai, goal, self.Act41)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 9.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 9.8 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 9.8 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 40 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist_2, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 10.4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 10.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 13.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 13.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 13.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 12 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 12 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local eventRequest = ai:GetEventRequest(1)
    if eventRequest == 10 then
        forceRunMinDist = 9999
        runProbability = 0
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local stopDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 8 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local f8_local0 = 10.1 - ai:GetMapHitRadius(TARGET_SELF)
    local f8_local1 = 10.1 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f8_local2 = 10.1 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f8_local3 = 100
    local f8_local4 = 0
    local f8_local5 = 1.5
    local f8_local6 = 3
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetTimer(6, 50)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local stopDist = 8.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 8.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local eventRequest = ai:GetEventRequest(1)
    if eventRequest == 10 then
        forceRunMinDist = 9999
        runProbability = 0
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local f10_local0 = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local f10_local1 = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f10_local2 = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f10_local3 = 100
    local f10_local4 = 0
    local f10_local5 = 1.5
    local f10_local6 = 3
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local stopDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local stopDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local stopDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    local f14_local0 = 10.1 - ai:GetMapHitRadius(TARGET_SELF)
    local f14_local1 = 10.1 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f14_local2 = 10.1 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f14_local3 = 100
    local f14_local4 = 0
    local f14_local5 = 1.5
    local f14_local6 = 3
    local goalLife = 3
    local turnTime = 0
    local turnFaceAngle = 0
    ai:SetEventMoveTarget(1702821)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, POINT_EVENT, 1, TARGET_SELF, false, -1)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetTimer(6, 50)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopDist = 8
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_EVENT, stopDist, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act40 = function (ai, goal, paramTbl)
    local stopDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3067, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act41 = function (ai, goal, paramTbl)
    local stopDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 7.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3067, TARGET_ENE_0, 9999, 0, 0)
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
    if SpaceCheck(ai, goal, -45, 2) == true then
        if SpaceCheck(ai, goal, 45, 2) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                animationId = 5202
            else
                animationId = 5203
            end
        else
            animationId = 5202
        end
    elseif SpaceCheck(ai, goal, 45, 2) == true then
        animationId = 5203
    else
    end
    ai:SetTimer(0, 8)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f20_local2 = 20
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    if ai:GetNumber(1) == 1 then
        ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 180, 5)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 10
    local turnTime = 0
    local animationId = 5211
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    ai:SetTimer(1, 8)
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
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 15
    local f24_local3 = 10
    local goalLife = ai:GetRandam_Float(2, 4)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local random_2 = ai:GetRandam_Float(3, 5)
    local goalLife_2 = 3
    local turnTime = 0
    local distSpaceCheck = 3
    if stopDist <= distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
    elseif distanceEnemy <= f24_local3 then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife_2, 5211, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, distSpaceCheck)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), angleThreshold, true, true, -1)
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
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if Interupt_PC_Break(ai) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 5028 then
            if distanceEnemy <= 3 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 3, 3016, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 3510900 and ai:GetNumber(1) == 0 then
            ai:SetNumber(1, 1)
            ai:SetTimer(5, 14)
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 3510901 and ai:GetNumber(1) == 1 then
            ai:SetNumber(1, 0)
            goal:ClearSubGoal()
            ai:Replanning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(0) then
        ai:DeleteObserve(0)
        goal:ClearSubGoal()
        ai:Replanning()
        return true
    end
    if Interupt_Use_Item(ai, 2, 5) then
        if distanceEnemy <= 20 - ai:GetMapHitRadius(TARGET_SELF) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 3, 3012, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            return true
        else
            ai:Replanning()
            return true
        end
    end
    return false
end

Goal.Parry = function (ai, goal, f27_arg2)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local random = ai:GetRandam_Int(1, 100)
    local f27_local4 = 0
    if not ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) or not ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, 3) or ai:HasSpecialEffectId(TARGET_ENE_0, 109012) then
    elseif ai:IsTargetGuard(TARGET_SELF) then
        if ai:HasSpecialEffectId(TARGET_ENE_0, 109970) then
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109970) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3101, TARGET_ENE_0, 9999, 0)
        return true
    else
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
        return true
    end
    return false
end

Goal.Damaged = function (ai, goal, f28_arg2)
    local goalLife = 3
    if SpaceCheck(ai, goal, 180, 2) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
        return true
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
    local eventRequest = ai:GetEventRequest(1)
    ai:SetNumber(0, ai:GetNumber(0) + 1)
    if kengekiEffect == 200200 or kengekiEffect == 200300 then
        if eventRequest == 10 then
            probabilities[10] = 100
        elseif ai:GetNumber(0) >= 2 then
            probabilities[4] = 100
        elseif distanceEnemy >= 3 then
            probabilities[1] = 0
            probabilities[2] = 100
            probabilities[4] = 0
            probabilities[11] = 50
        elseif distanceEnemy >= 1 then
            probabilities[1] = 100
            probabilities[2] = 0
            probabilities[4] = 0
            probabilities[11] = 200
        else
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[4] = 0
            probabilities[3] = 100
            probabilities[10] = 50
            probabilities[11] = 200
        end
    elseif kengekiEffect == 200201 or kengekiEffect == 200301 then
        if eventRequest == 10 then
            probabilities[50] = 100
        elseif ai:GetNumber(0) >= 2 then
            probabilities[7] = 100
        elseif distanceEnemy >= 1 then
            probabilities[5] = 100
            probabilities[6] = 50
            probabilities[7] = 0
            probabilities[8] = 50
        else
            probabilities[5] = 0
            probabilities[6] = 50
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[9] = 100
        end
    else
        probabilities[50] = 100
    end
    probabilities[1] = SetCoolTime(ai, goal, 3060, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3061, 8, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3062, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3063, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3065, 8, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3066, 8, probabilities[6], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3015, 8, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3067, 8, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3068, 8, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3069, 8, probabilities[9], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3050, 25, probabilities[11], 0)
    probabilities[11] = SetCoolTime(ai, goal, 3007, 25, probabilities[11], 0)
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
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3060, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3061, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3062, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3063, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(0, 0)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3065, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3066, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3067, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(0, 0)
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3068, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3069, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3064, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3050, TARGET_ENE_0, 9999, 0, 0)
    ai:SetTimer(6, 50)
    ai:SetNumber(5, 1)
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

