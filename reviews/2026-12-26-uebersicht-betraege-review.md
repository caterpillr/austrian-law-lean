# Review: Übersichtsseite „Beträge des Jahres: 2026 und 2027“

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand des Reviews: 26. Dezember 2026, Commit bc07267e2 gegen 83cf0cbed. Nichts gebaut, keine Mutation, kein Gate, nichts geändert.
Die Lean-Sätze sind also nur gelesen, nicht vom Kern geprüft.

## Werkzeuge (alle rc 0)
stellen.py --streng (0 Fehler), hinweise.py --nur-fehler (0), kernlogik.py, zitate_gate.py (Bestand unter der Ratsche),
test_uebersicht_betraege.py (OK, 44 Zeilen), test_ris.py (90 OK), doppelte-saetze.py, check_sources.sh --ohne-tests (OK).

## 1. Tabellen, jede Zeile

‚386‘ = BGBl. II 386/2026, ‚alt‘ = der in 386 mit „statt“ genannte Wert 2026. Alle selbst abgerufen, außer wo vermerkt.

| Zeile | 2026 Quelle / Wert | 2027 Quelle / Wert | stimmt |
|---|---|---|---|
| Geringfügigkeit | § 5 Anm. (2025) 551,10; § 810 (Modulzitat, nicht neu abgerufen) | § 824 Abs 2a, unverändert | ja |
| Höchstbeitragsgrundlage | 30 × 231 = 6 930 (231: Modulzitat BGBl. II 263/2025) | 386: 247 je Tag, × 30 = 7 410; § 45 Abs 1 | ja |
| Rezeptgebühr | 386 alt 7,55 | 386 § 2 Z 29: 7,90 | ja |
| Wochengeld Selbstversicherte | alt 12,19 | 386: 12,60 | ja |
| Selbstversicherung | alt 83,49 | 386: 87,33 | ja |
| Familienbeihilfe (4) | § 8 Abs 2: 138,40/148/171,80/200,40 | § 55 Abs 68 mit § 16 Abs 1 | ja |
| Kinderabsetzbetrag | § 33 Anm. 1: 70,90 | § 124b Z 475 | ja |
| Schulstartgeld | § 8 Abs 8: 121,40 | ausgesetzt: § 16 Abs 1 erfasst „Beträge an Familienbeihilfe gemäß § 8“ | ja |
| Mehrkindzuschlag | § 9: 24,40 | § 55 Abs 68 mit § 16 Abs 1 | ja |
| KBG-Konto | § 3: 41,14 | § 51 Abs 1 | ja |
| KBG einkommensabhängig | § 24a Abs 2: höchstens 80,12 | § 51 Abs 1 | ja |
| Familienzeitbonus | § 3: 54,87 | § 12 Abs 10 | ja |
| Richtsatz allein | alt 1 308,39 | 386: 1 351,57 | ja |
| Richtsatz Paar | alt 2 064,12 | 386: 2 132,24 | ja |
| je Kind | alt 201,88 | 386: 208,54 | ja (Bedingung fehlt, B9) |
| Pflegegeld 1 | alt 206,20 | 386 Art 3: 213,20 | ja |
| Pflegegeld 2 | 380,30 | 393,20 | ja |
| Pflegegeld 3 | 592,60 | 612,70 | ja |
| Pflegegeld 4 | 888,50 | 918,70 | ja |
| Pflegegeld 5 | 1 206,90 | 1 247,90 | ja |
| Pflegegeld 6 | 1 685,40 | 1 742,70 | ja |
| Pflegegeld 7 | 2 214,80 | 2 290,10 | ja |
| Angehörigenbonus | alt 134,30 | 386: 138,90 | ja |
| Tarifstufe 1 | § 33 Abs 1: 13 539 | BGBl. II 260/2026: 13 846 | ja |
| Stufe 2 | 21 992 | 22 491 | ja |
| Stufe 3 | 36 458 | 37 285 | ja |
| Stufe 4 | 70 365 | 71 960 | ja |
| Stufe 5 | 104 859 | 107 236 | ja |
| Verkehrsabsetzbetrag | 496 | 260: 508 | ja |
| Alleinverdiener, 1 Kind | 612 | 260: 626 | ja |
| Pendlereuro | § 33 Abs 5 Z 4: 6 | Fassung ab 2027 (NOR40279911) unverändert | ja |
| Familienbonus Plus | 166,68 / 58,34 | NOR40279911: Beträge unverändert, Aufteilung neu (B22) | ja |
| Kinderzuschlag | § 104 Anm. 2: 61,60 | BGBl. II 327/2026 (laut Anm.): 63,70 | ja (Bedingung, B7) |
| Grundbetrag mit SZ | 1 308,39 abgerundet: 1 308 | 1 351 | ja |
| Grundbetrag ohne SZ | × 7/6 = 1 526,46: 1 526 | 1 576,83: 1 576 | ja |
| je Unterhaltsberechtigte | 20 % = 261,68: 261 | 270,31: 270 | ja |
| Höchstbetrag | 4 × = 5 233,56, auf 20: 5 220 | 5 406,28: 5 400 | ja (Wortlaut, B5) |
| Jahresvignette Pkw | VO 2025 § 1: 106,80 | keine neue VO gefunden | ja, siehe B11 |
| Motorrad | § 1: 42,70 | ebenso | ja |
| Zehntage | § 3: 12,80 | ebenso | ja |
| Eintage | § 4: 9,60 | ebenso | ja |
| Reisepass | § 14 TP 9: 112 / 44 | Fassung ab 10. 7. 2027 (NOR40281470): gleich | ja |
| Personalausweis | 91 / 39 | ebenso | ja |
| ORF | § 31 Abs 19 (Höchstbetrag 15,30), § 7 ORF-BeitrG | Höchstbetrag bis 2029 | ja (Link, B21) |

