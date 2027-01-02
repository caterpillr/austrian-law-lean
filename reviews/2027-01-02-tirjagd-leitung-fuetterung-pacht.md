# Review: TJG 2004, Jagdleiter, Wildfütterung, Versteigerung (`TirJagdG.Leitung`, `.Fuetterung`, `.Versteigerung`, Fragen)

**Datum:** 2027-01-02. Erst Gesetzestext und Fragen gelesen, eigene Antworten und Grenztage notiert, dann der Diff. Nicht das ganze Projekt gebaut; eine Testdatei zu Fund 1.

**Urteil:** Vor dem Merge Funde 1 bis 3 beheben, 4 bis 6 beheben oder als Lesart ausweisen.

## Funde (nach Schwere)

1. **`Versteigerung.einspruchInFrist` rechnet das Fristende von Hand.** Eingabe: Auflage ab Mo 3. 5. 2027, Einspruch Di 18. 5. 2027. Modell: `nein` (auch als Beispiel in `tirjagdg_einspruch_grenze`). Tag 14 ist der 17. 5. 2027, der Pfingstmontag; `rechtzeitigAvgOderArt5 ⟨2027,5,17⟩ ⟨2027,5,18⟩` gibt `ja` (nachgerechnet). Ein rechtzeitiger Einspruch gilt als verspätet. Behebung: Ende über den Baustein rechnen (Zählweise Tag 13 oder 14 bleibt offen), Feiertagsfall als Satz; Prüfblatt Abschnitt 4 nachziehen.

2. **Die Sechste Durchführungsverordnung (20000621) fehlt; `zaehleinrichtungNoetig` widerspricht ihr.** Sie ist die Verordnung nach § 46 Abs 7 und § 46a Abs 13 (VwGH Ra 2019/03/0123 und Ra 2022/03/0018 zitieren sie), steht weder im Prüfblatt noch mit Nummer in den Modulen. Eingabe `.muffelwild`, Modell: `false` („Nur für Rotwild“). § 11 Abs 1 der Verordnung: Zähleinrichtungen an Anlagen für Rot- **und Muffelwild**; Abs 3: ist das nicht möglich, Wildkameras. Außerdem sagt der Dateikopf zu Ra 2021/03/0146 ‚ohne nähere Vorschriften im Einzelfall‘, ohne zu erwähnen, dass § 10 der Verordnung für die Rehwildeinzäunung Maße nennt (18 cm vertikal, 27 cm horizontal). Behebung: Muffelwild nach Verordnung `true` (Abweichung zu § 46a Abs 6 benennen), Verordnung lesen, unter Fassung und `Nicht modelliert` führen (§§ 5 bis 13, 15).

3. **`frage_jagdleiter_strafe` antwortet uneingeschränkt „Nein“.** Eingabe: Strafe vom 10. 5. 2025, Jänner 2027. § 11a Abs 5 vierter Satz: Die Versagung mangels Verlässlichkeit ist unzulässig, wenn sie außer Verhältnis steht; dasselbe Modul gibt `versagungZulaessig .ja true .ja = .nein`. Die Frage „Geht das?“ ist also nicht mit dem Satz über `verlaesslich` allein beantwortet. Behebung: Antwort „Grundsätzlich nein (nicht verlässlich); die Behörde darf aber nicht versagen, wenn das außer Verhältnis stünde“, mit Satz über `versagungZulaessig`.

4. **`Leitung.aufbewahren` legt eine Lesart still fest.** Eingabe: Erlaubnis erteilt am 15. 3. 2027 für das Jagdjahr 2027/28, heute 1. 4. 2028. Modell: `some false`. § 12 Abs 3: „bis zum Ablauf des der Jagderlaubnis folgenden Jagdjahres“; die Erlaubnis wird nach Abs 2 für ein Jagdjahr ausgestellt, danach liefe die Pflicht bis 31. 3. 2029. Das Modell knüpft an den Erteilungstag. Behebung: Jagdjahr der Geltung als Eingabe, oder dazwischen offen.

5. **`Fuetterung.darfAusfuehren`, zwei Punkte.** (a) `untersagtAm` ist als ‚Tag eines Untersagungsbescheids‘ beschrieben. Bescheid datiert 4. 3., zugestellt 10. 3. (Anzeige 4. 1.): Wer das Datum eingibt, erhält `nein`; maßgeblich ist die Zustellung (§ 46a Abs 4 „fristgerecht rechtswirksam zugestellt“). Behebung: Feld als Tag der Zustellung bezeichnen. (b) `fristZulaessig 7 = .offen`, aber `darfAusfuehren … 7 = none`, und bei `monate = 6` steht nach sechs Monaten `ja`. Behebung: 7 und 8 wie im Text offen zulassen; der Befund ‚Nach sechs Monaten muss die Behörde entschieden haben‘ passt nicht zum selben Satz über acht.

