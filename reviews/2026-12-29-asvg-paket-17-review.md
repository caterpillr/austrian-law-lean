# Review: ASVG, Paket 17 (§§ 418 bis 459i), Commit 74d4b57ee

**K1: 2 · K2: 4 · K3: 4 · K4: 6.** Nur gelesen und offline geprüft, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

## K1: falsches Rechtsergebnis

### K1-1 Veranlagung: Dachverband und Pensionsinstitut brauchen die Genehmigung sehr wohl
`AustrianLawLean/ASVG/Vermoegen446.lean:166` (`veranlagung`), `:182` (`derivat`), `:343`, `:349` (Beispiele)

§ 446 Abs 3 Satz 1: „… bei der Österreichischen Gesundheitskasse, der Allgemeinen Unfallversicherungsanstalt, der Pensionsversicherungsanstalt, **dem Pensionsinstitut und dem Dachverband** der Genehmigung …“

`Traeger` kennt nur `oegk`, `auva`, `pva`, `anderer`. Der Docstring nennt Pensionsinstitut und Dachverband in Klammern, der Code gibt für jeden `anderer` `.nichtGeregelt`. Folge: Für den Dachverband (Abs 1 gilt ausdrücklich für ihn) heißt es, Abs 3 nenne keine Genehmigung; der Beschluss ist ohne sie aber unwirksam (RS0127326).

Vorschlag: eigene Fälle für Dachverband und Pensionsinstitut (eigener Typ im Modul oder Erweiterung von `Traeger`, dann die anderen `match` nachziehen), Beispiele `.genehmigungNoetig`. Notlösung: `anderer` auf `.offen` und der Docstring ohne die Klammer.

### K1-2 Voranschlag bei Stimmengleichheit in der Unfallversicherungsanstalt
`AustrianLawLean/ASVG/Vorsitz430.lean:332` (`hvBeschlossen`), `:541` (`hvBeschlossen .voranschlag 15 30 = false`)

§ 435 Abs 3 Satz 2: „Bei Stimmengleichheit gibt seine/ihre Stimme den Ausschlag; dies gilt nicht für die im § 430 Abs. 2, 3a und 4 genannten Vorsitzenden.“ Der HV-Vorsitz der Unfallversicherungsanstalt steht in Abs 3b, hat also den Ausschlag. § 433 Abs 3 verlangt zwei Drittel nur für Z 2 bis 4, nicht für den Voranschlag.

`hvBeschlossen` kennt weder Träger noch Stimme des Vorsitzes und sagt bei 15 zu 15 immer nein. Dasselbe Modul rechnet mit `angenommen .auva 15 15 true = some true` das Gegenteil.

Vorschlag: beim Voranschlag auf `angenommen t ja nein vorsitzStimmtJa` abstützen (`Option Bool`, gültige Stimmen), die Zweidrittelfälle wie bisher; Satz mit dem Gleichstand in AUVA und ÖGK.

## K2: unehrlicher Typ, Umkehrschluss

### K2-1 Verlautbarungen sind auch ohne Verlangen vorzulegen
`AustrianLawLean/ASVG/Aufsicht448.lean:144` (`vorlagepflichtig`), `:333`

§ 449 Abs 3 Satz 1: „… auf Verlangen alle Bücher, … vorzulegen und alle … Mitteilungen zu machen; **alle Verlautbarungen sind der Aufsichtsbehörde unverzüglich zur Kenntnis zu bringen**.“

`aufVerlangen = false` ergibt immer `false`, der Docstring spricht allgemein von „Vorlage- und Mitteilungspflicht“. Vorschlag: Eingabe für die Art (Unterlage oder Verlautbarung) oder Name und Docstring auf Unterlagen einschränken und die Verlautbarungen eigens rechnen.

### K2-2 Gutachten an das AMS ohne die Bedingung „arbeitslos bei Antragstellung“
`AustrianLawLean/ASVG/Mitwirkung457.lean:235` (`gutachtenAnAms`)

§ 459h Abs 2 Satz 1 knüpft an den „Bescheid nach Abs. 1 Z 3“; Abs 1 gilt nur „für Versicherte, die zum Zeitpunkt der Stellung des Antrages … arbeitslos nach § 12 AlVG sind“.

`gutachtenAnAms true false false false = true` auch für Beschäftigte. Der Docstring nennt die Bedingung nicht; `amsDaten` daneben hat sie. Folge: Es sieht aus, als gingen Gutachten jedes Antragstellers ans AMS. Vorschlag: Parameter `arbeitslosBeiAntrag` wie in `amsDaten`, Beispiel mit `false`.

