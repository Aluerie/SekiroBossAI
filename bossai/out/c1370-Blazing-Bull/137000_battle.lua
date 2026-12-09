RegisterTableGoal(GOAL_FireBull_137000_Battle, "GOAL_FireBull_137000_Battle")
REGISTER_GOAL_NO_UPDATE(GOAL_FireBull_137000_Battle, true)

Goal.Initialize = function (self, ai, goal, battleActivatedCount)
    ai:SetNumber(11, 0)
end

Goal.Activate = function (self, ai, goal)
    Init_Pseudo_Global(ai, goal)
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local paramDoAdmire = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer)
    local f2_local5 = true
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3137000)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 3137004)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5025)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5027)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5270)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, 5271)
    ai:DeleteObserve(1)
    ai:DeleteObserve(2)
    ai:SetNumber(5, 0)
    ai:SetNumber(6, 0)
    ai:SetNumber(7, 0)
    if ai:HasSpecialEffectId(TARGET_SELF, 3137000) then
        f2_local5 = true
    else
        f2_local5 = false
    end
    if ai:GetNumber(2) == 2 and (ai:IsFinishTimer(1) == true or distanceEnemy >= 10) then
        ai:SetNumber(2, 1)
    end
    if ai:HasSpecialEffectId(TARGET_ENE_0, 110060) then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            probabilities[1] = 100
        else
            probabilities[21] = 100
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 3137001) then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[4] = 100
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 0
        probabilities[31] = 0
    elseif f2_local5 == true then
        if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 120) == true or ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 120) == true then
            if distanceEnemy >= 10 then
                probabilities[1] = 50
                probabilities[31] = 8
                if ai:GetNumber(1) > 5 then
                    probabilities[31] = 50
                end
            elseif distanceEnemy >= 4 then
                probabilities[1] = 50
                if ai:GetNumber(1) > 5 then
                    probabilities[31] = 50
                end
            else
                probabilities[1] = 100
            end
        elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 120) then
            probabilities[2] = 100
            if ai:GetNumber(1) > 5 then
                probabilities[31] = 50
            end
        else
            probabilities[1] = 50
            if ai:GetNumber(1) > 5 and distanceEnemy > 5 then
                probabilities[31] = 50
            end
        end
        if ai:IsFinishTimer(4) == true then
            probabilities[1] = probabilities[1] * 0.1
            probabilities[31] = 50
        end
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 120) == true or ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 120) == true then
        if distanceEnemy >= 10 then
            probabilities[27] = 50
            probabilities[21] = 100
        elseif distanceEnemy >= 4 then
            probabilities[1] = 100
            probabilities[6] = 100
            probabilities[21] = 100
        else
            probabilities[5] = 100
            probabilities[8] = 50
        end
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_B, 120) then
        if distanceEnemy >= 10 then
            probabilities[2] = 100
            probabilities[21] = 100
        elseif ai:GetNumber(2) == 2 then
            if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) == true or ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) == true then
                probabilities[5] = 10000
            end
            probabilities[2] = 100
            probabilities[21] = 100
        else
            probabilities[2] = 10
            probabilities[21] = 100
            if distanceEnemy < 4.5 then
                probabilities[5] = 1000
                probabilities[21] = 1
            end
            probabilities[1] = 100
        end
    elseif distanceEnemy >= 10 then
        probabilities[1] = 100
        probabilities[2] = 0
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 100
        probabilities[31] = 0
    elseif ai:GetNumber(2) == 2 then
        probabilities[1] = 0
        probabilities[2] = 0
        probabilities[5] = 1
        probabilities[6] = 0
        if distanceEnemy <= 6 and ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
            probabilities[6] = 200
        end
        if distanceEnemy <= 4.5 and (ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 90) == true or ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 90) == true) then
            probabilities[5] = 1000
        end
        probabilities[7] = 100
        probabilities[8] = 0
        probabilities[31] = 0
    else
        probabilities[1] = 1
        probabilities[2] = 0
        probabilities[5] = 0
        probabilities[6] = 100
        probabilities[7] = 100
        probabilities[8] = 100
        probabilities[31] = 0
    end
    if ai:GetNumber(2) == 1 and f2_local5 == false then
        probabilities[1] = 1
        probabilities[2] = 0
        probabilities[5] = 0
        probabilities[6] = 0
        probabilities[7] = 0
        probabilities[8] = 100
        probabilities[31] = 0
        ai:SetNumber(2, 0)
    end
    if SpaceCheck(ai, goal, 0, 8) == false then
        probabilities[8] = 0
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 3138040) then
        if not ai:IsInsideTargetRegion(TARGET_SELF, 2502571) then
            if ai:GetNumber(9) == 0 then
                ai:SetNumber(9, 1)
                ai:SetTimer(5, ai:GetRandam_Float(1, 3))
            end
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[3] = 0
            probabilities[4] = 0
            probabilities[5] = 0
            probabilities[6] = 0
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[21] = 0
            probabilities[26] = 0
            probabilities[27] = 0
            if f2_local5 == true then
                probabilities[31] = 100
            elseif ai:IsFinishTimer(5) == true then
                probabilities[30] = 100
            elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 120) then
                probabilities[6] = 100
                probabilities[7] = 100
            else
                probabilities[5] = 100
                probabilities[21] = 10
            end
        elseif not ai:IsInsideTargetRegion(TARGET_ENE_0, 2502571) then
            ai:SetNumber(9, 0)
            probabilities[1] = 0
            probabilities[2] = 0
            probabilities[5] = 0
            probabilities[6] = 0
            probabilities[7] = 0
            probabilities[8] = 0
            probabilities[21] = 0
            probabilities[26] = 0
            probabilities[27] = 0
            if ai:IsInsideTargetRegion(TARGET_ENE_0, 2502570) and distanceEnemy > 20 then
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 120) then
                    probabilities[1] = 50
                    probabilities[8] = 50
                else
                    probabilities[2] = 50
                end
            elseif f2_local5 == true then
                probabilities[31] = 100
            elseif distanceEnemy < 4 then
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 120) then
                    probabilities[6] = 100
                    probabilities[7] = 100
                else
                    probabilities[5] = 100
                    probabilities[21] = 10
                end
            else
                if distanceEnemy > 20 then
                    probabilities[1] = 50
                end
                probabilities[32] = 100
                if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                    probabilities[26] = 100
                    probabilities[29] = 100
                else
                    probabilities[21] = 100
                end
            end
        else
            ai:SetNumber(9, 0)
        end
        if ai:GetNumber(11) == 1 then
            probabilities[33] = 100000000000000
        end
    end
    probabilities[5] = SetCoolTime(ai, goal, 3010, 3, probabilities[5], 1)
    probabilities[5] = SetCoolTime(ai, goal, 3011, 3, probabilities[5], 1)
    probabilities[7] = SetCoolTime(ai, goal, 3014, 5, probabilities[7], 1)
    acts[1] = REGIST_FUNC(ai, goal, self.Act01)
    acts[2] = REGIST_FUNC(ai, goal, self.Act02)
    acts[3] = REGIST_FUNC(ai, goal, self.Act03)
    acts[4] = REGIST_FUNC(ai, goal, self.Act04)
    acts[5] = REGIST_FUNC(ai, goal, self.Act05)
    acts[6] = REGIST_FUNC(ai, goal, self.Act06)
    acts[7] = REGIST_FUNC(ai, goal, self.Act07)
    acts[8] = REGIST_FUNC(ai, goal, self.Act08)
    acts[21] = REGIST_FUNC(ai, goal, self.Act21)
    acts[26] = REGIST_FUNC(ai, goal, self.Act26)
    acts[27] = REGIST_FUNC(ai, goal, self.Act27)
    acts[29] = REGIST_FUNC(ai, goal, self.Act29)
    acts[30] = REGIST_FUNC(ai, goal, self.Act30)
    acts[31] = REGIST_FUNC(ai, goal, self.Act31)
    acts[32] = REGIST_FUNC(ai, goal, self.Act32)
    acts[33] = REGIST_FUNC(ai, goal, self.Act33)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    Common_Battle_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Act01 = function (ai, goal, paramTbl)
    ai:SetNumber(2, 0)
    ai:SetTimer(1, 0)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 0
    local f3_local2 = 0
    local f3_local3 = 0
    local f3_local4 = 100
    local f3_local5 = 0
    local f3_local6 = 0.5
    local goalLife = 0.5
    local distToMesh = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 0, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_2 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 90, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_3 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, -90, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_4 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 180, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_5 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, -30, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_6 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 30, 60, AI_SPA_DIR_TYPE_TargetF)
    local f3_local14 = 10
    local f3_local15 = AI_DIR_TYPE_B
    ai:DeleteObserve(2)
    ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 10)
    ai:SetNumber(5, 0)
    ai:SetNumber(6, 0)
    ai:SetNumber(7, 0)
    if distToMesh_3 < distToMesh_2 and distToMesh_4 < distToMesh_2 then
        ai:SetNumber(6, 3)
        f3_local15 = AI_DIR_TYPE_R
    elseif distToMesh_2 < distToMesh_3 and distToMesh_4 < distToMesh_3 then
        ai:SetNumber(6, 2)
        f3_local15 = AI_DIR_TYPE_L
    elseif distToMesh_2 < distToMesh_4 and distToMesh_3 < distToMesh_4 then
        ai:SetNumber(6, 1)
    else
        ai:SetNumber(6, 1)
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 3137000) then
        ai:SetTimer(4, 15)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    end
    if distToMesh <= 10 then
        if distToMesh_5 - distToMesh_6 <= 5 and distToMesh_6 - distToMesh_5 <= 5 then
            ai:SetNumber(7, 1)
            if ai:GetNumber(6) == 3 then
                if distToMesh_2 > 10 then
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                    goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 20)
                else
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                end
            elseif ai:GetNumber(6) == 2 then
                if distToMesh_3 > 10 then
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_NE_0, 9999, 0, 0, 0, 0)
                    goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 20)
                else
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                end
            elseif distToMesh_4 > 10 then
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3032, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 20)
            else
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3032, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            end
        else
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act02 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f4_local1 = 0
    local f4_local2 = 0
    local f4_local3 = 0
    local f4_local4 = 100
    local f4_local5 = 0
    local f4_local6 = 0.5
    local f4_local7 = 0.5
    local f4_local8 = 90
    local f4_local9 = 9
    local f4_local10 = 9
    local distToMesh = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 0, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_2 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 90, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_3 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, -90, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_4 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 180, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_5 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, -30, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_6 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 30, 60, AI_SPA_DIR_TYPE_TargetF)
    local directionFromTarget = AI_DIR_TYPE_B
    ai:DeleteObserve(2)
    ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 10)
    ai:SetNumber(5, 0)
    ai:SetNumber(7, 0)
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 140) then
        ai:SetNumber(5, 1)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 40) then
        ai:SetNumber(5, 2)
    elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_L, 40) then
        ai:SetNumber(5, 3)
    else
        ai:SetNumber(5, 4)
    end
    if distToMesh_3 < distToMesh_2 and distToMesh_4 < distToMesh_2 then
        ai:SetNumber(6, 3)
        directionFromTarget = AI_DIR_TYPE_R
    elseif distToMesh_2 < distToMesh_3 and distToMesh_4 < distToMesh_3 then
        ai:SetNumber(6, 2)
        directionFromTarget = AI_DIR_TYPE_L
    elseif distToMesh_2 < distToMesh_4 and distToMesh_3 < distToMesh_4 then
        ai:SetNumber(6, 1)
        directionFromTarget = AI_DIR_TYPE_B
    else
        ai:SetNumber(6, 1)
        directionFromTarget = AI_DIR_TYPE_B
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 3137000) then
        ai:SetTimer(4, 15)
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3015, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    end
    if distanceEnemy <= 8 then
        if distToMesh < 10 then
            if distToMesh_5 - distToMesh_6 <= 5 and distToMesh_6 - distToMesh_5 <= 5 then
                ai:SetNumber(7, 1)
                if ai:GetNumber(6) == 3 then
                    if distToMesh_2 > 10 then
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 20)
                    else
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3005, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                    end
                elseif ai:GetNumber(6) == 2 then
                    if distToMesh_3 > 10 then
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                        goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 20)
                    else
                        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3006, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                    end
                elseif distToMesh_4 > 10 then
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3032, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                    goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_SELF, 2, TARGET_SELF, false, -1, AI_DIR_TYPE_F, 20)
                else
                    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3033, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                end
            else
                goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_ENE_0, 1, TARGET_ENE_0, false, -1, directionFromTarget, 20)
            end
        else
            goal:AddSubGoal(GOAL_COMMON_ApproachSettingDirection, 0.5, TARGET_ENE_0, 1, TARGET_ENE_0, false, -1, directionFromTarget, 20)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3007, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act03 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3020, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3026, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act04 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3026, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, 9999, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act05 = function (ai, goal, paramTbl)
    local turnTime = 0
    local turnFaceAngle = 0
    if ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_R, 180) then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3010, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    else
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3011, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act06 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 6 - ai:GetMapHitRadius(TARGET_SELF)
    local canRunDist = 6 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local forceRunMinDist = 6 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local runProbability = 100
    local guardProbability = 0
    local walkLife = 1
    local runLife = 3
    Approach_Act_Flex(ai, goal, stopDist, canRunDist, forceRunMinDist, runProbability, guardProbability, walkLife, runLife)
    local turnTime = 0
    local turnFaceAngle = 10
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3012, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act07 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f9_local1 = 6 - ai:GetMapHitRadius(TARGET_SELF)
    local f9_local2 = 6 - ai:GetMapHitRadius(TARGET_SELF) + 0
    local f9_local3 = 6 - ai:GetMapHitRadius(TARGET_SELF) + 5
    local f9_local4 = 100
    local f9_local5 = 0
    local f9_local6 = 1
    local f9_local7 = 3
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3014, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act08 = function (ai, goal, paramTbl)
    ai:SetNumber(2, 0)
    ai:SetTimer(1, 0)
    ai:SetTimer(4, 15)
    goal:AddSubGoal(GOAL_COMMON_ComboTunable_SuccessAngle180, 10, 3013, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act21 = function (ai, goal, paramTbl)
    local goalLife = 3
    local stopAngleWidth = 45
    goal:AddSubGoal(GOAL_COMMON_Turn, goalLife, TARGET_ENE_0, stopAngleWidth, -1, GOAL_RESULT_Success, true)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act23 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local f12_local2 = 20
    local random = ai:GetRandam_Int(1, 100)
    local f12_local4 = -1
    local f12_local5 = 0
    if SpaceCheck(ai, goal, -90, 1) == true then
        if SpaceCheck(ai, goal, 90, 1) == true then
            if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_R, 180, 999) then
                f12_local5 = 1
            else
                f12_local5 = 0
            end
        else
            f12_local5 = 0
        end
    elseif SpaceCheck(ai, goal, 90, 1) == true then
        f12_local5 = 1
    else
    end
    local f12_local6 = 3
    local random_2 = ai:GetRandam_Int(30, 45)
    ai:SetNumber(10, f12_local5)
    local animationId = 3005
    if f12_local5 == 1 then
        animationId = 3006
    end
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, animationId, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act26 = function (ai, goal, paramTbl)
    goal:AddSubGoal(GOAL_COMMON_Wait, 0.5, TARGET_SELF, 0, 0, 0)
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act27 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distanceYEnemy = ai:GetDistYSigned(TARGET_ENE_0)
    local stopDist = distanceYEnemy / math.tan(math.deg(30))
    local right = ai:GetRandam_Int(0, 1)
    if distanceYEnemy >= 3 then
        if stopDist + 1 <= distanceEnemy then
            if SpaceCheck(ai, goal, 0, 4) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
            elseif SpaceCheck(ai, goal, 0, 3) == true then
                goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, stopDist, TARGET_SELF, true, -1)
            end
        elseif distanceEnemy <= stopDist - 1 then
            goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 10, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
        else
            goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
            ai:SetNumber(10, right)
        end
    elseif SpaceCheck(ai, goal, 0, 4) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.1, TARGET_ENE_0, 0, TARGET_SELF, false, -1)
    elseif SpaceCheck(ai, goal, 0, 3) == true then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 0.5, TARGET_ENE_0, 0, TARGET_SELF, true, -1)
    elseif SpaceCheck(ai, goal, 0, 1) == false then
        goal:AddSubGoal(GOAL_COMMON_LeaveTarget, 0.5, TARGET_ENE_0, 999, TARGET_ENE_0, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, 3, TARGET_ENE_0, right, ai:GetRandam_Int(30, 45), true, true, -1)
        ai:SetNumber(10, right)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act28 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local goalLife = 1.5
    local goalLife_2 = 1.5
    local angleThreshold = ai:GetRandam_Int(30, 45)
    local guardStateId = -1
    local right = ai:GetRandam_Int(0, 1)
    if distanceEnemy <= 3 then
        goal:AddSubGoal(GOAL_COMMON_SidewayMove, goalLife, TARGET_ENE_0, right, angleThreshold, true, true, guardStateId)
    elseif distanceEnemy <= 8 then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 3, TARGET_SELF, true, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, goalLife_2, TARGET_ENE_0, 8, TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 0
    return GetWellSpace_Odds
