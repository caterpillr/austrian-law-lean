# Übersichtsseite „Altersgrenzen“ (25. 12. 2026)

## Was dazukam

- `Altersgrenzen/Uebersicht.lean`: 67 Zeilen (nach dem Fix zum Review; vorher 59) (`Zeile`) mit Alter (`alter`) und Zeitpunkt (`beginn`); Sätze je Zeile (`wirkt_ab` und eigene).
- `ASVG/Kindeseigenschaft.lean` (neu): §§ 123 Abs 4, 252, 260 ASVG, mit Stand-Einträgen samt Hash.
- `Fragen/AlterAbWann.lean`: zwei Fragen (Mitversicherung im Studium; Bekenntnis mit zwölf).
- Seite `altersgrenzen.html` (67 Zeilen, Staffel der Frauen, „mit 18“, Jugendschutz) und `uebersichten.html`; Menü „Übersichten“ mit Untermenü aus
  `UEBERSICHT_SEITEN` (darin auch Feiertage und Pflichtexemplare, Adressen unverändert). Test `verify/test_uebersicht_altersgrenzen.py`.

## Zeile → Funktion → Paragraph → Dokumentnummer

„eigener Satz“: Der Wert hängt nicht allein vom Alter ab; ein Satz mit dem Zeilennamen in `Altersgrenzen/Uebersicht.lean` trägt ihn.

