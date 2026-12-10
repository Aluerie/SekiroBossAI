RegisterTableGoal(GOAL_COMMON_SetTimerRealtime, "SetTimerRealtime")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_SetTimerRealtime, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SetTimerRealtime, 0, "?^?C?}?[?C???f?b?N?X", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_SetTimerRealtime, 1, "????", 0)

Goal.Activate = function (self, ai, goal)
    local f1_local0 = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    ai:SetTimer(f1_local0, f1_local1)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

