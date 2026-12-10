local f0_local0 = {4, 5, 15}
local f0_local1 = {10, 4, 15}
local f0_local2 = {}
local f0_local3 = -1
local f0_local4 = 0

function Select_ListIndex_For_EnemyCommonSubGoal(ai, f1_arg1)
    local max = 0
    for f1_local1 = 1, table.getn(f1_arg1), 1 do
        max = max + f1_arg1[f1_local1]
    end
    local random = ai:GetRandam_Int(0, max)
    local f1_local2 = 0
    for f1_local3 = 1, table.getn(f1_arg1), 1 do
        f1_local2 = f1_arg1[f1_local3] + f1_local2
        if random < f1_local2 and 0 < f1_arg1[f1_local3] then
            return f1_local3
        end
    end
    return -1


end

function Get_AnimOffset_For_EnemyCommonSubGoal(ai, f2_arg1)
    if f2_arg1 == -1 then
        return -1
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5404) then
        f2_arg1 = f2_arg1 - 1000000
        f0_local4 = 1000000
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5405) then
        f2_arg1 = f2_arg1 - 2000000
        f0_local4 = 2000000
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5406) then
        f2_arg1 = f2_arg1 - 3000000
        f0_local4 = 3000000
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5407) then
        f2_arg1 = f2_arg1 - 4000000
        f0_local4 = 4000000
    else
        f0_local4 = 0
    end
    return f2_arg1
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_Attack, "EnemyCommonSubGoal_Attack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyCommonSubGoal_Attack, true)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMultiAttack, 0, "?U??1", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMultiAttack, 1, "?U??2", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMultiAttack, 2, "?U??3", 2)

Goal.Activate = function (self, ai, goal)
    local animationId = Get_AnimOffset_For_EnemyCommonSubGoal(ai, goal:GetParam(0))
    local animationId_2 = Get_AnimOffset_For_EnemyCommonSubGoal(ai, goal:GetParam(1))
    local animationId_3 = Get_AnimOffset_For_EnemyCommonSubGoal(ai, goal:GetParam(2))
    local target = goal:GetParam(3)
    local f3_local4 = goal:GetParam(4)
    local f3_local5 = goal:GetParam(5)
    if target == -1 then
        target = TARGET_ENE_0
    end
    if f3_local4 == -1 then
        f3_local4 = 50
    end
    if f3_local5 == -1 then
        f3_local5 = 50
    end
    if attackIndex1 == -1 then
        print("?????? ?U??ID?????????????? ??????")
    elseif f3_local4 < ai:GetRandam_Int(1, 100) or animationId_2 == -1 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, target, ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__TURN_TIME_BEFORE_ATTACK), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE))
    elseif f3_local5 < ai:GetRandam_Int(1, 100) or animationId_3 == -1 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, target, ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__TURN_TIME_BEFORE_ATTACK), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE))
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, target, ai:GetAIAttackParam(animationId_2, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId_2, AI_ATTACK_PARAM_TYPE__TURN_TIME_BEFORE_ATTACK), ai:GetAIAttackParam(animationId_2, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE))
    else
        goal:AddSubGoal(GOAL_COMMON_ComboAttackTunableSpin, 10, animationId, target, ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__TURN_TIME_BEFORE_ATTACK), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE))
        goal:AddSubGoal(GOAL_COMMON_ComboRepeat, 10, animationId_2, target, ai:GetAIAttackParam(animationId_3, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId_2, AI_ATTACK_PARAM_TYPE__TURN_TIME_BEFORE_ATTACK), ai:GetAIAttackParam(animationId_2, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE))
        goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_3, target, ai:GetAIAttackParam(animationId_3, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId_3, AI_ATTACK_PARAM_TYPE__TURN_TIME_BEFORE_ATTACK), ai:GetAIAttackParam(animationId_3, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE))
    end
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_AfterAttack, "EnemyCommonSubGoal_AfterAttack")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyCommonSubGoal_AfterAttack, true)

Goal.Activate = function (self, ai, goal)
    local f5_local0 = {}
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if distanceEnemy < 2.5 then
        f5_local0 = f0_local0
    else
        f5_local0 = f0_local1
    end
    local guardStateId = 9910
    local f5_local3 = Select_ListIndex_For_PriestSoldier_115000(ai, f5_local0)
    if f5_local3 == 1 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, distLeave, TARGET_ENE_0, true, guardStateId)
    elseif f5_local3 == 2 then
        goal:AddSubGoal(GOAL_EnemyCommonSubGoal_SideWalk, 10, ai:GetRandam_Int(2, 3), guardStateId)
    end
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_ApproachAct, "EnemyCommonSubGoal_ApproachAct")
REGISTER_DBG_GOAL_PARAM(GOAL_EnemyMultiAttack, 5, "?K?[?h?m??", 5)

