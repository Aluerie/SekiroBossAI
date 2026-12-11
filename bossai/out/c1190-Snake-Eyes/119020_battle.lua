RegisterTableGoal(GOAL_Taniteki_Shotgun_119020_Battle, "GOAL_Taniteki_Shotgun_119020_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Taniteki_Shotgun_119020_Battle, true)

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
    local f2_local7 = Check_ReachAttack(ai, 0)
    local eventRequest = ai:GetEventRequest()
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5030)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if Common_ActivateAct(ai, goal) then
    elseif f2_local7 ~= POSSIBLE_ATTACK then
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            probabilities[27] = 100
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            probabilities[27] = 100
        elseif f2_local7 == UNREACH_ATTACK then
            probabilities[27] = 150
        elseif f2_local7 == REACH_ATTACK_TARGET_HIGH_POSITION then
            probabilities[1] = 100
            probabilities[27] = 100
        elseif f2_local7 == REACH_ATTACK_TARGET_LOW_POSITION then
            probabilities[1] = 100
            probabilities[27] = 100
        else
            probabilities[27] = 100
        end
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        KankyakuAct(ai, goal)
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        TorimakiAct(ai, goal, -1, 0)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[21] = 100
    elseif ai:GetNumber(1) >= 3 then
        probabilities[11] = 100
    elseif distanceEnemy >= 20 then
        probabilities[1] = 70
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[23] = 1
        probabilities[28] = 1
    elseif distanceEnemy >= 15 then
        probabilities[1] = 50
        probabilities[2] = 30
        probabilities[3] = 30
        probabilities[4] = 30
        probabilities[6] = 10
        probabilities[7] = 0
        probabilities[8] = 60
        probabilities[23] = 30
    elseif distanceEnemy > 5 then
        probabilities[1] = 50
        probabilities[2] = 30
        probabilities[3] = 30
        probabilities[4] = 30
        probabilities[6] = 10
        probabilities[7] = 30
        probabilities[8] = 100
        probabilities[23] = 1
    elseif distanceEnemy > 3 then
        probabilities[1] = 10
        probabilities[2] = 0
        probabilities[3] = 20
        probabilities[4] = 20
        probabilities[6] = 0
        probabilities[7] = 100
        probabilities[8] = 0
        probabilities[10] = 0
        probabilities[25] = 10
    else
        probabilities[1] = 10
        probabilities[2] = 0
        probabilities[3] = 10
        probabilities[4] = 10
        probabilities[6] = 0
        probabilities[7] = 100
        probabilities[8] = 0
        probabilities[10] = 200
        probabilities[25] = 10
    end
    if SpaceCheck(ai, goal, 0, 4) == false then
        probabilities[2] = 1
    end
    if SpaceCheck(ai, goal, 45, 4) == false then
        probabilities[4] = 1
    end
    if SpaceCheck(ai, goal, -45, 4) == false then
        probabilities[3] = 1
    end
    if SpaceCheck(ai, goal, 180, 4) == false then
        probabilities[7] = 1
    end
    if distanceEnemy < 5 - ai:GetMapHitRadius(TARGET_SELF) then
        probabilities[2] = 1
    end
    if distanceEnemy < 2 - ai:GetMapHitRadius(TARGET_SELF) then
        probabilities[8] = 1
    end
    if ai:IsFinishTimer(1) == true then
        ai:SetNumber(0, 0)
    end
    if SpaceCheck(ai, goal, 90, 1) == false and SpaceCheck(ai, goal, -45, 1) == false then
        probabilities[23] = 0
        probabilities[8] = 0
    end
    if SpaceCheck(ai, goal, 180, 2) == false then
        probabilities[24] = 0
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3000, 2, probabilities[1], 1)
    probabilities[1] = SetCoolTime(ai, goal, 3004, 2, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3001, 10, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3002, 6, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3003, 6, probabilities[4], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3005, 10, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3006, 8, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3007, 5, probabilities[8], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3008, 5, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3010, 5, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3011, 5, probabilities[10], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5201, 3, probabilities[24], 1)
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
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[30] = REGIST_FUNC(ai, goal, self.Act30)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 15 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 15 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 15 - ai:GetMapHitRadius(TARGET_SELF) + 25
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 10
    local animationId = 3000
    local animationId_2 = 3004
    local turnTime = 0
    local turnFaceAngle = 0
    if stopDist < distanceEnemy then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId_2, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 10 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 10 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if stopDist < distanceEnemy then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3001
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if stopDist < distanceEnemy then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3002
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 7 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1.5
    local runLife = 3
    if stopDist < distanceEnemy then
        Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    end
    local animationId = 3003
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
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
    local animationId = 3006
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local f9_local2 = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
                f9_local2 = 0
            else
                f9_local2 = 1
            end
        else
            f9_local2 = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        f9_local2 = 1
    else
        f9_local2 = 1
    end
    local random_2 = ai:GetRandam_Float(1, 3.5)
    local random_3 = ai:GetRandam_Int(30, 45)
    if f9_local2 == 0 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3022, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3008, TARGET_ENE_0, 9999, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3023, TARGET_ENE_0, 9999, TurnTime, FrontAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3007, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act11 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    ai:SetNumber(1, 0)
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
    local f14_local2 = 20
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
    ai:SetNumber(NUMBER_SIDEWAY_DIRECTION, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId):TmiingSetTimer(2, 4, UPDATE_SUCCESS)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 3
    local turnTime = 0
    local f15_local3 = 5201
    if SpaceCheck(ai, goal, 180, 2) == true then
        if SpaceCheck(ai, goal, 180, 4) ~= true or distanceEnemy > 4 then
        else
            f15_local3 = 5211
            if false then
            end
        end
    else
        GetWellSpace_Odds = 100
        return GetWellSpace_Odds
    end
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act25 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(0.5, 2)
    local stopDist = ai:GetRandam_Float(2, 5)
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
    local random = ai:GetRandam_Int(1, 100)
    if YousumiAct_SubGoal(ai, goal, true, 60, 30) == false then
        GetWellSpace_Odds = 0
        return GetWellSpace_Odds
    end
    local right = 0
    local f18_local2 = SpaceCheck_SidewayMove(ai, goal, 1)
    if f18_local2 == 0 then
        right = 0
    elseif f18_local2 == 1 then
        right = 1
    elseif f18_local2 == 2 then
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