Kein Betrag ist falsch.

Zu a) Die Aussetzungen sind wie oben belegt, auch für das Schulstartgeld; die Einkommensgrenze 55 000 € (§ 9a) ist im Gesetz nicht valorisiert.
Zu b) Die Hälfte bei Stichtag 2026 gilt für das ganze Jahr 2026, ohne Staffel nach Monaten (§ 108h Abs 1a Satz 1, erste Anpassung); zu Witwenpensionen B2.
Zu c) Nachgerechnet, stimmt. Zu d) 7,90 € gilt; Obergrenze B1.
Zu e) 55 % gilt laut § 33 Abs 1 für 2016 bis 2029 (B20). Absetzbeträge 2027 stimmen.
Zu f) Titelsuche ‚Vignettenpreis*‘ (BGBl. und konsolidiert) und Volltext ‚Vignette*‘: keine Verordnung aus 2026. ‚Gilt schon ab 1. Dezember 2026‘ stimmt (§ 11 Abs 1 BStMG).

## Befunde

### K1
Keine.

### K2
- **B1** Rezeptgebühr: Obergrenze fehlt. § 809 Abs 4 ASVG: 2026 2 %, 2027 1,875 % des Jahresnettoeinkommens ohne Sonderzahlungen. Vorschlag: ‚Mehr als 2 % (2027: 1,875 %) Ihres Jahresnettoeinkommens ohne Sonderzahlungen zahlen Sie nicht an Rezeptgebühren.‘ mit Link auf § 809 und § 136 Abs 6.
- **B2** Pensionserhöhung, „Begann die Pension mit Stichtag im Jahr 2026 …“: Bei Hinterbliebenenpensionen, die aus einer schon zuerkannten Pension abgeleitet sind, zählt der Stichtag dieser Pension (§ 108h Abs 1a Satz 2). § 823 verweist ausdrücklich nur auf Satz 1, weicht von Satz 2 aber auch nicht ab (meine Lesart: er gilt weiter). Eine Witwe mit Pensionsbeginn 2026 liest sonst die Hälfte heraus. Vorschlag: ‚Bei Witwen- und Waisenpensionen zählt der Beginn der Pension der verstorbenen Person, wenn diese schon eine bezog.‘ Auch in ASVG/Pensionsanpassung2027 unter Nicht modelliert.
- **B3** „Mehrere Jobs zählen zusammen. Wer darüber liegt, ist voll versichert.“ Bei zwei oder mehr geringfügigen Jobs entsteht eine eigene Pflichtversicherung (§§ 471f ff ASVG, § 1a AlVG); die eigenen Beiträge fallen an und werden nachträglich eingehoben (Zahlungsweg in §§ 471i bis 471l von mir nicht gelesen). Vorschlag: ‚Liegen mehrere Jobs zusammen darüber, sind Sie versichert und müssen selbst Beiträge zahlen, oft erst im Nachhinein.‘ Die letzte Hälfte vorher an §§ 471i ff prüfen.
- **B4** „Urlaubs- und Weihnachtsgeld zählen dabei nicht mit.“ Liest sich wie beitragsfrei. Sie haben eine eigene jährliche Höchstgrundlage (§ 54 ASVG, nicht neu abgerufen). Vorschlag: ‚… haben eine eigene Obergrenze und sind trotzdem beitragspflichtig.‘
- **B5** „Netto darüber ist voll pfändbar“: kann heißen, dass dann alles weg ist. § 291a Abs 3: nur der übersteigende Teil. Vorschlag: ‚Was vom Netto über diesem Betrag liegt, wird ganz gepfändet‘.
- **B6** Angehörigenbonus ohne Selbstversicherung (§ 21h): Es fehlen ‚überwiegend‘ gepflegt, der nötige Antrag (Abs 3; der Bonus nach § 21g kommt von Amts wegen) und dass das Einkommen des Jahres vor dem Antrag zählt. Vorschlag: ‚… oder, ohne diese, auf Antrag, wenn Sie seit mindestens einem Jahr überwiegend pflegen und im Jahr vor dem Antrag höchstens … netto im Monatsschnitt hatten.‘
- **B7** Kinderzuschlag, Zelle „nur unter Bedingungen (§ 104)“: sagt nichts. Vorschlag: ‚für Alleinverdienende und Alleinerziehende mit kleinem Einkommen, Kind unter 18‘.
- **B8** Ausgleichszulage, „Nettoeinkommen des Partners im gemeinsamen Haushalt“: § 292 Abs 2 nennt nur Ehegatten und eingetragene Partner mit rechtmäßigem Aufenthalt. Vorschlag: ‚Ihres Ehe- oder eingetragenen Partners‘.
- **B9** „dazu je Kind“: nur solange das Nettoeinkommen des Kindes unter dem Richtsatz für Waisen bleibt und es sich rechtmäßig im Inland aufhält, Kind im Sinn des § 252 (§ 293 Abs 1). Kurz in die erste Spalte.
- **B10** Mehrkindzuschlag, 55 000 €: maßgeblich ist das Einkommen des Jahres vor dem, für das Sie den Antrag stellen (§ 9a Abs 1).
- **B11** Vignette 2027: ‚noch nicht kundgemacht‘ und der Text darunter lassen offen, was heute gilt. § 6 Abs 2 VO 2025 erfasst alle Vignetten ab 1. Dezember 2025 ohne Ende, also nach dem Rechtsstand auch die für 2027. Vorschlag (Auslegung, als solche kennzeichnen): ‚Solange keine neue Verordnung kundgemacht ist, gilt die von 2025 weiter.‘ Außerdem seit 1. Dezember 2026 nur noch digital (§ 11 Abs 2), ein Satz.
- **B12** Widersprüche, heute auf der Webseite sichtbar:
  - AustrianLawLean/Fragen/BeitragsgrundlageAllaussagen.lean:35 „Die Zahl für 2027 ist nicht kundgemacht“ (ohne Datum, fragen.html). Auch :7.
  - AustrianLawLean/Faelle/Tischlerei.lean:61–64 (ohne Datum, faelle.html).
  - AustrianLawLean/Faelle/Wochenbett.lean:90 „Betrag … für 2027 nicht gefunden“.
  - AustrianLawLean/Faelle/Abgabenexekution.lean:21 und :56 „Richtsatz 2027 … noch nicht gefunden“; der Fall rechnet eine Pfändung 2027 mit dem Richtsatz 2026.
