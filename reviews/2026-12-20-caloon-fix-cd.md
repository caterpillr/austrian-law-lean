# Fix nach Review caloon, Gruppen C und D: #1190, #1191, #1193, #1205, #1194, #1195, #1198, #1209

Zweig `caloon-fix3`. Grundlage sind die Berichte `reviews/2026-12-20-caloon-review-c.md` und `reviews/2026-12-20-caloon-review-d.md`. Die fehlenden Texte (Kfz-VO, KStG § 22 und § 26c, MinBestG §§ 58 und 79a, GrundanteilV, KmGV, RGV § 10, SachbezugswerteV §§ 4 und 8, PKW-AngemessenheitsVO, Krypto-MPfG und die Verordnungen, 109a-VO, NeuFöG § 5a und § 6) liegen jetzt im Zwischenspeicher und wurden gegen die Werte der Module abgeglichen. Der frühere Fix-Agent wurde mitten in der Arbeit abgebrochen; seine Teilarbeit habe ich übernommen, gegen den Stand der Befunde geprüft und fertiggestellt.

Allgemein behoben (alle Module): fehlende `@key` und `@nicht-modelliert`, `Bool` für Wertungen durch `Wertung` ersetzt, `none`-Ausgänge durch eigene Ergebnistypen ersetzt, Modultabellen auf echte Sätze umgestellt (jeder Name projektweit einmal), Köpfe mit Fassung, Zitat und Mutationsstand, Stand-Notizen, beide Prüffragen je PR in `site/befunde.md`.

## #1190 UGB Geschäftsjahr und Größenklassen

* Klasse 2, kein `@key` für § 221 und Schwellenwerte-VO: `@key` für § 221 Abs 1 bis 4a und 6 und VO §§ 1, 3 gesetzt, übrige Absätze als `@nicht-modelliert` mit Grund.
* Klasse 2, `folgejahr` mit `Option Klasse` und vermischten Gründen: eigener Ergebnistyp `Fortschreibung` (Statuswechsel, Mutter-AG, öffentliches Interesse, Zielvor 2024, konsolidierte Daten nötig).
* Klasse 3, Name `vergleich` doppelt: umbenannt in `groessenklasseJeJahr`.
* Klasse 3, `umgekehrt` als Entfaltungssatz: ersetzt durch `groessenklasse_kleinst_gdw`, `folgejahr_zwei_gleiche_jahre`, `folgejahr_investment_nie_kleinst`.
* Klasse 3, unbenutzter `groessenMonatsgrenze`: entfernt; Sätze für `folgejahr` ergänzt (Zwei-Jahres-Regel, Investmentstatus, öffentliches Interesse, vor 2024).
* Klasse 3, zwei Modelle derselben Dauerregel: Satz `zeitraum_wie_altes_modell` (gleicher Ausgang wie `ueberschreitetZwoelfMonate` außer im 29.-Februar-Fall) und Verweis im Kopf.
* Klasse 3, Frage `zeitraum2` schwach: als Zahlenbeispiel gekennzeichnet; beide Fragen in `site/befunde.md`.
* Klasse 4: Spannungsabschnitt als Wortlautfrage geführt, Modultabelle mit Normen.

## #1191 UmgrStG/NeuFöG Betriebsübertragung und Einbringung

