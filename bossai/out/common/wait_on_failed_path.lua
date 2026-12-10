function WaitOnFailedPath_Activate(ai, goal)
    goal:AddSubGoal(GOAL_COMMON_Wait, 1, 0, 0, 0, 0)
end

function WaitOnFailedPath_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    if goal:GetSubGoalNum() <= 0 then
        doesExist = ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_L, 0.5, 0)
        if true == doesExist then
            f2_local0 = GOAL_RESULT_Success
        else
            checkInterval = goal:GetParam(0)
            goal:AddSubGoal(GOAL_COMMON_Wait, checkInterval, 0, 0, 0, 0)
            f2_local0 = GOAL_RESULT_Continue
        end
    end
    return f2_local0
end

function WaitOnFailedPath_Terminate(ai, goal)
end

function WaitOnFailedPath_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    end
    return true
end

