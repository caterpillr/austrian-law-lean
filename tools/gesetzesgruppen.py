#!/usr/bin/env python3
"""Gruppen gleichartiger kleiner Gesetze und Verordnungen: Zuordnung und Daten für die Seiten `gesetze/gruppen.html` und
`gesetze/gruppen/<id>.html` (Bau mit Astro, `web/src/pages/gesetze/gruppen*`).

Die Gruppen stehen in `site/gesetzesgruppen.json` (Name, Beschreibung, Regel, optional Karte). `zuordnen` ordnet jeden Eintrag
aus `site/umfang.json` **höchstens einer** Gruppe zu (passt ein Eintrag auf zwei Regeln, bricht der Bau ab). Gruppiert wird nur
für die Darstellung: Die Gesamtzahlen der Bestimmungen in `site/umfang.json` ändern sich nicht, und ein Gesetz mit Lean-Modulen
(Rechtsstand `stand/`) bleibt immer auch einzeln in den Listen (AGENTS.md 3b: Listen nur nach einer logischen Regel teilen, nie
nach Länge). Was im Modell ist, zählt aber auch für die Mitglieder einer **formal erfassten** Gruppe (Schema und Instanzen in Lean,
`tools/gruppen_formal.py`): Ihre Bestimmungen (`tools/gruppen_erfasst.py`) zählen wie die aus `stand/` auf der Umfangskarte und in den
Zahlen (`tools/umfang_karte.py`, `Deckung`), eine Bestimmung höchstens einmal. Eine Gruppe, die nur Navigation ist, zählt nichts.

Karten (nur für Gruppen mit räumlichem Bezug): Orte aus dem Titel werden über die Gemeinden von Statistik Austria
(`site/gruppen-geo.json`, `tools/gruppen_geo.py`, CC BY 4.0) einer Gemeinde und damit einem Bundesland zugeordnet. Was nicht
eindeutig ist, wird nicht geraten, sondern als „nicht zugeordnet“ aufgeführt.

    python3 tools/gesetzesgruppen.py              # Übersicht: Gruppen, Einträge, Bestimmungen, nicht zugeordnete Orte
    python3 tools/gesetzesgruppen.py --daten DIR  # schreibt DIR/gruppen/<id>.json (das macht `site/build.py --daten`)

Grafiken (`grafik` in `site/gesetzesgruppen.json`): Wo eine Darstellung etwas zeigt, liest eine Funktion aus den Titeln der Gruppe
etwas Eindeutiges (Monat, Jahr, Straße, Nennwert, Art) und zählt: ein Raster Jahr × Monat, eine Jahresleiste oder Balken. Was sich
nicht eindeutig lesen lässt, steht in „ohne“ und wird nie geraten. Die Grafiken zählen Titel im RIS-Datensatz; sie sagen nichts
darüber, was heute gilt. Bei Gruppen, deren Titel `site/umfang.json` abschneidet, gibt `site/gruppen-titel.json` den vollen Kurztitel
(`tools/gruppen_titel.py`).

Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from gruppen_geo import namensvarianten  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
RIS_GESETZ = "https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage={kreis}&Gesetzesnummer={nr}"
LAND_KREIS = {"Bund": "Bundesnormen", "Burgenland": "LrBgld", "Kärnten": "LrK", "Niederösterreich": "LrNO",
              "Oberösterreich": "LrOO", "Salzburg": "LrSbg", "Steiermark": "LrStmk", "Tirol": "LrT", "Vorarlberg": "LrVbg",
              "Wien": "LrW"}
TITEL_MAX = 100  # so lang ist der Kurztitel in site/umfang.json höchstens; längere sind abgeschnitten (tools/ris_umfang.py)
STUFEN = 5       # Farbstufen der Karte

# Amtssitze, die heute keine eigene Gemeinde mehr sind (Gemeindezusammenlegungen): Ort → Gemeinde (Stand 1. 1. 2026).
# Nur eindeutige Fälle; Quelle: Gemeindeverzeichnis von Statistik Austria (Ortschaften der Gemeinde).
# Dazu Kurzformen in Titeln, deren Gemeinde eindeutig ist (amtlicher Name der Gemeinde rechts).
ORT_GEMEINDE = {
    "Oberzeiring": "Pölstal",
    "Klagenfurt": "Klagenfurt am Wörthersee",
    "Braunau": "Braunau am Inn",
    "Tulln": "Tulln an der Donau",
    "Wr. Neustadt": "Wiener Neustadt",
}

NAEHE_KM = 30.0  # so nah muss eine Ortschaft oder Kurzform an einem anderen Ort desselben Titels liegen, um dort zu gelten

# „Titel nennt X, gemeint Y“: Schreibfehler und abweichende Schreibweisen in Titeln des RIS. Jede Zeile ist eine Einzelfallentscheidung
# mit Beleg und wird auf der Seite der Gruppe sichtbar gemacht (nicht still korrigiert); sie kommen nur zum Zug, wenn der Name im
# Titel keine heutige Gemeinde ist. Beleg „Text“: Der Langtitel im Text der Verordnung selbst (§ 0, StF) schreibt den Namen anders als
# der Titel im RIS (abgerufen am 17. 12. 2026). Die ersten drei sind unter „Abweichungen im RIS“ eingetragen (`ABWEICHUNG_SEITE`), am Bundesgesetzblatt nachgeprüft.
TITEL_ABWEICHUNG = {
    "Wels-Siezenheim": ("Wals-Siezenheim", "Schreibfehler im RIS-Titel",
                        "Der Text der Verordnung (BGBl. Nr. 593/1993) schreibt „Wals-Siezenheim“; „Wels-Siezenheim“ steht nur im Titel im RIS und im "
                        "Inhaltsverzeichnis des Stücks."),
    "Keniaten in Tirol": ("Kematen in Tirol", "Schreibfehler im RIS-Titel",
                          "Der Text der Verordnung (BGBl. Nr. 757/1990) schreibt „Kematen in Tirol“; „Keniaten in Tirol“ steht nur im Titel im RIS und im "
                          "Inhaltsverzeichnis des Stücks."),
    "Prinzendorf": ("Prinzersdorf", "Schreibfehler im RIS-Titel",
                    "Der Text der Verordnung (BGBl. II Nr. 73/2002) schreibt „Prinzersdorf“ (an der B 1 zwischen Hafnerbach und St. Pölten, "
                    "wie die anderen Gemeinden im Titel im Bezirk St. Pölten); „Prinzendorf“ steht nur im Titel im RIS und im Inhaltsverzeichnis des Stücks."),
    "Velden am Wörthersee": ("Velden am Wörther See", "andere Schreibweise",
                             "Amtlich heißt die Gemeinde „Velden am Wörther See“ (Statistik Austria). Die Verordnung zur Anschlussstelle "
                             "Velden/West (Vollausbau, Nr. 10011679) schreibt „Velden am Wörthersee“, die zur selben Anschlussstelle "
                             "(Ausbau, Nr. 10012129) „Velden am Wörther See“."),
    "Kirchschlag/Bucklige Welt": ("Kirchschlag in der Buckligen Welt", "gekürzter Name im Titel",
                                  "Der Titel kürzt den Namen der Gemeinde mit Schrägstrich ab; es gibt nur diese Gemeinde."),
    "Mitterbach/Erlaufsee": ("Mitterbach am Erlaufsee", "gekürzter Name im Titel",
                             "Der Titel kürzt den Namen der Gemeinde mit Schrägstrich ab; es gibt nur diese Gemeinde."),
    "Schwarzenbach/Pielach": ("Schwarzenbach an der Pielach", "gekürzter Name im Titel",
                              "Der Titel kürzt den Namen der Gemeinde mit Schrägstrich ab; es gibt nur diese Gemeinde."),
    "Pfaffenschlag bei Waidhofen an der Thaya": ("Pfaffenschlag bei Waidhofen a.d.Thaya", "andere Schreibweise",
                                                 "Statistik Austria schreibt den Namen der Gemeinde mit „a.d.Thaya“ abgekürzt."),
    "Nußdorf an der Traisen": ("Nußdorf ob der Traisen", "abweichender Name",
                               "Die Kundmachung (LGBl. 1210/27-0, 1975) nennt den politischen Bezirk St. Pölten; dort gibt es nur die Gemeinde "
                               "„Nußdorf ob der Traisen“ (Statistik Austria, Kennziffer 31928). Dass die Gemeinde damals anders hieß, ist nicht belegt."),
}


# Seite unter „Abweichungen im RIS“ (`site/ris-abweichungen/`) zu den Schreibfehlern im RIS-Titel; die Gruppenseite verlinkt sie.
ABWEICHUNG_SEITE = {"Wels-Siezenheim": "ris-abweichungen/bgbl-1993-593-wels-siezenheim.html",
                    "Keniaten in Tirol": "ris-abweichungen/bgbl-1990-757-keniaten.html",
                    "Prinzendorf": "ris-abweichungen/bgbl-ii-2002-73-prinzendorf.html"}

# Bezirk, den der Text der Kundmachung (Wappenverleihung, NÖ) beim Namen nennt; die gewählte Gemeinde liegt dort. Das belegt die
# Zuordnung bei Kurzform und Ortschaft über den Namen hinaus (nachgelesen am 17. 12. 2026). Ein leerer Wert heißt: Die Kundmachung
# nennt keinen Bezirk (Erlach, Zeiselmauer); dort trägt nur, dass der Name im Land eindeutig ist. Fehlt der Name hier, wurde der Text
# nicht auf einen Bezirk geprüft; dort zählt die Nähe der anderen Orte des Titels (Straßenverlauf).
BEZIRK_BELEG = {"Irnfritz": "Horn", "Traunstein": "Zwettl", "Rossatz": "Melk", "Götzendorf": "Bruck an der Leitha",
                "Wimpassing": "Neunkirchen", "Gerasdorf": "Wien-Umgebung", "Erlach": "", "Zeiselmauer": ""}


# Zuordnung der Gemeinden der Gruppe `gemeindewappen-noe` (Kundmachungen über Wappen und Gemeindefarben in Niederösterreich), die der Name im Kurztitel allein
# nicht trifft: Name im Kurztitel → (heutige Gemeinde, Art, Beleg, Status der Gemeinde). Jede Zeile ist eine Einzelfallentscheidung mit Beleg (nachgelesen am
# 18. 12. 2026 im Wortlaut der Kundmachung, im RIS-Kurztitel und in der Gemeindeliste der Statistik Austria); nie geraten. Der Status ist der des Hinweises
# `gemeindeBesteht` in `AustrianLawLean/Gruppen/Gemeindewappen.lean`: „heute“ (die Gemeinde gibt es, nur der Name im Kurztitel ist ein anderer) oder
# „unbekannt“ (nur die Ortschaft im Bezirk des Wortlauts ist belegt, nicht, dass es die Gemeinde dieses Namens gab).
GW_ZUORDNUNG = {
    "Ellend": ("Haslau-Maria Ellend", "gekürzter Name im Kurztitel",
               "Langtitel und Wortlaut der Kundmachung nennen „Haslau-Maria Ellend“ (Bezirk Bruck an der Leitha); der Kurztitel kürzt den Namen.", "heute"),
    "Priglitz": ("Prigglitz", "Schreibfehler im RIS-Kurztitel",
                 "Langtitel und Wortlaut im RIS und der Titel der Abschrift des Landesgesetzblatts im RIS (LgblNO) schreiben „Prigglitz“; „Priglitz“ steht nur im Kurztitel.", "heute"),
    "Schwadorf an der Fischa": ("Schwadorf", "abweichender Name im Kurztitel",
                                "Der Wortlaut der Kundmachung nennt die Gemeinde „Schwadorf“ im politischen Bezirk Wien-Umgebung; „Schwadorf an der Fischa“ steht nur im Kurztitel. "
                                "Die heutige Gemeinde heißt Schwadorf (bis 2016 im Bezirk Wien-Umgebung).", "heute"),
    "Groß-Engersdorf": ("Großengersdorf", "andere Schreibweise",
                        "Der Wortlaut nennt „Groß-Engersdorf“ im politischen Bezirk Mistelbach; die heutige Gemeinde dort heißt Großengersdorf (Statistik Austria).", "heute"),
    "Kleinneusiedl": ("Klein-Neusiedl", "andere Schreibweise",
                      "Der Wortlaut nennt „Kleinneusiedl“ im politischen Bezirk Wien-Umgebung; die heutige Gemeinde heißt Klein-Neusiedl (Statistik Austria, bis 2016 Bezirk Wien-Umgebung).", "heute"),
    "Pertenschlag-Melon Altmelon": ("Altmelon", "Name im Kurztitel nennt alten und heutigen Namen",
                                    "Der Wortlaut nennt „Pertenschlag-Melon“ im politischen Bezirk Zwettl; die heutige Gemeinde Altmelon (Statistik Austria) liegt dort.", "heute"),
    "Grünau": ("Hofstetten-Grünau", "Ortschaft im Bezirk des Wortlauts",
               "Der Wortlaut nennt die Marktgemeinde „Grünau“ im Verwaltungsbezirk St. Pölten; im Bezirk St. Pölten (Land) gibt es nur eine Ortschaft Grünau, sie liegt in der "
               "Gemeinde Hofstetten-Grünau. Dass es 1979 eine Gemeinde dieses Namens gab, ist nicht belegt.", "unbekannt"),
}
GW_BEZIRK_ZIFFERN = {"Grünau": "319"}   # die ersten drei Ziffern der Gemeindekennziffer des Bezirks im Wortlaut (319: St. Pölten); wählt die Ortschaft


# --- Regeln und Zuordnung -------------------------------------------------------------------------------------------------


def laden(root: Path = ROOT) -> list[dict]:
    gruppen = json.loads((root / "site" / "gesetzesgruppen.json").read_text(encoding="utf-8"))["gruppen"]
    ids = [g["id"] for g in gruppen]
    if len(set(ids)) != len(ids) or not all(re.fullmatch(r"[a-z0-9-]+", i) for i in ids):
        raise ValueError(f"Gruppen-IDs müssen eindeutig sein und aus a-z, 0-9, - bestehen: {ids}")
    for g in gruppen:
        re.compile(g["regel"].get("titel", ""))
        if g.get("grafik") and g["grafik"] not in GRAFIKEN:
            raise ValueError(f"Gruppe {g['id']}: unbekannte Grafik {g['grafik']!r} (bekannt: {', '.join(GRAFIKEN)})")
    return gruppen


def pruefer(regel: dict):
    """Die Regel einer Gruppe als Funktion `eintrag -> bool` (Ausdruck einmal übersetzt, Listen als Mengen): für `zuordnen`, das
    jeden Eintrag gegen jede Gruppe hält."""
    liste = {tuple(x) for x in regel.get("liste", []) if isinstance(x, (list, tuple))}
    ohne = set(regel.get("ohne", []))
    titel = re.compile(regel["titel"]) if "titel" in regel else None

    def passt_zu(eintrag: dict) -> bool:
        if (eintrag["kreis"], eintrag["gesetzesnummer"]) in liste:
            return True
        if titel is None or eintrag["gesetzesnummer"] in ohne:
            return False
        if "typ" in regel and eintrag["typ"] not in regel["typ"]:
            return False
        if "kreis" in regel and eintrag["kreis"] not in regel["kreis"]:
            return False
        return titel.search(eintrag["titel"] or "") is not None
    return passt_zu


def passt(regel: dict, eintrag: dict) -> bool:
    """Passt ein Eintrag aus `site/umfang.json` (kreis, gesetzesnummer, titel, typ) auf die Regel einer Gruppe?"""
    return pruefer(regel)(eintrag)


def zuordnen(gesetze: list[dict], gruppen: list[dict]) -> dict[tuple[str, str], str]:
    """(Rechtskreis, Gesetzesnummer) → ID der Gruppe; jeder Eintrag höchstens einer Gruppe, sonst `ValueError`."""
    aus: dict[tuple[str, str], str] = {}
    doppelt = []
    je_gruppe = [(g["id"], pruefer(g["regel"])) for g in gruppen]
    for e in gesetze:
        treffer = [gid for gid, passt_zu in je_gruppe if passt_zu(e)]
        if len(treffer) > 1:
            doppelt.append(f'{e["kreis"]} {e["gesetzesnummer"]} „{e["titel"]}“: {", ".join(treffer)}')
        elif treffer:
            aus[(e["kreis"], e["gesetzesnummer"])] = treffer[0]
    if doppelt:
        raise ValueError("Einträge in mehr als einer Gruppe (site/gesetzesgruppen.json): " + "; ".join(doppelt[:5]))
    return aus


def im_modell(stand: dict) -> set[tuple[str, str]]:
    """Gesetze, zu denen ein Lean-Modul etwas zitiert (Rechtsstand `stand/`, Feld `dateien`): Sie bleiben immer auch einzeln gelistet."""
    return {(n.get("land") or "Bund", n["gesetzesnummer"]) for n in stand["normen"] if n.get("dateien")}


# --- Orte aus Titeln ------------------------------------------------------------------------------------------------------

_WIEN_STRICH = re.compile(r"^Wien\s*[–-]\s*")
_ROEMISCH = re.compile(r"\s+[IVX]+$")
_ART = (("Errichtung", "Errichtung"), ("Verlegung", "Verlegung"), ("Auflassung", "Auflassung"), ("Sprengel", "Sprengel"),
        ("Bewerbung", "Verfahren"), ("Besetzung", "Verfahren"))
_KLAUSEL = re.compile(r"^(?:einer|eines|je|zwei|drei|von|der|des|Auflassung|Verlegung|Errichtung)\b")


def notar_art(titel: str) -> str:
    arten = [name for wort, name in _ART if wort in titel]
    return ", ".join(dict.fromkeys(arten)) or "sonstige"


def ort_normal(ort: str) -> str:
    ort = re.sub(r"^der (?:Stadt|Landeshauptstadt|Statutarstadt) ", "", ort.strip())
    ort = _WIEN_STRICH.sub("Wien-", ort)
    return _ROEMISCH.sub("", ort).strip()


def notar_orte(titel: str) -> tuple[list[str], bool]:
    """Die Orte, die der Titel einer Notarstellen-Verordnung nennt (Amtssitze; bei Verlegungen beide), und ob der letzte Ort
    wegen eines abgeschnittenen Titels unsicher ist. Nennt der Titel keinen Ort (Verfahren, Sprengel), ist die Liste leer."""
    gekuerzt = len(titel) >= TITEL_MAX
    if "Sprengel" in titel or "Bewerbung" in titel or "Besetzung" in titel:
        return [], False
    orte: list[str] = []
    belegt = 0  # bis hierher gehört der Titel schon zu einem gefundenen Ort („Hall in Tirol“ ist ein Ort, nicht „Tirol“)
    # „… Notarstelle in X“, „… Notarstelle X nach Y“, „von X nach Y“, „in der Stadt X“; Listen „X, Y und Z“, „in X und in Y“
    for m in re.finditer(r"(?=\b(?:in|nach|von|Notarstelle)\s+(?!in\b|von\b|nach\b)(.+?)(?:\s+nach\s|$))", titel):
        if m.start() < belegt:
            continue
        pos = m.start(1)
        rest = m.group(1)
        vorsatz = re.match(r"der (?:Stadt|Landeshauptstadt|Statutarstadt) ", rest)
        if vorsatz:
            pos += vorsatz.end()
            rest = rest[vorsatz.end():]
        for teil_m in re.finditer(r"(.+?)(?:,\s*|\s+und\s+(?:in\s+)?|$)", rest):
            teil = teil_m.group(1)
            if not teil or _KLAUSEL.match(teil) or not teil[0].isupper():
                break  # „… und einer zweiten Notarstelle in Y“: der Rest ist eine neue Klausel mit eigenem „in“
            orte.append(ort_normal(teil))
            belegt = pos + teil_m.end(1)
    return list(dict.fromkeys(orte)), gekuerzt


STUFEN_STARK = ("gemeinde", "schreibung", "frueher")  # Treffer ohne Blick auf die anderen Orte des Titels
STUFEN_ALLE = STUFEN_STARK + ("kurzform", "ortschaft")


class Orte:
    """Ort → Gemeinde, Bundesland und Punkt der Karte aus `site/gruppen-geo.json`.

    Ein Name wird der Reihe nach gesucht als: heutige Gemeinde (`gemeinde`), im Titel anders geschriebene Gemeinde
    (`schreibung`, `TITEL_ABWEICHUNG`), früher eigene Gemeinde, die heute Teil einer anderen ist (`frueher`, Stand 2011 und 2014),
    Kurzform einer Gemeinde („Wolkersdorf“ für „Wolkersdorf im Weinviertel“, „Erlach“ für „Bad Erlach“; `kurzform`) und
    Ortschaft (`ortschaft`). Die erste Stufe mit Treffern entscheidet; gibt es dort mehrere, wird nicht geraten, sondern
    „nicht zugeordnet“ gemeldet, außer ein Bundesland oder die anderen Orte desselben Titels (`naehe`, höchstens `NAEHE_KM` Kilometer
    entfernt) lassen genau einen übrig. Kurzform und Ortschaft gelten nur dann, wenn sie so eindeutig sind (und, wo es andere Orte
    im Titel gibt, bei ihnen liegen)."""

    def __init__(self, geo: dict) -> None:
        self.geo = geo
        self.ziffer = geo["land_nach_ziffer"]
        self.mitte = {l["name"]: l["mitte"] for l in geo["laender"]}
        self.frueher = geo.get("frueher", {})
        self.ortschaften = geo.get("ortschaften", {})
        self.gefragt: set[str] = set()  # alle Namen, nach denen gesucht wurde (`--ortsnamen`)

    def _gemeinden(self, name: str, land: str | None) -> list[dict]:
        aus = []
        for n in namensvarianten(name):
            aus += [{"name": n, "gemeinde": n, "land": self.ziffer[t[0][0]], "x": t[1], "y": t[2]}
                    for t in self.geo["gemeinden"].get(n, [])]
        return [k for k in aus if land is None or k["land"] == land]

    def _kurzformen(self, name: str, land: str | None) -> list[dict]:
        aus = []
        for n in namensvarianten(name):
            for g in self.geo["gemeinden"]:
                if g.startswith(n + " ") or g == "Bad " + n:
                    aus += self._gemeinden(g, land)
        return list({(k["gemeinde"], k["x"]): k for k in aus}.values())

    def _historisch(self, quelle: dict, name: str, land: str | None, art: str) -> list[dict]:
        aus = []
        for n in namensvarianten(name):
            for e in quelle.get(n, []):
                if land is None or self.ziffer[e["gkz"][0]] == land:
                    aus.append({"name": e["name"], "gemeinde": e["gem"], "land": self.ziffer[e["gkz"][0]], "x": e["x"], "y": e["y"],
                                "kz": e["kz"], "gkz": e["gkz"], "stand": e.get("stand"), "art": art})
        return aus

    @staticmethod
    def _nah(k: dict, naehe: list[tuple[float, float]]) -> bool:
        return any(((k["x"] - x) ** 2 + (k["y"] - y) ** 2) ** 0.5 <= NAEHE_KM for x, y in naehe)

    def suchen(self, ort: str, land: str | None = None, naehe: list[tuple[float, float]] | None = None,
               stufen: tuple[str, ...] = STUFEN_ALLE) -> tuple[dict | None, str]:
        """Ergebnis: ({name, gemeinde, land, x, y, art, hinweis, seite} oder None, Grund). `land` schränkt die Suche auf ein Bundesland
        ein, `naehe` (Punkte der anderen, schon zugeordneten Orte desselben Titels) hilft bei mehreren Treffern und prüft Kurzform
        und Ortschaft; `stufen` begrenzt die Stufen (siehe die Klasse)."""
        self.gefragt.add(ort)
        if ort == "Wien" and land in (None, "Wien"):
            x, y = self.mitte["Wien"]
            return {"gemeinde": "Wien", "land": "Wien", "x": x, "y": y, "art": "gemeinde", "hinweis": None}, ""
        schwach = ("kurzform", "ortschaft")
        for stufe_ in stufen:
            if stufe_ == "gemeinde":
                kand = self._gemeinden(ORT_GEMEINDE.get(ort, ort), land)
            elif stufe_ == "schreibung":
                ab = TITEL_ABWEICHUNG.get(ort)
                kand = self._gemeinden(ab[0], land) if ab else []
            elif stufe_ == "frueher":
                kand = self._historisch(self.frueher, ort, land, "frueher")
            elif stufe_ == "kurzform":
                kand = self._kurzformen(ort, land)
            else:
                kand = self._historisch(self.ortschaften, ort, land, "ortschaft")
            if naehe and (len(kand) > 1 or stufe_ in schwach):
                kand = [k for k in kand if self._nah(k, naehe)]
            if not kand:
                continue
            if len({(k["gemeinde"], k["x"], k["y"]) for k in kand}) > 1:
                namen = ", ".join(f"{k['gemeinde']} ({k['land']})" for k in kand)
                bez = {"gemeinde": "Gemeinden dieses Namens", "schreibung": "Gemeinden", "frueher": "frühere Gemeinden dieses Namens",
                       "kurzform": "Gemeinden, deren Name so beginnt", "ortschaft": "Ortschaften dieses Namens"}[stufe_]
                return None, f"mehrere {bez}: {namen}"
            k = kand[0]
            if stufe_ == "gemeinde":
                return {"gemeinde": k["gemeinde"], "land": k["land"], "x": k["x"], "y": k["y"], "art": "gemeinde", "hinweis": None}, ""
            return self._treffer(stufe_, ort, k), ""
        return None, "keine Gemeinde, frühere Gemeinde oder Ortschaft dieses Namens" + (f" in {land}" if land else "")

    def _treffer(self, stufe_: str, ort: str, k: dict) -> dict:
        r = {"gemeinde": k["gemeinde"], "land": k["land"], "x": k["x"], "y": k["y"], "art": stufe_}
        if stufe_ == "schreibung":
            gemeint, was, beleg = TITEL_ABWEICHUNG[ort]
            r["hinweis"] = f"Der Titel schreibt „{ort}“, gemeint ist die Gemeinde „{gemeint}“ ({was}). {beleg}"
            r["seite"] = ABWEICHUNG_SEITE.get(ort)
        elif stufe_ == "frueher":
            if k["kz"] == k["gkz"]:
                r["art"] = "umbenannt"
                r["hinweis"] = (f"„{k['name']}“ war im Stand von 1. 1. {k['stand']} der Name der heutigen Gemeinde {k['gemeinde']} "
                                "(gleiche Gemeindekennziffer); der Punkt ist ihr Schwerpunkt damals.")
            else:
                r["hinweis"] = (f"„{k['name']}“ war am 1. 1. {k['stand']} noch eine eigene Gemeinde (Kennziffer {k['kz']}) und ist heute Teil "
                                f"der Gemeinde {k['gemeinde']}; der Punkt ist der Schwerpunkt der früheren Gemeinde.")
        elif stufe_ == "kurzform":
            r["hinweis"] = (f"Der Titel nennt nur „{ort}“; gemeint ist " + ("vermutlich " if BEZIRK_BELEG.get(ort) == "" else "")
                            + f"die Gemeinde {k['gemeinde']}. " + self._beleg(ort, "Gemeinde mit diesem Namensanfang"))
        else:
            r["hinweis"] = (f"„{k['name']}“ ist eine Ortschaft, keine Gemeinde; sie liegt in der Gemeinde {k['gemeinde']} "
                            "(Punkt: Ortschaft). " + self._beleg(ort, "Ortschaft dieses Namens"))
        return r

    @staticmethod
    def _beleg(ort: str, was: str) -> str:
        """Satz zum Beleg einer Kurzform- oder Ortschafts-Zuordnung: der Bezirk, den die Kundmachung nennt (`BEZIRK_BELEG`), sonst
        ausdrücklich nur die Eindeutigkeit des Namens."""
        bezirk = BEZIRK_BELEG.get(ort)
        if bezirk:
            return f"Die Kundmachung nennt den Bezirk {bezirk}; die Gemeinde liegt dort."
        ort_text = f"die einzige {was} im Land bzw. in der Nähe der anderen Orte des Titels"
        if bezirk == "":
            return f"Die Kundmachung nennt keinen Bezirk; belegt ist nur, dass es {ort_text} ist."
        return f"Es ist {ort_text}."

    def ergaenzen(self, praefix: str) -> str | None:
        """Der volle Name zu einem abgeschnittenen Ort („Wien-Simm“ → „Wien-Simmering“), wenn genau eine Gemeinde (oder ein
        Wiener Bezirk) so beginnt und das Bruchstück lang genug ist (mindestens vier Buchstaben, bei Wien nach dem Strich drei);
        sonst None. Nur für Titel, die der Datensatz nach `TITEL_MAX` Zeichen abschneidet."""
        kern = praefix[5:] if praefix.startswith("Wien-") else praefix
        if len(kern.strip()) < (3 if praefix.startswith("Wien-") else 4):
            return None
        treffer = [n for n in self.geo["gemeinden"] if n.startswith(praefix)]
        return treffer[0] if len(treffer) == 1 else None


def gw_suchen(orte: Orte, ort: str, land: str = "Niederösterreich") -> tuple[dict | None, str, str]:
    """Die Gemeinde zu einem Namen der Gruppe `gemeindewappen-noe` (Karte und Hinweis `gemeindeBesteht` stützen sich auf diese eine Funktion): Ergebnis
    (Treffer wie `Orte.suchen` oder None, Grund, Status) mit dem Status `heute`, `frueher`, `umbenannt` oder `unbekannt`. Erst die Tafel `GW_ZUORDNUNG`
    (belegte Einzelfälle), sonst `Orte.suchen` mit den Stufen der Gemeindeliste: heutige Gemeinde und Schreibweise (`heute`), frühere Gemeinde (`frueher`,
    bei gleicher Gemeindekennziffer `umbenannt`), Kurzform nur mit Bezirk im Wortlaut (`BEZIRK_BELEG`, nicht der leere: dort bleibt es `unbekannt`),
    Ortschaft nie (`unbekannt`)."""
    z = GW_ZUORDNUNG.get(ort)
    if z is not None:
        kand = orte._gemeinden(z[0], land)
        if z[1] == "Ortschaft im Bezirk des Wortlauts":
            ziffern = GW_BEZIRK_ZIFFERN[ort]
            os_ = [e for e in orte.ortschaften.get(ort, []) if e["gkz"].startswith(ziffern)]
            kand = [k for k in kand if any(e["gem"] == k["gemeinde"] for e in os_)] if len(os_) == 1 else []
        if len({(k["gemeinde"], k["x"], k["y"]) for k in kand}) == 1:
            k = kand[0]
            r = {"gemeinde": k["gemeinde"], "land": k["land"], "x": k["x"], "y": k["y"], "art": "schreibung",
                 "hinweis": f"Der Kurztitel nennt „{ort}“, gemeint ist die Gemeinde „{z[0]}“ ({z[1]}). {z[2]}", "seite": None}
            return r, "", z[3]
    r, grund = orte.suchen(ort, land)
    if r is None:
        return None, grund, "unbekannt"
    art = r["art"]
    if art in ("gemeinde", "schreibung"):
        return r, "", "heute"
    if art == "umbenannt":
        return r, "", "umbenannt"
    if art == "frueher":
        return r, "", "frueher"
    if art == "kurzform" and BEZIRK_BELEG.get(ort):
        return r, "", "heute"
    return r, "", "unbekannt"


GW_BLOCK = re.compile(r"(?m)^  \{ ")
GW_NUMMER = re.compile(r'\bgesetzesnummer := "(\d+)"')
GW_TITEL_ORT = re.compile(r'^  \{ titel := "((?:[^"\\]|\\.)*)", titelVor := "(?:[^"\\]|\\.)*", ort := "((?:[^"\\]|\\.)*)"')
GW_GEMEINDE_FELD = re.compile(r'\n    gemeinde := "((?:[^"\\]|\\.)*)"')


def gemeindewappen_instanzen(pfad: Path) -> dict[str, dict]:
    """Gesetzesnummer → {"titel": Kurztitel, "ort": Name der Gemeinde nach dem Kurztitel, "gemeinde": Name im Wortlaut} aus den Instanzen der Gruppe
    `gemeindewappen-noe` (`AustrianLawLean/Gruppen/GemeindewappenDaten.lean`, erzeugt von `tools/gruppen_formal.py`). Die Karte liest die Gemeinde also aus
    den Instanzen (dort gilt für Status und Karte dieselbe Zuordnung), nicht noch einmal aus dem Titel; fehlt die Datei, ist das Ergebnis leer."""
    if not pfad.exists():
        return {}
    aus: dict[str, dict] = {}
    for block in GW_BLOCK.split(pfad.read_text(encoding="utf-8"))[1:]:
        m, t, g = GW_NUMMER.search(block), GW_TITEL_ORT.match("  { " + block), GW_GEMEINDE_FELD.search(block)
        if m and t:
            aus[m.group(1)] = {"titel": t.group(1).replace('\\"', '"'), "ort": t.group(2).replace('\\"', '"'),
                               "gemeinde": g.group(1).replace('\\"', '"') if g else None}
    return aus


# --- Grafiken aus Titeln --------------------------------------------------------------------------------------------------

MONATE = {"Januar": 1, "Jänner": 1, "Februar": 2, "März": 3, "April": 4, "Mai": 5, "Juni": 6, "Juli": 7, "August": 8,
          "September": 9, "Oktober": 10, "November": 11, "Dezember": 12}
MONAT_KURZ = ["Jan", "Feb", "Mär", "Apr", "Mai", "Jun", "Jul", "Aug", "Sep", "Okt", "Nov", "Dez"]
MONAT_LANG = ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September", "Oktober", "November", "Dezember"]
_MONAT = re.compile(r"\s[–-]\s(" + "|".join(MONATE) + r")\s+((?:19|20)\d{2})$")
_JAHR_RA = re.compile(r"^Genehmigung des Bundesrechnungsabschlusses für das Jahr ((?:19|20)\d{2})$")
_JAHR = re.compile(r"(?<!\d)(?:19|20)\d{2}(?!\d)")
_STRASSE = re.compile(r"(?<![\w])([ABLS])\s?(\d{1,3})(?:\s?([a-z]))?(?![\w])")
_BEREICH = re.compile(r"\bim Bereich (?:der|des) (?:Stadtgemeinden|Stadtgemeinde|Marktgemeinden|Marktgemeinde|Gemeinden|Gemeinde|"
                      r"Statutarstadt|Landeshauptstadt|Freistadt|Städte|Stadt) (.+)$")
_GRAD = re.compile(r"^Akademischer Grad(?: und Universitätslehrgang)? [„\"]([^“”\"„]+?)(?:[“”\"]|\s+\(|$)")
_NENNWERT = re.compile(r"^Ausgabe von Scheidemünzen zu (\d+) (Schilling|Groschen)\b")
STRASSEN_KLASSE = {"A": "Autobahn", "S": "Schnellstraße", "B": "Bundesstraße", "L": "Landesstraße"}


def glatt(titel: str) -> str:
    """Titel ohne doppelte Leerzeichen (das RIS setzt sie teils im Kurztitel)."""
    return " ".join(titel.split())


def kaufkraft_monat(titel: str) -> tuple[int, int] | None:
    """(Jahr, Monat) am Ende des Titels „… Kaufkraftausgleichszulagen … – April 2010“; sonst None."""
    m = _MONAT.search(glatt(titel))
    return (int(m.group(2)), MONATE[m.group(1)]) if m else None


def rechnungsabschluss_jahr(titel: str) -> int | None:
    """Das Jahr in „Genehmigung des Bundesrechnungsabschlusses für das Jahr 1993“; sonst None."""
    m = _JAHR_RA.match(glatt(titel))
    return int(m.group(1)) if m else None


def jahr_im_titel(titel: str) -> int | None:
    """Die Jahreszahl im Titel, wenn genau eine (19xx oder 20xx) darin steht; bei keiner oder mehreren None."""
    jahre = set(_JAHR.findall(glatt(titel)))
    return int(next(iter(jahre))) if len(jahre) == 1 else None


def strassen_im_titel(titel: str) -> list[str]:
    """Die Straßen, die der Titel nennt, einheitlich geschrieben: „A 2“, „S 33“, „B 70b“, „L 209“ (in der Reihenfolge des Titels)."""
    aus = [f"{k} {n}{s}" for k, n, s in _STRASSE.findall(glatt(titel))]
    return list(dict.fromkeys(aus))


def strassen_schluessel(name: str) -> tuple[int, int, str]:
    """Sortierung: Autobahnen, Schnellstraßen, Bundesstraßen, Landesstraßen; dann nach Nummer."""
    m = re.fullmatch(r"([ASBL]) (\d+)([a-z]?)", name)
    return ("ASBL".index(m.group(1)), int(m.group(2)), m.group(3)) if m else (9, 0, name)


def strassen_orte(titel: str) -> tuple[list[str], bool]:
    """Die Gemeinden, die der Titel einer Straßenverlaufs-Verordnung nennt („… im Bereich der Gemeinden A, B und C“), und ob der
    letzte Name wegen eines abgeschnittenen Titels unsicher ist. Nennt der Titel keinen Bereich, ist die Liste leer."""
    gekuerzt = len(titel) >= TITEL_MAX
    m = _BEREICH.search(glatt(titel))
    if not m:
        return [], False
    namen = [n.strip() for n in re.split(r",\s*|\s+und\s+", m.group(1)) if n.strip()]
    return list(dict.fromkeys(ort_normal(n) for n in namen)), gekuerzt


def grad_art(titel: str) -> str | None:
    """Der Grad im Titel „Akademischer Grad „Master of Science (Finance)“, …“ ohne den Zusatz in Klammern: „Master of Science“."""
    m = _GRAD.match(glatt(titel))
    return re.sub(r"\s*\([^)]*\)\s*$", "", m.group(1)).strip() if m else None


def nennwert(titel: str) -> tuple[str, int] | None:
    """(Einheit, Wert) in „Ausgabe von Scheidemünzen zu 500 Schilling …“; sonst None."""
    m = _NENNWERT.match(glatt(titel))
    return (m.group(2), int(m.group(1))) if m else None


def vfgh_art(titel: str) -> str:
    """Art der Kundmachung nach dem Titelanfang: Aufhebung, Ausspruch, Feststellung (einer Verfassungs- oder Gesetzwidrigkeit),
    Kompetenzfeststellung; sonst „andere“. Die Wörter stehen so im Titel; ob sie rechtlich dasselbe meinen, wertet die Grafik nicht."""
    t = glatt(titel)
    if t.startswith("Kompetenzfeststellung durch den VfGH"):
        return "Kompetenzfeststellung"
    m = re.match(r"VfGH\s*[-–]\s*(Aufhebung|Ausspruch|Feststellung)\b", t)
    return m.group(1) if m else "andere"


def vfgh_wortlaut(titel: str) -> str:
    """Bei einem Ausspruch oder einer Feststellung: ob der Titel „verfassungswidrig“, „gesetzwidrig“ (auch als „…widrigkeit“), beides
    oder keines davon nennt."""
    t = glatt(titel).casefold()
    v, g = "verfassungswidrig" in t, "gesetzwidrig" in t
    return "verfassungswidrig und gesetzwidrig" if v and g else "verfassungswidrig" if v else "gesetzwidrig" if g else "nicht im Titel"


def _eintraege(zeilen: list[dict], schluessel, ohne_label: str, ordnung=None) -> tuple[list[dict], list[dict]]:
    """Zählt Zeilen nach `schluessel(titel)` (ein Wort, eine Liste von Wörtern oder None). Ergebnis: Einträge {label, n, zeilen} in der
    Reihenfolge von `ordnung` (Funktion label → Schlüssel; sonst nach Zahl, dann Name) und die Einträge ohne Wert."""
    je: dict[str, list[int]] = {}
    for i, z in enumerate(zeilen):
        w = schluessel(z["titel"])
        for label in ([w] if isinstance(w, str) else (w or [])):
            je.setdefault(label, []).append(i)
    ein = [{"label": k, "n": len(v), "zeilen": v} for k, v in je.items()]
    ein.sort(key=(lambda e: ordnung(e["label"])) if ordnung else (lambda e: (-e["n"], e["label"])))
    ohne = [{"zeile": i, "grund": ohne_label} for i, z in enumerate(zeilen) if not schluessel(z["titel"])]
    return ein, ohne


def _tafel(titel: str, zeilen: list[dict], schluessel, ohne_label: str, ordnung=None, hinweis: str = "") -> dict:
    ein, ohne = _eintraege(zeilen, schluessel, ohne_label, ordnung)
    return {"titel": titel, "eintraege": ein, "ohne": ohne, "hinweis": hinweis}


def _balken(titel: str, was: str, tafeln: list[dict]) -> dict:
    return {"art": "balken", "titel": titel, "was": was, "tafeln": tafeln, "raster": None, "leiste": None, "text": []}


def grafik_kaufkraft(zeilen: list[dict]) -> dict:
    """Raster Jahr × Monat: welche Monatsverordnungen es gibt und wo zwischen dem ersten und dem letzten Monat eine Lücke ist."""
    je: dict[tuple[int, int], list[int]] = {}
    ohne = []
    for i, z in enumerate(zeilen):
        jm = kaufkraft_monat(z["titel"])
        if jm:
            je.setdefault(jm, []).append(i)
        else:
            ohne.append({"zeile": i, "grund": "kein Monat und Jahr am Ende des Titels"})
    ersten, letzten = min(je), max(je)
    reihen, luecken, mehrfach = [], [], 0
    for jahr in range(ersten[0], letzten[0] + 1):
        zellen = []
        for monat in range(1, 13):
            z = je.get((jahr, monat), [])
            innen = ersten <= (jahr, monat) <= letzten
            status = "da" if z else ("luecke" if innen else "aussen")
            if len(z) > 1:
                mehrfach += 1
            if status == "luecke":
                luecken.append((jahr, monat))
            zellen.append({"n": len(z), "zeilen": z, "status": status})
        reihen.append({"label": str(jahr), "zellen": zellen})
    monate_innen = (letzten[0] - ersten[0]) * 12 + letzten[1] - ersten[1] + 1
    text = [f"{len(je)} verschiedene Monate von {MONAT_LANG[ersten[1] - 1]} {ersten[0]} bis {MONAT_LANG[letzten[1] - 1]} {letzten[0]}"
            f" ({monate_innen} Monate im Zeitraum), {len(luecken)} davon ohne Eintrag."]
    if mehrfach:
        text.append(f"{mehrfach} {'Monat hat' if mehrfach == 1 else 'Monate haben'} mehr als einen Eintrag.")
    return {"art": "raster", "titel": "Monate der Verordnungen",
            "was": "je Monat die Verordnung, deren Titel diesen Monat nennt. Ein Feld mit Zahl ist ein Monat mit Eintrag (die Zahl ist die "
                   "Zahl der Einträge), ein gestricheltes Feld ein Monat zwischen dem ersten und dem letzten, zu dem es keinen Eintrag gibt. "
                   "Eine Lücke heißt nur: Der Datensatz hat dazu keinen Eintrag, etwa weil die Verordnung nie ergangen, in dieser Form "
                   "schon aufgehoben oder anders betitelt ist; mehr sagt die Grafik nicht.",
            "raster": {"spalten": MONAT_KURZ, "monate": MONAT_LANG, "zeilen": reihen, "ohne": ohne}, "leiste": None, "tafeln": [],
            "text": text}


def grafik_rechnungsabschluesse(zeilen: list[dict]) -> dict:
    """Jahresleiste: die Jahre, für die ein Gesetz den Bundesrechnungsabschluss genehmigt, und die Jahre dazwischen ohne Eintrag."""
    je: dict[int, list[int]] = {}
    ohne = []
    for i, z in enumerate(zeilen):
        j = rechnungsabschluss_jahr(z["titel"])
        if j:
            je.setdefault(j, []).append(i)
        else:
            ohne.append({"zeile": i, "grund": "kein Jahr im erwarteten Wortlaut des Titels"})
    ersten, letzten = min(je), max(je)
    punkte = [{"label": str(j), "n": len(je.get(j, [])), "zeilen": je.get(j, [])} for j in range(ersten, letzten + 1)]
    luecken = [p["label"] for p in punkte if p["n"] == 0]
    text = [f"{len(je)} Jahre von {ersten} bis {letzten}; ohne Eintrag: " + (", ".join(luecken) if luecken else "keines") + "."]
    return {"art": "leiste", "titel": "Genehmigte Jahre",
            "was": "je Jahr das Gesetz, das den Bundesrechnungsabschluss dieses Jahres genehmigt. Ein ausgefülltes Feld ist ein Jahr mit "
                   "Eintrag, ein gestricheltes ein Jahr zwischen dem ersten und dem letzten, zu dem es keinen Eintrag gibt. Eine Lücke heißt "
                   "nur: Der Datensatz hat dazu keinen Eintrag (ein Gesetz kann aufgehoben, anders betitelt oder zusammengefasst sein).",
            "raster": None, "leiste": {"punkte": punkte, "ohne": ohne}, "tafeln": [], "text": text}


def grafik_section_control(zeilen: list[dict]) -> dict:
    ohne_s = "keine Straßennummer im Titel (benannt nach Tunnel, Brücke oder Ort)"
    return _balken(
        "Messstrecken nach Straße und Jahr",
        "wie viele dieser Verordnungen im Titel eine Autobahn oder Schnellstraße nennen und wie viele eine Jahreszahl. Die Karte "
        "darüber zählt die Orte, die Titel und Text der Verordnungen nennen (aus den Instanzen im Modell). Die meisten Titel nennen einen "
        "Tunnel, eine Brücke oder einen Knoten, keine Gemeinde, und nur wenige Ortsnamen sind eindeutig einer Gemeinde zuzuordnen; was nicht "
        "eindeutig ist, steht unter „nicht zugeordnet“ und nicht auf der Karte.",
        [_tafel("Straße im Titel", zeilen, lambda t: strassen_im_titel(t), ohne_s, lambda l: strassen_schluessel(l),
                "Straßen, die ein Titel nennt; die meisten Titel nennen keine."),
         _tafel("Jahreszahl im Titel", zeilen, lambda t: str(jahr_im_titel(t)) if jahr_im_titel(t) else None,
                "keine oder mehrere Jahreszahlen im Titel", lambda l: int(l),
                "Die Jahreszahl steht im Titel (meist das Jahr der Verordnung); das ist nicht das Datum des Inkrafttretens.")])


def grafik_strassenverlauf(zeilen: list[dict]) -> dict:
    def klasse(*buchstaben: str):
        return lambda t: [s for s in strassen_im_titel(t) if s[0] in buchstaben]
    ohne_s = "keine Straße im Titel erkennbar"
    tafeln = [_tafel("Autobahnen und Schnellstraßen", zeilen, klasse("A", "S"), ohne_s, strassen_schluessel),
              _tafel("Bundes- und Landesstraßen", zeilen, klasse("B", "L"), ohne_s, strassen_schluessel)]
    ohne = [{"zeile": i, "grund": ohne_s} for i, z in enumerate(zeilen) if not strassen_im_titel(z["titel"])]
    tafeln[0]["ohne"], tafeln[1]["ohne"] = ohne, []  # „ohne“ gilt für beide Tafeln zusammen: Titel ganz ohne Straße
    return _balken(
        "Straßenverläufe nach Straße",
        "wie viele Verordnungen den Verlauf der jeweiligen Straße bestimmen (eine Verordnung zählt bei jeder Straße, die ihr Titel nennt). "
        "Die Karte darüber zählt die Gemeinden, die der Titel nennt.", tafeln)


def grafik_grade(zeilen: list[dict]) -> dict:
    return _balken("Akademische Grade nach Art",
                   "wie oft welcher akademische Grad im Titel steht (ohne den Zusatz in Klammern, etwa das Fach). Es sind die Grade der "
                   "Verordnungen, nicht der Absolventen.",
                   [_tafel("Grad im Titel", zeilen, grad_art, "Grad im Titel nicht erkennbar")])


def grafik_muenzen(zeilen: list[dict]) -> dict:
    def ordnung(label: str) -> tuple[int, int]:
        wert, einheit = label.split(" ")
        return (0 if einheit == "Groschen" else 1, int(wert))
    return _balken("Scheidemünzen nach Nennwert",
                   "wie viele Bundesgesetze eine Scheidemünze mit diesem Nennwert ausgeben, von den Groschen zu den Schilling. Es zählt die Zahl "
                   "der Gesetze, nicht die der geprägten Münzen.",
                   [_tafel("Nennwert", zeilen, lambda t: " ".join(map(str, reversed(nennwert(t)))) if nennwert(t) else None,
                           "kein Nennwert im Titel", ordnung)])


def grafik_vfgh(zeilen: list[dict]) -> dict:
    nur_ausspruch = lambda t: vfgh_wortlaut(t) if vfgh_art(t) in ("Ausspruch", "Feststellung") else None
    ordn = {"Aufhebung": 0, "Ausspruch": 1, "Feststellung": 2, "Kompetenzfeststellung": 3, "andere": 4}
    tafel2 = _tafel("Bei „Ausspruch“ und „Feststellung“: was der Titel nennt", zeilen, nur_ausspruch, "weder Ausspruch noch Feststellung",
                    hinweis="Nur Kundmachungen, die als „Ausspruch“ oder „Feststellung“ betitelt sind; „nicht im Titel“ heißt: Der (oft "
                            "gekürzte) Titel nennt weder „verfassungswidrig“ noch „gesetzwidrig“.")
    tafel2["ohne"] = []  # die übrigen sind keine Aussprüche
    return _balken("VfGH-Kundmachungen nach Art",
                   "wie viele Kundmachungen mit „Aufhebung“, „Ausspruch“, „Feststellung“ oder „Kompetenzfeststellung“ beginnen (nach dem Wort „VfGH“). Ob die Kundmachung "
                   "Bundes- oder Landesrecht betrifft, steht im Titel nicht eindeutig; darum fehlt diese Teilung.",
                   [_tafel("Art nach dem Titelanfang", zeilen, vfgh_art, "", lambda l: ordn[l]), tafel2])


GRAFIKEN = {"kaufkraft": grafik_kaufkraft, "rechnungsabschluesse": grafik_rechnungsabschluesse,
            "section-control": grafik_section_control, "strassenverlauf": grafik_strassenverlauf, "grade": grafik_grade,
            "muenzen": grafik_muenzen, "vfgh": grafik_vfgh}


# --- Daten der Seiten -----------------------------------------------------------------------------------------------------


def ris_link(e: dict) -> str:
    return RIS_GESETZ.format(kreis=LAND_KREIS[e["kreis"]], nr=e["gesetzesnummer"])


def zahl(n: int) -> str:
    return f"{n:,}".replace(",", " ") if n >= 10000 else str(n)


def stufe(n: int, hoechst: int) -> int:
    """Farbstufe 1..STUFEN (0 = keine) für `n` bei höchstens `hoechst`; gleich breite Stufen, damit die Legende lesbar bleibt."""
    if n <= 0 or hoechst <= 0:
        return 0
    return min(STUFEN, 1 + (n - 1) * STUFEN // hoechst)


def stufen_grenzen(hoechst: int) -> list[str]:
    """Beschriftung der Farbstufen, z. B. „1–12“."""
    aus = []
    for s in range(1, STUFEN + 1):
        werte = [n for n in range(1, hoechst + 1) if stufe(n, hoechst) == s]
        if werte:
            aus.append(f"{werte[0]}–{werte[-1]}" if werte[0] != werte[-1] else str(werte[0]))
        else:
            aus.append("")
    return aus


SC_BLOCK = re.compile(r"(?m)^  \{ ")
SC_NUMMER = re.compile(r'\bgesetzesnummer\s*:=\s*"(\d+)"')
SC_ORTE = re.compile(r"\n    orte := \[(.*?)\],\n")
SC_ORT = re.compile(r'⟨"((?:[^"\\]|\\.)*)", \.(ort|knoten|anschlussstelle|bauwerk), \.(titel|text)⟩')
SC_STRASSEN = re.compile(r"\n    titelStrasse := .*?strassen := (none|some \[(.*?)\]),\n")
SC_STRASSE = re.compile(r"⟨\.(autobahn|schnellstrasse), (\d+)⟩")
SC_ABSCHNITTE = re.compile(r"\n    abschnitte := (?:none|some \[(.*?)\]),\n")
SC_ABSCHNITT = re.compile(r'⟨(?:some "[^"]*"|none), (?:true|false), (?:some "[^"]*"|none), (\d+), (\d+), (?:some "[^"]*"|none)⟩')
# Die Länder, durch die die Straße führt (nur die Straßen, deren Verlauf die Titel der Gruppe `strassenverlauf` eindeutig auf diese Länder
# beschränken); sie entscheiden bei mehrdeutigen Namen („Gmünd“, „Heiligenkreuz“) und weisen Treffer in anderen Ländern ab („Urfahr“).
SC_STRASSE_LAENDER = {"A 7": {"Oberösterreich"}, "A 8": {"Oberösterreich"}, "A 9": {"Oberösterreich", "Steiermark"},
                      "A 10": {"Salzburg", "Kärnten"}, "A 12": {"Tirol"}, "A 14": {"Vorarlberg"}, "A 21": {"Niederösterreich"},
                      "A 23": {"Wien"}, "S 6": {"Niederösterreich", "Steiermark"}, "S 33": {"Niederösterreich"}}
SC_ABSTAND_KM = 10.0  # um so viel darf ein Treffer, der keine Gemeinde mit diesem Namen ist, weiter weg liegen als die längste Messstrecke


def mehrdeutige_gemeinden(orte: Orte, name: str) -> list[dict]:
    """Alle Gemeinden, die `name` heißen oder deren Name so beginnt („Gmünd“: Gmünd und Gmünd in Kärnten)."""
    return list({(k["gemeinde"], k["land"]): k for k in orte._gemeinden(name, None) + orte._kurzformen(name, None)}.values())


def mehrdeutig(orte: Orte, name: str) -> list[tuple[str, str]]:
    """Gemeinde und Land, wenn der Name mehr als eine Gemeinde meint (sonst leer)."""
    k = mehrdeutige_gemeinden(orte, name)
    return sorted((x["gemeinde"], x["land"]) for x in k) if len(k) > 1 else []


def section_control_instanzen(pfad: Path) -> dict[str, dict]:
    """Gesetzesnummer → {"orte": [(Name, Art, Herkunft)], "strassen": ["A 2", …]} aus den Instanzen der Gruppe `section-control`
    (`AustrianLawLean/Gruppen/SectionControlDaten.lean`, erzeugt von `tools/gruppen_formal.py`). Die Karte liest die Ortsangaben also aus den
    Instanzen (Titel und Text der Verordnungen), nicht noch einmal aus dem RIS; fehlt die Datei, ist das Ergebnis leer."""
    if not pfad.exists():
        return {}
    aus: dict[str, dict] = {}
    for block in SC_BLOCK.split(pfad.read_text(encoding="utf-8"))[1:]:
        m = SC_NUMMER.search(block)
        if not m:
            continue
        o = SC_ORTE.search(block)
        st = SC_STRASSEN.search(block)
        ab = SC_ABSCHNITTE.search(block)
        laengen = [abs(int(b) - int(a)) / 1000 for a, b in SC_ABSCHNITT.findall(ab.group(1) or "")] if ab else []
        aus[m.group(1)] = {
            "laenge_km": max(laengen, default=None),
            "orte": [(n.replace('\\"', '"'), a, h) for n, a, h in SC_ORT.findall(o.group(1))] if o else [],
            "strassen": [f"{'A' if a == 'autobahn' else 'S'} {n}" for a, n in SC_STRASSE.findall(st.group(2) or "")] if st else []}
    return aus


SV_TITEL = re.compile(r'\{ titel := "((?:[^"\\]|\\.)*)"')
SV_STRASSEN_FELD = re.compile(r"\n    strassen := \[(.*?)\], strassenLangtitel := \[(.*?)\],\n")
SV_TITELHINWEIS = re.compile(r'titelHinweis := (?:some "((?:[^"\\]|\\.)*)"|none)')
SV_STRASSE_ART = re.compile(r'⟨\.(autobahn|schnellstrasse|bundesstrasse|landesstrasse), (\d+), "([a-z]?)"⟩')
SV_GEMEINDEN = re.compile(r"\n    gemeinden := \[(.*?)\],\n    laender := \[(.*?)\],")
SV_NAME = re.compile(r'"((?:[^"\\]|\\.)*)"')


def strassenverlauf_instanzen(pfad: Path) -> dict[str, dict]:
    """Gesetzesnummer → {"titel": Titel, "strassen": ["A 1", …], "orte": [(Name, "ort", "text")], "laender": {…}, "hinweis": …} aus den Instanzen der
    Gruppe `strassenverlauf` (`AustrianLawLean/Gruppen/StrassenverlaufDaten.lean`, erzeugt von `tools/gruppen_formal.py`). Die Gemeinden und
    Länder stehen dort aus dem Kurztitel, dem Langtitel und dem Wortlaut der Verordnung; die Karte liest sie von dort und nicht noch einmal aus
    dem (auf 100 Zeichen gekürzten) Titel. Die Straßen sind die, die gelten (`Verordnung.strassenGelten`): die des Kurztitels, wo der Langtitel
    sie bestätigt oder keine nennt, sonst die des Langtitels (bei Widerspruch steht der `hinweis`, `strassen_kurztitel` die Straßen des Kurztitels).
    Fehlt die Datei, ist das Ergebnis leer."""
    if not pfad.exists():
        return {}
    aus: dict[str, dict] = {}
    for block in SC_BLOCK.split(pfad.read_text(encoding="utf-8"))[1:]:
        m, t, st, g = SC_NUMMER.search(block), SV_TITEL.match("{ " + block), SV_STRASSEN_FELD.search(block), SV_GEMEINDEN.search(block)
        if not (m and t and g):
            continue
        entsp = lambda x: x.replace('\\"', '"')
        namen = lambda x: [f"{ {'autobahn': 'A', 'schnellstrasse': 'S', 'bundesstrasse': 'B', 'landesstrasse': 'L'}[a] } {n}{s}"
                           for a, n, s in SV_STRASSE_ART.findall(x)]
        kurz, lang = (namen(st.group(1)), namen(st.group(2))) if st else ([], [])
        gelten = kurz if not lang or all(k in lang for k in kurz) else lang      # wie `Verordnung.strassenGelten`
        h = SV_TITELHINWEIS.search(block)
        aus[m.group(1)] = {
            "titel": entsp(t.group(1)),
            "strassen": gelten, "strassen_kurztitel": kurz,
            "hinweis": entsp(h.group(1)) if h and h.group(1) else None,
            "orte": [(entsp(n), "ort", "text") for n in SV_NAME.findall(g.group(1))],
            "laender": {entsp(n) for n in SV_NAME.findall(g.group(2))}}
    return aus


MS_TITELGEMEINDE = re.compile(r'\n    titelStufe := .*?, titelGemeinde := (?:some "((?:[^"\\]|\\.)*)"|none),\n')
MS_LESARTEN = re.compile(r"\blesarten := \[(.*?)\],\n    verleihungen := ")
MS_LESART = re.compile(r'\("((?:[^"\\]|\\.)*)", "((?:[^"\\]|\\.)*)"\)')
# Seite unter „Abweichungen im RIS“ zu den Schreibfehlern der Markt- und Stadterhebungen (Gesetzesnummer → Seite); dazu ein Satz, der den Fehler benennt.
MS_ABWEICHUNG_SEITE = {
    "20000402": "ris-abweichungen/lgbl-bgld-1993-63-sankt-michael.html",
    "20000410": "ris-abweichungen/lgbl-bgld-1971-20-heiligenkreuz.html",
    "20000424": "ris-abweichungen/lgbl-bgld-1977-10-jennersdorf.html",
}
MS_VERLEIHUNGEN = re.compile(r"\n    verleihungen := \[(.*)\] \},?\n")
MS_VERLEIHUNG = re.compile(r'⟨"((?:[^"\\]|\\.)*)", \.(markt|stadt), "((?:[^"\\]|\\.)*)", (?:none|some \.(?:markt|stadt)), (?:true|false), (?:none|some "(?:[^"\\]|\\.)*")⟩')
MS_LAENDER = {"burgenland": "Burgenland", "salzburg": "Salzburg", "tirol": "Tirol", "vorarlberg": "Vorarlberg"}
MS_SANKT = re.compile(r"^St (?=[A-ZÄÖÜ])")   # „St Johann im Pongau“ (ohne Punkt) im Wortlaut der Stadterhebung, Statistik Austria schreibt „Sankt“


def markt_stadt_instanzen(pfad: Path) -> dict[str, dict]:
    """Gesetzesnummer → {"land": "Burgenland", "titel_gemeinde": …, "verleihungen": [(Gemeinde, "markt"|"stadt", Bezeichnung)]} aus den Instanzen der
    Gruppe `markt-stadterhebung` (`AustrianLawLean/Gruppen/MarktStadtDaten.lean`, erzeugt von `tools/gruppen_formal.py`). Die Karte liest die
    Gemeinden also aus den Instanzen (dem Wortlaut der Rechtsakte), nicht noch einmal aus dem RIS; fehlt die Datei, ist das Ergebnis leer."""
    if not pfad.exists():
        return {}
    aus: dict[str, dict] = {}
    for block in SC_BLOCK.split(pfad.read_text(encoding="utf-8"))[1:]:
        m = SC_NUMMER.search(block)
        land = re.search(r"\bland := \.(\w+)", block)
        v = MS_VERLEIHUNGEN.search(block)
        if not m or not land or not v:
            continue
        tg = MS_TITELGEMEINDE.search(block)
        les = MS_LESARTEN.search(block)
        aus[m.group(1)] = {"nr": m.group(1), "land": MS_LAENDER[land.group(1)], "titel_gemeinde": tg.group(1).replace('\\"', '"') if tg and tg.group(1) else None,
                           "lesarten": {r: g for r, g in MS_LESART.findall(les.group(1))} if les else {},
                           "verleihungen": [(n.replace('\\"', '"'), st, b.replace('\\"', '"')) for n, st, b in MS_VERLEIHUNG.findall(v.group(1))]}
    return aus


def ms_orte_zuordnen(orte: Orte | None, inst: dict | None) -> list[tuple[str, dict | None, str, str, str]]:
    """Die Gemeinden eines Rechtsakts der Gruppe `markt-stadterhebung` als (Name, Treffer, Grund, Stufe, Bezeichnung): Name wörtlich wie im Wortlaut,
    gesucht nur als heutige Gemeinde (oder Schreibweise, `St.`/`St` für `Sankt`) im Land des Rechtsakts; nie geraten. Schreibt das RIS den Namen anders
    als das gedruckte Landesgesetzblatt (Lesart der Instanz, Seite unter `ris-abweichungen/`), gilt der Name des Landesgesetzblatts, mit Hinweis.
    Nennt der Wortlaut den Namen anders als der Titel (Schreibfehler), gilt die Gemeinde, die der Titel nennt, wenn es sie gibt, mit Hinweis."""
    if not inst:
        return []
    ergebnis = []
    lesarten = inst.get("lesarten", {})
    seite = MS_ABWEICHUNG_SEITE.get(inst.get("nr", ""))
    for name, stufe_, bez in inst["verleihungen"]:
        if name in lesarten:
            t, grund = orte.suchen(MS_SANKT.sub("Sankt ", lesarten[name]), inst["land"], stufen=STUFEN_STARK) if orte else (None, "keine Geodaten")
            if t is not None:
                t = {**t, "seite": seite, "hinweis": f"Das RIS schreibt „{name}“ (Schreibfehler im RIS); das Landesgesetzblatt schreibt „{lesarten[name]}“, gemeint ist die Gemeinde {t['gemeinde']}."}
                grund = ""
            ergebnis.append((name, t, grund, stufe_, bez))
            continue
        t, grund = orte.suchen(MS_SANKT.sub("Sankt ", name), inst["land"], stufen=STUFEN_STARK) if orte else (None, "keine Geodaten")
        tg = inst["titel_gemeinde"]
        if t is None and orte and tg and len(inst["verleihungen"]) == 1 and tg != name:
            t2, _ = orte.suchen(MS_SANKT.sub("Sankt ", tg), inst["land"], stufen=STUFEN_STARK)
            if t2 is not None:
                t = {**t2, "hinweis": f"Der Wortlaut schreibt „{name}“ (Schreibfehler im RIS); gemeint ist die Gemeinde {t2['gemeinde']}, so heißt sie im Titel.", "seite": seite}
                grund = ""
        elif t is not None and orte and tg and len(inst["verleihungen"]) == 1 and tg != name and seite:
            t = {**t, "seite": seite, "hinweis": f"Der Titel im RIS schreibt „{tg}“ (Schreibfehler im RIS); der Wortlaut und das Landesgesetzblatt schreiben „{name}“."}
        ergebnis.append((name, t, grund, stufe_, bez))
    return ergebnis


def karte_daten(geo: dict, zeilen: list[dict]) -> dict:
    """Bundesländer (Zahl der Einträge, die einen Ort im Land nennen) und Orte (Zahl der Einträge je Ort) mit den Zeilen."""
    je_land: dict[str, list[int]] = {}
    je_ort: dict[tuple[str, str, bool], dict] = {}
    wien = next(l["mitte"] for l in geo["laender"] if l["name"] == "Wien")
    for i, z in enumerate(zeilen):
        for o in z["orte"]:
            if o["land"] is None:
                continue
            je_land.setdefault(o["land"], [])
            if i not in je_land[o["land"]]:
                je_land[o["land"]].append(i)
            # Wien als ein Punkt (die Bezirke lägen auf der Karte übereinander); die Bezirke stehen in der Tabelle
            if o["land"] == "Wien":
                name, x, y, ort = "Wien", *wien, False
            elif o["art"] in ("frueher", "ortschaft"):  # ein Ort, der keine heutige Gemeinde ist: eigener, hohler Punkt
                name, x, y, ort = o["name"], o["x"], o["y"], True
            else:
                name, x, y, ort = o["gemeinde"], o["x"], o["y"], False
            p = je_ort.setdefault((o["land"], name, ort), {"name": name, "land": o["land"], "x": x, "y": y, "ort": ort,
                                                           "gemeinde": o["gemeinde"], "zeilen": []})
            if i not in p["zeilen"]:
                p["zeilen"].append(i)
            if "stufe" in o:    # Markt- und Stadterhebungen: bei beiden Stufen derselben Gemeinde gilt die höhere
                p["stufe"] = "stadt" if "stadt" in (o["stufe"], p.get("stufe")) else "markt"
    hoechst = max((len(v) for v in je_land.values()), default=0)
    laender = [{"name": l["name"], "d": l["d"], "mitte": l["mitte"], "n": len(je_land.get(l["name"], [])),
                "stufe": stufe(len(je_land.get(l["name"], [])), hoechst), "zeilen": je_land.get(l["name"], [])}
               for l in geo["laender"]]
    orte = sorted(je_ort.values(), key=lambda p: (-len(p["zeilen"]), p["name"]))
    return {"breite": geo["breite"], "hoehe": geo["hoehe"], "laender": laender,
            "orte": [{**p, "n": len(p["zeilen"])} for p in orte], "stufen": stufen_grenzen(hoechst),
            "quelle": geo["quelle"], "lizenz": geo["lizenz"], "lizenz_url": geo["lizenz_url"], "meta_url": geo["meta_url"]}


def ort_eintrag(name: str | None, gefunden: dict | None) -> dict:
    """Ein Ort in einer Zeile: Name im Titel, Gemeinde, Land, Punkt, Art der Zuordnung, Hinweis und ggf. Seite zur Abweichung im RIS (alles None, wenn nicht zugeordnet)."""
    leer = {"gemeinde": None, "land": None, "x": None, "y": None, "art": None, "hinweis": None, "seite": None}
    return {"name": name, **{k: (gefunden or leer).get(k) for k in leer}}


def _sc_treffer(k: dict, hinweis: str) -> dict:
    return {"gemeinde": k["gemeinde"], "land": k["land"], "x": k["x"], "y": k["y"], "art": "gemeinde", "hinweis": hinweis}


def sc_orte_zuordnen(orte: Orte | None, inst: dict | None) -> list[tuple[str, dict | None, str]]:
    """Die Orte einer Verordnung der Gruppe `section-control` als (Name, Treffer, Grund). Es wird nie geraten: Ein Name, der mehrere
    Gemeinden meint, wird nur zugeordnet, wenn die Straße (`SC_STRASSE_LAENDER`) oder die anderen Orte derselben Verordnung genau eine
    übrig lassen; ein Treffer, der keine Gemeinde dieses Namens ist (Ortschaft, frühere Gemeinde, Kurzform) und in einem Land liegt, durch
    das die Straße nicht führt, oder weiter von den sicheren Orten entfernt als die längste Messstrecke (plus `SC_ABSTAND_KM`), wird
    abgewiesen („Urfahr“ in Leiben, „Hochstraß“ in Stössing)."""
    namen = (inst or {"orte": []})["orte"]
    laender: set[str] | None = None
    for st in (inst or {}).get("strassen", []):
        if st not in SC_STRASSE_LAENDER:
            laender = None
            break
        laender = (laender or set()) | SC_STRASSE_LAENDER[st]
    if (inst or {}).get("laender"):         # die Instanz nennt die berührten Länder selbst (Gruppe `strassenverlauf`)
        laender = set(inst["laender"])
    im_land = (lambda k: laender is None or k["land"] in laender)
    ergebnis: list[tuple[str, dict | None, str]] = []
    for name, art, herkunft in namen:
        if art == "bauwerk":                  # ein Tunnel, eine Brücke oder eine Hochstraße ist keine Gemeinde: nicht geraten
            ergebnis.append((name, None, "Bauwerk (Tunnel, Brücke oder Hochstraße), kein Ort"))
        elif orte and (viele := mehrdeutige_gemeinden(orte, name)) and len(viele) > 1:    # „Gmünd“ gibt es zweimal: nicht den ersten Treffer nehmen
            im = [k for k in viele if im_land(k)]
            im = [k for k in im if k["gemeinde"] == name] or im
            if laender and len({k["gemeinde"] for k in im}) == 1:
                ergebnis.append((name, _sc_treffer(im[0], "Der Name ist mehrdeutig; gewählt ist die einzige dieser Gemeinden in einem Land, "
                                                           "durch das die Straße führt (" + ", ".join(sorted(laender)) + ")."), ""))
            else:
                ergebnis.append((name, None, "Name mehrdeutig: " + "; ".join(sorted(f"{k['gemeinde']} ({k['land']})" for k in viele))))
        else:
            ergebnis.append((name, *(orte.suchen(name, stufen=STUFEN_STARK) if orte else (None, "keine Geodaten"))))
    if not orte:
        return ergebnis
    naehe = [(t["x"], t["y"]) for _, t, _ in ergebnis if t]   # zweiter Durchgang: nur bei den schon zugeordneten Orten derselben Verordnung (Nähe)
    for i, (name, t, grund) in enumerate(ergebnis):
        if t is not None or grund.startswith("Bauwerk"):
            continue
        if grund.startswith("Name mehrdeutig"):
            nah = [k for k in mehrdeutige_gemeinden(orte, name) if naehe and Orte._nah(k, naehe) and im_land(k)]
            nah = [k for k in nah if k["gemeinde"] == name] or nah    # der Gemeinde mit genau diesem Namen den Vorrang, wenn sie nah liegt
            if len({k["gemeinde"] for k in nah}) == 1:
                ergebnis[i] = (name, _sc_treffer(nah[0], "Der Name ist mehrdeutig; gewählt ist die Gemeinde in der Nähe der anderen Orte "
                                                         "dieser Verordnung."), "")
        else:
            gefunden, g2 = orte.suchen(name, naehe=naehe or None)
            if gefunden is None and "/" in name:     # „Spittal/Millstätter See“: der Name vor dem Schrägstrich, nur in der Nähe anderer Orte
                kurz, g3 = orte.suchen(name.split("/")[0], naehe=naehe or None) if naehe else (None, g2)
                if kurz is not None and kurz["art"] == "kurzform":
                    kurz["hinweis"] = (f"Der Titel nennt „{name}“ (eine Anschlussstelle); gemeint ist die Gemeinde {kurz['gemeinde']} "
                                       f"(Name vor dem Schrägstrich, die einzige so beginnende Gemeinde in der Nähe der anderen Orte dieser Verordnung).")
                    gefunden, g2 = kurz, ""
            ergebnis[i] = (name, gefunden, g2)
    sicher = [(t["x"], t["y"]) for _, t, _ in ergebnis if t and t["art"] == "gemeinde" and not t.get("hinweis")]
    laenge = (inst or {}).get("laenge_km")
    for i, (name, t, grund) in enumerate(ergebnis):    # dritter Durchgang: unmögliche Treffer abweisen
        if t is not None and t["art"] == "gemeinde" and (inst or {}).get("laender") and t["land"] not in inst["laender"] and not t.get("hinweis"):
            # nur bei Instanzen, die ihre Länder selbst nennen (Gruppe `strassenverlauf`): Name und Länder der Verordnung widersprechen einander
            ergebnis[i] = (name, None, f"Gemeinde {t['gemeinde']} liegt in {t['land']}, die Verordnung berührt laut Wortlaut nur " + ", ".join(sorted(inst["laender"]))
                           + " (Kurztitel und Wortlaut widersprechen einander)")
            continue
        if t is None or t["art"] == "gemeinde":
            continue
        if not im_land(t):
            ergebnis[i] = (name, None, f"Treffer {t['gemeinde']} liegt in {t['land']}, die Straße führt nicht dorthin")
        elif laenge is not None and sicher:
            d = min(((t["x"] - x) ** 2 + (t["y"] - y) ** 2) ** 0.5 for x, y in sicher)
            if d > laenge + SC_ABSTAND_KM:
                ergebnis[i] = (name, None, f"Treffer {t['gemeinde']} liegt {d:.0f} km von den sicheren Orten, die Messstrecke ist nur {laenge:.1f} km lang")
    return ergebnis


def gruppe_daten(g: dict, mitglieder: list[dict], dk, umfang: dict[tuple[str, str], dict],
                 orte: Orte | None, datei: str | None = None) -> dict:
    """Die Daten der Seite einer Gruppe. `dk` ist die `Deckung` der Umfangskarte (`tools/umfang_karte.py`): dieselbe Zählung der
    Bestimmungen im Modell wie auf der Karte; `datei` die Lean-Datei mit den Instanzen, wenn die Gruppe formal erfasst ist."""
    zeilen = []
    nicht_zugeordnet = []
    instanzen_sc = section_control_instanzen(ROOT / datei) if g["karte"] == "section-control" and datei else {}
    instanzen_ms = markt_stadt_instanzen(ROOT / datei) if g["karte"] == "markt-stadt" and datei else {}
    instanzen_gw = gemeindewappen_instanzen(ROOT / datei) if g["karte"] == "gemeinden" and datei else {}
    instanzen_sv = strassenverlauf_instanzen(ROOT / datei) if g["karte"] == "strassen" and datei else {}
    for e in sorted(mitglieder, key=lambda e: (e["kreis"] != "Bund", e["kreis"], e["titel"].casefold(), e["gesetzesnummer"])):
        schluessel = (e["kreis"], e["gesetzesnummer"])
        x = dk.im_modell(schluessel, e["dokumente"])
        z = {"titel": e["titel"], "href": ris_link(e), "kreis": e["kreis"], "typ": e["typ"], "nr": e["gesetzesnummer"],
             "dokumente": e["dokumente"], "gekuerzt": e.get("gekuerzt", len(e["titel"]) >= TITEL_MAX),
             "modell": x > 0, "x": x, "gruppe": dk.davon_gruppe(schluessel, e["dokumente"]) > 0, "art": None, "orte": []}
        if g["karte"] == "strassen" and datei:
            inst = instanzen_sv.get(e["gesetzesnummer"])
            if inst:    # Kurztitel, Straßen und Gemeinden aus der Instanz (nicht aus dem gekürzten Titel in `site/umfang.json`)
                z["titel"], z["gekuerzt"] = inst["titel"], False
            z["art"] = ", ".join(inst["strassen"]) if inst and inst["strassen"] else "–"
            if inst and inst.get("hinweis"):     # Kurztitel des RIS und Langtitel widersprechen einander: die Zeile sagt es, der Ort trägt den Hinweis
                z["art"] += " (Kurztitel im RIS weicht ab)"
            if inst is None or not inst["orte"]:
                nicht_zugeordnet.append({"zeile": len(zeilen), "ort": None,
                                         "grund": "keine Instanz im Modell" if inst is None else "nennt keine Gemeinde im Titel oder Text"})
            for name, gefunden, grund in sc_orte_zuordnen(orte, inst):
                if gefunden is not None and inst.get("hinweis") and not gefunden.get("hinweis"):
                    gefunden = {**gefunden, "hinweis": inst["hinweis"]}
                z["orte"].append(ort_eintrag(name, gefunden))
                if gefunden is None:
                    nicht_zugeordnet.append({"zeile": len(zeilen), "ort": name, "grund": grund})
        elif g["karte"] in ("notare", "strassen"):
            strassen = g["karte"] == "strassen"
            z["art"] = ", ".join(strassen_im_titel(e["titel"])) or "–" if strassen else notar_art(e["titel"])
            namen, gekuerzt = strassen_orte(e["titel"]) if strassen else notar_orte(e["titel"])
            gekuerzt = gekuerzt and z["gekuerzt"]
            if not namen:
                nicht_zugeordnet.append({"zeile": len(zeilen), "ort": None, "grund": "nennt keine Gemeinde im Titel" if strassen
                                         else "nennt keinen Ort (Verfahren oder Sprengel)"})
            ergebnis: list[tuple[str, dict | None, str]] = []  # je Name: (Name, Treffer, Grund)
            for k, name in enumerate(namen):
                if gekuerzt and k == len(namen) - 1:
                    voll = orte.ergaenzen(name) if orte else None
                    if voll is None:
                        ergebnis.append((name, None, "Titel im Datensatz nach 100 Zeichen abgeschnitten, Ort unvollständig"))
                        continue
                    name = voll  # eindeutig ergänzt; der Titel bleibt gekürzt, der Ort steht mit vollem Namen in der Tabelle
                ergebnis.append((name, *(orte.suchen(name, stufen=STUFEN_STARK) if orte else (None, "keine Geodaten"))))
            if orte:  # zweiter Durchgang: Kurzformen und Ortschaften nur bei den schon zugeordneten Orten desselben Titels
                naehe = [(t["x"], t["y"]) for _, t, _ in ergebnis if t]
                for i, (name, t, grund) in enumerate(ergebnis):
                    if t is None and not grund.startswith("Titel im Datensatz"):
                        ergebnis[i] = (name, *orte.suchen(name, naehe=naehe or None))
            for name, gefunden, grund in ergebnis:
                z["orte"].append(ort_eintrag(name, gefunden))
                if gefunden is None:
                    nicht_zugeordnet.append({"zeile": len(zeilen), "ort": name, "grund": grund})
        elif g["karte"] == "section-control":
            inst = instanzen_sc.get(e["gesetzesnummer"])
            z["art"] = ", ".join(inst["strassen"]) if inst and inst["strassen"] else "–"
            if inst is None or not inst["orte"]:
                nicht_zugeordnet.append({"zeile": len(zeilen), "ort": None,
                                         "grund": "keine Instanz im Modell" if inst is None else "nennt keinen Ort im Titel oder Text"})
            ergebnis = sc_orte_zuordnen(orte, inst)
            for name, gefunden, grund in ergebnis:
                z["orte"].append(ort_eintrag(name, gefunden))
                if gefunden is None:
                    nicht_zugeordnet.append({"zeile": len(zeilen), "ort": name, "grund": grund})
        elif g["karte"] == "markt-stadt":
            inst = instanzen_ms.get(e["gesetzesnummer"])
            ergebnis_ms = ms_orte_zuordnen(orte, inst)
            z["art"] = ", ".join(dict.fromkeys(b for _, _, _, _, b in ergebnis_ms)) or "–"
            if not ergebnis_ms:
                nicht_zugeordnet.append({"zeile": len(zeilen), "ort": None,
                                         "grund": "keine Instanz im Modell" if inst is None else "nennt keine Gemeinde im Wortlaut"})
            for name, gefunden, grund, stufe_, _ in ergebnis_ms:
                z["orte"].append({**ort_eintrag(name, gefunden), "stufe": stufe_})
                if gefunden is None:
                    nicht_zugeordnet.append({"zeile": len(zeilen), "ort": name, "grund": grund})
        elif g["karte"] == "gemeinden":
            inst = instanzen_gw.get(e["gesetzesnummer"])
            if inst:    # der Name der Gemeinde aus der Instanz (Kurztitel des RIS in der Lean-Datei), nicht aus dem gekürzten Titel in `site/umfang.json`
                name = inst["ort"]
                z["titel"], z["gekuerzt"] = inst["titel"], False
                gefunden, grund, _ = gw_suchen(orte, name, g.get("ort_land")) if orte else (None, "keine Geodaten", "unbekannt")
            else:
                muster = g["ort_muster"] if isinstance(g["ort_muster"], list) else [g["ort_muster"]]
                m = next((mm for mm in (re.search(p, e["titel"]) for p in muster) if mm), None)
                name = m.group(1).strip() if m else None
                gefunden, grund = (orte.suchen(name, g.get("ort_land")) if orte and name else (None, "kein Ort im Titel"))
                if z["gekuerzt"]:
                    gefunden, grund = None, "Titel im Datensatz nach 100 Zeichen abgeschnitten"
            z["orte"].append(ort_eintrag(name, gefunden))
            if gefunden is None:
                nicht_zugeordnet.append({"zeile": len(zeilen), "ort": name, "grund": grund})
        zeilen.append(z)
    rechtsgrundlagen = [{"titel": umfang[(k, nr)]["titel"], "href": ris_link(umfang[(k, nr)])}
                        for k, nr in g.get("rechtsgrundlagen", []) if (k, nr) in umfang]
    daten = {"id": g["id"], "pfad": f"gesetze/gruppen/{g['id']}.html", "name": g["name"], "einheit": g["einheit"],
             "beschreibung": g["beschreibung"], "regel": g["regel_text"], "n": len(zeilen),
             "dokumente": sum(z["dokumente"] for z in zeilen), "im_modell": sum(z["modell"] for z in zeilen),
             "dokumente_modell": sum(z["x"] for z in zeilen), "formal": datei is not None, "datei": datei,
             "kreise": sorted({z["kreis"] for z in zeilen}), "rechtsgrundlagen": rechtsgrundlagen,
             "art": g["karte"], "spalte_art": {"notare": "Art", "strassen": "Straße", "section-control": "Straße", "markt-stadt": "Bezeichnung"}.get(g["karte"]), "zeilen": zeilen,
             "nicht_zugeordnet": nicht_zugeordnet, "karte": None, "grafik": None}
    if g["karte"] and orte is not None:
        daten["karte"] = karte_daten(orte.geo, zeilen)
    if g.get("grafik"):
        daten["grafik"] = GRAFIKEN[g["grafik"]](zeilen)
    return daten


def volle_titel(root: Path = ROOT) -> dict[str, str]:
    """„Rechtskreis|Gesetzesnummer“ → voller Kurztitel (`site/gruppen-titel.json`, `tools/gruppen_titel.py`); leer, wenn die Datei fehlt."""
    datei = root / "site" / "gruppen-titel.json"
    return json.loads(datei.read_text(encoding="utf-8")) if datei.exists() else {}


def titel_voll(e: dict, voll: dict[str, str]) -> dict:
    """Der Eintrag mit dem vollen Kurztitel, wenn `site/gruppen-titel.json` ihn kennt; sonst unverändert (und gekürzt, wenn der Titel
    in `site/umfang.json` die Höchstlänge erreicht)."""
    t = voll.get(f"{e['kreis']}|{e['gesetzesnummer']}")
    return {**e, "titel": glatt(t), "gekuerzt": False} if t else e


def _stand(root: Path) -> dict:
    """Der Rechtsstand (`stand/`, je Gesetz eine Datei) als ein Objekt, über tools/stand_daten.py."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import stand_daten

    return stand_daten.laden(root)


