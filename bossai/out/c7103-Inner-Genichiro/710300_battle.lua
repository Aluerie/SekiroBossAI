RegisterTableGoal(GOAL_Rival_710300_Battle, "GOAL_Rival_710300_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Rival_710300_Battle, true)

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
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f2_local7 = ai:GetNinsatsuNum()
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3710010)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3710020)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3710030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3710031)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110010)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3710050)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110620)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    ai:DeleteObserve(0)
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
    elseif ai:GetNumber(7) == 0 and ai:HasSpecialEffectId(TARGET_SELF, 200050) then
        probabilities[14] = 600
    elseif distanceEnemy >= 7 and ai:GetNumber(7) == 1 and ai:GetNumber(10) == 0 then
        probabilities[49] = 50
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110030) then
        probabilities[28] = 100
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[21] = 100
        probabilities[22] = 1
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
        probabilities[27] = 100
    elseif distanceEnemy >= 7 then
        probabilities[7] = 600
        probabilities[10] = 300
        probabilities[14] = 600
        probabilities[15] = 600
        probabilities[16] = 600
        if ai:GetNinsatsuNum() <= 1 then
            probabilities[38] = 700
            probabilities[39] = 700
        else
            probabilities[35] = 200
        end
    elseif distanceEnemy >= 5 then
        probabilities[7] = 600
        probabilities[8] = 100
        probabilities[10] = 300
        probabilities[14] = 600
        probabilities[34] = 100
        probabilities[23] = 100
        probabilities[30] = 100
        if ai:GetNinsatsuNum() <= 1 then
            probabilities[38] = 700
            probabilities[39] = 700
        else
            probabilities[35] = 200
        end
    elseif distanceEnemy > 3 then
        probabilities[1] = 5
        probabilities[2] = 10
        probabilities[6] = 30
        probabilities[11] = 15
        probabilities[14] = 600
        probabilities[23] = 15
        probabilities[30] = 50
        if ai:GetNumber(7) == 1 then
            probabilities[49] = 50
        end
        if ai:GetNinsatsuNum() <= 1 then
            probabilities[38] = 700
            probabilities[39] = 700
        else
            probabilities[35] = 200
        end
    else
        probabilities[3] = 15
        probabilities[11] = 15
        probabilities[23] = 10
        probabilities[30] = 50
        probabilities[31] = 30
        if ai:GetNumber(7) == 1 then
            probabilities[49] = 50
        end
        if ai:IsFinishTimer(7) == true then
            probabilities[24] = 30
        end
    end
    if (ai:HasSpecialEffectId(TARGET_ENE_0, 109031) or ai:HasSpecialEffectId(TARGET_ENE_0, 110125)) and distanceEnemy <= 5 then
        probabilities[16] = 100
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 109900) then
        probabilities[1] = 5
        probabilities[2] = 5
        probabilities[3] = 5
        probabilities[9] = 0
        probabilities[11] = 5
        probabilities[10] = 5
        probabilities[14] = 0
        probabilities[15] = 0
        probabilities[35] = 0
        probabilities[36] = 0
        probabilities[48] = 30
    end
    if ai:GetNumber(2) == 1 then
        probabilities[23] = 6000
        ai:SetNumber(2, 0)
    end
    if ai:IsFinishTimer(0) == false then
        probabilities[3] = 0
        probabilities[6] = 1
    end
    if ai:IsFinishTimer(1) == false then
        probabilities[2] = 0
    end
    if ai:IsFinishTimer(3) == false then
        probabilities[24] = 0
    end
    if ai:IsFinishTimer(6) == false then
        probabilities[9] = 0
        probabilities[35] = 0
        probabilities[36] = 0
        if ai:GetNumber(9) == 1 then
            probabilities[38] = 0
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
        probabilities[8] = 0
        probabilities[15] = 0
        probabilities[19] = 0
        probabilities[34] = 0
        probabilities[48] = 0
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
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110621) then
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[31] = 10
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 15, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3004, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3005, 15, probabilities[3], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3007, 15, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3016, 15, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3038, 15, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3038, 15, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3092, 15, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3006, 15, probabilities[10], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3037, 15, probabilities[11], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3031, 15, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3026, 15, probabilities[14], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3014, 15, probabilities[15], 1)
    probabilities[17] = SetCoolTime(ai, goal, 3014, 15, probabilities[17], 1)
    probabilities[18] = SetCoolTime(ai, goal, 3014, 15, probabilities[18], 1)
    probabilities[30] = SetCoolTime(ai, goal, 3009, 15, probabilities[30], 1)
    probabilities[31] = SetCoolTime(ai, goal, 3045, 15, probabilities[31], 1)
    probabilities[32] = SetCoolTime(ai, goal, 3006, 15, probabilities[32], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3007, 15, probabilities[34], 1)
    probabilities[48] = SetCoolTime(ai, goal, 3013, 5, probabilities[48], 1)
    probabilities[49] = SetCoolTime(ai, goal, 3018, 5, probabilities[49], 1)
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
    acts[30] = REGIST_FUNC(ai, goal, self.Act30)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    acts[34] = REGIST_FUNC(ai, goal, self.Act34)
    acts[35] = REGIST_FUNC(ai, goal, self.Act35)
    acts[37] = REGIST_FUNC(ai, goal, self.Act37)
    acts[38] = REGIST_FUNC(ai, goal, self.Act38)
    acts[39] = REGIST_FUNC(ai, goal, self.Act39)
    acts[40] = REGIST_FUNC(ai, goal, self.Act40)
    acts[41] = REGIST_FUNC(ai, goal, self.Act41)
    acts[42] = REGIST_FUNC(ai, goal, self.Act42)
    acts[45] = REGIST_FUNC(ai, goal, self.Act45)
    acts[46] = REGIST_FUNC(ai, goal, self.Act46)
    acts[47] = REGIST_FUNC(ai, goal, self.Act47)
    acts[48] = REGIST_FUNC(ai, goal, self.Act48)
    acts[49] = REGIST_FUNC(ai, goal, self.Act49)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 3.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 3.6 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 3.4 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_3 = 3.4 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    if random <= 30 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, successDist_2, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3002, TARGET_ENE_0, successDist_3, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 3.5, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3010, TARGET_ENE_0, 5, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3025, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 2.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.2 - ai:GetMapHitRadius(TARGET_SELF) + 0.3
    local forceRunMinDist = 2.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local f5_local9 = 180
    local f5_local10 = 3
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, f5_local9, f5_local10)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetTimer(0, 7)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local stopDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local stopDist = 5.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 5.2 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetTimer(0, 5)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local stopDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF) - 2
    local forceRunMinDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3014, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3038, TARGET_ENE_0, 999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local stopDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3007, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3038, TARGET_ENE_0, 999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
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
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3040, TARGET_ENE_0, 4, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3041, TARGET_ENE_0, 3.5, 0)
    ai:SetTimer(6, 30)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local stopDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 10
    local runLife = 10
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetTimer(3, 10)
    GetWellSpace_Odds = 100
