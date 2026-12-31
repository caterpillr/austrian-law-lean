#!/usr/bin/env python3
"""Seiten „Verträge mit anderen Ländern“ (vertraege.html) und ihre Themenseiten (rechtshilfe.html, steuervertraege.html, sozialvertraege.html, reisevertraege.html,
verkehrsvertraege.html).

Daten: `site/umfang.json` (alle Vorschriften des Bundes mit Titel und Typ, daraus die zweiseitigen Verträge) und
`site/laendervertraege.json` (RIS-Bezeichnung → Name, Themen mit Titelmustern, Einzelkorrekturen und je Themenseite Spalten,
Einträge mit Fundstelle und die mehrseitigen Übereinkommen). `site/build.py` setzt mit `einsetzen` die Platzhalter der
Markdown-Quellen ein. Nur Standardbibliothek.

Eine weitere Themenseite braucht nur Daten: beim Thema `"seite": "<id>"`, unter `seiten.<id>` Spalten und Einträge, eine
Markdown-Datei mit `<!-- THEMA_TABELLE <id> -->` (und `<!-- THEMA_MEHRSEITIG <id> -->`, `<!-- THEMA_WEITERE <id> -->`) und die
Zeile in `VERTRAG_SEITEN` von `site/build.py` (nicht im Menü, der Weg dorthin ist die Tabelle „Themen“ auf `vertraege.html`); für die Lean-Daten `seiten.<id>.lean` (Modulname, Spaltennamen, Merkmale).
Spalten mit `"org": true` gelten für Verträge mit Organisationen (`<!-- THEMA_ORGANISATIONEN <id> -->`, je Organisation eine Tabelle). Eine Seite kann eine `zusatzspalte` haben (Feld der Einträge, Name, Spalte davor). Ein Eintrag kann `vor` (steht vor der Fundstelle, etwa „Protokoll“) und `nach` (Klammerhinweis dahinter) tragen. Zugeordnet ist einem Thema mit Seite genau, was dort eingetragen ist. Eine Seite kann ein zweites Thema mitführen (`"auf_seite": "<id>"` beim Thema,
die Verträge stehen dann in `zuordnung`).

Aufruf:

    python3 tools/laendervertraege.py --pruefen   # Daten gegen umfang.json, Lean-Datei aktuell
    python3 tools/laendervertraege.py --lean      # je Themenseite AustrianLawLean/Gruppen/<Modul>Liste.lean neu schreiben
    python3 tools/laendervertraege.py             # Zahlen je Thema ausgeben
"""
import argparse
import functools
import html
import json
import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RIS = "https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage=Bundesnormen&Gesetzesnummer={}"
MEHRSEITIG = re.compile(r"ultilateral|Mutli")


@functools.cache
def daten() -> dict:
    return json.loads((ROOT / "site" / "laendervertraege.json").read_text(encoding="utf-8"))


@functools.cache
def _umfang() -> list[dict]:
    alle = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    return [g for g in alle if g["kreis"] == "Bund" and g["typ"].startswith("Vertrag")]


def bezeichnung(g: dict) -> str:
    """„Vertrag – BRD“ → „BRD“."""
    return re.sub(r"^Vertrag\s*[-–]\s*", "", g["typ"]).strip()


def zweiseitige() -> list[dict]:
    """Alle Verträge, die nicht als mehrseitig geführt sind."""
    return [g for g in _umfang() if not MEHRSEITIG.search(g["typ"])]


def mehrseitige_zahl() -> int:
    return len(_umfang()) - len(zweiseitige())


@functools.cache
def _seiten_thema() -> dict[str, str]:
    d = daten()
    aus = {}
    for t in d["themen"]:
        if "seite" in t:
            seite = d["seiten"][t["seite"]]
            aus.update({nr: t["id"] for nr in (*seite["eintraege"], *seite.get("weitere", {}))})
    return aus


