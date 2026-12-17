"""Write the generated reference part of an out/cXXXX/README.md: per fight script, its landmarks, acts, signals,
number and timer slots and SpEffect checks, with line numbers. Plain meanings come from glossary.csv."""

import ast
import csv
import html
import re
from collections import defaultdict
from functools import cache
from pathlib import Path

from gamedata.params import names, param

GLOSSARY = Path(__file__).parent / "glossary.csv"
START, END = "<!-- bossai:generated -->", "<!-- /bossai:generated -->"
# Show at most this many items in one table cell; the rest become "+N more".
CAP = 8

FUNC = re.compile(r"^(?:Goal|Logic)\.(\w+) = function|^function (\w+)|^(\w+) = function")
REGIST = re.compile(r"acts\[(\d+)\] = REGIST_FUNC\(ai, goal, self\.(\w+)\)")
# SetCoolTime's last argument is the weight while the animation is on cooldown: 1 keeps the act in the roll at
# weight 1 (soft), 0 takes it out (hard).
COOL = re.compile(r"probabilities\[(\d+)\] = SetCoolTime\(ai, goal, (\w+), (.+?), probabilities\[(\d+)\], ([^,)]+)\)")
WEIGHT = re.compile(r"probabilities\[(\d+)\] = (?!SetCoolTime)(.+?)\s*$")
SUBGOAL = re.compile(r"AddSubGoal\((\w+), [^,]+, (\w+)")
CALL = re.compile(r"self\.(\w+)\(")
# A slot is a number or a named constant (AI_TIMER_PARRY_INTERVAL); the decompiler doesn't always call the AI `ai`.
SLOT = r"(\d+|[A-Za-z_]\w*)"
NUM_SET = re.compile(rf"(?:\b\w+:SetNumber|:TimingSetNumber)\({SLOT}, ")
NUM_GET = re.compile(rf"\b\w+:GetNumber\({SLOT}\)")
TIM_SET = re.compile(rf"(?:\b\w+:SetTimer|:TimingSetTimer)\({SLOT}, ")
TIMER_SET = re.compile(rf"(?:\b\w+:SetTimer|:TimingSetTimer)\({SLOT}, ([\d.]+)")
# A block that runs while a timer is still going: what it zeroes is locked until the timer ends.
TIMER_LOCK = re.compile(
    rf"^\s*if (?:not \w+:IsFinishTimer\({SLOT}\)|\w+:IsFinishTimer\({SLOT}\) == false|\w+:GetTimer\({SLOT}\) > 0)"
    r"(?: or .*)? then\s*$"
)
WEIGHT_ANY = re.compile(r"probabilities\[(\d+)\] = (?!SetCoolTime)(.+?)\s*$")
TIM_GET = re.compile(rf"\b\w+:(?:IsFinishTimer|GetTimer)\({SLOT}\)")
# Slots with a name of their own instead of a number: ai:SetStringIndexedNumber("Dist_SideStep", 5).
NAMED_SET = re.compile(r'\b\w+:SetStringIndexedNumber\("(\w+)", ')
NAMED_GET = re.compile(r'\b\w+:GetStringIndexedNumber\("(\w+)"\)')
CONST = re.compile(r"^(?:local )?([A-Za-z_]\w*) = (-?\d+)\s*$")
HAS = re.compile(r"\b\w+:HasSpecialEffectId\((TARGET_\w+), (\d+)\)")
OBSERVE = re.compile(r"\b\w+:AddObserveSpecialEffectAttribute\((TARGET_\w+), (\d+)\)")
# The event target is the character a map event pairs him with (Set Character Event Target), e.g. a duo partner.
WHO = {"TARGET_SELF": "him", "TARGET_ENE_0": "you", "TARGET_EVENT": "event target"}
# AI state SpEffects (in combat, alerted) the game adds on its own; they aren't signals from animations.
STATE = {200002, 200004}

# The shared attack goals (aicommon.luabnd.dcx) all hand their move to CommonAttack, whose third parameter is
# successDist; each also passes a fixed successAngle, the half-width of a cone in front of him. Per ERAiAPI
# (https://eladidu.github.io/readable-ds-lua/, written for Elden Ring), the goal fails when, as it ends, you are
# farther than successDist or outside that cone. A failed goal fails the act, the AI picks again, and the subgoals
# after it never play: that is how a combo stops early. 180 is the full circle, so no angle check.
ATTACK_GOALS = {
    "Attack": 180,
    "EndureAttack": 180,
    "AttackImmediateAction": 180,
    "AttackNonCancel": 180,
    "StabCounterAttack": 180,
    "AttackTunableSpin": 180,
    "ComboAttack": None,  # its sixth parameter
    "ComboAttack_SuccessAngle180": 180,
    "ComboAttackTunableSpin": 90,
    "ComboFinal": 180,
    "ComboRepeat": 90,
    "ComboRepeat_SuccessAngle180": 180,
    "ComboTunable_SuccessAngle180": 180,
    "GuardBreakAttack": 90,
    "GuardBreakTunable": 90,
    "NonspinningAttack": 180,
    "NonspinningComboAttack": 180,
    "NonspinningComboRepeat": 180,
    "NonspinningComboFinal": 180,
}
# Scripts write 999 or 9999 for "no range check".
NO_RANGE = 999
RADIUS = re.compile(r"\b\w+:GetMapHitRadius\(TARGET_SELF\)")
# A named slot read inside a distance: ai:GetStringIndexedNumber("Dist_Rush").
SLOT_READ = re.compile(r'\b\w+:GetStringIndexedNumber\("(\w+)"\)')
# With this failure option a failed goal lets the next subgoal play anyway.
GO_ON = "AI_GOAL_FAILED_END_OPT__PARENT_NEXT_SUB_GOAL"


