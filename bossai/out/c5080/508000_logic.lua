RegisterTableLogic(508000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 220010)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107710)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110015)
    if COMMON_HiPrioritySetup(ai, COMMON_FLAG_BOSS) then
        return true
    end
    if ai:IsFindState() or ai:IsBattleState() then
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
            if ai:GetStringIndexedNumber("findFlag") == 0 then
                ai:AddTopGoal(GOAL_COMMON_EndureAttack, 0.1, 401040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                if false then
                end
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) then
        else
        end
        ai:SetStringIndexedNumber("findFlag", 1)
    elseif ai:IsCautionState() then
        ai:SetStringIndexedNumber("findFlag", 0)
    else
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
            ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 2), TARGET_SELF, 0, 0, 0)
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 3, 401000, TARGET_SELF, 9999, 0, 0, 0, 0)
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) then
        else
        end
        ai:SetStringIndexedNumber("findFlag", 0)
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

