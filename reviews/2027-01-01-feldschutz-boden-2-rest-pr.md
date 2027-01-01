# Review vor dem PR: Feldschutz/Boden, Rest (Krähenvögelgesetz 2024, K-AWSG, Klärschlamm-BSV Sbg), 1. 1. 2027

Unabhängige Gegenprüfung: zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich mit Modulen und Fragen. Lean nicht
gebaut. Bereits im ersten Bericht (`2027-01-01-feldschutz-boden-2-rest.md`) stehende Punkte sind nur genannt, wo es neue Belege
gibt oder die Erledigung nicht trägt. Klassen 1 bis 4.

## Klasse 2

1. `SbgKlaerschlamm/Verwendung.lean`, `ausnahmeHausabwasser`, `ausnahme_hausabwasser`, `ausnahme_hausabwasser_ohne_schlussteil`,
   Annahme zu § 3 Abs 2, Docstring (Fund 2 des ersten Berichts, offen gelassen): jetzt belegt. „3.“ ist kein unerklärter Rest,
   sondern Teil des Titels „3. Emissionsverordnung für kommunales Abwasser“, BGBl. Nr. 869/1993 (`NOR12136290`, RIS, Fassung vom
   1. 1. 1995). Sie gilt nur für Einzelobjekte in Extremlage (§ 1 Abs 1), also nur für Z 2. Der „Schlussteil“ ist ein
   Umbruchfehler. Gegenbeispiel: alle Voraussetzungen der Z 1 erfüllt, Emissionsverordnung nicht anwendbar: das Modell sagt
   verboten, der Text erlaubt. Richtig: Parameter `emissionsVO` aus `ausnahmeHausabwasser` streichen, den Satz „ohne Schlussteil“
   streichen, Annahme und Docstrings berichtigen.
2. `Verwendung.lean`, `## Befunde` (vierter Punkt) und `Fragen/FeldschutzBodenRest.lean`, `frage_sbg_klaerschlamm_juli`: beide
   beschreiben noch die frühere Wartezeit („Sperre von vier Jahren nach einer früheren Verwendung abgelaufen“). Das widerspricht
   Code und Annahme: § 5 Abs 1 Z 1 verbietet die Nahrungsnutzung in den vier Jahren nach der Verwendung. Die Antwort „Ja“ nennt
   diese Bedingung nicht; ein Acker mit Getreide im Folgejahr erhält „Ja“. Richtig: Befund neu fassen; Frage: „Auf dem Feld
   werden auch in den folgenden vier Jahren keine Nahrungsmittel erzeugt, der Ort fällt nicht unter § 4 Z 3, keine andere
   Vorschrift verbietet es.“ Besser dazu eine Eingabe `nahrungFolgejahre` in `zulaessigLandwirtschaft`.
3. `site/beitraege/befunde/APneu.md`, Punkt „Krähen, Wölfe und Klärschlamm“: „Ab 1. Jänner 2027 gelten …“ ist falsch. Die
   Regeln gelten seit 4. 7. 2024 (Burgenland), 15. 5. 2024 (Kärnten) und 1. 11. 2002 (Salzburg); der 1. 1. 2027 ist nur der
   Stand der Prüfung. Auch „Klärschlamm auf Böden verboten“ braucht „mit zwei Ausnahmen“.
4. `BgldKraehenG/Erlegung.lean`, Annahme zu § 2 Abs 3 und Docstring `erlegungZulaessig` („je Kalenderjahr“; Fund 16, bleibt
   Lesart): die Lesart widerspricht § 2 Abs 1. Nach ihr beginnt die Zählung am 1. 1. neu, also wären von 1. 8. bis 15. 3. bis zu
   7 000 Aaskrähen zulässig, der Text erlaubt in dieser Zeit „insgesamt maximal 3 500“. Richtig: die Zahl der im laufenden
   Zeitraum ab 1. 8. erlegten Stücke ist jedenfalls eine Grenze; die Zuordnung nach Abs 3 (Jagdjahr, Bgld. JagdG nicht
   gelesen) als offen führen, nicht als Neubeginn. Ebenso Befund „desselben Kalenderjahres“ und `PR.md`.

## Klasse 3

5. `Fragen`, `frage_bgld_kraehen_16_maerz` (Fund 17, nicht erledigt): das Gesetz verbietet den 16. 3. nicht ausdrücklich, es
   erlaubt nur die Zeit vom 1. 8. bis 15. 3. Richtig: „Nach diesem Gesetz nicht; seine Erlaubnis gilt nur bis 15. März. Das
   Jagd- und Artenschutzrecht außerhalb ist nicht geprüft.“
6. `Fragen`, `frage_krnt_awsg_entnahme_frist` (Fund 14, ohne Erledigung): die Klammer der „übrigen Voraussetzungen“ lässt lit b
   (kein offensichtlicher Grund gegen einen Schadwolf), den weidgerechten Abschuss, die Verordnung nach § 7 Abs 2 und den Ort
   des Schadensereignisses (Almschutzgebiet oder Weide, § 2 Abs 6; „Alm“ genügt nicht) weg. Richtig: ergänzen.
7. `Fragen`, `frage_sbg_klaerschlamm_roh_verboten`: unbedingtes „Ja“, obwohl die Frage die Herkunft nicht nennt. Richtig: „Ja,
   außer eine Ausnahme des § 3 Abs 2 trifft zu“ oder in der Frage „aus einer öffentlichen Kläranlage“.