def _deckung(root: Path, umfang_liste: list[dict], stand: dict):
    """Was im Modell ist, genau wie auf der Umfangskarte: `stand/` und die Instanzen der formal erfassten Gruppen."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import gruppen_erfasst
    import umfang_karte

    return umfang_karte.Deckung(stand, {(e["kreis"], e["gesetzesnummer"]) for e in umfang_liste},
                                gruppen_erfasst.instanzen(root, umfang_liste))


def _dateien() -> dict[str, str]:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import gruppen_erfasst

    return gruppen_erfasst.dateien()


def alle_daten(root: Path = ROOT, orte: Orte | None = None) -> list[dict]:
    """Je Gruppe die Daten ihrer Seite (Schema: `gruppen` in web/src/content.config.ts). `orte` ersetzt die Geodaten
    (`site/gruppen-geo.json`), etwa um die gesuchten Namen einzusammeln."""
    gruppen = laden(root)
    umfang_datei = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))
    umfang_liste = umfang_datei["gesetze"]
    stand = _stand(root)
    zu = zuordnen(umfang_liste, gruppen)
    dk = _deckung(root, umfang_liste, stand)
    dateien = _dateien()
    umfang = {(e["kreis"], e["gesetzesnummer"]): e for e in umfang_liste}
    geo_datei = root / "site" / "gruppen-geo.json"
    if orte is None and geo_datei.exists():
        orte = Orte(json.loads(geo_datei.read_text(encoding="utf-8")))
    voll = volle_titel(root)
    aus = []
    for g in gruppen:
        mitglieder = [titel_voll(e, voll) for e in umfang_liste if zu.get((e["kreis"], e["gesetzesnummer"])) == g["id"]]
        if not mitglieder:
            raise ValueError(f"Gruppe {g['id']} (site/gesetzesgruppen.json) hat keinen Eintrag in site/umfang.json")
        aus.append({**gruppe_daten(g, mitglieder, dk, umfang, orte, dateien.get(g["id"])), "stand": umfang_datei["stand"]})
    return aus


def uebersicht(root: Path = ROOT) -> tuple[list[dict], set[tuple[str, str]]]:
    """Für die Liste aller Gesetze: je Gruppe eine Zeile (Name, Seite, Zahl der Einträge und Bestimmungen, davon im Modell) und die
    Schlüssel (Rechtskreis, Gesetzesnummer), die dort nicht mehr einzeln stehen (gruppiert und ohne Lean-Modul).

    Im Modell sind die Einträge, zu denen `stand/` oder die Instanzen der Gruppe Bestimmungen führen (`Deckung`): `modell_n` Einträge
    mit `modell_x` von `modell_dokumente` Bestimmungen; `zusatz_n`, `zusatz_x`, `zusatz_dokumente` nur die davon, die nicht einzeln in
    der Liste aller Gesetze stehen (sie kommen zu deren Summen dazu, ohne etwas doppelt zu zählen)."""
    gruppen = laden(root)
    umfang_liste = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    stand = _stand(root)
    modell = im_modell(stand)
    dk = _deckung(root, umfang_liste, stand)
    dateien = _dateien()
    zu = zuordnen(umfang_liste, gruppen)
    gruppiert = {k for k in zu if k not in modell}
    zeilen = []
    for g in gruppen:
        m = [e for e in umfang_liste if zu.get((e["kreis"], e["gesetzesnummer"])) == g["id"]]
        im = [e for e in m if dk.im_modell((e["kreis"], e["gesetzesnummer"]), e["dokumente"]) > 0]
        zus = [e for e in im if (e["kreis"], e["gesetzesnummer"]) in gruppiert]
        x = lambda es: sum(dk.im_modell((e["kreis"], e["gesetzesnummer"]), e["dokumente"]) for e in es)  # noqa: E731
        zeilen.append({"id": g["id"], "name": g["name"], "href": f"gesetze/gruppen/{g['id']}.html", "n": len(m),
                       "einheit": g["einheit"][1] if len(m) != 1 else g["einheit"][0],
                       "dokumente": sum(e["dokumente"] for e in m), "formal": g["id"] in dateien,
                       "modell_n": len(im), "modell_x": x(im), "modell_dokumente": sum(e["dokumente"] for e in im),
                       "zusatz_n": len(zus), "zusatz_x": x(zus), "zusatz_dokumente": sum(e["dokumente"] for e in zus)})
    return zeilen, gruppiert


def daten_schreiben(ziel: Path, root: Path = ROOT) -> list[dict]:
    """Schreibt `ziel/gruppen/<id>.json` für den Bau mit Astro (aufgerufen von `site/build.py --daten`)."""
    daten = alle_daten(root)
    (ziel / "gruppen").mkdir(parents=True, exist_ok=True)
    for d in daten:
        (ziel / "gruppen" / f"{d['id']}.json").write_text(json.dumps(d, ensure_ascii=False, separators=(",", ":")),
                                                          encoding="utf-8")
    return daten


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--daten", type=Path, default=None, help="schreibt DIR/gruppen/<id>.json")
    ap.add_argument("--ortsnamen", action="store_true",
                    help="nur die Ortsnamen aus den Titeln ausgeben, einer je Zeile (Eingabe für tools/gruppen_geo.py --namen)")
    a = ap.parse_args()
    if a.ortsnamen:
        orte = Orte({**json.loads((ROOT / "site" / "gruppen-geo.json").read_text(encoding="utf-8")), "frueher": {}, "ortschaften": {}})
        alle_daten(orte=orte)
        print("\n".join(sorted(orte.gefragt)))
        return 0
    try:
        daten = daten_schreiben(a.daten) if a.daten else alle_daten()
    except ValueError as exc:
        print(f"FEHLER: {exc}", file=sys.stderr)
        return 1
    for d in daten:
        print(f"{d['id']:28} {d['n']:4} {d['einheit'][1]:15} {d['dokumente']:5} Bestimmungen, im Modell {d['im_modell']} Einträge mit {d['dokumente_modell']} Bestimmungen"
              + (f", nicht zugeordnet {len(d['nicht_zugeordnet'])}" if d["art"] else ""))
        for nz in d["nicht_zugeordnet"]:
            print(f"    {d['zeilen'][nz['zeile']]['titel']!r}: {nz['ort']!r} – {nz['grund']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
