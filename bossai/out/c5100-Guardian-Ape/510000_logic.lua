RegisterTableLogic(510000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 220010)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107710)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110015)
    ai:DeleteObserve(COMMON_OBSERVE_SLOT_BATTLE_STEALTH)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if COMMON_HiPrioritySetup(ai, COMMON_FLAG_BOSS) then
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 200031) == false and ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_SMOKE_SCREEN) and ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_HIDE_IN_BUSH) and ai:IsVisibleCurrTarget() == false then
        ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 30, 20030, TARGET_SELF)
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 20031, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        ai:AddObserveChrDmyArea(COMMON_OBSERVE_SLOT_BATTLE_STEALTH, TARGET_ENE_0, 7, 90, 120, 30, 4)
        return true
    end
    local f1_local1 = ai:GetHpLastTarget()
    if ai:IsFindState() or ai:IsBattleState() then
        _COMMON_SetBattleGoal(ai)
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) and false then
        end
    elseif ai:IsCautionState() then
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) and false then
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200004) then
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) then
    else
    end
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
        elseif interruptEffect == 110060 then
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
    if ai:IsInterupt(INTERUPT_Damaged) and ai:HasSpecialEffectId(TARGET_SELF, 3510060) and ai:HasSpecialEffectId(TARGET_SELF, 200031) == false then
        ai:DeleteObserve(COMMON_OBSERVE_SLOT_BATTLE_STEALTH)
        goal:ClearSubGoal()
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 1, 20031, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) then
        if ai:IsVisibleCurrTarget() then
            if ai:HasSpecialEffectId(TARGET_SELF, 3510060) and ai:HasSpecialEffectId(TARGET_SELF, 200031) == false then
                ai:DeleteObserve(COMMON_OBSERVE_SLOT_BATTLE_STEALTH)
                goal:ClearSubGoal()
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 1, 20031, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            end
        else
            ai:DeleteObserve(COMMON_OBSERVE_SLOT_BATTLE_STEALTH)
            ai:AddObserveChrDmyArea(COMMON_OBSERVE_SLOT_BATTLE_STEALTH, TARGET_ENE_0, 7, 90, 120, 30, 4)
            return false
        end
    end
    return false
end