end

Goal.Act11 = function (ai, goal, paramTbl)
    local stopDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3037, TARGET_ENE_0, 6, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Act12 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3034, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3036, TARGET_ENE_0, 999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3031, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3018, TARGET_ENE_0, DistToAtt1, TurnTime, FrontAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local stopDist = 5.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local f16_local10 = 5.5 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    ai:SetNumber(7, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    local stopDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF) - 2
    local forceRunMinDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3014, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(7, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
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
    local f18_local10 = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    local stopDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF) - 2
    local forceRunMinDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3014, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3018, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(7, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act18 = function (ai, goal, paramTbl)
    local stopDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF) - 2
    local forceRunMinDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3014, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(7, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    local stopDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3062, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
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
    if SpaceCheck(ai, goal, -45, 2) == true then
        if SpaceCheck(ai, goal, 45, 2) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5203, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
            end
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
        end
    elseif SpaceCheck(ai, goal, 45, 2) == true then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5203, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
    else
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f24_local2 = 20
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    local right = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_R, 180, 5) then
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
    local goalLife = ai:GetRandam_Int(1.5, 3)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local turnTime = 0
    local animationId = 5201
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    if SpaceCheck(ai, goal, 180, 2) ~= true or SpaceCheck(ai, goal, 180, 4) ~= true or distanceEnemy > 4 then
    else
        animationId = 5201
        if false then
        else
        end
    end
    ai:SetNumber(2, 1)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(3, 30, AI_TIMING_SET__UPDATE_SUCCESS)
    if staminaRatioSelf <= 0.7 and ai:HasSpecialEffectId(TARGET_SELF, 200050) then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3044, TARGET_ENE_0, DistToAtt1, turnTime, FrontAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2, 4)
    local stopDist = ai:GetRandam_Float(1, 3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local guardStateId = -1
    if SpaceCheck(ai, goal, 180, 1) == true then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId)
    else
    end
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

