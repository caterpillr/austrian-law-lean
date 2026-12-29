# Review: Oö. GemO, Markt und Stadt, Gebietsänderungen, Mandat, Vorstandswahl (§§ 3 bis 30 in Auswahl), 28. 12. 2026

Geprüft: `OoeGO/Name.lean`, `OoeGO/Gemeindegebiet.lean`, `OoeGO/Mandat.lean`, `OoeGO/Vorstandswahl.lean`,
`Fragen/OoeGemeindeMandat.lean` und die Änderung in `OoeGO/Vorstand.lean`. Zuerst wurden Gesetzestext, Fragen ohne Antworten und
Signaturen gelesen und eigene Lösungen samt Grenztagen notiert, dann die Modelle. Die Gegenbeispiele zu den Befunden 1 bis 5 und 8 sind
mit `#eval` nachgerechnet. `tools/zitate.py` über die vier Module: OK. § 29 Abs 1 bis 5 lauten in beiden Fassungen gleich. Stichproben zu
„ohne Wirkung“ (§§ 6, 17, 108): kein weiterer Befund. Rechtsprechung: die Abfragen zu § 26 (VfGH) und § 23 (VwGH) ergeben wieder
0 Treffer, die vier VfGH-Treffer zu ‚Mandatsverlust‘ sind richtig eingeordnet. Kein Mensch hat die rechtliche Richtigkeit geprüft.

Die zehn Antworten in `Fragen` und die Grenztage (4a, 7 Abs 3, 13, 20, 28 Abs 3; d’Hondt 4, 2, 1, 0; ein Sechstel bei 31) stimmen mit
der eigenen Lösung überein. Die Befunde liegen daneben.

## Klasse 1: falsches Ergebnis

1. **`Mandat.weigerung`, erklärte Weigerung ohne Aufforderung.** § 23 Abs 1 Z 6: „wenn es sich ohne triftigen Grund trotz Aufforderung
   durch den Bürgermeister weigert, sein Mandat auszuüben“. `weigerung ⟨2027,1,1⟩ false true false 0 = some .offen`. Die Aufforderung
   ist Tatbestandsmerkmal; ohne sie ist Z 6 nicht erfüllt. Die Lesart im Kopf begründet Offenheit nur für das bloße Fernbleiben.
   Vorschlag: `!aufgefordert` ergibt `.nein`; will man die Lesart beim Fernbleiben behalten, dann nur dort (`erklaert = false`).
2. **`Vorstandswahl.waehlbar`, Übergang des Besetzungsrechts.** § 29 Abs 3: „wobei jedoch nicht nur die der betreffenden Fraktion
   angehörenden Mitglieder des Gemeinderates wählbar sind.“ Nach dem Übergang ist jedes Mitglied wählbar (§ 28 Abs 1: „Soweit
   gesetzlich nichts anderes bestimmt ist“). Die Funktion kennt diesen Weg nicht: `.anders` gibt `some .nein`.
   Vorschlag: Konstruktor `nachUebergang` (§ 29 Abs 3 und 4), der die Fraktionsbindung aufhebt; Abs 2 und 3 bleiben.
3. **`Vorstandswahl.vorschlagGueltig`, gemeinsamer Vorschlag.** § 29 Abs 1 Satz 2: „Im Fall des § 28 Abs. 1 lit. b ist der
   Wahlvorschlag überdies von der absoluten Mehrheit jener Gemeinderatsmitglieder, die der auf Vertretung im Gemeindevorstand nicht
   anspruchsberechtigten Fraktion angehören, zu unterzeichnen.“ Die Funktion hat dafür keine Eingabe und sagt `some .ja`, auch wenn
   niemand aus der zweiten Fraktion unterschrieben hat. Das steht weder im Docstring noch unter „Nicht modelliert“.
   Vorschlag: `zweiteFraktion : Option (List Nat × Nat)` und bei `some` beide Mehrheiten verlangen.
4. **`Gemeindegebiet.anzeige`, Untersagung nach den acht Wochen.** § 13 Abs 2: „Wird die Einrichtung einer Verwaltungsgemeinschaft
   nicht binnen acht Wochen nach Einlangen der Anzeige … untersagt, kann sie ihre Tätigkeit beginnen.“ Liegt die Untersagung sicher
   nach der Frist, steht „nicht binnen acht Wochen untersagt“ fest; `anzeige … (some ⟨2027,3,3⟩)` gibt `offen`
   (auch in `ooe_verwaltungsgemeinschaft_beginnt` so festgeschrieben). Ebenso Abs 3. Vorschlag: Bei `binnenTagen … = .nein` wie ohne
   Untersagung rechnen (`.wirksam`); `.offen` nur, wenn das Fristende selbst offen ist.
5. **`Gemeindegebiet.kosten`, Vereinbarung nach dem Jahr.** § 12 Abs 4: „Kommt eine Vereinbarung zwischen diesen innerhalb eines
   Jahres ab Inkrafttreten der Gebietsänderung nicht zustande, so entscheidet die Landesregierung“. Bei einer sicher verspäteten
   Vereinbarung ist diese Bedingung erfüllt; die Funktion sagt `.offen`. Vorschlag: `.landesregierung`, oder die Gegenlesart (spätere
   Einigung verdrängt die Zuständigkeit) im Kopf unter „Lesarten“ begründen.

