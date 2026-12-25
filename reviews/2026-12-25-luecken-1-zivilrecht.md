# Paketbericht Lücken 1, Zivilrecht: ABGB, KSchG, MRG, EheG (25. 12. 2026)

Die Bestimmungen galten als erfasst, weil ein Modul eines anderen Gesetzes, ein Fall oder eine Prüfung sie nennt. Das Paket rechnet, was im eigenen Gesetz fehlte.

## Bestand vor dem Paket

| Bestimmung | wo schon gerechnet | was fehlte, jetzt in |
| --- | --- | --- |
| § 922 ABGB | `VGG/Mangel` (VGG), `ABGB/GewaehrleistungFaelle` (§ 923) | Vertragsgemäßheit und öffentliche Äußerungen: `ABGB/Gewaehrleistung` |
| § 924 | `VGG.Frist.beweislage false`, `FAGG/Verbraucherkauf` (Frist) | Gegenbeweis, Verhältnis VGG/ABGB nach Vertragstag: `ABGB/Gewaehrleistung` |
| § 932 | `ABGB/MangelSchadenersatz` (Geldersatz § 933a), `VGG/Behelfe` | Behelfe des ABGB: `ABGB/Gewaehrleistung` |
| § 933b | `VGG/Rueckgriff` | frühere Übergeber der Kette, Streitverkündigung; Rechtsprechung: erweitert `VGG/Rueckgriff` |
| § 1096 | `MRG/Mietvertrag` (nur Verzicht), `WGG/ErhaltungVerbesserung` (WGG) | Erhaltung, Zinsbefreiung, Höhe, Pächter: `ABGB/BestandErhaltungZinsbefreiung` |
| § 1109 | nur genannt (`ZPO/Raeumungsfrist573`) | Zustand, Einwände: ebenda |
| § 1210 | `VerG/Mitgliedschaft` (Vereinsausschluss), `UGB/OGAufloesung` (§ 133 UGB, gleicher Wortlaut) | GesbR: erweitert `ABGB/GesbRAufloesung` |
| § 1323 | nicht gerechnet | `ABGB/Naturalersatz` |
| § 41 | `EheG/Eheverbote` (Linie, Seitengrad), Grad als Eingabe in `EPG`, `EO`, `NO` | Grad auch in gerader Linie, Schwägerschaft, § 43 Abs 3 EPG: `ABGB/VerwandtschaftGrade` |
| § 44, § 137 | nur genannt | `ABGB/VerwandtschaftGrade` |
| § 9 | nur zitiert | erweitert `ABGB/EinleitungGeltung` |
| § 536 | `TEG/Todeszeitpunkt` (Abs 2 beim gleichzeitigen Tod) | Tag des Erbanfalls, Bedingung: `ABGB/ErbanfallSicherheiten` |
| § 538, § 1374 | nicht gerechnet | ebenda |
| §§ 9a bis 9c KSchG | `VGG/Garantie` | Geltung ab 1. 10. 2026, Begriffe, § 9b Abs 4 und 5, Anhang II: `KSchG/Herstellerreparatur` |
| § 24 MRG | genannt in `HeizKG/Verhaeltnis` | `MRG/Gemeinschaftsanlagen` |
| § 49k MRG | `Pruefungen/Mietvertragscheck`, `WGG/Mietrecht` | `MRG/Uebergang5Milg` |
| § 22 EheG | nicht gerechnet (`EheG/Nichtigkeitsklage`: Klageberechtigung) | `EheG/NichtigkeitEhefaehigkeit` |

§ 9b KSchG hat nur die Absätze 1 bis 6 (der Auftrag nannte 4 bis 9).

## Verhältnis zu vorhandenen Modulen

* **VGG:** Für Verbraucherkauf und digitale Leistungen ab 2022 gilt das VGG (`regelwerk`, über `VGG.Geltungsbereich.anwendung`). `uebergabelage` rechnet die Sechsmonatsfrist mit `VGG.Frist.beweislage false`.
* **§ 933a und § 932:** `sekundaer` benutzt `satz2 .jeweils` und `satz3` aus `ABGB/MangelSchadenersatz`; die Übereinstimmung ist `sekundaer_wie_geldersatz`.
* **§ 1210:** `aufloesungsklage` benutzt die Funktionen zu § 133 UGB.
* **§ 24 MRG:** Der Anteil ist `MRG.Hauptmietzinserhoehung.kostenanteil` (§ 17 Abs 1).
* **§ 49k MRG:** `neueFassung29` stimmt beim Abschluss mit `Pruefungen.Mietvertragscheck.ab2026` überein (Satz). `MRG/Mietvertrag` (Prüfung 2) rechnet die Befristung stets nach neuem Recht, wie dort beschrieben; nicht geändert. `WGG/Mietrecht` und die Fragen zur Mietvertragsprüfung: kein Widerspruch gesehen, nur Fundstellen gelesen.
* **§ 22 EheG:** `EMRK/Eheschliessung` und `Praxisfaelle/EheMindestalter` nennen die Nichtigkeit Minderjähriger; kein Widerspruch.
* **§ 41:** `grad_wie_eheverbot` zeigt die Übereinstimmung mit `EheG/Eheverbote`.

