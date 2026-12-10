function Platoon000140_Activate(ai)
    ai:SetEnablePlatoonMove(true)
    ai:SetFormationType(0, 2)
    ai:SetFormationParam(0, 0, 0)
    ai:SetFormationParam(1, -0.5, 0)
    ai:SetFormationParam(2, 0.5, 0)
    ai:SetFormationParam(3, -0.5, -1.5)
    ai:SetFormationParam(4, 0.5, -1.5)
    ai:SetFormationParam(5, -0.5, -3)
    ai:SetFormationParam(6, 0.5, -3)
    ai:SetBaseMoveRate(0, 1.2)
end

function Platoon000140_Deactivate(f2_arg0)
end

function Platoon000140_Update(ai)
    Platoon_Common_Act(ai)
end

