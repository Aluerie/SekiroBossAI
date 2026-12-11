RegisterTableGoal(GOAL_Genpeimusya_katana_131000_Battle, "GOAL_Genpeimusya_katana_131000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Genpeimusya_katana_131000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local maxDistance = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local distanceFriend = ai:GetDist(TARGET_FRI_0)
    local f2_local6 = Check_ReachAttack(ai, 0)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    if ai:HasSpecialEffectId(TARGET_SELF, 200032) then
        goal:AddSubGoal(GOAL_Genpeimusya_yumi_131020_Battle, -1)
        return true
    end
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if Common_ActivateAct(ai, goal) then
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3131031) then
        probabilities[19] = 100
    elseif f2_local6 ~= POSSIBLE_ATTACK then
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            probabilities[27] = 100
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            probabilities[27] = 100
        elseif f2_local6 == UNREACH_ATTACK then
            if ai:HasSpecialEffectId(TARGET_SELF, 5020) or ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                probabilities[19] = 100
            else
                probabilities[27] = 100
            end
        elseif f2_local6 == REACH_ATTACK_TARGET_HIGH_POSITION then
            probabilities[2] = 100
            probabilities[11] = 100
            probabilities[27] = 100
        elseif f2_local6 == REACH_ATTACK_TARGET_LOW_POSITION then
            probabilities[2] = 100
            probabilities[11] = 100
            probabilities[27] = 100
        else
            probabilities[27] = 100
        end
    elseif ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
        if ai:HasSpecialEffectId(TARGET_SELF, 5020) or ai:HasSpecialEffectId(TARGET_SELF, 5021) then
            probabilities[19] = 100
        else
            probabilities[27] = 100
        end
    elseif not ai:IsExistMeshOnLine(TARGET_ENE_0, AI_DIR_TYPE_ToB, maxDistance) and maxDistance >= 3 then
        probabilities[29] = 100
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        KankyakuAct(ai, goal)
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        if TorimakiAct(ai, goal) then
            probabilities[3] = 100
        end
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[21] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3131000) then
        if maxDistance >= 5.5 then
            probabilities[17] = 100
            probabilities[23] = 100
        else
            probabilities[9] = 100
            probabilities[15] = 30
        end
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK) and ai:HasSpecialEffectId(TARGET_SELF, 200051) then
        probabilities[17] = 100
    elseif maxDistance >= 7 then
        probabilities[3] = 100
        probabilities[4] = 100
        probabilities[12] = 100
        probabilities[16] = 100
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            probabilities[17] = 100
        end
    elseif maxDistance >= 5 then
        probabilities[3] = 100
        probabilities[4] = 100
        probabilities[12] = 100
        probabilities[16] = 100
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            probabilities[17] = 100
        end
    elseif maxDistance >= 3 then
        probabilities[2] = 100
        probabilities[11] = 100
        probabilities[13] = 100
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            probabilities[15] = 100
        end
    else
        probabilities[2] = 100
        probabilities[6] = 100
        probabilities[11] = 100
        probabilities[13] = 100
        probabilities[14] = 100
        if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
            probabilities[15] = 100
        end
    end
    if ai:GetNumber(NUMBER_SLOWWAYMOVE) == 1 then
        probabilities[23] = 9999
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
        probabilities[2] = 0
        probabilities[16] = 0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
        if ai:HasSpecialEffectId(TARGET_SELF, 3131030) then
            probabilities[20] = 0
        elseif maxDistance >= 3 then
            probabilities[20] = 500
        end
    end
    if ai:IsFinishTimer(0) == false then
        probabilities[1] = 0
        probabilities[8] = 0
    elseif ai:IsFinishTimer(1) == false then
        probabilities[6] = 0
        probabilities[11] = 0
        probabilities[14] = 0
    end
    if SpaceCheck(ai, goal, 45, 2) == false and SpaceCheck(ai, goal, -45, 2) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -90, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, 3) == false then
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[11] = 0
        probabilities[14] = 0
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 8, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3001, 15, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3002, 30, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3003, 15, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3011, 15, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3002, 15, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3022, 15, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3009, 15, probabilities[8], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3009, 15, probabilities[10], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3022, 15, probabilities[11], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3012, 15, probabilities[12], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3000, 15, probabilities[13], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3013, 15, probabilities[14], 1)
    probabilities[15] = SetCoolTime(ai, goal, 3001, 15, probabilities[15], 1)
    probabilities[16] = SetCoolTime(ai, goal, 3015, 15, probabilities[16], 1)
    probabilities[30] = SetCoolTime(ai, goal, 3000, 5, probabilities[30], 20)
    probabilities[31] = SetCoolTime(ai, goal, 3001, 5, probabilities[31], 20)
    probabilities[32] = SetCoolTime(ai, goal, 3002, 5, probabilities[32], 20)
    probabilities[33] = SetCoolTime(ai, goal, 3020, 5, probabilities[33], 1)
    probabilities[34] = SetCoolTime(ai, goal, 3020, 20, probabilities[34], 1)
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
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    local f4_local4 = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local f4_local5 = 12 - ai:GetMapHitRadius(TARGET_SELF)
    if distanceEnemy >= 8 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3042, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 8.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 8.5 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 8.5 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 1, AI_TIMING_SET__ACTIVATE)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    local f6_local4 = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local f6_local5 = 12 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3045, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(1, ai:GetNumber(1) + 4, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3042, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3045, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3045, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    ai:SetNumber(1, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3022, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3044, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act12 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    local f9_local3 = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    if distanceEnemy <= 6 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3042, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3042, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 9999, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act13 = function (ai, goal, paramTbl)
    local stopDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 3.2 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local f10_local10 = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3022, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(1, 5, AI_TIMING_SET__UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act14 = function (ai, goal, paramTbl)
    local f11_local0 = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f11_local1 = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local f11_local2 = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local f11_local3 = 0
    local f11_local4 = 0
    local f11_local5 = 1.5
    local f11_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act15 = function (ai, goal, paramTbl)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3001, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    local stopDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 12 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local forceRunMinDist = 12 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    local stopDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local runProbability = 0
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3018, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act19 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local upAngleThreshold = 0
    local downAngleThreshold = 0
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3031, TARGET_ENE_0, 9999, upAngleThreshold, downAngleThreshold, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3031, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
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
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f19_local2 = 20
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    ai:SetNumber(0, 0)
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
        animationId = 5211
        if false then
        else
        end
    end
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
    ai:SetNumber(0, 0)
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
    if YousumiAct_SubGoal(ai, goal, true, 60, 30) == false then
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
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
        GetWellSpace_Odds = 0
        return GetWellSpace_Odds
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
    if ai:HasSpecialEffectId(TARGET_SELF, 3131000) then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, 6, TARGET_SELF, false, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, 3, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
    local f26_local0 = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local f26_local1 = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 99
    local f26_local2 = 3.5 - ai:GetMapHitRadius(TARGET_SELF) + 100
    local f26_local3 = 0
    local f26_local4 = 0
    local f26_local5 = 1.5
    local f26_local6 = 3
    local random = ai:GetRandam_Int(1, 100)
    local turnTime = 0
    local turnFaceAngle = 0
    local f26_local10 = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3012, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 9999, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local staminaEnemy = ai:GetSp(TARGET_ENE_0)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return self.Parry(ai, goal, 50, 0)
    end
    if Interupt_PC_Break(ai) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_GuardBreak) and ai:HasSpecialEffectId(TARGET_SELF) == 5026 and ai:HasSpecialEffectId(TARGET_SELF, 200050) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(45, 60), true, true, -1)
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and interruptEffect == 5025 and ai:HasSpecialEffectId(TARGET_SELF, 200050) and staminaEnemy <= 5 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(45, 60), true, true, -1)
        return true
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) and self.ShootReaction(ai, goal) then
        return true
    end
    return false
