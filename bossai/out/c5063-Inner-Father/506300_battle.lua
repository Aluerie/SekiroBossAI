RegisterTableGoal(GOAL_NingunOsa_506300_Battle, "GOAL_NingunOsa_506300_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_NingunOsa_506300_Battle, true)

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
    local random = ai:GetRandam_Int(1, 100)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local eventRequest = ai:GetEventRequest()
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110010)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110125)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3506000)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3506030)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3506004)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3506021)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3506080)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3506022)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if ai:GetNumber(8) == 1 and ai:HasSpecialEffectId(TARGET_SELF, 3506030) and ai:HasSpecialEffectId(TARGET_SELF, 3506080) then
        probabilities[20] = 100
    elseif ai:GetNumber(9) == 1 and ai:HasSpecialEffectId(TARGET_SELF, 3506030) == false then
        probabilities[34] = 100
        probabilities[46] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3506030) or ai:HasSpecialEffectId(TARGET_SELF, 3506080) then
        probabilities[26] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200051) and ai:GetNumber(3) == 0 then
        probabilities[42] = 100
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            probabilities[21] = 1
            probabilities[28] = 100
        else
            probabilities[21] = 100
        end
    elseif Common_ActivateAct(ai, goal, 0, 1) then
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3506040) then
        if distanceEnemy > 8 then
            probabilities[39] = 200
        else
            probabilities[37] = 100
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) then
        probabilities[40] = 100
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        if distanceEnemy > 7 then
            probabilities[21] = 100
            probabilities[30] = 1
            probabilities[31] = 1
        elseif distanceEnemy > 5 then
            probabilities[21] = 1
            probabilities[30] = 100
            probabilities[31] = 50
        else
            probabilities[21] = 1
            probabilities[30] = 100
            probabilities[31] = 1
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5031) then
        if distanceEnemy >= 6.5 then
            probabilities[11] = 100
        else
            probabilities[3] = 100
        end
    elseif ai:GetNumber(5) >= 30 then
        if distanceEnemy >= 3 then
            probabilities[23] = 100
        else
            probabilities[7] = 100
            probabilities[24] = 100
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3506030) == false and ai:IsFinishTimer(1) and ai:HasSpecialEffectId(TARGET_SELF, 200051) and ai:HasSpecialEffectId(TARGET_SELF, 5034) == false and distanceEnemy <= 12 and distanceEnemy >= 3 then
        probabilities[20] = 100
    elseif distanceEnemy >= 10 then
        probabilities[1] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[6] = 100
        probabilities[8] = 200
        probabilities[9] = 150
        probabilities[10] = 0
        probabilities[11] = 100
        probabilities[12] = 300
        probabilities[15] = 200
        probabilities[17] = 300
        probabilities[30] = 0
        probabilities[31] = 100
        probabilities[35] = 500
        probabilities[45] = 300
    elseif distanceEnemy >= 7 then
        probabilities[1] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[6] = 100
        probabilities[8] = 200
        probabilities[9] = 150
        probabilities[10] = 0
        probabilities[11] = 100
        probabilities[12] = 250
        probabilities[15] = 200
        probabilities[17] = 300
        probabilities[30] = 0
        probabilities[31] = 100
        probabilities[32] = 200
        probabilities[43] = 100
    elseif distanceEnemy > 3 then
        probabilities[1] = 300
        probabilities[3] = 250
        probabilities[4] = 100
        probabilities[6] = 0
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 100
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[17] = 100
        probabilities[30] = 300
        probabilities[31] = 0
        probabilities[32] = 200
        probabilities[43] = 100
        if ai:GetNinsatsuNum() <= 1 and ai:HasSpecialEffectId(TARGET_SELF, 3506030) == false and ai:GetNumber(10) == 2 then
            probabilities[34] = 7
            probabilities[46] = 5
        end
    else
        probabilities[1] = 400
        probabilities[3] = 200
        probabilities[4] = 100
        probabilities[6] = 0
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[10] = 100
        probabilities[11] = 0
        probabilities[12] = 0
        probabilities[15] = 0
        probabilities[17] = 0
        probabilities[30] = 250
        probabilities[31] = 0
        probabilities[43] = 100
        if ai:GetNinsatsuNum() <= 1 and ai:HasSpecialEffectId(TARGET_SELF, 3506030) == false and ai:GetNumber(10) == 2 then
            probabilities[34] = 7
            probabilities[46] = 5
        end
    end
    if SpaceCheck(ai, goal, 45, 2) == false and SpaceCheck(ai, goal, -45, 2) == false then
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -90, 1) == false then
        probabilities[23] = 1
    end
    if SpaceCheck(ai, goal, 90, 5) == false and SpaceCheck(ai, goal, -90, 5) == false then
        probabilities[31] = 1
    end
    if SpaceCheck(ai, goal, -135, 3) == false and SpaceCheck(ai, goal, 135, 3) == false then
        probabilities[30] = 1
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 1
    end
    if staminaRatioSelf > 0.8 then
        probabilities[18] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 5, probabilities[1], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3020, 10, probabilities[3], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3021, 10, probabilities[3], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3022, 10, probabilities[3], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3023, 10, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3005, 4, probabilities[4], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3006, 8, probabilities[4], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3007, 8, probabilities[4], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3003, 15, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3010, 15, probabilities[7], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3064, 15, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3011, 10, probabilities[8], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3012, 10, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3015, 10, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3010, 15, probabilities[10], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3064, 15, probabilities[10], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3020, 10, probabilities[11], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3021, 10, probabilities[11], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3022, 10, probabilities[11], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3023, 10, probabilities[11], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3018, 10, probabilities[12], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3011, 10, probabilities[15], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3012, 10, probabilities[15], 1)
    probabilities[17] = SetCoolTime(ai, goal, 3033, 16, probabilities[17], 1)
    probabilities[18] = SetCoolTime(ai, goal, 3018, 25, probabilities[18], 1)
    probabilities[19] = SetCoolTime(ai, goal, 3049, 10, probabilities[19], 1)
    probabilities[20] = SetCoolTime(ai, goal, 3010, 25, probabilities[20], 1)
    probabilities[23] = SetCoolTime(ai, goal, 405002, 5, probabilities[23], 1)
    probabilities[23] = SetCoolTime(ai, goal, 405003, 5, probabilities[23], 1)
    probabilities[30] = SetCoolTime(ai, goal, 5202, 5, probabilities[30], 1)
    probabilities[30] = SetCoolTime(ai, goal, 5203, 5, probabilities[30], 1)
    probabilities[31] = SetCoolTime(ai, goal, 405012, 3, probabilities[31], 1)
    probabilities[31] = SetCoolTime(ai, goal, 405013, 3, probabilities[31], 1)
    probabilities[32] = SetCoolTime(ai, goal, 3048, 10, probabilities[32], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3093, 25, probabilities[34], 1)
    probabilities[35] = SetCoolTime(ai, goal, 3092, 10, probabilities[35], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3048, 10, probabilities[43], 1)
    probabilities[44] = SetCoolTime(ai, goal, 3049, 10, probabilities[44], 1)
    probabilities[46] = SetCoolTime(ai, goal, 3044, 25, probabilities[46], 1)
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
    acts[49] = REGIST_FUNC(ai, goal, self.Act49)
    acts[50] = REGIST_FUNC(ai, goal, self.Act50)
    acts[45] = REGIST_FUNC(ai, goal, self.Act45)
    acts[46] = REGIST_FUNC(ai, goal, self.Act46)
    acts[47] = REGIST_FUNC(ai, goal, self.Act47)
    acts[48] = REGIST_FUNC(ai, goal, self.Act48)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 4.2 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
    if random <= 30 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 3 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 5.8 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
        if random <= 80 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 5.8 - ai:GetMapHitRadius(TARGET_SELF), 0)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3024, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
        end
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 5.7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.7 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 5.7 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, 6.5 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act03 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnFaceAngle = 0
    local turnTime = 0
    if distanceEnemy <= 5 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3023, TARGET_ENE_0, 10 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3021, TARGET_ENE_0, 10 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3024, TARGET_ENE_0, 6.5 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 9999, turnTime, turnFaceAngle):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 2.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.8 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 2.8 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 0.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act05 = function (ai, goal, paramTbl)
    local stopDist = 3.3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.3 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 3.3 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3008, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act06 = function (ai, goal, paramTbl)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 999 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3014, TARGET_ENE_0, stopDist, 0):TimingSetNumber(5, ai:GetNumber(5) + 2, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3003, TARGET_ENE_0, 6.2 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act07 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    local f9_local2 = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f9_local2 = 0
            else
                f9_local2 = 1
            end
        else
            f9_local2 = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        f9_local2 = 1
    else
    end
    local random = ai:GetRandam_Float(2.5, 3.5)
    local random_2 = ai:GetRandam_Int(30, 45)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act08 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local distanceEnemy_2 = ai:GetDist(TARGET_ENE_0)
    local animationId = 3011
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 4.2 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 3 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 12, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 20, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3024, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act09 = function (ai, goal, paramTbl)
    local stopDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 9 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 9 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    if random <= 100 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3000, TARGET_ENE_0, 3 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 12, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3068, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3017, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 20, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 9999, 0, 0, 0, 360):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3024, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act10 = function (ai, goal, paramTbl)
    local stopDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f12_local7 = 0
    local f12_local8 = 0
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3010, TARGET_ENE_0, 11 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3018, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act11 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnFaceAngle = 0
    local turnTime = 0
    local number10 = ai:GetNumber(10)
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 10.7 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 2, AI_TIMING_SET__ACTIVATE)
    if random <= 60 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3003, TARGET_ENE_0, 6.2 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, 6.2 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act12 = function (ai, goal, paramTbl)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act13 = function (ai, goal, paramTbl)
    local stopDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3026, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act14 = function (ai, goal, paramTbl)
    local stopDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 999, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act15 = function (ai, goal, paramTbl)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3011, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 5.7 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3004, TARGET_ENE_0, 6.5 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 12, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 9999, turnTime, turnFaceAngle):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act16 = function (ai, goal, paramTbl)
    local stopDist = 3.3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.3 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 3.3 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3008, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 7, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3023, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3024, TARGET_ENE_0, 4.8 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(5) <= 30 - 10 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3000, TARGET_ENE_0, 4.2 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 11, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 5.8 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 21, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 25, AI_TIMING_SET__ACTIVATE)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act17 = function (ai, goal, paramTbl)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) - 0
    local stopDist_2 = 15 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local canRunDist = 15 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 15 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    if distanceEnemy <= 10 then
        Approach_Act_Flex(ai, goal, stopDist, 0, 0, 100, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 15 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3033, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    else
        Approach_Act_Flex(ai, goal, stopDist_2, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3033, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act18 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    if distanceEnemy <= 5 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 5201, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3045, TARGET_ENE_0, 9999, turnTime, turnFaceAngle):TimingSetTimer(2, 25, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act19 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3049, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3033, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act20 = function (ai, goal, paramTbl)
    local f22_local0 = 2.6
    local f22_local1 = 9999
    local f22_local2 = -1
    if ai:GetDist(TARGET_ENE_0) <= 5 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 15 - ai:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
    end
    ai:SetNumber(9, 1)
    if SpaceCheck(ai, goal, 180, 5) then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3043, TARGET_ENE_0, 9999, 0):TimingSetTimer(1, 30, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3042, TARGET_ENE_0, 9999, 0)
    end
    local f22_local3 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local f22_local4 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local f22_local5 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f22_local6 = 100
    local f22_local7 = 0
    local f22_local8 = 1.5
    local f22_local9 = 3
    local f22_local10 = 0
    local f22_local11 = 0
    if ai:GetNumber(8) == 1 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3033, TARGET_ENE_0, 10.7 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(8, 2, AI_TIMING_SET__ACTIVATE):TimingSetNumber(12, 0, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3033, TARGET_ENE_0, 10.7 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE):TimingSetNumber(12, 0, AI_TIMING_SET__ACTIVATE)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act21 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, -1, GOAL_RESULT_Success, true)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act22 = function (ai, goal, paramTbl)
    local f24_local0 = 2.6
    local f24_local1 = 9999
    local f24_local2 = -1
    if ai:GetDist(TARGET_ENE_0) <= 5 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 15 - ai:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
    end
    if SpaceCheck(ai, goal, 180, 5) then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3043, TARGET_ENE_0, 9999, 0):TimingSetTimer(1, 30, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3042, TARGET_ENE_0, 9999, 0):TimingSetTimer(1, 30, AI_TIMING_SET__ACTIVATE)
    end
    local f24_local3 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local f24_local4 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local f24_local5 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f24_local6 = 100
    local f24_local7 = 0
    local f24_local8 = 1.5
    local f24_local9 = 3
    local f24_local10 = 0
    local f24_local11 = 0
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act23 = function (ai, goal, paramTbl)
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
    local goalLife = ai:GetRandam_Float(2.5, 3.5)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, -1):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act24 = function (ai, goal, paramTbl)
    local goalLife = 3
    local turnTime = 0
    local goalLife_2 = ai:GetRandam_Float(2.5, 3.5)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    if SpaceCheck(ai, goal, 180, 5) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
        goalLife_2 = 2.5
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
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife_2, TARGET_ENE_0, right, angleThreshold, true, true, -1):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2, 4)
    local stopDist = ai:GetRandam_Float(1, 3)
    local guardStateId = -1
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId):SetTargetRange(0, -99, 10)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 10, TARGET_SELF, 0, 0, 0)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act27 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    local stopDist = distanceYEnemy / math.tan(math.deg(30))
    local right = ai:GetRandam_Int(0, 1)
    ai:SetNumber(10, right)
    if distanceYEnemy >= 3 then
        if stopDist + 1 <= distanceEnemy then
            if SpaceCheck(ai, goal, 0, 4) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
            elseif SpaceCheck(ai, goal, 0, 3) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
            end
        elseif distanceEnemy <= stopDist - 1 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1):SetTargetRange(0, -99, 12)
        end
    elseif SpaceCheck(ai, goal, 0, 4) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, 0, TARGET_SELF, false, -1)
    elseif SpaceCheck(ai, goal, 0, 3) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, 0, TARGET_SELF, true, -1)
    elseif SpaceCheck(ai, goal, 0, 1) == false then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 0.5, TARGET_ENE_0, 999, TARGET_ENE_0, true, -1):SetTargetRange(0, -99, 12)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1):SetTargetRange(0, -99, 12):TimingSetNumber(5, ai:GetNumber(5) - 30, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act28 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = ai:GetRandam_Float(3, 3.5)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = ai:GetRandam_Int(0, 1)
    if distanceEnemy <= 5 then
        if SpaceCheck(ai, goal, 180, 1) == true then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 3, TARGET_ENE_0, 6, TARGET_ENE_0, true, guardStateId)
        else
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
        end
    elseif distanceEnemy <= 7 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    elseif distanceEnemy <= 8 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 3, TARGET_SELF, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act29 = function (ai, goal, paramTbl)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3011, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 5.7 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3004, TARGET_ENE_0, 6.5 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 12, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act30 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local f32_local2 = -1
    local f32_local3 = 0
    if SpaceCheck(ai, goal, -135, 1) == true then
        if SpaceCheck(ai, goal, 135, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f32_local3 = 0
            else
                f32_local3 = 1
            end
        else
            f32_local3 = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        f32_local3 = 1
    else
    end
    local f32_local4 = 1.8
    local random = ai:GetRandam_Int(30, 45)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202 + f32_local3, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act31 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    local right = 0
    if SpaceCheck(ai, goal, -90, 5) == true then
        if SpaceCheck(ai, goal, 90, 5) == true then
            if random <= 50 then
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
    local goalLife = 1.8
    local angleThreshold = ai:GetRandam_Int(30, 45)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, false, true, guardStateId)
    ai:SetNumber(10, right)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act32 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnFaceAngle = 0
    local turnTime = 0
    if distanceEnemy <= 5 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 10 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act33 = function (ai, goal, paramTbl)
    local stopDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 4.2 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
    if random <= 30 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 3 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3017, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 5.8 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
        if random <= 80 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 5.8 - ai:GetMapHitRadius(TARGET_SELF), 0)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3024, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
        end
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act34 = function (ai, goal, paramTbl)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 0.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3093, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(9, 0, AI_TIMING_SET__ACTIVATE)
    ai:SetNumber(10, 0)
    return 0
