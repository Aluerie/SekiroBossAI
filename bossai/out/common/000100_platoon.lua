function Platoon000100_Activate(ai)
    ai:SetEnablePlatoonMove(true)
    ai:SetFormationType(0, 2)
    ai:SetFormationParam(0, 0, 0)
    ai:SetFormationParam(1, 0, 0)
    ai:SetFormationParam(2, 2, -2)
    ai:SetFormationParam(3, -2, -3)
    ai:SetFormationParam(4, 1, -5)
    ai:SetFormationParam(5, -1, -6)
    ai:SetBaseMoveRate(0, 1.2)
end

function Platoon000100_Deactivate(f2_arg0)
end

function Platoon000100_Update(ai)
    Platoon_Common_Act(ai)
end