def thema_von(g: dict) -> str:
    """Thema eines Vertrags: Korrektur, sonst Eintrag einer Themenseite, sonst das erste passende Titelmuster."""
    d, nr = daten(), g["gesetzesnummer"]
    if nr in d["zuordnung"]:
        return d["zuordnung"][nr]
    if nr in _seiten_thema():
        return _seiten_thema()[nr]
    for t in d["themen"]:
        if "muster" in t and "seite" not in t and re.search(t["muster"], g["titel"]):
            return t["id"]
    return "sonstiges"


def verzeichnet() -> dict[str, str]:
    """Gesetzesnummer → Seite, auf der der Vertrag steht: alle zweiseitigen und die auf den Themenseiten genannten mehrseitigen.
    Das ist ein Verzeichnis (Partner, Thema, Fundstelle), kein Modell; die Umfangskarte zeigt sie in eigener Farbe."""
    d = daten()
    datei = {t["id"]: d["seiten"][t.get("seite") or t["auf_seite"]]["datei"] for t in d["themen"] if t.get("seite") or t.get("auf_seite")}
    aus = {m["nr"]: s["datei"] for s in d["seiten"].values() for m in s.get("mehrseitig", [])}
    aus.update({g["gesetzesnummer"]: datei.get(thema_von(g), "vertraege.html") for g in zweiseitige()})
    return aus


def eintrag(g: dict) -> dict:
    """Zuordnung der RIS-Bezeichnung: `art` (land, frueher, org, eu, mehrere) und `name` bzw. `partner`."""
    d = daten()
    if g["gesetzesnummer"] in d["partner_abweichend"]:
        return {"art": "land", "name": d["partner_abweichend"][g["gesetzesnummer"]]}
    b = bezeichnung(g)
    if b not in d["laender"]:
        raise ValueError(f"Keine Zuordnung für die RIS-Bezeichnung „{b}“ ({g['gesetzesnummer']}): site/laendervertraege.json")
    return d["laender"][b]


def sortierung(s: str) -> str:
    return "".join(c for c in unicodedata.normalize("NFD", s.lower()) if not unicodedata.combining(c))


def anker(name: str) -> str:
    return "l-" + re.sub(r"[^a-z0-9]+", "-", sortierung(name).replace("ß", "ss")).strip("-")


def zahl(n: int) -> str:
    return f"{n:,}".replace(",", " ")


def datum(iso: str) -> str:
    jahr, monat, tag = iso.split("-")
    return f"{int(tag)}. {int(monat)}. {jahr}"


TITEL_LAENGE = 100  # umfang.json kürzt Titel nach so vielen Zeichen


def titel(g: dict) -> str:
    """Titel ohne den Zusatz „(Land)“, der auf der Seite schon die Überschrift ist; gekürzte Titel enden mit „…“."""
    t = g["titel"].strip()
    if len(g["titel"]) >= TITEL_LAENGE and not t.endswith(")"):
        return re.sub(r"\s*\([^()]*$|\s+\S*$", "", t, count=1) + " …"  # ohne das angeschnittene letzte Wort
    m = re.search(r"\s*\(([^()]*)\)\s*$", t)
    if m:
        e = eintrag(g)
        if m.group(1).strip() in (bezeichnung(g), e.get("name")):
            t = t[: m.start()]
    return t


def link(nr: str, text: str) -> str:
    return f'<a href="{html.escape(RIS.format(nr))}">{html.escape(text)}</a>'


@functools.cache
def gruppen() -> dict[str, dict[str, list[dict]]]:
    """art → Name → Verträge. Verträge mit mehreren Partnern stehen nur unter „mehrere“ (Name: die Partner)."""
    aus: dict[str, dict[str, list[dict]]] = {a: {} for a in ("land", "frueher", "org", "eu", "mehrere")}
    for g in zweiseitige():
        e = eintrag(g)
        name = " und ".join(e["partner"]) if e["art"] == "mehrere" else e["name"]
        aus[e["art"]].setdefault(name, []).append(g)
    return aus


