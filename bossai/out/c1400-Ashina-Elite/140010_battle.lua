RegisterTableGoal(GOAL_Kenkaku_seigan_140010_Battle, "GOAL_Kenkaku_seigan_140010_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_Kenkaku_seigan_140010_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    ai:DeleteObserve(0)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f2_local5 = nil
    if ai:IsInsideTargetRegion(TARGET_SELF, 1112430) then
        f2_local5 = Check_ReachAttack(ai, 4.5)
    else
        f2_local5 = Check_ReachAttack(ai, 0)
    end
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local staminaRatioEnemy = ai:GetSpRate(TARGET_ENE_0)
    local f2_local9 = 0
    local eventRequest = ai:GetEventRequest()
    local f2_local11 = 0
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 109031)
    Set_ConsecutiveGuardCount_Interrupt(ai)
    if self.Kengeki_Activate(self, ai, goal) then
        return
    end
    if Common_ActivateAct(ai, goal) then
    elseif f2_local5 ~= POSSIBLE_ATTACK then
        if paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
            probabilities[27] = 100
        elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
            probabilities[27] = 100
        elseif f2_local5 == UNREACH_ATTACK then
            probabilities[27] = 100
        elseif f2_local5 == REACH_ATTACK_TARGET_HIGH_POSITION then
            if ai:IsVisibleCurrTarget() then
                probabilities[1] = 100
                probabilities[8] = 100
            else
                probabilities[27] = 100
            end
        elseif f2_local5 == REACH_ATTACK_TARGET_LOW_POSITION then
            if ai:IsVisibleCurrTarget() then
                probabilities[1] = 100
                probabilities[3] = 100
                probabilities[8] = 100
            else
                probabilities[27] = 100
            end
        else
            probabilities[27] = 100
        end
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Kankyaku then
        KankyakuAct(ai, goal)
    elseif paramDoAdmire == 1 and ai:GetTeamOrder(ORDER_TYPE_Role) == ROLE_TYPE_Torimaki then
        if TorimakiAct(ai, goal) then
            probabilities[1] = 100
            probabilities[3] = 100
        end
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 180) then
        probabilities[21] = 100
    else
        f2_local9 = 1
        if distanceEnemy >= 8 then
            probabilities[29] = 100
        elseif distanceEnemy >= 5 then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 120) then
                probabilities[4] = 30
            end
            probabilities[19] = 30
            probabilities[23] = 15
            probabilities[26] = 10
        elseif distanceEnemy > 3 then
            probabilities[19] = 30
            probabilities[18] = 10
            probabilities[23] = 20
            if 0 == 0 then
                probabilities[23] = 5
                probabilities[6] = 40
            end
            probabilities[24] = 10
            probabilities[25] = 10
            probabilities[26] = 10
            if ai:GetHpRate(TARGET_SELF) > 0.4 and ai:GetSpRate(TARGET_SELF) < 0.4 then
                probabilities[23] = 70
                probabilities[24] = 20
                probabilities[25] = 20
                probabilities[19] = 5
                probabilities[18] = 10
            end
        elseif distanceEnemy > 2 then
            probabilities[1] = 100
            probabilities[2] = 0
            probabilities[3] = 100
            probabilities[4] = 100
            if 0 == 0 then
                probabilities[23] = 5
                probabilities[6] = 100
            end
            probabilities[7] = 50
            probabilities[8] = 50
            probabilities[23] = 40
            probabilities[24] = 15
        else
            probabilities[2] = 40
            probabilities[5] = 55
            probabilities[7] = 50
            probabilities[23] = 1
            probabilities[24] = 100
            probabilities[20] = 1
            if 0 == 0 then
                probabilities[24] = 20
                probabilities[5] = 70
            end
        end
    end
    probabilities[3] = 0
    probabilities[20] = 0
    if ai:HasSpecialEffectId(TARGET_SELF, 200030) and distanceEnemy <= 1 then
        probabilities[5] = 50
        probabilities[9] = 50
    else
        probabilities[5] = 0
    end
    if staminaRatioSelf > 0.3 and staminaRatioEnemy < staminaRatioSelf then
        probabilities[24] = probabilities[24] * 0.1
        probabilities[25] = 0
    end
    if staminaRatioSelf < 0.6 then
        probabilities[6] = 0
    end
    local f2_local12 = 0
    if f2_local9 == 1 then
        if ai:GetNumber(1) == 1 and ai:HasSpecialEffectId(TARGET_ENE_0, 100358) then
            f2_local12 = 1
        elseif ai:GetNumber(1) == 2 and ai:HasSpecialEffectId(TARGET_ENE_0, 100360) then
            f2_local12 = 1
        elseif ai:GetNumber(1) == 3 and ai:HasSpecialEffectId(TARGET_ENE_0, 100361) then
            f2_local12 = 1
        elseif ai:GetNumber(1) == 4 and ai:HasSpecialEffectId(TARGET_ENE_0, 100356) then
            f2_local12 = 1
        elseif ai:GetNumber(1) == 5 and ai:HasSpecialEffectId(TARGET_ENE_0, 100357) then
            f2_local12 = 1
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5035) and f2_local12 == 1 and distanceEnemy <= 3 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[9] = 0
        probabilities[18] = 0
        probabilities[19] = 0
        probabilities[23] = 0
        probabilities[24] = 0
        probabilities[20] = 100
    end
    probabilities[3] = 0
    if SpaceCheck(ai, goal, 0, 1) == false then
        probabilities[19] = 0
    end
    if SpaceCheck(ai, goal, 90, 1.5) == false and SpaceCheck(ai, goal, -90, 1.5) == false then
        probabilities[23] = 0
    end
    if SpaceCheck(ai, goal, 180, 2) == false then
        probabilities[24] = 0
        probabilities[5] = 0
        f2_local11 = 1
    end
    if SpaceCheck(ai, goal, 180, 1) == false then
        probabilities[25] = 0
    end
    if ai:GetNumber(2) > 2 then
        ai:SetNumber(2, 0)
        probabilities[19] = 0
    end
    if ai:IsInsideTargetRegion(TARGET_SELF, 1112250) or ai:IsInsideTargetRegion(TARGET_ENE_0, 1112250) then
        probabilities[4] = 0
    end
    probabilities[1] = SetCoolTime(ai, goal, 3011, 10, probabilities[1], 1)
    probabilities[2] = SetCoolTime(ai, goal, 3015, 4, probabilities[2], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3001, 8, probabilities[3], 1)
    probabilities[3] = SetCoolTime(ai, goal, 3003, 8, probabilities[3], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3005, 8, probabilities[4], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3006, 8, probabilities[4], 1)
    probabilities[4] = SetCoolTime(ai, goal, 3073, 8, probabilities[4], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3009, 8, probabilities[5], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3000, 8, probabilities[6], 1)
    probabilities[6] = SetCoolTime(ai, goal, 3004, 8, probabilities[6], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3002, 4, probabilities[7], 1)
    probabilities[8] = SetCoolTime(ai, goal, 3011, 2, probabilities[8], 1)
    probabilities[9] = SetCoolTime(ai, goal, 3006, 6, probabilities[9], 1)
    probabilities[10] = SetCoolTime(ai, goal, 3040, 20, probabilities[10], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5201, 1, probabilities[24], 1)
    probabilities[24] = SetCoolTime(ai, goal, 5211, 1, probabilities[24], 1)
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
    acts[15] = REGIST_FUNC(ai, goal, self.Act15)
    acts[16] = REGIST_FUNC(ai, goal, self.Act16)
    acts[17] = REGIST_FUNC(ai, goal, self.Act17)
    acts[18] = REGIST_FUNC(ai, goal, self.Act18)
    acts[19] = REGIST_FUNC(ai, goal, self.Act19)
    acts[20] = REGIST_FUNC(ai, goal, self.Act20)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[28] = REGIST_FUNC(ai, goal, self.Act28)
    acts[29] = REGIST_FUNC(ai, goal, self.Act29)
    acts[30] = REGIST_FUNC(ai, goal, self.Act30)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 90
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local animationId = 3001
    if 0 == 1 then
        animationId = 3011
    end
    if ai:IsInsideTargetRegion(TARGET_SELF, 1112250) or ai:IsInsideTargetRegion(TARGET_ENE_0, 1112250) then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, 4, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3012, TARGET_ENE_0, 3, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, TARGET_ENE_0, 4, turnTime, turnFaceAngle, 0, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3012, TARGET_ENE_0, 3, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 9999, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 90
    local random = ai:GetRandam_Int(1, 100)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3015, TARGET_ENE_0, 3 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
    if random <= 80 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 2 - ai:GetMapHitRadius(TARGET_SELF), 0, 0, turnFaceAngle)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local random = ai:GetRandam_Int(1, 100)
    local animationId = 3001
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    if ai:IsInsideTargetRegion(TARGET_SELF, 1112250) or ai:IsInsideTargetRegion(TARGET_ENE_0, 1112250) then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 6, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 6, turnTime, turnFaceAngle, 0, 0)
        if staminaRatioSelf > 0.7 then
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3005, TARGET_ENE_0, 9999, 0.2, 0)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3009, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local stopDist = 5 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 5 - ai:GetMapHitRadius(TARGET_SELF) + 2
    local forceRunMinDist = 5 - ai:GetMapHitRadius(TARGET_SELF) + 3
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 2
    local runLife = 2.5
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3000, TARGET_ENE_0, 5 - ai:GetMapHitRadius(TARGET_SELF), turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3004, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3002, TARGET_ENE_0, 5, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 3, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 90
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3011, TARGET_ENE_0, 4, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3012, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act09 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 120
    local random = ai:GetRandam_Int(1, 100)
    if ai:IsInsideTargetRegion(TARGET_SELF, 1112250) or ai:IsInsideTargetRegion(TARGET_ENE_0, 1112250) then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 6, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3009, TARGET_ENE_0, 6, turnTime, turnFaceAngle, 0, 0)
        if random <= 50 then
            goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3006, TARGET_ENE_0, 6, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 5211, TARGET_ENE_0, 9999, 0, 0)
        end
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act10 = function (ai, goal, paramTbl)
    local turnTime = 0
    local animationId = 3040
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GET_WELL_SPACE_ODDS
end

