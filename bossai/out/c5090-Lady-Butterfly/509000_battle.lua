RegisterTableGoal(GOAL_Otyou_509000_Battle, "GOAL_Otyou_509000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Otyou_509000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceXZEnemy = ai:GetDistXZ(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local cooldown = ai:GetRandam_Int(15, 20)
    local eventRequest = ai:GetEventRequest()
    local random = ai:GetRandam_Int(1, 100)
    ai:DeleteObserve(0)
    ai:DeleteObserve(1)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200200)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200201)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200205)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200206)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200210)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200211)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200215)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200216)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200225)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200226)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200227)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200228)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200060)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200061)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200231)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3509020)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3509030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3509070)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3509100)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3509110)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 109031)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3531)
    if ai:HasSpecialEffectId(TARGET_ENE_0, 109900) then
        ai:SetNumber(6, 10)
    else
        ai:SetNumber(6, 1)
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5028) then
        probabilities[38] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5033) then
        if distanceXZEnemy >= 5 then
            probabilities[41] = 100
        elseif ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 2) == true then
            probabilities[42] = 100
        else
            probabilities[41] = 100
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110010) or ai:HasSpecialEffectId(TARGET_ENE_0, 110060) then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            probabilities[28] = 100
        else
            probabilities[21] = 100
        end
    elseif Common_ActivateAct(ai, goal, 0, 1) then
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        probabilities[21] = 1
        probabilities[24] = 100
        probabilities[29] = 0
    else
        if ai:GetTimer(10) > 0 then
            probabilities[3] = 100
            probabilities[4] = 100
            probabilities[18] = 100
            if distanceEnemy <= 6 then
                probabilities[37] = 100
            end
        end
        if ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) then
            if distanceEnemy >= 8 then
                probabilities[19] = 100
            elseif distanceEnemy >= 6 then
                probabilities[5] = 200
                probabilities[37] = 100
            elseif distanceEnemy > 4 then
                probabilities[16] = 100
            else
                probabilities[1] = 150
                probabilities[4] = 200
            end
        elseif ai:GetNumber(1) >= 20 then
            probabilities[23] = 100
            ai:SetTimer(4, 3)
            ai:SetNumber(1, 0)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200051) and ai:HasSpecialEffectId(TARGET_SELF, 200060) and ai:IsFinishTimer(0) == true and ai:IsFinishTimer(6) == true and eventRequest == -1 then
            if ai:HasSpecialEffectId(TARGET_SELF, 5031) then
                probabilities[8] = 100
            elseif distanceEnemy >= 7 then
                probabilities[8] = 100
            else
                probabilities[14] = 100
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200051) and ai:IsFinishTimer(6) == true and not ai:HasSpecialEffectId(TARGET_SELF, 5020) then
            if distanceEnemy >= 7 then
                probabilities[7] = 100
            else
                probabilities[11] = 100
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200051) and (hpRatioSelf <= 0.6 or staminaRatioSelf <= 0.8) and ai:IsFinishTimer(0) == true and ai:IsFinishTimer(6) == true and not ai:HasSpecialEffectId(TARGET_SELF, 200060) then
            if distanceEnemy >= 7 then
                probabilities[7] = 100
            else
                probabilities[11] = 100
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5032) then
            probabilities[5] = 100
        elseif ai:HasSpecialEffectId(TARGET_SELF, 3509070) then
            if distanceEnemy >= 15 then
                probabilities[20] = 100
            elseif distanceEnemy >= 10 then
                probabilities[22] = 1
                probabilities[23] = 100
            elseif distanceEnemy > 3 then
                probabilities[21] = 1
                probabilities[25] = 100
            else
                probabilities[21] = 1
                probabilities[24] = 1
                probabilities[25] = 10
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200060) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5031) then
                probabilities[30] = 100
                if distanceEnemy >= 5 then
                    probabilities[43] = 200
                end
            elseif distanceEnemy >= 10 then
                probabilities[12] = 100
                probabilities[22] = 1
                probabilities[23] = 100
                probabilities[32] = 300
            elseif distanceEnemy > 3 then
                probabilities[21] = 1
                probabilities[23] = 100
                probabilities[25] = 1
                probabilities[19] = 100
                probabilities[32] = 500
            else
                probabilities[1] = 30
                probabilities[3] = 50
                probabilities[4] = 50
                probabilities[10] = 50
                probabilities[21] = 1
                probabilities[24] = 200
                probabilities[25] = 100
                probabilities[32] = 300
            end
        else
            if ai:GetNumber(3) >= 3 then
                if distanceEnemy > 10 then
                    probabilities[20] = 100
                else
                    probabilities[2] = 100
                    probabilities[5] = 100
                    probabilities[15] = 100
                    probabilities[37] = 100
                end
            elseif distanceEnemy >= 7 then
                probabilities[3] = 100
                probabilities[9] = 100 * ai:GetNumber(6)
                probabilities[12] = 100
                probabilities[18] = 100
                probabilities[19] = 100 * ai:GetNumber(6)
                probabilities[23] = 450
            elseif distanceEnemy >= 5 then
                probabilities[1] = 150
                probabilities[3] = 150
                probabilities[4] = 150
                probabilities[5] = 150
                probabilities[12] = 100
                probabilities[16] = 150
                probabilities[19] = 100 * ai:GetNumber(6)
                probabilities[23] = 150
                if ai:IsFinishTimer(3) == true then
                    probabilities[24] = 100
                end
                if ai:HasSpecialEffectId(TARGET_ENE_0, 109900) then
                    probabilities[9] = 500
                end
            elseif distanceEnemy > 3 then
                probabilities[1] = 150
                probabilities[3] = 150
                probabilities[4] = 150
                probabilities[5] = 1
                probabilities[16] = 150
                probabilities[23] = 1
                if ai:HasSpecialEffectId(TARGET_ENE_0, 109900) then
                    probabilities[9] = 300
                end
            else
                probabilities[1] = 150
                probabilities[3] = 200
                probabilities[4] = 200
                probabilities[5] = 1
                probabilities[10] = 200
                probabilities[16] = 100
                probabilities[23] = 1
                if ai:HasSpecialEffectId(TARGET_ENE_0, 110623) then
                    probabilities[6] = 400
                    probabilities[45] = 600
                end
            end
            if not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_B, 3) then
                probabilities[23] = 50
                probabilities[24] = 0
            end
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 200030) then
        probabilities[1] = 0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5031) then
        probabilities[1] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[9] = 0
        probabilities[10] = 0
        probabilities[12] = 0
        probabilities[13] = 0
        probabilities[20] = 0
        probabilities[21] = 0
        probabilities[22] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[32] = 0
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 5031) then
        probabilities[30] = 0
        probabilities[31] = 0
    end
    if ai:IsFinishTimer(2) == false then
        probabilities[23] = 1
    end
    if ai:IsFinishTimer(3) == false then
        probabilities[32] = 0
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
    if SpaceCheck(ai, goal, 180, 2) == false then
        probabilities[25] = 0
    end
    if not ai:IsFinishTimer(7) then
        probabilities[16] = 0
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 109900) then
        probabilities[16] = 0
        probabilities[37] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3021, 15, probabilities[1], 1)
    probabilities[1] = SetCoolTime(ai, goal, 3222, 5, probabilities[1], 400)
    probabilities[2] = SetCoolTime(ai, goal, 3022, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3000, 13, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3004, 13, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3024, 13, probabilities[5], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3018, 10, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3019, 10, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3013, 10, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3008, 10, probabilities[10], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3222, 3, probabilities[10], 300)
    probabilities[12] = SetCoolTime(ai, goal, 3016, 10, probabilities[12], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3016, 5, probabilities[13], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3240, cooldown, probabilities[16], 1)
    probabilities[18] = SetCoolTime(ai, goal, 3033, 10, probabilities[18], 1)
    probabilities[18] = SetCoolTime(ai, goal, 3222, 3, probabilities[18], 500)
    probabilities[19] = SetCoolTime(ai, goal, 3032, 10, probabilities[19], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3024, 10, probabilities[15], 1)
    probabilities[17] = SetCoolTime(ai, goal, 3024, 10, probabilities[17], 1)
    probabilities[22] = SetCoolTime(ai, goal, 5202, 5, probabilities[22], 1)
    probabilities[22] = SetCoolTime(ai, goal, 5203, 5, probabilities[22], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3010, 5, probabilities[34], 1)
    probabilities[35] = SetCoolTime(ai, goal, 3028, 15, probabilities[35], 1)
    probabilities[35] = SetCoolTime(ai, goal, 3029, 15, probabilities[35], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3023, 20, probabilities[37], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3200, 20, probabilities[43], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3030, 5, probabilities[43], 1)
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
    acts[32] = REGIST_FUNC(ai, goal, self.Act32)
    acts[34] = REGIST_FUNC(ai, goal, self.Act34)
    acts[35] = REGIST_FUNC(ai, goal, self.Act35)
    acts[36] = REGIST_FUNC(ai, goal, self.Act36)
    acts[37] = REGIST_FUNC(ai, goal, self.Act37)
    acts[38] = REGIST_FUNC(ai, goal, self.Act38)
    acts[40] = REGIST_FUNC(ai, goal, self.Act40)
    acts[41] = REGIST_FUNC(ai, goal, self.Act41)
    acts[42] = REGIST_FUNC(ai, goal, self.Act42)
    acts[43] = REGIST_FUNC(ai, goal, self.Act43)
    acts[45] = REGIST_FUNC(ai, goal, self.Act45)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if SpaceCheck(ai, goal, 180, 4) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 10, AI_TIMING_SET__ACTIVATE):TimingSetNumber(3, ai:GetNumber(3) + 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(3, 0, AI_TIMING_SET__ACTIVATE)
    local f4_local10 = 3
    local f4_local11 = 0
    local animationId = 5202
    if SpaceCheck(ai, goal, -90, 2) == true then
        if SpaceCheck(ai, goal, 90, 2) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                animationId = 3026
            else
                animationId = 3027
            end
        else
            animationId = 3027
        end
    elseif SpaceCheck(ai, goal, 45, 2) == true then
        animationId = 3026
    else
        animationId = 3025
    end
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 4, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(0, 1)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, successDist_2, 0):TimingSetNumber(3, ai:GetNumber(3) + 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3002, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 7, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 3 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_3 = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(0, 1)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3005, TARGET_ENE_0, successDist_2, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3006, TARGET_ENE_0, successDist_3, 0):TimingSetNumber(3, ai:GetNumber(3) + 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:HasSpecialEffectId(TARGET_SELF, 5032) then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 5, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, 5, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 7, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3024, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3230, TARGET_ENE_0, 999, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 5, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, 5, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 7, AI_TIMING_SET__ACTIVATE)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(0, 1)
    local random_2 = ai:GetRandam_Int(30, 45)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3017, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(0, 1)
    local random_2 = ai:GetRandam_Int(30, 45)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3018, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 3, AI_TIMING_SET__ACTIVATE):TimingSetTimer(6, 10, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:HasSpecialEffectId(TARGET_SELF, 5031) then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3210, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(0, 60, AI_TIMING_SET__UPDATE_SUCCESS)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3019, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(0, 60, AI_TIMING_SET__UPDATE_SUCCESS)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local stopDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(0, 1)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3013, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random == 0 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3015, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(3, 0, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 7, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE):TimingSetNumber(3, ai:GetNumber(3) + 1, AI_TIMING_SET__ACTIVATE)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local stopDist = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 3 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 2.5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3008, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(3, ai:GetNumber(3) + 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3009, TARGET_ENE_0, successDist_2, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local turnTime = 0
    local f13_local1 = 0
    local random = ai:GetRandam_Int(0, 1)
    local random_2 = ai:GetRandam_Int(30, 45)
    if SpaceCheck(ai, goal, 180, 4) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(6, 10, AI_TIMING_SET__ACTIVATE):TimingSetTimer(1, 3, AI_TIMING_SET__UPDATE_SUCCESS)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, DistToAtt2, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3018, TARGET_ENE_0, DistToAtt2, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE):TimingSetTimer(6, 10, AI_TIMING_SET__ACTIVATE):TimingSetTimer(1, 3, AI_TIMING_SET__UPDATE_SUCCESS)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3016, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 3, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if SpaceCheck(ai, goal, 180, 4) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3016, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if SpaceCheck(ai, goal, 180, 4) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3019, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(0, 60, AI_TIMING_SET__UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 3)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3024, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(3, 0, AI_TIMING_SET__ACTIVATE)
    if random == 1 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 9999, 0)
    elseif random == 2 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3026, TARGET_ENE_0, 9999, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3027, TARGET_ENE_0, 9999, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3200, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3024, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3240, TARGET_ENE_0, 9999, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 2)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3030, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3220, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act18 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 2)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3033, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act19 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 2)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3032, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    local stopDist = 9
    local f22_local1 = 9 + 8
    local f22_local2 = 9 + 10
    local f22_local3 = 0
    local f22_local4 = 0
    local f22_local5 = 1.5
    local f22_local6 = 2
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:HasSpecialEffectId(TARGET_SELF, 3509070) then
        ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 4)
    end
    if ai:HasSpecialEffectId(TAEGET_SELF, 200060) and ai:HasSpecialEffectId(TAEGET_SELF, 3509070) then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act21 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    if ai:HasSpecialEffectId(TARGET_SELF, 3509070) then
        ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 4)
    end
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
    if ai:HasSpecialEffectId(TARGET_SELF, 3509070) then
        ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 4)
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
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
    local goalLife = 2
    local angleThreshold = ai:GetRandam_Int(30, 45)
    ai:SetNumber(10, right)
    if ai:HasSpecialEffectId(TARGET_SELF, 3509070) then
        ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 4)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    ai:SetTimer(2, 5)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local turnTime = 0
    local animationId = 5201
    if SpaceCheck(ai, goal, 180, 2) == true and SpaceCheck(ai, goal, 180, 4) == true and false then
    else
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 3509070) then
        ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 4)
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = 1
    local stopDist = 20
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local guardStateId = -1
    if ai:HasSpecialEffectId(TARGET_SELF, 3509070) then
        ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 4)
    end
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
    if distanceYEnemy >= 3 then
        if stopDist + 1 <= distanceEnemy then
            if SpaceCheck(ai, goal, 0, 4) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
            elseif SpaceCheck(ai, goal, 0, 3) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
            end
        elseif distanceEnemy <= stopDist - 1 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
        end
    elseif SpaceCheck(ai, goal, 0, 4) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, 0, TARGET_SELF, false, -1)
    elseif SpaceCheck(ai, goal, 0, 3) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, 0, TARGET_SELF, true, -1)
    elseif SpaceCheck(ai, goal, 0, 1) == false then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 0.5, TARGET_ENE_0, 999, TARGET_ENE_0, true, -1)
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
    local turnTime = 0
    local distSpaceCheck = 3
    if InsideRange(ai, goal, 90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) or InsideRange(ai, goal, -90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, distSpaceCheck)
    elseif InsideRange(ai, goal, -90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2) or InsideRange(ai, goal, 90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5203, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, distSpaceCheck)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
    local turnTime = 0
    local animationId = 3026
    local f32_local2 = 0
    local animationId_2 = 3034
    local random = ai:GetRandam_Int(30, 45)
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 8)
    if ai:GetNumber(4) == 0 then
        if SpaceCheck(ai, goal, -90, 1) == true then
            if SpaceCheck(ai, goal, 90, 1) == true then
                if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_R, 180, 999) then
                    animationId_2 = 3035
                else
                    animationId_2 = 3034
                end
            else
                animationId_2 = 3034
            end
        elseif SpaceCheck(ai, goal, 90, 1) == true then
            animationId_2 = 3035
        else
        end
        ai:SetNumber(10, f32_local2)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, 9999, turnTime, FrontAngle, 0, 0)
        ai:SetNumber(4, 1)
    else
        if SpaceCheck(ai, goal, -45, 2) == true then
            if SpaceCheck(ai, goal, 45, 2) == true then
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                    animationId = 3026
                else
                    animationId = 3027
                end
            else
                animationId = 3026
            end
        elseif SpaceCheck(ai, goal, 45, 2) == true then
            animationId = 3027
        else
        end
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, 0, 0, 0)
        ai:SetNumber(4, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act32 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3030, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetTimer(3, 15, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act34 = function (ai, goal, paramTbl)
    local stopDist = 5
    local canRunDist = 5
    local forceRunMinDist = 5
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 2
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 5, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(3, ai:GetNumber(3) + 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act35 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local animationId = 3028
    if ai:IsEventFlag(19952081) == true then
        if distanceEnemy <= 5 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
            animationId = 3028
        else
            animationId = 3028
        end
    elseif ai:IsEventFlag(19952082) == true then
        animationId = 3029
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 2, TARGET_ENE_0, 0, 0, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 5, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act36 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 5, 3028, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3028, TARGET_ENE_0, 9999, 0, -1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act37 = function (ai, goal, paramTbl)
    local f37_local0 = 0
    local f37_local1 = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3023, TARGET_ENE_0, 9999, 0, -1):TimingSetNumber(3, 0, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act38 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3290, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act40 = function (ai, goal, paramTbl)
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

Goal.Act41 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3210, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act42 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3220, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act43 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3200, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetTimer(10, 10, AI_TIMING_SET__SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act45 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(0, 1)
    local random_2 = ai:GetRandam_Int(30, 45)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3061, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local f44_local3 = 3
    local turnTime = 0
    local f44_local5 = 5202
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) and ai:HasSpecialEffectId(TARGET_SELF, 5030) == false then
        return self.Parry(ai, goal, 50, 0)
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) then
        return self.ShootReaction(ai, goal)
    end
    if Interupt_PC_Break(ai) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if ai:HasSpecialEffectId(TARGET_SELF, 5031) and ai:HasSpecialEffectId(TARGET_ENE_0, 3531) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3210, TARGET_ENE_0, 9999, 0, 0)
            return true
        end
        if interruptEffect == 200060 then
            ai:SetTimer(0, 20)
            if ai:IsFinishTimer(4) ~= true or ai:GetNumber(1) >= 10 then
                ai:SetEventFlag(19952082, true)
                ai:SetNumber(1, 0)
            else
                ai:SetEventFlag(19952081, true)
            end
        elseif interruptEffect == 200061 then
            ai:SetTimer(0, 40)
            ai:SetEventFlag(19952081, false)
            ai:SetEventFlag(19952082, false)
        end
        if interruptEffect == 3509020 then
            if ai:IsEventFlag(19952081) == true then
                ai:SetEventFlag(19952081, false)
                ai:SetEventFlag(19952082, true)
            elseif ai:IsEventFlag(19952082) == true then
                ai:SetEventFlag(19952082, false)
                ai:SetEventFlag(19952081, true)
            end
        elseif interruptEffect == 3509030 then
            if ai:IsEventFlag(19952081) == true then
                ai:SetEventFlag(19952081, false)
                ai:SetEventFlag(19952082, true)
            elseif ai:IsEventFlag(19952082) == true then
                ai:SetEventFlag(19952082, false)
                ai:SetEventFlag(19952081, true)
            end
        end
        if interruptEffect == 5033 then
            if distanceEnemy >= 5 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3200, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
                return true
            elseif distanceEnemy >= 2 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3230, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3220, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
                return true
            end
        end
        if interruptEffect == 5027 then
            if (ai:HasSpecialEffectId(TARGET_ENE_0, 109031) or ai:HasSpecialEffectId(TARGET_ENE_0, 110125)) and distanceEnemy <= 10 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3240, TARGET_ENE_0, 9999, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
                return true
            elseif distanceEnemy >= 5 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3200, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
                return true
            elseif distanceEnemy >= 2 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3230, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3220, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 5, AI_TIMING_SET__ACTIVATE)
                return true
            end
        end
    end
    if Interupt_Use_Item(ai, 11, 10) then
        if distanceEnemy <= 2 - ai:GetMapHitRadius(TARGET_SELF) then
            ai:SetTimer(4, 0)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3022, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            return true
        elseif distanceEnemy <= 6 then
            ai:SetTimer(4, 0)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3008, TARGET_ENE_0, 3, 0, 0, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3009, TARGET_ENE_0, 2.5, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 0, 0)
            return true
        else
            ai:SetTimer(4, 0)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, 3032, TARGET_ENE_0, 9999, turnTime, FrontAngle, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) then
        if ai:IsInsideObserve(0) then
            ai:DeleteObserve(0)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3230, TARGET_ENE_0, 9999, 0):TimingSetTimer(10, 10, AI_TIMING_SET__SUCCESS)
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 5, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, 5, 0, 0)
            return true
        elseif ai:IsInsideObserve(1) then
            ai:DeleteObserve(1)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 5201, TARGET_ENE_0, 9999, 0):TimingSetTimer(10, 10, AI_TIMING_SET__SUCCESS)
            ai:Replaning()
            return true
        end
    end
    return false
