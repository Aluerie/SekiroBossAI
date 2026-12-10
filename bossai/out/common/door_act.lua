REGISTER_GOAL_UPDATE_TIME(GOAL_COMMON_DoorAct, 0.2, 0.3)

function DoorAct_Activate(ai, goal)
    ai:PrintText("[DoorAct_Activate]Notice ObjAct")
    ai:SetAllowTriggerNearObjAct()
end

function DoorAct_Update(ai, goal)
    local f2_local0 = ai:IsExistReqObjAct()
    local f2_local1 = ai:HasGoal(GOAL_COMMON_ObjActTest)
    if f2_local0 and f2_local1 == false then
        goal:AddSubGoal(GOAL_COMMON_ObjActTest, 10, OBJ_ACT_TYPE_DOOR)
    end
    goal:AddLifeParentSubGoal(0.3)
    return GOAL_RESULT_Continue
end

function DoorAct_Terminate(ai, goal)
end

REGISTER_GOAL_NO_INTERUPT(GOAL_COMMON_DoorAct, true)

function DoorAct_Interupt(ai, goal)
    return false
end

