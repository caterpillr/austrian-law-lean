# Übersichtsseite Altersgrenzen, zweite Runde (25. Dezember 2026)

47 neue Zeilen, nach dem Review 8 weitere (Haupttabelle jetzt 130), eine Ländertabelle Feuerwehr, Jagd und Fischerei, drei Fragen (`Fragen/AlltagAlter.lean`).
Erweitert wurden die bestehende Seite, das bestehende Modul und der bestehende Test (keine zweite Testdatei).

## Zeile → Funktion → Paragraph → Dokumentnummer

| Alter | Zeile | Satz | Funktionen des Fachmoduls | Paragraph | Dokumentnummer |
|---|---|---|---|---|---|
| 2 | `karenz` | `karenz_bis` | `MSchG.Mutterschutz.karenzEndeMitAbs3a`, `VKG.Karenz.aufschiebenMoeglich` | §§ 15, 15a, 15b Mutterschutzgesetz | NOR40255811 NOR40255812 NOR40255813 |
| 3 | `familienbeihilfeStufe` | `familienbeihilfeStufe_ab` | `FLAG.Familienbeihilfe.grundbetragCent` | § 8 Familienlastenausgleichsgesetz | NOR40269646 |
| 7 | `fischerkarte` | `fischerkarte_alter` | `BgldFischG.Fischerkarte.karteMoeglich`, `KtnFischG.kartePruefungLitAB`, `OoeFischG.Legitimation.mindestalter`, `SbgFischG.jahresKarteVoraussetzungen` | Fischereigesetze der Länder | siehe Ländertabelle |
| 8 | `elternteilzeit` | `elternteilzeit_bis` | `MSchG.Mutterschutz.Teilzeit`, `MSchG.Mutterschutz.gemeinsameVoraussetzungen` | § 15h Mutterschutzgesetz + § 15j Mutterschutzgesetz | NOR40255815 NOR40178140 |
| 9 | `radfahrausweis` | `radfahrausweis_ab` | `StVO.Alter.ausweisMoeglich` | § 65 Straßenverkehrsordnung | NOR40276988 |
| 10 | `pflegeSpital` | `pflege_alter` | `UrlG.Pflegefreistellung.begleitungSpital`, `UrlG.Pflegefreistellung.weitereWoche`, `UrlG.Pflegefreistellung.spital_ab10_nein` | § 16 Urlaubsgesetz | NOR40255835 |
| 12 | `feuerwerkF1` | `feuerwerk_ab` | `PyroTG.Altersgrenzen.alterGenuegt`, `PyroTG.Altersgrenzen.alterGenuegt_gdw`, `PyroTG.Altersgrenzen.mindestalter` | § 15 Pyrotechnikgesetz | NOR40113770 |
| 12 | `pflegeKind` | `pflege_alter` | `UrlG.Pflegefreistellung.begleitungSpital`, `UrlG.Pflegefreistellung.weitereWoche`, `UrlG.Pflegefreistellung.spital_ab10_nein` | § 16 Urlaubsgesetz | NOR40255835 |
| 12 | `radAllein` | `radAllein_ab` | `StVO.Alter.alleinErlaubt` | § 65 + § 68a Straßenverkehrsordnung | NOR40276988 NOR40276991 |
| 12 | `radhelm` | `radhelm_bis` | `StVO.Alter.helmPflichtRad` | § 68 Straßenverkehrsordnung | NOR40276989 |
| 14 | `abstammungAuskunft` | `abstammung_ab` | `FMedG.Spende.kindAuskunft` | § 20 Fortpflanzungsmedizingesetz | NOR40168506 |
| 14 | `idAustria` | `idAustria_ab` | `EGovG.Identifikation.Antrag`, `EGovG.Identifikation.mindestalter` | § 4a E-Government-Gesetz | NOR40263222 |
| 14 | `kindersitz` | `kindersitz_bis` | `KFG.Kindersitz.sicherung`, `KFG.Kindersitz.kind_ohne_sitz` | § 106 Kraftfahrgesetz | NOR40251915 |
| 14 | `piercing` | `piercing_ab` | `GewO.Koerper.piercenZulaessig`, `GewO.Koerper.piercen_unter14_nie` | § 2 Piercing- und Tätowierverordnung | NOR40100339 |
| 14 | `verfahrenSelbst` | `verfahren_ab` | `AussStrG.MinderjaehrigeImVerfahren.selbststaendigHandeln104` | § 104 Außerstreitgesetz | NOR40147051 |
| 14 | `staatsbuergerschaft` | `staatsbuergerschaft_ab` | `StbG.Verlust.verliert` | § 27 Staatsbürgerschaftsgesetz | NOR40205578 |
| 14 | `ebikeHelm` | `ebikeHelm_bis` | `StVO.Alter.helmPflichtEbike` | § 68 Straßenverkehrsordnung | NOR40276989 |
| 15 | `feuerwehr` | `feuerwehr_ab` | `KtnFwG.Dienstpflicht.ktnAufnahme`, `NOeFwG.Dienstpflicht.noeAktivDienst`, `SbgFwG.Mitglieder.aktivalterErfuellt`, `StmkFwG.Dienstpflicht.stmkAktivDienst`, `VbgFwG.Mitglieder.kreisZugehoerig` | Feuerwehrgesetze der Länder | siehe Ländertabelle |
| 15 | `integrationskurs` | `integrationskurs_ab` | `IntG.Zielgruppen.deutschkursParagraph4` | § 4 Integrationsgesetz | NOR40244536 |
| 16 | `betriebsratWaehlen` | `betriebsratWaehlen_ab` | `ArbVG.Wahlrecht.Waehler`, `ArbVG.Wahlrecht.aktivWahlberechtigt`, `ArbVG.WahlrechtAllaussagen.aktiv_unter_sechzehn` | § 52 Arbeitsverfassungsgesetz | NOR40229115 |
| 16 | `feuerwerkF2` | `feuerwerk_ab` | `PyroTG.Altersgrenzen.alterGenuegt`, `PyroTG.Altersgrenzen.alterGenuegt_gdw`, `PyroTG.Altersgrenzen.mindestalter`, `PyroTG.Altersgrenzen.verwendungImOrtsgebietVerboten` | § 15 + § 38 Pyrotechnikgesetz | NOR40113770 NOR40167843 |
| 16 | `jagdkarte` | `jagdkarte_alter` | `BgldJagdG.Jagdkarte.ausstellbar`, `KtnJG.Jagdkarte.jagdkarte` | Jagdgesetze der Länder | siehe Ländertabelle |
| 16 | `schoenheit` | `schoenheit_ab` | `AesthOpG.Altersgrenze.alterUndEinwilligungGenuegen`, `AesthOpG.Altersgrenze.unter16_nie` | § 7 Ästhetik-Operationen-Gesetz | NOR40205124 |
| 16 | `tattoo` | `tattoo_ab` | `GewO.Koerper.taetowierenZulaessig`, `GewO.Koerper.taetowieren_unter16_nie` | § 2 Piercing- und Tätowierverordnung | NOR40100339 |
| 16 | `volksbegehren` | `volksbegehren_ab` | `VoBG.Eintragung.stimmberechtigt` | § 7 Volksbegehrengesetz | NOR40188250 |
| 16 | `rollerHelm` | `rollerHelm_bis` | `StVO.Alter.helmPflichtRoller` | § 68a Straßenverkehrsordnung | NOR40276991 |
| 16 | `aufsichtRad` | `aufsichtRad_ab` | `StVO.Alter.aufsichtGenuegt`, `StVO.Alter.mitfuehrenErlaubt` | § 65 + § 68a Straßenverkehrsordnung | NOR40276988 NOR40276991 |
| 17 | `sozialjahr` | `sozialjahr_ab` | `Grundlagen.Wertung.Wertung`, `FreiwG.Sozialjahr.alterW` | § 7 Freiwilligengesetz | NOR40254763 |
| 18 | `beamte` | `beamte_ab` | `BDG.Ernennung.Bewerber`, `BDG.Ernennung.ernennbarkeit`, `BDG.Ernennung.unter_18_nie_ernennbar` | § 4 Beamten-Dienstrechtsgesetz | NOR40185488 |
| 18 | `betriebsratWaehlbar` | `betriebsratWaehlbar_ab` | `ArbVG.Wahlrecht.Kandidat`, `ArbVG.Wahlrecht.wahlbar`, `ArbVG.WahlrechtAllaussagen.wahlbar_unter_achtzehn` | § 53 Arbeitsverfassungsgesetz | NOR40123091 |
| 18 | `feuerwerkF3` | `feuerwerk_ab` | `PyroTG.Altersgrenzen.alterGenuegt`, `PyroTG.Altersgrenzen.alterGenuegt_gdw`, `PyroTG.Altersgrenzen.mindestalter` | §§ 15, 17, 28 Pyrotechnikgesetz | NOR40113770 NOR40113772 NOR40167835 |
| 18 | `gewerbe` | `gewerbe_ab` | `GewO.Voraussetzungen8.eigenberechtigung8`, `ABGB.Geschaeftsfaehigkeit.minderjaehrig` | § 8 Gewerbeordnung | NOR40032551 |
| 18 | `keimzellspende` | `keimzellspende_alter`, `keimzellspende_samen` | `FMedG.Spende.spenderinAlterPasst`, `FMedG.Spende.spendeZulaessig` | § 2b + § 13 Fortpflanzungsmedizingesetz | NOR40168513 NOR40204956 |
| 18 | `landtagWaehlbar` | `landtagWaehlbar_hoechstens` | `Grundlagen.Bundesland`, `Landesverfassung.Wahlrecht.passivesWahlalter`, `Landesverfassung.Wahlrecht.passiv_hoechstens_18` | Art 95 B-VG | NOR40180898 |
| 18 | `lebendspende` | `lebendspende_ab` | `OTPG.Lebendspende.Spende`, `OTPG.Lebendspende.Spende.ergebnis` | § 8 Organtransplantationsgesetz | NOR40144657 |
| 18 | `solarium` | `solarium_ab` | `GewO.Koerper.solariumErlaubt`, `GewO.Koerper.solariumErlaubt_gdw` | § 1 Solarien-Verordnung | NOR40116925 |
| 18 | `spitalsbeitrag` | `spitalsbeitrag_ab` | `KAKuG.Kostenbeitrag.Pflegling`, `KAKuG.Kostenbeitrag.Pflegling.kostenbeitragPflichtig`, `KAKuG.Kostenbeitrag.Pflegling.entschaedigungPflichtig` | § 27a Krankenanstaltengesetz | NOR40190593 |
| 18 | `sterbeverfuegung` | `sterbeverfuegung_ab` | `StVfG.Errichtung.pruefe`, `StVfG.Errichtung.beispiel` | § 6 Sterbeverfügungsgesetz | NOR40279540 |
| 18 | `wetten` | `wetten_ab` | `WrWettG.Spielerschutz.volljaehrig` | § 19 Wiener Wettengesetz + § 25 Wiener Wettengesetz | LWI40012705 LWI40012683 |
| 18 | `nachtruhe` | `nachtruhe_bis` | `KJBG.Altersgrenzen.nachtruheVerletzt` | § 17 Kinder- und Jugendbeschäftigungsgesetz | NOR40044560 |
| 18 | `unterhaltsvorschuss` | `unterhaltsvorschuss_bis` | `UVG.Voraussetzungen.anspruchsberechtigt` | § 2 Unterhaltsvorschussgesetz | NOR40047133 |
| 19 | `berufsreife` | `berufsreife_ab` | `BRPG.Zugang.Antritt`, `BRPG.Zugang.antrittZulaessig`, `BRPG.Zugang.letzte_vor_neunzehn_nie` | § 4 Berufsreifeprüfungsgesetz | NOR40192070 |
| 25 | `arbeitslosUnter25` | `arbeitslosUnter25_bis` | `AlVG.Arbeitslosengeld.anwartschaft` | § 14 Arbeitslosenversicherungsgesetz | NOR40210695 |
| 25 | `geschworene` | `geschworene_ab` | `GSchG.Berufung.mindestalterErreicht`, `GSchG.Berufung.jahresbeginn`, `GSchG.Berufung.hoechstalterErreicht` | § 1 Geschworenen- und Schöffengesetz | NOR12035404 |
| 25 | `sterilisation` | `sterilisation_ab` | `Grundlagen.Wertung.Wertung`, `StGB.Gefaehrdung.einwilligung` | § 90 StGB | NOR40281263 |
| 28 | `mediator` | `mediator_ab` | `ZivMediatG.Eintragung.Bewerber` | § 9 Zivilrechts-Mediations-Gesetz | NOR40041414 |
| 28 | `verjaehrung` | `verjaehrung_ab` | `StGB.Verjaehrungsablauf.beginnZ3`, `StGB.Verjaehrungsablauf.spaeter` | § 58 StGB | NOR40234378 |
| 35 | `schulbeihilfe` | `schulbeihilfe_bis` | `SchBG.Anspruch.altersgrenzeEingehalten`, `SchBG.Anspruch.erhoehungHalbmonate` | § 2 Schülerbeihilfengesetz | NOR40153546 |
| 40 | `arbeitslos39` | `arbeitslos_dauer` | `AlVG.Arbeitslosengeld.bezugsdauer` | § 18 Arbeitslosenversicherungsgesetz | NOR40262564 |
| 40 | `ivfFrau` | `ivf_alter` | `IVFFondsG.Anspruch.Antrag`, `IVFFondsG.Anspruch.frauJungGenug`, `IVFFondsG.Anspruch.partnerJungGenug` | § 4 IVF-Fonds-Gesetz | NOR40235176 |
| 45 | `eizellenDritter` | `eizellenDritter_bis` | `FMedG.Zulaessigkeit.eizellenDritterZulaessig` | § 3 Fortpflanzungsmedizingesetz | NOR40168491 |
| 50 | `arbeitslos52` | `arbeitslos_dauer` | `AlVG.Arbeitslosengeld.bezugsdauer` | § 18 Arbeitslosenversicherungsgesetz | NOR40262564 |
| 50 | `ivfPartner` | `ivf_alter` | `IVFFondsG.Anspruch.Antrag`, `IVFFondsG.Anspruch.frauJungGenug`, `IVFFondsG.Anspruch.partnerJungGenug` | § 4 IVF-Fonds-Gesetz | NOR40235176 |
| 65 | `beamteRuhestand` | `beamteRuhestand_alter` | `BDG.Ruhestand.gesetzlichesPensionsalter` | § 13 Beamten-Dienstrechtsgesetz | NOR40185489 |
| 65 | `geschworeneEnde` | `geschworene_ab` | `GSchG.Berufung.mindestalterErreicht`, `GSchG.Berufung.jahresbeginn`, `GSchG.Berufung.hoechstalterErreicht` | § 1 Geschworenen- und Schöffengesetz | NOR12035404 |

