function Platoon000130_Activate(ai)
    ai:SetEnablePlatoonMove(true)
    ai:SetFormationType(0, 2)
    ai:SetFormationParam(0, 0, 0)
    ai:SetFormationParam(1, -1, -1)
    ai:SetFormationParam(2, 1, -1)
    ai:SetFormationParam(3, -1, -3)
    ai:SetFormationParam(4, 1, -3)
    ai:SetFormationParam(5, -1, -5)
    ai:SetBaseMoveRate(0, 4)
end

function Platoon000130_Deactivate(f2_arg0)
end

function Platoon000130_Update(ai)
    Platoon_Common_Act(ai)
end