## Klasse 2: irreführende Aussage, Name oder Kommentar

6. **`Mandat`, Kopf „Nicht modelliert“:** nennt „§ 30 Abs 5“, den `gemeinderatsmandatBleibt` rechnet. Vorschlag: streichen.
7. **`Vorstandswahl`, Docstring des Beispiels zu § 26:** „(5, 3, 1, 0 bzw. nach d'Hondt 4, 2, 1, 0)“. 5, 3, 1, 0 sind neun Sitze und
   nirgends gerechnet. Vorschlag: „(4, 2, 1, 0)“.
8. **`Vorstandswahl.vizebuergermeister` rechnet unzulässige Zahlen.** § 24 Abs 2: „in Gemeinden mit 31 oder 37
   Gemeinderatsmitgliedern muß die Anzahl der Vizebürgermeister zumindest zwei betragen.“ Die Funktion gibt für 31 Mandate und einen
   Vizebürgermeister `⟨[1,0],0⟩`, das Beispiel zeigt genau diesen Fall. Ebenso bei 13 Mandaten drei Vizebürgermeister (Vorstand
   drei samt Bürgermeister). Vorschlag: `Vorstand.vizebuergermeisterZulaessig` vorschalten (`some none`) oder die Zulässigkeit im
   Docstring als Voraussetzung nennen und das Beispiel auf 25 Mandate stellen.
9. **`Mandat.weigerung`, Parameter `erklaert`.** „als Weigerung … gilt ein dreimaliges … Fernbleiben“ ist eine Fiktion, keine
   abschließende Aufzählung; auch schlüssiges Verhalten kann Weigerung sein. Der Docstring („ausdrücklich verweigert“) verengt, und
   `true false false 0` gibt dann `.nein`. Vorschlag: Parameter `verweigert` (ausdrücklich oder sonst, Wertung als Eingabe).

## Klasse 3: kleinere Unschärfen

10. **`frage_marktgemeinde`:** „hier 17 Stimmen“ gilt nur, wenn alle 25 anwesend sind. Ergänzen: „bei 25 Anwesenden“.
11. **`frage_vereinigung`:** Einen Gemeinderat mit 30 Mitgliedern gibt es nach § 18 Abs 1 nicht; „20 von 30 Anwesenden“ schreiben.
12. **`frage_gemeinderatsgroesse`:** „bei der Wahl 2027 2.400 Einwohnerinnen“; maßgeblich ist nach § 18 Abs 2 der Stichtag
    31. Oktober des zweitvorangegangenen Jahres. In der Frage so formulieren.
13. **`Gemeindegebiet.anzeige` und `Name.wappen`:** `untersagung` ist als „Tag des Bescheides“ bzw. „untersagt hat“ beschrieben;
    untersagt ist erst mit Erlassung, also Zustellung. So benennen.
14. **`Gemeindegebiet.weg`:** „aneinander grenzende“ (§ 8), „angrenzende“ (§§ 9a, 10) und „übereinstimmende“ Beschlüsse sind weder
    Eingabe noch als nicht modelliert genannt. In „Lesarten“ als Voraussetzung nennen.

Hinweis zur Integration (kein Befund am Inhalt): `AustrianLawLean.lean` führt die neuen Module in diesem Stand noch nicht
(`tools/module_erzeugen.py`).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Mandat.weigerung`: Verweigerung ohne Aufforderung gibt `.nein`; offen nur beim dreimaligen Fernbleiben ohne Aufforderung. |
| 2 | `Vorstandswahl.Weg.nachUebergang` ohne Fraktionsbindung, mit Beispielen. |
| 3 | `Vorstandswahl.vorschlagGueltig` verlangt im Fall des § 28 Abs 1 lit b beide Mehrheiten (Eingabe `zweite`). |
| 4 | `Gemeindegebiet.anzeige`: Untersagung sicher nach der Frist gibt `.wirksam`. |
| 5 | `Gemeindegebiet.kosten`: verspätete Vereinbarung gibt `.landesregierung`. |
| 6 | Kopf von `Mandat` berichtigt. |
| 7 | Docstring zum Beispiel des § 26 berichtigt. |
| 8 | `vizebuergermeister` gibt bei einem Vizebürgermeister und 31 oder 37 Mandaten keine Verteilung; die Zulässigkeit im Übrigen ist als Voraussetzung genannt. |
| 9 | Parameter in `verweigert` umbenannt, schlüssige Verweigerung genannt. |
| 10 bis 12 | Fragen umformuliert. |
| 13 | Tag der Erlassung (Zustellung) benannt. Bei `Name.wappen` bleibt die späte Untersagung bewusst `offen` (§ 4a Abs 3 Z 3). |
| 14 | Nachbarschaft und Übereinstimmung als Voraussetzung im Kopf genannt. |
