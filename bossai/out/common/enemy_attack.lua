RegisterTableGoal(GOAL_EnemyTunableAttack, "GOAL_EnemyTunableAttack")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyTunableAttack)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyTunableAttack, true)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local animationId = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, goal:GetLife(), animationId, target, ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__TURN_TIME_BEFORE_ATTACK), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__UP_ANGLE_THRESHOLD), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__DOWN_ANGLE_THRESHOLD))
end

RegisterTableGoal(GOAL_EnemyTunableComboAttack, "GOAL_EnemyTunableComboAttack")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyTunableComboAttack)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyTunableComboAttack, true)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local animationId = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, goal:GetLife(), animationId, target, ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__TURN_TIME_BEFORE_ATTACK), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__UP_ANGLE_THRESHOLD), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__DOWN_ANGLE_THRESHOLD), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__FRONT_ANGLE_RANGE))
end

RegisterTableGoal(GOAL_EnemyComboRepeat, "GOAL_EnemyComboRepeat")
ENABLE_COMBO_ATK_CANCEL(GOAL_EnemyComboRepeat)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyComboRepeat, true)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local animationId = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_ComboRepeat_SuccessAngle180, goal:GetLife(), animationId, target, ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__UP_ANGLE_THRESHOLD), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__DOWN_ANGLE_THRESHOLD))
end

RegisterTableGoal(GOAL_EnemyComboFinal, "GOAL_EnemyComboFinal")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_EnemyComboFinal, true)

Goal.Activate = function (self, ai, goal)
    local target = goal:GetParam(0)
    local animationId = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, goal:GetLife(), animationId, target, ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__SUCCESS_DISTANCE), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__UP_ANGLE_THRESHOLD), ai:GetAIAttackParam(animationId, AI_ATTACK_PARAM_TYPE__DOWN_ANGLE_THRESHOLD))
end

