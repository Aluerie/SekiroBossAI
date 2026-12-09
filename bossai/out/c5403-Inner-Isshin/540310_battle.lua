RegisterTableGoal(GOAL_Kensei_540310_Battle, "GOAL_Kensei_540310_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Kensei_540310_Battle, true)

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
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local f2_local6 = 0
    local f2_local7 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3540060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3540081)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5034)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3091)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 109031)
    if ai:GetNumber(6) == 0 and ai:GetTimer(11) > 0 then
        ai:SetNumber(6, 1)
    end
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            probabilities[21] = 1
            probabilities[28] = 100
        else
            probabilities[21] = 100
        end
    elseif Common_ActivateAct(ai, goal, 0, 1) then
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109031) then
        if distanceEnemy >= 10 then
            probabilities[4] = 100
        elseif distanceEnemy >= 6 then
            probabilities[6] = 100
            probabilities[9] = 100
        else
            probabilities[9] = 100
        end
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[21] = 100
        probabilities[22] = 100
    elseif ai:GetNumber(6) == 0 and ai:GetNinsatsuNum() <= 2 and ai:GetNumber(8) == 0 then
        probabilities[46] = 1200
    elseif ai:GetNumber(6) == 0 and ai:GetNinsatsuNum() <= 1 then
        if distanceEnemy >= 5 then
            probabilities[6] = 1000000000
        else
            probabilities[13] = 1000000000
        end
    elseif ai:GetNinsatsuNum() <= 1 and ai:GetNumber(9) == 0 then
        probabilities[48] = 1200
    elseif distanceEnemy >= 10 then
        probabilities[4] = 100
        probabilities[17] = 200
        probabilities[46] = 600
        if ai:GetNinsatsuNum() <= 1 then
            probabilities[48] = 600
        end
    elseif distanceEnemy >= 7 then
        probabilities[2] = 10
        probabilities[4] = 100
        probabilities[12] = 200
        probabilities[46] = 600
        probabilities[48] = 1200
    elseif distanceEnemy >= 5 then
        probabilities[2] = 10
        probabilities[5] = 0
        probabilities[6] = 5
        probabilities[10] = 10
        probabilities[40] = 15
        probabilities[8] = 25
        probabilities[46] = 600
        probabilities[48] = 600
    elseif distanceEnemy > 3 then
        probabilities[2] = 10
        probabilities[5] = 0
        probabilities[8] = 25
        probabilities[10] = 10
        probabilities[16] = 50
        if ai:GetNinsatsuNum() <= 1 then
        end
        if distanceEnemy < 4.5 - ai:GetMapHitRadius(TARGET_SELF) then
            probabilities[1] = 10
            if ai:GetNinsatsuNum() <= 1 then
            end
        end
    elseif distanceEnemy > 1 then
        probabilities[1] = 10
        probabilities[5] = 0
        probabilities[8] = 25
        probabilities[10] = 10
        probabilities[13] = 10
        probabilities[16] = 10
        if ai:GetNinsatsuNum() <= 1 then
        end
    else
        probabilities[1] = 10
        probabilities[10] = 10
        probabilities[13] = 10
    end
    if ai:IsFinishTimer(7) == false then
        probabilities[17] = 0
    end
    if ai:IsFinishTimer(5) == false then
        probabilities[10] = 0
    end
    if ai:GetNumber(0) == 1 and ai:IsFinishTimer(6) == true then
        probabilities[14] = 100
    end
    if ai:IsFinishTimer(6) == true then
        probabilities[14] = 0
        probabilities[40] = 0
    end
    if ai:GetNumber(5) == 1 and distanceEnemy > 5 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 140) then
        if ai:GetNinsatsuNum() >= 2 then
            ai:SetNumber(5, 0)
        else
            probabilities[45] = 100000
        end
    elseif ai:GetNumber(4) == 1 then
        probabilities[23] = 100000
    end
    if ai:GetNumber(5) == 1 then
        ai:SetNumber(5, 0)
    end
    if SpaceCheck(ai, goal, 45, 2) == false and SpaceCheck(ai, goal, -45, 2) == false then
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
    probabilities[1] = SetCoolTime(ai, goal, 3000, 20, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3004, 20, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3004, 20, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3007, 20, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3010, 20, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3009, 20, probabilities[6], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3056, 20, probabilities[6], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3020, 30, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3012, 20, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3013, 20, probabilities[10], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3015, 20, probabilities[11], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3024, 20, probabilities[12], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3022, 20, probabilities[13], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3055, 20, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3022, 20, probabilities[14], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3000, 20, probabilities[16], 1)
    probabilities[40] = SetCoolTime(ai, goal, 3004, 20, probabilities[40], 1)
    probabilities[41] = SetCoolTime(ai, goal, 3013, 20, probabilities[41], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3032, 20, probabilities[42], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3030, 20, probabilities[43], 1)
    probabilities[44] = SetCoolTime(ai, goal, 3010, 20, probabilities[44], 1)
    probabilities[45] = SetCoolTime(ai, goal, 3090, 30, probabilities[45], 1)
    probabilities[46] = SetCoolTime(ai, goal, 3039, 25, probabilities[46], 1)
    probabilities[46] = SetCoolTime(ai, goal, 3040, 25, probabilities[46], 1)
    probabilities[48] = SetCoolTime(ai, goal, 3040, 25, probabilities[48], 1)
    probabilities[48] = SetCoolTime(ai, goal, 3039, 25, probabilities[48], 1)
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
    acts[13] = REGIST_FUNC(ai, goal, self.Act13)
    acts[14] = REGIST_FUNC(ai, goal, self.Act14)
    acts[15] = REGIST_FUNC(ai, goal, self.Act15)
    acts[16] = REGIST_FUNC(ai, goal, self.Act16)
    acts[17] = REGIST_FUNC(ai, goal, self.Act17)
    acts[18] = REGIST_FUNC(ai, goal, self.Act18)
    acts[19] = REGIST_FUNC(ai, goal, self.Act19)
    acts[20] = REGIST_FUNC(ai, goal, self.Act20)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[29] = REGIST_FUNC(ai, goal, self.Act29)
    acts[30] = REGIST_FUNC(ai, goal, self.Act30)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    acts[32] = REGIST_FUNC(ai, goal, self.Act32)
    acts[33] = REGIST_FUNC(ai, goal, self.Act33)
    acts[34] = REGIST_FUNC(ai, goal, self.Act34)
    acts[35] = REGIST_FUNC(ai, goal, self.Act35)
    acts[36] = REGIST_FUNC(ai, goal, self.Act36)
    acts[37] = REGIST_FUNC(ai, goal, self.Act37)
    acts[38] = REGIST_FUNC(ai, goal, self.Act38)
    acts[39] = REGIST_FUNC(ai, goal, self.Act39)
    acts[40] = REGIST_FUNC(ai, goal, self.Act40)
    acts[41] = REGIST_FUNC(ai, goal, self.Act41)
    acts[42] = REGIST_FUNC(ai, goal, self.Act42)
    acts[43] = REGIST_FUNC(ai, goal, self.Act43)
    acts[44] = REGIST_FUNC(ai, goal, self.Act44)
    acts[45] = REGIST_FUNC(ai, goal, self.Act45)
    acts[46] = REGIST_FUNC(ai, goal, self.Act46)
    acts[47] = REGIST_FUNC(ai, goal, self.Act47)
    acts[48] = REGIST_FUNC(ai, goal, self.Act48)
    acts[49] = REGIST_FUNC(ai, goal, self.Act49)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local f3_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f3_local1 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f3_local2 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f3_local3 = 100
    local f3_local4 = 0
    local f3_local5 = 1.5
    local f3_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 3.6 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_3 = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    if random <= 35 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, successDist_2, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, successDist_3, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3005, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 8 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f5_local7 = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    if distanceEnemy <= 10 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3007, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local stopDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(5, 1)
    ai:SetTimer(1, 30)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local stopDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    if random <= 70 then
        if ai:GetNinsatsuNum() >= 2 or ai:GetTimer(11) > 0 then
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3056, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(11, 8, AI_TIMING_SET__ACTIVATE)
        end
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3026, TARGET_ENE_0, 9999, 0, 0)
    else
        if ai:GetNinsatsuNum() >= 2 or ai:GetTimer(11) > 0 then
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3056, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(11, 8, AI_TIMING_SET__ACTIVATE)
        end
        ai:SetNumber(5, 1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local f9_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f9_local2 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f9_local3 = 100
    local f9_local4 = 0
    local f9_local5 = 1.5
    local f9_local6 = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f9_local8 = 0
    local f9_local9 = 3
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local stopDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f10_local8 = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3032, TARGET_ENE_0, 9999, 0, 0)
        ai:SetNumber(5, 1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local stopDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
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

Goal.Act10 = function (ai, goal, paramTbl)
    local stopDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3013, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    if random >= 35 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3009, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local stopDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3025, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3026, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    local stopDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    if random <= 0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3024, TARGET_ENE_0, 10.5 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, DistToAtt2, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local turnTime = 0
    local turnFaceAngle = 0
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    if ai:IsFinishTimer(7) == true then
        if random <= 80 then
            if ai:GetNinsatsuNum() >= 2 or ai:GetTimer(11) > 0 then
                goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3055, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(11, 8, AI_TIMING_SET__ACTIVATE)
            end
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 10.5 - ai:GetMapHitRadius(TARGET_SELF) + 2, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(7, 20, AI_TIMING_SET__ACTIVATE)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        else
            if ai:GetNinsatsuNum() >= 2 or ai:GetTimer(11) > 0 then
                goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3055, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(11, 8, AI_TIMING_SET__ACTIVATE)
            end
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 10.5 - ai:GetMapHitRadius(TARGET_SELF) + 2, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(7, 20, AI_TIMING_SET__ACTIVATE)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        end
    else
        if ai:GetNinsatsuNum() >= 2 or ai:GetTimer(11) > 0 then
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3055, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(11, 8, AI_TIMING_SET__ACTIVATE)
        end
        if random_2 <= 50 then
            ai:SetNumber(4, 1)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3008, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(0, 0)
    ai:SetTimer(6, 60)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    local stopDist = 10.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 10.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3016, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    local stopDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    local stopDist = 13.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 13.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 13.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3023, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(7, 20, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act18 = function (ai, goal, paramTbl)
    local f20_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f20_local1 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f20_local2 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f20_local3 = 100
    local f20_local4 = 0
    local f20_local5 = 1.5
    local f20_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local f20_local10 = 3
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 3.6 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_3 = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local turnFaceAngle = 0
    if random <= 35 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, successDist_2, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, successDist_3, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act19 = function (ai, goal, paramTbl)
    local stopDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f21_local9 = 3
    local turnTime = 0
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3005, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    local stopDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local f22_local5 = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local f22_local9 = 3
    local f22_local10 = 0
    local walkLife = 4.5
    local random = ai:GetRandam_Int(30, 45)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    if distanceEnemy <= 10 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3007, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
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
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local f25_local2 = 20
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId):TimingSetNumber(4, 0, AI_TIMING_SET__ACTIVATE)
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
        animationId = 5201
        if false then
        else
        end
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    ai:SetNumber(5, 1)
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
    local stopDist = 8
    local stopDist_2 = 5
    local goalLife = ai:GetRandam_Float(2, 4)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    if distanceEnemy >= 8 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
    elseif distanceEnemy <= 5 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist_2, TARGET_ENE_0, true, -1)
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

