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

Außerdem: `KSchG/Immobiliengeschaefte` (Mäßigung aus `MaklerG.Allgemein`; `wirksamAbs1` wird für § 15 benützt), `Fragen/Wohnungskauf` (drei neue Fragen), `Faelle/ErsteWohnung`, `stand/MaklerG-10003415.json`.

## Lesarten und Wertungen

* Nur dort ein `nein`, wo der Wortlaut es trägt; sonst `offen`. Fehlende Angaben sind `Option`, ohne stille Voreinstellungen.
* § 11 Satz 2: Der OGH versteht ‚Kenntnis erlangen konnte‘ als tatsächliche Kenntnis (RS0127104, 8 Ob 68/11z gelesen: Auslegung des Wortlauts, die Frage ist entschieden); `rechtzeitig` folgt ihm. Die Lesart, die auf das Kennenkönnen abstellt, ist als Gegenlesart gerechnet (`rechtzeitigBei .erlangenKonnte`).
* § 15: Zum Tatbestand gehört, ob und mit wem das Geschäft zustande gekommen ist (außer beim Abs 2 Z 1); Verbraucher brauchen die Schriftform des § 31 Abs 1 Z 3 KSchG.
* § 26 Abs 3: Der Ausschluss gilt je Frage (Eingabe, ob die Frage in §§ 43 ff VersVG geregelt ist).
* §§ 27, 28: Information und Beratung in allen Fassungen (§ 28 Satz 1); Dokumentation ab 15. 1. 2005 `ja`, davor `offen`; `pflicht27` und `geschuldet28` antworten dazu aus einer Funktion.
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
| BGBl I 28/2010 (§§ 34, 39) | Art 11 § 1 | 11. 6. 2010 | Vertragstag; keine Übergangsregel für das MaklerG (Art 11 § 2 nur ABGB), Annahme § 5 ABGB | 10. / 11. 6. 2010 |
| BGBl I 131/2004 | § 41 Abs 1, 2 | 15. 1. 2005 | Handlung davor alt; Handlung und Vertrag danach neu; sonst offen | 14. / 15. 1. 2005 |
| BGBl I 34/2012 | § 41 | 1. 7. 2012 | ebenso | 30. 6. / 1. 7. 2012 |
| BGBl I 107/2017 | § 41 | 2. 1. / 3. 1. 2018 | § 19 Abs 2 bis einschließlich 2. 1. 2018 | 2. / 3. 1. 2018 |
| BGBl I 112/2018 | § 41 Abs 4 | 29. 12. 2018 | wie 2005 | 28. / 29. 12. 2018 |
| BGBl I 24/2023 (§§ 17a, 18) | § 41 Abs 5 | 1. 7. 2023 | Vertragstag entscheidet (`regime17a`) | 30. 6. / 1. 7. 2023 |
| BGBl I 36/2026 (§§ 34, 39) | § 41 Abs 6 | 20. 11. 2026 | Tag des Kreditvermittlungsvertrags (`regimeKredit`) | 19. / 20. 11. 2026 |

Jede Funktion mit einem Ergebnis für den konkreten Fall fragt zuerst den Vertragstag ab: vor dem 1. 7. 1996 oder ohne Tag `offen` (`Uebergang.nurAbStamm`; `Provision.anspruch` und `bestimmungenAnwendbar` sagen davor `nichtAnwendbar` bzw `nein`). Begriffe und Teilbausteine, die ihr Modulkopf nennt, prüfen ihn nicht. § 34 Abs 2 Z 2 verweist je nach Vertragstag auf § 33 Abs 2 BWG (bis 10. 6. 2010), auf § 9 Abs 2 VKrG oder auf § 20 Abs 2 VKrG 2026. § 39 Abs 4 (GewO § 136a Abs 1a) ist nur für vom 11. 6. 2010 bis 19. 11. 2026 geschlossene Verträge `ja`, sonst `offen`. Bei § 39 Abs 2 rechnet das Modell die Zinsgrenze mit dem eingegebenen Zinssatz; vor dem 1. 1. 2002 war es der Eskontzinsfuß. Art 3 Abs 2: OGH 1 Ob 384/97w bestätigt, dass Altverträge auch über den Stichtag hinaus dem bisherigen Recht folgen.

## Geänderte veröffentlichte Ergebnisse

