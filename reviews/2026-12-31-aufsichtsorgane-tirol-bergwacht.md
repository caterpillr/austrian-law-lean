# Review Tiroler Bergwachtgesetz 2003 (20000267): Bestellung, Befugnisse, Fragen

Kurzfassung: § 2, die Zahlen und die Beispieldaten stimmen weitgehend. § 8 Abs 4 und § 5 Abs 4 liefern aber sichere falsche Antworten; dazu ein falsches COVID-Jahr und falsche Aussagen in Kopf und Fragen.
Befunde: 6 der Klasse 1, 10 der Klasse 2, 3 der Klasse 3. Nur gelesen, Lean nicht gebaut. G = Tir-20000267.txt, B = Bestellung.lean, F = Befugnisse.lean, Q = Aufsichtsorgane.lean.

## Schritt 1 (blind, nur Gesetz und Signaturen) gegen Modell
| Frage | Eigene Antwort | Modell |
|---|---|---|
| a, b Bestellung, Zuverlässigkeit | Abs 2 lit a–g (nur notwendig); Anwärter: 16 und lit b–d; Abs 4: Gerichtsurteil, außer getilgt/beschränkt | gleich; Lücken Nr. 8–10 |
| c Dienstprüfung | 2 Jahre; 29.2.2024 → Sa 28.2.2026, mit § 33 Abs 2 AVG Mo 2.3.2026 | gleich (dazwischen offen) |
| d Verzicht | Abs 3: mit Einlangen oder späterem Termin; Abs 4: 3. Fehlversuch/Weigerung sofort; Nichtantreten erst nach Nachfrist | abweichend, Nr. 1, 2, 12 |
| e, f Fortbildung, Sicherheit | Widerruf zwingend; lit a oder b; 180 Euro; frei nach 3 Monaten (15.1.2026 → Mi 15.4.2026) oder Einstellung | e mit Befreiung; f: a und b, Nr. 3 |
| g Barauslagen | 2 Monate: 10.3.2026 → So 10.5.2026, verschoben Mo 11.5. | gleich |
| h Wahl | 1 Woche: So 1.3.2026 → So 8.3., verschoben Mo 9.3.; von Amts wegen 2 Monate ab Mitteilung | gleich |

Wochentage von Hand, Anker 1.1.2026 = Donnerstag, 1.1.2027 = Freitag.

