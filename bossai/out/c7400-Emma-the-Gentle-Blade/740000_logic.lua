RegisterTableLogic(740000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 220010)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110015)
    if ai:IsBattleState() then
        _COMMON_SetBattleGoal(ai)
    else
        ai:AddTopGoal(GOAL_COMMON_Wait, 10, TARGET_SELF, 0, 0, 0)
    end
end

Logic.Interrupt = function (f2_arg0, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 220010 then
            ai:ClearEnemyTarget()
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 110060 then
            ai:SetStringIndexedNumber("targetDeadFlag", 1)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, 9999, TARGET_SELF, true, -1)
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 110015 then
            ai:SetStringIndexedNumber("TargetDeadFlag", 0)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 0, TARGET_ENE_0, 0, 0, 0)
            return true
        end
    end
    return false
end

