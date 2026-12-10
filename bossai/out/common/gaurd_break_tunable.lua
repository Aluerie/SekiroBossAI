REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakTunable, 0, "EzStateID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakTunable, 1, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakTunable, 2, "????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakTunable, 3, "?U???O??????y?b?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakTunable, 4, "???????p?x?y?x?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakTunable, 5, "??U???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakTunable, 6, "???U???p?x", 0)

function GuardBreakTunable_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local animationId = goal:GetParam(0)
    local target = goal:GetParam(1)
    local successDist = goal:GetParam(2)
    local successAngle = 90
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
    local guardBreakAttack = true
    local noTurn = false
    local upAngleThreshold = goal:GetParam(5)
    local downAngleThreshold = goal:GetParam(6)
    goal:AddSubGoal(GOAL_COMMON_CommonAttack, goalLife, animationId, target, successDist, successAngle, turnTime, turnFaceAngle, comboAttack, moveCancel, guardBreakAttack, noTurn, upAngleThreshold, downAngleThreshold, attackCancel)
end

function GuardBreakTunable_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function GuardBreakTunable_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_GuardBreakTunable, true)

function GuardBreakTunable_Interupt(ai, goal)
    return false
end