### K2-3 „Jahresbericht geht nicht an die Ministerin“
`AustrianLawLean/ASVG/Vorsitz430.lean:485` (`ministerinZurKenntnis`), Beispiel `ministerinZurKenntnis .jahresbericht = false`

§ 444 Abs 1: „Die Versicherungsträger **und der Dachverband** haben … einen Rechnungsabschluss … und einen Geschäftsbericht zu verfassen und **dem Bundesministerium … vorzulegen**.“ Nach § 441c Abs 3 besteht der Jahresbericht des Dachverbandes aus Rechnungsabschluss und statistischen Nachweisungen (Letztere nach § 444 Abs 2 „zur Verfügung zu stellen“).

`false` liest sich als „muss nicht hin“; richtig ist nur, dass § 441d Abs 2 das für ihn nicht sagt. Auch `.satzungKrankenordnung` ergibt `false`, obwohl die Satzung genehmigt werden muss (§ 455 Abs 1). Vorschlag: `Wertung` mit `offen` statt `nein`, oder `jahresbericht` mit `ja` aus § 444 Abs 1; Docstring auf § 441d Abs 2 beschränken (er ordnet derzeit auch Abs 3 und 2 des § 441c zu, die die Funktion nicht rechnet).

### K2-4 Die Dezemberfrist der Ziele prüft nichts
`AustrianLawLean/ASVG/Vorsitz430.lean:499` (`zieleBeschlossenOrdnungsgemaess`)

§ 441f Abs 2: „spätestens im Dezember eines jeden Jahres … Ziele 1. für das folgende Kalenderjahr …“

`monat ≤ 12` gilt für jeden Monat; ein Beschluss im Jänner des Zieljahres geht als ordnungsgemäß durch, wenn `folgejahrUndMittelfristig` (Inhalt) wahr ist. Das Gegenbeispiel `13` ist kein Kalendermonat. Vorschlag: Beschlussdatum und Zieljahr als Eingaben, `datum.jahr < zieljahr`; Sätze für 31. Dezember und 1. Jänner.

## K3: fehlende Prüfung oder Übersicht

* **K3-1 VfGH:** Die Modulköpfe sagen „VfGH nicht abgefragt“. Abgefragt zu § 420 gibt es u. a.: **G 78/2019 ua** (13. 12. 2019: aufgehoben Eignungstest in § 420 Abs 6 Z 5 samt Abs 7 und 8; in § 449 Abs 2 die 10-Millionen-Grenze; § 449 Abs 4 vorletzter und letzter Satz, Vertagung; in § 456a Abs 2 die Bindung an die Mustergeschäftsordnung; in §§ 441f Abs 1 und 444 Abs 5 die Weisungen) und **G 95/2021** (4. 10. 2023: § 430 Abs 3a letzter Satz aF, Unvereinbarkeit für den HV-Vorsitz, aufgehoben). Ergebnis meiner Gegenprüfung: Keine aufgehobene Regel wird im Modell als geltend gerechnet; Einspruch (§ 448 Abs 4), Aufhebung (§ 449 Abs 1) und „tunlichst“ (§ 432 Abs 1) passen zum Rechtssatz. Vorschlag: beide in die Köpfe von `Aufsicht448` und `Vorsitz430`, Satz im Bericht („G 78/2019 nicht gelesen“) ersetzen.
* **K3-2 SVSG fehlt:** Der Bericht nennt nur GSVG, BSVG, B-KUVG. Das SVSG (Gesetzesnummer 20010531) verweist in § 24 auf §§ 441a und 441b ASVG (ein zweiter Stellvertreter ist **nicht** Mitglied der Konferenz bzw. der Hauptversammlung) und in §§ 31, 37 auf § 441f. Die Zahl 10 in `konferenzMitglieder` bleibt richtig; die Abwandlung gehört in den Kopf von `Vorsitz430` und in den Bericht. NVG und FSVG: in den Gesamtfassungen kein Treffer.
* **K3-3 § 459d Abs 1 Z 3:** `Mitwirkung457.lean:151` (`kindererziehungDaten`) lässt „Namen, Wohnadressen, Geschlecht und Versicherungsnummern der nicht Kinderbetreuungsgeld beziehenden Elternteile“ weg; die Liste liest sich als vollständig. Die Begründung unter `@nicht-modelliert` („Aufzählung wie Z 1 und 2“) trägt nicht. Vorschlag: zehnter Eintrag.
* **K3-4 Doppelbehauptung:** `Fragen/KassenGremienAufsicht.lean:25–27`: „Das gilt auch für Bedienstete eines Versicherungsträgers“, der Satz hat nur die Voraussetzung `abgeordneterOderRegierung`. Vorschlag: zweite Konjunktion mit `bediensteterDesTraegersOderDachverbands`.