| Zeile | Funktion | Paragraph | NOR |
|---|---|---|---|
| 0 ungeboren | `eigener Satz` | § 22 ABGB | NOR12017712 |
| 5 kindergartenpflicht | `eigener Satz` | § 19a NÖ KG 2006, § 3a Oö. KBBG | LNO40064971 |
| 6 schulbeginn | `eigener Satz` | § 2 Schulpflichtgesetz | NOR40197105 |
| 7 genehmigtesGeschaeft | `Altersgrenzen.erreicht .geschaeftMitGenehmigung` | § 865 ABGB | NOR40193077 |
| 10 religionAnhoeren | `RelKEG.Kindererziehung.anzuhoeren` | § 2 Kindererziehungsgesetz | NOR12121494 |
| 12 religionNichtGegenWillen | `RelKEG.Kindererziehung.umerziehungNurMitWillen` | § 5 Kindererziehungsgesetz | NOR12121497 |
| 12 fingerabdruck | `PassG.Ausstellung.ohnePapillarlinien` | § 8 Passgesetz | NOR40105904 |
| 13 leichteArbeit | `Altersgrenzen.erreicht .leichteKinderarbeit` | § 5a Kinder- und Jugendbeschäftigungsgesetz | NOR40122532 |
| 14 eigenesGeld | `Altersgrenzen.erreicht .freieVerfuegungEinkommen` | § 170 ABGB | NOR40146782 |
| 14 dienstvertrag | `Altersgrenzen.erreicht .dienstvertragSelbststaendig` | § 171 ABGB | NOR40146783 |
| 14 notarTestament | `Altersgrenzen.erreicht .testamentNotar` | § 569 ABGB | NOR40279765 |
| 14 religionSelbst | `RelKEG.Kindererziehung.religionsmuendig` | § 5 Kindererziehungsgesetz | NOR12121497 |
| 14 behandlung | `eigener Satz` | § 173 ABGB | NOR40192988 |
| 14 deliktsfaehig | `ABGB.KindEinwilligung.deliktsfaehig` | § 176 ABGB | NOR40192989 |
| 14 strafmuendig | `Altersgrenzen.erreicht .gerichtlichStrafmuendigVerbrechen` | § 4 Jugendgerichtsgesetz | NOR40093020 |
| 14 verwaltungsstraf | `Altersgrenzen.erreicht .verwaltungsstrafmuendig` | § 4 Verwaltungsstrafgesetz | NOR40034169 |
| 14 passSelbst | `PassG.Ausstellung.antragsweg` | § 8, § 19 Passgesetz | NOR40105904, NOR40235254 |
| 14 schutzUnmuendige | `StGB.SexuelleIntegritaet.tatbestand206` | § 206; § 207 StGB | NOR40152325, NOR40152326 |
| 15 moped | `Altersgrenzen.erreicht .fuehrerscheinAM` | § 6 Führerscheingesetz | NOR40188561 |
| 15 jugendlich | `Altersgrenzen.erreicht .jugendlicherKJBG` | § 2 Kinder- und Jugendbeschäftigungsgesetz | NOR40044558 |
| 15 schulpflichtEnde | `eigener Satz` | § 3 Schulpflichtgesetz | NOR12121401 |
| 16 waehlenNR | `Altersgrenzen.erreicht .aktivesWahlrechtNR` | Art 26 B-VG | NOR40188240 |
| 16 waehlenEU | `eigener Satz` | § 10 Europawahlordnung | NOR40245521 |
| 16 waehlenLandtag | `eigener Satz` | Art 95 B-VG | NOR40180898 |
| 16 motorradA1 | `Altersgrenzen.erreicht .fuehrerscheinA1` | § 6 Führerscheingesetz | NOR40188561 |
| 16 traktor | `FSG.Mindestalter.alterGenuegt .F` | § 6 Führerscheingesetz | NOR40188561 |
| 16 vergehenPrivileg | `Altersgrenzen.erreicht .keinVergehensprivilegJGG` | § 4 Jugendgerichtsgesetz | NOR40093020 |
| 16 schutz207b | `eigener Satz` | § 207b StGB | NOR40173698 |
| 16 alkohol | `eigener Satz` | — | neun Landesnormen |
| 17 l17 | `Altersgrenzen.erreicht .fuehrerscheinL17` | § 19 Führerscheingesetz | NOR40277409 |
| 17 wehrpflicht | `eigener Satz` | § 10 Wehrgesetz | NOR40218180 |
| 18 volljaehrig | `Altersgrenzen.erreicht .volljaehrig` | § 21 ABGB | NOR40192976 |
| 18 lehrvertrag | `Altersgrenzen.erreicht .lehrvertragSelbststaendig` | § 171 ABGB | NOR40146783 |
| 18 eigenhaendigTestament | `Altersgrenzen.erreicht .testamentEigenhaendig` | § 569 ABGB | NOR40279765 |
| 18 ehe | `Altersgrenzen.erreicht .ehefaehig` | § 1 Ehegesetz | NOR40270601 |
| 18 waehlbarNR | `Altersgrenzen.erreicht .passivesWahlrechtNR` | Art 26 B-VG | NOR40188240 |
| 18 auto | `Altersgrenzen.erreicht .fuehrerscheinB` | § 6 Führerscheingesetz | NOR40188561 |
| 18 motorradA2 | `FSG.Mindestalter.alterGenuegt .A2` | § 6 Führerscheingesetz | NOR40188561 |
| 18 lkwC1 | `FSG.Mindestalter.alterGenuegt .C1` | § 6 Führerscheingesetz | NOR40188561 |
| 18 spielbank | `GSpG.Spielbank.zutritt` | § 25 Glücksspielgesetz | NOR40250726 |
| 18 tabak | `TNRSG.Jugendliche.verkaufVerboten .tabakerzeugnis` | § 2b Tabakgesetz | NOR40279792 |
| 18 schusswaffe | `WaffG.Dokumente.besitzVerboten` | § 11 Waffengesetz | NOR40271899 |
| 18 ausbildungspflichtEnde | `eigener Satz` | § 3 Ausbildungspflichtgesetz | NOR40262640 |
| 18 arbeitsschutzEnde | `KJBG.Altersgrenzen.status` | § 3 Kinder- und Jugendbeschäftigungsgesetz | NOR12113234 |
| 18 familienbeihilfeGrund | `FLAG.Familienbeihilfe.anspruch` | § 2 Familienlastenausgleichsgesetz | NOR40280887 |
| 18 mitversicherungOhneGrund | `ASVG.Kindeseigenschaft.angehoerig` | § 123; § 260 ASVG | NOR40275019, NOR40276438 |
| 20 motorradAVorbesitz | `Altersgrenzen.erreicht .fuehrerscheinAMitVorbesitz` | § 6 Führerscheingesetz | NOR40188561 |
| 21 jungerErwachsenerEnde | `Altersgrenzen.erreicht .nichtMehrJungerErwachsenerJGG` | § 1 Jugendgerichtsgesetz | NOR40221713 |
| 21 lkw | `Altersgrenzen.erreicht .fuehrerscheinC` | § 6 Führerscheingesetz | NOR40188561 |
| 21 waffenKategorieC | `WaffG.Dokumente.waffenbesitzkarteC` | § 35 Waffengesetz | NOR40271917 |
| 24 motorradADirekt | `Altersgrenzen.erreicht .fuehrerscheinADirekt` | § 6 Führerscheingesetz | NOR40188561 |
| 24 bus | `Altersgrenzen.erreicht .fuehrerscheinD` | § 6 Führerscheingesetz | NOR40188561 |
| 24 familienbeihilfeEnde | `FLAG.Familienbeihilfe.anspruch` | § 2 Familienlastenausgleichsgesetz | NOR40280887 |
| 25 familienbeihilfeBehindert | `FLAG.Familienbeihilfe.anspruch` | § 2 Familienlastenausgleichsgesetz | NOR40280887 |
| 25 waffenbesitzkarte | `eigener Satz` | § 21 Waffengesetz | NOR40271908 |
| 25 adoption | `eigener Satz` | § 193 ABGB | NOR40168299 |
| 27 mitversicherungEnde | `ASVG.Kindeseigenschaft.angehoerig` | § 123 ASVG | NOR40275019 |
| 27 waisenpensionEnde | `ASVG.Kindeseigenschaft.waisenpension` | § 252 ASVG | NOR40264354 |
| 33 studienbeihilfe | `StudFG.Beihilfe.altersgrenzeEingehalten` | § 6 Studienförderungsgesetz | NOR40244259 |
| 35 bundespraesident | `eigener Satz` | Art 60 B-VG | NOR40235171 |
| 35 zivildienstEnde | `eigener Satz` | § 7, § 21 Zivildienstgesetz | NOR40263249, NOR40221549 |
| 35 grundwehrdienstEnde | `eigener Satz` | § 20 Wehrgesetz | NOR40218184 |
| 50 wehrpflichtEnde | `eigener Satz` | § 10 Wehrgesetz | NOR40218180 |
| 60 schwerarbeit | `eigener Satz` | § 4 Pensionsgesetz (APG) | NOR40269794 |
| 60 regelpensionFrauen | `eigener Satz` | § 16 Abs 6 APG | NOR40274909 |
| 62 korridor | `eigener Satz` | § 38 Pensionsgesetz (APG) | NOR40269795 |
| 65 regelpensionMaenner | `eigener Satz` | § 253 ASVG | NOR40043193 |