end

Goal.Act35 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3092, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act36 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3035, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(1, 0)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act37 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    if ai:GetNumber(8) == 0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(8, 1, AI_TIMING_SET__ACTIVATE)
        ai:SetNumber(1, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        ai:SetNumber(1, 0)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act38 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    if ai:GetNumber(8) == 0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3037, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(8, 1, AI_TIMING_SET__ACTIVATE)
        ai:SetNumber(1, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3037, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        ai:SetNumber(1, 0)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act39 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    if ai:GetNumber(8) == 0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3038, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(8, 1, AI_TIMING_SET__ACTIVATE)
        ai:SetNumber(1, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3038, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        ai:SetNumber(1, 0)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act40 = function (ai, goal, paramTbl)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 6
    local runLife = 10
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act41 = function (ai, goal, paramTbl)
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife_2, TARGET_ENE_0, right, angleThreshold, true, true, -1):TimingSetNumber(5, ai:GetNumber(5) - 30, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act42 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, 10, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0):TimingSetTimer(1, 15, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act43 = function (ai, goal, paramTbl)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 0.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act44 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3049, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act45 = function (ai, goal, paramTbl)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 0.5
    local runLife = 1.5
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3039, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3092, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act46 = function (ai, goal, paramTbl)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 0.5
    local runLife = 1.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(9, 0, AI_TIMING_SET__ACTIVATE)
    ai:SetNumber(10, 0)
    return 0
end

Goal.Act47 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 11 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local distanceEnemy_2 = ai:GetDist(TARGET_ENE_0)
    local animationId = 3011
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 4.2 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 3 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 12, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3017, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 20, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3024, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    end
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act48 = function (ai, goal, paramTbl)
    local f50_local0 = 2.6
    local f50_local1 = 9999
    local f50_local2 = -1
    if ai:GetDist(TARGET_ENE_0) <= 5 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 15 - ai:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
    end
    if SpaceCheck(ai, goal, 180, 5) then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3043, TARGET_ENE_0, 9999, 0):TimingSetTimer(1, 30, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3042, TARGET_ENE_0, 9999, 0):TimingSetTimer(1, 30, AI_TIMING_SET__ACTIVATE)
    end
    local f50_local3 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local f50_local4 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local f50_local5 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f50_local6 = 100
    local f50_local7 = 0
    local f50_local8 = 1.5
    local f50_local9 = 3
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3033, TARGET_ENE_0, 10.7 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3048, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:GetNumber(10) == 0 then
        ai:SetNumber(10, 1)
    elseif ai:GetNumber(10) == 1 then
        ai:SetNumber(10, 2)
    end
    return 0
end

Goal.Act49 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    if ai:GetNumber(2) == 0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3035, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        ai:SetNumber(2, 1)
    elseif ai:GetNumber(2) == 1 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        ai:SetNumber(2, 2)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3038, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        ai:SetNumber(2, 0)
    end
    return 0
end

Goal.Act50 = function (ai, goal, paramTbl)
    local stopDist = 2.2
    local canRunDist = 2.2
    local forceRunMinDist = 2.2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3041, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Interrupt = function (self, ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local hasEffect3506030 = ai:HasSpecialEffectId(TARGET_SELF, 3506030)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) and hasEffect3506030 == false and self.Parry(ai, goal, 100, 0) then
        return true
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) and hasEffect3506030 == false and self.ShootReaction(ai, goal) then
        return true
    end
    if Interupt_PC_Break(ai) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 3506080 then
            ai:Replanning()
            return true
        elseif interruptEffect == 3506000 then
            if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3007, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 25, AI_TIMING_SET__ACTIVATE)
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3006, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 25, AI_TIMING_SET__ACTIVATE)
            end
        elseif interruptEffect == 3506004 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3034, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 25, AI_TIMING_SET__ACTIVATE)
        elseif interruptEffect == 3506030 then
            ai:Replanning()
            return true
        elseif interruptEffect == 5030 then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 280) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3028, TARGET_ENE_0, 9999, 0)
                return true
            elseif distanceEnemy >= 5 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3029, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif interruptEffect == 3506022 and ai:GetNinsatsuNum() <= 1 then
            ai:SetNumber(3, 1)
            return false
        end
    end
    if Interupt_Use_Item(ai, 4, 20) and hasEffect3506030 == false then
        if distanceEnemy <= 5 then
            ai:Replanning()
            return true
        elseif distanceEnemy <= 10.7 - ai:GetMapHitRadius(TARGET_SELF) - 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, 6.2 - ai:GetMapHitRadius(TARGET_SELF), 0, 0, 0, 0)
            return true
        else
            ai:Replanning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_InactivateSpecialEffect) then
        if ai:GetSpecialEffectInactivateInterruptType(0) == 110125 then
            ai:Replanning()
            return true
        elseif ai:GetSpecialEffectInactivateInterruptType(0) == 110010 then
            ai:Replanning()
            return true
        end
        return false
    end
    if ai:IsInterupt(INTERUPT_LoseSightTarget) and ai:IsActiveGoal(GOAL_COMMON_SidewayMove) then
        if ai:GetNumber(10) == 0 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, 1, ai:GetRandam_Int(30, 45), true, true, -1):SetTargetRange(0, -99, 10)
            return true
        elseif ai:GetNumber(10) == 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, 1, TARGET_ENE_0, 0, ai:GetRandam_Int(30, 45), true, true, -1):SetTargetRange(0, -99, 10)
            return true
        else
            ai:Replanning()
            return false
        end
    end
    if ai:IsInterupt(INTERUPT_TargetOutOfRange) and ai:IsTargetOutOfRangeInterruptSlot(0) then
        ai:Replanning()
        return false
    end
    return false
