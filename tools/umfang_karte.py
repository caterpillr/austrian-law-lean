#!/usr/bin/env python3
"""Zeichnet die Karte „Wie weit ist das Projekt“: eine Treemap aller geltenden RIS-Bestimmungen je Gesetz, darin die
Gesetze, zu denen das Projekt Bestimmungen formalisiert hat.

    python3 tools/umfang_karte.py [--umfang site/umfang.json] [--stand stand/] [--aus site/umfang.svg]

Fläche je Kasten = Zahl der geltenden Bestimmungen des Gesetzes (meist Paragraphen, Artikel, Anlagen; `tools/ris_umfang.py`).
Farbe = Anteil der Bestimmungen, die `stand/` für dieses Gesetz als formalisiert führt (grau: keine). Dazu zählen die Bestimmungen
der Vorschriften, die eine formal erfasste Gruppe kleiner Vorschriften als Instanz führt (`tools/gruppen_erfasst.py`, AGENTS.md 3.2);
sie haben denselben Farbton und einen gestrichelten Rand. Eine Bestimmung zählt höchstens einmal, auch wenn `stand/` und eine Gruppe sie
beide nennen. Die Karte zeigt Umfang, nicht Qualität: Ein Paragraph im Modell ist kein vollständig geprüftes Recht (siehe
Haftungsausschluss).

Darunter steht der erfasste Anteil am Regelungsgehalt (`tools/katalog.py`, `site/katalog.json`). Kataloge, Vordrucke und die meisten
Staatsverträge zählen nicht mit und stehen in einer eigenen blauen Zone.
"""
from __future__ import annotations

import argparse
import json
import math
import sys
from html import escape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import gruppen_erfasst  # noqa: E402
import katalog as katalog_daten  # noqa: E402
import laendervertraege  # noqa: E402
import stand_daten  # noqa: E402

B, H = 1200, 760  # Zeichenfläche
KOPF = 54         # Platz für die Überschrift im Bild
FUSS = 56


def squarify(werte: list[float], x: float, y: float, w: float, h: float) -> list[tuple[float, float, float, float]]:
    """Squarified Treemap (Bruls, Huizing, van Wijk 2000); Werte absteigend sortiert, Ergebnis in gleicher Reihenfolge."""
    gesamt = sum(werte)
    if gesamt <= 0 or w <= 0 or h <= 0:
        return [(x, y, 0.0, 0.0)] * len(werte)
    flaechen = [v / gesamt * w * h for v in werte]
    out: list[tuple[float, float, float, float]] = []
    i = 0
    while i < len(flaechen):
        kurz = min(w, h)
        zeile = [flaechen[i]]
        j = i + 1

        def schlecht(z: list[float]) -> float:
            s = sum(z)
            return max(max(kurz * kurz * a / (s * s), s * s / (kurz * kurz * a)) for a in z)

        while j < len(flaechen) and schlecht(zeile + [flaechen[j]]) <= schlecht(zeile):
            zeile.append(flaechen[j]); j += 1
        s = sum(zeile)
        if w >= h:  # Spalte links
            bw = s / h
            yy = y
            for a in zeile:
                bh = a / bw
                out.append((x, yy, bw, bh)); yy += bh
            x += bw; w -= bw
        else:       # Zeile oben
            bh = s / w
            xx = x
            for a in zeile:
                bw = a / bh
                out.append((xx, y, bw, bh)); xx += bw
            y += bh; h -= bh
        i = j
    return out


def abgedeckt(stand: dict, vorhanden: set[tuple[str, str]]) -> tuple[dict[tuple[str, str], int], dict[tuple[str, str], str], int]:
    """Nur `stand/`: je Gesetz die Zahl der Dokumente im Modell, das Kürzel und die Zahl der Normen ohne Gesetz im RIS."""
    docs, namen, ausserhalb = _stand_dokumente(stand, vorhanden)
    return {k: len(v) for k, v in docs.items()}, namen, ausserhalb


def _stand_dokumente(stand: dict, vorhanden: set[tuple[str, str]]) -> tuple[dict[tuple[str, str], set[str]], dict[tuple[str, str], str], int]:
    docs: dict[tuple[str, str], set[str]] = {}
    namen: dict[tuple[str, str], str] = {}
    ausserhalb = 0
    for n in stand["normen"]:
        k = (n.get("land") or "Bund", n["gesetzesnummer"])
        if k not in vorhanden:
            ausserhalb += 1  # Vorschrift nicht (mehr) in der geltenden Fassung des RIS (z. B. aufgehoben)
            continue
        docs.setdefault(k, set()).add(n["dokumentnummer"])
        namen.setdefault(k, n["kurz"])
    return docs, namen, ausserhalb


