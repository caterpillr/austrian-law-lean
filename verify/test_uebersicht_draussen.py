#!/usr/bin/env python3
"""Die Zellen der Seiten site/zelten.md, site/baeume-faellen.md, site/laerm.md und site/betteln.md gegen die Sätze des Moduls `Draussen/Uebersicht.lean`
(wie verboten, Auto, Erlaubnis, wer schützt, Ersatz, was beim Betteln verboten ist, Gemeindeverordnungen), die Wiener Schwelle
gegen `WrBaumSchG/Draussen.lean` samt Bild, die RIS-Adressen aller Diagramme und je Zeile und Seitenrest gegen die hier
festgehaltene Prüfsumme (samt Spaltenköpfen, Links und Zahlen). Die Prüfsummen ändert man nach neuem Lesen am RIS."""
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITEN = {n: (ROOT / f"site/{n}.md").read_text(encoding="utf-8") for n in ("zelten", "baeume-faellen", "laerm", "betteln")}
MODUL = (ROOT / "AustrianLawLean/Draussen/Uebersicht.lean").read_text(encoding="utf-8")

LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
KOEPFE = {"zelten": ["| Land | Zelt |"], "baeume-faellen": ["| Land | Wann ein Baum"],
          "laerm": ["| Land | Grundregel"], "betteln": ["| Land | Still betteln"]}

# SHA-256 (10 Stellen) je Zeile: Wald und neun Länder, dann drei Tabellen zu neun Ländern, in Seitenreihenfolge.
SOLL_ZEILEN: list[str] = [
    "14df22033d", "642d9cc3c9", "682c1a3e0d", "41e9862f2f", "9b68ad9fa3", "8852852f7a", "0b74c50bb4", "2c0be850ea", "07dae6bf30",
    "ee0a3c749e", "b89b1f8d87", "accea83f92", "793aefb80c", "4a6e460d57", "b7929233c6", "575b105353", "7d1e6f0ffb", "15e4009b39",
    "74fc0aae28", "1956dbb299", "c48336ba93", "ee62e2a968", "866cdc47aa", "aeccf12fd4", "2c0d68ecc9", "df72f5622b", "84a334aa43",
    "2c90127ab9", "6dede3fba2", "142c499f0c", "96c7fbfa74", "1a21aeb760", "4fd8c11bbf", "2eea4ba04b", "8b13562152", "8754bdd1ca",
    "514c1f6448",
]
SOLL_REST = {"zelten": "7faba6312d", "baeume-faellen": "82e43c9056", "laerm": "aa715ab8d5", "betteln": "05942b9cf9"}

fehler: list[str] = []


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


def liste(name: str) -> str:
    """Die rechte Seite des Satzes `theorem name : … = [ … ] := by`."""
    start = MODUL.index(f"theorem {name} ")
    rumpf = MODUL[start:MODUL.index(":= by", start)]
    return rumpf[rumpf.index("=\n") + 1:].strip() if "=\n" in rumpf else rumpf


def werte(name: str) -> list[str]:
    return re.findall(r"\.(\w+)", liste(name))


def gruppen(name: str) -> list[list[str]]:
    innen = liste(name).strip()[1:-1]
    return [re.findall(r"\.(\w+)", g) for g in re.findall(r"\[([^\]]*)\]", innen)]


zelt = werte("zelt_tabelle")
wohnmobil = werte("wohnmobil_tabelle")
zustimmung = werte("zustimmung_tabelle")
auto = werte("auto_tabelle")
baum = gruppen("baum_tabelle")
ersatz = werte("ersatz_tabelle")
verboten = gruppen("betteln_verboten_tabelle")
offen = gruppen("betteln_offen_tabelle")
gemeinde_laerm = re.findall(r"true|false", liste("laerm_gemeinde_tabelle"))
gemeinde_bettel = re.findall(r"true|false", liste("betteln_gemeinde_tabelle"))
for name, l in [("zelt", zelt), ("wohnmobil", wohnmobil), ("zustimmung", zustimmung), ("auto", auto), ("baum", baum),
                ("ersatz", ersatz), ("verboten", verboten), ("offen", offen), ("gemeinde_laerm", gemeinde_laerm),
                ("gemeinde_bettel", gemeinde_bettel)]:
    if len(l) != 9:
        fehler.append(f"Satz {name}: {len(l)} Werte statt 9")

WER = {"behoerdeNaturdenkmal": "Naturdenkmal", "gemeindeBescheid": "Gemeinde",
       "gemeinderatVerordnung": "Verordnung des Gemeinderats", "stadtSalzburg": "Stadt Salzburg",
       "gemeindeVerordnung": "Gemeinde", "gesetz": "Stammumfang"}
AUTO = {"nichtGenannt": "Nicht ausdrücklich genannt", "erfasst": "Erfasst", "verbotenOeffentlich": "Verboten auf öffentlichem Grund"}
ERSATZ = {"nichtGenannt": "Ersatz dort nicht genannt", "verordnungLegtFest": "Die Verordnung legt fest",
          "verordnungKannPflanzungOderAbgabe": "Ersatzpflanzung oder Abgabe",
          "bescheidPflanzungOderZahlung": "Ersatzpflanzung oder Zahlung", "gesetzStaffel": "15 cm"}
