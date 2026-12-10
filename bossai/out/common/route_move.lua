REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_RouteMove, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_RouteMove, 0, "???[?g??G???e?B?e?BID", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_RouteMove, 1, "?J?n?_????????n????H", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_RouteMove, 2, "?I?[???????I???????H", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_RouteMove, 3, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_RouteMove, 4, "???????H", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_RouteMove, 5, "???????", 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_RouteMove, true)

function RouteMove_Activate(ai, goal)
    local goalLife = goal:GetLife()
    local f1_local1 = goal:GetParam(0)
    local f1_local2 = goal:GetParam(1)
    local stopDist = goal:GetParam(3)
    local walk = goal:GetParam(4)
    local f1_local5 = goal:GetParam(5)
    ai:SetRouteInfoByEntityId(f1_local1)
    if f1_local2 <= 0 then
        local f1_local6 = ai:CalcNearMovePointOnRoute(TARGET_SELF, AI_DIR_TYPE_CENTER, 0, f1_local5)
        ai:SetCurrentMovePointIndex(f1_local6)
    end
    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhereSmooth, goalLife, POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk)
    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhereSmooth, goalLife, POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk)
end

function RouteMove_Update(ai, goal)
    if goal:GetSubGoalNum() <= 1 then
        local goalLife = goal:GetLife()
        local f2_local1 = goal:GetParam(2)
        local stopDist = goal:GetParam(3)
        local walk = goal:GetParam(4)
        if f2_local1 > 0 and true == ai:IsRouteEnd() then
            return GOAL_RESULT_Success
        end
        goal:AddSubGoal(GOAL_COMMON_MoveToSomewhereSmooth, goalLife, POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk)
    end
    return GOAL_RESULT_Continue
end

function RouteMove_Terminate(ai, goal)
end

function RouteMove_Interupt(ai, goal)
    return false
end