Goal.Act30 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3038, TARGET_ENE_0, 999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act31 = function (ai, goal, paramTbl)
    local stopDist = 3.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 3.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3045, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act34 = function (ai, goal, paramTbl)
    local stopDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3007, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act35 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3040, TARGET_ENE_0, 9, turnTime, turnFaceAngle, 0, 0)
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3041, TARGET_ENE_0, 3.5, 0)
    ai:SetTimer(6, 30)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act36 = function (ai, goal, paramTbl)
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
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3040, TARGET_ENE_0, 4, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3049, TARGET_ENE_0, 3.5, 0)
    ai:SetTimer(6, 30)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act37 = function (ai, goal, paramTbl)
    local stopDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 10
    local runLife = 10
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f35_local7 = 3
    local f35_local8 = 360
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3045, TARGET_ENE_0, 9999, 360, 360, 360, 360)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 360, 360, 360, 360)
    ai:SetTimer(3, 10)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act38 = function (ai, goal, paramTbl)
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
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3040, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
    local random = ai:GetRandam_Int(1, 100)
    if random <= 30 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3026, TARGET_ENE_0, 999, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    end
    ai:SetTimer(6, 30)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act39 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy <= 4 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3026, TARGET_ENE_0, 999, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Oddsr
end

Goal.Act40 = function (ai, goal, paramTbl)
    local f38_local0 = 0
    local f38_local1 = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, 999, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Oddsr
end

Goal.Act48 = function (ai, goal, paramTbl)
    local stopDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF) - 2
    local forceRunMinDist = 8.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3013, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(7, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act49 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    local f40_local3 = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3038, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3026, TARGET_ENE_0, 999, 0):TimingSetNumber(10, 1, AI_TIMING_SET__ACTIVATE)
    ai:SetNumber(6, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local f41_local1 = ai:GetSpecialEffectInactivateInterruptType(0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local f41_local4 = ai:GetNinsatsuNum()
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return self.Parry(ai, goal, 100, 0)
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) and self.ShootReaction(ai, goal) then
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 3710020 then
            ai:SetNumber(0, 0)
            return true
        elseif interruptEffect == 3710030 and ai:HasSpecialEffectId(TARGET_SELF, 3710032) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 5, 3092, TARGET_ENE_0, 9999, 0)
            ai:SetTimer(6, 50)
            return true
        elseif interruptEffect == 5029 then
            return self.Damaged(ai, goal)
        elseif interruptEffect == 5031 then
            if distanceEnemy >= 4.5 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3049, TARGET_ENE_0, 9999, 0)
            end
        elseif interruptEffect == 5358 then
            if distanceEnemy >= 4.5 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3049, TARGET_ENE_0, 9999, 0)
            end
        elseif interruptEffect == 3710050 then
            if ai:HasSpecialEffectId(TARGET_ENE_0, 105025) or ai:HasSpecialEffectId(TARGET_ENE_0, 100320) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3026, TARGET_ENE_0, 999, 0)
            elseif random <= 50 and ai:HasSpecialEffectId(TARGET_SELF, 200050) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 5, 3023, TARGET_ENE_0, 9999, 0)
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_SidewayMove, 4, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, -1)
            end
        elseif interruptEffect == 110620 then
            ai:Replanning()
            return true
        end
    end
    if not Interupt_Use_Item(ai, 8, 5) or ai:HasSpecialEffectId(TARGET_SELF, 200051) and f41_local4 >= 2 then
    else
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3023, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        return true
    end
    return false
end

