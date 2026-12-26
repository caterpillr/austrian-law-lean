import AustrianLawLean.BSVG.Beitragsgrundlage

/-!
# Beiträge der Bäuerinnen und Bauern: Kranken-, Pensions- und Unfallversicherung (§§ 24, 30 BSVG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. BSVG § 24 bis 31. Dezember 2026 (`NOR40219099`), § 24
ab 1. Jänner 2027 (`NOR40280824`), § 30 (`NOR40217519`, in beiden Zeiträumen gleich). Beide Fassungen von § 24 sind
modelliert (Muster `Aenderungen`). Die Beitragsgrundlage steht in `BSVG.Beitragsgrundlage`.

Zitate:
* **§ 24 Abs 1 BSVG (beide Fassungen):** „Die in der Krankenversicherung Pflichtversicherten haben, sofern sich nicht
  aus den Abs. 3 und 4 etwas anderes ergibt, für die Dauer der Beitragspflicht (§ 32) als Beitrag 7,65 % der
  Beitragsgrundlage zu leisten. Dieser Beitrag wird aufgebracht 1. durch Leistungen der Pflichtversicherten in der
  Höhe von 6,8 % der Beitragsgrundlage. 2. durch eine Leistung des Bundes in der Höhe von 0,85 % der
  Beitragsgrundlage.“
* **§ 24 Abs 2 BSVG bis 31. Dezember 2026 (`NOR40219099`):** „Die in der Pensionsversicherung Pflichtversicherten haben
  für die Dauer der Pflichtversicherung als Beitrag 22,8% der Beitragsgrundlage zu leisten. Dieser Beitrag wird
  aufgebracht 1. durch Leistungen der Pflichtversicherten in der Höhe folgender Prozentsätze der Beitragsgrundlage: –
  ab 1. Juli 2012 16 %, – ab 1. Juli 2013 16,5 %, – ab 1. Jänner 2015 17 %; 2. durch eine Leistung aus dem Steueraufkommen
  der Pflichtversicherten in der Höhe folgender Prozentsätze der Beitragsgrundlage: – ab 1. Juli 2012 6,8 %, – ab
  1. Juli 2013 6,3 %, – ab 1. Jänner 2015 5,8 %.“
* **§ 24 Abs 2 BSVG ab 1. Jänner 2027 (`NOR40280824`):** „Die in der Pensionsversicherung Pflichtversicherten haben für
  die Dauer der Pflichtversicherung als Beitrag 22,8% der Beitragsgrundlage zu leisten. Dieser Beitrag wird
  aufgebracht 1. durch Leistungen der Pflichtversicherten in der Höhe von 17,4 % der Beitragsgrundlage, 2. durch eine
  Leistung aus dem Steueraufkommen der Pflichtversicherten in der Höhe von 5,4 % der Beitragsgrundlage.“
* **§ 24 Abs 3 BSVG (beide Fassungen):** „Für die gemäß § 2 Abs. 1 Z 2 Pflichtversicherten, die das 18. Lebensjahr noch
  nicht vollendet haben, ist die Hälfte des sich gemäß Abs. 1 Z 1 bzw. gemäß Abs. 2 Z 1 ergebenden Beitrages zu leisten.
  Die Leistung des Bundes für die nach diesem Absatz in der Krankenversicherung Pflichtversicherten beträgt 0,85 % der
  Beitragsgrundlage. Der Prozentsatz nach Abs. 2 Z 2 ist diesfalls so zu erhöhen, dass insgesamt 22,8 % erreicht
  werden.“
* **§ 24 Abs 5 BSVG (beide Fassungen):** „Der Beitrag gemäß den Abs. 1 bis 3 ist auf Cent zu runden.“
* **§ 24 Abs 6 BSVG bis 31. Dezember 2026 (`NOR40219099`):** „Abweichend von Abs. 2 ist für Personen, deren Alterspension
  sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 134a, § 5 Abs. 4 APG), für jeden für diese Erhöhung
  zu berücksichtigenden Monat die Hälfte des auf die pflichtversicherte Person entfallenden Beitragsteiles aus Mitteln
  der Pensionsversicherung zu zahlen.“
* **§ 24 Abs 6 BSVG ab 1. Jänner 2027 (`NOR40280824`):** „Abweichend von Abs. 2 Z 1 ist für Personen, 1. deren
  Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 134a, § 5 Abs. 4 APG), für jeden für
  diese Erhöhung zu berücksichtigenden Monat oder 2. die neben dem Bezug einer Pensionsleistung aus eigener
  Pensionsversicherung ab dem Monatsersten nach Erreichung des Regelpensionsalters eine die Pflichtversicherung nach
  diesem Bundesgesetz begründende Erwerbstätigkeit ausüben, der auf die pflichtversicherte Person entfallende
  Beitragsteil in der Höhe von 9,36% der Beitragsgrundlage durch Leistungen der pflichtversicherten Person und in der
  Höhe von 7,64% der Beitragsgrundlage aus Mitteln der Pensionsversicherung zu zahlen.“
* **§ 30 Abs 1 BSVG:** „Die Beitragsgrundlage für den Betriebsbeitrag gemäß § 22 Abs. 2 lit. a ist in entsprechender
  Anwendung der für die Pensionsversicherung geltenden Bestimmungen des § 23 mit der Maßgabe festzustellen, dass im
  Falle der Option nach § 23 Abs. 1a die Mindestbeitragsgrundlage in der Krankenversicherung nach § 23 Abs. 10 lit. a
  erster Satz zweiter Halbsatz heranzuziehen ist. Die gemäß § 3 Abs. 1 Z 1 pflichtversicherten Betriebsführer haben
  als Beitrag 1,9 vH der Beitragsgrundlage zu leisten. Der Beitrag ist auf Cent zu runden.“
