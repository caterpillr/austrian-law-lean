# Review: HebG, Berufsausübung und Hebammengremium (26. 12. 2026)

**Umfang:** `HebG/Ausuebung.lean`, `HebG/Gremium.lean`, `HebG/Wahl.lean`, `Fragen/Hebammengremium.lean` gegen den RIS-Text der
§§ 3, 4, 6, 7, 17, 19, 21, 40, 42, 42a, 42b, 42e, 46 bis 49, 52, 53 HebG. Zusätzlich gelesen: §§ 10, 38, 42c, 43, 45, 62, 62a
HebG, § 167 ABGB. Judikatur ‚HebG 1994 §46‘ (Justiz, Rechtssätze) wiederholt: 0 Treffer. Wortlautzitate: keine Abweichung gefunden.

## Klasse 1: falsches Ergebnis

1. `Gremium.einfacheMehrheit`: Bei 10 Anwesenden gibt 2:2 (auch 0:0) mit Ja der Vorsitzenden `ja`, während 5:2 `offen` ist. Folgt
   man der offen gehaltenen Lesart (Mehrheit der Anwesenden), ist auch der Gleichstand mit Enthaltungen nicht entschieden.
   Gleichstand nur bei `dafuer + dagegen = anwesend` entscheiden, sonst `offen`. Daneben: 5:0 bei 9 Anwesenden gibt `ja`, obwohl
   `zweiDrittel` das Mitzählen der Vorsitzenden als offen behandelt.
2. `Wahl.inStichwahl`: Die Voraussetzung des § 49 Abs 2 (niemand hat die Mehrheit) fehlt. `[6,3,1]` mit 3 gibt `ja`, obwohl mit
   6 von 10 schon gewählt ist und keine Stichwahl stattfindet.
3. `Ausuebung.dauerImRahmen`: Die Verlängerung um ein Jahr (§ 17 Abs 1 Satz 2) fehlt, auch unter ‚Nicht modelliert‘. 1. 3. 2026
   bis 1. 9. 2027 gibt `nein`, obwohl die erste Bewilligung verlängert werden darf. Erstbewilligung, Verlängerung und weitere
   Fortbildung (höchstens ein Jahr) trennen.
4. `Ausuebung.meldungGilt`: Am Jahrestag (2. 3. 2026 bis 2. 3. 2027) steht `nein`. Nach § 902 Abs 2 ABGB liegt dieser Tag noch in
   der Jahresfrist; `dauerImRahmen` lässt denselben Tag `offen`, `weitereFortbildung` zählt ihn zur Frist. Richtig: `offen`.

## Klasse 2: fehlende Voraussetzung oder irreführend

5. `Ausuebung.darfBeginnen`: Die Meldung nach § 21 Abs 2 ist nur für Dienstleistungen nötig, ‚die einen vorübergehenden
   Aufenthalt im Bundesgebiet erfordert‘ (Wortlaut). Ohne Aufenthalt gibt das Modell ohne Meldung trotzdem `nein`. Auch Abs 1
   (Staatsangehörigkeit, rechtmäßige Ausübung im anderen Staat) ist weder Eingabe noch ausgewiesene Annahme.
6. `Ausuebung.nichtVerschwiegen`: ‚`nein` heißt: Die Pflicht besteht‘. § 6 Abs 4 verpflichtet aber zur Auskunft an die
   zusammenarbeitende Ärztin; diese Offenbarung ergibt mit `musterOhneGrund` `nein`. § 6 Abs 4 als Eingabe oder die Grenze nennen.
   § 7 Abs 3 (Erklärung der Bezirksverwaltungsbehörde) fehlt auch unter ‚Nicht modelliert‘.
7. `Ausuebung.nottaufe`: § 167 Abs 2 ABGB verlangt für den Eintritt in eine Kirche die Zustimmung des anderen obsorgebetrauten
   Elternteils. Bei gemeinsamer Obsorge spricht das für `nein` bei 1 von 2, bei Alleinobsorge genügt wohl eine Stimme.
   Ob die Nottaufe darunter fällt, ist Auslegung; § 167 ist aber zu nennen, die Obsorge eine Eingabe oder Annahme. Die Frage
   ‚Die Mutter will, der Vater nicht‘ ebenso.
8. `Ausuebung.bewilligungMoeglich`: ‚`ja` heißt: kein gesetzlicher Ausschluss‘ stimmt nicht; die Sperre von fünf Jahren
   (§ 17 Abs 1 Satz 3) wird nicht geprüft.