Goal.Parry = function (ai, goal, f42_arg2, f42_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f42_local1 = GetDist_Parry(ai)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local hasEffect109970 = ai:HasSpecialEffectId(TARGET_ENE_0, 109970)
    local hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH = ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_ATTACK_RUSH)
    local f42_local7 = 2
    if ai:HasSpecialEffectId(TARGET_SELF, 221000) then
        f42_local7 = 0
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221001) then
        f42_local7 = 1
    end
    if ai:IsFinishTimer(AI_TIMER_PARRY_INTERVAL) == false then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110450) or ai:HasSpecialEffectId(TARGET_ENE_0, 110501) or ai:HasSpecialEffectId(TARGET_ENE_0, 110500) then
        return false
    end
    ai:SetTimer(AI_TIMER_PARRY_INTERVAL, 0.1)
    if f42_arg2 == nil then
        f42_arg2 = 50
    end
    if f42_arg3 == nil then
        f42_arg3 = 0
    end
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 180, f42_local1) then
        if ai:HasSpecialEffectId(TARGET_SELF, 3710040) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3102, TARGET_ENE_0, 9999, 0)
            ai:SetTimer(5, 60)
            return true
        elseif hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3103, TARGET_ENE_0, 9999, 0)
            return true
        elseif hasEffect109970 then
            if ai:IsTargetGuard(TARGET_SELF) and ReturnKengekiSpecialEffect(ai) == false then
                return false
            elseif f42_local7 == 2 then
                return false
            elseif f42_local7 == 1 then
                if random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5211, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                    return true
                end
            elseif f42_local7 == 0 and random <= 100 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109980) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            return true
        elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f42_arg2 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    elseif ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f42_local1 + 1) then
        if random_3 <= f42_arg3 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5211, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            return true
        else
            return false
        end
    else
        return false
    end
end

Goal.Damaged = function (ai, goal, f43_arg2)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local random = ai:GetRandam_Int(1, 100)
    local f43_local4 = 0
    local goalLife = 3
    if random <= 15 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, TurnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(3, 6, UPDATE_SUCCESS)
        ai:SetNumber(2, 1)
        if ai:GetNumber(0) <= 3 then
            ai:SetNumber(0, 0)
        else
            ai:SetNumber(0, ai:GetNumber(0) - 3)
        end
        return true
    elseif random <= 30 and ai:HasSpecialEffectId(TARGET_SELF, 200050) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3009, TARGET_ENE_0, 9999, 0)
        ai:SetNumber(2, 1)
        if ai:GetNumber(0) <= 3 then
            ai:SetNumber(0, 0)
        else
            ai:SetNumber(0, ai:GetNumber(0) - 3)
        end
        return true
    else
    end
    return false
end

Goal.ShootReaction = function (f44_arg0, goal)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
    return true
end

