# Semantische Prüfung vom 11. Dezember 2026: HGG 2001, Bezüge der Grundwehrdiener, Familienunterhalt und Wohnkostenbeihilfe (Gegenprüfung des Pull-Request-Stands)

## Gegenstand

Geprüft wurde der Beitrag „HGG 2001 (neu): Bezüge der Grundwehrdiener, Familienunterhalt, WKB“ mit den Dateien:

- `AustrianLawLean/HGG/Bezuege.lean` (Monatsgeld, Grundvergütung, Prämien, Stichtag der Beträge, Zivildienst-Vergleich, Rumpfmonate, Fahrtkosten)
- `AustrianLawLean/HGG/Familienunterhalt.lean` (Beginn des Anspruchs, Familien- und Partnerunterhalt, Wohnkostenbeihilfe, Auszahlungstag)
- `AustrianLawLean/Fragen/Heeresgebuehren.lean` (vier Beispielfragen)
- `AustrianLawLean/Faelle/Einrueckung.lean` (Fall 7.23, erfunden)
- Integration in `stand.json`, `AustrianLawLean.lean`, `site/module.md`, `site/befunde.md`, `site/build.py`

Der frühere Review (`reviews/2026-12-11-hgg-grundwehrdiener-bezuege.md`) wurde gelesen. Seine Funde 2.1, 3.1 bis 3.3 und 4.8 bis 4.12 sind im jetzigen Stand behoben (Lesart (5) offen, Teiler als Lesart (3), Spannung mit Fassung 2019 bis 2022, `HGG` in `THEMA_GESETZ`, Offerte-Regel als Analogie für den Kauf markiert). Die folgenden Funde sind eigene Prüfergebnisse.

## Werkzeuge und Quellen

- Gespeicherte RIS-Texte, gelesen am 11. 12. 2026: HGG 2001 in der Gesamtfassung (`NOR` der Einzelparagraphen laut Dateikopf, u. a. § 3 `NOR40249191`, § 5 `NOR40249193`, § 23 `NOR40155501`, § 31 `NOR40249194`, § 32 `NOR40155504`); Verordnungen BGBl. II Nr. 220/2026 (`BGBLA_2026_II_220`), Nr. 84/2025, Nr. 112/2026, Nr. 418/2024; ZDG § 25a (`NOR40249161`) und § 26 (`NOR40021220`); VwGH Ra 2020/11/0191 (RS 1 und 3), 2013/11/0096 (RS 1 und Text), 2012/11/0150 (RS 1 und Text), 2011/11/0188 (RS), 2003/11/0164 (RS 1), 2012/16/0052 (Text, RS 4); Trefferlisten VwGH (89 Treffer zu „HGG 2001“, 31 Treffer zu „HGG 2001“ mit Familienunterhalt oder Wohnkostenbeihilfe, je 0 bzw. 3 bzw. 1 Treffer zu §§ 5, 30, 23, 32).
- Parlamentstext des Wehrdienstreformgesetzes (Beschluss des Nationalrates, Beilage 740 XXVIII. GP, gelesen auf parlament.gv.at am 11. 12. 2026): § 5 Abs 1 neu, § 60 Abs 2y, § 61 Abs 21.
- Eigene Nachrechnung: Alle im Befundtext und in den Theoremen genannten Beträge, Rundungen, Grenzen und Tageszahlen wurden unabhängig in Python mit exakter Bruchrechnung nachgerechnet. Die Lean-Theoreme selbst wurden nicht gebaut (siehe „Nicht geprüft“).
- Wörtliche Zitate: Jedes Zitat im Dateikopf wurde gegen die gespeicherten Texte geprüft (Wortfolge, mit RIS-Markup-Bereinigung). Alle Zitate stimmen, mit Ausnahme der in den Funden genannten Stellen, die dort nicht als Zitat, sondern als Paraphrase in Anführungszeichen stehen.

## Gesamturteil

Die Zahlen der Verordnungen 2025 und 2026 (alle Felder und alle 20 Dienstgradzulagen je Jahr), die Hundertsätze des Gesetzes, die kaufmännische Rundung nach § 54 Abs 3, die Grenzen des § 26 Abs 5, des § 29, des § 31 Abs 3 Z 4, des § 32 (20 vH und 30 vH, Überschuss), des § 8 Abs 2 (320 km) und des § 8 Abs 1 (mehr als zwei Kilometer), die Fristen des § 23 Abs 2 und des § 7 Abs 3 (mit den markierten Lesarten) sowie die Ausgänge der Entscheidungsfunktionen sind korrekt übersetzt und nachgerechnet. Die Zitate aus den VwGH-Entscheidungen und Rechtssätzen stehen wörtlich in den gespeicherten Texten.