def load_glossary():
    """Return {key: meaning} from glossary.csv: speffect:110450 for every script, speffect:540000_battle:5025
    for one script, number:508000_battle:5 and timer:508000_battle:3 for a script's slots (any script of the
    group that shares them), timer:AI_TIMER_PARRY_INTERVAL for a slot named by a constant in every script, and
    named:508000_battle:Dist_Rush for a slot with a name of its own (SetStringIndexedNumber)."""
    if not GLOSSARY.exists():
        return {}
    with open(GLOSSARY, newline="", encoding="utf-8") as f:
        return {r["key"]: r["meaning"] for r in csv.DictReader(f) if r["key"] and not r["key"].startswith("#")}


@cache
def cyclers():
    """{SpEffect id: [ids of SpEffects that keep adding it every few tenths of a second]}: 205026 adds 5026 every
    0.3 s, so an animation that sends 205026 sends 5026."""
    out = defaultdict(list)
    for i, row in param("SpEffectParam").items():
        if row.get("cycleOccurrenceSpEffectId", -1) > 0:
            out[row["cycleOccurrenceSpEffectId"]].append(i)
    return out


def via_note(via):
    return f" (via {via})" if via else ""


def cell(items):
    """Join items for a table cell, keeping the first CAP."""
    items = list(dict.fromkeys(items))
    more = f", +{len(items) - CAP} more" if len(items) > CAP else ""
    return ", ".join(items[:CAP]) + more


def arg_at(line, i):
    """The call argument that starts at index i: up to the next comma or closing bracket outside brackets."""
    depth = 0
    for j in range(i, len(line)):
        c = line[j]
        if c == "(":
            depth += 1
        elif c in ",)" and depth == 0:
            return line[i:j].strip()
        elif c == ")":
            depth -= 1
    return line[i:].strip()


def call_args(line, i):
    """The arguments of a call whose opening bracket is at index i, split at top-level commas."""
    args, depth, start = [], 0, i + 1
    for j in range(i + 1, len(line)):
        c = line[j]
        if c in "([{":
            depth += 1
        elif c in ")]}":
            if depth == 0:
                return [*args, line[start:j].strip()]
            depth -= 1
        elif c == "," and depth == 0:
            args.append(line[start:j].strip())
            start = j + 1
    return [*args, line[start:].strip()]


def arith(text, r):
    """The value of a sum like "3.8-r+2", with r his collision radius, rounded to centimetres; None if the text
    holds anything else, or r if the radius is unknown."""
    try:
        tree = ast.parse(text, mode="eval").body
    except SyntaxError:
        return None

    def ev(node):
        match node:
            case ast.Constant(value=float() | int() as v) if not isinstance(v, bool):
                return v
            case ast.Name(id="r") if r is not None:
                return r
            case ast.UnaryOp(op=ast.USub(), operand=a):
                return -ev(a)
            case ast.BinOp(left=a, op=ast.Add(), right=b):
                return ev(a) + ev(b)
            case ast.BinOp(left=a, op=ast.Sub(), right=b):
                return ev(a) - ev(b)
        raise ValueError(text)

    try:
        return round(ev(tree), 2)
    except ValueError:
        return None


def indent(line):
    return len(line) - len(line.lstrip())


def esc(text):
    return str(text).replace("|", "\\|")


class Script:
    """A decompiled Lua script, split into functions."""

    def __init__(self, path):
        self.path, self.stem = path, path.stem
        self.lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        self.funcs = []  # [(name, first line, last line)], 1-based
        for i, line in enumerate(self.lines, 1):
            m = FUNC.match(line)
            if m:
                if self.funcs:
                    self.funcs[-1] = (*self.funcs[-1][:2], i - 1)
                self.funcs.append((m[1] or m[2] or m[3], i, len(self.lines)))
        self.span = {name: (a, b) for name, a, b in self.funcs}
        # Constants the script defines at its top level, outside any function.
        self.consts = {m[1]: int(m[2]) for line in self.lines if (m := CONST.match(line))}

    def owner(self, n):
        """Name of the function holding line n."""
        return next((name for name, a, b in self.funcs if a <= n <= b), "top")

    def where(self, n):
        return f"{self.owner(n)} L{n}"

    def body(self, name):
        a, b = self.span.get(name, (0, -1))
        return [(i, self.lines[i - 1]) for i in range(a, b + 1)]

    def find(self, pattern, name=None):
        """[(line number, match)] for every match, in one function or the whole script."""
        rows = self.body(name) if name else enumerate(self.lines, 1)
        return [(i, m) for i, line in rows for m in pattern.finditer(line)]


