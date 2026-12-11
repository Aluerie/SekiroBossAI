RegisterTableLogic(102000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveRegion(30, TARGET_SELF, COMMON_REGION_FORCE_WALK_M11_0)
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
    if ai:GetStringIndexedNumber("firstSpRead") == 0 then
        ai:SetStringIndexedNumber("maxSp", ai:GetSp(TARGET_SELF))
        ai:SetStringIndexedNumber("firstSpRead", 1)
    end
    local random = ai:GetRandam_Int(1, 100)
    local f1_local1 = ai:GetHpLastTarget()
    local eventRequest = ai:GetEventRequest()
    if eventRequest == 10 then
        if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 1, 1040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        end
        ai:SetEventMoveTarget(9622492)
        ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 0.5, POINT_EVENT, 0, TARGET_SELF, true, -1)
        ai:SetStringIndexedNumber("findFlag", 1)
    else
        COMMON_EzSetup(ai)
    end
end

Logic.Interrupt = function (f2_arg0, ai, f2_arg2)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsInterupt(INTERUPT_EventRequest) then
        local eventRequest = ai:GetEventRequest()
        if eventRequest == 10 then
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

