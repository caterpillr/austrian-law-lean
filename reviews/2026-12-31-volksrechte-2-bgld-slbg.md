# Review volksrechte-2 (Bgld VBefr, Bgld VBegehr, Slbg VBefr), 31. 12. 2026
**Urteil: so nicht fertig.** Grundrechenfristen stimmen; aber 4 falsche Ergebnisse/Antworten (Klasse 1), mehrere fehlende Voraussetzungen und falsche Kopfsätze. Kein RIS-Zugriff; Gegenproben zu 1, 3, 4, 8, 12, 18, 19 per #eval in Temp-Datei bestätigt.
Kürzel: SV = SlbgVolksbefragungsG, BB = BgldVolksbefragungsG, BG = BgldVolksbegehrensG (je Verfahren.lean), F = Fragen/VolksrechteLaender2.lean.

## Klasse 1
1. SV `antragsWegErfuellt`, F `frage_slbg_volksbefragung_antrag`. Satz § 3 Abs 1 Z 2 c „von wenigstens 10 v. H. der Einwohner jener Gemeinde(n)“. Modell: bei einwohner=0 ist 0 ≤ 0 wahr (ebenso lit a bei mitglieder=0). `antragsWegErfuellt 36 0 0 0 0 = true`: Antrag ohne jede Unterschrift genügt; die Frage (36 0 10000 0 0) beweist nichts über 10 000. Richtig: false; lit c nur bei Gemeinde-Befragung (Option) und einwohner>0, Frage mit Gegenfall 9 999 = false.
2. BB `abstimmungstagZulaessig`, Befund 2. § 7 Abs 3 „darf aber nicht auf einen Tag festgelegt werden, an dem eine Wahl in einen allgemeinen Vertretungskörper stattfindet“. Modell: kein Eingang für den Wahltag, Docstring nennt trotzdem Abs 3, Befund „fällt nie auf einen Wahltag“. Sonntag mit Landtags-/Nationalratswahl → true; richtig false.
3. SV `unterstuetzungZaehlt` (gleicher Tag). § 7 Abs 2 b „innerhalb der letzten sechs Monate vor dem Tag der Einbringung des Antrages bestätigt“. Modell: bestätigt 1. 3. 2027, eingebracht 1. 3. 2027 → true; nach Wortlaut liegt das nicht „vor dem Tag“ → false (mindestens als Lesart mit Gegenlesart).
4. SV `unterstuetzungZaehlt` (Monatsende). Modell rechnet vorwärts (b+6 Monate), Kopf sagt „Rückrechnung“; Text rechnet vom Einbringungstag zurück. b=28. 2. 2027, E=31. 8. 2027: Modell false, rückwärts (31. 8. − 6 M = 28. 2.) true; ebenso b=29. 2. 2028, E=31. 8. 2028. Zudem Kopf „das Modell beurteilt dort nicht“: falsch (31. 8. 2026/28. 2. 2027 → true). Richtig: offen oder Lesart benennen.
5. F `frage_bgld_volksbegehren_gemeinden`. § 1 Abs 3/4: „übereinstimmender“, „in der Form eines Gesetzesentwurfes“, „innerhalb von sechs Monaten … einlangen“, „unzulässig, wenn … negativen finanziellen Auswirkungen“. Antwort „Ja“ ohne Vorbehalt: 10 einstimmige Beschlüsse für ein Gesetz mit Kosten fürs Land → richtig unzulässig. Antwort bedingt formulieren.

## Klasse 2
6. BG `gemeindeBeschluesseRechtzeitig`: § 1 Abs 4 nennt keinen Anfang; Lesart „frühester Beschluss“ fest als Bool, kein einziger Satz dazu. Beschluss 1. 1. 2027, Einlangen 15. 7. 2027, erstes Einlangen 1. 3.: Modell false, Lesart „ab erstem Einlangen“ true. Richtig: offen zwischen den Lesarten.
7. BB/BG `einspruchRechtzeitig`, `anordnungRechtzeitig`, `stimmlisteRechtzeitig`: § 22 bzw. § 24 „Die Bestimmungen der §§ 88 bis 91 LTWO 1995 über Fristen … gelten sinngemäß“. Modell rechnet „wie § 32 Abs 2 AVG“, erwähnt den Verweis weder als Annahme noch unter „Nicht modelliert“ (LTWO nicht gelesen). `beispiel_einspruch_eine_woche_bgld_vbef`: Ende 21. 2. 2027 ist Sonntag, Montag 22. 2. wird hart false.
8. BB/BG/SV Untergrenzen fehlen: § 19 „vom Tag der Verlautbarung … an“, § 9 Abs 1 „Nach Anordnung“. `einspruchRechtzeitig 14.2. 1.2. = true` (auch Anfechtung, Anordnung vor Rechtskraft, Stimmliste vor Kundmachung; Bestätigung nach Antrag).
9. BG `eintragungGueltig`: § 13 Abs 3 „Gültige Eintragungen … nur auf vorschriftsmäßigen Eintragungslisten (§ 11)“ fehlt als Eingabe und in „Nicht modelliert“: Eintragung auf losem Blatt → true, richtig false.
10. BG fehlt ohne Ausweis: § 9 Abs 1 Stimmberechtigung („spätestens mit Ablauf des letzten Tages der Eintragungsfrist das Wahlrecht“, anderer Zeitpunkt als bei der Befragung!); § 10 Abs 2 „mindestens zwei Stunden“ an Sa/So/Feiertag. „§ 3 Abs 1, 3, 5 … ohne Rechtsfolge“ ist falsch: § 5 Abs 2 macht §§ 3, 4 zur Stattgebungsvoraussetzung (ein Begehren je Antrag, Gesetzentwurf, Begründung).
11. BB `ergebnisEinerFrage`: § 14 Abs 1 Z 1, 2, 5 (nichtamtlich, abgerissen, nicht eindeutig) und Z 4 zweiter Fall (mehrere Möglichkeiten) fehlen, auch in „Nicht modelliert“; „gültig beantwortet, wenn genau eine … gesetzt ist“ ist zu weit. Ebenso nirgends genannt: § 6 Abs 2/3 (Abweisung, Verbesserung), § 1 Abs 3 Ausschlüsse nur pauschal „ohne Frist oder Zahl“; SV § 7 Abs 2 b „nur eine Unterstützungserklärung“, § 10 Abs 4.