* **§ 30 Abs 3 BSVG:** „Der Zuschlag gemäß § 22 Abs. 2 lit. b ist 1. für alle land(forst)wirtschaftlichen Betriebe im
  Sinne des § 1 Abs. 2 Z. 1 des Grundsteuergesetzes 1955, 2. für alle Grundstücke im Sinne des § 1 Abs. 2 Z. 2 des
  Grundsteuergesetzes 1955, soweit es sich um unbebaute Grundstücke handelt, die nachhaltig land(forst)wirtschaftlich
  genutzt werden, in einem Hundertsatz der Beitragsgrundlage zu entrichten. Beitragsgrundlage hinsichtlich der in Z. 1
  angeführten Betriebe ist der für Zwecke der Grundsteuer ermittelte Meßbetrag.“ Und: „Der Hundertsatz beträgt 300 %.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "BSVG §24" --gericht Vwgh --text` (2 Treffer, beide gelesen): Verfahrensfragen (Parteistellung bei Haftung für Beiträge,
VwGH 15. 5. 2013, 2011/08/0043; Feststellungsinteresse für Beitragsgrundlagen, VwGH 16. 5. 1995, 94/08/0295), keine zur Höhe der Sätze.
Abfrage `"BSVG §30"` (40 Treffer, die ersten zehn gesehen, das erste gelesen): VwGH 19. 11. 2024, Ra 2023/08/0141
(ECLI:AT:VWGH:2024:RA2023080141.L07) betrifft die Vermutung forstwirtschaftlicher Flächen (§ 2 Abs 1 Z 1 zweiter Satz BSVG) und nennt »auch zu den Beiträgen in der Unfallversicherung § 23 Abs. 3 lit. g iVm. § 30 Abs. 1 BSVG«; keine Entscheidung zur Höhe des
Betriebsbeitrags oder zur Mindestgrundlage bei Option. Zur Beitragsgrundlage siehe `BSVG.Beitragsgrundlage`.

Stand der Suche zum Verweis des § 30 Abs 1 bei Option (Issue #866, teilweise, 23. Dezember 2026): VwGH, Norm „BSVG §30“ mit
Suchwort ‚Mindestbeitragsgrundlage‘ (1 Rechtssatz, 4 Entscheidungstexte) und Volltextsuche ‚Mindestbeitragsgrundlage Unfallversicherung Option BSVG‘
(2 Treffer): keine Entscheidung zu Zeiträumen ab 2020 darunter. BVwG, dieselbe Volltextsuche (49 Treffer, 24 ab 2020): die
zehn neuesten nur per Textsuche durchsucht, nicht ganz gelesen; keine Stelle gefunden, die entscheidet, welcher Betrag der
sublit. bb beim Betriebsbeitrag gilt (§ 30 Abs 1 wird nur wiedergegeben); die übrigen 14 sind nicht gelesen. Am nächsten
kommt BVwG 14. 10. 2025, W229 2277974-1 (ECLI:AT:BVWG:2025:W229.2277974.1.00, Begründung gelesen): Option, Beitragsjahr 2020;
das Gericht nennt die Mindestbeitragsgrundlagen der Kranken- und der Pensionsversicherung (460,66 und 850,07 Euro), zur
Mindestgrundlage der Unfallversicherung sagt es nichts.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Mindestgrundlage bei Option:** § 30 Abs 1 BSVG verweist auf die Krankenversicherung, die sublit. bb nennt für die
  Unfallversicherung seit 2020 einen eigenen Betrag.

  **Wortlaut:** § 30 Abs 1 BSVG (`NOR40217519`): „im Falle der Option nach § 23 Abs. 1a die Mindestbeitragsgrundlage in der
  Krankenversicherung nach § 23 Abs. 10 lit. a erster Satz zweiter Halbsatz heranzuziehen ist“; § 23 Abs 10 lit a sublit bb
  (`NOR40225019`): „in der Krankenversicherung den Betrag nach § 5 Abs. 2 ASVG (Mindestbeitragsgrundlage) und in der
  Unfallversicherung 1 549,35 €“.

  **Materialien:** Erläuterungen zur Regierungsvorlage 284 d.B. XXVII. GP (BGBl. I Nr. 73/2020), Besonderer Teil, zu Art. 3
  Z 3 bis 5, https://www.parlament.gv.at/dokument/XXVII/I/284/fnameorig_807436.html (gelesen am 23. Dezember 2026): ‚Durch
  die Absenkung der Mindestbeitragsgrundlage in der Krankenversicherung im BSVG kommt es zu einer Entlastung im bäuerlichen
  Bereich‘, und die festen Beträge der sublit. ab und bb würden nach § 47 aufgewertet, ‚der Betrag von 824,51 € also zu
  850,07 € und der Betrag von 1 549,35 € zu 1 597,38 €‘. § 30 nennen die Erläuterungen nicht. Die Schlussbestimmung § 373
  Abs 1 BSVG setzt die neue sublit. bb rückwirkend mit 1. Jänner 2020 in Kraft; § 30 ändert das Gesetz nicht.
  Die Erläuterungen sagen also nicht, was beim Betriebsbeitrag gelten soll; 1 597,38 € führen sie nur als Betrag der sublit. bb
  für 2020.

  Die Fassungsgeschichte (RIS, gelesen am 23. Dezember 2026): § 30 Abs 1 bis 31. Dezember 2004 (`NOR40022053`) enthält den
  Verweis nicht; er steht seit der Fassung ab 1. Jänner 2005 (`NOR40055184`, BGBl. I Nr. 105/2004), nach § 294 Abs 3 BSVG erstmals anzuwenden für das Beitragsjahr 2004. Damals nannte § 23 Abs 10
  lit a (`NOR40055182`) bei Option nur Beträge der Pensionsversicherung (1 950,70 €) und der Krankenversicherung (1 096,42 €),
  keinen der Unfallversicherung. In den gelesenen Fassungen ab 2006, 2016 und April 2018 (`NOR40071165`, `NOR40178512`,
  `NOR40178511`) heißt die sublit. bb ‚in der Kranken- und Unfallversicherung 1 096,42 €‘: ein Betrag für
  beide, beide Lesarten ergaben dasselbe. Für 2019 lautete er 1 549,35 € (Anmerkung 3 zu `NOR40178511`), genau der Betrag,
  den die neue sublit. bb nun für die Unfallversicherung allein nennt; nach dem Wortlaut des § 30 Abs 1 sank die
  Mindestgrundlage des Betriebsbeitrags bei Option damit 2020 auf den Betrag nach § 5 Abs 2 ASVG. Erst die Fassung ab
  1. Jänner 2020 (`NOR40225039`) trennt die Beträge.

  **Modell:** Das Modell folgt weiter dem Wortlaut (`uvMindestOption`, Annahme 4) und stellt die zweite Lesart daneben
  (`uvMindestOptionUvBetrag`: der Betrag der Unfallversicherung aus sublit. bb). Für die endgültige Grundlage (Beträge 2026,
  ohne weitere Beitragsgrundlagen) ergibt die zweite nie weniger; beide sind genau dann gleich, wenn die Grundlage nach dem
  Wortlaut mindestens 2 050,52 Euro beträgt, und der Beitrag unterscheidet sich um höchstens 28,49 Euro im Monat
  (`uv_option_lesarten`). Nach dem Wortlaut liegt die Grundlage bei Option unter jener ohne Option, wenn die Einkünfte samt
  vorgeschriebenen Beiträgen abzüglich Gewinnabzug höchstens null sind (`uv_option_wortlaut_unter_ohne_option`).
  Weitere Beitragsgrundlagen sind dabei nicht berücksichtigt: Nach § 23 Abs 10 ist dann „die höhere der in Betracht kommenden
  Mindestbeitragsgrundlagen maßgeblich“.

### BSVG ab 2027: Beim Aufschub oder bei Erwerbstätigkeit neben der Pension ergeben die zwei Teile 17,00 Prozent statt 17,4 Prozent
**Art:** Materialien

**Wortlaut:** § 24 Abs 2 Z 1 BSVG ab 1. Jänner 2027 (`NOR40280824`): „durch Leistungen der Pflichtversicherten in der Höhe
von 17,4 % der Beitragsgrundlage“; Abs 6 ab 1. Jänner 2027: „der auf die pflichtversicherte Person entfallende
Beitragsteil in der Höhe von 9,36% der Beitragsgrundlage durch Leistungen der pflichtversicherten Person und in der Höhe
von 7,64% der Beitragsgrundlage aus Mitteln der Pensionsversicherung zu zahlen“. Die beiden Teile zählen 17,00 Prozent, der
Abs 2 Z 1 nennt 17,4 Prozent. Im GSVG ergeben die Teile des § 27 Abs 6 (10,18 und 8,32 Prozent) genau den Satz von 18,5 Prozent
des Abs 2 Z 1.

**Materialien:** Erläuterungen zur Regierungsvorlage 592 d.B. XXVIII. GP („Arbeiten im Alter“, Besonderer Teil, zu Art. 1 Z 1 und 3,
https://www.parlament.gv.at/dokument/XXVIII/I/592/fname_1771075.pdf, S. 2 f.): „Es ist daher der Beitragsteil der Versicherten
nach § 51 Abs. 3 Z 2 ASVG in Höhe von 10,25% ins Verhältnis zum gesamten Beitragssatz in der Pensionsversicherung nach § 51
Abs. 1 Z 3 ASVG in Höhe von 22,8% zu setzen. Genau im selben Verhältnis soll der Beitragssatz der selbständig
Erwerbstätigen reduziert werden“; die Tabelle dort: „§ 24 Abs. 2 Z 1 BSVG: 17% 7,64% 9,36%“ (Spalten: Beitragssatz der
versicherten Person, „davon 44,956% (gerundet auf 2 Nachkommastellen)“, „Differenz zum vollen Beitragssatz“). Die Teile
sind also aus 17 Prozent gerechnet. Initiativantrag 1166/A XXVIII. GP (eingebracht am 18. 11. 2026,
https://www.parlament.gv.at/dokument/XXVIII/A/1166/fname_1790516.pdf), Begründung: „In Summe ergibt dies den aktuell von
dem:der Versicherten zu tragenden Beitragsanteil zur Pensionsversicherung von 17% der Beitragsgrundlage. Allerdings wurde
der auf die versicherte Person entfallende Beitragsanteil zur Pensionsversicherung mit dem BBG 2027-2028 (BGBl. I
Nr. 62/2026) ab 1. Jänner 2027 auf 17,4% der Beitragsgrundlage erhöht.“ Der Gesetzestext laut Ausschussbericht 815 d.B.
XXVIII. GP (https://www.parlament.gv.at/dokument/XXVIII/I/815/fname_1794029.pdf): „Im § 24 Abs. 6 wird der Ausdruck
‚9,36%‘ durch den Ausdruck ‚9,58%‘ und der Ausdruck ‚7,64%‘ durch den Ausdruck ‚7,82%‘ ersetzt.“ (innere
Anführungszeichen hier einfach gesetzt) und „§ 424. § 24 Abs. 6
in der Fassung des Bundesgesetzes BGBI. I Nr. xxx/2026 tritt mit 1. Jänner 2027 in Kraft.“ Der Nationalrat hat ihn laut
Parlamentsseite zu 1166/A am 10. 12. 2026 beschlossen (110. Sitzung); kundgemacht ist er am 11. 12. 2026 nicht (RIS,
§ 24 mit Stichtag 2. 1. 2027: noch 9,36 und 7,64 Prozent). Der Text des Beschlusses ist der des Ausschussberichts. Der
Abänderungsantrag 68/AAA wurde im Ausschuss am 2. 12. 2026 angenommen und ändert nur die Nummer der Schlussbestimmung
(§ 424 statt § 423, „redaktionelles Versehen“, Bericht 815 d.B.), nicht die Sätze; im Plenum verzeichnet die Parlamentsseite
zu 1166/A keinen Abänderungsantrag (das Plenarprotokoll ist nicht gelesen). Maßgeblich wird erst die Kundmachung.

**Modell:** Das Modell folgt dem Wortlaut im RIS: 9,36 Prozent selbst, 7,64 Prozent aus Mitteln der
Pensionsversicherung, zusammen 17,00 Prozent (`aufschub2027_luecke`, für jede Beitragsgrundlage
`aufschub2027_luecke_allgemein`: 0,4 Prozentpunkte weniger als der Eigenanteil nach Abs 2 Z 1). Die beschlossene
Fassung steht daneben (`pvPerson2027Beschluss`): Die Rechenregel der Erläuterungen gibt aus 17 Prozent genau 7,64 und 9,36
Prozent und aus 17,4 Prozent genau 7,82 und 9,58 Prozent (`entfall_materialien`); nach dem Beschluss ist die Lücke
geschlossen (`beschluss_schliesst_luecke`). Wird der Beschluss kundgemacht, ist `pvPerson2027` durch die beschlossene
Fassung zu ersetzen und die Spannung aufzulösen.

## Befunde

* **Bäuerinnen und Bauern tragen 6,8 plus 17 Prozent selbst (2026), 6,8 plus 17,4 Prozent (2027) (`saetze2026_summe`,
  `saetze2027_summe`):** Der Bund trägt 0,85 plus 5,8 Prozent (2026), 0,85 plus 5,4 Prozent (2027). Gesamt weiter 7,65 und 22,8
  Prozent. Der Eigenanteil in der Pensionsversicherung steigt 2027 um 0,4 Prozentpunkte (`eigenanteil_steigt`): bei 4 000
  Euro Beitragsgrundlage um 16 Euro im Monat.
* **Unter 18 Jahren die Hälfte (`kind_haelfte`):** Kinder, Enkel und Wahlkinder (§ 2 Abs 1 Z 2) unter 18 zahlen die Hälfte
  des Eigenanteils; der Bund zahlt in der Pensionsversicherung so viel mehr, dass insgesamt 22,8 Prozent erreicht werden
  (2026: 14,3 Prozent Bund, 2027: 14,1 Prozent).
* **Die Beiträge sind auf Cent zu runden (`teile_summe_gerundet`):** Mit kaufmännischer Rundung der Einzelbeträge
  (Annahme) weicht die Summe der Teile vom Ganzen höchstens um einen Cent ab.
* **Aufschub der Pension (`aufschub2026_haelfte`, `aufschub2027_hoeher`):** Bis 31. Dezember 2026 zahlt die
  Pensionsversicherung die Hälfte des Eigenanteils (8,5 Prozent, Lesart), ab 1. Jänner 2027 zahlt die Person 9,36 Prozent
  selbst und die Pensionsversicherung 7,64 Prozent. Die Eigenleistung steigt damit um 0,86 Prozentpunkte.
* **Für jeden Einheitswert zwischen 131,16 und 1 924,23 Euro im Monat (`eigenleistung2026_grenzen`):** Ohne Option zahlt
  ein Betriebsführer 2026 in der Kranken- und Pensionsversicherung zusammen (6,8 und 17 Prozent nach § 24 Abs 1 und 2;
  ohne den Zusatzbeitrag für Angehörige nach § 24b, der bis zu 274,89 Euro dazukommen kann) mindestens 131,16 Euro
  (aus der Mindestbeitragsgrundlage) und höchstens 1 924,23 Euro (aus der Höchstbeitragsgrundlage), und mit höherem
  Einheitswert nie weniger.
* **Die Anhebung 2027 kostet bis 8 085 Euro Beitragsgrundlage höchstens 32,34 Euro im Monat (`anhebung2027_allgemein`):**
  Für jede Beitragsgrundlage bis zur Höchstbeitragsgrundlage 2026; an dieser Grenze genau 32,34 Euro. Die
  Höchstbeitragsgrundlage 2027 (8 645 Euro, BGBl. II Nr. 386/2026) ist hier nicht eingesetzt; sie ist mindestens 8 260 Euro
  (`GSVG.Beitragsgrundlage.hbgMonat2027_mindestens`), und dort kostet die Anhebung 33,04 Euro. Der
  Mehrbetrag weicht für jede Beitragsgrundlage höchstens um einen Cent von 0,4 Prozent ab.
* **Aufschub bis 2026 und 2027, für jede Beitragsgrundlage (`aufschub2026_haelfte_allgemein`,
  `aufschub2027_luecke_allgemein`, `beschluss_schliesst_luecke`):** Bis 2026 ergeben die zwei Hälften den Eigenanteil
  bis auf einen Cent. Ab 2027 fehlen nach dem Wortlaut im RIS immer 0,4 Prozentpunkte (bis auf zwei Cent Rundung); nach
  dem Gesetzesbeschluss vom 10. Dezember 2026 (9,58 und 7,82 Prozent, nicht kundgemacht) nicht mehr, dafür zahlt die
  Person selbst 0,22 Prozentpunkte mehr (bei 4 000 Euro 8,80 Euro im Monat). Siehe `## Spannungen`.
