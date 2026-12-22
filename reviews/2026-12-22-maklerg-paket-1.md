# Bericht: MaklerG Paket 1 (ganzes Maklergesetz), 22. 12. 2026

Branch `maklerg-1` (Ausgangsstand: `main` `2816b80f`). Ein Paket: §§ 0 bis 41 samt Art 1 und 3; §§ 6, 7 und 17a waren vorher teilweise erfasst.

## Umfang

`tools/stellen.py AustrianLawLean/MaklerG/*.lean --streng`: 117/117 Absätze, 182/182 Sätze zugeordnet (`@key` oder `@nicht-modelliert`), 0 Fehler, 0 Warnungen. `tools/hinweise.py`: 0 Fehler, 0 Hinweise.

| Modul | Inhalt |
|---|---|
| `Gesetzeskopf` (neu) | § 0 |
| `Uebergang` (neu) | § 41, Art 1, Art 3 |
| `Allgemein` (neu) | §§ 1 bis 5, gemeinsame Bausteine |
| `Provision` (neu geschrieben) | §§ 6, 7, 17a |
| `Hoehe` (neu) | §§ 8 bis 11 |
| `Beendigung` (neu) | §§ 12 bis 15 |
| `Immobilienmakler` (neu) | §§ 16 bis 18 |
| `Handelsmakler` (neu) | §§ 19 bis 25 |
| `Versicherungsmakler` (neu) | §§ 26 bis 32 samt § 31a |
| `Personalkredit` (neu) | §§ 33 bis 40 |

Außerdem: `KSchG/Immobiliengeschaefte` (Mäßigung aus `MaklerG.Allgemein`), `Fragen/Wohnungskauf` (drei neue Fragen), `Faelle/ErsteWohnung`, `stand/MaklerG-10003415.json`.

## Lesarten und Wertungen

* Nur dort ein `nein`, wo der Wortlaut es trägt; sonst `offen`. Fehlende Angaben sind `Option`, ohne stille Voreinstellungen.
* § 11 Satz 2: ‚Kenntnis erlangen konnte‘ (Wortlaut) gegen ‚Kenntnis erlangt hat‘ (RS0127104): `rechtzeitig` antwortet nur, wenn beide Lesarten übereinstimmen.
* § 14 Abs 2 ‚angemessene Dauer‘ gegen RS0062788: siehe `Beendigung`, Spannungen.
* § 17a Abs 5 Z 2 ‚soweit‘: unwirksamer Betrag nur, wenn ganzer Betrag und Überschuss übereinstimmen.
* §§ 30 und 7 Abs 2 ‚soweit‘: Teilbetrag nur, wenn er ohne Rundung aufgeht.
* Fristen mit Handlung an freien Tagen nach dem Zivilrecht (§§ 11, 31), Karfreitag offen; vor 2000 über `GmbHG.Uebergang1980`. Bloßer Zeitablauf (§§ 12, 35) verschiebt nicht.

## Übergangsrecht

| Ereignis | Norm | Stichtag | Regel im Modell | Grenztage |
|---|---|---|---|---|
| Inkrafttreten Stammgesetz | Art 3 Abs 1, 2 | 1. 7. 1996 | Maklervertrag vor dem Stichtag: nicht anwendbar | 30. 6. / 1. 7. 1996 |
| Versicherungsmakler, Altrecht | Art 3 Abs 3 | 30. 6. 1997 | alte Vorschriften bis einschließlich | 30. 6. / 1. 7. 1997 |
| § 30a KSchG | Art 3 Abs 4 | 1. 7. 1996 | Vertragserklärung ab dem Stichtag | 30. 6. / 1. 7. 1996 |
| BGBl I 131/2004 | § 41 Abs 1, 2 | 15. 1. 2005 | Handlung davor alt; Handlung und Vertrag danach neu; sonst offen | 14. / 15. 1. 2005 |
| BGBl I 34/2012 | § 41 | 1. 7. 2012 | ebenso | 30. 6. / 1. 7. 2012 |
| BGBl I 107/2017 | § 41 | 2. 1. / 3. 1. 2018 | § 19 Abs 2 bis einschließlich 2. 1. 2018 | 2. / 3. 1. 2018 |
| BGBl I 112/2018 | § 41 Abs 4 | 29. 12. 2018 | wie 2005 | 28. / 29. 12. 2018 |
| BGBl I 24/2023 (§§ 17a, 18) | § 41 Abs 5 | 1. 7. 2023 | Vertragstag entscheidet (`regime17a`) | 30. 6. / 1. 7. 2023 |
| BGBl I 36/2026 (§§ 34, 39) | § 41 Abs 6 | 20. 11. 2026 | Tag des Kreditvermittlungsvertrags (`regimeKredit`) | 19. / 20. 11. 2026 |