class Deckung:
    """Was im Modell ist: je Gesetz (Rechtskreis, Gesetzesnummer) die Dokumente aus `stand/` und aus den Instanzen der formal erfassten
    Gruppen. `anzahl[k]` zählt jedes Dokument einmal; `aus_gruppe[k]` sind davon die, die nur über die Gruppe zählen (`stand/` nennt sie
    nicht); `gruppe[k]` ist die ID der Gruppe. Das Kürzel `namen[k]` gibt es nur für Gesetze aus `stand/`."""

    def __init__(self, stand: dict, vorhanden: set[tuple[str, str]], gruppen: list[gruppen_erfasst.Instanz] | None = None) -> None:
        docs, self.namen, self.ausserhalb = _stand_dokumente(stand, vorhanden)
        self.anzahl: dict[tuple[str, str], int] = {}
        self.aus_gruppe: dict[tuple[str, str], int] = {}
        self.gruppe: dict[tuple[str, str], str] = {}
        self.gruppen_ohne_gesetz = 0  # Instanzen, deren Vorschrift nicht in der geltenden Fassung des RIS steht
        for k, (gid, nors) in gruppen_erfasst.je_gesetz(gruppen_erfasst.instanzen() if gruppen is None else gruppen).items():
            if k not in vorhanden:
                self.gruppen_ohne_gesetz += 1
                continue
            docs.setdefault(k, set())
            neu = nors - docs[k]
            if neu:
                self.aus_gruppe[k] = len(neu)
                self.gruppe[k] = gid
            docs[k] |= nors
        self.dokumente = docs
        self.anzahl = {k: len(v) for k, v in docs.items() if v}

    def im_modell(self, k: tuple[str, str], dokumente: int) -> int:
        return min(self.anzahl.get(k, 0), dokumente)

    def davon_gruppe(self, k: tuple[str, str], dokumente: int) -> int:
        """Wie viele der Dokumente im Modell nur über eine Gruppe zählen."""
        return min(self.aus_gruppe.get(k, 0), dokumente)

    def nur_gruppe(self, k: tuple[str, str]) -> bool:
        """Alles, was im Modell steht, zählt nur über eine Gruppe (gestrichelter Rand)."""
        return self.aus_gruppe.get(k, 0) >= self.anzahl.get(k, 0) > 0


def farbe(anteil: float) -> str:
    """Anteil 0..1 → Grün; sichtbar schon bei kleinen Anteilen (Wurzelskala)."""
    t = min(1.0, math.sqrt(anteil))
    # von hellgrün (t=0) nach dunkelgrün (t=1)
    r = round(165 - 125 * t); g = round(214 - 94 * t); b = round(167 - 110 * t)
    return f"#{r:02x}{g:02x}{b:02x}"


def _z(n: int) -> str:
    """Zahl mit Leerzeichen als Tausendertrennung (wie auf den Seiten)."""
    return f"{n:,}".replace(",", " ")


def _prozent(anteil: float) -> str:
    return f"{100 * anteil:.2f}".replace(".", ",") + " %"


def kurztext(s: str, breite: float, schrift: float) -> str:
    n = int(breite / (schrift * 0.56))
    if n < 4:
        return ""
    return s if len(s) <= n else s[: n - 1].rstrip() + "…"


NICHT = "Nicht mitgezählt"   # Zone der Karte für alles, was nicht nachgebaut wird (Staatsverträge, Kataloge, Vordrucke)


def felder(gesetze: list[dict], dk: Deckung, katalog: dict) -> tuple[list[tuple[dict, int, int, int]], list[tuple[dict, int, int, int]]]:
    """Die Kästen der Karte als `(Gesetz, Bestimmungen, davon im Modell, davon nur über eine Gruppe)`: erst das Ziel, dann was nicht
    mitzählt (`katalog.aufteilung`). Ein Gesetz mit beidem (Lehrplan, Staatsvertrag mit einzelnen Artikeln im Verfassungsrang) steht in beiden."""
    ziel, nicht = [], []
    for g, n, x, weg in katalog_daten.aufteilung(gesetze, dk.anzahl, katalog, dk.dokumente):
        k = (g["kreis"], g["gesetzesnummer"])
        gruppe = dk.davon_gruppe(k, g["dokumente"])
        if n:
            ziel.append((g, n, x, min(gruppe, x)))
        if weg:
            rest = dk.im_modell(k, g["dokumente"]) - x
            nicht.append((g, sum(weg.values()), rest, min(gruppe, rest)))
    return ziel, nicht


