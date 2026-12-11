RegisterTableGoal(GOAL_7menmusya_108000_Battle, "GOAL_7menmusya_108000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_7menmusya_108000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local eventRequest = ai:GetEventRequest()
    local f2_local6 = ai:GetNinsatsuNum()
    ai:DeleteObserve(0)
    if Common_ActivateAct(ai, goal) then
    elseif eventRequest == 10 then
        probabilities[20] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5025) then
        probabilities[25] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3108020) then
        probabilities[26] = 100
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        KankyakuAct(ai, goal)
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        TorimakiAct(ai, goal, -1, 0)
    elseif ai:GetNumber(0) == 0 then
        probabilities[10] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5026) then
        probabilities[7] = 100
        probabilities[8] = 100
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        if distanceEnemy > 7 then
            probabilities[21] = 100
        elseif distanceEnemy > 5 then
            probabilities[21] = 100
        else
            probabilities[21] = 100
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) then
        if distanceEnemy >= 5 then
            probabilities[20] = 300
            probabilities[32] = 100
        else
            probabilities[33] = 100
        end
    elseif f2_local6 <= 1 then
        if distanceEnemy >= 25 then
            probabilities[20] = 800
            probabilities[42] = 200
            probabilities[43] = 400
            probabilities[37] = 200
            probabilities[38] = 300
            probabilities[39] = 100
        elseif distanceEnemy >= 15 then
            probabilities[20] = 800
            probabilities[22] = 100
            probabilities[42] = 200
            probabilities[43] = 400
            probabilities[37] = 100
            probabilities[38] = 100
            probabilities[39] = 300
        elseif distanceEnemy > 3 then
            probabilities[20] = 300
            probabilities[22] = 100
            probabilities[37] = 200
            probabilities[38] = 100
            probabilities[39] = 100
        else
            probabilities[7] = 100
            probabilities[8] = 100
            probabilities[22] = 100
            probabilities[37] = 100
            probabilities[38] = 200
            probabilities[39] = 100
        end
        if ai:IsFinishTimer(0) == true and distanceEnemy >= 15 then
            local f2_local7 = 0
            for f2_local8 = 1, 50, 1 do
                f2_local7 = f2_local7 + probabilities[f2_local8]
            end
            probabilities[10] = f2_local7 * 2

        end
    else
        if SpaceCheck(ai, goal, 180, 11) then
            if distanceEnemy >= 25 then
                probabilities[20] = 900
                probabilities[33] = 100
                probabilities[34] = 400
                probabilities[36] = 100
                probabilities[42] = 200
                probabilities[43] = 400
                probabilities[37] = 1
                probabilities[38] = 4
                probabilities[39] = 1
            elseif distanceEnemy >= 15 then
                probabilities[20] = 800
                probabilities[22] = 100
                probabilities[33] = 100
                probabilities[34] = 400
                probabilities[36] = 100
                probabilities[42] = 200
                probabilities[43] = 400
                probabilities[37] = 1
                probabilities[38] = 4
                probabilities[39] = 1
            elseif distanceEnemy > 3 then
                probabilities[20] = 400
                probabilities[22] = 100
                probabilities[33] = 100
                probabilities[34] = 400
                probabilities[36] = 100
                probabilities[42] = 200
                probabilities[43] = 400
                probabilities[37] = 1
                probabilities[38] = 4
                probabilities[39] = 1
            else
                probabilities[7] = 300
                probabilities[8] = 300
                probabilities[22] = 100
                probabilities[33] = 100
                probabilities[34] = 400
                probabilities[36] = 100
                probabilities[42] = 200
                probabilities[43] = 400
                probabilities[37] = 1
                probabilities[38] = 4
                probabilities[39] = 1
            end
        elseif distanceEnemy >= 3 then
            probabilities[20] = 200
            probabilities[33] = 0
            probabilities[34] = 0
            probabilities[36] = 0
            probabilities[42] = 0
            probabilities[43] = 0
            probabilities[37] = 100
            probabilities[38] = 150
            probabilities[39] = 100
        else
            probabilities[7] = 100
            probabilities[8] = 100
            probabilities[22] = 100
            probabilities[33] = 0
            probabilities[34] = 0
            probabilities[36] = 0
            probabilities[42] = 0
            probabilities[43] = 0
            probabilities[37] = 100
            probabilities[38] = 0
            probabilities[39] = 100
        end
        if ai:IsFinishTimer(0) == true and distanceEnemy >= 15 then
            local f2_local7 = 0
            for f2_local8 = 1, 50, 1 do
                f2_local7 = f2_local7 + probabilities[f2_local8]
            end
            probabilities[10] = f2_local7 * 2

        end
    end
    if SpaceCheck(ai, goal, 45, 4) == false and SpaceCheck(ai, goal, -45, 4) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -45, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, 4) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 3108050) and eventRequest ~= 10 then
        probabilities[20] = 0
    end
    probabilities[7] = SetCoolTime(ai, goal, 3030, 10, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3031, 10, probabilities[8], 1)
    probabilities[20] = SetCoolTime(ai, goal, 3031, 15, probabilities[20], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3000, 8, probabilities[33], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3003, 8, probabilities[33], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3004, 8, probabilities[33], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3006, 8, probabilities[33], 1)
    probabilities[33] = SetCoolTime(ai, goal, 3007, 8, probabilities[33], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3000, 8, probabilities[42], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3003, 8, probabilities[42], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3004, 8, probabilities[42], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3006, 8, probabilities[42], 1)
    probabilities[42] = SetCoolTime(ai, goal, 3007, 8, probabilities[42], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3000, 8, probabilities[37], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3003, 8, probabilities[37], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3004, 8, probabilities[37], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3006, 8, probabilities[37], 1)
    probabilities[37] = SetCoolTime(ai, goal, 3007, 8, probabilities[37], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3010, 8, probabilities[34], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3013, 8, probabilities[34], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3014, 8, probabilities[34], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3016, 8, probabilities[34], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3017, 8, probabilities[34], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3010, 8, probabilities[43], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3013, 8, probabilities[43], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3014, 8, probabilities[43], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3016, 8, probabilities[43], 1)
    probabilities[43] = SetCoolTime(ai, goal, 3017, 8, probabilities[43], 1)
    probabilities[38] = SetCoolTime(ai, goal, 3010, 8, probabilities[38], 1)
    probabilities[38] = SetCoolTime(ai, goal, 3013, 8, probabilities[38], 1)
    probabilities[38] = SetCoolTime(ai, goal, 3014, 8, probabilities[38], 1)
    probabilities[38] = SetCoolTime(ai, goal, 3016, 8, probabilities[38], 1)
    probabilities[38] = SetCoolTime(ai, goal, 3017, 8, probabilities[38], 1)
    probabilities[36] = SetCoolTime(ai, goal, 3020, 8, probabilities[36], 1)
    probabilities[36] = SetCoolTime(ai, goal, 3023, 8, probabilities[36], 1)
    probabilities[36] = SetCoolTime(ai, goal, 3024, 8, probabilities[36], 1)
    probabilities[39] = SetCoolTime(ai, goal, 3020, 8, probabilities[39], 1)
    probabilities[39] = SetCoolTime(ai, goal, 3023, 8, probabilities[39], 1)
    probabilities[39] = SetCoolTime(ai, goal, 3024, 8, probabilities[39], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[5] = REGIST_FUNC(ai, goal, self.Act05)
    acts[6] = REGIST_FUNC(ai, goal, self.Act06)
    acts[7] = REGIST_FUNC(ai, goal, self.Act07)
    acts[8] = REGIST_FUNC(ai, goal, self.Act08)
    acts[10] = REGIST_FUNC(ai, goal, self.Act10)
    acts[11] = REGIST_FUNC(ai, goal, self.Act11)
    acts[12] = REGIST_FUNC(ai, goal, self.Act12)
    acts[13] = REGIST_FUNC(ai, goal, self.Act13)
    acts[14] = REGIST_FUNC(ai, goal, self.Act14)
    acts[15] = REGIST_FUNC(ai, goal, self.Act15)
    acts[16] = REGIST_FUNC(ai, goal, self.Act16)
    acts[20] = REGIST_FUNC(ai, goal, self.Act20)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    acts[32] = REGIST_FUNC(ai, goal, self.Act32)
    acts[33] = REGIST_FUNC(ai, goal, self.Act33)
    acts[34] = REGIST_FUNC(ai, goal, self.Act34)
    acts[36] = REGIST_FUNC(ai, goal, self.Act36)
    acts[37] = REGIST_FUNC(ai, goal, self.Act37)
    acts[38] = REGIST_FUNC(ai, goal, self.Act38)
    acts[39] = REGIST_FUNC(ai, goal, self.Act39)
    acts[40] = REGIST_FUNC(ai, goal, self.Act40)
    acts[41] = REGIST_FUNC(ai, goal, self.Act41)
    acts[42] = REGIST_FUNC(ai, goal, self.Act42)
    acts[43] = REGIST_FUNC(ai, goal, self.Act43)
    acts[46] = REGIST_FUNC(ai, goal, self.Act46)
    acts[47] = REGIST_FUNC(ai, goal, self.Act47)
    acts[48] = REGIST_FUNC(ai, goal, self.Act48)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local f3_local0 = 360
    local f3_local1 = 15
    local animationId = 3000
    local animationId_2 = 3010
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local f4_local0 = 360
    local f4_local1 = 15
    local animationId = 3000
    local animationId_2 = 3020
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local f5_local0 = 360
    local f5_local1 = 15
    local animationId = 3010
    local animationId_2 = 3000
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local f6_local0 = 360
    local f6_local1 = 15
    local animationId = 3010
    local animationId_2 = 3020
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local f7_local0 = 360
    local f7_local1 = 15
    local animationId = 3020
    local animationId_2 = 3000
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local f8_local0 = 360
    local f8_local1 = 15
    local animationId = 3020
    local animationId_2 = 3010
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local f9_local0 = 4.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f9_local1 = 4.5 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local f9_local2 = 4.5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f9_local3 = 100
    local f9_local4 = 0
    local f9_local5 = 1.5
    local f9_local6 = 1
    local animationId = 3030
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local f10_local0 = 4.2 - ai:GetMapHitRadius(TARGET_SELF)
    local f10_local1 = 4.2 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local f10_local2 = 4.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local f10_local3 = 100
    local f10_local4 = 0
    local f10_local5 = 1.5
    local f10_local6 = 1
    local animationId = 3031
    local animationId_2 = 3032
    local successDist = 4.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, SuccessDist, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local animationId = 3040
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 1, AI_TIMING_SET__ACTIVATE):TimingSetTimer(0, 30, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local animationId = 3003
    local animationId_2 = 3014
    local animationId_3 = 3016
    local animationId_4 = 3017
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 33 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    elseif random <= 66 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_4, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    local animationId = 3003
    local animationId_2 = 3024
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    local animationId = 3013
    local animationId_2 = 3004
    local animationId_3 = 3006
    local animationId_4 = 3007
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 33 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    elseif random <= 66 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_4, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local animationId = 3013
    local animationId_2 = 3024
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    local animationId = 3023
    local animationId_2 = 3004
    local animationId_3 = 3006
    local animationId_4 = 3007
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 33 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    elseif random <= 66 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_4, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    local animationId = 3023
    local animationId_2 = 3014
    local animationId_3 = 3016
    local animationId_4 = 3017
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    if random <= 33 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    elseif random <= 66 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_4, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    local animationId = 3041
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetTimer(0, 15, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 0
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
    if SpaceCheck(ai, goal, -45, 4) == true then
        if SpaceCheck(ai, goal, 45, 4) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5212, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5213, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
            end
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5212, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
        end
    elseif SpaceCheck(ai, goal, 45, 4) == true then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5213, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local guardStateId = -1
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
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
    end
    local goalLife = 3
    local angleThreshold = ai:GetRandam_Int(30, 45)
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId):TimingSetTimer(2, 4, UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2.5, 3.5)
    local stopDist = 30
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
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
            else
                goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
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
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = ai:GetRandam_Int(0, 1)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act31 = function (ai, goal, paramTbl)
    local f26_local0 = 360
    local f26_local1 = 15
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f26_local0, f26_local1)
    local animationId = 3010
    local animationId_2 = 3000
    local animationId_3 = 3010
    local successDist = 9999
    local successDist_2 = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, successDist_2, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act32 = function (ai, goal, paramTbl)
    local f27_local0 = 360
    local f27_local1 = 15
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f27_local0, f27_local1)
    local animationId = 3000
    local animationId_2 = 3010
    local animationId_3 = 3020
    local successDist = 9999
    local successDist_2 = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, successDist_2, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act33 = function (ai, goal, paramTbl)
    local animationId = 3003
    local animationId_2 = 3004
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act34 = function (ai, goal, paramTbl)
    local animationId = 3013
    local animationId_2 = 3014
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act36 = function (ai, goal, paramTbl)
    local animationId = 3023
    local animationId_2 = 3024
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act37 = function (ai, goal, paramTbl)
    local f31_local0 = 360
    local f31_local1 = 15
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f31_local0, f31_local1)
    local animationId = 3000
    local animationId_2 = 3000
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act38 = function (ai, goal, paramTbl)
    local animationId = 3010
    local animationId_2 = 3010
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act39 = function (ai, goal, paramTbl)
    local f33_local0 = 360
    local f33_local1 = 15
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f33_local0, f33_local1)
    local animationId = 3020
    local animationId_2 = 3020
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act40 = function (ai, goal, paramTbl)
    local animationId = 3003
    local animationId_2 = 3024
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act41 = function (ai, goal, paramTbl)
    local animationId = 3013
    local animationId_2 = 3024
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act42 = function (ai, goal, paramTbl)
    local animationId = 3003
    local animationId_2 = 3006
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act43 = function (ai, goal, paramTbl)
    local animationId = 3013
    local animationId_2 = 3017
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act46 = function (ai, goal, paramTbl)
    local animationId = 3000
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, animationId, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act47 = function (ai, goal, paramTbl)
    local animationId = 3010
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, animationId, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act48 = function (ai, goal, paramTbl)
    local animationId = 3020
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, animationId, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local f41_local2 = GetDist_Parry(ai)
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
    if ai:IsInterupt(INTERUPT_ParryTiming) and ai:GetNumber(1) == 1 then
        local f41_local3 = GetDist_Parry(ai)
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f41_local3) and ai:HasSpecialEffectId(TARGET_SELF, 3108020) == false then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3101, TARGET_ENE_0, 9999, 0):TimingSetNumber(1, 0, AI_TIMING_SET__ACTIVATE)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and interruptEffect == 5026 then
        ai:SetNumber(1, 1)
        return false
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(0) then
        ai:DeleteObserve(0)
        ai:Replanning()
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

