function COMMON_HiPrioritySetup(ai, f1_arg1)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, COMMON_SP_EFFECT_PC_DEAD)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, COMMON_SP_EFFECT_PC_RETURN)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, COMMON_SP_EFFECT_PC_NINSATSU)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, COMMON_SP_EFFECT_PC_REVIVAL_AFTER_2)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, COMMON_SP_EFFECT_PC_REVIVAL_AFTER_3)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, COMMON_SP_EFFECT_HIDE_IN_BLOOD)
    ai:AddObserveSpecialEffectAttribute(TARGET_ENE_0, COMMON_SP_EFFECT_PC_BREAK)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, COMMON_SP_EFFECT_ENEMY_TURN)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, COMMON_SP_EFFECT_QUICK_TURN_TO_PC)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, COMMON_SP_EFFECT_BLOOD_SMOKE)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, COMMON_SP_EFFECT_CONFUSE)
    ai:AddObserveSpecialEffectAttribute(TARGET_SELF, COMMON_SP_EFFECT_CONFUSE_GHOST)
    ai:DeleteObserve(COMMON_OBSERVE_SLOT_BATTLE_STEALTH)
    local eventRequest = ai:GetEventRequest(2)
    if not ai:HasSpecialEffectId(TARGET_ENE_0, 110010) or ai:HasSpecialEffectId(TARGET_SELF, 205090) or ai:HasSpecialEffectId(TARGET_SELF, 205091) then
    else
        ai:ClearEnemyTarget()
        ai:ClearSoundTarget()
        ai:ClearIndicationPosTarget()
        ai:ClearLastMemoryTargetPos()
        ai:AddTopGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
        return true
    end
    if ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_SMOKE_SCREEN) and ai:HasSpecialEffectId(TARGET_ENE_0, COMMON_SP_EFFECT_HIDE_IN_BUSH) and ai:IsVisibleCurrTarget() == false then
        if ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_ZAKO_REACTION) or ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_ZAKO_NOREACTION) then
            ai:ClearEnemyTarget()
            ai:ClearSoundTarget()
            ai:ClearIndicationPosTarget()
            ai:AddTopGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_CHUBOSS_REACTION) or ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_CHUBOSS_NOREACTION) then
            if ai:GetRandam_Int(1, 100) <= 50 then
                pcSearchAnim = 400600
            else
                pcSearchAnim = 400610
            end
            ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 30, pcSearchAnim, TARGET_SELF)
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 401040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            ai:AddObserveChrDmyArea(COMMON_OBSERVE_SLOT_BATTLE_STEALTH, TARGET_ENE_0, 7, 90, 120, 30, 4)
            return true
        end
    end
    if eventRequest + 10 <= ai:GetDist(TARGET_ENE_0) and eventRequest >= 0 and ai:GetCurrTargetType() ~= AI_TARGET_TYPE__NONE and ai:GetTopNormalEnemyForgettingTime() >= 5 then
        ai:ClearEnemyTarget()
        ai:ClearSoundTarget()
        ai:ClearIndicationPosTarget()
        ai:ClearLastMemoryTargetPos()
        ai:AddTopGoal(GOAL_COMMON_Wait, 0.1, TARGET_SELF, 0, 0, 0)
        return true
    end
    if not ai:IsCautionState() then
        ai:SetNumber(AI_NUMBER_LATEST_SOUND_ID, 0)
    end
    return false
end

function COMMON_EasySetup3(f2_arg0)
    local f2_local0 = 0
    COMMON_EzSetup(f2_arg0, f2_local0)
end

function COMMON_EzSetup(ai, f3_arg1)
    if not ai:HasSpecialEffectId(TARGET_SELF, 205050) and not ai:HasSpecialEffectId(TARGET_SELF, 205051) and _COMMON_AddStateTransitionGoal(ai, f3_arg1) then
        return true
    end
    _COMMON_SetBattleActLogic(ai, f3_arg1)
    if ai:IsLadderAct(TARGET_SELF) and not ai:HasGoal(GOAL_COMMON_LadderAct) then
        local f3_local0 = ai:GetTopGoal()
        if f3_local0 ~= nil then
            f3_local0:AddSubGoal_Front(GOAL_COMMON_LadderAct, -1, 3000, TARGET_SELF, ai:GetLadderDirMove(TARGET_SELF))
        else
            ai:AddTopGoal(GOAL_COMMON_LadderAct, -1, 3000, TARGET_SELF, ai:GetLadderDirMove(TARGET_SELF))
        end
    end
