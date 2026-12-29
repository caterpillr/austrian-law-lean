# Review: Überbrückungshilfengesetz und Sonderunterstützungsgesetz (Stand 28. Dezember 2026)

Geprüft: `AustrianLawLean/UeberbrG/Anspruch.lean`, `AustrianLawLean/SUG/Anspruch.lean`, `AustrianLawLean/SUG/Leistung.lean`,
`AustrianLawLean/Fragen/UebergangArbeitslosigkeitPension.lean`. Die eigenen Antworten wurden vor dem Lesen des Modells aus dem
Gesetzestext gebildet. Ohne Lean-Build. Keine Rechtsauskunft.

## Befunde

### Klasse 1 (falsches Ergebnis oder falsches Zitat)

1. **Erste Sonderzahlung nicht aliquotiert.** `SUG/Leistung`: `sonderzahlung`, `jahresSumme`, `jahresbetrag`;
   `Fragen`: `frage_sug_jahressumme`. § 5 Abs 4 Satz 2 SUG ordnet an, § 105 ASVG „entsprechend anzuwenden“. § 105 Abs 3a ASVG:
   Die erstmalige Sonderzahlung gebührt nur anteilsmäßig, wenn die Leistung im Sonderzahlungsmonat und den fünf Monaten davor
   nicht durchgehend bezogen wurde (je fehlendem Monat ein Sechstel weniger). Das Modell gibt immer den vollen Monatsbetrag und
   nennt Satz 2 weder als Lesart noch unter „Nicht modelliert“. Gegenbeispiel: Bezug ab 1. Jänner, 1 000 Euro je Monat. April nur
   vier Sechstel (rund 666,67 Euro), Jahr rund 13 666,67 Euro statt 14 000 Euro. Die Frage sagt nur „das ganze Jahr“. Ob
   „entsprechend“ auch Abs 3a erfasst, obwohl Satz 1 die Höhe selbst nennt, ist höchstens offen, aber nicht still „voll“.
   Vorschlag: Eingabe „Monate mit Bezug unter den sechs“ (oder `offen`/`none` beim ersten Bezug), Satz `jahresbetrag` und Frage
   ausdrücklich auf durchgehenden Bezug seit November des Vorjahres beschränken. § 73 GSVG und § 69 BSVG sind nicht geprüft.
2. **Einkommen aus vorübergehender Erwerbstätigkeit voll angerechnet.** `SUG/Leistung`: `Einkommen`, `anrechnung`.
   § 13 Satz 1 SUG wendet § 21a AlVG an (Sonderunterstützung an Stelle des Arbeitslosengeldes). Nach § 21a Abs 3 AlVG wird das
   Nettoeinkommen um die Geringfügigkeitsgrenze vermindert und nur zu 90 vH angerechnet (im Repository bereits in
   `AlVG/Leistungshoehe` modelliert). Im Modell fällt dieses Einkommen unter `.sonstiges` und wird zu 100 % angerechnet; nur die
   Sonderzahlung daraus hat einen eigenen Fall. Beispiel: 300 Euro netto aus zweiwöchiger Beschäftigung, unter der Grenze:
   nach § 21a nichts, im Modell 300 Euro. Das Verhältnis zu „Jedes Einkommen“ in § 5 Abs 3 ist weder genannt noch offen gelassen.
   Vorschlag: eigener Konstruktor (Ergebnis nach § 21a oder `none`) und Eintrag im Kopf.
3. **Falsches Wortlautzitat.** `UeberbrG/Anspruch`, Abschnitt „Lesarten“: „Würde das Arbeitslosengeld erhalten“ steht so nicht
   im Gesetz. § 1 Abs 1 ÜHG: „für die Zeit, während der er das Arbeitslosengeld erhalten würde“.
4. **Offen, obwohl § 3 feststeht.** `UeberbrG/Anspruch`: `anspruch`. Der Zweig „Ausscheiden vor 2013 → `.offen`“ steht vor § 3.
   § 3 gilt in der geltenden Fassung seit 2002 und hängt nicht an der Fassung des § 1 Abs 1. Gegenbeispiel: Ausscheiden
   31. Dezember 2012, AlVG-Anspruch erworben am 1. März 2013, Tag 1. Juni 2013: Modell `.offen`, nach § 3 `.nichtZuGewaehren`.
   Dasselbe gilt für einen Tag vor dem Ausscheiden. Vorschlag: diese beiden Ausschlüsse vor den Fassungszweig ziehen.
