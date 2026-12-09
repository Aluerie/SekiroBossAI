RegisterTableGoal(GOAL_Fukuro_506300_Battle, "GOAL_Fukuro_506300_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Fukuro_506300_Battle, true)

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
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3507000)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3507001)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3507002)
    local eventRequest = ai:GetEventRequest()
    local eventRequest_2 = ai:GetEventRequest(1)
    if eventRequest_2 == 20 then
        probabilities[20] = 100
    elseif eventRequest == 10 then
        if ai:GetNumber(15) == 1 then
            probabilities[11] = 100
        elseif distanceEnemy >= 12 then
            probabilities[5] = 50
            probabilities[7] = 0
            probabilities[8] = 100
            probabilities[9] = 100
            probabilities[12] = 0
        elseif distanceEnemy >= 8 then
            probabilities[5] = 100
            probabilities[7] = 0
            probabilities[8] = 100
            probabilities[9] = 100
            probabilities[12] = 200
        elseif distanceEnemy >= 4 then
            probabilities[5] = 50
            probabilities[7] = 100
            probabilities[8] = 0
            probabilities[9] = 0
            probabilities[12] = 200
        else
            probabilities[5] = 50
            probabilities[7] = 100
            probabilities[8] = 0
            probabilities[9] = 0
            probabilities[12] = 0
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3507010) then
        probabilities[10] = 500
    else
        probabilities[10] = 100
        probabilities[31] = 100
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 10, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3001, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3002, 10, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3004, 10, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3009, 10, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3005, 10, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3003, 10, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3006, 10, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3007, 10, probabilities[9], 1)
    probabilities[11] = SetCoolTime(ai, goal, 3020, 10, probabilities[11], 1)
    probabilities[12] = SetCoolTime(ai, goal, 3021, 10, probabilities[12], 1)
    probabilities[13] = SetCoolTime(ai, goal, 3022, 10, probabilities[13], 1)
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
    acts[20] = REGIST_FUNC(ai, goal, self.Act20)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3000, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act02 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3001, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act03 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3002, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act04 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act05 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:GetNumber(1) == 1 then
        if ai:GetNumber(0) == 1 then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        else
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        end
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL):TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act06 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act07 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:GetNumber(1) == 1 then
        if ai:GetNumber(0) == 1 then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        else
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        end
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3003, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act08 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:GetNumber(1) == 1 then
        if ai:GetNumber(0) == 1 then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        else
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        end
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL):TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act09 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:GetNumber(1) == 1 then
        if ai:GetNumber(0) == 1 then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        else
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        end
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL):TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act10 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(1, 2)
    local number0 = ai:GetNumber(0)
    if ai:HasSpecialEffectId(TARGET_SELF, 3507010) then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, frontAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.1, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 5)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife, TARGET_ENE_0, 1, TARGET_SELF, false, -1, AI_DIR_TYPE_ToL, 20):TimingSetNumber(0, 2, AI_TIMING_SET__ACTIVATE)
    elseif number0 == 1 then
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.1, TARGET_SELF, 2, TARGET_SELF, true, -1, AI_DIR_TYPE_F, 5)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife, TARGET_ENE_0, 1, TARGET_SELF, true, -1, AI_DIR_TYPE_ToR, 20):TimingSetNumber(0, 1, AI_TIMING_SET__ACTIVATE)
    elseif number0 == 2 then
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.1, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 5)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife, TARGET_ENE_0, 1, TARGET_SELF, false, -1, AI_DIR_TYPE_ToL, 20):TimingSetNumber(0, 2, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.1, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 5)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3046, TARGET_ENE_0, 9999, turnTime, frontAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, goalLife, TARGET_ENE_0, 1, TARGET_SELF, false, -1, AI_DIR_TYPE_ToL, 20):TimingSetNumber(0, 2, AI_TIMING_SET__ACTIVATE)
    end
    return 0
end

Goal.Act11 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act12 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:GetNumber(1) == 1 then
        if ai:GetNumber(0) == 1 then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        else
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 0, AI_TIMING_SET__ACTIVATE)
        end
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3021, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL):TimingSetNumber(1, 1, AI_TIMING_SET__ACTIVATE)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act13 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act14 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3024, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3040, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    return 0
end

Goal.Act15 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local number0 = ai:GetNumber(0)
    if number0 == 2 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3044, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    elseif number0 == 0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3045, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3047, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act16 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local number0 = ai:GetNumber(0)
    if number0 == 1 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3043, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    elseif number0 == 0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3046, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3048, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):TimingSetNumber(0, 2, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act20 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20000, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    if ai:GetNumber(9) == 0 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    elseif random <= 50 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3004, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    end
    return 0
end

Goal.Act21 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20000, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 9999, 0, 0, 0, 0):TimingSetNumber(9, 1, AI_TIMING_SET__ACTIVATE)
    return 0
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
    return 0
end

Goal.Act31 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local number0 = ai:GetNumber(0)
    local stopDist = 7.5
    if number0 == 1 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3043, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 10)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 1, TARGET_ENE_0, 1, TARGET_SELF, false, -1, AI_DIR_TYPE_ToL, 20)
        ai:SetNumber(0, 2)
    elseif number0 == 2 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3044, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_SELF, 2, TARGET_SELF, true, -1, AI_DIR_TYPE_F, 10)
        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 1, TARGET_ENE_0, 1, TARGET_SELF, true, -1, AI_DIR_TYPE_ToR, 20)
        ai:SetNumber(0, 1)
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
    end
    return 0
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_EventRequest) then
        local eventRequest = ai:GetEventRequest()
        if eventRequest == 10 or eventRequest == 20 then
            ai:Replanning()
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        local random = ai:GetRandam_Int(1, 100)
        local distanceEnemy = ai:GetDist(TARGET_ENE_0)
        if interruptEffect == 3507002 then
            ai:SetEventFlag(11005933, true)
            return false
        elseif interruptEffect == 3507000 then
            if random <= 50 then
                ai:SetEventFlag(11005933, true)
            end
            return false
        elseif interruptEffect == 3507001 then
            if distanceEnemy <= 15 and random <= 50 then
                ai:SetEventFlag(11005933, true)
            end
            return false
        end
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