* Klasse 1, NeuFöG-Altfassung 2002 bis 2004: Text (§ 5a, § 6) geholt; Übertragungen vor dem 31. Dezember 2004 liefern `Befreiung.frueheresRecht`, vor 2002 `ausserhalbAnwendung`. Der Stichtag 31. Dezember 2004 folgt dem Fassungsstand des RIS (§ 6 nennt das Inkrafttreten nicht) und ist als Annahme gekennzeichnet.
* Klasse 2, kein `@key` für NeuFöG: `@key` für § 5a, § 4, § 6, übrige Stellen `@nicht-modelliert`; Kopf nennt beide Teile.
* Klasse 2, `anfangsQualifiziert` und Sammel-Bools: ersetzt durch `Verlauf` (offen, laufend, erfüllt, verletzt) für Betriebsinhabervoraussetzung und Behaltefrist; Docstring erklärt jede Eingabe.
* Klasse 2, nur GrESt-Wert: Ergebnis heißt `Befreiung` (`befreit`, `vorlaeufig`); die Wirkungen nach § 1 Z 1, 3, 5 sind `@nicht-modelliert`.
* Klasse 2, AVG § 33 statt BAO § 108: `UmgrStG.Einbringung.fristEnde` wiederverwendet; Kalender als Parameter. Satz `ersatzstichtag_wie_abs1` verbindet die Prüfung mit `stichtagsregel`.
* Klasse 2, laufende Frist als versäumt: eigener Ausgang `fristLaeuft`; Satz `fristLaeuft_bis_fristende`.
* Klasse 2, `ersatzZurechnung` als Bool: Lesart `ErsatzZurechnung` mit `Wertung` am Ersatzstichtag.
* Klasse 2, `vertrag.jahr < 2000`: Grund steht im Ergebnistyp (`eingabeUngueltig`, die Tageszählung beginnt 2000).
* Klasse 3, `deckel` und `erbfall` als Entfaltung: ersetzt durch `befreit_hoechstens_75000`, `entfall_geht_vor_offen`, `ohne_erklaerung_keine_befreiung`; `erbfall_entfaellt` hält die Vorrangregel von Satz 4 fest („Sätze 1 bis 3 kommen nicht zur Anwendung“), `zurechnungEntfaellt` ist ein eigener Ausgang.
* Klasse 3, Tests: Erbfall mit Zurechnung, Meldung vor Vertrag, ungültige Daten ergänzt.
* Klasse 3/4, Namensräume und Docstrings: Namensräume unter `UmgrStG`, Docstrings für `Verlauf` und `Befreiung`; Modultabelle und Kopf mit Normen.

## #1193 KStG/MinBestG Körperschaftsteuer und Mindestbesteuerung

* Klasse 2, `@key` fehlt: `@key` für KStG § 22, § 24 Abs 4, § 26c Z 102 lit a und MinBestG §§ 3, 58, 79a, 84; übrige Stellen `@nicht-modelliert`.
* Klasse 2, `fusion` mit `none`: eigener Ergebnistyp `Umsatzprobe` (`eingabeUnstimmig`, `ausserhalbAnwendung`, `nichtEuro`, `keinZusammenschluss`, `imPruefjahr`, `unterliegt`, `unterliegtNicht`); der Normalfall eines Zusammenschlusses ohne Vorjahre im Fenster wird gerechnet (`fusion_ohne_vorjahre`). § 58 Abs 1 Wortlaut im Kopf zitiert.
* Klasse 2, `tarifWJ` und Lesart: Text von § 26c Z 102 lit a gelesen („erstmalig für Wirtschaftsjahre … die nach dem 31. Dezember 2027 beginnen“); der Beginn des Wirtschaftsjahres entscheidet, das steht im Text und ist keine Wahl mehr. Eigener Ergebnistyp `Tarif`.
* Klasse 2/3, zwei Modelle der Mindeststeuer: `minimumJahr` und `minimum2026` zusammengeführt zu `mindeststeuerJahr`, ab 2024, mit Satz `volles_jahr_gmbh_wie_koerperschaftsteuer` (gleich `Koerperschaftsteuer.mindeststeuer`).
* Klasse 3, `tarif_nach_beginn` als Entfaltung: ersetzt durch `tarif_beginn_2027_flach`.
* Klasse 3, `.nichtVoll => 0`: als Modellgrenze beschrieben („für jedes volle Kalendervierteljahr“); Satz `rechtsformwechsel_zaehlt_je_quartal`.
* Klasse 3, FlexKapG: Lesart `FlexKapGLesart` (`wieGmbH`, `ausgenommen`) als Eingabe.
* Klasse 3, Fragen: `viertel2` (Zählsatz) entfernt, `viertel1` und `tarifWJ1` mit Rechenbeispiel.
* Klasse 4: Kopf mit Fassung und Normen, `Fusionsgrenze` bleibt der Name des alten Namensraums.

## #1205 EStG § 8 / UStG § 12: Kleinbus, Kleinlastwagen, Leasing

