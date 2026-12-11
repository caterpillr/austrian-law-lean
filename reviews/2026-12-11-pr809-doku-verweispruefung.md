# Semantisches Review vom 11. Dezember 2026: PR #809 (`doku-grenzen-korrekturen`: Grenzen-Tabelle, `CORRECTIONS.md`, `Grundlagen.Verweispruefung`)

Erstellt durch lokales Opus-Review (`claude -p --model opus`) nach `AGENTS.md` und `.agents/skills/semantische-pruefung/SKILL.md`, abgelegt und vollständig eingearbeitet vor dem Merge.

## Gesamturteil (erster Durchgang)

**Nach Korrekturen mergebar.** Kein Fund der Klasse 1 (keine verdrehten Ungleichungen oder falschen Rundungsrichtungen).

* **`CORRECTIONS.md`:** Alle Commit-Hashes, Daten und Issue-Nummern existierten und passten zum Thema; drei Zeilen gaben Ort oder Inhalt ungenau wieder, und eine enthielt entgegen `AGENTS.md` einen Parteinamen aus einem EGMR-Verfahren.
* **`README.md` / `site/start.md`:** Die Grenzen-Tabelle behauptete an zwei Stellen mehr, als das Repo hält (`tools/zitate.py` auf alle Zitate / `## Nicht modelliert` in allen Dateien; „Konsistenz“ statt „Typkorrektheit“).
* **`Grundlagen/Verweispruefung.lean`:** Saubere Typen, keine stillen Defaults, kein Umgehen des Kernels; fehlten aber ein ehrlicher Ergebnistyp für „Gesetz nicht im Bestand“ / „Index weicht ab“ sowie der echte Begründungstag (`Datum`) für das EPG-Übergangsrecht.

## Behobene Funde

### Klasse 2
* **2.1 (`CORRECTIONS.md`, Commit `544f978`):** Korrigiert auf `EheG/Aufteilung.lean`, `EheG/Scheidung.lean` (§§ 95, 57 EheG) und `EPG/Unterhalt.lean` (Docstring `betrag_monoton_in_einkuenften`), Richtung `≤` → `<` richtiggestellt, Issues `#165` bis `#167` ergänzt.
* **2.2 (`CORRECTIONS.md`, Zeile EMRK):** Beschwerdeführer-Name entfernt; nur noch Datum und Beschwerdenummern (`Nr. 27996/06 und 34836/06`, `Nr. 55762/00`).
* **2.3 (`README.md` / `site/start.md`, Zeile Wortlaut & Übersetzung):** Präzisiert auf Gesetzeszitate > 25 Zeichen mit NOR-Nummer (`tools/zitate.py`, Prüfung bei jedem Arbeitspaket) und `## Nicht modelliert` für Normmodule.

### Klasse 3
* **3.1 (`Verweispruefung.lean`, EPG-Übergangsrecht):** `FassungEPG` durch `Grundlagen.Datum.Datum` als Begründungstag und `epgBestandAmTag` mit Stichtag 1. August 2025 (§ 45 Abs 5 Z 2 EPG) ersetzt; `TeilweiseLeer` gilt nun über Begründungstage.
* **3.2 (`Verweispruefung.lean`, ehrlicher Ergebnistyp):** `Bestand := String → Option Gesetzesbestand` und `Ergebnis := trifft | stelleFehlt | indexWeichtAb | gesetzNichtImBestand` eingeführt; `VerweisInsLeere` gilt nur für `stelleFehlt`, nicht für unbekannte Gesetze (`gesetz_nicht_im_bestand_nie_fehler`, Gegenbeispiele `abgb_nicht_im_epg_bestand` und `epg_falscher_index_weicht_ab`).
* **3.3 (`CORRECTIONS.md`, Zeile DSG):** Exaktheit auf `istBeschraenkung` und `offenBeschraenkung` präzisiert, Commit `5b0f26b` ergänzt.
* **3.4 (`CORRECTIONS.md`, Zeile EMRK):** Vorrecherche-Zitat entfernt (stand nie im Modell); sexuelle Orientierung (VfGH G230/2021, EGMR-Originale nicht gelesen) und ethnische Herkunft (HUDOC-Originale) sauber getrennt.
* **3.5 (`README.md` / `site/start.md`, Zeile Struktur & Verweise):** „Konsistenz“ durch „Typkorrektheit aller Module (Build); einzelne Verweisbefunde als Lean-Sätze“ ersetzt.
* **3.6 (`CORRECTIONS.md`, Zeile KSchG):** Quelle präzisiert auf „Eigene Prüfung; parallel von Offenes Recht unabhängig gemeldet (Befund 1)“.

### Klasse 4
* Quellenverweis in `Verweispruefung.lean` auf `EPG.Begruendung`, `EPG.Nichtigkeit` und `Befunde.Register` korrigiert.
* Leistungsbehauptung zur Funktionsform als Entwurfserwartung (noch kein Benchmark) formuliert.
* Definitorische Brückensätze (`stelleFehlt_gdw_verweisInsLeere`, `verweis_teilweise_leer`) mit `*Ausgewiesen:*` gekennzeichnet.
* `site/verwandte.md` Punkt 1 entzerrt („Die RIS-weite Prüfung selbst wäre …“; Anregung `refOkAt` sauber beschrieben).
* `README.md` Zeile Rechtsprechung auf „Fundstelle (RS-Nummer/ECLI bzw. Beschwerdenummer/HUDOC)“ korrigiert.
* `CORRECTIONS.md`: § 81 StGB „nach Definition von `Ergebnis.strafdrohung`“ statt „Invariante“; KMG als „Ausgewiesene Lücke“ markiert.
