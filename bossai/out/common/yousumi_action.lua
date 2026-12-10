RegisterTableGoal(GOAL_COMMON_YousumiAct, "YousumiAct")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_YousumiAct, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_YousumiAct, 0, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_YousumiAct, 1, "???p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_YousumiAct, 2, "????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_YousumiAct, 3, "?p???I?t?Z?b?g", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_YousumiAct, 4, "?????S?[???????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_YousumiAct, 5, "??????S?[???????", 0)

Goal.Activate = function (self, ai, goal)
    local f1_local0 = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    local f1_local2 = goal:GetParam(2)
    local f1_local3 = goal:GetParam(3)
    local goalLife = goal:GetParam(4)
    local f1_local5 = goal:GetParam(5)
    if goalLife == 0 then
        goalLife = 1
    end
    if f1_local5 == 0 then
        f1_local5 = 2.5
    end
    local f1_local6 = goal:GetLife()
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    local f1_local9 = 1
    local f1_local10 = 30
    local f1_local11 = distanceYEnemy / math.sin(math.rad(f1_local1))
    local f1_local12 = distanceYEnemy / math.sin(math.rad(f1_local2))
    local random = ai:GetRandam_Int(0, 1)
    local f1_local14 = true
    local stopDist = 2.5
    local guardStateId = -1
    if f1_local3 == 9910 then
        guardStateId = 9910
    end
    local f1_local17 = SpaceCheck_SidewayMove(ai, goal, 1)
    if f1_local17 == 0 then
        random = 0
    elseif f1_local17 == 1 then
        random = 1
    elseif f1_local17 == 2 then
    else
    end
    local moveTarget = TARGET_ENE_0
    if ai:CheckDoesExistPathWithSetPoint(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
        moveTarget = POINT_UnreachTerminate
        distanceEnemy = ai:GetDist_Point(POINT_UnreachTerminate)
        stopDist = 0.5
    end
    if ai:GetStringIndexedNumber("Reach_EndOnFailedPath") == 1 then
        ai:SetStringIndexedNumber("Reach_EndOnFailedPath", 0)
    elseif f1_local10 <= distanceEnemy then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 1.5, moveTarget, f1_local10 - 0.5, TARGET_SELF, false, guardStateId)
    elseif distanceYEnemy > 0 then
        if f1_local12 <= distanceEnemy then
            if distanceEnemy <= stopDist then
            elseif distanceEnemy - f1_local12 >= 5 and f1_local0 == false then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 1.5, moveTarget, stopDist, TARGET_SELF, false, guardStateId)
            else
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, moveTarget, stopDist, TARGET_SELF, true, guardStateId)
            end
        elseif distanceEnemy <= f1_local11 then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 180) then
                if SpaceCheck(ai, goal, 180, 1.5) == true then
                    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, 50, TARGET_ENE_0, true, guardStateId)
                end
            elseif SpaceCheck(ai, goal, 0, 0.5) == true then
                goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, 50, TARGET_ENE_0, true, guardStateId)
            else
                goal:AddSubGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 0, 0, 0, 0)
                if false then
                end
            end
        end
    elseif SpaceCheck(ai, goal, 0, 0.5) == false then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, 50, TARGET_ENE_0, true, guardStateId)
    elseif distanceEnemy <= stopDist then
    elseif SpaceCheck(ai, goal, 0, 4) == true and f1_local0 == false then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 1.5, moveTarget, stopDist, TARGET_SELF, false, guardStateId)
    elseif SpaceCheck(ai, goal, 0, 3) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 3, moveTarget, stopDist, TARGET_SELF, true, guardStateId)
    else
    end
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

Goal.Interrupt = function (self, ai, goal)
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Wait_On_FailedPath, 0.5, 0.1)
        return true
    end
    return false
end

