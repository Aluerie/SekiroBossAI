RegisterTableGoal(GOAL_NingyoRyu_520000_Battle, "GOAL_NingyoRyu_520000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_NingyoRyu_520000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    ai:SetStringIndexedNumber("targetDist", ai:GetDist(TARGET_ENE_0))
    ai:SetStringIndexedNumber("targetDistY", ai:GetDistYSigned(TARGET_ENE_0))
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5028)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5035)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5036)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5500)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3520013)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 106110)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 106111)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3520010)
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 15)
    ai:AddObserveRegion(1, TARGET_ENE_0, 2502301)
    local f2_local5 = 0
    if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
        f2_local5 = 3
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5020) then
        f2_local5 = 2
    else
        f2_local5 = 1
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 3520012) then
        probabilities[18] = 100
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
        probabilities[26] = 100
    elseif f2_local5 == 1 then
        if ai:GetNumber(0) == 0 then
            probabilities[5] = 300
        elseif distanceEnemy >= 70 then
            probabilities[5] = 300
            probabilities[3] = 100
        elseif distanceEnemy >= 50 then
            probabilities[3] = 150
            probabilities[9] = 200
            probabilities[11] = 150
            probabilities[14] = 100
        elseif distanceEnemy > 40 then
            probabilities[1] = 150
            probabilities[2] = 150
            probabilities[3] = 100
            probabilities[8] = 100
            probabilities[9] = 100
            probabilities[12] = 100
            probabilities[14] = 100
        elseif distanceEnemy > 30 then
            probabilities[1] = 100
            probabilities[2] = 100
            probabilities[4] = 400
            probabilities[6] = 100
            probabilities[8] = 100
        else
            probabilities[5] = 100
            probabilities[6] = 100
        end
    elseif f2_local5 == 2 then
        probabilities[5] = 10000
        if ai:GetNumber(1) == 0 then
            probabilities[5] = 100
            ai:SetNumber(1, 1)
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 9495) then
            probabilities[11] = 100
            probabilities[12] = 100
        elseif distanceEnemy >= 70 then
            probabilities[3] = 100
            probabilities[9] = 100
        elseif distanceYEnemy >= 10.5 then
            probabilities[3] = 100
            probabilities[8] = 200
        elseif distanceYEnemy >= 7.5 then
            probabilities[13] = 100
            probabilities[11] = 100
            probabilities[14] = 50
            probabilities[35] = 50
        elseif distanceYEnemy >= 4.5 then
            probabilities[13] = 100
            probabilities[12] = 100
            probabilities[14] = 50
            probabilities[35] = 50
        elseif distanceEnemy <= 35 then
            probabilities[6] = 1000
        else
            probabilities[3] = 100
            probabilities[9] = 100
            probabilities[14] = 100
        end
    elseif f2_local5 == 3 then
        if ai:GetNumber(2) == 0 then
            probabilities[5] = 100
            ai:SetNumber(2, 1)
            ai:SetTimer(1, 30)
        elseif distanceEnemy <= 30 then
            probabilities[5] = 100
            probabilities[6] = 100
        elseif ai:GetTimer(1) <= 0 then
            probabilities[47] = 100
            ai:SetTimer(1, 30)
        elseif distanceEnemy <= 36 then
            probabilities[40] = 100
            probabilities[41] = 100
            probabilities[43] = 100
        elseif distanceEnemy <= 50 then
            probabilities[40] = 100
            probabilities[41] = 100
            probabilities[44] = 100
        else
            probabilities[40] = 100
            probabilities[41] = 100
            probabilities[43] = 100
            probabilities[44] = 100
        end
    else
        probabilities[26] = 100
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 30, probabilities[1], 1)
    probabilities[1] = SetCoolTime(ai, goal, 3040, 30, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3000, 30, probabilities[2], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3040, 30, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3000, 15, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3001, 30, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3006, 40, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3007, 30, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3002, 15, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3035, 30, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3036, 30, probabilities[9], 1)
    probabilities[20] = SetCoolTime(ai, goal, 3020, 30, probabilities[20], 1)
    probabilities[31] = SetCoolTime(ai, goal, 3011, 30, probabilities[31], 1)
    probabilities[30] = SetCoolTime(ai, goal, 3013, 30, probabilities[30], 1)
    probabilities[32] = SetCoolTime(ai, goal, 3013, 30, probabilities[32], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3014, 30, probabilities[11], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3015, 15, probabilities[33], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3003, 15, probabilities[14], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3005, 30, probabilities[15], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3020, 30, probabilities[16], 1)
    probabilities[31] = SetCoolTime(ai, goal, 3013, 30, probabilities[31], 1)
    probabilities[31] = SetCoolTime(ai, goal, 3014, 30, probabilities[31], 1)
    probabilities[32] = SetCoolTime(ai, goal, 3013, 30, probabilities[32], 1)
    probabilities[32] = SetCoolTime(ai, goal, 3014, 30, probabilities[32], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3013, 15, probabilities[33], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3014, 15, probabilities[33], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3011, 30, probabilities[34], 1)
    probabilities[35] = SetCoolTime(ai, goal, 3011, 30, probabilities[35], 1)
    probabilities[40] = SetCoolTime(ai, goal, 3040, 10, probabilities[40], 1)
    probabilities[41] = SetCoolTime(ai, goal, 3041, 10, probabilities[41], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3043, 10, probabilities[42], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3044, 10, probabilities[43], 1)
    probabilities[44] = SetCoolTime(ai, goal, 3045, 10, probabilities[44], 1)
    probabilities[45] = SetCoolTime(ai, goal, 3044, 10, probabilities[45], 1)
    probabilities[46] = SetCoolTime(ai, goal, 3045, 10, probabilities[46], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[5] = REGIST_FUNC(ai, goal, self.Act05)
    acts[6] = REGIST_FUNC(ai, goal, self.Act06)
    acts[7] = REGIST_FUNC(ai, goal, self.Act07)
    acts[8] = REGIST_FUNC(ai, goal, self.Act08)
    acts[9] = REGIST_FUNC(ai, goal, self.Act09)
    acts[11] = REGIST_FUNC(ai, goal, self.Act11)
    acts[12] = REGIST_FUNC(ai, goal, self.Act12)
    acts[13] = REGIST_FUNC(ai, goal, self.Act13)
    acts[14] = REGIST_FUNC(ai, goal, self.Act14)
    acts[15] = REGIST_FUNC(ai, goal, self.Act15)
    acts[16] = REGIST_FUNC(ai, goal, self.Act16)
    acts[17] = REGIST_FUNC(ai, goal, self.Act17)
    acts[18] = REGIST_FUNC(ai, goal, self.Act18)
    acts[20] = REGIST_FUNC(ai, goal, self.Act20)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    acts[32] = REGIST_FUNC(ai, goal, self.Act32)
    acts[33] = REGIST_FUNC(ai, goal, self.Act33)
    acts[34] = REGIST_FUNC(ai, goal, self.Act34)
    acts[35] = REGIST_FUNC(ai, goal, self.Act35)
    acts[40] = REGIST_FUNC(ai, goal, self.Act40)
    acts[41] = REGIST_FUNC(ai, goal, self.Act41)
    acts[42] = REGIST_FUNC(ai, goal, self.Act42)
    acts[43] = REGIST_FUNC(ai, goal, self.Act43)
    acts[44] = REGIST_FUNC(ai, goal, self.Act44)
    acts[45] = REGIST_FUNC(ai, goal, self.Act45)
    acts[46] = REGIST_FUNC(ai, goal, self.Act46)
    acts[47] = REGIST_FUNC(ai, goal, self.Act47)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3000, TARGET_ENE_0, 9999, 0, 180)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3019, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3000, TARGET_ENE_0, 9999, 0, 180)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3016, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3000, TARGET_ENE_0, 9999, 0, 180)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3029, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3029, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3001, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3006, TARGET_ENE_0, 9999, 0, 180, 0, 0):TimingSetNumber(0, 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3007, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3008, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3002, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3035, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3036, TARGET_ENE_0, 9999, 0, 180)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3037, TARGET_ENE_0, 9999, 0, 180)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3014, TARGET_ENE_0, 9999, 0, 180, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3025, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3014, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3013, TARGET_ENE_0, 9999, 0, 180, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3024, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3013, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3011, TARGET_ENE_0, 9999, 0, 180)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3012, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3003, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3005, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3020, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3014, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3025, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act18 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 20, 3038, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 20, 3038, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 20, 3038, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3039, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3020, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act21 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3012, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3027, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act22 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3012, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3017, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 20001, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3043, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3015, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3028, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act31 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3022, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3013, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3014, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act32 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3023, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3014, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3013, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act33 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3015, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3002, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act34 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3011, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3018, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act36 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3011, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3012, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3027, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act35 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3011, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3012, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3027, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act40 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3040, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3049, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3049, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3049, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act41 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3041, TARGET_ENE_0, 9999, 0, 90, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3042, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act42 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3043, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act43 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3044, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act44 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3045, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act45 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3041, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3045, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act46 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 20, 3043, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act47 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 20, 3046, TARGET_ENE_0, 9999, 0, 180, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3047, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3034, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 5500 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackImmediateAction, 0.5, 20003, TARGET_SELF, 9999, 0, 0, 0, 0)
            return true
        end
        if interruptEffect == 106110 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3039, TARGET_ENE_0, 9999, 0)
            return true
        elseif interruptEffect == 106111 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3032, TARGET_ENE_0, 9999, 0)
            return true
        elseif interruptEffect == 3520013 then
            if distanceEnemy < 100 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3007, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif not ai:HasSpecialEffectId(TARGET_ENE_0, 106110) then
            if interruptEffect == 5027 then
                if distanceEnemy > 15 and distanceEnemy < 35 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3017, TARGET_ENE_0, 9999, 0, 0)
                    return true
                end
            elseif interruptEffect == 5028 then
                if distanceYEnemy > 3 and ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3021, TARGET_ENE_0, 9999, 0, 0)
                    return true
                end
            elseif interruptEffect == 5029 then
                if distanceEnemy < 30 and random <= 40 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3018, TARGET_ENE_0, 9999, 0, 0)
                    return true
                end
            elseif interruptEffect == 106110 and ai:DbgGetForceActIdx() == 7 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 20, 3030, TARGET_ENE_0, 9999, 0, 0)
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 20, 3032, TARGET_ENE_0, 9999, 0, 0)
                return true
            end
        end
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) then
        if ai:IsInsideObserve(0) then
            ai:Replanning()
            return true
        elseif ai:IsInsideObserve(1) then
            ai:Replanning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    return false
end

Goal.Damaged = function (f41_arg0, f41_arg1, f41_arg2)
    return false
end

Goal.ActAfter_AdjustSpace = function (ai, goal, paramTbl)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

