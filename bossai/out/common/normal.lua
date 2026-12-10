function Normal_Activate(ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f1_local3 = 2
    local f1_local4 = 4
    local f1_local5 = 0
    local animationId = 3000
    local animationId_2 = 3000
    local animationId_3 = 3000
    local stopDist = 3
    local stopDist_2 = 1
    local stopDist_3 = 3
    local f1_local12 = 20
    local f1_local13 = 30
    local f1_local14 = 40
    local stopDist_4 = 1.5
    local stopDist_5 = 3.5
    local stopDist_6 = 5.5
    local f1_local18 = 40
    local f1_local19 = 30
    local f1_local20 = 20
    local f1_local21 = 6
    local f1_local22 = 0
    local f1_local23 = 9
    local stopDist_7 = 7
    local stopDist_8 = 3
    if distanceEnemy <= f1_local21 then
        if distanceEnemy < f1_local3 then
            if random <= f1_local12 then
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist, TARGET_ENE_0, true)
            else
                goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId, TARGET_ENE_0, DIST_Near, 0)
                if random_2 <= f1_local18 then
                    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist_4, TARGET_ENE_0, true)
                end
            end
        elseif distanceEnemy < f1_local4 then
            if random <= f1_local13 then
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist_2, TARGET_ENE_0, true)
            else
                goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId_2, TARGET_ENE_0, DIST_Near, 0)
                if random_2 <= f1_local19 then
                    goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist_5, TARGET_ENE_0, true)
                end
            end
        elseif random <= f1_local14 then
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist_3, TARGET_ENE_0, true)
        else
            goal:AddSubGoal(GOAL_COMMON_Attack, 10, animationId_3, TARGET_ENE_0, DIST_Near, 0)
            if random_2 <= f1_local20 then
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 5, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist_6, TARGET_ENE_0, true)
            end
        end
    elseif distanceEnemy <= f1_local23 then
        goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist_8, TARGET_ENE_0, true)
    else
        goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist_7, TARGET_ENE_0, false)
        goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, 10, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist_8, TARGET_ENE_0, true)
    end
end

function Normal_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function Normal_Terminate(ai, goal)
end

function Normal_Interupt(ai, goal)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    local f4_local3 = 3
    local f4_local4 = 50
    local guardStateId = 9910
    local f4_local6 = 3
    local f4_local7 = 50
    local animationId = 3300
    local f4_local9 = 3
    local f4_local10 = 75
    local animationId_2 = 3300
    local f4_local12 = 3
    local f4_local13 = 40
    local animationId_3 = 3000
    if ai:IsInterupt(INTERUPT_FindAttack) and distanceEnemy <= f4_local3 and random <= f4_local4 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Guard, 5, guardStateId, TARGET_ENE_0, 0, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_MissSwing) and distanceEnemy < f4_local6 and random <= f4_local7 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 5, animationId, TARGET_ENE_0, DIST_Near, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_GuardBreak) and distanceEnemy < f4_local9 and random <= f4_local10 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 5, animationId_2, TARGET_ENE_0, DIST_Near, 0)
        return true
    end
    if ai:IsInterupt(INTERUPT_GuardFinish) and distanceEnemy < f4_local12 and random <= f4_local13 then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Attack, 5, animationId_3, TARGET_ENE_0, DIST_Near, 0)
        return true
    end
    return false
end

