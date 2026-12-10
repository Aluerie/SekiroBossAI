RegisterTableGoal(GOAL_EnemyDeriveAttack, "GOAL_EnemyDeriveAttack")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyDeriveAttack)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyDeriveAttack, true)
Goal.Update = Update_FinishOnNoSubGoal

Goal.Activate = function (self, ai, goal)
    local f1_local0 = goal:GetParam(4)
    for f1_local1 = 0, 15, 1 do
        ai:SetStringIndexedArray("DeriveAttackMemory", f1_local1, 9999999)
    end
    goal:AddSubGoal(GOAL_EnemyDeriveAttackMain, goal:GetLife(), goal:GetParam(0), goal:GetParam(1), goal:GetParam(2), goal:GetParam(3), 1, f1_local0)

end

RegisterTableGoal(GOAL_EnemyDeriveAttackMain, "GOAL_EnemyDeriveAttackMain")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyDeriveAttackMain)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyDeriveAttackMain, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackMain, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackMain, 1, "?U??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackMain, 2, "?h???m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackMain, 3, "???i??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackMain, 4, "????i??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackMain, 5, "?????U?????o???????", 0)

Goal.Activate = function (self, ai, goal)
    local distTarget = goal:GetParam(0)
    local f2_local1 = goal:GetParam(1)
    local f2_local2 = goal:GetParam(2)
    local f2_local3 = goal:GetParam(3)
    local f2_local4 = goal:GetParam(4)
    if f2_local3 <= 0 or f2_local4 > 16 then
        return
    end
    local f2_local5 = goal:GetParam(5)
    if f2_local5 == false then
        ai:SetStringIndexedArray("DeriveAttackMemory", 0 + f2_local4 - 1, f2_local1)
    end
    local distance = ai:GetDist(distTarget)
    if f2_local1 <= 0 then
        return
    end
    if distance < ai:GetAIAttackParam(f2_local1, AI_ATTACK_PARAM_TYPE__MIN_OPTIMAL_DISTANCE) or ai:GetAIAttackParam(f2_local1, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE) < distance then
        return
    end
    local f2_local7 = 0
    goal:SetNumber(2, 0)
    if ai:GetRandam_Float(0, 100) < f2_local2 then
        f2_local7 = 1
        goal:SetNumber(2, 1)
    end
    if f2_local1 == 7008 then
        goal:AddSubGoal(GOAL_EnemyStepFront, goal:GetLife(), distTarget, 6.5)
    elseif ai:GetAIAttackParam(f2_local1, AI_ATTACK_PARAM_TYPE__IS_FIRST_ATTACK) == 1 then
        if f2_local7 == 1 then
            goal:AddSubGoal(GOAL_EnemyTunableComboAttack, goal:GetLife(), distTarget, f2_local1)
        else
            goal:AddSubGoal(GOAL_EnemyTunableAttack, goal:GetLife(), distTarget, f2_local1)
        end
    elseif f2_local7 == 1 then
        goal:AddSubGoal(GOAL_EnemyComboRepeat, goal:GetLife(), distTarget, f2_local1)
    else
        goal:AddSubGoal(GOAL_EnemyComboFinal, goal:GetLife(), distTarget, f2_local1)
    end
    goal:SetNumber(0, 0)
end

Goal.Update = function (self, ai, goal)
    local f3_local0 = nil
    if goal:GetNumber(2) == 1 then
        if goal:GetNumber(0) == 0 and ai:IsEnableComboAttack() then
            goal:SetNumber(0, 1)
            goal:SetNumber(1, 1)
            f3_local0 = SelectDeriveAttack(self, ai, goal, goal:GetParam(1), goal:GetParam(0), 0)
            if f3_local0 ~= 9999999 and ai:GetAIAttackParam(f3_local0, AI_ATTACK_PARAM_TYPE__IS_FIRST_ATTACK) == 0 then
                goal:AddSubGoal(GOAL_EnemyDeriveAttackMain, goal:GetLife(), goal:GetParam(0), f3_local0, goal:GetParam(2), goal:GetParam(3) - 1, goal:GetParam(4) + 1)
            else
                goal:AddSubGoal(GOAL_EnemyDeriveAttackSub, goal:GetLife(), goal:GetParam(0), goal:GetParam(1), goal:GetParam(2), goal:GetParam(3) - 1, goal:GetParam(4) + 1)
            end
        end
        if goal:GetNumber(1) == 0 and ai:IsEnableCancelAttack() then
            goal:SetNumber(1, 1)
            goal:SetNumber(0, 1)
            goal:AddSubGoal(GOAL_EnemyDeriveAttackSub, goal:GetLife(), goal:GetParam(0), goal:GetParam(1), goal:GetParam(2), goal:GetParam(3) - 1, goal:GetParam(4) + 1)
        end
    end
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyDeriveAttackSub, "GOAL_EnemyDeriveAttackSub")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyDeriveAttackSub, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackSub, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackSub, 1, "?U??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackSub, 2, "?h???m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyDeriveAttackSub, 3, "???i??", 0)

Goal.Activate = function (self, ai, goal)
    local f4_local0 = SelectDeriveAttack(self, ai, goal, goal:GetParam(1), goal:GetParam(0), 1)
    if f4_local0 ~= 9999999 then
        goal:AddSubGoal(GOAL_EnemyDeriveAttackMain, goal:GetLife(), goal:GetParam(0), f4_local0, goal:GetParam(2), goal:GetParam(3), goal:GetParam(4))
    end
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        ai:TurnTo(TARGET_SELF)
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyDeriveAttackDummy, "GOAL_EnemyDeriveAttackDummy")
Goal.Update = GOAL_EnemyDeriveAttackDummy

Goal.Activate = function (self, ai, goal)
end

