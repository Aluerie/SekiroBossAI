RegisterTableLogic(520000)

Logic.Main = function (f1_arg0, ai)
    if ai:IsBattleState() then
        _COMMON_SetBattleGoal(ai)
    else
        ai:AddTopGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
    end
end

Logic.Interrupt = function (f2_arg0, f2_arg1, f2_arg2)
    return false
end

