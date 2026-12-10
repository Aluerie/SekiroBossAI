RegisterTableGoal(GOAL_YashazaruKenzoku_chigosaru_126000_Battle, "GOAL_YashazaruKenzoku_chigosaru_126000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_YashazaruKenzoku_chigosaru_126000_Battle, true)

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
    local distanceLocal = ai:GetDist(TARGET_LOCALPLAYER)
    local eventRequest = ai:GetEventRequest(0)
    local eventRequest_2 = ai:GetEventRequest(1)
    local eventRequest_3 = ai:GetEventRequest(2)
    local eventRequest_4 = ai:GetEventRequest(3)
    local random = ai:GetRandam_Int(1, 100)
    local f2_local11 = ai:GetTeamRecordCount(COORDINATE_TYPE_Attack, TARGET_ENE_0, 20)
    local f2_local12 = ai:GetTeamRecordCount(COORDINATE_TYPE_AttackOrder, TARGET_ENE_0, 20)
    local f2_local13 = 5.5
    local f2_local14 = 90
    local f2_local15 = 15
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200004)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3126000)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3126070)
    if ai:HasSpecialEffectId(TARGET_SELF, 200004) and ai:HasSpecialEffectId(TARGET_SELF, 5023) then
        if ai:HasSpecialEffectId(TARGET_ENE_0, 3126070) then
            probabilities[26] = 100
        else
            probabilities[16] = 100
        end
    elseif distanceEnemy < 1 then
        if ai:HasSpecialEffectId(TARGET_ENE_0, 110060) then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                probabilities[26] = 100
            else
                probabilities[21] = 100
            end
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110015) then
            probabilities[24] = 10000
            probabilities[23] = 100
            probabilities[26] = 1
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_REVIVAL_AFTER_1) or ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_REVIVAL_AFTER_2) then
            if TorimakiAct(ai, goal, 0, 80) then
                probabilities[7] = 100
                probabilities[10] = 100
                probabilities[11] = 100
                probabilities[12] = 100
                probabilities[13] = 100
                probabilities[14] = 100
                probabilities[15] = 100
            end
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110030) then
            if TorimakiAct(ai, goal, 0, 80) then
                probabilities[7] = 100
                probabilities[10] = 100
                probabilities[11] = 100
                probabilities[12] = 100
                probabilities[13] = 100
                probabilities[14] = 100
                probabilities[15] = 100
            end
        elseif ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
            probabilities[7] = 100
            probabilities[27] = 100
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            if KankyakuAct(ai, goal, -1, 70) then
                probabilities[7] = 100
                probabilities[10] = 100
                probabilities[11] = 100
                probabilities[12] = 100
                probabilities[13] = 100
                probabilities[14] = 100
                probabilities[15] = 100
            end
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            if TorimakiAct(ai, goal, -1, 70) then
                probabilities[7] = 100
                probabilities[10] = 100
                probabilities[11] = 100
                probabilities[12] = 100
                probabilities[13] = 100
                probabilities[14] = 100
                probabilities[15] = 100
            end
        elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
            probabilities[21] = 100
            probabilities[22] = 1
        elseif distanceEnemy >= 15 then
            probabilities[26] = 100
        elseif distanceEnemy >= 12 then
            probabilities[7] = 100
            probabilities[8] = 400
            probabilities[10] = 100
            probabilities[11] = 100
            probabilities[12] = 100
            probabilities[13] = 100
        elseif distanceEnemy >= 7 then
            probabilities[1] = 100
            probabilities[2] = 200
            probabilities[4] = 100
            probabilities[5] = 100
            probabilities[22] = 200
            probabilities[23] = 300
        elseif distanceEnemy > 5.5 then
            probabilities[1] = 100
            probabilities[2] = 200
            probabilities[4] = 100
            probabilities[5] = 100
            probabilities[22] = 200
            probabilities[23] = 100
            probabilities[24] = 200
        else
            probabilities[17] = 100
            probabilities[22] = 10
            probabilities[23] = 1
            probabilities[24] = 1000
        end
    else
        probabilities[17] = 100
    end
    if SpaceCheck(ai, goal, -60, 6.5) == false then
        probabilities[4] = 0
        probabilities[14] = 0
    end
    if SpaceCheck(ai, goal, -40, 5) == false and distanceEnemy < 5 then
        probabilities[4] = 0
        probabilities[14] = 0
    end
    if SpaceCheck(ai, goal, 60, 6.5) == false then
        probabilities[5] = 0
        probabilities[15] = 0
    end
    if SpaceCheck(ai, goal, 40, 5) == false and distanceEnemy < 5 then
        probabilities[5] = 0
        probabilities[15] = 0
    end
    if SpaceCheck(ai, goal, 45, 2.6) == false and SpaceCheck(ai, goal, -45, 2.6) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -45, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, 2.6) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 7, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3003, 8, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3004, 7, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3001, 10, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3002, 10, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3020, 20, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3021, 20, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3022, 10, probabilities[8], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3015, 5, probabilities[10], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3016, 5, probabilities[11], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3017, 5, probabilities[12], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3018, 5, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3010, 5, probabilities[14], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3011, 5, probabilities[15], 1)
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
    acts[17] = REGIST_FUNC(ai, goal, self.Act17)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 7.5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 2.4 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 60 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3004, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 6.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 6.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 6.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f6_local7 = 6.6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 180
    local random = ai:GetRandam_Int(1, 100)
    if SpaceCheck(ai, goal, -60, 9) == true and random <= 40 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3010, TARGET_ENE_0, 9999, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3001, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local stopDist = 6.6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 6.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 6.6 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local f7_local7 = 6.6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 180
    local random = ai:GetRandam_Int(1, 100)
    if SpaceCheck(ai, goal, 60, 9) == true and random <= 40 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 9999, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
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
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local stopDist = 12.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 12.5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 12.5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local successDist = 4.6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 180
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 5210, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3000, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if SpaceCheck(ai, goal, 180, 1.7) == true then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if SpaceCheck(ai, goal, -90, 1.7) == true then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3017, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if SpaceCheck(ai, goal, 90, 1.7) == true then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3018, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 180
    local random = ai:GetRandam_Int(1, 100)
    if SpaceCheck(ai, goal, -70, 12.5) == true and random <= 70 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3010, TARGET_ENE_0, 9999, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3010, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 180
    local random = ai:GetRandam_Int(1, 100)
    if SpaceCheck(ai, goal, 70, 12.5) == true and random <= 70 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3011, TARGET_ENE_0, 9999, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3011, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:CheckDoesExistPath(TARGET_LOCALPLAYER, AI_DIR_TYPE_F, 0, 0) == true then
        if distanceEnemy <= 10 then
            goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF, 0, 0, 0)
        elseif doNotRun == 1 then
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10.5, TARGET_LOCALPLAYER, 10, TARGET_SELF, true, -1)
        else
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10.5, TARGET_LOCALPLAYER, 10, TARGET_SELF, false, -1)
        end
    elseif ai:IsInsideTarget(TARGET_LOCALPLAYER, AI_DIR_TYPE_F, 90) then
        goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_SELF, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_Turn, 1, TARGET_LOCALPLAYER, 0, 0, 0)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    local f18_local0 = 0
    local f18_local1 = 180
    local random = ai:GetRandam_Int(1, 100)
    local f18_local3 = 9902839
    if ai:IsInsideTargetRegion(TARGET_SELF, 9902820) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902812) then
            f18_local3 = 9902839
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902822) then
            f18_local3 = 9902819
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902821) then
            f18_local3 = 9902819
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902820) then
            f18_local3 = 9902819
        else
            f18_local3 = 9902829
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902830) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902822) then
            f18_local3 = 9902849
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902832) then
            f18_local3 = 9902829
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902831) then
            f18_local3 = 9902829
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902830) then
            f18_local3 = 9902829
        else
            f18_local3 = 9902839
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902800) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902802) then
            f18_local3 = 9902818
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902801) then
            f18_local3 = 9902819
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902800) then
            f18_local3 = 9902819
        else
            f18_local3 = 9902809
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902810) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902802) then
            f18_local3 = 9902849
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902812) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 9902849
            else
                f18_local3 = 9902869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902816) then
            f18_local3 = 9902452
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902812) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 9902849
            else
                f18_local3 = 9902869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902813) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 9902869
            else
                f18_local3 = 9902809
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902814) then
            f18_local3 = 9902849
        else
            f18_local3 = 9902819
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902840) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902832) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 9902819
            else
                f18_local3 = 9902869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902813) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 9902869
            else
                f18_local3 = 9902859
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902842) then
            f18_local3 = 9902819
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902843) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902840) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 9902859
            else
                f18_local3 = 9902839
            end
        else
            f18_local3 = 9902849
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902850) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902842) then
            f18_local3 = 9902848
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902850) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902851) then
            f18_local3 = 9902849
        else
            f18_local3 = 9902859
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902860) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902862) then
            f18_local3 = 9902849
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902863) then
            f18_local3 = 9902819
        else
            f18_local3 = 9902869
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902450) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902816) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 9902828
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5022) then
                f18_local3 = 9902828
            else
                f18_local3 = 9902838
            end
        else
            f18_local3 = 9902451
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902822) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902822) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902820) then
            f18_local3 = 9902839
        else
            f18_local3 = 9902829
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902832) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902840) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902832) then
            f18_local3 = 9902839
        else
            f18_local3 = 9902849
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902821) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902825) then
            f18_local3 = 9902818
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902815) then
            f18_local3 = 9902838
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902821) then
            f18_local3 = 9902818
        else
            f18_local3 = 9902454
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902831) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902825) then
            f18_local3 = 9902848
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902835) then
            f18_local3 = 9902828
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902831) then
            f18_local3 = 9902848
        else
            f18_local3 = 9902838
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902801) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902800) then
            f18_local3 = 9902818
        else
            f18_local3 = 9902809
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902811) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902815) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5022) then
                f18_local3 = 9902868
            else
                f18_local3 = 9902868
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902805) then
            f18_local3 = 9902848
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902816) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5022) then
                f18_local3 = 9902828
            else
                f18_local3 = 9902809
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902817) then
            f18_local3 = 9902828
        else
            f18_local3 = 9902818
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902841) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902835) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5022) then
                f18_local3 = 9902818
            else
                f18_local3 = 9902859
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902816) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5022) then
                f18_local3 = 9902868
            else
                f18_local3 = 9902859
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902845) then
            f18_local3 = 9902818
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902846) then
            f18_local3 = 9902838
        else
            f18_local3 = 9902848
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902851) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902841) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902845) then
            f18_local3 = 9902849
        else
            f18_local3 = 9902848
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902861) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902817) then
            f18_local3 = 9902848
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902846) then
            f18_local3 = 9902818
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902884) then
            f18_local3 = 9902848
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902885) then
            f18_local3 = 9902818
        else
            f18_local3 = 9902868
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902825) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902821) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902815) then
            f18_local3 = 9902838
        else
            f18_local3 = 9902828
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902815) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902821) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902825) then
            f18_local3 = 9902818
        else
            f18_local3 = 9902828
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902835) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902831) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902825) then
            f18_local3 = 9902849
        else
            f18_local3 = 9902831
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902816) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902811) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902815) then
            f18_local3 = 9902848
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 9902841) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902835) then
            f18_local3 = 9902818
        else
            f18_local3 = 9902453
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902450) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902450) then
            f18_local3 = 9902451
        else
            f18_local3 = 9902452
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902453) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902453) then
            f18_local3 = 9902451
        else
            f18_local3 = 9902451
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902814) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902810) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902812) then
            f18_local3 = 9902869
        else
            f18_local3 = 9902819
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902843) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, R_23) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902832) then
            f18_local3 = 9902869
        else
            f18_local3 = 9902849
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902881) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902880) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902860) then
            f18_local3 = 9902849
        else
            f18_local3 = 9902869
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 9902880) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 9902860) or ai:IsInsideTargetRegion(TARGET_ENE_0, 9902883) then
            f18_local3 = 9902819
        else
            f18_local3 = 9902869
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002822) and ai:IsInsideTargetRegion(TARGET_SELF, 2002830) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, c11_22) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002838
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002838
            else
                f18_local3 = 2002838
            end
        else
            f18_local3 = 2002838
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002821) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002821) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002825) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002859
            else
                f18_local3 = 2002859
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002826) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        else
            f18_local3 = 2002829
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002831) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002830) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002831) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002825) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002869
            else
                f18_local3 = 2002869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002835) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002829
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002829
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002826) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        else
            f18_local3 = 2002839
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002563) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002840) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002849
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002849
            else
                f18_local3 = 2002849
            end
        else
            f18_local3 = 2002848
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002851) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002826) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002580
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002580
            else
                f18_local3 = 2002583
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002841) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002869
            else
                f18_local3 = 2002583
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002851) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002869
            else
                f18_local3 = 2002583
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002855) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002583
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002853) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002856) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002827
            end
        else
            f18_local3 = 2002859
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002856) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002851) or ai:IsInsideTargetRegion(TARGET_SELF, 2002855) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002889
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002889
            else
                f18_local3 = 2002889
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002881) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002859
            else
                f18_local3 = 2002859
            end
        else
            f18_local3 = 2002859
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002866) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002881) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002856) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002866) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002869
            else
                f18_local3 = 2002869
            end
        else
            f18_local3 = 2002889
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002861) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002835) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002565
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002565
            else
                f18_local3 = 2002582
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002855) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002581
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002582
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002861) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002581
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002582
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002871) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002888
            else
                f18_local3 = 2002898
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002863) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002866) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002581
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002859
            else
                f18_local3 = 2002898
            end
        else
            f18_local3 = 2002869
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002564) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002870) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002862) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002570) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002879
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002879
            else
                f18_local3 = 2002879
            end
        else
            f18_local3 = 2002878
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002581) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002870) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002862) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002570) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002879
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002879
            else
                f18_local3 = 2002879
            end
        else
            f18_local3 = 2002564
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002871) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002861) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002878
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002878
            else
                f18_local3 = 2002878
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002570) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002839
            else
                f18_local3 = 2002839
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002871) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002839
            else
                f18_local3 = 2002839
            end
        else
            f18_local3 = 2002879
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002881) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002881) and ai:IsInsideTargetRegion(TARGET_ENE_0, 2002896) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002869
            else
                f18_local3 = 2002869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002881) and ai:IsInsideTargetRegion(TARGET_ENE_0, 2002897) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002859
            else
                f18_local3 = 2002859
            end
        else
            f18_local3 = 2002889
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002553) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002553) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002828
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002555
            else
                f18_local3 = 2002828
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002554) and ai:IsInsideTargetRegion(TARGET_ENE_0, 2002893) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002828
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002556
            else
                f18_local3 = 2002828
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002554) and ai:IsInsideTargetRegion(TARGET_ENE_0, 2002894) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002828
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002555
            else
                f18_local3 = 2002828
            end
        else
            f18_local3 = 2002813
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002825) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002825) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002829
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002200
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002566) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002200
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002200
            else
                f18_local3 = 2002200
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002821) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002831) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002859
            else
                f18_local3 = 2002859
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002568) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        else
            f18_local3 = 2002827
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002855) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002550) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002889
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002813
            else
                f18_local3 = 2002889
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002855) and ai:IsInsideTargetRegion(TARGET_ENE_0, 2002893) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002813
            else
                f18_local3 = 2002889
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002855) and ai:IsInsideTargetRegion(TARGET_ENE_0, 2002894) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002813
            else
                f18_local3 = 2002889
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002851) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002813
            else
                f18_local3 = 2002889
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002861) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002813
            else
                f18_local3 = 2002889
            end
        else
            f18_local3 = 2002857
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002822) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002820) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002829
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002838
            else
                f18_local3 = 2002829
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002822) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002566) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002838
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002838
            end
        else
            f18_local3 = 2002824
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002830) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002830) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002829
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002839
            else
                f18_local3 = 2002829
            end
        else
            f18_local3 = 2002838
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002853) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002560) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002859
            else
                f18_local3 = 2002859
            end
        else
            f18_local3 = 2002888
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002860) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002832) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002888
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002888
            else
                f18_local3 = 2002888
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002852) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002878
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002878
            else
                f18_local3 = 2002878
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002870) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002862) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002863) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002839
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002839
            else
                f18_local3 = 2002839
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002860) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        else
            f18_local3 = 2002868
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002863) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002560) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002869
            else
                f18_local3 = 2002869
            end
        else
            f18_local3 = 2002888
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002870) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002862) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002879
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002879
            else
                f18_local3 = 2002879
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002870) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002570) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002569
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002569
            else
                f18_local3 = 2002569
            end
        else
            f18_local3 = 2002878
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002558) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002880) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002859
            else
                f18_local3 = 2002859
            end
        else
            f18_local3 = 2002888
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002559) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002880) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002869
            else
                f18_local3 = 2002869
            end
        else
            f18_local3 = 2002888
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002880) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002561) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002565
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002565
            else
                f18_local3 = 2002565
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002562) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002580
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002580
            else
                f18_local3 = 2002580
            end
        else
            f18_local3 = 2002888
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002551) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002816) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002857
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002815) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002857
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002827
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002817) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002824
            else
                f18_local3 = 2002827
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002814) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002551) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002552) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002857
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002827
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002831) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002857
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002869
            end
        else
            f18_local3 = 2002898
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002552) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002816) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002815) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002829
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002827
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002817) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002829
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002824
            else
                f18_local3 = 2002827
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002814) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002551) or ai:IsInsideTargetRegion(TARGET_ENE_0, 2002552) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002857
            else
                f18_local3 = 2002869
            end
        else
            f18_local3 = 2002898
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002835) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002835) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002831) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002869
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002869
            else
                f18_local3 = 2002869
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002861) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002839
            else
                f18_local3 = 2002839
            end
        else
            f18_local3 = 2002869
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002826) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002826) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002200
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002821) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002859
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002851) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002568) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        else
            f18_local3 = 2002859
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002568) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002567) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002898
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002898
            else
                f18_local3 = 2002898
            end
        else
            f18_local3 = 2002200
        end
    elseif ai:IsInsideTargetRegion(TARGET_SELF, 2002567) then
        if ai:IsInsideTargetRegion(TARGET_ENE_0, 2002567) and ai:IsInsideTargetRegion(TARGET_ENE_0, 2002890) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002839
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002839
            else
                f18_local3 = 2002839
            end
        elseif ai:IsInsideTargetRegion(TARGET_ENE_0, 2002567) and ai:IsInsideTargetRegion(TARGET_ENE_0, 2002891) then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                f18_local3 = 2002829
            elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                f18_local3 = 2002829
            else
                f18_local3 = 2002829
            end
        else
            f18_local3 = 2002200
        end
    else
        f18_local3 = 2002898
    end
    ai:SetEventMoveTarget(f18_local3)
    local distancePointEvent = ai:GetDist(POINT_EVENT)
    if distancePointEvent > 0.7 then
        ai:SetTimer(0, 7)
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, 1.2, TARGET_SELF, false, -1)
        ai:SetStringIndexedNumber("timerRestart", 1)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 60) then
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.3, TARGET_ENE_0, 0, 0, 0)
        local f18_local5 = 0
        if ai:IsVisibleTarget(TARGET_ENE_0) then
            ai:SetStringIndexedNumber("timerRestart", 1)
            f18_local5 = 1
        elseif ai:GetStringIndexedNumber("timerRestart") == 1 then
            ai:SetTimer(0, 7)
            ai:SetStringIndexedNumber("timerRestart", 0)
        elseif ai:IsFinishTimer(0) and f18_local5 == 0 then
            ai:ClearEnemyTarget()
            ai:ClearSoundTarget()
            ai:Replanning()
        end
    else
        goal:AddSubGoal(GOAL_COMMON_Turn, 0.3, TARGET_ENE_0, 0, 0, 0)
    end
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
    local random = ai:GetRandam_Int(1, 100)
    if SpaceCheck(ai, goal, -45, 2.6) == true then
        if SpaceCheck(ai, goal, 45, 2.6) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                if SpaceCheck(ai, goal, -60, 5) == true and random <= 60 then
                    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5212, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
                else
                    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
                end
            elseif SpaceCheck(ai, goal, 60, 5) == true and random <= 60 then
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5213, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5203, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
            end
        elseif SpaceCheck(ai, goal, -60, 5) == true and random <= 60 then
            goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5212, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202, TARGET_ENE_0, turnTime, AI_DIR_TYPE_L, 0)
        end
    elseif SpaceCheck(ai, goal, 45, 2.6) == true then
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5203, TARGET_ENE_0, turnTime, AI_DIR_TYPE_R, 0)
    else
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f21_local2 = 20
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId):TimingSetTimer(2, 4, UPDATE_SUCCESS)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local turnTime = 0
    local animationId = 5201
    local random = ai:GetRandam_Int(1, 100)
    if SpaceCheck(ai, goal, 180, 2.6) == true and SpaceCheck(ai, goal, 180, 5) == true and distanceEnemy < 4 and random < 60 then
        animationId = 5211
        if false and false then
        else
        end
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 0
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

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(0) then
        ai:Replanning()
        ai:DeleteObserve(0)
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 5026 then
            ai:ClearEnemyTarget()
            ai:ClearSoundTarget()
            ai:Replanning()
            return true
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 3126070) and ai:HasSpecialEffectId(TARGET_SELF, 5023) then
            goal:ClearSubGoal()
            ai:Replanning()
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5025 and ai:HasSpecialEffectId(TARGET_ENE_0, 3125000) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 0.5, 3008, TARGET_ENE_0, 9999, 0, 0)
            return true
        elseif interruptEffect == 3126000 then
            goal:ClearSubGoal()
            ai:ClearEnemyTarget()
            ai:ClearSoundTarget()
            ai:ClearIndicationPosTarget()
            ai:ClearLastMemoryTargetPos()
            ai:Replanning()
            return true
        end
    end
    return false
end

Goal.Parry = function (ai, f28_arg1, f28_arg2)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local random = ai:GetRandam_Int(1, 100)
    local f28_local4 = 0
    if not ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) or not ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, 3) or ai:HasSpecialEffectId(TARGET_ENE_0, 109012) then
    elseif ai:IsTargetGuard(TARGET_SELF) then
        if ai:HasSpecialEffectId(TARGET_ENE_0, 109970) and false then
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109970) then
    else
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

