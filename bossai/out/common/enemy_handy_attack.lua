RegisterTableGoal(GOAL_EnemyHandyAttack, "GOAL_EnemyHandyAttack")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyHandyAttack)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyHandyAttack, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 0, "???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 1, "?`?F?C????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 2, "?U??1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 3, "?U??2", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 4, "?U??3", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 5, "?U??4", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 6, "?U??5", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 7, "?U??6", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 8, "?m??1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 9, "?m??2", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 10, "?m??3", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 11, "?m??4", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyHandyAttack, 12, "?m??5", 0)

Goal.Activate = function (self, ai, goal)
    local f1_local0 = goal:GetParam(2)
    if f1_local0 == nil or f1_local0 <= 0 then
        print("[HANDY ATTACK]" .. "?I??")
        return
    end
    local f1_local1 = goal:GetParam(3)
    local f1_local2 = goal:GetParam(8)
    local distTarget = goal:GetParam(0)
    local distance = ai:GetDist(distTarget)
    local f1_local5 = 0
    if ai:GetRandam_Float(0.1, 100) < f1_local2 then
        f1_local5 = 1
    else
        print("[HANDY ATTACK]" .. f1_local0 .. "?F???I????????U?????q?????")
    end
    if f1_local0 == 7008 then
        goal:AddSubGoal(GOAL_EnemyStepFront, goal:GetLife(), distTarget, ai:GetAIAttackParam(7008, AI_ATTACK_PARAM_TYPE__MIN_ARRIVE_DISTANCE))
    elseif f1_local0 == 7003 then
        goal:AddSubGoal(GOAL_EnemyStepLR, goal:GetLife(), distTarget, ai:GetAIAttackParam(7003, AI_ATTACK_PARAM_TYPE__MIN_ARRIVE_DISTANCE))
    elseif f1_local0 == 7004 then
        goal:AddSubGoal(GOAL_EnemyStepBack, goal:GetLife(), distTarget, ai:GetAIAttackParam(7004, AI_ATTACK_PARAM_TYPE__MIN_ARRIVE_DISTANCE))
    elseif ai:GetAIAttackParam(f1_local0, AI_ATTACK_PARAM_TYPE__IS_FIRST_ATTACK) == 1 then
        if f1_local1 == nil or f1_local1 <= 0 or f1_local5 == 0 then
            goal:AddSubGoal(GOAL_EnemyTunableAttack, goal:GetLife(), distTarget, f1_local0)
        else
            goal:AddSubGoal(GOAL_EnemyTunableComboAttack, goal:GetLife(), distTarget, f1_local0)
        end
    elseif f1_local1 == nil or f1_local1 <= 0 or f1_local5 == 0 then
        goal:AddSubGoal(GOAL_EnemyComboFinal, goal:GetLife(), distTarget, f1_local0)
    else
        goal:AddSubGoal(GOAL_EnemyComboRepeat, goal:GetLife(), distTarget, f1_local0)
    end
    goal:SetNumber(1, 0)
    if f1_local1 ~= nil and not (f1_local1 <= 0) and f1_local5 == 1 then
        goal:SetNumber(1, 1)
    end
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    if goal:GetNumber(1) == 1 then
        local f2_local0 = goal:GetParam(1)
        if ai:IsEnableComboAttack() then
            goal:SetNumber(1, 0)
            if ai:IsHitAttack() then
                local f2_local1 = goal:GetParam(0)
                local f2_local2 = goal:GetParam(3)
                goal:AddSubGoal(GOAL_EnemyHandyAttack, goal:GetLife(), f2_local1, goal:GetParam(1), goal:GetParam(3), goal:GetParam(4), goal:GetParam(5), goal:GetParam(6), goal:GetParam(7), nil, goal:GetParam(8), goal:GetParam(9), goal:GetParam(10), goal:GetParam(11), nil)
            elseif f2_local0 == 0 then
                local distTarget = goal:GetParam(0)
                local distance = ai:GetDist(distTarget)
                local f2_local3 = goal:GetParam(3)
                local f2_local4 = ai:GetAIAttackParam(f2_local3, AI_ATTACK_PARAM_TYPE__COMBO_EXEC_DISTANCE)
                local f2_local5 = ai:GetAIAttackParam(f2_local3, AI_ATTACK_PARAM_TYPE__COMBO_EXEC_RANGE)
                if ai:IsFinishAttackCoolTime(f2_local3) and distance <= f2_local4 and ai:IsInsideTarget(distTarget, AI_DIR_CENTER, f2_local5) then
                    goal:AddSubGoal(GOAL_EnemyHandyAttack, goal:GetLife(), distTarget, goal:GetParam(1), goal:GetParam(3), goal:GetParam(4), goal:GetParam(5), goal:GetParam(6), goal:GetParam(7), nil, goal:GetParam(8), goal:GetParam(9), goal:GetParam(10), goal:GetParam(11), nil)
                end
            end
        end
    end
    return GOAL_RESULT_Continue
end

