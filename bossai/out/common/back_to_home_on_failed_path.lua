function BackToHomeOnFailedPath_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    goal:SetTimer(0, f1_local0)
    local enemyReactDist = goal:GetParam(1)
    goal:AddSubGoal(GOAL_COMMON_BackToHome, 100, enemyReactDist)
end

function BackToHomeOnFailedPath_Update(ai, goal)
    local f2_local0 = GOAL_RESULT_Continue
    if true == goal:IsFinishTimer(0) then
        local f2_local1 = false
        if true == ai:IsLookToTarget(TARGET_ENE_0, 40) then
            f2_local1 = ai:CheckDoesExistPath(TARGET_ENE_0, AI_DIR_TYPE_L, 0.5, 0)
        end
        if true == f2_local1 then
            f2_local0 = GOAL_RESULT_Success
        else
            local f2_local2 = goal:GetParam(0)
            goal:SetTimer(0, f2_local2)
        end
    end
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return f2_local0
end

function BackToHomeOnFailedPath_Terminate(ai, goal)
end

function BackToHomeOnFailedPath_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        return true
    end
    return false
end