Der Hauptmangel liegt in zwei Stellen, die der Wortlaut anders trägt als der Befund: der Zeitpunkt der „Wirksamkeit der Einberufung“ (§ 23 Abs 3) im Fall 7.23 und die Begrenzung der Mehrkosten nach § 30 Abs 3 im Befund zur alleinerziehenden Person. Beide sind Klasse 2. Daneben stehen vier Überzogenheiten (Klasse 3), darunter eine Aussage zur Rechtsprechung, die über das geprüfte Material hinausgeht.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 12.**

## Geprüft ohne Fund

- **Ungleichungen und Grenzen (Klasse 1):** `imRahmen` (2 vH untere, 17 vH obere Grenze, Gegenprobe 70,44 € und 70,45 €); `freifahrtStrecke` (`2000 < meter`, 2 000 m ohne, 2 001 m mit Freifahrt); `zuschlagSatz` (≤ halber, ≤ ganzer, ≤ eineinhalb Monatsbezüge, jeweils mit den Randwerten 1 000, 1 000,01, 2 000, 3 000, 3 000,01 €); `vergueteteKilometer` (320 und 321 km); `spaeterAlsDreiMonate` (`lt (plusMonate …) antrag`, Tag 3 Monate später noch rechtzeitig); `feststellungAm` (30. 6. 2026 bzw. 1. 7. 2026, 31. 7. 2027 inklusive, Verordnung 2026 § 2 Abs 2 „mit Ablauf des 31. Juli 2027“); `auszahlungsfaehig` (Mo = 0, Sa = 5, Feiertag nach ARG).
- **Rundung:** `betrag` und `anteil` (kaufmännisch, Nachrechnung 2026 Grundvergütung 327,58 € statt 327,57 € bei Abrunden); `zivildienstGrundverguetung` (Aufrunden auf 10 Cent, Werte 625,60 € und 605,60 €); `getrennt_gerundet_*` (Abweichung höchstens 1 Cent); `zivildiener_schranken_scharf` (Nachrechnung 2 000,01 € und 125,00 €); `wkb_mindestbemessungsgrundlage_2026` (507,21 €, 507,22 €, 507,23 € mit Ergebnis 507,21/507,22/507,22 €); `juli_2026_ab_sechstem` (249,93 €, 274,74 €, 259,54 €).
- **Verordnungswerte:** Alle Felder von `feststellung2025` und `feststellung2026` gegen die Verordnungstexte; alle 20 Dienstgradzulagen je Jahr gegen die Verordnungstexte (Gefreiter 80,31 € bzw. 77,74 € bis General 587,53 € bzw. 568,76 €).
- **Zitate:** § 2 Abs 3, § 3 Abs 1, § 4 Satz 2 und 3, § 5 Abs 1 (Z 1 und 2), § 5 Abs 2 und 3, § 7 Abs 3, § 8 Abs 1 und 2, § 11 Abs 1, § 23 Abs 1 bis 3, § 24 Abs 1 und 3, § 25 Abs 1, § 26 Abs 1 Satz 2 und 3, Abs 5, § 29, § 30 Abs 1 bis 4 (Wortlaut, außer dem Befund in Klasse 2.2), § 31 Abs 1 bis 3, § 32 Abs 1 bis 3, § 35 Abs 3, § 54 Abs 1 bis 3; ZDG § 25a Abs 2, § 26 Abs 2; Verordnungen 220/2026 § 1 und § 2, 84/2025 § 2 Abs 1, 112/2026 und 418/2024 (jeweils die Grundvergütung). WDRG: § 5 Abs 1 neu (19,94 vH), § 60 Abs 2y („treten jeweils mit 1. Jänner 2027 in Kraft“), § 61 Abs 21 („vor dem 1. Jänner 2027 erstmalig mit „Tauglich“ festgestellt“, „in der bis zum Ablauf des 31. Dezember 2026 geltenden Fassung anzuwenden“): wörtlich.
- **NOR-Nummern und Fassungsdaten** im Dateikopf: gegen die gespeicherten Seiten geprüft (alle genannten NOR stehen auf den jeweiligen Seiten; § 31 Fassungen 2010 bis 2019, 2019 bis 2022, ab 2023).
- **VwGH:** Ra 2020/11/0191: Rn 12 (Kaufanbot, Kaufvertrag und späterer Mietvertrag „ohne Bedeutung“) und Rn 13 („allein entscheidend“ bzw. Rechtssatz 3); Aufhebung ohne Feststellung des Tags der Offerte; Sachverhaltsdaten 27. 5., 1. 7., 3. 7., 7. 7. 2020. 2013/11/0096: Zweck der Wohnkostenbeihilfe (RS 1), Haupt- und Untermietvertrag (Entscheidungstext, Punkt 2.1). 2012/11/0150: Wortlaut des Rechtssatzes, „selbst wenn diese - nach ihrem Selbstverständnis - eigene Haushalte führen“ (Text), Bruder-Sachverhalt mit EUR 1.023,00 und EUR 511,50, Beschwerde abgewiesen. 2011/11/0188 und 2003/11/0164: Rechtssatzwortlaut. ECLI-Nummern stimmen mit den Rechtssätzen überein (siehe 4.5 zur Zuordnung eines Zitats).
- **Ausgänge der Entscheidungsfunktionen:** `anspruch` erreicht alle Ergebnisse (`ja`, `nein` mit jedem der vier Mängel, `offen`) (`anspruch_ausgaenge`); `freiwilligenpraemie` und `kaderausbildungspraemie` alle Wertungen (`ohne_meldung_keine_praemie`, `kader_nur_mit_freiwilligen`, Beispiel `freiwilligenpraemie true .ja/.offen/.nein`); `Ausmass` beide Konstruktoren; `Praemien` alle drei Werte. Der Offen-Ausgang ist exakt bewiesen (`kern_exakt`), die Monotonie gilt (`kern_monoton`).
- **Feststehend schlägt offen:** `mangelVorWertung` wird vor der Wertung ausgewertet; `feststehend_vor_offen` und `anspruch_ausgaenge` bestätigen das.
- **Keine stille Projektion, keine Bool-Defaults in neuen Strukturen:** `Wohnung`, `Angehoerige`, `Feststellung` haben keine Voreinstellungen; `musterWohnung` ist als `muster`-Definition mit `.offen` markiert.
- **Rechtsprechungssatz:** `vwgh_offerte_entscheidet` ist durch RS 3 („allein entscheidend“) gedeckt und als Rechtsprechungssatz bezeichnet; die Anwendung auf den Kauf ist als Analogie markiert.
- **Fragen:** Antworten zu Monatsbezug (625,57 €), Zivildiener (drei Cent), Antragsfrist (1. 11. 2026), Miete (507,22 €), viertes Kind (80-vH-Deckel) sind richtig, soweit die Annahmen gelten (siehe 3.3 zur Annahme der Wohnung mit 14 Jahren).
- **Fall 7.23:** Bruttobeträge 625,57 €, 249,93 €, 274,74 €, 1 866,67 €, 2 184,00 €, 584,66 €, 2 244,34 € (Variante A/B) nachgerechnet; Zuschlag (5 200 € gegen 2 600 €) richtig auf 17 vH; Fallnummer 7.23 folgt auf 7.22 in `site/module.md`.
- **Integration:** `THEMA_GESETZ` enthält `HGG` (Gruppe 7), `Heeresgebuehren` ist in `FRAGEN_GRUPPE`; Befundeintrag in `site/befunde.md` ist vorhanden; `stand.json` nennt die genutzten Normen (Fassungen und Notizen stimmen mit dem Dateikopf überein).
- **Keine privaten Namen:** Die Parteien der VwGH-Fälle heißen Untermieter, Bruder, Revisionswerber, Vermieter; der Fall heißt „Lukas“ und ist erfunden.