## K4: Text und kleine Unschärfen

* **K4-1 Fremdwährung (`Vermoegen446.lean:122`, `:155`, `:166`):** Die Spannung trägt (Z 1 und 2 „in Euro“, Z 4 ohne Währung). Aber dieselbe Staatsanleihe ist als `art 4` `.frei`, als `art 1` `.offen`; nur das Wort „sonstige“ im Feld-Docstring schließt das aus, und es steht nicht im Gesetz. Umgekehrt ergibt `art 1/2`, nicht Euro, Bonität `.nein` `.offen`, obwohl keine Ziffer passt (dann Abs 3). „Verzinslich“ (Z 1, 2, 4) fehlt im Feld-Docstring.
* **K4-2 Befunde (`site/beitraege/befunde/ASVG-17.md`):** Zeile 2: „wesentlich belastende Verträge“ → „Verträge, die die Kasse wesentlich und dauernd belasten“ (§ 432 Abs 3 Z 2: „wesentliche dauernde Belastung“); „Österreichs Krankenkasse“ → „Österreichische Gesundheitskasse“. Zeile 3: „Hauptversammlung der österreichischen Sozialversicherung“ klingt nach dem Dachverband; gemeint sind die Hauptversammlungen von ÖGK, AUVA und PVA. Überschriften 1 bis 3 sind sonst gedeckt, die fünf Fragen verständlich.
* **K4-3 Bedingungen nur im Namen oder gar nicht:** `verfuegungGenehmigungNoetig` (`Aufsicht448.lean:210`): Kündigungsfrist und Unkündbarkeit gelten nur für **Dienst**verträge (§ 451 Abs 3). `informationsveranstaltungNachgewiesen` (`Verwaltungskoerper420.lean:320`): muss „innerhalb von zwölf Monaten“ heißen, ein später Nachweis hilft nach Z 6 nicht. `uebertretungBeiZuverlaessigkeit` (`:419`): nur bundesgesetzliche Zuverlässigkeitsprüfung nach Art 10/11 B-VG. `abs7Entsendung` (`:283`): die Voraussetzungen des § 421 Abs 7 sind keine Eingaben.
* **K4-4 `dachHvAngenommen` (`Vorsitz430.lean:450`):** Gleichstand ergibt `false`; ob § 435 Abs 3 auch in der Dachverbands-HV gilt (§ 441b Abs 2 Satz 2 „wenn gesetzlich nichts anderes bestimmt ist“), ist nicht erörtert. Als Lesart ausweisen oder `offen`. Ebenso `entlastungEntscheidet`: „keine zwei Drittel“ = „Ablehnung“ ist eine Lesart.
* **K4-5 `@key` ohne Rechnung:** u. a. `ministerinZurKenntnis` (`p441c/abs2`, `abs3`), `krankenordnungRegelt` (`p456/abs1/satz2`, Genehmigung). `stellen.py` zählt sie als zugeordnet.
* **K4-6 OGH (`Vermoegen446.lean:20–21`):** Die Rechtsprechung trägt, sogar stärker als beschrieben: 8 Ob 11/11t wendet die zu § 447 Abs 1 entwickelten Grundsätze auf § 446 Abs 3 an und behandelt § 447 Abs 1 als geltenden Genehmigungsvorbehalt. Ergänzen: Das Geschäft ist schwebend unwirksam, der Träger muss die Genehmigung beantragen (1 Ob 13/93, 8 Ob 11/11t). Für Abs 1a (Bestandverträge) bleibt es Analogie.

## Zu den Prüffragen