9. `Gremium.eintragung`: Die ausländerbeschäftigungsrechtlichen Voraussetzungen gelten nur im Dienstverhältnis und nur unter dem
   AuslBG (§ 42a Abs 2, § 42b ‚gegebenenfalls‘). Der Parameter steht ohne diese Bedingung; wer für Freiberufliche `nein` übergibt,
   bekommt eine Versagung. Auch Anmeldung und Nachweise (Abs 1, 3, 4) sind nicht Voraussetzung.
10. `Gremium.darfAufnehmen` ist die Identität auf der Eingabe. ‚erst nach‘ ist eine notwendige Bedingung: ohne Bestätigung `nein`,
    mit Bestätigung folgt nicht schon `true`. Vorübergehende Dienstleistungen (§ 21) brauchen keine Eintragung; Grenze nennen.

## Klasse 3: Gate und Ränder

11. `tools/stellen.py` über `HebG/*.lean` meldet **43 Fehler** (Absätze ohne `@key` oder `@nicht-modelliert`), darunter § 4 Abs 2
    und 4, § 6 Abs 1, 3, 4, § 7 Abs 3, § 21 Abs 1, 5, 8, 9. Die Prosa unter ‚Nicht modelliert‘ zählt nicht.
12. Unmögliche Eingaben liefern Ergebnisse: `abfuhrRechtzeitig` mit Monat 0 oder 13, `dauerImRahmen` mit Ende vor Beginn (`ja`),
    `einberufungRechtzeitig` mit mehr Verlangenden als Mitgliedern.
13. Der Kopf sagt, die Funktionen mit Datum gäben für frühere Tage `none`: `dauerImRahmen` hat keine solche Schranke;
    `darfOhneArzt`, `registerdatumOeffentlich`, `mandate`, `imErstenWahlgang`, `viertelVerlangt` haben keinen Stichtag.
14. `erledigungRechtzeitig` prüft nur die Höchstfrist; ‚ohne unnötigen Aufschub‘ (§ 42a Abs 7) fehlt im Docstring.

## Klasse 4: Text

15. `frage_mandate`: ‚Zwei für je hundert Wahlberechtigte‘ ist falsch; gemeint ist: zwei für die 200, eines für den Rest von 51.
16. Modultabelle von `Gremium` nennt ‚§§ 40, 42 bis 42e‘, §§ 42c und 42d sind dort nicht modelliert.
17. Unter ‚Nicht modelliert‘ fehlen § 53 Abs 2 und Abs 4 Satz 2, 3 sowie § 49 Abs 6 Satz 1.
18. `HebG/Pflichten.lean` führt §§ 3, 4, 6, 7, 17, 19, 21 noch als nicht modelliert.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 1 | `einfacheMehrheit`: Gleichstand mit Enthaltungen und Ja des Vorsitzes `offen`, mit Nein `nein`; niemand anwesend `none`. |
| 2 | `inStichwahl`: Hat jemand mehr als die Hälfte, `nein`. |
| 3 | `dauerImRahmen`: erste Bewilligung samt Verlängerung bis zwei Jahre, weitere ein Jahr. |
| 4 | `meldungGilt`: Jahrestag `offen`. |
| 5 | `Dienstleistung`: Felder für § 21 Abs 1 und den Aufenthalt im Inland. |
| 6 | `Offenbarung.auskunftAnAerztinNach6Abs4`; § 7 Abs 3 unter „Nicht modelliert“ und mit `@nicht-modelliert`. |
| 7 | Obsorge und Religionsrecht unter „Nicht modelliert“; bei uneinigen Eltern antwortet das Modell weiter `offen`. |
| 8 | Docstring von `bewilligungMoeglich` nennt, was nicht geprüft wird. |
| 9 | `eintragung`: Ausländerbeschäftigung nur bei einem Dienstverhältnis unter dem AuslBG; Anmeldung und Nachweise als nicht geprüft genannt. |
| 10 | `darfAufnehmen`: ohne Bestätigung `nein`, sonst `offen`. |
| 11 | `@key` bzw. `@nicht-modelliert` für alle Stellen; dazu `anordnungSchwangerschaft` und `anordnungWochenbett`. |
| 12 | Unmögliche Monate, Tagesfolgen und Zahlen geben `none`. |
| 13 | Köpfe nennen, welche Bausteine ohne Datum rechnen. |
| 14 | Docstring von `erledigungRechtzeitig` nennt die Höchstfrist als einzigen Prüfgegenstand. |
| 15 bis 18 | Antwort, Modultabelle, „Nicht modelliert“ und der Kopf von `HebG/Pflichten.lean` berichtigt. |
