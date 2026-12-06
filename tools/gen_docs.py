#!/usr/bin/env python3
"""Generate markdown reference docs for forms, methods and classes.

Reads Project/Sources/** and writes docs/{forms,methods,classes}/.
Run from the repository root: python3 tools/gen_docs.py
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "Project" / "Sources"
DOCS = ROOT / "docs"


def read(p: Path) -> str:
    return p.read_text(encoding="utf-8")


def head_comment(text: str, max_lines: int = 6) -> str:
    """Return leading // comment lines as a paragraph."""
    out = []
    for line in text.splitlines():
        s = line.strip()
        if s.startswith("//"):
            out.append(s.lstrip("/").strip())
        elif s == "" or s.startswith("//%"):
            continue
        else:
            break
    # drop attribute markers and blanks
    out = [l for l in out if l and not l.startswith("attributes") and not l.startswith("%")]
    return " ".join(out)[:600] or "_(no description)_"


def declare(text: str) -> str:
    m = re.search(r"#DECLARE\((.*?)\)", text, re.S)
    return m.group(1).replace("\n", " ").strip() if m else ""


def esc(s) -> str:
    return str(s).replace("|", "\\|")


def method_calls(text: str) -> list:
    """Project method names invoked in a method body."""
    names = set()
    for m in re.finditer(r"\b([A-Z][A-Za-z0-9_]+)\s*\(", text):
        names.add(m.group(1))
    return sorted(names)


# ---------------------------------------------------------------- classes
def gen_classes():
    catalog = read(SRC / "catalog.4DCatalog")
    # map table name -> fields
    tables = {}
    cur = None
    for line in catalog.splitlines():
        m = re.search(r'<table name="([^"]+)"', line)
        if m:
            cur = m.group(1)
            tables[cur] = []
            continue
        m = re.search(r'<field name="([^"]+)"[^>]*type="(\d+)"', line)
        if m and cur:
            tables[cur].append((m.group(1), m.group(2)))
        if "</table>" in line:
            cur = None

    for f in sorted((SRC / "Classes").glob("*.4dm")):
        cls = f.stem
        text = read(f)
        table = cls[:-6] if cls.endswith("Entity") else cls
        fields = tables.get(table, [])
        # computed members: `Function [get] name(...)` with preceding // comment
        members = []  # (kind, name, comment)
        pending = ""
        for line in text.splitlines():
            s = line.strip()
            if s.startswith("//"):
                pending = (pending + " " + s.lstrip("/").strip()).strip()
                continue
            m = re.match(r"Function\s+(get\s+)?(\w+)\s*\(", s)
            if m:
                kind = "getter" if m.group(1) else "method"
                members.append((kind, m.group(2), pending))
            if s and not s.startswith("#"):
                pending = ""
        custom = members

        out = [f"# `{cls}`", "", "| | |", "|---|---|"]
        out.append(f"| Class | `cs.{cls}` |")
        out.append(f"| Table | `{table}` |")
        out.append(f"| File | `Project/Sources/Classes/{f.name}` |")
        out.append("")
        out.append("## Description")
        out.append("")
        out.append(head_comment(text))
        out.append("")
        out.append("## Fields")
        out.append("")
        out.append("| Field | Type code |")
        out.append("|---|---|")
        tname = {"1": "Boolean", "3": "Text?", "4": "Integer", "8": "Date",
                 "10": "Text (UUID)", "12": "Blob?", "14": "Text", "13": "Time",
                 "16": "Object?"}
        for name, t in fields:
            out.append(f"| `{name}` | {tname.get(t, t)} ({t}) |")
        out.append("")
        if custom:
            out.append("## Computed members")
            out.append("")
            out.append("| Member | Kind | Description |")
            out.append("|---|---|---|")
            for kind, name, cmt in custom:
                out.append(f"| `{name}` | {kind} | {cmt or '—'} |")
            out.append("")
        (DOCS / "classes" / f"{cls}.md").write_text("\n".join(out), encoding="utf-8")