## Lesarten

* § 9b Abs 2 KSchG: Vermarktung unter eigenem Namen für beide Fälle oder nur beim Herstellenlassen (`LesartHersteller`).
* § 933b Abs 3: Streitverkündigung als Fortlaufshemmung um die Dauer des Rechtsstreits, auch für die Grenze von fünf Jahren.
* § 49k Abs 4: Die Ausnahme schützt die vor 2026 vereinbarte Befristung; eine Erneuerung ab 2026 bringt neues Recht.
* § 932: Unverhältnismäßigkeit als Einwand des Übergebers; Verbesserung und Austausch bleiben neben einem Grund des Abs 4 Satz 2 wählbar.
* § 22 EheG: Welche Fassung nach dem 31. 7. 2025 für ältere Ehen gilt, ist nicht geklärt; Eingabe.

## Wortvergleich je Funktion

| Funktion | Stelle | tragende Worte |
| --- | --- | --- |
| `regelwerk` | § 1503 Abs 20 ABGB, § 1 VGG | „nach dem 31. Dezember 2021 geschlossen“ |
| `mangelhaft` | § 922 Abs 1 | „bedungenen oder gewöhnlich vorausgesetzten Eigenschaften“, „Beschreibung, einer Probe oder einem Muster“, „verwendet werden kann“ |
| `aeusserungBindet` | § 922 Abs 2 | „weder kannte noch kennen konnte“, „berichtigt“, „nicht beeinflusst haben konnten“ |
| `uebergabelage` | § 924 | „innerhalb von sechs Monaten“, „bis zum Beweis des Gegenteils“, „unvereinbar“ |
| `sekundaer`, `stehtZu` | § 932 Abs 2, 4 | „Zunächst“, „unmöglich“, „unverhältnismäßig hohen Aufwand“, „sofern es sich nicht um einen geringfügigen Mangel handelt“, „verweigert“ |
| `kettenanspruch`, `verjaehrungEndeMitStreit` | § 933b Abs 1 Satz 2, Abs 3 Satz 2 | „ihrem Nachmann Gewähr geleistet haben“, „für die Dauer des Rechtsstreits gehemmt“ |
| `erhaltung` | § 1096 Abs 1 Satz 1 | „auf eigene Kosten in brauchbarem Stande … zu erhalten“; Abweichung nach RS0021233, RS0126571 |
| `befreitDemGrunde`, `befreiungCent` | § 1096 Abs 1 Satz 2 | „ohne Schuld des Bestandnehmers“, „für die Dauer und in dem Maße“ |
| `verzichtWirksam` | § 1096 Abs 1 Satz 3 | „Miete unbeweglicher Sachen“, „im voraus“ |
| `paechterTraegtCent` | § 1096 Abs 2 | „nur insoweit“ |
| `zustand`, `einwandSchuetzt` | § 1109 | „Inventarium“, „wirtschaftlicher Kultur“, „Weder ein Zurückbehaltungsrecht … Kompensation … Eigentumsrechtes“ |
| `aufloesungsklage` | § 1210 Abs 1, 2 | „Klage eines Gesellschafters“, „vor dem Ablauf“, „wichtiger Grund“, „insbesondere“ |
| `form`, `betragCent` | § 1323 | „nicht thunlich“, „entgangenen Gewinn und die Tilgung der verursachten Beleidigung“ |
| `grad`, `schwaegerGrad` | § 41, § 43 Abs 3 EPG | „Zahl der Zeugungen“, „in eben der Linie und in eben dem Grade“ |
| `vomEhebegriffErfasst` | § 44 | „zwey Personen“ (bis 2018 „verschiedenen Geschlechtes“) |
| `zulaessig` | § 137 Abs 2 Satz 2 | „unzulässig“ |
| `verliertKraft` | § 9 | „so lange …, bis“, „abgeändert oder ausdrücklich aufgehoben“ |
| `anfallstag`, `erwirbt` | § 536 | „mit dem Tod“, „Eintritt einer aufschiebenden Bedingung“, „vor dem Erbanfall verstirbt“ |
| `erbfaehig` | § 538 | „rechtsfähig und erbwürdig“ |
| `mussAnnehmen`, `buergeTauglich` | § 1374 | „höheren Wert als der Hälfte“, „angemessenes Vermögen besitzt und im Inland geklagt werden kann“ |
| `pflichtAm` | § 41a Abs 45 KSchG | „mit 1. Oktober 2026 in Kraft“ |
| `istHersteller`, `istBevollmaechtigter`, `istImporteur`, `istVertreiber` | §§ 9b Abs 2, 9c | Begriffsbestimmungen, siehe Zitate im Modul |
| `reparaturGehoerig`, `ueberholteWareAnbietbar` | § 9b Abs 4, 5 | „unentgeltlich oder zu einem angemessenen Preis“, „angemessenen Zeitraums“, „unmöglich“ |
| `istGemeinschaftsanlage`, `traegtKosten`, `anteil`, `pauschaleEinhebbar` | § 24 Abs 1 bis 2a | RS0069987; „soweit nicht das Heizkostenabrechnungsgesetz“, „die allen Mietern zur Verfügung stehen“, „pauschalierter Form“ |
| `neueFassung2`, `neueFassung16`, `neueFassung29`, `neueFassung37` | § 49k Abs 2 bis 5 | „nach dem 31. Dezember 2025 geschlossen“, „erneuert“, „anhängig gemacht“ |
| `geheilt`, `nichtig` | § 22 EheG | „zur Zeit der Eheschließung nicht ehefähig“, „nach Eintritt der Ehefähigkeit zu erkennen gibt“ |

