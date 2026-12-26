# Übersichtsseite „Was muss ich wem melden?“

Stand 26. 12. 2026. Seite `site/meldepflichten.md`, Modul `Meldepflichten/Uebersicht.lean`, Test `verify/test_uebersicht_meldepflichten.py`, drei Fragen in `Fragen/Meldungen.lean`.

## Zeilen

Die Sätze stehen in `Meldepflichten/Uebersicht.lean` und rufen die Funktionen der Gesetzesmodule auf.

| Zeile | Satz | Bestimmung | NOR |
|---|---|---|---|
| Umzug 1 | `umzug_anmelden` | § 3 MeldeG, § 7 | NOR40257117, NOR40205592 |
| Umzug 2 | `umzug_abmelden` | § 4 MeldeG, § 3 Abs 3 | NOR40257118, NOR40257117 |
| Umzug 3 | `umzug_unterkunftgeber` | § 8 MeldeG | NOR12063634 |
| Umzug 4 | `umzug_auto` | § 42 KFG | NOR40217682 |
| Umzug 5 | `umzug_auto` | § 43 Abs 4 KFG | NOR40277026 |
| Umzug 6 | `umzug_orf` | § 9 ORF-Beitrags-Gesetz | NOR40271878 |
| Umzug 7 | `umzug_ams` | § 50 AlVG | NOR40149273 |
| Umzug 8 | `umzug_versicherung` | § 40 ASVG | NOR40270804 |
| Kind 1 | `kind_anzeige` | § 9 PStG | NOR40258626 |
| Kind 2 | `kind_vornamen` | § 13 PStG | NOR40258628 |
| Kind 3 | `kind_meldezettel` | § 3 MeldeG, § 7 | NOR40257117, NOR40205592 |
| Kind 4 | `kind_familienbeihilfe` | § 10 FLAG, § 10a | NOR40169865, NOR40217806 |
| Kind 5 | `kind_kbg` | § 4 KBGG | NOR40182276 |
| Kind 6 | `kind_familienzeit` | § 3 FamZeitbG | NOR40269660 |
| Kind 7 | `kind_papamonat` | § 1a VKG | NOR40216903 |
| Kind 8 | `kind_karenz` | § 15 MSchG, § 5, § 2 VKG | NOR40255811, NOR40057689, NOR40255823 |
| Heirat, Scheidung, Name 1 | `heirat_melderegister` | § 11 Abs 1a MeldeG | NOR40257120 |
| Heirat, Scheidung, Name 2 | `heirat_melderegister` | § 11 Abs 2 MeldeG | NOR40257120 |
| Heirat, Scheidung, Name 3 | `heirat_auto` | § 42 KFG | NOR40217682 |
| Heirat, Scheidung, Name 4 | `heirat_reisepass` | § 15 Passgesetz | NOR40140383 |
| Heirat, Scheidung, Name 5 | `familienbeihilfe_meldefrist` | § 25 FLAG | NOR40217811 |
| Heirat, Scheidung, Name 6 | `heirat_pension` | § 40 ASVG, § 265 | NOR40270804, NOR40110546 |
| Heirat, Scheidung, Name 7 | `verlust_unverzueglich` | § 19 Abs 11 NAG | NOR40277976 |
| Arbeit und Krankheit 1 | `arbeit_krankmeldung` | § 4 EFZG, § 8 Abs 8 AngG | NOR12097392, NOR40216910 |
| Arbeit und Krankheit 2 | `arbeit_schwanger` | § 3 Abs 4 MSchG | NOR40262510 |
| Arbeit und Krankheit 3 | `arbeit_achtwochen` | § 3 Abs 4 MSchG | NOR40262510 |
| Arbeit und Krankheit 4 | `arbeit_zuverdienst` | § 50 Abs 1 AlVG | NOR40149273 |
| Arbeit und Krankheit 5 | `arbeit_aenderung` | § 50 Abs 1 AlVG | NOR40149273 |
| Arbeit und Krankheit 6 | `arbeit_ausland` | § 16 AlVG | NOR40223008 |
| Änderungen bei Leistungen 1 | `familienbeihilfe_meldefrist` | § 25 FLAG | NOR40217811 |
| Änderungen bei Leistungen 2 | `leistungen_kbg` | § 29 KBGG | NOR40021480 |
| Änderungen bei Leistungen 3 | `leistungen_pflegegeld` | § 10 BPGG | NOR40205187 |
| Änderungen bei Leistungen 4 | `leistungen_pension` | § 40 Abs 1 ASVG | NOR40270804 |
| Änderungen bei Leistungen 5 | `leistungen_ausgleichszulage` | § 298 ASVG, § 40 | NOR40114517, NOR40270804 |
| Änderungen bei Leistungen 6 | `leistungen_studienbeihilfe` | § 48 Abs 4 StudFG | NOR40244308 |
| Todesfall 1 | `tod_anzeige` | § 28 PStG | NOR40257133 |
| Todesfall 2 | kein Satz (nur RIS) | § 15 MeldeG | NOR40257121 |
| Todesfall 3 | kein Satz (nur RIS) | § 43 Abs 6 KFG | NOR40277026 |
| Todesfall 4 | `tod_waffen` | § 43 WaffG | NOR40271925 |
| Todesfall 5 | `tod_kind` | § 29, § 31 Abs 3a KBGG | NOR40021480, NOR40255891 |
| Fund, Schenkung, Verlust 1 | `fund_anzeige` | § 390 ABGB, § 391 | NOR40032796, NOR40032797 |
| Fund, Schenkung, Verlust 2 | `fund_schenkung` | § 121a BAO | NOR40217477 |
| Fund, Schenkung, Verlust 3 | `verlust_unverzueglich` | § 14 Abs 3 FSG | NOR40277402 |
| Fund, Schenkung, Verlust 4 | `verlust_unverzueglich` | § 51 KFG | NOR40089384 |
| Fund, Schenkung, Verlust 5 | `verlust_unverzueglich` | § 10a Abs 2 Passgesetz | NOR40076273 |
| Fund, Schenkung, Verlust 6 | `verlust_unverzueglich` | § 19 Abs 11 NAG | NOR40277976 |
| Fund, Schenkung, Verlust 7 | `verlust_unverzueglich` | § 41g WaffG | NOR40271930 |