* **Unfallversicherung: Betriebsbeitrag 1,9 Prozent der Beitragsgrundlage (`uv_beitrag`):** Zwischen 1 091,21 Euro
  (Mindest in der Unfallversicherung) und 8 085 Euro (Höchstbeitragsgrundlage) Beitragsgrundlage sind das 20,73 Euro bis
  153,62 Euro im Monat (2026). Der Zuschlag auf den Grundsteuermessbetrag beträgt das Dreifache (`zuschlag_dreifach`).
* **Bei Option gilt für den Betriebsbeitrag die Mindestgrundlage der Krankenversicherung (`uv_option_mindest`):** Der
  Wortlaut des § 30 Abs 1 verweist auf „die Mindestbeitragsgrundlage in der Krankenversicherung“ (551,10 Euro) und nicht auf
  die höhere der Unfallversicherung (2 050,52 Euro); Lesart: Der Verweis ist wörtlich genommen (Annahme 4). Die
  Sublit. bb, auf die verwiesen wird, nennt beide Beträge (Krankenversicherung: Betrag nach § 5 Abs 2 ASVG,
  Unfallversicherung: 1 549,35 Euro, 2026 durch Verordnung 2 050,52 Euro); die Beitragstabelle der SVS (Wegweiser, kein
  Beleg) führt bei Option für die Unfallversicherung 2 050,52 Euro. Wortlaut und Tabelle gehen auseinander (Issue #866);
  zur Fassungsgeschichte und zu den Materialien siehe `## Spannungen`.
* **Was die Lesart ausmacht (`uv_option_lesarten`, `uv_option_wortlaut_unter_ohne_option`):** Ab einer Grundlage von
  2 050,52 Euro ist die Frage ohne Folge, darunter kostet die zweite Lesart bis zu 28,49 Euro im Monat mehr. Nach dem
  Wortlaut hat, wer optiert und dessen Einkünfte samt Beiträgen abzüglich Gewinnabzug höchstens null sind, eine niedrigere
  endgültige Grundlage in der Unfallversicherung (2026: 551,10 Euro) als ohne Option bei jedem Einheitswert (mindestens
  1 091,21 Euro), sofern keine weiteren Beitragsgrundlagen mit höherer Mindestgrundlage (§ 23 Abs 10) dazukommen.

**Annahmen:** (1) Beträge in Cent, Sätze in Hundertstel Prozent (Basispunkten). (2) Die Beiträge werden je Teil kaufmännisch
auf Cent gerundet (Abs 5 sagt nur „zu runden“; die Art der Rundung steht nicht im Text, Annahme; das GSVG kennt keine
Rundungsregel, `GSVG.Beitrag` rundet ab). (3) Die Hälfte „aus Mitteln der Pensionsversicherung“ bei Aufschub bis 2026 ist
als Hälfte des Eigenanteils von 17 Prozent gelesen (Lesart). (4) § 30 Abs 1 Satz 1: Die Mindestbeitragsgrundlage bei
Option ist der Betrag der Krankenversicherung nach § 23 Abs 10 lit a erster Satz zweiter Halbsatz sublit bb, also der
Betrag nach § 5 Abs 2 ASVG (Lesart des Wortlauts; die SVS-Tabelle rechnet mit dem Betrag der Unfallversicherung
aus derselben Sublit., Wegweiser). (5) Der Messbetrag nach dem Grundsteuergesetz ist Eingabe.

## Nicht modelliert

* Beiträge der Weiterversicherten (§§ 27, 28), Beiträge in der Krankenversicherung für Pensionisten (§ 26), Zusatzbeitrag
  für Angehörige (§ 24b: 3,4 Prozent der Beitragsgrundlage, trägt die versicherte Person allein), Fälligkeit und Vorschreibung (§§ 31 ff.), Beitragsrückerstattung nach § 24d (läuft aus,
  Hauptfeststellung 2014/2015) und weitere Rückerstattungen.
* Weitere Beitragsgrundlagen neben dem Betrieb bei Option (§ 23 Abs 10: „die höhere der in Betracht kommenden
  Mindestbeitragsgrundlagen“).
* § 24 Abs 4 (Beitrag bei Fortführung nach dem Tod), § 30 Abs 2 (Schuldner), Abs 4 und 5 (Einhebung des Zuschlags,
  Vergütung 1,33 Prozent), Abs 6 (Beiträge ohne Betriebsbeitrag, Satzung) und Abs 7 (Selbstversicherung, mindestens 24,49
  Euro täglich 2026).
* Die Beitragssätze des Beitragsjahres für Beginn und Ende der Beitragspflicht (§ 32).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 30 BSVG (Sätze 2026 und ab 2027, Aufschub nach Abs 6 samt Gesetzesbeschluss vom 10. 12. 2026 und Materialien 592 d.B., 815 d.B. XXVIII. GP, Unfallversicherung, Zuschlag), VwGH Ra 2023/08/0141 | `saetze2026_summe`, `saetze2027_summe`, `eigenanteil_steigt`, `kind_haelfte`, `teile_summe_gerundet`, `aufschub2026_haelfte`, `aufschub2027_hoeher`, `aufschub2027_luecke`, `uv_beitrag`, `uv_option_mindest`, `zuschlag_dreifach`, `eigenleistung2026_grenzen`, `anhebung2027_allgemein`, `aufschub2026_haelfte_allgemein`, `aufschub2027_luecke_allgemein`, `entfall_materialien`, `beschluss_schliesst_luecke`

namespace AustrianLawLean.BSVG.Beitrag

open AustrianLawLean.ASVG

/-- Kaufmännisch gerundeter Beitrag in Cent aus einer Beitragsgrundlage und einem Satz in Basispunkten
    (§ 24 Abs 5: „auf Cent zu runden“; Art der Rundung Annahme). -/
def beitrag (bgl bp : Nat) : Nat := (bgl * bp + 5000) / 10000

/-- § 24 Abs 1: Krankenversicherung gesamt 7,65 %. -/
def kvGesamt : Nat := 765
/-- § 24 Abs 1 Z 1: Eigenleistung der Pflichtversicherten in der Krankenversicherung 6,8 %. -/
def kvSelbst : Nat := 680
/-- § 24 Abs 1 Z 2: Leistung des Bundes in der Krankenversicherung 0,85 %. -/
def kvBund : Nat := 85
/-- § 24 Abs 2: Pensionsversicherung gesamt 22,8 %. -/
def pvGesamt : Nat := 2280
/-- § 24 Abs 2 Z 1 bis 31. Dezember 2026: Eigenleistung in der Pensionsversicherung 17 % (ab 1. Jänner 2015). -/
def pvSelbst2026 : Nat := 1700
/-- § 24 Abs 2 Z 2 bis 31. Dezember 2026: Leistung des Bundes in der Pensionsversicherung 5,8 %. -/
def pvBund2026 : Nat := 580
/-- § 24 Abs 2 Z 1 ab 1. Jänner 2027: Eigenleistung in der Pensionsversicherung 17,4 %. -/
def pvSelbst2027 : Nat := 1740
/-- § 24 Abs 2 Z 2 ab 1. Jänner 2027: Leistung des Bundes in der Pensionsversicherung 5,4 %. -/
def pvBund2027 : Nat := 540

/-- Beiträge der Versicherten (Eigenleistung) in Cent: Krankenversicherung und Pensionsversicherung aus der
    Beitragsgrundlage `bgl`; `pvSelbst` ist der Satz der Pensionsversicherung des Jahres. -/
def selbst (pvSelbst bgl : Nat) : Nat := beitrag bgl kvSelbst + beitrag bgl pvSelbst

/-- Beiträge der Pflichtversicherten nach § 2 Abs 1 Z 2 unter 18 Jahren (§ 24 Abs 3): halbe Eigenleistung in der
    Krankenversicherung (3,4 %) und in der Pensionsversicherung (die Hälfte des Satzes `pvSelbst`). -/
def selbstKind (pvSelbst bgl : Nat) : Nat := beitrag bgl (kvSelbst / 2) + beitrag bgl (pvSelbst / 2)

/-- Der Satz des Bundes in der Pensionsversicherung für ein Kind unter 18 (§ 24 Abs 3 letzter Satz): so viel, dass
    insgesamt 22,8 % erreicht werden. -/
def pvBundKind (pvSelbst : Nat) : Nat := pvGesamt - pvSelbst / 2

/-- Eigenleistung und Teil aus Mitteln der Pensionsversicherung in Cent (§ 24 Abs 6). -/
structure PvTeil where
  /-- Zahlt die Person selbst. -/
  selbst : Nat
  /-- Zahlt die Pensionsversicherung für die Person. -/
  ausMitteln : Nat
  deriving DecidableEq, Repr

/-- § 24 Abs 6 BSVG bis 31. Dezember 2026: Bei aufgeschobener Alterspension (`aufschub`) trägt die Pensionsversicherung die
    Hälfte des Eigenanteils von 17 % (8,5 %, Lesart), die Person die andere Hälfte; sonst zahlt die Person 17 %. -/
def pvPerson2026 (aufschub : Bool) (bgl : Nat) : PvTeil :=
  if aufschub then ⟨beitrag bgl 850, beitrag bgl 850⟩ else ⟨beitrag bgl pvSelbst2026, 0⟩

/-- § 24 Abs 6 BSVG ab 1. Jänner 2027: Bei Aufschub oder Erwerbstätigkeit neben der eigenen Pension ab dem
    Monatsersten nach dem Regelpensionsalter (`abs6`) zahlt die Person 9,36 % und die Pensionsversicherung 7,64 %;
    sonst die Person 17,4 %. -/
def pvPerson2027 (abs6 : Bool) (bgl : Nat) : PvTeil :=
  if abs6 then ⟨beitrag bgl 936, beitrag bgl 764⟩ else ⟨beitrag bgl pvSelbst2027, 0⟩

/-- Betriebsbeitrag zur Unfallversicherung (§ 30 Abs 1): 1,9 % der Beitragsgrundlage, auf Cent gerundet. -/
def uvBeitrag (bgl : Nat) : Nat := beitrag bgl 190

/-- Die Beitragsgrundlage der Unfallversicherung (§ 30 Abs 1 Satz 1) aus dem Einheitswert `ew` (Euro) ohne Option:
    wie in der Pensionsversicherung, aber mit der Mindestgrundlage der Unfallversicherung (`mindestUv`, § 23 Abs 10
    lit a sublit ab) und höchstens `hoechst`. -/
def uvBgl (hs : Beitragsgrundlage.Hundertsaetze) (ew mindestUv hoechst : Nat) : Nat :=
  Beitragsgrundlage.bgl hs ew mindestUv hoechst

/-- Die Mindestbeitragsgrundlage der Unfallversicherung bei Option (§ 30 Abs 1 Satz 1: die der Krankenversicherung
    nach § 23 Abs 10 lit a erster Satz zweiter Halbsatz, also der Betrag nach § 5 Abs 2 ASVG; Lesart des Wortlauts). -/
def uvMindestOption : Nat := Beitragsgrundlage.mindestKvPv2026

/-- Zweite Lesart zu § 30 Abs 1 Satz 1 (Issue #866, nicht der Wortlaut): Bei Option gilt der Betrag, den § 23 Abs 10
    lit a sublit bb selbst für die Unfallversicherung nennt (2026: 2 050,52 Euro). Siehe `## Spannungen`. -/
def uvMindestOptionUvBetrag : Nat := Beitragsgrundlage.mindestOptionUv2026

/-- Der Zuschlag nach § 30 Abs 3 in Cent: 300 % des Grundsteuermessbetrags (Cent). -/
def zuschlag (messbetrag : Nat) : Nat := messbetrag * 3

/-- Befund: Die Teile ergeben die Gesamtsätze 2026 (Eigenanteil 6,8 plus 17 Prozent, Bund 0,85 plus 5,8 Prozent). -/
theorem saetze2026_summe :
    kvSelbst + kvBund = kvGesamt ∧ pvSelbst2026 + pvBund2026 = pvGesamt := by
  decide

/-- Befund: Die Teile ergeben die Gesamtsätze 2027 (Eigenanteil 6,8 plus 17,4 Prozent, Bund 0,85 plus 5,4 Prozent). -/
theorem saetze2027_summe :
    kvSelbst + kvBund = kvGesamt ∧ pvSelbst2027 + pvBund2027 = pvGesamt := by
  decide

/-- Befund: Der Eigenanteil in der Pensionsversicherung steigt 2027 um 0,4 Prozentpunkte; bei 4 000 Euro
    Beitragsgrundlage zahlt ein Bauer 16 Euro im Monat mehr (696,00 statt 680,00 Euro). -/
theorem eigenanteil_steigt :
    pvSelbst2026 < pvSelbst2027 ∧ beitrag 400000 pvSelbst2026 = 68000 ∧ beitrag 400000 pvSelbst2027 = 69600 ∧
    selbst pvSelbst2027 400000 - selbst pvSelbst2026 400000 = 1600 := by
  decide

/-- Befund: Unter 18 Jahren gilt die Hälfte des Eigenanteils; mit dem erhöhten Anteil des Bundes ergeben sich weiter
    22,8 % (2026: 14,3 % Bund, 2027: 14,1 % Bund). -/
theorem kind_haelfte :
    pvSelbst2026 / 2 + pvBundKind pvSelbst2026 = pvGesamt ∧ pvSelbst2027 / 2 + pvBundKind pvSelbst2027 = pvGesamt ∧
    pvBundKind pvSelbst2026 = 1430 ∧ pvBundKind pvSelbst2027 = 1410 ∧
    selbstKind pvSelbst2026 400000 * 2 = selbst pvSelbst2026 400000 := by
  decide

/-- Befund: Die auf Cent gerundeten Teile weichen vom gerundeten Ganzen höchstens um einen Cent ab (Krankenversicherung
    und Pensionsversicherung 2026). -/
theorem teile_summe_gerundet (bgl : Nat) :
    beitrag bgl kvGesamt ≤ beitrag bgl kvSelbst + beitrag bgl kvBund + 1 ∧
    beitrag bgl kvSelbst + beitrag bgl kvBund ≤ beitrag bgl kvGesamt + 1 ∧
    beitrag bgl pvGesamt ≤ beitrag bgl pvSelbst2026 + beitrag bgl pvBund2026 + 1 ∧
    beitrag bgl pvSelbst2026 + beitrag bgl pvBund2026 ≤ beitrag bgl pvGesamt + 1 := by
  simp only [beitrag, kvGesamt, kvSelbst, kvBund, pvGesamt, pvSelbst2026, pvBund2026]
  omega

/-- Befund: Bis 31. Dezember 2026 zahlt die Pensionsversicherung bei Aufschub die Hälfte des Eigenanteils: bei 4 000
    Euro je 340 Euro (8,5 %), zusammen 680 Euro (17 %); ohne Aufschub 680 Euro selbst. -/
theorem aufschub2026_haelfte :
    pvPerson2026 true 400000 = ⟨34000, 34000⟩ ∧ pvPerson2026 false 400000 = ⟨68000, 0⟩ := by
  decide

/-- Befund: Ab 1. Jänner 2027 zahlt die Person im Aufschubfall 9,36 % selbst (374,40 Euro bei 4 000 Euro), mehr als
    bis 2026 (340,00 Euro); die Pensionsversicherung 7,64 % (305,60 Euro). -/
theorem aufschub2027_hoeher :
    pvPerson2027 true 400000 = ⟨37440, 30560⟩ ∧ (pvPerson2026 true 400000).selbst < (pvPerson2027 true 400000).selbst := by
  decide

/-- Befund (Spannung): Die zwei Teile des § 24 Abs 6 ab 2027 zählen 17,00 Prozent, der Eigenanteil nach Abs 2 Z 1 ist
    17,4 Prozent: eine Lücke von 0,4 Prozentpunkten (anders als im GSVG, wo 10,18 plus 8,32 Prozent genau 18,5 Prozent
    ergeben). -/
theorem aufschub2027_luecke :
    936 + 764 = 1700 ∧ pvSelbst2027 - (936 + 764) = 40 ∧ 1018 + 832 = 1850 := by
  decide

/-- Befund: Der Betriebsbeitrag zur Unfallversicherung ist 1,9 % der Beitragsgrundlage: aus der Mindestgrundlage der
    Unfallversicherung (1 091,21 Euro) 20,73 Euro, aus der Höchstbeitragsgrundlage (8 085 Euro) 153,62 Euro im Monat (2026). -/
theorem uv_beitrag :
    uvBeitrag Beitragsgrundlage.mindestUv2026 = 2073 ∧ uvBeitrag GSVG.Beitragsgrundlage.hbgMonat2026 = 15362 := by
  decide

/-- Befund: Bei Option gilt für den Betriebsbeitrag die Mindestgrundlage der Krankenversicherung (551,10 Euro), nicht
    die höhere der Unfallversicherung bei Option (2 050,52 Euro; Lesart des Wortlauts von § 30 Abs 1). -/
theorem uv_option_mindest : uvMindestOption = 55110 ∧ uvMindestOption < Beitragsgrundlage.mindestOptionUv2026 := by
  decide

/-- Befund: Der Zuschlag ist das Dreifache des Messbetrags (300 %); er ist nie kleiner als der Messbetrag. -/
theorem zuschlag_dreifach (m : Nat) : zuschlag m = 3 * m ∧ m ≤ zuschlag m := by
  simp only [zuschlag]
  omega

/-- Beispiel (Nicht-Leerheit): Ein Bauer mit Einheitswert 10 000 Euro (Versicherungswert 2 739,13 Euro): Eigenleistung
    2026 Krankenversicherung 186,26 Euro, Pensionsversicherung 465,65 Euro, Unfallversicherung (Betriebsbeitrag) 52,04
    Euro. -/
example :
    beitrag (Beitragsgrundlage.versicherungswert Beitragsgrundlage.hundertsaetze2026 10000) kvSelbst = 18626 ∧
    beitrag (Beitragsgrundlage.versicherungswert Beitragsgrundlage.hundertsaetze2026 10000) pvSelbst2026 = 46565 ∧
    uvBeitrag (Beitragsgrundlage.versicherungswert Beitragsgrundlage.hundertsaetze2026 10000) = 5204 := by
  decide

/-! ## Für jede Beitragsgrundlage

Die Sätze oben rechnen bei 4 000 Euro. Die folgenden gelten für jede Beitragsgrundlage oder jeden Einheitswert. -/

/-- Der Beitrag steigt nie, wenn die Beitragsgrundlage sinkt (für jeden Satz). -/
theorem beitrag_monoton (a b bp : Nat) (h : a ≤ b) : beitrag a bp ≤ beitrag b bp :=
  Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_right bp h) 5000)

