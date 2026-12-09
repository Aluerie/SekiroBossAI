RegisterTableLogic(506000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107710)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110015)
    if COMMON_HiPrioritySetup(ai, COMMON_FLAG_BOSS) then
        return true
    end
    COMMON_EzSetup(ai, COMMON_FLAG_BOSS)
end

Logic.Interrupt = function (f2_arg0, ai, f2_arg2)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 107710 then
            ai:Replanning()
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 110060 then
            ai:SetStringIndexedNumber("targetDeadFlag", 1)
            ai:Replanning()
            retval = false
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 110015 then
            ai:SetStringIndexedNumber("targetDeadFlag", 0)
            ai:Replanning()
            retval = false
        end
    end
    return false
end

