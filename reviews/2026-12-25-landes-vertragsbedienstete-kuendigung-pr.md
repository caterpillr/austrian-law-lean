# Review: Landes-Vertragsbedienstete (NÖ, OÖ, Salzburg), zweite Gegenprüfung

Semantische Gegenprüfung, 25. 12. 2026. Keine Rechtsauskunft.

## Vorgehen

Zuerst Normtexte, Fragen und Funktionssignaturen mit eigenen Antworten und Grenzfällen (die Antworttexte standen in derselben Datei wie
die Fragen, die Blindheit ist insoweit eingeschränkt), dann der Code. Ohne RIS-Abfrage und ohne `lake`. Die frühere Review-Datei wurde
erst danach gelesen.

## Blindantworten gegen das Modell

| Frage | Eigene Antwort | Modell |
|---|---|---|
| NÖ, 14 Monate, ohne Grundangabe | unwirksam, ohne Anfechtung binnen eines Monats wirksam | gleich |
| NÖ, 7 Jahre 4 Monate, Frist zwei Monate | nein, drei Monate | gleich |
| NÖ, Vordienst 24 + 10 Monate, 30 Tage | zählt, 34 Monate, zwei Monate Frist | gleich |
| OÖ, Probe | jederzeit lösbar (§ 51 Abs 2; Probemonat nach § 4 Abs 2) | gleich |
| OÖ, mündlich nach 13 Monaten | bei unbefristetem Verhältnis unwirksam, bis zur Feststellung wirksam; Ausschlussfrist sechs Monate (§ 51 Abs 6) | gleich, ohne Frist und ohne die Voraussetzung „unbefristet“ (Fund 8) |
| OÖ, geboren 31. 3. 1960 | endet mit März 2025 (780. Lebensmonat) | gleich |
| Sbg, 6 Jahre im Betrieb | Schutz noch nicht (sieben Jahre), außer Z 4a (zwei) | gleich |
| Sbg, mündlich nach 7½ Jahren | rechtsunwirksam; zur Wirkung bis zur Entscheidung schweigt § 64 Abs 3; § 66 Abs 4 kennt eine Anfechtungsfrist | weicht ab (Fund 2) |
| Sbg, Arzt im ersten Jahr | ein Monat | gleich |

## Funde

### Klasse 1

1. **`vollendeteMonate` (alle drei `Kuendigung`): am Monatsende ein Tag zu früh.** Fehlt der entsprechende Tag im Zielmonat, klemmt
   `Datum.plusMonate` schon auf den Monatsletzten, und `Datum.vortag` zieht noch einen Tag ab. Beginn 31. 1. 2020: ein Monat gilt am
   28. 2. 2020 als voll, obwohl 2020 ein Schaltjahr ist und der Monat mit dem 29. 2. endet (§ 902 Abs 2 ABGB). Beginn 31. 8. 2020: sechs
   Monate am 27. 2. 2021 (zwei Wochen Frist statt einer). Beginn 29. 2. 2024: ein Jahr am 27. 2. 2025. `monatsende_datum` schreibt das
   falsche Ergebnis fest. Vorschlag: `vortag` nur, wenn nicht geklemmt wurde (`(plusMonate beginn n).tag = beginn.tag`); Satz auf
   29. 2. 2020 ändern, Beispiele 31. 8. und 29. 2. ergänzen.

### Klasse 2

2. **`SbgLVBG`, `Ergebnis.unwirksam`, `formfehler_unwirksam`, `frage_sbg_muendlich`: Umkehrschluss und übergangene Anfechtungsfrist.**
   § 66 Abs 4: Unterliegt das Verhältnis dem Landes-Personalvertretungsgesetz, „kann eine vom Dienstgeber ausgesprochene Kündigung nur
   innerhalb von sechs Monaten, gerechnet ab dem Zugang, vor Gericht angefochten werden.“ Die Antwort „Nein“ (nicht bis zur Entscheidung
   wirksam), der Docstring „nicht bis zur Feststellung wirksam“ und der Befund „anders als in Oberösterreich“ folgern aus dem Schweigen
   des § 64 Abs 3. Vorschlag: Frage auf „Ist die Kündigung rechtsunwirksam?“ stellen (Antwort Ja, § 64 Abs 3; LPVG: binnen sechs
   Monaten anfechten), Vergleich mit Oberösterreich auf „Salzburg sagt dazu nichts“ abschwächen.