end

function _COMMON_SetBattleActLogic(ai, f4_arg1)
    local paramMaxHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__maxBackhomeDist)
    local paramHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeDist)
    local paramHomeBattleDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__backhomeBattleDist)
    local paramNonBattleActLife = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__nonBattleActLife)
    local goaLife = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__callHelp_ForgetTimeByArrival)
    local f4_local5 = ai:IsSearchTarget(TARGET_ENE_0)
    local f4_local6 = ai:GetMovePointEffectRange()
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    if ai:TeamHelp_IsValidReply() then
        ai:AddTopGoal(GOAL_COMMON_TeamReplyHelp, goaLife)
        return true
    elseif ai:IsForceBattleGoal() then
        ai:ClearForceBattleGoal()
        ai:ReqPlatoonState(PLATOON_STATE_Battle)
        _COMMON_AddBattleGoal(ai, f4_arg1)
    elseif f4_local5 == true then
        if paramMaxHomeDist < f4_local6 then
            _COMMON_AddNonBattleGoal(ai, paramNonBattleActLife, -1, false)
            return true
        elseif paramHomeDist < f4_local6 then
            if distanceEnemy < paramHomeBattleDist then
                ai:ReqPlatoonState(PLATOON_STATE_Battle)
                _COMMON_AddBattleGoal(ai, f4_arg1)
                return true
            else
                _COMMON_AddNonBattleGoal(ai, paramNonBattleActLife, paramHomeBattleDist, false)
                return true
            end
        else
            _COMMON_AddBattleGoal(ai, f4_arg1)
            return true
        end
    else
        _COMMON_AddNonBattleGoal(ai, -1, -1, true)
        return true
    end
    return false
end

function _COMMON_AddBattleGoal(ai, f5_arg1)
    local prevTargetingState = ai:GetPrevTargetState()
    local currTargetingState = ai:GetCurrTargetType()
    local f5_local2 = 0
    if ai:IsFindState() or ai:IsBattleState() then
        if ai:GetNumber(AI_NUMBER_BLOOD_SMOKE_BLINDNESS) == 1 and ai:HasSpecialEffectId(TARGET_SELF, COMMON_SP_EFFECT_CHUBOSS_REACTION) then
            local random = ai:GetRandam_Int(1, 100)
            if random <= 50 then
                pcSearchAnim = 400600
            else
                pcSearchAnim = 400610
            end
            ai:AddTopGoal(GOAL_COMMON_WaitWithAnime, 30, pcSearchAnim, TARGET_SELF):TimingSetNumber(AI_NUMBER_BLOOD_SMOKE_BLINDNESS, 0, AI_TIMING_SET__ACTIVATE)
            ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 401040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            ai:AddObserveChrDmyArea(COMMON_OBSERVE_SLOT_BATTLE_STEALTH, TARGET_ENE_0, 7, 90, 120, 30, 4)
        elseif ai:IsBattleState() or ai:HasSpecialEffectId(TARGET_SELF, 220020) then
            ai:ReqPlatoonState(PLATOON_STATE_Battle)
            _COMMON_SetBattleGoal(ai)
        elseif ai:IsFindState() then
            ai:ReqPlatoonState(PLATOON_STATE_Find)
            f5_local2 = 2
            _COMMON_AddCautionAndFindGoal(ai, f5_local2, f5_arg1)
        end
    elseif ai:IsCautionState() then
        if currTargetingState == AI_TARGET_TYPE__MEMORY_ENEMY then
            f5_local2 = 0
            _COMMON_AddCautionAndFindGoal(ai, f5_local2, f5_arg1)
        elseif currTargetingState == AI_TARGET_TYPE__SOUND then
            ai:ReqPlatoonState(PLATOON_STATE_Caution)
            f5_local2 = 1
            _COMMON_AddCautionAndFindGoal(ai, f5_local2, f5_arg1)
        elseif currTargetingState == AI_TARGET_TYPE__CORPSE_POS then
            ai:ReqPlatoonState(PLATOON_STATE_Caution)
            f5_local2 = 4
            _COMMON_AddCautionAndFindGoal(ai, f5_local2, f5_arg1)
        else
            ai:ReqPlatoonState(PLATOON_STATE_Caution)
            f5_local2 = 3
            _COMMON_AddCautionAndFindGoal(ai, f5_local2, f5_arg1)
        end
    else
        _COMMON_AddNonBattleGoal(ai, 10, -1, true)
    end
    ai:SetNumber(AI_NUMBER_LATEST_ACTION, COMMON_LATEST_ACTION_BATTLEGOAL)