Goal.Kengeki_Activate = function (self, ai, goal, f45_arg3)
    local kengekiEffect = ReturnKengekiSpecialEffect(ai)
    if kengekiEffect == 0 then
        return false
    end
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    if kengekiEffect == 200200 then
        ai:SetNumber(0, ai:GetNumber(0) + 1)
        if distanceEnemy >= 2.5 then
            probabilities[50] = 100
        elseif ai:GetNumber(0) >= 4 then
            probabilities[3] = 60
            probabilities[20] = 60
            probabilities[30] = 5
            probabilities[41] = 50
            probabilities[15] = 30
            probabilities[43] = 50
            probabilities[39] = 30
            if ai:GetNinsatsuNum() <= 1 then
                probabilities[12] = 100
            end
            if ai:GetNumber(6) == 0 then
                probabilities[32] = 20
            else
                probabilities[33] = 20
            end
        elseif ai:GetNumber(0) == 3 then
            probabilities[3] = 60
            probabilities[20] = 60
            probabilities[30] = 5
            probabilities[41] = 50
            probabilities[15] = 30
            probabilities[43] = 50
            probabilities[39] = 30
            if ai:GetNinsatsuNum() <= 1 then
                probabilities[12] = 100
            end
            if ai:GetNumber(3) == 0 then
                probabilities[1] = 50
                probabilities[7] = 50
            else
                probabilities[4] = 100
            end
        elseif ai:GetNumber(0) == 2 then
            probabilities[3] = 60
            probabilities[20] = 60
            probabilities[30] = 5
            probabilities[15] = 30
            probabilities[43] = 50
            probabilities[39] = 30
            if ai:GetNumber(3) == 0 then
                probabilities[1] = 50
                probabilities[7] = 50
            else
                probabilities[4] = 100
            end
        elseif ai:GetNumber(0) == 1 then
            probabilities[3] = 60
            probabilities[20] = 60
            probabilities[30] = 5
            probabilities[15] = 30
            probabilities[43] = 50
            probabilities[39] = 30
            if ai:GetNumber(3) == 0 then
                probabilities[1] = 50
                probabilities[7] = 50
            else
                probabilities[4] = 100
                if false then
                end
            end
        end
    elseif kengekiEffect == 200201 then
        if distanceEnemy >= 2.5 then
            probabilities[50] = 100
        elseif ai:GetNumber(0) >= 4 then
            probabilities[3] = 60
            probabilities[20] = 60
            probabilities[41] = 50
            probabilities[15] = 30
            probabilities[43] = 50
            probabilities[39] = 30
        elseif ai:GetNumber(0) == 3 then
            probabilities[3] = 60
            probabilities[20] = 60
            probabilities[41] = 50
            probabilities[15] = 30
            probabilities[43] = 50
            probabilities[39] = 30
            if ai:GetNumber(3) == 0 then
                probabilities[1] = 50
                probabilities[10] = 50
            else
                probabilities[4] = 100
                probabilities[22] = 50
            end
        elseif ai:GetNumber(0) == 2 then
            probabilities[3] = 60
            probabilities[20] = 60
            probabilities[15] = 30
            probabilities[43] = 50
            probabilities[39] = 30
            if ai:GetNumber(3) == 0 then
                probabilities[1] = 50
                probabilities[10] = 50
            else
                probabilities[4] = 100
                probabilities[22] = 50
            end
        elseif ai:GetNumber(0) == 1 then
            probabilities[3] = 60
            probabilities[20] = 60
            probabilities[15] = 30
            probabilities[43] = 50
            probabilities[39] = 30
            if ai:GetNumber(3) == 0 then
                probabilities[1] = 50
                probabilities[10] = 50
            else
                probabilities[4] = 100
                probabilities[22] = 50
                if false then
                end
            end
        end
    elseif kengekiEffect == 200210 then
        probabilities[2] = 100
        probabilities[17] = 100
        probabilities[41] = 50
        probabilities[31] = 50
    elseif kengekiEffect == 200211 then
        probabilities[2] = 100
        probabilities[10] = 50
        probabilities[31] = 50
        probabilities[41] = 50
    elseif kengekiEffect == 200216 then
        if distanceEnemy >= 2 then
            probabilities[50] = 10
        else
            ai:SetNumber(0, ai:GetNumber(0) + 1)
            if ai:GetNumber(0) >= 4 then
                probabilities[3] = 60
                probabilities[20] = 20
                probabilities[41] = 50
                probabilities[43] = 50
                if ai:GetNinsatsuNum() <= 1 then
                    probabilities[12] = 100
                end
                if ai:GetNumber(6) == 0 then
                    probabilities[32] = 50
                else
                    probabilities[33] = 50
                end
            elseif ai:GetNumber(0) == 3 then
                probabilities[3] = 60
                probabilities[20] = 20
                probabilities[43] = 50
                if ai:GetNinsatsuNum() <= 1 then
                    probabilities[12] = 100
                end
                if ai:GetNumber(3) == 0 then
                    probabilities[1] = 50
                    probabilities[30] = 50
                else
                    probabilities[14] = 50
                    probabilities[13] = 50
                end
            elseif ai:GetNumber(0) == 2 then
                probabilities[3] = 60
                probabilities[20] = 20
                probabilities[43] = 50
                if ai:GetNumber(3) == 0 then
                    probabilities[1] = 50
                    probabilities[30] = 50
                else
                    probabilities[14] = 50
                    probabilities[13] = 50
                end
            elseif ai:GetNumber(0) == 1 then
                probabilities[3] = 60
                probabilities[20] = 20
                probabilities[43] = 50
                probabilities[20] = 50
                if ai:GetNumber(3) == 0 then
                    probabilities[1] = 50
                    probabilities[30] = 50
                else
                    probabilities[14] = 50
                    probabilities[13] = 50
                    if false then
                    end
                end
            end
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 2 then
            probabilities[50] = 10
        else
            ai:SetNumber(0, ai:GetNumber(0) + 1)
            if ai:GetNumber(0) >= 4 then
                probabilities[20] = 20
                probabilities[41] = 50
                probabilities[31] = 15
                probabilities[43] = 10
                probabilities[39] = 10
                if ai:GetNinsatsuNum() <= 1 then
                    probabilities[12] = 100
                end
                if ai:GetNumber(6) == 0 then
                    probabilities[32] = 50
                else
                    probabilities[33] = 50
                end
            elseif ai:GetNumber(0) == 3 then
                probabilities[20] = 20
                probabilities[41] = 50
                probabilities[31] = 15
                probabilities[43] = 10
                if ai:GetNinsatsuNum() <= 1 then
                    probabilities[12] = 100
                end
                probabilities[39] = 10
                if ai:GetNumber(3) == 0 then
                    probabilities[1] = 50
                    probabilities[17] = 50
                else
                    probabilities[13] = 50
                    probabilities[14] = 50
                end
            elseif ai:GetNumber(0) == 2 then
                probabilities[20] = 20
                probabilities[31] = 15
                probabilities[43] = 10
                probabilities[39] = 10
                if ai:GetNumber(3) == 0 then
                    probabilities[1] = 50
                    probabilities[17] = 50
                else
                    probabilities[13] = 50
                    probabilities[14] = 50
                end
            elseif ai:GetNumber(0) == 1 then
                probabilities[20] = 20
                probabilities[31] = 15
                probabilities[43] = 10
                probabilities[39] = 10
                if ai:GetNumber(3) == 0 then
                    probabilities[1] = 50
                    probabilities[17] = 50
                else
                    probabilities[13] = 50
                    probabilities[14] = 50
                end
            else
            end
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
        probabilities[3] = 0
        probabilities[9] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[32] = 0
        probabilities[33] = 0
        probabilities[39] = 0
        probabilities[46] = 0
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200050) then
        probabilities[20] = 0
    end
    if SpaceCheck(ai, goal, 45, 2) == false and SpaceCheck(ai, goal, -45, 2) == false then
        probabilities[20] = 0
    end
    if ai:IsFinishTimer(6) == false then
        probabilities[40] = 0
        probabilities[48] = 0
    elseif ai:IsFinishTimer(6) == true and hpRatioSelf <= 0.75 then
        probabilities[40] = 50
        probabilities[48] = 50
    end
    probabilities[1] = SetCoolTime(ai, goal, 3050, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 5201, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3009, 10, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3055, 8, probabilities[4], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3060, 8, probabilities[7], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3018, 8, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3065, 8, probabilities[10], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3070, 8, probabilities[11], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3018, 8, probabilities[12], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3070, 8, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3076, 8, probabilities[14], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3031, 15, probabilities[15], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3070, 8, probabilities[16], 1)
    probabilities[17] = SetCoolTime(ai, goal, 3071, 8, probabilities[17], 1)
    probabilities[18] = SetCoolTime(ai, goal, 3004, 8, probabilities[18], 1)
    probabilities[20] = SetCoolTime(ai, goal, 5202, 15, probabilities[20], 1)
    probabilities[22] = SetCoolTime(ai, goal, 3070, 8, probabilities[22], 1)
    probabilities[30] = SetCoolTime(ai, goal, 3063, 15, probabilities[30], 1)
    probabilities[31] = SetCoolTime(ai, goal, 3068, 15, probabilities[31], 1)
    probabilities[32] = SetCoolTime(ai, goal, 3018, 15, probabilities[32], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3007, 15, probabilities[33], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3037, 15, probabilities[34], 1)
    probabilities[35] = SetCoolTime(ai, goal, 3016, 8, probabilities[35], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3030, 8, probabilities[37], 1)
    probabilities[38] = SetCoolTime(ai, goal, 3030, 8, probabilities[38], 1)
    probabilities[39] = SetCoolTime(ai, goal, 3034, 15, probabilities[39], 1)
    probabilities[40] = SetCoolTime(ai, goal, 3040, 15, probabilities[40], 1)
    probabilities[41] = SetCoolTime(ai, goal, 3030, 15, probabilities[41], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3030, 15, probabilities[42], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3062, 15, probabilities[43], 1)
    probabilities[44] = SetCoolTime(ai, goal, 3067, 15, probabilities[44], 1)
    probabilities[45] = SetCoolTime(ai, goal, 3032, 15, probabilities[45], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[2] = REGIST_FUNC(ai, goal, self.Kengeki02)
    acts[3] = REGIST_FUNC(ai, goal, self.Kengeki03)
    acts[4] = REGIST_FUNC(ai, goal, self.Kengeki04)
    acts[5] = REGIST_FUNC(ai, goal, self.Kengeki05)
    acts[6] = REGIST_FUNC(ai, goal, self.Kengeki06)
    acts[7] = REGIST_FUNC(ai, goal, self.Kengeki07)
    acts[9] = REGIST_FUNC(ai, goal, self.Kengeki09)
    acts[10] = REGIST_FUNC(ai, goal, self.Kengeki10)
    acts[11] = REGIST_FUNC(ai, goal, self.Kengeki11)
    acts[12] = REGIST_FUNC(ai, goal, self.Kengeki12)
    acts[13] = REGIST_FUNC(ai, goal, self.Kengeki13)
    acts[14] = REGIST_FUNC(ai, goal, self.Kengeki14)
    acts[15] = REGIST_FUNC(ai, goal, self.Kengeki15)
    acts[16] = REGIST_FUNC(ai, goal, self.Kengeki16)
    acts[17] = REGIST_FUNC(ai, goal, self.Kengeki17)
    acts[18] = REGIST_FUNC(ai, goal, self.Kengeki18)
    acts[19] = REGIST_FUNC(ai, goal, self.Kengeki19)
    acts[20] = REGIST_FUNC(ai, goal, self.Kengeki20)
    acts[21] = REGIST_FUNC(ai, goal, self.Kengeki21)
    acts[22] = REGIST_FUNC(ai, goal, self.Kengeki22)
    acts[30] = REGIST_FUNC(ai, goal, self.Kengeki30)
    acts[31] = REGIST_FUNC(ai, goal, self.Kengeki31)
    acts[32] = REGIST_FUNC(ai, goal, self.Kengeki32)
    acts[33] = REGIST_FUNC(ai, goal, self.Kengeki33)
    acts[34] = REGIST_FUNC(ai, goal, self.Kengeki34)
    acts[35] = REGIST_FUNC(ai, goal, self.Kengeki35)
    acts[36] = REGIST_FUNC(ai, goal, self.Kengeki36)
    acts[37] = REGIST_FUNC(ai, goal, self.Kengeki37)
    acts[38] = REGIST_FUNC(ai, goal, self.Kengeki38)
    acts[39] = REGIST_FUNC(ai, goal, self.Kengeki39)
    acts[40] = REGIST_FUNC(ai, goal, self.Kengeki40)
    acts[41] = REGIST_FUNC(ai, goal, self.Kengeki41)
    acts[42] = REGIST_FUNC(ai, goal, self.Kengeki42)
    acts[43] = REGIST_FUNC(ai, goal, self.Kengeki43)
    acts[44] = REGIST_FUNC(ai, goal, self.Kengeki44)
    acts[45] = REGIST_FUNC(ai, goal, self.Kengeki45)
    acts[46] = REGIST_FUNC(ai, goal, self.Kengeki46)
    acts[47] = REGIST_FUNC(ai, goal, self.Kengeki47)
    acts[48] = REGIST_FUNC(ai, goal, self.Kengeki48)
    acts[49] = REGIST_FUNC(ai, goal, self.Kengeki49)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    ai:SetNumber(3, 1)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3050, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 5201, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(3, 30, AI_TIMING_SET__UPDATE_SUCCESS)
    ai:SetNumber(2, 1)
    if staminaRatioSelf <= 0.7 and ai:HasSpecialEffectId(TARGET_SELF, 200050) then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3044, TARGET_ENE_0, DistToAtt1, TurnTime, FrontAngle, 0, 0)
    end
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 999, 0, 0, 0, 0)
    local right = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_R, 180, 5) then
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
        right = 1
    end
    local goalLife = 4
    local angleThreshold = ai:GetRandam_Int(30, 45)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, -1)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    ai:SetNumber(3, 0)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3055, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3061, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3060, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, 999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3065, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3070, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki12 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    local f55_local3 = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3038, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3026, TARGET_ENE_0, 999, 0)
    ai:SetNumber(6, 1)
