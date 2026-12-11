RegisterTableGoal(GOAL_RedOgre_502000_Battle, "GOAL_RedOgre_502000_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_RedOgre_502000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    ai:SetNumber(5, 0)
    Init_Pseudo_Global(ai, goal)
    ai:SetStringIndexedNumber("Dist_Step_Small", 2)
    ai:SetStringIndexedNumber("Dist_Step_Large", 4)
    ai:SetStringIndexedNumber("KengekiID", 0)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local paramAI_EXCEL_THINK_PARAM_TYPE__thinkATTr_doAdmirer = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkATTr_doAdmirer)
    local f2_local7 = Check_ReachAttack(ai, 0)
    local eventRequest = ai:GetEventRequest()
    local f2_local9 = ai:GetNinsatsuNum()
    ai:SetNumber(5, 0)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3502000)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3502010)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3502540)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 100401)
    if Common_ActivateAct(ai, goal, 1) then
    elseif f2_local7 ~= POSSIBLE_ATTACK then
        if f2_local7 == UNREACH_ATTACK then
            if ai:IsInsideTargetRegion(TARGET_SELF, 1102318) then
                probabilities[45] = 100
                probabilities[46] = 100
                probabilities[47] = 200
            else
                probabilities[27] = 100
            end
        elseif f2_local7 == REACH_ATTACK_TARGET_HIGH_POSITION then
            probabilities[4] = 100
            probabilities[7] = 100
        elseif f2_local7 == REACH_ATTACK_TARGET_LOW_POSITION then
            probabilities[3] = 100
            probabilities[11] = 100
        elseif ai:IsInsideTargetRegion(TARGET_SELF, 1102318) then
            probabilities[45] = 100
            probabilities[46] = 100
            probabilities[47] = 200
        else
            probabilities[27] = 100
        end
    elseif ai:GetNumber(0) == 1 and ai:HasSpecialEffectId(TARGET_SELF, 200030) then
        probabilities[10] = 100
    elseif hpRatioSelf <= 0.7 and ai:HasSpecialEffectId(TARGET_SELF, 200030) then
        probabilities[10] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5270) and ai:HasSpecialEffectId(TARGET_SELF, 200030) then
        probabilities[10] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3502540) then
        probabilities[25] = 10000
        probabilities[27] = 100
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        if distanceEnemy > 7 then
            probabilities[21] = 100
        elseif distanceEnemy > 5 then
            probabilities[21] = 100
        else
            probabilities[21] = 100
        end
    elseif ai:GetNumber(1) == 0 and ai:HasSpecialEffectId(TARGET_SELF, 3502500) then
        probabilities[20] = 100
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 3502540) and distanceEnemy <= 7 then
        probabilities[23] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200031) and ai:HasSpecialEffectId(TARGET_SELF, 5020) and ai:GetNumber(2) == 0 then
        if distanceEnemy >= 5 then
            probabilities[1] = 1
            probabilities[8] = 50000000
        else
            probabilities[1] = 1
            probabilities[9] = 50000000
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) then
        if ai:HasSpecialEffectId(TARGET_SELF, 200031) then
            if distanceEnemy >= 7 then
                probabilities[14] = 100
            else
                probabilities[9] = 100
            end
        elseif distanceEnemy >= 7 then
            probabilities[5] = 200
        else
            probabilities[3] = 100
        end
    elseif not ai:HasSpecialEffectId(TARGET_SELF, 200031) then
        if distanceEnemy >= 7 then
            probabilities[5] = 200
        else
            probabilities[1] = 100
            probabilities[2] = 100
            probabilities[3] = 100
            probabilities[4] = 100
        end
    elseif distanceEnemy >= 8 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 50
        probabilities[4] = 0
        probabilities[5] = 200
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 100
        probabilities[9] = 0
        probabilities[13] = 0
        probabilities[14] = 100
    elseif distanceEnemy >= 7 then
        probabilities[1] = 0
        probabilities[3] = 100
        probabilities[5] = 200
        probabilities[6] = 0
        probabilities[8] = 100
        probabilities[14] = 100
    elseif distanceEnemy >= 5 then
        probabilities[1] = 30
        probabilities[2] = 50
        probabilities[3] = 100
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 100
        probabilities[9] = 0
        probabilities[13] = 50
        probabilities[14] = 0
    elseif distanceEnemy > 3 then
        probabilities[1] = 100
        probabilities[2] = 100
        probabilities[3] = 100
        probabilities[4] = 100
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[9] = 100
        probabilities[13] = 100
        probabilities[14] = 0
    elseif distanceEnemy > 1 then
        probabilities[1] = 100
        probabilities[2] = 100
        probabilities[4] = 100
        probabilities[6] = 0
        probabilities[7] = 100
        probabilities[9] = 100
        probabilities[11] = 100
        probabilities[13] = 100
        probabilities[14] = 0
    else
        probabilities[6] = 200
        probabilities[7] = 200
        probabilities[9] = 50
        probabilities[11] = 100
    end
    if ai:IsFinishTimer(0) == false then
        probabilities[6] = 0
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[13] = 0
        probabilities[14] = 0
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3101520) then
        probabilities[6] = 0
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[13] = 0
        probabilities[14] = 0
    end
    if SpaceCheck(ai, goal, 45, ai:GetStringIndexedNumber("Dist_Step_Small")) == false and SpaceCheck(ai, goal, -45, ai:GetStringIndexedNumber("Dist_Step_Small")) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -90, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, ai:GetStringIndexedNumber("Dist_Step_Small")) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 10, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3001, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3002, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3003, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3004, 8, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3005, 8, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3006, 8, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3007, 8, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3008, 8, probabilities[9], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3011, 8, probabilities[11], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3013, 8, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3014, 8, probabilities[14], 1)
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
    acts[13] = REGIST_FUNC(ai, goal, self.Act13)
    acts[14] = REGIST_FUNC(ai, goal, self.Act14)
    acts[20] = REGIST_FUNC(ai, goal, self.Act20)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[30] = REGIST_FUNC(ai, goal, self.Act30)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    acts[41] = REGIST_FUNC(ai, goal, self.Act41)
    acts[45] = REGIST_FUNC(ai, goal, self.Act45)
    acts[46] = REGIST_FUNC(ai, goal, self.Act46)
    acts[47] = REGIST_FUNC(ai, goal, self.Act47)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF) - 1.5
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 8) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3000
    local animationId_2 = 3015
    local f3_local9 = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if ai:HasSpecialEffectId(TARGET_SELF, 200031) then
        if random <= 50 then
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, TARGET_ENE_0, 9999, 0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local canRunDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 8) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3001
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF) - 0.5
    local canRunDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 8) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3002
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF) - 1.5
    local canRunDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5.9 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 8) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3003
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local stopDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 9.6 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 8) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3004
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 5, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local animationId = 3005
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local stopDist = 2 - ai:GetMapHitRadius(TARGET_SELF) - 0.5
    local canRunDist = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 3) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3006
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local stopDist = 8.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 8.5 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3007
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(2, 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local stopDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 8) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3008
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(2, 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local animationId = 3010
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local stopDist = 4.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.2 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 4.2 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 8) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3011
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    local stopDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local canRunDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    if ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToF, 8) == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, 1, TARGET_SELF, false, -1)
    else
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3013
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local stopDist = 9.4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 9.4 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 9.4 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3014
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    local animationId = 1040
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, 1, AI_TIMING_SET__UPDATE_SUCCESS)
    ai:SetTimer(0, 30)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
    local stopDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 3
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3008
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(5, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act31 = function (ai, goal, paramTbl)
    local stopDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 5.4 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local animationId = 3013
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    ai:SetNumber(5, 1)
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
    local f20_local2 = 20
    local random = ai:GetRandam_Int(1, 100)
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
    end
    local goalLife = 3
    local angleThreshold = ai:GetRandam_Int(30, 45)
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2, 4)
    local stopDist = 4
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
    local random = ai:GetRandam_Int(1, 100)
    if YousumiAct_SubGoal(ai, goal, true, 50, 30) == false then
        GetWellSpace_Odds = 0
        return GetWellSpace_Odds
    end
    local right = 0
    local f23_local2 = SpaceCheck_SidewayMove(ai, goal, 1)
    if f23_local2 == 0 then
        right = 0
    elseif f23_local2 == 1 then
        right = 1
    elseif f23_local2 == 2 then
        if random <= 50 then
            right = 0
        else
            right = 1
        end
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF, 0, 0, 0)
        GetWellSpace_Odds = 0
        return GetWellSpace_Odds
    end
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
    ai:SetNumber(NUMBER_SLOT_FIGHT_COUNT, 0)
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
    if distanceEnemy <= 5 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 3, TARGET_SELF, true, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act41 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1.5
    local f25_local2 = 1.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = ai:GetRandam_Int(0, 1)
    if distanceEnemy <= 3 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, WalkLife, TARGET_ENE_0, 4, TARGET_ENE_0, true, guard)
    else
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act45 = function (ai, goal, paramTbl)
    local f26_local0 = 2 - ai:GetMapHitRadius(TARGET_SELF) - 0.5
    local f26_local1 = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local f26_local2 = 2 - ai:GetMapHitRadius(TARGET_SELF)
    local f26_local3 = 100
    local f26_local4 = 0
    local f26_local5 = 3
    local f26_local6 = 3
    local animationId = 3006
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act46 = function (ai, goal, paramTbl)
    local f27_local0 = 3.8 - ai:GetMapHitRadius(TARGET_SELF) - 0.5
    local f27_local1 = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local f27_local2 = 3.8 - ai:GetMapHitRadius(TARGET_SELF)
    local f27_local3 = 100
    local f27_local4 = 0
    local f27_local5 = 3
    local f27_local6 = 3
    local animationId = 3002
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 4, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act47 = function (ai, goal, paramTbl)
    local f28_local0 = 0
    local f28_local1 = 180
    local random = ai:GetRandam_Int(1, 100)
    ai:SetEventMoveTarget(1102319)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, POINT_EVENT, 0.2, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local f29_local4 = ai:GetNinsatsuNum()
    local random = ai:GetRandam_Int(1, 100)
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
        if ai:GetSpecialEffectActivateInterruptType(0) == 3502540 then
            goal:ClearSubGoal()
            ai:Replaning()
            return false
        end
        if ai:GetSpecialEffectActivateInterruptType(0) == 5025 and ai:HasSpecialEffectId(TARGET_SELF, 200030) then
            ai:SetNumber(0, 1)
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 3502010 and ai:HasSpecialEffectId(TARGET_SELF, 3502000) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3016, TARGET_ENE_0, 9999, 0, 0)
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5026 and ai:IsFinishTimer(1) == true and f29_local4 <= 1 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 150) then
            if distanceEnemy <= 1.3 then
                if random <= 33 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3006, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(1, 10, AI_TIMING_SET__ACTIVATE)
                elseif random <= 66 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3011, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(1, 10, AI_TIMING_SET__ACTIVATE)
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3013, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(1, 10, AI_TIMING_SET__ACTIVATE)
                end
            elseif distanceEnemy <= 5.4 - ai:GetMapHitRadius(TARGET_SELF) then
                if random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3008, TARGET_ENE_0, 9999, 0, 0)
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3013, TARGET_ENE_0, 9999, 0, 0)
                end
            elseif distanceEnemy <= 9.4 - ai:GetMapHitRadius(TARGET_SELF) then
                if random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3004, TARGET_ENE_0, 9999, 0, 0)
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 3, 3014, TARGET_ENE_0, 9999, 0, 0)
                end
            else
            end
        end
    end
    if ai:IsInterupt(INTERUPT_InactivateSpecialEffect) and ai:GetSpecialEffectInactivateInterruptType(0) == 3502540 then
        goal:ClearSubGoal()
        ai:Replaning()
        return false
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

