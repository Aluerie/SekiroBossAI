function MoveToMovePointAir_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    local f1_local2 = goal:GetParam(2)
    local f1_local3 = goal:GetParam(3)
    local f1_local4 = goal:GetParam(4)
    ai:SetAIFixedMoveTarget(f1_local0, f1_local2, 0)
end

function MoveToMovePointAir_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function MoveToMovePointAir_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_MoveToMovePointAir, true)

function MoveToMovePointAir_Interupt(ai, goal)
    return false
end