end

Goal.Parry = function (ai, goal, f28_arg2, f28_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f28_local1 = GetDist_Parry(ai)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local random_3 = ai:GetRandam_Int(1, 100)
    local hasEffect109970 = ai:HasSpecialEffectId(TARGET_ENE_0, 109970)
    local hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH = ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_PC_ATTACK_RUSH)
    local f28_local7 = -1
    if ai:HasSpecialEffectId(TARGET_SELF, 221000) then
        f28_local7 = 0
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221001) then
        f28_local7 = 1
    elseif ai:HasSpecialEffectId(TARGET_SELF, 221002) then
        f28_local7 = 2
    end
    if ai:IsFinishTimer(AI_TIMER_PARRY_INTERVAL) == false then
        return false
    end
    if f28_local7 == -1 then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 220062) then
        return false
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110450) or ai:HasSpecialEffectId(TARGET_ENE_0, 110501) or ai:HasSpecialEffectId(TARGET_ENE_0, 110500) then
        return false
    end
    ai:SetTimer(AI_TIMER_PARRY_INTERVAL, 0.1)
    if f28_arg2 == nil then
        f28_arg2 = 50
    end
    if f28_arg3 == nil then
        f28_arg3 = 0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 220062) then
        return false
    end
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f28_local1) then
        if hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3100, TARGET_ENE_0, 9999, 0)
            return true
        elseif hasEffect109970 then
            if ai:IsTargetGuard(TARGET_SELF) and ReturnKengekiSpecialEffect(ai) == false then
                return false
            elseif f28_local7 == 2 then
                return false
            elseif f28_local7 == 1 then
                if random <= 50 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                    return true
                end
            elseif f28_local7 == 0 and random <= 100 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3101, TARGET_ENE_0, 9999, 0)
                return true
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5027) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3102, TARGET_ENE_0, 9999, 0)
            return true
        elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f28_arg2 then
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