8. `KrntAWSG/Wolf.lean`, `verstaendigt`, `verstaendigung_aktenvermerk`, Befund (Fund 13, ohne Erledigung): Identität; dass „der
   Empfang unerheblich“ ist, beweist nichts. Richtig: `verstaendigt (aktenvermerk empfangen)` mit Satz
   `verstaendigt a true = verstaendigt a false`, oder Funktion, Satz und Befundsatz streichen.

## Klasse 4

9. `Verwendung.lean`, Docstring von `fliessend_gehoelz_traufe` („Im Jahr des Kompostes ist keine Nahrungsnutzung …“) gehört
   nicht zum Satz. Richtig: „Im Bereich der Kronentraufe ist es auch in 8 m Abstand verboten (§ 4 Z 3 lit. i).“
10. `Verwendung.lean`, Docstring `meldungAm`, `## Befunde` und „Geltungsbeginn“: „für Eingänge vor dem 1. September 2016 `none`“
    ist veraltet, maßgeblich ist jetzt der Fristtag; `meldefrist` gibt es nicht (`meldungAm`, `meldefristJahr`).
11. `Verwendung.lean`, `vierJahresSperre`: für `heute` vor `letzte` ergibt sich `offen`, der Docstring nennt nur den Tag der
    Verwendung; `ja` heißt „nicht gesperrt“, der Name sagt das Gegenteil. Richtig: Docstring ergänzen.
12. `Wolf.lean`, `inUmgebung`, `umgebung_10000`: die Entfernung muss der kürzeste Abstand des Jagdgebiets (nicht des Wolfs) vom
    Ort des Ereignisses sein (§ 5 Abs 2 „zumindest teilweise“). Im Docstring sagen; ein Wolf in 15 km Entfernung kann in der
    Umgebung sein.
13. `Erlegung.lean`: `## Befunde` nennt `strafe_abs1`, das es nicht gibt (`strafe_abs1_maximum`); „Nicht modelliert“ nennt eine
    Eingabe `eingetragen`, die es nicht gibt (Fund 18, ohne Erledigung).
14. `Erlegung.lean`, `strafenBeiErfuellterHoechstzahl`: dass der Rahmen des § 8 Abs 2 („Höchstzahl gemäß § 2 Abs. 1 und 2“) auch
    für die nach § 7 herabgesetzte Zahl gilt, ist eine Lesart und steht nicht im Kopf.
15. `Wolf.lean`: „Stellen“ verweist auf eine Begründung im Krähen-Modul, die dort nicht steht (Fund 21); `gesetzGilt` ist ein
    Doppel von `gilt` ohne Verwendung.
16. Prüfblatt: Sbg § 7 Abs 1, 3 steht weiter als „no effect“, Abs 3 enthält Pflichten (Bestätigung, zehn Jahre Aufbewahrung);
    richtig „changes a result: not modelled“. § 1 Sbg ebenso (Abs 2 Wald, in `PR.md` als offen geführt). Abschnitt 2 „Krähen:
    keine Frist, die verschoben werden könnte“ ist falsch (§ 3 Abs 3 vier Wochen, Abs 4 sechs und zwei Wochen; nicht gerechnet).

## Geprüft ohne Fund

Grenzen des Eingriffszeitraums, 3 500/500, Strafbeträge, 28. Tag (29. 6. 2026) und 10 km als Lesart, 24 Stunden, Winterverbot,
5/1/10 m, drei Monate Lagerung, 30 kg, Meldefristen 31. März. Prüfblatt „no effect“ stichprobenweise: Bgld § 9 und K-AWSG § 8
Abs 1, 2 in Ordnung, Sbg § 7 Abs 3 nicht (Nr. 16). Rechtsprechung: Abfrage „Klärschlamm-Bodenschutzverordnung“, Vwgh, 0
Treffer, wie im Prüfblatt. Die offenen Punkte 4, 5, 6, 8, 12 und 19 des ersten Berichts stehen in `PR.md` und bestehen fort.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | `emissionsVO` aus Z 1 gestrichen, Satz „ohne Schlussteil“ gestrichen, Annahme neu |
| 2 | Befund neu, Frage nennt die vier Folgejahre und § 4 Z 3 |
| 3 | Befundzeile der Webseite neu (Geltung seit 2002/2024, Ausnahmen) |
| 4 | Zählung seit 1. August als Grenze, Rest von Abs 3 offen |
| 5 | Antwort „nicht nach diesem Gesetz“ |
| 6 | Voraussetzungen ergänzt |
| 7 | „außer eine Ausnahme“ ergänzt |
| 8 | Parameter und Unerheblichkeitssatz |
| 9 | Docstring ersetzt |
| 10 | Docstrings und Kopf berichtigt |
| 11 | Docstring ergänzt |
| 12 | Docstring ergänzt |
| 13 | Namen berichtigt |
| 14 | als Lesart im Kopf |
| 15 | Verweis berichtigt, `gesetzGilt` gestrichen |
| 16 | Prüfblatt berichtigt |

## Nachtrag aus der Schlussdurchsicht

* K-AWSG, Vier-Wochen-Frist: `innerhalbVierWochen` gab nach dem 28. Tag ohne Ende `offen`. Jetzt `offen` nur zwischen dem rechnerischen und
  dem auf den nächsten Werktag verschobenen Ende, danach `nein` (`frist_29_nein`, `frist_samstag_offen`, `frist_ende_kein_freier_tag`).
* Befundzeile zu Kärnten: Der Fall der gegenwärtigen oder unmittelbaren Gefahr (§ 5 Abs 1 Z 1 K-AWSG) ist genannt.
* Frage zum Klärschlammkompost im Juli: auch Futterflächen ausgeschlossen (§ 5 Abs 1 Z 1 lit. b).
