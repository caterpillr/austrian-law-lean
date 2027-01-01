# Review 31. 12. 2026: AZHG, Einsatzbereitschaft, Rückerstattung, Verjährung, Zuschläge (`azhg-bereitschaft-rueckzahlung`)

Geprüft gegen die gespeicherten RIS-Texte (§§ 9, 14, 15, 25, 29, 31a, 32, 34), eigene Antworten vor dem Lesen des Modells, VwGH-Abfragen zu „AZHG 1999“, § 25, § 29, § 9; ohne Build. Die Grenztage (4./5. 3. 2024, Sonntag 3. 3., 30. 6./1. 7. 2005, 28./29. 12. 2011, 5/6 Monate, 2./3. 3. 2026, 2000,00/2000,01) stimmen mit der eigenen Rechnung überein. Pfade unter `AustrianLawLean/`.

## Funde

1. **Klasse 2.** `AZHG/Funktionserhoehung.lean:174-180` (`funktionszuschlag`). § 2 Abs 2 Z 2: inländische Vor- und Nachbereitung „aus 50% des Sockelbetrages“, ohne Zuschläge (der Funktionszuschlag ist Zuschlag nach § 4 Z 5). Der Zweig `| _` gibt für `.inlandsVorbereitung` den vollen Zuschlag: Kompaniekommandant ergibt `some (6, 6)` statt 0. Vorschlag: eigener Zweig `(0, 0)` mit Beispiel.
2. **Klasse 2.** `AZHG/Bereitschaft.lean:246-269` (`anspruchVerjaehrt`, `rueckforderungVerjaehrt`). `w.nicht.und h.nicht` macht aus `hemmungOderUnterbrechung = .ja` „nie verjährt“: entstanden 2. 3. 2023, geltend 2040 ergibt `some .nein`. Eine Hemmung (§ 31a Abs 4, bürgerliches Recht) schiebt nur hinaus, eine Unterbrechung lässt neu laufen. Vorschlag: nach Fristende bei `.ja` und `.offen` das Ergebnis `.offen` (Dauer nicht modelliert), nur bei `.nein` verjährt; Beispiel anpassen.
3. **Klasse 2.** `Funktionserhoehung.lean:155-158`. Stellvertretung des Kommandanten eines Beobachterteams (Abs 5 Z 2) ergibt `some ⟨2, 2⟩` (Beispiel `beobachter := some (false, true)`). Abs 7 nennt nur Abs 5 Z 1; Docstring und „Spannungen“ sagen für nicht genannte Stellvertretungen `none`, so auch bei Abs 1 Z 4 bis 8. Vorschlag: `stv && !sektor` ergibt `none`.
4. **Klasse 3.** `Funktionserhoehung.lean:34` (Befund). „Ein Vorgesetzter eines Kontingents allein hat einen höheren Zuschlag als jede Funktion nach Abs 1“ ist falsch: Zugkontingent 6 und Kompaniekontingent 8 liegen unter dem großen Verband (10). Bewiesen ist es nur für `.grossVerband`. Vorschlag: „ab der Stärke eines großen Verbandes“; der Docstring „Kein Vorgesetzter einer Funktion“ gehört mit berichtigt.
5. **Klasse 3.** Satznamen: `ohne_ablehnung_nichts` (`Bereitschaft.lean:301`) behauptet mehr als bewiesen; ohne Ablehnung, aber bei mangelnder Eignung ist zurückzuzahlen (etwa `ohne_bedarf_oder_zeitablauf_nichts`). `stellvertretung_nur_genannte` (`Funktionserhoehung.lean:297`) beweist, dass die übrigen Stellvertretungen den vollen Wert haben, obwohl der Text dazu nach Modulkopf nichts regelt (`abs1WE .zug true = 4`).
6. **Klasse 2.** `Bereitschaft.lean:158` (`vorzeitigesEnde`). Die Bereitschaft endet mit dem zuerst eingetretenen Grund; das Modell zieht immer die Ablehnung vor. Feststellung der Nichteignung wegen Dienstunfalls und spätere Ablehnung ergibt `.ablehnung` und damit Rückerstattung. Der Docstring („Reihenfolge ohne Vorrang: Ablehnung vor Eignung“) widerspricht sich. Vorschlag: bei mehreren Gründen `none`/offen oder die Daten als Eingabe.
7. **Klasse 3.** `Bereitschaft.lean:36-55` (Rechtsprechung) und `Verlauf` (`:172-178`). Zentrale Rechtssätze fehlen: VwGH 15. 7. 2011, 2008/11/0181 (X01 bis X03: wer die Freiwilligkeit aufgibt, etwa durch Kündigung, ist ungeeignet nach Z 2, damit Rückerstattung); 16. 9. 2013, 2013/12/0072 (X02, X08: ohne Verschulden; X03: Bruttoprinzip); 18. 9. 2012, 2010/11/0019 (nur Einsätze während der jeweiligen Bereitschaft); 23. 5. 2012, 2008/11/0040 (X02: Auslandsübungen sind kein Auslandseinsatz nach Abs 1 Z 2). Vorschlag: ergänzen und an den Feldern `einsatzGeleistet`, `einsatzMonate` (jeweilige Bereitschaft, keine Übungen), `seitBeginn`, `seitLetztemEinsatz` (brutto) nennen.
8. **Klasse 3.** `Bereitschaft.lean:99` (`@key …/p25/abs1` an `bereitschaftJahre`). Die Funktion bildet nur die drei Jahre ab; Personenkreis (Soldaten in Einheiten nach § 101a GehG), schriftliche freiwillige Meldung und sechs Monate fehlen und stehen nicht unter „Nicht modelliert“.
9. **Klasse 3.** `Bereitschaft.lean:125, 129` (`weiterverpflichtungAngenommen`). Berührt die Vierwochenfrist das Frühjahr 2020, bleibt das Ergebnis für immer offen: Meldung 2. 3. 2020, heute 2026 ohne Ablehnung, oder Ablehnung 2025. Keine Lesart trägt das. Vorschlag: wie `innerhalbDreiJahren` eine obere Grenze (danach `.ja`).
10. **Klasse 4.** `Funktionserhoehung.lean:153`. `[(kompanie, false), (zug, true)]` ergibt `none`, obwohl nach Abs 4 die Kompanie (6) jede denkbare Bewertung der Zugsvertretung übertrifft.
11. **Klasse 4.** `Bereitschaft.lean:80, 309`: `praemien_verjaehren_nicht` ist `rfl`, nicht als Entfaltung ausgewiesen und steht als Schlüsselsatz in Modultabelle und Befund. Die Antwort zu `frage_praemien_verjaehrung` nennt nur §§ 29 und 31a; das „Nein“ folgt aus VwGH Ro 2020/12/0003.
12. **Klasse 4.** `Bereitschaft.lean`, „Nicht modelliert“: § 34 Abs 1 (vor 2012 Entsandte: bisheriges Recht bis zum Ende der Entsendung, berührt § 29 Abs 5) fehlt. `Taetigkeit` nennt die Voraussetzung „dauernde Tätigkeit“ (§ 9) nicht. `Auslandszulage.lean:73` nennt § 15a „Dienstverhältnis aus Anlass der Entsendung“; § 15a regelt die Zuständigkeit.

