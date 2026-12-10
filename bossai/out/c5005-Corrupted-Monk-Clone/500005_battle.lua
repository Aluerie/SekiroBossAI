RegisterTableGoal(GOAL_HakaisouPhantom500005_Battle, "HakaisouPhantom500005_Battle")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_HakaisouPhantom500005_Battle, true)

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
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local eventRequest = ai:GetEventRequest()
    local eventRequest_2 = ai:GetEventRequest(1)
    ai:DeleteObserve(1)
    ai:SetNumber(11, 0)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5026)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    if eventRequest_2 == 0 then
        probabilities[40] = 100
    elseif eventRequest == 10 and (ai:IsInsideTargetRegion(TARGET_ENE_0, 9622850) == true or ai:IsInsideTargetRegion(TARGET_ENE_0, 2502853) == true or ai:IsInsideTargetRegion(TARGET_ENE_0, 2512853) == true) then
        probabilities[10] = 10
        probabilities[11] = 10
        probabilities[12] = 10
        probabilities[13] = 10
    elseif eventRequest_2 == 10 then
        probabilities[1] = 0
        probabilities[4] = 0
        probabilities[5] = 0
        probabilities[8] = 0
        probabilities[9] = 100
    elseif eventRequest_2 == 20 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[5] = 0
        probabilities[8] = 100
        probabilities[9] = 0
    elseif eventRequest_2 == 30 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[3] = 0
        probabilities[4] = 0
        probabilities[5] = 100
    elseif eventRequest_2 == 40 then
        probabilities[6] = 100
    elseif eventRequest_2 == 50 then
        probabilities[7] = 100
    else
        probabilities[2] = 100
    end
    acts[1] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act01)
    acts[2] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act02)
    acts[3] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act03)
    acts[4] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act04)
    acts[5] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act05)
    acts[6] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act06)
    acts[7] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act07)
    acts[8] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act08)
    acts[9] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act09)
    acts[10] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act10)
    acts[11] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act11)
    acts[12] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act12)
    acts[13] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act13)
    acts[40] = REGIST_FUNC(ai, goal, HakaisouPhantom500005_Act40)
    local actAfter = REGIST_FUNC(ai, goal, HakaisouPhantom500005_ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

function HakaisouPhantom500005_Act01(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 17.9 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3001
    local successDist = 17.9 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 360, 5)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act02(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3003
    local successDist = 5.6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act03(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3013
    local successDist = 3.5 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act04(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF) - 1
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3022
    local successDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act05(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3023
    local successDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act06(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 4 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 3
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3035
    local animationId_2 = 3036
    local animationId_3 = 3037
    local successDist = 9999
    local successDist_2 = 9999
    local successDist_3 = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 15, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, animationId_2, TARGET_ENE_0, successDist_2, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, 10, animationId_2, TARGET_ENE_0, successDist_2, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, TARGET_ENE_0, successDist_3, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 14.5 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 3
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3038
    local successDist = 9999
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act08(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 7 - ai:GetMapHitRadius(TARGET_SELF) - 2.5
    local walk = false
    local goalLife = 1
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    local animationId = 3006
    local successDist = 7 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act09(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 9 - ai:GetMapHitRadius(TARGET_SELF) - 2.5
    local walk = false
    local goalLife = 1
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    local animationId = 3011
    local successDist = 9 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act10(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3023
    local successDist = 11 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act11(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 6 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3024
    local successDist = 6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act12(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 6 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3025
    local successDist = 6 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act13(ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local walk = false
    local goalLife = 1
    if stopDist < distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, walk, -1)
    end
    local animationId = 3026
    local successDist = 12 - ai:GetMapHitRadius(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, successDist, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_Act40(ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 1, TARGET_ENE_0, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

function HakaisouPhantom500005_ActAfter_AdjustSpace(ai, goal, paramTbl)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, 3021, TARGET_ENE_0, 999, 0, 0)
        ai:DeleteObserve(1)
        return true
    end
    return false
end