def zeichnen(umfang: dict, stand: dict, gruppen: list[gruppen_erfasst.Instanz] | None = None, katalog: dict | None = None) -> str:
    """Das Bild; `gruppen` sind die Instanzen der formal erfassten Gruppen (Standard: aus den Daten gelesen, `[]` schaltet sie ab),
    `katalog` die Kataloge und Vordrucke (Standard: `site/katalog.json`). Was nicht zum Ziel zählt, hat eine eigene blaue Zone."""
    katalog = katalog_daten.laden() if katalog is None else katalog
    gesetze = umfang["gesetze"]
    dk = Deckung(stand, {(g["kreis"], g["gesetzesnummer"]) for g in gesetze}, gruppen)
    namen = dk.namen
    ziel, nicht = felder(gesetze, dk, katalog)
    kreise: dict[str, list[tuple[dict, int, int, int]]] = {}
    for f in ziel:
        kreise.setdefault(f[0]["kreis"], []).append(f)
    if nicht:
        kreise[NICHT] = nicht
    reihe = sorted(kreise, key=lambda k: (k == NICHT, -sum(f[1] for f in kreise[k])))  # die blaue Zone zuletzt
    summen = [sum(f[1] for f in kreise[k]) for k in reihe]
    z = katalog_daten.kennzahlen(gesetze, dk.anzahl, katalog, dk.dokumente)
    gehalt = z["gehalt"]
    mit_modell = sum(1 for f in ziel if f[2])
    teile: list[str] = []
    teile.append(
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {B} {H}" width="{B}" height="{H}" '
        f'font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" '
        f'aria-label="Treemap der geltenden RIS-Bestimmungen je Gesetz, grün die Gesetze mit Modell">')
    teile.append("""<style>
:root{--bg:#ffffff;--zelle:#e4e6ea;--liste:#b7cdee;--rand:#ffffff;--text:#1c1f24;--sub:#555b66;--kreis:#2a2f38}
@media (prefers-color-scheme: dark){:root{--bg:#14171c;--zelle:#2b3038;--liste:#38557d;--rand:#14171c;--text:#e8eaee;--sub:#a4abb8;--kreis:#d6dae2}}
.k{stroke:var(--rand);stroke-width:.6}.m{stroke:var(--kreis);stroke-width:1.1}.q{stroke-dasharray:3 2}
text{fill:var(--text)}.s{fill:var(--sub)}.g{fill:none;stroke:var(--kreis);stroke-width:2}
</style>""")
    teile.append(f'<rect width="{B}" height="{H}" fill="var(--bg)"/>')
    teile.append(f'<text x="12" y="24" font-size="18" font-weight="700">Wie weit ist das Projekt? Alle geltenden Gesetze</text>')
    teile.append(f'<text x="12" y="44" font-size="12.5" class="s">Größe = Umfang des Gesetzes (Stand {escape(str(umfang.get("stand")))}) · '
                 f'je dunkler das Grün, desto mehr ist erfasst · gestrichelt = als Gruppe · blau = wird nicht nachgebaut</text>')
    zonen = squarify(summen, 6, KOPF, B - 12, H - KOPF - FUSS)
    for kreis, (zx, zy, zw, zh), summe in zip(reihe, zonen, summen):
        blau = kreis == NICHT
        liste = sorted(kreise[kreis], key=lambda f: -f[1])
        innen_y = zy + (15 if zh > 40 and zw > 90 else 0)
        zellen = squarify([f[1] for f in liste], zx, innen_y, zw, zh - (innen_y - zy))
        grund = "var(--liste)" if blau else "var(--zelle)"
        teile.append(f'<rect x="{zx:.1f}" y="{innen_y:.1f}" width="{zw:.1f}" height="{zh - (innen_y - zy):.1f}" fill="{grund}"/>')  # Grund für die weggelassenen kleinen Kästen
        for (g, n, x_modell, _), (x, y, w, h) in zip(liste, zellen):
            if x_modell or w * h < 80.0:  # kleine Kästen weglassen (der Grund zeigt sie als Fläche), hält das Bild klein (unter 0,5 MB)
                continue
            teile.append(f'<rect class="k" x="{x:.1f}" y="{y:.1f}" width="{max(w,0):.1f}" height="{max(h,0):.1f}" fill="{grund}">'
                         f'<title>{escape((g["titel"] or g["gesetzesnummer"])[:70])} ({n} {"Bestimmung" if n == 1 else "Bestimmungen"})</title></rect>')
        winzig: dict[str, list[str]] = {}   # Füllfarbe → Teilpfade der kleinen Gruppen-Kästen
        for (g, n, d, ng), (x, y, w, h) in zip(liste, zellen):
            if not d:
                continue
            k = (g["kreis"], g["gesetzesnummer"])
            q = " q" if ng >= d else ""
            wer = f"{namen[k]}: " if k in namen else ""
            gr = "" if not ng else " (als Gruppe erfasst)" if q else f" (davon {ng} als Gruppe erfasst)"
            if q and w * h < 80.0:  # winzige Kästen der Gruppen ohne Titel (hält das Bild unter 0,5 MB); die Seite der Karte zeigt sie mit Titel
                bw, bh = f"{max(w,0):.1f}", f"{max(h,0):.1f}"
                winzig.setdefault(farbe(d / n), []).append(f"M{x:.1f} {y:.1f}h{bw}v{bh}h-{bw}z")
                continue
            teile.append(f'<rect class="m{q}" x="{x:.1f}" y="{y:.1f}" width="{max(w,0):.1f}" height="{max(h,0):.1f}" fill="{farbe(d / n)}">'
                         f'<title>{escape(wer)}{d} von {n} {"Bestimmung" if n == 1 else "Bestimmungen"} im Modell ({d / n:.0%}){gr}; {escape(g["titel"])}</title></rect>')
        for fill, pfade in winzig.items():   # ein <path> je Farbe statt je Kasten ein <rect> (kleiner, gleiches Aussehen)
            teile.append(f'<path class="m q" fill="{fill}" d="{"".join(pfade)}"/>')
        for (g, _, d, _), (x, y, w, h) in zip(liste, zellen):
            if w > 46 and h > 13 and (d or w * h > 5200):
                t = kurztext((namen.get((g["kreis"], g["gesetzesnummer"])) if d else None) or (g["titel"] or ""), w - 4, 10)
                if t:
                    attr = 'font-weight="700"' if d else 'class="s"'
                    teile.append(f'<text x="{x + 3:.1f}" y="{y + 10:.1f}" font-size="10" '
                                 f'{attr} pointer-events="none">{escape(t)}</text>')
        teile.append(f'<rect class="g" x="{zx:.1f}" y="{zy:.1f}" width="{zw:.1f}" height="{zh:.1f}"/>')
        if zh > 40 and zw > 90:
            name = f"{kreis} · {_z(summe)} Bestimmungen"
            if len(name) * 12 * 0.6 > zw - 8:  # schmale Zone (Wien): ohne „Bestimmungen“, damit die Beschriftung in die Zone passt
                name = f"{kreis} · {_z(summe)}"
            teile.append(f'<text x="{zx + 4:.1f}" y="{zy + 11.5:.1f}" font-size="12" font-weight="700" pointer-events="none">{escape(name)}</text>')
    # Fuß in drei Zeilen, damit nichts über die Breite läuft (jede Zeile unter etwa 1 000 px bei B = 1 200; `verify/test_umfang_karte.py` prüft die Länge).
    teile.append(f'<text x="12" y="{H - 40}" font-size="13" font-weight="600">Erfasst: {_z(gehalt["x"])} von {_z(gehalt["n"])} Bestimmungen '
                 f'({_prozent(gehalt["x"] / gehalt["n"] if gehalt["n"] else 0)}) in {_z(mit_modell)} von {_z(len(ziel))} Gesetzen.</text>')
    if nicht:
        teile.append(f'<text x="12" y="{H - 24}" font-size="12" class="s">{katalog_daten.nicht_text(z)}.</text>')
    teile.append(f'<text x="{B - 12}" y="{H - 24}" font-size="11" text-anchor="end" class="s">Quelle: RIS (CC BY 4.0)</text>')
    teile.append(f'<text x="12" y="{H - 8}" font-size="11" class="s">Darunter {_z(sum(f[3] for f in ziel))} Bestimmungen in {_z(sum(1 for f in ziel if f[3]))} kleinen Vorschriften, die als Gruppe erfasst sind. '
                 f'Ohne {_z(dk.ausserhalb + dk.gruppen_ohne_gesetz)} Bestimmungen, die nicht mehr gelten.</text>')
    teile.append("</svg>")
    return "\n".join(teile) + "\n"