* Klasse 1, Kleinbus-Schwelle: Kfz-VO § 5 gelesen, „mehr als sechs Personen (einschließlich des Fahrzeuglenkers)“; die Schwelle `6 < kapazitaet` ist richtig, der Verdacht ist widerlegt. Satz `kleinbus_gdw`; der Wortlaut steht im Kopf.
* Klasse 2, `@key` und `@nicht-modelliert` für Kfz-VO § 3 Abs 1: Die neun Mindesterfordernisse sind Eingabe (`Fin 9 → Wertung`), `@key` für §§ 2, 3 Abs 1 und 2, 4 und 5.
* Klasse 2, `@key` auf `private def`: auf die öffentlichen `leasing` und `keinPkwFestgestellt` gesetzt.
* Klasse 2, Brücke zu UStG § 12 Abs 2 Z 2 lit b: `keinPkwFestgestellt : Einstufung → Bool` für `Fahrzeug.keines`; `leasing` nimmt die `Einstufung` statt eines Bools.
* Klasse 2, `none` bei `bus`: eigener Ergebnistyp `Einstufung` (`ausgenommen`, `verfehlt`, `offen`).
* Klasse 3, Wertungen als Bool: `Wertung` für Erscheinung, Ausstattung, Umbau, Ziffern und werkseitig; `offen` bleibt offen.
* Klasse 3, Lesart bei Pkw-fähigen Karosserien (§ 3 Abs 1 ist nur notwendig): Lesart `MindestLesart`; Sätze `lesart_entscheidet_bei_auch_pkw`, `auch_pkw_braucht_alle_ziffern`, `lastwagen_nur_wenn_mindesterfordernisse`.
* Klasse 3, doppelte Grenze 8000: eine Konstante `achtzigProzentBp`, Eingabefehler über 10 000.
* Klasse 3, fehlender Satz zur Aufwandsregel: `aktivposten_regel` (Aufwand höchstens Absetzung; Bestand nur bei Aufwand gleich Absetzung), `aktivposten_bestand`, `achtzig_prozent_ausserhalb`, `kleinbus_kein_aktivposten`.
* Klasse 3, Fragen: beide Fragen neu gefasst (Kapazität und Kasten), beide in `site/befunde.md`.
* Klasse 4: Stand-Notiz von EStG § 8 Abs 6 neu gefasst, Kopf mit Fassung und Auszug, `bp` heißt `befoerderungBp`.

## #1194 Einkünfte, Bewirtung und Vermietung (GrundanteilV)

