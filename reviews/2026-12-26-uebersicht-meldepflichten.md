# Übersichtsseite „Was muss ich wem melden?“

Stand 26. 12. 2026. Seite `site/meldepflichten.md`, Modul `Meldepflichten/Uebersicht.lean`, Test `verify/test_uebersicht_meldepflichten.py`, drei Fragen in `Fragen/Meldungen.lean`.

## Zeilen

Die Sätze stehen in `Meldepflichten/Uebersicht.lean` und rufen die Funktionen der Gesetzesmodule auf.

| Zeile | Satz | Bestimmung | NOR |
|---|---|---|---|
| Umzug 1 | `umzug_anmelden` | § 3 MeldeG, § 7 | NOR40257117, NOR40205592 |
| Umzug 2 | `umzug_abmelden` | § 4 MeldeG, § 3 Abs 3 | NOR40257118, NOR40257117 |
| Umzug 3 | `umzug_ummelden` | § 11 Abs 4 MeldeG | NOR40257120 |
| Umzug 4 | `umzug_unterkunftgeber` | § 8 MeldeG | NOR12063634 |
| Umzug 5 | `umzug_auto` | § 42 KFG, § 40a | NOR40217682, NOR40277022 |
| Umzug 6 | `umzug_auto` | § 43 Abs 4 KFG, § 40 | NOR40277026, NOR40279586 |
| Umzug 7 | `umzug_orf` | § 9 ORF-Beitrags-Gesetz | NOR40271878 |
| Umzug 8 | `umzug_ams` | § 50 AlVG | NOR40149273 |
| Umzug 9 | `umzug_versicherung` | § 40 ASVG | NOR40270804 |
| Kind 1 | `kind_anzeige` | § 9 PStG | NOR40258626 |
| Kind 2 | `kind_vornamen` | § 13 PStG | NOR40258628 |
| Kind 3 | `kind_meldezettel` | § 3 MeldeG, § 7 | NOR40257117, NOR40205592 |
| Kind 4 | `kind_familienbeihilfe` | § 10 FLAG, § 10a, § 13 | NOR40169865, NOR40217806, NOR40217809 |
| Kind 5 | `kind_kbg` | § 4 KBGG, § 25 | NOR40182276, NOR40210508 |
| Kind 6 | `kind_familienzeit` | § 3 FamZeitbG, § 4 | NOR40269660, NOR40215128 |
| Kind 7 | `kind_papamonat` | § 1a VKG | NOR40216903 |
| Kind 8 | `kind_karenz` | § 15 MSchG, § 5, § 2 VKG | NOR40255811, NOR40057689, NOR40255823 |
| Kind 9 | `kind_karenz_teilen` | § 15a MSchG, § 3 VKG, § 15 MSchG, § 2 VKG | NOR40255812, NOR40255824, NOR40255811, NOR40255823 |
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
| Arbeit und Krankheit 6 | `arbeit_ausland` | § 50 AlVG, § 16, § 38 | NOR40149273, NOR40223008, NOR12098204 |
| Arbeit und Krankheit 7 | `arbeit_selbstaendig` | § 18 GSVG, § 120 BAO, § 121 | NOR40182367, NOR40145156, NOR40104655 |
| Änderungen bei Leistungen 1 | `familienbeihilfe_meldefrist` | § 25 FLAG | NOR40217811 |
| Änderungen bei Leistungen 2 | `leistungen_kbg` | § 29 KBGG | NOR40021480 |
| Änderungen bei Leistungen 3 | `leistungen_pflegegeld` | § 10 BPGG | NOR40205187 |
| Änderungen bei Leistungen 4 | `leistungen_pension` | § 40 Abs 1 ASVG | NOR40270804 |
| Änderungen bei Leistungen 5 | `leistungen_ausgleichszulage` | § 298 ASVG, § 40 | NOR40114517, NOR40270804 |
| Änderungen bei Leistungen 6 | `leistungen_studienbeihilfe` | § 48 Abs 4 StudFG | NOR40244308 |
| Todesfall 1 | `tod_anzeige` | § 28 PStG | NOR40257133 |
| Todesfall 2 | kein Satz (nur RIS) | § 15 MeldeG | NOR40257121 |
| Todesfall 3 | `tod_auto` | § 43 Abs 6 KFG | NOR40277026 |
| Todesfall 4 | `tod_waffen` | § 43 WaffG | NOR40271925 |
| Todesfall 5 | `tod_kind` | § 29, § 31 Abs 3a KBGG | NOR40021480, NOR40255891 |
| Todesfall 6 | `tod_miete` | § 14 MRG | NOR40080536 |
| Fund, Schenkung, Verlust 1 | `fund_anzeige` | § 390 ABGB, § 391 | NOR40032796, NOR40032797 |
| Fund, Schenkung, Verlust 2 | `fund_schenkung` | § 121a BAO | NOR40217477 |
| Fund, Schenkung, Verlust 3 | `verlust_unverzueglich` | § 14 Abs 3 FSG | NOR40277402 |
| Fund, Schenkung, Verlust 4 | `verlust_unverzueglich` | § 51 KFG | NOR40089384 |
| Fund, Schenkung, Verlust 5 | `verlust_unverzueglich` | § 10a Abs 2 Passgesetz | NOR40076273 |
| Fund, Schenkung, Verlust 6 | `fund_passverlust` | § 3 Abs 2 PassG-DV, § 15 | NOR40236412, NOR40236416 |
| Fund, Schenkung, Verlust 7 | `verlust_unverzueglich` | § 19 Abs 11 NAG | NOR40277976 |
| Fund, Schenkung, Verlust 8 | `verlust_unverzueglich` | § 41g WaffG | NOR40271930 |
| Fund, Schenkung, Verlust 9 | `fund_schaden` | § 33 VersVG | NOR12026448 |

