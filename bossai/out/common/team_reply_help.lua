function TeamReplyHelp_Activate(ai, goal)
    local min = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_MinWaitTime)
    local max = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_MaxWaitTime)
    local goalLife = ai:GetRandam_Float(min, max)
    goal:AddSubGoal(GOAL_COMMON_Wait, goalLife, TARGET_SELF)
    ai:TeamHelp_Reply()
    local animationId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_ReplyActionId)
    if animationId ~= -1 then
        goal:AddSubGoal(GOAL_COMMON_Attack, goal:GetLife(), animationId, TARGET_FRI_0, DIST_None)
    end
    local f1_local4 = 0
    local f1_local5 = 1
    local f1_local6 = 2
    local f1_local7 = 3
    local f1_local8 = 4
    local f1_local9 = 5
    local f1_local10 = 6
    local f1_local11 = 7
    local paramReplyBehaviorType = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_ReplyBehaviorType)
    if paramReplyBehaviorType == f1_local4 then
        local distanceFriend = ai:GetDist(TARGET_FRI_0)
        if distanceFriend > 3 then
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), TARGET_FRI_0, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, true)
        else
            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, TARGET_FRI_0)
        end
    elseif paramReplyBehaviorType == f1_local5 then
        local distanceFriend = ai:GetDist(TARGET_FRI_0)
        if distanceFriend > 3 then
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), TARGET_FRI_0, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, false)
        else
            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, TARGET_FRI_0)
        end
    elseif paramReplyBehaviorType == f1_local6 then
        local distanceFriend = ai:GetDist(TARGET_FRI_0)
        if distanceFriend > 3 then
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), TARGET_FRI_0, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, true)
        else
            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, TARGET_FRI_0)
        end
    elseif paramReplyBehaviorType == f1_local7 then
        local distanceFriend = ai:GetDist(TARGET_FRI_0)
        if distanceFriend > 3 then
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), TARGET_FRI_0, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, false)
        else
            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, TARGET_FRI_0)
        end
    elseif paramReplyBehaviorType == f1_local8 then
    elseif paramReplyBehaviorType == f1_local9 then
    elseif paramReplyBehaviorType == f1_local10 then
        local distancePOINT_AI_FIXED_POS = ai:GetDist(POINT_AI_FIXED_POS)
        if distancePOINT_AI_FIXED_POS > 2 then
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), POINT_AI_FIXED_POS, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, false)
        else
            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, POINT_AI_FIXED_POS)
        end
    elseif paramReplyBehaviorType == f1_local11 then
        local distancePOINT_AI_FIXED_POS = ai:GetDist(POINT_AI_FIXED_POS)
        if distancePOINT_AI_FIXED_POS > 2 then
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), POINT_AI_FIXED_POS, AI_DIR_TYPE_CENTER, 2.5, TARGET_SELF, false)
        else
            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, POINT_AI_FIXED_POS)
        end
    end
end

function TeamReplyHelp_Update(ai, goal)
end

function TeamReplyHelp_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_TeamReplyHelp, true)

function TeamReplyHelp_Interupt(ai, goal)
    return false
end