Goal.Act29 = function (ai, goal, paramTbl)
    local stopDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f31_local9 = 3
    local f31_local10 = 0
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3005, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
    local f32_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, f32_local0 + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act31 = function (ai, goal, paramTbl)
    local f33_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, f33_local0 + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act32 = function (ai, goal, paramTbl)
    local f34_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, f34_local0 + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act33 = function (ai, goal, paramTbl)
    local f35_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, f35_local0 + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3029, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, DistToAtt2, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act34 = function (ai, goal, paramTbl)
    local f36_local0 = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, f36_local0 + 1, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3027, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3030, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3029, TARGET_ENE_0, DistToAtt2, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act35 = function (ai, goal, paramTbl)
    local stopDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f37_local8 = 3
    local turnTime = 0
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act36 = function (ai, goal, paramTbl)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    local stopDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3029, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act37 = function (ai, goal, paramTbl)
    local stopDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.3 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f39_local8 = 3
    local turnTime = 0
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f39_local10 = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3032, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        ai:SetNumber(5, 1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act38 = function (ai, goal, paramTbl)
    local stopDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 13 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local f40_local9 = 3
    local turnTime = 0
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnFaceAngle = 0
    if distanceEnemy <= 10 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3007, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act39 = function (ai, goal, paramTbl)
    local goalLife = 3
    local turnTime = 0
    local goalLife_2 = 4.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    if SpaceCheck(ai, goal, 180, 5) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
        goalLife_2 = 3.5
    end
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife_2, TARGET_ENE_0, right, angleThreshold, true, true, -1)
    return GETWELLSPACE_ODDS
