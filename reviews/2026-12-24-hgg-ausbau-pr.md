# Semantisches Review vom 24. Dezember 2026 (vor dem Pull Request): HGG 2001, Ausbau

Reviewer: frische Sitzung, geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` in zwei Schritten: zuerst eigene
Antworten aus den Fragen, Signaturen und dem Gesetzestext, erst danach der Code; das frühere Review
(`reviews/2026-12-24-hgg-ausbau.md`) zuletzt. Keine neuen RIS-Abfragen. Gegenbeispiele aus dem Code abgeleitet, nicht mit
Lean nachgerechnet (parallel lief ein Gate).

## Gegenstand

`AustrianLawLean/HGG/Besoldung.lean`, `HGG/Einkommen.lean`, `HGG/Entschaedigung.lean`, `HGG/Verjaehrung.lean`,
`Fragen/Heeresgebuehren.lean` (neue Fragen), die neuen Einträge in `site/befunde.md`.

## Ergebnis des blinden Schritts

Die eigenen Antworten stimmen mit dem Modell überein bei den acht neuen Fragen, bei § 6 Abs 4 (letzter Tag, Tag danach,
Monatsende, 29. 2. 2028), § 43 Abs 1 und 2 (Ende am Wochenende und Feiertag), § 3 Abs 2 am Tag vor und am Tag des Beginns
und bei § 61 Abs 20 (vier und fünf Tage, unter der Lesart des Moduls). Abweichungen stehen unten. Die Rechtssatz-Zitate zu
2006/11/0124, 2005/11/0138, 2003/11/0303 und 2004/11/0085 stimmen mit den gespeicherten Texten überein.

## Klasse 1: falsches Ergebnis

1. **`Besoldung.anspruch` und `verguetung`: noch nicht geleistete Übungen zählen.** § 9b gibt den Betrag „für jeden Tag
   einer geleisteten Milizübung“, § 61 Abs 20 verlangt fünf geleistete Tage. Keine der Funktionen vergleicht die Übungen mit
   dem Antragstag. Beispiel: `anspruch ⟨2024,10,1⟩ ⟨2024,9,15⟩ ⟨2027,6,30⟩ .ja [⟨⟨2025,3,3⟩, 5⟩] = .ja`, obwohl am Antragstag
   keine Übung geleistet ist. Vorschlag: in `anspruch` nur Übungstage bis `antrag` zählen (auch für die Fünf-Tage-Schwelle)
   und bei `verguetung` die Annahme nennen oder den Antragstag als Eingabe führen; ein Beispiel dazu.

## Klasse 2: Widerspruch oder unehrlicher Ergebnistyp

1. **`Verjaehrung.fristEnde`: die Verjährungsfrist wird still verschoben.** Beide Regeln hinter `endeAvgOderArt5` rücken ein
   Ende am Samstag auf Montag. Weder § 56a noch ein Rechtssatz ordnet das für diese Verjährungsfrist an; nach AGENTS.md
   („Fristen: Rahmen, Beginn, Richtung“) ist die Verschiebung dann eine offene Lesart. Beispiel: Auszahlung Dienstag,
   4. 5. 2027, rechnerisches Ende Samstag, 4. 5. 2030: `rueckforderungRechtzeitig ⟨2027,5,4⟩ ⟨2030,5,6⟩ 0 = .ja`, richtig
   wäre `.offen`; dasselbe bei `anspruchRechtzeitig`. Vorschlag: Ende zwischen dem rechnerischen und dem verschobenen Tag
   (vgl. `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`), Lesart 1 anpassen, Grenzfall mit Samstag ergänzen.
2. **`Einkommen.selbstaendigenRegeln`: „ohne Verschulden“ als `Bool`.** § 26 Abs 6 stellt auf „nicht verschuldete Gründe“ ab,
   eine Wertung; die gleichlautende Regel des § 37 Abs 6 führt `Entschaedigung.wieSelbstaendig` mit `Wertung`. Vorschlag:
   `verschuldet : Wertung` und Ergebnis `Wertung`, wie dort.

## Klasse 3: fehlende Fälle und Prüfungen

1. **§ 61 Abs 20: feste Lesart ohne Satz, der den Unterschied zeigt.** „nach dem Inkrafttreten dieses Bundesgesetzes“ meint
   dem Wortlaut nach im HGG das Stammgesetz; das Modul liest die Novelle 2024 und nennt das. AGENTS.md verlangt dazu einen
   Satz mit beiden Ergebnissen. Beispiel: 12 Tage 2021 und 4 Tage ab 7. 10. 2024: Modell 0, Gegenlesart 16. Vorschlag: die
   Gegenlesart als zweite Funktion oder Eingabe und ein Satz `0 ≠ 16`.
2. **`Entschaedigung.entschaedigung` und `kostenersatz`: Kleinbetragsgrenze je Monat oder je Wehrdienst.** §§ 36 Abs 2 und
   41 Abs 2 vergleichen die Entschädigung bzw. die fortgezahlten Bezüge „für den jeweiligen Wehrdienst“. Die Funktionen
   rechnen einen Monat, und die Kommentare sagen nicht, dass `netto` und `nettoFortgezahlt` den ganzen Wehrdienst meinen.
   Wer je Monat 200 eingibt, bei Kleinbetrag 1 000 und zwei Monaten (zusammen 400, vierfach 1 600), bekommt zweimal keinen
   Zusatz. Vorschlag: Eingabe `nettoDesWehrdienstes` nennen, mit Beispiel über zwei Monate.
3. **§ 56a Abs 4: Unterbrechung ist nicht darstellbar.** Die Eingabe `gehemmt` bildet nur die Hemmung ab; nach einer
   Unterbrechung (etwa Anerkenntnis, § 1497 ABGB) beginnt die Frist neu, die Funktionen sagen trotzdem `.nein`. „Nicht
   modelliert“ nennt nur die Gründe selbst. Vorschlag: dort sagen, dass die Unterbrechung nicht gerechnet wird und dann der
   neue Beginn einzugeben ist.
4. **`Einkommen.dreiMonate`: nur ganze Monate.** § 26 Abs 2 lässt die „Zeiten“ ohne vollen Lohn außer Betracht und füllt
   sie „in dem … fehlenden Ausmaß“ auf; das Modell verwirft den ganzen Monat. Zehn Tage Krankenstand im Juni entfernen den
   ganzen Juni. Vorschlag: unter Annahmen oder „Nicht modelliert“ nennen.

## Klasse 4: Texte

1. `bemessung_beispiele`, Doc-Kommentar: „ein Bezug von 30 Tagen (je 30.000 ct)“ ist weiter falsch (im früheren Review
   4.1 als berichtigt geführt). `grundbetragKurz 300000 30 92` sind 300 000 ct in 30 Tagen, also je Tag 10 000 ct.
2. `erstattung`, Doc-Kommentar: „sonst zählt der fiktive Betrag aus sechs Prämien“ widerspricht dem seit dem früheren
   Review geänderten Code, der in allen Fällen `volle` (höchstens sechs) liest. Lesart 2 sagt es richtig.
3. `Einkommen.lean`, Kopf: „Die Funktionen führen keinen Stichtag; sie gelten für Einberufungen ab dem 1. 9. 2024.“
   `basis` hat einen `stichtag` und rechnet ab 1. 12. 2019.
4. `Einkommen.basis`, Parameter `vorWirksamkeitAufgenommen`, Kommentar „vor dem Wehrdienst aufgenommen“: § 27 Abs 4 stellt
   auf die Wirksamkeit der Einberufung ab (Erlassung des Befehls, § 23 Abs 3), § 38 Abs 4 auf den Antritt. Wer zwischen
   Zustellung und Antritt beginnt, fällt unter § 38 Abs 4, nicht unter § 27 Abs 4.
5. `Einkommen.lean`, Befunde 1 und 2 sind weiter als die Sätze: „Wo keine Unterlage vorliegt … Entschädigung erst nach der
   Steuererklärung“ gilt nur bei erstmaliger Veranlagung (`basis … .entschaedigung .fruehere` ohne Unterlagen gibt
   `.keineUnterlage`); § 28 Abs 2 betrifft ebenso nur die Fälle des § 27 Abs 3 und 4.
6. `Verjaehrung.lean`, Befunde: `rueckforderung_vor_2019` belegt nicht, dass das HGG nur die Rückforderung verjähren ließ
   (das trägt VwGH 2005/11/0138); `haerte_beispiele` belegt den Ausschluss bei Übergenüssen nur für `.ja`. Entweder
   allgemeiner Satz `ausgleichMoeglich true w = .nein` oder Text anpassen.
7. `uebergenussNichtErsetzt`: „eines anderen Arbeitgebers“; § 42 Abs 4 Satz 2 nennt den Arbeitgeber nach § 40 Abs 1 Z 2
   (Landeslehrer), nicht den „anderen Arbeitgeber“ des § 41.
8. `site/befunde.md`, „Wehrdienst: Wer vorzeitig geht …“: § 6 Abs 4 gilt für den Ausbildungsdienst eines
   Wehrpflichtigen, nicht für jeden Wehrdienst; das Wort fehlt auch in `Fragen.frage_erstattung`.
9. `frage_antragsfrist`: „am 3. November“ meint das Einlangen; bei Postaufgabe bis 2. 11. zählt der Postenlauf nach § 33
   Abs 3 AVG nicht. Die Wiedereinsetzung ist nur unter den Voraussetzungen des § 71 AVG möglich.
10. `frage_entschaedigung`: Der Entgang ist die Bemessung nach § 37 oder § 38, nicht der tatsächliche Verlust im Monat;
    als Annahme nennen.
11. `Besoldung.lean`, Lesarten stehen in der Reihenfolge 1, 2, 3, 4, 6, 7, 5. Der Rechtssatz 2006/11/0124 erging zu
    § 6 Abs 4 in der Fassung BGBl. I Nr. 58/2005; das sollte dabeistehen.

## Frühere Funde: Stand im Code

Nachgelesen: 1.1, 1.2, 2.1, 2.2, 2.3, 3.1 (Code), 3.2, 3.3, 3.4, 3.5, 3.6, 3.7, 3.10, 3.11, 4.2 bis 4.6 sind umgesetzt.
4.1 ist nicht umgesetzt (oben 4.1), der Kommentar zu 3.1 nicht nachgezogen (oben 4.2), 3.8 und 3.9 nur teilweise (oben 4.6).

## Prüfblatt, Stichproben

§§ 44, 51 und 57 nachgelesen: keine Wirkung auf die gerechneten Beträge. § 44 regelt allerdings die unbare Auszahlung,
nicht die Sozialversicherung, wie die Zeile „44-51“ im Prüfblatt nahelegt. § 11 (Auszahlungstag): ohne Wirkung.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1, 1 | Behoben: `geleistetBis` zählt nur Übungstage bis zum Antragstag, auch für die Fünf-Tage-Schwelle; `verguetung` nimmt den Antragstag (Lesart 7); `geleistet_grenze`. |
| Klasse 2, 1 | Behoben: zwischen rechnerischem und verschobenem Ende `offen`; `hgg_verjaehrung_wochenende`. |
| Klasse 2, 2 | Behoben: `selbstaendigenRegeln` führt das Verschulden als Wertung; `selbstaendigenRegeln_beispiele`. |
| Klasse 3, 1 | Behoben: `anrechenbareTageGegenlesart` und `inkrafttreten_lesarten`. |
| Klasse 3, 2 | Behoben: Eingaben heißen `…DesWehrdienstes`; `kleinbetrag_ganzer_wehrdienst`. |
| Klasse 3, 3 | Unter „Nicht modelliert“ genannt: Unterbrechung, neuer Beginn ist einzugeben. |
| Klasse 3, 4 | Als Annahme bei `dreiMonate` genannt. |
| Klasse 4, 1 bis 11 | Texte berichtigt; `kein_ausgleich_bei_uebergenuss` als allgemeiner Satz ergänzt. |

## Nachtrag: letzte Durchsicht vor dem PR (weitere KI-Sitzung)

Alle neuen Definitionen gegen den Gesetzestext gelesen. Gefunden und behoben:

* `HGG.Verjaehrung.ausgleichFamilie` gab `nein`, wenn der Fall des § 56 Abs 5 nicht zutrifft. Abs 5 sagt „insbesondere“; eine andere
  Härte nach Abs 4 bleibt möglich, das Ergebnis ist jetzt `offen` (`haerte_beispiele`).
* § 61 Abs 20: Dass die fünf Tage aus mehreren Übungen zusammenkommen dürfen, war nicht als Lesart genannt. Jetzt Lesart 9 mit
  Gegenlesart und Satz (`fuenf_tage_lesarten`).
* § 6 Abs 4 Z 1: Zwei Teilprämien (Dienstbeginn während des Monats) nimmt `erstattung` nicht entgegen; unter „Nicht modelliert“ genannt.
* Nummern der Lesarten in `HGG.Besoldung` berichtigt; Betriebsratsumlagen bei § 37 Abs 3 im Kommentar ergänzt.
