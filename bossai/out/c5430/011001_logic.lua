RegisterTableLogic(LOGIC_ID_Nanimosinai11001)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, COMMON_SP_EFFECT_QUICK_TURN_TO_PC)
    ai:AddTopGoal(GOAL_COMMON_Wait, 10, TARGET_NONE, 0, 0, 0)
end

Logic.Interrupt = function (f2_arg0, ai, f2_arg2)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
        if interruptEffect == COMMON_SP_EFFECT_QUICK_TURN_TO_PC then
            f2_arg2:ClearSubGoal()
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_LOCALPLAYER, 20, -1, GOAL_RESULT_Success, true)
            ai:AddTopGoal(GOAL_COMMON_Wait, 0.5, TARGET_LOCALPLAYER, 0, 0, 0)
            return true
        end
    end
    return false
end

