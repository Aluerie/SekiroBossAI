REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_ApproachTarget_LifeSuccess, true)

function ApproachTargetLifeSuccess_Activate(ai, goal)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, goal:GetParam(0), goal:GetParam(1), goal:GetParam(2), goal:GetParam(3), goal:GetParam(4), goal:GetParam(5), goal:GetParam(6))
end

function ApproachTargetLifeSuccess_Update(ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    if goal:GetLife() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function ApproachTargetLifeSuccess_Terminate(ai, goal)
end

function ApproachTargetLifeSuccess_Interupt(ai, goal)
    return false
end

