# Review: Berufsrecht Sanitäter und Kardiotechniker (SanG, KTG), 28. 12. 2026

Unabhängige Prüfung von `SanG/{Berufsberechtigung,Ausbildung,Strafen}`, `KardioG/{Berufsberechtigung,Ausbildung}` und
`Fragen/Gesundheitsberufe` gegen die lokalen RIS-Texte. Nicht gebaut, Rechtsprechung nicht abgefragt. Ergebnis: Fehler der Klassen 1 und 2 vorhanden.

## Klasse 1: falsche Aussage oder falsches Ergebnis

1. **`SanG/Berufsberechtigung`: `toleranzEnde`, `toleranzEingehalten`, `frage_toleranz_sanitaeter`, `toleranz_grenze`.** § 15 Abs 2: „kann – ohne Wirkung für
   den Lauf der Frist der Berufs- bzw. Tätigkeitsberechtigung – auch in der Zeit bis zum Ablauf des zwölften auf den Stichtag folgenden Kalendermonats erbracht werden“.
   Die Frist läuft ab dem ersten Stichtag „jeweils zwei Jahre“. Das Modell hängt die Toleranzfrist an diesen ersten Stichtag, sie endet also mitten in der laufenden Frist:
   Erlangung 20. 12. 2026, Nachweis 1. 2. 2028 ergibt `false`, obwohl die Berechtigung noch bis etwa Ende 2028 läuft. „auch“ und „ohne Wirkung für den Lauf der Frist“
   verlangen eine Nachfrist nach Ablauf; gemeint ist der Stichtag, an dem die nächste Periode beginnt (1. 1. 2029, Nachfrist bis 31. 1. 2030 nach der Zählung des Moduls).
2. **`SanG/Ausbildung`: `monateZaehlung`, `imRahmen`.** § 29 Abs 2: „innerhalb von längstens 24 Monaten“. Angeschnittene Monate zählen an beiden Enden voll:
   15. 1. 2027 bis 14. 1. 2029 (genau 24 Monate) und 31. 1. 2027 bis 1. 1. 2029 (rund 23 Monate) ergeben 25, also `false`. Ebenso bei Abs 1 und 3.
3. **`KardioG/Berufsberechtigung.ausschlussgrundAbs2`.** § 9 Abs 2 Z 1: „wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen“. Der Vorsatz ist
   weder Eingabe noch genannte Annahme. Eine Verurteilung wegen Fahrlässigkeit zu mehr als einem Jahr kann im Modell `ja` ergeben.
4. **`KardioG/Berufsberechtigung`, Befunde, zweiter Punkt.** „solange die Verurteilung nicht getilgt ist“. Der Befund sagt, eine getilgte Verurteilung „hindert den
   Ausschlussgrund nicht mehr“. Das heißt das Gegenteil von `getilgt_kein_ausschluss`; gemeint ist „begründet den Ausschlussgrund nicht mehr“.
5. **`Fragen.frage_strafe_sanitaeter`.** § 53 Abs 3: „eine schwer wiegende Gefahr für das Leben, die Gesundheit oder die körperliche Sicherheit einer anderen Person
   entstanden ist“. Die Frage setzt nur „niemand schwer verletzt“ voraus. Auch ohne Verletzung kann die Gefahr bestehen (dann 40 000 Euro); das „Nein“ ist so falsch.
6. **`Fragen.frage_vertrauen_kardio`.** § 9 Abs 1 Z 2: „erforderliche gesundheitliche Eignung und Vertrauenswürdigkeit besitzen“. Gefragt ist, ob die Strafe „die
   Berufsausübung“ ausschließt, geantwortet „Nein“. Bewiesen ist nur, dass der Fall des Abs 2 nicht vorliegt (das sagt der Befund des Moduls selbst).

## Klasse 2: unbelegte Behauptung

7. **`ausschlussgrund_braucht_befuerchtung`.** Der Befund sagt, ohne Z 2 komme der Ausschlussgrund nicht zustande. Der Satz beweist nur `≠ .ja`; `.offen` bliebe möglich. `= .nein` wäre beweisbar.

## Klasse 3: fehlende Lesart oder Grenze

8. **`toleranzEingehalten`, Fristende.** Der Text schweigt zu Samstag, Sonntag und Feiertag. Der Kopf nennt das offen, die Funktion liefert nach dem 30. 4. 2028
   (Sonntag, 1. 5. Feiertag) trotzdem `false` statt eines offenen Ergebnisses (AGENTS.md: Ende zwischen zwei Tagen).
9. **`toleranzEnde`, Zählung.** „des zwölften auf den Stichtag folgenden Kalendermonats“: Ist der Stichtag ein Monatserster, kann dessen Monat als erster zählen
   (Ende 31. 12. statt 31. 1.). Diese Gegenlesart fehlt. Auch ein Nachweis von vor der Erlangung (etwa im Jahr 2000) gilt als rechtzeitig.
10. **`SanG/Ausbildung`.** Liegt `ende` vor `beginn`, ist die Zahl 0 und das Ergebnis `true`. Dass „längstens“ auch für die Ausbildung „in einem“ gilt und nicht nur für die
    „aufgeteilt[e]“, ist eine nicht genannte Lesart.
11. **`mehrAlsEinJahr`.** „zu einer mehr als einjährigen Freiheitsstrafe verurteilt“ meint das ausgesprochene Strafausmaß. Die Eingabe sind Beginn- und Endtag (also eher
    der Vollzug), samt Schalttagsregel. Eingabe in Monaten oder Jahren, oder die Annahme nennen (`von`/`bis` = ausgesprochene Dauer, kein Vollzug).
