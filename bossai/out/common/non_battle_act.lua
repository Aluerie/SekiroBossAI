REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 0, "?G????????ûÐ???ym?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 1, "?G??????I???H", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 2, "????H", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 3, "????yTYPE?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 4, "????????????ym?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 5, "??@???S?[??", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_NonBattleAct, 6, "?p???I?t?Z?b?g", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_NonBattleAct, 0.1, 0.2)

function NonBattleAct_Activate(ai, goal)
    local walk = goal:GetParam(2)
    if ai:HasSpecialEffectId(TARGET_SELF, 5000) then
        walk = false
    elseif walk == 0 then
        walk = true
    else
        walk = false
    end
    if ai:IsValidPlatoon() == true and ai:IsPlatoonLeader() == false and not ai:HasSpecialEffectId(TARGET_SELF, 5002) then
        local f1_local1 = ai:GetPlatoonCommand()
        local f1_local2 = f1_local1:GetCommandNo()
        local distanceFormation = ai:GetDist(TARGET_TEAM_FORMATION)
        if f1_local2 == 5 then
            if ai:IsSearchTarget(TARGET_ENE_0) then
                local f1_local4 = goal:GetParam(7)
                local f1_local5 = goal:GetParam(6)
                goal:AddSubGoal(GOAL_COMMON_BackToHome_With_Parry, goal:GetLife())
            elseif distanceFormation < 1 then
                goal:AddSubGoal(GOAL_COMMON_Stay, 0.5, 0, TARGET_TEAM_FORMATION)
            else
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), TARGET_TEAM_FORMATION, AI_DIR_TYPE_CENTER, 0.1, TARGET_SELF, walk, 0, nil, AI_CALC_DIST_TYPE__XYZ, goal:GetParam(6), GUARD_GOAL_DESIRE_RET_Continue, false)
            end
        else
            NonBattleAct_Common(ai, goal)
        end
    elseif ai:IsValidPlatoon() == true and ai:IsPlatoonLeader() == true then
        NonBattleAct_Common(ai, goal)
    else
        NonBattleAct_Common(ai, goal)
    end
end

