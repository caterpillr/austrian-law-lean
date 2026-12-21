#!/usr/bin/env python3
"""Offline-Gate für das Richtlinienregister (konzepte/bmf-richtlinien.md, Abschnitt 5c).

Wird von `verify/check_sources.sh` aufgerufen (ohne Netzzugriff). Eigener Aufruf aus dem
Repo-Wurzelverzeichnis:

    python3 verify/richtlinien_gate.py                 prüfen (Exit 1 bei Fehlern)
    python3 verify/richtlinien_gate.py --aktualisieren Ratchet-Bestand senken (nur Senken; nie Erhöhen)
    python3 verify/richtlinien_gate.py --erzeugen      Ratchet-Datei einmalig anlegen (nur wenn sie fehlt)

Prüfungen (alle offline):
1. Gruppen (`quellen/richtlinien/gruppen.json`) und Register (`quellen/richtlinien/<gruppe>.json`):
   Pflichtfelder (`id`, `gruppe` in `gruppen.json`, `richtlinie`, `abgerufen` als ISO-Datum nicht in
   der Zukunft, `fassung.gilt_ab`, `hash`, `url` mit dem Host der Gruppe, `wortlaut` oder
   `wortlaut_ausschnitte`, `status`, `dateien` existieren). Optional `ueberholt` (Richtlinie hinkt dem
   Gesetz nach): `art` = `wert` (nur Zahl, Satz oder Betrag veraltet) oder `regel` (Regel selbst geändert),
   `norm`, `hinweis`, `geprueft` (ISO-Datum).
2. Alter und Status: Warnung (kein Fehler) ab 180 Tagen seit `abgerufen`; Fehler bei
   `status = geaendert` oder `entfallen`.
3. Fundstellen in Lean-Dateien ↔ Register: jede Fundstelle `<Kürzel> Rz <Nr>` in
   `AustrianLawLean/**/*.lean` (Kürzel aus dem Register und den bekannten BMF-Kürzeln) muss mit
   dieser Datei in `dateien` im Register stehen.
4. Ratchet (`verify/richtlinien_bestand.json`): ungeregistrierte Fundstellen im Altbestand dürfen
   nur sinken; neue Dateien dürfen keine ungeregistrierte Fundstelle haben.
5. `Stelle`-Werte in Lean (`def x : Richtlinie.Stelle where` mit `id`, `richtlinie`, `rz`, `fassung`,
   `abgerufen`, siehe `Grundlagen/Richtlinie.lean`): Register-Id muss existieren, Richtlinie, Randzahl,
   Fassung (`fassung.gilt_ab`) und Abrufdatum müssen mit dem Registereintrag übereinstimmen, und die
   Lean-Datei muss in `dateien` des Eintrags stehen.
6. Richtlinienzitate in Lean-Dateien (Issue #1044): Steht hinter einer Fundstelle `<Kürzel> Rz <Nr>`
   ein wörtliches Zitat in „…“ (über 25 Zeichen, außerhalb von Klammer-Metadaten und vor einer anderen
   Quelle wie `Verhältnis zum modellierten Gesetz`, `§`, `NOR…` oder `VwGH`), muss es nach Normalisierung
   (Auslassungen mit `[…]`/`…` erlaubt) in `wortlaut` oder `wortlaut_ausschnitte` des Registereintrags
   vorkommen. Klammer-Einschübe mit Normverweis im Zitat (`(§ 27 EStG)`) zählen als Auslassung.
   Nicht geprüft (Heuristik, Grenze) werden Zitate in Klammern, nach einem Normverweis/NOR/Gericht im
   Text, bis 25 Zeichen und solche, deren Registereintrag keinen Wortlaut hat; die Schlusszeile nennt
   deren Zahl je Grund (keine stille Ausnahme). Bruchstücke bis 5 Zeichen zwischen Auslassungen werden
   nicht verglichen, und `…`/`...` im Zitat gilt stets als Auslassung.
"""

from __future__ import annotations

import argparse
import datetime
import functools
import json
import re
import sys
import unicodedata
import urllib.parse
from pathlib import Path

_TOOLS_DIR = Path(__file__).resolve().parent.parent / "tools"
if str(_TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(_TOOLS_DIR))
import zitate  # noqa: E402

BEKANNTE_KUERZEL = frozenset({
    "EStR 2000",
    "UStR 2000",
    "KStR 2013",
    "LStR 2002",
    "VPR 2021",
    "UmgrStR 2002",
    "InvFR 2018",
    "PV-Erlass",
    "GebR 2025",
    "RAE",
    "LRL 2012",
    "VereinsR 2001",
    "StiftR 2009",
    "KfzBStR 2021",
})

KUERZEL_ALIASE: dict[str, str] = {
    "EStR": "EStR 2000",
    "UStR": "UStR 2000",
    "KStR": "KStR 2013",
    "LStR": "LStR 2002",
    "VPR": "VPR 2021",
    "UmgrStR": "UmgrStR 2002",
    "InvFR": "InvFR 2018",
    "GebR": "GebR 2025",
    "LRL": "LRL 2012",
    "VereinsR": "VereinsR 2001",
    "StiftR": "StiftR 2009",
    "KfzBStR": "KfzBStR 2021",
    "Einkommensteuerrichtlinien 2000": "EStR 2000",
    "Umsatzsteuerrichtlinien 2000": "UStR 2000",
    "Körperschaftsteuerrichtlinien 2013": "KStR 2013",
    "Lohnsteuerrichtlinien 2002": "LStR 2002",
    "Verrechnungspreisrichtlinien 2021": "VPR 2021",
    "Umgründungssteuerrichtlinien 2002": "UmgrStR 2002",
    "Investmentfondsrichtlinien 2018": "InvFR 2018",
    "Gebührenrichtlinien 2025": "GebR 2025",
    "Richtlinien für die Abgabeneinhebung": "RAE",
    "Liebhabereirichtlinien 2012": "LRL 2012",
    "Vereinsrichtlinien 2001": "VereinsR 2001",
    "Stiftungsrichtlinien 2009": "StiftR 2009",
    "Kraftfahrzeugbesteuerungsrichtlinien 2021": "KfzBStR 2021",
}