5. **Erweiterte Hilfe ohne § 3.** `UeberbrG/Anspruch`: `erweitert`. § 3 schließt „§ 1“ ganz aus, also auch Abs 2. Die Funktion
   hat keinen Eingang für den AlVG-Anspruch (und keinen für die Voraussetzungen des Abs 1 wie Dienstgeber oder Ruhebezug):
   `erweitert true true ja = .ermessen` auch nach Erwerb eines AlVG-Anspruchs. Der „Zeitraum nach Abs 1 abgelaufen“ deckt das
   nicht ab. Vorschlag: § 3 als Eingabe (mit `vorAlvg`) und Satz dazu.

### Klasse 2 (Prosa falsch oder weiter als der Beweis)

6. `UeberbrG/Anspruch`, Befund `nach_alvg_nichts`: „Nach dem Erwerb eines AlVG-Anspruchs gibt es keine Überbrückungshilfe“. Der
   Satz setzt Ausscheiden ab 2013, bekannten Dienstgeber und einen Tag nach dem Erwerbstag voraus und betrifft nur § 1 Abs 1,
   nicht die erweiterte Hilfe (Nr. 4 und 5).
7. `Fragen`: `frage_ueberbrueckung`. „nicht arbeitslosenversichert“ ist weiter als § 1 Abs 1: Verlangt ist die Ausnahme nach
   § 1 Abs 2 lit a oder b AlVG (`ausgenommen := true` im Beispiel). Wer etwa nur wegen Geringfügigkeit nicht versichert war,
   erhält nach dem Wortlaut kein „Ja“. Frage um die Bedingung ergänzen.
8. `Fragen`: `frage_zurechnung`. § 2 Abs 2 rechnet der „öffentlich-rechtlichen Dienstzeit“ zu; die Frage sagt nur „Dienstzeit
   beim Bund“. Außerdem sagt der Satz nur etwas über die Summe, nicht, ob die 100 Tage in der Rahmenfrist des AlVG liegen.

### Klasse 3 (fehlende Bedingung oder Eintrag „Nicht modelliert“)

9. `UeberbrG/Anspruch`: `anspruch`, Kopf; `Fragen`: `frage_ueberbrueckung`. § 2 Abs 1 ÜHG wendet das AlVG an, also auch
   §§ 9 bis 11 (Sperren, insbesondere § 11 bei freiwilligem Ausscheiden), § 16 (Ruhen) und § 17 (Beginn). Eingaben gibt es nur
   für Anwartschaft und Bezugsdauer; unter „Nicht modelliert“ fehlen die übrigen (nur die Geltendmachung ist in den Lesarten
   erwähnt). Wer selbst gekündigt hat, bekommt am 1. Juli 2025 `.zuGewaehren`. Entweder eine Wertung „das gedachte
   Arbeitslosengeld gebührte an diesem Tag“ oder ein ausdrücklicher Eintrag und Hinweis in der Antwort.
10. `SUG/Anspruch`: `fortbezug`; `Fragen`: `frage_sug_fortbezug`. § 6 nennt nur Arbeitslose, früheren Bezug, Antrag und
    Pensionsausschluss. Ob Arbeitsfähigkeit, Arbeitswilligkeit und fehlende Vermittelbarkeit (§ 1 Abs 1) weiter verlangt sind,
    entscheidet das Modell still mit „nein, nicht verlangt“. Als Lesart nennen oder als Wertung mit `.offen` führen; die Antwort
    „Ja“ sollte Ruhen (§ 2) und Sperren (§ 10) vorbehalten.
11. `SUG/Anspruch`: `laeuftAm`. Vor dem Antragstag immer `nein`, obwohl § 4 Abs 2 die Leistung rückwirkend ab Samstag, Sonntag
    oder Feiertag gewährt (`beginn` liefert dort den früheren Tag). Parameter als „Beginn nach `beginn`“ führen oder die
    Ausnahme im Doc-Kommentar nennen. Außerdem gilt § 4 Abs 1 in dieser Fassung nach Art. V Abs 22 für Anfallstage nach dem
    31. Dezember 2009; für frühere antwortet die Funktion trotzdem `ja`.