* **§ 459f:** Abs 2 ab 2027 stimmt (RIS zum 2. 1. 2027: NOR40279635, Abs 1 gleich lautend, „zwei Quartale der vier vorangegangenen Kalenderjahre“, Lesart ausgewiesen). Jahresweiche richtig. Handeintrag `bekannt` mit `notiz`: `tools/stand_daten.py pruefen` OK, `verify/test_ris.py` 90 Tests OK. Kein Fund.
* **§ 424 Abs 2:** Schlussbestimmung („nach dem 1. Jänner 2026“) stimmt mit `rechtskraft.le → offen`.
* **§§ 446/447 fehlende Genehmigung:** trägt (K4-6).
* **Zeitliche Geltung:** Funktionen mit Datum (u. a. `beschwerdeBis`, `enthobenAm`, `amtsVerfuegungZulaessig`, `vorlageFrist`, `erfolgsrechnungRechtzeitig`) antworten auch für Tage vor der erfassten Fassung. Die Modulköpfe behaupten nichts anderes („rechnen die geltende Fassung“); §§ 446a, 447 und 459f Abs 2 sind begrenzt. Kein Fund.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `landesstellen`, `auvaLandesstelle`, `verwaltungsstellen`, `arten` | §§ 418, 419 | stimmt |
| `bestellbar`, `ausgeschlossen`, `stimmen`, `funktionsgebuehrImRahmen` | § 420 | stimmt |
| `entsendungVerteilung`, `stichtagErhebung`, `doppelEntsendung`, `entsendefristGenuegt`, `aufsichtBestellt`, `nachbestellung` | § 421 | stimmt; `abs7Entsendung` K4-3 |
| `ablehnungZulaessig`, `ausuebungAb` | § 422 | stimmt |
| `enthebungPflicht`, `anhoerung`, `enthebendeStelle`, `antragDerStelle`, `beschwerdeBis`, `enthobenAm` | § 423 | stimmt (mehr als 3 bzw. 12 Monate, 6 Monate, 2 Wochen); Z 6 K4-3 |
| `haftet`, `verzichtWirksam`, `aufsichtDarfGeltendMachen`, `strafeTraegtDerTraeger` | § 424 | stimmt |
| `amtsdauerEndeNeu`, `alterFuehrtWeiter` | § 425 | stimmt |
| Zahlen, `hauptversammlungNachAbs2`, `angelobendeStelle` | §§ 426 bis 429, 431 | stimmt (42, 32, 10, 6) |
| `wechselnderVorsitz`, `vorsitzGruppe`, `gewaehlt`, `funktionAb`, `neuwahlNoetig` | § 430 | stimmt |
| `zustaendigesOrgan`, `laufendesGeschaeft`, `personalFuersBuero`, `brauchtBeideGruppen`, `wirksamDoppelt`, `bauBeschlussZulaessig` | §§ 432, 433 | stimmt |
| `hvBeschlossen`, `entlastungEntscheidet` | § 433 Abs 3 | K1-2, K4-4 |
| `beschlussfaehig`, `angenommen`, `beratende`, `aufschieben` | §§ 434 bis 437 | stimmt |
| `konferenzBeschluss`, `dachHv…`, `dachZustaendig`, `ministerinZurKenntnis`, `zieleBeschlossen…` | §§ 441 bis 441g | K2-3, K2-4, K4-4, sonst stimmt |
| Gebarung, Abschluss, Frist | §§ 443, 444 | stimmt (vier Monate) |
| `artErfuellt`, `veranlagung`, `derivat`, `beteiligung…`, `vertragBindet…` | §§ 446, 446a | K1-1, K4-1 |
| `liegenschaft…`, `bestand…` | § 447 | stimmt (3000-fach, unter 500 m², 1000-fach, höchstens 10 Jahre) |
| Fonds | §§ 447a, 447g bis 447i | stimmt (0,8 %, 100 Mio., 20. April, vorletzter Bankarbeitstag, 4 141 253,03, 10 %, 80 Mio.) |
| Aufsicht, Einspruch, Untersuchung, vorläufiger Verwalter | §§ 448 bis 452a | stimmt außer K2-1, K4-3 |
| Satzung, Krankenordnung, Geschäftsordnung | §§ 453 bis 456a | stimmt |
| §§ 457 bis 459c, 459e, 459g, 459i | | stimmt |
| `kindererziehungDaten`, `gutachtenAnAms` | §§ 459d, 459h | K3-3, K2-2 |
| `auslandsbehandlungMelden` | § 459f Abs 2 | stimmt |

## Werkzeuge

`vorpruefung.py`: vier Hinweise (drei [uebersicht], ein [durchreichen]), wie im Bericht begründet. `stellen.py --streng`: 199/199 Absätze, 524/524 Sätze, 0 Fehler, 0 Warnungen. `kernlogik.py`: 0 harte Verstöße (14 Warnungen im Bestand). `zitate.py --offline`: OK.

## Nicht geprüft

Kein Bau, keine Mutation, kein Gate, keine Links. VfGH: Abfrage nur nach Norm § 420 und nur Rechtssätze (G 78/2019, G 95/2021, G 126/2022), keine Volltexte der Erkenntnisse; VfGH zu §§ 448 bis 459i nicht eigens abgefragt; VwGH nicht. OGH: RS0127326, RS0127327, RS0014712, RS0014574 und die einschlägigen Stellen in 8 Ob 11/11t und 1 Ob 13/93; die übrigen zitierten Rechtssätze nicht. Frühere Fassungen nicht gelesen. Fremdgesetze nur nach Verweisen „§ … ASVG“ (GSVG, BSVG, B-KUVG, FSVG, NVG, SVSG); andere Bundes- und Landesgesetze nicht. ASVG-Schlussbestimmungen nur per Textsuche. `ris.py stand --nachziehen` für § 459f nicht probiert.
