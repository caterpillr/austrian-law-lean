# Review: Haftung nach besonderen Gesetzen (OrgHG, RHPG, LuftEG), 29. 12. 2026

Geprüft gegen die Gesetzestexte und einzelne Dokumente in `.ris-cache/`; kein Lean-Lauf, kein RIS-Abruf. Die Rechtssätze im OrgHG-Kopf liegen nicht im Cache und sind **nicht geprüft**. Die Grenzfälle (§ 5: 10./11. 1. 2023; § 6: 15./16. 3. 2024; § 9g: 31. 3./1. 4. 2022; § 3 LuftEG: 400 000 000 Cent) stimmen mit der eigenen Lösung überein. Keine Abweichung in den geprüften Normzitaten.

## Befunde

### Klasse 1 (falsches Ergebnis)

1. `OrgHG/Haftung.lean`, `klageMoeglich`, Fall `.verweigert`: Eine Weigerung **nach** den drei Monaten ergibt für jedes `t` `false`. Nach § 7 Satz 3 darf aber geklagt werden, weil binnen drei Monaten keine Erklärung zukam. „(innerhalb der Frist)“ im Doc-Kommentar des Konstruktors schließt die Eingabe nicht aus. Fix: verspätete Weigerung wie `.keineErklaerung` behandeln.
2. `OrgHG/Haftung.lean`, `klageMoeglich`, `klage_nach_dreimonatsfrist`: Der 1. 6. 2024 ist ein Samstag. Das Modell sagt für Sonntag, den 2. 6., „Klage möglich“. Verschiebt sich das Fristende (§ 903 ABGB, im Kopf selbst als offen bezeichnet, dort aber nur zu § 5), endet die Frist erst am 3. 6. Die offene Lesart ist still entschieden (`Bool`, eigener Vergleich statt `Grundlagen/Fristende`).
3. `LuftEG/Entschaedigung.lean`, `hoechstbetragAm`, `hoechstbetrag_zeitraum`, `## Geltungsbeginn`: § 1 befristet die **Einstellung** des Luftverkehrs (11. bis 14. 9.), nicht den Tag des Schadenseintritts. Ein am 15. 9. eingetretener Schaden „auf Grund“ dieser Einstellung ist erfasst; das Modell gibt `none`. Die zeitliche Grenze des § 3 Satz 1 betrifft den Einnahmenausfall, nicht den Eingabetag.

### Klasse 2 (falsche oder überzogene Aussage im Text)

4. `OrgHG`, Lesart „Belehrung“: „Ohne Belehrung ist das Ergebnis deshalb „offen“, nie „nein““ ist falsch. `aufrechnungWertung` liest `belehrt` nicht; mit `false` und rechtzeitigem Widerspruch kommt `.nein` (sachlich richtig). `belehrung_ohne_rechtsfolge` prüft nur den Fall ohne Widerspruch, der auch mit Belehrung `.offen` ist.
5. `Fragen`, `frage_sachschaden_zwei`, und `RHPG`, `sachschadenDeckel`: § 7b gilt je „desselben Ereignisses“. Weder Frage noch Doc-Kommentar nennt, dass alle Listeneinträge aus einem Ereignis stammen. Bei zwei Ereignissen am 1. 5. 2023 sind 2 000 000 Euro nicht gekürzt; das „Nein“ ist dann falsch.
6. Dieselbe Antwort „muss er … mehr … ersetzen? Nein“: § 9a lässt eine weitergehende Haftung nach ABGB unberührt. Richtig ist „nach dem RHPG nicht“.
7. `OrgHG`, Befunde 1 und 2: Dass die Ein-Jahres-Mindestfrist nach Rechtskraft („keinesfalls aber vor“) bei Satz 2 nicht gilt, ist eine Lesart, steht aber als Befund und ohne Satz da.
8. `RHPG`, Befund „Mehrere Forderungen … werden alle im selben Verhältnis gekürzt“: kein Allsatz bewiesen, nur das Beispiel zweier gleicher Beträge (`sach_zwei_gleiche`).
9. `OrgHG`, Lesart „Notwendige Bedingung“: Der Wortlaut nenne die übrigen Voraussetzungen nicht. § 6 Abs 1 nennt sehr wohl welche (siehe 11).

### Klasse 3 (fehlende Voraussetzung oder Fall)

