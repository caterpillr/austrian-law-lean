#!/usr/bin/env python3
"""Die Zellen der Seite site/meldepflichten.md gegen das Lean-Modul `Meldepflichten/Uebersicht.lean` (Fristen der Zeilen) und
gegen die hier festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen. `--summen` druckt neue Prüfsummen."""
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/meldepflichten.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Meldepflichten/Uebersicht.lean").read_text(encoding="utf-8")
KOPF = "| Was ist passiert | Wem melden | Bis wann | Wer muss | Gesetz und Modell |"
ABSCHNITTE = ["Umzug", "Kind", "Heirat, Scheidung, Name", "Arbeit und Krankheit", "Änderungen bei Leistungen", "Todesfall",
              "Fund, Schenkung, Verlust"]
ZEILEN_JE_ABSCHNITT = [8, 8, 7, 6, 6, 5, 7]

# (Abschnitt, Zeile in diesem Abschnitt ab 1) → (Satz des Moduls, was er enthalten muss, was in „Bis wann“ stehen muss).
# Zeilen ohne Eintrag stützen sich nur auf den RIS-Verweis (siehe SOLL_NUR_RIS).
AUS_MODUL = {
    (0, 1): ("umzug_anmelden", "(10 + 3) = .rechtzeitig", "innerhalb von drei Tagen"),
    (0, 2): ("umzug_abmelden", "(10 - 3) = true", "drei Tage davor bis drei Tage danach"),
    (0, 3): ("umzug_unterkunftgeber", ".tage 14", "binnen 14 Tagen"),
    (0, 4): ("umzug_auto", ".anzeigen (.wochen 1)", "binnen einer Woche"),
    (0, 5): ("umzug_auto", "true false = .abmelden", "Eine Frist nennt die Bestimmung nicht"),
    (0, 6): ("umzug_orf", "some .unverzueglich", "unverzüglich"),
    (0, 7): ("umzug_ams", "tagNr 2026 12 14", "spätestens eine Woche"),
    (0, 8): ("umzug_versicherung", ".wochen 2", "binnen zwei Wochen"),
    (1, 1): ("kind_anzeige", "100 + 7", "eine Woche nach der Geburt"),
    (1, 2): ("kind_vornamen", "= 40", "40 Tagen"),
    (1, 3): ("kind_meldezettel", "(10 + 3) = .rechtzeitig", "innerhalb von drei Tagen"),
    (1, 4): ("kind_familienbeihilfe", "100 - 60", "fünf Jahre"),
    (1, 5): ("kind_kbg", "ersterTag 182 = 0", "182 Tage"),
    (1, 6): ("kind_familienzeit", "antragRechtzeitig 122 = false", "121 Tagen"),
    (1, 7): ("kind_papamonat", ".monate 3", "drei Monate"),
    (1, 8): ("kind_karenz", ".wochen 8", "acht Wochen nach der Geburt"),
    (2, 1): ("heirat_melderegister", "false = none", "Sie melden nichts"),
    (2, 2): ("heirat_melderegister", "some (.monate 1)", "binnen eines Monats"),
    (2, 3): ("heirat_auto", ".anzeigen (.wochen 1)", "binnen einer Woche"),
    (2, 4): ("heirat_reisepass", "eintragungUnrichtig := true", "zu entziehen"),
    (2, 5): ("familienbeihilfe_meldefrist", "tagNr 2026 12 4", "binnen eines Monats"),
    (2, 6): ("heirat_pension", ".wochen 2", "binnen zwei Wochen"),
    (2, 7): ("verlust_unverzueglich", "NAG.Meldungen.verlustFrist = .unverzueglich", "unverzüglich"),
    (3, 1): ("arbeit_krankmeldung", "entgeltTageNachSaeumnis 10 3 = 7", "Säumnis"),
    (3, 2): ("arbeit_schwanger", ".unverzueglich", "bekannt ist"),
    (3, 3): ("arbeit_achtwochen", "⟨2026, 12, 20⟩ = true", "vierten Woche"),
    (3, 4): ("arbeit_zuverdienst", "false .ja = .nein", "unverzüglich"),
    (3, 5): ("arbeit_aenderung", "tagNr 2026 12 14", "binnen einer Woche"),
    (3, 6): ("arbeit_ausland", "false .ja", "bis zu drei Monate"),
    (4, 1): ("familienbeihilfe_meldefrist", "tagNr 2026 12 4", "binnen eines Monats"),
    (4, 2): ("leistungen_kbg", "+ 14) .ja = .ja", "zwei Wochen nach dem Ereignis"),
    (4, 3): ("leistungen_pflegegeld", "tagNr 2026 12 30", "binnen vier Wochen"),
    (4, 4): ("leistungen_pension", ".tage 7", "binnen sieben Tagen"),
    (4, 5): ("leistungen_ausgleichszulage", "true = .tage 7", "binnen zwei Wochen"),
    (4, 6): ("leistungen_studienbeihilfe", ".wochen 2", "binnen zwei Wochen"),
    (5, 1): ("tod_anzeige", "werktagMoFr", "folgenden Werktag"),
    (5, 4): ("tod_waffen", "some .unverzueglich", "unverzüglich"),
    (5, 5): ("tod_kind", "+ 31)", "31 Tagen"),
    (6, 1): ("fund_anzeige", "1001 false false = true", "10 Euro"),
    (6, 2): ("fund_schenkung", "5000000", "drei Monaten"),
    (6, 3): ("verlust_unverzueglich", "FSG.Meldungen.verlustFrist = .unverzueglich", "höchstens acht Wochen"),
    (6, 4): ("verlust_unverzueglich", "KFG.Meldungen.verlustFrist = .unverzueglich", "unverzüglich"),
    (6, 5): ("verlust_unverzueglich", "wiederfindenFrist", "unverzüglich"),
    (6, 6): ("verlust_unverzueglich", "NAG.Meldungen.verlustFrist", "unverzüglich"),
    (6, 7): ("verlust_unverzueglich", "WaffG.Meldungen.verlustFrist", "unverzüglich"),
}
# Zeilen ohne Satz im Übersichtsmodul: nur der RIS-Verweis, ohne Modell.
SOLL_NUR_RIS = {(5, 2), (5, 3)}

