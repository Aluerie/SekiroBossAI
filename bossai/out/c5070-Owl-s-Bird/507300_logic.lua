RegisterTableLogic(507300)

Logic.Main = function (f1_arg0, ai)
    local eventRequest = ai:GetEventRequest()
    if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        _COMMON_SetBattleGoal(ai)
    elseif eventRequest == 30 then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 3030, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 20000, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    else
        ai:AddTopGoal(GOAL_COMMON_Wait, 10, TARGET_SELF, 0, 0, 0)
    end
end

Logic.Interrupt = function (f2_arg0, ai, f2_arg2)
    if ai:IsInterupt(INTERUPT_EventRequest) then
        ai:Replanning()
        return true
    end
    return false
end