- **B13** Pruefungen.Arbeitsvertragscheck.hbgTagFuer 2027 = none: Bei Abschluss 2027 prüft das Formular die Entgeltgrenze der Konkurrenzklausel nicht (‚unbekannt‘), obwohl sie feststeht: 20 × 247 € = 4 940 €. Richtig: `| 2027 => some ASVG.Beitragsgrundlage.hbgTag2027`, dazu Aenderungen.lean:333–349 (Satz `hbgTagFuer 2027 = none`), Kopftext Zeile 143–149 und 318–321, Schnappschüsse. Eigener Schritt ist vertretbar, dann aber bald (ab 1. Jänner).

### K3
- **B14** Betraege/Uebersicht: Neun Definitionen verwerfen das Jahr (`_ : Jahr`): Familienbeihilfe, Schulstartgeld, beide KBG, Pendlereuro, Familienbonus, Reisepass, Personalausweis, ORF. ‚unverändert‘ ist dort durch die Schreibweise wahr, nicht bewiesen (der im Auftrag verbotene Selbstvergleich). Das gilt auch für `Betraege.Uebersicht.familienbeihilfe .j2027 = … .j2026` in Fragen/BetraegeDesJahres (`frage_familienbeihilfe_2027`): Das ‚Nein‘ zur Familienbeihilfe deckt der Satz nicht. Vorschlag: Fachfunktionen mit Jahr und `Option` (Muster kabMonatCent, FamZeitbG.tagesbetrag); grundbetragCent liefert sonst auch für 2029 den Wert von 2026.
- **B15** Nur Zahl, keine Funktion: Geringfügigkeit, Wochengeld, Selbstversicherung, Richtsätze (Paar, Kind), Pflegegeld 2027, Schulstartgeld, KBG-Konto, ORF, kabMonatCent. Die `zeile…`-Sätze halten dort eine abgeschriebene Konstante fest. Vertretbar, im Modultext genannt.
- **B16** Belege auf der Seite: Pflegegeld 2–7 und die drei Richtsätze 2027 ohne Link auf 386 (§ 5 BPGG und § 293/§ 823 tragen die 2027-Werte nicht); Vignette Motorrad, Zehntage, Eintage nur § 12 BStMG, der diese Preise nicht enthält (Verordnung §§ 1, 3, 4); Geringfügigkeit ohne § 810 (2026); Zuverdienstgrenzen (§ 2, § 24 KBGG), 55 000 € und „1. Dezember“ (§ 11 BStMG) ohne Link; der Satz zum Spitalsbeitrag hat nur einen Modell-Link.
- **B17** Seitentest: Änderungen an der Seite fallen durch die Prüfsummen auf. Nicht auffallen würden (aus dem Code gelesen, nicht ausprobiert): 1. eine Fachfunktion bekommt für 2027 einen neuen Wert mit Jahresparameter oder neuem Namen (FLAG, KBGG, GebG, ORF), die Übersicht ruft weiter die jahreslose auf; 2. geänderte Modulwerte, die nur im Fließtext stehen (18 000, 8 600, 55 000, 3,3 %, 1,046, 1,034, 2,95 %); 3. eine verlinkte NOR-Fassung läuft ab (§ 33 EStG am 31. 12. 2026, § 5 ASVG am 31. 3. 2027, § 14 GebG am 9. 7. 2027). Der Paketbericht nennt außerdem die verlangten zehn Probeänderungen nicht.
- **B18** Anleitung Dezember 2027 reicht nicht: Es fehlen die neue Pensionsregel 2028 (Pensionsanpassung2027 gilt nur 2027), Richtsatzregel, HBG-Formel 2028 (+ 1,67 €), Obergrenze Rezeptgebühr, Kinderzuschlag, Fragen/BetraegeDesJahres, Titel und Stand der Seite, Satz in UEBERSICHT_SEITEN, FLIESS_AUS_MODUL mit festen Jahreszahlen im Test.
- **B19** ASVG/Pensionsanpassung2027: rechnende Funktionen ohne `@key` (Auftrag: dort, wo gerechnet wird).