## Die Funde

### Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

### Klasse 2: Direkte sachliche Widersprüche

**2.1 Wirksamkeit der Einberufung ist die Erlassung, nicht die Zustellung (Fall 7.23)**

Ort: `AustrianLawLean/Faelle/Einrueckung.lean`, Sachverhalt (Z. 26: „die Wirksamkeit der Einberufung ist die Zustellung am 4. Mai, § 23 Abs 3“) und Definition `einberufung` (Z. 65: „Wirksamkeit der Einberufung: Zustellung des Einberufungsbefehls (§ 23 Abs 3 Z 1)“).

Rechtstext (RIS, gelesen am 11. 12. 2026, § 23 Abs 3, `NOR40155501`): „Als Wirksamkeit der Einberufung nach diesem Hauptstück gilt 1. die erstmalige Erlassung des Einberufungsbefehles oder 2. die Kundmachung einer allgemeinen Bekanntmachung der Einberufung …“. Die Zustellung kommt im Wortlaut nicht vor. Der VwGH verwendet im Rechtssatz 3 zu Ra 2020/11/0191 selbst den Begriff „Erlassung“ (der Rechtssatz 1 spricht von „Zustellung“).

Folge: Der Fall setzt die Zustellung (4. 5. 2026) als Stichtag der drei Monate vor der Wirksamkeit an, aus denen der Grundbetrag gebildet wird (§ 26 Abs 1 Satz 2: „vor der Wirksamkeit der Einberufung“). Der Grundbetrag „Februar bis April“ und damit 1 866,67 €, 2 184,00 € und die Grenze von 584,66 € hängen von diesem Tag ab, den der Fall nicht kennt. Eine frühere Erlassung würde andere Monate ergeben. Die Lean-Theoreme `lukas_bemessungsgrundlage` und `lukas_wohnkostenbeihilfe` sind davon nicht betroffen (sie rechnen mit den Beträgen), wohl aber die Prosa und die Aussage „Februar bis April“.