Goal.Act15 = function (ai, goal, paramTbl)
    if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 20000, TARGET_LOCALPLAYER, 9999, 0, 0, 0, 0)
    else
        ai:SetEventMoveTarget(TARGET_EVENT)
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_EVENT, 3, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act16 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_EVENT, 2, TARGET_EVENT, false, -1)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3001, TARGET_EVENT, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3012, TARGET_EVENT, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_EVENT, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_EVENT, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act17 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_EVENT, 2, TARGET_EVENT, false, -1)
    goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, 3015, TARGET_EVENT, 9999, 0, 0, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_EVENT, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_EVENT, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act18 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 3
    local goalLife = 4.5
    local guardStateId = -1
    if 0 == 1 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, true, guardStateId)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act19 = function (ai, goal, paramTbl)
    local goalLife = 3
    local turnTime = 0
    local animationId = 5200
    ai:SetNumber(2, ai:GetNumber(2) + 1)
    goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife, animationId, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act20 = function (ai, goal, paramTbl)
    local goalLife = ai:GetRandam_Float(0.3, 1.2)
    goal:AddSubGoal(GOAL_COMMON_Guard, goalLife, 9910, TARGET_ENE_0, false, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act21 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f19_local3 = 20
    local guardStateId = -1
    if 0 == 1 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, guardStateId, GOAL_RESULT_Success, true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f20_local2 = 20
    local random = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    local goalLife = ai:GetRandam_Float(0.6, 2)
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local right = 0
    if SpaceCheck(ai, goal, -90, 1.5) == true then
        if SpaceCheck(ai, goal, 90, 1.5) == true then
            if random <= 50 then
                if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_R, 180, 999) then
                    right = 1
                else
                    right = 0
                end
            elseif ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_L, 180, 999) then
                right = 0
            else
                right = 1
            end
        else
            right = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1.5) == true then
        right = 1
    else
    end
    ai:SetNumber(10, right)
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act24 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = ai:GetRandam_Int(1, 3)
    local turnTime = 0
    local animationId = 5201
    if SpaceCheck(ai, goal, 180, 2) ~= true or SpaceCheck(ai, goal, 180, 4.5) ~= true or distanceEnemy > 2 then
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
    local goalLife = ai:GetRandam_Float(0.8, 3)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f22_local3 = 20
    local guardStateId = -1
    if 0 == 1 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, 5, TARGET_ENE_0, true, guardStateId)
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
    local f24_local2 = SpaceCheck_SidewayMove(ai, goal, 1)
    if f24_local2 == 0 then
        right = 0
    elseif f24_local2 == 1 then
        right = 1
    elseif f24_local2 == 2 then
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
    local right = ai:GetRandam_Int(0, 1)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f25_local6 = 20
    local guardStateId = -1
    if 0 == 1 then
        guardStateId = 9910
    end
    if distanceEnemy <= 3 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    elseif distanceEnemy <= 8 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 3, TARGET_SELF, true, guardStateId)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act29 = function (ai, goal, paramTbl)
    local goalLife = 2
    local guardStateId = -1
    if 0 == 1 then
        guardStateId = 9910
    end
    ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 4.5)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, 1.9, TARGET_SELF, true, guardStateId)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
    local goalLife = 3.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local right = 0
    local guardStateId = -1
    if 0 == 1 then
        guardStateId = 9910
    end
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
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return Common_Parry(ai, goal, 100, 0, 0, 3103)
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) then
        return self.ShootReaction(ai, goal)
    end
    return false
