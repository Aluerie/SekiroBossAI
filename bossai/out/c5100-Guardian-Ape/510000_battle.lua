RegisterTableGoal(GOAL_Yasyazaru510000_Battle, "GOAL_Yasyazaru510000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_Yasyazaru510000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    ai:SetStringIndexedNumber("Dist_SideStep", 0)
    ai:SetStringIndexedNumber("Dist_BackStep", 0)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local eventRequest = ai:GetEventRequest()
    local eventRequest_2 = ai:GetEventRequest(1)
    local distanceYSelf = ai:GetDistY(TARGET_SELF)
    local distanceYEnemy = ai:GetDistY(TARGET_ENE_0)
    local hasEffect200050 = ai:HasSpecialEffectId(TARGET_SELF, 200050)
    ai:SetNumber(11, 0)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5031)
    ai:AddObserveSpecialEffectAttribute(TARGET_EVENT, 5034)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5039)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3510020)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110010)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110030)
    ai:DeleteObserve(2)
    ai:DeleteObserve(3)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if eventRequest == 10 then
        probabilities[20] = 100
    elseif ai:HasSpecialEffectId(TARGET_EVENT, 5033) then
        probabilities[39] = 100
    elseif eventRequest_2 == 10 or ai:GetNumber(1) == 1 then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
            if distanceEnemy >= 7 then
                probabilities[42] = 100
            else
                probabilities[42] = 100
            end
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
            probabilities[39] = 100
        elseif Common_ActivateAct(ai, goal) then
        elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_F, 5) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_B, 3) then
            probabilities[42] = 50
            probabilities[44] = 100
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) and not hasEffect200050 then
            if distanceEnemy > 12 then
                probabilities[12] = 100
            else
                probabilities[5] = 100
            end
        else
            if distanceEnemy >= 18 then
                probabilities[6] = 50
                probabilities[15] = 800
                probabilities[18] = 50
                probabilities[19] = 50
                probabilities[43] = 100
            elseif distanceEnemy >= 12 then
                probabilities[6] = 50
                probabilities[15] = 800
                probabilities[18] = 50
                probabilities[19] = 50
                probabilities[43] = 100
            elseif distanceEnemy >= 5 then
                probabilities[6] = 50
                probabilities[15] = 800
                probabilities[18] = 50
                probabilities[19] = 50
                probabilities[36] = 50
                if ai:IsFinishTimer(3) == true then
                end
            else
                probabilities[13] = 100
                probabilities[14] = 500
                probabilities[36] = 50
                probabilities[42] = 50
            end
            if ai:IsFinishTimer(1) == false then
                probabilities[36] = 0
                probabilities[42] = 0
            end
            if not (ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2)) then
                probabilities[42] = 200
            end
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
        probabilities[39] = 100
    elseif Common_ActivateAct(ai, goal) then
    elseif eventRequest == 20 then
        probabilities[12] = 250
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5027) and not hasEffect200050 then
        probabilities[48] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5030) and distanceEnemy >= 10 then
        probabilities[18] = 100
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        if distanceEnemy >= 7 then
            probabilities[10] = 150
            probabilities[11] = 100
            probabilities[42] = 100
        else
            probabilities[4] = 300
            probabilities[10] = 50
            probabilities[11] = 50
            probabilities[42] = 100
        end
    else
        if ai:HasSpecialEffectId(TARGET_ENE_0, 110060) or ai:HasSpecialEffectId(TARGET_ENE_0, 110010) then
            probabilities[39] = 100
        else
            if distanceEnemy >= 22 then
                probabilities[1] = 50
                probabilities[10] = 50
                probabilities[11] = 100
                probabilities[12] = 250
            elseif distanceEnemy >= 18 then
                probabilities[1] = 50
                probabilities[5] = 50
                probabilities[10] = 100
                probabilities[11] = 100
            elseif distanceEnemy >= 12 then
                probabilities[1] = 100
                probabilities[6] = 100
                probabilities[5] = 50
                probabilities[7] = 100
                if ai:IsFinishTimer(3) == true then
                    probabilities[33] = 50
                    probabilities[34] = 50
                end
            elseif distanceEnemy >= 8 then
                probabilities[1] = 75
                probabilities[2] = 0
                probabilities[5] = 100
                probabilities[6] = 200
                probabilities[7] = 75
                probabilities[9] = 150
                probabilities[13] = 100
                probabilities[36] = 50
                if ai:IsFinishTimer(3) == true then
                    probabilities[33] = 100
                    probabilities[34] = 100
                end
            else
                probabilities[1] = 50
                probabilities[2] = 150
                probabilities[5] = 50
                probabilities[7] = 50
                probabilities[9] = 100
                probabilities[13] = 75
                probabilities[14] = 500
                probabilities[36] = 50
                probabilities[42] = 50
                if ai:IsFinishTimer(3) == true then
                    probabilities[33] = 100
                    probabilities[34] = 100
                end
            end
            if ai:IsFinishTimer(4) == false or hpRatioSelf <= 0.6 then
                probabilities[6] = 0
            end
            if ai:IsFinishTimer(1) == false then
                probabilities[36] = 0
                probabilities[42] = 0
            end
            if not (ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2)) then
                probabilities[42] = 200
            end
            if hasEffect200050 then
                probabilities[33] = 0
                probabilities[34] = 0
                probabilities[36] = 0
                probabilities[42] = 0
                probabilities[12] = 0
                probabilities[15] = 200
            end
        end
        if ai:HasSpecialEffectId(TARGET_ENE_0, 109031) or ai:HasSpecialEffectId(TARGET_ENE_0, 110125) then
            probabilities[5] = 1
            probabilities[13] = 1
            probabilities[33] = 1
            probabilities[34] = 1
            probabilities[36] = 1
            probabilities[42] = 1
        end
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 15, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3003, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3008, 15, probabilities[3], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3009, 20, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3012, 5, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3020, 10, probabilities[7], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3021, 10, probabilities[9], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3015, 15, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3016, 10, probabilities[14], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3028, 8, probabilities[15], 1)
    probabilities[18] = SetCoolTime(ai, goal, 3018, 5, probabilities[18], 1)
    probabilities[19] = SetCoolTime(ai, goal, 3029, 5, probabilities[19], 1)
    probabilities[29] = SetCoolTime(ai, goal, 3017, 15, probabilities[29], 1)
    probabilities[46] = SetCoolTime(ai, goal, 3005, 10, probabilities[46], 1)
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
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local random = ai:GetRandam_Float(3, 9)
    local walk = false
    local goalLife = 5
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3000
    local animationId_2 = 3001
    local f3_local7 = 3002
    local f3_local8 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local f3_local9 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local f3_local10 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local f3_local11 = 0
    local f3_local12 = 0
    local random_2 = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, animationId, TARGET_ENE_0, 999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, animationId_2, TARGET_ENE_0, 999, 0, 0, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 9.2 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 10
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    else
    end
    local animationId = 3003
    local animationId_2 = 3004
    local f4_local6 = 3023
    local successDist = 9.2 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_2 = 5.6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, successDist_2, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 26.8 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 10
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    elseif stopDist - 8 < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, 3023, TARGET_ENE_0, SuccessDist1, TurnTime, FrontAngle, 0, 0)
    elseif stopDist - 24 < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, StepLife, 5211, TARGET_ENE_0, TurnTime, AI_DIR_TYPE_F, CourseLong)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, 3023, TARGET_ENE_0, SuccessDist1, TurnTime, FrontAngle, 0, 0)
        return false
    end
    local animationId = 3008
    local f5_local5 = 26.8 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 120
    if ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_F, 15) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        return false
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f6_local1 = 9.2 - ai:GetMapHitRadius(TARGET_SELF)
    local animationId = 3013
    local f6_local3 = 9.2 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(AI_NUMBER_SEARCH_ENEMY_ACTION, 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 12.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local walk = false
    local goalLife = 1
    local random = ai:GetRandam_Int(1, 100)
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    else
    end
    local animationId = 3009
    local f7_local6 = 12.4 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    if ai:IsExistMeshOnLine(TARGET_SELf, AI_DIR_TYPE_B, 20) then
        if random > 50 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 10, 5211, TARGET_ENE_0, turnTime, AI_DIR_TYPE_F, CourseLong)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3023, TARGET_ENE_0, 999, 0, 0, 0, 0)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3023, TARGET_ENE_0, 999, 0, 0, 0, 0)
    end
    local goalLife_2 = ai:GetRandam_Float(3.5, 3.5)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    if hpRatioSelf >= 0.7 then
        if InsideRange(ai, goal, 90, 180, -9999, 9999) then
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife_2, TARGET_ENE_0, 0, angleThreshold, true, true, -1)
        elseif InsideRange(ai, goal, -90, 180, -9999, 9999) then
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife_2, TARGET_ENE_0, 1, angleThreshold, true, true, -1)
        end
    end
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local animationId = 3018
    local successDist = 0.1 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(4, 30, AI_TIMING_SET__ACTIVATE)
    ai:SetTimer(2, 8)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local random = ai:GetRandam_Int(1, 100)
    if stopDist + 1 < distanceEnemy then
        stopDist = stopDist + 2.6
    end
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3019
    local animationId_2 = 3020
    local turnTime = 0
    local turnFaceAngle = 0
    if random > 10 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, stopDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, stopDist, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3019, TARGET_ENE_0, stopDist, turnTime, turnFaceAngle, 0, 0)
    end
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(3, 4)
    local random = ai:GetRandam_Int(30, 45)
    local random_2 = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = false
    local stopDist = 12 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local animationId = 3019
    local animationId_2 = 3020
    local turnTime = 0
    local turnFaceAngle = 0
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_ENE_0, 999, 0, 0, 0, 0)
    if random_2 > 10 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, stopDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, stopDist, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3019, TARGET_ENE_0, stopDist, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 7.6 - ai:GetMapHitRadius(TARGET_SELF)
    local random = ai:GetRandam_Float(0, 3)
    local walk = false
    local goalLife = 3
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3021
    local successDist = 7.6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF) + (22.6 - ai:GetMapHitRadius(TARGET_SELF)) + 3
    local walk = false
    local goalLife = 5
    local f12_local4 = 3
    local f12_local5 = 45
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3026
    local animationId_2 = 3000
    local animationId_3 = 3001
    local animationId_4 = 3002
    local successDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF) + (22.6 - ai:GetMapHitRadius(TARGET_SELF)) + 1.5
    local successDist_2 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_3 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local successDist_4 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random > 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, successDist_2, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_3, TARGET_ENE_0, successDist_3, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_4, TARGET_ENE_0, successDist_4, turnTime, turnFaceAngle, 0, 0)
    elseif random > 20 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, successDist_2, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, successDist_3, turnTime, turnFaceAngle, 0, 0)
    elseif random > 20 then
        ai:AddObserveArea(3, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, 120, 7)
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, animationId_2, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    end
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 12.4 - ai:GetMapHitRadius(TARGET_SELF) + (22.6 - ai:GetMapHitRadius(TARGET_SELF)) - 1
    local walk = false
    local goalLife = 5
    local f13_local4 = 3
    local f13_local5 = 45
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3026
    local animationId_2 = 3009
    local successDist = 12.4 - ai:GetMapHitRadius(TARGET_SELF) + (22.6 - ai:GetMapHitRadius(TARGET_SELF))
    local successDist_2 = 12.4 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, successDist_2, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local animationId = 3014
    local successDist = 0.1 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f15_local1 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local random = ai:GetRandam_Float(3, 9)
    local f15_local3 = false
    local f15_local4 = 5
    local animationId = 3000
    local f15_local6 = 3015
    local f15_local7 = 3026
    local f15_local8 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local f15_local9 = 0.1 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    ai:AddObserveArea(3, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_B, 120, 8)
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f16_local1 = 9.2 - ai:GetMapHitRadius(TARGET_SELF)
    local f16_local2 = 3013
    local f16_local3 = 9.2 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local distanceEnemy_2 = ai:GetDist(TARGET_ENE_0)
    local stopDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local random = ai:GetRandam_Float(3, 9)
    local walk = false
    local goalLife = 5
    if stopDist < distanceEnemy_2 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3016, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 20 - ai:GetMapHitRadius(TARGET_SELF) + 12
    local walk = false
    local goalLife = 5
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    elseif distanceEnemy <= 10 then
        local goalLife_2 = 3
        local turnTime = 0
        local distSpaceCheck = 3
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife_2, 5211, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, distSpaceCheck)
    end
    local f17_local4 = 3
    local f17_local5 = 45
    local animationId = 3028
    local successDist = 20 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 10
    local guardStateId = 9920
    goal:AddSubGoal(GOAL_COMMON_Guard, goalLife, guardStateId, TARGET_ENE_0, false, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3026, TARGET_ENE_0, 999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 999, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act18 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3018, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act19 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3029, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20025, TARGET_EVENT, 999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act29 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local turnTime = 0
    local turnFaceAngle = 0
    local f23_local4 = 10
    local f23_local5 = 3026
    local f23_local6 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    goal:ClearSubGoal()
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_B, 15) then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3017, TARGET_ENE_0, 999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, distanceEnemy + 20, TARGET_SELF, false, -1)
    end
    ai:SetTimer(0, 60)
    ai:SetTimer(1, 25)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local f24_local2 = 0
    local f24_local3 = 0
    local f24_local4 = 10
    local f24_local5 = 3026
    local f24_local6 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    goal:ClearSubGoal()
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_B, 15) then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 8, TARGET_ENE_0, distanceEnemy + 15, TARGET_SELF, false, -1)
    end
    ai:SetTimer(0, 60)
    ai:SetTimer(1, 25)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act31 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local goalLife = 0.1
    local turnTime = 0
    local random_2 = ai:GetRandam_Int(30, 45)
    local successDist = ai:GetRandam_Float(6, 12)
    local distSpaceCheck = ai:GetRandam_Float(28, 30)
    local random_3 = ai:GetRandam_Float(10, 15)
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_F, 32) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5211, TARGET_ENE_0, turnTime, AI_DIR_TYPE_F, distSpaceCheck)
    elseif ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_F, 20) then
        goal:AddSubGoal(GOAL_COMMON_ComboAttack, 10, 3023, TARGET_ENE_0, successDist, turnTime, 0, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, successDist, turnTime, 0, 0, 0)
    elseif ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_F, 10) then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3023, TARGET_ENE_0, successDist, turnTime, 0, 0, 0)
    elseif ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_F, 5) then
        return false
    else
        return false
    end
    ai:SetTimer(0, 60)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act32 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Float(3, 4)
    local random_2 = ai:GetRandam_Int(30, 45)
    local f26_local2 = 0
    local f26_local3 = 0
    local random_3 = ai:GetRandam_Int(1, 100)
    local random_4 = ai:GetRandam_Int(1, 100)
    local random_5 = ai:GetRandam_Int(1, 100)
    if random_3 > 40 then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3022, TARGET_ENE_0, 999, 0)
    elseif fata1 > 20 then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, 0)
    end
    if random_4 > 80 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 999, 0)
    elseif random_4 > 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3024, TARGET_ENE_0, 999, 0)
    elseif random_4 > 20 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 999, 0)
    else
    end
    if random_5 > 80 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3022, TARGET_ENE_0, 999, 0)
    elseif random_5 > 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3024, TARGET_ENE_0, 999, 0)
    elseif random_5 > 20 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3025, TARGET_ENE_0, 999, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, 999, 0)
    end
    ai:SetTimer(3, 5)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act33 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Float(3, 4)
    local random_2 = ai:GetRandam_Int(30, 45)
    local f27_local2 = 0
    local f27_local3 = 0
    local random_3 = ai:GetRandam_Int(1, 100)
    local f27_local5 = 3
    local f27_local6 = 0
    local f27_local7 = 3
    if ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 15) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 15) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, 0)
    elseif not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 15) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, 0)
    elseif not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 15) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, 0)
    else
        return false
    end
    ai:SetTimer(3, 5)
    ai:SetTimer(1, 25)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act34 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Float(3, 4)
    local random_2 = ai:GetRandam_Int(30, 45)
    local f28_local2 = 0
    local f28_local3 = 0
    local random_3 = ai:GetRandam_Int(1, 100)
    local f28_local5 = 3
    local f28_local6 = 0
    local f28_local7 = 3
    if ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 15) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 15) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, 0)
    elseif not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 15) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, 0)
    elseif not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 15) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, 0)
    else
        return false
    end
    ai:SetTimer(3, 5)
    ai:SetTimer(1, 25)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act35 = function (ai, goal, paramTbl)
    local goalLife = 3
    local goalLife_2 = ai:GetRandam_Float(1.5, 2.5)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local stopDist = ai:GetRandam_Float(9, 13)
    local stopDist_2 = ai:GetRandam_Float(6, 10)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if InsideRange(ai, goal, 135, 90, -9999, 9999) then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, 0, angleThreshold, true, true, -1)
    elseif InsideRange(ai, goal, -135, 90, -9999, 9999) then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, 1, angleThreshold, true, true, -1)
    elseif distanceEnemy > 15 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, stopDist, TARGET_SELF, true, 9910)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, stopDist_2, TARGET_SELF, true, 9910)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act36 = function (ai, goal, paramTbl)
    local goalLife = 3
    local turnTime = 0
    local distSpaceCheck = 3
    local random = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    ai:SetTimer(1, 25)
    if InsideRange(ai, goal, 90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) or InsideRange(ai, goal, -90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, distSpaceCheck)
        if random > 50 and distanceEnemy > 10 then
            goal:AddSubGoal(GOAL_COMMON_Attack, goalLife, 3022, TARGET_ENE_0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Attack, goalLife, 3023, TARGET_ENE_0, 0)
        end
    elseif InsideRange(ai, goal, -90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2) or InsideRange(ai, goal, 90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5203, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, distSpaceCheck)
        if random > 50 and distanceEnemy > 10 then
            goal:AddSubGoal(GOAL_COMMON_Attack, goalLife, 3022, TARGET_ENE_0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_Attack, goalLife, 3023, TARGET_ENE_0, 0)
        end
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act37 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local goalLife = 0.1
    local turnTime = 0
    local distSpaceCheck = 3
    local random_2 = ai:GetRandam_Float(1, 3)
    local random_3 = ai:GetRandam_Int(30, 45)
    local random_4 = ai:GetRandam_Float(3, 5)
    local goalLife_2 = ai:GetRandam_Float(1, 1.5)
    local stopDist = ai:GetRandam_Float(6, 10)
    if random > 60 then
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife_2, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1, AI_DIR_TYPE_ToR, stopDist)
    elseif random > 20 then
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife_2, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1, AI_DIR_TYPE_ToL, stopDist)
    elseif InsideRange(ai, goal, 90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 5) or InsideRange(ai, goal, -90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, distSpaceCheck)
    elseif InsideRange(ai, goal, -90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 5) or InsideRange(ai, goal, 90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5203, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, distSpaceCheck)
    end
    ai:SetTimer(0, 60)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act38 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local f32_local2 = 0
    local f32_local3 = 3
    local stopDist = ai:GetRandam_Float(1, 2.5)
    local random_2 = ai:GetRandam_Int(30, 45)
    local random_3 = ai:GetRandam_Float(3, 5)
    local goalLife = ai:GetRandam_Float(2, 2.5)
    local directionalDistance = ai:GetRandam_Float(17, 20)
    if random > 60 then
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1, AI_DIR_TYPE_ToR, directionalDistance)
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, 0)
    elseif random > 20 then
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1, AI_DIR_TYPE_ToL, directionalDistance)
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, 0)
    elseif InsideRange(ai, goal, 90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 5) or InsideRange(ai, goal, -90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3024, TARGET_ENE_0, 999, 0)
    elseif InsideRange(ai, goal, -90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 5) or InsideRange(ai, goal, 90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) then
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3025, TARGET_ENE_0, 999, 0)
    end
    ai:SetTimer(0, 60)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act39 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local stopDist = 15
    local f33_local3 = 10
    local goalLife = ai:GetRandam_Float(2, 4)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local random_2 = ai:GetRandam_Float(3, 5)
    local goalLife_2 = 3
    local turnTime = 0
    local distSpaceCheck = 3
    if stopDist <= distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
    elseif distanceEnemy <= f33_local3 then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife_2, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, distSpaceCheck)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, ai:GetRandam_Int(0, 1), angleThreshold, true, true, -1)
    if random <= 60 then
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act40 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f34_local1 = ATT3031_DIST_MAX
    local f34_local2 = false
    local f34_local3 = 3
    local random = ai:GetRandam_Int(1, 100)
    if distanceEnemy < 2 and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_B, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5210, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    elseif distanceEnemy < 5 and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_B, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, 3, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
    end
    local animationId = 3030
    local successDist = 999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act41 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, -1, GOAL_RESULT_Success, true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act42 = function (ai, goal, paramTbl)
    local goalLife = 3
    local turnTime = 0
    local distSpaceCheck = 3
    if InsideRange(ai, goal, 90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) or InsideRange(ai, goal, -90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, distSpaceCheck):TimingSetNumber(AI_NUMBER_SEARCH_ENEMY_ACTION, 1, AI_TIMING_SET__ACTIVATE)
    elseif InsideRange(ai, goal, -90, 180, -9999, 9999) and ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 2) or InsideRange(ai, goal, 90, 180, -9999, 9999) and not ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 2) then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5203, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, distSpaceCheck):TimingSetNumber(AI_NUMBER_SEARCH_ENEMY_ACTION, 1, AI_TIMING_SET__ACTIVATE)
    end
    ai:SetTimer(1, 3)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act43 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2.5, 3.5)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    if InsideRange(ai, goal, 90, 180, -9999, 9999) then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, 0, angleThreshold, true, true, -1)
    elseif InsideRange(ai, goal, -90, 180, -9999, 9999) then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, 1, angleThreshold, true, true, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act44 = function (ai, goal, paramTbl)
    local goalLife = 3
    local turnTime = 0
    local distSpaceCheck = 3
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5211, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, distSpaceCheck)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act45 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(3, 5)
    local stopDist = 5
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act46 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local random = ai:GetRandam_Float(3, 9)
    local walk = false
    local goalLife = 5
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local f40_local5 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local f40_local6 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local f40_local7 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    local random_2 = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3000, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3005, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act47 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local random = ai:GetRandam_Float(3, 9)
    local walk = false
    local goalLife = 5
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local f41_local5 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local f41_local6 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local f41_local7 = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    local random_2 = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, 3002, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act48 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Float(4.5, 5.5)
    local random_2 = ai:GetRandam_Int(30, 45)
    local f42_local2 = 3
    local turnTime = 0
    local f42_local4 = 3
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3026, TARGET_ENE_0, 9999, turnTime, FrontAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local angleToEnemy = ai:GetToTargetAngle(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if Interupt_PC_Break(ai) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_Outside_ObserveArea) then
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(3) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3015, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
        ai:DeleteObserve(3)
        goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3014, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
        ai:DeleteObserve(3)
    else
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if ai:GetSpecialEffectActivateInterruptType(0) == 3510020 then
            ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 15)
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5031 then
            if hpRatioSelf <= 0.6 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 999, 0, 0)
                return true
            elseif ai:IsFinishTimer(4) == true and distanceEnemy >= 10 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3018, TARGET_ENE_0, 999, 0, 0):TimingSetTimer(4, 30, AI_TIMING_SET__ACTIVATE)
                do
                    return true
                end
                if false then
                end
            end
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5034 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 5201, TARGET_ENE_0, 999, 0, 0)
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5039 then
            if ai:GetNumber(6) >= 1 then
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 150) then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 1, 3031, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                    return true
                end
            else
                ai:SetNumber(6, 1)
            end
        end
    end
    if ai:IsInterupt(INTERUPT_InactivateSpecialEffect) and ai:GetSpecialEffectInactivateInterruptType(0) == 3510020 then
        ai:DeleteObserve(1)
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(1) and ai:HasSpecialEffectId(TARGET_SELF, 3510020) then
        goal:ClearSubGoal()
        ai:AddTopGoal(GOAL_COMMON_AttackImmediateAction, 2, 20006, TARGET_SELF, 9999, 0, 0, 0, 0)
        ai:DeleteObserve(1)
        return true
    end
    if Interupt_Use_Item(ai, 5, 10) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    return false
