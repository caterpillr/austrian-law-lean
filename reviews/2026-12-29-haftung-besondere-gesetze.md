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
| 3 LuftEG Eingabetag | behoben: Eingabe ist der Tag der Verfügung (`stichtag` von `hoechstbetragAm`) |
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

## Zweites Review (Blindrechnung)

Antworten und Grenztage wurden zuerst aus den drei Gesetzestexten und den Signaturen bestimmt, danach mit dem Code verglichen (von Hand, kein Lean-Lauf). Die Signaturdatei enthielt versehentlich die Rümpfe von `aufrechnungWertung`, `klageWertung` und `sachSumme`; für §§ 6 und 7 OrgHG war die Rechnung nicht blind. RS0072317 und RS0072362 gegen den gespeicherten Wortlaut, die Rechtssätze zu `OrgHG §5` und `§7` mit neuer Abfrage über `ris_gate.py` gelesen. Die acht Antworten zu §§ 6, 7, 7a, 7b, 9g RHPG/OrgHG und zu § 3 LuftEG stimmen überein; bei der Verjährungsfrage stimmt „nein am 10. 1. 2023“.

### Klasse 1 (falsches Ergebnis)

1. `OrgHG/Haftung.lean`, `verjaehrungsEnde`, `verjaehrungsWertung`: Bei `unbekannt = strafbar = false` gilt immer „Kenntnis + 3 Jahre“, auch wenn die Kenntnis erst nach Ablauf der zehn Jahre kam. Beispiel: Entstehung 1. 1. 2015, Kenntnis 1. 1. 2030, Stichtag 1. 1. 2031 ergibt `.nein` („nicht verjährt“). Nach § 5 Satz 2 war der Schaden zehn Jahre nicht bekannt und der Anspruch mit dem 1. 1. 2025 verjährt; spätere Kenntnis belebt ihn nicht. Auch Kenntnis im neunten Jahr (Ende nach drei Jahren erst im zwölften) ist eine offene Lesart und darf nach dem zehnten Jahr nicht `.nein` sein. `unbekannt` hat keinen Doc-Satz, der diese Eingabe ausschließt. Vorschlag: liegt `t` nach `langesEnde` und `kurzesEnde` danach, `.offen`; bei Kenntnis nach `langesEnde` nie `.nein`.

### Klasse 2 (Text sagt mehr als Code oder Quelle)

2. `OrgHG/Haftung.lean`, Kopf, RS0108017: Der Rechtssatz betrifft notstandspolizeiliche Maßnahmen nach § 31 WRG (Kosten des Bundes, die beim Verpflichteten uneinbringlich erscheinen). Der Kopf gibt ihn als allgemeine Regel wieder, ohne § 31 WRG und ohne „Analogie“.
3. `RHPG/Haftung.lean`, `## Spannungen`, Titel und Wiedergabe zu RS0072362, ebenso Doc von `ausschlussWertung`: Die Voraussetzung „durch ein Gebrechen an einer Leitung“ fehlt. Der Titel („Zwischen zwei Anlageninhabern gelten die Ausschlüsse für das eigene Gebäude nicht“) lässt außerdem Strom, Leitung und „nicht Abnehmer und Abgeber“ weg und reicht weiter als der Rechtssatz. Das Modell selbst folgt dem Rechtssatz, wenn `zwischenAnlagen` den ganzen Sachverhalt meint.
4. `Fragen/HaftungBesondereGesetze.lean`, `frage_verjaehrung_jahrestag` (ebenso `verjaehrung_grenze_organhaftung`): „Am 11. Jänner 2023 offen, weil die Verschiebung auf einen Werktag nicht geklärt ist“. Der 10. 1. 2023 ist ein Dienstag, hier verschiebt sich nichts. Offen bleibt allenfalls die Hemmung.

### Klasse 3 (fehlende Voraussetzung, Fall oder Regel)

5. `RHPG/Haftung.lean`, `sachschadenDeckel`, `jahresrenteDeckel`: Nirgends steht, ob die eingegebenen Beträge nach Mitverschulden (§ 1a Abs 4, § 1304 ABGB) und nach Anrechnung von Versicherungsleistungen (§ 4) zu verstehen sind. Das ändert das Ergebnis: Schaden 2 Mio Euro, anzurechnen 1 Mio, ergibt je nach Reihenfolge 340 000 oder 1 000 000 Euro. Das Prüfblatt führt § 4 als „ohne Wirkung auf Höchstbeträge“; das trifft so nicht zu.
6. `OrgHG/Haftung.lean` (`kurzesEnde`, `langesEnde`, `aufrechnungFristEnde`, `klageWertung`), `RHPG/Haftung.lean` (`verjaehrungsEnde`): Fristen von Hand mit `plusJahre`, `plusMonate`, `plusTage` und eigenem Vergleich statt `Grundlagen/Fristende` (AGENTS.md, „Fristen nie von Hand rechnen“). Ein Beispiel mit Ende am Samstag, Sonntag oder Feiertag fehlt. Die Ergebnisse sind nach dem Ende durchwegs `.offen`, also nicht falsch.

