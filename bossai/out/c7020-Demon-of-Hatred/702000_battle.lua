RegisterTableGoal(GOAL_Busshi_Oni_702000_Battle, "GOAL_Busshi_Oni_702000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Busshi_Oni_702000_Battle, true)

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
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3702001)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3702002)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3702040)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107900)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5032)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5033)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5034)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5035)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5036)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 109250) then
        probabilities[23] = 50
        probabilities[26] = 100
    elseif eventRequest == 10 then
        if distanceEnemy >= 9 then
            probabilities[41] = 100
            probabilities[43] = 100
        else
            probabilities[40] = 100
            probabilities[44] = 100
        end
    elseif eventRequest == 20 then
        probabilities[32] = 100
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            probabilities[21] = 1
            probabilities[28] = 100
        else
            probabilities[21] = 100
        end
    elseif Common_ActivateAct(ai, goal, 0, 1) then
    elseif not ai:HasSpecialEffectId(TARGET_SELF, 5022) then
        probabilities[45] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3702001) and ai:GetNinsatsuNum() == 2 then
        probabilities[31] = 100
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[21] = 1
        probabilities[22] = 500
        probabilities[24] = 1
    elseif not ai:HasSpecialEffectId(TARGET_SELF, 5022) then
        probabilities[45] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3702001) then
        if distanceEnemy >= 30 then
            if ai:IsFinishTimer(3) == true then
                probabilities[3] = 300
            end
            probabilities[11] = 10
            probabilities[13] = 10
            probabilities[35] = 680
        elseif distanceEnemy >= 25 then
            if ai:IsFinishTimer(3) == true then
                probabilities[3] = 300
            end
            probabilities[11] = 100
            probabilities[13] = 50
            probabilities[35] = 550
        elseif distanceEnemy >= 20 then
            if ai:IsFinishTimer(3) == true then
                probabilities[1] = 30
                probabilities[3] = 300
                probabilities[5] = 20
                probabilities[6] = 150
            end
            probabilities[11] = 300
            probabilities[13] = 200
        elseif distanceEnemy >= 15 then
            if ai:IsFinishTimer(3) == true then
                probabilities[1] = 20
                probabilities[3] = 210
                probabilities[5] = 20
                probabilities[6] = 150
            end
            probabilities[11] = 300
            probabilities[13] = 200
        elseif distanceEnemy >= 10 then
            if ai:IsFinishTimer(3) == true then
                probabilities[1] = 20
                probabilities[3] = 260
                probabilities[5] = 20
                probabilities[6] = 120
                probabilities[8] = 130
            end
            probabilities[11] = 300
            probabilities[13] = 150
        elseif distanceEnemy >= 5 then
            probabilities[1] = 150
            probabilities[5] = 450
            probabilities[6] = 50
            probabilities[8] = 350
            probabilities[24] = 150
        elseif distanceEnemy >= 3 then
            if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
                probabilities[19] = 200
            end
            probabilities[1] = 30
            probabilities[2] = 310
            probabilities[5] = 30
            probabilities[8] = 30
            probabilities[10] = 200 * ai:GetNumber(4)
            probabilities[22] = 50
            probabilities[24] = 150
            probabilities[29] = 150 * ai:GetNumber(4)
        elseif distanceEnemy >= 2 then
            if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
                probabilities[19] = 200
            end
            probabilities[2] = 70
            probabilities[8] = 130
            probabilities[10] = 200 * ai:GetNumber(4)
            probabilities[17] = 200
            probabilities[22] = 100
            probabilities[24] = 200
            probabilities[29] = 150 * ai:GetNumber(4)
        else
            if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
                probabilities[19] = 300
            end
            probabilities[8] = 150
            probabilities[10] = 250 * ai:GetNumber(4)
            probabilities[17] = 150
            probabilities[22] = 150
            probabilities[24] = 150
            probabilities[29] = 150 * ai:GetNumber(4)
        end
    elseif not ai:HasSpecialEffectId(TARGET_SELF, 3702005) then
        if not ai:HasSpecialEffectId(TARGET_SELF, 5020) then
            if distanceEnemy >= 30 then
                probabilities[34] = 100
            elseif distanceEnemy >= 15 then
                probabilities[24] = 999
                probabilities[34] = 1
            elseif distanceEnemy >= 5 then
                probabilities[10] = 499
                probabilities[22] = 400
                probabilities[24] = 100
                probabilities[29] = 500
                probabilities[34] = 1
            else
                probabilities[10] = 499
                probabilities[22] = 400
                probabilities[24] = 100
                probabilities[29] = 500
                probabilities[34] = 1
            end
        elseif distanceEnemy >= 35 then
            probabilities[11] = 5
            probabilities[13] = 5
            probabilities[34] = 490
            probabilities[35] = 100
            probabilities[37] = 400
        elseif distanceEnemy >= 30 then
            probabilities[11] = 5
            probabilities[13] = 5
            probabilities[34] = 240
            probabilities[35] = 100
            probabilities[37] = 650
        elseif distanceEnemy >= 25 then
            probabilities[11] = 10
            probabilities[13] = 10
            probabilities[34] = 200
            probabilities[35] = 450
            probabilities[37] = 80
        elseif distanceEnemy >= 20 then
            if ai:IsFinishTimer(3) == true then
                probabilities[1] = 20
                probabilities[5] = 20
                probabilities[6] = 180
                probabilities[9] = 350
            end
            probabilities[11] = 200
            probabilities[13] = 100
        elseif distanceEnemy >= 15 then
            if ai:IsFinishTimer(3) == true then
                probabilities[1] = 20
                probabilities[5] = 20
                probabilities[6] = 180
                probabilities[9] = 230
            end
            probabilities[11] = 150
            probabilities[13] = 90
        elseif distanceEnemy >= 10 then
            if ai:IsFinishTimer(3) == true then
                probabilities[1] = 20
                probabilities[5] = 20
                probabilities[6] = 120
                probabilities[8] = 130
                probabilities[9] = 260
            end
            probabilities[11] = 300
            probabilities[13] = 150
        elseif distanceEnemy >= 5 then
            probabilities[1] = 50
            probabilities[5] = 500
            probabilities[6] = 50
            probabilities[8] = 400
            probabilities[24] = 100
        elseif distanceEnemy >= 3 then
            if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
                probabilities[19] = 200
            end
            probabilities[1] = 30
            probabilities[2] = 330
            probabilities[5] = 30
            probabilities[8] = 30
            probabilities[10] = 200 * ai:GetNumber(4)
            probabilities[22] = 30 * ai:GetNumber(4)
            probabilities[24] = 150
            probabilities[29] = 150 * ai:GetNumber(4)
        elseif distanceEnemy >= 2 then
            if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
                probabilities[19] = 200
            end
            probabilities[2] = 70
            probabilities[8] = 130
            probabilities[10] = 150 * ai:GetNumber(4)
            probabilities[17] = 150
            probabilities[22] = 50
            probabilities[24] = 100
            probabilities[29] = 150 * ai:GetNumber(4)
        else
            if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
                probabilities[19] = 200
            end
            probabilities[8] = 200
            probabilities[10] = 200 * ai:GetNumber(4)
            probabilities[17] = 150
            probabilities[22] = 100
            probabilities[24] = 100
            probabilities[29] = 150 * ai:GetNumber(4)
        end
    elseif not ai:HasSpecialEffectId(TARGET_SELF, 5021) then
        if distanceEnemy >= 3 then
            probabilities[12] = 100
        else
            probabilities[12] = 50
            probabilities[22] = 1
            probabilities[24] = 150
        end
    elseif distanceEnemy >= 35 then
        if ai:IsFinishTimer(5) == false then
            probabilities[9] = 300
            probabilities[3] = 500
        end
        probabilities[11] = 5
        probabilities[13] = 5
        probabilities[34] = 240
        probabilities[35] = 250
        probabilities[37] = 500
    elseif distanceEnemy >= 30 then
        if ai:IsFinishTimer(5) == false then
            probabilities[9] = 500
            probabilities[3] = 500
        end
        probabilities[11] = 5
        probabilities[13] = 5
        probabilities[34] = 240
        probabilities[35] = 350
        probabilities[37] = 400
    elseif distanceEnemy >= 25 then
        if ai:IsFinishTimer(5) == false then
            probabilities[9] = 500
            probabilities[3] = 500
        end
        probabilities[11] = 60
        probabilities[13] = 60
        probabilities[34] = 250
        probabilities[35] = 430
        probabilities[37] = 200
    elseif distanceEnemy >= 20 then
        if ai:IsFinishTimer(3) == true then
            probabilities[9] = 250
        elseif ai:IsFinishTimer(5) == false then
            probabilities[9] = 500
            probabilities[3] = 500
        end
        probabilities[11] = 180
        probabilities[13] = 20
        probabilities[35] = 150
    elseif distanceEnemy >= 15 then
        if ai:IsFinishTimer(3) == true then
            probabilities[1] = 10
            probabilities[5] = 10
            probabilities[6] = 100
            probabilities[9] = 180
        end
        probabilities[11] = 150
        probabilities[12] = 150
        probabilities[13] = 100
    elseif distanceEnemy >= 10 then
        if ai:IsFinishTimer(3) == true then
            probabilities[1] = 20
            probabilities[5] = 20
            probabilities[6] = 100
            probabilities[8] = 100
            probabilities[9] = 210
        end
        probabilities[11] = 100
        probabilities[12] = 180
        probabilities[13] = 20
    elseif distanceEnemy >= 5 then
        probabilities[1] = 160
        probabilities[5] = 190
        probabilities[6] = 10
        probabilities[8] = 140
        probabilities[12] = 200
        probabilities[36] = 200
        probabilities[24] = 100
    elseif distanceEnemy >= 3 then
        if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
            probabilities[19] = 100
        end
        probabilities[1] = 30
        probabilities[2] = 180
        probabilities[5] = 30
        probabilities[8] = 30
        probabilities[10] = 250 * ai:GetNumber(4)
        probabilities[22] = 30
        probabilities[36] = 150 * ai:GetNumber(4)
        probabilities[24] = 50
        probabilities[29] = 150 * ai:GetNumber(4)
    elseif distanceEnemy >= 2 then
        if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
            probabilities[19] = 100
        end
        probabilities[2] = 50
        probabilities[8] = 100
        probabilities[10] = 250 * ai:GetNumber(4)
        probabilities[22] = 50
        probabilities[36] = 150 * ai:GetNumber(4)
        probabilities[24] = 50
        probabilities[29] = 150 * ai:GetNumber(4)
    else
        if ai:HasSpecialEffectId(TARGET_ENE_0, 3702085) then
            probabilities[19] = 100
        end
        probabilities[8] = 100
        probabilities[10] = 250 * ai:GetNumber(4)
        probabilities[22] = 50
        probabilities[36] = 300 * ai:GetNumber(4)
        probabilities[24] = 100
        probabilities[29] = 150 * ai:GetNumber(4)
    end
    if SpaceCheck(ai, goal, 0, 15) == false then
        probabilities[10] = 0
    end
    if SpaceCheck(ai, goal, 45, 15) == false and SpaceCheck(ai, goal, -45, 15) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -90, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, 15) == false then
        probabilities[29] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    if ai:IsFinishTimer(5) == false then
        probabilities[14] = 0
        probabilities[29] = 0
        probabilities[34] = 0
        probabilities[35] = 0
        probabilities[36] = 0
        probabilities[37] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 20, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3005, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3007, 20, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3008, 15, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3010, 20, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3015, 20, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3018, 10, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3019, 25, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3023, 20, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3025, 20, probabilities[10], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3026, 10, probabilities[10], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3032, 20, probabilities[11], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3036, 40, probabilities[12], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3037, 15, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3038, 50, probabilities[14], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3042, 50, probabilities[14], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3040, 10, probabilities[15], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3041, 10, probabilities[16], 1)
    probabilities[17] = SetCoolTime(ai, goal, 3047, 15, probabilities[17], 1)
    probabilities[18] = SetCoolTime(ai, goal, 3045, 10, probabilities[18], 1)
    probabilities[19] = SetCoolTime(ai, goal, 3046, 30, probabilities[19], 1)
    probabilities[22] = SetCoolTime(ai, goal, 5202, 10, probabilities[22], 1)
    probabilities[22] = SetCoolTime(ai, goal, 5203, 10, probabilities[22], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5201, 20, probabilities[24], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5211, 10, probabilities[24], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5202, 5, probabilities[24], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5203, 5, probabilities[24], 1)
    probabilities[29] = SetCoolTime(ai, goal, 5201, 10, probabilities[29], 1)
    probabilities[29] = SetCoolTime(ai, goal, 5211, 20, probabilities[29], 1)
    probabilities[29] = SetCoolTime(ai, goal, 5202, 5, probabilities[29], 1)
    probabilities[29] = SetCoolTime(ai, goal, 5203, 5, probabilities[29], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3036, 25, probabilities[33], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3048, 20, probabilities[34], 1)
    probabilities[35] = SetCoolTime(ai, goal, 3049, 15, probabilities[35], 1)
    probabilities[36] = SetCoolTime(ai, goal, 3044, 30, probabilities[36], 1)
    probabilities[36] = SetCoolTime(ai, goal, 3036, 30, probabilities[36], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3038, 30, probabilities[37], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3042, 30, probabilities[37], 1)
    probabilities[40] = SetCoolTime(ai, goal, 3019, 5, probabilities[40], 1)
    probabilities[41] = SetCoolTime(ai, goal, 3032, 5, probabilities[41], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3037, 5, probabilities[42], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3010, 5, probabilities[43], 1)
    probabilities[44] = SetCoolTime(ai, goal, 3046, 5, probabilities[44], 1)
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
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f3_local7 = 18 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local f3_local8 = 11 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(4, ai:GetNumber(4) + 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3002, TARGET_ENE_0, 999, 0)
    if not ai:HasSpecialEffectId(TARGET_SELF, 3702001) then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3092, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(4, ai:GetNumber(4) + 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 30 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 30 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 30 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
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
    local f6_local0 = 30 - ai:GetMapHitRadius(TARGET_SELF)
    local f6_local1 = 30 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local f6_local2 = 30 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local f6_local3 = 100
    local f6_local4 = 0
    local f6_local5 = 1.5
    local f6_local6 = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    if distanceEnemy <= 25 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 1, TARGET_ENE_0, 25, TARGET_ENE_0, true, -1)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3008, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, successDist_2, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 10.1 - ai:GetMapHitRadius(TARGET_SELF)
    local f8_local8 = 8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3015, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 9999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    ai:SetTimer(3, 15)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3018, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3019, TARGET_ENE_0, 8, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(4, ai:GetNumber(4) + 1, AI_TIMING_SET__ACTIVATE):TimingSetTimer(6, 20, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local stopDist = 19 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 19 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 19 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3023, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3025, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    ai:SetNumber(4, 1)
    ai:SetTimer(3, 15)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local stopDist = 20.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 20.5 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 20.5 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f13_local7 = 0
    local f13_local8 = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3032, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3033, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3034, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    local stopDist = 22 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 22 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 22 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1
    local turnTime = 0
    local animationId = 5201
    if distanceEnemy <= 3 and SpaceCheck(ai, goal, 180, 8) == true then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local turnTime_2 = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3036, TARGET_ENE_0, 9999, turnTime_2, turnFaceAngle, 0, 0):TimingSetTimer(5, 20, AI_TIMING_SET__UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    local stopDist = 24 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 24 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 24 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3037, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local f16_local0 = 30 - ai:GetMapHitRadius(TARGET_SELF)
    local f16_local1 = 30 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local f16_local2 = 30 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local f16_local3 = 100
    local f16_local4 = 0
    local f16_local5 = 1.5
    local f16_local6 = 3
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3038, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(4, 50, AI_TIMING_SET__UPDATE_ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3041, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetNumber(1, 0, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3047, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    ai:SetTimer(3, 15)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act18 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3045, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act19 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3046, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetNumber(4, ai:GetNumber(4) + 2, AI_TIMING_SET__ACTIVATE)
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
    if SpaceCheck(ai, goal, -45, 15) == true then
        if SpaceCheck(ai, goal, 45, 15) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                animationId = 5202
            else
                animationId = 5203
            end
        else
            animationId = 5202
        end
    elseif SpaceCheck(ai, goal, 45, 15) == true then
        animationId = 5203
    else
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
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
    local goalLife = 1
    local angleThreshold = ai:GetRandam_Int(30, 45)
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1
    local turnTime = 0
    local animationId = 5201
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
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    local stopDist = distanceYEnemy / math.tan(math.deg(30))
    local right = ai:GetRandam_Int(0, 1)
    if distanceYEnemy >= 5 then
        if stopDist + 1 <= distanceEnemy then
            if SpaceCheck(ai, goal, 0, 4) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
            elseif SpaceCheck(ai, goal, 0, 3) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
            end
        elseif distanceEnemy <= stopDist - 1 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
        else
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
            ai:SetNumber(10, right)
        end
    elseif SpaceCheck(ai, goal, 0, 4) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, 10, TARGET_SELF, false, -1)
    elseif SpaceCheck(ai, goal, 0, 3) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, 10, TARGET_SELF, true, -1)
    elseif SpaceCheck(ai, goal, 0, 1) == false then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 0.5, TARGET_ENE_0, 999, TARGET_ENE_0, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
        ai:SetNumber(10, right)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act28 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = ai:GetRandam_Float(4.5, 5.5)
    local goalLife_2 = 1.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = 0
    if distanceEnemy <= 5 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 4, TARGET_ENE_0, 10, TARGET_ENE_0, true, -1)
    elseif distanceEnemy <= 15 then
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
        end
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 10, TARGET_SELF, true, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act29 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1
    local turnTime = 0
    local animationId = 5211
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    ai:SetNumber(4, 1)
    ai:SetTimer(3, 15)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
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
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act31 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 20001, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act32 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f33_local1 = 3
    local f33_local2 = 3
    local f33_local3 = 3 + 2
    local f33_local4 = 100
    local f33_local5 = 0
    local f33_local6 = 1.5
    local f33_local7 = 3
    local random = ai:GetRandam_Int(1, 100)
    if ai:GetNumber(10) == 0 then
        if not ai:HasSpecialEffectId(TARGET_SELF, 5025) then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 2, 20010, POINT_EVENT, 0, 0, -1)
        else
            goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
        end
    elseif ai:GetNumber(10) == 2 then
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 3, TARGET_ENE_0, 2, TARGET_ENE_0, false, -1, AI_DIR_TYPE_ToL, 10)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act33 = function (ai, goal, paramTbl)
    local f34_local0 = 0
    local f34_local1 = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttack_SuccessAngle180, 10, 3036, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3037, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act34 = function (ai, goal, paramTbl)
    local f35_local0 = 1.5
    local f35_local1 = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 3, 3048, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act35 = function (ai, goal, paramTbl)
    local stopDist = 23 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 23 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 23 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy >= 21 then
        Approach_Act_Flex(ai, goal, stopDist + 3, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 1, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboAttack_SuccessAngle180, 2, 3049, TARGET_ENE_0, 9999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act36 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5
    local canRunDist = 10
    local forceRunMinDist = 20
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 8, TurnTime, FrontAngle, 0, 0)
    ai:SetNumber(4, 1)
    ai:SetTimer(3, 15)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act37 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1
    local turnTime = 0
    local f38_local3 = 5201
    local distanceEnemy_2 = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy_2 >= 40 then
        Approach_Act_Flex(ai, goal, 35, 35, 35, 0, 0, 5, 5)
    elseif distanceEnemy_2 <= 15 then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 3, 3042, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetTimer(4, 50, AI_TIMING_SET__UPDATE_ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act38 = function (ai, goal, paramTbl)
    local f39_local0 = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local f39_local1 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local f39_local2 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local f39_local3 = 100
    local f39_local4 = 0
    local f39_local5 = 1.5
    local f39_local6 = 3
    local f39_local7 = 18 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local f39_local8 = 11 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 5, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3005, TARGET_ENE_0, 8, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3006, TARGET_ENE_0, 999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act39 = function (ai, goal, paramTbl)
    local f40_local0 = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local f40_local1 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local f40_local2 = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local f40_local3 = 100
    local f40_local4 = 0
    local f40_local5 = 1.5
    local f40_local6 = 3
    local f40_local7 = 18 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local f40_local8 = 11 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 5, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3046, TARGET_ENE_0, 8, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act40 = function (ai, goal, paramTbl)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3019, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act41 = function (ai, goal, paramTbl)
    local stopDist = 20.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 20.5 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 20.5 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3032, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    if ai:IsFinishTimer(6) == true then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3033, TARGET_ENE_0, 9999, 0):TimingSetTimer(6, 20, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3034, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act42 = function (ai, goal, paramTbl)
    local stopDist = 24 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 24 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 24 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3037, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act43 = function (ai, goal, paramTbl)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 10
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local f44_local8 = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act44 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3046, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act45 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1
    local turnTime = 0
    local animationId = 5201
    if distanceEnemy <= 5 and SpaceCheck(ai, goal, 180, 15) == true then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    end
    local turnTime_2 = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3056, TARGET_ENE_0, 9999, turnTime_2, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if ai:GetSpecialEffectActivateInterruptType(0) == 5025 and distanceEnemy <= 2 then
            if distanceEnemy >= 0 and random >= 21 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 9999, 0)
            else
                ai:Replanning()
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5026 and distanceEnemy <= 2.5 then
            if distanceEnemy >= 0 and ai:IsFinishTimer(6) == true then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 8, 3019, TARGET_ENE_0, 9999, 0):TimingSetTimer(6, 20, AI_TIMING_SET__ACTIVATE)
            else
                ai:Replanning()
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5027 and distanceEnemy <= 3 then
            ai:Replanning()
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5036 and distanceEnemy <= 6 then
            if ai:HasSpecialEffectId(TARGET_SELF, 3702001) or ai:IsFinishTimer(3) == false then
                ai:Replanning()
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 9999, 0):TimingSetTimer(3, 15, AI_TIMING_SET__UPDATE_SUCCESS)
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5028 and distanceEnemy <= 6 then
            if ai:HasSpecialEffectId(TARGET_SELF, 3702005) and ai:IsFinishTimer(3) == true then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 9999, 0):TimingSetTimer(3, 15, AI_TIMING_SET__UPDATE_SUCCESS)
            else
                ai:Replanning()
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5029 and distanceEnemy <= 10 then
            if ai:HasSpecialEffectId(TARGET_SELF, 3702005) and ai:IsFinishTimer(3) == true then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 9999, 0):TimingSetTimer(3, 15, AI_TIMING_SET__UPDATE_SUCCESS)
            else
                ai:Replanning()
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5032 and distanceEnemy <= 0.5 then
            ai:Replanning()
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5034 then
            if distanceEnemy >= 18 then
                ai:Replanning()
            elseif distanceEnemy >= 10 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3039, TARGET_ENE_0, 18, 0)
            else
                ai:Replanning()
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5035 and ai:HasSpecialEffectId(TARGET_SELF, 3702005) then
            if distanceEnemy >= 14 then
                ai:Replanning()
            elseif distanceEnemy >= 5 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3052, TARGET_ENE_0, 18, 0)
            else
                ai:Replanning()
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5033 then
            if ai:IsFinishTimer(5) == false then
                if distanceEnemy <= 45 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 9999, 0)
                else
                    ai:Replanning()
                end
            elseif ai:HasSpecialEffectId(TARGET_SELF, 3702001) then
                if distanceEnemy <= 19 then
                    ai:Replanning()
                elseif distanceEnemy <= 23 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3049, TARGET_ENE_0, 9999, 0)
                else
                    ai:Replanning()
                end
            elseif not ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3048, TARGET_ENE_0, 9999, 0)
            elseif distanceEnemy <= 20 then
                if ai:HasSpecialEffectId(TARGET_SELF, 3702005) then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 9999, 0)
                else
                    ai:Replanning()
                end
            elseif distanceEnemy <= 23 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3049, TARGET_ENE_0, 9999, 0)
            elseif random >= 40 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3048, TARGET_ENE_0, 9999, 0)
            else
                ai:Replanning()
            end
        end
    end
    return false
