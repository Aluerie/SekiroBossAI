RegisterTableLogic(140010)

Logic.Main = function (f1_arg0, ai)
    if COMMON_HiPrioritySetup(ai) then
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 205080) and _COMMON_AddStateTransitionGoal(ai, COMMON_FLAG_BOSS) then
        return true
    else
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 220020) then
        if f1_arg0.KugutsuAct(ai, goal) then
            return true
        end
    elseif ai:IsFinishTimer(AI_TIMER_TEKIMAWASHI_REACTION) == false then
        local paramBattleGoal = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__battleGoalID)
        if paramBattleGoal == GOAL_Kenkaku_weak_140000_Battle then
            JuzuReaction(ai, goal, 0, 20105)
        else
            JuzuReaction(ai, goal, 1, 20105)
        end
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 205080) then
        _COMMON_SetBattleGoal(ai)
    else
        COMMON_EzSetup(ai)
    end
end

Logic.Interrupt = function (f2_arg0, f2_arg1, f2_arg2)
    return false
end

Logic.KugutsuAct = function (ai, f3_arg1)
    if ai:IsBattleState() == false and ai:IsFindState() == false then
        ai:AddTopGoal(GOAL_KugutsuAct_20000_Battle, -1)
        return true
    end
    return false
end