12. `SUG/Anspruch`: `vorschuss`. § 11 Satz 2 (Anrechnung des Vorschusses auf die spätere Leistung) und die Bedingungen des
    verwiesenen § 368 Abs 2 ASVG (nicht gelesen) stehen nicht unter „Nicht modelliert“.
13. `Fragen`: `frage_sug_anspruch`. „Ja, dem Grunde nach“ prüft weder das Ende nach § 4 Abs 1 (Pension) noch die über § 13
    anwendbaren §§ 9 bis 11 AlVG; die Antwort nennt nur das Ruhen.

### Klasse 4 (Formulierung)

14. Eigene Wörter in „…“ (Hausstil: ‚…‘): „nicht geregelt“ und „nein“ in `UeberbrG/Anspruch` (Befund `sonst_nicht_geregelt`,
    Docstring) und in `Fragen` (`frage_ueberbrueckung_sonst`).
15. `SUG/Leistung`, Kopf: Das Zitat „tritt mit dem durch Verordnung … außer Kraft“ ist der Wortlaut der Beachte zu § 7, nicht
    des Art. V Abs 26 (dort „tritt rückwirkend mit 1. Jänner 2013 in Kraft und mit dem … außer Kraft“).
16. `SUG/Anspruch`: `ab_2036_nein` trägt die Voraussetzung `h11`, die aus `h` folgt.
17. `SUG/Leistung`: `kvSatz` gibt am Tag des Außerkrafttretens selbst schon 7,45 vH; „mit dem festgestellten Zeitpunkt“ lässt
    den Tag nicht eindeutig. `beginn` nimmt `amFolgendenWerktag := true` auch mit einem Antragstag Wochen später an.

## Eigene Antworten

| Frage oder Grenzfall | Eigene Antwort aus dem Text | Modell |
|---|---|---|
| Überbrückungshilfe, alles erfüllt | ja, wenn nach lit a oder b ausgenommen und das Arbeitslosengeld an diesem Tag gebührte | ja (Nr. 7, 9) |
| ohne Antrag | noch nicht | gleich |
| 2. August nach AlVG-Anspruch | nein | gleich |
| privater Dienstgeber | ÜHG regelt ihn nicht | gleich |
| 363 + 100 Tage | ja, bei öffentlich-rechtlichem Dienstverhältnis | 463 (Nr. 8) |
| erweiterte Hilfe | kein Anspruch, Ermessen | gleich (Nr. 5) |
| Geburt 2. 7. 1970, Ende und Antrag 2. 1. 2024 | ja, vorbehaltlich Ruhen und Sperren | ja |
| Antrag erst 2025 | offen (§ 1 Abs 1 Z 1 spricht für das Beendigungsjahr, § 1a „Zugang“ lässt das Antragsjahr zu) | offen |
| Antrag 2036 | nein | gleich |
| Samstag, Meldung Montag | ja, ohne Ruhen am Samstag | gleich |
| Fortbezug | ja nach § 6; weitere Voraussetzungen unklar | ja (Nr. 10) |
| Vorschuss | ja bis zur Leistungsfeststellung | gleich |
| Urlaubsersatzleistung | ruht | gleich |
| 1 000 Euro je Monat | über 12 000; 14 000 nur bei durchgehendem Bezug | 14 000 (Nr. 1) |
| Witwenpension | keine Anrechnung | gleich |
| Kontrollmeldung | nichts bis zur Geltendmachung des Fortbezugs | gleich |
| Geburt 1. 7. 1970 an den Schwellentagen 2023 und 2024 | erreicht am 1. 4. 2023 bzw. 1. 1. 2024; Ende Vortag strittig | gleich (Vortag offen) |
| Geburt 2. 7. 1970, Ende 1. 1. 2024 | nicht oder strittig | offen (Lesart im Kopf) |
| Antrag 31. 12. 2010 / 31. 12. 2035 / 1. 1. 2036 | alte Fassung möglich / möglich / nein | offen / möglich / nein |
| Tag des Pensionsanfalls | Wortlaut „bis zum“ lässt ihn offen | offen |
| Krankenversicherung 31. 12. 2004 / 1. 1. 2008 / ab 2013 | aus dem geltenden Text nicht zu sagen / 7,65 / abhängig von der Verordnung | gleich |
| Ausscheiden 31. 12. 2012 | alte Fassung, soweit es darauf ankommt | offen (Nr. 4) |
| Tag des AlVG-Erwerbs | offen | offen |