end

Goal.Act40 = function (ai, goal, paramTbl)
    local stopDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3016, TARGET_ENE_0, DistToAtt1, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act41 = function (ai, goal, paramTbl)
    local stopDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3024, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act42 = function (ai, goal, paramTbl)
    local stopDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:GetNinsatsuNum() >= 2 or ai:GetTimer(11) > 0 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3056, TARGET_ENE_0, 7, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(11, 8, AI_TIMING_SET__ACTIVATE)
    end
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act43 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act44 = function (ai, goal, paramTbl)
    ai:DeleteObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    local stopDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3031, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act45 = function (ai, goal, paramTbl)
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3090, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act46 = function (ai, goal, paramTbl)
    local stopDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local f48_local8 = 3
    local turnTime = 0
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(8, 1, AI_TIMING_SET__ACTIVATE)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act47 = function (ai, goal, paramTbl)
    local stopDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f49_local8 = 3
    local turnTime = 0
    if distanceEnemy >= 3 then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act48 = function (ai, goal, paramTbl)
    local stopDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f50_local8 = 3
    local f50_local9 = 0
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:GetNumber(6) == 1 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act49 = function (ai, goal, paramTbl)
    local f51_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f51_local1 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f51_local2 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f51_local3 = 100
    local f51_local4 = 0
    local f51_local5 = 1.5
    local f51_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f51_local9 = 3
    local turnTime = 0
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 3.6 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_3 = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local turnFaceAngle = 0
    if random <= 35 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, successDist_2, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, successDist_3, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return Common_Parry(ai, goal, 100, 0, 1, 3102)
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    if Interupt_PC_Break(ai) then
        ai:Replanning()
        return true
    end
    if Interupt_Use_Item(ai, 10, 10) and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
        if distanceEnemy < 5.5 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3012, TARGET_ENE_0, 9999, 0)
            return true
        elseif distanceEnemy < 13 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3007, TARGET_ENE_0, 9999, 0)
            return true
        else
            ai:Replanning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 109031 and ai:HasSpecialEffectId(TARGET_SELF, 3540050) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 4, 3012, TARGET_ENE_0, 9999, 0)
            return true
        elseif interruptEffect == 3540081 and ai:HasSpecialEffectId(TARGET_SELF, 3540080) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, 3013, TARGET_ENE_0, 9999, 0, 0)
            ai:SetTimer(5, 7)
            return true
        elseif interruptEffect == 5027 and random <= 50 then
            if distanceEnemy <= 5 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3015, TARGET_ENE_0, 9999, 0, 0)
                return true
            end
        elseif interruptEffect == 5028 then
            ai:SetNumber(0, 1)
            return true
        elseif interruptEffect == 5031 then
            if random <= 100 and ai:IsInsideTargetEx(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 45, 5) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 2, 3028, TARGET_ENE_0, 9999, 0, 0)
                return true
            end
        elseif interruptEffect == 5034 and distanceEnemy >= 4 then
            goal:ClearSubGoal()
            if random > 40 then
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 9999, 0, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3005, TARGET_ENE_0, 9999, 0, 0)
            end
        end
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
        return true
    end
    return false