def partner(g: dict) -> list[str]:
    e = eintrag(g)
    return e["partner"] if e["art"] == "mehrere" else [e["name"]]


def themen_zahlen() -> dict[str, tuple[int, int]]:
    """Thema → (heutige Staaten, Verträge)."""
    staaten = set(gruppen()["land"])
    laender: dict[str, set[str]] = {t["id"]: set() for t in daten()["themen"]}
    anzahl = dict.fromkeys(laender, 0)
    for g in zweiseitige():
        t = thema_von(g)
        anzahl[t] += 1
        laender[t] |= staaten & set(partner(g))
    return {t: (len(laender[t]), anzahl[t]) for t in laender}


def themen_tabelle() -> str:
    d, z = daten(), themen_zahlen()
    reihen = []
    for t in d["themen"]:
        name = html.escape(t["name"])
        seite = t.get("seite") or t.get("auf_seite")
        if seite:
            name = f'<a href="{d["seiten"][seite]["datei"]}">{name}</a>'
        laender, vertraege = z[t["id"]]
        reihen.append(f"<tr><td>{name}</td><td>{zahl(laender)}</td><td>{zahl(vertraege)}</td>"
                      f"<td>{html.escape(t['worum'])}</td></tr>")
    return ('<table class="vertraege-themen"><thead><tr><th>Thema</th><th>Länder</th><th>Verträge</th><th>Worum es geht</th>'
            "</tr></thead><tbody>" + "".join(reihen) + "</tbody></table>")


def _block(name: str, vertraege: list[dict], nachsatz: str = "") -> str:
    je: dict[str, list[dict]] = {}
    for g in vertraege:
        je.setdefault(thema_von(g), []).append(g)
    teile = []
    for t in daten()["themen"]:
        if t["id"] in je:
            punkte = "".join(f"<li>{link(g['gesetzesnummer'], titel(g))}</li>"
                             for g in sorted(je[t["id"]], key=lambda g: (sortierung(titel(g)), g["gesetzesnummer"])))
            teile.append(f"<p><b>{html.escape(t['name'])}</b></p><ul>{punkte}</ul>")
    return (f'<details id="{anker(name)}"><summary><b>{html.escape(name)}</b> ({zahl(len(vertraege))})</summary>'
            + "".join(teile) + nachsatz + "</details>")


def _sortiert(je: dict[str, list[dict]]) -> list[tuple[str, list[dict]]]:
    return sorted(je.items(), key=lambda p: sortierung(p[0]))


def laender_liste() -> str:
    """Länder A–Z mit Sprungmarken je Buchstabe, je Land aufklappbar."""
    g = gruppen()
    gemeinsam = {p for vertraege in g["mehrere"].values() for x in vertraege for p in partner(x)}
    buchstaben: dict[str, list[str]] = {}
    for name, vertraege in _sortiert(g["land"]):
        nach = ('<p>Außerdem <a href="#mehrere-partner">Verträge gemeinsam mit anderen Partnern</a>.</p>'
                if name in gemeinsam else "")
        buchstaben.setdefault(sortierung(name)[0].upper(), []).append(_block(name, vertraege, nach))
    marken = " · ".join(f'<a href="#land-{b.lower()}">{b}</a>' for b in buchstaben)
    return f'<p class="buchstaben">{marken}</p>\n\n' + "\n\n".join(
        f'<h3 id="land-{b.lower()}">{b}</h3>\n' + "\n".join(bloecke) for b, bloecke in buchstaben.items())


def mehrere_liste() -> str:
    return "\n".join(_block(name, v) for name, v in _sortiert(gruppen()["mehrere"]))


def frueher_liste() -> str:
    return "\n".join(_block(name, v) for name, v in _sortiert(gruppen()["frueher"]))


