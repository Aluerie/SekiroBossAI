function ApproachOnFailedPath_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    goal:SetTimer(0, f1_local0)
    local moveTarget = goal:GetParam(1)
    local stopDist = goal:GetParam(2)
    local turnTarget = goal:GetParam(3)
    local walk = goal:GetParam(4)
    local guardStateId = goal:GetParam(5)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, moveTarget, stopDist, turnTarget, walk, guardStateId)
end

function ApproachOnFailedPath_Update(ai, goal)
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
        local moveTarget = goal:GetParam(1)
        local stopDist = goal:GetParam(2)
        local turnTarget = goal:GetParam(3)
        local walk = goal:GetParam(4)
        local guardStateId = goal:GetParam(5)
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, -1, moveTarget, stopDist, turnTarget, walk, guardStateId)
    end
    return f2_local0
end

function ApproachOnFailedPath_Terminate(ai, goal)
end

function ApproachOnFailedPath_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    end
    return false
end

