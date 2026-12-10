guardId = 0

function DS2PGTest14000_Battle_Activate(ai, goal)
    if ai:GetDist(TARGET_ENE_0) < 1 then
        goal:AddSubGoal(GOAL_COMMON_ComboAttack, 10, NPC_ATK_NormalR, TARGET_ENE_0, 3, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, TARGET_SELF, false, -1)
    end
end

function DS2PGTest14000_Battle_Update(ai, goal)
    if ai:GetDist(TARGET_ENE_0) > 20 then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

function DS2PGTest14000_Battle_Terminate(ai, goal)
end

function DS2PGTest14000_Battle_Interupt(ai, goal)
end

