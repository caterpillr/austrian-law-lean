"""Daten der Seite „Körperschaften und Gesellschaften“ (site/koerperschaften.json): Gruppen, Laden, Summen.
Ohne Fremdpakete, damit verify/koerperschaften_gate.py ohne die Pakete der Webseite läuft."""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Reihenfolge der Seite; site/build.py und verify/koerperschaften_gate.py benutzen diese Liste. Gruppe → Satz unter der Überschrift.
KOERPER_GRUPPEN = {
    "Körperschaften öffentlichen Rechts": "",
    "Anstalten und andere juristische Personen öffentlichen Rechts": "",
    "Stiftungen und Fonds": "",
    "Gesellschaften, die das Gesetz errichtet": "GmbHs und Aktiengesellschaften sind Privatrecht und kein öffentliches Recht, "
        "umgangssprachlich sind sie aber mitgemeint. Hier stehen nur Gesellschaften, die ein Gesetz selbst errichtet, umwandelt "
        "oder deren Gründung es anordnet, nicht jede staatliche Beteiligung. Eine Ausnahme vom Privatrecht ist die Spanische "
        "Hofreitschule: Ihr Gesetz nennt sie eine „Gesellschaft öffentlichen Rechts“, als einzige Bestimmung im RIS mit dieser Wendung.",
    "Gesellschaften, zu deren Gründung das Gesetz ermächtigt": "Hier erlaubt das Gesetz die Gründung, ordnet sie aber nicht an.",
}


def koerper_laden() -> list[dict]:
    return json.loads((ROOT / "site" / "koerperschaften.json").read_text(encoding="utf-8"))


def koerper_zahl(n: int) -> str:
    return f"{n:,}".replace(",", " ")


def koerper_summen(zeilen: list[dict]) -> tuple[int, int, int]:
    """(Arten, Einrichtungen mit bekannter Zahl, Arten ohne Zahl)."""
    return (len(zeilen), sum(z["anzahl"] or 0 for z in zeilen), sum(1 for z in zeilen if z["anzahl"] is None))


def koerper_ist_mindestens(zeilen: list[dict]) -> bool:
    """Ist die Summe nur eine Untergrenze? Ja, sobald eine Zahl unvollständig sein kann oder fehlt."""
    return any(z.get("mindestens") or z["anzahl"] is None for z in zeilen)


def link_zahlen(zeilen: list[dict], z: dict) -> tuple[int, int, int]:
    """Zeilen mit Lean-Link, nur mit Link auf unsere Gesetzesseite, ohne beides."""
    lean = gesetz = 0
    for zeile in zeilen:
        a, b = ziele(zeile, z)
        lean += bool(a)
        gesetz += bool(b)
    return lean, gesetz, len(zeilen) - lean - gesetz


def pruefe_links(zeilen: list[dict], z: dict, root: Path = ROOT) -> list[str]:
    """Jeder abgeleitete interne Link hat ein Ziel: die Lean-Datei bzw. eine Gesetzesseite."""
    seiten = {href for href, _ in z["seiten"].values()}
    fehler = []
    for zeile in zeilen:
        lean, gesetz = ziele(zeile, z)
        for href, _ in lean:
            if not (href.startswith("docs/") and (root / (href[len("docs/"):].removesuffix(".html") + ".lean")).is_file()):
                fehler.append(f"{zeile['typ']}: Lean-Link ohne Ziel: {href}")
        for href, _ in gesetz:
            if href not in seiten:
                fehler.append(f"{zeile['typ']}: Gesetzesseite fehlt: {href}")
    return fehler


# --- Links zum Code und zu unseren Gesetzesseiten (abgeleitet, nie in der JSON) -------------------------

HOECHSTENS = 2  # Links je Zeile und Art


def zuordnung(root: Path = ROOT) -> dict:
    """Aus `stand/` und den Gliederungen der Gesetzesseiten: erfasste Bestimmungen (Dokumentnummer → Lean-Dateien),
    Dokumentnummer → Gesetz, Gesetz → Seite und die Gesetze mit mindestens einer erfassten Bestimmung."""
    import gesetze_gliederung as gg
    import gesetze_seite
    import stand_daten
    verz = root / "site" / "gesetze"
    bestimmungen: dict[str, list[str]] = {}
    erfasste_gesetze: set[tuple[str, str]] = set()
    for n in stand_daten.laden(root)["normen"]:
        if n.get("dokumentnummer") and gesetze_seite.erfasst_ist(n):
            bestimmungen[n["dokumentnummer"]] = n["dateien"]
            erfasste_gesetze.add((n.get("land") or "Bund", n["gesetzesnummer"]))
    gesetz_von: dict[str, tuple[str, str]] = {}
    seiten: dict[tuple[str, str], tuple[str, str]] = {}
    for g in gg.gesetze_liste(verz / "liste.json") + gg.land_liste(verz):
        schluessel = (g.get("land") or "Bund", g["gesetzesnummer"])
        if not gg.datei_pfad(g["kurz"], verz, g.get("land")).exists():
            continue
        seiten[schluessel] = (f"gesetze/{gesetze_seite.gesetz_seitenname(g['kurz'], g.get('land'))}.html", g["kurz"])
        for d in gg.laden(g["kurz"], verz, g.get("land"))["eintraege"]:
            gesetz_von[d["nor"]] = schluessel
    return {"bestimmungen": bestimmungen, "gesetz_von": gesetz_von, "seiten": seiten, "erfasst": erfasste_gesetze}


def ziele(zeile: dict, z: dict) -> tuple[list[tuple[str, str]], list[tuple[str, str]]]:
    """(Links „Lean“ auf Module, die eine genannte Bestimmung erfassen; sonst Links auf unsere Seite des Gesetzes, wenn
    daraus etwas erfasst ist). Je Eintrag (Ziel, Name)."""
    import gesetze_seite
    fundstellen = [zeile] + zeile.get("weitere", [])
    module: dict[str, str] = {}
    for x in fundstellen:
        for link in gesetze_seite.module_daten(z["bestimmungen"].get(x["dok"], []))["links"]:
            module.setdefault(link["href"], link["name"])
    if module:
        return list(module.items())[:HOECHSTENS], []
    gesetze: dict[str, str] = {}
    for x in fundstellen:
        schluessel = z["gesetz_von"].get(x["dok"])
        if schluessel in z["erfasst"] and schluessel in z["seiten"]:
            href, kurz = z["seiten"][schluessel]
            gesetze.setdefault(href, kurz)
    return [], list(gesetze.items())[:HOECHSTENS]