end

Goal.Parry = function (ai, goal, f45_arg2, f45_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f45_local1 = GetDist_Parry(ai)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local hasEffect109970 = ai:HasSpecialEffectId(TARGET_ENE_0, 109970)
    local hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH = ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_ATTACK_RUSH)
    if ai:IsFinishTimer(AI_TIMER_PARRY_INTERVAL) == false then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110450) or ai:HasSpecialEffectId(TARGET_ENE_0, 110501) or ai:HasSpecialEffectId(TARGET_ENE_0, 110500) then
        return false
    end
    ai:SetTimer(AI_TIMER_PARRY_INTERVAL, 0.1)
    if f45_arg2 == nil then
        f45_arg2 = 50
    end
    if f45_arg3 == nil then
        f45_arg3 = 0
    end
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 180, f45_local1) then
        if hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3100, TARGET_ENE_0, 9999, 0)
            return true
        elseif hasEffect109970 then
            if ai:IsTargetGuard(TARGET_SELF) and ReturnKengekiSpecialEffect(ai) == false then
                return false
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5029) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3103, TARGET_ENE_0, 9999, 0)
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5030) or ai:HasSpecialEffectId(TARGET_SELF, 5031) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3102, TARGET_ENE_0, 9999, 0)
            return true
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109980) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            return true
        elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f45_arg2 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    else
        return false
    end
