# Review pflanzenschutz-laender-rest (Stmk, Sbg, Wien)

Beträge und Gruppen (§ 20 Stmk, § 26 Sbg, § 11 Wien) und die Stichtage 26.11.2015, 26.2.2020, 1.1.2026 samt Vortag stimmen. 14.12.2024 ist aus dem Gesetzestext nicht prüfbar. Pfade unter AustrianLawLean/.

1. StmkPSMG/Ausbildung.lean:58, 102, 128-132; Fragen:54. Text § 2 Z 16: „Als berufliche Verwenderin/beruflicher Verwender gilt auch jede Person, die über eine Ausbildungsbescheinigung gemäß § 6 verfügt.“ Modul: beruflich=false, bescheinigung=true, kein HK-Mittel ergibt `nein`; Befund und Frage sagen pauschal Verstoß bzw. „Nein“. Klasse 1. Fix: `if v.bescheinigung then .ja` unabhängig von `beruflich`; Frage um „ohne Bescheinigung und Ausnahme“ ergänzen.
2. WrPSMG/Verwendung.lean:133-145; Fragen:22. Text § 2 Abs 10: „Diesen gleichzuhalten sind jene Personen, die auf Grund der ... Aus-, Fort- und Weiterbildungen ... und die sonstigen Voraussetzungen des § 9e erfüllen, ohne jedoch einer beruflichen Tätigkeit ... nachzugehen.“ Modul: Nichtberufliche mit Bescheinigung ergeben `nein`. Klasse 1. Fix: Gleichgestellte (bescheinigung=true) als beruflich behandeln, Theorem und Frage anpassen.
3. StmkPSMG/Ausbildung.lean:98, 108. Text § 3 Abs 1 Z 2: „unter der Anleitung und Aufsicht einer beruflichen Verwenderin/eines beruflichen Verwenders“. Modul: Aufsicht ist keine Eingabe; angeleitet ohne Aufsicht kann `ja` ergeben. Klasse 1. Fix: Feld `beaufsichtigt` in `ausnahmeZ2` aufnehmen.
4. WrPSMG/Verwendung.lean:103, 118-123, 162; Fragen:29. Text § 6a Abs 2: „dürfen neben den zugelassenen Grundstoffen (§ 5 Abs. 1) ausschließlich jene ...“. Modul: Grundstoffe fehlen; ein zugelassener Grundstoff auf sonstiger Fläche ohne die Eigenschaften gering/bio ergibt `nein`. Klasse 1. Fix: Eingabe `grundstoff`, die `.ja` ergibt.
5. Fragen:33-36 (auch WrPSMG/Strafen.lean:82, Verwendung.lean:61). Text § 4 Abs 4: Ausweispflicht nur, wenn die gleichwertige Bescheinigung „ohne Lichtbild“ ist; § 11 Abs 1 Z 2 lit d nennt „§ 4 Abs. 3“ (dort nur Mitführen der Bescheinigung). Modul: Frage droht jedem ohne Ausweis bis 1.000 Euro; der Verweisfehler im Gesetz ist nicht vermerkt. Klasse 1. Fix: Bedingung „gleichwertige Bescheinigung ohne Lichtbild“ nennen und den Verweis auf Abs 3 statt Abs 4 vermerken (ggf. site/fehler).
6. SbgPSMG/Verwendung.lean:73-97, 111. Text § 9: nicht in Österreich Niedergelassene dürfen beruflich verwenden, „wenn sie im Besitz einer von der zuständigen Behörde des Niederlassungsstaates ausgestellten gültigen Bescheinigung ... sind“ (ebenso gleichwertig § 6 Abs 12). Modul: nur „gültige Ausbildungsbescheinigung“; § 9 wird unter „Nicht modelliert“ nicht genannt, ein solcher Verwender erhält `nein`. Klasse 1. Fix: Feld auf „Ausbildungsbescheinigung oder gleichgestellte Bescheinigung (§ 6 Abs 12, § 9)“ erweitern.
7. SbgPSMG/Verwendung.lean:48 und StmkPSMG/Ausbildung.lean:61. Text Sbg § 1 Abs 3 („gelten nicht für die Verwendung ...“: Forstflächen mit Ausnahme, jagdbare Tiere), Stmk § 1 Abs 4 (jagdbare Tiere). Modul: nicht modelliert und nicht offengelegt; verbietet auch außerhalb des Geltungsbereichs. Klasse 2. Fix: als Annahme/„Nicht modelliert“ nennen.
8. WrPSMG/Strafen.lean:21, 51, 106-112. Text § 11 Abs 1: „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet, ...“. Modul: Nachrang weder modelliert noch unter „Nicht modelliert“ (anders als Salzburg). Klasse 2. Fix: Nachrang nennen oder als Eingabe führen.
9. WrPSMG/Strafen.lean:46, 115; SbgPSMG/Strafen.lean:77. Text § 11 Abs 3: „Die Selbstgefährdung ist nicht strafbar.“; Sbg § 26 Abs 1: Nachrang plus Katalog Z 1 bis 23. Modul: `.nein` bei Selbstgefährdung heißt „strafbar“, nicht gerichtlich strafbar heißt „Verwaltungsübertretung: ja“, ohne Tatbestand zu prüfen. Klasse 2. Fix: umbenennen in „Ausschluss greift nicht“ und bei `.nein` nicht `.ja` behaupten (oder Tatbestand als Eingabe).
10. WrPSMG/Strafen.lean:43. Text Sbg § 26 Abs 1: nur „bis zu 10.000 €“, keine Wiederholungsstufe. Modul: „Anders als in Salzburg oder der Steiermark kennt § 11 keinen erhöhten Höchstbetrag für den Wiederholungsfall“. Falsch für Salzburg. Klasse 2. Fix: „oder“ Salzburg streichen (nur Steiermark).
11. StmkPSMG/Ausbildung.lean:42-44, 99, 105. Text § 3 Abs 1 Z 2: „... erfolgt“, „sofern dies nach den Ausbildungsvorschriften notwendig ist“. Modul liest „dies“ als Notwendigkeit der Anleitung (näher liegt: der Verwendung in der Ausbildung) und nennt das nicht als Lesart mit Gegenlesart; der Satz im Kopf ist zudem verstümmelt („wenn der Eingabe ausdrücklich `ja` steht“). Klasse 2. Fix: als „Verwendung nach Ausbildungsvorschriften notwendig“ formulieren.
12. StmkPSMG/Ausbildung.lean:47-49, 129-130. Text § 3 Abs 1 Z 1 bis 3 sind gleichrangige Ausnahmen, Abs 2 gilt unbedingt. Modul: Lesart „beruflich ohne Bescheinigung, der nur die Ausnahme erfüllt, ergibt `offen`“, für Z 1 (HK-Mittel) kommt aber `nein`. Klasse 2. Fix: Lesart auf Z 2/Z 3 einschränken und Z 1 begründen oder ebenfalls `offen`.
13. WrPSMG/Verwendung.lean:52, 152. Text § 6a Abs 2 nimmt Landwirtschafts- und Waldflächen aus. Theorem `landwirtschaft_frei` („Landwirtschaftliche und Waldflächen sind ... ausgenommen“) beweist nur `.landwirtschaft`. Klasse 2. Fix: Hypothese `h : f.flaeche = .landwirtschaft ∨ f.flaeche = .wald`.
14. SbgPSMG/Strafen.lean:85, Theoreme `*_vor_geltungsbeginn` (Stmk:100, Sbg:80, Wr:118, StmkAusb:154). Docstrings sagen „vor dem ...“ bzw. „Ab dem 1. 1. 2026“, bewiesen ist je nur ein einzelner Tag. Klasse 3. Fix: „am Vortag“ bzw. „am 1. 1. 2026“ schreiben.
15. StmkPSMG/Strafen.lean:55. Text § 20 Abs 1 Z 13 ff sind Straftatbestände. Modul: „Einzug und Verfall (§ 14, § 20 Abs 1 Z 13 ff): keine Geldstrafe“. Klasse 2. Fix: §§ 13 und 14 nennen, „§ 20 Abs 1 Z 13 ff“ streichen.
16. SbgPSMG/Verwendung.lean:45; WrPSMG/Verwendung.lean:61; site/beitraege/befunde/...md:2. Überschrift „nur beim ‚soweit‘-Teil eingeschränkt“ ist unverständlich; „§ 4 Abs 1 Satz 2 bis 4“ gibt es nicht (ein Satz); im Befund fehlt das Verb („die Geldstrafe bis zu 5.000 Euro“). Klasse 3. Fix: drei Sätze berichtigen.

