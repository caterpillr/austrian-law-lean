#!/usr/bin/env python3
"""Prüft die Beiträge je Gesetz zu den Übersichtsseiten (`site/beitraege/<seite>/<Gesetz>.md`, tools/uebersicht_beitraege.py)
so streng wie die Zeilen der Seiten selbst (verify/test_uebersicht_<seite>.py). Zu jeder Beitragsdatei außer bei „befunde“
gehört `verify/beitraege/<seite>/<Gesetz>.json`:

    {"modul": "AustrianLawLean/Alltagsfristen/KSchG.lean",
     "zeilen": [{"summe": "…", "id": "…", …}],     // je Tabellenzeile, in der Reihenfolge der Datei
     "text":   [{"summe": "…", "satz": "…"}],      // je Listenpunkt
     …}                                            // Zusätze je Seite, siehe unten

`--summen` druckt die Prüfsummen aller Beiträge (erst nach Prüfung gegen Quelle und Modul eintragen).
`--selbsttest` belegt an einem Beispiel, dass jede Prüfung greift (läuft auch ohne Argument mit).

Zusätze je Seite:
* fristen: `"ab_wann": {beginn: Text}`; das Modul hat `inductive Zeile`, `def dauer`, `def beginn`, `def frei`, bei zweiter
  Frist `def zusatz` (wie `Alltagsfristen/Uebersicht.lean`); die `id` sind die Konstruktoren in dieser Reihenfolge.
* meldepflichten: je Zeile `"satz"`, `"im_satz"`, `"im_text"` oder `"nur_ris": true`; `"saetze": {Name: Aussage}` für jeden Satz
  des Moduls.
* altersgrenzen: `"ab_wann": {beginn: Text}`; Modul mit `def alter` und `def beginn`.
* aufbewahrung: Modul mit `def jahre`, `def monateDazu`, `def art`.
* betraege: je Zeile `id` = `x` aus `theorem zeile… : x .j2026 = […] ∧ x .j2027 = […]`.
"""
from __future__ import annotations

import ast
import hashlib
import json
import pathlib
import re
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import uebersicht_beitraege as ub  # noqa: E402

SEITEN = ("fristen", "meldepflichten", "altersgrenzen", "aufbewahrung", "betraege", "befunde")
MODELL_PFLICHT = ("fristen", "meldepflichten", "altersgrenzen", "betraege")
RIS_URL = re.compile(r"https://www\.ris\.bka\.gv\.at/Dokumente/(?:Bundes|Landes)normen/((?:NOR|L[A-Z]{2})\d+)/((?:NOR|L[A-Z]{2})\d+)\.html")
MONATE_NAMEN = "Jänner Februar März April Mai Juni Juli August September Oktober November Dezember".split()
EINHEIT = {"tage": ("Tag", "Tage"), "wochen": ("Woche", "Wochen"), "monate": ("Monat", "Monate"), "jahre": ("Jahr", "Jahre")}
FREI = {
    "auchHeiligabend": "nächster Werktag, auch nach dem 24.12.", "ohneHeiligabend": "nächster Werktag, der 24.12. zählt",
    "ruht": "nächster Werktag; Pause im Sommer und zu Weihnachten nur in manchen Verfahren", "keine": "rückt nicht",
    "nichtErfasst": "hier nicht geprüft, früher handeln", "offen": "nicht sicher, früher handeln",
}


THEMEN = {"familieRecht": "Familie und Recht", "schuleAusbildung": "Schule und Ausbildung", "arbeit": "Arbeit", "verkehr": "Verkehr",
          "gesundheitKoerper": "Gesundheit und Körper", "waehlenStaat": "Wählen und Staat", "freizeit": "Freizeit",
          "geldPension": "Geld und Pension"}
ADRESSE = re.compile(r"https://www\.ris\.bka\.gv\.at/Dokumente/(?:Bundes|Landes)normen/((?:NOR|L[A-Z]{2})\d+)/\1\.html"
                     r"|https://www\.ris\.bka\.gv\.at/Dokumente/BgblAuth/(BGBLA_\d{4}_I{1,3}_\d+)/\2\.html"
                     r"|https://eur-lex\.europa\.eu/legal-content/DE/TXT/\?uri=CELEX:[0-9A-Z-]+")


def basis_ab_wann(seite: str) -> dict[str, str]:
    """`AB_WANN` aus dem Test der Seite, ohne ihn auszuführen."""
    for k in ast.parse((ROOT / f"verify/test_uebersicht_{seite}.py").read_text(encoding="utf-8")).body:
        if isinstance(k, ast.Assign) and getattr(k.targets[0], "id", "") == "AB_WANN":
            return ast.literal_eval(k.value)
    return {}


