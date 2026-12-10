REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 3, "?U???O??????y?b?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 4, "???????p?x?y?x?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 5, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ComboTunable_SuccessAngle180, 6, "???U???p?x", 0)

function ComboTunableSuccessAngle180_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local animationId = goal:GetParam(0)
    local target = goal:GetParam(1)
    local successDist = goal:GetParam(2)
    local successAngle = 180
    local turnTime = goal:GetParam(3)
    local turnFaceAngle = goal:GetParam(4)
    if turnTime < 0 then
        turnTime = 1.5
    end
    if turnFaceAngle < 0 then
        turnFaceAngle = 20
    end
    local attackCancel = true
    local comboAttack = true
    local moveCancel = true
    local guardBreakAttack = false
    local noTurn = false
    local upAngleThreshold = goal:GetParam(5)
    local downAngleThreshold = goal:GetParam(6)
    goal:AddSubGoal(GOAL_COMMON_CommonAttack, goalLife, animationId, target, successDist, successAngle, turnTime, turnFaceAngle, comboAttack, moveCancel, guardBreakAttack, noTurn, upAngleThreshold, downAngleThreshold, attackCancel)
end

function ComboTunableSuccessAngle180_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function ComboTunableSuccessAngle180_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ComboTunable_SuccessAngle180, true)

function ComboTunableSuccessAngle180_Interupt(ai, goal)
    return false
end