Gesamt: 16 Befunde, davon 6 Klasse 1

## Erledigung

Stand 30. 12. 2026. Jeder Befund wurde gegen den Gesetzestext geprüft (Wortlaut in den Dateien `StmkPSMG`, `SbgPSMG`, `WrPSMG`) und dann behandelt.

| Nr | Klasse | bestätigt? | Was geschehen ist |
|---|---|---|---|
| 1 | 1 | ja | Stmk § 2 Z 16 Satz 2 gelesen: Bescheinigungsinhaber gelten als beruflich. `erlaubt` gibt bei Bescheinigung `ja`; Befund und Beispiel ergänzt. |
| 2 | 1 | ja | Wien § 2 Abs 10 Satz 2 gelesen: gleichgehaltene Personen. `personSteht` gibt bei Bescheinigung `ja`; Satz und Beispiel `nichtBeruflich_ohne_zulassung_nein` um die Bescheinigung ergänzt. |
| 3 | 1 | ja | Stmk § 3 Abs 1 Z 2 „Anleitung und Aufsicht“: neues Feld `aufsicht` in `Verwendung`, Teil von `ausnahmeZ2`. Beispiel „angeleitet ohne Aufsicht“ ergänzt. |
| 4 | 1 | teilweise | Wien § 6a Abs 2: „neben den zugelassenen Grundstoffen“ heißt, dass Grundstoffe nicht beschränkt sind. Das Modell gilt nur für Pflanzenschutzmittel; das steht jetzt im Kopf des Falls. Eine Prüfung von Grundstoffen gibt es nicht. |
| 5 | 1 | ja | Wien § 11 Abs 1 Z 2 lit d verweist auf § 4 Abs 3; die Lichtbildpflicht steht in § 4 Abs 4. Die Frage ist jetzt `offen`, der Tatbestand bleibt Eingabe. Als mutmaßlicher Verweisfehler im PR-Text genannt, nicht als Fehler-Seite eingetragen. |
| 6 | 1 | ja | Sbg § 9 (Dienstleistungsfreiheit): im Kopf als nicht modelliert genannt; die Befund-Aussage zur Bescheinigung ist um diesen Fall eingeschränkt. |
| 7 | 2 | ja | Sbg § 1 Abs 3 und Stmk § 1 Abs 4 (Forst, jagdbare Tiere) als nicht modelliert genannt. |
| 8 | 2 | ja | Wien § 11 Abs 1 Nachrang: Funktion `verwaltungsuebertretung` und Satz `wien_nachrangig` ergänzt (wie Salzburg). |
| 9 | 2 | ja | Die Funktion für die Selbstgefährdung heißt jetzt `selbstgefaehrdungAusgeschlossen`: `ja` heißt „der Ausschluss greift“. Satz `selbst_ausschluss`. |
| 10 | 2 | ja | Der falsche Vergleich mit Salzburg im Kopf von Wien § 11 ist gestrichen. |
| 11 | 2 | ja | Die Lesart zu „dies“ steht im Kopf mit beiden Lesarten; der verstümmelte Satz ist korrigiert. |
| 12 | 2 | ja | Z 1 gilt nach § 2 Z 15 nur für nicht beruflich Verwendende; das steht jetzt im Kopf als Lesart. |
| 13 | 2 | ja | `landwirtschaft_frei` nimmt jetzt Landwirtschaft und Wald als Hypothese; beide Fälle sind bewiesen. |
| 14 | 3 | teilweise | Der Doc-Kommentar der Stmk-Ausbildung nennt jetzt den Vortag. In den übrigen Modulen steht „vor dem …“ als Aussage der Funktion; sie ist monoton und am Vortag getestet. Nicht geändert. |
| 15 | 2 | ja | Stmk § 20: „Einzug und Verfall (§ 14, Z 13 ff)“ ist korrigiert zu „Beschlagnahme und Verfall (§§ 13, 14)“. |
| 16 | 3 | ja | „Soweit“-Überschrift, „Satz 2 bis 4“ und der fehlende Verb-Satz im Befund sind korrigiert. |

Neu aufgenommen, weil der Befund das Gesetz hergab: Wien § 12 Abs 3 (Übergang bis 31. 12. 2025). Das Modell gibt für Stichtage vor dem 1. 1. 2026 `none`.