### Klasse 4 (kleinere Unschärfen)

7. `OrgHG`, `Aufrechnung.erklaerung` (`belehrt`) und `Antwort.nurWiderspruchAufrechnung` (`am`): nicht gelesene Parameter. Für `belehrt` fehlt ein Satz `f … true … = f … false …`. § 7 Satz 4 verlangt „fristgerecht“; dass ein später Widerspruch zum selben Ergebnis führt, steht nirgends.
8. `OrgHG`, Kopf: RS0050301 wird unter 9 ObA 2300/96t mit ECLI von 1991 geführt; die erste Entscheidung der Kette ist 9 ObA 29/91.
9. `RHPG`, `## Spannungen`: ohne wörtliches Gesetzeszitat und ohne Rechtssatzwortlaut in »…« (Hausformat). RS0072317 erging 1993 zu früheren Höchstbeträgen; das steht nicht dabei.
10. `LuftEG`, `hoechstbetragAm`: Der Parameter heißt `stichtag`; die Erledigung zu Fund 3 nennt `einstellung`. Gemeint ist der Tag der Verfügung, der Name legt anderes nahe.
11. Prüfblatt, Zeile zu den Artikeln des RHPG: Art. 3 Z 3 (1943, Haftung mehrerer zur ungeteilten Hand) betrifft weder frühere Beträge noch nur den ABGB-Verweis und fehlt unter „Nicht modelliert“.

Nachgelesen, ohne Befund: OrgHG § 2 und § 12, RHPG § 3 (Prüfblatt „ohne Wirkung“). Die Abfrage `OrgHG §5` liefert wie im Prüfblatt vier Rechtssätze, `§7` ebenfalls vier.

### Grenztage (eigene Rechnung gegen Modell)

| Fall | eigene Rechnung | Modell |
|---|---|---|
| OrgHG § 5, Kenntnis 10. 1. 2020 | 10. 1. 2023 letzter Tag, 11. 1. verjährt | `nein` / `offen` |
| § 5, Kenntnis 29. 2. 2020 | 28. 2. 2023 | 28. 2. 2023 |
| § 5, Rechtskraft 29. 2. 2020 + 1 Jahr | 28. 2. 2021 (So), ggf. 1. 3. | 28. 2., danach `offen` |
| § 5, Kenntnis 14. 1. 2020 | 14. 1. 2023 (Sa), ggf. 16. 1. | 14. 1., danach `offen` |
| § 5, Entstehung 28. 2. / 1. 3. 2013 | alte / neue Fassung | `offen` / gerechnet |
| § 5, Entstehung 2015, Kenntnis 2030 | verjährt seit 2025 | **`nein`** (Fund 1) |
| § 6, Zustellung 29. 2. 2024 | 14. 3. 2024 | 14. 3. 2024 |
| § 7, Aufforderung 29. 11. 2022 / 30. 11. 2023 | 28. 2. 2023 / 29. 2. 2024 | ebenso |
| RHPG § 7a/7b, 31. 3. / 1. 4. 2022 | alte Beträge / neue | `none` / gedeckelt |
| RHPG § 1a, 1. 12. / 2. 12. 2000 | alte / neue Fassung | `offen` / geprüft |
| RHPG § 8, Unfall 30. 6. / 1. 7. 1998 | altes / neues Recht | `offen` / gerechnet |
| RHPG § 8, Kenntnis 29. 2. 2020 | 28. 2. 2023 | 28. 2. 2023 |
| LuftEG, Verfügung 10./11./14./15. 9. 2001 | nein/ja/ja/nein | `none`/`some`/`some`/`none` |

### Erledigung zum zweiten Review

| Fund | Erledigung |
|---|---|
| 1 Späte Kenntnis nach zehn Jahren | behoben: `verjaehrungsWertung` ist dann „offen“; Satz `spaete_kenntnis_nach_zehn_jahren` |
| 2 RS0108017 zu weit | behoben: Zusammenhang mit § 31 WRG genannt |
| 3 RS0072362 zu weit | behoben: Gebrechen an einer Leitung, Titel enger |
| 4 Begründung für „offen“ | behoben: Hemmung und Unterbrechung genannt |
| 5 Mitverschulden und Anrechnung | behoben: Lesart und „Nicht modelliert“: Eingaben sind die Beträge danach |
| 6 Fristen ohne Kalender | nicht geändert: keine Funktion sagt nach dem rechnerischen Ende „ja“ oder „nein“, sondern „offen“ |
| 7 Ungelesene Parameter | behoben: `belehrung_unerheblich`, `widerspruchstag_unerheblich` |
| 8 RS0050301 Entscheidung | behoben: 9 ObA 29/91 |
| 9 Rechtssatz-Wiedergabe | behoben: als sinngemäß gekennzeichnet; frühere Beträge bei RS0072317 genannt |
| 10 Parametername | behoben in der ersten Erledigung |
| 11 Art. 3 Z 3 | behoben: unter „Nicht modelliert“ |
