function Nanimosinai11000_Logic(ai)
    ai:AddTopGoal(GOAL_COMMON_Wait, 5, TARGET_NONE, 0, 0, 0)
end

function Nanimosinai11000_Interupt(ai, goal)
    return false
end

