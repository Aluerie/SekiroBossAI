RegisterTableLogic(540000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 220010)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107710)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110015)
    local f1_local0 = ai:GetHpLastTarget()
    if COMMON_HiPrioritySetup(ai, COMMON_FLAG_BOSS) then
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