def kurztitel(titel: str, laenge: int = 90) -> str:
    """Titel für Tooltip und Suche, auf `laenge` Zeichen gekürzt (hält die Seite klein)."""
    return titel if len(titel) <= laenge else titel[: laenge - 1].rstrip() + "…"


def karte_daten(umfang: dict, stand: dict, seiten: dict[str, str] | None = None,
                gruppen: list[gruppen_erfasst.Instanz] | None = None, katalog: dict | None = None,
                verzeichnet: dict[str, str] | None = None) -> dict:
    """Die Daten der Treemap: Stand, `gesetze` (was zum Ziel zählt) und `nicht` (was nicht nachgebaut wird; ein Gesetz kann in beiden stehen,
    `felder`) mit je `[Kreis, Gesetzesnummer, Titel, Bestimmungen, im Modell, Kürzel, davon als Gruppe]`, dazu `d` (Gesetzesnummer → Detailseite),
    `z` (`katalog.kennzahlen`), `o` (`katalog.nicht_text`), `k` ("Kreis|Gesetzesnummer" → je eingestuftem Eintrag [Zahl, Art, geschätzt])
    und `v` (Seite → Gesetzesnummern der Staatsverträge, die dort verzeichnet sind; Standard: `laendervertraege.verzeichnet`). Sie stehen als
    eigene Datei `umfang-karte.json` neben der Seite; `web/src/scripts/umfangkarte.ts` lädt sie erst, wenn die Karte sichtbar wird
    (Zeichnung, Legende und Suche dort und in `web/src/components/Umfangskarte.astro`)."""
    gesetze = umfang["gesetze"]
    vorhanden = {(g["kreis"], g["gesetzesnummer"]) for g in gesetze}
    dk = Deckung(stand, vorhanden, gruppen)
    katalog = katalog_daten.laden() if katalog is None else katalog

    def zeilen(liste: list[tuple[dict, int, int, int]]) -> list[list]:
        return [[g["kreis"], g["gesetzesnummer"], kurztitel(g["titel"] or ""), n, x,
                 dk.namen.get((g["kreis"], g["gesetzesnummer"]), ""), ng] for g, n, x, ng in liste]

    ziel, nicht = felder(gesetze, dk, katalog)
    z = katalog_daten.kennzahlen(gesetze, dk.anzahl, katalog, dk.dokumente)
    kopf = {"stand": umfang.get("stand"), "gesetze": zeilen(ziel), "nicht": zeilen(nicht), "z": z, "o": katalog_daten.nicht_text(z),
            "k": {f"{k[0]}|{k[1]}": [[e["zahl"], e["art"], e["grundlage"] == "schaetzung"] for e in es]
                  for k, es in katalog_daten.eingestuft(katalog).items() if k in vorhanden}}
    for nr, seite in sorted((laendervertraege.verzeichnet() if verzeichnet is None else verzeichnet).items()):
        if ("Bund", nr) in vorhanden:
            kopf.setdefault("v", {}).setdefault(seite, []).append(nr)
    if seiten:  # Gesetze mit Detailseite (Bund): Gesetzesnummer -> Seite, für den Link „Paragraph für Paragraph“
        kopf["d"] = seiten
    return kopf


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--umfang", default=str(ROOT / "site" / "umfang.json"))
    ap.add_argument("--stand", default=str(ROOT), help="Stand: Repo-Wurzel, stand/ oder eine JSON-Datei (Standard: dieses Repo)")
    ap.add_argument("--aus", default=str(ROOT / "site" / "umfang.svg"))
    a = ap.parse_args()
    svg = zeichnen(json.loads(Path(a.umfang).read_text(encoding="utf-8")), stand_daten.laden(a.stand))
    Path(a.aus).write_text(svg, encoding="utf-8")
    print(f"{a.aus}: {len(svg) // 1024} KiB")
    return 0


if __name__ == "__main__":
    sys.exit(main())