def organisationen_liste() -> str:
    g = gruppen()
    eu = [x for v in g["eu"].values() for x in v]
    einzeln = [x for v in g["org"].values() if len(v) == 1 for x in v]
    teile = [_block("Europäische Union und ihre Einrichtungen", eu)] if eu else []
    teile += [_block(name, v) for name, v in _sortiert(g["org"]) if len(v) > 1]
    if einzeln:
        punkte = "".join(f"<li>{html.escape(eintrag(x)['name'])}: {link(x['gesetzesnummer'], titel(x))}</li>"
                         for x in sorted(einzeln, key=lambda x: sortierung(eintrag(x)["name"])))
        teile.append(f"<details><summary><b>Sonstiges</b> (je ein Vertrag, {zahl(len(einzeln))})</summary><ul>{punkte}</ul></details>")
    return "\n".join(teile)


def _zelle(spalte: str, eintraege: list[tuple[str, dict]]) -> str:
    teile = []
    for nr, e in eintraege:
        text = link(nr, e["fundstelle"])
        # In der Spalte „Zivilsachen“ sagt die Art, worum es geht; sonst steht davor nur, was von der Spalte abweicht:
        # der Zusatz in Klammern („Protokoll“) oder die Ausdehnung auf ein Gebiet. `vor` geht vor.
        klammer = re.search(r"\((.*)\)$", e["art"])
        if "vor" in e:
            vor = e["vor"]
        elif spalte == "zivil" or e["art"].startswith("Ausdehnung"):
            vor = e["art"]
        else:
            vor = klammer[1] if klammer else ""
        if vor:
            text = f"{html.escape(vor)}: {text}"
        if e["zusatz"]:
            text += " (Zusatz zum Haager Übereinkommen)" if e["zusatz"].startswith("Haager") else " (Zusatz)"
        if e.get("nach"):
            text += f" ({html.escape(e['nach'])})"
        teile.append(text)
    return "<br>".join(teile)


def thema_tabelle(seite: str) -> str:
    """Land × Spalten; frühere Staaten in einer eigenen Tabelle darunter."""
    s = daten()["seiten"][seite]
    vertraege = {g["gesetzesnummer"]: g for g in zweiseitige()}
    je: dict[str, dict[str, dict[str, list]]] = {"land": {}, "frueher": {}}
    for nr, e in s["eintraege"].items():
        for name in partner(vertraege[nr]):
            art = eintrag(vertraege[nr])["art"]
            zeile = je["frueher" if art == "frueher" else "land"].setdefault(name, {})
            for spalte in e["spalten"]:
                zeile.setdefault(spalte, []).append((nr, e))

    zusatz = s.get("zusatzspalte")
    spalten = [c for c in s["spalten"] if not c.get("org")]
    if len(spalten) < len(s["spalten"]):  # Organisationen stehen in eigenen Tabellen (thema_organisationen)
        je = {a: {n: z for n, z in zeilen.items() if n not in organisationen_namen()} for a, zeilen in je.items()}

    def sortiert(eintraege: list) -> list:
        return sorted(eintraege, key=lambda p: (p[1]["fundstelle"][-4:], p[0]))

    def zusatzzelle(zellen: dict) -> str:
        """Werte des Feldes `zusatz["feld"]` der Einträge dieser Zeile, mit dem Vorsatz `vor` (etwa „Québec“)."""
        return "<br>".join((f"{html.escape(e['vor'])}: " if e.get("vor") else "") + html.escape(e[zusatz["feld"]])
                           for _, e in sortiert(zellen.get(zusatz["nach"], [])) if e.get(zusatz["feld"]))

    def tabelle(zeilen: dict) -> str:
        kopf = ""
        for c in spalten:
            kopf += f"<th>{html.escape(c['name'])}</th>"
            if zusatz and zusatz["nach"] == c["id"]:
                kopf += f"<th>{html.escape(zusatz['name'])}</th>"
        reihen = []
        for name, zellen in sorted(zeilen.items(), key=lambda p: sortierung(p[0])):
            tds = ""
            for c in spalten:
                tds += f"<td>{_zelle(c['id'], sortiert(zellen.get(c['id'], [])))}</td>"
                if zusatz and zusatz["nach"] == c["id"]:
                    tds += f"<td>{zusatzzelle(zellen)}</td>"
            reihen.append(f"<tr><td><b>{html.escape(name)}</b></td>{tds}</tr>")
        return (f'<table class="vertraege-thema"><thead><tr><th>Land</th>{kopf}</tr></thead><tbody>' + "".join(reihen)
                + "</tbody></table>")

    return tabelle(je["land"]) + ("\n\n### Frühere Staaten\n\n" + tabelle(je["frueher"]) if je["frueher"] else "")