/-- § 30 Abs 1 Satz 1, beide Lesarten, für die endgültige Grundlage bei Option (Beträge 2026, ohne weitere
    Beitragsgrundlagen), bei beliebigen Einkünften: Die Grundlage nach dem Betrag der
    Unfallversicherung ist nie niedriger als jene nach dem Wortlaut; gleich sind sie genau dann, wenn die Grundlage nach dem
    Wortlaut mindestens 2 050,52 Euro beträgt; der Beitrag (1,9 Prozent) unterscheidet sich um höchstens 28,49 Euro. -/
theorem uv_option_lesarten (j : GSVG.Beitragsgrundlage.Jahr) :
    let w := Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026 j
    let u := Beitragsgrundlage.bglOption uvMindestOptionUvBetrag GSVG.Beitragsgrundlage.hbgMonat2026 j
    w ≤ u ∧ (w = u ↔ 205052 ≤ w) ∧ uvBeitrag u ≤ uvBeitrag w + 2849 := by
  have a : uvMindestOption = 55110 := by decide
  have b : uvMindestOptionUvBetrag = 205052 := by decide
  have hb : GSVG.Beitragsgrundlage.hbgMonat2026 = 808500 := by decide
  intro w u
  have hw : 55110 ≤ w ∧ (w ≤ u ∧ (w = u ↔ 205052 ≤ w) ∧ (u = 205052 ∨ u = w)) := by
    simp only [w, u, a, b, hb, Beitragsgrundlage.bglOption, GSVG.Beitragsgrundlage.endgueltig,
      GSVG.Beitragsgrundlage.klemme]
    omega
  refine ⟨hw.2.1, hw.2.2.1, ?_⟩
  rcases hw.2.2.2 with h | h
  · have m := beitrag_monoton 55110 w 190 hw.1
    have e1 : beitrag 55110 190 = 1047 := by decide
    have e2 : beitrag 205052 190 = 3896 := by decide
    simp only [uvBeitrag, h]
    omega
  · rw [h]
    omega

