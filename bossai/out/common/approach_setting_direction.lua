REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 1, "???B???•c??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 3, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 4, "?K?[?hEzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 5, "???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 6, "?w???????????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ApproachSettingDirection, 7, "?????I?????A?????????????", 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ApproachSettingDirection, true)
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_ApproachSettingDirection, true)

function ApproachSettingDirection_Activate(ai, goal)
    local f1_local0 = goal:GetLife()
    local moveTarget = goal:GetParam(0)
    local stopDist = goal:GetParam(1)
    local turnTarget = goal:GetParam(2)
    local walk = goal:GetParam(3)
    local useDefaultArgs = goal:GetParam(4)
    local directionFromTarget = goal:GetParam(5)
    local directionalDistance = goal:GetParam(6)
    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, -1, moveTarget, directionFromTarget, stopDist, turnTarget, walk, directionalDistance, 0, false, useDefaultArgs, GOAL_RESULT_Continue, false)
end

function ApproachSettingDirection_Update(ai, goal, dT)
    local f2_local0 = goal:GetParam(7)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    if goal:GetLife() <= 0 then
        if f2_local0 == nil then
            return GOAL_RESULT_Failed
        else
            return GOAL_RESULT_Success
        end
    end
    return GOAL_RESULT_Continue
end

function ApproachSettingDirection_Terminate(ai, goal)
end

function ApproachSettingDirection_Interupt(ai, goal)
    return false
end