@functools.cache
def organisationen_namen() -> frozenset[str]:
    """Namen aller Organisationen und EU-Einrichtungen (auch als Partner mehrerer)."""
    d = daten()
    namen = {e["name"] for e in d["laender"].values() if e["art"] in ("org", "eu")}
    for e in d["laender"].values():
        if e["art"] == "mehrere":
            namen |= {p for p in e["partner"] if p not in {x.get("name") for x in d["laender"].values() if x["art"] in ("land", "frueher")}}
    return frozenset(namen)


def thema_organisationen(seite: str) -> str:
    """Je Organisation eine Tabelle: was, worum, Fundstelle. Nur Spalten mit `org`. `ort` eines Eintrags nennt den Sitz."""
    s = daten()["seiten"][seite]
    vertraege = {g["gesetzesnummer"]: g for g in zweiseitige()}
    spalten = {c["id"]: c["name"] for c in s["spalten"] if c.get("org")}
    reihenfolge = list(spalten)
    je: dict[str, list] = {}
    for nr, e in s["eintraege"].items():
        for name in partner(vertraege[nr]):
            if name in organisationen_namen():
                for spalte in e["spalten"]:
                    if spalte in spalten:
                        je.setdefault(name, []).append((nr, e, spalte))
    teile = []
    for name, zeilen in sorted(je.items(), key=lambda p: sortierung(p[0])):
        orte = list(dict.fromkeys(e["ort"] for _, e, _ in zeilen if e.get("ort")))
        reihen = "".join(
            f"<tr><td>{html.escape(spalten[c])}</td><td>{html.escape(e.get('vor', ''))}</td><td>{_zelle(c, [(nr, {**e, 'vor': ''})])}</td></tr>"
            for nr, e, c in sorted(zeilen, key=lambda z: (reihenfolge.index(z[2]), z[1]["fundstelle"][-4:], z[0])))
        sitz = f" (in Österreich: {html.escape(', '.join(orte))})" if orte else ""
        teile.append(f'<h3 id="{anker(name).replace("l-", "o-", 1)}">{html.escape(name)}{sitz}</h3>\n'
                     f'<table class="vertraege-thema"><thead><tr><th>Art</th><th>Worum</th><th>Fundstelle</th></tr></thead><tbody>{reihen}</tbody></table>')
    return "\n\n".join(teile)


def thema_mehrseitig(seite: str) -> str:
    s = daten()["seiten"][seite]
    teile = []
    for c in s["spalten"]:
        punkte = "".join(f"<li>{link(m['nr'], m['name'])} ({html.escape(m['fundstelle'])})</li>"
                         for m in s["mehrseitig"] if m["spalte"] == c["id"])
        if punkte:
            teile.append(f"<p><b>{html.escape(c['name'])}</b></p><ul>{punkte}</ul>")
    return "".join(teile)