10. `OrgHG`, `kurzesEnde`: `rechtskraft` ist Pflicht-`Datum`. „Keine rechtsverletzende Entscheidung“ und „noch nicht rechtskräftig“ (dann nicht verjährt) sind nicht ausdrückbar und nicht als nicht modelliert genannt.
11. `OrgHG`, `Aufrechnung`: „Geldleistungen aus der Eigenschaft als Organ“ und die Schriftlichkeit fehlen als Eingabe und in `## Nicht modelliert`. Das `.nein` gilt auch außerhalb des § 6.
12. `OrgHG`, `verjaehrungsWertung`: nie „verjährt“, auch Jahre nach Fristende `.offen`. Die genannte Verschiebung trägt das nur für wenige Tage. Die Hemmung wäre eine Eingabe.
13. `OrgHG`, `Antwort`: Anerkennung (rechtzeitig, ohne Weigerung, also kein Klagerecht nach Satz 3) hat keinen Konstruktor.
14. `RHPG`, § 8: Satz 2 (Beginn mit dem Tod) ist nur der Parametername `kenntnisOderTod`, ohne Regel, wann welches Datum gilt, und ohne Satz. Fehlende Kenntnis (nur 30 Jahre) ist nicht ausdrückbar.

### Klasse 4 (Prosa)

15. `Fragen`, `frage_verjaehrung_jahrestag`: Die Frage ist grammatisch kaputt („Hat der Bund einen Schaden … entstanden“). Auf „… noch nicht verjährt?“ antwortet man nicht „Nein, er ist noch nicht verjährt“, sondern „Richtig, …“.
16. `Fragen`, `frage_renten_stichtag`: Laut § 9g gilt die Fassung 2021 am 31. 3. 2022 nicht. „Offen“ ist nur wegen des unbekannten alten Betrags vertretbar; das sollte dastehen. `RHPG`-Befund „Davor gelten ältere Beträge“ ist im Modul nicht belegt.
17. `RHPG`-Kopf: „§ 1a Abs 3 (Einleitung)“ zitiert den ganzen Absatz. `LuftEG`-Lesart „nach Abzug der vermiedenen Aufwendungen“ lässt die „geleisteten“ des § 3 Satz 1 weg.

## Gegenbeispiele

- § 7 OrgHG: Aufforderung 1. 3. 2024, Weigerung 1. 7. 2024, Klage 2. 7. 2024. Gesetz: zulässig. Modell: `false`.
- § 7 OrgHG: Aufforderung 1. 3. 2024, keine Antwort, Klage 2. oder 3. 6. 2024. Gesetz: offen (Wochenende). Modell: `true`.
- LuftEG: Schaden am 15. 9. 2001 aus der Sperre vom 11. bis 14. 9. Gesetz: erfasst, Deckel nach § 3. Modell: `none`.
- § 6 OrgHG: ohne Belehrung, Widerspruch am 10. Tag. Kopf: „offen“. Modell: `.nein`.
- § 7b RHPG: zwei Unfälle am 1. 5. 2023 mit je 1 000 000 Euro. Gesetz: je voll. Als eine Liste eingegeben: je 670 000 Euro.
- § 5 OrgHG: Kenntnis 10. 1. 2020, keine Hemmung, Stichtag 2040. Gesetz: verjährt. Modell: `.offen`.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Klage nach Dreimonatsfrist bei Verweigerung | behoben: `klageWertung` behandelt verspätete Verweigerung wie keine Erklärung |
| 2 Samstag als Fristende | behoben: nach dem Ablauf `offen`, nie `ja` |
| 3 LuftEG Eingabetag | behoben: Eingabe ist der Tag der Verfügung (`einstellung`) |
| 4 Belehrung „nie nein“ | behoben: Kopf und Doc-Kommentar korrigiert; Widerspruch in Frist bleibt `nein` |
| 5 Ein Ereignis bei § 7b | behoben: Doc und Lesart; Eingabe nicht geprüft |
| 6 § 9a bei der Frage | behoben: Frage nennt die Begrenzung auf das RHPG |
| 7 Mindestfrist als Befund | behoben: als Lesart gekennzeichnet |
| 8 Allsatz bei Verhältnis | behoben: Befund nennt Beispiel, kein allgemeiner Beweis |
| 9 Notwendige Bedingung | behoben: Lesart nennt die tatsächlich fehlenden Voraussetzungen |
| 10 Rechtskraft fehlt | benannt unter „Nicht modelliert“ |
| 11 Geldleistung, Schriftform | benannt unter „Nicht modelliert“ |
| 12 Nie „verjährt“ | benannt: die Verjährung ist nie „ja“ |
| 13 Anerkennung | benannt unter „Nicht modelliert“ |
| 14 RHPG § 8 Satz 2 | benannt unter „Nicht modelliert“ |
| 15 Grammatik der Frage | behoben |
| 16 Renten-Stichtag | behoben: Befund belegt den älteren Betrag nicht mehr |
| 17 Einnahmenausfall-Lesart, Kopfzitat | behoben: Lesart; Kopfzitat als „vollständig“ |

Der Rechtssatz-Teil des OrgHG-Kopfes ist vom Prüfer nicht gegen den Cache geprüft; die Rechtssätze stammen aus dem RIS-Index des Zwischenspeichers.