* Klasse 2, `grundProzent` ohne Ausgang und Abs 3/4 nicht modelliert: GrundanteilV §§ 2 und 3 gelesen. Gerechnet werden jetzt Abs 3 (letzte vor dem Jahresbeginn veröffentlichte Volkszählung, `massgebliche`), Abs 4 (Stichtag 1. Jänner 2016, `stichtagsjahr`), die Geschäftseinheiten je angefangene 400 m² (`einheitenZahl`) und eigene Ausgänge (`keineVolkszaehlung`, `keineEinheiten`, `anteilUngueltig`, `offen`, `nachgewiesen`, `abweichung`, `pauschal`). 100 000 Einwohner, 400 Euro, 10 Einheiten und 20/30/40 Prozent stimmen mit dem Text überein.
* Klasse 2, 50-%-Schwelle: Der Wortlaut „um zumindest 50%“ steht in § 3 Abs 2 Satz 2; offen ist, wovon die 50 % gerechnet werden. Lesart `AbweichungBezug` (Pauschalanteil oder tatsächlicher Anteil) als Eingabe; Beispiel zeigt den Unterschied (40 % gegen 26 %).
* Klasse 2, Zitat „LVO § 8 Abs. 4“: richtig „§ 8 Abs 3 Satz 3“ (Gebäude) und „Satz 4“ (§ 1 Abs 2 Z 3); die Richtlinie zitiert „§ 8 Abs. 4“, das steht als Hinweis im Befund.
* Klasse 2, `horizont` ohne Beleg und Jahr 2000: Eingabe ist ein Datum; `horizont` rechnet 25/28 Jahre (Beginn nach dem 13. November 1997, vor 2024) und 30/33 Jahre (ab 2024), davor `frueheresRecht`; `horizontZ3` mit 20/23 und 25/28. Das Jahr 2000 ist entfallen. Die Altfassung von § 2 Abs 3 LVO (25/28 Jahre) steht im geltenden § 8 Abs 3 Satz 1 und ist damit aus dem Text belegt.
* Klasse 2, `abzug` ohne Eingabe „Geschäftsfreunde“: Eingabe `geschaeftsfreunde : Wertung`, Ausgang `keineBewirtungVonGeschaeftsfreunden`.
* Klasse 2, `beurteile` mit 0 als unbekannt: `Option Nat`; Satz 4 gilt auch im Vorbereitungszweig (`satz4_geht_vor`).
* Klasse 2, `rueckzahlungJahr` mit zwei Bedeutungen für `none`: eigener Typ `Rueckzahlung` (`reihenfolgeUnmoeglich`, `altrechtOhneAntrag`, `zugeordnet`).
* Klasse 3, Sätze: `grundfall`, `zweites_halbjahr_2020`, `abzug_nur_wenn_nachgewiesen`, `unmoeglicheReihenfolge`, `insolvenz_abflussjahr`, `anlaufzeitraumFrist`, `satz4_geht_vor`, `horizont_ab_2024`, `horizont_bis_2023`, `grundanteil_nachweis_geht_vor` (umbenannt, der Name `nachweis_geht_vor` kommt in `NOeFischG` vor), `pauschal_hoechstens_vierzig`, `massgebliche_veroeffentlicht_vor_jahr`.
* Klasse 3, Verbindung zu `EStG/Vermietung.lean`: Satz `vierzig_wie_vermietung` (bei 40 % gleich `gebaeudeanteil`).
* Klasse 4: Modultabelle mit Normen, Stand-Notizen der LVO angepasst (die Paragraphen werden jetzt gerechnet), beide Fragen in `site/befunde.md`, `Modellabweichung` als `Annahme` bezeichnet.

## #1195 Abschreibung, Kilometergeld und Fahrzeugkosten

* Klasse 2, Verweis `dienstreiseInland` und Kilometergeld-Ersatz: Der Verweis ist richtiggestellt (das Tages- und Nächtigungsgeld rechnet `dienstreiseInland`, nicht das Kilometergeld). Ein steuerfreier Ersatz ist ein eigener Ausgang `ersatzNichtGerechnet`; das Modul behauptet nicht mehr.
* Klasse 2, `none` mehrdeutig (`mitAfA`, `jahresCent`): eigener Typ `Kilometergeld` (`betriebsvermoegen`, `keineEigenenAufwendungen`, `ersatzNichtGerechnet`, `auswahlOffen`, `nachweisFehlt`, `nachweisOffen`, `cent`); `afaNeben` regelt die Absetzung neben dem Kilometergeld (KmGV § 3), Satz `kilometergeld_schliesst_afa_aus`.
* Klasse 2, GWG-Grenze 2022/2023: Lesart `GwgLesart` (Wirtschaftsjahr der Anschaffung oder der Verausgabung); Satz `gwg_lesart_nur_bei_jahreswechsel`; die Grenze ab 2023 stimmt mit `geringwertigesWirtschaftsgut` überein (`gwg_grenze_ab_2023_wie_grundmodul`).
* Klasse 2, `co2` mit 0 als Elektro: `Emission` (`keinWert`, `gramm g`); 0 Gramm ist ein eigener Fall nach Z 3 (2026: 0, 2027: 0,375 %, ab 2028: 0,625 %); ohne Wert gilt die ältere Fassung (`altfassung`).
* Klasse 2, Grenze 126 g/km ab 2025: Der Text nennt die Verringerung nur bis 2025; die Fortschreibung ab 2026 ist als Annahme im Befund gekennzeichnet.
* Klasse 2, Nächtigungsgeld bei gestellter Unterkunft: Lesart `NaechtigungLesart` als Eingabe; § 26 Z 4 lit c knüpft nur an fehlenden Nachweis höherer Kosten.
* Klasse 3, `selbstaendig_unabhaengig := rfl` und totes Feld: Feld `selbstaendigCent` entfernt, die Eingabe heißt `unselbstaendigCent`.
* Klasse 3, redundante Konjunktion in `luxustangenteBeiGebrauchtkauf` und `rest`: Satz neu gefasst; `firmenwert_verteilt_gleichmaessig` ersetzt `rest`.
* Klasse 3, `nachweis`: Sätze `nachweis_nur_wenn_vollstaendig`; `km = 0` ohne Beleg gibt `cent 0`, nicht `none`.
* Klasse 3, Test der 10-%-Kappung: Beispiele für 2027 bis 2030 und `elektro_hoechstens_zehn_prozent`.
* Klasse 3, Kilometergeld-Sätze: Konstante mit Quelle RGV § 10 Abs 3 und 5; `Arbeitgeberleistungen` führt dieselben Sätze als Parameter (Verweis im Kopf).
* Klasse 4: Köpfe und Zitate (KmGV § 4 Abs 1), Stand-Eintrag mit leerer `gesichtet`-Liste unverändert (nur Kontext, ehrlich), `site/befunde.md` mit beiden Fragen.