def thema_weitere(seite: str) -> str:
    s = daten()["seiten"][seite]
    vertraege = {g["gesetzesnummer"]: g for g in zweiseitige()}
    return "<ul>" + "".join(
        f"<li>{html.escape(text)}: {link(nr, titel(vertraege[nr]))} ({html.escape(' und '.join(partner(vertraege[nr])))})</li>"
        for nr, text in s.get("weitere", {}).items()) + "</ul>"


def einsetzen(text: str) -> str:
    """Ersetzt die Platzhalter `<!-- VERTRAEGE_… -->` und `<!-- THEMA_… <seite> -->` der Markdown-Quellen."""
    ohne = {
        "STAND": lambda: datum(daten()["stand"]),
        "ZWEISEITIG": lambda: zahl(len(zweiseitige())),
        "MEHRSEITIG": lambda: zahl(mehrseitige_zahl()),
        "THEMEN": themen_tabelle,
        "LAENDER": laender_liste,
        "MEHRERE": mehrere_liste,
        "FRUEHER": frueher_liste,
        "ORGANISATIONEN": organisationen_liste,
    }
    for name, f in ohne.items():
        marke = f"<!-- VERTRAEGE_{name} -->"
        if marke in text:
            text = text.replace(marke, f())
    mit = {"TABELLE": thema_tabelle, "MEHRSEITIG": thema_mehrseitig, "WEITERE": thema_weitere, "ORGANISATIONEN": thema_organisationen}
    return re.sub(r"<!-- THEMA_(TABELLE|MEHRSEITIG|WEITERE|ORGANISATIONEN) ([a-z]+) -->", lambda m: mit[m[1]](m[2]), text)


# --- Lean: die Einträge jeder Themenseite als Daten -------------------------------------------------

# Die Dateien heißen „…Liste“, nicht „…Daten“: „…Daten.lean“ unter Gruppen/ sind formalisierte Gruppen (tools/gruppen_formal.py), deren
# Bestimmungen als erfasst zählen. Hier ist nur das Verzeichnis der Verträge erfasst, nicht ihr Inhalt.


def lean_name(name: str) -> str:
    teile = re.split(r"[^A-Za-z0-9]+", sortierung(name.replace("ä", "ae").replace("ö", "oe").replace("ü", "ue")
                                                 .replace("Ä", "Ae").replace("Ö", "Oe").replace("Ü", "Ue").replace("ß", "ss")))
    teile = [t for t in teile if t]
    return teile[0] + "".join(t.capitalize() for t in teile[1:])


def lean_datei(seite: str) -> Path:
    return ROOT / "AustrianLawLean" / "Gruppen" / f"{daten()['seiten'][seite]['lean']['modul']}Liste.lean"


def lean(seite: str) -> str:
    """Die Einträge einer Themenseite als Lean-Datei; Namen, Spalten und Merkmale stehen unter `seiten.<id>.lean`."""
    s = daten()["seiten"][seite]
    c = s["lean"]
    vertraege = {g["gesetzesnummer"]: g for g in zweiseitige()}
    zeilen = []
    for nr, e in s["eintraege"].items():
        for name in partner(vertraege[nr]):
            for spalte in e["spalten"]:
                merkmale = tuple(bool(e.get(m)) for m in c["merkmale"])
                zeilen.append((sortierung(name), c["arten"][spalte], int(nr), name, e["fundstelle"], merkmale))
    zeilen.sort()
    staaten = list(dict.fromkeys(z[3] for z in zeilen))
    aus = [
        "/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),",
        f"CC BY 4.0, Abruf {datum(daten()['stand'])}. Keine Rechtsauskunft. Siehe README. -/",
        "",
        f"namespace AustrianLawLean.Gruppen.{c['modul']}",
        "",
        ("/-- Die Partner der Liste (Staaten, auch frühere, und Organisationen). -/" if any(z[3] in organisationen_namen() for z in zeilen)
         else "/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/"),
        "inductive Staat where",
        *[f"  | {lean_name(n)}" for n in staaten],
        "  deriving DecidableEq, Repr",
        "",
        f"/-- Die Spalten der Seite „{c['seite']}“. -/",
        "inductive Art where",
        *[f"  | {a}" for a in c["arten"].values()],
        "  deriving DecidableEq, Repr",
        "",
        "/-- Ein Vertrag in einer Spalte. " + "; ".join(f"`{m}`: {t}" for m, t in c["merkmale"].items()) + ". -/",
        "structure Vertrag where",
        "  staat : Staat",
        "  art : Art",
        "  gesetzesnummer : Nat",
        "  fundstelle : String",
        *[f"  {m} : Bool" for m in c["merkmale"]],
        "  deriving DecidableEq, Repr",
        "",
        f"/-- Die {len(zeilen)} Einträge, nach Staat und Spalte geordnet. -/",
        "def vertraege : List Vertrag := [",
        ",\n".join(f"  ⟨.{lean_name(n)}, .{a}, {nr}, {json.dumps(f, ensure_ascii=False)}, "
                   f"{', '.join(str(x).lower() for x in m)}⟩" for _, a, nr, n, f, m in zeilen),
        "]",
        "",
        f"end AustrianLawLean.Gruppen.{c['modul']}",
    ]
    return "\n".join(aus) + "\n"