Die Sätze stehen in `Altersgrenzen/Uebersicht.lean`. Den Wortlaut führen die Fachmodule im Kopf.

## Neue Funktionen und ihre tragenden Worte

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `StVO.Alter.alleinErlaubt` | § 65 Abs 1, § 68a Abs 4, § 88a Abs 4 StVO | „mindestens zwölf Jahre alt“, „wenn sie nicht Inhaber eines Radfahrausweises gemäß § 65 sind“ |
| `StVO.Alter.ausweisMoeglich` | § 65 Abs 2 StVO | „das 9. Lebensjahr vollendet hat und die 4. Schulstufe besucht“; Schlussteil „erforderliche körperliche und geistige Eignung“ |
| `StVO.Alter.aufsichtGenuegt`, `mitfuehrenErlaubt` | § 65 Abs 1, 3, § 68a Abs 4 StVO | „mindestens 16 Jahre alt“ |
| `StVO.Alter.helmPflichtRad`, `helmPflichtEbike`, `helmPflichtRoller` | § 68 Abs 6, § 68a Abs 7 StVO | „Kinder unter zwölf Jahren“, „unter 14“, „unter 16“ |
| `PyroTG.Altersgrenzen.verwendungImOrtsgebietVerboten` | § 38 Abs 1 PyroTG 2010 | „Kategorie F2 im Ortsgebiet ist verboten“ |
| `KJBG.Altersgrenzen.nachtruheVerletzt` | § 17 Abs 1, 2 KJBG | Nachtruhe 20 bis 6 Uhr, Gastgewerbe ab 16 bis 23 Uhr |
| `MSchG.Mutterschutz.karenzEndeMitAbs3a` | § 15 Abs 3a MSchG | kein Anspruch des anderen Elternteils, Meldung nach zwei Monaten |
| `PyroTG.Altersgrenzen.alterGenuegt` | § 15 PyroTG 2010 | Mindestalter je Kategorie F1 bis F4 |
| `AesthOpG.Altersgrenze.alterUndEinwilligungGenuegen` | § 7 Abs 1, 2 ÄsthOpG | „das 16. Lebensjahr noch nicht vollendet haben, ist unzulässig“ |
| `KFG.Kindersitz.sicherung` | § 106 Abs 5 Z 1, 2 KFG | „bis zur Vollendung des 14. Lebensjahres“, „135 cm“ |
| `GewO.Koerper.taetowierenZulaessig`, `piercenZulaessig` | § 2 Abs 1 Piercing- und Tätowierverordnung | „vor Vollendung des sechzehnten Lebensjahres … verboten“, „innerhalb von 24 Tagen heilt“ |
| `GewO.Koerper.solariumErlaubt` | § 1 Solarienverordnung | „vor Vollendung des achtzehnten Lebensjahres diese Solarien nicht benützen“ |
| `UrlG.Pflegefreistellung.begleitungSpital`, `weitereWoche` | § 16 Abs 1 Z 3, Abs 2 UrlG | „das zehnte Lebensjahr noch nicht vollendet“, „noch nicht überschritten“ |
| `BgldFischG.Fischerkarte.karteMoeglich` | § 26 Abs 2 Bgld. FischG 2022 | „die Vollendung des 14. Lebensjahres“ |

