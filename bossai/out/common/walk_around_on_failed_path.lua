function WalkAroundOnFailedPath_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    goal:SetTimer(0, f1_local0)
    goal:AddSubGoal(GOAL_COMMON_Wait, 1, 0, 0, 0, 0)
    ai:BeginWalkAroundFree()
end

function WalkAroundOnFailedPath_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    if true == goal:IsFinishTimer(0) then
        local f2_local1 = ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_L, 0.5, 0)
        if true == f2_local1 then
            f2_local0 = GOAL_RESULT_Success
        else
            local f2_local2 = goal:GetParam(0)
            goal:SetTimer(0, f2_local2)
        end
    end
    if goal:GetSubGoalNum() <= 0 then
        WalkAroundFailedPath_AddInnerGoal(ai, goal)
    end
    return f2_local0
end

function WalkAroundOnFailedPath_Terminate(ai, goal)
    ai:EndWalkAroundFree()
end

function WalkAroundOnFailedPath_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    end
    return false
end

function WalkAroundFailedPath_AddInnerGoal(ai, goal)
    local distTarget = POINT_WalkAroundPosition_Free
    ai:ChangeWalkAroundFreePoint()
    local distance = ai:GetDist(distTarget)
    if distance >= 2 then
        goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 30, distTarget, AI_DIR_TYPE_CENTER, 1, TARGET_ENE_0, true)
        goal:AddSubGoal(GOAL_COMMON_Wait, ai:GetRandam_Int(3, 6), TARGET_ENE_0, 0, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_ENE_0, 0, 0, 0)
    end
end