### K4
- **B20** „darüber 55 %“: befristet, § 33 Abs 1: ‚in den Kalenderjahren 2016 bis 2029‘.
- **B21** ORF-Link NOR40279759 gilt erst ab 1. Jänner 2027; geltend ist NOR40277103 (gleicher Höchstbetrag).
- **B22** Familienbonus: ab 2027 neue Aufteilung zwischen Eltern (75/25, wenn kein Kind unter 4). ‚unverändert‘ stimmt für die Beträge; ein Satz wäre nützlich.
- **B23** „Welche Beträge sich von selbst ändern“: Jede Aussage stimmt (Wochengeld nach Anpassungsfaktor, § 162 Abs 3b). Es fehlen Kinderzuschlag und Einkommensgrenze Angehörigenbonus.
- **B24** Kleinigkeiten: „Kinder von 6 bis 15“ (§ 8 Abs 8 stellt auf das Kalenderjahr ab, ein Fünfjähriger mit Geburtstag im Herbst bekommt es schon); ‚Beträge nach § 294‘ ist Amtssprache (‚Unterhaltsansprüche‘); ‚Fragen dazu‘ verlinkt ohne Sprungmarke und zusätzlich die Fristen-Seite, die nichts damit zu tun hat.
- **B25** Datierte Stände in der API-Dokumentation: ASVG/BeitragsgrundlageAllaussagen.lean:30,80; ASVG/BemessungUnfall.lean:108,551; ASVG/Unfallversicherungsbeitrag.lean:49,114,261; ASVG/Beitragsgrundlage.lean (hbg-Befunde in Aenderungen.lean:333,340); APG/Pensionskonto.lean:76; BKUVG/Beitraege.lean:9; BSVG/Beitrag.lean:173,500; BSVG/Beitragsgrundlage.lean:158,216; GSVG/Beitragsgrundlage.lean:187; IESG/Zuschlag.lean:72,147,260; PG1965/Ruhegenuss.lean:76; Pruefungen/Arbeitsvertragscheck.lean:148. Nicht jede Stelle einzeln auf ihr Datum geprüft.

