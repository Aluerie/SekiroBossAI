REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_AttackNonCancel, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_AttackNonCancel, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_AttackNonCancel, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_AttackNonCancel, 3, "?U???O??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_AttackNonCancel, 4, "???????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_AttackNonCancel, 5, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_AttackNonCancel, 6, "???U???p?x", 0)

function AttackNonCancel_Activate(ai, goal)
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
    local comboAttack = false
    local moveCancel = false
    local guardBreakAttack = false
    local noTurn = false
    local upAngleThreshold = goal:GetParam(5)
    local downAngleThreshold = goal:GetParam(6)
    local attackCancel = false
    goal:AddSubGoal(GOAL_COMMON_CommonAttack, goalLife, animationId, target, successDist, successAngle, turnTime, turnFaceAngle, comboAttack, moveCancel, guardBreakAttack, noTurn, upAngleThreshold, downAngleThreshold, attackCancel)
end

function AttackNonCancel_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function AttackNonCancel_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_AttackNonCancel, true)

function AttackNonCancel_Interupt(ai, goal)
    return false
end