/-- Beispiele zu `uv_option_lesarten`: bei Verlust 10,47 gegen 38,96 Euro Beitrag; bei 36 000 Euro Einkünften in zwölf
    Monaten (3 000 Euro je Monat) sind beide Grundlagen gleich. -/
example :
    uvBeitrag (Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026
      { einkuenfte := -500000, monate := 12, beitraege := 0 }) = 1047 ∧
    uvBeitrag (Beitragsgrundlage.bglOption uvMindestOptionUvBetrag GSVG.Beitragsgrundlage.hbgMonat2026
      { einkuenfte := -500000, monate := 12, beitraege := 0 }) = 3896 ∧
    Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := 3600000, monate := 12, beitraege := 0 } =
      Beitragsgrundlage.bglOption uvMindestOptionUvBetrag GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := 3600000, monate := 12, beitraege := 0 } := by
  decide

/-- Grenzfall zu `uv_option_lesarten`: Bei 2 050,52 Euro je Monat sind beide Grundlagen gleich, bei einem Cent weniger
    nicht. -/
example :
    Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := 205052, monate := 1, beitraege := 0 } =
      Beitragsgrundlage.bglOption uvMindestOptionUvBetrag GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := 205052, monate := 1, beitraege := 0 } ∧
    Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := 205051, monate := 1, beitraege := 0 } ≠
      Beitragsgrundlage.bglOption uvMindestOptionUvBetrag GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := 205051, monate := 1, beitraege := 0 } := by
  decide

