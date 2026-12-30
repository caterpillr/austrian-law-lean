# Review: Steiermärkisches Landessanitätsratsgesetz (20001466), 30. 12. 2026

M = `AustrianLawLean/StmkLSRG/Landessanitaetsrat.lean`, F = `AustrianLawLean/Fragen/LandessanitaetsratSteiermark.lean`.
Geprüft gegen §§ 2, 3, 5, 6, 7, 10 (RIS-Text). § 9 und die Geschäftsordnung lagen nicht vor; Aussagen darüber sind ungeprüft.
Ohne Befund: Schwellen 6/5, Gleichstand bei 8/4 mit und ohne Stimme des Vorsitzes, Umlauf 10/11, 30. 6. plus 6 Monate, 20./21. März 2019,
„mindestens/zumindest drei“, Wortlaut der Zitate, Antworten der Fragen 1 bis 3.

## Klasse 1 (falsches Ergebnis oder falscher Wortlaut)

1. M `weiterAusuebungZulaessig`: Die Bedingung „bis zur Bestellung der neuen Mitglieder“ (§ 3 Abs 1 Satz 3) fehlt als Eingabe und als
   Annahme. Szenario: Periode endet am 30. 6. 2026, Neubestellung am 1. 8. 2026, Frage am 1. 10. 2026: Ergebnis `some true`, nach dem
   Gesetz endet die Weiterausübung mit der Bestellung. Sechs Monate sind nur die Höchstgrenze.
2. M `beschlossen` (auch `gewaehlt`): Die Voraussetzung der Beschlussfähigkeit (§ 7 Abs 1) bzw. der Anwesenheit (§ 5 Satz 2) geht nicht
   ein und steht nicht als Annahme da. Szenario: `beschlossen 3 2 false = true`, obwohl drei Anwesende nichts beschließen können.
   Ebenso ergibt `beschlossen 0 0 true` den Wert `true`.

## Klasse 2 (Aussage über das Gesetz hinaus oder unvollständig)

1. F `frage_stmk_weiterausueben` und M Befund „Weiterausüben“: „ein Mitglied … höchstens sechs Monate“ gilt nur für die bestellten
   Mitglieder (§ 3 Abs 1 Satz 1: § 2 Abs 1 Z 2 und 3). Szenario: Die Leitung der Organisationseinheit (Z 1) ist kraft Funktion Mitglied und
   scheidet nicht sechs Monate nach Periodenende aus. Weder Frage noch Definition schränken ein.
2. M `weiterAusuebung_geltungsbeginn_tag`: `none` hängt nur an `heute`, nicht an `ende`. Für eine am 1. 3. 2019 (vor Inkrafttreten)
   beendete Periode wird § 3 angewandt (`some true`), obwohl der Modulkopf Sachverhalte davor ausschließt. Dafür wäre das Übergangsrecht
   maßgeblich; die Angabe, § 9 sei „als Grenze von § 3 Abs 1 Satz 3 enthalten“, ist mit keinem Satz belegt.
3. M Befund `halb_gleich_mehr_als_halb`: Bewiesen ist nur der Fall elf, nicht „bei einer ungeraden Zahl“. Das Beispiel „zehn Mitglieder
   nach einem Wegfall“ widerspricht der Annahme im selben Kopf, dass ein unbesetzter Sitz die Mitgliederzahl nicht ändert.
4. M Befund `einberufer`: „Eine Lücke gibt es nicht: die Befugnis hat immer genau einer“ folgt nur aus dem zweiwertigen Typ. Ist ein
   gewählter Vorsitz verhindert oder ausgeschieden, während es eine Stellvertretung gibt, sagt § 6 nichts ausdrücklich; kein Satz beweist die Aussage.
5. M `einberufungVerlangt`, Annahmen „Frist für die Einberufung“: „zumindest zweimal jährlich“ (§ 6 Abs 2) ist eine Zahl und prüfbar
   (Szenario: eine Sitzung im Jahr verletzt die Pflicht), bleibt aber unmodelliert. `@key 20001466/p6/abs2` meldet den ganzen Absatz als
   abgebildet, auch „nach Bedarf“ und die Mindestzahl. `false` bedeutet nur „kein Verlangen“, nicht „keine Pflicht“.
6. M `umlaufBeschlossen`: „In dringenden Fällen“ und „über begründeten Antrag“ (§ 7 Abs 5 Satz 1) fehlen ohne Annahme. Szenario:
   Umlauf ohne Dringlichkeit, alle elf stimmen zu: Ergebnis `true`.

## Klasse 3 (Formulierung)

1. F Modulkopf: „LGBl. Nr. 20001466“ ist falsch; 20001466 ist die Gesetzesnummer des RIS.
2. F `frage_stmk_weiterausueben`: Die Antwort beginnt nicht mit Ja, Nein oder Offen, nennt den letzten Tag (30. 12. 2026) nicht und
   weist die Fristberechnung nicht als Lesart aus.
3. M Kopf: Die Überschrift nennt § 2, bei „Fassung“ fehlt dessen Dokumentnummer `LST40023381`.
4. M `weiterAusuebungZulaessig`: `@key p3/abs1` deckt auch Satz 1 und 2, die der Kopf als nicht modelliert führt.
5. M `umlaufBeschlossen`: `vorsitzDafuer` ist wirkungslos, da bei elf Stimmen kein Gleichstand möglich ist (Scheinparameter).
6. M `beschlossen`, `gewaehlt`, `umlaufBeschlossen`: Unmögliche Eingaben werden angenommen (`umlaufBeschlossen 11 12 false = true`).
7. M Annahmen: „die Hälfte“ als „mindestens die Hälfte“ steht nur am Docstring, nicht bei den Lesarten. Ob bei Abwesenheit des Vorsitzes
   die Stellvertretung den Ausschlag gibt (§ 7 Abs 3 nennt nur „die/der Vorsitzende“), wird nicht angesprochen.
8. M Befund `geheimVerlangt`: „siehe PR“ ist im Modul kein auffindbarer Verweis.

Ergebnis: 2 Befunde der Klasse 1, 6 der Klasse 2