## Auslegungen

* Weitere Pflegewoche: „das zwölfte Lebensjahr noch nicht überschritten“ bleibt für Zwölfjährige offen (`none`).
* Gewerbe: die Eigenberechtigung wird als „nicht minderjährig“ zusammengesetzt.
* Feuerwehr in Tirol: kein Mindestalter für die Freiwillige Feuerwehr im Gesetz („nicht geregelt“, kein Umkehrschluss). In Vorarlberg 16 (§ 30 Abs 1 Feuerpolizeiordnung).
* Karenz: die Zeile betrifft beide Elternteile.

## Module durchgegangen

Gesucht mit `Mindestalter|Höchstalter|Altersgrenze|Lebensjahr|alterInJahren`: 521 Dateien.
Die Gruppen unter „weggelassen“ sind nach Art beurteilt, nicht jede Datei einzeln gegen den Gesetzestext.

**Schon da** (28 Dateien, vor dieser Runde eingebunden): `ABGB/Adoption`, `ABGB/KindEinwilligung`, `APG/Pension`, `APflG/Ausbildungspflicht`, `ASVG/Kindeseigenschaft`, `Altersgrenzen`, `BPraesWG/Wahlvorschlag`, `EuWO/Wahlrecht`, `FLAG/Familienbeihilfe`, `GSpG/Spielbank`, `Grundlagen/Vollendung`, `Jugendschutz`, `KtnFwG/Dienstpflicht`, `KtnLWO/Wahlrecht`, `LFG/Betrieb`, `Landesverfassung/Wahlrecht`, `NOeKGG/Pflichtjahr`, `OoeKBBG/Kindergartenpflicht`, `PassG/Ausstellung`, `RelKEG/Kindererziehung`, `SchPflG/Schulpflicht`, `StGB/SexuelleIntegritaet`, `StudFG/Beihilfe`, `TNRSG/Jugendliche`, `WG/Wehrpflicht`, `WaffG/Dokumente`, `ZDG/Dauer`, `ZLPV/Mindestalter`.