ERLAUBTE_STATUS = frozenset({
    "gilt",
    "fassung_neuer",
    "geaendert",
    "entfallen",
    "unlesbar",
})

ALTER_WARNUNG_TAGE = 180
ISO_DATUM_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")
HASH_RE = re.compile(r"^sha256:[0-9a-f]{64}$")


def _parse_iso_datum(wert: object) -> datetime.date | None:
    if not isinstance(wert, str) or not ISO_DATUM_RE.match(wert):
        return None
    try:
        return datetime.date.fromisoformat(wert)
    except ValueError:
        return None


def _url_host(url: object) -> str | None:
    if not isinstance(url, str) or not url.startswith("https://"):
        return None
    parsed = urllib.parse.urlparse(url)
    return (parsed.hostname or "").lower() or None


_RZ_LISTE_RE = (
    r"\d+[a-z]*"
    r"(?:(?:\s*,\s*(?:Rz\.?\s*)?|\s+und\s+(?:Rz\.?\s*)?)\d+[a-z]*(?!\.\s*\d|,\d|\s*%))*"
)


def _alle_namen_und_map(kuerzel: set[str]) -> tuple[list[str], dict[str, str]]:
    """Verbindet Kürzel mit passenden Langformen/Kurznamen und liefert deren Kanonisierung."""
    kanon: dict[str, str] = {k: k for k in kuerzel}
    for alias, ziel in KUERZEL_ALIASE.items():
        if ziel in kuerzel and alias not in kanon:
            kanon[alias] = ziel
    namen = sorted(kanon.keys(), key=len, reverse=True)
    return namen, kanon


def _baue_fundstellen_muster(kuerzel: set[str]) -> tuple[re.Pattern[str], re.Pattern[str], dict[str, str]]:
    return _baue_fundstellen_muster_fuer(frozenset(kuerzel))


@functools.lru_cache(maxsize=4)
def _baue_fundstellen_muster_fuer(kuerzel: frozenset[str]) -> tuple[re.Pattern[str], re.Pattern[str], dict[str, str]]:
    """Die Muster je Menge von Kürzeln einmal bauen (`finde_fundstellen` wird für jede der rund 3000 Dateien gerufen)."""
    namen, kanon = _alle_namen_und_map(kuerzel)
    alt = "|".join(re.escape(k) for k in namen)
    # 1. Vorwärts: `<Kürzel/Langform> [des BMF] [sagen] [in] Rz <Nr>` (inkl. Aufzählungen mit `,` / `und`)
    # ohne Daten („12. 12. 2026“), Dezimalzahlen oder Prozentangaben einzusammeln.
    vorwaerts = re.compile(
        rf"(?<![A-Za-z0-9ÄÖÜäöüß])({alt})"
        rf"(?:\s+des\s+BMF)?(?:\s+(?:sagen|führen|halten|sehen|nennen))?(?:\s+in)?"
        rf"(?:\s*[(,]\s*|\s+)Rz\.?\s*({_RZ_LISTE_RE})"
    )
    # 2. Rückwärts: `Rz <Nr> der/des <Kürzel/Langform>` (z. B. `nach Rz 6639 der EStR 2000`)
    rueckwaerts = re.compile(
        rf"(?<![A-Za-z0-9ÄÖÜäöüß])Rz\.?\s*({_RZ_LISTE_RE})"
        rf"\s+(?:der|des)\s+({alt})(?![A-Za-z0-9ÄÖÜäöüß])"
    )
    return vorwaerts, rueckwaerts, kanon


def finde_fundstellen(text: str, kuerzel: set[str]) -> list[tuple[str, str]]:
    """Liefert sortierte eindeutige `(richtlinie, rz)`-Paare aus einem Lean-Quelltext."""
    if not kuerzel or "Rz" not in text:   # beide Muster verlangen „Rz“
        return []
    pat_vor, pat_rueck, kanon = _baue_fundstellen_muster(kuerzel)
    gefunden: set[tuple[str, str]] = set()
    for m in pat_vor.finditer(text):
        rl = kanon[m.group(1)]
        for rz in re.findall(r"\d+[a-z]*", m.group(2)):
            gefunden.add((rl, rz.lower()))
    for m in pat_rueck.finditer(text):
        rl = kanon[m.group(2)]
        for rz in re.findall(r"\d+[a-z]*", m.group(1)):
            gefunden.add((rl, rz.lower()))
    return sorted(gefunden)