end

Goal.Kengeki_Activate = function (self, ai, goal, f53_arg3)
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
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    if staminaSelf <= 0 then
        probabilities[50] = 100
    elseif kengekiEffect == 200205 or kengekiEffect == 200200 then
        if distanceEnemy >= 5 then
            probabilities[9] = 100
            probabilities[11] = 50
        else
            probabilities[4] = 20
            probabilities[5] = 30
            probabilities[20] = 20
        end
    elseif kengekiEffect == 200206 or kengekiEffect == 200201 then
        if distanceEnemy >= 5 then
            probabilities[9] = 100
            probabilities[8] = 50
        else
            probabilities[1] = 40
            probabilities[4] = 20
            probabilities[20] = 20
        end
    elseif kengekiEffect == 200229 then
        if distanceEnemy >= 5 then
            probabilities[50] = 100
        else
            probabilities[3] = 40
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 5 then
            probabilities[50] = 100
        else
            probabilities[3] = 40
            probabilities[4] = 20
            probabilities[5] = 30
            probabilities[20] = 20
            if distanceEnemy <= 2 - ai:GetMapHitRadius(TARGET_SELF) - 0.5 then
                probabilities[4] = 100
                probabilities[20] = 35
            end
        end
    elseif kengekiEffect == 200216 then
        if distanceEnemy >= 5 then
            probabilities[50] = 100
        else
            probabilities[1] = 40
            probabilities[2] = 40
            probabilities[4] = 20
            probabilities[20] = 35
        end
    elseif kengekiEffect == 200210 then
        if distanceEnemy >= 5 then
            probabilities[50] = 100
            probabilities[11] = 50
        else
            probabilities[3] = 40
            probabilities[4] = 20
            probabilities[5] = 30
            probabilities[20] = 35
            probabilities[11] = 100
            if distanceEnemy <= 2 - ai:GetMapHitRadius(TARGET_SELF) - 0.5 then
                probabilities[4] = 100
                probabilities[20] = 30
            end
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy >= 5 then
            probabilities[50] = 100
            probabilities[8] = 50
        else
            probabilities[1] = 40
            probabilities[2] = 40
            probabilities[4] = 20
            probabilities[20] = 35
            probabilities[8] = 100
        end
    elseif kengekiEffect == 200225 then
        ai:SetNumber(3, ai:GetNumber(3) + 1)
        if distanceEnemy <= 2.5 - ai:GetMapHitRadius(TARGET_SELF) then
            probabilities[6] = 100
            probabilities[20] = 100
        else
            probabilities[36] = 100
            if ai:GetNumber(3) >= 2 then
                probabilities[31] = 100
            end
        end
    elseif kengekiEffect == 200226 then
        ai:SetNumber(3, ai:GetNumber(3) + 1)
        if distanceEnemy <= 2.5 - ai:GetMapHitRadius(TARGET_SELF) then
            probabilities[1] = 100
            probabilities[2] = 100
            probabilities[20] = 100
        else
            probabilities[35] = 100
            if ai:GetNumber(3) >= 2 then
                probabilities[31] = 100
                probabilities[32] = 100
            end
        end
    else
        probabilities[4] = 100
    end
    if ai:IsFinishTimer(6) == false then
        probabilities[8] = 0
        probabilities[11] = 0
    end
    if ai:IsFinishTimer(7) == false then
        probabilities[17] = 0
    end
    if ai:GetNumber(6) == 0 and ai:GetNinsatsuNum() <= 1 then
        probabilities[4] = 100
    end
    Set_ConsecutiveGuardCount(ai, kengekiEffect)
    probabilities[1] = SetCoolTime(ai, goal, 3013, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3000, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3012, 15, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3022, 15, probabilities[4], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3055, 15, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3011, 15, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3019, 15, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3011, 15, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3031, 30, probabilities[8], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3032, 30, probabilities[8], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3031, 30, probabilities[11], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3032, 30, probabilities[11], 1)
    probabilities[20] = SetCoolTime(ai, goal, 5201, 15, probabilities[20], 1)
    probabilities[30] = SetCoolTime(ai, goal, 3006, 15, probabilities[30], 1)
    probabilities[30] = SetCoolTime(ai, goal, 3014, 15, probabilities[30], 1)
    probabilities[31] = SetCoolTime(ai, goal, 3017, 15, probabilities[31], 1)
    probabilities[32] = SetCoolTime(ai, goal, 3018, 15, probabilities[32], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3031, 15, probabilities[33], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3032, 15, probabilities[34], 1)
    probabilities[35] = SetCoolTime(ai, goal, 3060, 15, probabilities[35], 1)
    probabilities[36] = SetCoolTime(ai, goal, 3065, 15, probabilities[36], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3026, 15, probabilities[37], 1)
    probabilities[38] = SetCoolTime(ai, goal, 3066, 10, probabilities[38], 1)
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
    acts[20] = REGIST_FUNC(ai, goal, self.Kengeki20)
    acts[30] = REGIST_FUNC(ai, goal, self.Kengeki30)
    acts[31] = REGIST_FUNC(ai, goal, self.Kengeki31)
    acts[32] = REGIST_FUNC(ai, goal, self.Kengeki32)
    acts[33] = REGIST_FUNC(ai, goal, self.Kengeki33)
    acts[34] = REGIST_FUNC(ai, goal, self.Kengeki34)
    acts[35] = REGIST_FUNC(ai, goal, self.Kengeki35)
    acts[36] = REGIST_FUNC(ai, goal, self.Kengeki36)
    acts[37] = REGIST_FUNC(ai, goal, self.Kengeki37)
    acts[38] = REGIST_FUNC(ai, goal, self.Kengeki38)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 9999, 0, 0)
    if random < 30 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3021, TARGET_ENE_0, 9999, 0, 0)
    end
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3002, TARGET_ENE_0, 4.5 - ai:GetMapHitRadius(TARGET_SELF), 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 5.9 - ai:GetMapHitRadius(TARGET_SELF), 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    if ai:IsFinishTimer(7) == true then
        goal:ClearSubGoal()
        if random <= 80 then
            if ai:GetNinsatsuNum() >= 2 then
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3055, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
            end
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 10.5 - ai:GetMapHitRadius(TARGET_SELF) + 2, upAngleThreshold, downAngleThreshold, 0, 0):TimingSetTimer(7, 20, AI_TIMING_SET__ACTIVATE)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
        else
            if ai:GetNinsatsuNum() >= 2 then
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3055, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
            end
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 10.5 - ai:GetMapHitRadius(TARGET_SELF) + 2, upAngleThreshold, downAngleThreshold, 0, 0):TimingSetTimer(7, 20, AI_TIMING_SET__ACTIVATE)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
        end
    else
        goal:ClearSubGoal()
        if ai:GetNinsatsuNum() >= 2 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3055, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
        end
        if random_2 <= 50 then
            ai:SetNumber(4, 1)
        end
    end
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(5, 1)
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3019, TARGET_ENE_0, 9999, 0, 0)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    else
        ai:SetNumber(5, 1)
    end
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    local f61_local0 = 0
    local f61_local1 = 0
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3031, TARGET_ENE_0, 9999, f61_local0, f61_local1, 0, 0)
    ai:SetTimer(6, 30)
    ai:SetNumber(5, 1)
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3019, TARGET_ENE_0, 9999, 0, 0)
    if ai:GetNinsatsuNum() >= 2 or 0 < ai:GetTimer(11) then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3009, TARGET_ENE_0, 7, upAngleThreshold, downAngleThreshold, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3056, TARGET_ENE_0, 7, upAngleThreshold, downAngleThreshold, 0, 0):TimingSetTimer(11, 8, AI_TIMING_SET__ACTIVATE)
    end
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    local f64_local0 = 0
    local f64_local1 = 0
    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3032, TARGET_ENE_0, 9999, f64_local0, f64_local1, 0, 0)
    ai:SetTimer(6, 30)
    ai:SetNumber(5, 1)
end

Goal.Kengeki20 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 5201, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    ai:SetNumber(4, 1)
    ai:SetNumber(5, 1)
end

Goal.Kengeki30 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(3, 0)
end

Goal.Kengeki31 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(3, 0)
end

Goal.Kengeki32 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3018, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(7, 20, AI_TIMING_SET__ACTIVATE)
    ai:SetNumber(3, 0)
end

Goal.Kengeki33 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3031, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(5, 1)
end

Goal.Kengeki34 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3032, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(5, 1)
end

Goal.Kengeki35 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3060, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki36 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3065, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3060, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki37 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3026, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki38 = function (ai, goal, paramTbl)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3066, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3019, TARGET_ENE_0, 9999, 0, 0)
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