end

Goal.Damaged = function (ai, goal, f29_arg2)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local guardStateId = -1
    local goalLife = 1
    local goalLife_2 = 1
    local right = 0
    local angleThreshold = 0
    local turnTime = 0
    if ai:HasSpecialEffectId(TARGET_ENE_0, 100356) then
        ai:SetNumber(1, 0)
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 100357) then
        ai:SetNumber(1, 1)
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 100358) then
        ai:SetNumber(1, 2)
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 100360) then
        ai:SetNumber(1, 3)
    elseif ai:HasSpecialEffectId(TARGET_ENE_0, 100361) then
        ai:SetNumber(1, 4)
    end
    guardStateId = 9910
    if random <= 70 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
        return true
    end
    if random_2 <= 33 then
        if SpaceCheck(ai, goal, 180, 1) == true then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 1.5, TARGET_ENE_0, 9999, TARGET_ENE_0, true, guardStateId):SetTargetRange(0, -99, 10)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
            return true
        end
    elseif SpaceCheck(ai, goal, 180, 2) == true then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_SpinStep, goalLife_2, 5201, TARGET_ENE_0, turnTime, AI_DIR_TYPE_B, 0)
        return true
    else
        return false
    end
    return false
end

Goal.ShootReaction = function (ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:HasSpecialEffectId(TARGET_SELF, 5026) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3102, TARGET_ENE_0, 9999, 0)
        return true
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200030) then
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
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200031) and ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_F, 90, 999) then
        if distanceEnemy <= 30 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3011, TARGET_ENE_0, 9999, 0)
            return true
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 0.3, TARGET_SELF, 0, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3011, TARGET_ENE_0, 9999, 0)
            return true
        end
    end
    return false
