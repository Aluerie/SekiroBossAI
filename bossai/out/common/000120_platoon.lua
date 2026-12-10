function Platoon000120_Activate(ai)
    ai:SetEnablePlatoonMove(true)
    ai:SetFormationType(0, 2)
    ai:SetFormationParam(0, 0, 0)
    ai:SetFormationParam(1, 0, 2)
    ai:SetFormationParam(2, 1, 1)
    ai:SetFormationParam(3, 2, 0)
    ai:SetFormationParam(4, 1, -1)
    ai:SetFormationParam(5, 0, -2)
    ai:SetFormationParam(6, -1, -1)
    ai:SetFormationParam(7, -2, 0)
    ai:SetFormationParam(8, -1, 1)
    ai:SetBaseMoveRate(0, 1.2)
end

function Platoon000120_Deactivate(f2_arg0)
end

function Platoon000120_Update(ai)
    Platoon_Common_Act(ai)
end

