RegisterTableGoal(GOAL_COMMON_FlexibleSideWayMove, "FlexibleSideWayMove")
REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_FlexibleSideWayMove, true)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 0, "???D??x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 1, "?E?D??x", 1)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 2, "??????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 3, "???S????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 4, "????p?x", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 5, "?h??m??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 6, "?????", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_FlexibleSideWayMove, 7, "??™¦??", 0)

Goal.Activate = function (self, ai, goal)
    local distTarget = goal:GetParam(2)
    local distance = ai:GetDist(distTarget)
    local f1_local2 = goal:GetParam(6)
    local f1_local3 = goal:GetParam(7)
    local f1_local4 = goal:GetParam(5)
    if distance < f1_local2 or f1_local3 < distance then
        return
    end
    local f1_local5 = {}
    local f1_local6 = {}
    local f1_local7 = {AI_DIR_TYPE_L, AI_DIR_TYPE_R}
    local f1_local8 = {-90, 90}
    local maxDistance = goal:GetParam(3)
    local angleThreshold = goal:GetParam(4)
    for guardStateId = 0, 1, 1 do
        if goal:GetParam(guardStateId) >= 0 then
            local f1_local14 = table.getn(f1_local5) + 1
            for f1_local15 = 1, f1_local14 - 1, 1 do
                if f1_local5[f1_local15] < goal:GetParam(guardStateId) then
                    f1_local14 = f1_local15
                    break
                end
            end
            table.insert(f1_local5, f1_local14, goal:GetParam(guardStateId))
            table.insert(f1_local6, f1_local14, guardStateId + 1)

        end
    end
    local guardStateId = -1
    if ai:GetRandam_Float(0, 100) < f1_local4 then
        guardStateId = 9910
    end
    for f1_local12 = 1, 2, 1 do
        for f1_local15 = 1, table.getn(f1_local5), 1 do
            local angle = f1_local7[f1_local6[f1_local15]]
            if ai:IsExistMeshOnLine(TARGET_SELF, angle, maxDistance) and (not ai:IsExistChrOnLineSpecifyAngle(TARGET_SELF, f1_local8[f1_local6[f1_local15]], maxDistance, AI_SPA_DIR_TYPE_TargetF) or f1_local12 == 2) then
                if angle == AI_DIR_TYPE_L then
                    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goal:GetLife(), distTarget, 0, angleThreshold, true, true, guardStateId, 1)
                elseif angle == AI_DIR_TYPE_R then
                    goal:AddSubGoal(GOAL_COMMON_SidewayMove, goal:GetLife(), distTarget, 1, angleThreshold, true, true, guardStateId, 1)
                end
                return
            end
        end
    end


end

Goal.Update = function (self, ai, goal)
    if goal:GetSubGoalNum() <= 0 then
        return GOAL_RESULT_Success
    end
    local distTarget = goal:GetParam(2)
    local distance = ai:GetDist(distTarget)
    local f2_local2 = goal:GetParam(6)
    local f2_local3 = goal:GetParam(7)
    if distance < f2_local2 or f2_local3 < distance then
        return GOAL_RESULT_Success
    end
    return GOAL_RESULT_Continue
end