## Auslegungen

- „Vollendet“ heißt ab dem Geburtstag (§ 903 Satz 1 ABGB, Konvention des Repositories); Strafmündigkeit nach JGG und VStG erst am Tag danach.
- Ob „bis zur Vollendung“ den Geburtstag einschließt, bleibt offen (Spannung in `Grundlagen/Lebensalter`); die Seite sagt das.
- Landtagswahl: „16“ ist die bundesverfassungsrechtliche Obergrenze (Art 95 B-VG); im Satz für Kärnten am Landesgesetz bestätigt.
- Mitversicherung und Waisenpension: die übrigen Voraussetzungen (§ 123 Abs 1, 2, 9, 10 ASVG; Pensionsvoraussetzungen) sind angenommen.

## Was fehlt und warum

- Gemeinderatswahl, Rezeptgebühr und Vorsorge: keine Altersregel im Modell (bei der Gemeinderatswahl sagt es die Seite).
- Kindergartenpflicht ist nur für Niederösterreich und Oberösterreich gebunden; die Module zu Tirol und Kärnten hängen an keiner Zeile.
- Das Monatsende der Familienbeihilfe (§ 10 Abs 2 FLAG) rechnet kein Satz der Übersicht.

## Korrekturen

Keine Modulfehler gefunden, daher kein Eintrag in `CORRECTIONS.md`. Am RIS (25. 12.) sind die Dokumentnummern der Zeilen unverändert.
Offen beim Abgleich: neue oder geänderte Rechtssätze zu § 1310 ABGB (1) und § 176 ABGB (2), nicht durchgesehen;
§ 3 BVG Altersgrenzen tritt mit 31. 12. 2033 außer Kraft (bekannt).

## Prüfungen

Eigene Module mit `--wfail` gebaut. `module_erzeugen --pruefen`, `stellen --streng`, `hinweise --nur-fehler`, `kernlogik`, `hash_gate`,
`check_sources.sh --ohne-tests`, `test_ris`, `test_gesetze`, eigener Test, Namen in Spannungen: grün. Beim ersten Stand kam `erwerbslos_24_monate` doppelt vor (Review K3-4); behoben, siehe `_asvg`.
`zitate_gate.py` meldet ein Fehlzitat in `VbgCampG/Bewilligung.lean` (nicht in diesem Paket geändert). Kein Gate, kein Vollbau, kein Astro-Bau
(die Pakete dafür sind nicht installiert); geprüft ist die Ausgabe von `site/build.py --daten`.

## Mutation

Erster Stand (59 Zeilen): `ASVG/Kindeseigenschaft.lean` 44 gültige Mutanten, 43 getötet; `Altersgrenzen/Uebersicht.lean` erster Lauf 234 gültige,
186 getötet, danach Monatsgrenzen der Staffel nachgezogen. Stand nach dem Fix zum Review: siehe „Erledigung“ im Review-Bericht.

## Gate

Volles Gate am 25. Dezember 2026 auf `d882bcd44`: alle Spalten 0, auch die Negativkontrollen (gelaufen, weil `site/build.py` geändert ist).