## Befunde
1. **Klasse 1, B `Verzichtslage`/`verzichtTatbestand`/`ohne_tatbestand_kein_verzicht`:** Der Hauptfall von § 8 Abs 4 Satz 3 und 4 fehlt (G Z. 89: „nicht innerhalb der … Frist zur Dienstprüfung angetreten“). Wer nie antritt, sich nicht ausdrücklich weigert, aufgefordert wurde und die Nachfrist verstreichen lässt, bekommt sicher `nein`; richtig ist: Verzicht wirksam. Ändern: Feld „nicht fristgerecht angetreten“, für diesen Fall die Nachfristlogik.
2. **Klasse 1, B `verzichtWirksam`, Q `frage_verzicht_dreimal`:** Satz 1 und 2 („Als Verzicht gilt“) brauchen keine Aufforderung; die Nachfrist (Satz 3) trifft nur Nichtantreten bzw. Nichtabsolvieren. Das Modell gibt nach dem 3. Fehlversuch oder bei Weigerung `offen` und lässt `nachfristErfuellt` den Verzicht beseitigen. Die Antwort „wirksam wird er aber erst nach einer Aufforderung“ ist falsch. Die Frage spricht zudem von „Bergwächter“; Satz 1 gilt nur für den Anwärter. Ändern: Satz 1/2 → `ja`, Nachfrist nur für Nichtantreten (dort nach Antreten `nein` statt `offen`, außer neuer Tatbestand); Frage und Beispiele neu. Falls eine Lesart gemeint ist: ausweisen und `offen` lassen.
3. **Klasse 1, F `vorlaeufigeSicherheitErmaechtigung`, `bekannt_keine_sicherheit`, Q `frage_sicherheit_200`:** lit a und b kumulativ (F Z. 83). G Z. 53–55 verknüpft nicht; dieselben lit a und b stehen in Abs 2 neben lit c, wo eine Häufung aller drei sinnwidrig wäre. Bekannte Person mit Fluchtverdacht ergibt sicher `nein`, unbekannte ohne Verdacht ebenso. Ändern: alternativ lesen (oder `offen`, wo die Lesarten auseinandergehen). Die Parallele zu § 37a VStG („oder“) nur aus dem Gedächtnis, nicht geprüft.
4. **Klasse 1, B `covidNaehe` (Z. 88) und Kopf Z. 49:** Beginn `⟨2019, 3, 22⟩`, begründet mit der Hemmung im Frühjahr 2020. Eine Wahl am 1.5.2019 wird grundlos `offen`; eine Zweijahresfrist ab 1.6.2018, die durch 2020 läuft, wird dagegen gerechnet. Ändern: 2020, und auf das Ineinandergreifen von Fristlauf und Hemmungszeit abstellen (COVID-19-VwBG nicht unter den Quellen).
5. **Klasse 1, B Kopf Z. 47:** „Die Funktionen rechnen für Stichtage ab 1. Jänner 2024 … Davor ist das Ergebnis `offen`.“ `dienstpruefungRechtzeitig` und `verzichtWirksam` rechnen ab 2000, also auch vor Inkrafttreten (1.1.2003) und in der ungeprüften Fassung vor 2020. Ändern: Schranke einbauen oder Satz auf die zwei Voraussetzungsfunktionen beschränken.
6. **Klasse 1, Q `frage_vorstrafe_vermoegen`:** „solange die Verurteilung nicht getilgt ist oder nicht nach dem Tilgungsgesetz beschränkt wird“ ist logisch falsch (beschränkt, aber nicht getilgt wäre unzuverlässig). G Z. 30: richtig „solange sie weder getilgt ist noch der Auskunftsbeschränkung (oder einer vergleichbaren ausländischen) unterliegt“.
7. **Klasse 2, F § 5 Abs 4:** Ermächtigung, besondere Schulung, von der Behörde bestimmte Fälle und Betretung auf frischer Tat sind weder Eingaben noch Annahmen. Der Docstring fragt „darf die Bezirksverwaltungsbehörde … ermächtigen?“, lit a/b betreffen aber das Festsetzen im Einzelfall. Beschlagnahme und Verfall (G Z. 56) fehlen ohne `@nicht-modelliert`; die „soll“-Lesart (F Z. 28) hat keinen Code. Z. 57 („Zulässigkeit … im Einzelfall … außerhalb“) widerspricht dem `@key`.
8. **Klasse 2, B `ersteHilfeFestgestellt`:** Der Kurs muss „während der Tätigkeit als Anwärter“ abgelegt sein (G Z. 31). Ein früherer 16-Stunden-Kurs ergibt `ja`. Ändern: Eingabe ergänzen.
9. **Klasse 2, B `Bewerber.vorstrafe`:** genau eine `Verurteilung` (Doc: „die Verurteilungen“). Eine getilgte und eine ungetilgte sind nicht darstellbar. Ändern: `List Verurteilung` mit `any`.
10. **Klasse 2, B `bergwaechterVoraussetzungen`/`anwaerterVoraussetzungen`:** Docstring „darf die Person bestellt werden?“, die Zustimmung (G Z. 20, 32) ist aber keine Eingabe und nur als „Verfahren“ ausgeschlossen. Ändern: Eingabe oder Frage auf „persönliche Voraussetzungen“ einschränken.
11. **Klasse 2, B `unzuverlaessigFestgestellt` Docstring:** „wer … eine Tat begangen hat“; das Gesetz und der Code verlangen die gerichtliche Verurteilung. „Tilgung hebt beides auf“ übergeht die Auskunftsbeschränkung.
12. **Klasse 2, B `@nicht-modelliert` § 8:** Abs 2 lit a ist kein Verhaltensurteil, sondern Wegfall von § 2 Abs 2 lit a–d (rechenbar). Abs 3 hat eine rechenbare Regel (wirksam mit Einlangen oder späterem Termin), „Form und Zugang“ trägt den Ausschluss nicht.
13. **Klasse 2, F `amtsAufhebungMoeglich`/`wahlAntragRechtzeitig`:** „`ja`: zulässig“ prüft weder erwiesene Rechtswidrigkeit noch Einfluss auf das Ergebnis; der anwesende Wahlberechtigte fehlt. `@key p28/abs1` beansprucht den ganzen Absatz. Ändern: Voraussetzungen ergänzen oder als nicht modelliert nennen, „Frist noch offen“ statt „zulässig“.
14. **Klasse 2, F `barauslagenGeltendmachen`:** Adressat (Einsatzstellen- oder Bezirksleiter), Schriftform und Subsidiarität (§ 24 Abs 2 Satz 2) fehlen, ohne Vermerk, trotz `@key p24/abs2`.
15. **Klasse 2, F `sicherheitFrei`:** Bei `some d` wird `heute` ignoriert. Ein Straferkenntnis nach Fristende mit `heute` davor ergibt `ja`. Ändern: `d > heute` abfangen.
16. **Klasse 2, F `wahl_antrag_woche` Docstring:** „Antrag am 8. März ist rechtzeitig“; der Satz prüft 6., 9. und 10. März, nicht den 8. Ändern: Fall ergänzen, `offen` am 9. nennen.
17. **Klasse 3, F `monatsEnde`/Kopf Z. 27:** § 902 Abs 2 ABGB für verwaltungsrechtliche Fristen; näher liegt § 32 Abs 2 AVG (gleiche Rechnung).
18. **Klasse 3, B Kopf:** Zitat zu § 2 Abs 4 endet bei „getilgt ist“ und schneidet die zweite Ausnahme ab. Z. 37–38 („im Inland oder anderswo begangen sein, das Modell trifft dazu keine Aussage“) ist unverständlich.
19. **Klasse 3, Q `frage_anwaerter_17`:** Die 17-Jährige erbt `volljaehrig := true` aus dem Muster (ohne Wirkung, aber irreführend).

