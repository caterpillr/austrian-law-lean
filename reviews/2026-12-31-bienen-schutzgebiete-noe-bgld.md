# Review: NÖ Bienenzuchtgesetz und Schutzgebiete der Bgld. Belegstellen (unabhängige Gegenprüfung)

## Funde (Klasse 1 falsch, 2 fehlende Lesart oder Ausnahme, 3 Formulierung; Pfade unter AustrianLawLean/)

1. NOeBZG/Wanderung.lean:zuwanderungBewilligt (Z. 131): Kl. 1. Jede Untersagung gibt `.nein`, auch eine nach Fristablauf. § 8 Abs 3: „innerhalb von drei Werktagen nach der Meldung nicht untersagt, so gilt die Zuwanderung als bewilligt“. Der Zeitpunkt der Untersagung fehlt als Eingabe; ebenso die Antwort „wurde sie untersagt, gilt sie nicht als bewilligt“ (frage_bienen_noe_wanderung_bewilligt).
2. NOeBZG/Abstand.lean:mindestMeter, grundgrenzeFlugfront (Z. 84; Lesart 2, Z. 30): Kl. 1. § 2 Abs 2 Satz 3: „auch der gegenüber anderen Grundstücken einzuhaltende Abstand auf 4 m verringert“, ohne Ausnahme der Flugfront. Das Modell sagt mit Hindernis bei 4 bis 9 m hart „nein“. Die naheliegende Lesart erfasst auch die 10 m; mindestens muss der Ausgang offen sein (offene Lesart nicht im Code entscheiden). Befund 3 nennt die Frage „offen“, der Code entscheidet sie.
3. Fragen/Bienenzucht.lean:frage_bienen_bgld_neue_wanderung: Kl. 1. „Wandervölker, die dort schon stehen, dürfen nur bleiben, solange die Tracht dauert“: § 2 Z 1 gilt nur für „die im Zeitpunkt des Inkrafttretens dieser Verordnung … befindlichen Wandervölker“. Ein heute (nach Inkrafttreten, um 2000) dort stehender Stand beruht auf einer unzulässigen neuen Wanderung und darf auch während der Tracht nicht deshalb bleiben.
4. Fragen/Bienenzucht.lean:frage_bienen_noe_wanderung_meldung (Z. 33): Kl. 1. Die Frage „Bis wann muss ich melden?“ wird mit „Ja, wenn …“ beantwortet. Richtig: „Spätestens Montag, 3. Mai 2027, schriftlich.“ Der Satz zeigt nur 3. Mai ja und 7. Mai nein, das „bis wann“ (4. Mai nein) ist nicht bewiesen.
5. NOeBZG/Wanderung.lean:zuwanderungBewilligt / Kopf Z. 50: Kl. 1. „Fristen, die in die Zeit … fallen, antworten `offen`“, geprüft werden aber nur Meldung und Prüftag. Meldung 19. 3. 2020, Tag 4. 5. 2020: Fristende 24. 3. liegt in der Zeit, Ergebnis `.ja`. Auch `meldefristW` übersieht eine Spanne, die die Zeit umschließt. (Die Hemmung selbst steht nicht in den geprüften Texten.)
6. NOeBZG/Wanderung.lean:naechsterWerktag (Z. 121; Lesart 2, Z. 40): Kl. 2. Ob der Samstag ein „Werktag“ ist, ist offen (üblicher Sprachgebrauch: ja); § 33 Abs 2 AVG regelt das Fristende, nicht den Begriff Werktag. Das Modell schließt ihn fest aus. Meldung Mi 5. 5. 2027: mit Samstag Ende Mo 10. 5., Modell Di 11. 5. Dazwischen müsste `.offen` stehen oder ein Satz den Unterschied zeigen. Auch „der Landesgesetz-Text nennt den Begriff nicht“ ist falsch: er nennt „Werktagen“, er definiert ihn nur nicht.
7. NOeBZG/Wanderung.lean:zuwanderungBewilligt: Kl. 2. Ob die Fiktion auch bei verspäteter oder nicht schriftlicher Meldung eintritt (§ 8 Abs 1: „mindestens fünf Tage“, „schriftlich zu erfolgen“), ist weder Eingabe noch ausgewiesene Annahme.
8. NOeBZG/Schutzgebiet.lean (Kopf, „Nicht modelliert“): Kl. 2. § 10 Abs 4 „Wandervölker dürfen in das Schutzgebiet nicht eingebracht werden“ fehlt ganz, als Definition wie in „Nicht modelliert“, obwohl § 10 beansprucht wird und § 12 Abs 1 Z 12 daran hängt.
9. NOeBZG/Strafen.lean (Befund 2, Z. 47) und Fragen Q Höchstbetrag: Kl. 2. Die Wanderkarte steckte auch in Z 8 alt („oder ohne im Besitz einer Wanderkarte zu sein, einen Wanderbienenstand aufstellt“). § 14 Abs 2 setzt Z 8 neu in Kraft; diese zweite Übertretung entfiel mit 2026 ebenfalls und fehlt.
10. Fragen/Bienenzucht.lean:frage_bienen_bgld_radius; BgldBelegstellen/Schutzgebiet.lean (Befund, Z. 54): Kl. 2. „einer burgenländischen Belegstelle“ verallgemeinert. Die Verordnungen gelten nur für Illmitz, Deutsch Ehrensdorf und Mitterpullendorf („Für die auf den Grundstücken Nr. …“).
11. BgldBelegstellen/Schutzgebiet.lean:neueWanderungZulaessig (Z. 81): Kl. 2. Außerhalb des Schutzgebiets gibt es `true` („zulässig“). Die Verordnung schweigt dazu; anderes Recht kann verbieten (Schweigen ist nicht „ja“). Der Name oder Ergebnistyp sollte nur „nicht durch § 2 Z 1 verboten“ sagen.
12. NOeBZG/Schutzgebiet.lean:radiusZuGross (Z. 68): Kl. 2. Ganze Kilometer: 10,5 km („höchstens 10 km“) und 4,5 km lassen sich nicht eingeben. Meter verwenden.
13. NOeBZG/Schutzgebiet.lean:bewilligungVerboten (Z. 127): Kl. 3. Docstring „gibt … die Verbotsfälle … als `nein` aus“, die Funktion gibt `true`. `false` heißt nicht „bewilligungsfähig“; „Beeinflussung … anzunehmen ist“ ist eine Prognose, keine bloße Tatsache.
14. NOeBZG/Schutzgebiet.lean (Befund 2, Z. 48): Kl. 3. `noe_vatervoelker_mono` zeigt nur Monotonie, nicht „gilt nur während des Betriebs“ (das zeigt das Beispiel mit `false`).
15. NOeBZG/Strafen.lean (Befund 1, Z. 46): Kl. 3. `noe_beispiel_hoechststrafe` beweist nicht, dass die Höchststrafe „in den Fassungen unverändert“ ist (im Text stimmt es). Lesart 2 (Z. 28) „gilt … nur bei Einhaltung von § 1 Abs 2 VStG“ ist unverständlich; gemeint: Günstigkeitsvergleich nach dem Zeitpunkt der Entscheidung.
16. NOeBZG/Abstand.lean (Lesart 1, Z. 29): Kl. 3. „von der Flugöffnung aus gemessen“ gilt nicht durchgehend: § 2 Abs 1 Satz 2 misst „von allen Seiten des Bienenstocks“, Abs 2 für die übrigen Seiten ebenso.
17. NOeBZG/Abstand.lean:genuegtAm (Z. 99): Kl. 3. Der Kopf sagt, das Modell „enthält keinen Stichtag“, die Datei hat `stichtagFassung` und `genuegtAm` (ähnlich `vatervoelkerAm`), ohne Satz dazu.
18. NOeBZG/Wanderung.lean (Z. 8, 9, 30) und Strafen.lean (Z. 7, 23): Kl. 3. Verstümmelte Klammern „(Fassung bis 2025, im Zwischenspeicher)“. Die Rechtsprechungsabschnitte aller Module enthalten internes Arbeitsvokabular („RIS-Wunsch, Reader“).

