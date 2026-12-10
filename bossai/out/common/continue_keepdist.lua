RegisterTableGoal(GOAL_COMMON_ContinueKeepDist, "GOAL_COMMON_ContinueKeepDist")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_ContinueKeepDist, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 0, "?^?[?Q?b?g", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 1, "?????", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 2, "??™¦??", 2)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 3, "???????s????", 3)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 4, "???K?[?h?m??", 4)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ContinueKeepDist, 5, "??????K?[?h?m??", 5)

Goal.Activate = function (self, ai, goal)
    self.ContinueKeepDist(self, ai, goal)
end

Goal.Update = function (self, ai, goal)
    local f2_local0 = goal:GetParam(1)
    local f2_local1 = goal:GetParam(2)
    local distanceTarget = ai:GetDist(Target)
    if goal:GetLife() <= 0 then
        return GOAL_RESULT_Success
    end
    if goal:GetSubGoalNum() <= 0 then
        self.ContinueKeepDist(self, ai, goal)
        return GOAL_RESULT_Continue
    end
    if ai:IsActiveGoal(GOAL_COMMON_SidewayMove) and (f2_local1 <= distanceTarget or f2_local0 <= distanceTarget) then
        goal:ClearSubGoal()
        self.ContinueKeepDist(self, ai, goal)
        return GOAL_RESULT_Continue
    end
    return GOAL_RESULT_Continue
end

Goal.ContinueKeepDist = function (f3_arg0, ai, goal)
    local distTarget = goal:GetParam(0)
    local f3_local1 = goal:GetParam(1)
    local f3_local2 = goal:GetParam(2)
    local f3_local3 = goal:GetParam(3)
    local f3_local4 = goal:GetParam(4)
    local f3_local5 = goal:GetParam(5)
    local distance = ai:GetDist(distTarget)
    if f3_local2 <= distance then
        local guardStateId = -1
        if ai:GetRandam_Int(1, 100) <= f3_local4 then
            guardStateId = 9910
        end
        if f3_local2 <= distTarget then
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goal:GetLife(), TARGET_ENE_0, (f3_local2 + f3_local1) / 2, TARGET_SELF, false, guardStateId):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
        else
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goal:GetLife(), TARGET_ENE_0, (f3_local2 + f3_local1) / 2, TARGET_SELF, true, guardStateId):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
        end
    elseif distance <= f3_local1 then
        local guardStateId = -1
        if ai:GetRandam_Int(1, 100) <= f3_local5 then
            guardStateId = 9910
        end
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goal:GetLife(), TARGET_ENE_0, (f3_local2 + f3_local1) / 2, TARGET_ENE_0, true, guardStateId):SetFailedEndOption(AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL)
    end
    goal:AddSubGoal(GOAL_COMMON_SidewayMove, ai:GetRandam_Float(3, 5), TARGET_ENE_0, ai:GetRandam_Int(0, 1), ai:GetRandam_Int(30, 45), true, true, Guard)
end

