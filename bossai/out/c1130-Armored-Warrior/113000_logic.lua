RegisterTableLogic(113000)

Logic.Main = function (f1_arg0, f1_arg1)
    if COMMON_HiPrioritySetup(f1_arg1) then
        return true
    end
    if f1_arg1:IsFinishTimer(AI_TIMER_TEKIMAWASHI_REACTION) == false then
        JuzuReaction(f1_arg1, goal, 1, 20105)
        return true
    end
    COMMON_EzSetup(f1_arg1)
end

Logic.Interrupt = function (f2_arg0, ai, f2_arg2)
    if ai:IsInterupt(INTERUPT_EventRequest) then
        local eventRequest = ai:GetEventRequest()
        if eventRequest == 12 then
            ai:Replanning()
        end
    end
    return false
end