MERKMAL = {"aufdringlich": "aufdringlich oder aggressiv", "gewerbsmaessig": "gewerbsmäßig", "gruppe": "in organisierter Gruppe",
           "kind": "mit Kind unter 14", "tier": "mit Tier", "hausZuHaus": "von Haus zu Haus"}

schwelle = re.search(r"def schwelleCm : Nat := (\d+)", (ROOT / "AustrianLawLean/WrBaumSchG/Draussen.lean").read_text(encoding="utf-8"))
schwelle = schwelle.group(1) if schwelle else ""


def tabellen(name: str) -> tuple[list[list[str]], str]:
    zeilen, rest, drin = [], [], False
    for z in SEITEN[name].splitlines():
        if any(z.startswith(k) for k in KOEPFE[name]):
            zeilen.append([])
            drin = True
            rest.append(z)
        elif drin and z.startswith("|"):
            if z.startswith("|---"):
                rest.append(z)
            else:
                zeilen[-1].append(z)
        else:
            drin = False
            rest.append(z)
    return zeilen, "\n".join(rest)


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


seiten = {n: tabellen(n) for n in SEITEN}
for n, (tab, _) in seiten.items():
    if len(tab) != len(KOEPFE[n]):
        fehler.append(f"{n}: {len(tab)} Tabellen statt {len(KOEPFE[n])}")
if not fehler:
    tab = seiten["zelten"][0] + seiten["baeume-faellen"][0] + seiten["laerm"][0] + seiten["betteln"][0]
    if [zellen(z)[0] for z in tab[0]] != ["Wald (ganz Österreich)"] + LAENDER:
        fehler.append("Zelttabelle: Zeilen stimmen nicht")
    for i in (1, 2, 3):
        if [zellen(z)[0] for z in tab[i]] != LAENDER:
            fehler.append(f"Tabelle {i + 1}: Länder stimmen nicht")

if not fehler:
    for n, z in enumerate(tab[0][1:]):
        c = zellen(z)
        for spalte, lage in ((1, zelt[n]), (2, wohnmobil[n])):
            if c[spalte].startswith("Verboten") != (lage == "gesetzVerboten") or (
                    lage == "gemeinde" and not c[spalte].startswith("Nur verboten, wenn die Gemeinde")):
                fehler.append(f"{c[0]}: {c[spalte]!r} passt nicht zu {lage}")
        if not c[3].startswith(AUTO[auto[n]]):
            fehler.append(f"{c[0]}: Auto {c[3]!r} passt nicht zu {auto[n]}")
        hilft = c[4].startswith("Erlaubnis hilft")
        unklar = c[4].startswith("Die Verordnung muss")
        if hilft != (zustimmung[n] == "nein") or unklar != (zustimmung[n] == "offen"):
            fehler.append(f"{c[0]}: Erlaubnis {c[4]!r} passt nicht zu {zustimmung[n]}")
    for n, z in enumerate(tab[1]):
        c = zellen(z)
        for wer in baum[n]:
            if WER[wer] not in c[1]:
                fehler.append(f"{c[0]}: {c[1]!r} nennt {wer} nicht")
        if ERSATZ[ersatz[n]] not in c[2]:
            fehler.append(f"{c[0]}: Ersatz {c[2]!r} passt nicht zu {ersatz[n]}")
        if c[0] == "Wien" and f"Ab {schwelle} cm" not in c[1]:
            fehler.append(f"Wien: Schwelle {c[1]!r} passt nicht zum Modul ({schwelle})")
    for n, z in enumerate(tab[2]):
        c = zellen(z)
        if c[1] != "Verboten, wenn ungebührlich und störend":
            fehler.append(f"{c[0]}: Grundregel {c[1]!r}")
        if c[3].startswith("Ja") != (gemeinde_laerm[n] == "true"):
            fehler.append(f"{c[0]}: Gemeinde Lärm {c[3]!r} passt nicht zum Modul ({gemeinde_laerm[n]})")
    for n, z in enumerate(tab[3]):
        c = zellen(z)
        liste_text = c[2].replace("gewerbsmäßig oder in Gruppe nur, wenn nicht still", "").split(". ")[0].split("Offen:")[0]
        for m, text in MERKMAL.items():
            auch = {"kind": "kindAktiv", "tier": "tierFuerErtrag"}.get(m, m)
            if (text in liste_text) != (m in verboten[n] or auch in verboten[n]):
                fehler.append(f"{c[0]}: {m} in {liste_text!r} passt nicht zum Modul")
        if ("wenn es aktiv mitwirkt" in liste_text or "mit Kind unter 14" in liste_text) != ("kindAktiv" in verboten[n]):
            fehler.append(f"{c[0]}: Kind {liste_text!r}")
        if ("wenn es aktiv mitwirkt" in liste_text) != ("kindAktiv" in verboten[n] and "kind" not in verboten[n]):
            fehler.append(f"{c[0]}: aktive Mitwirkung {liste_text!r}")
        if ("um den Ertrag zu steigern" in liste_text) != ("tierFuerErtrag" in verboten[n] and "tier" not in verboten[n]):
            fehler.append(f"{c[0]}: Tier {liste_text!r}")
        if bool(offen[n]) != ("Offen:" in c[2]) or any(MERKMAL[m] not in c[2].split("Offen:")[-1] for m in offen[n]):
            fehler.append(f"{c[0]}: offene Merkmale {c[2]!r}")
        if (c[3] == "Ja") != (gemeinde_bettel[n] == "true"):
            fehler.append(f"{c[0]}: Gemeinde Betteln {c[3]!r}")
        if not c[1].startswith("Ja"):
            fehler.append(f"{c[0]}: stilles Betteln {c[1]!r}")
        if "gewerbsmaessig" in verboten[n] and "gewerbsmäßig" not in c[1]:
            fehler.append(f"{c[0]}: stilles Betteln ohne Einschränkung gewerbsmäßig {c[1]!r}")
        if "gruppe" in verboten[n] and "Gruppe" not in c[1]:
            fehler.append(f"{c[0]}: stilles Betteln ohne Einschränkung Gruppe {c[1]!r}")