end

function _COMMON_AddChangeStateActionGoal(f6_arg0, f6_arg1)
end

function _COMMON_AddCautionAndFindGoal(ai, f7_arg1, f7_arg2)
    local paramCautionAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCaution)
    local paramCautionImportantAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionImportant)
    local paramAI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionCorpseTarget = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionCorpseTarget)
    local paramAI_EXCEL_THINK_PARAM_TYPE__goalAction_ToFind = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToFind)
    local paramDisappearAct = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToDisappear)
    local paramAI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionIndicationTarget = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionIndicationTarget)
    local paramMaxHomeDist = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__maxBackhomeDist)
    local f7_local7 = ai:GetMovePointEffectRange()
    local f7_local8 = 0
    local f7_local9 = 1
    local f7_local10 = 2
    local f7_local11 = 3
    local f7_local12 = 4
    local f7_local13 = 5
    local f7_local14 = 0
    local goaLife = -1
    local distanceEnemy = ai:GetDist(TARGET_ENE_0)
    local stopDist = 2.5
    local f7_local18 = ai:GetLatestSoundTargetRank()
    local random = ai:GetRandam_Int(1, 100)
    if f7_arg1 == 0 then
        f7_local14 = paramDisappearAct
    elseif f7_arg1 == 1 and f7_local18 == AI_SOUND_RANK__IMPORTANT then
        f7_local14 = paramCautionImportantAct
    elseif f7_arg1 == 1 then
        f7_local14 = paramCautionAct
    elseif f7_arg1 == 2 then
        f7_local14 = paramAI_EXCEL_THINK_PARAM_TYPE__goalAction_ToFind
    elseif f7_arg1 == 3 then
        f7_local14 = paramAI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionIndicationTarget
    elseif f7_arg1 == 4 then
        f7_local14 = paramAI_EXCEL_THINK_PARAM_TYPE__goalAction_ToCautionCorpseTarget
    end
    if ai:HasSpecialEffectId(TARGET_SELF, 205050) or ai:HasSpecialEffectId(TARGET_SELF, 205051) then
        if ai:IsFindState() then
            _COMMON_SetBattleGoal(ai)
        else
            _COMMON_AddNonBattleGoal(ai, 3, -1, false)
        end
    end
    if ai:IsFindState() then
        if f7_local14 == f7_local9 then
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
        elseif f7_local14 == f7_local10 then
            if ai:CheckDoesExistPathWithSetPoint(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
                if SpaceCheck(ai, goal, 0, 3) == true then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_UnreachTerminate, stopDist, TARGET_SELF, true, -1)
                elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                    ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
                else
                    ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                end
            elseif stopDist + 0.5 < distanceEnemy then
                ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                if not ai:HasSpecialEffectId(TARGET_SELF, 220010) and not ai:HasSpecialEffectId(TARGET_SELF, 220011) then
                    ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, true)
                    if false then
                    end
                end
            end
        elseif f7_local14 == f7_local11 then
            if ai:CheckDoesExistPathWithSetPoint(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
                if SpaceCheck(ai, goal, 0, 4) == true then
                    local walk = false
                    if ai:IsInsideTargetRegion(TARGET_SELF, COMMON_REGION_FORCE_WALK_M11_0) then
                        walk = true
                    end
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_UnreachTerminate, stopDist, TARGET_SELF, walk, -1)
                elseif SpaceCheck(ai, goal, 0, 3) == true then
                    ai:AddTopGoal(GOAL_COMMON_ApproachTarget, 5, POINT_UnreachTerminate, stopDist, TARGET_SELF, true, -1)
                elseif ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                    ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
                else
                    ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                end
            elseif stopDist + 0.5 < distanceEnemy and not ai:HasSpecialEffectId(TARGET_SELF, 220010) and not ai:HasSpecialEffectId(TARGET_SELF, 220011) then
                local walk = false
                if ai:IsInsideTargetRegion(TARGET_SELF, COMMON_REGION_FORCE_WALK_M11_0) then
                    walk = true
                end
                ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk)
                if false then
                end
            end
        elseif f7_local14 == f7_local12 then
            ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
        elseif f7_local14 == f7_local13 then
            if stopDist <= distanceEnemy then
                ai:AddTopGoal(GOAL_COMMON_Stay, 1, 0, TARGET_ENE_0)
            elseif stopDist / 2 <= distanceEnemy then
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, goaLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
            else
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, goaLife, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
            end
        else
            _COMMON_AddNonBattleGoal(ai, 1, -1, false)
        end
    else
        if f7_arg1 == 1 then
            if ai:GetLatestSoundTargetID() == 7900 or ai:GetLatestSoundTargetID() == 7910 then
                stopDist = 0.4
            elseif ai:GetLatestSoundTargetID() == 3501 then
                stopDist = 0.2
            end
        end
        local f7_local20 = 600
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) or ai:HasSpecialEffectId(TARGET_SELF, 200002) then
            if random <= 50 then
                f7_local20 = 400600
            else
                f7_local20 = 400610
            end
        elseif random <= 50 then
            f7_local20 = 610
        end
        ai:RegisterTriggerRegionObserver(1000)
        if ai:GetNumber(AI_NUMBER_LATEST_ACTION) == COMMON_LATEST_ACTION_NONBATTLEGOAL_BATTLE then
            ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(4, 6), TARGET_SELF)
        elseif ai:GetCurrTargetType() == AI_TARGET_TYPE__SOUND and ai:GetLatestSoundTargetID() == 7700 then
            ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(4, 6), TARGET_SELF)
        elseif f7_local14 == f7_local9 then
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
            ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(6, 7), TARGET_SELF)
        elseif f7_local14 == f7_local10 then
            if ai:CheckDoesExistPathWithSetPoint(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
                if f7_arg1 == 0 then
                    local f7_local21 = ai:GetDist_Point(POINT_INITIAL)
                    if stopDist + 0.5 < f7_local21 then
                        ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, -1, POINT_INITIAL, AI_DIR_TYPE_CENTER, stopDist, TARGET_ENE_0, false)
                    else
                        ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(3, 4), TARGET_SELF)
                    end
                else
                    ai:AddTopGoal(GOAL_COMMON_YousumiAct, 10, false, 60, 30, -1)
                    ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                    ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(3, 4), TARGET_SELF)
                end
            elseif stopDist + 0.5 < distanceEnemy then
                if not ai:HasSpecialEffectId(TARGET_SELF, 220010) and not ai:HasSpecialEffectId(TARGET_SELF, 220011) then
                    ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, true)
                else
                    ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(7, 8), TARGET_SELF)
                end
            else
                ai:RegisterTriggerRegion(1000, ai:GetLatestSoundTargetInstanceID(), 5, 5, TARGET_SELF, AI_DIR_TYPE_F, 0)
                ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(3, 4), TARGET_SELF)
            end
        elseif f7_local14 == f7_local11 then
            if ai:CheckDoesExistPathWithSetPoint(TARGET_ENE_0, AI_DIR_TYPE_F, 0, 0) == false then
                if f7_arg1 == 0 then
                    local f7_local21 = ai:GetDist_Point(POINT_INITIAL)
                    if stopDist + 0.5 < f7_local21 then
                        ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, -1, POINT_INITIAL, AI_DIR_TYPE_CENTER, stopDist, TARGET_ENE_0, false)
                    else
                        ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(3, 4), TARGET_SELF)
                    end
                else
                    ai:AddTopGoal(GOAL_COMMON_YousumiAct, 10, false, 60, 30, -1)
                    ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                    ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(3, 4), TARGET_SELF)
                end
            elseif stopDist + 0.5 < distanceEnemy then
                if not ai:HasSpecialEffectId(TARGET_SELF, 220010) and not ai:HasSpecialEffectId(TARGET_SELF, 220011) then
                    local walk = false
                    if ai:IsInsideTargetRegion(TARGET_SELF, COMMON_REGION_FORCE_WALK_M11_0) then
                        walk = true
                    end
                    ai:AddTopGoal(GOAL_COMMON_MoveToSomewhere, goaLife, TARGET_ENE_0, AI_DIR_TYPE_CENTER, stopDist, TARGET_SELF, walk)
                else
                    ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(3, 4), TARGET_SELF)
                end
            else
                ai:RegisterTriggerRegion(1000, ai:GetLatestSoundTargetInstanceID(), 5, 5, TARGET_SELF, AI_DIR_TYPE_F, 0)
                ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(3, 4), TARGET_SELF)
            end
        elseif f7_local14 == f7_local12 then
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
            ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(6, 7), TARGET_SELF)
        elseif f7_local14 == f7_local13 then
            if stopDist <= distanceEnemy then
                ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(3, 4), TARGET_SELF)
            elseif stopDist / 2 <= distanceEnemy then
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, goaLife, TARGET_ENE_0, stopDist, TARGET_ENE_0, true, -1)
            else
                ai:AddTopGoal(GOAL_COMMON_LeaveTarget, goaLife, TARGET_ENE_0, stopDist, TARGET_SELF, false, -1)
            end
        else
            ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
            ai:AddTopGoal(GOAL_COMMON_ConfirmCautionTarget, 30, f7_local20, TARGET_SELF, ai:GetRandam_Float(6, 7), TARGET_SELF)
        end
    end