Goal.Act30 = function (ai, goal, paramTbl)
    local goalLife = 3.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, -1)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return Common_Parry(ai, goal, 50, 0)
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) then
        return self.ShootReaction(ai, goal)
    end
    if ai:IsInterupt(INTERUPT_Damaged) then
        return self.Damaged(ai, goal)
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and interruptEffect == 5030 then
        ai:SetNumber(1, ai:GetNumber(1) + 1)
        return true
    end
    return false
end

Goal.Damaged = function (ai, goal, f22_arg2)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local random = ai:GetRandam_Int(1, 100)
    local f22_local4 = 0
    if random <= 33 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, StepLife, 5201, TARGET_ENE_0, TurnTime, AI_DIR_TYPE_B, 0):TimingSetTimer(3, 6, UPDATE_SUCCESS)
        return true
    elseif random <= 67 then
    end
    return false
end

Goal.ShootReaction = function (ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 20, 999) then
        if distanceEnemy <= 30 then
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
    return false
end

Goal.Kengeki_Activate = function (self, ai, goal, f24_arg3)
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
    if kengekiEffect == 200210 then
        if distanceEnemy <= 0.2 then
            probabilities[7] = 100
        elseif SpaceCheck(ai, goal, 180, 4) == false then
            probabilities[8] = 100
            probabilities[9] = 100
        else
            probabilities[7] = 100
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy <= 0.2 then
            probabilities[7] = 100
        elseif SpaceCheck(ai, goal, 180, 4) == false then
            probabilities[8] = 100
            probabilities[9] = 100
        else
            probabilities[7] = 100
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy <= 0.2 then
            probabilities[7] = 100
        elseif SpaceCheck(ai, goal, 180, 4) == false then
            probabilities[8] = 100
            probabilities[9] = 100
        else
            probabilities[7] = 100
        end
    elseif kengekiEffect == 200216 then
        if distanceEnemy <= 0.2 then
            probabilities[7] = 100
        elseif SpaceCheck(ai, goal, 180, 4) == false then
            probabilities[8] = 100
            probabilities[9] = 100
        else
            probabilities[7] = 100
        end
    end
    if SpaceCheck(ai, goal, 45, 4) == false then
        probabilities[4] = 0
    end
    if SpaceCheck(ai, goal, -45, 4) == false then
        probabilities[3] = 0
    end
    if SpaceCheck(ai, goal, 180, 4) == false then
        probabilities[7] = 0
    end
    if SpaceCheck(ai, goal, 180, 2) == false then
        probabilities[24] = 0
    end
    if distanceEnemy >= 5 then
        probabilities[8] = 0
        probabilities[9] = 0
    end
    probabilities[5] = SetCoolTime(ai, goal, 3002, 20, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3003, 20, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3006, 20, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3010, 5, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3011, 5, probabilities[9], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5201, 8, probabilities[24], 1)
    acts[5] = REGIST_FUNC(ai, goal, self.Kengeki05)
    acts[6] = REGIST_FUNC(ai, goal, self.Kengeki06)
    acts[7] = REGIST_FUNC(ai, goal, self.Kengeki07)
    acts[8] = REGIST_FUNC(ai, goal, self.Kengeki08)
    acts[9] = REGIST_FUNC(ai, goal, self.Kengeki09)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    local animationId = 3003
    local turnTime = 0
    local turnFaceAngle = 0
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    local animationId = 3002
    local turnTime = 0
    local turnFaceAngle = 0
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3006, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3010, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3011, TARGET_ENE_0, 9999, 0, 0)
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