## Geänderte veröffentlichte Ergebnisse

Keine. Vorhandene Funktionen wurden nicht geändert. In `VGG/Rueckgriff` ist die Angabe, es gebe zu § 933b keinen Rechtssatz, berichtigt (RS0132537, RS0131099, beide zur Fassung vor 2022). Keine Signatur geändert.

## Nicht modelliert

* Fristende an freien Tagen bei § 924 und § 933b (rechnerische Tage).
* §§ 3 und 8 MRG, § 24 Abs 3 MRG, § 932 Abs 3, die Rechtsakte des Anhangs II im Einzelnen, § 137 Abs 1 und Abs 2 Satz 1 und 3, § 22 EheG in der Fassung bis 30. Juni 2018.
* Weitere Punkte im Abschnitt ‚Nicht modelliert‘ jedes Moduls.

## Fragen der Webseite

`Fragen/Gewaehrleistung` (Fahrrad von privat, Waschmaschine beim Hersteller), `Fragen/Miete` (Heizung, Aufzug), `Fragen/FamilieUndEhe` (Cousine).

## Prüfungen

* Gezielt gebaut mit `--wfail`: die neuen und geänderten Module, ihre direkten Aufrufer und die Fragen. **Kein Gate, kein Vollbau, keine Linkprüfung der Webseite** (Auftrag).
* Grün: `check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py`, `stellen.py --streng` (0 Fehler), `hinweise.py --nur-fehler` (0 Fehler).

## Mutation

`tools/mutiere.py -j 1` über die zwölf neuen und geänderten Module, nach Ergänzung von Sätzen erneut über acht davon. Verbleibende Überlebende:

* `schwaegerGrad` (vertauschte Argumente von `grad`), `anteil` (vertauschte Argumente von `traegtKosten`), `nichtig` (vertauschte Argumente von `geheilt`), `betragNachVerschulden` (Gewinn und Beleidigung vertauscht): gleichwertig, die Rechnung ist in diesen Argumenten symmetrisch.
* `gesetzGiltUnabhaengigVonKenntnis` in `ABGB/EinleitungGeltung`: bestand schon vorher, nicht geändert.
* Sätze ohne brechenden Mutanten: `schadloshaltung_ohne_gewinn`, `ausschlussklausel_nichtig_gesbr` (rechnet eine Funktion aus `UGB`); die übrigen in `GesbRAufloesung` und `EinleitungGeltung` bestanden schon.

## Nicht geprüft

* VwGH und VfGH wurden nicht abgefragt. Je Hauptthema wurden in der Justiz nur die ersten Treffer gelistet, einzelne Rechtssätze und wenige Entscheidungen (teilweise nur auszugsweise) gelesen; die Zahlen stehen in den Modulen.
* Keine Judikaturabfrage zu §§ 9, 41, 44, 137, 536, 538, 1374 ABGB, §§ 9a bis 9c KSchG, § 49k MRG.
* Das Erkenntnis VfGH G 258/2017 wurde nicht gelesen.
* Kein unabhängiger Review.
