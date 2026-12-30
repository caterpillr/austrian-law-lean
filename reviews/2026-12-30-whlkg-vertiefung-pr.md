# Review vor dem PR: WHLKG 2015, Vertiefung (§§ 12, 14a, 14b, 16 bis 18a, 20a, 22, 22a, 34)

Unabhängige zweite Durchsicht. Keine Rechtsauskunft.

## Vorgehen

Gesetzestext (lokale Fassung vom 30. 12. 2026) und die Signaturen mit den Fragen gelesen, dann die Module. Die Tabellen der §§ 16, 17, 18 und
die Tabellen samt Fußnoten des § 18a Abs 2 Wert für Wert verglichen, dazu die Erledigungen aus `reviews/2026-12-30-whlkg-vertiefung.md`.
Nicht getan: kein Bau, keine Auswertung in Lean (Gegenbeispiele sind aus den Definitionen abgelesen), keine Abfrage im RIS.

**Ergebnis:** Die Zahlenwerte sind richtig übertragen. Die drei früheren Fehler der Klasse 1 (§ 16 Abs 2 in `Grenzwerte.gross`,
Zweistoffmotor mit Gas, Dieselmotor über 20 MW) sind behoben. Die Funktionen der §§ 14a und 14b geben für Stichtage vor dem 15. 7. 2026
`none`, `ausruestung` gibt für die Automatisierung über 290 kW seither zu Recht keine Frist. Ein neuer Fehler steckt in der Korrektur zu
§ 20a Abs 7.

## Klasse 1: falsches Ergebnis

### K1.1 `WHLKG.Betreiber.abhilfe`: kein Bescheid, obwohl die gesetzte Frist ergebnislos verstrichen ist

§ 20a Abs 7 Satz 3: „Werden die Anforderungen auch nach Verstreichen der gesetzten Frist nicht eingehalten, so hat die Behörde …
bescheidmäßig … zu verpflichten.“ Das hängt nur am Nichteinhalten nach Fristablauf. `abhilfe` prüft aber `kommtNach` vor `aufgefordert`:
`abhilfe false true true true = .betreiberSorgt` (so auch im Beispiel nach `bescheid_nur_nach_frist`). `bescheid_nur_nach_frist` beweist
zudem `n = false` als notwendig.

Behebung: `kommtNach` nur vor der Aufforderung auswerten:
`if eingehalten then .nichts else if aufgefordert then (if fristAbgelaufen then .bescheid else .fristLaeuft) else if kommtNach then
.betreiberSorgt else .behoerdeFordertAuf`. Aus `bescheid_nur_nach_frist` entfällt `n = false`; das Beispiel wird
`abhilfe false true true true = .bescheid`.

## Klasse 2 und 3

Keine Funde.

## Klasse 4: kleinere Unschärfen

* `Mittelgross.z5`, Staub: Fußnote (10) (75 mg, Dieselmotor im isolierten Netz bis 2025) und Fußnote (11) (20 mg, 1 bis 5 MW) treffen
  zusammen, Ergebnis `offen`. Die Aufzählung unter „Spannungen“ nennt nur die Kollisionen der Fußnote (4).
* `Mittelgross.z3`, SO2: Koksofen- oder Hochofengas außerhalb der Eisen- und Stahlindustrie gibt `offen`; in `z1`, `z2` gilt bei gleicher
  Formulierung der Tabellenwert. Die Lesart steht nicht im Kopf.
* `Mittelgross.befreit`: prüft die Leistung nicht; für 500 kW kommt `.ja` heraus, während `grenze` `nichtErfasst` sagt.
* `Mittelgross`, Beispiel `befreit ⟨2022, 7, 12⟩` mit Inbetriebnahme 2020 und fünf Betriebsjahren: unmögliche Eingabe (frühere Erledigung zu
  K2.9 nur für die Frage nachgezogen).
* `Effizienz.regelungPflicht`: Der Docstring sagt nicht, dass `stichtag` der Tag der Errichtung bzw. des Austauschs ist. Mit dem heutigen
  Tag aufgerufen, beurteilt die Funktion einen früheren Austausch nach neuem Recht.