Ohne Vertragstag bleibt jedes Ergebnis `offen`, das von der Fassung abhängt. § 34 Abs 2 Z 2 verweist je nach Vertragstag auf das BWG (bis 10. 6. 2010, als `none`), auf § 9 Abs 2 VKrG oder auf § 20 Abs 2 VKrG 2026. Bei § 39 Abs 2 rechnet das Modell die Zinsgrenze mit dem eingegebenen Zinssatz; vor dem 1. 8. 2002 war es der Eskontzinsfuß, der genaue Umstellungstag ist nicht bestimmt.

## Geänderte veröffentlichte Ergebnisse

| Modul/Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| `Provision.anspruch`, Vertragstag | kein Vertragstag nötig | vor dem 1. 7. 1996 `nichtAnwendbar`, ohne Vertragstag `offen` | Art 3 Abs 2 |
| `Provision.anspruch`, unbekannte Tatsachen | Voreinstellungen (`rechtswirksam := true`, keine Ausschlüsse) ergaben `besteht` | Pflichtfelder; Unbekanntes `offen` | §§ 6, 7 |
| `Provision.anspruch`, Verdienstlichkeit | im Feld `geschaeftDurchTaetigkeit` mit dem Zustandekommen zusammengefasst | eigenes Merkmal, Grund `nichtVerdienstlich` | § 6 Abs 1 |
| `Provision.anspruch`, Nichtausführung | `entfallen`, sobald nicht vom Auftraggeber zu vertreten | bei Leistungsverzug des Dritten auch Nachweis der Schritte; Teilausfall `teilweiseEntfallen` | § 7 Abs 2 |
| `Provision.vomWohnungssuchenden`, ältere Verträge | heutige Regel auch für Verträge vor dem 1. 7. 2023 | `altesRecht`, ohne Vertragstag `offen` | § 41 Abs 5 |
| `Provision.vomWohnungssuchenden`, unbekannte Ausnahmen | als nicht vorliegend behandelt (`moeglich`) | `offen` | § 17a Abs 3 |

`KSchG.Immobiliengeschaefte.maessigungMoeglich`, die Sätze in `Faelle/ErsteWohnung` und die bestehende Mietwohnungsfrage liefern dieselben Ergebnisse; die Frage nennt jetzt den Geltungsbeginn 1. 7. 2023.

## Geänderte Signaturen

* `MaklerG.Provision.Vermittlung`: neue Felder (`maklervertrag`, `zustande`, `verdienstlichUndUrsaechlich`, `ausfuehrung` u. a.), alle ohne Voreinstellung; `geschaeftDurchTaetigkeit`, `gleichwertigesGeschaeft`, `maklerIstPartner`, `naheverhaeltnis`, `hingewiesen`, `nichtAusgefuehrtOhneVertretenMuessen` entfallen.
* `MaklerG.Provision.Wohnungsmiete`: `maklervertrag` neu, Felder `Option` oder `Wertung`; `Zulaessigkeit` mit `altesRecht` und `offen`; `Anspruch` mit `teilweiseEntfallen`, `nichtAnwendbar`, `offen`.
* Entfallene Sätze: `beispiele`, `beispiele_wohnungsmiete`.
* `KSchG.Immobiliengeschaefte` importiert `MaklerG.Allgemein`; Signatur von `maessigungMoeglich` unverändert.

## Nicht modelliert

* `p4/abs2`, `p19/abs1/satz2`, `p24/abs1` und `abs2`, `abs3/satz2` (Buchführung ohne Rechtsfolge), `p26/abs4` (in `Handelsmakler` gerechnet), `p29/t1/satz1`, `p34/abs1/satz2`, `p39/abs5`, `p17a/abs4/satz2`, `p17a/abs5/s1`, `art3/abs5` bis `abs9`, `art1`. Begründungen in den Modulköpfen.
* Außerhalb des Gesetzes: ImmMV (nur Verweis), GewO, BWG, VKrG, HVG 1921, HGB.
* Das Gesetz enthält in §§ 33 bis 40 weder ein Widerrufsrecht noch eine gesetzliche Höchstprovision; die Höchstprovision ist nach § 34 Abs 2 Z 2 zu vereinbaren.

