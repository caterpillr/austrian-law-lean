# Semantische Prüfung: AkkG 2012, NormG 2016, Beschußgesetz (30. 12. 2026)

Blindantworten auf die neun Fragen stimmen im Ergebnis mit dem Modell überein (beim Suchen der Fragen waren einige Antwortanfänge
sichtbar, ganz blind war der Vergleich also nicht). Maßstab: die Normtexte; ohne RIS-Abfrage, ohne Build. Judikatur nicht geprüft.
Keine verdrehte Ungleichung oder Rundung (Klasse 1) gefunden.

## Klasse 2: Widersprüche

1. `AustrianLawLean/BeschG/Beschussgesetz.lean:96-100,146-147`: Der Vorbeschuß ist für jede Waffe Bedingung; `beschussZeichenMoeglich nein nein = nein`
   und der Docstring des Satzes sagt „nur … wenn … der Vorbeschuß erfolgt ist“. § 5 Abs 2 verlangt ihn nur „bei Flinten und mehrläufigen Gewehren“;
   eine Pistole ohne Vorbeschuß bekäme kein Zeichen. Zeile 40 und `@nicht-modelliert p5/abs2` (Zeile 67) sagen zudem, er sei „nicht gerechnet“.
   Vorschlag: Parameter `vorbeschussNoetig`, Bedingung `oder (nicht vorbeschussNoetig) vorbeschuss`; Satz für Pistole und Flinte; Annahme und Tag anpassen.
2. `AkkG/Akkreditierungsgesetz2012.lean:47-54`: Die Annahme führt „wesentliche Voraussetzungen“ (§ 17) und § 17 Z 2 als Eingaben vom Typ `Wertung`.
   § 17 hat keine Definition (Zeilen „Nicht modelliert“). Vorschlag: § 17 aus der Annahme streichen.
3. `AkkG/…:119`: Docstring von `korrekturfristEnde` nennt „Stichtag: 21. April 2012“, die Funktion prüft keinen (nur `…Rechtzeitig` tut das).
   Vorschlag: Satz streichen oder auf `korrekturfristRechtzeitig` beziehen.
4. `BeschG/…:5,76`: Titel und Modultabelle versprechen „Verfall“; § 18 Abs 2 ist `@nicht-modelliert`. Vorschlag: „Verfall“ streichen.

## Klasse 3: Überzogen, fehlende Fälle

5. `BeschG/…:91`: `erprobungspflicht ja ja offen nein nein nein = offen`, obwohl beide Fälle zur Pflicht führen (im Verkehr: § 1 Abs 2; nicht im
   Verkehr: § 1 Abs 1). `imVerkehr` steht doppelt. Vorschlag: `und (nicht gueltigesZeichen) (oder inlandHergestellt imVerkehr)` statt der Zweige a und b; Satz dazu.
6. `BeschG/…:91`: Eingeführte Waffe im Verkehr mit gleichzuachtendem Auslandszeichen:
   `erprobungspflicht ja nein ja nein ja ja = ja`, außer der Aufrufer setzt auch `gueltigesZeichen`. § 1 Abs 2 Satz 2 nimmt sie aus.
   Vorschlag: im Rumpf `gueltig := oder gueltigesZeichen (und eingefuehrt gleichwertig)`.
7. `AkkG/…:59`: „Ein Ende am freien Tag … und die Zählweise ändert dort nichts“ ist zu allgemein; der Satz zeigt nur den 5. 1. 2026.
   Gegenbeispiel: Begutachtungsende 19. 3. 2026: Lesart A endet Mi 13. 5., Lesart B fällt auf Christi Himmelfahrt (14. 5.) und rückt auf 15. 5.
   Vorschlag: „Fällt schon das Ende der Lesart A auf einen freien Tag, …“ bzw. „Am Beispiel …“.
8. `AkkG/…:62,230`: Befund und Frage sagen „liegt eine Voraussetzung des § 16 vor, kein Entzug“ für alle Z; bewiesen ist nur Z 1 mit § 16 Z 2.
   Vorschlag: `theorem … (g : EntzugsGrund) : entzugVerfuegt g ja = nein`.
9. `AkkG/…:45,182`: Der Schlussteil auf alle Z bezogen macht Z 3 (während der Aussetzung ausgeübt) nach § 16 praktisch leer, denn solange
   ausgesetzt ist, bestehen die Gründe (§ 16 Abs 3). Die Gegenlesart (Vorbehalt nicht für Z 3) ist nicht genannt, `nein` steht fest.
   Vorschlag: Z 3 bei `aus = ja` auf `offen`, beide Lesarten in die Annahme, ein Beispiel.
