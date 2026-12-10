REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WaitWithAnime, 0, "?A?j??ID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WaitWithAnime, 1, "??????", 1)

function WaitWithAnime_Activate(ai, goal)
    local animationId = goal:GetParam(0)
    local target = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_AttackNonCancel, goal:GetLife(), animationId, target, 9999, 0, -1)
end

function WaitWithAnime_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function WaitWithAnime_Terminate(ai, goal)
end

function WaitWithAnime_Interupt(ai, goal)
    return false
end