end

Goal.Act29 = function (ai, goal, paramTbl)
    local f16_local0 = 0
    ai:SetEventMoveTarget(2502572)
    f16_local0 = ai:GetDist_Point(POINT_EVENT)
    goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, 35, TARGET_SELF, false, -1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act30 = function (ai, goal, paramTbl)
    local f17_local0 = 0
    ai:SetEventMoveTarget(2502572)
    f17_local0 = ai:GetDist_Point(POINT_EVENT)
    if not ai:IsInsideTargetEx(TARGET_SELF, POINT_EVENT, AI_DIR_TYPE_F, 60, 20) then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 20, POINT_EVENT, 0.2, TARGET_SELF, false, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 20, POINT_EVENT, 0.2, TARGET_SELF, false, -1)
    end
    ai:SetNumber(11, 1)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act31 = function (ai, goal, paramTbl)
    ai:SetNumber(1, 0)
    goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_ENE_0, 9999, 0, 0, 0, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act32 = function (ai, goal, paramTbl)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local f19_local1 = 0
    local random = ai:GetRandam_Int(1, 100)
    local random_2 = ai:GetRandam_Int(1, 100)
    ai:SetEventMoveTarget(2502572)
    f19_local1 = ai:GetDist_Point(POINT_EVENT)
    if ai:HasSpecialEffectId(TARGET_SELF, 3137000) then
        if f19_local1 > 30 and random > 50 and distanceEnemy < 15 then
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3014, TARGET_SELF, 9999, 0, 0, 0, 0)
        elseif f19_local1 > 15 and random > 50 then
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, ai:GetRandam_Float(15, 25), TARGET_SELF, false, -1)
        else
            ai:SetNumber(1, 0)
            if random_2 > 50 then
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3013, TARGET_SELF, 9999, 0, 0, 0, 0)
            else
                goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3016, TARGET_SELF, 9999, 0, 0, 0, 0)
            end
        end
    elseif random_2 > 75 and distanceEnemy < 15 then
        goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3014, TARGET_SELF, 9999, 0, 0, 0, 0)
    elseif random_2 > 50 then
        if distanceEnemy > 35 then
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, ai:GetRandam_Float(15, 25), TARGET_SELF, true, -1)
        else
            goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, ai:GetRandam_Float(15, 25), TARGET_SELF, false, -1)
        end
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 10, POINT_EVENT, ai:GetRandam_Float(5, 15), TARGET_SELF, false, -1)
    end
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Act33 = function (ai, goal, paramTbl)
    local f20_local0 = 0
    ai:SetEventMoveTarget(2502573)
    f20_local0 = ai:GetDist_Point(POINT_EVENT)
    if not ai:IsInsideTargetEx(TARGET_SELF, POINT_EVENT, AI_DIR_TYPE_F, 60, 20) then
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 20, POINT_EVENT, 0.2, TARGET_SELF, false, -1)
    else
        goal:AddSubGoal(GOAL_COMMON_ApproachTarget, 20, POINT_EVENT, 0.2, TARGET_SELF, false, -1)
    end
    ai:SetNumber(11, 0)
    GetWellSpace_Odds = 100
    return GetWellSpace_Odds