end

Goal.Kengeki13 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3075, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki14 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3076, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki15 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 7.8 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local successDist_2 = 0
    local random = ai
    successDist_2 = ai.GetMapHitRadius
    successDist_2 = successDist_2(random, TARGET_SELF)
    successDist_2 = 2.5 - successDist_2
    random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local random_3 = ai:GetRandam_Int(30, 45)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3031, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3019, TARGET_ENE_0, successDist_2, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3029, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3036, TARGET_ENE_0, 9999, 0, 0)
    end
    if random_2 <= 50 then
        ai:SetNumber(2, 1)
    end
end

Goal.Kengeki16 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3070, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3044, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki17 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3071, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki18 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki19 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3044, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki20 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local f63_local2 = 0
    if SpaceCheck(ai, goal, -135, 1) == true then
        if SpaceCheck(ai, goal, 135, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f63_local2 = 1
            else
                f63_local2 = 0
            end
        else
            f63_local2 = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        f63_local2 = 1
    else
    end
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 9999, 0, 0)
    return GETWELLSPACE_ODDS
end

Goal.Kengeki21 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki22 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3065, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki30 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3063, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(1, 10, AI_TIMING_SET__UPDATE_SUCCESS)
    ai:SetNumber(5, 0)
end

