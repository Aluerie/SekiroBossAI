RegisterTableLogic(702000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 220010)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107710)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110015)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107900)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 230541)
    if COMMON_HiPrioritySetup(ai) then
        return true
    end
    if ai:GetStringIndexedNumber("firstSpRead") == 0 then
        ai:SetStringIndexedNumber("maxSp", ai:GetSp(TARGET_SELF))
        ai:SetStringIndexedNumber("firstSpRead", 1)
    end
    COMMON_EzSetup(ai, COMMON_FLAG_BOSS)
end

Logic.Interrupt = function (f2_arg0, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 220010 then
            ai:ClearEnemyTarget()
            return true
        elseif interruptEffect == 107710 then
            ai:Replanning()
            return true
        elseif interruptEffect == 230541 then
            return f2_arg0.YubibueInterruptTiming(ai, goal)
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

Logic.YubibueInterruptTiming = function (ai, f3_arg1, f3_arg2)
    if ai:GetNumber(9) >= 3 - 1 then
        f3_arg1:ClearSubGoal()
        ai:AddTopGoal(GOAL_COMMON_EndureAttack, 0.1, 20003, TARGET_ENE_0, 9999, 0)
        return true
    end
    ai:SetNumber(9, ai:GetNumber(9) + 1)
end

