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
