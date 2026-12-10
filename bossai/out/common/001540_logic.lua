function Wataa1540_Logic(ai)
    ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, -1, POINT_AutoWalkAroundTest, AI_DIR_TYPE_CENTER, 1, TARGET_LOCALPLAYER, false)
end

function Wataa1540_Interupt(ai, goal)
    return false
end

