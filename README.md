# austrian-law-lean

Österreichisches Recht in [Lean 4](https://lean-lang.org) formalisieren: ein Hobbyprojekt.

> [!WARNING]
> **Haftungsausschluss: inoffiziell, keine Rechtsauskunft.**
>
> Dies ist ein privates Hobby- und Experimentierprojekt. Es ist **keine offizielle Veröffentlichung** und steht in
> **keiner Verbindung** zur Republik Österreich, zum Parlament, zum Bundeskanzleramt, zum RIS oder zu einer anderen
> Behörde oder Institution.
>
> Die Modelle hier sind **bewusst stark vereinfacht und können falsch sein**. Ein Lean-Beweis zeigt nur, dass ein
> Satz **im Modell** gilt, nicht, dass das Modell das Gesetz richtig wiedergibt. Nichts hier ist Rechtsberatung oder
> eine verbindliche Auslegung. Verbindlich sind ausschließlich die im Bundesgesetzblatt bzw. in den
> Landesgesetzblättern kundgemachten Texte. Für rechtliche Fragen wende dich an eine Rechtsanwältin, einen
> Rechtsanwalt oder eine Beratungsstelle.
>
> Nutzung auf eigene Verantwortung, ohne Gewähr und ohne Haftung (siehe auch [LICENSE](LICENSE), §§ 7 und 8).

**Webseite:** <https://dev.harald.schil.ly/austrian-law-lean/>, mit einer Einführung,
[Fragen an das Gesetz](https://dev.harald.schil.ly/austrian-law-lean/fragen.html),
[API-Dokumentation](https://dev.harald.schil.ly/austrian-law-lean/docs/) (doc-gen4) und
[Deklarationskarte](https://dev.harald.schil.ly/austrian-law-lean/leanviz/) (LeanViz).

## Worum es geht

Gesetze bestehen zum großen Teil aus Definitionen und Regeln, die aufeinander verweisen. Die Idee: diese
Definitionen in Lean aufschreiben und dann **Sätze über sie beweisen**, zum Beispiel:

- **Nicht-Leerheit:** Eine Ausnahme oder ein Tatbestand kann überhaupt eintreten (es gibt einen passenden Sachverhalt).
- **Widerspruchsfreiheit:** Zwei Regeln verlangen nicht gleichzeitig Unvereinbares.
- **Lückenlosigkeit:** Jeder Fall wird von irgendeiner Regel erfasst.
- **Eigenschaften:** etwa „ein Nichteigentümer kann kein Eigentum übertragen, außer in den Fällen des § 367 ABGB“.

Schon das Aufschreiben zwingt zur Genauigkeit. Ein Beispiel aus diesem Repo: Das Quorum für Verfassungsgesetze
(Art 44 B-VG) hängt von der Zahl der Mitglieder des Nationalrates ab. Diese Zahl (183) steht aber nicht im B-VG,
sondern in § 1 der Nationalrats-Wahlordnung 1992.

Grenzen, die bewusst in Kauf genommen werden: Unbestimmte Rechtsbegriffe („angemessen“, „wichtiger Grund“),
Ermessen und Auslegung durch Gerichte lassen sich nicht ausdefinieren. Sie werden, wo nötig, als Parameter
modelliert. Gerade das macht sichtbar, wo das Recht auf menschliche Wertung angewiesen ist.

Ziele, Struktur und Langfrist-Plan stehen in [PLAN.md](PLAN.md), die Arbeitsweise für Agenten in
[AGENTS.md](AGENTS.md).

## Inhalt

| Datei | Bestimmungen | Beispiele für Sätze |
|---|---|---|
| [`ABGB/Eigentum.lean`](AustrianLawLean/ABGB/Eigentum.lean) | §§ 366, 367, 380, 442 ABGB, vier Rechtssätze des OGH | `nemo_plus`, `vom_dieb`, `gutglaeubig_braucht_titel`, `nachmann_wissen_schadet_nicht` |
| [`ABGB/Erbrecht.lean`](AustrianLawLean/ABGB/Erbrecht.lean) | §§ 730–741, 744–746, 748, 750, 756–760, 776 ABGB, OGH RS0134927, RS0134583, RS0133874, RS0142811, RS0134105 | `stamm_summe_gleich_anteil`, `gesetzliche_erbfolge_summe_eins`, `ehegatte_neben_einem_elternteil_fuenf_sechstel`, `halbgeschwister_beispiel`, `pflichtteile_summe_hoechstens_halb`, `verzicht_vs_enterbung_760` |
| [`ABGB/Erbunwuerdigkeit.lean`](AustrianLawLean/ABGB/Erbunwuerdigkeit.lean) | §§ 539–542, 770–773, 948–949 ABGB, § 166 StGB, OGH RS0134679, RS0133137, RS0012838, RS0014984, RS0079468, RS0079373, RS0018970 | `familiendiebstahl_166_keine_erbunwuerdigkeit_539`, `strafbefreiender_ruecktritt_verhindert_539`, `verzeihung_heilt_erbunwuerdigkeit_immer`, `verzeihung_enterbung_testierfaehig_vs_unfaehig`, `enkel_treten_bei_erbunwuerdigkeit_ein` |
| [`ABGB/Schenkungsanrechnung.lean`](AustrianLawLean/ABGB/Schenkungsanrechnung.lean) | §§ 509, 551, 752–755, 758, 781–785, 787–791 ABGB, OGH RS0133335, RS0133712, RS0133711, RS0135236, RS0012960, RS0143694, RS0133516, RS0133551 | `kind_schenkung_immer_unbefristet`, `gesetzlicher_erbe_bekommt_maximum_aus_erbteilung_und_pflichtteil`, `pflichtteilsverzicht_schuetzt_beschenkten_755`, `haftung_791_begrenzt_auf_ueberschuss`, `fruchtgenuss_lebenszeit_nicht_hinzuzurechnen_rs0143694` |
| [`ABGB/Geschaeftsfaehigkeit.lean`](AustrianLawLean/ABGB/Geschaeftsfaehigkeit.lean) | §§ 21, 170, 171, 865 ABGB, OGH RS0048073, RS0111332 | `ohne_genehmigung_unwirksam`, `unter_7_hilft_keine_genehmigung`, `lehrvertrag_braucht_genehmigung`, `aelter_nie_weniger` |
| [`ABGB/Testierfaehigkeit.lean`](AustrianLawLean/ABGB/Testierfaehigkeit.lean) | §§ 21 Abs 2, 566, 568, 569, 584 ABGB, OGH RS0021949 | `unmuendig_nie_testierfaehig`, `muendig_minderjaehrig_kein_privattestament`, `ohne_protokoll_ungueltig` |
| [`AngG/Arbeitsvertrag.lean`](AustrianLawLean/AngG/Arbeitsvertrag.lean) | §§ 20, 22, 25–27 AngG, § 1159 ABGB (inkl. Abs 6 freie Dienstnehmer 2026), §§ 2, 4, 5, 7, 12 UrlG, §§ 3, 9–12 AZG, § 2 AVRAG (2024), acht OGH-Rechtssätze | `angg_und_abgb_kuendigungsfrist_identisch`, `ag_kuendigungsfrist_monoton`, `kuendigungsfrist_symmetrie_und_erschwerungsverbot`, `stichtag_entscheidend_nicht_erklaerungstag`, `urlaub_verjaehrt_nicht_ohne_hinweispflicht`, `urlaub_krankheit_3_vs_4_tage`, `ueberstunden_wahlrecht_ab_10_und_50`, `grundgehalt_nie_nur_verweis` |
| [`BVG/Kompetenz.lean`](AustrianLawLean/BVG/Kompetenz.lean) | Art 15 Abs 1 B-VG | `lueckenlos`, `nicht_bund_dann_land` |
| [`BVG/Verfassungsgesetz.lean`](AustrianLawLean/BVG/Verfassungsgesetz.lean) | Art 44 Abs 1 B-VG, § 1 NRWO 1992 | `sperrminoritaet`, Beispiele 62 : 30 und 61 : 31 |
| [`EheG/Ehefaehigkeit.lean`](AustrianLawLean/EheG/Ehefaehigkeit.lean) | § 1 EheG (Fassung seit 1. August 2025), § 21 Abs 2 ABGB | `minderjaehrig_nie_ehefaehig`, `ehefaehig_iff` |
| [`EStG/Absetzbetraege.lean`](AustrianLawLean/EStG/Absetzbetraege.lean) | § 33 Abs 2, 3a, 4–8 EStG 1988 (2026 & ab 2027), Inflationsanpassungsverordnung 2027 § 3, VwGH Ro 2023/13/0017, Ra 2022/15/0057, VfGH VfSlg 19.517/2011 | `gesetzliche_reihenfolge_nie_schlechter`, `reihenfolge_spart_volles_avab`, `ab2027_verlust_einverdiener_paar`, `sechs_monate_weder_avab_noch_aeab`, `erhoehter_vab_grenzbelastung_ueber_55`, `betraege2027_nach_verordnung` |
| [`EStG/Tarif.lean`](AustrianLawLean/EStG/Tarif.lean) | § 33 Abs 1 und § 39 Abs 3 EStG 1988, Inflationsanpassungsverordnung 2027 | `steuerfrei`, `monoton`, `grenzsteuersatz`, `mehr_brutto_mehr_netto`, `ein_cent_mehr`, `tarif2027_nach_verordnung` |
| [`FAGG/Verbraucherkauf.lean`](AustrianLawLean/FAGG/Verbraucherkauf.lean) | §§ 11, 12, 14, 15, 18 FAGG, §§ 3, 10–12 VGG (inkl. Recht auf Reparatur 2026), §§ 922, 924, 932, 933 ABGB, § 9 KSchG, sechs OGH-Rechtssätze | `ohne_belehrung_zweifacher_schutz`, `ruecksendekosten_unabhaengig_von_ruecktrittsbelehrung`, `abhilfe_hinweis_im_mangelfall`, `verbesserung_verlaengert_einmal_auf_36`, `vermutungsfrist_vgg_vs_abgb` |
| [`FSG/Mindestalter.lean`](AustrianLawLean/FSG/Mindestalter.lean) | §§ 6, 19, 20 FSG | `minimum_ist_15`, `stufen_a_aufsteigend`, `klasse_a_dreiraedrig_sonderregel`, `l17_spart_zwei_jahre_ausbildung` |
| [`FSG/Entziehung.lean`](AustrianLawLean/FSG/Entziehung.lean) | § 26 FSG (fixe Dauer und Mindestdauer), VwGH Ra 2025/11/0054, Ra 2025/11/0097 | `nie_unter_gesetzlicher_dauer`, `gesetzliche_dauer_unabhaengig_von_prognose`, `mindestdauer_nur_durch_prognose_verlaengert` |
| [`FSG/Vormerksystem.lean`](AustrianLawLean/FSG/Vormerksystem.lean) | §§ 30a, 30b FSG, § 7 Abs 3 Z 14 und 15 FSG | `fenster_verlaengert_sich`, `nachschulung_verdraengt_massnahme`, `fruehere_vormerkung_nie_milder` |
| [`KFG/Begutachtung.lean`](AustrianLawLean/KFG/Begutachtung.lean) | § 57a Abs 3 KFG („Pickerl“, Fassung bis 18. Mai 2027 und ab 19. Mai 2027), § 132 Abs 37 KFG | `pkw_in_zehn_jahren`, `nachfrist_entfaellt`, `z1_hatte_nie_nachfrist`, `austauschplakette` |
| [`JGG/Strafmuendigkeit.lean`](AustrianLawLean/JGG/Strafmuendigkeit.lean) | §§ 1, 4 JGG 1988, § 17 StGB, OGH RS0103987, RS0120816, RS0127375 | `am_vierzehnten_geburtstag_noch_straflos`, `unmuendig_nie_strafbar`, `vierzehn_vergehen_vs_verbrechen`, `sechzehn_kein_z2_schutz` |
| [`KJBG/Altersgrenzen.lean`](AustrianLawLean/KJBG/Altersgrenzen.lean) | §§ 2, 3, 4, 5, 5a KJBG 1987 | `fuenfzehn_mit_schulpflicht_ist_kind`, `unter_15_mit_lehre_wie_jugendlicher`, `unter_13_keine_ausnahme_5a`, `nachtarbeit_5a_verboten` |
| [`MRG/Mietvertrag.lean`](AustrianLawLean/MRG/Mietvertrag.lean) | §§ 1, 3, 16b, 21, 29, 30 MRG, §§ 879, 1096, 1109 ABGB, § 6 KSchG, sieben OGH-Rechtssätze | `unternehmer_fuenf_jahre_privat_drei_jahre`, `zinsminderungsverzicht_immer_unwirksam`, `pauschale_ausmalpflicht_im_formblatt_nichtig`, `einseitige_wertsicherung_im_verbrauchergeschaeft_unwirksam` |
| [`NRWO/Mandatsverteilung.lean`](AustrianLawLean/NRWO/Mandatsverteilung.lean) | §§ 1, 96, 97, 100, 101, 107 NRWO 1992, VfGH VfSlg 18.036/2006 | `wahlzahl_immer_restmandate`, `wahlzahl_nicht_monoton`, `grundmandat_monoton`, `dhondt_aequivalent_wahlzahl`, `wahlzahl_gesetz_summe_183`, `dhondt_monoton` |
| [`NRWO/Wahlrecht.lean`](AustrianLawLean/NRWO/Wahlrecht.lean) | Art 26 Abs 1 und 4 B-VG, § 21 NRWO 1992 | `waehlbar_dann_wahlberechtigt`, `unter_16`, `wahlalter_luecke` |
| [`StGB/AllgemeinerTeil.lean`](AustrianLawLean/StGB/AllgemeinerTeil.lean) | §§ 3, 7, 10, 15, 16, 17, 57 StGB, OGH RS0088842, RS0089266, RS0089390, RS0089877, RS0090216, RS0090338 | `verbrechen_verjaehrung_mindestens_5_jahre`, `ehre_nicht_notwehrfaehig`, `asthenischer_exzess_ohne_fahrlaessigkeitsdelikt_straflos`, `sthenischer_exzess_greift_nicht`, `fehlgeschlagen_kein_ruecktritt` |
| [`StGB/Delikte.lean`](AustrianLawLean/StGB/Delikte.lean) | §§ 83, 84, 88, 105, 107, 125–129, 141, 142, 146, 147 StGB, OGH RS0143749, RS0093492, RS0118720 | `kv_misshandlung_vs_verletzungsvorsatz`, `fahrlaessige_kv_14_vs_15_tage`, `kellereinbruch_vergehen_wohnungseinbruch_verbrechen`, `entwendung_angehoerige_abs3`, `raub_immer_verbrechen`, `wertgrenzen_symmetrie` |
| [`StVO/Alkohol.lean`](AustrianLawLean/StVO/Alkohol.lean) | §§ 5, 99 Abs 1–1b StVO, §§ 4 Abs 7, 14 Abs 8, 20 Abs 4, 26 Abs 1, 2, 2a, 5, 37a FSG | `blutwert_ist_doppelter_atemluftwert`, `rad_und_auto_bei_0_6_promille`, `hoeherer_wert_nie_mildere_stufe`, `probezeit_0_3_promille`, `wiederholung_nie_kuerzer` |
| [`StVO/Geschwindigkeit.lean`](AustrianLawLean/StVO/Geschwindigkeit.lean) | §§ 20, 99 Abs 2d–2f, 3 StVO, §§ 4 Abs 6, 7 Abs 3 Z 3 und 4, 26 Abs 2a–4 FSG | `autobahn_und_ortsgebiet_41_zu_schnell`, `probefuehrerschein_21_im_ortsgebiet`, `mehr_ueberschreitung_nie_mildere_stufe`, `unter_schwelle_keine_entziehung`, `raser_81_im_ortsgebiet` |
| [`StVO/Vorrang.lean`](AustrianLawLean/StVO/Vorrang.lean) | § 19 StVO, OGH RS0074916, RS0073424 | `vorrang_vertauscht`, `nie_beide`, `einsatzfahrzeug_immer_vorrang`, `rechtsregel_zirkel`, `zeichen_schlaegt_rechtsregel` |
| [`Grundlagen/`](AustrianLawLean/Grundlagen) | Art 2 Abs 2 B-VG, §§ 902, 903 ABGB, OGH RS0103987 | Bundesland, Uhrzeit, Datum (gemeinsamer Kalendertyp mit Tageszählung und Monatsfristen: `toTag_lt`, `toTag_folgetag`, `plusMonate_klemmt`), Lebensalter (`schaltjahr_29_februar`, `geburtstag_zivil_vs_jgg`), Jugendschutz-Grundbegriffe |
| [`WEG/Beschluss.lean`](AustrianLawLean/WEG/Beschluss.lean) | § 24 Abs 4 WEG 2002 | `beide_wege_noetig`, `mindestens_ein_drittel`, `nein_statt_schweigen`, `nie_beides`, `ein_nein_mehr_oeffnet_gericht` |
| [`VerG/Statuten.lean`](AustrianLawLean/VerG/Statuten.lean) | §§ 1, 3, 4, 5, 6, 8, 21 VerG 2002, OGH RS0134379, RS0094154, RS0121457, RS0122426 | `zulaessig_iff`, `ein_personen_vorstand_nie_zulaessig`, `mv_als_schlichtung_nie_zulaessig`, `obmann_schlichtung_nie_zulaessig`, `rechtsweg_nach_sechs_monaten` |
| [`WrJSchG/Begriffe.lean`](AustrianLawLean/WrJSchG/Begriffe.lean) | §§ 3, 4 Wiener Jugendschutzgesetz 2002, § 21 Abs 2 ABGB | `jung_gleich_minderjaehrig`, `begleitperson_unter_18` |
| [`WrJSchG/Ausgehzeiten.lean`](AustrianLawLean/WrJSchG/Ausgehzeiten.lean) | § 8 WrJSchG 2002 | `ab_16_keine_ausgehzeit`, `aelter_nie_strenger` |
| [`WrJSchG/Verbote.lean`](AustrianLawLean/WrJSchG/Verbote.lean) | §§ 9, 10, 11, 11a WrJSchG 2002 | `nikotin_wie_spirituose`, `zu_hause_kein_verbot`, `medizinisch_nehmen_aber_nicht_bekommen`, `pegi_nur_gewerblich` |
| [`WrJSchG/Strafen.lean`](AustrianLawLean/WrJSchG/Strafen.lean) | §§ 12, 12a WrJSchG 2002, § 4 Abs 1 VStG | `jede_tat_hat_folge`, `abs3_und_abs4`, `begleitperson_unter_14`, `testkauf` |
| [`BgldJSchG/`](AustrianLawLean/BgldJSchG/Querschnitt.lean), [`KJSG/`](AustrianLawLean/KJSG/Querschnitt.lean), [`NOeJG/`](AustrianLawLean/NOeJG/Querschnitt.lean), [`OoeJSchG/`](AustrianLawLean/OoeJSchG/Querschnitt.lean), [`SJG/`](AustrianLawLean/SJG/Querschnitt.lean), [`StJG/`](AustrianLawLean/StJG/Querschnitt.lean), [`TJG/`](AustrianLawLean/TJG/Querschnitt.lean), [`VbgKJG/`](AustrianLawLean/VbgKJG/Querschnitt.lean) | Jugendschutzgesetze der acht übrigen Bundesländer (Querschnitt: Ausgehzeiten, Alkohol, Tabak) | `promille_grenze_ab_16` (Ktn), `strenger_als_23_und_1` (OÖ), `kinder_unter_12_bis_21_uhr` (Sbg), `jugendorg_ab_16` (Vbg) |
| [`ABGB/Miteigentum.lean`](AustrianLawLean/ABGB/Miteigentum.lean) | §§ 361, 825, 828 bis 830, 833 bis 836, 838a, 839, 841, 843 ABGB, OGH RS0117159, RS0013440 | `halber_anteil_keine_mehrheit`, `nie_beide_mehrheiten`, `wichtige_veraenderung_mit_rechten`, `verteile_summe_le`, `kopfmehrheit_nicht_anteilsmehrheit` |
| [`ABGB/Nachbarrecht.lean`](AustrianLawLean/ABGB/Nachbarrecht.lean) | §§ 353, 354, 364, 364a, 422, 1319 ABGB | `baum_licht_enger_als_immission`, `genehmigte_anlage_nur_schaden`, `kosten_summe`, `schnitt_baumschutz_geht_vor` |
| [`ABGB/Dienstbarkeiten.lean`](AustrianLawLean/ABGB/Dienstbarkeiten.lean) | §§ 472, 482, 484, 485, 504, 520, 521, 523 ABGB, OGH RS0101793 | `miteigentuemer_allein_unzulaessig`, `alle_teile_ohne_einschraenkung_ist_fruchtgenuss`, `beweislast_beim_klaeger` |
| [`GmbHG/Gruendung.lean`](AustrianLawLean/GmbHG/Gruendung.lean) | §§ 3, 4, 6, 6a, 9a, 10 GmbHG | `viertel_und_fuenftausend`, `vereinfacht_nur_fuer_einzelperson`, `zwei_gruenderinnen_notariatsakt` |
| [`GmbHG/Organe.lean`](AustrianLawLean/GmbHG/Organe.lean) | §§ 15, 18, 20, 25 GmbHG | `gesamtvertretung_ist_standard`, `beschraenkung_nur_innen`, `ausschuettung_nie_sorgfaltsgemaess` |
| [`GmbHG/Gesellschafter.lean`](AustrianLawLean/GmbHG/Gesellschafter.lean) | §§ 34, 35, 36, 39, 50, 76, 82 GmbHG, OGH RS0060256, RS0115336 | `schriftlich_strenger`, `sperre_ist_nichtannahme`, `dreiviertel_sperrminoritaet`, `abtretung_nur_mit_notariatsakt` |
| [`GmbHG/GesellschafterGeschaeftsfuehrer.lean`](AustrianLawLean/GmbHG/GesellschafterGeschaeftsfuehrer.lean) | § 22 Z 2, § 25 EStG, § 4 ASVG, § 2 GSVG, § 1 AlVG, § 1 BMSVG, VwGH Ra 2025/08/0025 | `vier_mal_25_gegen_zwei_mal_50`, `grenze_25_prozent`, `einkunftsart_und_versicherung_laufen_auseinander`, `einfluss_monoton` |
| [`FlexKapGG/Anteile.lean`](AustrianLawLean/FlexKapGG/Anteile.lean) | §§ 1, 3, 4, 5, 7, 9, 10, 11, 12 FlexKapGG | `flexco_kapital_wie_gmbh`, `flexco_form_weiter_als_gmbh`, `schriftlich_weiter_als_gmbh`, `mitverkauf_preis_nie_unter_neupreis` |
| [`WiEReG/Eigentuemer.lean`](AustrianLawLean/WiEReG/Eigentuemer.lean) | §§ 2, 5 WiEReG | `grenze_25_prozent`, `vier_mal_25_niemand`, `direkt_monoton` |
| [`ABGB/Kauf.lean`](AustrianLawLean/ABGB/Kauf.lean) | §§ 425, 431, 432, 1053, 1054, 1055, 1062 ABGB | `stand_eigentuemer_gdw`, `liegenschaft_ohne_einverleibung`, `kein_eigentum_ohne_modus` |
| [`ABGB/Pfandrecht.lean`](AustrianLawLean/ABGB/Pfandrecht.lean) | §§ 440, 447, 448, 449, 451 ABGB | `hypothek_braucht_einverleibung`, `ohne_forderung_kein_pfandrecht` |
| [`GBG/Eintragung.lean`](AustrianLawLean/GBG/Eintragung.lean) | §§ 4, 8, 9, 26, 27, 31, 32, 33 GBG, OGH RS0010950, RS0060642 | `ohne_aufsandung_nicht_einverleibbar`, `privaturkunde_braucht_beglaubigung`, `jeder_mangel_verhindert` |
| [`GBG/Rangordnung.lean`](AustrianLawLean/GBG/Rangordnung.lean) | §§ 29, 53, 55, 56, 57 GBG, § 440 ABGB | `anmerkung_gewinnt_gegen_spaetere`, `nach_frist_normaler_rang`, `rang_nie_spaeter` |
| [`GGG/Eintragungsgebuehr.lean`](AustrianLawLean/GGG/Eintragungsgebuehr.lean) | TP 9 lit b, §§ 26, 26a GGG | `pfandrecht_teurer_als_eigentum`, `beguenstigt_nie_teurer`, `eigentumsgebuehr_monoton` |
| [`GrEStG/Steuer.lean`](AustrianLawLean/GrEStG/Steuer.lean) | §§ 1, 3, 4, 5, 6, 7 GrEStG | `stufentarif_nie_ueber_regeltarif`, `vorerwerbe_nie_guenstiger`, `familie_kauf_ist_unentgeltlich`, `familie_nie_teurer` |
| [`EStG/Immobilienertragsteuer.lean`](AustrianLawLean/EStG/Immobilienertragsteuer.lean) | §§ 30, 30a EStG | `befreiung_unabhaengig_vom_erloes`, `fuenf_von_zehn_genuegt`, `steuer_hoechstens_dreissig_prozent_des_erloeses` |
| [`MaklerG/Provision.lean`](AustrianLawLean/MaklerG/Provision.lean) | §§ 6, 7, 17a MaklerG | `vermieter_zuerst_dann_nie_der_suchende`, `moeglich_nur_bei_erstauftrag_ohne_verflechtung`, `ohne_geschaeft_keine_provision` |
| [`UG/Studium.lean`](AustrianLawLean/UG/Studium.lean) | §§ 54, 59a, 61, 66, 68 UG | `erlischt_monoton`, `beurlaubung_verschiebt_nicht`, `anerkennung_ausserhalb_zaehlt_nicht`, `mindeststudienleistung_loescht` |
| [`UG/Pruefungen.lean`](AustrianLawLean/UG/Pruefungen.lean) | §§ 76, 77 UG, § 66 Abs 4, § 68 Abs 1 Z 3 UG | `grundregel_vier_antritte`, `letzte_pruefung_ein_antritt_mehr`, `antritte_nur_an_derselben_universitaet`, `kommission_nach_zahl` |
| [`UG/Studienbeitrag.lean`](AustrianLawLean/UG/Studienbeitrag.lean) | §§ 62, 91, 92 UG | `innerhalb_toleranz_nichts`, `beihilfe_erlaesst_beitrag`, `drittstaat_immer`, `erlass_betrifft_oeh_nicht` |
| [`HSG/Beitrag.lean`](AustrianLawLean/HSG/Beitrag.lean) | § 38 HSG 2014 | `valorisiert_nie_kleiner`, `oeh_unabhaengig` |
| [`StudFG/Beihilfe.lean`](AustrianLawLean/StudFG/Beihilfe.lean) | §§ 6, 7, 18, 20, 26, 30 bis 32 StudFG | `nach_zwei_semestern_dreissig`, `grenze_erhoeht_sich`, `mehr_abzug_nie_mehr`, `ohne_erfolg_keine_beihilfe` |
| [`StudFG/Studienwechsel.lean`](AustrianLawLean/StudFG/Studienwechsel.lean) | §§ 17, 48, 50, 51 StudFG, VwGH Ra 2022/16/0036, Ro 2023/10/0024, Ra 2024/16/0076 | `wechsel_nach_drittem_schaedlich`, `wechsel_nach_zweitem_unschaedlich`, `eine_pruefung_verkuerzt`, `erloeschen_bei_schaedlichem_wechsel` |
| [`SchPflG/Schulpflicht.lean`](AustrianLawLean/SchPflG/Schulpflicht.lean) | §§ 1, 2, 3, 5, 9, 11, 24, 25 SchPflG | `schulpflichtig_alter`, `beginn_charakterisierung`, `urlaub_braucht_erlaubnis`, `jeder_untersagungsgrund_wirkt`, `strafrahmen_erhoeht` |
| [`APflG/Ausbildungspflicht.lean`](AustrianLawLean/APflG/Ausbildungspflicht.lean) | §§ 1, 3, 4, 5 APflG | `nie_beide`, `keine_luecke`, `schulpflicht_endet_vor_18`, `drei_monate_frei` |
| [`SchUG/Aufsteigen.lean`](AustrianLawLean/SchUG/Aufsteigen.lean) | §§ 18, 19, 20, 22, 23, 25, 27 SchUG | `zwei_nicht_genuegend_nie`, `konferenz_hilft_nur`, `vorjahr_nicht_genuegend_verhindert`, `berechtigung_bleibt`, `fruehwarnung_ohne_einfluss` |
| [`SchUG/Fernbleiben.lean`](AustrianLawLean/SchUG/Fernbleiben.lean) | § 45 SchUG (mit § 9 SchPflG) | `laenger_als_eine_woche_unterschied`, `schulpflichtige_nie_abgemeldet` |
| [`SchUG/Widerspruch.lean`](AustrianLawLean/SchUG/Widerspruch.lean) | §§ 70, 71 SchUG, § 9 Abs 6 SchPflG | `erlaubnis_nicht_anfechtbar`, `richtig_aendert_nichts`, `widerspruch_beispiele` |
| [`SchZG/Schuljahr.lean`](AustrianLawLean/SchZG/Schuljahr.lean) | § 2 SchZG | `schulbeginn_fenster`, `fenster_aneinander` |
| [`EFZG/Krankenstand.lean`](AustrianLawLean/EFZG/Krankenstand.lean) | §§ 2, 3, 4, 5 EFZG | `volleWochen_staffel`, `anspruch_nimmt_nicht_zu`, `unfall_nie_weniger_unter_25`, `kuendigung_im_krankenstand_bleibt` |
| [`AngG/Entgeltfortzahlung.lean`](AustrianLawLean/AngG/Entgeltfortzahlung.lean) | §§ 8, 9 AngG | `angleichung_krankheit`, `angg_widerspricht_efzg_nie`, `angg_sagt_mehr_als_efzg`, `mutterschutz_ende_nie_frueher` |
| [`AngG/AbfertigungAlt.lean`](AustrianLawLean/AngG/AbfertigungAlt.lean) | §§ 23, 23a AngG | `monatsentgelte_monoton`, `gleichlauf_ausschlussgruende`, `faellig_plus_rest`, `mutterschaft_hoechstens_drei` |
| [`BMSVG/Abfertigung.lean`](AustrianLawLean/BMSVG/Abfertigung.lean) | §§ 6, 14, 17, 46 BMSVG | `selbstkuendigung_keine_verfuegung`, `unter_36_monaten_keine_verfuegung`, `beitrag_monoton`, `system_nach_beginn` |
| [`ArbVG/Kuendigungsanfechtung.lean`](AustrianLawLean/ArbVG/Kuendigungsanfechtung.lean) | §§ 105, 107 ArbVG | `zustimmung_schliesst_sozialwidrigkeit_aus`, `motiv_unabhaengig_vom_betriebsrat`, `wartezeit_sechs_monate`, `frist_mit_widerspruch_laenger` |
| [`GlBG/Beendigung.lean`](AustrianLawLean/GlBG/Beendigung.lean) | §§ 3, 12, 15, 17, 26, 29 GlBG | `anfechtungsfrist_14_tage`, `fristen_unabhaengig_vom_grund`, `kurze_frist_bleibt_kurz`, `mindestRestfrist_nie_laenger` |
| [`BAG/Aufloesung.lean`](AustrianLawLean/BAG/Aufloesung.lean) | §§ 15, 15a BAG | `ohne_schriftform_nie_wirksam`, `minderjaehriger_braucht_zustimmung`, `termin15a_nur_12_und_24`, `lehrberechtigter_ohne_mediation` |
| [`KStG/Koerperschaftsteuer.lean`](AustrianLawLean/KStG/Koerperschaftsteuer.lean) | §§ 1, 7, 22, 24 KStG 1988, VwGH Ro 2021/13/0015 | `verlustjahr_zahlt_mindeststeuer`, `zahlung_plus_vortrag`, `zahlung_mindestens_mindeststeuer` |
| [`KStG/Vergleich.lean`](AustrianLawLean/KStG/Vergleich.lean) | GmbH oder Einzelunternehmen (KöSt, KESt, § 33 EStG) | `gesamtbelastung_hoechstens`, `kleiner_gewinn_einzel`, `grenze_unter`, `grenze_ueber` |
| [`EStG/Kapitalertraege.lean`](AustrianLawLean/EStG/Kapitalertraege.lean) | §§ 27, 27a, 93, 94, 95, 97 EStG 1988 | `dividende_gmbh_27_5`, `beispiel_ausschuettung`, `regelbesteuerung_bei_kleinem_einkommen`, `mutter_ohne_abzug` |
| [`UStG/Steuersatz.lean`](AustrianLawLean/UStG/Steuersatz.lean) | § 10 UStG 1994 | `vorrang_niedrigster`, `steuer_monoton`, `steuer_satz_monoton`, `netto_plus_steuer_brutto` |
| [`UStG/Rechnung.lean`](AustrianLawLean/UStG/Rechnung.lean) | § 11 UStG 1994, VwGH Ra 2026/13/0071 | `voll_genuegt_klein`, `klein_ohne_uid_genuegt`, `grenze_400`, `uid_empfaenger_ab_10000`, `reverse_charge_ohne_steuerausweis`, `leistungsdatum_pflicht` |
| [`UStG/Vorsteuer.lean`](AustrianLawLean/UStG/Vorsteuer.lean) | §§ 12, 19 UStG 1994, VwGH Ra 2026/13/0071, Ra 2023/15/0099 | `abzug_braucht_rechnung`, `kein_abzug_ohne_leistungsdatum`, `pkw_kein_abzug`, `reverse_charge_neutral` |
| [`KommStG/Kommunalsteuer.lean`](AustrianLawLean/KommStG/Kommunalsteuer.lean) | §§ 1, 2, 5, 6, 9, 11 KommStG 1993 | `wesentlich_beteiligte_ist_dienstnehmerin`, `steuer_monoton`, `sprung_bei_1460` |
| [`FLAG/Dienstgeberbeitrag.lean`](AustrianLawLean/FLAG/Dienstgeberbeitrag.lean) | § 41 FLAG 1967 | `satz_sinkt`, `beitrag_monoton`, `ab_60_kein_beitrag`, `wesentlich_beteiligt_beitragspflichtig` |
| [`UGB/Unternehmer.lean`](AustrianLawLean/UGB/Unternehmer.lean) | §§ 1 bis 4 UGB | `kraftRechtsform_ist_unternehmer`, `dauerhaft_selbstaendig_ist_unternehmer`, `freiberufler_ohne_eintrag` |
| [`UGB/Rechnungslegung.lean`](AustrianLawLean/UGB/Rechnungslegung.lean) | §§ 189, 221 UGB, UGB-Schwellenwerte-Verordnung, §§ 124, 125 BAO | `unter_schwelle_nie_pflicht`, `zwei_jahre_pflicht_im_vierten`, `klasse_monoton` |
| [`UGB/Maengelruege.lean`](AustrianLawLean/UGB/Maengelruege.lean) | § 377 UGB, OGH RS0122080, RS0127766 | `spaeter_nie_besser`, `verbraucherkauf_keine_ruegepflicht` |
| [`GewO/Gewerbe.lean`](AustrianLawLean/GewO/Gewerbe.lean) | §§ 1, 2, 5, 13, 16, 94, 339 GewO, VwGH Ra 2024/04/0338 | `ausschluss_geht_vor`, `freies_gewerbe_nur_anmeldung`, `grenze_drei_monate` |
| [`UStG/Kleinunternehmer.lean`](AustrianLawLean/UStG/Kleinunternehmer.lean) | § 6 Abs 1 Z 27 und Abs 3, § 12 Abs 3 Z 1 UStG, VwGH Ro 2018/13/0007 | `befreit_monoton`, `toleranz_nicht_im_folgejahr`, `ueber_toleranz`, `verzicht_ueberschattet_grenzen_nicht` |
| [`EStG/Gewinnermittlung.lean`](AustrianLawLean/EStG/Gewinnermittlung.lean) | § 4 Abs 3, § 10 Abs 1, § 41 Abs 1 Z 1 EStG | `grundfreibetrag_hoechstens`, `ust_durchlaufend_gleich_gewinn`, `veranlagung_grenze` |
| [`EStG/Pauschalierung.lean`](AustrianLawLean/EStG/Pauschalierung.lean) | § 17 Abs 1 bis 3a EStG | `deckel_bei_kleinunternehmergrenze`, `pauschal_gdw`, `gewinn_monoton`, `sperrfristen` |
| [`EheG/Scheidung.lean`](AustrianLawLean/EheG/Scheidung.lean) | §§ 49, 55, 55a, 57, 60 EheG, OGH RS0105944 | `einvernehmlich_braucht_beides`, `zerruettung_sechs_jahre_immer`, `verschuldensklage_nach_zehn_jahren_nie` |
| [`EheG/Aufteilung.lean`](AustrianLawLean/EheG/Aufteilung.lean) | §§ 81, 82, 83, 91, 95 EheG | `geschenkte_sache_nicht_aufteilbar`, `geerbte_wohnung_mit_ausnahme_aufteilbar`, `geerbter_hausrat_mit_bedarf_aufteilbar`, `ausgleich_erhaelt_masse`, `aufteilung_nach_einem_jahr_erloschen` |
| [`ABGB/Unterhalt.lean`](AustrianLawLean/ABGB/Unterhalt.lean) | §§ 94, 231 ABGB, OGH RS0057284, RS0047424, RS0047447, RS0047565 | `kindesunterhalt_monoton`, `eigene_einkuenfte_mindern`, `anrechnung_hoechstens_eigeneinkommen`, `lehrling_nicht_null`, `ehegattenunterhalt_sinkt_mit_eigenem_einkommen` |
| [`ABGB/Obsorge.lean`](AustrianLawLean/ABGB/Obsorge.lean) | §§ 138, 177 bis 181, 187 ABGB, OGH RS0130248, RS0130247 | `unverheiratet_nur_mutter`, `scheidung_aendert_obsorge_nicht`, `kontaktrecht_gewalt_untersagt`, `beide_verhindert_niemand_betraut` |
| [`MSchG/Mutterschutz.lean`](AustrianLawLean/MSchG/Mutterschutz.lean) | §§ 3, 5, 10, 15, 15a, 15h, 15i, 15j MSchG | `kuendigung_schwangere_unwirksam`, `kuendigung_nach_entbindung_unwirksam`, `nachmeldung_rettet`, `gesamtschutzfrist_normal`, `gesamtschutzfrist_spaet`, `teilzeit_ohne_drei_jahre_kein_anspruch`, `teilzeit_ohne_haushalt_ausgeschlossen` |
| [`VKG/Karenz.lean`](AustrianLawLean/VKG/Karenz.lean) | §§ 2, 3, 4, 7 VKG (mit §§ 15, 15a MSchG) | `geteilt_hoechstens_24`, `allein_hoechstens_22`, `ueberlapp_hoechstens_23`, `teile_mindestens_zwei_monate` |
| [`KBGG/Kinderbetreuungsgeld.lean`](AustrianLawLean/KBGG/Kinderbetreuungsgeld.lean) | §§ 2, 3, 5, 5b, 6, 24, 24a, 24b, 24d, 51 KBGG | `eae_nie_weniger_als_konto`, `eae_alv_bezug_kein_anspruch`, `bonus_beide_mindestens_124`, `zuverdienst_konto_groesser`, `laenger_weniger_taeglich` |
| [`FLAG/Familienbeihilfe.lean`](AustrianLawLean/FLAG/Familienbeihilfe.lean) | §§ 2, 5, 8, 10 FLAG 1967, VwGH Ra 2023/16/0067 | `studium_ein_semester_toleranz`, `studium_leistungsnachweis`, `studium_anspruch_genau_wenn`, `monatsbetrag_monoton`, `rueckwirkend_hoechstens_60_monate` |
| [`EO/Existenzminimum.lean`](AustrianLawLean/EO/Existenzminimum.lean) | §§ 290, 290a, 290b, 291, 291a EO, § 293 ASVG (Richtsatz), OGH RS0106529, RS0013502 | `pfaendbar_monoton`, `freibetrag_monoton`, `pfaendbar_sinkt_mit_unterhaltspflichten`, `unter_richtsatz_nichts_pfaendbar`, `sonderzahlung_mit_eigenem_freibetrag`, `ueber_hoechstgrenze_ganz_pfaendbar`, `steigerung_ohne_rest` |
| [`EO/Unterhaltsexekution.lean`](AustrianLawLean/EO/Unterhaltsexekution.lean) | § 291b EO, OGH RS0128751, RS0125931 | `unterhaltsexekution_nie_weniger_pfaendbar`, `unterschied_plus_gewoehnlich`, `vorweg_laufender_unterhalt`, `verteilung_summe_hoechstens_unterschied` |
| [`IO/Schuldenregulierung.lean`](AustrianLawLean/IO/Schuldenregulierung.lean) | §§ 181, 182, 193 bis 196, 147 IO, OGH RS0125930, RS0126627, RS0130880 | `zahlungsplan_zulaessig`, `annahme_braucht_beide_mehrheiten`, `weg_abschoepfung_nur_bei_ablehnung` |
| [`IO/Abschoepfung.lean`](AustrianLawLean/IO/Abschoepfung.lean) | §§ 199 bis 203, 210, 211, 213, 283 Abs 9 IO, OGH RS0135278 | `laufzeit_jahre_tilgungsplan_fuenf_abschoepfungsplan`, `abschoepfung_sperre_laenger_als_zahlungsplan_sperre`, `ohne_glaeubigerantrag_keine_abweisung`, `verteilung_summe_hoechstens_betrag`, `verteilung_vorrang`, `verbraucher_nach_stichtag_nur_abschoepfungsplan`, `einstellung_z1_ohne_verschulden` |
| [`VKrG/Verbraucherkredit.lean`](AustrianLawLean/VKrG/Verbraucherkredit.lean) | §§ 25, 28, 29 VKrG 2026, OGH RS0129532 (Analogie) | `ruecktritt_nach_frist`, `spaetere_info_verlaengert`, `hoechstfrist_gilt_immer`, `ruecktritt_ohne_belehrung_unbefristet`, `kuendigungsfrist_ueber_ein_monat_unwirksam`, `bis_10000_keine_entschaedigung`, `entschaedigung_hoechstens_ein_prozent` |
| [`WEG/Begruendung.lean`](AustrianLawLean/WEG/Begruendung.lean) | §§ 2, 3, 5, 9 WEG 2002, OGH RS0114510, RS0153199, RS0129132 | `mindestanteil_noetig`, `zwei_halbe_sind_ein_mindestanteil`, `begruendung_alle_objekte`, `abstellplatz_nach_drei_jahren_frei`, `drei_prozent_grenze`, `zusammenlegung_summe_gleich` |
| [`WEG/Partnerschaft.lean`](AustrianLawLean/WEG/Partnerschaft.lean) | §§ 13, 14 WEG 2002 | `anteil_ohne_vereinbarung`, `verzicht_feilbietung`, `uebernahmspreis_hoechstens_haelfte`, `erlass_kostet_nichts`, `partner_stimmen_nur_gemeinsam` |
| [`WEG/Aenderung.lean`](AustrianLawLean/WEG/Aenderung.lean) | § 16 WEG 2002, OGH RS0083236 | `wallbox_fiktion`, `widerspruch_zu_spaet`, `schnellladen_keine_fiktion`, `widerspruch_verhindert_fiktion`, `fiktion_nie_vor_fristablauf`, `einzelladestation_fuenf_jahre` |
| [`WEG/Verwaltung.lean`](AustrianLawLean/WEG/Verwaltung.lean) | §§ 20, 28, 31, 32 WEG 2002, OGH RS0135279, RS0110524, RS0083193 | `betriebskosten_nach_anteilen`, `vereinbarung_geht_vor`, `verbrauchsbeschluss_zwei_drittel`, `ruecklage_mindestbetrag`, `indexierter_satz_monoton`, `verstoesse_beispiele`, `verbrauchsbeschluss_nur_verbrauch` |
| [`WEG/Minderheit.lean`](AustrianLawLean/WEG/Minderheit.lean) | §§ 24, 25, 29, 30 WEG 2002, OGH RS0108769, RS0112201, RS0130029, RS0121904 | `monatsfrist_ab_anschlag`, `frist_verlaengert_sich`, `aufhebung_beispiele`, `einberufung_verlangen`, `ladung_zwei_wochen`, `hoechstens_haelfte_nie_mehrheit`, `ruecklage_geht_vor_entschaedigung`, `zwei_fristen_zwei_wege` |
| [`WEG/Ausschluss.lean`](AustrianLawLean/WEG/Ausschluss.lean) | § 36 WEG 2002, OGH RS0113758, RS0082929, RS0042786 | `zahlung_rettet`, `mehrheit_ohne_beklagten`, `ohne_mehrheit_kein_ausschluss`, `beeintraechtigter_weg`, `versteigerung_nach_drei_monaten`, `zugerechnet_geringfuegig` |
| [`WEG/Frist.lean`](AustrianLawLean/WEG/Frist.lean) | Hilfsmodul: Kalendertage und Monatsfristen (keine eigene Norm) | `monatsende_wird_geklemmt`, `laengere_frist_umfasst`, `fristende_beispiele` |
| [`MRG/Anwendungsbereich.lean`](AustrianLawLean/MRG/Anwendungsbereich.lean) | § 1 Abs 1 bis 5 MRG (Voll-, Teil-, Ausnahmebereich), OGH RS0066883, RS0069666, RS0133596 | `neubau_nach_1953_nie_voll`, `teil_gilt_kein_richtwert`, `vollausnahme_geht_vor`, `wirtschaftspark_ohne_kaution` |
| [`MRG/Mietzins.lean`](AustrianLawLean/MRG/Mietzins.lean) | §§ 15a, 16 MRG (Richtwert, Kategorie, Lagezuschlag, Befristungsabschlag, Frist), OGH RS0117881, RS0083814 | `befristung_75_prozent`, `befristeter_hoechstzins_nie_hoeher`, `hoechstzins_monoton_im_richtwert`, `lagezuschlag_nie_ueber_grenze`, `ueberpruefung_befristet_nie_kuerzer`, `beispiel_nicht_einstufbar` |
| [`MRG/Wertsicherung.lean`](AustrianLawLean/MRG/Wertsicherung.lean) | § 1 Mieten-Wertsicherungsgesetz, § 16 Abs 9 MRG, OGH RS0135378 | `deckel_2025_ein_prozent`, `deckel_2026_zwei_prozent`, `halbierung_ueber_drei_prozent`, `wirksamer_zins_nie_ueber_hoechstzins` |
| [`MRG/Eintritt.lean`](AustrianLawLean/MRG/Eintritt.lean) | §§ 12, 14 MRG (Abtretung, Eintritt nach dem Tod), OGH RS0069664, RS0107188 | `lebensgefaehrte_eintritt_nicht_abtretung`, `seniorenwohnung_absteigende_ausgeschlossen`, `eintritt_braucht_wohnbeduerfnis_und_haushalt` |
| [`MRG/Kuendigung.lean`](AustrianLawLean/MRG/Kuendigung.lean) | §§ 30, 33 MRG (Kündigungsgründe, Verfahren), OGH RS0042773, RS0107946 | `eigenbedarf_z8_erst_nach_zehn_jahren`, `miteigentuemer_unter_haelfte_kein_eigenbedarf`, `zahlung_hebt_zinsrueckstandskuendigung_auf`, `nur_angefuehrte_gruende_tragen` |
| [`MRG/Abloese.lean`](AustrianLawLean/MRG/Abloese.lean) | § 27 MRG (verbotene Ablösen, Rückforderung, Strafe), OGH RS0069842 | `abloese_bis_gegenwert_zulaessig`, `ueberschuss_ist_rueckforderbar`, `verbotener_betrag_monoton`, `strafe_nie_ueber_22500` |
| [`RichtWG/Richtwert.lean`](AustrianLawLean/RichtWG/Richtwert.lean) | §§ 1, 2, 5 RichtWG, BGBl. II Nr. 81/2023, OGH RS0111204 | `richtwert_2026_hoechstens_ein_prozent`, `richtwert_2027_hoechstens_zwei_prozent`, `richtwerte_2023_ueber_2019`, `normwohnung_gdw_keine_abweichung` |
| [`IO/Insolvenzgruende.lean`](AustrianLawLean/IO/Insolvenzgruende.lean) | §§ 66, 67, 69 IO, OGH RS0064528, RS0064962 | `zahlungsunfaehig_unabhaengig_von_abs3`, `ueberschuldet_braucht_negative_prognose`, `rangruecktritt_hilft`, `frist_sechzig_tage`, `katastrophe_verlaengert`, `sanierung_verlaengert_frist_nicht` |
| [`IO/Sanierung.lean`](AustrianLawLean/IO/Sanierung.lean) | §§ 141, 143, 147, 148, 167, 169, 170 IO, OGH RS0134010 | `beispiele_angebot`, `flucht_juristische_person_enger`, `angehoerige_zustimmung_aendert_nichts`, `eigenverwaltung_strenger`, `eigenverwaltung_90_tage`, `entziehung_monoton` |
| [`IO/InsolvenzGmbH.lean`](AustrianLawLean/IO/InsolvenzGmbH.lean) | § 25 Abs 3 Z 2, § 36 Abs 2 GmbHG, OGH RS0131905, RS0131906, RS0059751 | `zahlung_in_der_frist`, `wortlaut_impliziert_rechtsprechung`, `schaden_le_zahlung`, `einberufung_monoton` |
| [`URG/Reorganisation.lean`](AustrianLawLean/URG/Reorganisation.lean) | §§ 1, 22, 23, 24 URG, OGH RS0120442 | `quote_monoton`, `haftung_gedeckelt`, `gesamtvertretung_nur_ablehnende`, `bericht_im_fenster` |
| [`EKEG/Eigenkapitalersatz.lean`](AustrianLawLean/EKEG/Eigenkapitalersatz.lean) | §§ 1 bis 5, 14 EKEG, OGH RS0133188 | `ohne_krise_nie_ersetzend`, `kennzahlenkrise_braucht_erkennbarkeit`, `beteiligung_unter_25_prozent_frei`, `sperre_ohne_sanierung`, `rueckforderbar_le` |
| [`GrEStG/Anteile.lean`](AustrianLawLean/GrEStG/Anteile.lean) | § 1 Abs 3 bis 5, § 4 Abs 3 und 4, § 7 Abs 1 Z 2 lit c, § 9 Z 3 GrEStG (Share Deal, 75 Prozent seit 1. 7. 2025), VwGH Ra 2021/16/0082, Ro 2022/16/0023 | `schwelle_gesenkt`, `achtzig_prozent_loest_aus`, `stueckweise_innerhalb_sieben_jahre`, `kette_multipliziert`, `familienausnahme_nie_teurer` |
| [`EStG/Vermietung.lean`](AustrianLawLean/EStG/Vermietung.lean) | § 28, § 16 Abs 1 Z 8, § 8 Abs 1 und 1a EStG, § 7 Abs 3 KStG, VwGH Ra 2024/15/0085 | `afa_drei_jahre`, `afa_steigt_nie`, `afa_altbestand`, `gmbh_gewerbebetrieb`, `unentgeltlich_setzt_fort` |
| [`UStG/Vermietung.lean`](AustrianLawLean/UStG/Vermietung.lean) | § 6 Abs 1 Z 16, § 6 Abs 2, § 10 Abs 2 Z 3, § 12 Abs 3 und 10 UStG, VwGH Ra 2019/13/0090 | `wohnung_mit_vorsteuerabzug`, `option_nur_mit_vorsteuerberechtigtem_mieter`, `option_nie_schlechter_bei_vorsteuer`, `berichtigung_hoechstens_ein_zwanzigstel` |
| [`PSG/Privatstiftung.lean`](AustrianLawLean/PSG/Privatstiftung.lean) | §§ 1, 3, 4, 5, 7, 9, 10, 15, 33, 34 PSG, OGH RS0115134, RS0118046, RS0119643 | `widerruf_nur_mit_vorbehalt`, `juristische_person_nie_widerruf`, `mindestvermoegen_grenze`, `begunstigter_nie_im_vorstand` |
| [`PSG/Grunderwerb.lean`](AustrianLawLean/PSG/Grunderwerb.lean) | § 7 Abs 2 GrEStG (Stiftungseingangssteueräquivalent) | `stiftung_zwischen_3_5_und_7_prozent`, `widmung_zinshaus` |
| [`Grundlagen/Bauen.lean`](AustrianLawLean/Grundlagen/Bauen.lean) | Gemeinsame Typen: Vorhaben, Lage, Verfahren (Maße in cm, dm², Liter, Watt) | `Lage.hausgarten` |
| [`WrBO/Querschnitt.lean`](AustrianLawLean/WrBO/Querschnitt.lean) | §§ 60, 62, 62a BO für Wien (Gartenhaus, Pool, PV, Carport, Einfriedung vollständig) | `gartenhaus_randfaelle`, `gartenhaus_frei_monoton`, `pool_frei_nur_wenn`, `pv_bis_15kw_ausserhalb_schutzgebiet_frei`, `nie_anzeige_oder_mitteilung` |
| [`NOeBO/Querschnitt.lean`](AustrianLawLean/NOeBO/Querschnitt.lean) | §§ 14, 15, 17 NÖ BO 2014, VwGH Ra 2026/05/0083 | `gartenhaus_randfaelle`, `pv_nie_bewilligung`, `einfriedung_nie_frei` |
| [`OoeBauO/Querschnitt.lean`](AustrianLawLean/OoeBauO/Querschnitt.lean) | §§ 24, 25, 26 Oö. BauO 1994 | `gartenhaus_randfaelle`, `pool_volumen_egal`, `carport_randfaelle` |
| [`SbgBauPolG/Querschnitt.lean`](AustrianLawLean/SbgBauPolG/Querschnitt.lean) | § 2 Sbg. BauPolG 1997 | `gartenhaus_frei_nur_wenn`, `pv_schutzgebiet_freistehend`, `einfriedung_randfaelle` |
| [`StmkBauG/Querschnitt.lean`](AustrianLawLean/StmkBauG/Querschnitt.lean) | §§ 19, 20, 21 Stmk. BauG, VwGH Ra 2016/06/0149 | `pv_randfaelle`, `melden_nur_mit_abstaenden`, `gartenhaus_randfaelle` |
| [`TBO/Querschnitt.lean`](AustrianLawLean/TBO/Querschnitt.lean) | § 28 TBO 2022, VwGH Ra 2023/06/0154 | `gartenhaus_randfaelle`, `einfriedung_randfaelle`, `carport_nie_frei` |
| [`VbgBauG/Querschnitt.lean`](AustrianLawLean/VbgBauG/Querschnitt.lean) | §§ 18, 19, 20 Vbg. BauG | `gartenhaus_randfaelle`, `ohne_abstaende_bewilligung`, `pool_anzeige` |
| [`KBO/Querschnitt.lean`](AustrianLawLean/KBO/Querschnitt.lean) | §§ 6, 7 K-BO 1996 | `gartenhaus_randfaelle`, `zweiter_carport_bewilligung`, `nie_frei`, `einfriedung_sockel_ueber_50` |
| [`BgldBauG/Querschnitt.lean`](AustrianLawLean/BgldBauG/Querschnitt.lean) | §§ 16, 17 Bgld. BauG 1997 | `gartenhaus_randfaelle`, `ueber_schwelle_none`, `mitteilungsfrist_tage` |
| [`Bauordnung.lean`](AustrianLawLean/Bauordnung.lean) | Ländervergleich der neun Bauordnungen (Gartenhaus, Pool, PV, Carport, Einfriedung) | `gartenhaus_10qm_nie_bewilligung`, `gartenhaus_10qm_frei_nur_in`, `pool_40m3`, `pv_schutzzone_nie_frei` |
| [`BVG/Gesetzgebung.lean`](AustrianLawLean/BVG/Gesetzgebung.lean) | Art 31, 41 bis 49 B-VG: Initiative, Beschluss im Nationalrat, Volksabstimmung, Beurkundung, Kundmachung | `bundesrat_kann_einfaches_gesetz_nicht_verhindern`, `bundesrat_kann_laenderverfassung_verhindern`, `verfassung_strenger`, `gesamtaenderung_braucht_volksabstimmung` |
| [`BVG/Bundesrat.lean`](AustrianLawLean/BVG/Bundesrat.lean) | Art 42 und Art 44 Abs 2 B-VG: Einspruch, Beharrungsbeschluss, Ausnahmen nach Abs 5, Zustimmung des Bundesrates | `einspruch_ist_nur_aufschiebend`, `einspruch_nach_frist_wirkungslos`, `zustimmung_ohne_zweidrittel_fehlt`, `zweidrittel_wie_nationalrat` |
| [`EMRK/Eingriff.lean`](AustrianLawLean/EMRK/Eingriff.lean) | Art 8, 10, 11 EMRK als Eingriffsprüfung (Schutzbereich, Eingriff, Gesetz, Ziel, Verhältnismäßigkeit), VfGH E1446/2025 | `gerechtfertigt_iff`, `ohne_grundlage_nie_gerechtfertigt`, `entscheidet_verhaeltnismaessig` |
| [`StGG/Grundrechte.lean`](AustrianLawLean/StGG/Grundrechte.lean) | Art 2, 5, 6, 12, 13 StGG: Gleichheit und Freiheitsrechte mit Gesetzesvorbehalt | `art12_gilt_nur_fuer_staatsbuerger`, `staatsbuerger_rechte`, `ohne_gesetz_nie_gerechtfertigt`, `gleichheit_haengt_an_sachlichkeit` |
| [`DSG/Grundrecht.lean`](AustrianLawLean/DSG/Grundrecht.lean) | § 1, § 24 DSG, VwGH Ra 2021/04/0009 | `behoerde_braucht_gesetz`, `beschwerde_hoechstens_drei_jahre`, `bvwg_ab_vier_monaten_monoton` |
| [`DSGVO/Betroffenenrechte.lean`](AustrianLawLean/DSGVO/Betroffenenrechte.lean) | Art 12, 15, 17 DSGVO (EUR-Lex, CELEX 32016R0679) | `frist_hoechstens_drei_monate`, `ohne_grund_keine_loeschpflicht`, `ausnahme_sperrt_loeschung` |
| [`MeldeG/Meldepflicht.lean`](AustrianLawLean/MeldeG/Meldepflicht.lean) | §§ 1, 3, 4, 11, 22 MeldeG, VwGH Ra 2023/10/0399 | `anmeldung_hoechstens_drei_tage_nach_einzug`, `ummeldung_abmeldung_mit_anmeldung`, `gleichstand_keine_eindeutige_antwort` |
| [`StbG/Lebensunterhalt.lean`](AustrianLawLean/StbG/Lebensunterhalt.lean) | § 10 Abs 1 Z 7, 1b, 5 StbG, § 293 ASVG | `hoehere_aufwendungen_nie_besser`, `schwelle_genau` |
| [`StbG/Verleihung.lean`](AustrianLawLean/StbG/Verleihung.lean) | §§ 10, 10a, 11, 11a, 12, 15 StbG, VwGH Ro 2025/01/0003 | `anwesenheit_mindestens_vier_fuenftel`, `kuerzesteFrist_le`, `verleihung_setzt_alles_voraus` |
| [`StbG/Verlust.lean`](AustrianLawLean/StbG/Verlust.lean) | § 27 StbG, VwGH Ra 2025/01/0217 | `beibehaltung_schuetzt`, `kind_ab_14_braucht_eigene_zustimmung` |
| [`ABGB/Gesellschaft.lean`](AustrianLawLean/ABGB/Gesellschaft.lean) | §§ 1175, 1176, 1189 bis 1191, 1197, 1199, 1202 ABGB, OGH RS0022210, RS0014571 | `ohne_vertrag_keine_gesbr`, `gesbr_nie_rechtsfaehig`, `ausserordentlich_braucht_einstimmigkeit`, `nachhaftung_monoton` |
| [`UGB/Personengesellschaften.lean`](AustrianLawLean/UGB/Personengesellschaften.lean) | §§ 105, 123, 125, 128, 160, 161, 164, 170 bis 173, 176 UGB, OGH RS0061943, RS0061999 | `kommanditist_nie_mehr_als_haftsumme`, `einlage_befreit`, `rueckzahlung_laesst_haftung_wiederaufleben`, `nach_eintragung_nie_mehr_als_vor` |
| [`VerG/Organe.lean`](AustrianLawLean/VerG/Organe.lean) | §§ 2, 12, 13, 23, 24, 27, 28, 29 VerG 2002, OGH RS0120155, RS0120941 | `ohne_grund_keine_persoenliche_haftung`, `unentgeltlich_leicht_nie_haftbar`, `beschluss_entlastet`, `abwicklung_haelt_rechtsfaehig` |
| [`AktG/Grundzuege.lean`](AustrianLawLean/AktG/Grundzuege.lean) | §§ 1, 7, 8, 28a, 34, 49, 70, 75, 84, 86, 90, 105, 121, 146 AktG, OGH RS0022293, RS0049459 | `mindestkapital_einzahlung`, `satzungsaenderung_strenger_als_einfach`, `aktionaer_nie_mehr_als_ausgabebetrag` |
| [`GenG/Genossenschaft.lean`](AustrianLawLean/GenG/Genossenschaft.lean) | §§ 1 bis 4, 24, 27, 33, 76 GenG, § 1 GenRevG, OGH RS0134481 | `nie_mehr_als_hoechstbetrag`, `ausschluss_nur_einlage`, `zweidrittel_strenger_als_einfach`, `ab_vierzig_arbeitnehmern_jaehrliche_revision` |
| [`AVG/Fristen.lean`](AustrianLawLean/AVG/Fristen.lean) | §§ 32, 33 AVG (Fristberechnung, Wochenende/Feiertag, Postlauf), VwGH Ra 2024/04/0322 | `vier_wochen_gleicher_wochentag`, `samstag_wird_montag`, `verschiebe_nie_frueher`, `neujahr_verschiebt_fristende`, `postlauf_nie_nachteilig` |
| [`AVG/Bescheid.lean`](AustrianLawLean/AVG/Bescheid.lean) | §§ 8, 58, 61, 71 AVG (Parteistellung, Bescheid, Rechtsmittelbelehrung, Wiedereinsetzung) | `belehrung_nie_schaedlich`, `antrag_nach_frist_abgewiesen`, `grobes_verschulden_schliesst_z1_aus`, `wiedereinsetzung_grund_z2` |
| [`ZustG/Zustellung.lean`](AustrianLawLean/ZustG/Zustellung.lean) | §§ 17, 21, 22, 26 ZustG, VwGH Ra 2026/19/0315 | `hinterlegung_beginnt_am_ersten_tag`, `hinterlegung_ohne_verstaendigung_wirkungslos`, `rueckkehr_nie_frueher`, `ohne_nachweis_wochentage` |
| [`VwGVG/Beschwerde.lean`](AustrianLawLean/VwGVG/Beschwerde.lean) | §§ 7, 8, 13, 33 VwGVG | `fristen_wochen`, `binnen_28_tagen_rechtzeitig`, `saeumnis_nicht_vor_fristende`, `aufschiebende_wirkung_beispiele` |
| [`VStG/Verjaehrung.lean`](AustrianLawLean/VStG/Verjaehrung.lean) | §§ 31, 32 VStG, VwGH Ro 2022/02/0026 | `jahr_und_drei_jahre`, `spaetere_handlung_ohne_wirkung`, `fristende_samstag`, `anonymverfuegung_unterbricht_nicht` |
| [`VStG/Strafverfahren.lean`](AustrianLawLean/VStG/Strafverfahren.lean) | §§ 19, 47, 49, 49a, 50 VStG | `rechtsbehelf_nach_verfahrensart`, `straferkenntnis_nie_hoeher`, `anonymverfuegung_beispiele`, `abgekuerzte_verfahren_weniger_gruende` |
| [`BPGG/Pflegegeld.lean`](AustrianLawLean/BPGG/Pflegegeld.lean) | §§ 4, 5, 9 BPGG, Verordnung BGBl. II Nr. 263/2025, OGH RS0109571 | `stufe_monoton`, `stufe_grenzen`, `ueber_180_ohne_merkmal_stufe_4`, `erhoehung_wirkt_frueher` |
| [`ASVG/Pflichtversicherung.lean`](AustrianLawLean/ASVG/Pflichtversicherung.lean) | §§ 4, 5, 7, 18b, 19a ASVG, VwGH Ra 2024/08/0124 | `grenze_genau`, `mehrere_jobs_zusammen`, `lehrling_nie_geringfuegig`, `geringfuegig_antitoton` |
| [`ASVG/Beitragsgrundlage.lean`](AustrianLawLean/ASVG/Beitragsgrundlage.lean) | §§ 44, 45, 49, 51, 108, 293 ASVG | `ueber_hoechstgrundlage_gleich`, `zwei_jobs_je_einzeln`, `anteile_nie_mehr_als_ganzes` |
| [`APG/Pension.lean`](AustrianLawLean/APG/Pension.lean) | § 4, § 16 Abs 6, § 38 Abs 2 APG, § 253 ASVG, OGH RS0129869 | `regelalter_frau_monoton`, `geboren_1965`, `korridor_nie_vor_62`, `korridor_tabelle` |
| [`APG/Pensionskonto.lean`](AustrianLawLean/APG/Pensionskonto.lean) | §§ 5, 11, 12 APG | `teilgutschrift_gedeckelt`, `korridor_zwei_jahre_10_2_prozent`, `zuschlag_ab_36_monaten` |
| [`AlVG/Arbeitslosengeld.lean`](AustrianLawLean/AlVG/Arbeitslosengeld.lean) | §§ 1, 14, 18, 21 AlVG, VwGH Ra 2024/08/0124 | `jung_nie_schlechter`, `bezugsdauer_monoton`, `tagessatz_hoechstens_obergrenze`, `tagessatz_monoton` |
| [`AlVG/Notstandshilfe.lean`](AustrianLawLean/AlVG/Notstandshilfe.lean) | §§ 33, 36 AlVG, VwGH Ra 2024/08/0048 | `notstandshilfe_nie_hoeher`, `notstandshilfe_beispiele` |
| [`ABGB/Schadenersatz.lean`](AustrianLawLean/ABGB/Schadenersatz.lean) | §§ 1293 bis 1298, 1304, 1325, 1489 ABGB, OGH RS0027129, RS0034951 | `ersatzpflichtig_gdw`, `zweifel_bei_vertrag`, `mitverschulden_summe`, `ersatz_monoton_im_anteil`, `schmerzengeld_nur_auf_verlangen`, `spaetere_kenntnis_nie_frueher_verjaehrt` |
| [`ABGB/HaftungDritte.lean`](AustrianLawLean/ABGB/HaftungDritte.lean) | §§ 1313a, 1315, 1319, 1319a, 1320 ABGB, OGH RS0105089, RS0030291 | `halter_ohne_beweis_haftet`, `wegehalter_leicht_haftet_nicht`, `leute_wie_halter`, `halter_entfaellt_nur_mit_beweis` |
| [`EKHG/Haftung.lean`](AustrianLawLean/EKHG/Haftung.lean) | §§ 1, 2, 5, 7, 9, 15, 16 EKHG, OGH RS0058461, RS0153202 | `fehler_verhindert_ausschluss`, `tier_allein_genuegt_nicht`, `kapital_nie_ueber_hoechstbetrag`, `rentengrenze_sinkt_mit_kapital`, `verringerung_summe_hoechstens_hoechstbetrag` |
| [`ABGB/Erwachsenenschutz.lean`](AustrianLawLean/ABGB/Erwachsenenschutz.lean) | §§ 24, 242, 245, 246, 258, 260 bis 274, 865 ABGB, OGH RS0143702, RS0143717 | `hoechstens_eine_art`, `gerichtlich_nur_ohne_andere_moeglichkeit`, `gesetzlich_endet_frueher`, `vertretung_schraenkt_nicht_ein`, `vorrang_der_vorsorge` |
| [`ABGB/ErwachsenenschutzBehandlung.lean`](AustrianLawLean/ABGB/ErwachsenenschutzBehandlung.lean) | §§ 252 bis 257 ABGB | `patientenverfuegung_geht_vor`, `ablehnung_braucht_gericht`, `notfall_keine_zustimmung`, `wohnort_dauerhaft_vorher_gericht` |
| [`PatVG/Patientenverfuegung.lean`](AustrianLawLean/PatVG/Patientenverfuegung.lean) | §§ 2 bis 11 PatVG | `ohne_aufklaerung_nie_verbindlich`, `verfristet_nur_beachtlich`, `bleibt_ohne_erneuerungsmoeglichkeit_verbindlich`, `gewicht_monoton` |
| [`StPO/Diversion.lean`](AustrianLawLean/StPO/Diversion.lean) | §§ 198 bis 205 StPO, OGH RS0126734, RS0124801 | `diversion_nie_bei_mehr_als_5_jahren`, `schwere_schuld_sperrt`, `einstellung_geht_vor`, `diversion_nur_wenn_alles_erfuellt`, `fortsetzung_nach_endgueltigem_ruecktritt` |
| [`StPO/Haft.lean`](AustrianLawLean/StPO/Haft.lean) | §§ 170, 173, 174, 175 StPO, OGH RS0134434, RS0131863, RS0061196 | `uhaft_zulaessig_iff`, `geordnete_verhaeltnisse_keine_fluchtgefahr`, `haftfrist_waechst`, `haftfrist_nach_anklage_unbegrenzt` |
| [`StPO/Rechte.lean`](AustrianLawLean/StPO/Rechte.lean) | §§ 49, 50, 58, 59, 65, 66, 67 StPO, OGH RS0130256, RS0034631 | `privatbeteiligte_haben_alle_opferrechte`, `privatbeteiligt_nur_wenn_opfer`, `nach_einlieferung_keine_beschraenkung`, `erklaerung_zurueckweisung`, `keine_zurueckweisung_wegen_bezifferung_vor_schluss` |
| [`StPO/Beendigung.lean`](AustrianLawLean/StPO/Beendigung.lean) | §§ 31, 190, 191, 284, 294, 463, 466, 467, 489 StPO, OGH RS0124922, RS0099992 | `diversion_nur_ohne_einstellung`, `einstellung192_vor_diversion`, `geringfuegig_nie_ueber_3_jahren`, `berufung_frist_gleich`, `nichtigkeitsbeschwerde_nur_kollegialgericht`, `ausfuehrungsfrist_mindestens_28_tage` |
| [`SPG/Betretungsverbot.lean`](AustrianLawLean/SPG/Betretungsverbot.lean) | § 38a, § 25 Abs 4 SPG, VwGH Ro 2024/01/0008, Ro 2023/01/0009 | `ende_hoechstens_vier_wochen`, `verspaetete_information_zaehlt_nicht`, `ende_gleicher_wochentag`, `samstag_endet_samstag`, `keine_ausnahme_fuer_die_wohnung`, `beratung_ladung_nur_bei_fehlendem_kontakt_oder_teilnahme` |
| [`SPG/Normverdeutlichung.lean`](AustrianLawLean/SPG/Normverdeutlichung.lean) | § 38b SPG | `ohne_prognose_nie`, `wiederholung_nur_nach_stoerung`, `vorfuehrung_nur_wenn_angedroht`, `bescheid_entfaellt_bei_anhaltung` |
| [`EO/Gewaltschutz.lean`](AustrianLawLean/EO/Gewaltschutz.lean) | §§ 382b bis 382e, 382f Abs 4 EO, OGH RS0110446, RS0121302, RS0124434 | `allgemeiner_schutz_ohne_wohnbeduerfnis`, `wohnung_halb_so_lang_wie_allgemein`, `verlaengerung_nur_382c_382d`, `beratungsfristen_wie_spg` |
| [`WaffG/Vorlaeufig.lean`](AustrianLawLean/WaffG/Vorlaeufig.lean) | § 13 WaffG, VwGH Ra 2023/01/0038, Ro 2023/01/0009 | `waffenverbot_ueberdauert_betretungsverbot_ohne_antrag`, `betretungsverbot_nie_laenger_als_waffenverbot`, `befristet_hoechstens_vier_wochen_ab_aussprache`, `annahmen_der_befunde_noetig` |
| [`WaffG/Waffenverbot.lean`](AustrianLawLean/WaffG/Waffenverbot.lean) | § 12 WaffG, VwGH Ra 2025/03/0101, Ra 2023/03/0094 | `getilgt_nur_ab_18_monaten`, `z2_nur_im_naheraum`, `sonstiges_nicht_jedenfalls`, `verfall_nur_ohne_ausnahme`, `entschaedigung_ein_jahr` |
| [`UrhG/Werk.lean`](AustrianLawLean/UrhG/Werk.lean) | §§ 1, 3, 10, 12 UrhG, OGH RS0076367, RS0076587 | `werk_gdw`, `nicht_eigentuemlich_kein_werk`, `eng_impliziert_weit`, `vermutung_widerlegbar` |
| [`UrhG/Schutzdauer.lean`](AustrianLawLean/UrhG/Schutzdauer.lean) | §§ 60, 61, 64, 74 Abs 6 UrhG, OGH RS0105338 | `geschuetzt_gdw`, `miturheber_dazu_nie_kuerzer`, `veroeffentlichung_nie_kuerzer`, `spaete_veroeffentlichung_wirkungslos`, `offenbarung_nie_kuerzer_als_ab_schaffung`, `lichtbild_kuerzer_als_werk`, `werk_urheber_gestorben_1950` |
| [`UrhG/Nutzung.lean`](AustrianLawLean/UrhG/Nutzung.lean) | §§ 42, 42f UrhG, OGH RS0142726, RS0131705, RS0124069 | `rechtswidrige_vorlage_keine_privatkopie`, `zugaenglichmachen_keine_privatkopie`, `kommerziell_nie_abs4`, `schulbuch_nie_schulgebrauch`, `ganzes_buch_privat_vs_schule`, `unveroeffentlichtes_werk_kein_zitat`, `zitat_gdw` |
| [`UrhG/Bildnis.lean`](AustrianLawLean/UrhG/Bildnis.lean) | § 78 UrhG, OGH RS0078128, RS0122148 | `verboten_gdw`, `lebender_angehoerige_egal`, `gestattung_beendet_schutz`, `zustimmung_kein_verbot`, `verbot_setzt_oeffentlichkeit_voraus` |
| [`MedienG/Impressum.lean`](AustrianLawLean/MedienG/Impressum.lean) | §§ 1, 24, 25, 27 MedienG, OGH RS0067533, RS0067510 | `impressum_ohne_offenlegung`, `website_kein_impressum_nach_24`, `kleine_website_weniger_angaben`, `erleichterung_nur_website_und_wiederkehrend`, `strafe_hoechstens` |
| [`MedienG/Gegendarstellung.lean`](AustrianLawLean/MedienG/Gegendarstellung.lean) | §§ 9, 10, 11, 13 MedienG, § 902 ABGB | `fristEnde_nicht_vorher`, `frist_ende_beispiele`, `meinung_kein_anspruch`, `ausschluss_nie_anspruch`, `anspruch_gdw`, `termin_beispiele`, `termin_mit_vorlauf_nie_spaeter` |
| [`MedienG/Entschaedigung.lean`](AustrianLawLean/MedienG/Entschaedigung.lean) | §§ 6, 8 MedienG, OGH RS0111733, RS0115694 | `hoechstpersoenlich_weniger_gruende`, `z2_nur_uebleNachrede`, `parlamentsbericht_schliesst_aus`, `rahmen_nicht_leer`, `rahmen_100000` |
| [`ECG/Informationspflichten.lean`](AustrianLawLean/ECG/Informationspflichten.lean) | §§ 3, 5 ECG, OGH RS0118401, RS0129253 | `geschuldet_ohne_sonderlage`, `sonderlage_nie_weniger_geschuldet`, `nur_email_genuegt_nicht`, `preisauszeichnung_gdw` |
| [`JN/Zustaendigkeit.lean`](AustrianLawLean/JN/Zustaendigkeit.lean) | §§ 49, 50, 54, 65, 66, 81, 88, 104 JN, OGH RS0046466 (Analogie) | `grenze_bezirksgericht`, `mehr_wert_nie_bezirksgericht`, `zinsen_aendern_zustaendigkeit_nicht`, `einlassung_ohne_schutz_heilt_nie` |
| [`ZPO/Verfahrensgang.lean`](AustrianLawLean/ZPO/Verfahrensgang.lean) | §§ 27, 125, 126, 222, 244, 248, 464, 501, 502 ZPO, OGH RS0111425 | `anwaltspflicht_grenze`, `anwaltspflicht_monoton`, `vergleich_hoeheres_gericht_anwalt`, `mahnverfahren_grenze`, `berufungsfrist_mit_beigabe`, `bagatelle_nur_nichtigkeit_und_recht` |
| [`ZPO/Kosten.lean`](AustrianLawLean/ZPO/Kosten.lean) | §§ 41, 43, 45 ZPO | `netto_monoton`, `netto_voller_erfolg`, `anerkenntnis_nie_bei_veranlassung` |
| [`ZPO/Verfahrenshilfe.lean`](AustrianLawLean/ZPO/Verfahrenshilfe.lean) | §§ 63, 64, 66, 71 ZPO, OGH RS0117144 (Analogie) | `befreit_formel`, `mehr_mittel_weniger_befreiung`, `aussichtslos_nie_bewilligt`, `nachzahlung_reihenfolge` |
| [`GGG/Pauschalgebuehr.lean`](AustrianLawLean/GGG/Pauschalgebuehr.lean) | Tarifpost 1, §§ 2, 6, 18 GGG | `gebuehr_monoton`, `ermaessigt_nie_teurer`, `erweiterung_zahlt_nur_differenz`, `arbeitsrecht_bis_2500_gratis` |
| [`VersVG/Obliegenheit.lean`](AustrianLawLean/VersVG/Obliegenheit.lean) | §§ 6, 61 VersVG, OGH RS0079993, RS0086335 | `unverschuldet_nie_leistungsfrei`, `nach_leicht_nie_leistungsfrei`, `ohne_urkunde_keine_folge`, `meldung_nur_bei_vorsatz`, `anteilsleistung_monoton` |
| [`VersVG/Praemienverzug.lean`](AustrianLawLean/VersVG/Praemienverzug.lean) | §§ 38, 39 VersVG, OGH RS0080742 | `erst_ohne_hinweis_folgenlos`, `folge_unwirksame_frist_folgenlos`, `nachholen_nach_versicherungsfall_wirkungslos`, `fiktion_nicht_bei_gezahlter_praemie` |
| [`VersVG/Beendigung.lean`](AustrianLawLean/VersVG/Beendigung.lean) | §§ 5c, 8, 96 VersVG | `ohne_belehrung_nie_verfristet`, `kuendigungsfrist_unsymmetrisch_unzulaessig`, `kuendigung_fall_monoton` |
| [`PRG/Begriff.lean`](AustrianLawLean/PRG/Begriff.lean) | § 2 PRG | `pauschalreise_braucht_zwei_arten`, `pauschalreise_nicht_verbunden`, `vermutung_erheblich_ab_25` |
| [`PRG/Preis.lean`](AustrianLawLean/PRG/Preis.lean) | § 8 PRG | `zu_spaet_unzulaessig`, `ohne_vertragsklausel_unzulaessig`, `schwelle_8_prozent` |
| [`PRG/Ruecktritt.lean`](AustrianLawLean/PRG/Ruecktritt.lean) | § 10 PRG, OGH RS0135289, RS0135290 | `rueckerstattung_abs2_voll`, `entschaedigung_ohne_pauschale`, `mindestfrist_abs3` |
| [`PRG/Gewaehrleistung.lean`](AustrianLawLean/PRG/Gewaehrleistung.lean) | §§ 11, 12 PRG, HG Wien RWH0000089 | `preisminderung_hoechstens_preis`, `preisminderung_monoton`, `ersatz_urlaubsfreude_nur_bei_erheblichkeit`, `ausschluss_z1_z2_z3`, `unterbringung_drei_naechte` (Obergrenze) |
| [`UWG/Geschaeftspraktik.lean`](AustrianLawLean/UWG/Geschaeftspraktik.lean) | §§ 1, 1a, 2, 39 UWG samt Anhang (49 Ziffern), OGH RS0121669 | `schwarze_liste_geht_vor` (alle Teile des Anhangs), `fehlende_pflichtangabe_irrefuehrend`, `anspruch_setzt_unlauterkeit_voraus`, `anhang_anzahl` |
| [`UWG/Ansprueche.lean`](AustrianLawLean/UWG/Ansprueche.lean) | §§ 7, 7a, 9, 14, 15, 16 UWG, OGH RS0037461, RS0078856 | `vki_nur_verbraucherfaelle`, `p14_regelt_p7_p9_nicht`, `verbraucherersatz_nicht_z32`, `verbraucherersatz_faelle`, `herabsetzung_unbewiesen_alles` (Schadenersatz: Verschuldenshaftung mit umgekehrter Beweislast, Entlastungsbeweis nicht modelliert), `vertraulich_unbewiesen_reicht_nicht`, `abmahnung_alle_drei` |
| [`MarkSchG/Schutz.lean`](AustrianLawLean/MarkSchG/Schutz.lean) | §§ 1, 2, 4, 19, 33a, 34, 58 MSchG 1970, OGH RS0123518 | `verkehrsgeltung_heilt_nur_z3_z4_z5`, `spaetere_eintragung_kuerzerer_schutz`, `spaetere_eintragung_ein_monat_weniger`, `zusaetzliche_benutzung_nie_schlechter`, `verwirkung_fuenf_jahre` |
| [`MarkSchG/Verletzung.lean`](AustrianLawLean/MarkSchG/Verletzung.lean) | §§ 10, 10a, 10b, 51, 53 MSchG 1970, OGH RS0127999, RS0120365 | `doppelidentitaet_ohne_verwechslung`, `bekannte_marke_auch_bei_unaehnlichen_waren`, `erschoepfung_geht_vor`, `entgelt_monoton_im_verschulden` |
| [`BVergG/Schwellenwerte.lean`](AustrianLawLean/BVergG/Schwellenwerte.lean) | §§ 12 bis 15 BVergG 2018 (Lose, kumulierter Wert, Kleinlosregel), VwGH Ra 2021/04/0127 | `oberschwelle_monoton`, `schwellen_2026_unter_2024`, `kumuliert_unter_alle_unter`, `kumuliert_ober_alle_ober`, `kleinlos_unter`, `los_ober_dann_kumuliert_ober` |
| [`BVergG/Direktvergabe.lean`](AustrianLawLean/BVergG/Direktvergabe.lean) | §§ 46, 47 BVergG 2018 (Fassung seit 1.3.2026, Vergleich mit der alten), VwGH Ra 2022/04/0131 | `neu_gegen_alt`, `direktvergabe_nur_unterschwellig`, `direkt_implies_mit_bekanntmachung`, `drei_angebote_grenze` |
| [`BVergG/Zuschlag.lean`](AustrianLawLean/BVergG/Zuschlag.lean) | § 144 BVergG 2018, VwGH Ro 2023/04/0039 | `zu_frueh_absolut_nichtig`, `ohne_mitteilung_nicht_per_se_nichtig`, `elektronisch_nie_spaeter` |
| [`ABGB/TestamentForm.lean`](AustrianLawLean/ABGB/TestamentForm.lean) | §§ 577 bis 580, 583, 584, 587 bis 591 ABGB, OGH RS0132171, RS0012464, RS0133647 | `erster_gueltig_iff`, `dritter_zeuge_unfaehig_macht_ungueltig`, `zeugen_auf_losem_blatt_ungueltig`, `nottestament_verfaellt_nach_drei_monaten`, `formgueltig_reicht_nicht_fuer_minderjaehrige` |
| [`ABGB/TestamentWiderruf.lean`](AustrianLawLean/ABGB/TestamentWiderruf.lean) | §§ 713, 714, 717 bis 719, 721 bis 724 ABGB, OGH RS0012766, RS0012770 | `kodizill_nicht_durch_teilverfuegung`, `widerruf_ohne_testierfaehigkeit_unwirksam`, `zerstoerung_vs_zufall`, `nottestament_verfall_haengt_widerruf_auf` |
| [`ABGB/TestamentVermaechtnis.lean`](AustrianLawLean/ABGB/TestamentVermaechtnis.lean) | §§ 647 bis 651, 653 ABGB, OGH RS0012583, RS0107755 | `voraus_nie_weniger_als_hinein`, `beitraege_summe_hoechstens_leistung`, `untervermaechtnis_wert_unerheblich` |
| [`ABGB/Erbantritt.lean`](AustrianLawLean/ABGB/Erbantritt.lean) | §§ 797 bis 805 ABGB, OGH RS0025116 | `bedingt_haftet_nie_mehr`, `ueberschuldet_bedingt_vs_unbedingt`, `eigenmaechtig_kein_erwerb`, `klausel_unerheblich` |
| [`AussStrG/Verlassenschaftsverfahren.lean`](AustrianLawLean/AussStrG/Verlassenschaftsverfahren.lean) | §§ 143, 145, 153, 154, 157, 158, 161, 164, 165, 177, 178 AußStrG, OGH RS0135437 | `grenze_5000_euro`, `unbedingte_erbantrittserklaerung_nie_ueberlassung`, `verteilung_summe_hoechstens_masse`, `ausgang_alle_ausgaenge` |
| [`EStG/Sonderzahlungen.lean`](AustrianLawLean/EStG/Sonderzahlungen.lean) | § 67 Abs 1, 2, 3, 6, 10, 12 EStG, VwGH Ra 2024/15/0019, Ro 2021/13/0004 | `fest_basis_hoechstens_sechstel`, `fest_steuer_monoton`, `freigrenze_sprung`, `dienstzeit_monoton`, `beguenstigt_hoechstens` |
| [`EStG/Werbungskosten.lean`](AustrianLawLean/EStG/Werbungskosten.lean) | § 16 Abs 1 Z 6, Z 7a, Abs 3, § 33 Abs 5 Z 4 EStG, VwGH Ro 2023/13/0009 | `gross_nie_weniger_als_klein`, `bei_genau_20km_klein_groesser`, `pauschale_monoton_klein`, `pauschbetrag_kein_verlust`, `nachweis_ersetzt_pauschbetrag` |
| [`EStG/Sonderausgaben.lean`](AustrianLawLean/EStG/Sonderausgaben.lean) | § 18 Abs 1 Z 5 bis 7, Abs 2, Abs 3 Z 2 EStG | `viertel_mindestens_pauschbetrag`, `ab_60000_nur_pauschbetrag`, `viertel_antiton_einkuenfte`, `spenden_hoechstens_zehn_prozent` |
| [`EStG/Belastung.lean`](AustrianLawLean/EStG/Belastung.lean) | §§ 34, 35 EStG, VwGH Ra 2024/13/0110, Ra 2019/15/0113 | `selbstbehalt_sprung`, `selbstbehalt_monoton`, `kind_senkt_selbstbehalt`, `abzug_antiton_einkommen`, `behinderung_ist_wahl` |
| [`EStG/Veranlagung.lean`](AustrianLawLean/EStG/Veranlagung.lean) | §§ 41, 42 EStG, VwGH Ro 2022/15/0024 | `pflicht_ohne_erklaerungspflicht`, `frist_monoton`, `antragslos_z2_ohne_mindestgutschrift`, `neuberechnung_hoechstens_fest`, `einschleifung_beispiel` |
| [`EStG/Lohnsteuer.lean`](AustrianLawLean/EStG/Lohnsteuer.lean) | § 2 Abs 2, § 39 Abs 3 EStG (Rechenkette der Arbeitnehmerveranlagung) | `einkommen_hoechstens_einkuenfte`, `mehr_belastung_nie_mehr_tarifsteuer`, `rundung_unter_einem_euro` |
| [`NAG/Titel.lean`](AustrianLawLean/NAG/Titel.lean) | §§ 8, 20, 24 NAG | `rwr_plus_hat_freien_arbeitsmarktzugang`, `drei_jahre_braucht_beides`, `nach_ablauf_nur_mit_hindernis`, `abwesenheit_nie_besser` |
| [`NAG/Voraussetzungen.lean`](AustrianLawLean/NAG/Voraussetzungen.lean) | § 11 NAG, § 293 ASVG (Richtsatz), VwGH Ra 2023/22/0151 | `art8_rettet_nur_heilbares`, `hoehere_aufwendungen_nie_besser`, `richtsatz_waechst_mit_haushalt`, `unterhalt_genau_am_richtsatz` |
| [`NAG/RWRKarte.lean`](AustrianLawLean/NAG/RWRKarte.lean) | §§ 41, 41a NAG | `karte_ohne_unterkunft_und_unterhalt`, `dauer_hoechstens_zwei_jahre`, `kurzer_vertrag_plus_drei_monate`, `karte_plus_braucht_zwei_jahre` |
| [`NAG/DauerFamilie.lean`](AustrianLawLean/NAG/DauerFamilie.lean) | §§ 45, 46 NAG | `abwesenheit_nie_besser_dauer`, `anrechnung_hilft`, `daueraufenthalt_braucht_modul2`, `quotenplatz_nie_schlechter`, `quote_nur_wo_verlangt` |
| [`AuslBG/Punkte.lean`](AustrianLawLean/AuslBG/Punkte.lean) | §§ 12, 12a, 12b, 12c AuslBG, Anlagen A bis C, VwGH Ra 2023/09/0009 | `punkte_a_hoechstens_100`, `punkte_b_hoechstens_95`, `punkte_c_hoechstens_115`, `entgelt_schluesselkraft_2026`, `studienabsolvent_ohne_punkte`, `arbeitsmarktpruefung_entfaellt` |
| [`SHGG/Bezugsberechtigung.lean`](AustrianLawLean/SHGG/Bezugsberechtigung.lean) | § 4 SH-GG (Bezugsberechtigung, Ausschlüsse) | `ausschluss_geht_vor`, `fuenf_jahre_grenze`, `mehr_jahre_nie_schlechter` |
| [`SHGG/Hoechstsaetze.lean`](AustrianLawLean/SHGG/Hoechstsaetze.lean) | § 5 SH-GG (Höchstsätze, Deckel 175 %) | `drei_erwachsene_ueber_deckel`, `gedeckelt_le_grenze`, `erwachsene_mono` |
| [`SHGG/Anrechnung.lean`](AustrianLawLean/SHGG/Anrechnung.lean) | §§ 3, 7 SH-GG (Anrechnung, Schonvermögen 600 %, Erwerbsfreibetrag) | `schonvermoegen_freibetrag`, `leistung_antiton`, `befristung_hoechstens_zwoelf` |
| [`WMG/Mindeststandards.lean`](AustrianLawLean/WMG/Mindeststandards.lean) | §§ 4, 8 WMG, WMG-VO 2026 (Mindeststandards Wien) | `vo2026_stimmt_mit_prozentsaetzen`, `grundbetrag_ist_ein_viertel`, `unter_fuenf_euro_nichts` |
| [`WMG/Anrechnung.lean`](AustrianLawLean/WMG/Anrechnung.lean) | §§ 4, 10, 12 WMG, WMG-VO 2026 (Einkommen, Vermögensfreibetrag) | `vermoegensfreibetrag_sechsfach`, `partner_anrechnung`, `ohne_voraussetzung_kein_anspruch` |
| [`WMG/Mietbeihilfe.lean`](AustrianLawLean/WMG/Mietbeihilfe.lean) | § 9 WMG, WMG-VO 2026 (Mietbeihilfe, Obergrenzen) | `mietbeihilfe_le_obergrenze_minus_grundbetrag`, `mietbeihilfe_mono`, `erhoeht_nie_niedriger` |
| [`SOHAG/Richtsaetze.lean`](AustrianLawLean/SOHAG/Richtsaetze.lean) | §§ 5, 7, 8 Oö. SOHAG (Richtsätze Oberösterreich) | `erwachsene_wie_grundsatz`, `kinder_summe_mono`, `je_kind_degressiv` |
| [`SOHAG/Anrechnung.lean`](AustrianLawLean/SOHAG/Anrechnung.lean) | §§ 15, 16 Oö. SOHAG (Freibetrag, Schonvermögen) | `freibetrag_nie_ueber_grundsatz`, `freibetrag_gedeckelt`, `wiederholung_nach_36_monaten` |
| [`WWBG/Wohnbeihilfe.lean`](AustrianLawLean/WWBG/Wohnbeihilfe.lean) | §§ 3 bis 8 Wiener Wohnbeihilfegesetz | `mehr_einkommen_nie_mehr_beihilfe`, `zumutbar_le_ueberschuss`, `mindestsicherung_schliesst_aus` |
| [`Sozialhilfe.lean`](AustrianLawLean/Sozialhilfe.lean) | Wien und Oberösterreich im Vergleich (sieben Länder `none`) | `schonvermoegen_wien_ooe_gleich`, `oberoesterreich_kinder_nie_mehr_als_wien`, `beide_schliessen_subsidiaer_schutz_aus` |
| [`TSchG/Tierquaelerei.lean`](AustrianLawLean/TSchG/Tierquaelerei.lean) | §§ 5, 38 TSchG, VwGH Ra 2024/02/0211, Ra 2025/02/0044, Ra 2024/02/0247 | `ohne_erfolg_kein_verstoss`, `versuch_ist_strafbar`, `stachelhalsband_ohne_erfolg`, `schwerer_fall_mindeststrafe`, `gerichtlich_keine_verwaltungsstrafe` |
| [`TSchG/Hundehaltung.lean`](AustrianLawLean/TSchG/Hundehaltung.lean) | §§ 12, 13 Abs 4, 24a TSchG | `ohne_kurs_nicht_erfuellt`, `praxiseinheit_nur_ab_sechs_monaten`, `meldung_frist` |
| [`WrTHG/Leinenpflicht.lean`](AustrianLawLean/WrTHG/Leinenpflicht.lean) | §§ 2, 5, 6, 15 Wiener Tierhaltegesetz | `maulkorb_und_leine_genuegen`, `bissiger_hund_leine_genuegt_nicht`, `hundezone_nimmt_abs3_und_4_nicht_aus`, `jagdhund_abs_4_bleibt`, `versicherung_pflicht` |
| [`WrTHG/Hundefuehrschein.lean`](AustrianLawLean/WrTHG/Hundefuehrschein.lean) | § 5a Wiener Tierhaltegesetz | `pflicht_nur_ab_sechs_monaten`, `wiederholung_fenster`, `halter_drei_versuche_verwahrer_zwei`, `maulkorb_junger_hund`, `maulkorbverstoss_folgen`, `alkohol_blut_und_atem_gleichwertig` |
| [`WrTHG/Strafen.lean`](AustrianLawLean/WrTHG/Strafen.lean) | § 13 Wiener Tierhaltegesetz | `mindest_nie_ueber_hoechst`, `hundefuehrschein_mindeststrafe`, `maulkorb_bissig_mindeststrafe_hoeher`, `organstrafverfuegung_nur_leichte` |
| [`HAG/Hundeabgabe.lean`](AustrianLawLean/HAG/Hundeabgabe.lean) | §§ 1, 2, 3 (Fassungen bis 2026 und ab 2027), 5 Hundeabgabegesetz Wien | `fassung_2027_nie_niedriger`, `listenhund_ab_2027_doppelt`, `listenhund_2026_kein_aufschlag`, `schuldner_minderjaehriger_halter` |
| [`NOeHHG/Gefaehrlichkeit.lean`](AustrianLawLean/NOeHHG/Gefaehrlichkeit.lean) | §§ 2, 3, 5, 6, 7 NÖ Hundehaltegesetz | `rottweiler_vermutet`, `gutachten_widerlegt_zweifel`, `auffaelligkeit_schwer_gebissen`, `anzahl_grenzen`, `junge_hunde_zaehlen_nicht`, `untersagung_nur_bei_verstoss` |
| [`NOeHHG/Fuehren.lean`](AustrianLawLean/NOeHHG/Fuehren.lean) | §§ 4, 8, 10 NÖ Hundehaltegesetz | `listenhund_braucht_beides`, `maulkorb_und_leine_genuegen`, `verfall_nur_bei_hoechststrafe_10000`, `listenhund_verstoss_hoeher_bestraft` |
| [`Hundehaltung.lean`](AustrianLawLean/Hundehaltung.lean) | Länderauswahl Wien und Niederösterreich (übrige sieben `none`) | `haftpflicht_wien_noe_gleich`, `beide_verlangen_beides`, `wien_leinenstrafe_hoeher`, `bundeskurs_laenger_als_noe_sachkunde`, `hundeabgabe_wien_2027` |
| [`AUeG/Begriff.lean`](AustrianLawLean/AUeG/Begriff.lean) | §§ 3, 4 AÜG, OGH RS0129695 | `ein_kriterium_genuegt`, `arbeitnehmeraehnlich_braucht_beides` |
| [`AUeG/Entgelt.lean`](AustrianLawLean/AUeG/Entgelt.lean) | § 10 AÜG, OGH RS0050789, RS0129354 | `mindestentgelt_ge_kv_beschaeftiger`, `mindestentgelt_genuegt`, `entgeltstunden_nie_unter_vereinbart`, `kv_kann_gesetzliche_frist_unterschreiten` |
| [`AUeG/Vereinbarung.lean`](AustrianLawLean/AUeG/Vereinbarung.lean) | § 11 AÜG, OGH RS0051721, RS0029094 | `mehr_angaben_weniger_maengel`, `grundgehalt_nie_durch_verweis`, `z8_verboten_nur_ohne_sachlichen_grund`, `keine_folgepflicht_bei_verweigerung` |
| [`AUeG/Pflichten.lean`](AustrianLawLean/AUeG/Pflichten.lean) | §§ 6, 12 AÜG, OGH RS0119354 | `ueberlasser_beendet_nur_bei_wissen_und_aufforderung`, `z9_nur_bei_auswaertsarbeit`, `ende_mitteilung_nur_ab_drei_monaten` |
| [`AUeG/Haftung.lean`](AustrianLawLean/AUeG/Haftung.lean) | § 14 AÜG, OGH RS0120833 | `haftung_hoechstens_hauptschuld`, `haftung_entfaellt_bei_voller_iesg_deckung`, `haftung_sinkt_mit_iesg` |
| [`AUeG/Grenzueberschreitend.lean`](AustrianLawLean/AUeG/Grenzueberschreitend.lean) | §§ 15, 16, 16a AÜG, OGH RS0114999 | `ewr_nicht_anwendbar`, `ins_inland_nur_mit_bewilligung`, `bewilligung_ausgeschlossen_bei_verstoss` |
| [`VbVG/Verantwortlichkeit.lean`](AustrianLawLean/VbVG/Verantwortlichkeit.lean) | §§ 1 bis 3 VbVG, OGH RS0132041, RS0131245 | `mitarbeiter_schuld_unerheblich`, `organisationsmangel_nur_bei_mitarbeitern`, `vorsatzdelikt_braucht_vorsatz_des_mitarbeiters`, `abs1_alternativ` |
| [`VbVG/Geldbusse.lean`](AustrianLawLean/VbVG/Geldbusse.lean) | §§ 4 bis 7 VbVG, OGH RS0129907, RS0130896 | `hoechstbusse_nie_ueber_5_4_mio`, `hoechstzahl_monoton`, `ueber_70_nie_ganz_nachgesehen`, `teilnachsicht_nie_ganz` |
| [`VbVG/Ruecktritt.lean`](AustrianLawLean/VbVG/Ruecktritt.lean) | § 19 VbVG (mit §§ 198 bis 203 StPO) | `schwere_schuld_sperrt_nur_natuerliche`, `geldbetrag_enger_als_natuerliche_person`, `ruecktritt_nur_wenn_alles_erfuellt` |
| [`ElWG/Lieferung.lean`](AustrianLawLean/ElWG/Lieferung.lean) | §§ 6, 21, 24, 25, 26, 28 ElWG: Preisänderung, Kündigung, Wechsel, Ratenzahlung | `maengel_leer_gdw`, `erhoehung_zu_frueh`, `bindung_hoechstens_ein_jahr` |
| [`ElWG/Versorgung.lean`](AustrianLawLean/ElWG/Versorgung.lean) | §§ 30, 31, 34 ElWG: Grundversorgung, Auffangversorgung, Abschaltung | `abschaltung_braucht_mahnverfahren`, `kein_abschalten_vor_wochenende`, `eigenkuendigung_keine_auffangversorgung` |
| [`ElWG/Eigenerzeugung.lean`](AustrianLawLean/ElWG/Eigenerzeugung.lean) | §§ 6, 65, 66, 68, 70, 76, 77 ElWG, § 79 EAG: Energiegemeinschaften, PV, Kleinsterzeugung | `eeg_ohne_grossunternehmen`, `ansteuerbarkeit_spaeter_fuer_kleine`, `pflicht_genau_3680` |
| [`WaffG/Kategorien.lean`](AustrianLawLean/WaffG/Kategorien.lean) | §§ 17, 18, 19, 30 WaffG (Kategorien A, B, C, Ausnahmebewilligung) | `kriegsmaterial_ist_a`, `groesseres_magazin_bleibt_a`, `schiesssport_reicht_nicht` |
| [`WaffG/Verlaesslichkeit.lean`](AustrianLawLean/WaffG/Verlaesslichkeit.lean) | § 8, § 41a WaffG, VwGH Ra 2026/03/0052, Ra 2025/03/0115, Ra 2026/03/0055 | `verlaesslich_gdw`, `tatbestand_geht_vor_prognose`, `getilgte_verurteilungen_ohne_wirkung`, `bedingte_nachsicht_bis_sechs_monate` |
| [`WaffG/Dokumente.lean`](AustrianLawLean/WaffG/Dokumente.lean) | §§ 7, 11, 20, 21, 22, 44c WaffG, VwGH Ra 2025/03/0051 | `ermessen_ist_kein_anspruch`, `jagdkarte_senkt_mindestalter`, `waffenpass_ohne_bedarf_nur_ermessen`, `wbk_fuehren_nur_bei_jagd` |
| [`WaffG/Anzahl.lean`](AustrianLawLean/WaffG/Anzahl.lean) | § 23 WaffG, VwGH Ra 2024/03/0112, Ra 2026/03/0042 | `erhoehung_hoechstens_fuenf`, `abs2b_hoechstens_zehn`, `antiquitaeten_zaehlen_nicht` |
| [`WaffG/Registrierung.lean`](AustrianLawLean/WaffG/Registrierung.lean) | §§ 15, 16, 31, 33, 41f WaffG | `verbot_verhindert_registrierung`, `munition_c_ohne_urkunde`, `meldepflicht_monoton` |
| [`NOeFischG/Fischerkarte.lean`](AustrianLawLean/NOeFischG/Fischerkarte.lean) | §§ 9, 11, 14, 15, 16 NÖ Fischereigesetz 2001, ABGB § 21 | `karte_ohne_lizenz_genuegt_nicht`, `unmuendige_brauchen_dokumente_lizenz_und_aufsicht`, `gastkarte_30_tage`, `anteile_hoechstens_ganz` |
| [`NOeFischG/Fischereirecht.lean`](AustrianLawLean/NOeFischG/Fischereirecht.lean) | §§ 4, 10, 12, 36 NÖ Fischereigesetz 2001 | `aneignung_erlaubt_genau_dann`, `bescheid_nie_strenger`, `nachweis_geht_vor` |
| [`OoeFischG/Legitimation.lean`](AustrianLawLean/OoeFischG/Legitimation.lean) | §§ 13, 14, 15, 16, 20 Oö. Fischereigesetz 2020 | `jahreskarte_ab_zwoelf`, `dritte_gastkarte_nie`, `sperre_endet_spaetestens`, `fischfang_ohne_legitimation_nie_zulaessig` |
| [`OoeFischG/Schonzeit.lean`](AustrianLawLean/OoeFischG/Schonzeit.lean) | §§ 30, 48 Oö. Fischereigesetz 2020 | `entnahme_erlaubt_genau_dann`, `ohne_legitimation_strenger_als_vergessen`, `verfall_nur_bei_schwerem` |
| [`Fischerei.lean`](AustrianLawLean/Fischerei.lean) | Länderauswahl Niederösterreich und Oberösterreich | `untermassig_gleich`, `mindestalter_vergleich`, `gasttage_vergleich`, `strafen_vergleich` |
| [`UrlG/Anspruch.lean`](AustrianLawLean/UrlG/Anspruch.lean) | §§ 2 bis 5 UrlG, OGH RS0134421, RS0077520, RS0077515 | `ausmass_nur_30_oder_36`, `anrechnung_hoechstens_84_ohne_hochschule`, `drei_teile_nie`, `verjaehrt_nach_para4`, `karenz_verlaengert_die_frist` |
| [`UrlG/Urlaubsentgelt.lean`](AustrianLawLean/UrlG/Urlaubsentgelt.lean) | § 6 UrlG, OGH RS0058728, RS0116309 | `fixum_unveraendert`, `regelmaessige_ueberstunden_zaehlen`, `leistungsentgelt_wie_efzg`, `leistungsentgelt_hoechstens_schranke` |
| [`UrlG/Ersatzleistung.lean`](AustrianLawLean/UrlG/Ersatzleistung.lean) | § 10 UrlG (Fassungen vor und nach 1. 11. 2022), OGH RS0133974 | `austritt_nie_mehr`, `nie_beides`, `austritt_neu_nie_weniger_als_alt`, `ersatz_hoechstens_aliquot` |
| [`AZG/Arbeitszeit.lean`](AustrianLawLean/AZG/Arbeitszeit.lean) | §§ 3, 6, 9, 10 AZG, OGH RS0051431, RS0052428 | `ueberstunden_ist_maximum`, `wahlrecht_nur_oberhalb`, `wahlrecht_wie_angg_ein_tag`, `wochen_bis_48_genuegen`, `zeitausgleich_laenger_als_ueberstunde` |
| [`AZG/Ruhezeiten.lean`](AustrianLawLean/AZG/Ruhezeiten.lean) | §§ 11, 12 AZG, OGH RS0118915, RS0051930 | `regelungen_erweitern_nur`, `pause_unter_15_nie`, `ruhezeit_nie_unter_8`, `ruhezeit_monoton` |
| [`ARG/Wochenruhe.lean`](AustrianLawLean/ARG/Wochenruhe.lean) | §§ 3, 4, 6 ARG, OGH RS0052343 | `beginn_fenster_allgemein`, `wochenendruhe_reicht_bis_montag`, `ersatzruhe_hoechstens_arbeit` |
| [`ARG/Feiertage.lean`](AustrianLawLean/ARG/Feiertage.lean) | §§ 7, 9 ARG, OGH RS0133338, RS0101803 | `dreizehn_feiertage`, `karfreitag_kein_feiertag`, `feiertagsarbeit_doppelt`, `feiertagsentgelt_sonntag` |
| [`KSchG/Geltungsbereich.lean`](AustrianLawLean/KSchG/Geltungsbereich.lean) | §§ 1, 2, 5, 6a, 9 KSchG, OGH RS0065309, RS0122900 | `verbraucher_gdw_nicht_unternehmer`, `gruendungsgeschaeft_ist_verbrauchergeschaeft`, `gewaehrleistungsausschluss_im_agb_ist_beanstandet` |
| [`KSchG/Ruecktritt.lean`](AustrianLawLean/KSchG/Ruecktritt.lean) | §§ 3, 3a KSchG, OGH RS0119797, RS0079254 | `fristende_hoechstens_379`, `spaetere_urkunde_nie_frueheres_ende`, `gewo_verstoss_hebt_anbahnung_auf`, `nach_erloeschen_kein_ruecktritt` |
| [`KSchG/Klauseln.lean`](AustrianLawLean/KSchG/Klauseln.lean) | § 6 Abs 1 bis 3 KSchG (Auswahl), OGH RS0110647 | `abs1_unabhaengig_vom_aushandeln`, `verzugszinsen_grenze`, `personenschaden_nie_ausschliessbar` |
| [`KSchG/Wiederkehrend.lean`](AustrianLawLean/KSchG/Wiederkehrend.lean) | § 15 KSchG, OGH RS0114187, RS0115412, RS0065670 | `wirksam_zum_ist_termin`, `wirksam_nie_vor_fristablauf`, `spaetere_kuendigung_nie_frueher` |
| [`KSchG/Gerichtsstand.lean`](AustrianLawLean/KSchG/Gerichtsstand.lean) | § 14 KSchG mit §§ 88, 104 JN, OGH RS0039759 | `nur_heimatorte`, `heimatgericht_bleibt`, `wien_klausel_gegen_graz` |
| [`ORFBeitrG/Beitragspflicht.lean`](AustrianLawLean/ORFBeitrG/Beitragspflicht.lean) | §§ 2, 3, 4, 6, 7, 8 ORFBeitrG, § 31 Abs 19 ORF-G, VwGH Ra 2025/15/0009, Ra 2025/15/0014 | `einmal_je_adresse`, `betriebsstaette_verdraengt_privatpflicht`, `fassungen_unterschiedlich`, `deckel_100`, `staffelung_monoton` |
| [`ORFBeitrG/Befreiung.lean`](AustrianLawLean/ORFBeitrG/Befreiung.lean) | §§ 5, 6, 15 ORFBeitrG | `mehr_einkommen_nie_besser`, `pauschale_2028_kleiner`, `grenze_2026` |
| [`ORFBeitrG/Verfahren.lean`](AustrianLawLean/ORFBeitrG/Verfahren.lean) | §§ 9, 10, 12, 17, 18 ORFBeitrG | `zahlweisen_ergeben_jahr`, `nachholen_schuetzt`, `saeumniszuschlag_hoechstens_zehntel` |
| [`BgldKFBG/Kulturfoerderungsbeitrag.lean`](AustrianLawLean/BgldKFBG/Kulturfoerderungsbeitrag.lean) | §§ 1 bis 3 Bgld. KFBG 2024, VwGH Ra 2025/15/0014 | `rundung_hoechstens_fuenf_cent`, `abgabe_privat`, `monatsrundung_vs_jahr` |
| [`Rundfunkabgabe.lean`](AustrianLawLean/Rundfunkabgabe.lean) | Landesabgaben zum ORF-Beitrag nach Bundesland (Burgenland; sonst `none`) | `nur_burgenland`, `burgenland_gesamt` |
| [`SMG/Suchtgift.lean`](AustrianLawLean/SMG/Suchtgift.lean) | §§ 27, 28, 28a, 28b SMG, § 1 SGV, OGH RS0124624, RS0126214, RS0131857 | `unter_grenzmenge_nur_27`, `besitz_ueber_grenzmenge_ohne_vorsatz_bleibt_27`, `gewoehnung_mildert_27` |
| [`SMG/Ruecktritt.lean`](AustrianLawLean/SMG/Ruecktritt.lean) | §§ 35, 37, 38 SMG, OGH RS0117053, RS0132559, RS0131952, RS0121807 | `abs1_zwingend_ohne_schuld_und_praevention`, `abs2_schwere_schuld_sperrt`, `eigengebrauch_unter_fuenf_jahren` |
| [`SMG/Gesundheit.lean`](AustrianLawLean/SMG/Gesundheit.lean) | §§ 11, 12, 13 SMG | `eigengebrauch_keine_strafanzeige`, `schule_meldet_nur_bei_luecke`, `pflicht_braucht_alle_bedingungen` |
| [`TNRSG/Rauchverbot.lean`](AustrianLawLean/TNRSG/Rauchverbot.lean) | §§ 12, 13, 13b, 14 Abs 5 und 6 TNRSG, VwGH Ra 2024/11/0021, Ra 2021/11/0083, Ra 2022/11/0034 | `gastro_kein_raucherraum`, `gastro_unabhaengig_von_gaesten`, `auto_mit_minderjaehrigem_verboten`, `verbot_unabhaengig_von_kennzeichnung` |
| [`TNRSG/Jugendliche.lean`](AustrianLawLean/TNRSG/Jugendliche.lean) | §§ 1 Z 1e, 2b, 14 Abs 1 Z 7 TNRSG | `laender_stimmen_mit_bund_ueberein`, `bund_strenger_beim_ort`, `verkauf_genau_unter_18` |
| [`EStG/Krypto.lean`](AustrianLawLean/EStG/Krypto.lean) | §§ 27, 27a, 27b, 31 EStG, § 124b Z 384 | `krypto_tausch_keine_realisierung`, `altbestand_nach_einem_jahr_steuerfrei`, `krypto_verlust_nicht_gegen_sparzinsen`, `airdrop_voll_steuerpflichtig` |
| [`EStG/KryptoAbzug.lean`](AustrianLawLean/EStG/KryptoAbzug.lean) | §§ 93, 95 EStG, § 124b Z 384 lit d | `ohne_angaben_pauschal`, `abzug_pflicht_ab_2024`, `gutschrift_hoechstens_27_5` |
| [`KryptowaehrungsVO/Anschaffungskosten.lean`](AustrianLawLean/KryptowaehrungsVO/Anschaffungskosten.lean) | §§ 1 bis 7 KryptowährungsVO, § 27a Abs 4 Z 3a EStG | `verkauf_erhaelt_kosten`, `verkauf_alles_verbraucht_alles`, `beispiel_durchschnitt` |
| [`HeizKG/Aufteilung.lean`](AustrianLawLean/HeizKG/Aufteilung.lean) | §§ 3, 5, 6, 9, 10, 12, 13 HeizKG, OGH RS0125915 | `verbrauchsprozent_im_rahmen`, `trennungsprozent_im_rahmen`, `mehrheit_genuegt_nicht`, `aufteilung_summe_le`, `mehr_verbrauch_nie_billiger`, `trennung_erhaelt_summe` |
| [`HeizKG/Abrechnung.lean`](AustrianLawLean/HeizKG/Abrechnung.lean) | §§ 16, 17, 19 bis 24 HeizKG, OGH RS0111294, RS0111295 | `massgebliche_abrechnung_hoechstens_frist`, `wechselanteile_summe_le`, `verwalter_nie_adressat`, `rechtzeitige_einwendung_verhindert`, `berichtigung_ohne_abweichung` |
| [`HeizKG/Verhaeltnis.lean`](AustrianLawLean/HeizKG/Verhaeltnis.lean) | § 4 HeizKG, § 24 Abs 1 MRG, § 32 Abs 3 WEG, OGH RS0108142 | `heizkg_geht_vor`, `ohne_heizkg_nie_heizkg`, `wegbeschluss_aendert_heizkg_nicht` |
| [`TKG/Vertrag.lean`](AustrianLawLean/TKG/Vertrag.lean) | §§ 135, 129 Abs 4 und 5 TKG 2021 (Mindestvertragsdauer, Kündigung, Änderung, Abschlagszahlung, Umzug); Vergleich mit § 24 ElWG und § 15 KSchG | `bindung_laenger_als_elwg`, `tkg_nie_spaeter_als_kschg15`, `abschlag_sinkt_nach_monat_sechs`, `abschlag_sprung_nach_monat_sechs` |
| [`TKG/Entgelt.lean`](AustrianLawLean/TKG/Entgelt.lean) | §§ 138, 142, 143, 145 TKG 2021 (Rechnung, Einspruch, Zahlungsverzug, Sperre); Vergleich mit § 34 ElWG, OGH RS0123618 (Vorgänger, Analogie) | `tkg_eine_mahnung_elwg_zwei`, `notruf_nie_gesperrt`, `faellig_nie_ueber_bestritten`, `aufschub_endet_ohne_antrag` |
| [`TKG/Wechsel.lean`](AustrianLawLean/TKG/Wechsel.lean) | §§ 118, 119 TKG 2021 (Anbieterwechsel, Rufnummernmitnahme) | `unterbrechung_hoechstens_ein_arbeitstag`, `antrag_binnen_monat_keine_rueckuebertragung`, `rueckuebertragung_nach_ablauf_der_antragsfrist` |
| [`NoVAG/Tarif.lean`](AustrianLawLean/NoVAG/Tarif.lean) | § 6 Abs 1, 2, 4, 6, 7 NoVAG (Abzugsbetrag, Malus, Jahreswerte 2025 bis 2027, Altwerte) | `pkw_jahreswerte`, `steuerPkw_monoton_co2`, `steuerPkw_monoton_jahr`, `altwerte_nie_teurer` |
| [`NoVAG/Abgabe.lean`](AustrianLawLean/NoVAG/Abgabe.lean) | §§ 1, 3, 4, 5, 6 Abs 9 NoVAG, VwGH Ro 2024/15/0031 | `elektro_nie_steuerpflichtig`, `verguetung_unter_einem_fuenftel`, `nova_nicht_in_ust` |
| [`VersStG/Motorbezogen.lean`](AustrianLawLean/VersStG/Motorbezogen.lean) | § 6 Abs 1 Z 2 und 3 lit a, Abs 3, 5, 6, 10, § 4 Abs 3 VersStG | `elektro_pkw_zahlt_immer`, `elektro_pkw_monoton`, `z3_elektro_deckel`, `wechsel_hoechstens_summe`, `abzug_gewichtet_springt` |
| [`WrParkG/Parkometer.lean`](AustrianLawLean/WrParkG/Parkometer.lean) | §§ 1 Abs 1a, 2, 4, 5, 5a Parkometergesetz 2006 (Wien), W-ANOP § 1, VwGH Ra 2014/17/0032 | `organ_nicht_fuer_auskunft`, `organ_unter_hoechststrafe`, `rundeAuf5_wie_gesetz`, `sperre_nur_mit_beiden` |
| [`HBeG/Betreuung.lean`](AustrianLawLean/HBeG/Betreuung.lean) | §§ 1, 3, 4, 5 HBeG, § 160 GewO | `zweiWochen_iff`, `pflegevoraussetzung_monoton`, `woche_hbeg_ok_azg_verstoss`, `tag_nie_ueber_11_stunden` |
| [`HBeG/Foerderung.lean`](AustrianLawLean/HBeG/Foerderung.lean) | Förderrichtlinie 24-Stunden-Betreuung (nur Parameter, Platzhalterwerte) | `zuschuss_le_aufwand`, `einkommen_monoton`, `ohne_rechtmaessigkeit_kein_zuschuss` |
| [`KSchG/Heimvertrag.lean`](AustrianLawLean/KSchG/Heimvertrag.lean) | §§ 27b, 27d bis 27i KSchG, OGH RS0130860, RS0130861, RS0124338, RS0121719 | `z4_braucht_ermahnung_und_zwei_monate`, `genehmigung_entfaellt_nur_bei_gedecktem_entgelt`, `sprung_bei_vier_tagen`, `erstattung_le_voraus` |
| [`NOeJagdG/Jagdkarte.lean`](AustrianLawLean/NOeJagdG/Jagdkarte.lean) | §§ 58, 59, 61, 62 NÖ Jagdgesetz 1974, VwGH Ra 2016/03/0022, Ra 2020/03/0167, 2013/03/0071 | `unter_sechzehn_nie`, `jugendliche_zustimmung`, `waffenverbot_entzieht_immer`, `mindestdauer_nie_ueber_hoechstdauer`, `gastkarte_nach_vierzehn_tagen_ungueltig` |
| [`NOeJagdG/Wild.lean`](AustrianLawLean/NOeJagdG/Wild.lean) | §§ 73, 101, 102 NÖ Jagdgesetz 1974 | `ohne_schusszeit_immer_geschont`, `wildschaden_ohne_verschulden`, `wildschaden_strenger_als_tierhalter` |
| [`OoeJagdG/Jagdkarte.lean`](AustrianLawLean/OoeJagdG/Jagdkarte.lean) | §§ 30 bis 33, 35 Oö. Jagdgesetz 2024 | `unter_sechzehn_nie`, `waffenverbot_verweigert_immer`, `sonstige_verurteilung_nur_bei_zweifel`, `strafregister_sperrt_trotz_abs5`, `minderjaehrig_nur_begleitet` |
| [`OoeJagdG/Wild.lean`](AustrianLawLean/OoeJagdG/Wild.lean) | §§ 42, 63, 64 Oö. Jagdgesetz 2024 | `ganzjaehrig_geschont_kein_ersatz`, `abgelehnte_schutzmassnahme_verliert`, `wechselwild_rueckgriff_nur_bei_fehlenden_vorkehrungen` |
| [`Jagd.lean`](AustrianLawLean/Jagd.lean) | Länderauswahl NÖ und OÖ (Vergleich mit `Fischerei`) | `mindestalter_gleich`, `waffenverbot_sperrt_beide`, `gastkarte_vergleich`, `ganzjaehrig_geschont_vergleich`, `jagdkarte_nach_fischerkarte_ooe` |
| [`PassG/Versagung.lean`](AustrianLawLean/PassG/Versagung.lean) | §§ 10a, 14, 15, 19 PassG, VwGH Ra 2025/01/0055, Ra 2021/01/0026, Ro 2022/01/0010 | `ohne_prognose_kein_z3_bis_z5`, `z3_lit_a_genau_drei_jahre`, `fingerabdruck_allein_kein_grund`, `personalausweis_nie_weiter_als_reisepass`, `abs1_nach_fuenf_jahren_nicht_mehr` |
| [`PassG/Ausstellung.lean`](AustrianLawLean/PassG/Ausstellung.lean) | §§ 4, 7, 8, 11, 12, 16, 17, 19 PassG, PassG-DV § 5 | `fremde_staatsangehoerigkeit_kein_pass`, `widerspruch_ohne_obsorge_keine_genehmigung`, `gueltigkeit_hoechstens_zehn_jahre`, `frist_ende_februar` |
| [`GebG/Reisedokumente.lean`](AustrianLawLean/GebG/Reisedokumente.lean) | § 14 Tarifpost 9 GebG 1957 | `express_nie_billiger`, `kinderpass_billiger`, `personalausweis_stichtag_antrag`, `verteilung_summe`, `versagung_keine_schuld` |
| [`BAO/Fristen.lean`](AustrianLawLean/BAO/Fristen.lean) | §§ 108, 109, 110 BAO, VwGH Ra 2016/13/0039, Ro 2024/16/0009 | `bao_wie_avg`, `verschiebe_mono`, `postenlauf_nie_nachteilig`, `ohne_einlangen_nie_rechtzeitig`, `gesetzlich_nur_mit_ausdruecklicher_regel` |
| [`BAO/Beschwerde.lean`](AustrianLawLean/BAO/Beschwerde.lean) | §§ 245, 262, 264 BAO, VwGH Ra 2024/13/0082, Ra 2021/15/0068 | `bao_frist_nie_kuerzer_als_vwgvg`, `hemmung_nie_verkuerzt`, `antrag_allein_genuegt_nicht`, `fristbeginn_ohne_begruendung` |
| [`BAO/Verjaehrung.lean`](AustrianLawLean/BAO/Verjaehrung.lean) | §§ 207, 208, 209, 209a, 238 BAO, VwGH Ro 2022/16/0020, Ra 2024/13/0121 | `antragsfrist_gleich_verjaehrung`, `verlaengerung_nie_kuerzer`, `festsetzung_nie_nach_absoluter_grenze`, `gutschrift_rettet_vor_verjaehrung`, `einhebung_nie_vor_festsetzung` |
| [`BAO/Saeumnis.lean`](AustrianLawLean/BAO/Saeumnis.lean) | §§ 210, 212, 217 BAO, VwGH Ra 2025/13/0022, Ra 2025/13/0016 | `rechtzeitig_nie_sz`, `festgesetzt_ist_zwei_prozent`, `unter_2500_euro_nie_sz`, `sz_hoechstens_vier_prozent`, `faelligkeit_ge_28_tage` |
| [`BAO/Wiederaufnahme.lean`](AustrianLawLean/BAO/Wiederaufnahme.lean) | §§ 303, 304 BAO, VwGH Ra 2024/13/0035, Ra 2024/13/0123 | `vor_verjaehrung_keine_frist`, `nach_verjaehrung_nur_304`, `ohne_kausalitaet_keine_wiederaufnahme` |
| [`FinStrG/Tatbestand.lean`](AustrianLawLean/FinStrG/Tatbestand.lean) | §§ 8, 13, 33, 34, 49 FinStrG, OGH RS0126994, RS0086719, VwGH Ra 2025/16/0044, Ra 2025/13/0112 | `abs2_nur_wissentlich`, `abs2_nie_grob_fahrlaessig`, `fahrlaessig_nie_versuch`, `fuenf_tage_grenze` |
| [`FinStrG/Zustaendigkeit.lean`](AustrianLawLean/FinStrG/Zustaendigkeit.lean) | §§ 53, 58 FinStrG, OGH RS0086282, RS0086992 | `gruppe_monoton`, `finanzordnungswidrigkeit_nie_gericht`, `ustbetrug_immer_gericht`, `zusammenrechnung_beispiel` |
| [`FinStrG/Strafrahmen.lean`](AustrianLawLean/FinStrG/Strafrahmen.lean) | §§ 15, 16, 21, 23, 33 Abs 5, 34 Abs 3, 39 Abs 3, 49 Abs 2, 51 Abs 2 FinStrG, OGH RS0086282 | `wertbetrag_monoton`, `gericht_nie_unter_zehntel`, `freiheitsstrafe_organ`, `zusammentreffen_nie_unter_einzelnem` |
| [`FinStrG/Selbstanzeige.lean`](AustrianLawLean/FinStrG/Selbstanzeige.lean) | § 29, § 14 Abs 3 FinStrG, OGH RS0106202, RS0086250, RS0086251, VwGH Ro 2022/16/0020, Ro 2025/13/0044 | `straffrei_setzt_alles_voraus`, `erhoehung_monoton`, `sprung_bei_33000`, `pruefung_nie_straffrei_ohne_beginn` |
| [`FinStrG/Verjaehrung.lean`](AustrianLawLean/FinStrG/Verjaehrung.lean) | § 31 FinStrG, § 207 BAO, VwGH 2000/14/0001, 2007/15/0165, Ra 2025/13/0112 | `strafe_kann_vor_abgabe_verjaehren`, `beginn_nie_vor_festsetzungsverjaehrung`, `abs5_nie_ueber_zehn_jahre`, `folgetat_nie_kuerzer` |
| [`FinStrG/Verband.lean`](AustrianLawLean/FinStrG/Verband.lean) | § 28a, § 39 Abs 3 FinStrG, §§ 2, 3 VbVG, OGH RS0134460, RS0134213, VwGH Ra 2024/13/0008 | `uebergabe_an_finstrg`, `behoerde_nie_ueber_geldstrafe`, `gericht_hoechstens_anderthalbfach`, `anderthalbfach_nie_milder` |
| [`AVRAG/Konkurrenzklausel.lean`](AustrianLawLean/AVRAG/Konkurrenzklausel.lean) | § 2c, § 2e AVRAG, §§ 36, 37 AngG, ASVG § 45, OGH RS0029953 | `pruefe_gleich_fuer_beide_grundlagen`, `wirksam_nur_wenn_alle_huerden`, `entgelt_an_der_grenze_unwirksam`, `mehr_entgelt_bleibt_wirksam`, `strafe_hoechstens_sechsfach` |
| [`AVRAG/Betriebsuebergang.lean`](AustrianLawLean/AVRAG/Betriebsuebergang.lean) | §§ 3 bis 6 AVRAG, OGH RS0082749, RS0126635, RS0112978 | `eintritt_ausser_konkurs`, `widerspruch_nur_bei_nichtuebernahme`, `kv_entgelt_nie_geschmaelert`, `veraeusserer_haftung_antitoner` |
| [`AVRAG/Ausbildungskosten.lean`](AustrianLawLean/AVRAG/Ausbildungskosten.lean) | § 2d AVRAG, OGH RS0124682, RS0127499 | `rueckersatz_antiton`, `rueckersatz_hoechstens_kosten`, `nicht_aliquot_nichts`, `nach_bindung_nichts`, `ag_kuendigung_kein_rueckersatz` |
| [`BEinstG/Beschaeftigungspflicht.lean`](AustrianLawLean/BEinstG/Beschaeftigungspflicht.lean) | §§ 1 bis 5, 7, 9, 9a BEinstG, Ausgleichstaxe 2024 bis 2026 (VO BGBl. II Nr. 280/2025), OGH RS0125135, VwGH Ra 2018/11/0219 | `pflicht_erst_ab_25`, `einstellung_senkt_taxe_nie`, `erfuellt_keine_taxe`, `stufen_steigen` |
| [`BEinstG/Kuendigung.lean`](AustrianLawLean/BEinstG/Kuendigung.lean) | § 8 BEinstG (Zustimmung des Behindertenausschusses, Wartezeit von vier Jahren), OGH RS0052626, RS0129631 | `ohne_zustimmung_nie_wirksam`, `schutz_monoton_in_dauer`, `nach_vier_jahren_geschuetzt`, `gesetzliche_frist_nie_unter_vier_wochen` |
| [`BEinstG/Diskriminierung.lean`](AustrianLawLean/BEinstG/Diskriminierung.lean) | §§ 3, 7b, 7e, 7f, 7i, 7k, 7p BEinstG, OGH RS0126582, RS0130640 | `weg_wie_glbg`, `geschuetzte_kuendigung_kein_7f`, `klage_nie_ohne_schlichtung`, `schlichtung_verkuerzt_nie`, `restfrist_kuendigung_kuerzer_als_glbg` |
| [`AVRAG/Weiterbildung.lean`](AustrianLawLean/AVRAG/Weiterbildung.lean) | §§ 11, 11a AVRAG (Bildungskarenz, Bildungsteilzeit), VwGH Ra 2022/08/0010, Ra 2021/08/0032 | `karenz_teilzeit_nicht_gleichzeitig`, `wechsel_karenz_zu_teilzeit`, `wechsel_teilzeit_zu_karenz`, `halbe_arbeitszeit_grenze`, `wirksam_erst_nach_zustellung`, `abfertigung_nicht_null`, `sonderzahlung_monoton` |
| [`AMSG/Weiterbildungsbeihilfe.lean`](AustrianLawLean/AMSG/Weiterbildungsbeihilfe.lean) | § 37e AMSG (Weiterbildungsbeihilfe, Kann-Leistung) | `kurs_zu_klein_nie_moeglich`, `karenz_hoehe_in_grenzen`, `karenz_hoehe_monoton`, `anteile_summe` |
| [`AlVG/Weiterbildungsgeld.lean`](AustrianLawLean/AlVG/Weiterbildungsgeld.lean) | §§ 26, 26a AlVG (Fassung 31.3.2025, außer Kraft), § 80 Abs 19, § 81 Abs 19 AlVG | `rechtslage_nach_aufhebung`, `aufgehoben_kein_geld`, `wbg_mindestens`, `anrechnung_konsistent`, `btz_monoton` |
| [`UVG/Voraussetzungen.lean`](AustrianLawLean/UVG/Voraussetzungen.lean) | §§ 2, 3, 4, 20 UVG, OGH RS0126246, RS0108900, RS0076036, RS0135356 | `titel_gruende_brauchen_titel`, `haushalt_mit_schuldner_nie`, `zahlung_allein_stellt_nicht_ein` |
| [`UVG/Hoehe.lean`](AustrianLawLean/UVG/Hoehe.lean) | §§ 5 bis 8, 18, 22, 24, 26 bis 29 UVG, § 293 ASVG, OGH RS0042675, RS0076314 | `staffel_monoton_im_alter`, `vorschuss_le_hoechstbetrag`, `verteile27_vorrang_laufender` |
| [`ABGB/Name.lean`](AustrianLawLean/ABGB/Name.lean) | §§ 93 bis 93c, 155 bis 157 ABGB, § 7 EPG | `ohne_bestimmung_behalten`, `epg_wie_ehe_ohne_bestimmung`, `ehegattendoppelname_hoechstens_zwei_teile`, `kind_ohne_bestimmung_mutter`, `kind_neubestimmung_nur_mit_anlass` |
| [`NAeG/Namensaenderung.lean`](AustrianLawLean/NAeG/Namensaenderung.lean) | §§ 1 bis 3 NÄG, VwGH Ra 2024/01/0412, Ra 2025/01/0042 | `kindeswohl_versagt_immer`, `ohne_hindernis_bewilligt`, `sperre_nicht_bei_frueherem_namen`, `mehrere_namen_ausnahme` |
| [`TilgG/Tilgungsfrist.lean`](AustrianLawLean/TilgG/Tilgungsfrist.lean) | §§ 1 bis 5 TilgG 1972 | `zweite_verurteilung_verschiebt_tilgung`, `fristLange_ueber_einzel`, `kurze_verlaengern_nicht`, `untilgbar_blockiert_gruppe`, `getilgt_monoton` |
| [`TilgG/Auskunft.lean`](AustrianLawLean/TilgG/Auskunft.lean) | §§ 1, 6 TilgG 1972, §§ 9, 10 StRegG, VwGH 96/01/0985 | `getilgt_nie_in_auskunft`, `waffenbehoerde_sieht_beschraenktes`, `alles_oder_nichts`, `besondere_bescheinigung_ignoriert_beschraenkung` |
| [`TilgG/Anschluss.lean`](AustrianLawLean/TilgG/Anschluss.lean) | § 1 TilgG 1972 mit § 13 GewO und § 8 WaffG, VwGH Ra 2021/21/0071, Ra 2020/04/0083 | `getilgt_schliesst_nicht_aus`, `gewerbeausschluss_endet_nach_fuenf_jahren`, `getilgt_ohne_waffenrechtliche_wirkung` |
| [`KHVG/Versicherungssumme.lean`](AustrianLawLean/KHVG/Versicherungssumme.lean) | §§ 9, 10 KHVG (Anschluss an §§ 15, 16 EKHG) | `pauschal_ist_summe_der_teile`, `pkw_teile_wie_ekhg`, `ekhg_einzelhoechstbetrag_gedeckt`, `innerhalb_teile_voll_gedeckt`, `rente_nie_mehr_als_vereinbart` |
| [`KHVG/Obliegenheit.lean`](AustrianLawLean/KHVG/Obliegenheit.lean) | §§ 5, 6, 7, 11 KHVG, VersVG § 6, OGH RS0119238, RS0121823, RS0114799, RS0114800 | `regress_hoechstens_22000`, `ein_verstoss_hoechstens_11000`, `sonstige_obliegenheit_nie_leistungsfrei`, `fsg14_abs8_genuegt_nicht`, `unverschuldet_kein_regress`, `pruefe_gedeckelt` |
| [`KHVG/Direktanspruch.lean`](AustrianLawLean/KHVG/Direktanspruch.lean) | § 59 KFG, §§ 24, 26, 27, 29 KHVG, OGH RS0121052, RS0130396, RS0134597 | `leistungsfreiheit_aendert_nichts`, `zahlung_hoechstens_summe_und_schaden`, `schaden_in_nachfrist_gedeckt`, `ohne_anzeige_bleibt_deckung`, `regress_hoechstens_deckel`, `verjaehrung_hoechstens_zehn_jahre` |
| [`KHVG/Laufzeit.lean`](AustrianLawLean/KHVG/Laufzeit.lean) | §§ 14, 14a, 14b, 16 KHVG | `ende_ist_monatserster`, `kuendigung_zu_spaet`, `praemienerhoehung_kuendigung_frist`, `anpassung_frueher_als_ein_jahr_unwirksam` |
| [`GrStG/Steuer.lean`](AustrianLawLean/GrStG/Steuer.lean) | §§ 9, 18, 19, 24, 26, 27 GrStG, MRG § 21 Abs 2 (Verweis) | `ermaessigung_nie_teurer`, `messbetrag_monoton`, `jahresbetrag_monoton_hebesatz`, `zerlegung_summe_kann_abweichen` |
| [`GrStG/Befreiung.lean`](AustrianLawLean/GrStG/Befreiung.lean) | §§ 1 bis 5, 8, 18 Abs 4, 21, 22, 23 GrStG, VwGH 2008/16/0128, Ro 2020/16/0043 | `wohnen_nie_befreit`, `landforst_nie_befreit`, `bundesbahn_betrieb_nie_voll`, `befreit_erst_ab_folgejahr` |
| [`GebG/Mietvertrag.lean`](AustrianLawLean/GebG/Mietvertrag.lean) | § 33 Tarifpost 5 GebG, VwGH Ro 2025/16/0003, Ro 2025/16/0004, Ra 2023/16/0059, Ro 2024/16/0004 | `wohnraum_immer_befreit`, `bestimmt_hoechstens_18_jahreswerte`, `kurz_bestimmt_billiger_als_unbestimmt`, `kombination_ueber_deckel` |
| [`NOeKGG/Pflichtjahr.lean`](AustrianLawLean/NOeKGG/Pflichtjahr.lean) | § 19a Abs 1 bis 4, 8 NÖ KG 2006 | `pflichtjahre_ein_jahr`, `verpflichtet_vor_schulpflicht`, `ausnahme_verdraengt_pflicht`, `haeuslich_lage` |
| [`NOeKGG/Besuch.lean`](AustrianLawLean/NOeKGG/Besuch.lean) | §§ 19a Abs 5, 6, 23 Abs 2, 25, 18 Abs 3 NÖ KG 2006 | `vier_tage_bildungszeit_zu_wenig`, `urlaub_ueber_fuenf_wochen_nie_zulaessig`, `werktage_7_bis_13_beitragsfrei`, `pflichtkind_kein_drittbeitrag` |
| [`NOeKGG/Strafe.lean`](AustrianLawLean/NOeKGG/Strafe.lean) | §§ 37 Abs 2, 21 Abs 1 NÖ KG 2006 | `nur_fuenf_absaetze_erfasst`, `ohne_pflicht_nur_elternpflichten`, `verletzt_ist_erfasst` |
| [`NOeKGG/Anschluss.lean`](AustrianLawLean/NOeKGG/Anschluss.lean) | Art. 5, 6, 13 Vereinbarung Art. 15a B-VG Elementarpädagogik (BGBl. I Nr. 148/2022), SchPflG § 2, § 24 | `vereinbarung_letztes_jahr_vor_schule`, `noe_wie_vereinbarung`, `uebergang_zur_schulpflicht`, `hoechststrafe_ueber_schulpflicht` |
| [`BAO/Schenkungsmeldung.lean`](AustrianLawLean/BAO/Schenkungsmeldung.lean) | § 121a Abs 1 bis 4, 8, § 25 BAO, VwGH Ra 2023/13/0118 | `zusammenrechnung_loest_aus`, `mehr_wert_bleibt_anzeigepflichtig`, `angehoerige_nie_strenger`, `cousin_ja_cousinenkind_nein`, `frist_beispiele` |
| [`FinStrG/Schenkungsmeldung.lean`](AustrianLawLean/FinStrG/Schenkungsmeldung.lean) | § 49a Abs 1 und 2 FinStrG | `fahrlaessig_straflos`, `rechtzeitig_nie_strafbar`, `hoechststrafe_zehntel`, `selbstanzeige_beispiele` |
| [`EStG/Unentgeltlich.lean`](AustrianLawLean/EStG/Unentgeltlich.lean) | § 6 Z 9, § 30 Abs 1 Satz 3 EStG, VwGH Ra 2022/13/0086, Ra 2019/15/0052 | `erbe_wie_vorgaenger`, `kette_egal`, `betrieb_buchwert_unabhaengig_vom_wert` |
| [`WGG/Entgelt.lean`](AustrianLawLean/WGG/Entgelt.lean) | §§ 13, 14, 14d WGG, OGH RS0118036, RS0133453 | `kostendeckung_angemessen_iff`, `evbSatz_mono`, `evbSatz_le_hoechst`, `evb_elftes_jahr`, `evb_tabelle_nah_an_formel`, `eigenzins_mono`, `auslauf_deckel_iff`, `unwirksam_iff` |
| [`WGG/Finanzierungsbeitrag.lean`](AustrianLawLean/WGG/Finanzierungsbeitrag.lean) | §§ 17, 17a WGG, OGH RS0134344, RS0116682, RS0116683 | `rueckzahlung_mono`, `rueckzahlung_le`, `nachfolger_hoechstens`, `vor1955_kein_anspruch` |
| [`WGG/Eigentum.lean`](AustrianLawLean/WGG/Eigentum.lean) | §§ 15b bis 15e, 14d Abs 5 WGG, OGH RS0114513, RS0134530, RS0131096 | `fenster_genau_6_bis_20`, `litA_nach_30_jahren_nie`, `litA_verlangt_alles`, `bauberechtigte_litB` |
| [`WGG/Mietrecht.lean`](AustrianLawLean/WGG/Mietrecht.lean) | § 20 WGG (Anwendung des MRG), OGH RS0118768 | `entgeltregeln_ausser_2a`, `mrg_unternehmer_laenger`, `ersatz_mono`, `ausnahme_nie_mehr` |
| [`IFG/Geheimhaltung.lean`](AustrianLawLean/IFG/Geheimhaltung.lean) | § 6, § 9 Abs 2 und 3, § 13 Abs 2 IFG, VwGH Ra 2026/09/0019 | `ohne_grund_keine_geheimhaltung`, `teil_nie_ganz`, `allgemein_verfuegbare_daten_kein_grund`, `private_nie_weniger_geheim` |
| [`IFG/Pflicht.lean`](AustrianLawLean/IFG/Pflicht.lean) | Art 22a Abs 1 und 3 B-VG, §§ 1, 2, 4, 13, 20 IFG, VwGH Ra 2026/09/0032 | `kleine_gemeinde_nie_pflicht`, `vor_stichtag_nie_pflicht`, `grosser_vertrag_ist_allgemeines_interesse`, `boersennotiert_nie_informationspflichtig` |
| [`IFG/Zugang.lean`](AustrianLawLean/IFG/Zugang.lean) | Art 22a Abs 2 B-VG, §§ 7, 9, 10, 13 Abs 4, 16 IFG, VfGH G136/2025, VwGH Ro 2026/09/0007 | `ohne_tatbestand_voller_zugang`, `gericht_kein_zugang`, `privat_formmangel`, `unzustaendig_wird_weitergeleitet`, `anhoerung_unterbleibt_nur_bei_grundrecht` |
| [`IFG/Verfahren.lean`](AustrianLawLean/IFG/Verfahren.lean) | §§ 8, 11, 12, 14 IFG, VwGH Ro 2026/09/0012, Ra 2026/09/0032 | `verlaengerung_mindestens_vier_wochen_mehr`, `verspaetete_mitteilung_wirkungslos`, `saeumnis_nach_zwei_monaten`, `privat_antrag_frist_beginnt_nach_fristende`, `alles_gebuehrenfrei` |
| [`WG/Wehrpflicht.lean`](AustrianLawLean/WG/Wehrpflicht.lean) | §§ 10, 19, 20 WG 2001, VwGH 2010/11/0198 | `wehrpflichtig_nur_maennliche_staatsbuerger`, `funktion_verlaengert`, `rest_monoton` |
| [`WG/Stellung.lean`](AustrianLawLean/WG/Stellung.lean) | §§ 17, 18 WG 2001, VwGH Ro 2014/11/0021 | `tauglich_braucht_arzt`, `abwesenheit_kein_beschluss`, `geistlicher_befreit` |
| [`WG/Aufschub.lean`](AustrianLawLean/WG/Aufschub.lean) | § 26 WG 2001, VwGH Ra 2022/11/0196, 2008/11/0087, 2003/11/0013 | `aufschubEnde_hoechstens`, `einberufen_binnen_jahr_kein_z1`, `harmonisierung_verletzt_keine_befreiung` |
| [`ZDG/Zivildiensterklaerung.lean`](AustrianLawLean/ZDG/Zivildiensterklaerung.lean) | §§ 1, 5, 5a ZDG, VwGH 2013/11/0099, 2010/03/0106 | `ruhen_beginnt_zwei_tage_vor_zustellung`, `verlegung_beendet_ruhen_nicht`, `mangel_keine_zivildienstpflicht` |
| [`ZDG/Dauer.lean`](AustrianLawLean/ZDG/Dauer.lean) | § 1 Abs 5, § 7 ZDG, VwGH Ra 2024/11/0124 | `praesenzdienst_nie_laenger`, `mindestens_vier_monate`, `ab_35_nur_nach_gwd` |
| [`APSG/Kuendigungsschutz.lean`](AustrianLawLean/APSG/Kuendigungsschutz.lean) | §§ 1, 3, 5, 12, 13 APSG, OGH RS0108163, RS0030364 | `ohne_zustimmung_unwirksam`, `nach_schutzende_ausserhalb`, `kurzer_dienst_halbe_dauer` |
| [`APSG/Fristen.lean`](AustrianLawLean/APSG/Fristen.lean) | §§ 6, 7 APSG, OGH RS0126744 | `hemmung_nie_frueher`, `ohne_mitteilung_keine_hemmung`, `wiederantritt_sechs_werktage` |
| [`VZKG/Basiskonto.lean`](AustrianLawLean/VZKG/Basiskonto.lean) | §§ 23 bis 27, 32 VZKG, OGH RS0132480 | `gesperrtes_konto_kein_ablehnungsgrund`, `ohne_ablehnungsgrund_muss_eroeffnet_werden`, `schutzbeduerftig_nie_teurer`, `sofort_nur_bei_z1_z3` |
| [`VZKG/Kontowechsel.lean`](AustrianLawLean/VZKG/Kontowechsel.lean) | §§ 14, 16 bis 21 VZKG | `fruehester_stichtag_hoechstens_13`, `ermaechtigung_alle_inhaber`, `langer_vertrag_kein_kuendigungsentgelt` |
| [`OeZG/Geltung.lean`](AustrianLawLean/OeZG/Geltung.lean) | §§ 1, 2, 7 ÖZG; keine Rechtsprechung (VwGH, OGH abgefragt) | `ausnahme_nur_wenn_erfasst`, `geltung_gilt_iff`, `genossenschaft_erfasst`, `bahnhof_flaeche` |
| [`OeZG/Offenhaltezeiten.lean`](AustrianLawLean/OeZG/Offenhaltezeiten.lean) | §§ 3 bis 6, 8 bis 11 ÖZG, § 27 ARG; keine Rechtsprechung | `ohne_verordnung_ruhetage_geschlossen`, `verordnung_nie_strenger`, `hoechstmass_mindestens_72`, `gesamtOk_mit_verordnung`, `voller_rahmen_ueberschreitet`, `bedienung_nach_ende` |
| [`ASchG/Gefahrenermittlung.lean`](AustrianLawLean/ASchG/Gefahrenermittlung.lean) | §§ 4, 5 ASchG, VwGH Ra 2015/02/0145, Ra 2015/02/0131 | `maengel_leer_iff`, `jeder_anlass_verlangt_ueberpruefung`, `strafziffern_nur_5_6_7` |
| [`ASchG/Sicherheitsvertrauenspersonen.lean`](AustrianLawLean/ASchG/Sicherheitsvertrauenspersonen.lean) | § 10, § 130 Abs 1 Z 12 ASchG, VwGH 2005/02/0198 | `pflicht_iff`, `luecke_11_bis_50`, `einwand_bei_genau_einem_drittel` |
| [`ASchG/Praeventivdienste.lean`](AustrianLawLean/ASchG/Praeventivdienste.lean) | §§ 73, 77a, 78a, 82a ASchG | `praeventionszeit_monoton`, `anteile_mindestens_75`, `groessere_staette_nie_seltener`, `lehrlinge_bis_53` |
| [`ASchG/Bildschirmarbeit.lean`](AustrianLawLean/ASchG/Bildschirmarbeit.lean) | §§ 67, 68 ASchG | `ohne_bildschirmarbeit_keine_rechte`, `kosten_nie_beim_arbeitnehmer`, `homeoffice_kein_tischanspruch` |
| [`ASchG/Strafbestimmungen.lean`](AustrianLawLean/ASchG/Strafbestimmungen.lean) | § 130 ASchG (Rahmen) | `wiederholung_nie_milder`, `arbeitnehmer_milder`, `unter_mindeststrafe_unzulaessig` |
| [`AsylG/Schutzstatus.lean`](AustrianLawLean/AsylG/Schutzstatus.lean) | §§ 3, 6 bis 9 AsylG, VwGH Ra 2025/19/0354 | `ab_zweiter_verlaengerung_fuenf_jahre`, `subsidiaer_nur_ohne_asyl`, `rueckkehr_nach_fuenf_jahren`, `vordringlich_ist_keine_entziehung` |
| [`AsylG/Aufenthaltsberechtigung.lean`](AustrianLawLean/AsylG/Aufenthaltsberechtigung.lean) | §§ 54 bis 59 AsylG, VwGH Ra 2026/17/0023 | `plus_wie_rwr_kartePlus`, `plus_braucht_modul1_oder_erwerb`, `titel56_braucht_fuenf_und_drei_jahre`, `antragsart_schutz_wie_nag`, `art8_titel_wenn_unverhaeltnismaessig` |
| [`AsylG/Familienverfahren.lean`](AustrianLawLean/AsylG/Familienverfahren.lean) | § 34 AsylG, VwGH Ra 2025/19/0354 | `familienstatus_nie_schwaecher`, `entzugsverfahren_sperrt`, `kette_nur_fuer_minderjaehrige_kinder` |
| [`OTPG/Grundsaetze.lean`](AustrianLawLean/OTPG/Grundsaetze.lean) | § 4 OTPG (freiwillig, unentgeltlich, Organhandel, Werbung) | `gewinn_immer_verboten`, `entschaedigung_nur_lebend_angemessen`, `ohne_gewinn_nicht_nichtig` |
| [`OTPG/Verstorbene.lean`](AustrianLawLean/OTPG/Verstorbene.lean) | §§ 5 bis 7 OTPG (Widerspruchslösung, Widerspruchsregister) | `widerspruch_geht_vor`, `angehoerige_ohne_wirkung`, `vertreter_widerspruch_wirkt`, `zulaessig_nur_wenn` |
| [`OTPG/Lebendspende.lean`](AustrianLawLean/OTPG/Lebendspende.lean) | §§ 4, 8, 9 OTPG (Alter, Aufklärung, Einwilligung, Nachsorge), § 21 ABGB, §§ 902, 903 ABGB | `minderjaehrig_nie`, `spende_vor_18_geburtstag_unzulaessig`, `verzicht_ohne_wirkung`, `widerruf_stoppt`, `zulaessig_nur_wenn` |
| [`OTPG/Strafbestimmungen.lean`](AustrianLawLean/OTPG/Strafbestimmungen.lean) | § 18 OTPG (Verwaltungsstrafen) | `hoechststrafe_hochstens`, `hochstufung_auf_abs2`, `widerspruch_missachtet`, `todesfeststellung_nicht_in_18`, `formfehler_nicht_in_18` |
| [`GSpG/Begriffe.lean`](AustrianLawLean/GSpG/Begriffe.lean) | §§ 1 bis 4 GSpG, VwGH Ro 2025/12/0027, Ra 2025/12/0008 | `ohne_unternehmer_keine_verbotene_ausspielung`, `mit_konzession_nie_verboten`, `turnier_grenzen`, `tombola_grenzen` |
| [`GSpG/Spielbank.lean`](AustrianLawLean/GSpG/Spielbank.lean) | § 25 GSpG (Abs 1 bis 5) | `unter18_nie_zutritt`, `falsche_angaben_keine_haftung`, `drittstaat_keine_haftung` |
| [`GSpG/Strafen.lean`](AustrianLawLean/GSpG/Strafen.lean) | §§ 52, 53, 54 GSpG, § 168 StGB, VwGH Ra 2024/12/0057, OGH RS0135233 | `abs3_vorrang`, `gericht_nur_ohne_verwaltungsuebertretung`, `rahmen_pro_geraet_hoechstens_abs1`, `wiederholung_nie_milder` |
| [`VOG/Anspruch.lean`](AustrianLawLean/VOG/Anspruch.lean) | § 1 VOG (Handlung mit mehr als sechs Monaten Strafdrohung, Staatsangehörigkeit, Tatort, Hinterbliebene), Anschluss an §§ 83, 84, 88 StGB, VwGH 2011/11/0102, 2012/11/0209 | `vorsaetzliche_kv_ist_vog_tat`, `fahrlaessige_kv_keine_vog_tat`, `erwerb_nach_tat_nur_inland`, `kinder_altersgrenzen` |
| [`VOG/Leistungen.lean`](AustrianLawLean/VOG/Leistungen.lean) | §§ 2, 6a, 12 VOG, VwGH 2011/11/0102, Ro 2014/11/0017 | `pauschale_stufen`, `pauschale_nur_bei_schwerer_kv`, `dauerfolgen_mindestens_8000`, `bund_und_taeter_hoechstens_pauschale` |
| [`VOG/Ausschluss.lean`](AustrianLawLean/VOG/Ausschluss.lean) | § 8 VOG, VwGH 2011/11/0025, 2012/11/0209 | `raufhandel_schliesst_alles_aus`, `hinterbliebene_ohne_raufhandel_und_selbstgefaehrdung`, `weigerung_heilverfahren_nur_abs4` |
| [`VOG/Antrag.lean`](AustrianLawLean/VOG/Antrag.lean) | § 10 Abs 1 und 1a VOG, VwGH Ra 2024/11/0181 | `verspaetung_kostet_rueckwirkung`, `verspaeteter_antrag_pauschale_nicht_geregelt`, `minderjaehrige_pauschale_nach_strafverfahren` |
| [`ZaDiG/NichtAutorisiert.lean`](AustrianLawLean/ZaDiG/NichtAutorisiert.lean) | §§ 4, 55, 58, 63 bis 68 ZaDiG 2018, OGH RS0133685, RS0128543, RS0132540; Analogie RS0128542, RS0131357 | `ohne_ska_keine_haftung`, `leicht_hoechstens_50_euro`, `ohne_unterstuetzende_beweismittel_keine_schwere_haftung`, `erstattung_unabhaengig_von_verschulden` |
| [`PHG/Haftung.lean`](AustrianLawLean/PHG/Haftung.lean) | §§ 1 bis 9, 11 bis 15 PHG, OGH RS0111170, RS0114120, RS0107605, RS0126150, RS0135248 | `phg_ohne_verschulden`, `haendler_haftet_gdw`, `abgb_fuellt_luecke`, `klagbar_hoechstens_zehn_jahre` |
| [`AHG/Haftung.lean`](AustrianLawLean/AHG/Haftung.lean) | §§ 1, 2, 3, 6, 8, 9 AHG, OGH RS0108081, RS0026901, RS0043435, RS0052920, RS0114221, RS0111778, RS0134228, RS0022989, RS0124590, RS0049948 | `rettungspflicht_verletzt`, `ergreifen_nie_schlechter`, `organ_nie_klagbar`, `regress_nur_ab_grob`, `rechtskraft_haelt_verjaehrung_offen` |
| [`BStMG/Vignette.lean`](AustrianLawLean/BStMG/Vignette.lean) | §§ 2, 5, 6, 9 Abs 5, 10, 11, 12, 13, 32 BStMG 2002 | `grenze_3500`, `preise_2024`, `preise_vpv_2025`, `preis_monoton`, `kuerzere_vignette_nie_teurer`, `zweimonats_ende`, `klebevignette_nur_vor_dezember_2026` |
| [`BStMG/Mautprellerei.lean`](AustrianLawLean/BStMG/Mautprellerei.lean) | §§ 19, 20, 21, 23, 32 BStMG 2002, VwGH Ra 2019/06/0174, Ra 2025/06/0122, Ra 2026/06/0105 | `zahlung_in_frist_straflos`, `verspaetete_zahlung_strafbar`, `unwirksame_aufforderung_zahlung_im_verfahren`, `ersatzmaut_unter_mindeststrafe`, `haftung_nur_abs2` |
| [`ASVG/Krankengeld.lean`](AustrianLawLean/ASVG/Krankengeld.lean) | §§ 138, 139, 141, 143 ASVG, OGH RS0083975, RS0106773 | `efzg_voll_ruht_ganz`, `efzg_halb_ruht_haelfte`, `krankengeld_antiton_in_fortzahlung`, `krankengeld_nach_ende_der_fortzahlung` |
| [`ASVG/Kostenerstattung.lean`](AustrianLawLean/ASVG/Kostenerstattung.lean) | § 131 ASVG, OGH RS0113972 | `selbstbehalt_mindestens_20_prozent`, `prozent_nur_mit_luecke` |
| [`ASVG/Rezeptgebuehr.lean`](AustrianLawLean/ASVG/Rezeptgebuehr.lean) | § 136 ASVG | `befreiung_senkt_nie`, `billig_nicht_auf_rechnung` |
| [`ASVG/Arbeitsunfall.lean`](AustrianLawLean/ASVG/Arbeitsunfall.lean) | §§ 175, 176, 177 ASVG, OGH RS0084229, RS0084838, RS0084858, RS0124749, RS0085020, RS0133633 | `arbeitsunfall_gdw`, `privates_wegstueck_ungeschuetzt`, `kinderWeg_ohne_aufsicht`, `verbotswidrig_egal` |
| [`ASVG/Versehrtenrente.lean`](AustrianLawLean/ASVG/Versehrtenrente.lean) | §§ 178 Abs 2, 203, 205 ASVG, OGH RS0084203, RS0106723 | `anspruch_gdw`, `teilrente_le_vollrente`, `vollrente_zwei_drittel`, `schwerversehrt_gdw_summe` |
| [`ASVG/Dienstgeberhaftung.lean`](AustrianLawLean/ASVG/Dienstgeberhaftung.lean) | § 333 ASVG, OGH RS0085236, RS0031306, RS0085140 | `personenschaden_nur_bei_vorsatz`, `sachschaden_bleibt`, `verkehrsmittel_begrenzt_ohne_vorsatz` |
| [`ABGB/Adoption.lean`](AustrianLawLean/ABGB/Adoption.lean) | §§ 191 bis 196 ABGB (Voraussetzungen, Alter, Zustimmung, Anhörung), OGH RS0108316 nur als Quelle | `unter_25_nie_bewilligbar`, `nicht_aelter_nie_bewilligbar`, `spaeter_nie_zu_jung`, `einzelner_ehegatte_braucht_ausnahme`, `verweigerung_ohne_grund_ersetzbar`, `volljaehriges_wahlkind_nicht_ersetzbar` |
| [`ABGB/AdoptionWirkung.lean`](AustrianLawLean/ABGB/AdoptionWirkung.lean) | §§ 197 bis 199 ABGB, § 157 Abs 2 | `wahlkind_erbt_nach_beiden`, `wahlstamm_geht_vor`, `einzeln_haelfte_haelfte`, `stief_laesst_partner_bestehen`, `erloeschen_nie_vor_wirksamwerden`, `leibliche_unterhaltspflicht_nachrangig` |
| [`ABGB/AdoptionEnde.lean`](AustrianLawLean/ABGB/AdoptionEnde.lean) | §§ 200 bis 203 ABGB | `muendlich_widerrufbar_nur_fuenf_jahre`, `aufhebung_stellt_leibliche_her`, `aufhebung_nur_gegen_beide`, `ohne_grund_unzulaessig` |
| [`ABGB/Fund.lean`](AustrianLawLean/ABGB/Fund.lean) | §§ 388 bis 400 ABGB (verloren, vergessen, Anzeige, Finderlohn, Eigentumserwerb, Schatz), OGH RS0012100 | `vergessen_hoechstens_halb`, `finderlohn_monoton`, `schuldhafte_verletzung_kein_lohn`, `anspruch_haelt_eigentum_ab`, `kurze_frist_nur_bis_100_euro`, `schatz_summe` |
| [`ABGB/Verjaehrung.lean`](AustrianLawLean/ABGB/Verjaehrung.lean) | §§ 1451, 1478 bis 1480, 1486, 1487, 1489, 1494, 1497, 1501, 1502 ABGB, §§ 902, 903, OGH RS0034206, RS0032394, RS0034477, RS0032401, RS0034849 | `schadenersatz_klagefrist_ist_frist`, `ahg_ohne_hemmung_ist_1489`, `klage_wirkt_nur_rechtzeitig`, `ohne_einwendung_nie_abgewiesen`, `hemmung_nie_verkuerzt`, `anerkenntnis_nach_ablauf_wirkungslos`, `verlaengerung_nie_wirksam` |
| [`VoBG/Einleitung.lean`](AustrianLawLean/VoBG/Einleitung.lean) | §§ 3, 5 Abs 4, 6, 18 VoBG 2018, § 3 WEviG, VfGH E714/2025, WIII1/2019 | `ausreichend_mono`, `schwelle_genau`, `stattgabe_braucht_alles`, `stellvertreter_ohne_nachweis_nicht_stattgegeben` |
| [`VoBG/Eintragung.lean`](AustrianLawLean/VoBG/Eintragung.lean) | Art 41 Abs 2 B-VG, §§ 6 bis 9, 13, 14, 17 VoBG 2018, §§ 2, 3 WEviG, VfGH WIII1/2019, WIII1/2026 | `stimmberechtigt_iff`, `geburtstag_letzter_tag`, `vorliegt_mono`, `laender_alternative_ueberfluessig`, `rueckerstattung_fuenffach` |
| [`VAbstG/Volksabstimmung.lean`](AustrianLawLean/VAbstG/Volksabstimmung.lean) | Art 45, 46 B-VG, §§ 1, 2 VAbstG | `stimmberechtigung_unterscheidet_sich`, `keine_mindestbeteiligung`, `gleichstand_nicht_angenommen` |
| [`VBefrG/Volksbefragung.lean`](AustrianLawLean/VBefrG/Volksbefragung.lean) | Art 49b B-VG, §§ 1, 2 VBefrG, VfGH WIII2/2013 | `findet_statt_braucht_beschluss`, `wahl_nie_gegenstand`, `gleichstand_keine_mehrheit` |
| [`DMSG/Unterschutzstellung.lean`](AustrianLawLean/DMSG/Unterschutzstellung.lean) | §§ 1, 2, 2a, 3 DMSG, VwGH Ra 2023/09/0125 | `privat_ohne_bescheid_ungeschuetzt`, `bescheid_geht_vor`, `wirtschaftlichkeit_unbeachtlich` |
| [`DMSG/Veraenderung.lean`](AustrianLawLean/DMSG/Veraenderung.lean) | §§ 4, 5 DMSG, VwGH Ra 2025/09/0024 | `baurecht_ersetzt_denkmal_nicht`, `denkmal_ersetzt_baurecht_nicht`, `zerstoerung_strenger`, `bewilligung_hoechstens_60_monate` |
| [`DMSG/Bodenfunde.lean`](AustrianLawLean/DMSG/Bodenfunde.lean) | §§ 8, 9, 10 DMSG, §§ 398 bis 400 ABGB | `meldung_unabhaengig_von_schatz`, `teilung_unabhaengig_von_meldung`, `schutz_mindestens_fuenf_tage`, `metall_auf_geschuetztem_grund_verboten` |
| [`DMSG/Strafen.lean`](AustrianLawLean/DMSG/Strafen.lean) | § 37 DMSG | `nur_zerstoerung_gerichtlich`, `rangfolge_hoechstbetraege`, `fahrlaessig_nicht_nach_37` |
| [`EStG/Altbestand.lean`](AustrianLawLean/EStG/Altbestand.lean) | § 124b Z 185 EStG, § 30 EStG alt, VwGH Ra 2022/13/0017 | `altbestand_aktie_steuerfrei`, `stichtag_trennt`, `nach_maerz_2012_nie_spekulation`, `krypto_stichtag_gleich` |
| [`EStG/Wertpapiere.lean`](AustrianLawLean/EStG/Wertpapiere.lean) | §§ 27, 27a EStG, VwGH Ro 2020/15/0016 | `nebenkosten_nie_abziehbar_privat`, `kauf_vertauschbar`, `verkauf_erhaelt_kosten`, `anrechnung_hoechstens` |
| [`EStG/Verlustausgleich.lean`](AustrianLawLean/EStG/Verlustausgleich.lean) | § 27 Abs 8, § 93 Abs 6, § 97 Abs 2 EStG | `ausgleichbar_wie_krypto`, `verlust_zuerst_dann_gewinn`, `schritt_gutschrift_hoechstens`, `option_nie_mehr_steuer` |
| [`EStG/Wegzug.lean`](AustrianLawLean/EStG/Wegzug.lean) | § 27 Abs 6 Z 1 und 2, § 27a Abs 3 Z 2 lit b EStG, VwGH Ro 2020/15/0016 | `wegzug_ist_veraeusserung`, `uebertrag_ohne_auftrag_ist_veraeusserung`, `neue_kosten_neutral` |
| [`InvFG/Ausschuettungsgleich.lean`](AustrianLawLean/InvFG/Ausschuettungsgleich.lean) | § 186 InvFG 2011, VwGH Ra 2021/15/0085 | `doppelbesteuerung_vermieden`, `schaetzung_mindestens_zehntel`, `privat_hoechstens_betrieb` |
| [`EStG/WegzugBetrieb.lean`](AustrianLawLean/EStG/WegzugBetrieb.lean) | § 6 Z 6 EStG (Überführung ins Ausland, Raten über fünf bzw. zwei Jahre, Fälligstellung), § 98 Abs 1 Z 3, VwGH 2005/15/0076 | `raten_summe`, `raten_gleichmaessig`, `raten_nur_eu_auf_antrag`, `schuld_monoton` |
| [`EStG/WegzugFolgen.lean`](AustrianLawLean/EStG/WegzugFolgen.lean) | § 27 Abs 6 Z 1 lit a bis f, § 27a Abs 3 Z 2 lit b und Z 4 lit b, § 1, § 31 EStG, VwGH 2013/13/0038 | `nichtfestsetzung_nur_auf_antrag_in_eu`, `nachweispflicht_grenze`, `bemessung_nie_ueber_wegzugswert`, `wiedereintritt_ak_hoechstens_urspruenglich` |
| [`BWAG/Abgabe.lean`](AustrianLawLean/BWAG/Abgabe.lean) | §§ 1 bis 5, 9 BWAG, § 55 BewG (Bodenwertabgabe auf unbebaute Grundstücke; kein VwGH-Rechtssatz) | `unter_grenze_befreit`, `betrag_ueber_grenze`, `betrag_monoton`, `ueberschuss_nie_mehr`, `bebauung_hebt_auf` |
| [`StiftEG/Eingangssteuer.lean`](AustrianLawLean/StiftEG/Eingangssteuer.lean) | §§ 1, 2, 3, 5 StiftEG (3,5 vH, 25 vH bei Mangel; Grundstücke frei), VwGH 2012/17/0055 | `grundstueck_keine_stiftungseingangssteuer`, `erhoeht_siebenfach`, `schulden_mindern`, `steuer_hoechstens_ein_viertel` |
| [`ErbStG/Rest.lean`](AustrianLawLean/ErbStG/Rest.lean) | § 1 Abs 1, § 34 Abs 1 Z 13 und 14 ErbStG, VfGH G54/06 ua, G23/07 ua | `nach_2008_keine_erbschaftssteuer`, `zweckzuwendung_nicht_mehr_erhoben`, `vorher_altrecht`, `betrag_nie_positiv` |
| [`Vermoegen/Belastung.lean`](AustrianLawLean/Vermoegen/Belastung.lean) | Querschnitt GrEStG, GGG TP 9, GrStG, BWAG, StiftEG, ErbStG-Rest, ImmoESt, Wertpapiere, Krypto; je Vorgang die Posten (`none` = nicht berechnet) | `erben_nie_mehr_grest_als_kaufen`, `familie_nie_mehr_eintragung`, `unbebaut_kostet_mehr`, `stiftung_haus_nie_billiger_als_kind`, `verkauf_hoechstens_30_prozent`, `vollstaendig_iff` |
| [`KFG/Zulassungsbesitzer.lean`](AustrianLawLean/KFG/Zulassungsbesitzer.lean) | § 103 Abs 1 und 9 KFG, § 5 VStG, VwGH Ra 2026/02/0033 (Spannung: Kontrollsystem) | `anweisungen_genuegen_nicht`, `ueberlassen_nur_an_berechtigte`, `winter_stichtage`, `lebende_person_mit_mindestalter` |
| [`KFG/Lenkerauskunft.lean`](AustrianLawLean/KFG/Lenkerauskunft.lean) | § 103 Abs 2 KFG, VwGH Ra 2026/02/0067, Ra 2023/02/0246, Ra 2026/11/0032, Ra 2024/16/0005 (zwei Spannungen) | `postaufgabe_genuegt_nicht`, `frist_weihnachten`, `fristende_nie_vor_14_tagen`, `verweigerungsrecht_tritt_zurueck`, `wiedereinsetzung_heilt_verspaetung`, `wiederholung_beispiele` |
| [`KFG/Zulassung.lean`](AustrianLawLean/KFG/Zulassung.lean) | §§ 37, 43, 44, 59 KFG, VwGH Ra 2015/11/0105 | `zulassung_genau_ohne_maengel`, `ausnahme_beispiele`, `abmeldung_beispiele`, `mehr_gruende_nie_milder`, `kennzeichen_beispiele` |
| [`KFG/Strafen.lean`](AustrianLawLean/KFG/Strafen.lean) | § 134 Abs 1 bis 5 KFG (Rahmen 10 000 Euro, Rückfall, Handy-Organmandat), VStG § 50 | `schaerfste_nie_milder`, `organmandat_ueber_vstg_grenze`, `unfall_beispiele`, `strafe_bildgebend` |
| [`Jugendschutz.lean`](AustrianLawLean/Jugendschutz.lean) | Ländervergleich über alle neun Bundesländer | `alkohol_tabak_oeffentlich_einheitlich`, `privat_ostregion_vs_rest`, `salzburg_einziges_land_ab_21_uhr`, `oberoesterreich_einziges_land_15_um_0030`, `rauschmittel_erwerb_ungeregelt` |
| [`Altersgrenzen.lean`](AustrianLawLean/Altersgrenzen.lean) | Übersicht der Altersgrenzen im Bundesrecht (acht Module) | `erreicht_iff_schwelle`, `vierzehn_buendel`, `dienstvertrag_aber_kinderarbeit`, `mit_24_alles_erreicht` |
| [`Aenderungen.lean`](AustrianLawLean/Aenderungen.lean) | Regressions- und Änderungstests zu Gesetzesnovellen (EheG 2025, MRG/KSchG/VGG/ABGB § 1159 2026, EStG/VO 2027) | `test_eheg_2025_keine_ausnahme_unter_18`, `test_mrg_2026_befristung_unternehmer_vs_privat`, `test_vgg_2026_recht_auf_reparatur`, `test_abgb_1159_2026_freie_dienstnehmer`, `test_estg_2027_familienbonus_75_25` |
| [`Fragen.lean`](AustrianLawLean/Fragen.lean) | Beispielfragen an alle Module | „Meine Tochter ist am Wahltag 16. Darf sie wählen?“ und weitere |
| [`Faelle/EinKindKommt.lean`](AustrianLawLean/Faelle/EinKindKommt.lean) | Fall 1.1: MSchG, VKG, KBGG, FLAG, Familienbonus Plus (§ 33 Abs 3a EStG) | `anna_kuendigung`, `karenzteilung`, `kontomodell`, `variante_einkommensabhaengig`, `familienbonus_lena` |
| [`Faelle/ErbfallPatchwork.lean`](AustrianLawLean/Faelle/ErbfallPatchwork.lean) | Fall 1.2: Patchwork-Nachlass, Pflichtteilsminderung & kinderloser Onkel (ABGB Erbrecht & Testierfähigkeit) | `martin_gesetzliche_erbfolge`, `paul_pflichtteilsminderung`, `lena_16_testierfaehigkeit`, `klara_wohnrecht_wiederverehelichung`, `anton_fuenf_sechstel_und_berta_lebensgefaehrte` |
| [`Faelle/GroberUndankUndEnterbung.lean`](AustrianLawLean/Faelle/GroberUndankUndEnterbung.lean) | Fall 1.3: „Grober Undank“, Familiendiebstahl und Enterbung im Erbrecht (ABGB §§ 539–542, 770–773, 948–949 & StGB § 166) | `familiendiebstahl_10000_erbunwuerdigkeit_vs_schenkungswiderruf`, `kv_schwelle_und_enkel_eintrittsrecht`, `ruecktritt_vom_versuch_rettet_erbrecht`, `enterbung_versoehnung_testierfaehig_vs_demenz`, `gute_absicht_771_vs_begruendete_strafanzeige` |
| [`Faelle/SchenkungVorDemTod.lean`](AustrianLawLean/Faelle/SchenkungVorDemTod.lean) | Fall 1.4: Haus, zwei Söhne, das 100 000-€-Geschenk vor `N` Jahren & Fruchtgenuss (ABGB §§ 509, 752–755, 758, 781–791) | `sohn1_kein_zeitlimit_und_vpi_aufwertung`, `gesetzliche_erbfolge_haus_und_geschenk`, `testament_sohn1_pflichtteil_sohn2_trotz_erlass785`, `dritter_zwei_jahres_grenze_alle_varianten`, `extremfall_haus_vorab_verschenkt_758_abs3_und_789`, `fruchtgenuss_sohn1_lebenszeit_vs_fortbestand` |
| [`Faelle/GeerbtesHaus.lean`](AustrianLawLean/Faelle/GeerbtesHaus.lean) (Fall 1.5) | Miteigentum, Nachbarbaum, Dienstbarkeit | `dach_und_vermietung`, `zubau_und_teilung`, `baum_und_ziegel`, `ohne_anna_keine_mehrheit` |
| [`Faelle/ZweiFuenfer.lean`](AustrianLawLean/Faelle/ZweiFuenfer.lean) | Fall 2.1: Zwei Fünfer im Juni (SchUG, SchPflG, APflG) | `teil2_herbst`, `teil3_widerspruch`, `teil4_vorjahr`, `teil6_pflichten` |
| [`Faelle/Studienwechsel.lean`](AustrianLawLean/Faelle/Studienwechsel.lean) | Fall 2.2: Studienwechsel nach drei Semestern (UG, StudFG, HSG 2014) | `jonas_beihilfe`, `jonas_beitraege`, `jonas_antritte`, `jonas_mindeststudienleistung` |
| [`Faelle/Lehrling.lean`](AustrianLawLean/Faelle/Lehrling.lean) | Fall 2.3: Lukas' Lehre und sein 16. Geburtstag (acht Bundesrechtsmodule) | `mopedkauf_entscheidet_lebensbeduerfnisse`, `vierzehnter_geburtstag_strafrecht`, `kauf_ohne_eltern_charakterisierung` |
| [`Faelle/KrankenstandKuendigung.lean`](AustrianLawLean/Faelle/KrankenstandKuendigung.lean) | Fall 2.4: Krankenstand, dann Kündigung (EFZG, AngG, ArbVG, BMSVG, GlBG) | `anna_entgelt`, `anna_kuendigung_im_krankenstand`, `anna_anfechtung`, `anna_abfertigung_neu`, `anna_altvertrag` |
| [`Faelle/Pflegegeld.lean`](AustrianLawLean/Faelle/Pflegegeld.lean) | Fall 2.5: Pflegegeld für die Mutter (BPGG, ASVG, APG, AlVG) | `hilde_stufen`, `lena_versicherung`, `lena_abhilfe`, `lena_pension` |
| [`Faelle/ErsteWohnung.lean`](AustrianLawLean/Faelle/ErsteWohnung.lean) | Fall 3.1: Die erste Wohnung (ABGB, GBG, GGG, GrEStG, MaklerG) | `lena_nebenkosten`, `lena_eigentum`, `lena_rang`, `lena_vom_vater` |
| [`Faelle/Altbauwohnung.lean`](AustrianLawLean/Faelle/Altbauwohnung.lean) | Fall 3.2: Altbauwohnung in Wien, befristet (MRG, RichtWG, Mieten-Wertsicherungsgesetz) | `mia_voll`, `mia_hoechstzins`, `mia_zuviel`, `mia_abloese`, `mia_wertsicherung`, `mia_pruefung` |
| [`Faelle/Wallbox.lean`](AustrianLawLean/Faelle/Wallbox.lean) | Fall 3.3: Wallbox in der Tiefgarage (§§ 16, 24, 29, 32 WEG 2002) | `ohne_widerspruch`, `widerspruch_nachbar`, `wesentliche_beeintraechtigung`, `gemeinsame_ladeanlage` |
| [`Faelle/Gartenhaus.lean`](AustrianLawLean/Faelle/Gartenhaus.lean) | Fall 3.4: Gartenhaus, Pool und PV-Anlage (Wien gegen Niederösterreich, Variante Schutzzone) | `wien_alles_frei`, `noe_gartenhaus_bewilligung`, `schutzzone_wien`, `schutzzone_noe` |
| [`Faelle/EBike.lean`](AustrianLawLean/Faelle/EBike.lean) | Fall 4.1: Jugendschutz, Geschäftsfähigkeit und Eigentum zusammen | `eltern_entscheiden`, `david_nur_ueber_carla` |
| [`Faelle/Lohnpfaendung.lean`](AustrianLawLean/Faelle/Lohnpfaendung.lean) | Fall 4.2: EO §§ 290b, 291a, 291b, IO §§ 194, 199 ff, 283 Abs 9 | `jonas_bank`, `jonas_sonderzahlung`, `jonas_lena`, `jonas_zahlungsplan`, `jonas_abschoepfung`, `jonas_altfall_tilgungsplan` |
| [`Faelle/Nebenberuflich.lean`](AustrianLawLean/Faelle/Nebenberuflich.lean) | Fall 5.1: Nebenberuflich selbständig (GewO, UGB, UStG, EStG mit Tarif) | `lena_gewerbe`, `lena_kleinunternehmerin`, `lena_steuer` |
| [`Faelle/FlexCo.lean`](AustrianLawLean/Faelle/FlexCo.lean) | Fall 5.2: Zwei Freundinnen gründen eine FlexCo | `gruendung`, `ida_unternehmenswert_anteil`, `beschluss_vertragsaenderung`, `variante_vier_mal_25` |
| [`Faelle/Kommanditgesellschaft.lean`](AustrianLawLean/Faelle/Kommanditgesellschaft.lean) | Fall 5.3: Die KG der Geschwister (§§ 123, 128, 171, 172, 176 UGB, Vergleich GmbH) | `vor_eintragung`, `nach_eintragung`, `rueckzahlung`, `vergleich_gmbh` |
| [`Faelle/Zinshaus.lean`](AustrianLawLean/Faelle/Zinshaus.lean) | Fall 5.4: Das Zinshaus in der Familien-GmbH (GrEStG, EStG, UStG, KStG, PSG, GmbHG) | `kauf_durch_gmbh`, `anteile_an_kinder`, `etappen_innerhalb_sieben_jahre`, `variante_stiftung_haus` |
| [`Faelle/Insolvenzantrag.lean`](AustrianLawLean/Faelle/Insolvenzantrag.lean) | Fall 5.5: Wann muss die Geschäftsführerin zum Gericht? (§§ 66, 69, 141, 147, 148, 169 IO; URG; EKEG; § 25, § 36 GmbHG) | `kennzahlen_und_versammlung`, `darlehen`, `rueckzahlung_an_nora`, `antragsfrist`, `zahlung_an_lieferanten`, `abstimmung_mit_ben` |
| [`Faelle/EinbruchUndNotwehr.lean`](AustrianLawLean/Faelle/EinbruchUndNotwehr.lean) | Fall 6.1: Kellereinbruch, Notwehr und der 15-jährige Komplize (StGB & JGG) | `felix_keller_vs_wohnung`, `anna_asthenischer_exzess`, `anna_sthenischer_exzess_notwehr_greift_nicht`, `felix_ruecktritt_freiwillig_vs_entdeckt` |
| [`Faelle/Prothese.lean`](AustrianLawLean/Faelle/Prothese.lean) | Fall 6.2: Das künstliche Bein — Körperverletzung oder Sachbeschädigung? (StGB, ABGB & OGH RS0092466, RS0115363, RS0098852, RS0093212, RS0031108) | `implantat_ist_koerperteil_keine_sachbeschaedigung`, `abnehmbar_gezielt_teure_prothese`, `unwissenheits_paradoxon`, `streit_eventualvorsatz_konkurrenz`, `fahrlaessiger_unfall_strafrecht_vs_zivilrecht` |
| [`Faelle/Verkehrskontrolle.lean`](AustrianLawLean/Faelle/Verkehrskontrolle.lean) | Fall 6.3: Die Verkehrskontrolle nach der Weihnachtsfeier (StVO, FSG, KFG) | `mara_alkohol_und_geschwindigkeit`, `mara_vormerksystem`, `mara_pickerl`, `variante_0_9_promille_und_45_zu_schnell` |
| [`Faelle/Strafverfuegung.lean`](AustrianLawLean/Faelle/Strafverfuegung.lean) | Fall 6.4: Strafverfügung nach der Verkehrskontrolle (§ 47, 49 VStG, § 17 ZustG, § 7 VwGVG) | `mara_einspruchsfrist`, `mara_verjaehrung`, `mara_beschwerde` |
| [`Faelle/Einbuergerung.lean`](AustrianLawLean/Faelle/Einbuergerung.lean) | Fall 7.1: Der Weg zur Staatsbürgerschaft (§§ 10, 10a, 11a, 15, 27 StbG) | `dilara_regulaer`, `dilara_zu_lange_im_ausland`, `dilara_ehe` |
| [`Faelle/Versammlung.lean`](AustrianLawLean/Faelle/Versammlung.lean) | Fall 7.2 „Die untersagte Versammlung“: Art 11 EMRK, Art 12 StGG, §§ 2, 6, 13 VersG | `stoerung_allein_genuegt_nicht`, `staatsbuerger_beide_gleich_allgemein`, `haengt_an_verhaeltnismaessigkeit`, `variante_d` |
| [`Faelle/HundUndFahrrad.lean`](AustrianLawLean/Faelle/HundUndFahrrad.lean) | Fall 4.3: Der Hund und das Fahrrad (§§ 1320, 1325, 1304, 1489, 1319a ABGB; §§ 9, 15 EKHG) | `berta_haftet`, `leon_ersatz`, `leon_verjaehrung`, `variante_a_ekhg`, `variante_b_wegehalter` |
| [`Faelle/Vorsorge.lean`](AustrianLawLean/Faelle/Vorsorge.lean) | Fall 1.6: Vorsorgevollmacht, Patientenverfügung und die Demenz des Vaters | `beatmung_unterbleibt`, `verfuegung_nach_neun_jahren`, `karl_ohne_vorsorge` |
| [`Faelle/RaufereiDiversion.lean`](AustrianLawLean/Faelle/RaufereiDiversion.lean) | Fall 6.5: StPO §§ 31, 50, 59, 65 bis 67, 170, 173, 191, 198 bis 205, 466, 467, 489, StGB §§ 83, 84 | `jonas_festnahme_und_haft`, `jonas_diversion`, `jonas_nichtzahlung` |
| [`Faelle/StreitInDerWohnung.lean`](AustrianLawLean/Faelle/StreitInDerWohnung.lean) | Fall 6.6: §§ 38a, 38b SPG, §§ 382b bis 382e EO, §§ 12, 13 WaffG | `betretungsverbot_dauer`, `waffenverbot`, `einstweilige_verfuegung`, `gewaltpraeventionsberatung` |
| [`Faelle/Wanderblog.lean`](AustrianLawLean/Faelle/Wanderblog.lean) | Fall 7.3: §§ 1, 3, 42f, 60, 64, 74, 78 UrhG, §§ 9, 11, 13, 24, 25 MedienG, § 5 ECG | `grossvater_foto`, `rezension_zitat_wanderfuehrer`, `pauls_foto`, `impressum_und_offenlegung`, `karl_gegendarstellung` |
| [`Faelle/Werklohnklage.lean`](AustrianLawLean/Faelle/Werklohnklage.lean) | Fall 7.4: Die Werklohnklage der Tischlerin (JN, ZPO, GGG) | `tina_zustaendigkeit`, `tina_anwalt`, `kosten_netto`, `karl_verfahrenshilfe` |
| [`Faelle/UrlaubKreta.lean`](AustrianLawLean/Faelle/UrlaubKreta.lean) | Fall 4.4: PRG §§ 2, 8, 10, 11, 12; VersVG §§ 6, 39, 96 | `preiserhoehung_zu_spaet`, `einbruch_obliegenheit`, `folgepraemie_zehn_tage` |
| [`Faelle/Sonnenbrot.lean`](AustrianLawLean/Faelle/Sonnenbrot.lean) | Fall 5.6: UWG, MSchG und BVergG 2018 an einem Beispiel | `eva_marke`, `leo_gratis_kaffee`, `leo_hygiene`, `linz_vergabe`, `linz_stillhalten` |
| [`Faelle/HermannsTestament.lean`](AustrianLawLean/Faelle/HermannsTestament.lean) | Fall 1.7: Hermanns Testamente, das Nottestament im Spital und die überschuldete Verlassenschaft (alle fünf Module) | `testament_2026_scheitert_zweimal`, `nottestament_verfall_2019_gilt_wieder`, `lena_voraus_oder_hinein`, `ueberschuldete_verlassenschaft` |
| [`Faelle/Arbeitnehmerveranlagung.lean`](AustrianLawLean/Faelle/Arbeitnehmerveranlagung.lean) | Fall 2.6: Mias Arbeitnehmerveranlagung (§§ 16, 18, 33, 34, 41, 42, 67 EStG) | `mia_keine_pflicht`, `mia_pendeln`, `mia_sechstel`, `zahnersatz_ohne_wirkung`, `mia_ergebnis` |
| [`Faelle/Elektrikerin.lean`](AustrianLawLean/Faelle/Elektrikerin.lean) | Fall 7.5: AuslBG §§ 12a, 12b mit Anlage B; NAG §§ 11, 24, 41, 41a, 45, 46 | `amira_fachkraft`, `amira_karte`, `amira_karte_plus`, `karim_nachzug`, `amira_daueraufenthalt` |
| [`Faelle/Alleinerziehend.lean`](AustrianLawLean/Faelle/Alleinerziehend.lean) | Fall 2.7: Selma allein mit Kind in Wien (Mindestsicherung, Mietbeihilfe, Wohnbeihilfe, Oberösterreich) | `selma_mindestsicherung`, `selma_mietbeihilfe`, `tamara_wohnbeihilfe`, `aylin_ausgeschlossen` |
| [`Faelle/RottweilerImOrtsbereich.lean`](AustrianLawLean/Faelle/RottweilerImOrtsbereich.lean) | Fall 6.7: TSchG §§ 5, 13, 24a, 38; NÖ Hundehaltegesetz; Wiener Tierhaltegesetz; HAG; ABGB § 1320 | `clemens_bund`, `clemens_noe`, `rocco_auffaellig`, `clemens_haftung`, `clemens_wien`, `clemens_stachelhalsband` |
| [`Faelle/Leiharbeit.lean`](AustrianLawLean/Faelle/Leiharbeit.lean) | Fall 2.8: Lena, die Leiharbeiterin (AÜG, EFZG) | `lena_entgelt`, `lena_haftung`, `montage_kg` |
| [`Faelle/Geruest.lean`](AustrianLawLean/Faelle/Geruest.lean) | Fall 5.7: Das Gerüst der Huber Bau GmbH (VbVG §§ 1 bis 7, 19; StGB §§ 88, 146, 147) | `geruest_verantwortlich`, `geruest_busse`, `geruest_nachsicht`, `variante_diversion` |
| [`Faelle/Stromvertrag.lean`](AustrianLawLean/Faelle/Stromvertrag.lean) | Fall 3.5: Preiserhöhung, Mahnung und die Dach-PV (ElWG, EAG) | `preiserhoehung_unwirksam`, `abschaltung_heiligabend`, `pv_und_gemeinschaft` |
| [`Faelle/Jungjaeger.lean`](AustrianLawLean/Faelle/Jungjaeger.lean) | Fall 6.8: Der junge Jäger und seine Waffenbesitzkarte (§§ 8, 17 bis 23, 33, 41f WaffG) | `jonas_kategorien`, `jonas_verlaesslichkeit`, `jonas_waffenbesitzkarte` |
| [`Faelle/Angelurlaub.lean`](AustrianLawLean/Faelle/Angelurlaub.lean) | Fall 4.5: Angelurlaub mit Gastkarte und Kindern | `karl_noe`, `jonas_noe`, `hecht`, `oberoesterreich` |
| [`Faelle/UrlaubUeberstunden.lean`](AustrianLawLean/Faelle/UrlaubUeberstunden.lean) | Fall 2.9: UrlG, AZG, ARG | `nora_urlaub`, `nora_ersatzleistung`, `nora_woche`, `nora_ruhe`, `nora_feiertag` |
| [`Faelle/Kuechenkauf.lean`](AustrianLawLean/Faelle/Kuechenkauf.lean) | Fall 4.6: Die Küche von der Werbefahrt (§§ 1, 3, 3a, 5, 6, 9, 14, 15 KSchG) | `ruecktritt_werbefahrt`, `ruecktritt_kredit_ausgeblieben`, `gerichtsstand_nur_graz` |
| [`Faelle/OrfBeitragWG.lean`](AustrianLawLean/Faelle/OrfBeitragWG.lean) | Fall 7.6: Die WG in Eisenstadt und der ORF-Beitrag (MeldeG, ORFBeitrG, Bgld. KFBG) | `wg_zahlt_einmal`, `wg_befreit`, `wg_wohnaufwand`, `walter_betrieb` |
| [`Faelle/JointAmSchulhof.lean`](AustrianLawLean/Faelle/JointAmSchulhof.lean) | Fall 6.9: §§ 27, 35 SMG, § 4 JGG, §§ 2b, 12 TNRSG, Wiener Jugendschutz | `jan_cannabis`, `jan_ruecktritt`, `jan_schulhof`, `max_haendler` |
| [`Faelle/Kryptowaehrungen.lean`](AustrianLawLean/Faelle/Kryptowaehrungen.lean) | Fall 5.8: Lenas Bitcoin und der Stichtag 1. März 2021 | `lena_alt_steuerfrei`, `lena_neu_steuerpflichtig`, `lena_ohne_angaben` |
| [`Faelle/Heizkostenabrechnung.lean`](AustrianLawLean/Faelle/Heizkostenabrechnung.lean) | Fall 3.6: Heizkostenabrechnung im Mietshaus (HeizKG §§ 3, 10, 13, 17, 21, 23, 24) | `anteile_standard`, `fehlbetrag_berger`, `ueberschuss_variante`, `einwendung_frist`, `wechsel_cerny` |
| [`Faelle/Handyvertrag.lean`](AustrianLawLean/Faelle/Handyvertrag.lean) | Fall 4.7: Handyvertrag mit Preiserhöhung (§§ 118, 119, 135, 142, 143, 145 TKG 2021) | `bindung_und_angebot`, `erhoehung`, `kuendigung_und_abschlag`, `einspruch`, `mahnung_und_sperre`, `umzug_und_nummer` |
| [`Faelle/Autokauf.lean`](AustrianLawLean/Faelle/Autokauf.lean) | Fall 6.10: NoVA mit Altwerten, motorbezogene Versicherungssteuer, Parkometer | `lena_nova`, `lena_versicherungssteuer`, `lena_parken` |
| [`Faelle/DaheimOderHeim.lean`](AustrianLawLean/Faelle/DaheimOderHeim.lean) | Fall 2.10: von der 24-Stunden-Betreuung ins Pflegeheim | `gerti_stufe_und_hbeg`, `jana_arbeitszeit`, `birgit_heimvertrag`, `gerti_kuendigung` |
| [`Faelle/Jagdrevier.lean`](AustrianLawLean/Faelle/Jagdrevier.lean) | Fall 4.8: Jagdrevier, Neffe aus Bayern, Maisacker (NÖ und OÖ Jagdgesetz, WaffG, ABGB) | `anton_wildschaden`, `max_gastkarte`, `lukas_jagdkarte`, `franz_waffenverbot`, `jagdschaden_durch_gast` |
| [`Faelle/Reisepaesse.lean`](AustrianLawLean/Faelle/Reisepaesse.lean) | Fall 7.7: Die Pässe für die Kreta-Reise (PassG, GebG, StbG § 27, Obsorge) | `jonas_personalausweis`, `lena_antrag`, `georg`, `gesamtkosten` |
| [`Faelle/Steuerbescheid.lean`](AustrianLawLean/Faelle/Steuerbescheid.lean) | Fall 5.9: Der Einkommensteuerbescheid kommt am Donnerstag (BAO, EStG § 41, VwGVG, ZustG) | `anna_beschwerdefrist`, `anna_postenlauf`, `anna_saeumnis`, `anna_antrag`, `finanzamt_wiederaufnahme` |
| [`Faelle/AngekuendigtePruefung.lean`](AustrianLawLean/Faelle/AngekuendigtePruefung.lean) | Fall 5.10: Die Betriebsprüfung ist angekündigt (FinStrG §§ 8, 29, 31, 33, 49, 53, 28a) | `karl_tatbestand`, `karl_zustaendigkeit`, `karl_selbstanzeige`, `karl_verband` |
| [`Faelle/Werkstattverkauf.lean`](AustrianLawLean/Faelle/Werkstattverkauf.lean) | Fall 2.11: Betriebsübergang, Konkurrenzklausel und Ausbildungskosten in einer Werkstatt | `betriebsuebergang`, `daniel_klausel`, `sabine_geltendmachung`, `daniel_ausbildung` |
| [`Faelle/Behindertenquote.lean`](AustrianLawLean/Faelle/Behindertenquote.lean) | Fall 2.12: Metallbau Hofer GmbH, Quote, Kündigung und Diskriminierung nach BEinstG | `quote_uebererfuellt`, `variante_ohne_cem_und_dora`, `aigner_kuendigung`, `evi_diskriminierung` |
| [`Faelle/Bildungsteilzeit.lean`](AustrianLawLean/Faelle/Bildungsteilzeit.lean) | Fall 2.13: Katharina, Eva und Jonas: Bildungsteilzeit, Beihilfe nur als Kann-Leistung | `katharina_kein_geld`, `eva_uebergangsrecht`, `katharina_beihilfe_kurs_zu_klein`, `jonas_nur_beihilfe` |
| [`Faelle/Unterhaltsvorschuss.lean`](AustrianLawLean/Faelle/Unterhaltsvorschuss.lean) | Fall 1.8: UVG §§ 2 bis 8, 18, 26 bis 29, Pfändung wegen Unterhalts (EO § 291b) | `mia_titelvorschuss`, `pauls_verteilung`, `pauls_haft` |
| [`Faelle/Namensrecht.lean`](AustrianLawLean/Faelle/Namensrecht.lean) | Fall 1.9: Berger heiratet Wieser-Hofer, und das Kind braucht einen Namen | `gemeinsam_doppelname`, `ben_haengt_an`, `emil_rueckkehr` |
| [`Faelle/AltesUrteil.lean`](AustrianLawLean/Faelle/AltesUrteil.lean) | Fall 6.11: Tilgung, Auskunft, Gewerbe | `anton_einzeln_und_gemeinsam`, `variante_31_tage`, `anton_gewerbe`, `anton_auskunft` |
| [`Faelle/Kfzhaftpflicht.lean`](AustrianLawLean/Faelle/Kfzhaftpflicht.lean) | Fall 4.9: EKHG, StVO § 5, KHVG §§ 5, 7, 11, 14, 24, 26, VersVG § 6 | `fall_direktanspruch`, `fall_regress`, `fall_nachfrist` |
| [`Faelle/Mietshaus.lean`](AustrianLawLean/Faelle/Mietshaus.lean) | Fall 3.7: Das Mietshaus mit Bäckerei, Grundsteuer und Mietvertragsgebühr | `grundsteuer_haus`, `gebuehr_lokal`, `sportplatz` |
| [`Faelle/Kindergartenpflicht.lean`](AustrianLawLean/Faelle/Kindergartenpflicht.lean) | Fall 2.14: Drei Kinder, ein Stichtag, das Pflichtjahr im Kindergarten (NÖ KG 2006, Art. 15a B-VG, SchPflG) | `pflichtjahre_der_drei`, `strafe_lena_und_ben`, `lena_beitrag` |
| [`Faelle/HertasSchenkungen.lean`](AustrianLawLean/Faelle/HertasSchenkungen.lean) | Fall 1.10: § 121a BAO, § 49a FinStrG, § 30 EStG, § 7 GrEStG | `lena_anzeigepflichtig`, `nikolaus_anzeigepflichtig`, `nikolaus_strafe`, `haus_und_erbe_nicht_zu_melden`, `lena_verkauft` |
| [`Faelle/Genossenschaftswohnung.lean`](AustrianLawLean/Faelle/Genossenschaftswohnung.lean) | Fall 3.8: Auszug oder Kauf der Genossenschaftswohnung | `berger_auszug`, `berger_kauf`, `berger_vorschreibung`, `gruber_befristung` |
| [`Faelle/Informationsbegehren.lean`](AustrianLawLean/Faelle/Informationsbegehren.lean) | Fall 7.8: Veröffentlichung, Teilzugang, Frist, Säumnisbeschwerde, Private | `teil1_veroeffentlichung`, `teil2_teilzugang`, `teil3_fristen`, `teil4_rechtsschutz`, `teil5_private` |
| [`Faelle/Zivildienst.lean`](AustrianLawLean/Faelle/Zivildienst.lean) | Fall 7.9: WG 2001, ZDG, APSG, ArbVG § 105 | `jonas_stellung`, `jonas_erklaerung`, `jonas_aufschub`, `jonas_arbeitsplatz` |
| [`Faelle/Basiskonto.lean`](AustrianLawLean/Faelle/Basiskonto.lean) | Fall 4.10: Das Basiskonto nach der Pfändung | `dragana_basiskonto`, `dragana_kuendigung`, `dragana_kontowechsel` |
| [`Faelle/Adventsgeschaeft.lean`](AustrianLawLean/Faelle/Adventsgeschaeft.lean) | Fall 5.11: Das Adventsgeschäft | `anita_feiertag`, `anita_kunde_bei_ende`, `anita_weihnachten`, `anita_wochenstunden`, `anita_automat`, `anita_strafe` |
| [`Faelle/Planungsbuero.lean`](AustrianLawLean/Faelle/Planungsbuero.lean) | Fall 2.15: ASchG §§ 4, 5, 10, 67, 68, 77a, 82a, 130, ArbVG § 105 | `evaluierung_dokument_fehlt`, `svp_bei_20_und_55`, `betreuung_waechst`, `praeventionszeit_55`, `max_kuendigung` |
| [`Faelle/Bleiberecht.lean`](AustrianLawLean/Faelle/Bleiberecht.lean) | Fall 7.10: Asyl, subsidiärer Schutz und Bleiberecht in einer Familie | `samir_und_karim_titel`, `amira_staatsbuergerschaft`, `samir_familienverfahren`, `karim_entzug`, `bojana_art8_titel`, `bojana_daueraufenthalt`, `dragan_paragraph_56` |
| [`Faelle/Spenderniere.lean`](AustrianLawLean/Faelle/Spenderniere.lean) | Fall 1.11: OTPG §§ 4 bis 9, 18, PatVG, ABGB §§ 21, 902, 903 | `jonas_am_5_und_6_dezember`, `clara`, `josef`, `mia` |
| [`Faelle/Wirtshausautomat.lean`](AustrianLawLean/Faelle/Wirtshausautomat.lean) | Fall 6.12: Automaten im Wirtshaus, Kartenturnier, Pokerabend (GSpG, StGB § 168, WrJSchG § 9) | `automaten_und_strafen`, `turnier_und_zweites_turnier`, `lena`, `pokerabend` |
| [`Faelle/Konzertueberfall.lean`](AustrianLawLean/Faelle/Konzertueberfall.lean) | Fall 6.13: §§ 1, 2, 6a, 8, 10, 12 VOG mit § 65 StPO, §§ 83, 84, 88 StGB, § 1325 ABGB | `nora_anspruch`, `nora_pauschale`, `nora_frist`, `nora_taeter_zahlt`, `nora_varianten` |
| [`Faelle/Phishing.lean`](AustrianLawLean/Faelle/Phishing.lean) | Fall 4.11: Der Link in der SMS und die 4 800 Euro (ZaDiG 2018 §§ 58, 63 bis 68, StGB § 146) | `lena_erstattung`, `lena_grob`, `lena_leicht`, `lena_nach_anzeige` |
| [`Faelle/Akkubrand.lean`](AustrianLawLean/Faelle/Akkubrand.lean) | Fall 4.12: Der E-Bike-Akku und die abgebrannte Garage (PHG, ABGB, VGG) | `akku_phg_gegen_abgb`, `akku_ersatz`, `akku_elf_jahre` |
| [`Faelle/Betriebsuntersagung.lean`](AustrianLawLean/Faelle/Betriebsuntersagung.lean) | Fall 7.11: AHG §§ 1, 2, 3, 6, 8, 9, VwGVG § 7 | `variante_a_versaeumte_beschwerde`, `variante_c_erkenntnis`, `variante_d_organ_und_regress` |
| [`Faelle/Vignette.lean`](AustrianLawLean/Faelle/Vignette.lean) | Fall 6.14: Die abgelaufene Vignette (BStMG, VStG) | `lena_ohne_vignette`, `lena_ersatzmaut`, `lena_strafverfahren`, `variante_sohn`, `variante_unwirksam` |
| [`Faelle/Krankengeldbezug.lean`](AustrianLawLean/Faelle/Krankengeldbezug.lean) | Fall 2.16: Krankengeld nach der Entgeltfortzahlung | `bernd_tage`, `bernd_summen`, `variante_neu_im_betrieb` |
| [`Faelle/Wegunfall.lean`](AustrianLawLean/Faelle/Wegunfall.lean) | Fall 2.17: Selma stürzt auf dem Weg zum Kindergarten (§§ 175, 203, 205, 333 ASVG) | `selma_kindergarten`, `variante_einkauf`, `selma_rente`, `selma_chef_grob` |
| [`Faelle/Stiefkindadoption.lean`](AustrianLawLean/Faelle/Stiefkindadoption.lean) | Fall 1.12: §§ 191 bis 203 ABGB, Erbfolge und Name | `peter_verweigert`, `variante_zu_jung`, `jonas_erbt_beide_seiten`, `erwachsenenadoption` |
| [`Faelle/Geldboerse.lean`](AustrianLawLean/Faelle/Geldboerse.lean) | Fall 4.13: §§ 388 bis 395 und §§ 1486, 1497, 1501, 1502 ABGB | `finderlohn_boerse`, `eigentum_boerse`, `ingo_verjaehrt`, `variante_f`, `variante_j` |
| [`Faelle/Volksbegehren.lean`](AustrianLawLean/Faelle/Volksbegehren.lean) | Fall 7.12: Radwege jetzt, knapp an 100 000 vorbei | `mit_den_vier_100000`, `variante_anna_ohne_antrag`, `rueckerstattung_bei_100000` |
| [`Faelle/Denkmalbauernhaus.lean`](AustrianLawLean/Faelle/Denkmalbauernhaus.lean) | Fall 3.9: DMSG §§ 1 bis 5, 8 bis 10, 37, ABGB §§ 398 bis 400 | `fenstertausch`, `gartenhaus_und_bauordnung`, `muenzen_meldung_und_schutz`, `sepp` |
| [`Faelle/Wertpapierdepot.lean`](AustrianLawLean/Faelle/Wertpapierdepot.lean) | Fall 5.12: Mariannes Depot und der Stichtag 1. Jänner 2011 | `marianne_stichtag`, `marianne_verlustausgleich`, `marianne_fonds` |
| [`Faelle/Wegzugsbesteuerung.lean`](AustrianLawLean/Faelle/Wegzugsbesteuerung.lean) | Fall 5.13: Daniel zieht mit Depot, Bitcoin und Einzelunternehmen nach Deutschland | `daniel_einkuenfte`, `daniel_verkauf`, `daniel_rueckkehr`, `daniel_raten` |
| [`Faelle/Vermoegensbelastung.lean`](AustrianLawLean/Faelle/Vermoegensbelastung.lean) | Fall 3.10: Familie kauft, erbt, schenkt, hält Depot und Bitcoin, widmet einer Stiftung | `kauf_haus`, `erbe_baugrund`, `halten_pro_jahr`, `schenkung_ferienhaus`, `stiftung_geld_und_haus`, `gesamt` |
| [`Faelle/Lenkerauskunft.lean`](AustrianLawLean/Faelle/Lenkerauskunft.lean) | Fall 6.15: Das Radarfoto, die Mutter und die Lenkerauskunft (§§ 103, 134, 43, 44 KFG, StVO § 99) | `huber_lenkerauskunft`, `huber_wiederholung`, `huber_wiedereinsetzung`, `huber_verkauf` |
| [`Pruefungen/Vereinsstatuten.lean`](AustrianLawLean/Pruefungen/Vereinsstatuten.lean) | Prüfung 1: Vereinsstatuten-Prüfung (Musterstatuten + sechs Gegenbeispiele) | `wsdv_vollstaendig_und_rechtskonform`, `entwurf_ohne_aufloesung`, `entwurf_mv_schlichtung_und_rechtswegausschluss` |
| [`Pruefungen/Mietvertrag.lean`](AustrianLawLean/Pruefungen/Mietvertrag.lean) | Prüfung 2: Wohnungsmietvertrag (MRG, ABGB, KSchG & OGH-Klauselkontrolle) | `muster_mietvertrag_zulaessig`, `vier_jahre_unternehmer_vs_privat`, `klassiker_ausmalen_therme_errichtungskosten` |
| [`Pruefungen/OnlineShopAGB.lean`](AustrianLawLean/Pruefungen/OnlineShopAGB.lean) | Prüfung 3: Online-Shop-AGB (FAGG, VGG, KSchG & OGH) | `muster_agb_zulaessig`, `gegenbeispiel_gutschein_und_gebuehr`, `gegenbeispiel_ohne_belehrung`, `gegenbeispiel_ohne_kosteninfo_und_spaete_rueckzahlung` |
| [`Pruefungen/Arbeitsvertrag.lean`](AustrianLawLean/Pruefungen/Arbeitsvertrag.lean) | Prüfung 4: Arbeitsvertrag & Dienstzettel (AngG, ABGB § 1159, UrlG, AZG, AVRAG 2024 & OGH) | `muster_arbeitsvertrag_zulaessig`, `gegenbeispiel_avrag_2024_und_grundgehalt_verweis`, `gegenbeispiel_kuendigungsfalle`, `gegenbeispiel_arbeitszeit_und_kv_ruhezeit`, `gegenbeispiel_freier_dienstnehmer_2026`, `grundgehalt_verweis_macht_dienstzettel_immer_unvollstaendig` |
| [`Pruefungen/Gesellschaftsvertrag.lean`](AustrianLawLean/Pruefungen/Gesellschaftsvertrag.lean) | Prüfung 6: Gesellschaftsvertrag einer GmbH, §§ 3, 4, 6, 6a, 10, 15, 20, 39, 76, 82 GmbHG | `muster_ist_tauglich`, `gegenbeispiel_formmangel`, `gegenbeispiel_zwingende_klauseln`, `klauseln_aendern_stufe1_nicht` |
| [`Pruefungen/Wohnungskaufvertrag.lean`](AustrianLawLean/Pruefungen/Wohnungskaufvertrag.lean) | Prüfung 5: Kaufvertrag über eine Eigentumswohnung (ABGB §§ 1053 ff, GBG §§ 26 ff) | `muster_kaufvertrag_zulaessig`, `verbuecherungsfaehig_gdw`, `ohne_aufsandung_nie_verbuecherungsfaehig` |
| [`Pruefungen/Rechnung.lean`](AustrianLawLean/Pruefungen/Rechnung.lean) | Prüfung 7: Rechnung nach § 11 UStG | `muster_ist_ordnungsgemaess`, `gegenbeispiel_leistungsdatum`, `kleinbetrag_genuegt`, `reverse_charge_rechnung` |
| [`Pruefungen/Umlaufbeschluss.lean`](AustrianLawLean/Pruefungen/Umlaufbeschluss.lean) | Prüfung 8: Umlaufbeschluss der Eigentümergemeinschaft, § 24 WEG 2002 | `muster_umlaufbeschluss_zulaessig`, `gegenbeispiel_einer_vergessen`, `gegenbeispiel_mehrheit_fehlt`, `ohne_anschlag_keine_frist` |
| [`Pruefungen/Mietzins.lean`](AustrianLawLean/Pruefungen/Mietzins.lean) | Prüfung 9: Hauptmietzins im Mietvertrag (§ 16 MRG, Befristungsabschlag, Wertsicherung) | `muster_mietzins_zulaessig`, `gegenbeispiel_abschlag_vergessen`, `gegenbeispiel_wertsicherung`, `gegenbeispiel_neubau_frei`, `abschlag_mangel_nur_zwischen_den_grenzen` |

Ein Befund aus dem Steuertarif: Ohne Rundung bedeutet mehr Einkommen nie weniger netto. Weil aber die
festgesetzte Steuer auf volle Euro gerundet wird (§ 39 Abs 3 EStG), kann im Modell ein Cent mehr Einkommen
netto 99 Cent weniger bedeuten. Mehr als einen Euro kostet die Rundung nie, auch das ist bewiesen.

Befunde aus den Steuerabsetzbeträgen (§ 33 Abs 2, 3a, 4–8 EStG 1988): Die Abzugsreihenfolge in § 33 Abs 2
(zuerst Familienbonus Plus, gekappt bei 0, danach AVAB/AEAB, Verkehrs- oder Pensionistenabsetzbetrag mit
Negativsteuer nach Abs 8) ist für jede Konstellation mindestens so günstig wie die umgekehrte Reihenfolge
und rettet bei mittlerer Steuer den vollen AVAB/AEAB. Ab 1. Jänner 2027 entfällt bei zwei Anspruchsberechtigten
ohne Kind unter 4 (oder erhöhte Familienbeihilfe) die 100-%-Aufteilung des Familienbonus Plus zugunsten von
75 % / 25 % (`NOR40279911`) — bei einem Einverdiener-Paar verfallen dadurch 500,04 € pro Jahr, und bei
Kindern ab 18 (58,34 €/Monat) entstehen in einzelnen Monaten halbe Cent (14,585 € / 43,755 €) ohne
gesetzliche Rundungsregel. Wer genau sechs Monate in einer Partnerschaft lebt und sechs Monate allein,
erhält weder AVAB noch AEAB. Beim erhöhten Verkehrsabsetzbetrag erzeugt das Einschleifen zwischen 15 069 €
und 16 056 € (2026) zusammen mit der 20-%-Stufe eine effektive Grenzbelastung von ~56,2 % — höher als der
55-%-Spitzensatz über einer Million Euro. Alle 22 valorisierten Beträge der Verordnung 2027 folgen exakt aus
der Formel „2,2666 % periodisch“.

Befunde aus dem Jugendschutz über alle neun Bundesländer (Wien vollständig mit 17 Bestimmungen, die acht
übrigen Länder im Querschnitt für Ausgehzeiten, Alkohol und Tabak): In den modellierten Grund-Altersgrenzen
im öffentlichen Raum stimmen alle neun Länder überein (Bier/Wein 16, Spirituosen 18, Tabak/Nikotin 18;
daneben bestehen echte Landesunterschiede wie Kärntens 0,5-Promille-Grenze, Rauschverbote in Salzburg und
der Steiermark sowie Berufsausbildungsausnahmen). Zu Hause trennt das Recht Österreich in zwei Teile: Wien,
Niederösterreich und das Burgenland beschränken diese Verbote auf öffentliche Orte; in den übrigen sechs
Ländern gelten sie nach dem Wortlaut auch privat. Bei den Ausgehzeiten ist ab 16 überall frei, aber Salzburg
kennt als einziges Land eine eigene Altersgrenze 12 Jahre (bis 21 Uhr) und Oberösterreich ist für
12–15-Jährige eine Stunde strenger (bis 22 bzw. 24 Uhr) als alle anderen acht Länder. In Wien allein: Rauchen
und Trinken in der Schule sind verboten, aber keine Verwaltungsübertretung; eine Begleitperson kann unter 18
sein, und eine medizinische Ausnahme fehlt bei der Abgabe.

Befunde aus den Altersgrenzen im Bundesrecht: Ein Lebensjahr gilt im Zivilrecht mit **Beginn** des
Geburtstages als vollendet (§ 903 Satz 1 ABGB; wer am 29. Februar geboren ist, wird im Nicht-Schaltjahr
am 28. Februar älter, § 902 Abs 2 ABGB), die gerichtliche Strafmündigkeit beginnt nach OGH RS0103987 aber
erst mit **Ablauf** des 14. Geburtstages — also am Tag danach; ebenso die Verwaltungsstrafmündigkeit
nach § 4 Abs 1 VStG (VwGH 84/03/0354). Mit 14 darf man nach § 171 ABGB selbst
einen Dienstvertrag schließen, gilt aber nach § 2 KJBG noch als Kind; einen Lehrvertrag darf man nach § 171
wiederum erst ab 18 ohne Eltern schließen. Seit 1. August 2025 ist die Ehefähigkeit ausnahmslos an 18 Jahre
geknüpft (§ 1 EheG), und drei Bundesgrenzen liegen sogar über der Volljährigkeit (20, 21 und 24 Jahre im
FSG und JGG).

Befunde aus den Beschlüssen der Wohnungseigentümer (§ 24 Abs 4 WEG 2002): Es gibt zwei Wege zum Ja, die Mehrheit
aller Anteile oder zwei Drittel der abgegebenen Stimmen mit mindestens einem Drittel aller Anteile, und keiner
umfasst den anderen. Wer dagegen ist, muss Nein stimmen, Wegbleiben kann den Beschluss durchgehen lassen. Bei 45
zu 44 ist ein Antrag abgelehnt, bei 45 zu 45 kann das Gericht entscheiden: eine Nein-Stimme mehr kann die Chance
auf einen Beschluss erhöhen.

Befunde aus der Vereinsstatuten-Prüfung (VerG 2002): Ein Statutenentwurf lässt sich zweistufig prüfen — erst
auf Vollständigkeit aller elf Pflichtpunkte (§ 3 Abs 2 VerG), dann auf Rechtskonformität gegen zwingendes
Gesetzesrecht und OGH-Rechtsprechung. Erst die Judikatur zeigt dabei verbreitete Fallstricke: Die
Mitgliederversammlung kann nicht Schlichtungseinrichtung sein (OGH RS0134379), eine einseitige Bestellung der
Schlichter durch den Obmann ist nach Art 6 EMRK nichtig (RS0094154), und eine bloße Statutenklausel schließt
den ordentlichen Rechtsweg nicht aus (RS0121457).

Befunde aus der Mietvertrags-Prüfung (MRG, ABGB, KSchG, OGH): Seit 1. Jänner 2026 unterscheidet § 29 Abs 1 Z 3
lit b MRG nach dem Vermieter: Bei Unternehmern gilt eine Mindestbefristung von 5 Jahren (60 Monate), bei
privaten Vermietern weiterhin 3 Jahre (36 Monate) — ein 4-Jahres-Vertrag wird beim Unternehmer kraft Gesetzes
unbefristet. Die Zweimonatsregel des § 6 Abs 2 Z 4 KSchG gilt für Mietverträge als Dauerschuldverhältnisse nicht
mehr (OGH RS0135478 und Novelle 2026), wohl aber das Gebot zweiseitiger Wertsicherung (§ 6 Abs 1 Z 5 KSchG,
RS0115215) sowie die OGH-Klauselgrenzen zu Ausmalpflicht, Thermenerhaltung und Vertragserrichtungskosten.

Befunde aus der Nationalratswahl-Mandatsverteilung (NRWO 1992): Weil § 96 Abs 7 die Wahlzahl im
Landeswahlkreis immer auf die nächstfolgende ganze Zahl erhöht (`Stimmen / Mandate + 1`), bleiben im 1. und 2.
Ermittlungsverfahren stets Restmandate für das 3. Verfahren übrig (`wahlzahl_immer_restmandate`). Im 1. und 2.
Verfahren allein kann eine zusätzliche Stimme die Wahlzahl kippen lassen und Mandate *in diesem Wahlkreis*
kosten (während das erste Grundmandat für die Sperrklausel nie verloren geht); die **Gesamtzahl** der Mandate
bestimmt aber das 3. Ermittlungsverfahren (§ 107 Abs 8, außer im Überhangfall des Abs 7). Dort ist bewiesen,
dass die wörtliche Wahlzahl-Division `⌊s_i / w⌋` des § 107 Abs 4–6 ohne Gleichstand exakt dem schrittweisen
D'Hondt entspricht (`dhondt_aequivalent_wahlzahl`), sich immer auf 183 summiert (`wahlzahl_gesetz_summe_183`)
und voll stimmenmonoton ist (`dhondt_monoton`). Die Konstante `183` wanderte dafür aus
`BVG/Verfassungsgesetz.lean` nach `NRWO/Mandatsverteilung.lean`.

Befunde aus dem Strafrecht (StGB & JGG): Ehre ist nach der taxativen Aufzählung des § 3 Abs 1 StGB kein
notwehrfähiges Rechtsgut. Bei einer Notwehrüberschreitung aus Furcht, Schrecken oder Bestürzung (§ 3 Abs 2,
OGH RS0089266) führt das Zusammenspiel mit § 7 Abs 1 bei reinen Vorsatzdelikten wie Sachbeschädigung (§ 125)
zwingend zur Straflosigkeit; bei Körperverletzung greift § 88 (samt 14-Tage-Straflosigkeitsgrenze des § 88
Abs 2 Z 2, OGH RS0143749). Ein Einbruch in ein Kellerabteil (§ 129 Abs 1) ist ein Vergehen, ein Einbruch in
eine Wohnstätte (§ 129 Abs 2) bereits ein Verbrechen — was bei einem 15-Jährigen über die Anwendbarkeit des
§ 4 Abs 2 Z 2 JGG entscheidet (Fall 6.1). Selbst minder schwerer Raub (§ 142 Abs 2) ist immer ein Verbrechen,
und jeder Einbruch schließt die Privilegierung als Entwendung (§ 141) vollständig aus.

Befunde aus dem Verbraucherkauf, Fernabsatz und Gewährleistungsrecht (FAGG, VGG, ABGB, KSchG): Durch die
2026er „Recht auf Reparatur“-Novelle (§ 10 Abs 2a VGG) verlängert eine Verbesserung (Reparatur) im
Verbraucherkauf die Gewährleistungsfrist beweglicher Waren einmalig von 24 auf 36 Monate; der Hinweis auf
Wahlrecht und Verlängerung (§ 12 Abs 2a VGG) ist erst im konkreten Mangelfall vor Abhilfe fällig, nicht schon
in den AGB. Die Mangelvermutungsfrist beträgt im Verbraucherkauf 12 Monate (§ 11 Abs 1 VGG), im Privat- oder
B2B-Kauf nur 6 Monate (§ 924 ABGB). Unterlässt ein Online-Shop die Rücktrittsbelehrung (§ 4 Abs 1 Z 8),
schützt das FAGG den Verbraucher zweifach: 12 Monate + 14 Tage Frist (§ 12 Abs 1) und keinerlei
Wertersatzhaftung (§ 15 Abs 4); die Rücksendekosten (§ 15 Abs 2) entfallen dagegen nur bei fehlender
Kosteninformation (§ 4 Abs 1 Z 9). Eine Verkürzung auf 1 Jahr bei Gebrauchtwaren ist in AGB nie wirksam
(§ 10 Abs 4 VGG), und bei Gebrauchtwagen mit höchstens 12 Monaten seit Erstzulassung nicht einmal im
ausgehandelten Einzelvertrag.

Jede Datei beginnt mit dem zitierten Wortlaut und einer Liste dessen, was **nicht** modelliert ist.

## Bauen

Nur Lean-Core, ohne Mathlib. Die Lean-Version steht in [`lean-toolchain`](lean-toolchain).

```sh
lake build AustrianLawLean --wfail   # jede Warnung, auch `sorry`, lässt den Build scheitern
verify/check_sources.sh              # jede Datei importiert, kein Umgehen des Kernels
lake env lean verify/Axioms.lean     # nur die drei Standardaxiome propext, Classical.choice, Quot.sound
python3 verify/test_ris.py           # Offline-Tests für tools/ris.py und stand.json
```

Die CI ([`.github/workflows/lean.yml`](.github/workflows/lean.yml)) führt alle drei bei jedem Push aus.
Kein `sorry`, kein `axiom`, kein `native_decide`.

## Gesetzestexte aus dem RIS holen

Das Rechtsinformationssystem des Bundes (RIS) bietet eine offene Schnittstelle (Open Government Data) ohne
Anmeldung. [`tools/ris.py`](tools/ris.py) holt damit den geltenden Text einer Bestimmung (nur Python-Standardbibliothek):

```sh
python3 tools/ris.py "Allgemeines bürgerliches Gesetzbuch" § 380
python3 tools/ris.py "Bundes-Verfassungsgesetz" Art 44
python3 tools/ris.py "Staatsgrundgesetz" Art 5 --datum 2020-01-01
python3 tools/ris.py "Wiener Jugendschutzgesetz 2002" § 11a --land Wien     # Landesrecht
python3 tools/ris.py gesetz "Wiener Jugendschutzgesetz 2002" --land Wien     # alle Bestimmungen eines Gesetzes
```

Rechtsprechung zu einer Norm (Rechtssätze mit RS-Nummer und ECLI; `--text` holt auch den Wortlaut):

```sh
python3 tools/ris.py judikatur "ABGB §367"                           # OGH und andere ordentliche Gerichte
python3 tools/ris.py judikatur "EStG 1988 §33" --gericht Vwgh --text
python3 tools/ris.py judikatur "B-VG Art44" --gericht Vfgh
```

Ist das Modell noch aktuell? [`stand.json`](stand.json) hält fest, welche Fassungen wir zitieren und bis wann
alles aufgearbeitet ist. `python3 tools/ris.py stand` meldet neue und schon angekündigte Fassungen sowie neue
Rechtsprechung, und `python3 tools/ris.py aenderungen --tage 30 --pakete` sucht im Bundesgesetzblatt (`BgblAuth`)
nach neuen Bundesgesetzen und Novellen für künftige Arbeitspakete (Ablauf in [PLAN.md](PLAN.md) und
[AGENTS.md](AGENTS.md)).

Bitte sparsam abfragen; größere Abrufe ersucht das RIS vorab per E-Mail zu melden (siehe OGD-FAQ unten).

## Quellen und Lizenzen

- **Code** in diesem Repo: [Apache License 2.0](LICENSE).
- **Zitierte Gesetzestexte**: Quelle Rechtsinformationssystem des Bundes (RIS), <https://www.ris.bka.gv.at>,
  Lizenz [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.de). Die OGD-Daten des RIS sind nicht die
  authentische Fassung. Gesetzestexte selbst sind nach § 7 UrhG frei, die Zitate sind teilweise gekürzt.

## Links: Österreich

Offene Daten:

- [RIS: Open Government Data](https://ris.bka.gv.at/UI/Ogd.aspx): Schnittstelle, Lizenz, Dokumentation
- [RIS: OGD-FAQ (PDF)](https://www.ris.bka.gv.at/RisInfo/OGD-FAQ.pdf): Nutzungsbedingungen, Hinweise zu Massenabfragen
- [risAT](https://werkstattcodes.github.io/risAT/): R-Paket für die RIS-Schnittstelle (inoffiziell)
- [@gesetzefinden/ris](https://npmjs.org/package/@gesetzefinden/ris): TypeScript-Typen für die RIS-Schnittstelle (inoffiziell)

Law as Code in Österreich:

- [Entschließung des Nationalrates vom 15. Oktober 2026 betreffend Law-as-Code (PDF)](https://www.parlament.gv.at/dokument/XXVIII/E/101/fname_1784580.pdf):
  Die Bundesregierung soll einen Bericht zu Umsetzungspotenzial, Voraussetzungen und geeigneten Rechtsmaterien vorlegen.
- [news.at: „Law as Code“ im Nationalrat](https://www.news.at/technik/law-as-code-maschinenlesbare-gesetze-nationalrat)
- [Law-as-Code-Prototyp mit dem Bundesministerium für Finanzen (arXiv 2406.15293)](https://arxiv.org/html/2406.15293v1):
  erklärbare Regeln aus Gesetzestext
- [JKU Linz: digitaler Zwilling des oö. Tourismusabgabe-Gesetzes (CEUR-WS, PDF)](https://ceur-ws.org/Vol-4064/SEMDEV-paper5.pdf)

## Verwandte Projekte (international)

- [Catala](https://github.com/catalalang/catala): Programmiersprache für Gesetze, u. a. im französischen Steuer- und Sozialrecht
- [lexifina/global-law, `lean-proofs`](https://github.com/lexifina/global-law/tree/main/lean-proofs): Lean-4-Modell für
  Gesetzesänderungen über die Zeit, mit Beweisen zu toten Verweisen

## Mitmachen

Hinweise auf Fehler im Modell sind sehr willkommen, gerne als Issue. Besonders gesucht: Stellen, an denen die
Vereinfachung das Gesetz verfälscht.