def alter_abschnitt(a: int) -> str:
    return ("## Bis 13 Jahre" if a <= 13 else "## 14 Jahre" if a == 14 else "## 15 bis 17 Jahre" if a <= 17
            else "## 18 Jahre" if a == 18 else "## 19 bis 28 Jahre" if a <= 28 else "## Ab 30 Jahren")


def summe(s: str) -> str:
    return hashlib.sha256(s.encode("utf-8")).hexdigest()[:10]


def zuordnung(modul: str, name: str) -> dict[str, str]:
    """`def name : Zeile → …` mit Armen `| .a | .b => wert`."""
    m = re.search(rf"^def {name}\b.*?\n((?:(?:[ \t].*|--.*)?\n)+)", modul + "\n\n\n", re.M)
    aus = {}
    for namen, wert in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*([^\n|]+)", m.group(1) if m else ""):
        for n in re.findall(r"\.(\w+)", namen):
            aus[n] = wert.strip()
    return aus


def konstruktoren(modul: str) -> list[str]:
    m = re.search(r"^inductive Zeile\b.*?\n(.*?)^\s*deriving", modul, re.M | re.S)
    return re.findall(r"\|\s*(\w+)", re.sub(r"/--.*?-/|--[^\n]*", "", m.group(1), flags=re.S)) if m else []


def aussagen(modul: str) -> dict[str, str]:
    return {n: " ".join(a.split()) for n, a in re.findall(r"^theorem (\w+)\s*:\s*(.*?)\s*:=\s*by\b", modul, re.M | re.S)}


def satz(modul: str, name: str) -> str | None:
    m = re.search(rf"^theorem {re.escape(name)}\b.*?(?=^/--|^theorem|^/-!|^end |\Z)", modul, re.M | re.S)
    return m.group(0) if m else None


def daten(text: str) -> set[tuple]:
    return {(int(j) if j else None, MONATE_NAMEN.index(m) + 1, int(t))
            for t, m, j in re.findall(r"(\d+)\. (" + "|".join(MONATE_NAMEN) + r")(?: (\d{4}))?", text)}


def betraege(zelle: str) -> list[int]:
    return [100 * int(e.replace(" ", "")) + int(c or 0)
            for e, c in re.findall(r"(?<![\d,])(\d{1,3}(?: \d{3})+|\d+)(?:,(\d\d))? €", zelle)]


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split(" | ")]


def frist(wert: str) -> str:
    art, n = re.fullmatch(r"\(?\.(\w+) (\d+)\)?", wert.strip()).groups()
    return f"{n} {EINHEIT[art][0 if n == '1' else 1]}"


