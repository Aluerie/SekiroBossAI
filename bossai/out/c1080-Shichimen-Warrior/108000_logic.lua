RegisterTableLogic(108000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 230541)
    if COMMON_HiPrioritySetup(ai) then
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 220020) then
        if f1_arg0.KugutsuAct(ai, goal) then
            return true
        end
    elseif ai:IsFinishTimer(AI_TIMER_TEKIMAWASHI_REACTION) == false then
        JuzuReaction(ai, goal, 1, 20105)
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

Logic.KugutsuAct = function (ai, f3_arg1)
    if ai:IsBattleState() == false and ai:IsFindState() == false then
        ai:AddTopGoal(GOAL_KugutsuAct_20000_Battle, -1)
        return true
    end
    return false
end

