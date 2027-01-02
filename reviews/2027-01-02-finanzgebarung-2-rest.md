# Review: Finanzgebarung, Rest (Salzburg, Niederösterreich, Burgenland), 2. Jänner 2027

Geprüft gegen den Volltext der drei Gesetze (Fassung 2. 1. 2027). Wochentage nachgerechnet: 31. 12. 2016 Samstag, 31. 12. 2028 Sonntag (stimmen). Gesetzeszitate in „…“ stehen im Text (Ausnahme Befund 22).

## Klasse 1 (falsches Ergebnis)

1. `SbgFinGebG/Finanzgeschaeft.lean`, `abs3` (und `abs2`): Für Maßnahmen ab 2. 7. 2013 liefert `geschaeftstypVerordnet = nein` das Ergebnis `nein`. § 8 Abs 5: Bis zum Inkrafttreten der Verordnung nach § 3 Abs 4, längstens bis 31. 12. 2013, „dürfen risikoaverse Finanzgeschäfte auch ohne Zulässigkeitserklärung“ abgeschlossen werden. „Keine Wirkung heute“ trägt nicht, weil die Funktion alte Daten annimmt und beantwortet. Ebenso prüfen `abs2`/`abs3` die Ausnahme des § 8 Abs 2 („entgegen § 3 Abs 1 bis 3“) nicht und sagen dort `nein` ohne Hinweis im Docstring.
2. Ebenda, `uebergangAnschluss`: Keine Eingabe dafür, dass es eine Anschlussfinanzierung (Rollierung) oder risikoreduzierende Absicherung eines bestehenden Geschäfts ist (§ 8 Abs 2, Einleitung). Ein neues, beliebiges Geschäft mit Zusammenhang zu einem Altgeschäft, Strategie und Anpassung ergibt `ja`.
3. `NOeFinMindest/Risikoaversion.lean`, `kassenRestlaufzeit`, `fremdwaehrung`, `derivatMitGrundgeschaeft`, `kreditVorgaben`: kein Datum, also `ja`/`nein` auch für Fälle vor dem 1. 6. 2014 (§ 8). Der Kopf behauptet: „Vor dem Geltungsbeginn antwortet die Funktion mit `none`“; das tut nur `geltungsbeginn`, das keine andere Funktion benutzt.

## Klasse 2 (Formulierung oder Grenze stimmt nicht)

