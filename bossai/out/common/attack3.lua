REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack3, 0, "EzState???", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack3, 1, "?U?????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack3, 2, "?????????yType?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack3, 3, "?U???O??????y?b?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack3, 4, "???????p?x?y?x?z", 0)
REGISTER_DBG_GOAL_PARAM(GOAL_COMMON_Attack3, 5, "?K???????????H", 0)
REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_Attack3, 0, 0)
REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_Attack3, true)

function Attack3_Activate(ai, goal)
    local f1_local0 = goal:GetParam(0)
    local f1_local1 = goal:GetParam(1)
    local f1_local2 = goal:GetParam(3)
    local f1_local3 = goal:GetParam(4)
    if f1_local2 < 0 then
        f1_local2 = 1.5
    end
    if f1_local3 < 0 then
        f1_local3 = 10
    end
    goal:SetNumber(0, f1_local3)
    goal:SetTimer(0, f1_local2)
    ai:TurnTo(f1_local1)
    if ai:IsLookToTarget(f1_local3) then
        ai:SetAttackRequest(f1_local0)
    end
    goal:AddGoalScopedTeamRecord(COORDINATE_TYPE_Attack, f1_local1, 0)
end

function Attack3_Update(ai, goal)
    local f2_local0 = goal:GetParam(0)
    local distTarget = goal:GetParam(1)
    local f2_local2 = goal:GetParam(2)
    local number0 = goal:GetNumber(0)
    local f2_local4 = goal:GetParam(5)
    if ai:IsFinishAttack() then
        local distance = ai:GetDist(distTarget)
        local f2_local6 = ai:GetDistParam(f2_local2)
        if ai:IsHitAttack() then
            return GOAL_RESULT_Success
        elseif f2_local6 < distance then
            if f2_local4 == 0 then
                return GOAL_RESULT_Failed
            else
                return GOAL_RESULT_Success
            end
        else
            return GOAL_RESULT_Success
        end
    end
    if ai:IsStartAttack() == false then
        if ai:IsLookToTarget(number0) then
            ai:SetAttackRequest(f2_local0)
        elseif goal:IsFinishTimer(0) then
            ai:SetAttackRequest(f2_local0)
        end
    end
    ai:TurnTo(distTarget)
    return GOAL_RESULT_Continue
end

function Attack3_Terminate(ai, goal)
end

function Attack3_Interupt(ai, goal)
    return false
end

