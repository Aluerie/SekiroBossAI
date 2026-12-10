REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboFinal, 4, "???U???p?x", 0)
ENABLE_COMBO_ATK_CANCEL(GOAL_COMMON_ComboFinal)

function ComboFinal_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local animationId = goal:GetParam(0)
    local target = goal:GetParam(1)
    local successDist = goal:GetParam(2)
    local successAngle = 180
    local turnTime = 0
    local turnFaceAngle = 90
    local attackCancel = true
    local comboAttack = false
    local moveCancel = true
    local guardBreakAttack = false
    local noTurn = false
    local upAngleThreshold = goal:GetParam(3)
    local downAngleThreshold = goal:GetParam(4)
    goal:AddSubGoal(GOAL_COMMON_CommonAttack, goalLife, animationId, target, successDist, successAngle, turnTime, turnFaceAngle, comboAttack, moveCancel, guardBreakAttack, noTurn, upAngleThreshold, downAngleThreshold, attackCancel)
end

function ComboFinal_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function ComboFinal_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComboFinal, true)

function ComboFinal_Interupt(ai, goal)
    return false
end

