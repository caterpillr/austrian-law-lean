# Review: Hinweisgeberschutz Kärnten, Oberösterreich, Steiermark (30. 12. 2026)

Gegenprüfung von `KrntHSchG`, `OoeHSchG`, `StmkHSchG` (je `Hinweisgeber.lean`) und `Fragen/HinweisgeberLaender.lean` gegen den
RIS-Volltext der drei Gesetze. Zuerst eigene Antworten und Randtage aus dem Text, dann Vergleich mit dem Modell.
Fristrechnung, Schwellen (9 999/10 000, 49/50) und Höchststrafen stimmen. Keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

1. **Stmk `geheimhaltungsfreiheit` übergeht § 3 Abs 5** (`StmkHSchG/Hinweisgeber.lean:191`). § 3 Abs 5: Die „gesetzlichen
   Verschwiegenheitspflichten der Angehörigen der Gesundheitsberufe“, die anwaltliche und notarielle Verschwiegenheit,
   Verschlusssachen, das Beratungsergebnis und die StPO werden nicht berührt. Eingabe: Ärztin meldet am 1. 3. 2026 ein
   Patientengeheimnis, `geheimhaltungsfreiheit ⟨2026,3,1⟩ .ja = .ja` („keine Verletzung“). Richtig: § 20 Abs 7 befreit hier nicht.
   Abhilfe: Eingabe für die Ausnahme des § 3 Abs 5 samt Satz; unter „Nicht modelliert“ nennen.
2. **Externe Rückmeldefrist ohne Geltungsbeginn und Anonymität** (`externeRueckmeldungEnde`: Krnt :151, Oö :180, Stmk :157).
   `externeRueckmeldungEnde ⟨2021,3,2⟩ .nein` liefert eine Frist bis 2. 6. 2021, vor dem Inkrafttreten. Die interne Frist gibt
   dort `none`. Für anonyme Meldungen steht nur ein Kommentar („Nur für nicht anonyme Meldungen aufrufen“).
   Abhilfe: `Meldung` übergeben und `Option Ende` liefern.

## Klasse 2 (irreführende Aussage)

3. **Krnt Befund sagt in der Überschrift das Gegenteil** (:34): ‚Ausnahme für Gemeinden nur mit beiden Grenzen‘. Befreit ist die
   Gemeinde schon bei **einer** unterschrittenen Grenze (`.gemeinde 12000 40` ergibt `.nein`); nur die **Pflicht** braucht beide.
4. **Krnt Kopf** (:25): ‚Für § 17 Abs 3 steht die Sechs-Monats-Frist nur in der Fassung vom 18. November 2025‘. Die frühere
   Fassung ist laut demselben Kopf nicht gelesen; die Aussage ist unbelegt. Richtig: ‚Gelesen ist nur die Fassung …‘.
5. **Frage `frage_ooe_rueckmeldung`** (`Fragen/HinweisgeberLaender.lean:37`) sagt nicht, dass die interne Stelle gemeint ist.
   Bei der Ombudsstelle (§ 9 Abs 2 Z 6) endet die Frist für die Meldung vom 2. 3. 2026 am 2. 6. (begründet 2. 9.), nicht am 9. 6.
6. **Stmk `schadenersatzRechtzeitig`** (:175): „Gilt auch für alle anderen Hinweisgeber (Abs 5)“. Abs 5 verlangt, dass sie
   „zulässigerweise einen Verstoß in einer Angelegenheit der Gesetzgebung des Landes melden“; diese Bedingungen fehlen.

## Klasse 3

7. Oö `rueckmeldungEnde` (:133): `bestaetigt` vor dem Eingang wird angenommen. `⟨⟨2026,3,2⟩, false, some ⟨2026,1,5⟩⟩` ergibt
   am 1. 5. 2026 `.nein`. Unmögliche Eingabe abfangen.
8. Stmk § 20 Abs 1 und 2 vor dem 27. 2. 2026 `offen` (:166): § 27 Abs 2 setzt nur das Inhaltsverzeichnis und § 20 **Abs 7**
   neu in Kraft. Das spricht dafür, dass Abs 1 und 2 unverändert sind; die frühere Fassung lesen oder diesen Grund nennen.
9. Krnt § 17 Abs 5 (Abschnitt gilt nicht für spezifische Benachteiligungsverbote anderer Gesetze) fehlt unter ‚Nicht
   modelliert‘; `anspruchRechtzeitig` sagt auch für solche Fälle nach sechs Monaten `.nein`.
10. Stmk anonym (:52): stärkerer Grund ist § 3 Abs 6 (Gesetz gilt für anonyme Meldungen nur für den Schutz), nicht nur § 11 Abs 1.
11. Stmk § 3 (:56) steht nur als ‚Sachlicher Geltungsbereich‘; Abs 5 ist keine Frage des Geltungsbereichs allein (siehe 1).

## Klasse 4

12. `frage_stmk_unwirksamkeit` antwortet ‚Ja‘, gemeint ist nur ‚rechtzeitig‘ (Benachteiligung und Schutz sind nicht geprüft).
13. § 21 Abs 9: Nach Wegfall der Erforderlichkeit **ist** zu löschen; `loeschenZulaessig` gibt nur die Zulässigkeit aus.

## Ohne Fund nachgelesen

Stmk § 14, Krnt § 2 Abs 6 und § 12, Oö § 3 Abs 3: ohne Wirkung auf die gerechneten Ergebnisse (Krnt und Oö haben keine
Funktion zur Haftungs- oder Geheimhaltungsfreiheit).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `geheimhaltungsfreiheit` hat die Eingabe `ausgenommen` (§ 3 Abs 5); Satz `stmk_geheimhaltung_ausnahme`. |
| 2 | `externeRueckmeldungEnde` nimmt in allen drei Modulen `Meldung` und liefert `none` bei anonymer Meldung und vor dem Inkrafttreten. |
| 3, 4 | Befundüberschrift und Satz zur Fassung von K-HSchG § 17 Abs 3 berichtigt. |
| 5 | Die Frage nennt die interne Meldestelle. |
| 6 | Die Bedingungen des § 20 Abs 5 stehen am Schadenersatz als Voraussetzung. |
| 7 | Oö: Eine Bestätigung vor dem Eingang gibt `none` (`ooe_bestaetigt_vor_eingang`). |
| 8 | Die frühere Fassung von § 20 bleibt ungelesen; der Kopf nennt, was § 27 Abs 2 dazu sagt. |
| 9 | § 17 Abs 5 K-HSchG steht am Anspruch und unter den nicht modellierten Stellen. |
| 10, 11 | § 3 Abs 6 und Abs 5 StHSchG im Kopf berichtigt. |
| 12, 13 | Antwort zur Unwirksamkeit eingeschränkt; Docstring zum Löschen nennt die Pflicht. |

Dazu aus der Durchsicht der Lean-Aussagen: Beispiele für die Schwelle der sonstigen Rechtsträger, die externe Rückmeldung (Stmk) und die
Gemeinde mit 10 000 Einwohnern; die Sätze zur Höchststrafe sind als bloße Entfaltung ausgewiesen und stehen nicht mehr in der Modultabelle.
Stellen-Tags sind in allen drei Modulen nachgetragen.