end

Goal.Interrupt = function (self, ai, goal)
    local interruptEffect = ai:GetSpecialEffectActivateInterruptType(0)
    local random = ai:GetRandam_Int(1, 100)
    local hitRadius = ai:GetMapHitRadius(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local distToMesh = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 0, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_2 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, -90, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_3 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 90, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_4 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 180, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_5 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, -30, 60, AI_SPA_DIR_TYPE_TargetF)
    local distToMesh_6 = ai:GetExistMeshOnLineDistSpecifyAngle(TARGET_SELF, 30, 60, AI_SPA_DIR_TYPE_TargetF)
    local staminaRatioSelf = ai:GetSpRate(TARGET_SELF)
    local turnTime = 0
    local turnFaceAngle = 0
    local distanceEnemy_2 = ai:GetDist(TARGET_ENE_0)
    ai:SetNumber(6, 0)
    ai:SetNumber(7, 0)
    if distToMesh_2 < distToMesh_3 and distToMesh_4 < distToMesh_3 then
        ai:SetNumber(6, 3)
        d_direction = AI_DIR_TYPE_R
    elseif distToMesh_3 < distToMesh_2 and distToMesh_4 < distToMesh_2 then
        ai:SetNumber(6, 2)
        d_direction = AI_DIR_TYPE_L
    elseif distToMesh_3 < distToMesh_4 and distToMesh_2 < distToMesh_4 then
        ai:SetNumber(6, 1)
    else
        ai:SetNumber(6, 1)
    end
    if ai:IsLadderAct(TARGET_SELF) then
        return false
    end
    if not ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        return false
    end
    if ai:GetSpecialEffectActivateInterruptType(0) == 109031 then
        ai:Replanning()
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 3138040) and not ai:IsInsideTargetRegion(TARGET_SELF, 2502571) then
        return false
    end
    local f21_local14 = 3000
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) then
        if ai:GetSpecialEffectActivateInterruptType(0) == 5025 and staminaRatioSelf > 0.25 then
            if distanceEnemy_2 > 10 then
                f21_local14 = 3013
            elseif distanceEnemy_2 >= 5 then
                f21_local14 = 3000
            elseif random >= 50 then
                f21_local14 = 3012
            else
                f21_local14 = 3013
            end
            if ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_R, 90, 5) then
                f21_local14 = 3010
            elseif ai:IsInsideTargetEx(TARGET_ENE_0, TARGET_SELF, AI_DIR_TYPE_L, 90, 5) then
                f21_local14 = 3011
            end
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, f21_local14, TARGET_ENE_0, 9999, 0)
            return true
        elseif ai:GetSpecialEffectActivateInterruptType(0) == 5027 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_AttackTunableSpin, 10, 3026, TARGET_ENE_0, 9999, turnTime, turnFaceAngle, 0, 0)
            goal:AddSubGoal(GOAL_COMMON_ComboFinal, 10, 3023, TARGET_ENE_0, 9999, 0, 0)
            return true
        end
    end
    if ai:IsInterupt(INTERUPT_ActivateSpecialEffect) and ai:GetSpecialEffectActivateInterruptType(0) == 3137004 then
        ai:DeleteObserve(1)
        ai:AddObserveArea(2, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 60, 12)
        return true
    end
    if ai:IsInterupt(INTERUPT_InactivateSpecialEffect) and ai:GetSpecialEffectInactivateInterruptType(0) == 3137004 then
        ai:DeleteObserve(2)
        ai:AddObserveArea(1, TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 90, 10)
        return true
    end
    local number1 = ai:GetNumber(1)
    if ai:IsInterupt(INTERUPT_Inside_ObserveArea) then
        if ai:IsInsideObserve(2) then
            if ai:GetNumber(2) <= 1 and ai:HasSpecialEffectId(TARGET_SELF, 3137004) then
                ai:DeleteObserve(1)
                ai:DeleteObserve(2)
                goal:ClearSubGoal()
                if distanceEnemy_2 <= 3.4 or number1 > 5 and random <= 15 then
                    ai:SetNumber(2, 2)
                    ai:SetTimer(1, 10)
                    ai:SetNumber(1, 0)
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3033, TARGET_ENE_0, 9999, 0)
                else
                    ai:SetNumber(1, number1 + 1)
                    goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3000, TARGET_ENE_0, 9999, 0)
                    if number1 > 5 and random <= 70 then
                        ai:SetNumber(1, 0)
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3033, TARGET_ENE_0, 9999, 0)
                    end
                end
                return true
            end
        elseif ai:IsInsideObserve(1) and ai:GetNumber(2) <= 1 and ai:HasSpecialEffectId(TARGET_SELF, 3137000) then
            if ai:IsFinishTimer(2) == true then
                ai:SetTimer(2, 4)
                ai:DeleteObserve(1)
                ai:DeleteObserve(2)
                if distToMesh < 14 then
                    ai:SetTimer(2, 3)
                    if ai:GetNumber(6) == 3 then
                        goal:ClearSubGoal()
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3017, TARGET_ENE_0, 9999, 0)
                        return true
                    elseif ai:GetNumber(6) == 2 then
                        goal:ClearSubGoal()
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3018, TARGET_ENE_0, 9999, 0)
                        return true
                    else
                        goal:ClearSubGoal()
                        ai:SetNumber(1, number1 + 1)
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3000, TARGET_ENE_0, 9999, 0)
                        return true
                    end
                else
                    goal:ClearSubGoal()
                    if distanceEnemy_2 <= 4 then
                        ai:SetNumber(1, 0)
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3033, TARGET_ENE_0, 9999, 0)
                    elseif distanceEnemy_2 <= 6 then
                        ai:SetNumber(1, number1 + 1)
                        if distToMesh_5 > 7 == true and random <= 40 and number1 > 2 then
                            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3017, TARGET_ENE_0, 9999, 0)
                        elseif distToMesh_6 > 7 == true and random <= 40 and number1 > 2 then
                            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3018, TARGET_ENE_0, 9999, 0)
                        else
                            goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3000, TARGET_ENE_0, 9999, 0)
                        end
                    elseif random <= 70 then
                        ai:SetNumber(1, number1 + 1)
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3000, TARGET_ENE_0, 9999, 0)
                    else
                        ai:SetNumber(1, 0)
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 0.5, 3000, TARGET_ENE_0, 9999, 0)
                        goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3033, TARGET_ENE_0, 9999, 0)
                    end
                    return true
                end
            else
                ai:SetNumber(1, 0)
                goal:ClearSubGoal()
                goal:AddSubGoal(GOAL_COMMON_EndureAttack, 10, 3033, TARGET_ENE_0, 9999, 0)
                return true
            end
        end
    end
    return false