**Aufgenommen** (neu eingebunden, Alter siehe Zeilentabelle): `ABGB/Geschaeftsfaehigkeit`, `AesthOpG/Altersgrenze`, `AlVG/Arbeitslosengeld`, `ArbVG/WahlrechtAllaussagen`, `AussStrG/MinderjaehrigeImVerfahren`, `BDG/Ernennung`, `BDG/Ruhestand`, `BRPG/Zugang`, `BgldFischG/Fischerkarte`, `BgldFwG/Mitglieder`, `BgldJagdG/Jagdkarte`, `EGovG/Identifikation`, `FMedG/Spende`, `FMedG/Zulaessigkeit`, `Fischerei`, `FreiwG/Sozialjahr`, `GSchG/Berufung`, `GewO/Koerper`, `GewO/Voraussetzungen8`, `IVFFondsG/Anspruch`, `KAKuG/Kostenbeitrag`, `KFG/Kindersitz`, `KtnFischG/Fischkarte`, `KtnJG/Jagdkarte`, `MSchG/Mutterschutz`, `NOeFwG/Dienstpflicht`, `NOeJagdG/Jagdkarte`, `OTPG/Lebendspende`, `OoeFischG/Legitimation`, `OoeFwG/Dienstpflicht`, `OoeJagdG/Jagdkarte`, `PyroTG/Altersgrenzen`, `SbgFischG/Fischkarte`, `SbgFwG/Mitglieder`, `SbgJagdG/Jagdkarte`, `SchBG/Anspruch`, `StGB/Gefaehrdung`, `StGB/Verjaehrungsablauf`, `StVO/Alter`, `StVfG/Errichtung`, `StmkFischG/Fischerkarte`, `StmkFwG/Dienstpflicht`, `StmkJagdG/Jagdkarte`, `TirFischG/Fischkarte`, `TirJagdG/Jagdkarte`, `UrlG/Pflegefreistellung`, `VbgFischG/Fischkarte`, `VbgJagdG/Jagdkarte`, `VoBG/Eintragung`, `WrFischG/Fischkarte`, `WrFwG/Mitglieder`, `WrJagdG/Jagdkarte`, `WrWettG/Spielerschutz`, `ZivMediatG/Eintragung`.