# Die Lärmwerte der Seite (§ 24c Bgld. HK-VO) gegen die Tabelle des Moduls `BgldHKV/Laerm.lean` (Zehntel-dB).
werte_modul = (ROOT / "AustrianLawLean/BgldHKV/Laerm.lean").read_text(encoding="utf-8")
for seitenname, art in (("Bauland-Wohngebiet", "wohngebiet"), ("Gemischtes Baugebiet, Erholung und Tourismus", "gemischtOderTourismus"),
                        ("Dorfgebiet, Grünland-Kellerzone", "dorfOderKellerzone")):
    soll = [int(re.search(rf"\| \.{art}, \.{z} => (\d+)", werte_modul).group(1)) // 10 for z in ("tag", "abend", "nacht")]
    if f"| {seitenname} | " + " | ".join(f"{w} dB" for w in soll) + " |" not in SEITEN["laerm"]:
        fehler.append(f"laerm: Werte für {seitenname} passen nicht zum Modul ({soll})")

stand = set()
for f in (ROOT / "stand").glob("*.json"):
    for n in json.loads(f.read_text(encoding="utf-8")).get("normen", []):
        stand.add(n["dokumentnummer"])
        stand.update(n.get("historisch", []))
        stand.update(n.get("bekannt", []))
for name, text in SEITEN.items():
    for dok in re.findall(r"Dokumente/(?:Landesnormen|Bundesnormen)/([A-Z]{3}\d+)", text):
        if dok not in stand:
            fehler.append(f"{name}: {dok} nicht im Rechtsstand")
    for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", text):
        if not (ROOT / p).is_file():
            fehler.append(f"{name}: {p} gibt es nicht")
if "(zelten.html)" not in SEITEN["betteln"]:
    fehler.append("betteln: Verweis auf zelten.html fehlt")

# Die persönliche Anzeige in der Burgenland-Zelle hängt an der Konstante des Moduls.
anzeige = "def gemeindeKannAnzeigeVerlangen : Bool := true" in (ROOT / "AustrianLawLean/BgldLSG/Draussen.lean").read_text(encoding="utf-8")
if anzeige != ("persönliche Anzeige" in SEITEN["betteln"]):
    fehler.append("betteln: persönliche Anzeige passt nicht zu BgldLSG.gemeindeKannAnzeigeVerlangen")

# RIS-Adressen in allen Diagrammen: Landesnormen (L…) und Bundesnormen (NOR…) nicht vertauscht.
for f in sorted((ROOT / "site/dot").glob("*.dot")):
    for anwendung, dok in re.findall(r"Dokumente/(Landesnormen|Bundesnormen)/([A-Z]{3}\d+)", f.read_text(encoding="utf-8")):
        if dok.startswith("L") != (anwendung == "Landesnormen"):
            fehler.append(f"{f.name}: {dok} unter {anwendung}")
for endung in ("dot", "svg"):
    bild = (ROOT / f"site/dot/baum-faellen.{endung}").read_text(encoding="utf-8")
    if f"Ab {schwelle} cm Umfang" not in bild:
        fehler.append(f"baum-faellen.{endung}: Schwelle {schwelle} cm fehlt")

ist = [pruefsumme(z) for tab, _ in seiten.values() for t in tab for z in t]
if "--summen" in sys.argv:
    print(ist)
    print({n: pruefsumme(r) for n, (_, r) in seiten.items()})
    sys.exit(0)
if len(ist) != len(SOLL_ZEILEN):
    fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
namen = [f"{n}, Tabelle {i + 1}, Zeile {j + 1}" for n, (tab, _) in seiten.items() for i, t in enumerate(tab) for j, _ in enumerate(t)]
fehler += [f"{n}: Zeile geändert" for n, a, b in zip(namen, ist, SOLL_ZEILEN) if a != b]
for n, (_, r) in seiten.items():
    if pruefsumme(r) != SOLL_REST[n]:
        fehler.append(f"{n}: Text außerhalb der Tabellen geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein")