## Befunde

* § 11 Satz 2: Wortlaut und RS0127104 gehen auseinander.
* Art 3 Abs 2 und 3: Ein vor dem 1. 7. 1996 geschlossenes Versicherungsmakler-Verhältnis hat nach dem 30. 6. 1997 nach dem Wortlaut weder das alte noch das neue Recht.
* § 39 Abs 2 Z 2: Bei negativem Basiszinssatz wäre die Zinsgrenze negativ; das Modell rechnet 0 (Annahme).

## Rechtsprechung

Alle 69 Rechtssätze der Vorbereitung sind in den Modulköpfen eingeordnet (modelliert, gelesen und nicht modelliert, oder gestrichen). VwGH: Ro 2025/15/0017 (Einkommensteuer, § 26 Abs 1). VfGH: G168/2024 (§ 17a, Aufhebung abgelehnt).

## Mutation

`tools/mutiere.py` über alle zehn Module (`-j 1`): 608 Mutanten, 540 gültig, 531 getötet, 9 überlebt, 68 ungültig. Ein erster Lauf hatte 34 Überlebende; die Lücken sind durch Testfälle geschlossen. Die 9 verbliebenen sind gleichwertig:

| Stelle | Mutant | Warum gleichwertig |
|---|---|---|
| `Allgemein.maessigungNebenHerausgabe` | Argumente getauscht | `und` ist kommutativ |
| `Handelsmakler.schlussnotePflicht` | Argumente getauscht | `und` ist kommutativ |
| `Hoehe.fristbeginn` | `lt` als `le` mit getauschten Zweigen | bei Gleichheit liefern beide Zweige denselben Tag |
| `Versicherungsmakler.pflicht27 .bemuehen` (4) | andere Eingaben an `bemuehenPflicht` | mit `versicherungsmakler = true` ist das Ergebnis immer `ja` |
| `Versicherungsmakler.ueberwiegenNach30` | `getD i true` | `i` liegt immer in der Liste |
| `Versicherungsmakler.widerspruchUndAussonderung` | Vertrag und Handlung getauscht | das alte Ergebnis ist `offen`, ebenso das bei offenem Regime |

Ohne gültigen Mutanten oder ohne tötbaren Mutanten: `maessigungNebenHerausgabe`, `einParteiMitteilungNoetig`, `anzeigeAnAndereNoetig`, `obergrenze`, `faelligAm`, `regimeTathandlung`, `ueberwiegenNach30`. Für jede wurde ein eigener Mutant von Hand gebaut; alle sieben brechen einen Satz.

Sätze ohne brechenden Mutanten: `maessigung_bleibt_unberuehrt`, `rahmenvereinbarung_unerheblich`, `aufwand_unabhaengig_vom_geschaeft` (Unerheblichkeit einer Eingabe), `faelligkeit_grenze`, `maessigung_15_beispiel` (rechnen über eine andere Funktion), `maklergesetz_novelle_nach_stammfassung` (Vergleich zweier Jahreszahlen).

## Prüfungen

`check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py`: Exit 0. Geänderte Module und direkte Aufrufer bauen mit `--wfail`.

Kein Gate und kein Vollbau. `kernlogik.py` meldet, dass der Bestand in `verify/bool_defaults.json` für `MaklerG/Provision.lean` von 12 auf 0 gesenkt werden kann; `verify/` ist nicht geändert.

## Nicht geprüft

* Kundmachungstag von BGBl I 112/2018 am BGBl selbst.
* 1Ob384/97w (Volltexttreffer zum 1. 7. 1996) und VfGH V105/2017 (ImmMV) nicht gelesen; die übrigen VwGH-Volltexttreffer nur nach dem Titel eingeordnet.
* Der Übergang 2010 bei §§ 34 und 39 und der Wechsel vom Eskont- zum Basiszinssatz.
* Selbsttests in `check_sources.sh` und der Link-Check der Webseite (macht das Gate).
