function CallTeam_Activate(ai, goal)
    local paramCallAction = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_CallActionId)
    local f1_local1 = goal:GetParam(1)
    ai:SetNumber(2, 1)
    ai:TeamHelp_ReserveCall()
    ai:TeamHelp_ValidateCall()
    ai:TurnTo(f1_local1)
    if ai:IsLookToTarget() == true then
        ai:SetAttackRequest(paramCallAction)
    end
end

function CallTeam_Update(ai, goal)
    local paramCallAction = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_CallActionId)
    local f2_local1 = goal:GetParam(1)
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

function CallTeam_Terminate(ai, goal)
    local number2 = ai:GetNumber(2)
    if number2 == 1 then
        ai:SetNumber(2, 9)
        ai:TeamHelp_Call()
    else
        ai:SetNumber(2, 1)
    end
end

function CallTeam_Interupt(ai, goal)
    local f4_local0 = goal:GetLife()
    if ai:IsInterupt(INTERUPT_Damaged) then
        ai:SetNumber(2, 4)
        return true
    end
    return false
end

