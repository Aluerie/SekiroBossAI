RegisterTableGoal(GOAL_COMMON_BackToHome_With_Parry, "BackToHomeWithParry")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_BackToHome_With_Parry, true)

Goal.Initialize = function (self, ai, goal)
end

Goal.Activate = function (self, ai, goal)
    goal:AddSubGoal(GOAL_COMMON_BackToHome, goal:GetLife(), 0, false, 0, 0, TARGET_ENE_0)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    if ai:IsInterupt(INTERUPT_ParryTiming) then
        return Common_Parry(ai, goal, 0, 0)
    end
    if ai:IsInterupt(INTERUPT_ShootImpact) then
        local f5_local0 = -1
        if ai:HasSpecialEffectId(TARGET_SELF, 221000) then
            f5_local0 = 0
        elseif ai:HasSpecialEffectId(TARGET_SELF, 221001) then
            f5_local0 = 1
        elseif ai:HasSpecialEffectId(TARGET_SELF, 221002) then
            f5_local0 = 2
        end
        if f5_local0 == -1 then
            return false
        else
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.1, 3100, TARGET_ENE_0, 9999, 0)
            return true
        end
    end
    return false
end

