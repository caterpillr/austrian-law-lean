# Review Prostitutionsgesetze der Länder: zweiter Durchgang vor dem PR

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 25. Dezember 2026. Geprüft: Verfahrensmodule für OÖ, Kärnten, NÖ, Steiermark und Wien, die geänderten Querschnitte,
`LandesProstitution/Gemeinsam.lean`, `Fragen/ProstitutionVerfahren.lean`, die Zeile in `CORRECTIONS.md`. Grundlage sind die
gespeicherten Gesetzestexte und Rechtssätze. Nichts gebaut, nichts geändert, keine RIS-Abfrage. Die Korrekturen aus dem ersten
Review (`reviews/2026-12-25-prostitutionsgesetze-vertiefung.md`) wurden mitgelesen.

**Urteil: noch nicht reif.** Befund 1 gibt ein falsches Rechtsergebnis, Befunde 2 bis 5 sind Widersprüche oder zu weite
Aussagen.

## Klasse 1: falsches Rechtsergebnis

1. **`AustrianLawLean/StmkProstG/Verfahren.lean:153` (`verlaesslich`), Beispiel Zeile 160.**
   § 6 Z 3: „verläßlich sind; Verläßlichkeit ist jedenfalls dann nicht gegeben, wenn …“. Die lit a bis c sind hinreichende
   Gründe der Unverlässlichkeit, nicht abschließende. Ohne sie antwortet das Modell `some .ja`. Das ist der Umkehrschluss, den
   AGENTS.md 3.2 verbietet; das oberösterreichische Modul (`verlaesslichkeitOoe`) gibt im gleichen Fall `offen`.
   Vorschlag: Ohne feststehenden Grund `offen` (etwa eine eigene Wertung ‚verlässlich im Übrigen‘ mit Voreinstellung `.offen`,
   verknüpft mit `Wertung.und`), Beispiele und `frage_stmk_alte_strafen` nachziehen.

## Klasse 2: Widerspruch oder zu weit

2. **`AustrianLawLean/WrProstG/Verfahren.lean:57` und `AustrianLawLean/Fragen/ProstitutionVerfahren.lean:49`, kann statt muss.**
   § 17 Abs 8 Satz 4: „so sind sie für die ursprüngliche Verwaltungsübertretung mit einer Geldstrafe bis 200 Euro … zu
   bestrafen.“ Befund und Antwort sagen „kann … bestraft werden“. Die Strafe ist zwingend, offen ist nur die Höhe.
   Vorschlag: „ist mit Geldstrafe bis 200 Euro zu bestrafen“. Der Satz ist erst mit der Erledigung des ersten Reviews
   (Befund 12) in die Antwort gekommen.
3. **`AustrianLawLean/KtnProstG/Verfahren.lean:144` und `:149` (`pruefungLitB`, `pruefungLitH`), offene Lesart im Code entschieden.**
   § 11: Lit b und h sind nicht zu prüfen, „wenn die sachlichen Voraussetzungen des § 7 lit. b und h im Zeitpunkt der
   erstmaligen Erteilung … vorgelegen sind“. Der Wortlaut lässt sich so lesen, dass **beide** vorgelegen sein müssen. Das
   Modell trennt: Lag lit b vor und lit h nicht, entfällt die Prüfung von lit b. Die Lesart ist nirgends genannt.
   Vorschlag: Beide Eingaben in jede Funktion; lag genau eine der Voraussetzungen vor, für die andere, vorhandene `offen`
   (bei Altbewilligungen Art II Abs 2 lit b mitführen), oder die trennende Lesart im Doc-Kommentar nennen und mit einem Satz
   zeigen.
4. **Alte Querschnittstexte widersprechen den neuen Modulen.**
   - `AustrianLawLean/WrProstG/Querschnitt.lean:56`: „Das Modell bildet die Schließung nicht ab“. `WrProstG/Verfahren.lean` bildet
     sie ab. Zeile 58 sagt außerdem, zu § 17 gebe es keinen Rechtssatz; das neue Modul nennt 12 (keinen zu Abs 7 bis 9a).
   - `AustrianLawLean/NOeProstG/Querschnitt.lean:43`: „kein Rechtssatz zu § 3, § 4 oder § 6“. Das neue Modul führt Ro 2014/03/0071
     (§ 4) und 2007/09/0203 (§§ 4, 6 Z 2); die Abfrage zu § 6 ergab auch Rechtssätze zu § 3 iVm § 6.
   - `AustrianLawLean/StmkProstG/Querschnitt.lean:46`: „Zur Abstandsregel des § 7 Z 1 … kein Rechtssatz“. VwGH 2006/09/0050 nennt
     § 7 Z 1 in den Normen und betrifft den Blickkontakt.
   Vorschlag: die drei Absätze berichtigen.
