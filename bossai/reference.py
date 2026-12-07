"""Write the generated reference part of an out/cXXXX/README.md: per fight script, its landmarks, acts, signals,
number and timer slots and SpEffect checks, with line numbers. Plain meanings come from glossary.csv."""

import csv
import html
import re
from collections import defaultdict
from pathlib import Path

from gamedata.params import names

GLOSSARY = Path(__file__).parent / "glossary.csv"
START, END = "<!-- bossai:generated -->", "<!-- /bossai:generated -->"
# Show at most this many items in one table cell; the rest become "+N more".
CAP = 8

FUNC = re.compile(r"^(?:Goal|Logic)\.(\w+) = function|^function (\w+)|^(\w+) = function")
REGIST = re.compile(r"acts\[(\d+)\] = REGIST_FUNC\(ai, goal, self\.(\w+)\)")
COOL = re.compile(r"probabilities\[(\d+)\] = SetCoolTime\(ai, goal, (\w+), ([^,]+), probabilities\[(\d+)\]")
WEIGHT = re.compile(r"probabilities\[(\d+)\] = (?!SetCoolTime)(.+?)\s*$")
SUBGOAL = re.compile(r"AddSubGoal\((\w+), [^,]+, (\w+)")
CALL = re.compile(r"self\.(\w+)\(")
NUM_SET = re.compile(r"(?:ai:SetNumber|:TimingSetNumber)\((\d+), ")
NUM_GET = re.compile(r"ai:GetNumber\((\d+)\)")
TIM_SET = re.compile(r"(?:ai:SetTimer|:TimingSetTimer)\((\d+), ")
TIM_GET = re.compile(r"ai:(?:IsFinishTimer|GetTimer)\((\d+)\)")
HAS = re.compile(r"ai:HasSpecialEffectId\((TARGET_\w+), (\d+)\)")
OBSERVE = re.compile(r"ai:AddObserveSpecialEffectAttribute\((TARGET_\w+), (\d+)\)")
WHO = {"TARGET_SELF": "him", "TARGET_ENE_0": "you"}
# AI state SpEffects (in combat, alerted) the game adds on its own; they aren't signals from animations.
STATE = {200002, 200004}