## Neue Regeln in Gesetzesmodulen

`Grundlagen/Meldefrist` (Typ), `MeldeG/Amtswege` (§ 8 Abs 2, § 11 Abs 2), `KFG/Meldungen` (§ 42 Abs 1, 1a, § 43 Abs 4 lit b, § 51 Abs 1), `FSG/Meldungen` (§ 14 Abs 3), `MSchG/Meldungen` (§ 3 Abs 4, § 15 Abs 3), `VKG/Meldungen` (§ 1a Abs 3, § 2 Abs 5), `ASVG/Meldungen` (§ 40 Abs 1, § 298 Abs 1), `StudFG/Meldung` (§ 48 Abs 4), `KBGG/Antrag` (§ 4), `PassG/Meldung` (§ 10a Abs 2), `WaffG/Meldungen` (§ 41g, § 43 Abs 1), `NAG/Meldungen` (§ 19 Abs 6, 11), `ORFBeitrG/Meldung` (§ 9 Abs 1, 5). Alle genannten Nummern stehen in `stand/`. Die übrigen Absätze dieser Paragraphen sind als nicht modelliert markiert.

## Auslegungen

1. Reisepass mit altem Namen: § 15 Abs 2 Z 2 Passgesetz (unrichtige Eintragung) wird auf den neuen Namen bezogen; auf der Seite als unsere Lesart gekennzeichnet.
2. Auto, Namenswechsel ohne Umzug: § 42 Abs 1a KFG befreit, wenn die Änderung im Bereich derselben Behörde und Behördenbezeichnung geschieht; bei reinem Namenswechsel ist das nach unserer Lesart erfüllt (gekennzeichnet).
3. Führerschein: §§ 13 und 14 FSG nennen weder eine Frist noch eine Pflicht zum Umschreiben bei neuem Wohnsitz oder Namen; die Seite sagt „auf Antrag“.

## Nicht erfasst oder ohne Satz

* Zeilen nur mit RIS-Verweis: Abmeldung nach Tod (§ 15 MeldeG), Tod des Zulassungsbesitzers (§ 43 Abs 6 KFG).
* Meldung des Todes an die Pensionsversicherung durch Angehörige: nicht geprüft.
* Passgesetz: eine Pflicht, den Verlust eines Reisepasses zu melden, wurde in den gelesenen Bestimmungen (§§ 10a, 15) nicht gefunden; die Seite sagt dazu nichts.
* Kein Entscheidungsbaum: Die Umzugszeilen hängen an nur einer Verzweigung (Behörde des Autos) und stehen in der Tabelle vollständig; `tools/DotExport.lean` bleibt unverändert.
* Neue Fassungen: Zum 1. 7. 2027 zeigt RIS für die geprüften Paragraphen (MeldeG §§ 3, 4, 11; KFG §§ 42, 43; KBGG §§ 4, 29; FSG § 13; FLAG § 25; AlVG § 50; BPGG § 10; ASVG § 40; PStG § 9) dieselbe Nummer. Ab 2028 ändern sich ORF-Beitrags-Gesetz § 9 Abs 5 Satz 2 (betrieblich) und BAO § 121a Abs 5, 6 (Form der Anzeige); die Seitenzellen berührt beides nicht.
* Nebenbei bemerkte Altersgrenzen: Familienbeihilfe ohne Zustimmung ab 16 (§ 10 Abs 5 FLAG); Aufenthaltstitel persönlich ab 14 (§ 19 Abs 7 NAG).

## Korrekturen

Keine Fehler in vorhandenen Modulen gefunden; CORRECTIONS.md unverändert.

## Prüfung

* Mutation der zwölf neuen Gesetzesmodule: alle gültigen Mutanten getötet. Sätze ohne gültigen Mutanten sind solche über eine feste Frist „unverzüglich“ (keine Zahl im Ausdruck).
* Seitentest: zwölf absichtliche Änderungen (Frist, Verpflichteter, NOR im Link, Linktext, Modulpfad, Zahl im Hinweis und in der Einleitung, und/oder, Zeile gelöscht, Spaltenkopf, gestrichene Ausnahme, gestrichener Modellverweis), alle erkannt.