Vorschlag: Im Fall die Erlassung als Tatsache ausweisen („Erlassung am … 2026; zugestellt am 4. Mai 2026“), oder die Annahme „Erlassung am Zustellungstag“ als Lesart nennen. Die Definition `einberufung` entsprechend benennen.

**2.2 Mehrkosten nach § 30 Abs 3: Begrenzung der Summe statt der Mehrkosten (Familienunterhalt, alleinerziehende Person)**

Ort: `AustrianLawLean/HGG/Familienunterhalt.lean`, Befund „Ohne Partner: 40 vH für das erste Kind, mit Mehrkosten bis 60 vH (`alleinerziehend_grenze`)“ (Z. 187 bis 188); Annahme (4) (Z. 208 bis 210); Definition `roh` (`min (100 * a.mehrkosten) (20 * bg)`); Theorem `alleinerziehende_grenze` (Z. 413 bis 414: „mit 200 € Mehrkosten 600 € …; mit 200,01 € Mehrkosten weiter 600 €“).

Rechtstext (RIS, gelesen am 11. 12. 2026, § 30 Abs 3, `NOR40155503`): „Gehören zum Haushalt des Anspruchsberechtigten nur Kinder und ist der Anspruchsberechtigte der einzige Unterhaltsverpflichtete, so erhöht sich der Anspruch nach Abs. 2 um die nachgewiesenen Mehrkosten bis zur Höhe jenes Betrages, der dem Ehegatten und den Kindern zusammen zustehen würde.“

Der Wortlaut begrenzt den Erhöhungsbetrag (die Mehrkosten) auf die Höhe des Betrags für Ehegatte und Kinder (50 vH + 10 vH je Kind). Das Modell begrenzt dagegen die Summe aus Abs 2 und Mehrkosten auf diesen Betrag, also die Mehrkosten auf 20 vH. Der Befund selbst paraphrasiert den Wortlaut richtig („Mehrkosten bis zu dem Betrag, der Ehegatte und Kind zustünde“, Z. 188), zieht daraus aber im Befund ein anderes Ergebnis.

Gegenbeispiel: Bemessungsgrundlage 1 000 €, ein Kind im Haushalt, keine Partnerin oder kein Partner, Mehrkosten 300 €. Nach dem Modell 600 € (Summe auf 60 vH begrenzt). Nach dem Wortlaut 40 vH (400 €) plus 300 € Mehrkosten, also 700 € (Mehrkosten unter ihrer Grenze von 600 €; Abs 4 greift mit 80 vH nicht).

Die Lesart ist als Annahme (4) angelegt, der Befund gibt sie aber als Gesetzesfolge aus, ohne die Gegenlesart zu nennen. Materialien (ErläutRV) wurden nicht gelesen; ob der Gesetzgeber die Summe begrenzen wollte, lässt sich daher nicht entscheiden.

Vorschlag: Die Lesart im Befund und im Theorem ausdrücklich als Lesart markieren, die Gegenlesart als Zahl (700 €) in einem Theorem neben dem Modell führen und die Frage als Issue offen lassen (mit Materialien als Fundstelle).

### Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

**3.1 „Keine Entscheidung legt die Hundertsätze … aus“ beruht auf einer Titelliste**

Ort: `AustrianLawLean/HGG/Bezuege.lean`, Abschnitt „Rechtsprechung“ (Z. 94 bis 98): „Unter den Treffern ist keine Entscheidung, die die Hundertsätze der §§ 3 und 5 oder die Rundung des § 54 Abs 3 auslegt“.

Geprüft wurden die Trefferliste zu „HGG 2001“ (89 Treffer, Kurzinformationen) und die Suchen zu § 5 (0 Treffer). Zu § 3 und § 54 wurde keine Suche gemacht. Von den 89 Treffern wurden Volltexte oder Rechtssätze nur zu sechs Entscheidungen gelesen (Ra 2020/11/0191, 2013/11/0096, 2012/11/0150, 2012/16/0052, 2011/11/0188, 2003/11/0164). Die Aussage „keine Entscheidung auslegt …“ ist damit für § 3 und § 54 nicht belegt, für § 5 nur durch den Null-Treffer-Befund.

Vorschlag: Eine Suche nach § 3 und § 54 (je ein Aufruf) durchführen oder den Satz auf „Suche zu § 5 ohne Treffer; zu §§ 3 und 54 nicht gesucht“ einschränken.

**3.2 Fall 7.23: Teiler und Zwölf-Monats-Durchschnitt**