end

Goal.InObserveArea_Action = function (ai, goal)
    local f31_local0 = 0
    local f31_local1 = 0
    if ai:HasSpecialEffectId(TARGET_SELF, 200031) and ai:IsInsideObserve(0) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 5, 3010, TARGET_ENE_0, 9999, 0, 0)
        ai:DeleteObserve(0)
        return true
    end
    return false
end

Goal.Kengeki_Activate = function (self, ai, goal, f32_arg3)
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
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    if kengekiEffect == 200200 then
        if distanceEnemy >= 2.5 then
            probabilities[50] = 100
        else
            probabilities[3] = 100
            probabilities[1] = 100
        end
    elseif kengekiEffect == 200201 then
        if distanceEnemy >= 2.5 then
            probabilities[50] = 100
        else
            probabilities[6] = 100
            probabilities[4] = 100
        end
    elseif kengekiEffect == 200205 then
        if distanceEnemy >= 2.5 then
            probabilities[50] = 100
        else
            probabilities[3] = 100
            probabilities[2] = 100
        end
    elseif kengekiEffect == 200206 then
        if distanceEnemy >= 2.5 then
            probabilities[50] = 100
        else
            probabilities[6] = 100
            probabilities[4] = 100
        end
    elseif kengekiEffect == 200210 then
        if distanceEnemy >= 2.5 then
            probabilities[50] = 100
        else
            probabilities[4] = 10
            probabilities[9] = 200
        end
    elseif kengekiEffect == 200211 then
        if distanceEnemy >= 2.5 then
            probabilities[50] = 100
        else
            probabilities[11] = 100
            probabilities[12] = 200
        end
    elseif kengekiEffect == 200215 then
        if distanceEnemy >= 2 then
            probabilities[50] = 100
        else
            probabilities[7] = 100
            probabilities[8] = 100
        end
    elseif kengekiEffect == 200216 then
        if distanceEnemy >= 2 then
            probabilities[50] = 100
        else
            probabilities[10] = 100
            probabilities[13] = 100
        end
    else
        probabilities[50] = 100
    end
    if staminaRatioSelf < 50 then
        probabilities[9] = probabilities[9] * 2
        probabilities[12] = probabilities[12] * 2
        probabilities[13] = probabilities[13] * 2
    end
    if SpaceCheck(ai, goal, -180, 2) == false then
        probabilities[13] = 0
    end
    if (kengekiEffect == 200200 or kengekiEffect == 200201 or kengekiEffect == 200205 or kengekiEffect == 200206) and staminaRatioSelf <= 0.25 and SpaceCheck(ai, goal, -180, 2) == true then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[24] = 100
    end
    if ai:IsInsideTargetRegion(TARGET_SELF, 1112250) or ai:IsInsideTargetRegion(TARGET_ENE_0, 1112250) then
        probabilities[9] = 0
        probabilities[13] = 0
    end
    probabilities[13] = SetCoolTime(ai, goal, 3006, 10, probabilities[13], 1)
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
    acts[13] = REGIST_FUNC(ai, goal, self.Kengeki13)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[23] = REGIST_FUNC(ai, goal, self.Act23)
    acts[24] = REGIST_FUNC(ai, goal, self.Act24)
    acts[25] = REGIST_FUNC(ai, goal, self.Act25)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3050, TARGET_ENE_0, 3.5 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(0, ai:GetNumber(0) + 1, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3051, TARGET_ENE_0, 3 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3016, TARGET_ENE_0, 2 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(0, 0)
end

Goal.Kengeki03 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3060, TARGET_ENE_0, 3.5 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3012, TARGET_ENE_0, 3.5 - ai:GetMapHitRadius(TARGET_SELF), 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(0, 0)
end

Goal.Kengeki04 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3056, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki05 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 1, 3057, TARGET_ENE_0, 3, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 3, 0, 0)
end