Goal.Kengeki31 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3068, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(1, 10, AI_TIMING_SET__UPDATE_SUCCESS)
    ai:SetNumber(5, 0)
end

Goal.Kengeki32 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    local f68_local3 = 7 - ai:GetMapHitRadius(TARGET_SELF)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(6, 1)
end

Goal.Kengeki33 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 7.8 - ai:GetMapHitRadius(TARGET_SELF)
    local f69_local4 = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3019, TARGET_ENE_0, successDist_2, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3029, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3019, TARGET_ENE_0, 9999, 0, 0)
    end
    ai:SetNumber(6, 0)
end

Goal.Kengeki34 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3037, TARGET_ENE_0, 6, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki35 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3016, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(5, 0)
end

Goal.Kengeki37 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local f72_local2 = ai:GetNinsatsuNum()
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3030, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
    if f72_local2 <= 1 then
        if random <= 75 then
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3031, TARGET_ENE_0, 9999, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3031, TARGET_ENE_0, 9999, 0, 0)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3031, TARGET_ENE_0, 9999, 0, 0)
    end
end

Goal.Kengeki38 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local f73_local2 = ai:GetNinsatsuNum()
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3030, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
    if f73_local2 <= 1 then
        if random <= 75 then
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, 9999, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, 9999, 0, 0)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3020, TARGET_ENE_0, 9999, 0, 0)
    end
    ai:SetNumber(4, 1)