* `Effizienz`, „Nicht modelliert“: „Inhalt ohne Zahl oder eigene Rechnung“ passt nicht auf § 14b Abs 4 letzter Satz (Ausnahme für
  Einfamilienhäuser nach Kosten und Vorteilen) und Abs 7 (hydraulischer Abgleich bei jeder Neuinstallation, Änderung und Instandsetzung).
* Modulköpfe „Rechtsprechung“: „Norm ‚WHLKG‘ und ‚WHeizG‘ sowie Volltext; VwGH, LVwG und VfGH“ liest sich breiter als gesucht
  (‚WHeizG‘ nur beim VwGH, beim VfGH nur die Normsuche).
* Außerhalb des Pakets: Das Prüfblatt führt § 13 als „ohne Rechnung“; Abs 2 nennt Leistungsschwellen (400 kW, 2 000 kW, 250 kW).

## Erledigung

| Fund | Erledigung |
|---|---|
| K1.1 | Behoben: `abhilfe` wertet `kommtNach` nur vor der Aufforderung aus; `bescheid_nur_nach_frist` ohne `n = false`, Beispiel ergibt `.bescheid`. |
| K4, Z 5 Staub | Behoben: Kollision der Fußnoten (10) und (11) unter „Spannungen“ genannt. |
| K4, Z 3 SO2 | Behoben: Lesart zum Koksofengas außerhalb der Eisen- und Stahlindustrie im Kopf begründet; Ergebnis bleibt `offen`. |
| K4, `befreit` | Behoben: unter 1 MW und ab 50 MW `offen`; `abs4_neu_offen` verlangt die Leistungsgrenzen. |
| K4, unmögliches Beispiel | Behoben: Beispiel mit neuer Anlage und fünf Betriebsjahren vor dem 13. Juli 2022 gestrichen. |
| K4, `regelungPflicht` | Behoben: Docstring sagt, dass `stichtag` der Tag der Errichtung bzw. des Austauschs ist. |
| K4, § 14b „Nicht modelliert“ | Behoben: Ausnahme des Abs 4 und hydraulischer Abgleich des Abs 7 als eigene Rechtsfolgen genannt. |
| K4, Rechtsprechung | Behoben: Abfragen je Gericht einzeln genannt. |
| K4, § 13 | Teilweise: Schwellen des Abs 2 unter „Nicht modelliert“ in `Betreiber` genannt; das Prüfblatt liegt außerhalb dieser Korrektur. |
| Bündel B4 | Behoben: Docstrings sagen, dass Anzeigepflicht und Beleg (§ 14a Abs 3) ohne eigenen Satz sind und die laufende Überwachung über 10 MW nicht nachgebaut ist. |
| Bündel B6 | Behoben: `bestehend_gross_beginn` beweist `nochNicht ↔` vor dem 1. Jänner 2025 (Hilfssatz `aus_ne_nochNicht`). |
| Bündel C3 | Behoben: als aus `genannt` abgelesen gekennzeichnet, §§ 12, 14, 14a Abs 1, 14b, 14c genannt. |
| Bündel C4 | Behoben: `ausserhalb` beweist auch den Fall vor dem 26. Jänner 2019. |
| Bündel C5 | Behoben: `gas_co_warmwasser_doppelt` auch für `.einzelofen`; Docstring von `bhkw_250_stunden` berichtigt. |

## Nachtrag der Schlussprüfung (30. Dezember 2026)

| Fund | Erledigung |
|---|---|
| Klasse 1, § 18a Abs 2 Z 5 Fußnoten (4) und (6) | Das RIS zeigt vor „1.200 U/min“ ein Bild, das im abgerufenen Text fehlte; `Mittelgross.z5Isoliert` und `z5` verlangten genau 1 200 U/min. Langsamere Dieselmotoren bekamen den Tabellenwert 190 statt 1 300 bzw. 225. Behoben: bis einschließlich 1 200 U/min, als Lesart im Kopf begründet (das Bild selbst wurde nicht angesehen); neuer Satz `drehzahl_grenze` mit beiden Seiten der Grenze. |
| Klasse 4, § 12 Abs 5 | `stilllegungsMeldung` bildet nur Satz 4 ab; Stellen-Tag und „Nicht modelliert“ berichtigt. |
