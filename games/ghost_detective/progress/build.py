"""Builds index.html (the progress page) from progress.json. Run: python build.py"""
import json, html, pathlib
here = pathlib.Path(__file__).parent
d = json.loads((here / "progress.json").read_text(encoding="utf-8"))
e = html.escape
LABEL = {"done": "Done", "doing": "In progress", "todo": "Not started", "blocked": "Blocked", "review": "In review"}

phases = d["phases"]
all_tasks = [t for p in phases for t in p["tasks"]]
done = sum(t["state"] == "done" for t in all_tasks)
doing = sum(t["state"] in ("doing", "review") for t in all_tasks)
blocked = sum(t["state"] == "blocked" for t in all_tasks)
phases_done = sum(p["state"] == "done" for p in phases)
current = next((p for p in phases if p["state"] == "doing" and any(t["state"] in ("doing", "review") for t in p["tasks"])), None) \
    or next((p for p in phases if p["state"] != "done"), phases[-1])
waiting = [q for q in d["inbox"] if not q["answer"]]
answered = [q for q in d["inbox"] if q["answer"]]

def pill(state):
    return f'<span class="pill s-{state}">{LABEL[state]}</span>'

steps = "".join(
    f'<li class="step s-{p["state"]}{" cur" if p is current else ""}"><a href="#phase-{p["n"]}"><span class="num">{p["n"]}</span><span class="nm">{e(p["name"])}</span></a></li>'
    for p in phases)

def phase_html(p):
    ts = p["tasks"]
    n_done = sum(t["state"] == "done" for t in ts)
    if ts:
        pct = round(100 * n_done / len(ts))
        meter = f'<div class="meter" role="img" aria-label="{n_done} of {len(ts)} tasks done"><i style="width:{pct}%"></i></div><span class="count">{n_done} of {len(ts)} done</span>'
        rows = "".join(
            f'<li class="task s-{t["state"]}"><span class="tid">{e(t["id"])}</span><div class="tmain"><p class="tt">{e(t["title"])}</p><p class="tn">{e(t["note"])}</p></div><span class="role">{e(t["role"])}</span>{pill(t["state"])}</li>'
            for t in ts)
        body = f'<ul class="tasks">{rows}</ul>'
    else:
        meter = '<span class="count">Tasks are listed when this phase starts</span>'
        body = ""
    gate = f'<p class="gate"><b>Stop for you.</b> {e(p["gate"])}</p>' if p["gate"] else ""
    return f'''<section class="phase s-{p["state"]}" id="phase-{p["n"]}">
<header><span class="num">{p["n"]}</span><div class="ph"><h3>{e(p["name"])}</h3><p>{e(p["goal"])}</p></div>{pill(p["state"])}</header>
<div class="prog">{meter}</div>{body}{gate}</section>'''

def inbox_html(q):
    adv = f'<p class="adv"><b>Advice:</b> {e(q["advice"])}</p>' if q["advice"] else ""
    when = f'<span class="when">{e(q["when"])}</span>' if q["when"] else ""
    ans = f'<p class="ans"><b>Your answer:</b> {e(q["answer"])}</p>' if q["answer"] else ""
    return f'<li><p class="q">{e(q["q"])}</p>{adv}{ans}{when}</li>'