/-- § 30 Abs 1 nach dem Wortlaut (2026): Ergeben die Einkünfte samt Beiträgen abzüglich Gewinnabzug höchstens null, so liegt die
    Grundlage bei Option unter der Grundlage ohne Option, bei jedem Einheitswert. -/
theorem uv_option_wortlaut_unter_ohne_option (ew : Nat) (j : GSVG.Beitragsgrundlage.Jahr)
    (h : j.einkuenfte + j.beitraege - j.gewinnAbzug ≤ 0) :
    Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026 j <
      uvBgl Beitragsgrundlage.hundertsaetze2026 ew Beitragsgrundlage.mindestUv2026 GSVG.Beitragsgrundlage.hbgMonat2026 := by
  have a : uvMindestOption = 55110 := by decide
  have m : Beitragsgrundlage.mindestUv2026 = 109121 := by decide
  have hb : GSVG.Beitragsgrundlage.hbgMonat2026 = 808500 := by decide
  have q : (j.einkuenfte + j.beitraege - j.gewinnAbzug) / (j.monate : Int) ≤ 0 := by
    rcases Nat.eq_zero_or_pos j.monate with z | z
    · simp [z]
    · exact Int.le_of_lt_add_one (Int.ediv_lt_of_lt_mul (by omega) (by omega))
  have o := (Beitragsgrundlage.bgl_zwischen Beitragsgrundlage.hundertsaetze2026 ew 109121 808500 (by omega)).1
  simp only [uvBgl, a, m, hb, Beitragsgrundlage.bglOption, GSVG.Beitragsgrundlage.endgueltig,
    GSVG.Beitragsgrundlage.klemme]
  omega

/-- Beispiel: Einheitswert 2 000 Euro, Verlust: 551,10 Euro mit Option, 1 091,21 Euro ohne. -/
example :
    Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := -500000, monate := 12, beitraege := 0 } <
      uvBgl Beitragsgrundlage.hundertsaetze2026 2000 Beitragsgrundlage.mindestUv2026 GSVG.Beitragsgrundlage.hbgMonat2026 :=
  uv_option_wortlaut_unter_ohne_option 2000 _ (by decide)

