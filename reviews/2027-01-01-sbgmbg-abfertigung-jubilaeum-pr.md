# Zweites Review: Salzburger MBG, §§ 177a, 191, 192, 200 bis 202 (p0101-8)

Vorgehen: Fragen zuerst nur aus dem Gesetzestext beantwortet (alle Antworten stimmen mit dem Modell überein; Frage zum Zuschuss:
nur ‚kann‘), dann Text, Prosa, Lean verglichen. Kein Build. VwGH-Zitat nicht erneut geprüft (früheres Review: wörtlich).
Die Erledigungen des früheren Reviews sind vorhanden; die zu Fund 14 hat einen neuen Fehler (Fund 2).

## Klasse 1

1. **Kinderzulage ohne kaufmännische Rundung.** `SbgMBG/Zuwendungen.lean:93-106` (`kinderzulageBetrag`).
   Text § 171 Abs 4: „Ergeben sich bei der Ermittlung … einzelner Bestandteile der Bezüge Beträge, die nicht durch 10 Cent teilbar
   sind, sind Restbeträge von weniger als 5 Cent zu vernachlässigen und Restbeträge von 5 Cent und mehr auf volle 10 Cent
   aufzurunden“. Die Kinderzulage ist Bezugsbestandteil (§ 150 Abs 2, § 168b Abs 2). Modell: „der Text rundet nicht“, `none` bei
   3 000,01 €; bei Bemessungswert 3 010,00 € `some 2709` statt 27,10 €. Auch `ausgeschlossen` (Abs 5) vergleicht mit diesem Betrag.
   Fix: auf 10 Cent runden (`(basis * s + 50000) / 100000 * 10`), Docstring, Beispiele mit 300001 und 301000 anpassen.

## Klasse 2

2. **Austritt ohne wichtigen Grund: `offen`, obwohl Abs 4 den Anlass ausschließt.** `SbgMBG/Abfertigung.lean:310-314`.
   Text § 202 Abs 4: „Der Anspruch nach Abs 3 gebührt nicht, wenn im Zeitpunkt des Ausscheidens ein weiteres Dienstverhältnis …
   besteht“, ebenso nur einmal und Vorrang. Der Zweig prüft nur `anlassErfuellt`; mit `weiteresDienstverhaeltnis := true` (oder
   `schonInAnspruchGenommen`, `andererGehtVor`) kommt `.offen` statt `.keine`. Fix: diese drei Felder vor `.offen` prüfen, ein Beispiel.
3. **Jobticket 100 %: Bedingung verkürzt.** `Zuwendungen.lean:336-343`. Text § 191 Abs 4 Z 1: „bei Bediensteten mit Behinderung
   im Sinn von Abs 6 Z 1 100 %“, also nur, wenn die Benützung öffentlicher Verkehrsmittel wegen der Behinderung nicht zumutbar ist.
   Modell und Docstring: „100 % bei Behinderung“. Fix: Eingabe `behinderungUnzumutbar` nennen, Docstring ergänzen.
4. **Jobticket neben Fahrtkostenzuschuss.** Ebenda. Text § 191 Abs 1: „Der Dienstgeber darf für Zeiträume, in denen ein
   Fahrkostenzuschuss bezogen wird, kein Jobticket gewähren.“ `zuschussProzent` kennt den Ausschluss (`jobticket`), `jobticketAnteil`
   nicht den umgekehrten und gibt einen Betrag. Fix: Eingabe `zuschussBezogen`, dann `some 0`.
5. **Kinderzulage der Beamtinnen bei später Meldung.** `Zuwendungen.lean:179-189` (`kinderzulage`), Kopf. Text § 169 Abs 4: „Hat die
   Beamtin oder der Beamte diese Meldung nicht rechtzeitig erstattet, gebührt die Kinderzulage … erst von dem der Meldung
   nächstfolgenden Monatsersten …“. Modell: `gebuehrt` unabhängig von der Meldung; `meldungKinderzulage` hat keine Folge; unter
   ‚Nicht modelliert‘ steht nichts. Fix: mindestens dort nennen (mit § 169 Abs 4) und im Docstring; besser eine Funktion „ab wann“.
6. **§ 202 Abs 6 zweite Variante fehlt.** `Abfertigung.lean:132-155, 218`. Text: „… das Dienstverhältnis entweder kündigt oder mit
   einem im § 253c Abs 2 ASVG genannten verminderten Arbeitszeitausmaß fortsetzt. Der Anspruch … entsteht im letztgenannten Fall mit
   dem Zeitpunkt der Herabsetzung“. `Beendigung` kennt nur die Kündigung, trotz `@key …/abs6`; nicht unter ‚Nicht modelliert‘.
   Fix: eigener Konstruktor (`herabsetzungGleitpension`) oder ausdrücklich als nicht modelliert nennen.

## Klasse 3

7. `Abfertigung.lean:119`: Ereignis vor 2000 gibt immer `.offen`, auch wenn die Frist längst abgelaufen ist (Kind 1999, Austritt
   2027). Fix: `.nein`, wenn `d.jahr` deutlich nach dem Fristende liegt, oder den Grund im Docstring nennen.
8. `Zuwendungen.lean:358-363`: bei `.offen` der Wochenfrist `none`, auch wenn beide Zweige dasselbe Datum ergeben (ungünstige
   Änderung: immer `naechsterErster aenderung`). Fix: gleiche Ergebnisse zusammenführen.
9. § 202 Abs 3 Z 3 und 4: Ob das Kind bei der Annahme oder noch bei der Kündigung unter zwei sein muss, lässt der Satzbau offen;
   das Modell nimmt die Annahme, ‚Lesarten‘ nennt es nicht.
10. `jubilaeum` (Abs 3) gibt 400 % auch nach schon gewährter 40-Jahr-Zuwendung; der Text sagt dazu nichts. Im Docstring nennen.
11. Unter ‚Nicht modelliert‘ fehlen § 219 Abs 5 (einmalige Entschädigung beim Ausscheiden) und § 178 Abs 1 letzter Satz
    (Nebengebühr nur für Zeiträume mit Gehaltsanspruch).

## Erledigung

1. Behoben: `kinderzulageBetrag` rundet nach § 171 Abs 4 auf volle 10 Cent.
2. Behoben: Die Ausschlüsse des § 202 Abs 4 gehen beim Austritt vor, mit Beispiel.
3. Behoben: Eingabe `behinderungUnzumutbar`.
4. Behoben: Eingabe `zuschussBezogen`.
5. Behoben: neue Funktion `kinderzulageAbBeamte` (§ 169 Abs 4).
6. Ausgewiesen („Nicht modelliert“): Herabsetzung der Arbeitszeit nach § 202 Abs 6.
7. Im Docstring benannt. 8. Behoben (gleiche Daten zusammengeführt). 9. Als Lesart benannt. 10., 11. Ausgewiesen.
