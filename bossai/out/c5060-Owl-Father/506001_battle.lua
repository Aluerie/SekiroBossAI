RegisterTableGoal(GOAL_NingunOsa_506001_Battle, "GOAL_NingunOsa_506001_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_NingunOsa_506001_Battle, true)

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
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local eventRequest = ai:GetEventRequest()
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110010)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110125)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3506000)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3506030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3506021)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3506080)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3506082)
    Set_ConsecutiveGuardCount_Interrupt(ai)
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
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 110125) then
        probabilities[40] = 100
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 90) then
        if distanceEnemy > 7 then
            probabilities[21] = 1
            probabilities[30] = 100
        elseif distanceEnemy > 5 then
            probabilities[21] = 1
            probabilities[30] = 100
        else
            probabilities[21] = 1
            probabilities[30] = 100
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3506081) then
        if staminaRatioSelf < 0.75 then
            probabilities[14] = 400
        end
        probabilities[2] = 100
        probabilities[6] = 100
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5031) or ai:HasSpecialEffectId(TARGET_SELF, 5032) then
        if ai:HasSpecialEffectId(TARGET_SELF, 5031) then
            probabilities[6] = 100
            probabilities[9] = 200
        else
            probabilities[6] = 100
            probabilities[8] = 200
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5033) then
        probabilities[11] = 300
        probabilities[8] = 100
        probabilities[9] = 100
    elseif distanceEnemy >= 10 then
        probabilities[2] = 100
        probabilities[6] = 200
        probabilities[8] = 100
        probabilities[9] = 100
    elseif distanceEnemy >= 7 then
        probabilities[2] = 50
        probabilities[6] = 100
        probabilities[8] = 100
        probabilities[9] = 200
    elseif distanceEnemy > 3 then
        probabilities[1] = 250
        probabilities[4] = 150
        probabilities[11] = 100
    else
        probabilities[1] = 100
        probabilities[4] = 250
        probabilities[11] = 50
        probabilities[30] = 100
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 9050) then
        probabilities[9] = probabilities[9] * 1.5
        probabilities[11] = probabilities[11] * 2
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        probabilities[11] = 0
    end
    if SpaceCheck(ai, goal, 45, 2) == false and SpaceCheck(ai, goal, -45, 2) == false then
        probabilities[22] = 0
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -45, 1) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 90, 5) == false and SpaceCheck(ai, goal, -45, 5) == false then
        probabilities[31] = 0
    end
    if SpaceCheck(ai, goal, 180, 2) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 5, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3018, 5, probabilities[2], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3010, 15, probabilities[7], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3064, 15, probabilities[7], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3003, 10, probabilities[3], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3003, 8, probabilities[6], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3030, 12, probabilities[4], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3007, 12, probabilities[4], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3005, 4, probabilities[4], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3015, 5, probabilities[9], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3031, 5, probabilities[9], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3031, 5, probabilities[11], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3015, 5, probabilities[11], 1)
    probabilities[14] = SetCoolTime(ai, goal, 3045, 30, probabilities[14], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[6] = REGIST_FUNC(ai, goal, self.Act06)
    acts[7] = REGIST_FUNC(ai, goal, self.Act07)
    acts[8] = REGIST_FUNC(ai, goal, self.Act08)
    acts[9] = REGIST_FUNC(ai, goal, self.Act09)
    acts[10] = REGIST_FUNC(ai, goal, self.Act10)
    acts[11] = REGIST_FUNC(ai, goal, self.Act11)
    acts[12] = REGIST_FUNC(ai, goal, self.Act12)
    acts[14] = REGIST_FUNC(ai, goal, self.Act14)
    acts[15] = REGIST_FUNC(ai, goal, self.Act15)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[30] = REGIST_FUNC(ai, goal, self.Act30)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    acts[32] = REGIST_FUNC(ai, goal, self.Act32)
    acts[33] = REGIST_FUNC(ai, goal, self.Act33)
    acts[40] = REGIST_FUNC(ai, goal, self.Act40)
    acts[41] = REGIST_FUNC(ai, goal, self.Act41)
    acts[49] = REGIST_FUNC(ai, goal, self.Act49)
    acts[50] = REGIST_FUNC(ai, goal, self.Act50)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local stopDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 4.8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 4.2 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 2, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3001, TARGET_ENE_0, 5.8 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, ai:GetNumber(5) + 7, AI_TIMING_SET__ACTIVATE)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3063, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    end
    return 0
