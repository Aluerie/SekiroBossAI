REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 3, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 4, "???U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboAttack, 5, "?????p?x", 0)

function ComboAttack_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local animationId = goal:GetParam(0)
    local target = goal:GetParam(1)
    local successDist = goal:GetParam(2)
    local successAngle = goal:GetParam(5)
    if successAngle == nil then
        successAngle = 90
    end
    local turnTime = 1.5
    local turnFaceAngle = 20
    local attackCancel = true
    local comboAttack = true
    local moveCancel = true
    local guardBreakAttack = false
    local noTurn = false
    local upAngleThreshold = goal:GetParam(3)
    local downAngleThreshold = goal:GetParam(4)
    goal:AddSubGoal(GOAL_COMMON_CommonAttack, goalLife, animationId, target, successDist, successAngle, turnTime, turnFaceAngle, comboAttack, moveCancel, guardBreakAttack, noTurn, upAngleThreshold, downAngleThreshold, attackCancel)
end

function ComboAttack_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function ComboAttack_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComboAttack, true)

function ComboAttack_Interupt(ai, goal)
    return false
end