end

Goal.Parry = function (ai, goal, f54_arg2, f54_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f54_local1 = GetDist_Parry(ai)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local random_4 = ai:GetRandam_Int(1, 100)
    local random_5 = ai:GetRandam_Int(1, 100)
    local hasEffect109970 = ai:HasSpecialEffectId(TARGET_ENE_0, 109970)
    local hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH = ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_ATTACK_RUSH)
    if ai:IsFinishTimer(AI_TIMER_PARRY_INTERVAL) == false then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110450) then
        return false
    end
    ai:SetTimer(AI_TIMER_PARRY_INTERVAL, 0.1)
    if f54_arg2 == nil then
        f54_arg2 = 50
    end
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f54_local1) then
        if ai:HasSpecialEffectId(TARGET_SELF, 3506080) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 20006, TARGET_ENE_0, 9999, 0)
            return true
        elseif hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH then
            if ai:GetNinsatsuNum() <= 1 then
                if random_4 <= 30 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3039, TARGET_ENE_0, 9999, 0, 0)
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3103, TARGET_ENE_0, 9999, 0)
                end
            elseif random_4 <= 30 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3039, TARGET_ENE_0, 9999, 0, 0)
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3103, TARGET_ENE_0, 9999, 0)
            end
            return true
        elseif hasEffect109970 then
            if ai:HasSpecialEffectId(TARGET_SELF, 3506070) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3102, TARGET_ENE_0, 9999, 0)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3041, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif ai:GetNinsatsuNum() <= 1 then
            if random_4 <= 30 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3039, TARGET_ENE_0, 9999, 0, 0)
            elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109980) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
                return true
            elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f54_arg2 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3101, TARGET_ENE_0, 9999, 0)
                return true
            elseif ai:HasSpecialEffectId(TARGET_SELF, 3506070) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3102, TARGET_ENE_0, 9999, 0)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif random_4 <= 30 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3039, TARGET_ENE_0, 9999, 0, 0)
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109980) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            return true
        elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f54_arg2 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3101, TARGET_ENE_0, 9999, 0)
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, 3506070) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3102, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    else
        return false
    end
