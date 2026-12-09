RegisterTableGoal(GOAL_NanimoShinai_11000_Battle, "GOAL_NanimoShinai_11000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_NanimoShinai_11000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
end

Goal.Activate = function (self, ai, goal)
    goal:AddSubGoal(GOAL_COMMON_Wait, 5, TARGET_NONE, 0, 0, 0)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    return false
end