Goal.Activate = function (self, ai, goal)
    local f7_local0 = Get_AnimOffset_For_EnemyCommonSubGoal(ai, goal:GetParam(0))
    local moveTarget = goal:GetParam(1)
    local stopDist = goal:GetParam(2)
    local f7_local3 = goal:GetParam(3)
    local f7_local4 = goal:GetParam(4)
    local f7_local5 = goal:GetParam(5)
    local f7_local6 = goal:GetParam(6)
    if moveTarget == -1 then
        moveTarget = TARGET_ENE_0
    end
    if turnTarget == -1 then
        turnTarget = TARGET_ENE_0
    end
    if stopDist == -1 then
        stopDist = ai:GetAIAttackParam(f7_local0, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE)
    end
    if f7_local3 == -1 then
        f7_local3 = 4
    end
    if f7_local4 == -1 then
        f7_local4 = 20
    end
    if f7_local5 == -1 then
        f7_local5 = 80
    end
    if f7_local6 == -1 then
        f7_local6 = 0
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if stopDist + f7_local3 < distanceEnemy and ai:GetRandam_Int(1, 100) < f7_local5 then
        walk = false
    end
    local guardStateId = -1
    if walk == true and ai:GetRandam_Int(1, 100) <= f7_local6 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, moveTarget, stopDist, TARGET_SELF, walk, guardStateId)
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_ApproachAct_For_Beast, "EnemyCommonSubGoal_ApproachAct_For_Beast")

Goal.Activate = function (self, ai, goal)
    local f8_local0 = Get_AnimOffset_For_EnemyCommonSubGoal(ai, goal:GetParam(0))
    local moveTarget = goal:GetParam(1)
    local stopDist = goal:GetParam(2)
    local f8_local3 = goal:GetParam(3)
    local f8_local4 = goal:GetParam(4)
    local f8_local5 = goal:GetParam(5)
    local f8_local6 = goal:GetParam(6)
    if moveTarget == -1 then
        moveTarget = TARGET_ENE_0
    end
    if stopDist == -1 then
        stopDist = ai:GetAIAttackParam(f8_local0, AI_ATTACK_PARAM_TYPE__MAX_OPTIMAL_DISTANCE)
    end
    if f8_local3 == -1 then
        f8_local3 = 4
    end
    if f8_local4 == -1 then
        f8_local4 = 20
    end
    if f8_local5 == -1 then
        f8_local5 = 80
    end
    if f8_local6 == -1 then
        f8_local6 = 0
    end
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local walk = true
    if stopDist + f8_local3 < distanceEnemy then
        if ai:GetRandam_Int(1, 100) <= f8_local5 then
            walk = false
        end
    elseif ai:GetRandam_Int(1, 100) <= f8_local4 then
        walk = false
    end
    local guardStateId = -1
    if walk == true and ai:GetRandam_Int(1, 100) <= f8_local6 then
        guardStateId = 9910
    end
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 5, moveTarget, stopDist, TARGET_SELF, walk, guardStateId)
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_LeaveTarget, "EnemyCommonSubGoal_LeaveTarget")

Goal.Activate = function (self, ai, goal)
    local f9_local0 = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local guardStateId = -1
    if ai:GetRandam_Int(1, 100) < goal:GetParam(2) then
        guardStateId = 9910
    end
    if f9_local0 == 0 then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, guardStateId):SetTargetRange(0, distanceEnemy / 2, distanceEnemy + 20)
    else
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 5, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
    end
end

RegisterTableGoal(GOAL_EnemyCommonSubGoal_SideWalk, "EnemyCommonSubGoal_SideWalk")
REGISTER_GOAL_NO_SUB_GOAL(EnemyCommonSubGoal_SideWalk, true)

Goal.Activate = function (self, ai, goal)
    local f10_local0 = goal:GetParam(0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f10_local2 = false
    local f10_local3 = ai:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_L, TARGET_ENE_0, 5)
    local f10_local4 = ai:GetTeamRecordCount(COORDINATE_TYPE_SideWalk_R, TARGET_ENE_0, 5)
    local guardStateId = -1
    if ai:GetRandam_Int(1, 100) < goal:GetParam(1) then
        guardStateId = 9910
    end
    if f10_local0 == 2 then
        if f10_local3 < 1 or f10_local2 == true then
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 3), TARGET_ENE_0, SIDEWAY_MOVE_LEFT, ai:GetRandam_Int(30, 60), true, true, guardStateId)
            goal:GetLatestAddGoalFunc():AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_L, TARGET_ENE_0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 3), TARGET_ENE_0, SIDEWAY_MOVE_RIGHT, ai:GetRandam_Int(30, 60), true, true, guardStateId)
            goal:GetLatestAddGoalFunc():AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_R, TARGET_ENE_0, 0)
        end
    elseif f10_local0 == 3 then
        if f10_local4 < 1 or f10_local2 == true then
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 3), TARGET_ENE_0, SIDEAY_MOVE_RIGHT, ai:GetRandam_Int(30, 60), true, true, guardStateId)
            goal:GetLatestAddGoalFunc():AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_R, TARGET_ENE_0, 0)
        else
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(2, 3), TARGET_ENE_0, SIDEWAY_MOVE_LEFT, ai:GetRandam_Int(30, 60), true, true, guardStateId)
            goal:GetLatestAddGoalFunc():AddGoalScopedTeamRecord(COORDINATE_TYPE_SideWalk_L, TARGET_ENE_0, 0)
        end
    end
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

