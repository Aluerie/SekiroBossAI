RegisterTableLogic(502000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 200299)
    if COMMON_HiPrioritySetup(ai) then
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 220020) then
        if f1_arg0.KugutsuAct(ai, goal) then
            return true
        end
    elseif ai:IsFinishTimer(AI_TIMER_TEKIMAWASHI_REACTION) == false then
        JuzuReaction(ai, goal, 0, 20105)
        return true
    end
    COMMON_EzSetup(ai)
end

Logic.Interrupt = function (f2_arg0, ai, f2_arg2)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsInterupt(INTERUPT_EventRequest) then
        local eventRequest = ai:GetEventRequest()
        if eventRequest == 12 then
            ai:Replanning()
        end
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