## Klasse 3
12. F `frage_bgld_volksbegehren_eintragungsfrist`: „Einen Tag früher wäre es nicht zulässig“ liest sich als Kundmachung am 3. 1.; die ist zulässig (true). Gemeint ist der Beginn 28. 2.
13. SV „Nicht modelliert“ § 18: „Sperre der Landesregierung bei Gefahr im Verzug“ ist verkehrt: „darf die Landesregierung nur bei Gefahr im Verzug einen Beschluß fassen“ (Sperre gilt außer bei Gefahr im Verzug).
14. SV Befund 4 „Ein Abstimmungstag, der auf das Ende einer Frist fällt, wird nicht verschoben“: § 19 Abs 1 handelt vom Fristende auf Sonn-/Ruhetag, nicht vom Abstimmungstag.
15. SV F-Antrag „schon mit diesem Quorum zulässig“, Befund 1 „genügt“: § 3 Abs 1 verlangt zusätzlich „und die Zulässigkeit gemäß § 8 Abs. 2 festgestellt wird“.
16. Alle drei Köpfe: „Fällt ein solches Ende auf einen Sonn- oder Feiertag, beurteilt das Modell diesen Fall nicht“, BG „Monatsende-Fälle … nicht beurteilt“: die Funktionen liefern immer true/false.
17. BB Kopf: „Art 30 Abs 1 und Art 33 des Bgld. L-VG“ ist Volksbegehren/Volksabstimmung; Volksbefragung ist Art 67 (so `Landesverfassung/Volksrechte`).
18. BB Zählweise: 16. Geburtstag 29. 2. → „28. Februar“: Geburtsjahr+16 ist wieder Schaltjahr (außer um 2100), Klemmung greift praktisch nie. `beispiel_alter_sechzehn` „mit Schaltjahr“ enthält keines. Geburt am Tag nach der Abstimmung (Gegenlesart: 16. Lebensjahr endet „mit Ablauf“ des Abstimmungstags) nicht als Lesart genannt, kein Satz (26. 4. 2011 → false).

## Klasse 4
19. Einseitig/ungetestet: BB `antragZahlReicht` ganz ohne Satz (6000/5999); BG kein 1999, `eintragungsEnde`, Sechs-Monats-Grenze (Beginn 28. 6. true / 29. 6. false bei Kundm. 4. 1. 2027), `eintragungsorteRechtzeitig`; BB §10 und SV §9 Abs 4 nur „zu spät“, nicht „zu früh“ (15 bzw. 11 Tage fehlen).
20. Nur ein Ausgang: F `…antrag` (BG, SV), `…gemeinden`, `…sechzehn`, `…ja_nein`, `…fuenf_fragen`; SV `beispiel_unterstuetzung_nach_einbringung`.
21. Eigene Wörter in „…“ (SV Docstring `zehnProzentDerEinwohner`: „10 · Unterstützer ≥ Einwohner“, „mindestens 10 v. H.“); leerer Abschnitt „## Modell“ (SV); BB „Geltungsbeginn“ zu § 9/§ 21 verworren; BG `gemeindeWegErfuellt`: sagen, dass `uebereinstimmend` die einstimmigen mitzählt; „LGBl. Nr. 44/1981“ für beide Bgld-Gesetze aus dem Text nicht belegbar, prüfen.