## 2. Gefährliche Aussagen
B2, B3, B4, B5, B6, B8. Ausgleichszulage und Wohnsitz (rechtmäßiger, gewöhnlicher Aufenthalt) ist richtig.

## 4. Fehlendes (nach Nutzen; Werte teils nicht neu am RIS geprüft)
1. Obergrenze Rezeptgebühr (B1), § 809 Abs 4: 2 % / 1,875 %.
2. Service-Entgelt e-card: 386 § 2 Z 1 (§ 31c Abs 2): 26,85 € auf 28,10 €. Im Repo nur als Parameter.
3. Pensionistenabsetzbetrag: § 33 Abs 6, Module EStG/Absetzbetraege: 1 020 € / 1 044 € (erhöht 1 502 / 1 537).
4. Sozialhilfe-Höchstsatz (= Richtsatz allein, SHGG/Hoechstsaetze): 1 308,39 / 1 351,57 €; Länder weichen ab, das dazusagen.
5. Erhöhte Familienbeihilfe bei erheblicher Behinderung: § 8 Abs 4, FLAG/Familienbeihilfe: 189,20 € in beiden Jahren.
6. Kilometergeld Pkw: § 10 RGV, EStG/AnlagenUndFahrzeuge: 0,50 € (2027 nur als ‚keine Änderung gefunden‘ nach eigener Prüfung).

Zu viel: nichts Wesentliches. Die fünf Tarifzeilen und sieben Pflegegeldzeilen sind nachgeschlagene Werte. Motorrad-Vignette wäre am ehesten entbehrlich. Ton: Sie-Form, kurz, passt.

## 5. Module
Parameter, Werte 2027, Rundungsannahmen (hbg, Pensionsanpassung gekennzeichnet), Grenzen (einkommensgrenze 2028 = none, kundgemacht 2028 = none, kabMonatCent 2029 = none, erhoehung an 6 930) sind beim Lesen in Ordnung. selbstversichertTag, richtsatz, betraege sind jahresfeste Konstanten, keine stillschweigende Fortschreibung. Mängel: B14, B15, B19, B2.

