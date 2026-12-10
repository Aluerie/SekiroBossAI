REGISTER_GOAL_NO_UPDATE(GOAL_COMMON_UseItem, true)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_UseItem, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_UseItem, 0, "?A?C?e???C???f?b?N?X", 0)

function UseItem_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    ai:ChangeEquipItem(f1_local0)
    goal:AddSubGoal(GOAL_COMMON_Attack, 5, NPC_ATK_Item, TARGET_NONE, DIST_None)
end

function UseItem_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function UseItem_Terminate(ai, goal)
end

function UseItem_Interupt(ai, goal)
    return false
end