5. **`AustrianLawLean/KtnProstG/Querschnitt.lean:89`: „§ 17 Abs 1 bis 5: `KtnProstG.Verfahren`“.** § 17 Abs 3 („… dürfen bis zu
   einer Erteilung einer Bewilligung nach diesem Gesetz nicht weiterbetrieben werden“) und Abs 5 kommen dort nicht vor, auch
   nicht unter ‚Nicht modelliert‘. Vorschlag: „§ 17 Abs 1, 2 Satz 1 und 4“ und Abs 2 Satz 2 und 3, Abs 3 und 5 als nicht
   modelliert führen (oder Abs 3 modellieren).

## Klasse 3: fehlende Prüfung

6. **`AustrianLawLean/WrProstG/Verfahren.lean:135` (`keineStrafe`, `verfahrenBisher`).** § 17 Abs 8: „noch nicht … durch die
   Landespolizeidirektion Wien ein Verwaltungsstrafverfahren eingeleitet worden ist“. Doc-Kommentar, Befund und Frage lassen
   „durch die Landespolizeidirektion Wien“ weg; wer ein Verfahren einer anderen Behörde als `true` eingibt, erhält
   `some false`. Vorschlag: die Behörde in Doc-Kommentar, Befund und Antwort nennen.
7. **`AustrianLawLean/OoeProstG/Verfahren.lean:199` und `AustrianLawLean/KtnProstG/Verfahren.lean:130`
   (`pruefungUeberfaellig`), Fristende am freien Tag.** Oö § 15 Abs 2 „mindestens jedoch alle zwei Jahre“, K-PRG § 10 Abs 1
   „höchstens einem Jahr“. Am Ende hängt eine Handlung der Behörde, die Ausnahme für bloßen Zeitablauf (AGENTS.md 3.2) passt
   also nicht. Beispiel: letzte Prüfung 9. 5. 2024, zwei Jahre enden Samstag, 9. 5. 2026; am Montag, 11. 5., meldet OÖ
   `some true`. Das Kärntner Modul nennt die Frage gar nicht. Vorschlag: zwischen rechnerischem und verschobenem Ende `offen`
   (`Wertung`, `bisFristende`).
8. **`AustrianLawLean/StmkProstG/Verfahren.lean:168` (`entziehung`).** § 8 Abs 2: „… persönlichen Voraussetzungen … für ihre
   Erteilung weggefallen ist“. Das Modell prüft nur, ob sie jetzt fehlt. Für die sachlichen folgt es VwGH 2006/09/0050 (was
   nie bestand, fällt nicht weg), für die persönlichen nicht: eine von Anfang an fehlende Voraussetzung gibt `ja`.
   Vorschlag: auch hier `beiErteilung` als Eingabe und im nie bestandenen Fall `offen` (Analogie benannt).
9. **`AustrianLawLean/Fragen/ProstitutionVerfahren.lean:65` (`frage_ktn_widerruf`).** Die Antwort sagt „das Bordell ist zu
   schließen“; der Satz beweist nur `widerrufen … = some false`. Vorschlag: `schliessen … = some true` als zweiten Teil
   aufnehmen.
10. **§ 5 Abs 4 Stmk. ProstG fehlt stillschweigend.** „in Abständen von längstens drei Jahren … zu überprüfen“ ist für die
    Steiermark weder modelliert noch als nicht modelliert genannt (OÖ und Kärnten rechnen die Entsprechung). Vorschlag: unter
    ‚Nicht modelliert‘ führen oder modellieren.

## Klasse 4: Text und kleinere Unschärfen

11. `KtnProstG/Verfahren.lean:57`: „der Betrieb darf trotzdem nicht laufen (`widerruf_nur_lit_e`)“. Der Satz beweist das nicht;
    § 10 Abs 1 Satz 3 ist weder zitiert noch modelliert und fehlt unter ‚Nicht modelliert‘ (Zeile 63 nennt Satz 4 und 5).
    Zeile 63 bezeichnet § 10 Abs 2 nur als Zustellfiktion; die Zwei-Wochen-Frist steht in `KtnProstG.bescheidInFrist`, darauf
    verweisen.