## Neue Regeln in Gesetzesmodulen

`Grundlagen/Meldefrist` (Typ), `MeldeG/Amtswege` (§ 8 Abs 2, § 11 Abs 2), `KFG/Meldungen` (§ 42 Abs 1, 1a, § 43 Abs 4 lit b, Abs 6, § 51 Abs 1), `FSG/Meldungen` (§ 14 Abs 3), `MSchG/Meldungen` (§ 3 Abs 4, § 15 Abs 3, § 15a Abs 3), `VKG/Meldungen` (§ 1a Abs 3, § 2 Abs 5, § 3 Abs 3), `ASVG/Meldungen` (§ 40 Abs 1, § 298 Abs 1), `StudFG/Meldung` (§ 48 Abs 4), `PassG/Meldung` (§ 10a Abs 2, PassG-DV §§ 3 Abs 2, 15), `WaffG/Meldungen` (§ 41g, § 43 Abs 1), `NAG/Meldungen` (§ 19 Abs 6, 11), `ORFBeitrG/Meldung` (§ 9 Abs 1, 5), `GSVG/Meldung` (§ 18 Abs 1), `BAO/Anzeigen` (§§ 120 Abs 2, 121), `EFZG/Meldung` (§ 4 Abs 1), `VersVG/Anzeige` (§ 33). Alle genannten Nummern stehen in `stand/`.

## Auslegungen

1. Reisepass mit altem Namen: § 15 Abs 2 Z 2 Passgesetz (unrichtige Eintragung) wird auf den neuen Namen bezogen; auf der Seite als unsere Lesart gekennzeichnet.
2. Auto, Namenswechsel ohne Umzug: § 42 Abs 1a KFG befreit, wenn die Änderung im Bereich derselben Behörde und Behördenbezeichnung geschieht; bei reinem Namenswechsel ist das nach unserer Lesart erfüllt (gekennzeichnet).
3. Führerschein: §§ 13 und 14 FSG nennen weder eine Frist noch eine Pflicht zum Umschreiben bei neuem Wohnsitz oder Namen; die Seite sagt „auf Antrag“.
4. Passverlust: § 3 Abs 2 PassG-DV steht bei den Unterlagen für die Ausstellung; die Seite nennt die Pflicht mit dem Wortlaut und ohne Frist.

## Nicht erfasst oder ohne Satz

* Zeile nur mit RIS-Verweis: Abmeldung nach einem Tod (§ 15 MeldeG).
* Kein Entscheidungsbaum: Die Umzugszeilen hängen an nur einer Verzweigung (Behörde des Autos) und stehen in der Tabelle vollständig; `tools/DotExport.lean` bleibt unverändert.
* Dass Wien überall dasselbe Kennzeichen hat, ist in den gelesenen Stellen (§ 48 KFG) nicht belegt und steht nicht auf der Seite.
* Neue Fassungen: Zum 1. 7. 2027 zeigt RIS für die zuerst geprüften Paragraphen (MeldeG §§ 3, 4, 11; KFG §§ 42, 43; KBGG §§ 4, 29; FSG § 13; FLAG § 25; AlVG § 50; BPGG § 10; ASVG § 40; PStG § 9) dieselbe Nummer; für die später ergänzten Bestimmungen wurde das nicht geprüft. Ab 2028 ändern sich ORF-Beitrags-Gesetz § 9 Abs 5 Satz 2 (betrieblich) und BAO § 121a Abs 5, 6 (Form der Anzeige); die Seitenzellen berührt beides nicht.
* Nebenbei bemerkte Altersgrenzen: Familienbeihilfe ohne Zustimmung ab 16 (§ 10 Abs 5 FLAG); Aufenthaltstitel persönlich ab 14 (§ 19 Abs 7 NAG).

## Korrekturen

Kein veröffentlichtes Ergebnis geändert; CORRECTIONS.md unverändert.

## Prüfung

* Mutation (26. 12. 2026) von `ASVG`, `MSchG`, `VKG`, `KFG`, `PassG/Meldung`, `GSVG/Meldung`, `BAO/Anzeigen`, `VersVG/Anzeige`, `EFZG/Meldung`: alle gültigen Mutanten getötet. Sätze ohne gültigen Mutanten sind solche über feste Fristen ohne Zahl („unverzüglich“, „keine Frist“).
* Seitentest: Die Aussage jedes Satzes steht wörtlich im Test; zusätzlich Prüfsumme je Zeile und des übrigen Textes.

## Gate

Volles Gate am 26. Dezember 2026 auf `4325ae601`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
