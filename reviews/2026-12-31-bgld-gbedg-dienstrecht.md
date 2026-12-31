# Review: Bgld. Gemeindebedienstetengesetz 1971 (10000095), Module `BgldGBedG/*` und Fragen (31. 12. 2026)

Geprüft gegen die lokalen Texte (Stand 31. 12. 2026), ohne RIS-Abruf, ohne Build. Keine Rechtsauskunft.
Klassen: 1 falsches Ergebnis für eine Person, 2 falsche oder überzogene Aussage, 3 Formulierung/Kleinigkeit.

## Funde

1. **Klasse 1.** `Dienstverhaeltnis.lean`: `Zusammentreffen.additiv`, `verlaengerungTage`, Kopf „Zählung der Verlängerung“.
   Text § 11 Abs 5: „1. höchstens drei Jahre“ … „b) beim Zusammentreffen von Zeiten nach lit. a mit Zeiten nach Z 2, wobei Zeiten nach Z 2 bis zu zwei Jahren berücksichtigt werden dürfen;“.
   lit b steht unter dem Deckel von drei Jahren: Treffen beide zusammen, sind es höchstens drei. Der Text ist also nicht offen; `additiv` (bis fünf Jahre) ließe lit b leer laufen.
   Beispiel: Beginn 1. 9. 2020, 1000 Tage Z 1, 700 Tage Z 2: `additiv` gibt bis 28. 4. 2029 `ja`, nach dem Text endet die Frist am 1. 9. 2027. `bgld_lesarten_verschieden` schreibt das als Lesart fest.
2. **Klasse 1.** `rechtzeitig`, `bgld_rechtzeitig_nie_nein`, Befund „Eine Antwort ‚nein‘ gibt es nicht“.
   Text § 11 Abs 2: „sind verpflichtet, innerhalb von vier Jahren nach Beginn des Dienstverhältnisses eine Grundausbildung zu absolvieren.“
   Gefragt ist „rechtzeitig?“, nicht die Rechtsfolge. Dass keine Folge genannt ist, macht die Verspätung nicht offen. Offen ist nur das Fenster einer möglichen Verschiebung des Endes (1. 9. 2024 ist ein Sonntag).
   Beispiel: Beginn 1. 9. 2020, keine Verlängerung, Abschluss 1. 1. 2030: `offen` statt `nein`.
3. **Klasse 1.** `Entschaedigungen.lean`: `stundenBetragCent`, `verguetungAm` (2025), `bgld_verguetung_beispiel`; Fragen: `frage_bgld_gbedg_verguetung`.
   Text § 18a Abs 4: „Die in Abs. 3 angeführte Vergütung ändert sich in dem Ausmaß, in dem sich das Gehalt … ändert, erstmals mit 1. Jänner 2011.“
   Die 46 Euro sind danach ein Ausgangsbetrag, der sich seit 2011 ändert. Derselbe Grund, aus dem das Modell ab 2026 `none` gibt, gilt auch für 2025. Dass die Fassung LGBl. 35/2025 die 46 Euro neu als Betrag 2025 festsetzt, belegt der Text nicht.
   Beispiel: Sitzung von 2 h 10 min am 10. 6. 2025: „Ja, 138 Euro“ ist nicht belegt. Sicher wären nur drei angefangene Stunden; der Betrag ist offen (eine Untergrenze nur, wenn das Gehalt nie sank, als Annahme zu nennen).
4. **Klasse 2.** `Lesart.alternativ`, Kopf „‚sowie‘ in § 8“, Befund, `bgld_lesarten_unterscheiden_bei_pruefung_frueh`, `uebergabe`-Befund.
   Text § 8: „wird auf Ansuchen der Gemeindebeamtin oder des Gemeindebeamten nach vier Jahren sowie nach erfolgreicher Ablegung der Gemeindeverwaltungsdienstprüfung (3. Abschnitt) definitiv.“
   „sowie“ reiht an (und). Für „oder“ ist kein Beleg genannt. `alternativ` macht definitiv ohne Prüfung (nach vier Jahren) oder mit Prüfung nach zwei Jahren. Die Behauptung „Der Text entscheidet das nicht“ ist überzogen; kumulativ sollte die Antwort sein.
5. **Klasse 2.** `Mehraufwand.lean`: `versagenZulaessig`, `bgld_versagen_ohne_grund`.
   Text § 27 Abs 2: „Die Genehmigung darf nur versagt werden, wenn die beabsichtigte dienstrechtliche Maßnahme“ …
   Das ist eine notwendige Bedingung. `nein` ohne Grund ist sicher; `ja` („zulässig“) folgt nach AGENTS.md („nur … wenn“) nicht schon aus einem Grund, und § 27 Abs 1 (nur Beschlüsse nach § 25 Abs 2 Z 2, 4, 5, 7, 8, 9) ist nicht geprüft.
   Beispiel: ein nicht genehmigungspflichtiger Beschluss, der Gesetze verletzt: Modell `ja`, eine Versagung gibt es dort nicht. Mindestens die Annahme im Docstring nennen. „zulässig, aber nicht geboten“ (Befund) beweist kein Satz.
6. **Klasse 2.** `Dienstverhaeltnis.lean`, Kopf „Geltungsbeginn“: „§ 11 Abs 2 gilt für Dienstverhältnisse, die ab 1. Jänner 2015 begonnen haben“.
   Text § 47 Abs 6 Z 1 nennt nur das Inkrafttreten („§§ 11 bis 13 … mit 1. Jänner 2015“), keine Regel nach dem Beginn. Richtig ist: für frühere Beginne nicht geklärt.
