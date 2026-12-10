function Platoon000150_Activate(ai)
    ai:SetEnablePlatoonMove(true)
    ai:SetFormationType(0, 2)
    ai:SetFormationParam(0, 0, 0)
    ai:SetFormationParam(1, 0, 1.5)
    ai:SetFormationParam(2, 0, -1.5)
    ai:SetFormationParam(3, 0, -4.5)
    ai:SetFormationParam(4, 0, -7.5)
    ai:SetFormationParam(5, 0, -10.5)
    ai:SetBaseMoveRate(0, 1.5)
end

function Platoon000150_Deactivate(f2_arg0)
end

function Platoon000150_Update(ai)
    local f3_local0 = ai:GetMemberAI(0)
    if f3_local0:GetMovePointNumber() == -1 then
        ai:SetEnablePlatoonMove(false)
        for f3_local1 = ai:GetMemberNum() - 1, 0, -1 do
            ai:SendCommand(f3_local1, 0)
        end
    else
        Platoon_Common_Act(ai)
    end
end

