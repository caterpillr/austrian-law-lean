# Review: Bauabstand an Landesstraßen (NÖ, Vbg, Sbg, Bgld)

Geprüft: `AustrianLawLean/NOeStrG/Bauabstand.lean`, `VbgStrG/Bauabstand.lean`, `SbgStrG/Bauabstand.lean`,
`BgldStrG/Bauabstand.lean`, `Fragen/StrassenRest.lean`. Quellen: Gesamttexte und Paragraphenseiten aus dem
RIS (Abruf 23. 12. 2026). Ein unabhängiger Prüfer (fremder
Lauf, ohne Begründungen des Autors) hat die Module gegen den Wortlaut gelesen; Ergebnis unten.

## Befunde des Prüfers

* F1 Bgld § 32 Abs 1: fünf Literae (a bis e), nicht vier. Gefunden: die Rücksicht der Verkehrssicherheit ist eigene Litera e.
* F2 Sbg § 25 Abs 1 mit Ortsumfahrung: Abs 3 holt Abs 2 ohne Vorbehalt zurück. Gefunden: Baulinie-Zweig lieferte dort
  `baulinieEinhalten`.
* F3 Sbg „keine Regel für Gemeindestraßen“: zu weit. § 42 Abs 1 erstreckt §§ 25 und 26 auf andere Straßen, wenn eine
  Voraussetzung vorliegt.
* F4 Vbg § 43 Abs 3: `rückwirkungen = ja` → „nicht zu erteilen“ ist ein Umkehrschluss, kein Wortlaut.
* F5 NÖ „§ 26 (Übergangsbestimmungen)“: die Übergangsregel steht in § 27 Abs 3.
* F6 Bgld: der Satz `abstand_messung` existiert nicht.
* F7 NÖ: die Namen `ueber_oder_unter` und `pflicht_zustimmung` existieren nicht.
* F8 Sbg § 25: die Dokumentnummer ist bekannt (`LSB40002340`), nicht „noch nicht erhoben“.
* Hinweise H1 bis H10 (Messpunkt, Verbot-Name, Zahl der Gesichtspunkte, Annahmen, Ortschaft-Lesart, Plan-Formulierung).

## Erledigung

| Befund | Erledigung |
|---|---|
| F1 | Bgld: Gesichtspunkte um `verkehrssicherheit` (Litera e) erweitert, Zitat und Doc-Kommentare angepasst, Beispiele erweitert. |
| F2 | Sbg: Baulinie mit Ortsumfahrung → `offen`; Beispiel im Satz `baulinie`. |
| F3 | Sbg: Docstring auf „ohne Verordnung nach § 42 Abs 1“; § 42 in „Nicht modelliert“ genannt. |
| F4 | Vbg: Ergebnis umbenannt in `keinAnspruchAufZustimmung`, im Kommentar als Lesart (Umkehrschluss) gekennzeichnet. |
| F5 | NÖ: Verweis auf § 27 Abs 3 korrigiert. |
| F6 | Bgld: Befund und Modultabelle ohne `abstand_messung`; neuer Befund „Messpunkt (Abs 3)“. |
| F7 | NÖ: Namen in Befund und Modultabelle korrigiert. |
| F8 | Sbg: Dokumentnummer `LSB40002340` (§ 25) und `LSB40002888` (§ 1) eingetragen. |
| H1 | NÖ und Bgld: Messpunkt nach Abs 3 statt „Straßengraben“. |
| H2 | NÖ: `verboten` → `ausnahmeNichtPflichtig` (Behörde kann nach Abs 2 bewilligen). |
| H3 | NÖ: fünf Gesichtspunkte (fünfter: Maßnahmen nach § 10), Beispiele angepasst. |
| H4 | NÖ: „bestehende Landesstraße“ als Eingabe/Annahme genannt. |
| H5 | NÖ: Befund zur Sechs-Wochen-Fiktion gestrichen (steht unter „Nicht modelliert“). |
| H6 | Sbg: Docstring zu `zustimmungNoetig` in der Ortschaft als Lesart. |
| H7 | Vbg: Bebauungsplan-Befund auf den Bereich innerhalb der Zone beschränkt. |
| H8 | Vbg: „Plan erlaubt sie“ durch „legt etwas anderes fest“ ersetzt. |
| H9 | Nicht geändert: die Begriffe „Landesstraße oder Gemeindestraße“ (§ 44) und „Grundstücke, die an öffentliche Straßen grenzen“ (§ 45) bleiben als Wortlaut; die Bedingung ist im Befund nicht eigens genannt (offen). |
| H10 | Fragen: die Annahmen stehen im Text; keine Änderung. |

## Offen

* Zitatprüfung (`zitate.py`): nach allen Korrekturen melden die Module weiterhin Fehlstellen in den Sbg- und Bgld-Zitaten
  (Wortlaut im RIS-Text vorhanden, von Hand verglichen). Vermutlich fehlen die Normen noch in `stand/`; nach der Integration
  erneut prüfen.
* Judikatur: Zu Vorarlberg § 43 gibt es LVwG-318-105/2024-R13 (nachgetragen, siehe Maintainer-Bericht); zu den übrigen modellierten Normen wurde in
  den Abfragen vom 23. 12. 2026 nichts gefunden, dort stützen sich die Befunde auf den Wortlaut.