end

Goal.Damaged = function (ai, goal, f46_arg2)
    local random = ai:GetRandam_Int(1, 100)
    local f46_local1 = -1
    local f46_local2 = 3
    local f46_local3 = 1
    local f46_local4 = 1
    local random_2 = ai:GetRandam_Int(0, 1)
    local f46_local6 = 45
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    ai:SetTimer(7, 0.8)
    if ai:HasSpecialEffectId(TARGET_SELF, 5030) then
        if distanceEnemy <= 3 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3220, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3250, TARGET_ENE_0, 9999, 0)
            return true
        end
    end
end

Goal.ShootReaction = function (ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceXZEnemy = ai:GetDistXZ(TARGET_ENE_0)
    if not ai:HasSpecialEffectId(TARGET_SELF, 5030) and not ai:HasSpecialEffectId(TARGET_SELF, 5031) and not ai:HasSpecialEffectId(TARGET_SELF, 5900) then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180, 190) then
            if distanceEnemy <= 20 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_Wait, 0.3, TARGET_SELF, 0, 0, 0)
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
                return true
            end
        end
    elseif (ai:HasSpecialEffectId(TARGET_SELF, 5030) or ai:HasSpecialEffectId(TARGET_SELF, 5031)) and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180, 190) then
        if distanceEnemy <= 20 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3102, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 0.3, TARGET_SELF, 0, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3102, TARGET_ENE_0, 9999, 0)
            return true
        end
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
    if kengekiEffect == 200227 then
        ai:SetNumber(2, ai:GetNumber(2) + 1)
        if ai:GetNumber(2) >= 5 then
            probabilities[4] = 100
            ai:SetNumber(2, 0)
        elseif distanceEnemy >= 4 then
            probabilities[50] = 100
        elseif distanceEnemy <= 0.05 then
            probabilities[50] = 100
        else
            probabilities[2] = 100
            probabilities[50] = 100
        end
    elseif kengekiEffect == 200228 then
        ai:SetNumber(2, ai:GetNumber(2) + 1)
        if ai:GetNumber(2) >= 5 then
            probabilities[5] = 100
            ai:SetNumber(2, 0)
        elseif distanceEnemy >= 4 then
            probabilities[50] = 100
        elseif distanceEnemy <= 0.05 then
            probabilities[3] = 100
        else
            probabilities[3] = 100
            probabilities[50] = 100
        end
    elseif kengekiEffect == 200200 then
        if distanceEnemy >= 4 then
        elseif distanceEnemy <= 0.05 and false then
        end
    elseif kengekiEffect == 200201 then
        if distanceEnemy >= 4 then
        elseif distanceEnemy <= 0.05 and false then
        end
    elseif kengekiEffect == 200210 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        elseif SpaceCheck(ai, goal, 180, 4) == false then
            probabilities[6] = 20
            probabilities[10] = 80
        else
            probabilities[1] = 15
            probabilities[9] = 15
            probabilities[10] = 100
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy >= 4 then
            probabilities[50] = 100
        elseif SpaceCheck(ai, goal, 180, 4) == false then
            probabilities[6] = 40
            probabilities[10] = 60
        else
            probabilities[1] = 40
            probabilities[9] = 20
            probabilities[10] = 60
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 4 and false then
        end
    elseif kengekiEffect == 200216 and distanceEnemy >= 4 and false then
    else
    end
    probabilities[1] = SetCoolTime(ai, goal, 3017, 5, probabilities[1], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3060, 5, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3065, 5, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3220, 3, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3021, 5, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3033, 8, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3023, 8, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3005, 10, probabilities[10], 1)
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
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3017, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3061, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(2, ai:GetNumber(2) + 3, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3066, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(2, ai:GetNumber(2) + 3, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3060, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3065, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 5, 3030, TARGET_SELF, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 5, 3220, TARGET_SELF, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, 3033, TARGET_SELF, 9999, 0, 0)
    return 0
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 3, 5201, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, 3021, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 3, 5201, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, 3033, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 3, 5201, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, 3023, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3066, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3005, TARGET_ENE_0, 3 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3006, TARGET_ENE_0, 7 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 9999, 0, 0)
    return 0
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3061, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3009, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 0, 0)
    return 0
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