## Geprüft und richtig
Quoren 6 000 / 2 000 / 10 bzw. 18 / Drittel / 10 000 / 10 v. H. (≥, ohne Rundung; Sonderfall 0 s. Nr. 1); Bestätigung ab 1. 1. des Vorjahres; 8 Wochen/6 Monate Richtung; Stichtag (nicht vor Kundmachung, 42 Tage); 6 und 1 Wochen (§ 10 Abs 1, § 11 Abs 1); 14 Tage Anordnung, 21 Tage Stimmliste, 14./12. Tag, 21 Tage Stimmverzeichnis (Tag exakt); Slbg Einspruch 7 Tage ohne Verschiebung (§ 19); höchstens 5; Mehrfachfrage nur bei genau 1; Alter/Wahlrecht getrennt nach § 8 Abs 1; Sonntag = Wochentag 6; `finanzZulaessig` dreiwertig.
„…“-Zitate in den drei Modulköpfen: wortgetreu (skriptgeprüft, Auslassungen berücksichtigt). Kein Docstring nennt etwas „Gesetzeswortlaut“. Repo unverändert.

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | Behoben: `SlbgVolksbefragungsG.antragsWegErfuellt` verlangt bei Drittel und Gemeindequorum eine Unterschrift beziehungsweise Unterstützer > 0; Beispiel `antragsWegErfuellt 36 0 0 0 0 = false`. |
| 2 | Behoben: `BgldVolksbefragungsG.abstimmungstagZulaessig` hat die Eingabe `wahltag`; Beispiel `beispiel_abstimmungstag_wahltag`. |
| 3 | Behoben: strikt „vor dem Tag der Einbringung“ (`Datum.lt`); Beispiel am selben Tag = `some false`. |
| 4 | Behoben: `unterstuetzungZaehlt` gibt `none` bei Tagen nach dem 28. (Monatsende); Kopf korrigiert. |
| 5 | Behoben: Antwort in `frage_bgld_volksbegehren_gemeinden` nennt den Vorbehalt (§ 1 Abs 4). |
| 6 | Behoben: Anfang der Sechs-Monats-Frist ist eine Eingabe, nicht festgelegt. |
| 7 | Teilweise: LTWO-Verweise (§§ 88–91, §§ 45–54) im Kopf als nicht gelesen genannt; die Fristen bleiben Lesarten. Nicht nachgelesen. |
| 8 | Teilweise: Untergrenzen ergänzt, wo der Text „ab“ / „nach“ sagt (Anordnung ab Rechtskraft, Stimmliste nach Kundmachung, Einspruch/Anfechtung ab Verlautbarung). Die Bestätigung „nach dem Antrag“ ist nicht eingebaut: der Text sagt dazu nichts. |
| 9 | Behoben: `BgldVolksbegehrensG.eintragungGueltig` hat die Eingabe „vorschriftsmäßige Liste“ (§ 13 Abs 3). |
| 10 | Teilweise: § 9 Abs 1, § 10 Abs 2 und § 3/§ 4 als „nicht modelliert“ genannt, § 5 Abs 2 korrigiert. Keine Funktion dafür. |
| 11 | Teilweise: Nicht-modelliert-Liste ergänzt (§ 14 Abs 1 Z 1, 2, 5; § 6 Abs 2, 3; § 1 Abs 3 Z 2; Unterstützungen nur eine je Person). |
| 12 | Behoben: Antwort in `frage_bgld_volksbegehren_eintragungsfrist` korrigiert (Beginn 28. Februar). |
| 13 | Behoben: § 18 Salzburg richtig beschrieben (Sperre gilt außer bei Gefahr im Verzug). |
| 14 | Behoben: Befund zu § 19 Abs 1 Satz 2 Salzburg betrifft das Fristende, nicht den Abstimmungstag. |
| 15 | Behoben: Antragsweg ist nicht die Zulässigkeit (§ 8 Abs 2); Befund und Frage angepasst. |
| 16 | Behoben: Sätze „beurteilt das Modell nicht“ durch die tatsächliche Aussage ersetzt (Tag ohne Verschiebung; Ende an Sonn-/Feiertag nicht geprüft). |
| 17 | Behoben: Art 67 Bgld. L-VG für die Volksbefragung. |
| 18 | Nicht behoben: Gegenlesart zum 29. Februar und zum Geburtstag am Abstimmungstag bleibt als Lesart genannt, ohne eigenen Satz. |
| 19 | Teilweise: Beispiele für 6 000/5 999 und die Grenzen der 6-Monats-Frist nicht ergänzt. Offen. |
| 20 | Teilweise: Wahltag und Eintragungsliste mit beiden Ausgängen getestet; die übrigen Einseitigen offen. |
| 21 | Behoben: eigene Wörter in ‚…‘, leerer Abschnitt „## Modell“ entfernt. „LGBl. Nr. 44/1981“ nicht belegt und nicht geändert (offen). |

Die wörtlichen Zitate in den Köpfen wurden gegen die Gesamttexte im Abruf geprüft (Skript, Auslassungen beachtet). `tools/zitate.py` lief nicht: das RIS-Fenster war geschlossen.