## #1198 Kapitalerträge und Kryptomeldungen

* Klasse 2, `befreiungAbs1` als UND: Die Frist wird gerechnet (`mitteilungsfrist` über `BAO.Fristen.fristEnde`, 1. Oktober des Folgejahres, § 17 Abs 2); Ausgang `Befreiung` mit Hindernissen (`nichtBefreit [Hindernisse]`); Satz `befreit_nur_wenn`, `verspaetet_nie_befreit`.
* Klasse 2, `aufnehmen` ohne Beleg: entfernt; SteuerreportingVO § 2 steht als `@nicht-modelliert` (Zuordnung von Einkünften).
* Klasse 2, `anfrage` mit vermischtem `keinAnspruch`: Gründe `Grund` (`nichtVerlangt`, `jahrNichtAbgeschlossen`, `ausserhalbFuenfJahre`, `schuldnerAusgenommen`, `keineNatuerlichePerson`); Satz `anspruch_nur_wenn`.
* Klasse 2, `loeschpruefungAb` mit `jahr + 11`: `loeschfristEnde` rechnet zehn Jahre nach Ablauf des Meldezeitraums (31. Dezember des zehnten Folgejahres) nach Krypto-MPfG § 20 Abs 4 und § 39.
* Klasse 2, `fristAT` und BAO § 210: über `BAO.Fristen.fristEnde` (§ 108 Abs 3); § 210 nicht mehr zitiert.
* Klasse 2, `termin` ohne Beispiel: Beispiele 2026 (2. August 2027 wegen Wochenende) und 2027 (31. Juli 2028).
* Klasse 3, `mengen` als Tautologie: `pauschal_vor_pool` und `mengenbilanz` (die pauschale Menge wird zuerst verbraucht; Pool bleibt unberührt, solange sie reicht).
* Klasse 3, `keinLaufendesJahr` als Entfaltung: ersetzt durch `anspruch_nur_wenn`.
* Klasse 3, zwei `structure Gruppe`: beide erweitern `Kryptowertmeldung.Schluessel`; die Felder, die gemeinsam sind, stehen nur dort.
* Klasse 3, Schwelle 50 000 USD: Konstante `massenzahlungGrenzeUSCent` mit `@key 20013064/p6/abs4`; Satz `massenzahlung_nur_ueber_grenze`.
* Klasse 3, `aggregat` bei einheitlicher Währung: Krypto-MPfG § 18 Abs 2 Satz 2 und 3 gelesen: der Betrag wird in der Zahlungswährung gemeldet; eine abweichende Zielwährung bei einheitlicher Währung ist `zielNichtZahlungswaehrung`.
* Klasse 3, Frage `imZweifel2`: neu als Rechtsfrage (Pool bleibt unberührt, solange die pauschale Menge reicht).
* Klasse 4: Köpfe mit Krypto-MPfG und SteuerreportingVO, Stand-Notizen der SteuerreportingVO §§ 1 und 2 angepasst, beide Fragen in `site/befunde.md`; kurze Bezeichner `intern` und `markt` sind in `internerMarktbericht` und `marktbericht` umbenannt.