Ort: `AustrianLawLean/Faelle/Einrueckung.lean`, Sachverhalt (Z. 20: „Juli (26 von 31 Tagen, § 54 Abs 2) 249,93 Euro Monatsgeld und 274,74 Euro Grundvergütung“) und „Nicht modelliert“ (Z. 48: „Der Antrag auf den Durchschnitt von zwölf Monaten (§ 26 Abs 1 Satz 3): Er würde hier nichts ändern, weil die Grenze von 30 vH nicht erreicht ist.“).

(a) Der Teiler 31 ist im Modul als Lesart (3) markiert (`AustrianLawLean/HGG/Bezuege.lean`, Z. 144), im Fall nicht. Mit 30 Teilen (der Maßstab des § 25a Abs 3 ZDG, Dreißigstel) ergäben sich für den Juli 258,26 € Monatsgeld, 283,90 € Grundvergütung und im Variante-A-Juli 506,71 € statt 490,36 €. Der Fall soll diese Lesart nennen.

(b) Die Aussage, der Zwölf-Monats-Durchschnitt ändere nichts, hat im Fall keine Zahlen. Die Grenze von 584,66 € (30 vH) wird bindend, sobald die Bemessungsgrundlage unter 1 948,87 € liegt. Ob das für die zwölf Monate zutrifft, ist unbekannt. Die Aussage ist nicht belegt.

**3.3 Annahme „Wohnung nicht die mit 14 Jahren gemeldete“ fehlt (Frage 6, Fall 7.23)**

Orte: `AustrianLawLean/Fragen/Heeresgebuehren.lean` Z. 50 bis 51 (Antwort „Ja“, Annahmen: gemeldet, bei Einberufung bewohnt, Beibehaltung erforderlich und Kosten nachgewiesen); `AustrianLawLean/Faelle/Einrueckung.lean` (Wohnkostenbeihilfe); `AustrianLawLean/HGG/Familienunterhalt.lean`, Z. 602 bis 603 (`musterWohnung` setzt `wohnungMit14 := false`) und Theorem `spannung_untermiete_wohngemeinschaft` (Z. 691 ff.), das den Untermieter nach „heutigem Wortlaut“ mit Anspruch rechnet.

§ 31 Abs 2 Z 2 HGG 2001 (RIS, `NOR40249194`): Kein Anspruch besteht, wenn das Mietverhältnis in der Wohnung begründet wurde, in welcher der Anspruchsberechtigte mit 14 Jahren gemeldet war, außer bei einer abgeschlossenen Einheit mit eigenem Haushalt. Der Lean-Code prüft das über `wohnungMit14` und `abgeschlosseneEinheit`, die Fragen und der Fall setzen aber stillschweigend „nein“ bzw. „nicht zutreffend“ voraus. Im Sachverhalt von VwGH 2012/11/0150 ist nicht festgehalten, wo der Beschwerdeführer mit 14 gemeldet war; das Modell kann den Fall daher nicht vollständig nach dem heutigen Wortlaut entscheiden.

Vorschlag: In Frage 6 und im Fall die Annahme „nicht in der Wohnung, in der man mit 14 Jahren gemeldet war, oder abgeschlossene Einheit mit eigenem Haushalt“ nennen; in der Spannung den Satz „ein Anspruch dem Grunde nach“ auf „bei gleicher Annahme“ einschränken.

**3.4 Zivildienst-Rundung für jeden Referenzbetrag verallgemeinert**

Ort: `AustrianLawLean/HGG/Bezuege.lean`, Befund (Z. 113 bis 116: „Für jeden Referenzbetrag bekommt der Zivildiener daher zwischen einem Cent weniger und zehn Cent mehr“) und Definition `zivildienstGrundverguetung` (Z. 342 ff.).

§ 26 Abs 2 ZDG (RIS, gelesen am 11. 12. 2026) regelt das Runden „bei der Berechnung nach Abs. 1“, also bei der Feststellung der Pauschalvergütung durch Verordnung nach der Bindung an das Beamtengehalt. Die Verordnungen (BGBl. II Nr. 112/2026, Nr. 418/2024) nennen nur das Ergebnis (625,60 € bzw. 605,60 €). Das Modell setzt eine Formel „17,76 vH des Referenzbetrags, aufgerundet auf 10 Cent“ voraus und verallgemeinert sie auf jeden Referenzbetrag. Belegt sind zwei Stichtage. Die Formel ist plausibel und stimmt für beide, aber der Befund sollte sie als Annahme nennen („die Verordnung rechnet nach der Formel, Lesart“).

### Klasse 4: Kleinere Unschärfen

**4.1 „dem neunten Feld“**
`AustrianLawLean/HGG/Bezuege.lean`, Modulkopf Z. 105: Der Referenzbetrag ist das erste Feld von `Feststellung` (`bezugsansatz`); die acht Hundertsätze sind die übrigen Felder. Es muss „dem ersten Feld“ heißen.