| Modul/Norm | Vorher | Nachher | Bestimmung |
|---|---|---|---|
| `Provision.anspruch`, Vertragstag | kein Vertragstag nötig | vor dem 1. 7. 1996 `nichtAnwendbar`, ohne Vertragstag `offen` | Art 3 Abs 2 |
| `Provision.anspruch`, unbekannte Tatsachen | Voreinstellungen (`rechtswirksam := true`, keine Ausschlüsse) ergaben `besteht` | Pflichtfelder; Unbekanntes `offen` | §§ 6, 7 |
| `Provision.anspruch`, Verdienstlichkeit | im Feld `geschaeftDurchTaetigkeit` mit dem Zustandekommen zusammengefasst | eigenes Merkmal, Grund `nichtVerdienstlich` | § 6 Abs 1 |
| `Provision.anspruch`, Nichtausführung | `entfallen`, sobald nicht vom Auftraggeber zu vertreten | bei Leistungsverzug des Dritten auch Nachweis der Schritte; Teilausfall `teilweiseEntfallen` | § 7 Abs 2 |
| `Provision.vomWohnungssuchenden`, ältere Verträge | heutige Regel auch für Verträge vor dem 1. 7. 2023 | `altesRecht`, ohne Vertragstag `offen` | § 41 Abs 5 |
| `Provision.vomWohnungssuchenden`, unbekannte Ausnahmen | als nicht vorliegend behandelt (`moeglich`) | `offen` | § 17a Abs 3 |
| `Provision.vomWohnungssuchenden`, unbekannte Dienstwohnung (`dienstwohnung`) | `false` (keine Dienstwohnung) | `offen` | § 17a Abs 6 |

`KSchG.Immobiliengeschaefte.maessigungMoeglich`, die Sätze in `Faelle/ErsteWohnung` und die bestehende Mietwohnungsfrage liefern dieselben Ergebnisse; die Frage nennt jetzt den Geltungsbeginn 1. 7. 2023.

## Geänderte Signaturen

* `MaklerG.Provision.Vermittlung`: neue Felder (`maklervertrag`, `zustande`, `verdienstlichUndUrsaechlich`, `ausfuehrung` u. a.), alle ohne Voreinstellung; `geschaeftDurchTaetigkeit`, `gleichwertigesGeschaeft`, `maklerIstPartner`, `naheverhaeltnis`, `hingewiesen`, `nichtAusgefuehrtOhneVertretenMuessen` entfallen.
* `MaklerG.Provision.Wohnungsmiete`: `maklervertrag` neu, Felder `Option` oder `Wertung`; `Zulaessigkeit` mit `altesRecht` und `offen`; `Anspruch` mit `teilweiseEntfallen`, `nichtAnwendbar`, `offen`.
* Entfallene Sätze: `beispiele`, `beispiele_wohnungsmiete`.
* Nach dem Review (nur Funktionen, die noch nicht auf `main` waren): Die Funktionen mit einem Ergebnis für den konkreten Fall in `Allgemein`, `Beendigung`, `Hoehe`, `Immobilienmakler` (`vorschriftenAnwendbar`), `Handelsmakler`, `Versicherungsmakler` und `Personalkredit` bekommen als erste Eingabe den Vertragstag. `zulaessigNach15` zusätzlich `verbraucher` und `form`, `Fall15` den Abschluss (neuer Typ `Abschluss`); `bestimmungenAnwendbar` die Eingabe `frageDortGeregelt`; `mitteilungRechtzeitig` den Typ `Mitteilung`; `fristLaeuft` liefert `Wertung`. Entfallen: `maessigungNebenHerausgabe`, `maessigung_bleibt_unberuehrt`, `maessigung_15_beispiel`, `maklergesetz_novelle_nach_stammfassung`, `maklergesetz_kopf_beispiel` und die Konstanten der Fundstellen in `Gesetzeskopf`. Neu: `nurAbStamm`, `dokumentationspflicht`, `zustandeNachAbs2`, `inkraft28von2010`.
* `KSchG.Immobiliengeschaefte` importiert `MaklerG.Allgemein`; Signatur von `maessigungMoeglich` unverändert.

## Nicht modelliert

* `p4/abs2`, `p19/abs1/satz2`, `p24/abs1` und `abs2`, `abs3/satz2` (Buchführung ohne Rechtsfolge), `p26/abs4` (in `Handelsmakler` gerechnet), `p29/t1/satz1`, `p34/abs1/satz2`, `p39/abs5`, `p17a/abs4/satz2`, `p17a/abs5/s1`, `art3/abs5` bis `abs9`, `art1`. Begründungen in den Modulköpfen.
* Außerhalb des Gesetzes: ImmMV (nur Verweis), GewO, BWG, VKrG, HVG 1921, HGB.
* Das Gesetz enthält in §§ 33 bis 40 weder ein Widerrufsrecht noch eine gesetzliche Höchstprovision; die Höchstprovision ist nach § 34 Abs 2 Z 2 zu vereinbaren.

## Befunde