7. **Klasse 3.** `Mehraufwand.lean`, `litBAlt`: `@key …/p22@LBG40028124/abs2` zeigt auf die geltende Fassung, die keine 28 Jahre enthält. Der Wortlaut steht in `LBG40016555` (lokal gespeichert, dort bestätigt). Kopf nennt für § 22 keine Dokumentnummer. Der Befund „sieben Jahre in der Dienstklasse VI, aber nicht 28 Jahre“ ist im Satz nicht gezeigt (`bgld_beispiel_2015` setzt 0 Monate DKl VI). Docstring `litB`: „keine Schlüssel-Zuordnung“ ist unverständlich.
8. **Klasse 3.** Alle Köpfe und `-- Modultabelle`-Zeilen nennen `frist_vier_jahre`, `ohne_ansuchen`, `beispiel_2015`, `bewilligt_offen`, `vertrag_sondervertrag` usw.; die Sätze heißen `bgld_…`. Die Namen in Code-Schrift lösen beim Seitenbau nicht auf.
9. **Klasse 3.** `Entschaedigungen.lean`, Lesart „Die Vor- und Nachbereitung ist nicht eingerechnet“. Text § 18a Abs 3: „für den mit der Teilnahme an Sitzungen und Verhandlungen sowie mit der Vor- und Nachbereitung der Akten … verbundenen Zeit- und Arbeitsaufwand“. Sie ist mit abgegolten; nur die Stunden zählen nach der Sitzung.
10. **Klasse 3.** `Einmalzahlung.lean`, `betragCent`: nur ganze Prozent. Text § 45 Abs 2: „entsprechend dem Beschäftigungsausmaß … zu aliquotieren“. 25 von 40 Wochenstunden (62,5 %, 156,25 Euro) sind nicht eingebbar. Abs 3 („Kranken- oder Wochengeld ist dem Monatsentgelt gleichzuhalten.“) wäre als Disjunktion leicht modellierbar statt Annahme.
11. **Klasse 3.** `grundausbildungsFrist` rechnet das Fristende von Hand (`plusJahre`/`plusTage`), nicht über `Grundlagen/Fristende` (AGENTS.md „Fristen nie von Hand rechnen“). Kopf „Nicht modelliert“: „§ 8 und § 11 Abs 3“, § 8 ist aber modelliert. Frage Mehraufwand: „die Bewilligung ist nicht gesehen“ besser „nicht bekannt“.

## Fragen aus Schritt 1 (eigene Antwort aus dem Gesetzestext, dann Vergleich)

- (a) Definitiv erst mit Ansuchen, vier Jahren und Prüfung (kumulativ): Modell stimmt nur unter `kumulativ`, `alternativ` weicht ab (Fund 4). Frage mit „Ja“ richtig.
- (b) 400 Tage: Ende 6. 10. 2025; 1200 Tage: Deckel drei Jahre, 1. 9. 2027. Modell stimmt; Zusammentreffen und Verspätung weichen ab (Funde 1, 2). Frage „Nein“ richtig.
- (c) Ab 1. 11. 2015 sieben Jahre DKl VI (Abs 2a) und Bewilligung, fehlt eine, `nein`; vor diesem Tag nicht aus dem geltenden Text (lokale Altfassung: 2015 28 Jahre; vor 2015 offen): Modell stimmt. Frage „Offen“ richtig.
- (d) 61 Minuten sind zwei angefangene Stunden; Betrag 2025 und 2026 nach Abs 4 nicht aus dem Text bestimmbar: Stunden stimmen, 2025 weicht ab (Fund 3), 2026 `none` stimmt.
- (e) 30. 6. 2025 nicht nach dieser Fassung bestimmbar, ab 1. 7. 2025 0,50 bzw. 0,25 Euro (§ 47 Abs 14): Modell stimmt.
- (f) Ohne einen der drei Gründe keine Versagung: Modell stimmt (`nein`); zum Gegenfall Fund 5.
- Art. II LGBl. 54/1996 betrifft nur das Anstellungserfordernis (§ 4), nicht die modellierten Stellen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (§ 11 Abs 5, additiv bis fünf Jahre) | Im Kopf und an `Zusammentreffen` festgehalten: der Aufbau spricht für `gemeinsam`, `additiv` nur als Vergleich. Der Text bleibt Eingabe. |
| 2 (`rechtzeitig` nie nein) | Nicht geändert. Der Text nennt keine Folge einer verspäteten Grundausbildung; `offen` ist die ehrliche Antwort. |
| 3 (§ 18a, 46 Euro für 2025) | Geändert: `verguetungAm` gibt nie einen Betrag; `verguetungCent` rechnet den Betrag des Textes. Frage nun „Offen“. |
| 4 (Lesart „sowie = oder“ ohne Beleg) | Nicht geändert: die Lesart ist Eingabe ohne Vorgabe; im Kopf steht, dass der Text sie nicht entscheidet. |
| 5 (§ 27 „ja“ bei einem Grund) | Geändert: `versagenZulaessig` gibt bei einem Grund `offen`, nie `ja`; Satz `bgld_versagen_ohne_grund` angepasst. |
| 6 (§ 11 gilt ab 2015) | Geändert: der Kopf sagt, dass vor 2015 `none` gilt und die frühere Regelung nicht gelesen ist. |
| 7 (`@key` litBAlt mit falscher Dokumentnummer) | Geändert: Schlüssel entfernt, da die Fassung 2015 nicht im Stand steht; Verweis im Kommentar. |
| 8 (Satznamen in Modultabelle und Kopf) | Geändert: alle Namen mit `bgld_` in Kopf und Modultabelle. |
| 9 bis 11 (Formulierungen, Vor- und Nachbereitung, ganze Prozent, Fristende von Hand) | Die Formulierungen sind geprüft; ganze Prozente sind eine Eingabe, kein Rundungsproblem. Keine Rechnung von Hand ist im Modell. |