end

Goal.Parry = function (ai, goal, f48_arg2)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local random = ai:GetRandam_Int(1, 100)
    local f48_local4 = 0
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

Goal.Damaged = function (ai, goal, f49_arg2)
    local goalLife = 3
    if SpaceCheck(ai, goal, 180, 15) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
        return true
    end
    return false
end

Goal.Kengeki_Activate = function (self, ai, goal, f50_arg3)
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
    if kengekiEffect == 200300 then
        if distanceEnemy >= 20 then
            probabilities[50] = 100
        else
            probabilities[50] = 100
        end
    elseif kengekiEffect == 200301 then
        if distanceEnemy >= 20 then
            probabilities[50] = 100
        else
            probabilities[50] = 100
        end
    elseif kengekiEffect == 200205 then
        if distanceEnemy >= 20 then
            probabilities[50] = 100
        else
            probabilities[50] = 100
        end
    elseif kengekiEffect == 200206 then
        if distanceEnemy >= 20 then
            probabilities[50] = 100
        else
            probabilities[50] = 100
        end
    else
        probabilities[50] = 100
    end
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[2] = REGIST_FUNC(ai, goal, self.Kengeki02)
    acts[10] = REGIST_FUNC(ai, goal, self.Kengeki10)
    acts[11] = REGIST_FUNC(ai, goal, self.Kengeki11)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, 3052, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(2, ai:GetNumber(2) + 1)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, 3092, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(2, ai:GetNumber(2) + 1)
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 6, 3056, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3093, TARGET_ENE_0, 9999, 0, 0)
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