3. **`OoeLVBG` und `SbgLVBG`: Entlassung angekündigt, nicht modelliert.** Titel, Modultabelle (Oö. „§§ … 55“, Sbg „69“) und Kopf nennen
   die Entlassung, eine Definition dazu gibt es nicht. Die Lesart im Oö.-Kopf sagt „das Modell gibt für die Entlassung nur den Grund als
   Wertung aus (kein eigenes Ergebnis): das Modell nimmt keine Frist an.“, was nicht zutrifft und kein ganzer Satzbau ist. Vorschlag:
   „Entlassung“ aus Titel und Tabellenzeile nehmen, unter „Nicht modelliert“ führen. Der Befund „keine Zeitgrenze“ sollte § 51 Abs 7
   (ein Monat für die gerichtliche Geltendmachung) nennen.

### Klasse 3

4. **`NOeLVBG.kuendigungsErgebnis`, `SbgLVBG.kuendigungsErgebnis`: offen vor feststehendem Mangel.** `befristet` wird vor Form und
   Grundangabe geprüft. § 61 Abs 1 NÖ und § 66 Abs 1 Sbg sind nicht auf unbestimmte Verhältnisse beschränkt: Eine mündliche Kündigung
   nach der Schutzfrist wirkt entweder mangels Kündigungsmöglichkeit nicht oder verstößt gegen die Form. Vorschlag: nach der
   Schutzfrist erst den Formmangel, dann `befristet` (nicht für Oö., dort beschränkt § 53 Abs 1 auf unbestimmte Zeit).
5. **`NOeLVBG.kuendigungsErgebnis`: unkündbar und Grund `.nein` ergibt `offen`.** Nach der eigenen Lesart ist eine Kündigung ohne
   Grund „entgegen § 61“; für unkündbare Verhältnisse kann nichts Günstigeres gelten. Vorschlag: `.nein` vor `unkuendbar` prüfen.
6. **`fristMitAnrechnung` (NÖ, Sbg): `none` trotz feststehender Dauer.** Bei 43 Tagen Lücke ist eine Bedingung des § 40 bzw. § 60
   Abs 10 verfehlt; die Staffel nach der Dauer des jetzigen Verhältnisses steht im Text. Die Lesart ist im Kopf ausgewiesen und wurde
   im früheren Review beibehalten; „anderes Recht kann anrechnen“ ist dort aber nicht belegt. Vorschlag: eigene Dauer, oder die Quelle
   der Gegenlesart nennen.
7. **`site/befunde.md`, „Kündigung im Landesdienst“.** „In Salzburg sieben Jahre bei Betriebsbeschäftigten, sonst zwei Jahre“ lässt die
   Ausnahme des § 66 Abs 1 Z 1 weg: Betriebsbeschäftigte in einer Ausbildung nach Abs 2 Z 4a haben zwei Jahre (`schutz_sieben_zwei`
   beweist das). Für Oö. gilt die Jahresfrist nur für unbefristete Verhältnisse. Vorschlag: beides ergänzen.
8. **Fragen OÖ.** `frage_ooe_muendlich` setzt `befristet := false`, die Frage sagt das nicht (befristet ergibt `offen`), und die
   Antwort nennt die sechs Monate des § 51 Abs 6 nicht. Vorschlag: „unbefristet“ in die Frage, Frist in die Antwort.

### Klasse 4

9. **Fehlende Grenzbeispiele auf Ergebnisebene.** NÖ 11/12 und 23/24 Monate (eine Änderung von `<` zu `≤` bleibt unbemerkt), Sbg 23/24
   und 84 (nur 83 und 90), Sbg `ausbildungZ4a`, `fristMitArzt 12 true` (Docstring „ab dem zwölften Monat“, Satz mit 30), Stichtage
   15./16. 6. 2025, 31. 7./1. 8. 2022, 30. 6. 2027. `spaet_ist_offen` gilt nur für 6 Werktage; mit `5 < w` beweisen.
10. **Kopf gegen Code.** NÖ „Das Modell rechnet nicht mit Tagen und Jahren“, obwohl `vollendeteMonate` das tut; dass der Tag des
    Ausspruchs zählt (`kuendigungsfristZum`), steht nicht als Lesart da, und die Funktion hat keinen Satz. In OÖ und Sbg verweist ihr
    Docstring auf § 62 statt § 54 bzw. § 67. Das Ende der Frist (Ablauf von Woche oder Kalendermonat) wird nicht gerechnet und fehlt in
    NÖ und Sbg unter „Nicht modelliert“. OÖ nennt § 51 Abs 6 zweimal und Abs 7 nicht. NÖ „Geltungsbeginn“ nennt keinen Vergleich für
    § 60 (Abs 4 ist in der Vorfassung gleich; eintragen).