## 8. Fragen
Nachgerechnet: 53,10 / 26,55; 1 972,60 / 527,40 (1 351 + 270, vom Mehrbetrag 879 bleiben 40 %). Höchstens fünf Sätze, Sie-Form, FRAGEN_GRUPPE vorhanden. Mangel nur B14. Widerspruch zu vorhandener Frage: B12.

## 9. Navigation
UEBERSICHT_SEITEN, Fragengruppe, module.md und Modellpfade vorhanden.

RIS-Schreibfehler (nur genannt): „Höchstbeitragsbeitragsgrundlage“ in § 108 Abs 3 ASVG.

## Zahl je Klasse
K1: 0 · K2: 13 · K3: 6 · K4: 6

- B1 K2 Obergrenze Rezeptgebühr fehlt
- B2 K2 Pensionshälfte: Witwen- und Waisenpensionen
- B3 K2 Mehrere geringfügige Jobs: eigene Beiträge
- B4 K2 Sonderzahlungen wirken beitragsfrei
- B5 K2 ‚Netto darüber ist voll pfändbar‘
- B6 K2 Angehörigenbonus § 21h unvollständig
- B7 K2 Kinderzuschlag ohne Bedingung
- B8 K2 Ausgleichszulage: ‚Partner‘ zu weit
- B9 K2 Richtsatz je Kind ohne Bedingung
- B10 K2 Mehrkindzuschlag: Vorjahreseinkommen
- B11 K2 Vignette 2027: was heute gilt
- B12 K2 Fragen und Fälle sagen noch ‚nicht kundgemacht‘
- B13 K2 Arbeitsvertragscheck 2027 ohne Grundlage
- B14 K3 ‚unverändert‘ durch jahreslose Definitionen
- B15 K3 Zeilen nur als Konstante
- B16 K3 Belege fehlen oder tragen den Wert nicht
- B17 K3 Lücken im Seitentest
- B18 K3 Anleitung Dezember 2027
- B19 K3 kein @key
- B20 K4 55 % befristet bis 2029
- B21 K4 ORF-Link künftige Fassung
- B22 K4 Familienbonus-Aufteilung 2027
- B23 K4 Aufzählung der Automatik
- B24 K4 Formulierungen und Links
- B25 K4 datierte Stände in der Dokumentation

## Urteil
**Nach kleinem Fix.** Alle 44 Beträge stimmen; die K2 sind fast durchwegs ein Satz auf der Seite oder in den Fällen.

## Erledigung

26. Dezember 2026. Die Befunde wurden am Normtext geprüft.