def zeile_pruefen(seite: str, z: list[str], e: dict, modul: str, daten_json: dict) -> list[str]:
    f: list[str] = []
    n = e.get("id", "?")
    if seite == "fristen":
        d, b, fr = zuordnung(modul, "dauer"), zuordnung(modul, "beginn"), zuordnung(modul, "frei")
        if n not in d or n not in b or n not in fr:
            return [f"{n}: dauer, beginn oder frei fehlt im Modul"]
        soll = frist(d[n])
        zusatz = zuordnung(modul, "zusatz").get(n, "")
        m = re.fullmatch(r"\.(danach|hoechstens) (\(.+\))", zusatz)
        if m:
            soll += f" + {frist(m[2])}" if m[1] == "danach" else f", höchstens {frist(m[2])}"
        ab = {**basis_ab_wann("fristen"), **daten_json.get("ab_wann", {})}.get(b[n].lstrip("."))
        for spalte, ist, erwartet in (("Dauer", z[1], soll), ("Ab wann", z[2], ab), ("Freie Tage", z[3], FREI.get(fr[n].lstrip(".")))):
            if ist != erwartet:
                f.append(f"{n}: „{spalte}“ {ist!r} statt {erwartet!r}")
    elif seite == "meldepflichten":
        if not e.get("nur_ris"):
            s = satz(modul, e.get("satz", "-"))
            if not s or not e.get("im_satz") or e["im_satz"] not in s:
                f.append(f"{n}: Satz {e.get('satz')} enthält `{e.get('im_satz')}` nicht")
            if not e.get("im_text") or e["im_text"] not in z[2]:
                f.append(f"{n}: „{e.get('im_text')}“ fehlt in „Bis wann“")
    elif seite == "altersgrenzen":
        a, b = zuordnung(modul, "alter"), zuordnung(modul, "beginn")
        if z[0] != a.get(n):
            f.append(f"{n}: Alter {z[0]!r}, Modul {a.get(n)!r}")
        ab = {**basis_ab_wann("altersgrenzen"), **daten_json.get("ab_wann", {})}.get(b.get(n, ".geburtstag").lstrip("."))
        thema = THEMEN.get(zuordnung(modul, "thema").get(n, "").lstrip("."))
        if z[1] != thema:
            f.append(f"{n}: Thema {z[1]!r} statt {thema!r}")
        if z[3] != ab:
            f.append(f"{n}: „Ab wann“ {z[3]!r} statt {ab!r}")
    elif seite == "aufbewahrung":
        j, m_, art = zuordnung(modul, "jahre"), zuordnung(modul, "monateDazu"), zuordnung(modul, "art")
        if n not in j or n not in art:
            return [f"{n}: jahre oder art fehlt im Modul"]
        for zahl, einheit in ((int(j[n]), "Jahre"), (int(m_.get(n, "0")), "Monate")):
            if zahl and not re.search(rf"(?<!\d){zahl} {einheit}|(?<!\d){zahl}(?= bis| anordnen|, für)", z[1]):
                f.append(f"{n}: {zahl} {einheit} aus dem Modul fehlen in {z[1]!r}")
        if len(z) == 5 and z[3] in ("Pflicht", "klug") and {"Pflicht": ".pflicht", "klug": ".klug"}[z[3]] != art[n]:
            f.append(f"{n}: „Pflicht oder klug“ {z[3]!r}, das Modul sagt {art[n]}")
    elif seite == "betraege":
        m = re.search(rf"^theorem zeile\w+ : {re.escape(n)} \.j2026 = \[([\d, ]*)\] ∧ {re.escape(n)} \.j2027 = \[([\d, ]*)\] := by decide$",
                      modul, re.M)
        if not m:
            return [f"{n}: Satz zeile… fehlt im Modul"]
        alt, neu = ([int(x) for x in g.split(",") if x.strip()] for g in m.groups())
        if betraege(z[1]) != alt:
            f.append(f"{n}: erste Betragsspalte {betraege(z[1])}, Modul {alt}")
        # Ist für beide Jahre kein Betrag bekannt, darf in beiden Spalten derselbe Grund stehen.
        erwartet_ok = (z[2] == "noch nicht kundgemacht" or (not alt and z[2] == z[1])) if not neu else (z[2] == "unverändert") if neu == alt else betraege(z[2]) == neu
        if not erwartet_ok:
            f.append(f"{n}: zweite Betragsspalte {z[2]!r}, Modul {neu}")
    return f


def stand_nummern(wurzel: pathlib.Path) -> set[str]:
    return {d for p in (wurzel / "stand").glob("*.json")
            for e in json.loads(p.read_text(encoding="utf-8")).get("normen", [])
            for d in [e["dokumentnummer"], *([e["bekannt"]] if isinstance(e.get("bekannt"), str) else e.get("bekannt", []))]}