4. `Fragen/RisikoaverseFinanzgebarung.lean`, alle `frage_noe_*`: Der Modulkopf verlangt, die offene Weitergeltung unter dem heutigen NÖ GRFG „in jeder Antwort“ mitzunennen. Keine Frage nennt sie.
5. Ebenda, `frage_noe_kasse_zwoelf_monate`: unbedingtes „Ja“. § 1 Z 2 verlangt auch den Zweck (um die in diesem Zeitraum anstehenden Zahlungsverpflichtungen erfüllen zu können), Z 3 Instrument und gute Bonität. Richtig wäre: Die Laufzeitgrenze steht nicht entgegen.
6. Ebenda `frage_bgld_saldo_vier_prozent` und `bgldhstg_saldo1_vier_prozent`: „gilt für jede Bezugsgröße“ ist falsch und unbewiesen. 4000 Cent sind nur bei Bezug 100000 vier Prozent; bei Bezug 80000 ergibt `saldo1` `ja`. Ein Satz mit Allquantor (`100 * s = 4 * b`, `0 < b`) fehlt.
7. `BgldHStG/Haushaltsstabilitaet.lean`, Kopf „Saldo 3“, `saldo3`, Befunde: „Die Ausnahmen stehen in § 3 Abs 3 bis 5“ ist nicht gelesen und so nicht belegt. Der gelesene § 3 Abs 2 (Betriebsabgang der Fondskrankenanstalten „ausgenommen“) ist selbst eine in § 3 angeführte Ausnahme (§ 4 Abs 2). Er fehlt als Eingabe, und im Abschnitt „Nicht modelliert“ steht, er betreffe nur eine nicht gerechnete Grenze.
8. Ebenda, `saldo1` ab 2027 mit `bezugCent = 0`: `none` auch bei Saldo unter 0, obwohl schon „ausgeglichen ab 2026“ (§ 4 Abs 1) sicher verletzt ist; feststehend sollte `nein` sein.
9. Ebenda, `schuldenEnde`: prüft nur den Stand am Jahresende. § 7 Abs 3 sagt „dauerhaft“; `some ja` für 2029 belegt nicht, dass während des Jahres unterschritten war. Docstring und Lesart sollten das sagen.
10. `SbgFinGebG`, `uebergangAnschluss`: ohne zeitliche Grenze (`ja` etwa für 2026), obwohl § 8 Abs 2 die Anpassung bis Ende 2016 oder bis zu einem späteren Endtermin der Strategie verlangt. Ob danach noch „entgegen § 3“ vereinbart werden darf, wäre mindestens `offen` oder als Lesart auszuweisen.
11. Ebenda, Kopf, Befunde: „Der Abs 3 gilt nach § 8 Abs 3 sinngemäß für § 3 Abs 6“. Nach § 8 Abs 3 gilt **Abs 2** (des § 8) sinngemäß in Bezug auf § 3 Abs 6. Genannt sind auch Gemeindevertretung und Verbandsversammlung, nicht nur Landesregierung und Gemeinderat.
12. Ebenda, Grund zu § 3 Abs 6 (`@nicht-modelliert`, Kopf „Zuständigkeit der Organe des Unternehmens“): Der Text regelt keine Organzuständigkeit, sondern eine Sicherstellungspflicht der Rechtsträger (über 50 %, nicht ordentliche Geschäftsgebarung, dann Abs 3). Das ist eine Regel mit Rechtsfolge; der Grund trägt nicht.
13. Ebenda, `sbgfingebg_abs3_kredit_nein`: „ohne bestmögliche Lösung“ verletzt Z 2 nur, wenn auch keine liquide Bedeckung **fehlt** (Z 2 ist ein „oder“). Der Parametername `liquideBedeckungOderBestmoeglich` dreht die Polung um: `ja` heißt „Bedeckung fehlt oder bestmöglich“.
14. `NOeFinMindest`, Kopf: „Modelliert sind § 1 Z 1 und Z 2 … § 1 Z 6“, während Z 1 `@nicht-modelliert` ist und „Nicht modelliert“ zu Z 6 sagt „kein eigenes Ergebnis“, obwohl `kreditVorgaben` den Schlüssel trägt. Zu Z 1 heißt es, der Zweck werde vom Aufrufer übergeben; keine Funktion nimmt ihn. § 1 Z 6 gilt für alle Finanzgeschäfte, nicht nur Kredite.
15. `NOeFinMindest`, § 1 Z 1 gegen `SbgFinGebG.abs2`: Derselbe Rechtsbegriff (Kredit zur mittel- oder langfristigen Veranlagung unzulässig) ist in Salzburg gerechnet, in NÖ nicht, mit dem Verweis auf Salzburg als Grund. Das ist kein Grund; die Regel wäre hier ebenso zu rechnen.
16. Docstrings mit Allaussage an einem Einzeldatum: `sbgfingebg_abs2_nein_genau_dann` („Nach dem Geltungsbeginn …“, nur 20240101). `frage_noe_kasse_dreizehn_monate`: „auch nicht mit Tagen mehr als zwölf Monate“ ist unverständlich, bewiesen ist nur `(13, false)`.

## Klasse 4 (Prosa und Prüfblatt)

17. Prüfblatt, Sbg § 9: „in § 8 Abs 1 beschrieben“ stimmt nicht; § 9 regelt das Inkrafttreten von § 6 idF LGBl 71/2020.
18. Prüfblatt: verweist auf PR.md, die im Arbeitsordner dieses Pakets nicht liegt (Ausschluss von 20001150 so nicht nachprüfbar).
19. Prüfblatt nennt Abfragen auch bei „Justiz“, die Modulköpfe nur Vwgh, Lvwg, Vfgh. Eines von beiden angleichen.
20. Prüfblatt und Sbg-Kopf: § 2 „in den Eingaben erfasst“; keine Eingabe bildet Rechtsträger oder Finanzgeschäft ab. Prüfblatt nennt § 3 Abs 1 „Sollsatz“; der Text sagt „haben … auszurichten“.
21. Bgld-Kopf: „Der 31. Dezember 2028 war ein Sonntag“ (liegt in der Zukunft: „ist“). NÖ-Befunde: „Die Zwölf-Monats-Grenze hat eine Grenze von einem Tag“ ist unverständlich.
22. Bgld-Kopf, Lesart „ausgeglichen“: „nicht defizitär“ steht in „…“, ist aber kein Wortlaut des Gesetzes (eigene Wörter gehören in ‚…‘).