**4.2 Lesart (4) falsch zugeordnet**
`AustrianLawLean/HGG/Bezuege.lean`, Docstring `praemienMonate` (Z. 430 bis 431): „der Monat der Meldung zählt mit, Lesart (4)“. Das Mitzählen des Meldemonats folgt aus § 5 Abs 2 Satz 2 unmittelbar. Lesart (4) betrifft Monate vor dem Antritt. Verweis richtigstellen.

**4.3 „Vor 2023 nannte das Gesetz den Untermieter nicht“**
`AustrianLawLean/Fragen/Heeresgebuehren.lean`, Z. 50. Die Fassung vom 1. 12. 2019 bis 31. 12. 2022 (RIS, `NOR40218287`) nennt den Untermieter als weitere Person neben dem Hauptmieter („… als Eigentümer oder Miteigentümer oder Hauptmieter bewohnt, jeweils mit weiteren Personen als Miteigentümer oder Haupt- oder Untermieter …“). Richtig ist: Ein Untermieter war vor 2023 nicht selbst Anspruchsberechtigter. Gleiche Unschärfe in `AustrianLawLean/HGG/Familienunterhalt.lean`, Spannung (Z. 163: „der Untermieter einer Wohngemeinschaft ist erst seit 1. 1. 2023 genannt“).

**4.4 Erlassung und Zustellung gleichgesetzt (Anwendung Ra 2020/11/0191)**
`AustrianLawLean/HGG/Familienunterhalt.lean`, Docstring `vwgh_offerte_beide_varianten` (Z. 636 bis 638): „war sie am 27. 5. 2020 (Tag der Zustellung, Lesart (7)) …“. Lesart (7) im Kopf des Moduls und die Definition `erwerbVorEinberufung` sprechen von der Erlassung; Lesart (7) nennt die Zustellung nicht. Die Gleichsetzung ist eine unmarkierte Annahme (siehe 2.1). Lesart (7) um den Satz ergänzen: „Erlassung wird wie die Zustellung behandelt, weil die Behörde die Zustellung als Einberufungstag angesetzt hat“, oder den Docstring auf „Erlassung (hier: Zustellung am 27. 5. 2020)“ umstellen.

**4.5 Rechtssatz 2003/11/0164 stützt sich nicht allein auf § 23 Abs 1**
`AustrianLawLean/HGG/Familienunterhalt.lean`, Z. 147 („der Rechtssatz stützt das auf § 23 Abs 1“). Der Rechtssatz beginnt mit „§ 1 Abs. 1 HGG 2001“ und § 2 Abs 2 Z 3; § 23 Abs 1 wird nur ergänzend („Dies ergibt sich auch aus …“) herangezogen. Das Zitat selbst ist wörtlich richtig. Die Angabe der Stützung sollte beide Vorschriften nennen.

**4.6 Zuordnung eines Zitats zur ECLI**
`AustrianLawLean/HGG/Familienunterhalt.lean`, Rechtsprechungsabschnitt zu 2013/11/0096: Das Zitat „dies gilt sowohl für Haupt- als auch für Untermietverträge“ stammt aus dem Entscheidungstext (Punkt 2.1, ECLI `…2013110096.X00`), die angegebene ECLI `…X01` ist die des Rechtssatzes. Entweder die ECLI auf `.X00` setzen oder die Quelle des Zitats nennen.

**4.7 Docstring verspricht mehr als das Theorem**
`AustrianLawLean/HGG/Bezuege.lean`, Docstring `einsatz_nie_weniger` (Z. 391 bis 392: „Der Einsatz bringt nie weniger, wenn die erhöhte Grundvergütung nicht kleiner ist … (in beiden Verordnungen und nach dem Gesetz …)“). Das Theorem gilt unbedingt und nur für `ausGesetz r`; die Verordnungswerte werden nicht bewiesen. Der Satz muss entweder auf das Gesetz beschränkt oder um eine Feststellung der Verordnungswerte ergänzt werden.

**4.8 Quelle des Beschlusses im gespeicherten Parlamentstext nicht enthalten**
`AustrianLawLean/HGG/Bezuege.lean`, Modulkopf Z. 84 bis 86 („Beschluss des Nationalrates 236/BNR, nach der Seite des Parlaments am 9. 12. 2026“). Im gespeicherten Parlamentstext stehen nur „740 der Beilagen XXVIII. GP, Beschluss des Nationalrates“; die Nummer 236 und das Datum 9. 12. 2026 stammen aus Arbeitsnotizen, nicht aus dem Text. Quelle (Parlamentsseite mit Datum) nachtragen oder die Angabe auf „740 d.B.“ beschränken.