## Quellen geprüft

* SUG, Gesamtfassung vom 28. Dezember 2026, alle Paragraphen samt Art. IV und V.
* ÜHG, Gesamtfassung vom 28. Dezember 2026, §§ 1 bis 16.
* § 105 ASVG aus dem lokalen Zwischenspeicher der Gesamtfassung (Abruf 27. Dezember 2026). § 21a AlVG nach den wörtlichen
  Zitaten im Kopf von `AlVG/Leistungshoehe`.
* Wortlautzitate „…“ der vier Dateien maschinell gegen beide Gesetzestexte verglichen (Treffer: Nr. 3 und 14, dazu die
  ausgelassene Stelle „kann … gewährt werden“, unbedenklich).
* Judikatur: eine Abfrage „SUG §1“, VwGH: 1 Treffer (Ra 2022/10/0101), er betrifft das Steiermärkische
  Sozialunterstützungsgesetz und nicht dieses Gesetz. Die Trefferzahlen in den Modulköpfen und der Hinweis zur Fassung des
  § 1 bis 2010 (`NOR40059378`) wurden nicht nachgeprüft.
* Stichprobe „ohne Wirkung auf den Anspruch“: § 14 SUG (Verweis auf das ASVG, darunter Rückforderung nach § 107; Wirkung auf
  Auszahlung und Rückforderung, nicht auf den Anspruch), § 17 SUG (Bergmannstreuegeld) und § 4 ÜHG (Krankenversicherung als
  Folge des Bezugs). Die Einstufung trägt in allen drei Fällen.

## Erledigung
| Nr | Was geschah |
|---|---|
| 1 | `sonderzahlung` gibt bei erstmaliger Sonderzahlung mit Lücken beide Lesarten (`Sonderzahlung.offen`); `jahresbetrag` und die Frage gelten ausdrücklich bei durchgehendem Bezug; § 73 GSVG und § 69 BSVG unter „Nicht modelliert“ |
| 2 | Neuer Fall `Einkommen.voruebergehend` (90 vH über der Geringfügigkeitsgrenze, § 21a AlVG), Beispiele beidseitig der Grenze |
| 3 | Zitat im Wortlaut |
| 4 | § 3 und der Tag vor dem Ausscheiden werden vor dem Fassungsstichtag 2013 geprüft, Beispiel ergänzt |
| 5 | `erweitert` hat die Grenze des § 3 als Eingabe |
| 6 | Befund und Satz auf § 1 Abs 1 und die genannten Dienstgeber beschränkt; die Jahresvoraussetzung des Satzes entfällt |
| 7, 8 | Fragen ergänzt (Ausnahme nach § 1 Abs 2 lit a oder b AlVG; öffentlich-rechtliche Dienstzeit) |
| 9 | Eingabe `gesperrtOderRuhend` (§§ 9 bis 11, 16 AlVG); § 17 AlVG unter „Nicht modelliert“ |
| 10 | `fortbezug` verlangt Arbeitsfähigkeit und -willigkeit (§ 13 mit § 7 AlVG, als Lesart genannt); Antwort „dem Grunde nach“ |
| 11 | `laeuftAm` rechnet ab dem Tag nach § 4 Abs 2; Beginn vor 2011 ist `offen` |
| 12 | § 11 Satz 2 und § 368 Abs 2 ASVG unter „Nicht modelliert“ |
| 13 | Antwort nennt Ende durch Pension und Sperren |
| 14, 15 | Anführungszeichen und Fundstelle (Beachte zu § 7) berichtigt |
| 16 | Die zweite Voraussetzung von `ab_2036_nein` entfällt |
| 17 | Tag des Außerkrafttretens ist `none`; bei `beginn` ist „am darauffolgenden Werktag geltend gemacht“ Eingabe, der Antragstag gilt sonst |

Zur Rechtsprechung: Die Abfragen nach den Normen ergaben nichts zu den Lesarten (siehe Modulköpfe).