def pruefe(wurzel: pathlib.Path) -> tuple[list[str], int]:
    fehler: list[str] = []
    stand = stand_nummern(wurzel)
    anzahl = 0
    ordner = wurzel / ub.ORDNER
    for p in sorted(ordner.iterdir()) if ordner.is_dir() else []:
        if p.name not in SEITEN:
            fehler.append(f"{p.name}: keine Übersichtsseite mit Beiträgen")
    for seite in SEITEN:
        beitraege = ub.dateien(wurzel, seite)
        namen = {p.stem for p in beitraege}
        for j in (wurzel / "verify/beitraege" / seite).glob("*.json"):
            if j.stem not in namen:
                fehler.append(f"{j.relative_to(wurzel)}: Beitragsdatei fehlt")
        if not beitraege:
            continue
        try:
            zusammen = ub.lies(wurzel, f"site/{seite}.md").split("\n")
        except ub.Fehler as e:
            fehler.append(f"{seite}: {e}")
            continue
        for p in beitraege:
            anzahl += 1
            wo = f"{seite}/{p.name}"
            bl = ub.bloecke(p.read_text(encoding="utf-8"), wo)
            alles = "\n".join(z for _, _, b in bl for z in b)
            for url, nor2 in ((m.group(0), m.groups()) for m in RIS_URL.finditer(alles)):
                if nor2[0] != nor2[1] or (seite != "befunde" and nor2[0] not in stand):
                    fehler.append(f"{wo}: RIS-Adresse {url} (nicht in stand/ oder Nummern verschieden)")
            for url in re.findall(r"\]\((https?://[^)]*ris\.bka[^)]*/(?:Bundes|Landes)normen/[^)]*)\)", alles):
                if not RIS_URL.fullmatch(url):
                    fehler.append(f"{wo}: unvollständige Adresse {url}")
            for pfad in re.findall(r"\]\((AustrianLawLean/[\w/]+\.lean)\)", alles):
                if not (wurzel / pfad).is_file():
                    fehler.append(f"{wo}: {pfad} gibt es nicht")
            if seite == "befunde":
                for _, art, b in bl:
                    if art != "liste" or not re.match(r"- \*\*.+?\*\*", " ".join(b)):
                        fehler.append(f"{wo}: Befund hat nicht die Form „- **Titel.** Text“: {b[0][:60]!r}")
                continue
            for url in re.findall(r"\]\((https?://[^)]*)\)", alles):
                if not ADRESSE.fullmatch(url):
                    fehler.append(f"{wo}: fremde oder unvollständige Adresse {url}")
            jp = wurzel / "verify/beitraege" / seite / f"{p.stem}.json"
            if not jp.is_file():
                fehler.append(f"{wo}: {jp.relative_to(wurzel)} fehlt")
                continue
            d = json.loads(jp.read_text(encoding="utf-8"))
            mp = wurzel / d.get("modul", "-")
            if not mp.is_file():
                fehler.append(f"{wo}: Modul {d.get('modul')!r} fehlt")
                continue
            modul = mp.read_text(encoding="utf-8")
            zeilen = [(k, b[0]) for k, art, b in bl if art == "tabelle"]
            punkte = [" ".join(" ".join(b).split()) for _, art, b in bl if art == "liste"]
            if [summe(z) for _, z in zeilen] != [e.get("summe") for e in d.get("zeilen", [])]:
                fehler.append(f"{wo}: Tabellenzeilen geändert oder nicht festgehalten (Prüfsummen, `--summen`)")
                continue
            if [summe(t) for t in punkte] != [e.get("summe") for e in d.get("text", [])]:
                fehler.append(f"{wo}: Text geändert oder nicht festgehalten (Prüfsummen, `--summen`)")
                continue
            ids = [e.get("id") for e in d.get("zeilen", [])]
            if len(set(ids)) != len(ids):
                fehler.append(f"{wo}: doppelte Kennung")
            if seite == "fristen" and konstruktoren(modul) != ids:
                fehler.append(f"{wo}: Kennungen {ids} und `inductive Zeile` {konstruktoren(modul)} verschieden")
            if seite == "meldepflichten":
                ist = aussagen(modul)
                if ist != d.get("saetze", {}):
                    fehler.append(f"{wo}: Aussagen der Sätze weichen von `saetze` ab")
            for (kopf, z), e in zip(zeilen, d["zeilen"]):
                von, bis = ub.abschnitt(zusammen, kopf)
                tab = [t for t in zusammen[von:bis] if t.startswith("|")]
                if len(zellen(z)) != len(zellen(tab[0])):
                    fehler.append(f"{wo}: {len(zellen(z))} statt {len(zellen(tab[0]))} Zellen: {z[:60]!r}")
                    continue
                if seite == "altersgrenzen" and zellen(z)[0].isdigit() and alter_abschnitt(int(zellen(z)[0])) != kopf:
                    fehler.append(f"{wo}: Alter {zellen(z)[0]} steht unter {kopf!r}")
                if seite in MODELL_PFLICHT and "](AustrianLawLean/" not in z:
                    fehler.append(f"{wo}: Link auf das Modell fehlt: {z[:60]!r}")
                fehler += [f"{wo}: {m}" for m in zeile_pruefen(seite, zellen(z), e, modul, d)]
            for t, e in zip(punkte, d.get("text", [])):
                s = satz(modul, e.get("satz", "-"))
                if daten(t):
                    if not s:
                        fehler.append(f"{wo}: Daten im Text ohne Satz: {t[:60]!r}")
                        continue
                    erlaubt = {(int(a), int(b), int(c)) for a, b, c in re.findall(r"(?:tagNr |⟨)(\d{4}),? (\d+),? (\d+)", s)}
                    ohne = {(b, c) for _, b, c in erlaubt}
                    fremd = {x for x in daten(t) if (x[0] is not None and x not in erlaubt) or (x[0] is None and x[1:] not in ohne)}
                    if fremd:
                        fehler.append(f"{wo}: Daten ohne Satz {e.get('satz')}: {sorted(fremd, key=str)}")
    return fehler, anzahl