def pruefe() -> list[str]:
    d, fehler = daten(), []
    nummern = {g["gesetzesnummer"] for g in zweiseitige()}
    fehlend = sorted({bezeichnung(g) for g in zweiseitige()} - set(d["laender"]))
    if fehlend:
        return [f"Ohne Zuordnung: {', '.join(fehlend)}"]
    ids = [t["id"] for t in d["themen"]]
    if "sonstiges" not in ids or len(ids) != len(set(ids)):
        fehler.append("Themen: Kennungen doppelt oder „sonstiges“ fehlt")
    fehler += [f"zuordnung: {nr} → {t}" for nr, t in d["zuordnung"].items() if nr not in nummern or t not in ids]
    fehler += [f"partner_abweichend: {nr} unbekannt" for nr in d["partner_abweichend"] if nr not in nummern]
    for name, s in d["seiten"].items():
        spalten = {c["id"] for c in s["spalten"]}
        for nr, e in s["eintraege"].items():
            if nr not in nummern:
                fehler.append(f"{name}: {nr} ist kein zweiseitiger Vertrag in umfang.json")
            if not e["spalten"] or set(e["spalten"]) - spalten or not e["fundstelle"]:
                fehler.append(f"{name}: {nr} ohne gültige Spalte oder Fundstelle")
        fehler += [f"{name}: weitere {nr} unbekannt oder doppelt" for nr in s.get("weitere", {})
                   if nr not in nummern or nr in s["eintraege"]]
        fehler += [f"{name}: mehrseitig {m['nr']} mit unbekannter Spalte" for m in s["mehrseitig"] if m["spalte"] not in spalten]
    for name in d["seiten"]:
        datei = lean_datei(name)
        if not datei.is_file() or datei.read_text(encoding="utf-8") != lean(name):
            fehler.append(f"{datei.relative_to(ROOT)} ist veraltet: python3 tools/laendervertraege.py --lean")
    return fehler


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--pruefen", action="store_true")
    p.add_argument("--lean", action="store_true")
    a = p.parse_args(argv)
    if a.lean:
        for name in daten()["seiten"]:
            lean_datei(name).write_text(lean(name), encoding="utf-8")
    if a.pruefen:
        fehler = pruefe()
        for f in fehler:
            print(f, file=sys.stderr)
        print(f"{len(zweiseitige())} zweiseitige Verträge, {mehrseitige_zahl()} mehrseitige, {len(fehler)} Fehler")
        return 1 if fehler else 0
    for t, (laender, vertraege) in themen_zahlen().items():
        print(f"{t:12} {laender:4} Länder {vertraege:5} Verträge")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