end

Goal.Act02 = function (ai, goal, paramTbl)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1
    local runLife = 2
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 9, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act03 = function (ai, goal, paramTbl)
    local stopDist = 10.7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10.7 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1
    local runLife = 2
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 9, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act04 = function (ai, goal, paramTbl)
    local stopDist = 2.8 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 2.8 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1
    local runLife = 2
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act05 = function (ai, goal, paramTbl)
    local stopDist = 3.3 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.3 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3008, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act06 = function (ai, goal, paramTbl)
    local stopDist = 10.7 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local canRunDist = 10.7 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 999 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3014, TARGET_ENE_0, 9999, 0):TimingSetNumber(5, ai:GetNumber(5) + 2, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 9, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act07 = function (ai, goal, paramTbl)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3010, TARGET_ENE_0, 11 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act08 = function (ai, goal, paramTbl)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local animationId = 3011
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 1, AI_TIMING_SET__ACTIVATE)
    if random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3002, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    end
    return 0
end

Goal.Act09 = function (ai, goal, paramTbl)
    local stopDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3015, TARGET_ENE_0, 4.5 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3063, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3032, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    end
    return 0
end

Goal.Act10 = function (ai, goal, paramTbl)
    local f12_local0 = 0
    local random = ai:GetRandam_Int(1, 100)
    local existMesh = ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_L, 5)
    local existMesh_2 = ai:IsExistMeshOnLine(TARGET_SELF, AI_DIR_TYPE_R, 5)
    if existMesh then
        if existMesh_2 then
            if random <= 50 then
                f12_local0 = 0
            else
                f12_local0 = 1
            end
        else
            f12_local0 = 0
        end
    elseif existMesh_2 then
        f12_local0 = 1
    else
        f12_local0 = 2
    end
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 5
    if f12_local0 == 2 then
        local stopDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
        local canRunDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
        local forceRunMinDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        local turnTime = 0
        local turnFaceAngle = 0
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3047, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    elseif f12_local0 == 0 then
        local angleThreshold = ai:GetRandam_Int(70, 90)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, 0, angleThreshold, false, true, -1)
        local stopDist = 7.8 - ai:GetMapHitRadius(TARGET_SELF)
        local canRunDist = 7.8 - ai:GetMapHitRadius(TARGET_SELF)
        local forceRunMinDist = 7.8 - ai:GetMapHitRadius(TARGET_SELF)
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        local turnTime = 0
        local turnFaceAngle = 0
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3046, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    else
        local angleThreshold = ai:GetRandam_Int(70, 90)
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, 1, angleThreshold, false, true, -1)
        local stopDist = 7.8 - ai:GetMapHitRadius(TARGET_SELF)
        local canRunDist = 7.8 - ai:GetMapHitRadius(TARGET_SELF)
        local forceRunMinDist = 7.8 - ai:GetMapHitRadius(TARGET_SELF)
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        local turnTime = 0
        local turnFaceAngle = 0
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3046, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    end
    return 0
end

Goal.Act11 = function (ai, goal, paramTbl)
    local stopDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local canRunDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local forceRunMinDist = 4.5 - ai:GetMapHitRadius(TARGET_SELF) + 1
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3031, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act12 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3018, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 9, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act13 = function (ai, goal, paramTbl)
    local stopDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3026, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 15, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act14 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3045, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act15 = function (ai, goal, paramTbl)
    local stopDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local forceRunMinDist = 999
    local runProbability = 30
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    local random = ai:GetRandam_Int(1, 100)
    if ai:HasSpecialEffectId(TARGET_ENE_0, 3506090) then
        runProbability = 100
    end
    if ai:IsFinishTimer(2) == false then
        runProbability = 100
    end
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3015, TARGET_ENE_0, 4.5 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3032, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 8, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act21 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, -1, GOAL_RESULT_Success, true)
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
    local goalLife = 2.5
    if paramTbl == nil then
        goalLife = 2.5
    else
        goalLife = paramTbl
    end
    local angleThreshold = ai:GetRandam_Int(30, 45)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, -1)
    return 0