page = f'''<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{e(d["title"])}</title>
<meta name="claude:search" content="Progress tracker for a mobile game project. It shows the eight development phases, the tasks in each phase with their state, the questions waiting for the owner, and a short log of recent work. A project status page or roadmap board.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Atkinson+Hyperlegible:wght@400;700&family=Bricolage+Grotesque:opsz,wght@12..96,600;12..96,800&display=swap" rel="stylesheet">
<style>
:root {{
  /* layout: one column, summary first, then a phase rail, then one card per phase */
  --bg: #EEF2F1; --surface: #FFFFFF; --ink: #2B2140; --muted: #645C78; --line: #D5DDDB;
  --accent: #17806F; --accent-soft: #D3F2E9;
  --done: #1F7A4D; --done-bg: #DDF3E6; --doing: #8A5A00; --doing-bg: #FBEBC4;
  --blocked: #A3322B; --blocked-bg: #F9DCD8; --todo: #645C78; --todo-bg: #E6E4EC;
  --wait: #6B3FB5; --wait-bg: #EADFFB;
  --display: "Bricolage Grotesque", "Segoe UI", system-ui, sans-serif;
  --body: "Atkinson Hyperlegible", "Segoe UI", system-ui, sans-serif;
}}
@media (prefers-color-scheme: dark) {{ :root:not([data-theme="light"]) {{
  color-scheme: dark;
  --bg: #17132A; --surface: #221D38; --ink: #EDEAF6; --muted: #A9A2C0; --line: #3A3355;
  --accent: #7FE6CC; --accent-soft: #1F3B40;
  --done: #7FDDA6; --done-bg: #1D3A2D; --doing: #F2C766; --doing-bg: #3F3214;
  --blocked: #F59A92; --blocked-bg: #45211F; --todo: #A9A2C0; --todo-bg: #2E2846;
  --wait: #C5A6FF; --wait-bg: #33275A;
}} }}
:root[data-theme="dark"] {{
  color-scheme: dark;
  --bg: #17132A; --surface: #221D38; --ink: #EDEAF6; --muted: #A9A2C0; --line: #3A3355;
  --accent: #7FE6CC; --accent-soft: #1F3B40;
  --done: #7FDDA6; --done-bg: #1D3A2D; --doing: #F2C766; --doing-bg: #3F3214;
  --blocked: #F59A92; --blocked-bg: #45211F; --todo: #A9A2C0; --todo-bg: #2E2846;
  --wait: #C5A6FF; --wait-bg: #33275A;
}}
* {{ box-sizing: border-box; }}
html {{ scroll-behavior: smooth; }}
@media (prefers-reduced-motion: reduce) {{ html {{ scroll-behavior: auto; }} }}
body {{ margin: 0; background: var(--bg); color: var(--ink); font: 400 16px/1.5 var(--body); }}
main {{ max-width: 920px; margin: 0 auto; padding: 28px 18px 56px; display: grid; gap: 22px; }}
h1, h2, h3 {{ font-family: var(--display); margin: 0; text-wrap: balance; line-height: 1.15; }}
h1 {{ font-size: 2rem; font-weight: 800; }}
h2 {{ font-size: 1.15rem; font-weight: 600; }}
h3 {{ font-size: 1.1rem; font-weight: 600; }}
p {{ margin: 0; }}
a {{ color: inherit; }}
a:focus-visible {{ outline: 3px solid var(--accent); outline-offset: 2px; border-radius: 6px; }}
.top {{ display: grid; gap: 6px; }}
.top .sub {{ color: var(--muted); }}
.top .upd {{ color: var(--muted); font-size: .875rem; font-variant-numeric: tabular-nums; }}
.now {{ background: var(--surface); border: 1px solid var(--line); border-left: 6px solid var(--accent); border-radius: 10px; padding: 16px 18px; display: grid; gap: 12px; }}
.now .lbl {{ font-size: .8rem; letter-spacing: .06em; text-transform: uppercase; color: var(--accent); font-weight: 700; }}
.now .big {{ font-family: var(--display); font-size: 1.35rem; font-weight: 600; }}
.stats {{ display: flex; flex-wrap: wrap; gap: 8px 22px; font-variant-numeric: tabular-nums; color: var(--muted); }}
.stats b {{ color: var(--ink); font-size: 1.1rem; }}
.rail {{ list-style: none; margin: 0; padding: 0; display: grid; grid-template-columns: repeat(8, minmax(0, 1fr)); gap: 6px; }}
.step a {{ display: grid; gap: 4px; padding: 10px 6px; text-decoration: none; text-align: center; border-radius: 8px; background: var(--todo-bg); color: var(--todo); border: 2px solid transparent; height: 100%; }}
.step .num {{ font-family: var(--display); font-weight: 800; font-size: 1.1rem; }}
.step .nm {{ font-size: .78rem; line-height: 1.2; overflow-wrap: anywhere; }}
.step.s-done a {{ background: var(--done-bg); color: var(--done); }}
.step.s-doing a {{ background: var(--doing-bg); color: var(--doing); }}
.step.cur a {{ border-color: currentColor; }}
@media (max-width: 620px) {{ .rail {{ grid-template-columns: repeat(4, minmax(0, 1fr)); }} h1 {{ font-size: 1.6rem; }} }}
.card {{ background: var(--surface); border: 1px solid var(--line); border-radius: 10px; padding: 16px 18px; display: grid; gap: 12px; }}
.wait {{ border-color: var(--wait); }}
.wait h2 {{ color: var(--wait); }}
.inbox {{ list-style: none; margin: 0; padding: 0; display: grid; gap: 12px; }}
.inbox li {{ display: grid; gap: 4px; padding-top: 12px; border-top: 1px solid var(--line); }}
.inbox li:first-child {{ border-top: 0; padding-top: 0; }}
.inbox .q {{ font-weight: 700; }}
.inbox .adv, .inbox .ans {{ color: var(--muted); }}
.inbox .when {{ justify-self: start; font-size: .8rem; background: var(--wait-bg); color: var(--wait); padding: 2px 10px; border-radius: 99px; font-weight: 700; }}
.phase {{ background: var(--surface); border: 1px solid var(--line); border-radius: 10px; padding: 16px 18px; display: grid; gap: 12px; scroll-margin-top: 12px; }}
.phase.s-todo {{ background: transparent; border-style: dashed; }}
.phase > header {{ display: flex; gap: 12px; align-items: flex-start; }}
.phase > header .num {{ flex: none; width: 36px; height: 36px; border-radius: 8px; display: grid; place-items: center; font-family: var(--display); font-weight: 800; background: var(--todo-bg); color: var(--todo); }}
.phase.s-done > header .num {{ background: var(--done-bg); color: var(--done); }}
.phase.s-doing > header .num {{ background: var(--doing-bg); color: var(--doing); }}
.phase .ph {{ flex: 1; min-width: 0; display: grid; gap: 2px; }}
.phase .ph p {{ color: var(--muted); }}
.prog {{ display: flex; align-items: center; gap: 12px; }}
.meter {{ flex: 1; height: 10px; background: var(--todo-bg); border-radius: 99px; overflow: hidden; }}
.meter i {{ display: block; height: 100%; background: var(--done); border-radius: 99px; }}
.count {{ font-size: .875rem; color: var(--muted); font-variant-numeric: tabular-nums; white-space: nowrap; }}
.tasks {{ list-style: none; margin: 0; padding: 0; display: grid; }}
.task {{ display: grid; grid-template-columns: 34px minmax(0, 1fr) auto auto; gap: 4px 12px; align-items: start; padding: 10px 0; border-top: 1px solid var(--line); }}
.tid {{ font-family: var(--display); font-weight: 600; color: var(--muted); font-variant-numeric: tabular-nums; }}
.tt {{ font-weight: 700; }}
.tn {{ color: var(--muted); font-size: .9rem; }}
.role {{ font-size: .8rem; color: var(--muted); padding-top: 3px; white-space: nowrap; }}
.pill {{ flex: none; font-size: .78rem; font-weight: 700; padding: 3px 10px; border-radius: 99px; white-space: nowrap; background: var(--todo-bg); color: var(--todo); }}
.pill.s-done {{ background: var(--done-bg); color: var(--done); }}
.pill.s-doing, .pill.s-review {{ background: var(--doing-bg); color: var(--doing); }}
.pill.s-blocked {{ background: var(--blocked-bg); color: var(--blocked); }}
@media (max-width: 620px) {{ .task {{ grid-template-columns: 34px minmax(0, 1fr) auto; }} .role {{ display: none; }} }}
.gate {{ background: var(--wait-bg); color: var(--ink); border-radius: 8px; padding: 10px 12px; }}
.gate b {{ color: var(--wait); }}
.two {{ display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 22px; }}
.plain {{ margin: 0; padding-left: 20px; display: grid; gap: 6px; color: var(--muted); }}
</style>
</head>
<body>
<main>
<div class="top">
<h1>{e(d["game"])}</h1>
<p class="sub">{e(d["tagline"])}</p>
<p class="upd">Last updated {e(d["updated"])}</p>
</div>

<section class="now">
<p class="lbl">Now: phase {current["n"]}</p>
<p class="big">{e(current["name"])}</p>
<p>{e(d["now"])}</p>
<p class="stats"><span><b>{phases_done}</b> of {len(phases)} phases finished</span><span><b>{done}</b> tasks done</span><span><b>{doing}</b> in progress</span><span><b>{blocked}</b> blocked</span><span><b>{len(waiting)}</b> questions for you</span></p>
</section>

<ol class="rail" aria-label="Phases">{steps}</ol>

<section class="card wait">
<h2>Waiting for your answer ({len(waiting)})</h2>
<ul class="inbox">{"".join(inbox_html(q) for q in waiting) or "<li><p>Nothing is waiting for you.</p></li>"}</ul>
</section>

{"".join(phase_html(p) for p in phases)}

<div class="two">
<section class="card"><h2>Recent work</h2><ul class="plain">{"".join(f"<li>{e(x)}</li>" for x in d["log"][:8])}</ul></section>
<section class="card"><h2>Fixed rules</h2><ul class="plain">{"".join(f"<li>{e(x)}</li>" for x in d["rules"])}</ul></section>
</div>

{f'<section class="card"><h2>Your decisions so far</h2><ul class="inbox">{"".join(inbox_html(q) for q in answered)}</ul></section>' if answered else ""}
</main>
</body>
</html>
'''
(here / "index.html").write_text(page, encoding="utf-8")
print("built", len(page), "chars;", done, "done,", doing, "doing,", blocked, "blocked")