| Befund | Erledigung |
|---|---|
| B1 | Satz zur Obergrenze unter der Tabelle; `ASVG.RezeptgebuehrAufwertung.obergrenzeHunderttausendstel`. |
| B2 | § 823 verweist nur auf den ersten Satz des § 108h Abs 1a. Die Seite sagt, dass für Witwen- und Waisenpensionen eine eigene Regel gilt; im Modul steht es als Wortlautfrage. |
| B3 | Satz auf der Seite nach §§ 471f ff. „Oft erst im Nachhinein“ nicht übernommen (Fälligkeit nicht geprüft). |
| B4 | Eigene Obergrenze und Beitragspflicht (§ 54) genannt. |
| B5 | Zeilenbezeichnung geändert. |
| B6 | Antrag, ‚überwiegend‘ und Vorjahreseinkommen ergänzt. |
| B7, B8, B9, B10 | Bedingung in Zeile oder Satz ergänzt. |
| B11 | ‚Seither nur noch digital‘; Fortgeltung der Verordnung 2025 als Lesart. |
| B12 | Frage (`frage_hbg_2027_hoeher`) und die drei Fälle auf den Stand gebracht. `Faelle.Abgabenexekution` rechnet mit dem Richtsatz 2027: 254,50 Euro pfändbar, am selben Tag 159,06 und 95,43 Euro. CORRECTIONS.md ergänzt. |
| B13 | `hbgTagFuer 2027` = 247 Euro (`hbgTagFuer_2027`), `Aenderungen` und Kopftexte nachgezogen. Der Schnappschuss der Prüfungsseite bleibt unverändert: Vorher wie nachher dieselbe Ausgabe. |
| B14 | Fachfunktionen mit Jahr und `Option` (`…ImJahr…`) für Familienbeihilfe, Zuschläge, Kinderbetreuungsgeld, Pendlereuro, Familienbonus, Reisedokumente, ORF. Die Frage zur Familienbeihilfe stützt sich darauf. |
| B15 | Nichts weiter geändert: Für die übrigen Konstanten (Geringfügigkeit, Wochengeld, Selbstversicherung, Richtsätze, Pflegegeld) gibt es keine Fachfunktion mit Stichtag; sie einzuführen wäre ein Umbau. |
| B16 | Links ergänzt (§ 810, BGBl. II 386/2026, Verordnung §§ 1, 3, 4, § 9a FLAG, §§ 2 und 24 KBGG, § 11 BStMG). Der Spitalsbeitrag behält den Modell-Link. |
| B17 | Die Fließtext-Zahlen hängen im Test an Modulkonstanten. Der Test gibt einen Hinweis, wenn `stand/` zu einer verlinkten Fassung eine Nachfolgerin kennt (das Ablaufdatum steht dort nicht). |
| B18 | Anleitung im Kopf des Tests ergänzt. |
| B19 | `@key` und `@nicht-modelliert` in `ASVG.Pensionsanpassung2027`. |
| B20 | ‚befristet bis 2029‘. |
| B21 | Link auf die geltende Fassung. |
| B22, B23 | Je ein Zusatz. |
| B24 | Formulierungen und Link auf die Fragen-Unterseite; Fristen-Link entfernt. |
| B25 | An den genannten Stellen kurzer Zusatz mit dem Stand seit BGBl. II Nr. 386/2026; keine neuen Rechenwege. |

Aufgenommen: Obergrenze der Rezeptgebühr, Service-Entgelt, Pensionistenabsetzbetrag, erhöhte Familienbeihilfe. Zur Sozialhilfe
steht nur ein Satz ohne Betrag: Die unter „Fehlendes“ genannten 1 308,39 Euro sind der Richtsatz vor Krankenversicherung, § 5
SH-GG knüpft an den Netto-Richtsatz an. Kilometergeld nicht aufgenommen (Wert 2027 nicht belegt). Die Motorrad-Vignette bleibt.

**Zehn Probeänderungen**, alle vom Seitentest erkannt: Pensionssatz 2,95 %, Rezeptgebühr 2027 auf der Seite, Zuverdienstgrenzen
18 000 (Seite) und 8 600 (Modul), Einkommensgrenze 55 000, Richtsatzfaktor, Aufwertungszahl, Anpassungsfaktor, Obergrenze
Rezeptgebühr (je Modul), ausgetauschter Link.

**Mutation** (neue und geänderte Definitionen): Familienbeihilfe 16/16, Absetzbeträge 19/19, Reisedokumente 8/8, ORF 8/8,
Mehrkindzuschlag 3/3, Richtsatzfaktor 2/2 getötet. Kinderbetreuungsgeld nach neuem Grenzsatz 22/23 (Überlebender: Vorgabe
`individuell` 0 → 1, gleichwertig). Rezeptgebühr: 1 Überlebender (Service-Entgelt 2026 um einen Cent, gebunden durch
`Betraege.Uebersicht.zeileServiceEntgelt`). Pensionsanpassung: 2 gleichwertige. Arbeitsvertragscheck: 5 Überlebende an den
unveränderten Zeilen 2015 und 2016, die neue Zeile 2027 ist gebunden. Übersicht: Überlebende gleichwertig (Nachbarjahr mit
gleichem Wert, Alter derselben Stufe).

**Offen:** Vignettenpreise 2027, Betrag der Sozialhilfe, Kilometergeld, Zahlungsweg bei mehreren geringfügigen Beschäftigungen.
