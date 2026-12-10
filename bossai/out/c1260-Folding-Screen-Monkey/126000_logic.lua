RegisterTableLogic(126000)

Logic.Main = function (f1_arg0, ai)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5029)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 220010)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 107710)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110060)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 110015)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, 3126000)
    ai:DeleteObserve(0)
    local f1_local0 = 90
    local f1_local1 = 25
    local f1_local2 = 0
    local f1_local3 = 180
    local random = ai:GetRandam_Int(1, 100)
    local f1_local5 = P_R12
    local distancePointEvent = ai:GetDist(POINT_EVENT)
    if ai:HasSpecialEffectId(TARGET_SELF, 5022) and ai:HasSpecialEffectId(TARGET_SELF, 5025) then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 20016, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        return true
    end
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
    if _COMMON_AddStateTransitionGoal(ai) then
        return true
    end
    if ai:IsBattleState() == false and ai:IsCautionState() == false and ai:IsFindState() == false and ai:IsInsideTargetRegion(TARGET_SELF, 2002830) and ai:HasSpecialEffectId(TARGET_SELF, 5021) and ai:HasSpecialEffectId(TARGET_SELF, 5029) == false then
        ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 10, 20013, TARGET_SELF)
        return true
    elseif ai:IsBattleState() == false and ai:IsCautionState() == false and ai:IsFindState() == false and ai:IsInsideTargetRegion(TARGET_SELF, 2002870) and ai:IsEventFlag(62000705) and ai:HasSpecialEffectId(TARGET_SELF, 5020) and ai:HasSpecialEffectId(TARGET_SELF, 5029) == false then
        ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 21, 20006, TARGET_SELF)
        return true
    elseif ai:IsBattleState() == false and ai:IsCautionState() == false and ai:IsFindState() == false and ai:IsInsideTargetRegion(TARGET_SELF, 2002880) and ai:HasSpecialEffectId(TARGET_SELF, 5020) and ai:HasSpecialEffectId(TARGET_SELF, 5029) == false then
        ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 21, 20006, TARGET_SELF)
        return true
    end
    if ai:GetNumber(0) > 0 and ai:HasSpecialEffectId(TARGET_SELF, 5020) then
        if ai:GetNumber(0) == 1 then
            if distancePointEvent > 1 then
                f1_local5 = 2002859
                ai:SetEventMoveTarget(f1_local5)
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, 1, TARGET_SELF, false, -1)
            else
                ai:SetNumber(0, 0)
                ai:AddTopGoal(GOAL_COMMON_Wait, 10, TARGET_SELF, 0, 0, 0)
                return true
            end
        elseif ai:GetNumber(0) == 2 then
            if distancePointEvent > 1 then
                f1_local5 = 2002869
                ai:SetEventMoveTarget(f1_local5)
                ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, 1, TARGET_SELF, false, -1)
            else
                ai:SetNumber(0, 0)
                ai:AddTopGoal(GOAL_COMMON_Wait, 10, TARGET_SELF, 0, 0, 0)
                return true
            end
        end
    elseif ai:GetNumber(1) == 1 and ai:HasSpecialEffectId(TARGET_SELF, 5021) then
        if distancePointEvent > 1 then
            f1_local5 = 2002898
            ai:SetEventMoveTarget(f1_local5)
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, 1, TARGET_SELF, false, -1)
        else
            ai:SetNumber(1, 0)
            ai:AddTopGoal(GOAL_COMMON_Wait, 10, TARGET_SELF, 0, 0, 0)
            return true
        end
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 5020) or ai:HasSpecialEffectId(TARGET_SELF, 5021) then
        if ai:IsBattleState() or ai:IsFindState() then
            if ai:GetStringIndexedNumber("FirstSight") == 0 then
                ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f1_local0, f1_local1)
                if ai:HasSpecialEffectId(TARGET_SELF, 5020) then
                    ai:SetTimer(0, 7)
                    ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 10, 20005, TARGET_ENE_0)
                elseif ai:HasSpecialEffectId(TARGET_SELF, 5021) then
                    ai:SetTimer(0, 7)
                    ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 10, 20010, TARGET_ENE_0)
                end
            else
                _COMMON_SetBattleGoal(ai)
            end
            ai:SetStringIndexedNumber("FirstSight", 1)
        elseif ai:IsCautionState() then
            ai:AddTopGoal(GOAL_COMMON_Turn, 5, TARGET_ENE_0, 0, 0, 0)
            ai:SetStringIndexedNumber("FirstSight", 0)
        else
            COMMON_EzSetup(ai)
            ai:SetStringIndexedNumber("FirstSight", 0)
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 5022) then
        if ai:IsBattleState() or ai:IsFindState() then
            if ai:GetStringIndexedNumber("FirstSight") == 0 then
                ai:AddObserveArea(0, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, f1_local0, f1_local1)
                if ai:HasSpecialEffectId(TARGET_SELF, 5022) then
                    ai:SetTimer(0, 7)
                    ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 10, 20015, TARGET_ENE_0)
                end
            else
                COMMON_EzSetup(ai)
            end
            ai:SetStringIndexedNumber("FirstSight", 1)
        else
            COMMON_EzSetup(ai)
            ai:SetStringIndexedNumber("FirstSight", 0)
        end
    else
        COMMON_EzSetup(ai)
    end
end

Logic.Interrupt = function (f2_arg0, ai, f2_arg2)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) and ai:IsInsideObserve(0) then
        ai:Replanning()
        ai:DeleteObserve(0)
        return true
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if interruptEffect == 220010 then
            ai:ClearEnemyTarget()
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 110060 then
            ai:SetStringIndexedNumber("targetDeadFlag", 1)
            f2_arg2:ClearSubGoal()
            ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 1, TARGET_ENE_0, 9999, TARGET_SELF, true, -1)
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 110015 then
            ai:SetStringIndexedNumber("TargetDeadFlag", 0)
            f2_arg2:ClearSubGoal()
            ai:AddTopGoal(GOAL_COMMON_Wait, 0, TARGET_ENE_0, 0, 0, 0)
            return true
        elseif interruptEffect == 3126000 then
            ai:SetNumber(0, 0)
            ai:SetNumber(1, 0)
            f2_arg2:ClearSubGoal()
            ai:ClearEnemyTarget()
            ai:ClearSoundTarget()
            ai:ClearIndicationPosTarget()
            ai:ClearLastMemoryTargetPos()
            ai:Replanning()
            return true
        end
    end
    return false
end