## #1209 Arbeitsplatzpauschale und § 109a-Mitteilungen

* Klasse 2, `meldedaten` ohne positiven Test: Beispiele mit Finanzamtstermin (28. Februar beziehungsweise 31. Jänner, verschoben auf den nächsten Werktag) und Empfängertermin; Satz `empfaenger_ende_jaenner`, `finanzamt_nicht_vor_nominell`. Die Fristen rechnen über `BAO.Fristen.fristEnde` mit Kalender als Parameter. Der Kalenderanker „Ende Feber/Ende Jänner“ ist aus 109a-VO § 3 Abs 1 bis 3 gelesen; dass § 108 BAO für die Frist an den Empfänger gilt, ist offen und im Befund gekennzeichnet (nominell).
* Klasse 2, `betriebe` ohne Textgrundlage: Der Wortlaut von § 4 Abs 4 Z 8 lit c nennt die Aufteilung bei mehreren Betrieben nur im Wort „einmal“; die Aufteilung im Verhältnis der Betriebseinnahmen ist als Annahme gekennzeichnet; bei null Einnahmen gibt es `keineEinnahmen` statt einer erfundenen Verteilung. Satz `anteile_ergeben_pauschale`.
* Klasse 2, `mobiliar2026`: Text der Fassung vom 30. Juni 2026 gelesen; Eingabe `kosten` nach Vorprüfung ist im Docstring benannt; Ausgang `Mobiliar` (`eingabeUngueltig`, `betrag`).
* Klasse 2, `wohnung` mit `ausgeschlossen`: Ausgänge `ausgeschlossenArbeitszimmer`, `ausgeschlossenAndererRaum`, `ausserhalbZeitraum`, `eingabeUngueltig`, `nurMobiliarPruefen`; null Monate geben die Pauschale 0. Die Grenze 13 539 Euro ist aus `Tarif.tarif2026.g1` abgeleitet (`grenze2026Cent`), nicht als Literal.
* Klasse 2, `honorar`: Ausgang `Pflicht` (`ausserhalbZeitraum`, `ausserhalb`, `kannUnterbleiben`, `melden`, `offen`); „kann unterbleiben“ heißt nicht „verboten“. Die Grenzen (450/900 und 900/1 800 Euro) stehen als `grenzeJe` mit `@key 20001654/p5/abs4`; je Art oder summiert ist im Docstring benannt.
* Klasse 3, `pauschale_obergrenze` als Entfaltung: ersetzt durch `pauschale_nach_einkuenften`; `lizenz_melden` mit Quelle.
* Klasse 3, Massenausklammerung von § 124b: ein einziges `@nicht-modelliert 10004570/p124b` mit Begründung statt rund 1 200 Zeilen; ebenso für § 4 Abs 1 bis 12 außer Abs 4 Z 8.
* Klasse 4, abgeschnittener „Auszug“: Auszug von § 4 Abs 4 Z 8 Satz 1 im Kopf; Fassung nennt NOR40279886 und die Altfassung NOR40274822.
* Klasse 4, Frage 2: Antwort richtig („Nein, nach § 124b Z 495 gilt für Wirtschaftsjahre ab 2027 § 4 Abs 4 Z 8 neu, nur Mobiliar bis 300 Euro“).
* Klasse 4, `historische_hashes` im Stand: `bash verify/check_sources.sh` lehnt das Feld nicht ab.
* Klasse 4, Stand-Notiz zu § 124b ohne Trennzeichen: Semikolon ergänzt.

## Prüfungen

