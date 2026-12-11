RegisterTableLogic(140000)

Logic.Main = function (f1_arg0, ai)
    if COMMON_HiPrioritySetup(ai) then
        return true
    end
    if ai:GetStringIndexedNumber("firstSpRead") == 0 then
        ai:SetStringIndexedNumber("maxSp", ai:GetSp(TARGET_SELF))
        ai:SetStringIndexedNumber("firstSpRead", 1)
    end
    if ai:GetStringIndexedNumber("firstHpRead") == 0 then
        ai:SetStringIndexedNumber("maxHp", ai:GetHpRate(TARGET_SELF))
        ai:SetStringIndexedNumber("firstHpRead", 1)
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
    COMMON_EzSetup(ai)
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

