-- A fake `ai` and `goal` for running a decompiled battle script. Loaded first, then the shared scripts in
-- out/common/ (SpaceCheck, InsideRange, ReturnKengekiSpecialEffect...), then install() puts back what the mock counts:
-- the weights handed to Common_Battle_Activate and Common_Kengeki_Activate, cooldowns, approaches.
Goal = {}; goals = {}; undefined = {}
out = {}; weights = {}; kind = "A"; vars = {}; obs = {}; verbose = false
local function add(s) out[#out+1] = s end
local function keep(p, acts, k)
  weights = {}; for i=1,100 do if p[i] and p[i] ~= 0 then weights[i]=p[i] end end; allacts = acts; kind = k
  return next(weights) ~= nil
end
function install()
  function RegisterTableGoal(id, name) Goal = {name=name}; goals[#goals+1] = Goal end
  function REGIST_FUNC(ai, goal, f, t) return {f=f, t=t or {}} end
  function Common_Clear_Param(p, a, t) for i=1,100 do p[i]=0; a[i]=nil; t[i]={} end end
  function SetCoolTime(ai, goal, anim, secs, w, soft)
    local p = cfg.passed and cfg.passed[anim]
    if p and p < secs then if w > 0 then return soft end end
    return w
  end
  function Common_Battle_Activate(ai, goal, p, acts) keep(p, acts, "A") end
  -- The real one returns false when every weight is 0: Activate then goes on to pick an ordinary act.
  function Common_Kengeki_Activate(ai, goal, p, acts) return keep(p, acts, "K") end
  function Approach_Act_Flex(ai, goal, stop) add("walk<"..string.format("%g", stop)) end
  undefined = {}  -- what the shared scripts read while loading doesn't count
end
-- rng: the k-th of n stratified draws, a different permutation per call
K, NN, calls = 0, 400, 0
local mult = {1,3,7,9,11,13,17,19,21,23,27,29,31,33,37,39}
local function u()
  calls = calls + 1
  if calls > 24 then return math.random() end
  return (((K * mult[calls % 16 + 1] * 61 + calls * 37) % NN) + 0.5) / NN
end
local function rint(a, b)
  if type(a) ~= "number" then return u() < 0.5 and a or b end  -- between two named constants: AI_DIR_TYPE_ToL, ToR
  if not b then a, b = 0, a end; a = math.floor(a); b = math.floor(b); if b <= a then return a end; return a + math.floor(u() * (b - a + 1)) end
local base = {AI_DIR_TYPE_F=0, AI_DIR_TYPE_R=90, AI_DIR_TYPE_B=180, AI_DIR_TYPE_L=-90}
local function inside(d, w, mx)
  local diff = math.abs(((cfg.ang or 0) - (base[d] or 0) + 180) % 360 - 180)
  return diff <= w / 2 and (not mx or cfg.d <= mx)
end
local function has(set, i) return set ~= nil and set[i] == true end
local M = {}
function M.HasSpecialEffectId(_, t, i) local s = t=="TARGET_SELF" and cfg.me or t=="TARGET_ENE_0" and cfg.you or cfg.ev; return has(s, i) end
-- The SpEffect that just came on (INTERUPT_ActivateSpecialEffect) or went off (INTERUPT_InactivateSpecialEffect).
function M.GetSpecialEffectActivateInterruptType() return cfg.sig or 0 end
function M.GetSpecialEffectInactivateInterruptType() return cfg.off or 0 end
function M.GetDist(_, t) if t == "TARGET_FRI_0" and cfg.fd then return cfg.fd end; return cfg.d end
M.GetDistXZ = M.GetDist; M.GetDistAtoB = M.GetDist; M.GetDist_Point = M.GetDist
-- group fights: thinkAttr_doAdmirer is on whenever a role is given
function M.GetTeamOrder() return cfg.role or "ROLE_TYPE_None" end
function M.GetExcelParam(_, k) if k == "AI_EXCEL_THINK_PARAM_TYPE__thinkAttr_doAdmirer" and cfg.role then return 1 end; return 0 end
function M.GetDistY() return cfg.dy or 0 end
M.GetDistYSigned = M.GetDistY
function M.GetRandam_Int(_, a, b) return rint(a, b) end
function M.GetRandam_Float(_, a, b) return a + (b - a) * u() end
function M.GetHpRate() return cfg.hp or 1 end
-- Deathblows he has taken, and how many he can take (his health bars).
function M.GetNinsatsuNum() return cfg.ns or 0 end
function M.GetNinsatsuMaxNum() return cfg.nsmax or 1 end
function M.IsTargetGuard() return cfg.guard == true end
function M.IsInterupt(_, k) return has(cfg.int, k) end
function M.GetAttackPassedTime(_, a) return cfg.passed and cfg.passed[a] or 999 end
function M.IsInsideTarget(_, t, d, w) return inside(d, w) end
function M.IsInsideTargetCustom(_, a, t, d, w, x, mx) if a == "TARGET_SELF" then return inside(d, w, mx) end; return cfg.youface ~= false end
function M.IsInsideTargetEx(_, a, t, d, w, mx) if a == "TARGET_SELF" then return inside(d, w, mx) end; return cfg.youface ~= false end
function M.IsInsideTargetRegion(_, t, region) return has(cfg.region, region) end
function M.IsEventFlag(_, f) return has(cfg.flags, f) end
function M.GetNpcThinkParamID() return cfg.think or 0 end
function M.IsFinishTimer(_, i) return not (cfg.timers and (cfg.timers[i] or 0) > 0) end
function M.GetTimer(_, i) return cfg.timers and cfg.timers[i] or 0 end
function M.GetNumber(_, i) return cfg.num and cfg.num[i] or 0 end
function M.GetStringIndexedNumber(_, k) return vars[k] or cfg.var and cfg.var[k] or 0 end
function M.SetNumber(_, i, v) if verbose then add("[num"..i.."="..v.."]") end end
function M.SetStringIndexedNumber(_, k, v) vars[k] = v end
function M.SetTimer(_, i, v) if verbose then add("[timer"..i.."="..v.."]") end end
function M.AddObserveSpecialEffectAttribute(_, t, i) if t == "TARGET_SELF" then obs[i] = true end end
function M.DeleteObserveSpecialEffectAttribute(_, t, i) if t == "TARGET_SELF" then obs[i] = nil end end
function M.DeleteObserve() end
function M.Replanning() add("REPLAN") end
M.Replaning = M.Replanning; M.Replannning = M.Replanning  -- both misspellings occur
function M.GetMapHitRadius() return cfg.r or 0.4 end
for _, k in ipairs{"GetExistMeshOnLineDistEx","GetExistMeshOnLineDistSpecifyAngleEx","GetExistMeshOnLineDistSpecifyAngle"} do M[k] = function() return 99 end end
function M.IsExistMeshOnLine() return true end  -- open ground all round, like the distances above
function M.GetToTargetAngle() return cfg.ang or 0 end
function M.IsInsideObserve() return cfg.area == true end
function M.IsTargetOutOfRangeInterruptSlot() return true end
function M.GetEventRequest() return cfg.event or -1 end
function M.GetSA() return 10 end
-- His posture left, as Kengeki_Activate reads it: 0 means broken.
function M.GetSp() return cfg.sp or 100 end
function M.GetSpRate() return (cfg.sp or 100) / 100 end
function M.CheckDoesExistPath() return true end
function M.IsLookToTarget() return true end
function M.IsVisibleTarget() return true end
function M.IsVisibleCurrTarget() return true end
-- Debug hooks for forcing an act from a tool: nothing forced.
function M.DbgGetForceActIdx() return 0 end
function M.DbgGetForceKengekiActIdx() return 0 end
unknown = {}
ai = setmetatable({}, {__index = function(t, k) if M[k] then return M[k] end; unknown[k] = true; return function() return false end end})
-- What AddSubGoal returns: chained setters (TimingSetNumber, SetTargetRange) change nothing counted.
local subgoal = setmetatable({}, {__index = function() return function(self) return self end end})
local dirs = {"F","B","L","R"}
goal = setmetatable({}, {__index = function(t, k)
  if k == "AddSubGoal" then return function(_, kind, ...)
    local a = {...}; kind = string.gsub(tostring(kind), "GOAL_COMMON_", "")
    if kind == "StepSafety" then local s = ""; for i = 1, 4 do if type(a[i+1])=="number" and a[i+1] > 0 then s = s .. dirs[i] end end; add("step" .. s)
    elseif (string.find(kind, "Attack") or string.find(kind, "Combo") or string.find(kind, "Guard")) and type(a[2]) == "number" then
      add("a" .. a[2] .. ((verbose and type(a[4])=="number") and ("(<=" .. string.format("%g", a[4]) .. ")") or ""))
    else add(kind .. (verbose and "(" .. tostring(a[1]) .. "," .. tostring(a[2]) .. "," .. tostring(a[3]) .. ")" or "")) end
    return subgoal
  end end
  return function() return subgoal end end})
setmetatable(_G, {__index = function(t, k)
  if string.find(k, "^REGISTER_GOAL") then return function() end end  -- goal registrations: nothing to do
  if string.find(k, "^AI_") or string.find(k, "^TARGET_") or string.find(k, "^INTERUPT_") or string.find(k, "^GOAL_") or string.find(k, "^GUARD_") or string.find(k, "^ROLE_TYPE_") or string.find(k, "^ORDER_TYPE_") or string.find(k, "^AI") then return k end
  undefined[k] = true; return nil end})
function simrun(what, n, idx)
  NN = n; local res, errs, ob = {}, {}, {}
  for k = 0, n - 1 do
    K, calls, out, vars, obs = k, 0, {}, {}, {}
    local g = goals[1]; local ok, e
    if what == "int" then ok, e = pcall(function() return g.Interrupt(g, ai, goal) end)
    elseif what == "act" then ok, e = pcall(function() g.Activate(g, ai, goal); out = {}; local x = allacts[idx]; return x.f(ai, goal, x.t) end)
    else ok, e = pcall(function() return g.Activate(g, ai, goal) end) end
    if not ok then errs[tostring(e)] = (errs[tostring(e)] or 0) + 1; out[#out+1] = "ERROR" end
    local key = #out > 0 and table.concat(out, " > ") or "-"
    res[key] = (res[key] or 0) + 1; ob[key] = ob[key] or {}; for i in pairs(obs) do ob[key][i] = true end
  end
  return res, errs, ob
end
