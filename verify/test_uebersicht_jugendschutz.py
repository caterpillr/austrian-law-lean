#!/usr/bin/env python3
"""Die Zellen der Seite site/jugendschutz.md gegen das Lean-Modul `Jugendschutz/Uebersicht.lean` (Uhrzeiten, Jugendleitung,
Nikotinbeutel) und gegen die hier festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/jugendschutz.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Jugendschutz/Uebersicht.lean").read_text(encoding="utf-8")

LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
KENNUNG = {"Burgenland": "burgenland", "Kärnten": "kaernten", "Niederösterreich": "niederoesterreich", "Oberösterreich": "oberoesterreich",
           "Salzburg": "salzburg", "Steiermark": "steiermark", "Tirol": "tirol", "Vorarlberg": "vorarlberg", "Wien": "wien"}
KOEPFE = ["| Land | Unter 14 |", "| Land | Wer außer den Eltern", "| Land | Gasthaus ohne Begleitung |", "| Land | Bier, Wein |"]

# SHA-256 (10 Stellen) je Tabellenzeile: vier Tabellen mal neun Länder, in Seitenreihenfolge. Wer eine Zeile ändert, ändert
# sie hier mit (nach neuem Lesen am RIS).
SOLL_ZEILEN: list[str] = [
    "98af4286ef", "2028d53dd8", "3782cf9cd5", "64f8256a8a", "d290031ac9", "8ffc23c0c1", "7680e543b7", "65663b4cfd", "35cd191c4a",
    "2540716fc6", "ab4f6183ce", "38a05755ee", "688b3822d4", "9c7d516f0f", "9afb14a979", "d7b665d1d3", "8bf77c2766", "8a7d6f460b",
    "e93c0dd96d", "f73215ccd8", "7395c4f96a", "ef81e91e78", "abaad6558a", "04bf16929a", "68f2fb30ef", "f940a497bf", "733f9644b4",
    "165f15ae2a", "6a07a96179", "7ca53d22f7", "3ee092fbf4", "678bd485e6", "52df7f7133", "222e7489af", "8612c7eaa8", "4ea735e9cf",
]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Hinweise, Verweise, Zahlen).
SOLL_REST = "a813934cfa"

# Zellen, die nicht aus dem Modul folgen, wörtlich (nach neuem Lesen am RIS ändern; `--summen` erneuert sie nicht).
SOLL_LAENGER: dict[str, tuple[str, ...]] = {
    'Burgenland': ('von den Eltern beauftragte Erwachsene; Leitung einer Jugendorganisation', 'aus rechtfertigendem Grund, zum Beispiel Heimweg',),
    'Kärnten': ('von den Eltern beauftragte Erwachsene; für Kinder unter 14 ausnahmsweise und vorübergehend auch eine mindestens zwei Jahre ältere Person', 'aus triftigem Grund, nur an allgemein zugänglichen Orten',),
    'Niederösterreich': ('von den Eltern beauftragte Erwachsene; Leitung einer Jugendorganisation ab 18', 'aus rechtfertigendem Grund',),
    'Oberösterreich': ('Erwachsene durch Beruf, Eltern oder Gericht; von Eltern beauftragte brauchen meist eine schriftliche Zustimmung', 'keine Ausnahme genannt',),
    'Salzburg': ('von den Eltern oder beruflich beauftragte Erwachsene, die nicht daran verdienen', 'auf dem rechtzeitig begonnenen und ordentlich fortgesetzten Heimweg; ab 12 auch wegen Arbeit oder Ausbildung',),
    'Steiermark': ('von den Eltern oder beruflich beauftragte Erwachsene', 'kein allgemeiner Heimweg-Grund (siehe unten)',),
    'Tirol': ('von den Eltern beauftragte Erwachsene; Leitung einer Jugendorganisation ab 18', 'aus wichtigem Grund',),
    'Vorarlberg': ('von den Eltern beauftragte Erwachsene; ausgebildete Leitung einer Jugendorganisation ab 16 bei deren Veranstaltungen', 'aus triftigem Grund',),
    'Wien': ('von den Eltern beauftragte Erwachsene; Leitung einer Jugendorganisation', 'aus rechtfertigendem Grund, zum Beispiel Heimweg',),
}
SOLL_GASTHAUS: dict[str, tuple[str, ...]] = {
    'Burgenland': ('zu denselben Zeiten wie draußen', 'zu denselben Zeiten wie draußen',),
    'Kärnten': ('zu denselben Zeiten; ob ein triftiger Grund hier hilft, ist offen (das Gesetz nennt ihn nur für allgemein zugängliche Orte)', 'zu denselben Zeiten; der triftige Grund hilft hier nicht',),
    'Niederösterreich': ('zu denselben Zeiten wie draußen', 'zu denselben Zeiten wie draußen',),
    'Oberösterreich': ('zu denselben Zeiten wie draußen', 'zu denselben Zeiten wie draußen',),
    'Salzburg': ('unter 16 nicht zu den Sperrzeiten; der Heimweg zählt hier nicht', 'unter 16 zu den Zeiten wie draußen; manche Jugend- und Tanzveranstaltungen sind ausgenommen',),
    'Steiermark': ('zu denselben Zeiten wie draußen', 'zu denselben Zeiten wie draußen',),
    'Tirol': ('unter 14 nur aus wichtigem Grund (auch tagsüber); 14 und 15 bis 1 Uhr', 'Kinder bis 23 Uhr, mit Aufsichtsperson bis 24 Uhr; 14 und 15 allein bis 1 Uhr, begleitet ohne Uhrzeit',),
    'Vorarlberg': ('zu denselben Zeiten wie draußen', 'zu denselben Zeiten wie draußen; der Veranstalter kann zusätzlich ausschließen',),
    'Wien': ('zu denselben Zeiten wie draußen', 'zu denselben Zeiten wie draußen',),
}

# Jeder Satz außerhalb der Tabellen, der eine Zahl enthält. Nach dem Streichen dieser Sätze darf keine Ziffer übrig sein.
SOLL_ZAHLSAETZE = [
    'Unter 16 gibt es überall Ausgehzeiten, unter 18 überall Grenzen bei Alkohol und Tabak.',
    'Die Sperrzeiten enden um 5 Uhr früh; bei Tirols Gasthaus- und Veranstaltungsregeln und bei Salzburgs Kino und Theater nehmen wir das an (Modell).',
    '<div class="warnung"> <b>Inoffiziell, keine Rechtsauskunft.</b> Stand 25.',
    'Dezember 2026.',
    'Auch mit Eltern gilt eine Uhrzeit für Kinder bei Veranstaltungen in Tirol und in Salzburg für Kino und Theater (dort eine Stunde länger als allein; § 28 S.JG, Modell).',
    'Jugendliche, die vor 5 Uhr zum Betrieb oder zur Ausbildung unterwegs sein müssen, sind ebenfalls ausgenommen (§ 15 StJG, Modell).',
    '## Gasthaus und Veranstaltungen In Salzburg müssen Kinder bis 6 Jahre bei Veranstaltungen und im Kino und Theater immer begleitet sein, außer bei Kinderveranstaltungen ohne Film und Theater, die spätestens um 20 Uhr enden (§ 33 S.JG); die Ausnahme für Tanzveranstaltungen gilt ab 14 (Modell).',
    'In Tirol sind 14- und 15-Jährige auch bei Veranstaltungen von Schulen, Gemeinden, Kirchen und Jugendarbeit ohne Uhrzeit (§ 14 TJG).',
    'Wer in Salzburg allein ins Kino oder Theater geht, darf nur in Vorstellungen, die rechtzeitig enden: unter 12 bis 21 Uhr, mit 12 und 13 bis 23 Uhr, mit 14 und 15 bis 1 Uhr.',
    'In Begleitung ist es jeweils eine Stunde später (§ 28 S.JG).',
    'Nachtlokale und ähnliche Betriebe sind in mehreren Ländern auch mit Eltern verboten, etwa nach § 8 K-JSG, § 5 Oö.',
    'JSchG, § 16 NÖ JG und § 25 S.JG.',
    'Verkauft werden dürfen sie an unter 18-Jährige trotzdem nicht:',
    'Das verbietet der Bund seit 20.',
    'August 2026 (§ 2b TNRSG, Modell).',
    '**Mit 16 und 17 gibt es noch Grenzen beim Trinken:** in Kärnten weniger als 0,5 Promille (§ 12 K-JSG, Modell), in Salzburg keine offenkundige Berauschung (§ 36 S.JG), in der Steiermark keine wesentliche Beeinträchtigung (§ 18 StJG).',
    'In Vorarlberg darf an offensichtlich Betrunkene nichts ausgeschenkt werden (§ 16 Vbg.',
    'In Salzburg wird aber nicht bestraft, was nicht in der Öffentlichkeit geschieht, und Tabak ist für 16- und 17-Jährige auch draußen straffrei (§ 40 S.JG, Modell).',
    'In Vorarlberg liegt beim eigenen Trinken und Rauchen nur in der Öffentlichkeit eine Übertretung vor (§ 21 Vbg.',
    '* **Salzburg:** Unter 16 nicht ohne Aufsichtsperson in Beherbergungsbetrieben oder am Campingplatz. 14- und 15-Jährige dürfen, wenn aus Sicht des Jugendschutzes keine Bedenken bestehen (§ 26 S.JG, Modell).',
    '* **Tirol:** Unter 14 in Beherbergungsbetrieben nur mit Aufsichtsperson. 14- und 15-Jährige dürfen ohne sie bei Schule, Beruf, Ferialpraxis oder Reisen, wenn die Eltern zustimmen (§ 16 TJG, Modell).',
    'Zuständig für eine Verwaltungsübertretung ist die Behörde des Ortes, an dem sie begangen wird (§ 27 VStG).',
    '## Fragen dazu Zeltfest in Tirol, Zelten in Salzburg, Nikotinbeutel, Rauchen mit 16 · Ausgehzeiten · Unterschiede zwischen den Ländern',
]

fehler: list[str] = []


def abschnitt(anfang: str, ende: str) -> str:
    start = MODUL.index(anfang)
    return MODUL[start:MODUL.index(ende, start)]


def uhrzeit(text: str) -> str:
    """`Uhrzeit.um 0 0` (Mitternacht) heißt auf der Seite 24 Uhr."""
    return "24" if text == "0" else text


ende = {}
for muster, zeiten in re.findall(r"^  \| (\.\w+|_) => \((.+)\)$", abschnitt("def ausgehEnde", "/-- **Tabelle Ausgehzeiten"), re.M):
    ende[muster.lstrip(".")] = [uhrzeit(h) for h in re.findall(r"Uhrzeit\.um (\d+) 0", zeiten)]
leitung = {}
for muster, wert in re.findall(r"^  \| ((?:\.\w+[ |]*)+) => (some \d+|none)$", abschnitt("def jugendleitungAb", "theorem begleitung_jugendleitung"), re.M):
    for n in re.findall(r"\.(\w+)", muster):
        leitung[n] = None if wert == "none" else int(wert.split()[1])
m = re.search(r"\| ((?:\.\w+ \| )*\.\w+) => \.offen", abschnitt("theorem beutel_tabelle", ":= by\n"))
offen = set(re.findall(r"\.(\w+)", m[1]))


def tabellen() -> tuple[list[list[str]], str]:
    zeilen, rest, drin = [], [], False
    alle = SEITE.splitlines()
    for z in alle:
        if any(z.startswith(k) for k in KOEPFE):
            zeilen.append([])
            drin = True
            rest.append(z)
        elif drin and z.startswith("|"):
            if not z.startswith("|---"):
                zeilen[-1].append(z)
            else:
                rest.append(z)
        else:
            drin = False
            rest.append(z)
    return zeilen, "\n".join(rest)


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


tab, rest = tabellen()
if len(tab) != 4:
    fehler.append(f"{len(tab)} Tabellen statt 4")
for i, t in enumerate(tab):
    if [zellen(z)[0] for z in t] != LAENDER:
        fehler.append(f"Tabelle {i + 1}: Länder {[zellen(z)[0] for z in t]}")

if len(tab) == 4 and all(len(t) == 9 for t in tab):
    for z in tab[0]:
        c = zellen(z)
        k = KENNUNG.get(c[0])
        u12, u14, u16 = ende.get(k, ende["_"])
        soll = f"bis {u14} Uhr" if u12 == u14 else f"unter 12: bis {u12} Uhr; 12 und 13: bis {u14} Uhr"
        if c[1] != soll or c[2] != f"bis {u16} Uhr":
            fehler.append(f"{c[0]}: Ausgehzeit {c[1]!r}, {c[2]!r}; das Modul sagt {soll!r}, 'bis {u16} Uhr'")
        if c[3] not in ("keine Uhrzeit", "ohne Zeitgrenze"):
            fehler.append(f"{c[0]}: ab 16 {c[3]!r}")
    for z in tab[1]:
        c = zellen(z)
        k = KENNUNG.get(c[0])
        ab = leitung.get(k)
        if (c[1], c[2]) != SOLL_LAENGER[c[0]]:
            fehler.append(f"{c[0]}: Begleitung oder ‚Allein länger draußen‘ geändert")
        if ab == 0 and re.search(r"ab \d", c[1].split(";")[-1]):
            fehler.append(f"{c[0]}: Alter der Jugendleitung genannt, im Modul ohne Altersgrenze")
        nennt = "Jugendorganisation" in c[1]
        if nennt != (ab is not None):
            fehler.append(f"{c[0]}: Jugendorganisation auf der Seite {nennt}, im Modul ab {ab}")
        elif ab and f"ab {ab}" not in c[1].split(";")[-1]:
            fehler.append(f"{c[0]}: Alter der Jugendleitung {ab} fehlt")
    for z in tab[2]:
        c = zellen(z)
        if (c[1], c[2]) != SOLL_GASTHAUS[c[0]]:
            fehler.append(f"{c[0]}: Gasthaus oder Veranstaltung geändert")
    for z in tab[3]:
        c = zellen(z)
        k = KENNUNG.get(c[0])
        soll = ["ab 16", "ab 18", "ab 18", "offen" if k in offen else "ab 18"]
        if c[1:5] != soll:
            fehler.append(f"{c[0]}: Alkohol und Tabak {c[1:5]} statt {soll}")

fliess = re.sub(r"\s+", " ", re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", "\n".join(z for z in SEITE.splitlines() if not z.startswith("|"))))
for satz in SOLL_ZAHLSAETZE:
    if satz not in fliess:
        fehler.append(f"Zahlensatz fehlt: {satz[:80]!r}")
    fliess = fliess.replace(satz, "")
if rest_zahlen := re.findall(r"\d+", fliess):
    fehler.append(f"Zahlen außerhalb der geprüften Sätze: {rest_zahlen}")

for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
    if not (ROOT / p).is_file():
        fehler.append(f"{p} gibt es nicht")

ist = [pruefsumme(z) for t in tab for z in t]
if "--summen" in sys.argv:
    print(ist)
    print(pruefsumme(rest))
    sys.exit(0)
if len(ist) != len(SOLL_ZEILEN):
    fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
namen = [f"Tabelle {i + 1}, {land}" for i in range(4) for land in LAENDER]
fehler += [f"{n}: Zeile geändert" for n, a, b in zip(namen, ist, SOLL_ZEILEN) if a != b]
if pruefsumme(rest) != SOLL_REST:
    fehler.append("Text außerhalb der Tabellen geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein")