* Alle acht Module und `AustrianLawLean.Fragen` bauen einzeln.
* `python3 tools/stellen.py <acht Dateien> --streng`: 886/886 Absätze, 2495/2495 Sätze, 0 Fehler, 0 Warnungen.
* `tools/hinweise.py`: 0 Fehler. `tools/zitate.py`: OK.
* `tools/module_erzeugen.py` und `--pruefen`: OK (3016 Module).
* `verify/check_sources.sh`: OK. `verify/kernlogik.py`: 0 harte Verstöße, Bestände unverändert (eine Warnung in `KMG/Prospektverfahren.lean`, nicht dieses Paket).
* Mutation (`tools/mutiere.py`, `-j 1`, Endstände in den Modulköpfen):

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| UGB/GeschaeftsjahrUndGroesse | 55 | 53 | 53 | 0 | 2 |
| UmgrStG/UebertragungUndGruendung | 72 | 65 | 65 | 0 | 7 |
| KStG/KoerperschaftenUndGruppen | 68 | 64 | 62 | 2 (gleichwertig) | 4 |
| EStG/Fahrzeugabgrenzung | 66 | 61 | 61 | 0 | 5 |
| EStG/EinkuenfteUndVermietung | 178 | 168 | 166 | 2 (gleichwertig) | 10 |
| EStG/AnlagenUndFahrzeuge | 298 | 285 | 276 | 9 (gleichwertig oder Testdaten) | 13 |
| EStG/KapitalUndKryptomeldung | 254 | 186 | 170 | 16 (nur Testdaten) | 68 |
| EStG/BetrieblicheMeldung | 114 | 104 | 102 | 2 (gleichwertig) | 10 |

## Offen

* `verify/hash_bestand.json`: `python3 verify/hash_gate.py` meldet „Bestand kann gesenkt werden“ (`bekannt` 118 auf 117). Das ist eine gemeinsame Datei außerhalb dieser Gruppe; nach dem Merge `python3 verify/hash_gate.py --aktualisieren` ausführen und die Datei mitcommitten.
* Die Commits je PR enthalten die Moduldatei; die gemeinsamen Dateien (`Fragen.lean`, `site/befunde.md`, `PLAN.md`, `stand/*.json`, `site/module.md`) stehen im letzten Commit, weil sich ihre Änderungen nicht je PR trennen lassen. Einzelne Zwischen-Commits bauen daher nicht allein.
* `PLAN.md` hat bei der Zusammenführung mit den anderen Fix-Zweigen dreifache gleiche Überschriften „Steuerrecht – …“; das ist Sache der Integration.
* `AustrianLawLean/EStG/Vermietung.lean` führt weiter fest 40 % Grund und Boden; die Verbindung steht im Satz `vierzig_wie_vermietung` und im Kopf von `EinkuenfteUndVermietung`. Eine Umstellung von `Vermietung` auf `Grundanteil.pauschale` wäre eine Änderung außerhalb der Gruppe.
* `Kilometer.satzCent` (50 und 25 Cent) ist eine benannte Konstante mit Quelle; `Arbeitgeberleistungen` führt die Sätze als Parameter. Eine Zusammenführung berührt `Arbeitgeberleistungen` und ist nicht erfolgt.
* `GWG`-Grenze: `AbsetzungAbnutzung.geringwertigesWirtschaftsgut` kennt nur 1 000 Euro; `AnlagenErgaenzung.grenzeCent` kennt beide Grenzen und ist ab 2023 gleich (Satz). Das alte Modul bleibt unverändert.
* Die Neufassung der Kfz-VO-Einstufung ist nur eine Eingabe in `leasing`; `UStG.Vorsteuer` ruft `keinPkwFestgestellt` nicht selbst auf (kein Eingriff in das fremde Modul).

## Nicht geprüft

* NOR-Nummern und `hash_stand` der neuen Stand-Einträge wurden nicht gegen das RIS nachgerechnet; geprüft sind Wortlaut und Werte gegen die im Zwischenspeicher liegenden Texte.
* Sachbezugswerte-VO § 4 Abs 1 Z 2 lit a: Der Wert 126 g/km ab 2026 ist Fortschreibung (Annahme); die Verordnung nennt nur die Jahre bis 2025.
* Die Altfassung von EStG § 4 Abs 4 Z 8 (NOR40274822) und die 109a-VO-Fassungen sind gegen die Zahlen des Moduls gelesen; die Übergangsfälle zwischen den Fassungen (mehr als ein Wirtschaftsjahr) sind nicht modelliert.
* Der Stichtag 31. Dezember 2004 für die NeuFöG-Fassung folgt dem Fassungsstand des RIS; § 6 nennt das Inkrafttreten nicht.
* Das Gate und der Vollbau wurden nicht ausgeführt (Auftrag).
