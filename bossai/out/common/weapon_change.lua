RegisterTableGoal(GOAL_COMMON_WeaponChange, "WeaponChange")

Goal.Activate = function (self, ai, goal)
    local f1_local0 = goal:GetParam(0)
    local animationId = nil
    if f1_local0 == 0 then
        animationId = 1300
    elseif f1_local0 == 1 then
        animationId = 1310
    elseif f1_local0 == 2 then
        animationId = 1320
    elseif f1_local0 == 3 then
        animationId = 1330
    else
        animationId = 1300
    end
    goal:AddSubGoal(GOAL_COMMON_NonspinningAttack, goal:GetLife(), animationId, TARGET_ENE_0, DIST_None)
end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

