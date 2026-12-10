REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_KeepDistYAxis, 0.5, 0.6)

function KeepDistYAxis_Activate(ai, goal)
    goal:SetNumber(0, 0)
    local f1_local0 = goal:GetParam(3)
    ai:TurnTo(f1_local0)
    local distTarget = goal:GetParam(0)
    local distanceY = ai:GetDistYSigned(distTarget)
    local f1_local3 = goal:GetParam(1)
    local f1_local4 = goal:GetParam(2)
    if f1_local3 <= -distanceY and -distanceY <= f1_local4 then
        goal:SetNumber(0, 2)
    end
end

function KeepDistYAxis_Update(ai, goal)
    if goal:GetNumber(0) == 2 then
        return GOAL_RESULT_Success
    end
    local f2_local0 = goal:GetParam(3)
    ai:TurnTo(f2_local0)
    local distTarget = goal:GetParam(0)
    local distanceY = ai:GetDistYSigned(distTarget)
    local f2_local3 = goal:GetParam(1)
    local f2_local4 = goal:GetParam(2)
    if f2_local3 <= -distanceY and -distanceY <= f2_local4 then
        goal:SetNumber(0, 1)
    end
    if ai:IsStartAttack() == false or ai:IsEnableCancelMove() then
        if goal:GetNumber(0) ~= 0 then
            goal:SetNumber(0, 0)
            return GOAL_RESULT_Success
        elseif -distanceY < f2_local3 then
            ai:SetAttackRequest(705)
        elseif f2_local4 < -distanceY then
            ai:SetAttackRequest(706)
        end
    end
    return GOAL_RESULT_Continue
end

function KeepDistYAxis_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_KeepDistYAxis, true)

function KeepDistYAxis_Interupt(ai, goal)
    return false
end