/-- Grenzfall (Einheitswert 2 000 Euro): ‚höchstens null‘ ist nur hinreichend. Bei 1 091,20 Euro je Monat liegt die Grundlage mit
    Option noch unter jener ohne Option, bei 1 091,21 Euro nicht mehr. -/
example :
    Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := 109120, monate := 1, beitraege := 0 } <
      uvBgl Beitragsgrundlage.hundertsaetze2026 2000 Beitragsgrundlage.mindestUv2026 GSVG.Beitragsgrundlage.hbgMonat2026 ∧
    ¬ Beitragsgrundlage.bglOption uvMindestOption GSVG.Beitragsgrundlage.hbgMonat2026
        { einkuenfte := 109121, monate := 1, beitraege := 0 } <
      uvBgl Beitragsgrundlage.hundertsaetze2026 2000 Beitragsgrundlage.mindestUv2026 GSVG.Beitragsgrundlage.hbgMonat2026 := by
  decide

/-- Befund (für jeden Einheitswert, ohne Option): Ein Betriebsführer zahlt 2026 in der Kranken- und
    Pensionsversicherung zusammen (Beiträge nach § 24 Abs 1 und 2, 6,8 und 17 Prozent; ohne den Zusatzbeitrag für
    Angehörige nach § 24b, nicht modelliert) mindestens 131,16 Euro und höchstens 1 924,23 Euro im Monat, aus
    der Mindest- und der Höchstbeitragsgrundlage (551,10 und 8 085 Euro); mit höherem Einheitswert nie weniger. -/