class Reference:
    """Collects what one script does and renders it as Markdown."""

    def __init__(self, script, anims, glossary, sp_names, radius=None):
        self.s, self.anims, self.g, self.sp_names = script, anims, glossary, sp_names
        self.radius = radius  # his collision radius, when every enemy that runs the script has the same one
        self.acts = {}  # registering function -> {index: act function}
        for n, m in script.find(REGIST):
            self.acts.setdefault(script.owner(n), {})[int(m[1])] = m[2]
        self.group = self.pick_group()

    # Animations ---------------------------------------------------------------------------------------------

    def resolve(self, name, token, n):
        """The animations an argument can stand for on line n: a number, or every number a local may hold there.
        The function runs forward to line n, keeping the values each branch of an if can leave: a default that
        every branch below it overwrites drops out, one an if without else may keep stays."""
        if token.isdigit():
            return [int(token)]
        assign = re.compile(rf"(?:local )?{re.escape(token)} = (.+)$")
        cur: list[int] = []
        # Open blocks: [kind, values on entering, values each finished branch left, whether there is an else].
        stack: list[list] = []
        for i, line in self.s.body(name)[1:]:
            if i >= n:
                break
            text = line.strip()
            if re.match(r"if\b.*\bthen$", text):
                stack.append(["if", cur, [], False])
            elif re.match(r"elseif\b.*\bthen$", text) or text == "else":
                if stack and stack[-1][0] == "if":
                    stack[-1][2].append(cur)
                    stack[-1][3] |= text == "else"
                    cur = stack[-1][1]
            elif re.match(r"(for|while)\b.*\bdo$", text) or text == "do":
                stack.append(["loop" if text != "do" else "do", cur, [], False])
            elif text == "end" and stack:
                kind, entry, done, has_else = stack.pop()
                if kind == "if":
                    # The value an if without else may leave untouched comes first: the default, then the swaps.
                    branches = ([] if has_else else [entry]) + [*done, cur]
                    cur = list(dict.fromkeys(v for b in branches for v in b))
                elif kind == "loop":  # it may run no times
                    cur = list(dict.fromkeys([*entry, *cur]))
            elif text.startswith("return"):
                cur = []  # this path never reaches line n
            elif m := assign.match(text):
                cur = [int(m[1])] if m[1].isdigit() else []
        return cur

    def expr(self, name, token, n):
        """A local's value as written where it was set, for a cell (a random cooldown, say)."""
        if not re.fullmatch(r"[A-Za-z_]\w*", token):
            return token
        for i, line in reversed(self.s.body(name)):
            m = re.match(rf"\s*(?:local )?{re.escape(token)} = (.+?)\s*$", line)
            if i < n and m:
                return f"`{m[1]}`"
        return token

    def own_steps(self, name):
        """[(animation, condition)] for each animation the function queues. The condition, like "≤3.8-r, in
        front", is what keeps the act going past this attack (see ATTACK_GOALS); it is empty when nothing follows
        the attack or it has no checks."""
        out = []
        for n, m in self.s.find(SUBGOAL, name):
            aids = [aid for aid in self.resolve(name, m[2], n) if aid >= 3000]
            if aids:
                cond = self.condition(name, n, m)
                out += [(aid, cond) for aid in aids]
        return out

    def own_anims(self, name):
        return [aid for aid, _ in self.own_steps(name)]

    def condition(self, name, n, m):
        goal = m[1].removeprefix("GOAL_COMMON_")
        line = self.s.lines[n - 1]
        if goal not in ATTACK_GOALS or GO_ON in line or not self.followed(name, n):
            return ""
        # [goal, life, animation, target, successDist, ...]
        args = call_args(line, m.start() + len("AddSubGoal"))
        parts, ranges = [], []
        if len(args) > 4:
            dist = RADIUS.sub("r", self.expr(name, args[4], n).strip("`"))
            # 9999, or 999 - r: no range check either way.
            lead = re.match(r"\d+(?:\.\d+)?", dist)
            if not (lead and float(lead[0]) >= NO_RANGE):
                values = [arith(case, self.radius) for case in self.slot_cases(dist)]
                if None not in values:
                    ranges = [f"≤{v:g} m" for v in dict.fromkeys(values)]
                elif re.fullmatch(r"[A-Za-z_]\w*", dist) and not any(
                    re.search(rf"\b{dist}\s*=[^=]", t) for t in self.s.lines
                ):
                    ranges = ["≤? m"]  # a global nothing sets: the check gets nil
                else:
                    ranges = ["≤" + re.sub(r"\s*([-+])\s*", r"\1", dist)]
        angle = ATTACK_GOALS[goal]
        if angle is None:
            angle = self.expr(name, args[7], n).strip("`") if len(args) > 7 else "0"
        angle = str(angle)
        if angle == "90":
            parts.append("in front")
        elif angle not in ("180", "360"):
            parts.append(f"within {angle}° of his front")
        # A range that depends on a named slot is one check per value the slot can hold, as alternatives.
        return " / ".join(", ".join([rng, *parts]) for rng in ranges) if ranges else ", ".join(parts)

    def slot_cases(self, dist):
        """The distance text once per value of the named slot it reads, when the script only ever sets that slot
        to plain numbers; else the text as it is."""
        m = SLOT_READ.search(dist)
        if not m:
            return [dist]
        values = []
        for line in self.s.lines:
            for v in re.finditer(rf'SetStringIndexedNumber\("{re.escape(m[1])}",\s*([^)]*)\)', line):
                if not re.fullmatch(r"-?\d+(?:\.\d+)?", v[1].strip()):
                    return [dist]
                values.append(v[1].strip())
        cases = [SLOT_READ.sub(value, dist, count=1) for value in dict.fromkeys(values)]
        return [c for case in cases for c in self.slot_cases(case)] or [dist]

    def followed(self, name, n):
        """Whether another subgoal plays after the one on line n: one later in its block, or after the block,
        skipping any else branch the line's block belongs to. A return before it ends the act."""
        level = indent(self.s.lines[n - 1])
        skip = None  # indent of an else branch being skipped
        for i, line in self.s.body(name):
            if i <= n or not line.strip():
                continue
            ind, text = indent(line), line.strip()
            if skip is not None:
                if ind <= skip and text == "end":
                    skip = None
                    level = ind
                continue
            if ind < level and re.match(r"(else|elseif)\b", text):
                skip = ind
                continue
            if ind < level:
                level = ind
            if "AddSubGoal(" in line:
                return True
            if ind <= level and text.startswith("return"):
                return False
        return False

    def steps_of(self, name, seen=None):
        """[(animation, condition)] a function queues, following calls to other functions of the script."""
        seen = seen or set()
        if name in seen:
            return []
        seen.add(name)
        out = self.own_steps(name)
        for _, m in self.s.find(CALL, name):
            if m[1] in self.s.span and m[1] != name:
                out += self.steps_of(m[1], seen)
        return out

    def anims_of(self, name):
        """Animations a function plays, following calls to other functions of the script."""
        return [aid for aid, _ in self.steps_of(name)]

    def combos(self):
        """{act function: {"a3001": "≤3.3 m, in front"}}: per act, the checks that keep it going, keyed by
        animation as the chart cards write it (a3001, without the a100_ group). Two branches that check the same
        animation differently are joined with " / "."""
        out = {}
        for name, _, _ in self.s.funcs:
            if not re.fullmatch(r"(Act|Kengeki)\d+", name):
                continue
            conds = defaultdict(list)
            for aid, cond in self.steps_of(name):
                if cond and cond not in conds[f"a{aid}"]:
                    conds[f"a{aid}"].append(cond)
            if conds:
                out[name] = {a: " / ".join(c) for a, c in conds.items()}
        return out

    def step_label(self, step):
        aid, cond = step
        return f"{self.label(aid)} ({cond})" if cond else self.label(aid)

    def players(self, aid):
        """The functions that play an animation, in script order: acts (following their calls) and any other
        function that plays it itself, such as an Interrupt. An act nothing registers or calls doesn't count."""
        used = {fn for table in self.acts.values() for fn in table.values()}
        used |= {m[1] for _, m in self.s.find(CALL)}
        out = []
        for name, _, _ in self.s.funcs:
            act = re.fullmatch(r"(Act|Kengeki)\d+", name)
            if act and name not in used:
                continue
            if aid in (self.anims_of(name) if act else self.own_anims(name)):
                out.append(name)
        return out

    def timer_locks(self, name):
        """{act index: [(timer slot, line)]} for every weight a running timer sets to 0 in a function."""
        body = self.s.body(name)
        out = defaultdict(list)
        for k, (n, line) in enumerate(body):
            m = TIMER_LOCK.match(line)
            if not m:
                continue
            for _, inner in body[k + 1 :]:
                if inner.strip() and indent(inner) <= indent(line):
                    break
                z = re.match(r"\s*probabilities\[(\d+)\] = 0\s*$", inner)
                if z:
                    out[int(z[1])].append((m[1] or m[2], n))
        return out

    def alone(self, name, n, i):
        """Whether the weight set on line n is the only one in its roll: no other act gets a weight on any line
        that can run together with it. Sibling branches of each if around it can't, everything else might."""
        body = self.s.body(name)
        pos = next(k for k, (ln, _) in enumerate(body) if ln == n)
        excluded = set()
        k, depth = pos, indent(body[pos][1])
        while True:
            # The header of the block holding line k: the nearest line above it that is less indented.
            h = next((j for j in range(k - 1, -1, -1) if body[j][1].strip() and indent(body[j][1]) < depth), None)
            if h is None:
                break
            head, level = body[h][1].strip(), indent(body[h][1])
            if re.match(r"(if|elseif|else)\b", head):
                start = h
                while not re.match(r"if\b", body[start][1].strip()):
                    start = next(j for j in range(start - 1, -1, -1) if indent(body[j][1]) == level)
                end = next(
                    j for j in range(h + 1, len(body)) if indent(body[j][1]) == level and body[j][1].strip() == "end"
                )
                branch_end = next(j for j in range(h + 1, len(body)) if indent(body[j][1]) == level)
                excluded |= {body[j][0] for j in range(start, end + 1) if not h <= j < branch_end}
            k, depth = h, level
        for ln, line in body:
            m = WEIGHT_ANY.search(line)
            if m and ln not in excluded and int(m[1]) != i and m[2] != "0":
                return False
        return True

    def pick_group(self):
        """The animation group the script plays: the one holding the most of the animation ids it names
        (a later phase can swap in group a100; the scripts still name 3007, not 100003007)."""
        used = {a for name in self.s.span for a in self.own_anims(name)}
        groups = {aid // 1000000 for aid in self.anims}
        return min(groups, key=lambda g: (-sum(g * 1000000 + a in self.anims for a in used), g)) if groups else 0

    def group_name(self):
        return f"a{self.group:03d}_"

    def label(self, aid):
        return f"a{aid}" if not self.group else f"a{self.group:03d}_{aid}"

    # Sections -----------------------------------------------------------------------------------------------

    def landmarks(self):
        rows = []
        for name, a, b in self.s.funcs:
            if re.fullmatch(r"(Act|Kengeki)\d+", name):
                continue
            rows.append(f"| `{name}` | {a}–{b} |")
        for reg in self.acts:
            for what, p in (("weights", WEIGHT), ("cooldowns", COOL), ("act table", REGIST)):
                n = next((n for n, _ in self.s.find(p, reg)), None)
                if n:
                    rows.append(f"| `{reg}`: {what} start | {n} |")
        return ["| Where | Lines |", "|---|---|", *rows]

    def act_table(self, reg, table):
        s = self.s
        weights, zeroed, cool = defaultdict(list), defaultdict(list), defaultdict(list)
        weight_lines = defaultdict(list)  # index -> [(line, value as written)]
        for n, m in s.find(WEIGHT, reg):
            i, v = int(m[1]), m[2]
            (zeroed if v == "0" else weights)[i].append(f"{v} (L{n})")
            weight_lines[i].append((n, v))
        locks = self.timer_locks(reg)
        timer_sets = defaultdict(list)
        for n, m in s.find(TIMER_SET):
            timer_sets[m[1]].append(f"{m[2]} s in {s.owner(n)}")
        for n, m in s.find(COOL, reg):
            cool[int(m[1])].append((n, m))
        calls = defaultdict(list)
        for n, m in s.find(CALL):
            if m[1] in s.span and s.owner(n) != m[1]:
                calls[m[1]].append(s.where(n))
        rows = ["| # | Function | Lines | Animations | Weights | Cooldown | Notes |", "|---|---|---|---|---|---|---|"]
        for i in sorted(set(table) | set(weights) | set(cool)):
            fn = table.get(i)
            notes = []
            if fn is None:
                notes.append(
                    "**weighted, but no act has this number**" if weights[i] else "a cooldown for a number no act has"
                )
                rows.append(f"| {i} | | | | {cell(weights[i])} | | {'; '.join(notes)} |")
                continue
            span = s.span.get(fn)
            steps = self.steps_of(fn) if span else []
            anims = [aid for aid, _ in steps]
            by = [c for c in calls[fn] if not c.startswith(reg)]
            if not span:
                notes.append(f"**`{fn}` is not defined**" if weights[i] else f"`{fn}` is not defined, never weighted")
            elif not weights[i]:
                notes.append(f"never weighted; called from {cell(by)}" if by else "never weighted, never called")
            cds = []
            for n, m in cool[i]:
                aid = next(iter(self.resolve(reg, m[2], n)), None)
                to = m[5].strip()
                # A last argument above 1 raises the weight instead: a boost after that animation, not a cooldown.
                boost = to.isdigit() and int(to) > 1
                weight = f"{'boost to ' if boost else ''}weight {self.expr(reg, to, n)}"
                kind = {"0": "hard", "1": "soft"}.get(to, weight)
                cds.append(f"{self.label(aid) if aid else m[2]}, {self.expr(reg, m[3].strip(), n)} s, {kind} (L{n})")
                if aid and anims and aid not in anims:
                    # Often deliberate: the act also waits after another act's move. Only a cooldown on an
                    # animation no act plays is dead.
                    others = [f for f in self.players(aid) if f != fn]
                    notes.append(
                        f"also cools down after {self.label(aid)} ({cell(f'`{f}`' for f in others)})"
                        if others
                        # Movement goals play walk, run and step animations (a5xxx) without naming them.
                        else f"cooldown is on {self.label(aid)}, which no subgoal plays (movement may)"
                        if aid % 10000 >= 5000
                        else f"boost after {self.label(aid)}, which the script never plays (the behaviour may)"
                        if boost
                        else f"cooldown is on {self.label(aid)}, which the script never plays"
                    )
                if int(m[4]) != i:
                    slip = f"cooldown reads probabilities[{m[4]}]"
                    notes.append(f"**{slip}, so its weight is replaced**" if weights[i] else slip)
            cd = "; ".join(cds)
            for t, n in locks.get(i, []):
                notes.append(f"hard while timer {t} runs (L{n}; {cell(timer_sets.get(t, ['never set']))})")
            if any(m[5].strip() == "1" for _, m in cool[i]):
                alone = [n for n, v in weight_lines[i] if v != "0" and self.alone(reg, n, i)]
                if alone:
                    where = cell(f"L{n}" for n in alone)
                    notes.append(f"alone in its roll at {where}, so its soft cooldown can't hold it back there")
            if zeroed[i]:
                notes.append("set to 0 at " + cell(z.split("(")[1].rstrip(")") for z in zeroed[i]))
            lines = f"{span[0]}–{span[1]}" if span else ""
            rows.append(
                f"| {i} | `{fn}` | {lines} | {esc(cell(map(self.step_label, steps)))} | {cell(weights[i])} | {cd} | "
                f"{esc('; '.join(notes))} |"
            )
        return rows

    def speffect_uses(self):
        """{id: [(line, how, who)]} for every SpEffect check in the script."""
        s, uses = self.s, defaultdict(list)
        observed = {}
        for _, m in s.find(OBSERVE):
            observed[int(m[2])] = WHO.get(m[1], m[1])
        for n, m in s.find(HAS):
            uses[int(m[2])].append((n, "has", WHO.get(m[1], m[1])))
        # The interrupt type and the kengeki SpEffect are read into locals, or compared directly.
        for kind, src in (
            ("interrupt", r"\b\w+:GetSpecialEffectActivateInterruptType\(\d\)"),
            ("kengeki", r"ReturnKengekiSpecialEffect\(ai\)"),
        ):
            names_ = {m[1] for _, line in enumerate(s.lines) for m in re.finditer(rf"local (\w+) = {src}", line)}
            pat = re.compile(rf"(?:{src}|\b(?:{'|'.join(map(re.escape, names_)) or 'x^'})\b) == (\d+)")
            for n, m in s.find(pat):
                sid = int(m[1])
                if sid == 0:  # "no kengeki SpEffect"
                    continue
                who = "him" if kind == "kengeki" else observed.get(sid, "?")
                uses[sid].append((n, kind, who))
        for sid in observed:
            uses.setdefault(sid, [])
        return uses, observed

    def senders(self, sid, any_group=False):
        """[(animation id, start, via)] of animations in the script's group that add the SpEffect, or a SpEffect
        that keeps adding it (via: that one's id, else None). With any_group, of animations in every group, with the
        group kept in the id (100003001)."""
        ids = {sid: None} | dict.fromkeys(cyclers().get(sid, ()), 0)
        out = []
        for aid, anim in self.anims.items():
            if aid // 1000000 != self.group and not any_group:
                continue
            for e in anim.events:
                got = e.args.get("SpEffectID")
                if e.type in (66, 67) and got in ids:
                    out.append((aid if any_group else aid % 1000000, e.start, got if ids[got] is not None else None))
                    break
        return sorted(out, key=lambda x: x[:2])

    def signals(self, uses, observed):
        sent_anywhere = {e.args.get("SpEffectID") for a in self.anims.values() for e in a.events if e.type in (66, 67)}
        sent_anywhere |= {t for t, srcs in cyclers().items() if sent_anywhere & set(srcs)}
        ids = [
            i
            for i in sorted(uses)
            if i not in STATE and (i in sent_anywhere or (observed.get(i) == "him" and 5000 <= i < 5100))
        ]
        # Attacks (a3000-a3999) only play when a script asks for them; reactions like a8600 play on their own.
        played = {a for name in self.s.span for a in self.own_anims(name)}

        def unplayed(a):
            return 3000 <= a < 4000 and a not in played

        rows = ["| SpEffect | Sent by (animation @ s) | Read at | Meaning |", "|---|---|---|---|"]
        for sid in ids:
            whos = {w for _, _, w in uses[sid]} or {observed.get(sid)}
            if whos == {"event target"}:
                # Sent by the partner's animations, which may be on another group (or another model): no † or bold.
                snd = self.senders(sid, any_group=True)
                full = (f"a{a // 1000000:03d}_{a % 1000000}" if a >= 1000000 else f"a{a}" for a, _, _ in snd)
                who = "event target: " + (
                    cell(f"{n} @{t:.2f}{via_note(v)}" for n, (_, t, v) in zip(full, snd, strict=True))
                    or "none of this model's animations"
                )
                read = cell(f"{h} L{n}" for n, h, _ in uses[sid]) or "observed only"
                rows.append(f"| {sid} | {who} | {read} | {esc(self.meaning(sid))} |")
                continue
            snd = self.senders(sid)
            other = [(a, t, v) for a, t, v in self.senders(sid, any_group=True) if a // 1000000 != self.group]
            if snd:
                who = cell(f"{self.label(a)}{'†' if unplayed(a) else ''} @{t:.2f}{via_note(v)}" for a, t, v in snd)
            elif other:
                # Another group's animations: rows whose SpEffects swap that group in (Lady Butterfly's second bar
                # plays a100_) send it, so it isn't dead.
                who = cell(f"a{a // 1000000:03d}_{a % 1000000} @{t:.2f}{via_note(v)}" for a, t, v in other)
            else:
                who = f"no {self.group_name()} animation"
            if uses[sid] and not other and all(unplayed(a) for a, _, _ in snd):
                who = f"**{who}**"
            read = cell(f"{h} L{n}" for n, h, _ in uses[sid]) or "observed only"
            rows.append(f"| {sid} | {who} | {read} | {esc(self.meaning(sid))} |")
        if not ids:
            return []
        return ["† this script never plays the animation (a common function or another script might).", "", *rows]

    def meaning(self, sid):
        return self.g.get(f"speffect:{self.s.stem}:{sid}") or self.g.get(f"speffect:{sid}", "")

    def speffect_table(self, uses):
        rows = ["| SpEffect | On | Name in the game files | Meaning | Checked at |", "|---|---|---|---|---|"]
        for sid in sorted(uses):
            who = cell(sorted({w for _, _, w in uses[sid]})) or "him"
            at = cell(f"{h} {self.s.where(n)}" for n, h, _ in uses[sid]) or "observed only"
            rows.append(f"| {sid} | {who} | {esc(self.sp_names.get(sid, ''))} | {esc(self.meaning(sid))} | {at} |")
        return rows

    def render(self):
        out = [f"### 📜 `{self.s.path.name}`", ""]
        if self.acts:
            out[1:1] = ["", f"Plays animation group `{self.group_name()}`."]
        out += ["#### 🗺️ Landmarks", "", *self.landmarks(), ""]
        for reg, table in self.acts.items():
            out += [f"#### 🎲 Acts picked in `{reg}`", "", *self.act_table(reg, table), ""]
        uses, observed = self.speffect_uses()
        if self.acts:
            sig = self.signals(uses, observed)
            if sig:
                out += ["#### 📡 Signals from animations", "", *sig, ""]
        if uses:
            out += ["#### ✨ SpEffect checks", "", *self.speffect_table(uses), ""]
        return out


class Slots:
    """Number slots and timers of the scripts one enemy runs. Slots belong to the enemy's AI, not to a script:
    its logic script and its battle scripts (one per phase) share them."""

    def __init__(self, scripts, glossary, constants, shared=()):
        self.scripts, self.g = scripts, glossary
        self.many = len(scripts) > 1
        self.consts = constants
        # The shared scripts (out/common/): Init_Pseudo_Global sets named slots such as Dist_SideStep for every
        # enemy, and shared goals read them.
        self.shared = shared

    def where(self, s, n):
        return f"{s.stem} {s.where(n)}" if self.many else s.where(n)

    def key(self, s, token, kind):
        """The slot a call names: its number, the number a constant stands for, its own name (kind "named"), or the
        bare name of a constant if no script defines it (the call then passes nil)."""
        if kind == "named":
            return (-1, token)
        if token.isdigit():
            return int(token)
        value = s.consts.get(token, self.consts.get(token))
        return (value, token) if value is not None else token

    def label(self, key):
        if isinstance(key, int):
            return str(key)
        if isinstance(key, tuple):
            return f"`{key[1]}`" if key[0] < 0 else f"{key[0]} (`{key[1]}`)"
        return f"**`{key}`**"

    def meaning(self, kind, key):
        """The glossary line for the slot; one per script, labelled, when the scripts' lines differ (a phase can
        use a slot its other phase doesn't)."""
        if isinstance(key, str):
            return "**not defined anywhere: the call passes nil**"
        i = key if isinstance(key, int) else key[1] if key[0] < 0 else key[0]
        found = {s.stem: self.g[k] for s in self.scripts if (k := f"{kind}:{s.stem}:{i}") in self.g}
        if len(set(found.values())) > 1:
            return "; ".join(f"{stem}: {m}" for stem, m in found.items())
        if found:
            return next(iter(found.values()))
        return self.g.get(f"{kind}:{key[1]}", "") if isinstance(key, tuple) else ""

    def table(self, kind, set_re, get_re):
        sets, gets = defaultdict(list), defaultdict(list)
        for s in self.scripts:
            for n, m in s.find(set_re):
                sets[self.key(s, m[1], kind)].append(f"{arg_at(s.lines[n - 1], m.end())} in {self.where(s, n)}")
            for n, m in s.find(get_re):
                gets[self.key(s, m[1], kind)].append(self.where(s, n))
        if not sets and not gets:
            return []
        if kind == "named":  # only slots the boss's own scripts use, as every enemy's are in the shared ones
            mine = set(sets) | set(gets)
            for s in self.shared:
                for found, pattern in ((sets, set_re), (gets, get_re)):
                    for n, m in s.find(pattern):
                        if (k := self.key(s, m[1], kind)) in mine:
                            arg = f"{arg_at(s.lines[n - 1], m.end())} in " if found is sets else ""
                            found[k].append(f"{arg}shared {s.stem} {s.where(n)}")
        unit = " s" if kind == "timer" else ""
        rows = ["| Slot | Set to | Read in | Meaning |", "|---|---|---|---|"]

        def order(k):
            return (0, k, "") if isinstance(k, int) else (0, *k) if isinstance(k, tuple) else (1, 0, k)

        for k in sorted(set(sets) | set(gets), key=order):
            st = cell(x.replace(" in ", f"{unit} in ", 1) for x in sets[k]) or "**never set**"
            rd = cell(gets[k]) or "never read"
            rows.append(f"| {self.label(k)} | {esc(st)} | {esc(rd)} | {esc(self.meaning(kind, k))} |")
        return rows

    def render(self):
        out = []
        for title, kind, a, b in (
            ("🔢 Number slots", "number", NUM_SET, NUM_GET),
            ("⏱️ Timers", "timer", TIM_SET, TIM_GET),
            ("🏷️ Named slots", "named", NAMED_SET, NAMED_GET),
        ):
            t = self.table(kind, a, b)
            if t:
                out += [f"#### {title}", "", *t, ""]
        if not out:
            return []
        files = ", ".join(f"`{s.path.name}`" for s in self.scripts)
        head = [f"### 🔢 Slots: {files}", ""]
        if self.many:
            head += ["One table for these scripts: one enemy runs them all, and they share its AI's slots.", ""]
        return head + out


def slot_groups(scripts, pairs, runs):
    """Groups of scripts that share slots: those one enemy runs (runs: per enemy, its (battle, logic) pairs, phases
    included), and the battle and logic script of each think row no placed enemy runs. A logic script two enemies
    run goes in both groups (the Headless Ape fight's apes share 510000_logic, not their slots)."""
    by_id = defaultdict(list)
    for s in scripts:
        by_id[int(s.stem.split("_")[0]), s.stem.split("_")[1]].append(s)

    def files(ps):
        keys = {k for b, lg in ps for k in ((b, "battle"), (lg, "logic"))}
        return [s for s in scripts if s in {x for k in keys for x in by_id[k]}]

    covered = set().union(*runs)
    groups = [files(ps) for ps in runs] + [files({p}) for p in sorted(pairs - covered)]
    out = []
    for g in sorted((g for g in groups if g), key=len, reverse=True):
        if not any(set(g) <= set(o) for o in out):
            out.append(g)
    return sorted(out, key=lambda g: scripts.index(g[0]))


def fight_scripts(out, pairs):
    """Battle scripts that register acts, and the logic scripts think rows pair with them."""
    battles = [
        p for p in sorted(out.glob("*_battle.lua")) if "REGIST_FUNC" in p.read_text(encoding="utf-8", errors="replace")
    ]
    ids = {int(p.stem.split("_")[0]) for p in battles}
    logics = sorted({out / f"{lg:06d}_logic.lua" for b, lg in pairs if b in ids} & set(out.glob("*_logic.lua")))
    return battles + logics


def write(out, pairs, anims, title, constants, runs, radii=None):
    """Write or refresh the generated part of out/README.md, keeping the hand-written text around it. constants
    are the shared ai_define.lua ones, {name: number}; runs, per placed enemy, the (battle, logic) pairs it runs;
    radii, {battle script id: {his collision radius}}, with the key None for scripts no placed enemy runs."""
    radii = radii or {}

    def radius(s):
        found = radii.get(int(s.stem.split("_")[0])) or radii.get(None) or set()
        return next(iter(found)) if len(found) == 1 else None

    glossary = load_glossary()
    en, jp = names("SpEffectParam"), names("SpEffectParam", "Japanese")
    sp_names = {}
    for i in set(en) | set(jp):
        e, j = en.get(i, "").split(" -- ")[0].strip(), jp.get(i, "").split(" -- ")[-1].strip()
        sp_names[i] = html.unescape(e if e and e != j else j)
    body = [
        START,
        "",
        "## 🧾 Reference",
        "",
        "Generated by `python -m bossai` from the scripts and animations; it is rewritten on every run. "
        "Line numbers are the scripts' in this folder. The Meaning column comes from `bossai/glossary.csv`: "
        "add a line there to explain a SpEffect or slot for every boss. **Bold** marks something that can't "
        "work as written.",
        "",
        "An animation marked like `a3001 (≤3.3 m, in front)` is an attack with more to come after it: it only "
        "goes on if it hit you or, as it ends, you are within that distance and in front of him. Otherwise the act "
        "ends there and he picks again. The distance is what the script writes with his collision radius "
        "(NpcParam `hitRadius`) already subtracted, the way it does (`3.8 - ai:GetMapHitRadius(TARGET_SELF)`); "
        "`r` stays where his rows disagree on it. "
        'See "Combos that stop early" in `bossai/README.md`.',
        "",
    ]
    scripts = [Script(p) for p in fight_scripts(out, pairs)]
    combos = {}
    for s in scripts:
        ref = Reference(s, anims, glossary, sp_names, radius(s))
        body += ref.render()
        if ref.acts:
            combos[s.stem.split("_")[0]] = ref.combos()
    common = out.parent / "common"
    shared = [Script(p) for p in sorted(common.glob("*.lua"))] if common != out else []
    for group in slot_groups(scripts, pairs, runs):
        body += Slots(group, glossary, constants, shared).render()
    body += [END]
    readme = out / "README.md"
    text = (
        readme.read_text(encoding="utf-8")
        if readme.exists()
        else f"# 🧠 {out.name}: {title}\n\nWhat his AI does and its quirks, written by hand.\n"
    )
    if START in text:
        head, _, rest = text.partition(START)
        tail = rest.partition(END)[2]
        text = head.rstrip("\n") + "\n\n" + "\n".join(body) + tail
    else:
        text = text.rstrip("\n") + "\n\n" + "\n".join(body) + "\n"
    readme.write_bytes(text.encode("utf-8"))
    return combos