**4.9 Kaderausbildungsprämie nicht über die Freiwilligenmonate gezählt**
`AustrianLawLean/HGG/Bezuege.lean`, `monatsbezug` mit `freiwilligenUndKader` (Z. 369, 380, 387). Die Kaderausbildungsprämie gilt „für jeden Kalendermonat dieser Ausbildung“ (§ 5 Abs 3), nicht für die Monate der Freiwilligenprämie. Das Beispiel 1 410,70 € unterstellt, dass beide Prämien in allen Monaten laufen. Als Annahme im Docstring nennen.

**4.10 Begründung der Lesart (2) (Stichtag der Verordnung 2026) nicht belegt**
`AustrianLawLean/HGG/Bezuege.lean`, Z. 138 bis 141. Die Begründung „der Referenzbetrag des GehG änderte sich am 1. 7. 2026“ stützt sich auf GehG-Texte, die in den gespeicherten Quellen nicht vorliegen (siehe „Nicht geprüft“). Zusätzlich ist zu nennen, dass die Verordnung 84/2025 in ihrem § 2 Abs 2 ausdrücklich die Vorgängerverordnung aufhebt, die Verordnung 220/2026 dagegen die 84/2025 nicht ausdrücklich aufhebt. Das stützt die Lesart, sie sollte aber als Lesart mit dieser Begründung stehen.

**4.11 Rumpfmonat Juli bei Meldung vor dem Antritt nicht in Lesart (5)**
`AustrianLawLean/HGG/Bezuege.lean`, Docstring `praemie_meldung_monatsende` (Z. 436: „Meldung vor dem Antritt: sieben (Juli bis Jänner, Juli und Jänner nur zum Teil)“) und Lesart (5) (Z. 431, 509). `praemienMonate` zählt den Juli (Antritt 6. 7.) voll; der Befund nennt ihn Rumpfmonat, aber Lesart (5) und das Theorem `praemie_rumpfmonat_lesarten` betreffen nur den Jänner. Lesart (5) auf beide Rumpfmonate erweitern.

**4.12 Mieteinnahmen nach dem Anteil abgezogen**
`AustrianLawLean/HGG/Familienunterhalt.lean`, `kosten` (Z. 434 ff.: `rundeKaufm (… * zaehler) nenner - mieteinnahmen`). § 31 Abs 3 letzter Satz („Allfällige Mieteinnahmen … sind entsprechend abzuziehen.“) lässt offen, ob die vollen Einnahmen oder nur der Anteil abzuziehen sind. Das Modell zieht die vollen Einnahmen ab. Als Lesart nennen.

Zusätzlich, Klasse 4, Befundtext in `site/befunde.md` Z. 306: „Grundwehrdiener und Zivildiener bekommen denselben Hundertsatz (17,76 vH)“. Der Grundwehrdiener erhält 17,76 vH nur als Summe aus Monatsgeld (8,46 vH) und Grundvergütung (9,3 vH); die Grundvergütung selbst ist 9,3 vH. Der Satz sollte „zusammen denselben Hundertsatz“ lauten.

## Nicht geprüft

- **GehG § 3 Abs 4 und Gehaltstabelle** (`GehG.Gehaltsschema.referenzbetrag`, `gehalt .a2 8`, Theorem `bezugsansatz_2026_aus_gehaltstabelle`): Die Gehaltstexte liegen nicht vor. Die Zahlen 3 522,35 € (Verordnung 2026) und 3 409,83 € (2025) sind gegen die Verordnungen geprüft; die Herleitung aus der Gehaltstabelle nicht.
- **ARG § 7 Abs 2** (Feiertage, `ARG.Feiertage.istFeiertag`, Lesart (6) im Familienunterhalt): nicht gelesen. Die Annahme ist als Analogie markiert.
- **Materialien** (ErläutRV zu HGG § 30 Abs 3 und § 23, Parlamentstexte zur Novelle des § 31): nicht gelesen. Sie könnten die Lesarten in 2.2 und 4.10 entscheiden.
- **VwGH-Trefferlisten**: Von den 89 bzw. 31 Treffern wurden nur die vier Volltexte gelesen; die übrigen Entscheidungen sind nicht geprüft.
- **Lean-Build**: Nicht ausgeführt; das Ergebnis der Beweise ist nicht neu verifiziert. Die Zahlen in den `decide`-Theoremen und in den Befunden sind unabhängig nachgerechnet, die Beweise selbst nicht.
- **WDRG**: Nur § 5 Abs 1, § 60 Abs 2y und § 61 Abs 21 geprüft; die übrigen Änderungen des Gesetzes (u. a. § 6, § 9b) haben keinen Bezug zum Modell.

Keine Rechtsauskunft. Siehe README.

## Erledigung

Jeder Fund wurde gegen den gespeicherten RIS-Text und den Code geprüft, bevor etwas geändert wurde.

