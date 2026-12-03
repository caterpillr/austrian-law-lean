#!/usr/bin/env python3
"""Baut die Webseite des Projekts.

Seiten: `site/start.md` (Startseite), `site/fragen.md` (Fragen an das Gesetz), `site/faelle.md` (Fälle)
und `PLAN.md`. Platzhalter
in den Quellen werden beim Bauen gefüllt, damit nichts doppelt gepflegt wird:

* `<!-- EINSTIEG -->`: Karten zur API-Dokumentation, zur Deklarationskarte und zu den Fragen,
* `<!-- INHALT -->`: der Abschnitt „Inhalt“ der README (Tabelle der Module),
* `<!-- FRAGEN -->`: die Fragen aus `AustrianLawLean/Fragen.lean`, mit Lean-Code,
* `<!-- FAELLE -->`: jeder Fall aus `AustrianLawLean/Faelle/`: der Dateikopf als Text, nach dem
  Sachverhalt die Fragen mit Antwort und Lean-Code,
* `<!-- STAND -->`: der Rechtsstand aus `stand.json`.

Links auf Lean-Dateien werden zu Links in die API-Dokumentation, Links zwischen den Seiten bleiben auf
der Seite, andere relative Links zeigen auf das Repository auf GitHub.

Aufruf: python3 site/build.py AUSGABE [--api-docs DOC_DIR] [--leanviz DIR]

`DOC_DIR` ist die Ausgabe von doc-gen4 (`docbuild/.lake/build/doc`), sie landet unter `AUSGABE/docs`.
`DIR` ist eine LeanViz-Seite (https://github.com/keithadler/leanviz, deren `site/` mit dem Bündel in
`data/`), sie landet unter `AUSGABE/leanviz`. Braucht das Paket `markdown` (`pip install markdown`).
Übernommen und angepasst aus math-convex-analysis.
"""

import argparse
import datetime
import html
import json
import re
import shutil
from pathlib import Path

import markdown

ROOT = Path(__file__).resolve().parent.parent
REPO = "https://github.com/haraldschilly/austrian-law-lean"
TITEL = "Österreichisches Recht in Lean 4"

SEITEN = [
    # (Quelle, Ausgabe, Navigation)
    ("site/start.md", "index.html", "Start"),
    ("site/fragen.md", "fragen.html", "Fragen an das Gesetz"),
    ("site/faelle.md", "faelle.html", "Fälle"),
    ("site/pruefungen.md", "pruefungen.html", "Prüfungen"),
    ("PLAN.md", "plan.html", "Plan"),
]
MIT_INHALTSVERZEICHNIS = ("fragen.html", "faelle.html", "pruefungen.html", "plan.html")


def link(href: str) -> str:
    """Bildet einen Link der Markdown-Quellen auf einen Link der Webseite ab."""
    if re.match(r"^[a-z]+:", href) or href.startswith("#"):
        return href
    pfad, _, anker = href.partition("#")
    anker = f"#{anker}" if anker else ""
    if pfad.endswith(".html"):  # schon eine Seite der Webseite (oder docs/, leanviz/)
        return href
    for quelle, ausgabe, _ in SEITEN:
        if pfad in (quelle, Path(quelle).name):
            return ausgabe + anker
    m = re.fullmatch(r"(AustrianLawLean(?:/[A-Za-z0-9_]+)*)\.lean", pfad)
    if m:
        return f"docs/{m.group(1)}.html{anker}"
    return f"{REPO}/blob/main/{pfad}{anker}"


LISTENPUNKT = re.compile(r"^ {0,3}(?:[-*+]|\d+\.) ")


def listen_trennen(text: str) -> str:
    """Leerzeile vor einer Liste, die direkt auf eine Absatzzeile folgt (wie GitHub es darstellt)."""
    aus: list[str] = []
    im_code = False
    for zeile in text.splitlines():
        if zeile.lstrip().startswith("```"):
            im_code = not im_code
        vorher = aus[-1] if aus else ""
        if (not im_code and LISTENPUNKT.match(zeile) and vorher.strip()
                and not LISTENPUNKT.match(vorher) and not vorher.startswith(" ")):
            aus.append("")
        aus.append(zeile)
    return "\n".join(aus) + "\n"


