# Zweites Review: Vorarlberger Fischereigesetz, Erlaubnis, Bewirtschaftung, Aufseher, Verfahren

Unabhängige Gegenprüfung am 28. Dezember 2026 nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst Gesetzestext, Fragen und
Signaturen gelesen und eigene Antworten samt Grenztagen gebildet, dann den Diff verglichen, zuletzt das erste Review. Quellen:
gespeicherte RIS-Seiten (keine neue Abfrage). Nicht gebaut; die genannten Ergebnisse folgen aus den Definitionen und den Beispielen
im Code. Klassen nach dem Skill: 1 verdrehte Ungleichung oder Rundung, 2 direkter Widerspruch, 3 überzogene Aussage oder fehlender
Teil, 4 kleinere Unschärfe.

**Ergebnis:** Kein Fund der Klassen 1 und 2. Sechs Funde der Klasse 3, sechs der Klasse 4.

## Funde

### Klasse 3

1. **`site/befunde.md`, Eintrag ‚Fischen in Vorarlberg‘.** ‚darf fremden Grund betreten, …, aber nicht befahren‘ ist ein „nein“ aus
   Schweigen. § 23 Abs 2 gibt nur ein Recht zum Betreten; ein anderer Titel (Zustimmung) bleibt möglich, und
   `Erlaubnis.inanspruchnahme` gibt dafür ausdrücklich `none`. Außerdem heißt es im Gesetz nicht ‚öffentlicher Weg‘, sondern
   „auf einem jedermann zugänglichen Weg“, und der unzumutbar lange Umweg fehlt. Vorschlag: ‚§ 23 gibt das Recht zum Betreten, wenn
   das Gewässer auf einem jedermann zugänglichen Weg nicht oder nur auf unzumutbar langem Umweg erreichbar ist, kein Recht zum
   Befahren‘.
2. **`site/meldepflichten.md`, neue Zeile zu § 23 Abs 3, und `Fragen.FischereiVorarlberg.frage_eingezaeunte_wiese`.** Beide lassen
   § 23 Abs 4 weg: Verweigert der Eigentümer nach der Verständigung, entscheidet die Behörde mit Bescheid
   (`Erlaubnis.beiVerweigerung ja none = offen`). Die Frage antwortet ‚mit Verständigung ja‘. Die Zeile nennt als weitere
   Voraussetzung nur ‚für das Fischen nötig und schonend‘; die Kernvoraussetzung des Abs 2 (kein jedermann zugänglicher Weg oder nur
   ein unzumutbar langer Umweg) und das notwendige Ausmaß fehlen. Vorschlag: beides in Zeile und Antwort nennen. Der Satz
   `Meldepflichten.Uebersicht.fischen_verstaendigung_vbg` selbst stimmt (er setzt die übrigen Voraussetzungen über `musterLage`).
3. **Notwendige Bedingung als sicheres Ja: `Bewirtschaftung.aenderungWirksamAm`, `Bewirtschaftung.anlageBetreibbar`,
   `Fragen…frage_revieraenderung_bei_pacht`.** § 7 Abs 4 (‚erst nach Beendigung‘) und § 19 Abs 1 („dürfen nur betrieben werden,
   wenn“) nennen Schranken. Die Funktionen geben `some ja`, die Docstrings fragen ‚Darf … wirksam werden?‘ und ‚Darf die Anlage
   betrieben werden?‘, die Frage antwortet ‚ab 1. April 2030 ja‘. Ob die Änderung nach § 7 Abs 1 oder 2 überhaupt zu verfügen ist
   und ob die Anlage andere Bewilligungen braucht, ist nicht geprüft. Vorschlag: in Docstrings und Antwort sagen, dass `ja` nur
   heißt ‚§ 7 Abs 4 bzw. § 19 Abs 1 steht nicht entgegen‘. Dasselbe gilt schwächer für `Erlaubnis.fischfangGedeckt` (nur § 12 Abs 1;
   Hochgebirgssee, § 18, bleibt außen).
