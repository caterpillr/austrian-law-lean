# Review 2026-12-28 (vor dem PR): NÖ LVBG (Aufnahme, Geldleistungen, Vorrückung, Sonderurlaub, Berichtigung Beendigung)

Klassen: 1 falsches Ergebnis, 2 irreführend oder nicht belegt, 3 kleiner. Pfade unter `AustrianLawLean/`. Nichts gebaut; keine Lean-Datei geändert.
Zuerst Wortlaut, Fragen und Signaturen gelesen und eigene Antworten und Grenztage notiert, dann mit dem Modell verglichen.

## Klasse 1

1. **Befristungsverlängerung ab einem Monatsende.** `NOeLVBG/Aufnahme.lean`, `dauerZulaessig` (§ 7 Abs 4: „jeweils sechs Monate nicht überschreiten“).
   `plusMonate` klemmt auf das Monatsende, danach wird mit `lt` verglichen: Beginn 31. 8. 2026, Ende 28. 2. 2027 ergibt `unbefristet`
   (ebenso Beginn 29. und 30. 8.; Beginn 31. 3. mit Ende 30. 9.). Nach § 902 Abs 2 ABGB endet eine Frist ohne entsprechenden Tag am letzten Tag des Monats,
   die sechs Monate sind also nicht überschritten.
   Kleinste Reparatur: `let g := Datum.plusMonate v.von n; if g.tag < v.von.tag then Datum.le v.bis g else Datum.lt v.bis g`, dazu ein Beispiel 31. 8. bis 28. 2.
2. **Ausschluss der Entschädigung trotz Anfechtung offen.** `NOeLVBG/Beendigung.lean`, `entschaedigungAusgeschlossen` (§ 61 Abs 3, § 63 Abs 6: nur die
   „innerhalb dieser Frist nicht angefochtene“ Erklärung). `angefochten` wird bei `anerkannt = some _` nicht gelesen: `.kuendigung`, Zugang 7. 2. 2027,
   `angefochten = true`, anerkannt 20. 2., ergibt `offen`; ohne Anerkennung `nein`. Ebenso eine späte Anerkennung einer angefochtenen Entlassung.
   Der feststehende Ausschlussgrund muss der offenen Frage vorgehen. Ebenso vor Fristablauf: `.kuendigung`, anerkannt 20. 2., `heute` 21. 2. ergibt `offen`,
   obwohl noch nichts ausgeschlossen ist.
   Kleinste Reparatur: `if angefochten then .nein` vor das `match anerkannt` ziehen (und wahlweise bei noch laufender Frist ebenfalls `nein`).

## Klasse 2

3. **§ 10 Abs 6 Z 5: Lesart nicht als Lesart genannt.** `NOeLVBG/Aufnahme.lean`, `ausgenommen`, `verbot_nie_bei_befristet`, Befund 2. „ein auf bestimmte Zeit
   eingegangenes Dienstverhältnis endet“ kann jedes Ende meinen (so das Modell) oder nur den Zeitablauf (§ 60 Abs 1 Schlusssatz). Bei der zweiten Lesart
   bliebe etwa nach einer begründeten Entlassung aus einem befristeten Verhältnis das Verbot aufrecht (Z 4 nimmt diesen Fall gerade aus).
   Der Kopf nennt unter Lesarten nichts dazu. Kleinste Reparatur: ein Punkt unter Lesarten mit der Gegenlesart und dem Beispiel.
4. **Satzname sagt „nie“, bewiesen sind zwei Jahre.** `NOeLVBG/Geldleistungen.lean`, `fuenfzehnter_november_nie_arbeitstag` (nur 2027 und 2028); der Name steht in
   der Modultabelle und im Befund. Kleinste Reparatur: in `fuenfzehnter_november_2027_2028` umbenennen (Kopf, `-- Modultabelle`, `site/module.md`) oder allgemein beweisen.

## Klasse 3

5. Die Köpfe nennen für ‚NÖ LVBG‘ „Justiz 28“; dieselbe Suche in den Entscheidungstexten zeigt heute 33 Treffer (28 OGH, 5 OLG Wien). Zahl ergänzen.
6. `Sonderurlaub`, Lesart „ein Jahr sind 365 Tage“ nennt nur die Kette, gilt im Modell auch für einen einzelnen Urlaub (in einem Schaltjahr einen Tag zu früh).
   `mitBezuegenImRahmen` mit Beginn 29. 2. endet einen Tag früher als nach § 902 Abs 2 ABGB (dieselbe Klemmung wie Fund 1). Ein Halbsatz im Kopf bzw. dieselbe Reparatur.
7. `Vorrueckung`, Feld `unfallOderBerufskrankheit`: § 31 Abs 8 Satz 2 verlangt, dass dadurch die Unfähigkeit zur bisherigen Tätigkeit verursacht wurde. Im Doc-Kommentar ergänzen.
8. `Geldleistungen.ruht`: Eine schon vor dem 6. 1. 2026 begonnene Kur nur zur Erhaltung zählt ab diesem Tag die vier Wochen von ihrem Beginn; die Lesart nennt nur frühere Verhinderungen.
9. Die Berichtigung in `Beendigung` (Entschädigung nach Anerkennung) betrifft ein veröffentlichtes Modell und eine veröffentlichte Antwort; in `CORRECTIONS.md` fehlt die Zeile.
10. `Geldleistungen`, Kopf, Rechtsprechung: „Die Ansprüche … stehen … offen, wenn sie … anerkannt wurde“: „sie“ meint die Entlassung; ausschreiben.

## Gegenprobe

* Eigene Grenztage decken sich: § 4 (15. Geburtstag), § 10 Abs 5 (30. 3. 2027 verboten), § 25 Abs 4 (Eintritt + 28), § 26 (14. 5., 13. 8., 12. 11. 2027),
  § 29 Abs 3 (1./2. 4., 1./2. 10.), § 29 Abs 1 (Stufen mit und ohne Stufe 0), § 31 Abs 6 und 7, § 49 Abs 2, 5 und 6. Abweichungen sind die Funde 1 und 2.
* Als ohne Einfluss geführte Abschnitte nachgelesen: §§ 1 bis 3, §§ 5 und 6, § 8. Kein geändertes Ergebnis.
* Judikatur wiederholt (Justiz, Entscheidungstexte, ‚NÖ LVBG‘; dazu Rechtssätze zur Norm: 7). 9 ObA 28/25w im Volltext geprüft: beide Zitate und die offene
  Fristfrage stimmen. 8 ObA 9/07t betrifft Mehrdienstleistung, nicht die modellierte Teilfreistellung.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `dauerZulaessig` behandelt den fehlenden Tag im Zielmonat nach § 902 Abs 2 ABGB; Beispiel 31. 8. 2026 bis 28. 2. 2027. |
| 2 | `entschaedigungAusgeschlossen`: angefochten und laufende Monatsfrist ergeben `nein`, vor der Frage der Anerkennung; zwei Beispiele. |
| 3 | Lesart mit Gegenlesart zu § 10 Abs 6 Z 5 im Kopf. |
| 4 | Satz in `fuenfzehnter_november_2027_2028` umbenannt. |
| 5 | Trefferzahl ergänzt (OGH und OLG Wien). |
| 6 | Lesart zum Jahr ergänzt; `mitBezuegenImRahmen` rechnet den Beginn am 29. Februar richtig, mit Beispiel. |
| 7 | Doc-Kommentar ergänzt. |
| 8 | Lesart zur laufenden Erhaltungskur im Kopf. |
| 9 | Zeile in `CORRECTIONS.md`. |
| 10 | Ausgeschrieben. |