def selbsttest() -> list[str]:
    zeile = "| Test | 2 Wochen | Zustellung | rückt nicht | nichts | [Modell](AustrianLawLean/Alltagsfristen/Test.lean) |"
    punkt = "* **Test:** bis 1. März 2027."
    modul = ("inductive Zeile\n  | test\n  deriving DecidableEq\n\ndef dauer : Zeile → Dauer\n  | .test => .wochen 2\n\n"
             "def beginn : Zeile → Beginn\n  | .test => .zustellung\n\ndef frei : Zeile → Frei\n  | .test => .keine\n\n"
             "theorem test_datum : x ⟨2027, 3, 1⟩ := by decide\n")
    seite = "# S\n\n## A\n\n| a | b | c | d | e | f |\n|---|---|---|---|---|---|\n| 1 | 2 | 3 | 4 | 5 | 6 |\n\n* alt\n"
    daten_json = {"modul": "AustrianLawLean/Alltagsfristen/Test.lean", "ab_wann": {"zustellung": "Zustellung"},
                  "zeilen": [{"summe": summe(zeile), "id": "test"}], "text": [{"summe": summe(punkt), "satz": "test_datum"}]}

    def lauf(z=zeile, p=punkt, m=modul, j=daten_json, kopf="## A") -> list[str]:
        with tempfile.TemporaryDirectory() as t:
            w = pathlib.Path(t)
            for pfad, inhalt in (("site/fristen.md", seite), ("AustrianLawLean/Alltagsfristen/Test.lean", m),
                                 ("site/beitraege/fristen/Test.md", f"{kopf}\n{z}\n{p}\n"),
                                 ("verify/beitraege/fristen/Test.json", json.dumps(j))):
                (w / pfad).parent.mkdir(parents=True, exist_ok=True)
                (w / pfad).write_text(inhalt, encoding="utf-8")
            return pruefe(w)[0]

    def neu(z: str) -> dict:
        return {**daten_json, "zeilen": [{"summe": summe(z), "id": "test"}]}

    f = []
    if lauf():
        f.append(f"Selbsttest: richtiger Beitrag abgelehnt: {lauf()}")
    falsch = zeile.replace("2 Wochen", "3 Wochen")
    ohne = zeile.replace("[Modell](AustrianLawLean/Alltagsfristen/Test.lean)", "x")
    pdat = punkt.replace("1. März", "2. März")
    for was, ergebnis in (
            ("Zeile ohne neue Prüfsumme", lauf(z=falsch)),
            ("Dauer gegen Modul", lauf(z=falsch, j=neu(falsch))),
            ("Modul geändert", lauf(m=modul.replace(".zustellung", ".bekanntgabe"))),
            ("Kennung fehlt im Modul", lauf(m=modul.replace("  | test\n", "  | anders\n"))),
            ("Modell-Link fehlt", lauf(z=ohne, j=neu(ohne))),
            ("Datum ohne Satz", lauf(p=pdat, j={**daten_json, "text": [{"summe": summe(pdat), "satz": "test_datum"}]})),
            ("Überschrift fehlt", lauf(kopf="## B"))):
        if not ergebnis:
            f.append(f"Selbsttest: {was} nicht erkannt")
    alter = "## A\n\n| Alter | b |\n|---|---|\n| 30 | x |\n| 50 | y |\n| 65 | z |\n"
    for a, folge in ((29, "29 30 50 65"), (50, "30 50 50 65"), (70, "30 50 65 70")):
        t = ub.zusammen(alter, [("T.md", f"## A\n| {a} | neu |\n")], "altersgrenzen")
        if re.findall(r"^\| (\d+) ", t, re.M) != folge.split() or (a == 50 and t.index("| 50 | y") > t.index("| 50 | neu")):
            f.append(f"Selbsttest: Alter {a} falsch eingereiht")
    return f


def main() -> int:
    if "--summen" in sys.argv:
        for seite in SEITEN:
            for p in ub.dateien(ROOT, seite):
                for _, art, b in ub.bloecke(p.read_text(encoding="utf-8"), p.name):
                    t = b[0] if art == "tabelle" else " ".join(" ".join(b).split())
                    print(f"{seite}/{p.name} {art} {summe(t)} {t[:60]}")
        return 0
    fehler, anzahl = pruefe(ROOT)
    fehler += selbsttest()
    for f in fehler:
        print("FEHLER:", f)
    if not fehler:
        print(f"OK: {anzahl} Beitragsdateien geprüft, Selbsttest greift")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