Nach dem Review zusätzlich eingebunden (stehen unten noch unter „weggelassen“): `IntG/Zielgruppen`, `KJBG/Altersgrenzen`, `NOeFischG/Fischerkarte`, `StbG/Verlust`, `UVG/Voraussetzungen`, `VKG/Karenz`, `VbgFwG/Mitglieder`.

**Weggelassen:**

* Anwendungen und Beispiele (Fragen, Fälle, Praxisfälle), 106 Dateien: keine eigene Regel.
* Strafrecht und Strafverfahren, 38 Dateien: Strafen sind nicht Thema der Übersichten; aufgenommen sind nur Sterilisation
  und Verjährungsbeginn (siehe oben).
* Übrige 303 Dateien: Rechengrößen (Steuer, Beitrag, Pension), Nebenbedingungen einer anderen Regel, Landesrecht mit eigener
  Übersichtsseite (Jugendschutz, Hunde) oder noch nicht geprüft: ABGB (AdoptionWirkung, KjhtObsorgeGesetz, KontakteInformation, ObsorgePflegeeltern, TestamentForm, Testierfaehigkeit, VerjaehrungSchadenersatz); AMSG (Weiterbildungsbeihilfe); ASVG (Beitragsgrundlage, BemessungUnfall); Abgaben (Lebenslage); Aenderungen (Aenderungen); AktG (Gremium225g); AlVG (Altersteilzeit82, Altersteilzeitgeld, Anspruchsvoraussetzungen, Arbeitslosigkeit, KrankenfuersorgePflegekarenz, Uebergang1991Nr681, Versicherungspflicht, Weiterbildungsgeld); AlkStG (Steuer); Altersgrenzen (Uebersicht); AngG (AbfertigungAlt); ArbVG (Betriebsrat, Wahlrecht); AuslBG (Punkte, PunkteAllaussagen); AussStrG (Adoptionsverfahren, Obsorgeverfahren, PflegschaftsVerfahrensschutz); BAO (Abgabentermine); BBG (Behindertenanwalt, Zusatzeintragungen); BEinstG (Beschaeftigungspflicht); BKUVG (Angehoerige, Hinterbliebenenrente, HinterbliebenenrenteAllaussagen, Versehrtenrente); BPGG (Einstufung, UebergangNovellenBPGG); BSVG (Beitrag); BUAG (Abfertigung); BVG (Altersgrenzen, Bundespraesident, Gerichtsbarkeit, Gleichstellung, Kinderrechte, KinderrechteAnspruch, SchuleNeutralitaet, VfGHOrganisation); BewHG (Anordnung, Bewaehrungshelfer); BezugeG (Ruhebezug); BgldGWO (Wahlrecht); BgldJSchG (Querschnitt); BgldJagdG (Pacht); EAVG (Rechtsfolge); EGovG (Verkehr); EKPG (Datenhaltung, Untersuchungsprogramm); EMRK (Eheschliessung, Wahlen); EO (VorlaeufigerUnterhalt382a); EStG (Absetzbetraege, Arbeitgebererklaerung, ArbeitgebererklaerungAllaussagen, GewinnRueckstellungen, Kinderzuschlag, KinderzuschlagAllaussagen, PensionsvorsorgePraemie, PraemienZukunftsvorsorge, Progressionsermaessigung, Tarifstellen, Uebergangsvorschriften1989); EheG (Ehefaehigkeit, UnterhaltUnabhaengig); FLAG (Dienstgeberbeitrag, Freiwilligendienst, Kalender, Studienzeit, Ueberbrueckung, Verlaengerung, Waisen); FMedG (Aufzeichnungen, Uebergang); FPG (Schubhaft, SchubhaftDauer); FSG (Erteilung, Klassen, Mindestalter, Pruefung, PruefungAllaussagen); FSVG (Einkauf, Pflichtversicherung); Fischerei (Altersgrenze); FlugAbgG (Abgabe); GBG (Bereinigung); GSVG (Beitragsgrundlage); GebG (Reisedokumente); GemeindeAbg (Hundeabgabe); GemeindeWahl (Gemeinsam); GewO (Fortbetrieb41, FortbetriebDauer42); GlBG (Tatbestaende); GrEStG (Betriebsfreibetrag); Grundlagen (Aufschubgrenze, Jugendschutz, Lebensalter); HAG (Hundeabgabe); HBeG (Betreuung); HGG (Familienunterhalt); HeimarbG (Pflichten); IESG (Zuschlag); IntG (Vereinbarung, Zielgruppen); JN (Laienrichter); Jagd (Jagd); JournG (Arbeitsvertrag); Jugendschutz (Allaussagen); KBGG (Beihilfe); KFG (Zulassungsbesitzer); KGG (Konsulargebuehren); KJBG (Altersgrenzen); KJSG (Allaussagen, Querschnitt); KKBBG (Besuchsausnahmen, Gruppen, GruppenAusnahmen); KKJHG (JungeErwachsene); KOVG (Leistungsbetrag, Rente, RenteAllaussagen, Zusatzrente); KartG (Laienrichter); KliBG (Hoehe); Krankenanstalten (Kostenbeitrag); KtnFwG (Mitglieder); KtnProstG (Querschnitt); KtnSHG (Arbeitskraft, Ersatz); KtnSSchG (Betrieb, Erloeschen, Schischulbewilligung); LDG (Ernennung, Freistellung, Lehrverpflichtung, Mehrdienst, Ruhestand); LFG (Registrierung); LandesAbg (Dienstgeberabgabe, DienstgeberabgabeAllaussagen, Sonderabgaben); LandesProstitution (Gemeinsam, LandesProstitution); MRG (Eintritt); MSchG (KarenzSchutz, Schutzfristen); NAG (Voraussetzungen); NO (AmtsendeUndAbwesenheit, Besetzung, Disziplinarsenat, Ernennung, KandidatenEintragung, KandidatenStreichung, NotariatsaktAufnahme, Uebergangsrecht); NOeAufzO (Betrieb); NOeFischG (Fischerkarte); NOeFwG (Mitglieder); NOeHHG (Fuehren, FuehrenAllaussagen); NOeJG (Querschnitt); NOeKGG (Anschluss); NOeProstG (Querschnitt); NOeVAG (Geltung); NRWO (Wahlrecht, Wahlvorschlag); NSchG (Monat, Sonderruhegeld); NVG (Hinterbliebene, Pension); OFG (Leistungen, Rentenfuersorge, Tatbestaende); ORFBeitrG (Beitragspflicht); OTPG (Strafbestimmungen, Verstorbene); OoeJSchG (Querschnitt, QuerschnittAllaussagen); OoeProstG (Querschnitt); PG1965 (Hinterbliebene, Ruhegenuss); PKG (Ertrag, ErtragAllaussagen); PStG (Urkunden, Vornamen); PsychG (Berufsliste); RUG (Religionsunterricht); Raumordnung (Mobilisierung); SJG (Aufenthalt, Querschnitt); SMG (Suchtgift); SbgBSFG (Befugnis); SbgGVBG (Ende, Entgeltfortzahlung, Urlaub); SbgGWO (Wahlrecht); SbgLTWO (Wahlrecht); SbgSSchG (Befugnis, Erloeschen); SbgWFG (Personen); SchBG (Aenderung, Besondere); SchFG (Konzession, Verkehr); SchOG (Erwachsene); SchUG (Kopftuchverbot); StGG (Glaube); StJG (Querschnitt); StKJHG (Auskunft, JungeErwachsene, Pflege); StRegG (Auskunft); StbG (Verlust); StmkFwG (Mitglieder); StmkGWO (Wahlrecht); StmkProstG (Querschnitt, Verfahren); StmkSG (Sammlung); StmkTanzG (Bewilligung); TEG (Todeszeitpunkt, Verschollenheit); TJG (Aufenthalt, Querschnitt); TKBG (Besuchspflicht); TKJHG (Auskunft, JungeErwachsene, Pflege); TMSG (Bemessung, Kuerzung); TNRSG (Rauchverbot); TSchG (Hundehaltung); TSchischG (Bewilligung, Lehrkraefte); Tanzschulen (Gemeinsam); TirAufzHG (Betrieb); TirFischG (Versagung); TirGVBG (Ende, Urlaub); TirLFG (Mitglieder); TirLTWO (Wahlrecht); TirVAG (Filmalter); TourismusAbg (Naechtigungsabgabe, NaechtigungsabgabeAllaussagen); UFGAE (Beguenstigte); UVG (Hoehe, Voraussetzungen); VBG (Beendigung); VKG (Karenz); VOG (Anspruch); VbgBergfG (Befugnis, Bergfuehrer); VbgFischG (Aufsicht); VbgFwG (Dienstpflicht, Mitglieder); VbgKBBG (Besuchsausnahmen, Besuchspflicht); VbgKJG (Querschnitt); VbgSG (Pflichten, Sammlung); VersStG (Steuersatz); VfGG (Ruhebezug); VoBG (Einleitung); WEG (BewerberAnsprueche); WEviG (Eintragung, Verlegung); WG (Aufschub); WGG (Eigentum, ErhaltungVerbesserung, WohnungseigentumPreis, Wohnungsvergabe); WKG (Kammerumlage); WKJHG (JungeErwachsene); WMG (Mindeststandards, Zeitreihe); WWBG (Wohnbeihilfe); WWFSG (Eigenmittelersatz); WaffG (Kategorien); WrBaumSchG (Bewilligung); WrJSchG (Ausgehzeiten, Begriffe, Strafen, Verbote); WrKGG (Gruppen); WrProstG (Querschnitt); WrTHG (Hundefuehrschein); WrTanzG (Bewilligung); ZDG (Aufschub, Freiwilligendienst); ZPO (BeweisaufnahmeAkten286, Verhandlungsoeffentlichkeit171, ZeugenAusbleiben333).