theorem eigenleistung2026_grenzen (ew : Nat) :
    let b := fun e => Beitragsgrundlage.bgl Beitragsgrundlage.hundertsaetze2026 e Beitragsgrundlage.mindestKvPv2026
      GSVG.Beitragsgrundlage.hbgMonat2026
    13116 ≤ selbst pvSelbst2026 (b ew) ∧ selbst pvSelbst2026 (b ew) ≤ 192423 ∧
    ∀ ew', ew ≤ ew' → selbst pvSelbst2026 (b ew) ≤ selbst pvSelbst2026 (b ew') := by
  intro b
  have hz := Beitragsgrundlage.bgl_zwischen Beitragsgrundlage.hundertsaetze2026 ew
    Beitragsgrundlage.mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 (by decide)
  have u : selbst pvSelbst2026 Beitragsgrundlage.mindestKvPv2026 = 13116 := by decide
  have o : selbst pvSelbst2026 GSVG.Beitragsgrundlage.hbgMonat2026 = 192423 := by decide
  refine ⟨?_, ?_, ?_⟩
  · rw [← u]; simp only [selbst]
    exact Nat.add_le_add (beitrag_monoton _ _ _ hz.1) (beitrag_monoton _ _ _ hz.1)
  · rw [← o]; simp only [selbst]
    exact Nat.add_le_add (beitrag_monoton _ _ _ hz.2) (beitrag_monoton _ _ _ hz.2)
  · intro ew' h
    have m := Beitragsgrundlage.bgl_monoton Beitragsgrundlage.hundertsaetze2026 Beitragsgrundlage.mindestKvPv2026
      GSVG.Beitragsgrundlage.hbgMonat2026 ew ew' h
    simp only [selbst]
    exact Nat.add_le_add (beitrag_monoton _ _ _ m) (beitrag_monoton _ _ _ m)

/-- Befund: Die Anhebung des Eigenanteils in der Pensionsversicherung 2027 (17 auf 17,4 Prozent) kostet bei jeder
    Beitragsgrundlage bis zur Höchstbeitragsgrundlage 2026 (8 085 Euro) höchstens 32,34 Euro im Monat, an dieser genau so
    viel. Die Höchstbeitragsgrundlage 2027 (8 645 Euro seit BGBl. II Nr. 386/2026) ist hier nicht eingesetzt; sie ist mindestens 8 260 Euro
    (`GSVG.Beitragsgrundlage.hbgMonat2027_mindestens`); dort sind es 33,04 Euro. Für jede Beitragsgrundlage weicht der
    Mehrbetrag um höchstens einen Cent von 0,4 Prozent ab (Rundung). -/
theorem anhebung2027_allgemein (b : Nat) :
    (b ≤ GSVG.Beitragsgrundlage.hbgMonat2026 → beitrag b pvSelbst2027 - beitrag b pvSelbst2026 ≤ 3234) ∧
    beitrag GSVG.Beitragsgrundlage.hbgMonat2026 pvSelbst2027 -
      beitrag GSVG.Beitragsgrundlage.hbgMonat2026 pvSelbst2026 = 3234 ∧
    beitrag 826000 pvSelbst2027 - beitrag 826000 pvSelbst2026 = 3304 ∧
    beitrag b pvSelbst2026 + beitrag b 40 ≤ beitrag b pvSelbst2027 + 1 ∧
    beitrag b pvSelbst2027 ≤ beitrag b pvSelbst2026 + beitrag b 40 + 1 := by
  have hb : GSVG.Beitragsgrundlage.hbgMonat2026 = 808500 := by decide
  simp only [beitrag, pvSelbst2026, pvSelbst2027, hb, true_and]
  omega

/-- Befund (für jede Beitragsgrundlage): Bis 31. Dezember 2026 ergeben die zwei Hälften bei Aufschub (je 8,5 Prozent)
    zusammen den Eigenanteil von 17 Prozent, bis auf höchstens einen Cent Rundung. -/
theorem aufschub2026_haelfte_allgemein (b : Nat) :
    (pvPerson2026 true b).selbst = (pvPerson2026 true b).ausMitteln ∧
    (pvPerson2026 true b).selbst + (pvPerson2026 true b).ausMitteln ≤ (pvPerson2026 false b).selbst + 1 ∧
    (pvPerson2026 false b).selbst ≤ (pvPerson2026 true b).selbst + (pvPerson2026 true b).ausMitteln + 1 := by
  simp only [pvPerson2026, ↓reduceIte, Bool.false_eq_true, beitrag, pvSelbst2026, true_and]
  omega

/-- Befund (Spannung, für jede Beitragsgrundlage): Nach dem Wortlaut ab 1. Jänner 2027 decken die zwei Teile des
    Abs 6 (9,36 und 7,64 Prozent) zusammen mit 0,4 Prozent der Beitragsgrundlage gerade den Eigenanteil von 17,4 Prozent
    (bis auf zwei Cent Rundung): Es fehlen immer 0,4 Prozentpunkte. An der Höchstbeitragsgrundlage 2026 (8 085 Euro)
    bleiben 32,34 Euro im Monat ungedeckt. -/
theorem aufschub2027_luecke_allgemein (b : Nat) :
    (pvPerson2027 true b).selbst + (pvPerson2027 true b).ausMitteln + beitrag b 40 ≤ (pvPerson2027 false b).selbst + 2 ∧
    (pvPerson2027 false b).selbst ≤ (pvPerson2027 true b).selbst + (pvPerson2027 true b).ausMitteln + beitrag b 40 + 2 ∧
    (pvPerson2027 false GSVG.Beitragsgrundlage.hbgMonat2026).selbst -
      ((pvPerson2027 true GSVG.Beitragsgrundlage.hbgMonat2026).selbst +
        (pvPerson2027 true GSVG.Beitragsgrundlage.hbgMonat2026).ausMitteln) = 3234 := by
  refine ⟨?_, ?_, by decide⟩ <;>
  · simp only [pvPerson2027, ↓reduceIte, Bool.false_eq_true, beitrag, pvSelbst2027]
    omega

/-! ## Gesetzesbeschluss vom 10. Dezember 2026 zu § 24 Abs 6 (noch nicht kundgemacht)

Die Erläuterungen zur Regierungsvorlage 592 d.B. XXVIII. GP rechnen die Sätze des Abs 6 so: Der Beitragsteil der
Versicherten im ASVG (10,25 Prozent) ist 44,956 Prozent des Gesamtsatzes (22,8 Prozent); um genau diesen Anteil wird der
Eigenanteil der Selbständigen vermindert, „gerundet auf 2 Nachkommastellen“. Die Tabelle dort setzt für das BSVG 17 Prozent
an. Der Gesetzesbeschluss des Nationalrates vom 10. Dezember 2026 (815 d.B. XXVIII. GP) rechnet dasselbe mit 17,4
Prozent: 9,58 und 7,82 Prozent. -/

/-- Der Entfall nach den Erläuterungen zu 592 d.B. XXVIII. GP: 44,956 Prozent eines Satzes `r` (Basispunkte), „gerundet
    auf 2 Nachkommastellen“ (kaufmännisch, Annahme; die Erläuterungen nennen die Rundungsart nicht). -/
def entfall (r : Nat) : Nat := (r * 44956 + 50000) / 100000

/-- Befund (Materialien): Die Rechenregel der Erläuterungen gibt genau die Sätze ihrer Tabelle: GSVG 18,5 Prozent zu
    8,32 und 10,18, BSVG 17 Prozent zu 7,64 und 9,36, FSVG 20 Prozent zu 8,99 und 11,01 Prozent. Mit dem Eigenanteil von
    17,4 Prozent ab 2027 gibt sie 7,82 und 9,58 Prozent, die Sätze des Gesetzesbeschlusses vom 10. Dezember 2026. -/
theorem entfall_materialien :
    entfall 1850 = 832 ∧ 1850 - entfall 1850 = 1018 ∧
    entfall 1700 = 764 ∧ 1700 - entfall 1700 = 936 ∧
    entfall 2000 = 899 ∧ 2000 - entfall 2000 = 1101 ∧
    entfall pvSelbst2027 = 782 ∧ pvSelbst2027 - entfall pvSelbst2027 = 958 := by
  decide

/-- Beispiel (Review PR #850, hält die Konstante 44,956 Prozent der Erläuterungen am Rand der Rundung fest; die Sätze sind
    fiktiv): Bei 11,20 Prozent ergeben 44,956 Prozent rund 5,0351 und damit kaufmännisch 5,04 Prozent (mit 44,955 Prozent
    5,03); bei 11,40 Prozent ergeben 44,956 Prozent rund 5,1250 und damit 5,12 Prozent (mit 44,957 Prozent 5,13). -/
example : entfall 1120 = 504 ∧ 1120 - entfall 1120 = 616 ∧ entfall 1140 = 512 ∧ 1140 - entfall 1140 = 628 := by
  decide

/-- § 24 Abs 6 BSVG in der Fassung des Gesetzesbeschlusses des Nationalrates vom 10. Dezember 2026 (815 d.B.
    XXVIII. GP, In-Kraft-Treten 1. Jänner 2027 nach dem beschlossenen § 424; am 11. Dezember 2026 nicht kundgemacht, im
    RIS steht noch 9,36 und 7,64 Prozent): Bei Aufschub oder Erwerbstätigkeit neben der Pension zahlt die Person 9,58
    Prozent und die Pensionsversicherung 7,82 Prozent; sonst die Person 17,4 Prozent. -/
def pvPerson2027Beschluss (abs6 : Bool) (bgl : Nat) : PvTeil :=
  if abs6 then ⟨beitrag bgl 958, beitrag bgl 782⟩ else ⟨beitrag bgl pvSelbst2027, 0⟩

/-- Befund (für jede Beitragsgrundlage): Nach dem Gesetzesbeschluss decken die zwei Teile den Eigenanteil von 17,4
    Prozent (bis auf einen Cent Rundung); die Lücke von 0,4 Prozentpunkten (`aufschub2027_luecke_allgemein`) ist
    geschlossen. Die Person zahlt dafür selbst mehr als nach dem Wortlaut im RIS (9,58 statt 9,36 Prozent), nie
    weniger. -/
theorem beschluss_schliesst_luecke (b : Nat) :
    (pvPerson2027Beschluss true b).selbst + (pvPerson2027Beschluss true b).ausMitteln ≤
      (pvPerson2027Beschluss false b).selbst + 1 ∧
    (pvPerson2027Beschluss false b).selbst ≤
      (pvPerson2027Beschluss true b).selbst + (pvPerson2027Beschluss true b).ausMitteln + 1 ∧
    (pvPerson2027 true b).selbst ≤ (pvPerson2027Beschluss true b).selbst := by
  simp only [pvPerson2027Beschluss, pvPerson2027, ↓reduceIte, Bool.false_eq_true, beitrag, pvSelbst2027]
  omega

/-- Beispiel (Nicht-Leerheit, beide Ausgänge): Bei 4 000 Euro Beitragsgrundlage zahlt die Person nach dem
    Gesetzesbeschluss 383,20 Euro selbst und die Pensionsversicherung 312,80 Euro, zusammen 696,00 Euro wie der volle
    Eigenanteil; nach dem Wortlaut im RIS 374,40 Euro selbst (8,80 Euro weniger). An der Höchstbeitragsgrundlage 2026
    (8 085 Euro) decken die Teile nach dem Beschluss den vollen Eigenanteil von 1 406,79 Euro genau. -/
example :
    pvPerson2027Beschluss true 400000 = ⟨38320, 31280⟩ ∧ pvPerson2027Beschluss false 400000 = ⟨69600, 0⟩ ∧
    (pvPerson2027Beschluss true 400000).selbst - (pvPerson2027 true 400000).selbst = 880 ∧
    pvPerson2027Beschluss true 808500 = ⟨77454, 63225⟩ ∧ 77454 + 63225 = beitrag 808500 pvSelbst2027 := by
  decide

/-- Beispiele (die allgemeinen Sätze bei 4 000 Euro Beitragsgrundlage): Die Anhebung 2027 kostet 16 Euro im Monat
    (`anhebung2027_allgemein`); bei Aufschub zahlt die Person 2026 340 Euro und die Pensionsversicherung 340 Euro
    (`aufschub2026_haelfte_allgemein`); 2027 nach dem Wortlaut im RIS 374,40 und 305,60 Euro, 16 Euro weniger als der volle
    Eigenanteil von 696 Euro (`aufschub2027_luecke_allgemein`); nach dem Gesetzesbeschluss decken die Teile den Eigenanteil
    (`beschluss_schliesst_luecke`). -/
example :
    beitrag 400000 pvSelbst2027 - beitrag 400000 pvSelbst2026 ≤ 3234 ∧
    beitrag 400000 pvSelbst2027 - beitrag 400000 pvSelbst2026 = 1600 ∧
    (pvPerson2026 true 400000).selbst + (pvPerson2026 true 400000).ausMitteln ≤ (pvPerson2026 false 400000).selbst + 1 ∧
    (pvPerson2026 true 400000) = ⟨34000, 34000⟩ ∧
    (pvPerson2027 true 400000).selbst + (pvPerson2027 true 400000).ausMitteln + beitrag 400000 40 ≤
      (pvPerson2027 false 400000).selbst + 2 ∧
    (pvPerson2027 true 400000) = ⟨37440, 30560⟩ ∧ (pvPerson2027 false 400000).selbst = 69600 ∧
    (pvPerson2027Beschluss true 400000).selbst + (pvPerson2027Beschluss true 400000).ausMitteln ≤
      (pvPerson2027Beschluss false 400000).selbst + 1 :=
  ⟨(anhebung2027_allgemein 400000).1 (by decide), by decide, (aufschub2026_haelfte_allgemein 400000).2.1, by decide,
    (aufschub2027_luecke_allgemein 400000).1, by decide, by decide, (beschluss_schliesst_luecke 400000).1⟩

end AustrianLawLean.BSVG.Beitrag