end

Goal.Act24 = function (ai, goal, paramTbl)
    local goalLife = 3
    local turnTime = 0
    local f20_local2 = 4.5
    local random = ai:GetRandam_Int(30, 45)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
    f20_local2 = 3.5
    local f20_local4 = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f20_local4 = 0
            else
                f20_local4 = 1
            end
        else
            f20_local4 = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        f20_local4 = 1
    else
    end
    return 0
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(2, 4)
    local stopDist = ai:GetRandam_Float(1, 3)
    local guardStateId = -1
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId):SetTargetRange(0, -99, 10)
    ai:SetTimer(1, 10)
    return 0
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 2, TARGET_SELF, 0, 0, 0)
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1):SetTargetRange(0, -99, 12)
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
    return 0
end

Goal.Act30 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local f25_local2 = 0
    if SpaceCheck(ai, goal, -135, 1) == true then
        if SpaceCheck(ai, goal, 135, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f25_local2 = 0
            else
                f25_local2 = 1
            end
        else
            f25_local2 = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        f25_local2 = 1
    else
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202 + f25_local2, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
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
    return 0
end

Goal.Act32 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local turnFaceAngle = 0
    local turnTime = 0
    local number10 = ai:GetNumber(10)
    if distanceEnemy <= 10 then
        if number10 == 1 then
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3023, TARGET_ENE_0, 10 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3024, TARGET_ENE_0, 6.5 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3027, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
        else
            goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3023, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 10.7 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 3, AI_TIMING_SET__ACTIVATE)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 11, AI_TIMING_SET__ACTIVATE)
        end
    elseif number10 == 1 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3021, TARGET_ENE_0, 9 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3015, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 9, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 10.7 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 3, AI_TIMING_SET__ACTIVATE)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
    end
    return 0
end

Goal.Act33 = function (ai, goal, paramTbl)
    local turnFaceAngle = 0
    local turnTime = 0
    local number10 = ai:GetNumber(10)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3025, TARGET_ENE_0, 10.7 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 3, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 10, AI_TIMING_SET__ACTIVATE)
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife_2, TARGET_ENE_0, right, angleThreshold, true, true, -1)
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
    local canRunDist = 999
    local forceRunMinDist = 999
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
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) and self.Parry(ai, goal, 50, 0) then
        return true
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) and self.ShootReaction(ai, goal) then
        return true
    end
    if Interupt_PC_Break(ai) and distanceEnemy <= 8 then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(0) and ai:GetTimer(1) <= 17.5 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 20006, TARGET_ENE_0, 9999, 0)
        ai:DeleteObserve(0)
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 3506080 then
            ai:SetTimer(1, 20)
            ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 2)
            ai:Replanning()
            return true
        elseif interruptEffect == 3506000 then
            if ai:HasSpecialEffectId(TARGET_SELF, 200051) then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3030, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 25, AI_TIMING_SET__ACTIVATE)
                return true
            else
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3007, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 5, AI_TIMING_SET__ACTIVATE)
                return true
            end
        elseif interruptEffect == 3506082 then
            if ai:GetNumber(3) >= 5 then
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 20008, TARGET_ENE_0, 9999, 0)
                ai:DeleteObserve(0)
                return true
            else
                ai:SetNumber(3, ai:GetNumber(3) + 1)
                return false
            end
        end
    end
    if Interupt_Use_Item(ai, 4, 20) then
        if distanceEnemy <= 5 then
            ai:Replanning()
            return true
        elseif distanceEnemy <= 10.7 - ai:GetMapHitRadius(TARGET_SELF) - 1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 1, 3003, TARGET_ENE_0, 9999, 0, 0, 0, 0)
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