# ------------------------------------------------------------------ forms
def gen_forms():
    for form_dir in sorted((SRC / "Forms").iterdir()):
        if not form_dir.is_dir():
            continue
        name = form_dir.name
        fjson = form_dir / "form.4DForm"
        if not fjson.exists():
            continue
        d = json.loads(read(fjson))
        objs = {}
        for p in d.get("pages", []):
            for n, o in p.get("objects", {}).items():
                objs[n] = o

        method_file = form_dir / "method.4dm"
        mtext = read(method_file) if method_file.exists() else ""
        desc = head_comment(mtext)

        out = [f"# Form: {name}", ""]
        shot = DOCS.parent / "docs" / "screenshots" / f"{name.lower()}.png"
        if shot.exists():
            out += [f"![{name}](../screenshots/{name.lower()}.png)", ""]
        maxr = max((o.get('left',0)+o.get('width',0)) for o in objs.values())
        maxb = max((o.get('top',0)+o.get('height',0)) for o in objs.values())
        cw = maxr + d.get('rightMargin', 0)
        ch = maxb + d.get('bottomMargin', 0)
        out += [
            "| | |", "|---|---|",
            f"| Title | `{d.get('windowTitle', name)}` |",
            f"| Destination | `{d.get('destination', '')}` |",
            f"| Color scheme | `{d.get('colorScheme', 'system')}` |",
            f"| Canvas | {cw} x {ch} |",
            "",
            "## Description",
            "",
            desc,
            "",
            "## Objects",
            "",
            "| Object | Type | Position | Data source | Events |",
            "|---|---|---|---|---|",
        ]
        for n, o in sorted(objs.items(), key=lambda kv: (kv[1].get('top', 0), kv[1].get('left', 0))):
            t = o.get("type", "?")
            pos = f"{o.get('left')},{o.get('top')} {o.get('width')}x{o.get('height')}"
            ds = o.get("dataSource") or (o.get("text") or "")[:40] or ""
            if o.get("type") == "text":
                ds = f"text: {(o.get('text') or '')[:40]}"
            ev = ", ".join(o.get("events", []))
            meth = o.get("method", "")
            if meth:
                ev += f" → `{meth}`"
            out.append(f"| `{n}` | {t} | {pos} | {esc(ds)} | {esc(ev)} |")
        out.append("")

        # listbox columns detail
        for n, o in objs.items():
            if o.get("type") == "listbox" and o.get("columns"):
                out += [f"### `{n}` columns", "", "| Column | Source | Header | Enterable |",
                        "|---|---|---|---|"]
                for c in o["columns"]:
                    hdr = (c.get("header") or {}).get("text", "")
                    out.append(f"| `{c.get('name')}` | `{c.get('dataSource')}` | {hdr} | "
                               f"{c.get('enterable', True)} |")
                out.append("")

        # Form variables used
        formvars = sorted(set(re.findall(r"Form\.(\w+)", json.dumps(d))))
        if formvars:
            out += ["## Form variables", ""]
            for v in formvars:
                out.append(f"- `Form.{v}`")
            out.append("")

        # object methods listing
        om = form_dir / "ObjectMethods"
        if om.is_dir():
            out += ["## Object methods", ""]
            for f in sorted(om.glob("*.4dm")):
                t = read(f)
                sig = declare(t)
                out.append(f"### `{f.stem}`")
                out.append("")
                c = head_comment(t)
                if c != "_(no description)_":
                    out.append(c)
                    out.append("")
                if sig:
                    out.append(f"Signature: `{sig}`")
                    out.append("")
                src = "\n".join(l for l in t.splitlines()
                                if not l.strip().startswith("//") and not l.strip().startswith("#DECLARE")).strip()
                out += ["```4d", src[:4000], "```", ""]

        (DOCS / "forms" / f"{name}.md").write_text("\n".join(out), encoding="utf-8")


# ---------------------------------------------------------------- methods
def gen_methods():
    # project methods
    for f in sorted((SRC / "Methods").glob("*.4dm")):
        text = read(f)
        sig = declare(text)
        calls = method_calls(text)
        out = [f"# Method: `{f.stem}`", "", "| | |", "|---|---|",
               f"| File | `Project/Sources/Methods/{f.name}` |",
               f"| Signature | `{sig}` |" if sig else "| Signature | _(none)_ |",
               "", "## Description", "", head_comment(text), ""]
        body = "\n".join(l for l in text.splitlines()
                         if not l.strip().startswith("//") and not l.strip().startswith("#DECLARE"))
        out += ["## Source", "", "```4d", body.strip()[:8000], "```", ""]
        if calls:
            out += ["## Calls", ""]
            for c in calls:
                if (SRC / "Methods" / f"{c}.4dm").exists() or any(
                        (SRC / "Forms").glob(f"*/ObjectMethods/{c}.4dm")):
                    out.append(f"- `{c}()`")
            out.append("")
        (DOCS / "methods" / "project" / f"{f.stem}.md").write_text("\n".join(out), encoding="utf-8")

    # form methods + object methods
    for form_dir in sorted((SRC / "Forms").iterdir()):
        if not form_dir.is_dir():
            continue
        fname = form_dir.name
        fdir = DOCS / "methods" / "forms" / fname
        fdir.mkdir(parents=True, exist_ok=True)
        mf = form_dir / "method.4dm"
        if mf.exists():
            text = read(mf)
            out = [f"# Form method: `{fname}`", "", head_comment(text), "",
                   "## Source", "", "```4d",
                   "\n".join(l for l in text.splitlines() if not l.strip().startswith("//")).strip()[:8000],
                   "```", ""]
            (fdir / "method.md").write_text("\n".join(out), encoding="utf-8")
        om = form_dir / "ObjectMethods"
        if om.is_dir():
            for f in sorted(om.glob("*.4dm")):
                text = read(f)
                sig = declare(text)
                out = [f"# Object method: `{fname}.{f.stem}`", "", head_comment(text), ""]
                if sig:
                    out += [f"Signature: `{sig}`", ""]
                out += ["## Source", "", "```4d",
                        "\n".join(l for l in text.splitlines()
                                  if not l.strip().startswith("//") and not l.strip().startswith("#DECLARE")).strip()[:8000],
                        "```", ""]
                (fdir / f"{f.stem}.md").write_text("\n".join(out), encoding="utf-8")


def main():
    gen_classes()
    gen_forms()
    gen_methods()
    print("docs generated")


if __name__ == "__main__":
    sys.exit(main())