def readme_abschnitt(titel: str) -> str:
    """Ein Abschnitt (## titel) der README als Markdown, ohne Überschrift."""
    text = (ROOT / "README.md").read_text(encoding="utf-8")
    m = re.search(rf"^## {re.escape(titel)}\n(.*?)(?=^## |\Z)", text, re.S | re.M)
    return m.group(1).strip() if m else ""


def md_zu_html(text: str, toc: bool = False) -> tuple[str, str]:
    md = markdown.Markdown(extensions=["tables", "fenced_code", "toc", "sane_lists", "md_in_html"],
                           extension_configs={"toc": {"toc_depth": "2-2"}})
    body = md.convert(listen_trennen(text))
    if toc and md.toc_tokens:
        body = re.sub(r"(</h1>)", r'\1<nav class="toc"><p>Auf dieser Seite</p>' + md.toc + "</nav>",
                      body, count=1)
    body = re.sub(r'href="([^"]*)"', lambda m: f'href="{html.escape(link(html.unescape(m.group(1))))}"', body)
    body = body.replace("<table>", '<div class="table-wrap"><table>').replace("</table>", "</table></div>")
    m = re.search(r"<h1[^>]*>(.*?)</h1>", body, re.S)
    titel = html.unescape(re.sub(r"<[^>]+>", "", m.group(1))) if m else TITEL
    return titel, body


# --- Fragen aus Fragen.lean ------------------------------------------------------------------------

DOC = re.compile(r"/--(.*?)-/", re.S)


def fragen_html(hat_docs: bool, datei: Path | None = None) -> str:
    """Zerlegt eine Lean-Datei (Standard: Fragen.lean) in Abschnitte, Fragen und Hilfsdefinitionen und
    setzt sie als HTML. Eine Frage ist eine Deklaration mit „**Frage:**“ und „**Antwort:**“ im Docstring."""
    datei = datei or ROOT / "AustrianLawLean" / "Fragen.lean"
    quelle = datei.read_text(encoding="utf-8")
    ns = re.search(r"^namespace (\S+)", quelle, re.M).group(1)
    quelle = quelle.split(f"namespace {ns}", 1)[1].rsplit(f"end {ns}", 1)[0]
    modul = datei.relative_to(ROOT).with_suffix("").as_posix()
    teile = [t.strip() for t in re.split(r"\n\s*\n", quelle) if t.strip()]
    aus: list[str] = []
    hilfen: list[str] = []

    def hilfen_ausgeben() -> None:
        if hilfen:
            aus.append('<details class="hilfen"><summary>Dazu im Modell definiert</summary><pre><code>'
                       + html.escape("\n\n".join(hilfen)) + "</code></pre></details>")
            hilfen.clear()

    for t in teile:
        m = re.match(r"/-!\s*##\s*(.*?)\s*-/", t, re.S)
        if m:
            hilfen_ausgeben()
            aus.append(f"<h3>{html.escape(m.group(1))}</h3>")
            continue
        doc = DOC.search(t)
        name = re.search(r"\b(?:theorem|def|inductive|example)\s+([^\s:({]+)", t)
        if doc and "**Frage:**" in doc.group(1):
            text = " ".join(doc.group(1).split())
            frage, _, antwort = text.partition("**Antwort:**")
            frage = frage.replace("**Frage:**", "").strip()
            antwort = antwort.strip()
            art = "ja" if antwort.startswith("Ja") else "nein" if antwort.startswith("Nein") else "offen"
            code = DOC.sub("", t).replace("\n\n", "\n").strip()
            code = re.sub(r"\n\s*\n", "\n", code)
            api = ""
            if hat_docs and name:
                api = (f' <a class="api" href="docs/{modul}.html#{ns}.'
                       f'{html.escape(name.group(1))}">API</a>')
            hilfen_ausgeben()
            aus.append(
                f'<div class="frage {art}"><p class="f"><b>Frage.</b> {kursiv(frage)}</p>'
                f'<p class="a"><b>Antwort.</b> {kursiv(antwort)}</p>'
                f'<details><summary>Als Lean-Satz{api}</summary><pre><code>{html.escape(code)}</code></pre>'
                f"</details></div>")
        else:
            hilfen.append(t)
    hilfen_ausgeben()
    return "\n".join(aus)