Goal.Damaged = function (ai, goal, f29_arg2)
    local goalLife = 3
    if SpaceCheck(ai, goal, 180, 2) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
        return true
    end
    return false
end

Goal.ShootReaction = function (f30_arg0, goal)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
    return true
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
        probabilities[50] = 100
    else
        if kengekiEffect == 200228 then
            if ai:GetNumber(3) == 0 then
                probabilities[10] = 10
            elseif ai:HasSpecialEffectId(TARGET_SELF, 200051) then
                probabilities[21] = 10
                probabilities[11] = 10
            else
                probabilities[11] = 10
            end
        elseif kengekiEffect == 200200 then
            if distanceEnemy >= 3.5 then
                probabilities[3] = 100
                probabilities[50] = 100
            elseif distanceEnemy <= 0.2 then
                probabilities[50] = 100
            else
                probabilities[1] = 100
                probabilities[2] = 100
                probabilities[50] = 100
            end
        elseif kengekiEffect == 200201 then
            if distanceEnemy >= 3.5 then
                probabilities[3] = 100
                probabilities[50] = 100
            elseif distanceEnemy <= 0.2 then
                probabilities[50] = 100
            else
                probabilities[3] = 100
                probabilities[4] = 100
            end
        elseif kengekiEffect == 200205 then
            if distanceEnemy >= 3.5 then
                probabilities[50] = 100
            elseif distanceEnemy <= 0.2 then
                probabilities[50] = 100
            else
                probabilities[1] = 20
                probabilities[2] = 100
                probabilities[50] = 100
            end
        elseif kengekiEffect == 200206 then
            if distanceEnemy >= 3.5 then
                probabilities[50] = 100
            elseif distanceEnemy <= 0.2 then
                probabilities[50] = 100
            else
                probabilities[3] = 100
                probabilities[4] = 100
                probabilities[50] = 100
            end
        elseif kengekiEffect == 200215 or kengekiEffect == 200210 then
            if distanceEnemy >= 3.5 then
                probabilities[50] = 100
            elseif kengekiEffect == 200210 then
                probabilities[7] = 1000
            else
                probabilities[5] = 100
                probabilities[6] = 100
            end
        elseif kengekiEffect == 200216 or kengekiEffect == 200211 then
            if distanceEnemy >= 3.5 then
                probabilities[50] = 100
            elseif kengekiEffect == 200211 then
                probabilities[5] = 1000
            else
                probabilities[5] = 100
                probabilities[6] = 100
            end
        else
            probabilities[50] = 100
        end
        if ai:HasSpecialEffectId(TARGET_SELF, 5020) and not kengekiEffect == 200228 then
            if ai:HasSpecialEffectId(TARGET_SELF, 3131030) then
                probabilities[20] = 0
            elseif distanceEnemy >= 3 then
                probabilities[20] = 100
            end
        end
        if SpaceCheck(ai, goal, 180, 3) == false then
            probabilities[1] = 0
            probabilities[3] = 0
            probabilities[5] = 0
            probabilities[6] = 0
        end
    end
    if ai:IsFinishTimer(10) == false and not kengekiEffect == 200228 then
        probabilities[4] = 10
    end
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[2] = REGIST_FUNC(ai, goal, self.Kengeki02)
    acts[3] = REGIST_FUNC(ai, goal, self.Kengeki03)
    acts[4] = REGIST_FUNC(ai, goal, self.Kengeki04)
    acts[5] = REGIST_FUNC(ai, goal, self.Kengeki05)
    acts[6] = REGIST_FUNC(ai, goal, self.Kengeki06)
    acts[7] = REGIST_FUNC(ai, goal, self.Kengeki07)
    acts[8] = REGIST_FUNC(ai, goal, self.Kengeki08)
    acts[10] = REGIST_FUNC(ai, goal, self.Kengeki10)
    acts[11] = REGIST_FUNC(ai, goal, self.Kengeki11)
    acts[20] = REGIST_FUNC(ai, goal, self.Kengeki20)
    acts[21] = REGIST_FUNC(ai, goal, self.Kengeki21)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    local f32_local0 = 0
    local f32_local1 = 0
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3044, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    local f33_local0 = 0
    local f33_local1 = 0
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3001, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    local f34_local0 = 0
    local f34_local1 = 0
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3044, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    local f35_local0 = 0
    local f35_local1 = 0
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 9999, 0, 0)
    ai:SetTimer(10, 10)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3044, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3013, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(2, 1)
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3045, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(2, 0)
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3085, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3060, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(0, 8, AI_TIMING_SET__ACTIVATE)
    ai:SetNumber(3, 1)
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3061, TARGET_ENE_0, 9999, 0, 0):TimingSetTimer(0, 8, AI_TIMING_SET__ACTIVATE)
    ai:SetNumber(3, 0)
end

Goal.Kengeki20 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3044, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3031, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
end

Goal.Kengeki21 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3063, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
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