## Prüfblatt

* Stichprobe §§ 11, 15a, 26: Einordnung trägt (§ 26 kann über die Eignung nach Z 2 wirken, VwGH 2011/11/0061, im Modell Eingabe).
* Wiederholte Abfrage „AZHG 1999“ (VwGH): 58 Treffer bestätigt. Die nicht gelesenen älteren enthalten die Rechtssätze aus Fund 7 und zu § 9 Abs 1 VwGH 4. 9. 2012, 2012/12/0024 (X03, X04: Aufzählung abschließend, keine Analogie); „§§ 9, 14, 15: keine Treffer“ gilt nur für die gelesenen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: `funktionszuschlag` gibt bei der inländischen Vorbereitung `(0, 0)`, mit Beispiel. |
| 2 | Behoben: neue Funktion `nachFristende`; bei Hemmung oder Unterbrechung `ja` oder offen ist das Ergebnis `.offen`. |
| 3 | Behoben: Stellvertretung nach Abs 5 Z 2 ergibt `none`. |
| 4 | Behoben: Befund und Docstring auf das Kontingent ab der Stärke eines großen Verbandes eingeschränkt. |
| 5 | Behoben: Umbenannt in `ohne_bedarf_oder_zeitablauf_nichts` und `stellvertretung_z1bis3_zwei_weniger`; letzterer Satz gilt nur für Z 1 bis 3. |
| 6 | Behoben: `vorzeitigesEnde` durch `endigungsgruende` ersetzt, das alle verwirklichten Gründe nennt; welcher zuerst eintrat, ist Eingabe. |
| 7 | Behoben: Rechtssätze 2008/11/0181, 2013/12/0072, 2010/11/0019, 2008/11/0040 und zu § 9 Abs 1 2012/12/0024 im Volltext gelesen und in die Modulköpfe und Feldbeschreibungen aufgenommen. Zum Bruttoprinzip (2013/12/0072.X03) ist nichts aufgenommen: Der Wortlaut lag nicht vor. |
| 8 | Behoben: Docstring eingeschränkt, Rest unter „Nicht modelliert“. |
| 9 | Behoben: Nach Ablauf von 40 weiteren Tagen ist die Antwort nicht mehr offen, mit Beispiel. |
| 10 | Nicht geändert: Das Modell antwortet vorsichtig mit `none`; im Docstring genannt. |
| 11 | Behoben: als Entfaltung ausgewiesen, aus Modultabelle und Befund als Schlüsselsatz entfernt; die Antwort nennt die Rechtsprechung. |
| 12 | Behoben: § 34 Abs 1, „dauernde Tätigkeit“ und § 15a ergänzt bzw. berichtigt. |

Keine Rechtsauskunft.