def sammlung_md(hat_docs: bool, ordner: str, nach_abschnitt: str) -> str:
    """Alle Dateien in `AustrianLawLean/<ordner>/` als Markdown: Dateikopf (Überschriften eine Ebene
    tiefer), nach dem Abschnitt `nach_abschnitt` die Fragen/Prüfungen als HTML-Block."""
    teile = []
    for datei in sorted((ROOT / "AustrianLawLean" / ordner).glob("*.lean")):
        quelle = datei.read_text(encoding="utf-8")
        kopf = re.search(r"/-!(.*?)-/", quelle, re.S).group(1).strip()
        sort_key = kopf.splitlines()[0] if kopf else datei.name
        kopf = re.sub(r"^(#+) ", r"#\1 ", kopf, flags=re.M)
        kopf = re.sub(r"^Keine Rechtsauskunft\. Siehe README\.$", "", kopf, flags=re.M).strip()
        quelltext = f"{REPO}/blob/main/{datei.relative_to(ROOT).as_posix()}"
        fragen = (f"### Fragen und Antworten\n\n<div class=\"fall-fragen\">\n{fragen_html(hat_docs, datei)}\n"
                  f'<p class="quelle">Ganze Datei: <a href="{quelltext}">{datei.relative_to(ROOT).as_posix()}</a>'
                  "</p>\n</div>\n\n")
        m = re.search(rf"^### {re.escape(nach_abschnitt)}[^\n]*\n.*?(?=^### )", kopf, re.S | re.M)
        kopf = kopf[:m.end()] + fragen + kopf[m.end():] if m else kopf + "\n\n" + fragen
        teile.append((sort_key, kopf))
    return "\n\n".join(kopf for _, kopf in sorted(teile, key=lambda x: x[0]))


def faelle_md(hat_docs: bool) -> str:
    return sammlung_md(hat_docs, "Faelle", "Sachverhalt")


def pruefungen_md(hat_docs: bool) -> str:
    return sammlung_md(hat_docs, "Pruefungen", "Dokument")


def kursiv(text: str) -> str:
    """Text einer Frage oder Antwort als HTML; `*Wort*` wird kursiv."""
    return re.sub(r"\*(\w[^*]*?)\*", r"<i>\1</i>", html.escape(text))


# --- Gerüst ----------------------------------------------------------------------------------------


def einstieg(hat_docs: bool, hat_leanviz: bool) -> str:
    karten = ['<a class="entry-card" href="fragen.html"><b>Fragen an das Gesetz</b>'
              '<span>eine Frage wird zur Aussage, die Antwort zum Beweis: wie das geht, mit Beispielen</span></a>',
              '<a class="entry-card" href="faelle.html"><b>Fälle</b>'
              '<span>ein Sachverhalt wie in einer Prüfung, gelöst über mehrere Gesetze und Urteile des OGH, '
              'jeder Schritt bewiesen</span></a>',
              '<a class="entry-card" href="pruefungen.html"><b>Prüfungen</b>'
              '<span>ein Dokument (etwa Vereinsstatuten) als Datenstruktur auf Vollständigkeit und '
              'Rechtskonformität geprüft</span></a>']
    if hat_docs:
        karten.append('<a class="entry-card" href="docs/AustrianLawLean.html"><b>API-Dokumentation</b>'
                      '<span>jede Datei, Definition und jeder Satz mit Aussage und Erläuterung, '
                      'erzeugt mit doc-gen4</span></a>')
    if hat_leanviz:
        karten.append('<a class="entry-card" href="leanviz/"><b>Deklarationskarte</b>'
                      '<span>alle Definitionen und Sätze als Karte: was jede verwendet und was sie verwendet, '
                      'erzeugt mit LeanViz</span></a>')
    return f'<div class="entry">{"".join(karten)}</div>'


