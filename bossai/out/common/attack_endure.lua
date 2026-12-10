REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_EndureAttack, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_EndureAttack, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_EndureAttack, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_EndureAttack, 3, "?U???O??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_EndureAttack, 4, "???????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_EndureAttack, 5, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_EndureAttack, 6, "???U???p?x", 0)

function EndureAttack_Activate(ai, goal)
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
    local comboAttack = false
    local moveCancel = true
    local guardBreakAttack = false
    local noTurn = false
    local upAngleThreshold = goal:GetParam(5)
    local downAngleThreshold = goal:GetParam(6)
    goal:AddSubGoal(GOAL_COMMON_CommonAttack, goalLife, animationId, target, successDist, successAngle, turnTime, turnFaceAngle, comboAttack, moveCancel, guardBreakAttack, noTurn, upAngleThreshold, downAngleThreshold, attackCancel)
    ai:SetEnableEndureCancel_forGoal()
end

function EndureAttack_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function EndureAttack_Terminate(ai, goal)
    ai:ClearEnableEndureCancel_forGoal()
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_EndureAttack, true)

function EndureAttack_Interupt(ai, goal)
    return false
end

