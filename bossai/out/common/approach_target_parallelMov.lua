REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 4, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 5, "?K?[?h?S?[???I???^?C?v", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachTarget_ParallelMov, 6, "?K?[?h?S?[??:???????s?????????????", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_ApproachTarget_ParallelMov, 0, 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ApproachTarget_ParallelMov, true)

function ApproachTarget_ParallelMov_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local moveTarget = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local turnTarget = goal:GetParam(2)
    local walk = goal:GetParam(3)
    local guardStateId = goal:GetParam(4)
    local onGuardResult = goal:GetParam(5)
    local guardSuccessOnEnd = goal:GetParam(6)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, moveTarget, stopDist, turnTarget, walk, guardStateId, onGuardResult, guardSuccessOnEnd)
end

function ApproachTarget_ParallelMov_Update(ai, goal, dT)
    ai:RequestParallelMove()
    return GOAL_RESULT_Continue
end

function ApproachTarget_ParallelMov_Terminate(ai, goal)
end

function ApproachTarget_ParallelMov_Interupt(ai, goal)
    return false
end