end

Goal.ShootReaction = function (ai, goal)
    local random = ai:GetRandam_Int(1, 100)
    if random <= 50 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3092, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
    end
    return true
end

Goal.Kengeki_Activate = function (self, ai, goal, f56_arg3)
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
    if ai:GetNinsatsuNum() <= 1 and ai:GetNumber(3) == 0 then
    elseif kengekiEffect == 200226 then
        probabilities[8] = 200
        probabilities[9] = 100
    elseif kengekiEffect == 200210 then
        if distanceEnemy >= 3 then
            probabilities[26] = 100
        else
            probabilities[1] = 100
            probabilities[5] = 100
            probabilities[11] = 100
            probabilities[12] = 300
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy >= 3 then
            probabilities[26] = 100
        else
            probabilities[2] = 100
            probabilities[4] = 100
            probabilities[12] = 200
        end
    elseif ai:GetNumber(5) >= 30 - 3 then
        probabilities[24] = 100
        probabilities[12] = 150
    elseif kengekiEffect == 200200 then
        if distanceEnemy >= 3 then
            probabilities[26] = 100
        else
            probabilities[1] = 100
            probabilities[3] = 150
            probabilities[6] = 100
            probabilities[5] = 200
        end
    elseif kengekiEffect == 200201 then
        if distanceEnemy >= 3 then
            probabilities[26] = 100
        else
            probabilities[2] = 100
            probabilities[7] = 100
            probabilities[13] = 250
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 3 then
            probabilities[26] = 100
        elseif ai:GetNumber(5) >= 30 then
            probabilities[1] = 100
            probabilities[6] = 100
            probabilities[3] = 100
            probabilities[5] = 500
        else
            probabilities[1] = 200
            probabilities[3] = 100
        end
    elseif kengekiEffect == 200216 then
        if distanceEnemy >= 3 then
            probabilities[26] = 100
        else
            probabilities[2] = 200
            probabilities[7] = 100
        end
    end
    probabilities[2] = SetCoolTime(ai, goal, 3066, 2, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3064, 5, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3068, 5, probabilities[4], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3060, 2, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3065, 2, probabilities[7], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3005, 4, probabilities[12], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3006, 8, probabilities[12], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3007, 8, probabilities[12], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3024, 5, probabilities[13], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[2] = REGIST_FUNC(ai, goal, self.Kengeki02)
    acts[3] = REGIST_FUNC(ai, goal, self.Kengeki03)
    acts[4] = REGIST_FUNC(ai, goal, self.Kengeki04)
    acts[5] = REGIST_FUNC(ai, goal, self.Kengeki05)
    acts[6] = REGIST_FUNC(ai, goal, self.Kengeki06)
    acts[7] = REGIST_FUNC(ai, goal, self.Kengeki07)
    acts[8] = REGIST_FUNC(ai, goal, self.Kengeki08)
    acts[9] = REGIST_FUNC(ai, goal, self.Kengeki09)
    acts[11] = REGIST_FUNC(ai, goal, self.Kengeki11)
    acts[12] = REGIST_FUNC(ai, goal, self.Kengeki12)
    acts[13] = REGIST_FUNC(ai, goal, self.Kengeki13)
    acts[15] = REGIST_FUNC(ai, goal, self.Act04)
    acts[16] = REGIST_FUNC(ai, goal, self.Act07)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Kengeki24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3061, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3066, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3064, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3068, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3063, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3060, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3065, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3090, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3091, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3026, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki12 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3005, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki13 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3024, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki24 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 5201, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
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

