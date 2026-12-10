REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround, 0, "???????~????a", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround, 1, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_WalkAround, 2, "?G????????ûÐ??", 0)

function WalkAround_Activate(ai, goal)
    local stopDist = goal:GetParam(0)
    local walk = goal:GetParam(1)
    local f1_local2 = goal:GetParam(2)
    local f1_local3 = not (goal:GetParam(3) == 0)
    local goalLife = 30
    local distTarget = POINT_WalkAroundPosition_Home
    if f1_local3 then
        distTarget = POINT_WalkAroundPosition_Free
    end
    if f1_local3 then
        ai:ChangeWalkAroundFreePoint()
    else
        ai:DecideWalkAroundPos()
    end
    local distance = ai:GetDist(distTarget)
    if distance >= 2 then
        goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goalLife, distTarget, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk)
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Int(3, 6), TARGET_NONE, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_NONE, 0, 0, 0)
    end
end

function WalkAround_Update(ai, goal)
    local f2_local0 = goal:GetParam(2)
    if ai:IsSearchTarget(TARGET_ENE_0) == true and ai:GetDist(TARGET_ENE_0) < f2_local0 then
        return GOAL_RESULT_Failed
    end
    return GOAL_RESULT_Continue
end

function WalkAround_Terminate(ai, goal)
end

function WalkAround_Interupt(ai, goal)
    return false
end

