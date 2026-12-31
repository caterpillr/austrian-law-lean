# Review (zweite Runde): Tanzschulgesetze OÖ, Steiermark, Wien, Vertiefung (28. 12. 2026)

Keine Rechtsauskunft. Semantische Prüfung in zwei Stufen nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne Build.

## Stufe 1: eigene Antworten (nur Gesetzestext und Fragen)

Rauchen: Nein (§ 14 Abs 4 Wr). B1: Ja (§ 18 Abs 3). Zehn Monate ohne Reglementierung: Nein (§ 25 Abs 2). Mängel: Offen (§ 12 Abs 2 Z 5, Abs 5).
Stimmrecht ohne Schule und Antrag: Offen (§ 20 Abs 2, 3 Stmk). Lehrgang München: Ja. „Tanzschule“: Nein. Reine Tanzparty: Nein.
Grenztage (29./30./31. 3. 2027, 10. 4. 2031, 2./6./7. 9. 2027, 1./2. 6. 2027, 15. 5. 2030) stimmen mit dem Modell überein.
Die Antworten in `Fragen/TanzschulenVertiefung.lean` weichen davon nicht ab. Die Funde liegen in Gegenfällen aus anderen Stellen.

## Funde

### Klasse 1

**1. `StmkTanzG/Fortbetrieb.lean`, Docstring von `stmk_endigung_tod`.** „Nur der Tod eröffnet den Fortbetrieb.“ ist falsch: Nach § 15 Abs 1 Z 4, 5 und
Abs 2 Z 3, 4 entsteht das Fortbetriebsrecht auch mit der Eröffnung des Insolvenzverfahrens und mit der Bestellung einer Zwangsverwalterin oder
Zwangspächterin. Bewiesen ist nur etwas über die vier Endigungsgründe des § 17 Abs 1.
*Vorschlag:* „Unter den Endigungsgründen des § 17 Abs 1 führt nur der Tod zum Fortbetrieb; Insolvenz und Zwangsverwaltung (§ 15 Abs 1 Z 4, 5) sind keine
Endigungsgründe.“

### Klasse 2

**2. `WrTanzG/Erloeschen.lean`, `unterrichtUnbefugt`.** Wer im Rahmen der Dienstleistungsfreiheit unterrichtet (§ 25), hat keine Befugnis nach § 2; die
Funktion sagt dann sicher `some true`. § 25 Abs 2 erklärt den Unterricht „in Bezug auf die Anerkennung von Berufsqualifikationen“ für zulässig, Abs 3
unterwirft ihn den Landesvorschriften. Ob dazu die Anzeige nach § 2 gehört, ist nirgends genannt.
*Vorschlag:* Eingabe für die Dienstleistung nach § 25 mit Ergebnis `offen`, oder die Funktion ausdrücklich auf Niederlassung beschränken und § 25 unter
„Nicht modelliert“ bzw. Annahmen nennen.

**3. `WrTanzG/Anerkennung.lean`, `kommissionOrdnungsgemaess`.** § 6 Abs 2: „Die Berufung der bzw. des Vorsitzenden erfolgt nach Anhörung“. Keine Eingabe
prüft das; eine ohne Anhörung berufene Vorsitzende ergibt `some true`. Der Kopf nennt den verstümmelten Satz, aber nicht, dass die Anhörung fehlt.
*Vorschlag:* Feld `vorsitzNachAnhoerung : Bool`.

**4. Wien § 16 Abs 2 fehlt.** Nachweise über eine im wesentlichen entsprechende Ausbildung in einem anderen Bundesland sind gleichgestellt. Das hat eine
Rechtsfolge (Gegenstück zu § 18 Stmk, dort modelliert). Keine Funktion bildet es ab. `Anerkennung` führt nur „§ 16 Abs 1“ als nicht modelliert, das
Prüfblatt zählt § 16 zu „no effect“.
*Vorschlag:* Funktion wie `StmkTanzG.Anerkennung.anderesLandGleich` (Wertung „im wesentlichen entsprechend“), oder § 16 Abs 2 unter „Nicht modelliert“.

### Klasse 3

**5. `berufungOhneVorschlag`.** Das Gesetz nennt keinen Beginn der vier Wochen; das Modell zählt ab einer „Aufforderung“. Als Lesart im Kopf nennen.

**6. `titelFuehren`.** Bei `anerkannt = true`, `entspricht = .nein` kommt `.nein`. § 24 sagt nur, wann der Titel geführt werden darf; er kann auch aus
§ 5 Abs 1 Z 2 folgen. *Vorschlag:* nur bei `.ja` ein `.ja`, sonst `.offen`.

**7. Befunde, die nur eine Definition entfalten.** `ooe_verzicht_wirkt_allein` (Filter über die Liste) steht in „Befunde“ und Modultabelle.
`stmk_auffang` ist als ausgewiesen gekennzeichnet, steht aber weiter als Befund, und die dort genannte Ruhendmeldung kommt in `Verhalten` nicht vor.
*Vorschlag:* beide aus „Befunde“ nehmen bzw. als Lesart führen.

### Klasse 4

**8. `frage_wien_rauchen`.** Die Strafe (§ 29 Abs 2 Z 5) trifft auch, wer selbst „in diesen raucht“, nicht nur, wer das Verbot nicht durchsetzt.
Der Betrag von 2 100 Euro steht in der Antwort, im Satz aber nur `unterAbs2`; `rahmen` ergänzen.

**9. `StmkTanzG/Fortbetrieb.lean`, „Nicht modelliert“.** „§ 3 Abs 3 Satz 1 (…, nur als Eingabe)“: Eine solche Eingabe gibt es nicht. Klammer streichen.

**10. `widerrufGf`.** `voraussetzungFehltOhneGf` setzt voraus, dass keine Geschäftsführung bestellt ist; ein Widerruf ist dann unmöglich, das Modell sagt
`.ja`. Z 1 aus der Liste nehmen.

## Prüfblatt

Drei „no effect“-Stellen nachgelesen: OÖ § 12 (Überwachung) und Wien § 28 (Zuständigkeit) treffen zu; Wien § 16 trifft nicht zu (Fund 4).

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Docstring von `stmk_endigung_tod` auf die Endigungsgründe des § 17 Abs 1 beschränkt, Insolvenz und Zwangsverwaltung genannt. |
| 2 | `unterrichtUnbefugt` hat die Eingabe `dienstleistung` und antwortet dreiwertig: ohne Befugnis im Rahmen des § 25 `offen`; Stätte und Untersagung bleiben feststehend. |
| 3 | Feld `vorsitzNachAnhoerung` in `Kommission`, mit Gegenbeispiel. |
| 4 | Neue Funktion `anderesLandGleich` für § 16 Abs 2 mit Satz `wr_anderes_land_faelle`. |
| 5 | Fristbeginn ab Aufforderung als Lesart im Kopf. |
| 6 | `titelFuehren` sagt nur noch `ja` oder `offen`. |
| 7 | `ooe_verzicht_wirkt_allein` und `stmk_auffang` aus „Befunde“ genommen, als ausgewiesen geführt. |
| 8 | Antwort nennt auch die Person, die selbst raucht; der Satz beweist den Rahmen. |
| 9 | Klammer „nur als Eingabe“ gestrichen. |
| 10 | Z 1 aus `widerrufGf` genommen, mit Beispiel. |