Goal.Parry = function (ai, goal, f34_arg2, f34_arg3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f34_local1 = GetDist_Parry(ai)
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
    if f34_arg2 == nil then
        f34_arg2 = 50
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 3506080) then
        if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 360, f34_local1) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 20007, TARGET_ENE_0, 9999, 0)
            ai:DeleteObserve(0)
            return true
        end
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, f34_local1) then
        if hasEffectCOMMON_SP_EFFECT_PC_ATTACK_RUSH then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.3, 3103, TARGET_ENE_0, 9999, 0)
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
        elseif ai:HasSpecialEffectId(TARGET_ENE_0, 109980) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SpinStep, 1, 5201, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0)
            return true
        elseif random_2 <= Get_ConsecutiveGuardCount(ai) * f34_arg2 then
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
    if ai:HasSpecialEffectId(TARGET_SELF, 3506080) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 20007, TARGET_ENE_0, 9999, 0)
        return true
    else
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3103, TARGET_ENE_0, 9999, 0):TimingSetTimer(2, 2, AI_TIMING_SET__ACTIVATE)
        return true
    end
end

Goal.Kengeki_Activate = function (self, ai, goal, f36_arg3)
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
    if kengekiEffect == 200226 then
        probabilities[9] = 200
        probabilities[10] = 100
    elseif kengekiEffect == 200210 then
        if distanceEnemy >= 4 then
            probabilities[26] = 100
        else
            probabilities[1] = 150
            probabilities[12] = 300
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy >= 4 then
            probabilities[26] = 100
        else
            probabilities[2] = 150
            probabilities[4] = 300
            probabilities[8] = 800
            probabilities[12] = 200
        end
    elseif ai:GetNumber(5) >= 25 - 3 then
        if distanceEnemy >= 4 then
            probabilities[26] = 100
        elseif kengekiEffect == 200201 or kengekiEffect == 200211 or kengekiEffect == 200216 then
            probabilities[8] = 300
            probabilities[24] = 100
        else
            probabilities[24] = 100
        end
    elseif kengekiEffect == 200200 then
        if distanceEnemy >= 4 then
            probabilities[26] = 100
        elseif ai:GetNumber(5) >= 25 then
            probabilities[1] = 200
            probabilities[3] = 100
            probabilities[26] = 100
        else
            probabilities[1] = 100
            probabilities[6] = 100
            probabilities[3] = 100
            probabilities[26] = 100
        end
    elseif kengekiEffect == 200201 then
        if distanceEnemy >= 4 then
            probabilities[26] = 100
        else
            probabilities[2] = 100
            probabilities[7] = 100
            probabilities[8] = 1500
            probabilities[26] = 100
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 4 then
            probabilities[26] = 100
        elseif ai:GetNumber(5) >= 25 then
            probabilities[1] = 200
            probabilities[6] = 200
        else
            probabilities[1] = 200
            probabilities[6] = 200
        end
    elseif kengekiEffect == 200216 then
        if distanceEnemy >= 4 then
            probabilities[26] = 100
        else
            probabilities[2] = 100
            probabilities[7] = 100
            probabilities[8] = 1500
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 200051) == false then
        probabilities[8] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3061, 2, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3066, 2, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3064, 5, probabilities[3], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3010, 5, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3068, 12, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3063, 5, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3060, 2, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3065, 2, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3069, 25, probabilities[8], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3030, 12, probabilities[12], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3007, 12, probabilities[12], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3005, 4, probabilities[12], 1)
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
    acts[12] = REGIST_FUNC(ai, goal, self.Kengeki12)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[22] = REGIST_FUNC(ai, goal, self.Act22)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.NoAction)
    acts[30] = REGIST_FUNC(ai, goal, self.Kengeki30)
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
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3064, TARGET_ENE_0, 11 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3068, TARGET_ENE_0, 6 - ai:GetMapHitRadius(TARGET_SELF), 0):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 25, AI_TIMING_SET__ACTIVATE)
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
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3069, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3090, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(5, ai:GetNumber(5) + 6, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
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

Goal.Kengeki30 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local f49_local2 = 0
    if SpaceCheck(ai, goal, -135, 1) == true then
        if SpaceCheck(ai, goal, 135, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f49_local2 = 0
            else
                f49_local2 = 1
            end
        else
            f49_local2 = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        f49_local2 = 1
    else
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5202 + f49_local2, TARGET_ENE_0, 0, AI_DIR_TYPE_B, 0):TimingSetNumber(5, 0, AI_TIMING_SET__ACTIVATE)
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