Ohne Befund: 200-m-Regel und Vereinbarung; 15 m / 10 m / 4 m gegenüber Verkehrsflächen; Schwellen „mindestens“ (inklusive); 5-km-Sollvorschrift ohne Rechtsfolge (gekennzeichnet); Vatervölker-Formel; 2 500 Euro; Wegfall der Wanderkarte in § 8; Inkrafttreten in Bgld als Eingabe; Jahrestag als gekennzeichnete Lesart. Frage-Antworten zu 150 m, Vatervölker und 3 000 Euro beginnen richtig mit „Nein“ und passen zu den Modellwerten.

## Eigene Antworten (Schritt 1)

- 150 m: Nein, außer alle benachbarten Inhaber vereinbaren die Abweichung. 199 m nein, 200 m ja. 5/10 m: genau 5 bzw. 10 m genügen.
- Meldung für Sa 8. 5. 2027: spätestens Mo 3. 5., schriftlich. Meldung Mo 3. 5., bis 10. 5. nichts: Ja, bewilligt (Werktage 4., 5., 7. 5.; 6. 5. Christi Himmelfahrt), sofern § 6 erfüllt.
- 120 Königinnen: Nein, 15. 50 Königinnen: 10 (Mindestzahl); 51: 10; 101: 15. 3 000 Euro: Nein. 1. 1. 2026: neue §§ 6, 8 Abs 1 und 2, 12 Abs 1 Z 8 gelten, Z 6 entfällt.
- Bgld: neue Wanderung: Nein. 5 000 m innen (Grenze als Lesart), 5 001 m außen, nur um die drei genannten Belegstellen. Jahresfrist: am Jahrestag noch rechtzeitig.
- Unerwartet: § 2 Abs 2 Satz 3 erfasst dem Wortlaut nach auch die Flugfront zu Nachbargrundstücken; § 10 Abs 5 lässt statt des Verbringens die verlangte Umweiselung zu (NÖ, im Modell als nicht modelliert ausgewiesen).