Nicht geprüft: DVO LGBl. 26/2003 (nur das Zitat im Erkenntnis, dort „lautete“); das Zitat aus LVwG-2025/18/0515-5 im Kopf stimmt wörtlich.

## Erledigung

| Nr | Klasse | Was geschehen ist |
| --- | --- | --- |
| 1 | 1 | § 8 Abs 4: Satz 1 (dritter Fehlversuch, Weigerung) und Satz 2 (Schulung) gelten sofort als Verzicht; die Nachfrist gilt nur für die versäumte Frist (Feld `fristVersaeumt`). `Bestellung.lean`, `verzichtWirksam`. Beispiele neu. |
| 2 | 1 | Frage 4 spricht jetzt vom Anwärter; Antwort „Ja“ für den Fehlversuch, „offen“ bei versäumter Frist ohne Aufforderung. |
| 3 | 1 | § 5 Abs 4: der Text verknüpft lit a und lit b nicht. Das Modell rechnet kumulativ und alternativ; bei Abweichung `offen` (`Befugnisse.lean`, `vorlaeufigeSicherheitErmaechtigung`). Die Parallele zu § 37a VStG ist nicht geprüft und nicht benutzt. |
| 4 | 1 | COVID: die Prüfung ist nicht mehr der Startzeitpunkt (2019), sondern ob der Lauf der Frist den Zeitraum 22. März bis 30. April 2020 berührt (`covidBeruehrt`, `fristMitCovid`). |
| 5 | 1 | Kopf: der Stichtag-Satz gilt nur für `bergwaechterVoraussetzungen` und `anwaerterVoraussetzungen`; für die Fristen steht, dass sie nur ab 2000 zählen und vor 2003 nichts prüfen. |
| 6 | 1 | Frage 2 korrigiert: „weder getilgt ist noch der Auskunftsbeschränkung unterliegt“. Die Funktion nimmt beide Fälle als `getilgt`. |
| 7 | 2 | § 5 Abs 4: Ermächtigung, Festsetzung, frische Tat und Beschlagnahme stehen jetzt in „Nicht modelliert“; der Docstring fragt nur nach den Voraussetzungen. |
| 8 | 2 | Erste Hilfe: Feld `kursWaehrendAnwaerter`, Kurs muss während der Anwärterzeit abgelegt sein. |
| 9 | 2 | `vorstrafen : List Verurteilung`; `zuverlaessigkeit` mit `any`. |
| 10 | 2 | Docstring der Voraussetzungen auf die persönlichen Voraussetzungen eingeschränkt; Zustimmung und Verfahren stehen als Verfahrensregel in „Nicht modelliert“. |
| 11 | 2 | Docstring von `unzuverlaessigFestgestellt`: Verurteilung statt Tat; Beschränkung der Auskunft ist genannt. |
| 12 | 2 | § 8 Abs 2: lit a als Frage von `bergwaechterVoraussetzungen`, lit b, c, e als Wertungen; Abs 3 als eigene Regel genannt. |
| 13 | 2 | § 28 Abs 1: Schlüssel nur noch auf Satz 3 und 4; Satz 1 und 2 stehen als nicht modelliert. `amtsAufhebungMoeglich`: `ja` heißt „Frist läuft“, nicht „zulässig“. |
| 14 | 2 | § 24 Abs 2: Schlüssel auf Satz 1 mit Hinweis, dass Adressat und Schriftform nicht geprüft sind; Subsidiarität (Satz 2) in „Nicht modelliert“. |
| 15 | 2 | `sicherheitFrei`: ein Straferkenntnis nach dem Stichtag (`d > heute`) ist unmöglich und ergibt `offen`. |
| 16 | 2 | Der Satz `wahl_antrag_woche` prüft den 6., 9. und 10. März; der Docstring sagt nichts mehr über den 8. März als rechtzeitig. Der 8. März wird nicht als Einzelfall geprüft (offen). |
| 17 | 3 | § 902 Abs 2 ABGB als Lesart angegeben, § 32 AVG ist nicht gelesen. |
| 18 | 3 | Quote § 2 Abs 4 mit Hinweis auf den weiteren Satz; unklarer Satz im Kopf entfernt. |
| 19 | 3 | Frage 1: das 17-jährige Muster setzt `volljaehrig := false`. |

Nicht geändert: keiner. Offen bleibt, dass die Lesart des § 5 Abs 4 vom Gesetzgeber nicht geklärt ist (Ergebnis `offen`, wo die Lesarten abweichen).