# SHA-256 (10 Stellen) je Tabellenzeile in Seitenreihenfolge. Wer eine Zeile ändert, ändert sie hier mit (nach neuem Lesen).
SOLL_ZEILEN: list[str] = ["d904e5c57b", "2ec30970c0", "10f0c0ccf7", "8bea96d7f5", "341e1a0c5c", "c7082c88a2", "2c010ded7d", "d4bfe4b3d4", "bdc849ad14", "d9f0a6b8a4", "5cc1e9a8a7", "f77ffdef50", "ccbaf2c520", "33842a4fb4", "5d91495822", "c8a8c1ca2a", "9624c0f7f0", "9e6a22ab77", "73f4e72d7c", "78483890fc", "9d7081eb29", "8b8db2ffe5", "1b3999015a", "00a8e8fb8a", "3861d8ac55", "421a387b26", "2920f6722e", "a4459ce322", "10ae3ca926", "0e4c290c99", "fc3de43a79", "489e6043dd", "af1c8fb631", "6d958b8a55", "fb8896051d", "2803ff97b1", "63c56956b0", "ac82670ef5", "3e038eaf50", "5015f26262", "d7a7ac5b10", "04020538bb", "f7209b109b", "a1a9580a6f", "d4473397a4", "d19052a904", "9be5d20e11"]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Hinweise, Verweise, Zahlen).
SOLL_REST = "3ff00c4fc3"


def summe(s: str) -> str:
    return hashlib.sha256(s.encode("utf-8")).hexdigest()[:10]


def abschnitte() -> list[tuple[str, list[str]]]:
    aus = []
    for block in re.split(r"^## ", SEITE, flags=re.M)[1:]:
        titel, rest = block.split("\n", 1)
        aus.append((titel, [z for z in rest.split("\n") if z.startswith("|")]))
    return aus