end

Goal.Damaged = function (ai, f44_arg1, f44_arg2)
    local random = ai:GetRandam_Int(1, 100)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f44_local2 = 15
    local f44_local3 = 9920
    if ai:HasSpecialEffectId(TARGET_SELF, 3510020) then
        f44_arg1:ClearSubGoal()
        ai:AddTopGoal(GOAL_COMMON_AttackImmediateAction, 2, 20006, TARGET_SELF, 9999, 0, 0, 0, 0)
        return true
    end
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
    if staminaSelf <= 0 then
        probabilities[26] = 100
    elseif ai:GetStringIndexedNumber("KengekiID") == 200200 then
        if distanceEnemy >= 10 then
            probabilities[26] = 100
        elseif distanceEnemy <= 0.2 then
            probabilities[26] = 100
        else
            probabilities[3] = 100
        end
    elseif ai:GetStringIndexedNumber("KengekiID") == 200201 then
        if distanceEnemy >= 10 then
            probabilities[26] = 100
        elseif distanceEnemy <= 0.2 then
            probabilities[26] = 100
        else
            probabilities[4] = 100
        end
    elseif ai:GetStringIndexedNumber("KengekiID") == 200205 then
        if distanceEnemy >= 10 then
            probabilities[26] = 100
        elseif distanceEnemy <= 0.2 then
            probabilities[26] = 100
        else
            probabilities[1] = 100
        end
    elseif ai:GetStringIndexedNumber("KengekiID") == 200206 then
        if distanceEnemy >= 10 then
            probabilities[26] = 100
        elseif distanceEnemy <= 0.2 then
            probabilities[26] = 100
        else
            probabilities[2] = 100
        end
    elseif ai:GetStringIndexedNumber("KengekiID") == 200210 then
        if distanceEnemy >= 10 then
            probabilities[26] = 100
        elseif distanceEnemy <= 0.2 then
            probabilities[26] = 100
        else
            probabilities[7] = 100
        end
    elseif ai:GetStringIndexedNumber("KengekiID") == 200211 then
        if distanceEnemy >= 10 then
            probabilities[26] = 100
        elseif distanceEnemy <= 0.2 then
            probabilities[26] = 100
        else
            probabilities[8] = 100
        end
    elseif ai:GetStringIndexedNumber("KengekiID") == 200215 then
        if distanceEnemy >= 10 then
            probabilities[26] = 100
        elseif distanceEnemy <= 0.2 then
            probabilities[26] = 100
        else
            probabilities[5] = 100
        end
    elseif ai:GetStringIndexedNumber("KengekiID") == 200216 then
        if distanceEnemy >= 10 then
            probabilities[26] = 100
        elseif distanceEnemy <= 0.2 then
            probabilities[26] = 100
        else
            probabilities[6] = 100
        end
    end
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[2] = REGIST_FUNC(ai, goal, self.Kengeki02)
    acts[3] = REGIST_FUNC(ai, goal, self.Kengeki03)
    acts[4] = REGIST_FUNC(ai, goal, self.Kengeki04)
    acts[5] = REGIST_FUNC(ai, goal, self.Kengeki05)
    acts[6] = REGIST_FUNC(ai, goal, self.Kengeki06)
    acts[7] = REGIST_FUNC(ai, goal, self.Kengeki07)
    acts[8] = REGIST_FUNC(ai, goal, self.Kengeki08)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3050, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3055, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3060, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3065, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3070, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3075, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3085, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3085, TARGET_ENE_0, 9999, 0, 0)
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