end

function _COMMON_AddNonBattleGoal(ai, goaLife, enemyReactDist, reactToEnemy)
    ai:TeamHelp_ValidateCall()
    ai:TeamHelp_ValidateReply()
    local forceBattleGoalOnHit = -1
    if ai:HasSpecialEffectId(TARGET_SELF, 205100) or ai:HasSpecialEffectId(TARGET_SELF, 205101) then
        forceBattleGoalOnHit = 9920
    end
    ai:AddTopGoal(GOAL_COMMON_NonBattleAct, goaLife, enemyReactDist, reactToEnemy, false, POINT_INIT_POSE, 0, 0, forceBattleGoalOnHit)
    if ai:IsBattleState() or ai:IsFindState() or ai:IsCautionState() then
        ai:SetNumber(AI_NUMBER_LATEST_ACTION, COMMON_LATEST_ACTION_NONBATTLEGOAL_BATTLE)
    else
        ai:SetNumber(AI_NUMBER_LATEST_ACTION, COMMON_LATEST_ACTION_NONBATTLEGOAL_NON)
    end
end

function _COMMON_AddStateTransitionGoal(ai, f9_arg1)
    if ai:HasSpecialEffectId(TARGET_SELF, 205080) and ai:HasSpecialEffectId(TARGET_SELF, 205081) then
        return false
    end
    local f9_local0 = ai:IsSearchTarget(TARGET_ENE_0)
    local prevTargetingState = ai:GetPrevTargetState()
    local currTargetingState = ai:GetCurrTargetType()
    if f9_arg1 == COMMON_FLAG_BOSS then
    elseif ai:IsFindState() or ai:IsBattleState() then
        ai:ClearSoundTarget()
        ai:ClearIndicationPosTarget()
        if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
            if ai:IsChangeState() and ai:GetPrevTargetState() ~= AI_TARGET_STATE__FIND then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 401040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            end
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) then
            if ai:HasSpecialEffectId(TARGET_SELF, 220070) and ai:IsVisibleCurrTarget() == false then
                if not ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                    ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                else
                    ai:AddTopGoal(GOAL_COMMON_ClearTarget, 3, AI_TARGET_TYPE__NORMAL_ENEMY)
                end
            else
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 201040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            end
            return true
        elseif ai:HasSpecialEffectId(TARGET_SELF, 200001) then
            if ai:HasSpecialEffectId(TARGET_SELF, 220070) and ai:IsVisibleCurrTarget() == false then
                if not ai:IsInsideTarget(TARGET_ENE_0, AI_DIR_TYPE_F, 90) then
                    ai:AddTopGoal(GOAL_COMMON_Turn, 3, TARGET_ENE_0, 40, -1, GOAL_RESULT_Success, true)
                else
                    ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 101040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_ClearTarget, 3, AI_TARGET_TYPE__NORMAL_ENEMY)
                end
            else
                ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 101040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            end
            return true
        else
            ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 1040, TARGET_ENE_0, 9999, 0, 0, 0, 0)
            return true
        end
    elseif ai:IsCautionState() then
        if currTargetingState == AI_TARGET_TYPE__MEMORY_ENEMY then
            if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 401020, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) or ai:HasSpecialEffectId(TARGET_SELF, 200001) then
            else
                ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 1010, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            end
        elseif currTargetingState == AI_TARGET_TYPE__SOUND then
            if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 401020, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) or ai:HasSpecialEffectId(TARGET_SELF, 200001) then
            else
                ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 1010, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            end
        elseif currTargetingState == AI_TARGET_TYPE__INDICATION_POS then
            if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 401020, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) or ai:HasSpecialEffectId(TARGET_SELF, 200001) then
            else
                if ai:IsChangeState() then
                    ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 0.3), TARGET_SELF, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 700, TARGET_ENE_0, 9999, 0)
                    return true
                end
                ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 1010, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            end
        elseif currTargetingState == AI_TARGET_TYPE__CORPSE_POS then
            if ai:HasSpecialEffectId(TARGET_SELF, 200004) then
                ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 401020, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) or ai:HasSpecialEffectId(TARGET_SELF, 200001) then
            else
                if ai:IsChangeState() then
                    ai:AddTopGoal(GOAL_COMMON_Wait, ai:GetRandam_Float(0, 0.3), TARGET_SELF, 0, 0, 0)
                    ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 710, TARGET_ENE_0, 9999, 0)
                    return true
                end
                ai:AddTopGoal(GOAL_COMMON_EndureAttack, 10, 1010, TARGET_ENE_0, 9999, 0, 0, 0, 0)
                return true
            end
        end
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200004) then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 401000, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        return true
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200002) then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 201000, TARGET_ENE_0, 9999, 0, 0, 0, 0)
        return true
    elseif ai:HasSpecialEffectId(TARGET_SELF, 200001) then
        ai:AddTopGoal(GOAL_COMMON_AttackTunableSpin, 10, 101000, TARGET_SELF, 9999, 0, 0, 0, 0)
        return true
    else
    end
    return false
end

function _COMMON_SetBattleGoal(ai)
    local goalId = ai:GetExcelParam(AI_EXCEL_THINK_PARAM_TYPE__battleGoalID)
    local topGoal = ai:AddTopGoal(goalId, -1)
    if topGoal then
        topGoal:SetManagementGoal()
    end
    return true
end

function COMMON_Interrupt(ai, goal)
    local f11_local0 = false
    if ai:IsInterupt(INTERUPT_MovedEnd_OnFailedPath) then
        ai:DecideWalkAroundPos()
        local f11_local1 = ai:GetActTypeOnFailedPathEnd()
        if 0 == f11_local1 then
            f11_local0 = true
        elseif 1 == f11_local1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait_On_FailedPath, -1, 1)
            f11_local0 = true
        elseif 2 == f11_local1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_Wait_On_FailedPath, 2, 1)
            f11_local0 = true
        elseif 3 == f11_local1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_WalkAround_On_FailedPath, -1, 1)
            f11_local0 = true
        elseif 4 == f11_local1 then
            goal:ClearSubGoal()
            goal:AddSubGoal(GOAL_COMMON_BackToHome_On_FailedPath, 100, 1, 2)
            f11_local0 = true
        end
    end
    return f11_local0
end