def _pruefe_register(
    root: Path,
    heute: datetime.date,
) -> tuple[list[str], list[str], dict[tuple[str, str], set[str]], set[str], int]:
    """Prüft `gruppen.json` und alle `<gruppe>.json` unter `quellen/richtlinien/`."""
    fehler: list[str] = []
    warnungen: list[str] = []
    registriert: dict[tuple[str, str], set[str]] = {}
    kuerzel: set[str] = set(BEKANNTE_KUERZEL)
    eintrag_anzahl = 0

    quellen_dir = root / "quellen" / "richtlinien"
    gruppen_pfad = quellen_dir / "gruppen.json"
    if not gruppen_pfad.is_file():
        fehler.append(f"Richtlinien-Gruppendatei fehlt: {gruppen_pfad.relative_to(root).as_posix()}")
        return fehler, warnungen, registriert, kuerzel, 0

    try:
        gruppen_daten = json.loads(gruppen_pfad.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        fehler.append(f"quellen/richtlinien/gruppen.json nicht lesbar: {exc}")
        return fehler, warnungen, registriert, kuerzel, 0

    if not isinstance(gruppen_daten, list) or not gruppen_daten:
        fehler.append("quellen/richtlinien/gruppen.json muss eine nichtleere JSON-Liste sein.")
        return fehler, warnungen, registriert, kuerzel, 0

    gruppen_hosts: dict[str, str] = {}
    for i, g in enumerate(gruppen_daten):
        wo = f"quellen/richtlinien/gruppen.json Eintrag {i + 1}"
        if not isinstance(g, dict):
            fehler.append(f"{wo}: kein JSON-Objekt.")
            continue
        gid = g.get("id")
        if not isinstance(gid, str) or not gid.strip():
            fehler.append(f"{wo}: Pflichtfeld 'id' fehlt.")
            continue
        if gid in gruppen_hosts:
            fehler.append(f"{wo}: doppelte Gruppen-ID {gid!r}.")
            continue
        host = _url_host(g.get("quelle"))
        if not host:
            fehler.append(f"{wo} ({gid}): Pflichtfeld 'quelle' braucht eine gültige https-URL.")
            continue
        gruppen_hosts[gid] = host

    gesehene_ids: set[str] = set()
    for reg_pfad in sorted(quellen_dir.glob("*.json")):
        if reg_pfad.name == "gruppen.json":
            continue
        rel_reg = reg_pfad.relative_to(root).as_posix()
        datei_gruppe = reg_pfad.stem
        if datei_gruppe not in gruppen_hosts:
            fehler.append(f"{rel_reg}: Gruppe {datei_gruppe!r} steht nicht in quellen/richtlinien/gruppen.json.")
        try:
            eintraege = json.loads(reg_pfad.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            fehler.append(f"{rel_reg}: JSON nicht lesbar: {exc}")
            continue
        if not isinstance(eintraege, list):
            fehler.append(f"{rel_reg}: Register muss eine JSON-Liste sein.")
            continue

        for idx, e in enumerate(eintraege):
            eintrag_anzahl += 1
            eid = e.get("id") if isinstance(e, dict) else None
            wo = f"{rel_reg}[{idx}] ({eid or '?'})"
            if not isinstance(e, dict):
                fehler.append(f"{wo}: Eintrag ist kein JSON-Objekt.")
                continue

            if not isinstance(eid, str) or not eid.strip():
                fehler.append(f"{wo}: Pflichtfeld 'id' fehlt.")
            elif eid in gesehene_ids:
                fehler.append(f"{wo}: doppelte Register-ID {eid!r}.")
            else:
                gesehene_ids.add(eid)

            egruppe = e.get("gruppe")
            if not isinstance(egruppe, str) or egruppe not in gruppen_hosts:
                fehler.append(f"{wo}: Pflichtfeld 'gruppe' ({egruppe!r}) steht nicht in gruppen.json.")
            elif egruppe != datei_gruppe:
                fehler.append(f"{wo}: Feld 'gruppe' ({egruppe!r}) passt nicht zur Datei {rel_reg}.")

            rl = e.get("richtlinie")
            if not isinstance(rl, str) or not rl.strip():
                fehler.append(f"{wo}: Pflichtfeld 'richtlinie' fehlt.")
            else:
                kuerzel.add(rl.strip())

            # Abrufdatum (ISO, nicht in der Zukunft) + Alter >= 180 Tage
            abgerufen_raw = e.get("abgerufen")
            abgerufen_datum = _parse_iso_datum(abgerufen_raw)
            if abgerufen_datum is None:
                fehler.append(f"{wo}: Pflichtfeld 'abgerufen' fehlt oder ist kein gültiges ISO-Datum ({abgerufen_raw!r}).")
            elif abgerufen_datum > heute:
                fehler.append(
                    f"{wo}: Abrufdatum 'abgerufen' ({abgerufen_raw}) liegt in der Zukunft (heute: {heute.isoformat()})."
                )
            else:
                alter = (heute - abgerufen_datum).days
                if alter >= ALTER_WARNUNG_TAGE:
                    warnungen.append(
                        f"Warnung: {eid or wo}: abgerufen am {abgerufen_raw} (vor {alter} Tagen, >= {ALTER_WARNUNG_TAGE} Tage; "
                        f"erneut prüfen mit `python3 tools/richtlinien.py pruefen`)."
                    )

            # fassung.gilt_ab
            fassung = e.get("fassung")
            if not isinstance(fassung, dict) or _parse_iso_datum(fassung.get("gilt_ab")) is None:
                fehler.append(f"{wo}: Pflichtfeld 'fassung.gilt_ab' fehlt oder ist kein gültiges ISO-Datum.")

            # hash
            hash_wert = e.get("hash")
            if not isinstance(hash_wert, str) or not HASH_RE.match(hash_wert):
                fehler.append(f"{wo}: Pflichtfeld 'hash' fehlt oder hat nicht das Format 'sha256:<64 Hex-Zeichen>'.")

            # url mit dem Host der Gruppe
            url_host = _url_host(e.get("url"))
            erwarteter_host = gruppen_hosts.get(egruppe) if isinstance(egruppe, str) else None
            if not url_host:
                fehler.append(f"{wo}: Pflichtfeld 'url' fehlt oder ist keine gültige https-URL.")
            elif erwarteter_host and url_host != erwarteter_host:
                fehler.append(
                    f"{wo}: 'url'-Host {url_host!r} passt nicht zum Host der Gruppe {egruppe!r} ({erwarteter_host!r})."
                )

            # wortlaut oder wortlaut_ausschnitte
            wortlaut = e.get("wortlaut")
            ausschnitte = e.get("wortlaut_ausschnitte")
            hat_wortlaut = isinstance(wortlaut, str) and bool(wortlaut.strip())
            hat_ausschnitte = (
                isinstance(ausschnitte, list)
                and bool(ausschnitte)
                and all(isinstance(a, str) and bool(a.strip()) for a in ausschnitte)
            )
            if not (hat_wortlaut or hat_ausschnitte):
                fehler.append(f"{wo}: Pflichtfeld 'wortlaut' oder 'wortlaut_ausschnitte' fehlt.")

            # status
            status = e.get("status")
            if not isinstance(status, str) or status not in ERLAUBTE_STATUS:
                fehler.append(f"{wo}: Pflichtfeld 'status' fehlt oder ist ungültig ({status!r}).")
            elif status in ("geaendert", "entfallen"):
                fehler.append(f"{wo}: status ist {status!r}; Richtlinienstelle muss bearbeitet werden.")
            elif status == "unlesbar":
                warnungen.append(f"Warnung: {eid or wo}: status ist 'unlesbar' (Abruf prüfen).")

            # ueberholt (optional): Richtlinie hinkt dem geltenden Gesetz nach
            ueberholt = e.get("ueberholt")
            if ueberholt is not None:
                if not isinstance(ueberholt, dict):
                    fehler.append(f"{wo}: 'ueberholt' muss ein Objekt sein.")
                else:
                    if ueberholt.get("art") not in ("wert", "regel"):
                        fehler.append(f"{wo}: 'ueberholt.art' muss 'wert' oder 'regel' sein.")
                    for feld in ("norm", "hinweis"):
                        v = ueberholt.get(feld)
                        if not isinstance(v, str) or not v.strip():
                            fehler.append(f"{wo}: 'ueberholt.{feld}' fehlt oder ist leer.")
                    gp = _parse_iso_datum(ueberholt.get("geprueft"))
                    if gp is None:
                        fehler.append(f"{wo}: 'ueberholt.geprueft' fehlt oder ist kein gültiges ISO-Datum.")

            # dateien
            dateien = e.get("dateien")
            gueltige_dateien: set[str] = set()
            if not isinstance(dateien, list) or not dateien:
                fehler.append(f"{wo}: Pflichtfeld 'dateien' fehlt oder ist leer.")
            else:
                for df in dateien:
                    if not isinstance(df, str) or not df.strip():
                        fehler.append(f"{wo}: leerer Eintrag in 'dateien'.")
                        continue
                    if not (root / df).is_file():
                        fehler.append(f"{wo}: Datei aus 'dateien' existiert nicht: {df}")
                    else:
                        gueltige_dateien.add(df)

            # Stelle für Fundstellen-Zuordnung registrieren
            stelle = e.get("stelle")
            rz = stelle.get("rz") if isinstance(stelle, dict) else None
            if (e.get("art") or "richtlinie") == "richtlinie":
                if not isinstance(rz, str) or not rz.strip():
                    fehler.append(f"{wo}: Pflichtfeld 'stelle.rz' fehlt.")
                elif isinstance(rl, str) and rl.strip():
                    registriert.setdefault((rl.strip().lower(), rz.strip().lower()), set()).update(gueltige_dateien)

    return fehler, warnungen, registriert, kuerzel, eintrag_anzahl


_BLOCKKOMMENTAR_RE = re.compile(r"/-.*?-/", re.S)
_ZEILENKOMMENTAR_RE = re.compile(r"--[^\n]*")
_STELLE_BLOCK_RE = re.compile(r":\s*(?:[\w.]+\.)?Stelle\s+where[ \t]*\n((?:[ \t]+[^\n]*(?:\n|$))+)")
_STELLE_FELD_RE = re.compile(r"^[ \t]+(id|richtlinie|rz|fassung|abgerufen)[ \t]*:=[ \t]*(.+?)[ \t]*$", re.M)
_ZEICHENKETTE_RE = re.compile(r'^"([^"]*)"$')
_DATUM_RE = re.compile(r"^⟨\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*⟩$")


def _lade_register_nach_id(root: Path) -> dict[str, dict]:
    """Alle Registereinträge unter `quellen/richtlinien/` nach Id (unlesbare Dateien übergeht das Register-Gate)."""
    ergebnis: dict[str, dict] = {}
    quellen_dir = root / "quellen" / "richtlinien"
    for reg_pfad in sorted(quellen_dir.glob("*.json")):
        if reg_pfad.name == "gruppen.json":
            continue
        try:
            eintraege = json.loads(reg_pfad.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            continue
        if isinstance(eintraege, list):
            for e in eintraege:
                if isinstance(e, dict) and isinstance(e.get("id"), str):
                    ergebnis.setdefault(e["id"], e)
    return ergebnis


def finde_stellen(text: str) -> list[dict[str, str]]:
    """Liest `Stelle`-Werte (`: Stelle where` mit eingerückten Feldern) aus einem Lean-Quelltext ohne Kommentare.

    Zeichenketten werden unverändert geliefert, Daten `⟨J, M, T⟩` als ISO-Datum `JJJJ-MM-TT`; ein nicht lesbarer Wert bleibt roh stehen."""
    ohne = _ZEILENKOMMENTAR_RE.sub("", _BLOCKKOMMENTAR_RE.sub("", text))
    stellen: list[dict[str, str]] = []
    for m in _STELLE_BLOCK_RE.finditer(ohne):
        felder: dict[str, str] = {}
        for fm in _STELLE_FELD_RE.finditer(m.group(1)):
            name, roh = fm.group(1), fm.group(2)
            zk = _ZEICHENKETTE_RE.match(roh)
            dm = _DATUM_RE.match(roh)
            if name in ("fassung", "abgerufen") and dm:
                felder[name] = f"{int(dm.group(1)):04d}-{int(dm.group(2)):02d}-{int(dm.group(3)):02d}"
            elif name in ("id", "richtlinie", "rz") and zk:
                felder[name] = zk.group(1)
            else:
                felder[name] = roh
        stellen.append(felder)
    return stellen


def pruefe_stellen(root: Path) -> tuple[list[str], int]:
    """Gleicht jede `Stelle` in `AustrianLawLean/**/*.lean` mit dem Register ab. Liefert `(Fehler, Anzahl der Stellen)`."""
    fehler: list[str] = []
    anzahl = 0
    lean_dir = root / "AustrianLawLean"
    if not lean_dir.is_dir():
        return fehler, anzahl
    register = _lade_register_nach_id(root)
    for lean_pfad in sorted(lean_dir.rglob("*.lean")):
        rel = lean_pfad.relative_to(root).as_posix()
        for felder in finde_stellen(lean_pfad.read_text(encoding="utf-8")):
            anzahl += 1
            sid = felder.get("id")
            wo = f"{rel}: Stelle {sid or '?'}"
            fehlt = [n for n in ("id", "richtlinie", "rz", "fassung", "abgerufen") if n not in felder]
            if fehlt:
                fehler.append(f"{wo}: Feld(er) {', '.join(fehlt)} fehlen.")
                continue
            e = register.get(sid)
            if e is None:
                fehler.append(f"{wo}: Register-Id steht nicht in quellen/richtlinien/.")
                continue
            stelle = e.get("stelle") if isinstance(e.get("stelle"), dict) else {}
            fassung = e.get("fassung") if isinstance(e.get("fassung"), dict) else {}
            erwartet = {
                "richtlinie": e.get("richtlinie"),
                "rz": stelle.get("rz"),
                "fassung": fassung.get("gilt_ab"),
                "abgerufen": e.get("abgerufen"),
            }
            for name, soll in erwartet.items():
                if felder[name] != soll:
                    fehler.append(f"{wo}: {name} ist {felder[name]!r}, das Register hat {soll!r}.")
            if rel not in (e.get("dateien") or []):
                fehler.append(f"{wo}: {rel} steht nicht in 'dateien' des Registereintrags.")
    return fehler, anzahl


_BARE_RZ_RE = re.compile(rf"(?<![A-Za-z0-9ÄÖÜäöüß])Rz\.?\s*({_RZ_LISTE_RE})")
_ZITAT_RE = re.compile(r"„(.+?)“", re.S)
_AUSLASSUNG_RE = re.compile(r"\[…\]|\[\.\.\.\]|…|\.\.\.")
_ANDERE_QUELLE_RE = re.compile(
    r"Verhältnis zum modellierten Gesetz|"
    r"\b(?:NOR|L[A-Z]{2})[0-9]{5,}\b|"
    r"(?:§|Art\.?)\s*\d+|"
    r"\b(?:VwGH|Vwgh|OGH|VfGH|BFG|RIS-Judikatur)\b"
)
UEBERSPRUNGEN_GRUENDE = (
    "Normverweis/Gericht im Text",
    "in Klammern",
    "zu kurz",
    "Register ohne Wortlaut",
)
_ABSCHNITTSGRENZE_PREFIXE = (
    "#",
    "def ",
    "theorem ",
    "structure ",
    "inductive ",
    "abbrev ",
    "instance ",
    "namespace ",
    "section ",
    "end ",
)


def _lade_register_texte(root: Path) -> dict[tuple[str, str], list[str]]:
    """Liefert `(richtlinie.lower(), rz.lower()) -> [wortlaut / wortlaut_ausschnitte]` aus dem Register."""
    texte: dict[tuple[str, str], list[str]] = {}
    quellen_dir = root / "quellen" / "richtlinien"
    if not quellen_dir.is_dir():
        return texte
    for reg_pfad in sorted(quellen_dir.glob("*.json")):
        if reg_pfad.name == "gruppen.json":
            continue
        try:
            eintraege = json.loads(reg_pfad.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            continue
        if not isinstance(eintraege, list):
            continue
        for e in eintraege:
            if not isinstance(e, dict):
                continue
            rl = e.get("richtlinie")
            stelle = e.get("stelle")
            rz = stelle.get("rz") if isinstance(stelle, dict) else None
            if not isinstance(rl, str) or not rl.strip() or not isinstance(rz, str) or not rz.strip():
                continue
            teile: list[str] = []
            wortlaut = e.get("wortlaut")
            if isinstance(wortlaut, str) and wortlaut.strip():
                teile.append(wortlaut)
            ausschnitte = e.get("wortlaut_ausschnitte")
            if isinstance(ausschnitte, list):
                for a in ausschnitte:
                    if isinstance(a, str) and a.strip():
                        teile.append(a)
            if teile:
                texte.setdefault((rl.strip().lower(), rz.strip().lower()), []).extend(teile)
    return texte


def _norm_zitat(text: str) -> str:
    """Normalisiert Zitat- und Registertext symmetrisch (NFC, weiches Trennzeichen, `zitate.norm`)."""
    return zitate.norm(unicodedata.normalize("NFC", text.replace("\u00ad", "")))


def _teile_abschnitte(src: str) -> list[tuple[int, str]]:
    """Zerlegt einen Quelltext in Absätze / Aufzählungspunkte samt 1-basierter Startzeile."""
    abschnitte: list[tuple[int, str]] = []
    aktuell: list[str] = []
    start_zeile = 1
    for idx, zeile in enumerate(src.splitlines(keepends=True), 1):
        stripped = zeile.lstrip()
        if not stripped:
            if aktuell:
                abschnitte.append((start_zeile, "".join(aktuell)))
                aktuell = []
        elif stripped.startswith(("* ", "- ", "#")) and aktuell:
            abschnitte.append((start_zeile, "".join(aktuell)))
            aktuell = [zeile]
            start_zeile = idx
        else:
            if not aktuell:
                start_zeile = idx
            aktuell.append(zeile)
    if aktuell:
        abschnitte.append((start_zeile, "".join(aktuell)))
    return abschnitte


def _klammer_spannen(text: str) -> list[tuple[int, int]]:
    """Liefert Top-Level-`(...)`-Bereiche im Text (z. B. Klammer-Metadaten zwischen Fundstelle und Zitat)."""
    spannen: list[tuple[int, int]] = []
    tiefe = 0
    start = -1
    for i, ch in enumerate(text):
        if ch == "(":
            if tiefe == 0:
                start = i
            tiefe += 1
        elif ch == ")":
            if tiefe > 0:
                tiefe -= 1
                if tiefe == 0 and start >= 0:
                    spannen.append((start, i + 1))
                    start = -1
    return spannen


def _in_spanne(pos: int, spannen: list[tuple[int, int]]) -> bool:
    return any(a <= pos < b for a, b in spannen)


def _ohne_einschuebe(q: str) -> str:
    """Ersetzt Klammer-Einschübe mit Normverweis (z. B. `(§ 27 EStG)`) im Zitat durch eine Auslassung."""
    spannen = [(a, b) for a, b in _klammer_spannen(q) if _ANDERE_QUELLE_RE.search(q[a:b])]
    for a, b in reversed(spannen):
        q = q[:a] + " … " + q[b:]
    return q


def pruefe_zitate(root: Path, kuerzel: set[str]) -> tuple[list[str], int, dict[str, int]]:
    """Prüft wörtliche Richtlinienzitate in `AustrianLawLean/**/*.lean` gegen `quellen/richtlinien/*.json`.

    Gibt `(fehler, geprüfte Zitate, nicht geprüfte Zitate je Grund)` zurück. Nicht geprüft werden
    (siehe `UEBERSPRUNGEN_GRUENDE`) Zitate in Klammern, nach einem Normverweis/einer Gerichtsangabe im
    Text, bis 25 Zeichen und solche ohne Wortlaut im Register; sie werden gezählt, nie still ignoriert.
    """
    fehler: list[str] = []
    anzahl = 0
    uebersprungen: dict[str, int] = {g: 0 for g in UEBERSPRUNGEN_GRUENDE}
    lean_dir = root / "AustrianLawLean"
    if not lean_dir.is_dir() or not kuerzel:
        return fehler, anzahl, uebersprungen

    register_texte = _lade_register_texte(root)
    if not register_texte:
        return fehler, anzahl, uebersprungen

    pat_vor, pat_rueck, kanon = _baue_fundstellen_muster(kuerzel)

    for lean_pfad in sorted(lean_dir.rglob("*.lean")):
        rel = lean_pfad.relative_to(root).as_posix()
        src = lean_pfad.read_text(encoding="utf-8")
        aktuelle_rl: str | None = None

        for start_zeile, abschnitt in _teile_abschnitte(src):
            if abschnitt.lstrip().startswith(_ABSCHNITTSGRENZE_PREFIXE):
                aktuelle_rl = None
            if "Rz" not in abschnitt:   # ohne „Rz“ findet keines der Muster etwas: `treffer` bliebe leer
                continue

            zitate_treffer = [(m.start(), m.end(), m.group(1)) for m in _ZITAT_RE.finditer(abschnitt)]
            zitat_spannen = [(a, b) for a, b, _ in zitate_treffer]
            klammer_spannen = _klammer_spannen(abschnitt)

            treffer: list[tuple[int, int, str, list[str]]] = []
            for m in pat_vor.finditer(abschnitt):
                if _in_spanne(m.start(), zitat_spannen):
                    continue
                rl = kanon[m.group(1)]
                rzs = [rz.lower() for rz in re.findall(r"\d+[a-z]*", m.group(2))]
                treffer.append((m.start(), m.end(), rl, rzs))
            for m in pat_rueck.finditer(abschnitt):
                if _in_spanne(m.start(), zitat_spannen):
                    continue
                rl = kanon[m.group(2)]
                rzs = [rz.lower() for rz in re.findall(r"\d+[a-z]*", m.group(1))]
                treffer.append((m.start(), m.end(), rl, rzs))

            if treffer:
                treffer.sort()
                aktuelle_rl = treffer[-1][2]
            elif aktuelle_rl:
                for m in _BARE_RZ_RE.finditer(abschnitt):
                    if _in_spanne(m.start(), zitat_spannen) or _in_spanne(m.start(), klammer_spannen):
                        continue
                    rzs = [rz.lower() for rz in re.findall(r"\d+[a-z]*", m.group(1))]
                    if any((aktuelle_rl.lower(), rz) in register_texte for rz in rzs):
                        treffer.append((m.start(), m.end(), aktuelle_rl, rzs))
                treffer.sort()

            if not treffer:
                continue

            treffer_bereiche = [(t[0], t[1]) for t in treffer]
            for m in _BARE_RZ_RE.finditer(abschnitt):
                if _in_spanne(m.start(), zitat_spannen) or _in_spanne(m.start(), klammer_spannen):
                    continue
                if _in_spanne(m.start(), treffer_bereiche):
                    continue
                rzs = [rz.lower() for rz in re.findall(r"\d+[a-z]*", m.group(1))]
                for kand_rl in reversed([t[2] for t in treffer if t[1] <= m.start()]):
                    if any((kand_rl.lower(), rz) in register_texte for rz in rzs):
                        treffer.append((m.start(), m.end(), kand_rl, rzs))
                        break
            treffer.sort()

            grenzen = [
                m.start()
                for m in _ANDERE_QUELLE_RE.finditer(abschnitt)
                if not _in_spanne(m.start(), zitat_spannen) and not _in_spanne(m.start(), klammer_spannen)
            ]

            for qs, _qe, qroh in zitate_treffer:
                if _in_spanne(qs, klammer_spannen):
                    uebersprungen["in Klammern"] += 1
                    continue
                vorher = [t for t in treffer if t[1] <= qs]
                if not vorher:
                    continue
                _h_start, h_end, rl, rzs = vorher[-1]
                if any(h_end <= g < qs for g in grenzen):
                    uebersprungen["Normverweis/Gericht im Text"] += 1
                    continue
                q = re.sub(r"\s*(--|///|/--|-/)\s*", " ", qroh).strip()
                if len(q) <= 25:
                    uebersprungen["zu kurz"] += 1
                    continue
                q = _ohne_einschuebe(q)
                reg_teile: list[str] = []
                for rz in rzs:
                    reg_teile.extend(register_texte.get((rl.lower(), rz), []))
                if not reg_teile:
                    uebersprungen["Register ohne Wortlaut"] += 1
                    continue
                anzahl += 1
                alles = _norm_zitat(" || ".join(reg_teile))
                stuecke = [x for x in _AUSLASSUNG_RE.split(q) if len(x.strip()) > 5] or [q]
                schlecht = [x for x in stuecke if _norm_zitat(x).strip(" .,;") not in alles]
                if schlecht:
                    zeile = start_zeile + abschnitt[:qs].count("\n")
                    rz_label = ", ".join(rzs)
                    fehler.append(
                        f"{rel}:{zeile}: Richtlinienzitat weicht vom Register ab ({rl} Rz {rz_label}): {q[:160]!r}"
                    )

    return fehler, anzahl, uebersprungen


def lies_bestand(pfad: Path) -> dict[str, int]:
    if not pfad.is_file():
        return {}
    return {k: int(v) for k, v in json.loads(pfad.read_text(encoding="utf-8")).items()}


def schreibe_bestand(pfad: Path, daten: dict[str, int]) -> None:
    pfad.parent.mkdir(parents=True, exist_ok=True)
    pfad.write_text(
        json.dumps(dict(sorted(daten.items())), ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )


def pruefe_projekt(
    root: Path,
    *,
    heute: datetime.date | None = None,
    bestand_pfad: Path | None = None,
    modus: str = "",
) -> tuple[int, list[str], list[str]]:
    """Führt das gesamte Offline-Gate aus. Gibt `(exit_code, ausgabezeilen, warnungen)` zurück."""
    stichtag = heute or datetime.date.today()
    ratchet_pfad = bestand_pfad if bestand_pfad is not None else (root / "verify" / "richtlinien_bestand.json")
    ausgabe: list[str] = []

    fehler, warnungen, registriert, kuerzel, eintrag_anzahl = _pruefe_register(root, stichtag)
    stellen_fehler, stellen_anzahl = pruefe_stellen(root)
    fehler.extend(stellen_fehler)
    zitat_fehler, zitat_anzahl, zitat_uebersprungen = pruefe_zitate(root, kuerzel)
    fehler.extend(zitat_fehler)

    lean_dir = root / "AustrianLawLean"
    ungeregistriert: dict[str, list[tuple[str, str]]] = {}
    if lean_dir.is_dir():
        for lean_pfad in sorted(lean_dir.rglob("*.lean")):
            rel = lean_pfad.relative_to(root).as_posix()
            src = lean_pfad.read_text(encoding="utf-8")
            fundstellen = finde_fundstellen(src, kuerzel)
            fehlend = [
                (rl, rz)
                for rl, rz in fundstellen
                if rel not in registriert.get((rl.lower(), rz.lower()), set())
            ]
            if fehlend:
                ungeregistriert[rel] = fehlend

    zaehler = {datei: len(liste) for datei, liste in sorted(ungeregistriert.items())}

    if modus == "--erzeugen":
        if ratchet_pfad.exists():
            ausgabe.append(
                f"{ratchet_pfad.relative_to(root).as_posix() if ratchet_pfad.is_relative_to(root) else ratchet_pfad} "
                "gibt es schon; --erzeugen legt nur neu an."
            )
            return 1, ausgabe, warnungen
        schreibe_bestand(ratchet_pfad, zaehler)
        ausgabe.append(
            f"{ratchet_pfad.relative_to(root).as_posix() if ratchet_pfad.is_relative_to(root) else ratchet_pfad} "
            f"angelegt: {sum(zaehler.values())} ungeregistrierte Fundstelle(n) in {len(zaehler)} Datei(en)."
        )
        return 0, ausgabe, warnungen

    ratchet_rel = ratchet_pfad.relative_to(root).as_posix() if ratchet_pfad.is_relative_to(root) else str(ratchet_pfad)
    if not ratchet_pfad.is_file():
        fehler.append(f"{ratchet_rel} fehlt (einmalig `python3 verify/richtlinien_gate.py --erzeugen`).")
        bestand: dict[str, int] = {}
    else:
        bestand = lies_bestand(ratchet_pfad)

    senkbar: dict[str, int] = {}
    for datei, liste in sorted(ungeregistriert.items()):
        n = len(liste)
        alt = bestand.get(datei)
        stellen_text = ", ".join(f"{rl} Rz {rz}" for rl, rz in liste)
        if alt is None:
            for rl, rz in liste:
                fehler.append(
                    f"zitierte Richtlinienstelle {rl} Rz {rz} fehlt in quellen/richtlinien/ für {datei} "
                    f"(Datei steht nicht in {ratchet_rel})."
                )
        elif n > alt:
            fehler.append(
                f"{datei}: {n} statt höchstens {alt} ungeregistrierte Richtlinienfundstelle(n) ({stellen_text}); "
                "neue Fundstellen müssen in quellen/richtlinien/ eingetragen werden."
            )
        elif n < alt:
            senkbar[datei] = n

    for datei, alt in sorted(bestand.items()):
        if datei not in ungeregistriert and alt > 0:
            senkbar[datei] = 0

    if modus == "--aktualisieren":
        if fehler:
            ausgabe.append("Bestand wird nur gesenkt, nie erhöht; erst die Fehler beheben:")
            ausgabe.extend(fehler)
            return 1, ausgabe, warnungen
        neu = {k: v for k, v in bestand.items() if k not in senkbar}
        neu.update({k: v for k, v in senkbar.items() if v > 0})
        schreibe_bestand(ratchet_pfad, neu)
        ausgabe.append(
            f"{ratchet_rel} gesenkt: {sum(bestand.values())} -> {sum(neu.values())} Fundstellen, {len(neu)} Datei(en)."
        )
        return 0, ausgabe, warnungen

    ausgabe.extend(fehler)
    if senkbar and not fehler:
        for datei, n in sorted(senkbar.items()):
            ausgabe.append(f"Bestand kann gesenkt werden: {datei} ({bestand[datei]} -> {n})")
        ausgabe.append(
            f"  Liste neu schreiben: python3 verify/richtlinien_gate.py --aktualisieren  "
            f"(nur Senken, dann {ratchet_rel} mitcommitten)"
        )
    elif senkbar:
        for datei, n in sorted(senkbar.items()):
            ausgabe.append(f"Bestand kann gesenkt werden: {datei} ({bestand[datei]} -> {n}) (erst die Fehler beheben)")

    ausgabe.extend(warnungen)
    zitat_text = "nicht geprüft: " + ", ".join(f"{n} {g}" for g, n in zitat_uebersprungen.items())
    ausgabe.append(
        f"Richtlinien: {eintrag_anzahl} Registereinträge, {stellen_anzahl} Stellen in Lean, "
        f"{zitat_anzahl} Richtlinienzitate geprüft ({zitat_text}), "
        f"{sum(zaehler.values())} ungeregistrierte Fundstellen in {len(zaehler)} Dateien "
        f"(Bestand {sum(bestand.values())}), {len(fehler)} Fehler, {len(warnungen)} Warnungen"
    )
    return (1 if fehler else 0), ausgabe, warnungen


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="richtlinien_gate.py",
        description="Offline-Gate für quellen/richtlinien/ und Richtlinienfundstellen in Lean-Dateien.",
    )
    gruppe = parser.add_mutually_exclusive_group()
    gruppe.add_argument("--aktualisieren", action="store_true", help="Ratchet-Bestand senken (nie erhöhen)")
    gruppe.add_argument("--erzeugen", action="store_true", help="Ratchet-Datei einmalig neu anlegen")
    parser.add_argument("--wurzel", help=argparse.SUPPRESS)
    parser.add_argument("--heute", help=argparse.SUPPRESS)
    args = parser.parse_args(argv)

    root = Path(args.wurzel).resolve() if args.wurzel else Path.cwd().resolve()
    heute = _parse_iso_datum(args.heute) if args.heute else None
    if args.heute and heute is None:
        print(f"Ungültiges Datum für --heute: {args.heute!r}", file=sys.stderr)
        return 2

    modus = "--aktualisieren" if args.aktualisieren else ("--erzeugen" if args.erzeugen else "")
    rc, zeilen, _warnungen = pruefe_projekt(root, heute=heute, modus=modus)
    for z in zeilen:
        print(z)
    return rc


if __name__ == "__main__":
    sys.exit(main())
