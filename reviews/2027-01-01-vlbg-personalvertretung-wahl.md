# Review: Vorarlberg, LPVG und GPVG, Wahlen (§§ 17, 22, 28, 33, 37)

Geprüft: `AustrianLawLean/VlbgPV/Gemeinsam.lean`, `AustrianLawLean/VlbgLPVG/Wahl.lean`, `AustrianLawLean/VlbgGPVG/Wahl.lean`,
`AustrianLawLean/Fragen/PersonalvertretungVorarlberg.lean`. Quellen: RIS-Texte der Gesetze 20000107 und 20000304 (Fassung 1. Jänner 2027).
Der Prüfer erhielt zuerst nur den Gesetzestext und beantwortete eigene Fragen (Stufen, Unterstützer, Mandate, Nachwahl, Schulung), erst danach das Modell.

## Befunde und Erledigung

| Nr | Datei, Deklaration | Klasse | Befund | Erledigung |
| --- | --- | --- | --- | --- |
| 1 | `Fragen/PersonalvertretungVorarlberg.lean`, `frage_nachwahl` | 1 | Die Antwort begann mit „Ja, wenn …“, obwohl zwei von vier verbleibend keine Nachwahl auslösen. | Antwort beginnt mit „Nein.“ |
| 2 | `VlbgPV/Gemeinsam.lean`, `mandate` | 1/2 | § 33 Abs 3 LPVG (Abs 2 GPVG) nennt auch die Nennungen freier Wahlwerber; das Modell rechnet nur Wählergruppen, und das war nicht gesagt. | Docstring, Kopf und „Nicht modelliert“ sagen es: nur Wählergruppen, freie Wahlwerber fehlen. Der Wahlkörper mit freien Wahlwerbern ist damit nicht vollständig gerechnet. Die Verweise auf Abs 3 letzter Satz und Abs 4 sind korrigiert (Los ist modelliert). |
| 3 | `VlbgPV/Gemeinsam.lean`, `nachwahlNoetig`, `VlbgGPVG/Wahl.lean`, `nachwahlGemeinde` | 2 | § 37 Abs 1 verlangt ein Erlöschen der Mitgliedschaft; Ruhen (§ 35) wäre falsch gerechnet. Vollzähligkeit der Ersatzmitglieder ist stillschweigend angenommen. | Docstring nennt die Ursache als Eingabe und die Annahme der Vollzähligkeit. |
| 4 | `VlbgGPVG/Wahl.lean`, Lesart und Befunde | 2 | „Der Text schweigt“ für die Gemeinde mit einem Wahlkörper ist richtig für § 37, verschwieg aber § 4 Abs 2 lit c GPVG (Ende der Funktionsdauer bei Unterschreitung der Hälfte). | Lesart und Befunde nennen § 4 Abs 2 lit c als nicht modelliert. |
| 5 | `VlbgPV/Gemeinsam.lean`, `schulungAnspruch` | 2 | § 17 Abs 2 verlangt einen fachlichen Bezug der Schulung; das Modell zählt jede Schulung. | Docstring und „Nicht modelliert“: der fachliche Bezug ist nicht geprüft und muss vorab feststehen. Kein Wertungsparameter eingeführt (Umfang der Änderung). |
| 6 | `Fragen/PersonalvertretungVorarlberg.lean`, `frage_vlbg_schulung` | 3 | Die Antwort sagte „offen“ und rechnete dann doch 4; die Frage war unklar formuliert. | Antwort: vier, wenn Diensttage gemeint sind; die Zählweise ist offen. Frage neu formuliert. |
| 7 | `VlbgPV/Gemeinsam.lean`, Kopf | 3 | Der Kopf sagte „demselben Wortlaut“; § 37 Abs 1 GPVG hat den Zusatz „in Gemeinden mit mehreren Wahlkörpern“. | Kopf nennt den Unterschied. |
| 8 | `VlbgPV/Gemeinsam.lean`, `wahlvorschlagWirksam` | 3 | `.nein` hieß „noch nicht wirksam“, nicht endgültig unwirksam (§ 28 Abs 3). | Docstring und „Nicht modelliert“ präzisiert. Der Name bleibt. |
| 9 | `VlbgGPVG/Wahl.lean`, `gpvg_stufen` | 3 | 300 Bedienstete fehlten im Satz; § 41 GPVG (kleine Personalvertretungen) nicht genannt. | 300 → 6 im Satz ergänzt; § 41 in „Nicht modelliert“. |

Keine Befunde bei den Stufen beider Gesetze (beidseitige Grenzen), bei der Unterstützerzahl (§ 28 Abs 2), den Mandatsbeispielen
(`[2,1,0]`, `none` bei Gleichstand am letzten Mandat, `[1,1]` davor, `[2,0]`, `[1,1,1]`), der Nachwahlschwelle und der Schulungsgrenze von sieben Tagen.

Gesamturteil des Prüfers: Die Rechnung ist richtig; Befunde 1 bis 9 sind erledigt.