12. **`anerkennbarVorInkraft`, `frage_anerkennung_kardio`.** § 35 Abs 1: „im Inland zurückgelegte Ausbildung … beziehungsweise Tätigkeit als Kardiotechniker“. Die Tätigkeit
    fehlt in Funktion, Befund und „Nicht modelliert“; Inland und „vor dem Inkrafttreten“ sind keine Eingaben. Bei 17 Monaten Ausbildung bleibt die Tätigkeit ungeprüft.
13. **`SanG/Strafen.hoechstbetrag`.** § 53 Abs 2: „Wer, ohne hiezu berechtigt zu sein“. `.heranziehenDurchUnberechtigten` mit `zieherUnberechtigt := false` ist
    widersprüchlich und liefert trotzdem 20 000.
14. **`SanG/Berufsberechtigung`, abweichende Stichtage.** § 55 Abs 3: „ist der Stichtag abweichend von § 15 der Tag des In-Kraft-Tretens dieses Bundesgesetzes“. Er fehlt
    in Lesarten und „Nicht modelliert“ (nur § 54 Abs 2 steht dort). `stichtag` gilt für diese Personen nicht. Die Tabelle 1 im Prüfblatt endet zudem bei § 56.

## Klasse 4: Wortlaut

15. Die Köpfe sagen „Rechtsprechung: Nicht abgefragt“ (bei `Berufsberechtigung` „noch ausständig“), das Prüfblatt nennt Abfragen mit 0 Treffern. Unverständlich sind
    „Endet die Toleranzfrist am letzten Tag dieses Monats“ (Lesarten) und „Der Bereich ist eine Eingabe der Auslegung, keine Berechnung“ (`Strafen`, Befunde).

Ohne Beanstandung: Stichtag (Lesart „strikt später“ genannt), Höchstdauern 30/24/6, Beträge des § 53, Abs 3 nur für Abs 1 und 2, „bereits zweimal“, § 20 Teilzeit `none`.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Offen, nicht entschieden: der Wortlaut „jeweils“ lässt zwei Lesarten zu. Das Modell rechnet die Nachfrist ab dem Stichtag der ersten Periode; das ist als Lesart im Kopf von `SanG/Berufsberechtigung` benannt, mit dem Beispiel 1. 2. 2028 (`nein`) und der Gegenlesart. Im PR als offener Punkt. |
| 2 | Widerlegt: `SanG/Ausbildung`, 15. 1. 2027 bis 14. 1. 2029 ist `true` (Beispiel im Modul), 31. 1. 2027 bis 1. 1. 2029 ist `true` (Rechnung `plusMonate` mit Vortag). Die Monatsgrenze gilt als Tagesgrenze; Beispiele kompilieren. |
| 3 | Behoben: `KardioG/Berufsberechtigung`, `vorsaetzlich` ist eine eigene Eingabe; fahrlässige Tat ergibt `nein` (Beispiel). |
| 4 | Behoben: Befund sagt „begründet keinen Ausschlussgrund nach Abs 2 mehr“. |
| 5 | Behoben: `Fragen/GesundheitsberufeSanKardio`, Frage nennt „keine schwer wiegende Gefahr“ als Voraussetzung. |
| 6 | Behoben: Antwort nennt die Grenzen (Eignung, Eintragung nicht geprüft). |
| 7 | Behoben: `ausschlussgrund_braucht_befuerchtung` beweist `= .nein`. |
| 8 | Behoben: `toleranzRechtzeitig` nutzt `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung` (ja, offen, nein; Beispiel 30. 4. bis 3. 5. 2028). |
| 9 | Teilweise: Gegenlesart des Stichtagsmonats steht im Modul; Nachweis vor der Erlangung ist als Lesart benannt. |
| 10 | Behoben: `imRahmen` verlangt `beginn ≤ ende`. |
| 11 | Behoben: `mehrAlsEinJahr` nennt das ausgesprochene Strafausmaß, nicht den Vollzug. |
| 12 | Teilweise: Tätigkeit (§ 35 Abs 1 zweite Alternative), Inland und Zeitpunkt stehen unter „Nicht modelliert“; die Funktion nimmt nur die Monatszahl. Im PR als offener Punkt. |
| 13 | Behoben: `hoechstbetrag` liefert bei Abs 2 ohne unberechtigten Heranziehenden `none` (Beispiel). |
| 14 | Behoben: § 55 Abs 3 steht unter „Nicht modelliert“, `stichtag` gilt für diese Personen nicht. |
| 15 | Behoben: Befunde und Lesarten neu formuliert; Rechtsprechung: Abfragen mit 0 Treffern sind benannt. |

Nachtrag (zeit im Gate): Geltungsbeginn je Modul als Funktion mit Datum. SanG § 64 Abs 1 (Inkrafttreten 1. Juli 2002): `SanG.Ausbildung.imRahmenAb`, `SanG.Strafen.hoechstbetragAb`. KTG § 36 Abs 1 (Inkrafttreten 1. Jänner 1999): `KardioG.Berufsberechtigung.ausschlussgrundAbs2Ab`. `KardioG.Ausbildung.anerkennbarVorInkraft` nimmt Beginn und Ende statt einer Monatszahl (volle Kalendermonate, Lesart).

Ergebnis Gate: siehe PR.md.
