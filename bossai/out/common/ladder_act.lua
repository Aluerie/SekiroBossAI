REGISTER_GOAL_NO_SUB_GOAL(GOAL_COMMON_LadderAct, true)

function _GetId(f1_arg0, f1_arg1)
    local f1_local0 = false
    if f1_arg1:IsNpcPlayer() or f1_arg1:IsLocalPlayer() then
        f1_local0 = true
    end
    local f1_local1 = f1_arg0
    if f1_local0 == true then
        if f1_arg0 == 7210 then
            f1_local1 = NPC_ATK_Ladder_10
        elseif f1_arg0 == 7211 then
            f1_local1 = NPC_ATK_Ladder_11
        elseif f1_arg0 == 7212 then
            f1_local1 = NPC_ATK_Ladder_12
        elseif f1_arg0 == 7213 then
            f1_local1 = NPC_ATK_Ladder_13
        elseif f1_arg0 == 7220 then
            f1_local1 = NPC_ATK_Ladder_20
        elseif f1_arg0 == 7221 then
            f1_local1 = NPC_ATK_Ladder_21
        elseif f1_arg0 == 7222 then
            f1_local1 = NPC_ATK_Ladder_22
        elseif f1_arg0 == 7223 then
            f1_local1 = NPC_ATK_Ladder_23
        end
    end
    return f1_local1
end

local f0_local0 = -1
local f0_local1 = 0
local f0_local2 = 1
local f0_local3 = 2
local f0_local4 = 3
local f0_local5 = 4
local f0_local6 = 5
local f0_local7 = 6
local f0_local8 = 7
local f0_local9 = 8
local f0_local10 = 9
local f0_local11 = 23
local f0_local12 = 7210
local f0_local13 = 7220
local f0_local14 = 7230

function LadderAct_Activate(ai, goal)
    local f2_local0 = goal:GetParam(0)
    local f2_local1 = goal:GetParam(1)
    local f2_local2 = goal:GetParam(2)
    local f2_local3 = f2_local2
    local f2_local4 = ai:GetLadderActState(TARGET_SELF)
    local f2_local5 = 0
    local f2_local6 = ai:CalcGetNearestLadderActDmyIdByLadderObj()
    if f2_local6 == 191 then
        f2_local5 = _GetId(7210, ai)
    else
        f2_local5 = _GetId(7220, ai)
    end
    if f2_local4 == f0_local0 then
        if ai:IsChrAroundLadderEdge(2, f2_local6) == false then
            ai:SetPosAngBy1stNearObjDmyId(f2_local6)
            ai:SetAttackRequest(f2_local5)
        elseif f2_local6 == 192 then
        elseif f2_local6 == 191 then
            return GOAL_RESULT_Failed
        else
        end
    end
    ai:OnStartLadderGoal()
end

function LadderAct_Update(ai, goal)
    local f3_local0 = goal:GetParam(0)
    local moveTarget = goal:GetParam(1)
    if ai:LastPathFindingIsFailed() == false and ai:HasPathResult() == false then
        ai:FollowPath(moveTarget, AI_DIR_TYPE_CENTER, 1.5, true, 0)
    end
    ai:OnUpdateLadderGoal()
    local f3_local2 = ai:GetLadderDirMove(TARGET_ENE_0)
    ai:DoEzAction(0, -1)
    local f3_local3 = ai:GetLadderActState(TARGET_SELF)
    local f3_local4 = false
    if f3_local3 == f0_local9 or f3_local3 == f0_local10 then
        f3_local4 = true
    elseif ai:IsFinishAttack() or ai:IsEnableComboAttack() then
        f3_local4 = true
    end
    if f3_local4 then
        if f3_local3 == f0_local0 then
            return GOAL_RESULT_Success
        elseif f3_local2 == 0 then
        elseif f3_local2 == 1 then
            ai:SetAttackRequest(_GetId(f0_local12, ai))
        elseif f3_local2 == -1 then
            ai:SetAttackRequest(_GetId(f0_local13, ai))
        end
    end
    goal:AddLifeParentSubGoal(0.3)
    local f3_local5 = ai:GetLadderActState(TARGET_SELF)
    if ai:CanLadderGoalEnd() then
        return GOAL_RESULT_Success
    elseif f3_local5 == f0_local11 then
        return GOAL_RESULT_Failed
    end
    f3_local5 = GOAL_RESULT_Continue
    return f3_local5
end

function LadderAct_Terminate(ai, goal)
    ai:OnEndLadderGoal()
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_LadderAct, true)

function LadderAct_Interupt(ai, goal)
    if ai:IsInterupt(INTERUPT_Damaged) then
        return false
    end
    return false
end