11. **`OoeLVBG.endetOhneFortsetzung`: Geburt am 29. 2.** 29. 2. 1960 ergibt schon am 28. 2. 2025 `true`; das Lebensjahr ist erst mit
    Ablauf dieses Tages vollendet. Als Lesart nennen oder wie Fund 1 behandeln.
12. **Sätze, die nur eine Definition entfalten** (`probe_jederzeit`, `schutz_sieben_zwei`, `schutzfrist_grenzen`, `austritt_*`), sind
    nicht als ausgewiesen gekennzeichnet; die ersten beiden stehen im Befund bzw. in der Modultabelle. Zu den neuen Ergebnistypen gibt
    es `Verfeinerbar`, aber keinen Satz `Monoton` (AGENTS.md, Schnittstelle für Offen-Ausgänge).

## Bestätigt

Staffel 6/12/24/60/120/180 in allen drei Gesetzen, Schutzfristen 12/24, 12 und 84/24, 42 Tage, die fünf Werktage, der Arztmonat, das
Geltungsende 30. 6. 2027. Keine unerfüllbaren Hypothesen. Die beiden Austrittsfälle und die Reihenfolge in Oö. stimmen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `vollendeteMonate` in allen drei Modulen: fehlt der Tag im Zielmonat, ist der Monat erst mit dem Monatsletzten voll; `monatsende_datum` mit 31. Jänner und 31. August. |
| 2 | Frage und Befund zu Salzburg umgestellt (rechtsunwirksam; über eine Wirkung bis zur Feststellung sagt der Text nichts); § 66 Abs 4 genannt. |
| 3 | Entlassung aus Titeln und Modultabelle von Oö. und Salzburg genommen, unter „Nicht modelliert“ geführt; § 51 Abs 7 genannt. |
| 4 | NÖ und Salzburg: feststehende Mängel vor der Befristung. |
| 5 | NÖ und Salzburg: feststehend fehlender Grund vor `offen`. |
| 6 | `none` beibehalten: § 40 Abs 10 bzw. § 60 Abs 10 sagen, wann angerechnet wird, nicht, dass sonst nie angerechnet wird. Die unbelegte Begründung ist gestrichen. |
| 7 | Befund um die Ausnahme Z 4a und die unbefristeten Verhältnisse ergänzt. |
| 8 | Frage nennt das unbefristete Verhältnis und § 51 Abs 6. |
| 9 | Grenzbeispiele auf Ergebnisebene und an den Stichtagen ergänzt; `spaet_ist_offen` für jede Zahl über fünf. |
| 10 | Köpfe berichtigt (Zählweise, Stichtag als Lesart, Fristende unter „Nicht modelliert“, Verweise auf §§ 54 und 67). |
| 11 | Geburt am 29. Februar als Lesart genannt. |
| 12 | Definitionssätze als ausgewiesen gekennzeichnet und aus Modultabelle und Befunden genommen; je ein Satz `grund_monoton`. |

## Nachtrag aus der Schlussprüfung (25. 12. 2026)

| Fund | Was getan wurde |
|---|---|
| Klasse 1: `vollendeteMonate` zählte den letzten Tag eines Monats schon als vollen Monat. Bei Beginn am 15. Jänner und Kündigung am 14. Juli ergab das zwei Wochen Frist statt einer; der sechste Monat ist erst mit Ablauf dieses Tages vollendet (ebenso die Lesart in `VBG/Beendigung.lean`). | In allen drei Modulen zählt der Monat ab dem Tag danach; Grenzbeispiele am 14. und 15. Juli, 29. Februar und 1. März; Lesart mit Gegenlesart im Kopf. |
| Klasse 2: `OoeLVBG.endetOhneFortsetzung` antwortete auch für Fälle vor dem 1. August 2021, obwohl die Fassung davor nicht verglichen ist. | `none`, wenn der 780. Lebensmonat vorher vollendet war; Grenzbeispiele 31. Juli und 1. August 2021. |
| Klasse 4: drei Fragen waren keine ganzen Sätze. | Wortlaut berichtigt. |