## Vergleich

Übereinstimmung: 150 m, 199/200 m, Meldefrist 3. 5., Werktagsfrist im Beispiel (10. 5. bewilligt), 50/51/120 Königinnen, 3 000 Euro, 5 000/5 001 m, Jahrestag, 1. 1. 2026. Abweichung: Flugfront mit Hindernis (Fund 2), späte Untersagung (Fund 1), Samstag (Fund 6), stehende Wandervölker in Bgld (Fund 3).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Untersagung nach Fristablauf ergibt nein) | behoben: `zuwanderungBewilligt` nimmt den Tag der Untersagung (`untersagtAm`); nach Fristablauf ist die Zuwanderung bewilligt. Beispiel `noe_beispiel_werktagsfrist`. |
| 2 (Flugfront mit Hindernis) | nicht vollständig behoben: das Modell rechnet die engere Lesart (10 m bleiben) und nennt sie im Kopf; die weitere Lesart (4 m) ist offener Punkt im PR-Text. |
| 3 (Bgld. Wanderung und Trachtende) | behoben: Frage auf die Wandervölker beschränkt, die bei Inkrafttreten dort standen. |
| 4 (Meldefrist „bis wann“) | behoben: Frage umformuliert (Freitag 7. Mai genügt nicht), Antwort beginnt mit „Nein“. |
| 5 (Frühjahr 2020) | behoben: `meldefristW` und `zuwanderungBewilligt` prüfen auch den rechnerischen letzten Tag der Frist (`ankunft − 5` bzw. Fristende). |
| Klasse 2: § 10 Abs 4 fehlt | im Kopf unter „Nicht modelliert“ genannt. |
| Klasse 2: Samstag als Werktag | bleibt Lesart (Kopf, Nr. 2); offener Punkt im PR-Text. |
| Klasse 2: Wanderkarten-Alternative § 12 Abs 1 Z 8 alt | im Kopf unter „Nicht modelliert“ genannt. |
| Klasse 2: Bgld-Radius auf alle Belegstellen verallgemeinert | Frage nennt jetzt die Belegstelle Mitterpullendorf. |
| Klasse 3 | Formulierungen nach Hinweis; keine Änderung der Aussagen. |
