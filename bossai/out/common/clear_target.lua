REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_ClearTarget, 0, "?N???A???^?[?Q?b?g", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_ClearTarget, 0, 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_ClearTarget, true)

function ClearTarget_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    if f1_local0 == AI_TARGET_TYPE__NORMAL_ENEMY then
        ai:ClearEnemyTarget()
    elseif f1_local0 == AI_TARGET_TYPE__SOUND then
        ai:ClearSoundTarget()
    elseif f1_local0 == AI_TARGET_TYPE__MEMORY_ENEMY then
        ai:ClearLastMemoryTargetPos()
    elseif f1_local0 == AI_TARGET_TYPE__INDICATION_POS then
        ai:ClearIndicationPosTarget()
    elseif f1_local0 == AI_TARGET_TYPE__CORPSE_POS then
        ai:ClearCorpsePosTarget()
    end
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
end

function ClearTarget_Update(ai, goal, dT)
    return GOAL_RESULT_Success
end

function ClearTarget_Terminate(ai, goal)
end

function ClearTarget_Interupt(ai, goal)
    return false
end