6. **`Fuetterung.fuetterung`.** (a) `vorgeschrieben := true, untersagt := true` gibt `verboten`; der Text regelt den Widerstreit der Verordnungen nach Abs 4 und 5 nicht, der Vorrang ist nicht als Lesart genannt und steht als Beispiel fest. Behebung: `offen` oder Lesart mit Gegenlesart. (b) § 46 Abs 1 zweiter Satz (ausschließlich an Fütterungsanlagen) ist nicht modelliert und fehlt unter `Nicht modelliert`, obwohl `@key p46/abs1` den ganzen Absatz beansprucht.

## Kleineres

7. `salzVerboten`: (a) Vorschreibung nach Abs 4 im September an der Anlage gibt `false`; ob das eine ‚Fütterungszeit‘ ist, ist offen. (b) Rotwild-Tbc-Verordnung § 6 Abs 2 (keine Salzlecken auf Weidegebieten von Nutztieren) fehlt.
8. `erlaubnisZulaessig`: fehlende Hegeabschussangabe („ist anzugeben“, ohne Rechtsfolge) macht die Erlaubnis `nein` (AGENTS: Ordnungsvorschrift ist kein Ausschlussgrund). Die Unterfertigung der gemeinsamen Erlaubnis (Abs 4 letzter Satz) fehlt trotz `@key p12/abs4`.
9. Kopf von `Leitung` ‚Jede Funktion mit Datum gibt `none`‘: `verlaesslich` und `regelfall` rechnen auch für 2021.
10. `beschlussfaehig` hat nur ein `vertreten`; Satz 2 stellt auf den Versammlungsbeginn ab (Beginn 40 von 100, nach dem Warten 50: nach dem Text beschlussfähig, Modell `offen`). Die Eingabe als Stand zum Beginn beschreiben.
11. Prüfblatt § 46 ‚frühere Fassung: andere Reihenfolge der Sätze‘: `LTI40043387` hat keine Abs 9 und 10. Sechste DVO in Abschnitt 1 oder 2 nachtragen.

## Geprüft ohne Fund

- Fragen Gastkarte, Gamswild, Anzeige Rehfütterung (4. 3. noch nicht, 5. 3. ja), 3 Hektar, halbe Stimmen, Zweidrittelmehrheit: Antwort und Satz decken sich.
- Stimmen nach Fläche, Mehrheiten, § 22 (zwei Monate, vier Wochen), §§ 24, 25, § 11a Abs 2, 4, 6, § 47, § 69 Abs 5.
- Prüfblatt „ohne Einfluss“: §§ 11b, 71, 72 nachgelesen, zutreffend.
- Rechtsprechung: Abfrage § 46 Vwgh (3 Treffer) wiederholt; §§ 15 und 26 ohne Treffer; § 11a Lvwg 8 Treffer, beide LVwG-Rechtssätze und Ra 2019/03/0123 L04 bis L06, 90/19/0455 tragen die Angaben.
- Frühere Fassungen `LTI40043387`, `LTI40047315`, `LTI40043384` stichprobenweise bestätigt.

## Erledigung

1. Behoben: `einspruchInFrist` rechnet beide Enden (Tag 13 und 14) über `rechtzeitigAvgOderArt5`; Feiertagsfall (Pfingstmontag) in `tirjagdg_einspruch_grenze`.
2. Behoben: `zaehlung` (vorher `zaehleinrichtungNoetig`) nach § 11 der Sechsten Verordnung mit Muffelwild und Wildkameras; § 10 unter Rechtsprechung, übrige Bestimmungen unter `Nicht modelliert`.
3. Behoben: Antwort „Das ist offen“ mit `versagungZulaessig`.
4. Behoben: `aufbewahren` fragt nach dem Jagdjahr der Geltung; zwischen den beiden Zählweisen `offen`.
5. Behoben: Feld ist der Tag der Zustellung; 7 und 8 Monate werden gerechnet, abweichend von sechs Monaten `offen`; Befund neu gefasst.
6. Behoben: Untersagung neben Vorschreibung `offen` (Lesart benannt); § 46 Abs 1 Satz 2 unter `Nicht modelliert`.
7. bis 11. Behoben bzw. ausgewiesen: `salzVerboten` dreiwertig, Salzlecken-Regel genannt; fehlende Hegeabschussangabe `offen`, Unterfertigung genannt; Kopfsatz zum Geltungsbeginn; `vertreten` beschrieben; frühere Fassungen nachgelesen und berichtigt.