def load_glossary():
    """Return {key: meaning} from glossary.csv: speffect:110450 for every script, speffect:540000_battle:5025
    for one script, number:508000_battle:5 and timer:508000_battle:3 for a script's slots."""
    if not GLOSSARY.exists():
        return {}
    with open(GLOSSARY, newline="", encoding="utf-8") as f:
        return {r["key"]: r["meaning"] for r in csv.DictReader(f) if r["key"] and not r["key"].startswith("#")}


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

    def __init__(self, script, anims, glossary, sp_names):
        self.s, self.anims, self.g, self.sp_names = script, anims, glossary, sp_names
        self.acts = {}  # registering function -> {index: act function}
        for n, m in script.find(REGIST):
            self.acts.setdefault(script.owner(n), {})[int(m[1])] = m[2]
        self.group = self.pick_group()

    # Animations ---------------------------------------------------------------------------------------------

    def resolve(self, name, token, n):
        """An animation argument is a number or a local set to one earlier in the function."""
        if token.isdigit():
            return int(token)
        for i, line in reversed(self.s.body(name)):
            if i < n:
                m = re.match(rf"\s*(?:local )?{re.escape(token)} = (\d+)\s*$", line)
                if m:
                    return int(m[1])
        return None

    def expr(self, name, token, n):
        """A local's value as written where it was set, for a cell (a random cooldown, say)."""
        if not re.fullmatch(r"[A-Za-z_]\w*", token):
            return token
        for i, line in reversed(self.s.body(name)):
            m = re.match(rf"\s*(?:local )?{re.escape(token)} = (.+?)\s*$", line)
            if i < n and m:
                return f"`{m[1]}`"
        return token

    def own_anims(self, name):
        out = []
        for n, m in self.s.find(SUBGOAL, name):
            aid = self.resolve(name, m[2], n)
            if aid is not None and aid >= 3000:
                out.append(aid)
        return out

    def anims_of(self, name, seen=None):
        """Animations a function plays, following calls to other functions of the script."""
        seen = seen or set()
        if name in seen:
            return []
        seen.add(name)
        out = self.own_anims(name)
        for _, m in self.s.find(CALL, name):
            if m[1] in self.s.span and m[1] != name:
                out += self.anims_of(m[1], seen)
        return out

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
        weights, zeroed, cool = defaultdict(list), defaultdict(list), {}
        for n, m in s.find(WEIGHT, reg):
            i, v = int(m[1]), m[2]
            (zeroed if v == "0" else weights)[i].append(f"{v} (L{n})")
        for n, m in s.find(COOL, reg):
            cool[int(m[1])] = (n, m)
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
            anims = self.anims_of(fn) if span else []
            by = [c for c in calls[fn] if not c.startswith(reg)]
            if not span:
                notes.append(f"**`{fn}` is not defined**" if weights[i] else f"`{fn}` is not defined, never weighted")
            elif not weights[i]:
                notes.append(f"never weighted; called from {cell(by)}" if by else "never weighted, never called")
            cd = ""
            if i in cool:
                n, m = cool[i]
                aid = self.resolve(reg, m[2], n)
                cd = f"{self.label(aid) if aid else m[2]}, {self.expr(reg, m[3].strip(), n)} s (L{n})"
                if aid and anims and aid not in anims:
                    notes.append(f"cooldown is on {self.label(aid)}, which it doesn't play")
                if int(m[4]) != i:
                    slip = f"cooldown reads probabilities[{m[4]}]"
                    notes.append(f"**{slip}, so its weight is replaced**" if weights[i] else slip)
            if zeroed[i]:
                notes.append("set to 0 at " + cell(z.split("(")[1].rstrip(")") for z in zeroed[i]))
            lines = f"{span[0]}–{span[1]}" if span else ""
            rows.append(
                f"| {i} | `{fn}` | {lines} | {cell(map(self.label, anims))} | {cell(weights[i])} | {cd} | "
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
            ("interrupt", r"ai:GetSpecialEffectActivateInterruptType\(\d\)"),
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

    def senders(self, sid):
        """[(animation id, start)] of animations in the script's group that add the SpEffect."""
        out = []
        for aid, anim in self.anims.items():
            if aid // 1000000 != self.group:
                continue
            for e in anim.events:
                if e.type in (66, 67) and e.args.get("SpEffectID") == sid:
                    out.append((aid % 1000000, e.start))
                    break
        return sorted(out)

    def signals(self, uses, observed):
        sent_anywhere = {e.args.get("SpEffectID") for a in self.anims.values() for e in a.events if e.type in (66, 67)}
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
            snd = self.senders(sid)
            who = (
                cell(f"{self.label(a)}{'†' if unplayed(a) else ''} @{t:.2f}" for a, t in snd)
                or f"no {self.group_name()} animation"
            )
            if uses[sid] and all(unplayed(a) for a, _ in snd):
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

    def slot_table(self, kind, set_re, get_re):
        s = self.s
        sets, gets = defaultdict(list), defaultdict(list)
        for n, m in s.find(set_re):
            sets[int(m[1])].append(f"{arg_at(s.lines[n - 1], m.end())} in {s.where(n)}")
        for n, m in s.find(get_re):
            gets[int(m[1])].append(s.where(n))
        if not sets and not gets:
            return []
        unit = " s" if kind == "timer" else ""
        rows = ["| Slot | Set to | Read in | Meaning |", "|---|---|---|---|"]
        for i in sorted(set(sets) | set(gets)):
            st = cell(x.replace(" in ", f"{unit} in ", 1) for x in sets[i]) or "**never set**"
            rd = cell(gets[i]) or "never read"
            rows.append(f"| {i} | {esc(st)} | {rd} | {esc(self.g.get(f'{kind}:{s.stem}:{i}', ''))} |")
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
        for title, kind, a, b in (
            ("🔢 Number slots", "number", NUM_SET, NUM_GET),
            ("⏱️ Timers", "timer", TIM_SET, TIM_GET),
        ):
            t = self.slot_table(kind, a, b)
            if t:
                out += [f"#### {title}", "", *t, ""]
        if uses:
            out += ["#### ✨ SpEffect checks", "", *self.speffect_table(uses), ""]
        return out


def fight_scripts(out, pairs):
    """Battle scripts that register acts, and the logic scripts think rows pair with them."""
    battles = [
        p for p in sorted(out.glob("*_battle.lua")) if "REGIST_FUNC" in p.read_text(encoding="utf-8", errors="replace")
    ]
    ids = {int(p.stem.split("_")[0]) for p in battles}
    logics = sorted({out / f"{lg:06d}_logic.lua" for b, lg in pairs if b in ids} & set(out.glob("*_logic.lua")))
    return battles + logics


def write(out, pairs, anims, title):
    """Write or refresh the generated part of out/README.md, keeping the hand-written text around it."""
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
    ]
    for p in fight_scripts(out, pairs):
        body += Reference(Script(p), anims, glossary, sp_names).render()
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