def rechtsstand() -> str:
    stand = datetime.date.fromisoformat(json.loads((ROOT / "stand.json").read_text(encoding="utf-8"))["stand"])
    monate = ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September",
              "Oktober", "November", "Dezember"]
    return f"{stand.day}. {monate[stand.month - 1]} {stand.year}"


def seite(titel: str, body: str, aktuell: str, hat_docs: bool, hat_leanviz: bool) -> str:
    nav = [f'<a href="{a}"{" class=current" if a == aktuell else ""}>{n}</a>' for _, a, n in SEITEN]
    if hat_docs:
        nav.append('<a href="docs/index.html">API-Dokumentation</a>')
    if hat_leanviz:
        nav.append('<a href="leanviz/">Deklarationskarte</a>')
    nav.append(f'<a href="{REPO}">GitHub</a>')
    kopf = TITEL if titel == TITEL else f"{titel} · {TITEL}"
    return f"""<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(kopf)}</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<header>
  <a class="brand" href="index.html">{TITEL}</a>
  <nav>{' '.join(nav)}</nav>
</header>
<div class="hinweis">Inoffizielles Hobbyprojekt, keine Rechtsauskunft.
  <a href="index.html#haftungsausschluss">Haftungsausschluss</a></div>
<main>
{body}
</main>
<footer>
  Inoffiziell, keine Rechtsauskunft. Rechtsstand {rechtsstand()}. Erzeugt aus dem Repository
  <a href="{REPO}">haraldschilly/austrian-law-lean</a>, Apache-2.0.
  Gesetzestexte: RIS, CC BY 4.0.
</footer>
</body>
</html>
"""


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("ausgabe", type=Path)
    p.add_argument("--api-docs", type=Path, default=None)
    p.add_argument("--leanviz", type=Path, default=None)
    a = p.parse_args()
    aus: Path = a.ausgabe
    aus.mkdir(parents=True, exist_ok=True)
    hat_docs = a.api_docs is not None
    if hat_docs:
        shutil.copytree(a.api_docs, aus / "docs", dirs_exist_ok=True)
    hat_leanviz = a.leanviz is not None
    if hat_leanviz:
        shutil.copytree(a.leanviz, aus / "leanviz", dirs_exist_ok=True)
    shutil.copy(ROOT / "site" / "style.css", aus / "style.css")
    shutil.copy(ROOT / "stand.json", aus / "stand.json")
    for quelle, ausgabe, _ in SEITEN:
        text = (ROOT / quelle).read_text(encoding="utf-8")
        text = text.replace("<!-- INHALT -->", readme_abschnitt("Inhalt"))
        text = text.replace("<!-- STAND -->", rechtsstand())
        if "<!-- FAELLE -->" in text:
            text = text.replace("<!-- FAELLE -->", faelle_md(hat_docs))
        if "<!-- PRUEFUNGEN -->" in text:
            text = text.replace("<!-- PRUEFUNGEN -->", pruefungen_md(hat_docs))
        titel, body = md_zu_html(text, toc=ausgabe in MIT_INHALTSVERZEICHNIS)
        body = body.replace("<!-- EINSTIEG -->", einstieg(hat_docs, hat_leanviz))
        body = body.replace("<!-- FRAGEN -->", fragen_html(hat_docs))
        (aus / ausgabe).write_text(seite(titel, body, ausgabe, hat_docs, hat_leanviz), encoding="utf-8")
    # GitHub Pages soll kein Jekyll über die Ausgabe von doc-gen4 laufen lassen
    (aus / ".nojekyll").write_text("", encoding="utf-8")


if __name__ == "__main__":
    main()
