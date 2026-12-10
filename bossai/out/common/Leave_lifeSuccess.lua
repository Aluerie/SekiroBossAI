RegisterTableGoal(GOAL_COMMON_LeaveTarget_LifeSuccess, "LeaveTargetLifeSuccess")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_LeaveTarget_LifeSuccess, true)

Goal.Activate = function (self, ai, goal)
    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goal:GetLife(), goal:GetParam(0), goal:GetParam(1), goal:GetParam(2), goal:GetParam(3), goal:GetParam(4), goal:GetParam(5), goal:GetParam(6))
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    if goal:GetLife() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