10. `NormG/Normengesetz2016.lean:56`, `BeschG/…:52`: Als „Befund“ geführt sind eine Konstantenrechnung (40 % von 1,6 Mio) und der
    Gesetzeswortlaut „sofern nicht … gerichtlich strafbar“. Vorschlag: als ausgewiesen kennzeichnen oder streichen.
11. `BeschG/…:157-161`: Docstring enthält die Antwort mit Subsidiarität, `beschg_strafrahmen_2002` prüft nur Beträge und Daten.
    Vorschlag: Fragetext auf `frage_beschg_strafe` beschränken.

## Klasse 4: Unschärfen

12. `NormG/…:75-78,153`: § 4 Abs 4 Z 3 lit a, c, d sind weder `@key` noch `@nicht-modelliert`, ebenso § 13 Abs 1 Satz 3 (Zeile 164). Nachtragen.
13. `NormG/…:85-86`: § 15 Abs 4 Satz 3 ist der Wirkungsbeginn der Volkszahl, nicht „die Zahlung jährlich“; der Wirkungsbeginn gehört zu
    Satz 3, nicht Satz 2. Begründungen richtigstellen (die Jahresregel wäre zudem rechenbar).
14. Ohne Satz: `nachfristEnde` (AkkG:130), `ersteUeberweisungEnde` (NormG:147, der Docstring behauptet 1. 4. bis 1. 7. 2016). Je ein `decide`-Satz.
15. `AkkG/…:233` Docstring „Ein Tatbestand der Z 1 bis 3 genügt“: geprüft nur Z 3. `BeschG/…:139`: kein Beispiel mit Einfuhr (Zweig c).
16. `AkkG/…:145`: Lesart A für 31. 8. + 6 Monate ergibt 27. 2., obwohl beim fehlenden 31. 2. der Tag davor der 28. 2. ist; die Klemmung vor dem
    `vortag` verliert einen Tag. Vorschlag: bei Klemmung Lesart A = Monatsende, oder die Wahl in der Annahme nennen.
17. `Fragen/MesswesenTechnikRest.lean:71`: Bei einem Monat ist nur der Cent offen; „rund 133 333,33 Euro, Rundung nicht geregelt“ sagt mehr als „offen“.

## Erledigung

* 1: behoben, neue Eingabe `vorbeschussNoetig` (§ 5 Abs 2: nur Flinten und mehrläufige Gewehre).
* 2, 3, 4: behoben (§ 17 und Stichtag-Satz gestrichen, „Verfall“ aus Titel und Modultabelle).
* 5, 6: behoben, `erprobungspflicht` neu gefasst, Satz `beschg_einfuhr`; Lesart zum ausländischen Zeichen im Kopf.
* 7: behoben, Befund auf das Beispiel beschränkt.
* 8: behoben, `akkg_entzug_bei_aussetzungsgrund` für alle Werte der Z 1, 2, 4.
* 9: behoben, Z 3 bei Aussetzungsgrund `offen`, beide Lesarten im Kopf, `akkg_entzug_z3_offen`.
* 10, 11: behoben (ausgewiesen; Antworttext ohne Subsidiarität).
* 12, 13: behoben (`@nicht-modelliert` ergänzt, Satznummern des § 15 Abs 4 berichtigt).
* 14, 15: Sätze für `nachfristEnde`, `ersteUeberweisungEnde` und Z 1 bis 3 ergänzt; ein eigenes Einfuhr-Beispiel für die Erprobung in `beschg_einfuhr`.
* 16: nicht geändert. Beide Lesarten liegen im offenen Bereich 27. bis 28. 2., eine weitere Klemmung ändert kein Ergebnis am 28. 2.
* 17: behoben.

## Letzte Durchsicht des ganzen Beitrags (dritter Agent, Wortlaut gegen Modell)

* `korrekturfristRechtzeitig` (AkkG), `mitteilungInFrist` (KuKuFöG) und `abschlussRechtzeitig` (WrLSFG): im Frühjahr 2020 nach dem rechnerischen
  Ende jetzt `offen` statt `nein`; ob die COVID-19-Hemmung diese Fristen erfasst, ist nicht geprüft.
* KuKuFöG: Anträge aus der Zeit vor 2017 ergeben `nichtGeregelt`.
* `entlehnungLage` (K-LMG): Fehlt Abs 1 und ist die Reichweite von § 8 Abs 4 offen, ist auch eine kurze Entlehnung `offen`, nicht `nurReproduktion`.
* `frage_akkg_entzug_aussetzung`: Die Antwort nannte auch Z 3; dort ist das Ergebnis `offen`.
* Köpfe: falscher Verweis auf § 12 Abs 5 bis 8 NÖ AG (richtig § 13), Dokumentnummern bei K-SFG und WrLSFG ergänzt, zwei Umschreibungen im Modul zu
  § 14b WHLKG nicht mehr als Wortlaut geführt, Befund zu den Archiven an das Modell angepasst.