Goal.Kengeki06 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3065, TARGET_ENE_0, 4, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3012, TARGET_ENE_0, 3, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3013, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3014, TARGET_ENE_0, 9999, 0, 0)
    ai:SetNumber(0, 0)
end

Goal.Kengeki07 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3071, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(0, ai:GetNumber(0) + 1, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki08 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3072, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki09 = function (ai, goal, paramTbl)
    ai:SetNumber(1, 0)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3073, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki10 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3078, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(0, ai:GetNumber(0) + 1, AI_TIMING_SET__ACTIVATE)
end

Goal.Kengeki11 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    goal:ClearSubGoal()
    if ai:IsInsideTargetRegion(TARGET_SELF, 1112250) or ai:IsInsideTargetRegion(TARGET_ENE_0, 1112250) then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3076, TARGET_ENE_0, 6, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3076, TARGET_ENE_0, 6, 0)
        if random <= 80 then
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3079, TARGET_ENE_0, 9999, 0, 0)
        end
    end
end

Goal.Kengeki12 = function (ai, goal, paramTbl)
    local random = ai:GetRandam_Int(1, 100)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    goal:ClearSubGoal()
    if random <= 85 then
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3077, TARGET_ENE_0, 9999, 0)
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3017, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(0, ai:GetNumber(0) + 1, AI_TIMING_SET__ACTIVATE)
    else
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3077, TARGET_ENE_0, 9999, 0, 0):TimingSetNumber(0, ai:GetNumber(0) + 1, AI_TIMING_SET__ACTIVATE)
    end
end

Goal.Kengeki13 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f45_local1 = 3
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3008, TARGET_ENE_0, 9999, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3006, TARGET_ENE_0, 9999, 0, 0)
    return GETWELLSPACE_ODDS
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

