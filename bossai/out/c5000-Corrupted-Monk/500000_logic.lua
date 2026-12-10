RegisterTableLogic(500000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110015)
    local f1_local0 = ai:GetHpLastTarget()
    if COMMON_HiPrioritySetup(ai) then
        return true
    end
    if ai:IsFindState() or ai:IsBattleState() then
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) and false then
        end
    elseif ai:IsCautionState() then
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) and false then
        end
    else
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) then
        else
        end
        ai:SetStringIndexedNumber("TargetDeadFlag", 0)
    end
    COMMON_EzSetup(ai)
end

Logic.Interrupt = function (f2_arg0, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 110060 then
            ai:SetStringIndexedNumber("TargetDeadFlag", 1)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 0, TARGET_ENE_0, 0, 0, 0)
            return true
        elseif interruptEffect == 110015 then
            ai:SetStringIndexedNumber("TargetDeadFlag", 0)
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait, 0, TARGET_ENE_0, 0, 0, 0)
            return true
        elseif interruptEffect == 110060 then
            ai:SetStringIndexedNumber("targetDeadFlag", 1)
            ai:Replanning()
            retval = false
        elseif interruptEffect == 110015 then
            ai:SetStringIndexedNumber("targetDeadFlag", 0)
            ai:Replanning()
            retval = false
        end
    end
    return false
end

