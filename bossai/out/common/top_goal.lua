function TopGoal_Activate(ai, goal)
end

function TopGoal_Update(ai, goal)
    return GOAL_RESULT_Continue
end

function TopGoal_Terminate(ai, goal)
end

function TopGoal_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_CANNOT_MOVE) then
        local animationId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__CannotMoveAction)
        if ai:IsTouchBreakableObject() and animationId >= 0 and ai:IsLookToTarget(POINT_CurrRequestPosition, 90) then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_NonspinningAttack, -1, animationId, TARGET_NONE, DIST_None)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_CANNOT_MOVE_DisableInterupt) then
        local paramCannotMoveAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__CannotMoveAction)
        if ai:IsTouchBreakableObject() and paramCannotMoveAct >= 0 and ai:IsLookToTarget(POINT_CurrRequestPosition, 90) then
            goal:AddSubGoal_Front(GOAL_COMMON_NonspinningAttack, -1, paramCannotMoveAct, TARGET_NONE, DIST_None)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_HitEnemyWall) then
        local paramHomeBattleDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeBattleDist)
        local paramMaxHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__maxBackhomeDist)
        local distanceEnemy = ai:GetDist(TARGET_ENE_0)
        local f4_local3 = ai:GetMovePointEffectRange()
        local goalLife = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__BackHomeLife_OnHitEnemyWall)
        if goalLife > 0 then
            local f4_local5 = ai:GetDist_Point(POINT_INITIAL)
            if paramMaxHomeDist <= f4_local3 or paramHomeBattleDist <= distanceEnemy then
                if f4_local5 <= 1 then
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_LeaveTarget, goalLife, TARGET_ENE_0, 999, TARGET_ENE_0, true, -1)
                    return true
                else
                    goal:ClearSubGoal()
                    goal:AddSubGoal(GOAL_COMMON_BackToHome_With_Parry, goalLife):SetTargetRange(COMMON_OBSERVE_SLOT_FINISH_BACKHOME, paramHomeBattleDist, 999)
                    return true
                end
            end
        end
    end
    if ai:IsInterupt(INTERUPT_TargetOutOfRange) and ai:IsTargetOutOfRangeInterruptSlot(COMMON_OBSERVE_SLOT_FINISH_BACKHOME) then
        ai:Replanning()
        return true
    end
    if ai:IsInterupt(INTERUPT_WanderedOffPathRepath) then
        goal:ClearSubGoal()
        goal:AddSubGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
        return true
    end
    return false
end

function TopGoal_Update(ai, goal)
    return GOAL_RESULT_Continue
end

