RegisterTableGoal(GOAL_COMMON_GuardBreakCombo, "GuardBreakCombo")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_GuardBreakCombo, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakCombo, 0, "?P?i???U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakCombo, 1, "?Q?i???U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakCombo, 2, "?U?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakCombo, 3, "?????????i?Q?i???K???????j", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakCombo, 4, "?U???O??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_GuardBreakCombo, 5, "???????p?x", 0)

Goal.Activate = function (self, ai, goal)
    local animationId = goal:GetParam(0)
    local animationId_2 = goal:GetParam(1)
    local target = goal:GetParam(2)
    local successDist = 10
    local successDist_2 = goal:GetParam(3)
    local turnTime = goal:GetParam(4)
    local turnFaceAngle = goal:GetParam(5)
    goal:AddSubGoal(GOAL_COMMON_GuardBreakTunable, 10, animationId, target, successDist, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, animationId_2, target, successDist_2, 0)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