## Erledigung

| Nr | Was geschehen ist |
| --- | --- |
| 1 | Behoben: `SbgFinGebG.zulassungVerordnung` (§ 8 Abs 5) nimmt Z 3 bis 31. Dezember 2013 aus, solange keine Verordnung in Kraft ist; `abs3` nutzt sie; Beispiele `sbgfingebg_zulassung_uebergang`, `sbgfingebg_abs3_uebergang_2013`. Der Hinweis zu § 8 Abs 2 steht in den Docstrings von `abs2` und `abs3`. |
| 2 | Behoben: `uebergangAnschluss` hat den Eingang `art` (Anschluss oder Absicherung, Wertung) und liefert `offen` nach dem 31. Dezember 2016. |
| 3 | Behoben: alle NÖ-Funktionen außer `geltungsbeginn` nehmen `stichtag` und antworten vor dem 1. Juni 2014 mit `none` (`nOeFinMindest_vor_geltung`). |
| 4 | Behoben: jede Frage zur NÖ-Verordnung nennt den Vorbehalt (offen, GRFG). |
| 5 | Behoben: Antwort „Ja, was die Laufzeit angeht“; Zweck, Instrument und Bonität sind eigene Voraussetzungen. |
| 6 | Behoben: „jede Bezugsgröße über null“; Allgemeinsatz `bgldhstg_saldo1_vier_prozent_allg` (`100 * s = 4 * b`, `0 < b`). |
| 7 | Behoben: Kopf nennt nur die gelesenen Ausnahmen; Abs 2 als offene Frage; keine Behauptung mehr über § 3 Abs 3 bis 5. |
| 8 | Behoben: `saldo1` gibt ab 2027 bei Defizit `nein`, auch ohne Bezugsgröße (`bgldhstg_saldo1_defizit_ohne_bezug`). |
| 9 | Behoben: Docstring und Lesart sagen, dass nur der Jahresendstand geprüft wird. |
| 10 | Behoben: `uebergangAnschluss` gibt nach dem 31. Dezember 2016 `offen`. |
| 11 | Behoben: § 8 Abs 3 verweist auf Abs 2 (nicht Abs 3); Gremien korrigiert. |
| 12 | Behoben: § 3 Abs 6 ist modelliert (`abs6`: Unternehmen, außerordentlich, folgt Abs 3). |
| 13 | Behoben: Parameter heißt `liquideBedeckungOderBestmoeglich`; Beispiel-Beschreibung korrigiert (Z 2 sicher nicht erfüllt). |
| 14 | Behoben: NÖ-Kopf nennt Z 1, Z 2 und Z 6 als modelliert; Z 6 gilt für alle Finanzgeschäfte (Lesart im Kopf). Z 1 ist jetzt `kreditZweck`. |
| 15 | Behoben: NÖ Z 1 wird selbst gerechnet (`kreditZweck`), nicht mit Verweis auf Salzburg. |
| 16 | Behoben: `sbgfingebg_abs2_nein_genau_dann` ist jetzt ∀ über Daten nach dem 1. Juli 2013; die NÖ-Docstrings sind präziser. |
| 17 | Behoben: Prüfblatt § 9 korrigiert. |
| 18 | Behoben: Prüfblatt nennt den Ausschluss von 20001150 in eigenem Abschnitt 5 (nicht mehr PR.md). |
| 19 | Behoben: Modulköpfe und Prüfblatt nennen Justiz, Vwgh, Vfgh, Lvwg. |
| 20 | Behoben: „§ 2 erfasst in den Eingaben“ ersetzt; Sollsatz-Wortlaut geändert. |
| 21 | Behoben: Zeitform „ist ein Sonntag“; NÖ-Befund umformuliert. |
| 22 | Behoben: „nicht defizitär“ steht nicht mehr in Anführungszeichen. |

Nicht geändert: keine. Der Befund zu 2 ist als Modellgrenze beibehalten (Art der Transaktion ist Eingabe, nicht erkannt).
