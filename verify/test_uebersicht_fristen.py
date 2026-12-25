#!/usr/bin/env python3
"""Die Zellen der Seite site/fristen.md gegen das Lean-Modul `Alltagsfristen/Uebersicht.lean` (Dauer, Beginn, freie Tage, Beispieldaten)."""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/fristen.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Alltagsfristen/Uebersicht.lean").read_text(encoding="utf-8")

AB_WANN = {
    "zustellung": "Zustellung", "ausfertigung": "Datum der Ausfertigung", "uebergabeMandat": "Aushändigung", "bekanntgabe": "Bekanntgabe",
    "zustellungUrteil": "Zustellung des Urteils", "wegfallHindernis": "Wegfall des Hindernisses", "erhaltWare": "Erhalt der Ware",
    "urkunde": "Urkunde mit Belehrung", "vertragOderInfo": "Vertragsschluss, oder später die Unterlagen", "uebergabeSache": "Übergabe",
    "kuendigungstermin": "rückwärts vom Kündigungstermin", "mietzinsvereinbarung": "Mietzinsvereinbarung",
    "zugangKuendigung": "Zugang der Kündigung", "urlaubsjahrEnde": "Ende des Urlaubsjahres", "kenntnis": "Kenntnis",
    "nichtGenannt": "Gesetz nennt keinen Beginn", "rechnung": "möglicher Rechnungslegung",
    "nichtgebrauch": "erste Möglichkeit, das Recht auszuüben", "jahresende": "Ende des Veranlagungsjahres",
}
FREI = {
    "auchHeiligabend": "nächster Werktag, auch nach dem 24.12.", "ohneHeiligabend": "nächster Werktag, der 24.12. zählt",
    "ruht": "nächster Werktag; ruht im Sommer und über Weihnachten", "keine": "rückt nicht", "nichtErfasst": "nicht erfasst",
}
EINHEIT = {"tage": ("Tag", "Tage"), "wochen": ("Woche", "Wochen"), "monate": ("Monat", "Monate"), "jahre": ("Jahr", "Jahre")}
# Die Stelle, die in der letzten Spalte der Zeile stehen muss (damit keine Zeile unbemerkt die Plätze tauscht).
STELLE = {
    "bescheidbeschwerde": "§ 7 VwGVG", "einspruchStrafverfuegung": "§ 49 VStG", "anonymverfuegung": "§ 49a VStG",
    "organmandat": "§ 50 VStG", "vorstellung": "§ 57 AVG", "vorlageantrag": "§ 15 VwGVG", "finanzamtBeschwerde": "§ 245 BAO",
    "finanzamtVorlage": "§ 264 BAO", "arbeitnehmerveranlagung": "§ 41 EStG", "zahlungsbefehl": "§ 248 ZPO",
    "klagebeantwortung": "§ 230 ZPO", "berufung": "§ 464 ZPO", "rekurs": "§ 521 ZPO", "wiedereinsetzung": "§ 148 ZPO",
    "onlineKauf": "§ 11 FAGG", "haustuerRuecktritt": "§ 3 KSchG", "kreditRuecktritt": "§ 25 VKrG", "gewaehrleistungWare": "§ 10 VGG",
    "gewaehrleistungImmobilie": "§ 933 ABGB", "mieterKuendigung": "§ 560 ZPO", "aufkuendigungEinwendungen": "§ 562 ZPO",
    "mietzinsUeberpruefung": "§ 16 MRG", "kuendigungsanfechtung": "§ 105 ArbVG", "urlaubVerjaehrt": "§ 4 UrlG",
    "pflichtteil": "§ 1487a ABGB", "scheidungVerschulden": "§ 57 EheG", "anfechtungIrrtum": "§ 1487 ABGB",
    "schadenersatz": "§ 1489 ABGB", "rechnungen": "§ 1486 ABGB", "allgemeineVerjaehrung": "§ 1478 ABGB",
}
MONATE = "Jänner Februar März April Mai Juni Juli August September Oktober November Dezember".split()
BEREICH = {"behoerde": "Behörde und Steuer", "gericht": "Gericht (Zivilprozess)", "kauf": "Kauf und Vertrag", "wohnen": "Wohnen",
           "arbeit": "Arbeit", "familie": "Familie und Erbe", "schaden": "Schaden und Verjährung"}
# Daten im Beispieltext, die nicht als Literal im Satz stehen: rechnerisches Ende und Grenzen der Hemmung.
ZUSAETZLICH = {"behoerde": {(2026, 12, 24), (None, 12, 24)}, "gericht": {(None, 12, 24), (None, 1, 6)}, "kauf": {(None, 3, 26)},
               "familie": {(2026, 3, 10)}}

fehler: list[str] = []


def abschnitt(anfang: str, ende: str) -> str:
    return MODUL[MODUL.index(anfang):MODUL.index(ende, MODUL.index(anfang))]


def zuordnung(anfang: str, ende: str, wert: str) -> dict[str, str]:
    """`def f : Zeile → …` mit Zeilen `| .a | .b => wert` (auch über zwei Zeilen)."""
    ergebnis: dict[str, str] = {}
    text = abschnitt(anfang, ende)
    for namen, w in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*" + wert, text):
        for n in re.findall(r"\.(\w+)", namen):
            ergebnis[n] = w
    return ergebnis


