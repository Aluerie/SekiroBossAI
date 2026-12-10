REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget, 4, "?K?[?hEzState???", 0)
REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_ApproachTarget, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ApproachTarget, true)

function ApproachTarget_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local moveTarget = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local turnTarget = goal:GetParam(2)
    local walk = goal:GetParam(3)
    local useDefaultArgs = goal:GetParam(4)
    local directionFromTarget = AI_DIR_TYPE_CENTER
    local f1_local7 = 0
    local closeProximityMode = goal:GetParam(5)
    local f1_local9 = goal:GetParam(6)
    local xzDistanceOnly = goal:GetParam(7)
    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goalLife, moveTarget, directionFromTarget, stopDist, turnTarget, walk, directionFromTarget, f1_local7, xzDistanceOnly, useDefaultArgs, closeProximityMode, f1_local9)
end

function ApproachTarget_Update(ai, goal, dT)
end

function ApproachTarget_Terminate(ai, goal)
end

function ApproachTarget_Interupt(ai, goal)
    return false
end