def main() -> None:
    fehler: list[str] = []
    abs_ = abschnitte()
    if [t for t, _ in abs_] != ABSCHNITTE:
        fehler.append(f"Abschnitte: {[t for t, _ in abs_]}")
    zeilen: list[tuple[int, int, str]] = []
    for i, (titel, tz) in enumerate(abs_):
        if tz[:2] != [KOPF, "|---|---|---|---|---|"]:
            fehler.append(f"{titel}: Spaltenköpfe geändert")
        if i < len(ZEILEN_JE_ABSCHNITT) and len(tz) - 2 != ZEILEN_JE_ABSCHNITT[i]:
            fehler.append(f"{titel}: {len(tz) - 2} Zeilen statt {ZEILEN_JE_ABSCHNITT[i]}")
        zeilen += [(i, n, z) for n, z in enumerate(tz[2:], 1)]
    rest = "\n".join(z for z in SEITE.split("\n") if not z.startswith("|"))
    if "--summen" in sys.argv:
        print([summe(z) for _, _, z in zeilen])
        print(summe(rest))
        return
    if [summe(z) for _, _, z in zeilen] != SOLL_ZEILEN:
        neu = [summe(z) for _, _, z in zeilen]
        ab = [f"{ABSCHNITTE[a]} Zeile {n}" for k, (a, n, _) in enumerate(zeilen) if k >= len(SOLL_ZEILEN) or SOLL_ZEILEN[k] != neu[k]]
        fehler.append(f"Tabellenzeilen geändert: {ab[:6]} (Anzahl {len(neu)} statt {len(SOLL_ZEILEN)})")
    if summe(rest) != SOLL_REST:
        fehler.append("Text außerhalb der Tabellen geändert")

    for a, n, z in zeilen:
        zellen = [c.strip() for c in z.strip("|").split(" | ")]
        if len(zellen) != 5:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: {len(zellen)} Zellen")
            continue
        _, _, wann, _, gesetz = zellen
        satz = AUS_MODUL.get((a, n))
        if satz is None:
            if (a, n) not in SOLL_NUR_RIS:
                fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: weder Satz noch als reine RIS-Zeile geführt")
            continue
        name, im_satz, im_text = satz
        m = re.search(rf"^theorem {name}\b.*?(?=^/--|^theorem|^/-!|^end )", MODUL, re.M | re.S)
        if not m or im_satz not in m.group(0):
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: Satz {name} enthält `{im_satz}` nicht")
        if im_text not in wann:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: „{im_text}“ fehlt in „Bis wann“")
        if "[Modell](" not in gesetz:
            fehler.append(f"{ABSCHNITTE[a]} Zeile {n}: kein Modell-Verweis")

    stand = {e["dokumentnummer"] for p in (ROOT / "stand").glob("*.json")
             for e in json.loads(p.read_text(encoding="utf-8")).get("normen", [])}
    for url, nor1, nor2 in re.findall(r"\((https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/(NOR\d+)/(NOR\d+)\.html)\)", SEITE):
        if nor1 != nor2 or nor1 not in stand:
            fehler.append(f"RIS-Adresse: {url} (nicht in stand/ oder Nummern verschieden)")
    for url in re.findall(r"\]\((https?://[^)]*)\)", SEITE):
        if not re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/NOR\d+/NOR\d+\.html", url):
            fehler.append(f"fremde oder unvollständige Adresse: {url}")
    for pfad in re.findall(r"\]\((AustrianLawLean/[^)]*)\)", SEITE):
        if not (ROOT / pfad).is_file():
            fehler.append(f"Modul fehlt: {pfad}")

    if fehler:
        print("\n".join(fehler))
        sys.exit(1)
    print(f"OK: meldepflichten.md, {len(zeilen)} Zeilen gegen Meldepflichten/Uebersicht.lean und Prüfsummen")


if __name__ == "__main__":
    main()