## Was fehlt

Schiffs- und Bootsführerschein, Blutspende, die übrige Beschäftigung Jugendlicher (KJBG), Punkte der Rot-Weiß-Rot-Karte,
Integrationsvereinbarung, die Verleihung der Staatsbürgerschaft, Namensrecht, Kino, Rezeptgebühr. Von den burgenländischen,
Kärntner und übrigen Feuerwehr-, Jagd- und Fischereiregeln zeigt die Seite nur das Alter, nicht die übrigen Voraussetzungen.
Die Wettregel ist nur für Wien erfasst.

## Korrekturen

Das Review fand Fehler auf der neuen Seite und im neuen Modul `StVO/Alter` (noch nicht veröffentlicht). Ein Eintrag in
CORRECTIONS.md betrifft Veröffentlichtes: die Karenz bis zum 24. Lebensmonat ohne Teilung (§ 15 Abs 3a MSchG).

## Prüfung

Die erste Fassung des Seitentests erkannte geänderte Linkziele nicht. Jetzt deckt die Prüfsumme die ganze Zeile samt
Adressen, jede Adresse wird auf Form geprüft, und die Ländertabelle wird Zelle für Zelle gegen die Zahlen im Modul gelesen.
Drei Änderungen (Anker, Ende der RIS-Adresse, Host eines EUR-Lex-Links, jeweils mit neu gesetzter Prüfsumme) machen den Test rot.
Kein Gate und kein Vollbau; gebaut wurden die geänderten Module und ihre Aufrufer mit `--wfail`.

## Gate

Volles Gate am 25. Dezember 2026 auf `275a2a951`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