* § 11 Satz 2: Enger Wortsinn und Auslegung des OGH (RS0127104) gehen auseinander; der OGH hat entschieden.
* Art 3 Abs 2 und 3: Für ein vor dem 1. 7. 1996 geschlossenes Versicherungsmakler-Verhältnis fallen nach dem 30. 6. 1997 die in Abs 5 angeführten Vorschriften und das MaklerG weg; das ABGB bleibt. Ob nach der Jahresfrist doch das MaklerG greift, ist Auslegungsfrage; die Materialien sind nicht gelesen.
* § 39 Abs 2 Z 2: Bei negativem Basiszinssatz wäre die Zinsgrenze negativ; das Modell lässt die Höhe offen.

## Rechtsprechung

Alle 69 Rechtssätze der Vorbereitung sind in den Modulköpfen eingeordnet (modelliert, gelesen und nicht modelliert, oder gestrichen). Die Vorbereitung enthielt je Paragraph nur die ersten zehn Treffer. Für §§ 6 (45) und 7 (23) sind die Listen nachgeholt; die für das Modell wichtigen stehen in `Provision` (Rechtssatztexte gelesen, keine Entscheidungen), die übrigen sind nur als Liste gesehen. Bei den anderen Paragraphen bleibt es bei den ersten zehn. 1 Ob 384/97w und 8 Ob 68/11z sind im Entscheidungstext gelesen. VwGH: Ro 2025/15/0017 (Einkommensteuer, § 26 Abs 1). VfGH: G168/2024 (§ 17a, Aufhebung abgelehnt).

## Mutation

`tools/mutiere.py`, `-j 1`. Ein erster Lauf über alle zehn Module hatte 34 Überlebende; die Lücken sind durch Testfälle geschlossen, die verbliebenen waren gleichwertig. Nach der Review-Behebung nur die geänderten Definitionen: 289 Mutanten, 243 gültig, 235 getötet, 8 überlebt, 46 ungültig. Die 8 sind gleichwertig:

| Stelle | Mutant | Warum gleichwertig |
|---|---|---|
| `Handelsmakler.schlussnotePflicht` | Argumente getauscht | `und` ist kommutativ |
| `Versicherungsmakler.dokumentationspflicht` | Vertrag und Handlung getauscht | jede Reihenfolge der beiden Tage führt zum selben Ergebnis |
| `Versicherungsmakler.pflicht27 .bemuehen` (4) | andere Eingaben an `bemuehenPflicht` | mit `versicherungsmakler = true` ist das Ergebnis immer `ja` |
| `Versicherungsmakler.widerspruchUndAussonderung` | Vertrag und Handlung getauscht | das alte Ergebnis ist `offen`, ebenso das bei offenem Regime |
| `Personalkredit.mitteilungRechtzeitig` | Zweig `.offen` liefert `ja` | der Zweig wird nie erreicht: offen ist das Regime nur ohne Vertragstag, und dann antwortet schon `nurAbStamm` mit `offen` |

Ohne gültigen Mutanten unter den geänderten: `einParteiMitteilungNoetig`, `anzeigeAnAndereNoetig`, `faelligAm`; für jede wurde ein Mutant von Hand gebaut, alle drei brechen einen Satz. Aus dem ersten Lauf, unveränderte Definitionen: `Hoehe.fristbeginn` und `Versicherungsmakler.ueberwiegenNach30` je ein gleichwertiger Überlebender; `obergrenze`, `regimeTathandlung`, `ueberwiegenNach30` mit Mutanten von Hand geprüft.

Sätze ohne brechenden Mutanten (erster Lauf): `rahmenvereinbarung_unerheblich`, `aufwand_unabhaengig_vom_geschaeft` (Unerheblichkeit einer Eingabe), `faelligkeit_grenze` (rechnet über eine andere Funktion).

## Prüfungen

`check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py`: Exit 0. Geänderte Module und direkte Aufrufer bauen mit `--wfail`.

Nach der Behebung wieder: die geänderten Module samt Aufrufern mit `--wfail`, `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py --nur-fehler`, `stellen.py --streng` (117/117, 182/182), `kernlogik.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `module_erzeugen.py --pruefen`: alle Exit 0. `verify/bool_defaults.json` auf den neuen Bestand gesenkt (1454 auf 1442). Kein Gate und kein Vollbau.

## Nicht geprüft

* VfGH V105/2017 (ImmMV) nicht gelesen; die übrigen VwGH-Volltexttreffer nur nach dem Titel eingeordnet.
* Die Materialien zu Art III MaklerG; § 5 ABGB als Grundlage der Annahme zum Übergang 2010; der Wechsel vom Eskont- zum Basiszinssatz (BGBl I 98/2001) selbst.
* Selbsttests in `check_sources.sh` und der Link-Check der Webseite (macht das Gate).

## Gate

Volles Gate am 22. 12. 2026 auf 4c9c703a (mit PR #1260 und der geteilten Seite „Spannungen“): alle 18 Prüfungen grün, darunter 31 Negativkontrollen.