end

Goal.Kengeki39 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 999 - ai:GetMapHitRadius(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3034, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3036, TARGET_ENE_0, 999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki40 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, 0, 0)
    if targetDist <= 4.5 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 4.5, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3049, TARGET_ENE_0, 999, 0)
    end
    ai:SetTimer(6, 50)
end

Goal.Kengeki41 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local f76_local2 = ai:GetNinsatsuNum()
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3030, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
    if f76_local2 <= 1 then
        if random <= 75 then
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3025, TARGET_ENE_0, 9999, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3025, TARGET_ENE_0, 9999, 0, 0)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3025, TARGET_ENE_0, 9999, 0, 0)
    end
end

Goal.Kengeki42 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local f77_local2 = ai:GetNinsatsuNum()
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3030, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
    if f77_local2 <= 1 then
        if random <= 75 then
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3032, TARGET_ENE_0, 9999, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3032, TARGET_ENE_0, 9999, 0, 0)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3032, TARGET_ENE_0, 9999, 0, 0)
    end
end

Goal.Kengeki43 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3062, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(2, 1)
end

Goal.Kengeki44 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3067, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(2, 1)
end

Goal.Kengeki45 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3045, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(0, 0)
end

Goal.Kengeki46 = function (ai, goal, paramTbl)
    local f81_local0 = 0
    local f81_local1 = 0
    local f81_local2 = 7.8 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f81_local3 = 0
    local staminaSelf = ai
    f81_local3 = ai.GetRandam_Int
    f81_local3 = f81_local3(staminaSelf, 1, 100)
    staminaSelf = ai:GetSp(TARGET_SELF)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3039, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(4, 10, AI_TIMING_SET__UPDATE_SUCCESS)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 2.5, TARGET_ENE_0, 0, angleThreshold, true, true, -1)
end

Goal.Kengeki47 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3038, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(4, 10, AI_TIMING_SET__UPDATE_SUCCESS)
end

Goal.Kengeki48 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3040, TARGET_ENE_0, 999, TurnTime, FrontAngle, 0, 0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy <= 4.5 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 4.5, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3049, TARGET_ENE_0, 999, 0)
    end
    ai:SetTimer(6, 50)
end

Goal.Kengeki49 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3040, TARGET_ENE_0, 4, TurnTime, FrontAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3049, TARGET_ENE_0, 3.5, 0)
    ai:SetTimer(6, 50)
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

