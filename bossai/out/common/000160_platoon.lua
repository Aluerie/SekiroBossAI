function Platoon000160_Activate(ai)
    ai:SetEnablePlatoonMove(true)
    ai:SetFormationType(0, 2)
    ai:SetFormationParam(0, 0, 0)
    ai:SetFormationParam(1, 0, 0)
    ai:SetFormationParam(2, 4, -4)
    ai:SetFormationParam(3, -4, -4)
    ai:SetFormationParam(4, 0, -3)
    ai:SetFormationParam(5, -1, -8)
    ai:SetBaseMoveRate(0, 1.2)
end

function Platoon000160_Deactivate(f2_arg0)
end

function Platoon000160_Update(ai)
    Platoon_Common_Act(ai)
end

