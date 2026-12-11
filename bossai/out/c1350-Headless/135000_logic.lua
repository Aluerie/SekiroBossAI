RegisterTableLogic(135000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 230541)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5037)
    if COMMON_HiPrioritySetup(ai) then
        return true
    end
    COMMON_EzSetup(ai)
end

Logic.Interrupt = function (f2_arg0, ai, f2_arg2)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and interruptEffect == 230541 then
        if ai:GetNumber(2) >= 3 - 1 then
            f2_arg2:ClearSubGoal()
            ai:AddTopGoal(GOAL_COMMON_EndureAttack, 0.1, 20006, TARGET_ENE_0, 9999, 0)
            return true
        end
        ai:SetNumber(2, ai:GetNumber(2) + 1)
    end
    return false
end