4. **`Verfahren.erlischtVorzeitig` (§ 29 Abs 5).** Für den Vorsitz und den Naturschutzanwalt (Index 0 und 3) ergibt sich bei Tod oder
   Verzicht `false`, ebenso für jeden Index außerhalb der Liste; das Beispiel `erlischtVorzeitig 0 .tod = false` legt das fest. Abs 5
   sagt über lit a und d nichts, er behauptet nicht, dass diese Mitgliedschaft fortbesteht. Vorschlag: Ergebnistyp `Option Bool`,
   `none` außerhalb von lit b, c, e und f.
5. **`Erlaubnis.altausweisGiltAlsNachweis`, `frage_alter_ausweis` (§ 32b Abs 2, § 14 Abs 4).** Ein mit Bescheid entzogener Ausweis
   ergibt `some true`; der Entzug ist keine Eingabe. Gegenbeispiel: 2018 ausgestellt, Eignung nachgewiesen, nicht abgelaufen, 2024
   entzogen. § 32b sagt dazu nichts. Vorschlag: Eingabe `entzogen`, dann `none`; in der Frage ‚nicht entzogen‘ nennen.
6. **`Bewirtschaftung.nachhaltig` (§ 17 Abs 1).** `nachhaltig ja nein ja = ja`: Entspricht der Bestand, gilt die Pflicht als erfüllt,
   auch wenn besondere Verhältnisse Maßnahmen erfordern. Satz 1 nennt die Pflicht zur nachhaltigen Bewirtschaftung und den
   Bestand als ihr Ziel („sodass“); dass der passende Bestand allein genügt, ist eine Lesart, die nirgends genannt ist (‚Lesarten‘
   behandelt nur die Nichtausübung). Vorschlag: unter ‚Lesarten‘ nennen oder in diesem Fall `offen`.

### Klasse 4

7. **`@key` weiter als das Modell.** `Verfahren.altBescheidAnfechtbar` trägt `p32a` (ganzer Paragraph), Satz 2 ‚keine aufschiebende
   Wirkung‘ und Satz 3 (Akteneinsicht) fehlen. `p29a/abs2` deckt nicht den Hinweis auf die Stellungnahme (Satz 2). `p28/abs3`
   steht an `auskunftRechtzeitig`, modelliert ist nur Satz 3. `p19/abs2` steht an `unterweisungNoetig`, modelliert ist nur die
   Unterweisung (Abs 2 Satz 1, Tierschutz, ist nur Teil der Eingabe `abs2Erfuellt` in `anlageMassnahmen`). Vorschlag: auf Sätze
   einschränken und den Rest mit `@nicht-modelliert` führen.
8. **`Verfahren.beschwerdeberechtigt` (§ 29b Abs 1).** Dass sich die Fassung nach dem Tag des Bescheids richtet (nicht nach dem Tag
   der Beschwerde), ist eine Lesart: Ein Bescheid vom 10. Juli 2025, dessen Frist nach dem 16. Juli läuft, wird nach altem Text
   beurteilt. Eine Übergangsbestimmung zu LGBl Nr 37/2025 enthält das Gesetz nicht. Vorschlag: unter ‚Lesarten‘ nennen.
9. **`Erlaubnis.kostenersatzZulaessig` (§ 14 Abs 2).** Ohne Stichtag und ohne Jahresbindung: `kostenersatzZulaessig 2001 [] =
   some false` liest sich wie eine heutige Antwort, obwohl der Betrag seit 2018 indexiert ist und für 2026 neun Änderungen zu
   übergeben sind. Vorschlag: Jahr als Eingabe und bei falscher Listenlänge `none`, oder im Docstring sagen, für welches Jahr die
   Liste gilt.
10. **`Verfahren.beirat_neun`.** Der Satz zählt nur Listeneinträge (AGENTS.md 3.2: kein Rechtssatz). Vorschlag: als `example`
    führen.
11. **§ 4 (Fischereirecht).** In keinem Modulkopf unter ‚Nicht modelliert‘ genannt. Abs 3 (Erwerb nur durch Eintragung ins
    Grundbuch) ist eine Regel mit Rechtsfolge. Vorschlag: eine Zeile mit Grund im Kopf von `Bewirtschaftung`.
12. **`site/befunde.md` und Antworten allgemein.** ‚vor der eingezäunten Wiese muss man sich melden‘ gilt für die Inanspruchnahme
    nach § 23, nicht etwa für Aufseher (§ 22 Abs 3 lit a); im Zusammenhang verständlich, ‚wer fischen will‘ genügt als Zusatz.