| Fund | Erledigung |
|---|---|
| 2.1 Wirksamkeit = Erlassung | Bestätigt (§ 23 Abs 3 Z 1). Der Fall nennt jetzt die Erlassung des Einberufungsbefehls am 4. 5. 2026 als Tatsache (an diesem Tag zugestellt); `einberufung` heißt im Docstring Erlassung. Der Fall hat keine eigene Nummer mehr („Fall: … (fiktiv)“, `CONTRIBUTING.md`). |
| 2.2 Mehrkosten § 30 Abs 3 | Bestätigt als offene Lesart, nicht als Fehler: „erhöht sich der Anspruch … um die nachgewiesenen Mehrkosten bis zur Höhe jenes Betrages“ trägt beide Lesarten. Lesart (4) nennt jetzt die Gegenlesart; `rohGegenlesart`, `familienunterhaltGegenlesart` und `mehrkosten_lesarten` zeigen 600 € gegen 700 €. Der Befund nennt die Lesart und beide Zahlen. Materialien nicht gelesen; offene Frage im PR-Text. |
| 3.1 Rechtsprechung zu §§ 3, 54 | Bestätigt. Der Satz sagt jetzt nur, was gesucht wurde: zu § 5 kein Treffer, zu §§ 3 und 54 keine eigene Suche, „nicht gefunden, aber nicht ausgeschlossen“. |
| 3.2 Teiler und zwölf Monate | Bestätigt. Der Fall nennt den Teiler als Lesart (3) mit den Zahlen in Dreißigsteln (258,26 € und 283,90 €). Die Aussage zu den zwölf Monaten ist ersetzt durch die Grenze, ab der die 30 vH kürzen würden, mit Satz `lukas_grenze_bemessungsgrundlage` (1 948,85 € nicht, 1 948,84 € um einen Cent; die 1 948,87 € des Reviews berücksichtigen die Rundung nicht). |
| 3.3 Wohnung mit 14 | Bestätigt. Frage 6 nennt die Annahme und zeigt den Gegenfall als Konjunkt (`.nein .wohnungMit14`); der Fall nennt die Tatsache im Sachverhalt und schreibt jedes Feld der Wohnung aus; die Spannung nennt die Annahme. |
| 3.4 Zivildienst-Formel | Bestätigt. Als Lesart (6) im Kopf von `HGG/Bezuege.lean` und im Befund gekennzeichnet. |
| 4.1 neuntes Feld | Behoben („dem ersten Feld, `bezugsansatz`“). |
| 4.2 Lesart (4) in `praemienMonate` | Behoben: der Meldemonat folgt aus § 5 Abs 2 Satz 2, Lesart (4) betrifft Monate vor dem Antritt. |
| 4.3 Untermieter vor 2023 | Behoben in Frage 6 und in der Spannung: Die Fassung 2019 bis 2022 nennt Untermieter nur als Mitbewohner. |
| 4.4 Erlassung und Zustellung | Lesart (7) sagt jetzt, dass die Beispiele bei zugestellten Bescheiden mit dem Zustelltag als Tag der Erlassung rechnen; Docstring von `vwgh_offerte_beide_varianten` angepasst. |
| 4.5 Stützung von 2003/11/0164 | Behoben: § 1 Abs 1 und § 2 Abs 2 Z 3, ergänzend § 23 Abs 1. |
| 4.6 ECLI | Behoben: Entscheidung `.X00` für das Zitat aus Punkt 2.1, Rechtssatz `.X01`. |
| 4.7 `einsatz_nie_weniger` | Docstring auf das Gesetz beschränkt; ein `example` überträgt den Satz mit `verordnungen_nachgerechnet` auf die Verordnung 2026. |
| 4.8 Beschluss 236/BNR | Nummer und Datum gestrichen; der Kopf nennt nur, was im gelesenen Text steht (740 d.B. XXVIII. GP, Beschluss des Nationalrates). |
| 4.9 Kaderausbildungsprämie | Als Lesart (7) im Kopf und im Docstring von `monatsbezug` genannt. |
| 4.10 Begründung Lesart (2) | Ergänzt: Die Verordnung 2025 hob ihre Vorgängerin (BGBl. II Nr. 71/2024) in § 2 Abs 2 ausdrücklich auf, die Verordnung 2026 die von 2025 nicht. Der neue Referenzbetrag ab 1. 7. 2026 steht in `GehG/Gehaltsschema.lean`. |
| 4.11 Rumpfmonat Juli | Lesart (5) gilt jetzt für beide Rumpfmonate; `praemie_rumpfmonat_lesarten` rechnet auch den Juli (439,00 € anteilig). |
| 4.12 Mieteinnahmen | Als Lesart (9) genannt (voller Abzug vom anteiligen Betrag). |
| `site/befunde.md` | „zusammen denselben Hundertsatz“. |