end

Goal.Parry = function (ai, f22_arg1, f22_arg2)
    local hpRatioSelf = ai:GetHpRate(TARGET_SELF)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    local random = ai:GetRandam_Int(1, 100)
    local f22_local4 = 0
    return false
end

Goal.Damaged = function (f23_arg0, f23_arg1, f23_arg2)
    return false
end

Goal.Kengeki_Activate = function (self, ai, goal, f24_arg3)
    local kengekiEffect = ReturnKengekiSpecialEffect(ai)
    if kengekiEffect == 0 then
        return false
    end
    local probabilities = {}
    local acts = {}
    local paramTbls = {}
    Common_Clear_Param(probabilities, acts, paramTbls)
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local staminaSelf = ai:GetSp(TARGET_SELF)
    if kengekiEffect == 200200 then
        if distanceEnemy >= 2 then
            probabilities[1] = 100
        else
            probabilities[1] = 100
        end
    elseif kengekiEffect == 200201 then
        if distanceEnemy >= 2 then
            probabilities[2] = 100
        else
            probabilities[2] = 100
        end
    else
        probabilities[50] = 100
    end
    acts[1] = REGIST_FUNC(ai, goal, self.Kengeki01)
    acts[2] = REGIST_FUNC(ai, goal, self.Kengeki02)
    acts[50] = REGIST_FUNC(ai, goal, self.NoAction)
    local actAfter = REGIST_FUNC(ai, goal, self.ActAfter_AdjustSpace)
    return Common_Kengeki_Activate(ai, goal, probabilities, acts, actAfter, paramTbls)
end

Goal.Kengeki01 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3017, TARGET_ENE_0, 9999, 0, 0)
end

Goal.Kengeki02 = function (ai, goal, paramTbl)
    goal:ClearSubGoal()
    goal:AddSubGoal(GOAL_COMMON_ComboFinal, 1, 3018, TARGET_ENE_0, 9999, 0, 0)
end

Goal.ActAfter_AdjustSpace = function (ai, goal, paramTbl)
end

Goal.Update = function (self, ai, goal)
    return Update_Default_NoSubGoal(self, ai, goal)
end

Goal.Terminate = function (self, ai, goal)
end