## Geprüft ohne Fund

* **Grenztage:** 1. Jänner 2026 (§ 34 Abs 1: nur § 12 Abs 1, 5 und § 34 rückwirkend); 19. und 20. Februar 2026 (Abs 2 bis 4 erst ab
  20., §§ 14, 21, 22, 27 entsprechend); 4. September 2019 (§§ 15, 19, 21, 28; § 32a: sechs Wochen bis Mittwoch, 16. Oktober 2019);
  1. Juli 2022 (§ 33 Abs 2 und 3); 15. und 16. Juli 2025 (§ 29b, Vorfassung verlangt bei beiden literae eine FFH-Art).
* **Fristen:** Zustellfiktion 1. + 14 Tage, Beschwerde bis Montag, 13. Juli 2026; § 28 Abs 3 am freien Tag zwischen beiden Enden
  `offen`; § 29a Abs 2 am Grenztag `offen`; § 7 Abs 4 am letzten Pachttag `offen`.
* **Vorfassungen:** § 16 (2017 bis 2019), § 23 (2001 bis 2013), § 21 (2019 bis 2021) und § 12 (2017 bis 2025) stimmen mit den
  Angaben zum Geltungsbeginn.
* **Zitate:** Die „…“-Zitate der vier Modulköpfe gegen die gespeicherten Texte verglichen, keine Abweichung im Wortlaut.
* **§ 30:** Die neuen Module behaupten keine Strafe; `Aufsicht.hoechststrafe` bleibt unverändert. Ein Verstoß gegen § 23 Abs 3 ist
  in § 30 Abs 1 nicht als eigener Tatbestand genannt, und die neue Zeile behauptet auch keinen.
* **Als ohne Wirkung geführt, nachgelesen:** § 2 (Ziele; wirkt über die Eingabe `zieleGewahrt`, richtig), § 4 (siehe Fund 11),
  § 31 Abs 4 (Befugnis zur Änderung auch bei vor 2001 weggefallenen Voraussetzungen, kein gerechnetes Ergebnis).
* **Judikatur, eine Abfrage an den gespeicherten Seiten wiederholt:** VwGH zur Norm ‚Vlbg FischereiG‘: 13 Treffer (2005/03/0084,
  90/19/0317, 0623/73, 0930/73, 1550/69, 0952/69, 1476/63, teils mehrfach); Landesverwaltungsgerichte Volltext: 56, davon einer aus
  Vorarlberg (Wettengesetz). Stimmt mit den Modulköpfen.

## Zum ersten Review

Die dort als erledigt genannten Punkte, die hier berührt wurden (Summe je Bezirk, `darfDurchsuchen`, `parteistellung`, `schonend`,
19. Februar `none`), sind im Code so vorhanden. Die Funde oben stehen dort nicht, außer dass Fund 26 dort die Wortwahl ‚jedermann
zugänglicher Weg‘ nur für die Fragen verlangt hat (hier Fund 1 für `site/befunde.md`).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1, 12 (Befund der Startseite) | Neu gefasst: Weg-Voraussetzung des Abs 2, kein „nein“ zum Befahren, nur für Fischfangberechtigte. |
| 2 (§ 23 Abs 4 und Voraussetzungen) | Zeile der Meldepflichten und Antwort der Frage ergänzt. |
| 3 (notwendige Bedingung) | Docstrings und Antwort: „ja“ heißt nur, dass die Bestimmung nicht entgegensteht. |
| 4 (`erlischtVorzeitig`) | `Option Bool`; für Mitglieder, über die § 29 Abs 5 schweigt, `none`. |
| 5 (entzogener Altausweis) | Eingabe `entzogen`, dann `none`; Frage ergänzt. |
| 6 (`nachhaltig`) | Unter „Lesarten“ genannt. |
| 7 (`@key` zu weit) | Auf Sätze eingeschränkt, Rest `@nicht-modelliert`. |
| 8 (Fassung von § 29b Abs 1) | Unter „Lesarten“ genannt, ebenso die aufschiebende Wirkung als nicht modelliert. |
| 9 (Kostenersatz ohne Jahr) | Docstring. |
| 10 (`beirat_neun`) | `example` statt Satz. |
| 11 (§ 4) | Unter „Nicht modelliert“ genannt. |
