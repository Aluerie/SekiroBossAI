function TeamCallHelp_Activate(ai, goal)
    local paramCallAction = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_CallActionId)
    local f1_local1 = goal:GetParam(0)
    ai:TeamHelp_ReserveCall()
    ai:TurnTo(f1_local1)
    if ai:IsLookToTarget() == true then
        ai:SetAttackRequest(paramCallAction)
    end
end

function TeamCallHelp_Update(ai, goal)
    local paramCallAction = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_CallActionId)
    local f2_local1 = goal:GetParam(0)
    if goal:GetLife() <= 0 then
        return GOAL_RESULT_Success
    end
    if ai:IsFinishAttack() then
        return GOAL_RESULT_Success
    end
    if ai:IsLookToTarget() == true then
        if ai:IsStartAttack() == false then
            ai:SetAttackRequest(paramCallAction)
        end
    else
        ai:TurnTo(f2_local1)
    end
    return GOAL_RESULT_Continue
end

function TeamCallHelp_Terminate(ai, goal)
    ai:TeamHelp_Call()
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_TeamCallHelp, true)

function TeamCallHelp_Interupt(ai, goal)
    return false
end