12. `WrProstG/Verfahren.lean:63`: ‚Nicht modelliert‘ nennt „§ 17 Abs 9 bis 12“, was das modellierte Abs 9a einschließt; die
    Modultabelle (Zeile 70) nennt „Abs 7 bis 9a“, was das nicht modellierte Abs 9 einschließt. Zeile 55: „beim ersten Mal“ ist
    weiter als „noch kein Verfahren eingeleitet“.
13. `NOeProstG/Verfahren.lean:38`: Eine Abfrage unter ‚§6‘ sagt nichts darüber, ob es Rechtssätze zu § 9 gibt.
14. `widerruf_nur_lit_e`, `entziehung_nur_persoenlich`, `nie_bestanden_kein_wegfall` entfalten nur Definitionen; sie sind nicht
    als ausgewiesen gekennzeichnet, die ersten zwei stehen in der Modultabelle. `entziehung_nur_persoenlich` sagt nichts über
    sachliche Voraussetzungen, anders als der Name.
15. `OoeProstG/Verfahren.lean:109` (`erloschen`): Die Eingabe ist nur die **laufende** Unterbrechung; eine beendete von mehr
    als sechs Monaten gibt `nein`. Im Doc-Kommentar sagen.
16. `OoeProstG/Verfahren.lean:97` (`abmeldungNoetig`): dass eine vorübergehende Abwesenheit über zwei Wochen als Beendigung zu
    melden ist, ist ein Schluss aus der Ausnahme; als Lesart nennen. Zeile 160 (`schliessung`): „Im § 6 Abs. 1 Z 1 genannte
    nachträglich entstandene Einrichtungen bilden keinen Schließungsgrund“ steht ohne Beschränkung auf Z 4; dass ein versäumter
    Auftrag (Z 2) trotzdem `muss` gibt, als Lesart nennen.
17. `Fragen/ProstitutionVerfahren.lean:84` (`frage_noe_gericht`): Antwort „Nein“, bewiesen ist nur `none`, das auch „vor 2021“
    bedeutet. `NOeProstG.Verfahren` könnte dafür einen eigenen Ausgang geben.
18. `StmkProstG/Verfahren.lean:63`: § 18 Abs 6 nennt zum 1. 1. 2014 bei § 11 nur Abs 4. So schreiben.

## Erledigung

| Nr. | Ergebnis |
|---|---|
| 1 | Behoben: `verlaesslich` hat die eigene Eingabe `sonstVerlaesslich`; ohne feststehenden Grund nie von selbst `ja`. Beispiele und Frage nachgezogen. |
| 2 | Behoben: „ist mit Geldstrafe bis 200 Euro zu bestrafen“ in Befund und Antwort. |
| 3 | Behoben: `pruefungLitB` und `pruefungLitH` nehmen beide Voraussetzungen; lag nur eine vor, ist die Antwort für sie `offen`. |
| 4 | Behoben: die drei Absätze der Querschnittsmodule berichtigt. |
| 5 | Behoben: Verweis eingeschränkt, § 17 Abs 2 Satz 2 und 3, Abs 3 und 5 als nicht modelliert geführt. |
| 6 | Behoben: Landespolizeidirektion Wien in Doc-Kommentar, Befund und Antwort genannt. |
| 7 | Behoben: `pruefungUeberfaellig` (OÖ, Kärnten) gibt zwischen rechnerischem und verschobenem Ende `offen`. |
| 8 | Behoben: `entziehung` fragt, ob die Voraussetzung bei der Erteilung vorlag; lag sie nie vor, `offen` (Analogie benannt). |
| 9 | Behoben: die Frage beweist auch `schliessen … = some true`. |
| 10 | Behoben: § 5 Abs 4 Stmk. ProstG unter ‚Nicht modelliert‘. |
| 11 bis 13 | Behoben (Texte; § 10 Abs 1 Satz 3 unter ‚Nicht modelliert‘). |
| 14 | Behoben: entfaltende Sätze als ausgewiesen gekennzeichnet und aus der Modultabelle genommen; `entziehung_nur_persoenlich` heißt `entziehung_wegfall`. |
| 15, 16 | Behoben: Beschränkungen und Lesarten in den Doc-Kommentaren. |
| 17 | Behoben: neuer Ausgang `uebertretungVor` in `NOeProstG.Verfahren`, die Frage beweist ihn. |
| 18 | Nicht geändert: Die Angabe im Kopf betrifft die Fassung des § 11 insgesamt und behauptet nichts über die anderen Absätze. |