function NonBattleAct_Common(ai, goal)
    local f2_local0 = ai:GetPrevMovePointNumber()
    local f2_local1 = ai:GetMovePointWaitTime(f2_local0)
    local f2_local2 = ai:GetMovePointAnimId(f2_local0)
    ai:SetStringIndexedNumber("RouteMoveAction:prevPoint ", f2_local0)
    ai:SetStringIndexedNumber("RouteMoveAction:AnimId  ", ai:GetMovePointAnimId(f2_local0))
    ai:SetStringIndexedNumber("RouteMoveAction:WaitTime", ai:GetMovePointWaitTime(f2_local0))
    local f2_local3 = ai:GetMovePointNumber()
    local walk = goal:GetParam(2)
    if ai:HasSpecialEffectId(TARGET_SELF, 5000) then
        walk = false
    elseif walk == 0 then
        walk = true
    else
        walk = false
    end
    if ai:GetStringIndexedNumber("NonBattleAct_FailedPathMove") > 0 then
        local f2_local5 = ai:GetActTypeOnNonBattleFailedPathEnd()
        if AI_FAILED_PATH_NONBTL_ACT_TYPE__STAY == f2_local5 then
            goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, turn_tgt)
        elseif AI_FAILED_PATH_NONBTL_ACT_TYPE__WALK_AROUND == f2_local5 then
            goal:AddSubGoal(GOAL_COMMON_WalkAround, -1, 0.5, walk)
        end
    elseif f2_local3 >= 0 then
        if ai:HasSpecialEffectId(TARGET_SELF, 205070) or ai:HasSpecialEffectId(TARGET_SELF, 205071) then
            goal:AddSubGoal(GOAL_COMMON_Wait, 5, TARGET_SELF, 0, 0, 0)
        elseif ai:IsSearchTarget(TARGET_ENE_0) then
            local f2_local5 = goal:GetParam(7)
            local f2_local6 = goal:GetParam(6)
            goal:AddSubGoal(GOAL_COMMON_BackToHome_With_Parry, goal:GetLife())
        elseif ai:HasSpecialEffectId(TARGET_SELF, 5001) then
            if goal:GetLastResult() == GOAL_RESULT_Success then
                local f2_local5 = ai:GetPrevMovePointNumber()
                local goalLife = ai:GetMovePointWaitTime(f2_local5)
                local animationId = ai:GetMovePointAnimId(f2_local5)
                if animationId > 0 then
                    goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, 20, animationId, TARGET_SELF)
                end
                if goalLife > 0 then
                    goal:AddSubGoal(GOAL_COMMON_Wait, goalLife)
                end
                ai:SetStringIndexedNumber("RouteMoveAction:prevPoint ", f2_local5)
                ai:SetStringIndexedNumber("RouteMoveAction:AnimId  ", ai:GetMovePointAnimId(f2_local5))
                ai:SetStringIndexedNumber("RouteMoveAction:WaitTime", ai:GetMovePointWaitTime(f2_local5))
            end
            goal:AddSubGoal(GOAL_COMMON_Turn, 3, POINT_MOVE_POINT, 30, goal:GetParam(6), 0, true)
            goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, 0, TARGET_SELF, walk, 0, 0, AI_CALC_DIST_TYPE__XYZ, goal:GetParam(6), GUARD_GOAL_DESIRE_RET_Continue, false)
        else
            if goal:GetLastResult() == GOAL_RESULT_Success then
                local f2_local5 = ai:GetPrevMovePointNumber()
                local goalLife = ai:GetMovePointWaitTime(f2_local5)
                local animationId = ai:GetMovePointAnimId(f2_local5)
                if animationId > 0 then
                    goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, 20, animationId, TARGET_SELF)
                end
                if goalLife > 0 then
                    goal:AddSubGoal(GOAL_COMMON_Wait, goalLife)
                end
                if animationId > 0 or goalLife > 0 then
                    goal:AddSubGoal(GOAL_COMMON_Turn, 3, POINT_MOVE_POINT, 45, -1, GOAL_RESULT_Success, true)
                end
                ai:SetStringIndexedNumber("RouteMoveAction:prevPoint ", f2_local5)
                ai:SetStringIndexedNumber("RouteMoveAction:AnimId  ", ai:GetMovePointAnimId(f2_local5))
                ai:SetStringIndexedNumber("RouteMoveAction:WaitTime", ai:GetMovePointWaitTime(f2_local5))
            end
            local f2_local5 = ai:GetMovePointNumber()
            local f2_local6 = ai:GetMovePointWaitTime(f2_local5)
            local f2_local7 = ai:GetMovePointAnimId(f2_local5)
            if f2_local7 > 0 or f2_local6 > 0 then
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhere, goal:GetLife(), POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, 0, TARGET_SELF, walk, 0, 0, AI_CALC_DIST_TYPE__XYZ, goal:GetParam(6), GUARD_GOAL_DESIRE_RET_Continue, false)
            else
                goal:AddSubGoal(GOAL_COMMON_MoveToSomewhereSmooth, goal:GetLife(), POINT_MOVE_POINT, AI_DIR_TYPE_CENTER, 0, TARGET_SELF, walk, 0, goal:GetParam(6), GUARD_GOAL_DESIRE_RET_Continue, false)
            end
        end
    else
        local f2_local5 = ai:GetMovePointEffectRange()
        local turnTarget = goal:GetParam(3)
        local f2_local7 = goal:GetParam(4)
        local animationId = ai:GetSmallActAnimId()
        local goalLife = ai:GetSmallActPreWaitTime()
        local goalLife_2 = ai:GetSmallActPostWaitTime()
        ai:SetStringIndexedNumber("changePosition", ai:IsChangeInitialPosition())
        if f2_local7 == 0 then
            f2_local7 = 1
        end
        if f2_local7 < f2_local5 then
            local f2_local11 = goal:GetParam(7)
            if ai:HasSpecialEffectId(TARGET_SELF, 205070) or ai:HasSpecialEffectId(TARGET_SELF, 205071) then
                goal:AddSubGoal(GOAL_COMMON_Wait, 5, TARGET_SELF, 0, 0, 0)
            else
                local f2_local12 = goal:GetParam(7)
                local f2_local13 = goal:GetParam(6)
                goal:AddSubGoal(GOAL_COMMON_BackToHome_With_Parry, goal:GetLife())
            end
        else
            ai:SetStringIndexedNumber("SmallAct:toutatsu ", 1)
            if ai:GetMovePointType() == 6 then
                goal:AddSubGoal(GOAL_COMMON_WalkAround, -1, 0.5, true)
            elseif ai:IsChangeInitialPosition() == false and animationId >= 0 then
                goal:AddSubGoal(GOAL_COMMON_Turn, 3, POINT_INIT_POSE, 15, -1, GOAL_RESULT_Success, true)
                goal:AddSubGoal(GOAL_COMMON_Wait, goalLife)
                goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, 20, animationId, TARGET_SELF)
                goal:AddSubGoal(GOAL_COMMON_Wait, goalLife_2)
                ai:SetStringIndexedNumber("SmallAct:animeId ", animationId)
                ai:SetStringIndexedNumber("SmallAct:preWaitTime ", goalLife)
                ai:SetStringIndexedNumber("SmallAct:postWaitTime ", goalLife_2)
            elseif goal:IsExistParam(5) then
                local goalId = goal:GetParam(5)
                if goalId > 0 then
                    goal:AddSubGoal(goalId, goal:GetLife())
                else
                    local animationId_2 = ai:GetMovePointAnimId(f2_local0)
                    if animationId_2 > 0 and ai:GetNumber(AI_NUMBER_LAST_POINT_ACTION) == 0 then
                        local f2_local13 = ai:GetPrevMovePointNumber()
                        local goalLife_3 = ai:GetMovePointWaitTime(f2_local13)
                        if animationId_2 > 0 then
                            goal:AddSubGoal(GOAL_COMMON_Turn, 3, POINT_INIT_POSE, 30, goal:GetParam(6), 0, true)
                            goal:AddSubGoal(GOAL_COMMON_WaitWithAnime, 20, animationId_2, POINT_INIT_POSE):TimingSetNumber(AI_NUMBER_LAST_POINT_ACTION, 1, AI_TIMING_SET__ACTIVATE)
                        end
                        if goalLife_3 > 0 then
                            goal:AddSubGoal(GOAL_COMMON_Wait, goalLife_3)
                        end
                        ai:SetStringIndexedNumber("RouteMoveAction:prevPoint ", f2_local13)
                        ai:SetStringIndexedNumber("RouteMoveAction:AnimId  ", ai:GetMovePointAnimId(f2_local13))
                        ai:SetStringIndexedNumber("RouteMoveAction:WaitTime", ai:GetMovePointWaitTime(f2_local13))
                    end
                    if ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_NOT_TURN_TO_POINT_INITIAL) then
                        goal:AddSubGoal(GOAL_COMMON_Wait, 10)
                    else
                        goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, turnTarget)
                    end
                end
            elseif ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_NOT_TURN_TO_POINT_INITIAL) then
                goal:AddSubGoal(GOAL_COMMON_Wait, 10)
            else
                goal:AddSubGoal(GOAL_COMMON_Stay, goal:GetLife(), 0, turnTarget)
            end
        end
    end
end

function NonBattleAct_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function NonBattleAct_Terminate(ai, goal)
end

function NonBattleAct_Interupt(ai, goal)
    local isInterrupt = false
    if not isInterrupt then
        isInterrupt = ai:IsInterupt(INTERUPT_Damaged_Stranger)
    end
    if not isInterrupt then
        isInterrupt = ai:IsInterupt(INTERUPT_Damaged)
    end
    if isInterrupt then
        goal:SetTimer(1, 99999)
        return true
    end
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) and (ai:IsValidPlatoon() ~= true or ai:IsPlatoonLeader() ~= true) then
        ai:ResetInitialPosition()
        ai:SetStringIndexedNumber("NonBattleAct_FailedPathMove", 1)
        local f5_local1 = ai:GetActTypeOnNonBattleFailedPathEnd()
        if AI_FAILED_PATH_NONBTL_ACT_TYPE__WALK_AROUND == f5_local1 then
            ai:SetNonBattleWalkAroundMode(true)
        end
        ai:Replanning()
        return true
    end
    return false
end