def frist(art: str, n: str) -> str:
    return f"{n} {EINHEIT[art][0] if n == '1' else EINHEIT[art][1]}"


zeilen = re.findall(r"^  \| (\w+)$", abschnitt("inductive Zeile", "deriving"), re.M)
dauer = {n: w.split() for n, w in zuordnung("def dauer ", "/-- Eine zweite", r"\.(\w+ \d+)").items()}
zusatz_art = {}
for namen, art, d in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*\.(danach|hoechstens)\s+\(\.(\w+ \d+)\)",
                                abschnitt("def zusatz ", "/-- Womit")):
    for n in re.findall(r"\.(\w+)", namen):
        zusatz_art[n] = (art, d.split())
beginn = zuordnung("def beginn ", "/-- Was mit dem Ende", r"\.(\w+)")
frei = zuordnung("def frei : Zeile", "/-! ## Die Fristen", r"\.(\w+)")

seite_zeilen = [[c.strip() for c in z.strip("|").split("|")] for z in SEITE.splitlines()
                if z.startswith("|") and not z.startswith(("| Anlass", "|---"))]
if len(seite_zeilen) != len(zeilen):
    fehler.append(f"Seite hat {len(seite_zeilen)} Zeilen, das Modul {len(zeilen)}")
for name, z in zip(zeilen, seite_zeilen):
    if len(z) != 6:
        fehler.append(f"{name}: {len(z)} Zellen")
        continue
    soll = frist(*dauer[name])
    if name in zusatz_art:
        art, d = zusatz_art[name]
        soll += (f" + {frist(*d)}" if art == "danach" else f", höchstens {frist(*d)}")
    for spalte, ist, erwartet in (("Dauer", z[1], soll), ("Ab wann", z[2], AB_WANN[beginn[name]]), ("Freie Tage", z[3], FREI[frei[name]])):
        if ist != erwartet:
            fehler.append(f"{name}: „{spalte}“ {ist!r} statt {erwartet!r}")
    if f"[{STELLE[name]}]" not in z[5] or "ris.bka.gv.at" not in z[5]:
        fehler.append(f"{name}: RIS-Link auf {STELLE[name]} fehlt")
    pfade = re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", z[5])
    if not pfade:
        fehler.append(f"{name}: Link auf das Modell fehlt")
    fehler += [f"{name}: {p} gibt es nicht" for p in pfade if not (ROOT / p).is_file()]


def daten(text: str) -> set[tuple]:
    return {(int(j) if j else None, MONATE.index(m) + 1, int(t))
            for t, m, j in re.findall(r"(\d+)\. (" + "|".join(MONATE) + r")(?: (\d{4}))?", text)}


beispiele = {n: [(int(a), int(b), int(c)), (int(d), int(e), int(f))] for n, a, b, c, d, e, f in re.findall(
    r"\| \.(\w+) => \(⟨(\d+), (\d+), (\d+)⟩, ⟨(\d+), (\d+), (\d+)⟩\)", MODUL)}
for name, titel in BEREICH.items():
    teil = SEITE[SEITE.index(f"## {titel}\n"):]
    teil = teil[:teil.find("\n## ", 3)] if teil.find("\n## ", 3) > 0 else teil
    if "**Beispiel:**" not in teil:
        fehler.append(f"{name}: Beispiel fehlt")
        continue
    text = " ".join(teil[teil.index("**Beispiel:**"):].split("\n\n")[0].split())
    satz = abschnitt(f"theorem beispiel_{name} ", "decide +kernel")
    literale = {(int(j), int(m), int(t)) for j, m, t in re.findall(r"(?:tagNr |⟨)(\d{4}),? (\d+),? (\d+)", satz)}
    erlaubt = set(beispiele[name]) | literale | ZUSAETZLICH.get(name, set())
    ist = daten(text)
    ohne_jahr = {(m, t) for _, m, t in erlaubt}
    fremd = {d for d in ist if (d[0] is not None and d not in erlaubt) or (d[0] is None and d[1:] not in ohne_jahr)}
    if fremd:
        fehler.append(f"{name}: Daten im Beispiel ohne Satz: {sorted(fremd, key=str)}")
    for j, m, t in beispiele[name]:
        if not any(d[1:] == (m, t) and d[0] in (j, None) for d in ist):
            fehler.append(f"{name}: Das Beispiel nennt den {t}. {MONATE[m - 1]} {j} nicht")

for slug in re.findall(r"\]\(fragen/([\w-]+)\.html", SEITE):
    titel = []
    for datei in (ROOT / "AustrianLawLean/Fragen").glob("*.lean"):
        kopf = re.search(r"^# (?:Fragen:\s*)?(.+)$", datei.read_text(encoding="utf-8"), re.M)
        t = kopf.group(1).strip().lower() if kopf else datei.stem.lower()
        for a, b in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
            t = t.replace(a, b)
        titel.append(re.sub(r"[^a-z0-9]+", "-", t).strip("-"))
    if slug not in titel:
        fehler.append(f"Link auf fragen/{slug}.html: keine Fragen-Datei mit diesem Titel")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(seite_zeilen)} Zeilen und {len(BEREICH)} Beispiele stimmen mit dem Modul überein")
