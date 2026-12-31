import AustrianLawLean.GSVG.Beitragsgrundlage

/-!
# Pflichtversicherung und Beitragsgrundlage der Bäuerinnen und Bauern (§§ 2, 23 BSVG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 2 (`NOR40264412`), § 23 (`NOR40225019`);
Verordnung BGBl. II Nr. 263/2025, Art. 1 § 5 (`NOR40272992`) und § 6 (`NOR40272993`). Die Fassungen von § 2 und
§ 23 ab 1. Jänner 2027 lauten im RIS gleich (Abfrage mit Stichtag 1. Jänner 2027); die Beitragssätze ab 2027 stehen in
`BSVG.Beitrag`. Die Höchstbeitragsgrundlage kommt aus dem GSVG (`GSVG.Beitragsgrundlage`).

Zitate:
* **§ 2 Abs 1 Z 1 Satz 1 BSVG:** „Personen, die auf ihre Rechnung und Gefahr einen land(forst)wirtschaftlichen
  Betrieb im Sinne der Bestimmungen des Landarbeitsgesetzes 2021, BGBl. I Nr. 78/2021, führen oder auf deren
  Rechnung und Gefahr ein solcher Betrieb geführt wird.“
* **§ 23 Abs 1 Z 1 BSVG:** „Grundlage für die Bemessung der Beiträge in der Kranken- und Pensionsversicherung ist
  für die gemäß § 2 Abs. 1 Z 1 und 1a Pflichtversicherten nach Maßgabe der folgenden Bestimmungen 1. bei einem
  land(forst)wirtschaftlichen Betrieb, für den ein Einheitswert des land(forst)wirtschaftlichen Vermögens gemäß den
  §§ 29 bis 50 BewG 1955 festgestellt wird, der Versicherungswert nach Abs. 2,“
* **§ 23 Abs 1a Satz 1 BSVG (Beitragsgrundlagenoption):** „Wird bei einem land(forst)wirtschaftlichen Betrieb ein
  Einheitswert des land(forst)wirtschaftlichen Vermögens nach den §§ 29 bis 50 BewG 1955 festgestellt, so kann der
  Betriebsführer (§ 2 Abs. 1 Z 1) beantragen, dass an Stelle des Versicherungswertes (Abs. 2) als
  Beitragsgrundlage die im Einkommensteuerbescheid ausgewiesenen Einkünfte heranzuziehen sind
  (Beitragsgrundlagenoption).“ Satz 2: „Der Antrag ist bis zum 30. April des dem Beitragsjahr folgenden Jahres zu
  stellen, ab dem die Beitragsgrundlagenoption wirksam werden soll.“
* **§ 23 Abs 2 BSVG:** „Der Versicherungswert ist ein Hundertsatz des Einheitswertes des land(forst)wirtschaftlichen
  Betriebes. Hiebei ist von dem zuletzt im Sinne des § 25 des Bewertungsgesetzes festgestellten Einheitswert des
  land(forst)wirtschaftlichen Betriebes auszugehen. Der Versicherungswert ist jeweils zum 1. Jänner eines jeden
  Kalenderjahres neu festzustellen und auf Cent zu runden. Der Hundertsatz (Anm. 1) beträgt: 1. bei Einheitswerten
  bis zu 5 000 € 13,34110; 2. für je weitere 100 € Einheitswert bei Einheitswerten von 5 100 € bis 8 700 € 14,82346
  von 8 800 € bis 10 900 € 12,04405 von 11 000 € bis 14 500 € 8,33822 von 14 600 € bis 21 800 € 6,76321 von
  21 900 € bis 29 000 € 5,00291 von 29 100 € bis 36 300 € 3,70588 von 36 400 € bis 43 600 € 2,77940 ab 43 700 €
  2,13087. Diese Hundertsätze sind mit Wirksamkeit ab 1. Jänner eines jeden Jahres, mit Ausnahme der Jahre 2000 und
  2001, unter Bedachtnahme auf § 47 mit der jeweiligen Aufwertungszahl (§ 45) mit der Maßgabe zu vervielfachen,
  daß die sich ergebenden Hundertsätze auf fünf Dezimalstellen zu runden sind.“
* **§ 23 Abs 3 BSVG (Auszug):** „Bei Bildung des Versicherungswertes gemäß Abs. 2 sind in den nachstehenden
  Fällen unter Berücksichtigung des § 23c folgende Werte als Einheitswerte zugrunde zu legen: a) wenn der
  Pflichtversicherte mehrere land(forst)wirtschaftliche Betriebe führt, die Summe der Einheitswerte aller Betriebe;
  b) wenn der Pflichtversicherte Miteigentümer eines auf gemeinsame Rechnung und Gefahr geführten
  land(forst)wirtschaftlichen Betriebes ist, der im Verhältnis seines Eigentumsanteiles geteilte Einheitswert;“ und:
  „Eine Teilung des Einheitswertes gemäß lit. b und e findet jedoch nicht statt, wenn Ehegatten ein und denselben
  land(forst)land(forst)wirtschaftlichen Betrieb auf gemeinsame Rechnung und Gefahr führen.“ Und: „Die sich gemäß
  lit. a bis f ergebenden Einheitswerte (Summe der Einheitswerte) sind auf volle hundert Euro abzurunden.“
* **§ 23 Abs 4 Satz 1 BSVG:** „Kann ein Versicherungswert im Sinne des Abs. 2 – gegebenenfalls unter Anwendung des
  § 20 Abs. 5 – nicht ermittelt werden oder handelt es sich um Personen nach § 2 Abs. 1 Z 1a oder ist eine
  Beitragsgrundlagenoption gemäß Abs. 1a oder eine Antragstellung nach Abs. 1b erfolgt, so sind für die Ermittlung
  der Beitragsgrundlage die im jeweiligen Kalenderjahr auf einen Kalendermonat im Durchschnitt entfallenden
  Einkünfte aus einer Erwerbstätigkeit, die die Pflichtversicherung nach diesem Bundesgesetz begründet,
  heranzuziehen; als Einkünfte gelten die Einkünfte im Sinne des Einkommensteuergesetzes 1988.“ Z 1 und 2: „1.
  zuzüglich der vom Versicherungsträger im Beitragsjahr im Durchschnitt der Monate der Erwerbstätigkeit
  vorgeschriebenen Beiträge zur Kranken- und Pensionsversicherung nach diesem oder einem anderen Bundesgesetz;
  letztere nur so weit sie als Betriebsausgaben im Sinne des § 4 Abs. 4 Z 1 lit. a EStG 1988 gelten; 2. vermindert um
  die auf Veräußerungsgewinne nach den Vorschriften des EStG 1988 entfallenden Beträge im Durchschnitt der Monate
  der Erwerbstätigkeit.“
* **§ 23 Abs 4a Z 2 BSVG:** „einer Beitragsgrundlagenoption nach Abs. 1a a) bis zum erstmaligen Vorliegen eines
  rechtskräftigen Einkommensteuerbescheides für das jeweilige Beitragsjahr die nach Abs. 2 ermittelte
  Beitragsgrundlage unter Beachtung der Mindestbeitragsgrundlage nach Abs. 10 lit. a zweiter Fall; b) bei Vorliegen
  eines rechtskräftigen Einkommensteuerbescheides für ein vorangegangenes Kalenderjahr die nach Abs. 4 maßgebliche
  Beitragsgrundlage.“
* **§ 23 Abs 4b Satz 1 und 2 BSVG:** „Werden Einkünfte auf Grund von Tätigkeiten gemäß § 2 Abs. 1 Z 1 letzter Satz, für
  die die Beitragsgrundlage nach Abs. 1 Z 3 zu bilden ist, erzielt, so ist die Beitragsgrundlage auf Basis von 30% der
  sich aus den Aufzeichnungen nach § 20a ergebenden Einnahmen (inklusive Umsatzsteuer) aus diesen Tätigkeiten zu
  ermitteln. Jeweils ein Zwölftel hievon gilt als monatliche Beitragsgrundlage;“
* **§ 23 Abs 9 lit a BSVG:** „Die Beitragsgrundlage darf die Höchstbeitragsgrundlage nicht überschreiten.
  Höchstbeitragsgrundlage ist a) für die gemäß § 2 Abs. 1 Z 1 und 1a und § 2 Abs. 1 Z 3 Pflichtversicherten der gemäß
  § 48 und § 53a des Gewerblichen Sozialversicherungsgesetzes jeweils festgesetzte Betrag;“
* **§ 23 Abs 10 lit a BSVG:** „Die Beitragsgrundlage beträgt mindestens a) für die nach § 2 Abs. 1 Z 1 und 1a oder 3
  Pflichtversicherten mit Ausnahme der in lit. c genannten Versicherten monatlich aa) in der Kranken- und
  Pensionsversicherung den Betrag nach § 5 Abs. 2 ASVG (Mindestbeitragsgrundlage), ab) in der Unfallversicherung
  824,51 € (Anm. 2) (Mindestbeitragsgrundlage); im Fall der Option nach Abs. 1a für die Beitragsgrundlage nach Abs. 4
  ba) in der Pensionsversicherung 694,33 € (Anm. 2) (Mindestbeitragsgrundlage), bb) in der Krankenversicherung den
  Betrag nach § 5 Abs. 2 ASVG (Mindestbeitragsgrundlage) und in der Unfallversicherung 1 549,35 € (Anm. 3)
  (Mindestbeitragsgrundlage).“ Weiter: „An die Stelle der in den sublit. ab und bb genannten Beträge treten ab
  1. Jänner eines jeden Jahres die unter Bedachtnahme auf § 47 mit der jeweiligen Aufwertungszahl (§ 45)
  vervielfachten Beträge.“
* **Art. 1 § 5 der Verordnung BGBl. II Nr. 263/2025 (`NOR40272992`):** „Für das Kalenderjahr 2026 werden die
  Hundertsätze nach § 23 Abs. 2 BSVG wie folgt festgestellt: 1. der Hundertsatz nach Z 1 mit 26,63301, 2. die
  Hundertsätze nach Z 2 mit 29,59227, mit 24,04369, mit 16,64569, mit 13,50148, mit 9,98743, mit 7,39809, mit 5,54858 und
  mit 4,25390.“
* **Art. 1 § 6 Z 1 bis 4 der Verordnung BGBl. II Nr. 263/2025 (`NOR40272993`):** „Für das Kalenderjahr 2026 werden die
  festen Beträge nach dem BSVG auf Grund des § 47 BSVG wie folgt festgestellt: 1. im § 23 Abs. 10 lit. a) ab) statt
  1 016,97 € mit 1 091,21 €, 2. im § 23 Abs. 10 lit. a) ba) statt 1 016,97 € mit 1 091,21 €, 3. im § 23 Abs. 10 lit. a)
  bb) statt 1 911,02 € mit 2 050,52 €, 4. im § 23 Abs. 10a statt 1 016,97 € mit 1 091,21 €,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "BSVG §23" --gericht Vwgh --text` (135 Treffer, die ersten zehn gesehen): VwGH
20. 11. 2025, Ro 2022/08/0008 (ECLI:AT:VWGH:2025:RO2022080008.J03), wörtlich: »Die Bestimmung des § 23 Abs. 3 lit. h BSVG ist
nur dann (auf Zeiträume ab 1. Jänner 2013) anzuwenden, wenn eine oder mehrere Personen zwar Gesellschafter einer
Gesellschaft bürgerlichen Rechts, nicht aber Miteigentümer des auf gemeinsame Rechnung und Gefahr geführten
land(forst)wirtschaftlichen Betriebs im Sinne des § 23 Abs. 3 lit. b BSVG sind.« Derselbe Fall, Stammrechtssatz
(`…J07`): „Nur dann also, wenn der Gesellschafter, um dessen Versicherungspflicht und Beitragspflicht es geht, ein
reiner Innengesellschafter ist (dh ein Gesellschafter dieser bloßen Innengesellschaft, der auch nicht im eigenen
Namen im Rahmen der Betriebsführung Geschäfte abschließt), und er daher aus der Betriebsführung im Außenverhältnis
nicht berechtigt und verpflichtet wird, ist eine Betriebsführung auf seine Rechnung und Gefahr iSd § 2 Abs 1 Z 1 BSVG zu
verneinen.“ Das Modell nimmt die Zuteilung des Einheitswertes (Anteil, Ehegatten) als Eingabe (`ewAnteil`); die Frage
der Betriebsführung und die Gesellschaft bürgerlichen Rechts (lit. h) sind nicht modelliert.

Abfrage `ris.py judikatur "BSVG §23" --gericht Vwgh --suchworte "Versicherungswert"` (11. Dezember 2026, 9 Treffer,
Liste gesehen; Suchworte ‚Versicherungswert Hundertsatz‘: 0 Treffer) und `"BSVG §30"` mit Suchwort
‚Beitragsgrundlagenoption‘ (1 Treffer, gelesen): VwGH 26. 2. 2014, Ro 2014/08/0036 (ECLI:AT:VWGH:2014:RO2014080036.J01), Rechtssatz, wörtlich: »Es ist das Wesen der Mindestbeitragsgrundlage nach § 23 Abs. 10 BSVG (der gemäß § 30 Abs. 1 BSVG
auch bei der Ermittlung der Beiträge zur Unfallversicherung anzuwenden ist), dass sie gerade dann heranzuziehen ist,
wenn sich aus dem Versicherungswert (bzw. - insbesondere im Fall einer Beitragsgrundlagenoption nach § 23 Abs. 1a BSVG -
den Einkünften) eine niedrigere Beitragsgrundlage ergeben würde.« Der Rechtssatz gibt den Wortlaut des § 23 Abs 10 wieder (Quelle, kein
Rechtsprechungssatz); `bgl` (Maximum aus Mindestgrundlage und Versicherungswert) rechnet so, und `mindest_genau` und
`uv_mindest_genau` nennen die Einheitswerte, bei denen der Versicherungswert 2026 unter der Mindestgrundlage liegt. Der Entscheidungstext (`JWT_2014080036_20140226J00`, gelesen am 23. Dezember 2026) betrifft die Jahre 2010 und 2011. Welche Mindestgrundlage bei Option für die Unfallversicherung
gilt (`BSVG.Beitrag`, Annahme 4 und `## Spannungen`), sagt weder der Rechtssatz noch der Entscheidungstext. Zur Rechnung der Stufen des Hundertsatzes (Annahme 2)
wurde keine Entscheidung gefunden.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Die Lesart der Stufen des Hundertsatzes (Annahme 2) ist unten
ausgewiesen.

## Befunde

* **Der Versicherungswert wächst stufenweise mit dem Einheitswert (`vw_5000`, `vw_monoton`):**
  Mit den Hundertsätzen 2026 ergibt ein Einheitswert von 5 000 Euro einen monatlichen Versicherungswert von 1 331,65
  Euro, 10 000 Euro: 2 739,13 Euro (`vw_10000`), 40 000 Euro: 6 004,83 Euro. Er steigt nie, wenn der Einheitswert sinkt
  (`vw_monoton`); dasselbe gilt für die Beitragsgrundlage mit Mindest- und Höchstgrenze (`bgl_monoton`).
* **Die Grenzbelastung steigt zuerst und fällt dann (`grenzbetrag_2026`, `grenzbetrag_hoechst_in_stufe2`):** Für jeden
  Einheitswert (Lesart der Stufen, Annahme 2): Weitere 100 Euro Einheitswert erhöhen den monatlichen Versicherungswert
  2026 unter 5 000 Euro um 26,63 bis 26,64 Euro, ab 5 000 und unter 8 700 Euro um 29,59 bis 29,60 Euro und darüber Stufe
  für Stufe weniger, ab 43 600 Euro um 4,25 bis 4,26 Euro. Der zweite Bereich ist der steilste, weil der Hundertsatz der
  Z 2 für 5 100 bis 8 700 Euro (14,82346, für 2026 29,59227) über dem der Z 1 (13,34110, für 2026 26,63301) liegt. Für
  beliebige Hundertsätze ist der Grenzbetrag der Hundertsatz der Stufe mal 100 Euro, auf Cent abgerundet oder einen Cent
  mehr (`grenzbetrag_satz`, über `summe_schritt`).
* **Die Grenzen genau, für jeden Einheitswert (`mindest_genau`, `uv_mindest_genau`, `hoechst_genau`):** 2026 gilt in der
  Kranken- und Pensionsversicherung die Mindestbeitragsgrundlage genau bei einem Einheitswert unter 2 100 Euro, in der
  Unfallversicherung ohne Option (und bei Option bis zum ersten Einkommensteuerbescheid in der Pensionsversicherung) genau
  unter 4 100 Euro (bei Option gilt für den Betriebsbeitrag nach Annahme 4 von `BSVG.Beitrag` die Mindestgrundlage der
  Krankenversicherung, `uv_option_mindest`); die Höchstbeitragsgrundlage genau ab 87 900 Euro. Beide Seiten jeder Grenze sind bewiesen.
* **Unter einem Einheitswert von 2 100 Euro gilt die Mindestbeitragsgrundlage (`bgl_ew2000`, `bgl_ew2100`):** 2 000
  Euro Einheitswert ergeben 532,66 Euro, also die Mindestbeitragsgrundlage von 551,10 Euro in der Kranken- und
  Pensionsversicherung; 2 100 Euro ergeben 559,29 Euro.
* **Ab einem Einheitswert von 87 900 Euro ist die Höchstbeitragsgrundlage von 8 085 Euro erreicht
  (`hoechstgrenze_ew`):** 87 800 Euro ergeben 8 084,80 Euro, 87 900 Euro ergeben 8 089,06 Euro, gedeckelt auf 8 085 Euro.
* **Die Unfallversicherung hat eine höhere Untergrenze (`uv_mindest_hoeher`):** 1 091,21 Euro statt 551,10 Euro in der Kranken- und
  Pensionsversicherung (2026).
* **Option: Einkünfte statt Versicherungswert (`option_zwischen`):** Mit Antrag gelten die Einkünfte laut
  Einkommensteuerbescheid zuzüglich der vorgeschriebenen Beiträge, abzüglich der Veräußerungsgewinne; bei Verlust gilt
  die Mindestbeitragsgrundlage (Krankenversicherung 551,10 Euro, Pensionsversicherung 1 091,21 Euro,
  `option_verlust`), bei hohen Einkünften wird bei 8 085 Euro gedeckelt. Bis der erste Einkommensteuerbescheid
  vorliegt, gilt der Versicherungswert mit den Mindestgrundlagen der Option (`option_vorlaeufig`).
* **Teilung des Einheitswertes (`ew_anteil_beispiel`):** Wer Miteigentümer zu einem Drittel ist, wird mit einem Drittel
  des Einheitswertes (abgerundet auf volle 100 Euro) bemessen, Ehegatten mit dem ganzen Einheitswert.
* **Zusatztätigkeiten (Buschenschank u. a.) mit pauschalierter Grundlage (`nebentaetigkeit_dreissig`):** 30 Prozent der
  Einnahmen, ein Zwölftel davon je Monat.

**Annahmen:** (1) Beträge in Cent; Hundertsätze in Hunderttausendsteln Prozent (die fünf Dezimalstellen des Gesetzes,
26,63301 ist 2 663 301); Einheitswerte in ganzen Euro. (2) **Lesart:** Der Hundertsatz der Z 1 gilt für die ersten 5 000 Euro des
Einheitswertes; jede weitere Stufe von 100 Euro Einheitswert wird mit dem Hundertsatz ihres Bereiches angesetzt (Z 2:
„für je weitere 100 € Einheitswert“); der Versicherungswert ist der monatliche Wert (die Beitragsgrundlage ist
monatlich, Abs 1 letzter Satz und Abs 10: „monatlich“). Die Summe wird einmal kaufmännisch auf Cent gerundet (Abs 2:
„auf Cent zu runden“, Art der Rundung nicht genannt, Annahme). (3) Die Hundertsätze 2026 stehen in Art. 1 § 5 der
Verordnung; die Hundertsätze 2027 sind die mit der Aufwertungszahl 2027 vervielfachten (kaufmännisch auf fünf
Dezimalstellen gerundet, Annahme); die Aufwertungszahl 2027 bleibt
Parameter (seit BGBl. II Nr. 386/2026 kundgemacht: 1,046, mit den Hundertsätzen 2027; das Modul setzt sie nicht ein). Die festen Beträge nach Abs 10 für 2027 sind die mit ihr vervielfachten Beträge von 2026 (kaufmännisch auf
Cent, Annahme). (4) Die Mindestbeitragsgrundlage in der Krankenversicherung ist der Betrag nach § 5 Abs 2 ASVG (551,10
Euro, `ASVG.Pflichtversicherung.grenze2026`). Bei der Option gilt in der Pensionsversicherung der Betrag nach
Abs 10 lit a sublit ba. (5) Der Verweis in § 30 Abs 1 auf die Mindestbeitragsgrundlage „in der Krankenversicherung“
bei Option ist in `BSVG.Beitrag` modelliert.

## Nicht modelliert

* § 2 (Betriebsführung, Betrieb im Sinne des Landarbeitsgesetzes, Gesellschaften, mithelfende Familienangehörige,
  Ausnahmen § 5), Beitragsgrundlagen der Kinder und Ehegatten nach Abs 6, der Weiterversicherten, der Hinterbliebenen
  (Abs 7), nach Abs 8; Höchstbeitragsgrundlagen nach Abs 9 lit b und c; Mindestbeitragsgrundlagen nach Abs 10 lit b bis
  e; Abs 1b und 4c bis 4e (Zusatztätigkeiten mit Option); die Zurechnung nach § 23b.
* Abs 3 lit c bis h (Verpachtung, Zupachtung, Erwerb, Gesellschaft bürgerlichen Rechts), § 23c, Abs 3a (Vermutung bei
  Flächenmeldung), Abs 5 (Wirksamkeit von Änderungen des Einheitswertes), Abs 4a Z 1 (Fälle ohne Versicherungswert).
* Die Fristen der Option (30. April) und der Widerruf; die Wirkung des Einheitswertes der Hauptfeststellung.

Vieles davon steht in `BSVG.Einheitswert`, `BSVG.Grundlage` und `BSVG.BeitraegeWeitere`.

@nicht-modelliert 20013024/art1p6/t1/satz1: Einleitung der festen Beträge 2026
@nicht-modelliert 20013024/art1p6/z4: Betrag 2026 zu § 23 Abs. 10a, rechnet `BSVG.Grundlage.mindest10a`
@nicht-modelliert 20013024/art1p6/z5: Betrag 2026 zu § 23a, rechnet `BSVG.Grundlage.teilGrundlageMal100`
@nicht-modelliert 20013024/art1p6/z6: Betrag 2026 zu § 30 Abs. 7, rechnet `BSVG.BeitraegeWeitere.beitragsgrundlageTag`
@nicht-modelliert 20013024/art1p6/z7: Betrag 2026 zu § 80 Abs. 2, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z8: Betrag 2026 zu § 96a Abs. 7 Z 1, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z9: Betrag 2026 zu § 96a Abs. 7 Z 2, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z10: Betrag 2026 zu § 96a Abs. 7 Z 3, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z11: Betrag 2026 zu § 98 Abs. 5, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z12: Betrag 2026 zu § 123 Abs. 6 Z 2 und 3 lit. a, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z13: Betrag 2026 zu § 123 Abs. 6 Z 3 lit. a und b, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z14: Betrag 2026 zu § 123 Abs. 6 Z 3 lit. b und c, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z15: Betrag 2026 zu § 135a Abs. 1, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z16: Betrag 2026 zu § 136 Abs. 6, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z17: Betrag 2026 zu § 140 Abs. 3, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z18: Betrag 2026 zu § 140 Abs. 4 lit. h, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z19: Betrag 2026 zu § 140 Abs. 4 lit. p, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z20: Betrag 2026 zu § 141 Abs. 1 lit. a) aa), nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z21: Betrag 2026 zu § 141 Abs. 1 lit. a) bb), nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z22: Betrag 2026 zu § 141 Abs. 1 lit. b), nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z23: Betrag 2026 zu § 141 Abs. 1 lit. c) aa), nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z24: Betrag 2026 zu § 141 Abs. 1 lit. c) aa), nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z25: Betrag 2026 zu § 141 Abs. 1 lit. c) bb), nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z26: Betrag 2026 zu § 141 Abs. 1 lit. c) bb), nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z27: Betrag 2026 zu § 141 Abs. 1 zweiter Satz, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z28: Betrag 2026 zu § 147a Abs. 1 Z 2 und Abs. 2, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z29: Betrag 2026 zu § 147a Abs. 2, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z30: Betrag 2026 zu § 147a Abs. 3 Z 2 und Abs. 4, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z31: Betrag 2026 zu § 147a Abs. 4, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z32: Betrag 2026 zu § 147a Abs. 5 Z 2 und Abs. 6, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z33: Betrag 2026 zu § 147a Abs. 6, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z34: Betrag 2026 zu § 148f Abs. 1, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z35: Betrag 2026 zu § 148f Abs. 3, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z36: Betrag 2026 zu § 148f Abs. 3, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z37: Betrag 2026 zu § 149g Abs. 2, nicht Gegenstand dieses Moduls
@nicht-modelliert 20013024/art1p6/z38: Betrag 2026 zu § 162 Abs. 5, nicht Gegenstand dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 23 BSVG, Verordnung BGBl. II Nr. 263/2025 (Versicherungswert aus dem Einheitswert nach Hundertsätzen, Mindest- und Höchstgrundlage, Option, Nebentätigkeit), VwGH Ro 2022/08/0008, Ro 2014/08/0036 | `vw_5000`, `vw_10000`, `vw_monoton`, `bgl_ew2000`, `bgl_ew2100`, `hoechstgrenze_ew`, `bgl_zwischen`, `uv_mindest_hoeher`, `option_zwischen`, `option_verlust`, `option_vorlaeufig`, `nebentaetigkeit_dreissig`, `summe_schritt`, `grenzbetrag_satz`, `grenzbetrag_2026`, `grenzbetrag_hoechst_in_stufe2`, `bgl_monoton`, `mindest_genau`, `uv_mindest_genau`, `hoechst_genau`

namespace AustrianLawLean.BSVG.Beitragsgrundlage

open AustrianLawLean.ASVG

/-- Die neun Hundertsätze des § 23 Abs 2 in Hunderttausendsteln Prozent (fünf Dezimalstellen): der Satz der Z 1
    (bis 5 000 Euro) und die acht Sätze der Z 2 für die Stufen von 100 Euro. -/
structure Hundertsaetze where
  /-- Z 1: Einheitswert bis 5 000 Euro. -/
  s1 : Nat
  /-- Z 2: 5 100 bis 8 700 Euro. -/
  s2 : Nat
  /-- Z 2: 8 800 bis 10 900 Euro. -/
  s3 : Nat
  /-- Z 2: 11 000 bis 14 500 Euro. -/
  s4 : Nat
  /-- Z 2: 14 600 bis 21 800 Euro. -/
  s5 : Nat
  /-- Z 2: 21 900 bis 29 000 Euro. -/
  s6 : Nat
  /-- Z 2: 29 100 bis 36 300 Euro. -/
  s7 : Nat
  /-- Z 2: 36 400 bis 43 600 Euro. -/
  s8 : Nat
  /-- Z 2: ab 43 700 Euro. -/
  s9 : Nat
  deriving DecidableEq, Repr

/-- Die Hundertsätze 2026 (Art. 1 § 5 der Verordnung BGBl. II Nr. 263/2025): 26,63301 und 29,59227, 24,04369,
    16,64569, 13,50148, 9,98743, 7,39809, 5,54858, 4,25390.
    @key 20013024/art1p5/t1/satz1
    @key 20013024/art1p5/z1
    @key 20013024/art1p5/z2 -/
def hundertsaetze2026 : Hundertsaetze :=
  ⟨2663301, 2959227, 2404369, 1664569, 1350148, 998743, 739809, 554858, 425390⟩

/-- Ein Hundertsatz, mit der Aufwertungszahl (`az`, Tausendstel) vervielfacht und auf fünf Dezimalstellen
    gerundet (§ 23 Abs 2 letzter Satz; kaufmännisch, Annahme).
    @key p23/abs2/s1/satz2 -/
def aufwerten (h az : Nat) : Nat := (h * az + 500) / 1000

/-- Die Hundertsätze 2027: die von 2026, vervielfacht mit der Aufwertungszahl 2027 (Parameter `az`; seit
    BGBl. II Nr. 386/2026 kundgemacht). -/
def hundertsaetze2027 (az : Nat) : Hundertsaetze :=
  ⟨aufwerten hundertsaetze2026.s1 az, aufwerten hundertsaetze2026.s2 az, aufwerten hundertsaetze2026.s3 az,
   aufwerten hundertsaetze2026.s4 az, aufwerten hundertsaetze2026.s5 az, aufwerten hundertsaetze2026.s6 az,
   aufwerten hundertsaetze2026.s7 az, aufwerten hundertsaetze2026.s8 az, aufwerten hundertsaetze2026.s9 az⟩

/-- Der Einheitswert wird auf volle hundert Euro abgerundet (§ 23 Abs 3 letzter Satz). -/
def abrunden100 (ew : Nat) : Nat := ew / 100 * 100

/-- Der zugrunde zu legende Einheitswert eines Betriebes mit Eigentumsanteil `zaehler/nenner` (§ 23 Abs 3 lit b):
    der im Verhältnis des Anteils geteilte; bei Ehegatten, die den Betrieb gemeinsam führen, keine Teilung;
    abgerundet auf volle hundert Euro. -/
def ewAnteil (ew zaehler nenner : Nat) (ehegattenGemeinsam : Bool) : Nat :=
  abrunden100 (if ehegattenGemeinsam then ew else ew * zaehler / nenner)

/-- Der Versicherungswert in Cent aus dem bereits abgerundeten Einheitswert `e` (Euro): `min e 5000` mal Satz 1,
    dann je Bereich die Euro im Bereich mal dessen Satz; Summe einmal kaufmännisch auf Cent gerundet (Hundertsätze
    in Hunderttausendsteln Prozent: Euro mal Satz durch 100 000 sind Cent). -/
def vwRoh (hs : Hundertsaetze) (e : Nat) : Nat :=
  (min e 5000 * hs.s1 + (min e 8700 - 5000) * hs.s2 + (min e 10900 - 8700) * hs.s3 +
    (min e 14500 - 10900) * hs.s4 + (min e 21800 - 14500) * hs.s5 + (min e 29000 - 21800) * hs.s6 +
    (min e 36300 - 29000) * hs.s7 + (min e 43600 - 36300) * hs.s8 + (e - 43600) * hs.s9 + 50000) / 100000

/-- Der Versicherungswert (§ 23 Abs 2 BSVG) in Cent aus dem Einheitswert `ew` in Euro: Satz 1 für die ersten
    5 000 Euro, danach je Stufe der Satz ihres Bereiches (Lesart, siehe Annahme 2); einmal kaufmännisch auf Cent
    gerundet.
    @key p23/abs2/satz1
    @key p23/abs2/satz3 -/
def versicherungswert (hs : Hundertsaetze) (ew : Nat) : Nat := vwRoh hs (abrunden100 ew)

/-- Die Mindestbeitragsgrundlage in der Kranken- und Pensionsversicherung (§ 23 Abs 10 lit a sublit aa) 2026: der
    Betrag nach § 5 Abs 2 ASVG (Cent). -/
def mindestKvPv2026 : Nat := GSVG.Beitragsgrundlage.mindest2026

/-- Die Mindestbeitragsgrundlage in der Kranken- und Pensionsversicherung 2027 (Cent). -/
def mindestKvPv2027 : Nat := GSVG.Beitragsgrundlage.mindest2027

/-- Die Mindestbeitragsgrundlage in der Unfallversicherung 2026 (Abs 10 lit a sublit ab, Art. 1 § 6 Z 1 der
    Verordnung): 1 091,21 Euro in Cent.
    @key 20013024/art1p6/z1 -/
def mindestUv2026 : Nat := 109121

/-- Die Mindestbeitragsgrundlage in der Pensionsversicherung bei Option 2026 (Abs 10 lit a sublit ba, Art. 1 § 6
    Z 2): 1 091,21 Euro in Cent.
    @key 20013024/art1p6/z2 -/
def mindestOptionPv2026 : Nat := 109121

/-- Die Mindestbeitragsgrundlage in der Unfallversicherung bei Option 2026 (Abs 10 lit a sublit bb, Art. 1 § 6
    Z 3): 2 050,52 Euro in Cent.
    @key 20013024/art1p6/z3 -/
def mindestOptionUv2026 : Nat := 205052

/-- Ein fester Betrag in Cent, mit der Aufwertungszahl (`az`, Tausendstel) vervielfacht (§ 23 Abs 10 lit a letzter
    Satz; kaufmännisch auf Cent gerundet, Annahme). -/
def festAufgewertet (betrag az : Nat) : Nat := (betrag * az + 500) / 1000

/-- Die Beitragsgrundlage eines Betriebsführers mit festgestelltem Einheitswert ohne Option (§ 23 Abs 1 Z 1, Abs 9
    lit a, Abs 10 lit a sublit aa): der Versicherungswert, mindestens `mind`, höchstens `hoechst` (Cent je Monat). -/
def bgl (hs : Hundertsaetze) (ew mind hoechst : Nat) : Nat :=
  min hoechst (max mind (versicherungswert hs ew))

/-- Die Beitragsgrundlage bei Option (§ 23 Abs 1a und 4): Einkünfte zuzüglich vorgeschriebener Beiträge, abzüglich
    Veräußerungsgewinne, je Monat der Erwerbstätigkeit (wie `GSVG.Beitragsgrundlage.endgueltig`; `gewinnAbzug` sind
    die Veräußerungsgewinne), zwischen `mind` und `hoechst`. -/
def bglOption (mind hoechst : Nat) (j : GSVG.Beitragsgrundlage.Jahr) : Nat :=
  GSVG.Beitragsgrundlage.endgueltig mind hoechst j

/-- Die vorläufige Beitragsgrundlage bei Option (§ 23 Abs 4a Z 2): Bis zum erstmaligen Vorliegen eines
    rechtskräftigen Einkommensteuerbescheides (`none`) der Versicherungswert, mindestens die Mindestgrundlage der
    Option `mindOption`; liegt ein Bescheid für ein früheres Jahr vor (`some b`), die danach maßgebliche
    Beitragsgrundlage `b`. Immer höchstens `hoechst`. -/
def bglOptionVorlaeufig (hs : Hundertsaetze) (ew mindOption hoechst : Nat) (b : Option Nat) : Nat :=
  match b with
  | none => bgl hs ew mindOption hoechst
  | some x => min hoechst x

/-- Die Beitragsgrundlage aus pauschalierten Zusatztätigkeiten (§ 23 Abs 4b): 30 % der Einnahmen des Jahres
    (inklusive Umsatzsteuer), ein Zwölftel je Monat (Cent, abgerundet, Annahme). -/
def nebentaetigkeitMonat (einnahmenJahr : Nat) : Nat := einnahmenJahr * 30 / 100 / 12

/-- Befund: Mit den Hundertsätzen 2026 ergibt ein Einheitswert von 5 000 Euro einen monatlichen Versicherungswert
    von 1 331,65 Euro (5 000 mal 26,63301 Prozent). -/
theorem vw_5000 : versicherungswert hundertsaetze2026 5000 = 133165 := by
  decide

/-- Befund: Weitere Beispiele 2026: Einheitswert 10 000 Euro: 2 739,13 Euro, 40 000 Euro: 6 004,83 Euro,
    60 000 Euro: 6 902,22 Euro. -/
theorem vw_10000 :
    versicherungswert hundertsaetze2026 10000 = 273913 ∧ versicherungswert hundertsaetze2026 40000 = 600483 ∧
    versicherungswert hundertsaetze2026 60000 = 690222 := by
  decide

/-- Befund: Der Versicherungswert steigt nie, wenn der Einheitswert sinkt (für beliebige Hundertsätze). -/
theorem vw_monoton (hs : Hundertsaetze) (a b : Nat) (h : a ≤ b) :
    versicherungswert hs a ≤ versicherungswert hs b := by
  have h1 : abrunden100 a ≤ abrunden100 b := Nat.mul_le_mul_right 100 (Nat.div_le_div_right h)
  simp only [versicherungswert]
  generalize abrunden100 a = x at h1 ⊢
  generalize abrunden100 b = y at h1 ⊢
  unfold vwRoh
  apply Nat.div_le_div_right
  have t1 := Nat.mul_le_mul_right hs.s1 (show min x 5000 ≤ min y 5000 by omega)
  have t2 := Nat.mul_le_mul_right hs.s2 (show min x 8700 - 5000 ≤ min y 8700 - 5000 by omega)
  have t3 := Nat.mul_le_mul_right hs.s3 (show min x 10900 - 8700 ≤ min y 10900 - 8700 by omega)
  have t4 := Nat.mul_le_mul_right hs.s4 (show min x 14500 - 10900 ≤ min y 14500 - 10900 by omega)
  have t5 := Nat.mul_le_mul_right hs.s5 (show min x 21800 - 14500 ≤ min y 21800 - 14500 by omega)
  have t6 := Nat.mul_le_mul_right hs.s6 (show min x 29000 - 21800 ≤ min y 29000 - 21800 by omega)
  have t7 := Nat.mul_le_mul_right hs.s7 (show min x 36300 - 29000 ≤ min y 36300 - 29000 by omega)
  have t8 := Nat.mul_le_mul_right hs.s8 (show min x 43600 - 36300 ≤ min y 43600 - 36300 by omega)
  have t9 := Nat.mul_le_mul_right hs.s9 (show x - 43600 ≤ y - 43600 by omega)
  omega

/-- Befund: Bei einem Einheitswert von 2 000 Euro gilt 2026 die Mindestbeitragsgrundlage in der Kranken- und
    Pensionsversicherung (532,66 Euro Versicherungswert, 551,10 Euro Mindestgrundlage). -/
theorem bgl_ew2000 :
    versicherungswert hundertsaetze2026 2000 = 53266 ∧
    bgl hundertsaetze2026 2000 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 = 55110 := by
  decide

/-- Befund: Bei einem Einheitswert von 2 100 Euro übersteigt der Versicherungswert (559,29 Euro) die
    Mindestbeitragsgrundlage. -/
theorem bgl_ew2100 :
    bgl hundertsaetze2026 2100 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 = 55929 := by
  decide

/-- Befund: Ab einem Einheitswert von 87 900 Euro ist die Höchstbeitragsgrundlage (8 085 Euro) erreicht; bei
    87 800 Euro sind es 8 084,80 Euro. -/
theorem hoechstgrenze_ew :
    versicherungswert hundertsaetze2026 87800 = 808480 ∧ versicherungswert hundertsaetze2026 87900 = 808906 ∧
    bgl hundertsaetze2026 87900 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 = 808500 := by
  decide

/-- Befund: Die Beitragsgrundlage eines Betriebsführers liegt zwischen Mindest- und Höchstbeitragsgrundlage. -/
theorem bgl_zwischen (hs : Hundertsaetze) (ew mind hoechst : Nat) (h : mind ≤ hoechst) :
    mind ≤ bgl hs ew mind hoechst ∧ bgl hs ew mind hoechst ≤ hoechst := by
  simp only [bgl]
  omega

/-- Befund: In der Unfallversicherung gilt eine höhere Mindestbeitragsgrundlage (1 091,21 Euro) als in der Kranken-
    und Pensionsversicherung (551,10 Euro); bei kleinen Betrieben liegt die Unfallversicherungsgrundlage darüber. -/
theorem uv_mindest_hoeher :
    mindestKvPv2026 < mindestUv2026 ∧
    bgl hundertsaetze2026 2000 mindestUv2026 GSVG.Beitragsgrundlage.hbgMonat2026 = 109121 := by
  decide

/-- Beispiel (Review PR #850, hält die festen Beträge der Verordnung fest): Art. 1 § 6 Z 1 bis 3 der Verordnung BGBl. II
    Nr. 263/2025 setzt 2026 die Mindestbeitragsgrundlagen des § 23 Abs 10 lit a sublit ab, ba und bb auf 1 091,21, 1 091,21
    und 2 050,52 Euro (Cent); die Option in der Unfallversicherung liegt über der Mindestgrundlage ohne Option. -/
example : mindestUv2026 = 109121 ∧ mindestOptionPv2026 = 109121 ∧ mindestOptionUv2026 = 205052 ∧
    mindestUv2026 < mindestOptionUv2026 := by
  decide

/-- Befund: Die Option führt zu einer Grundlage zwischen Mindest- und Höchstbeitragsgrundlage. -/
theorem option_zwischen (mind hoechst : Nat) (j : GSVG.Beitragsgrundlage.Jahr) (h : mind ≤ hoechst) :
    mind ≤ bglOption mind hoechst j ∧ bglOption mind hoechst j ≤ hoechst :=
  GSVG.Beitragsgrundlage.endgueltig_zwischen mind hoechst j h

/-- Befund: Bei Verlust gilt bei Option in der Krankenversicherung 551,10 Euro und in der Pensionsversicherung
    1 091,21 Euro (2026). -/
theorem option_verlust :
    bglOption mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026
      { einkuenfte := -500000, monate := 12, beitraege := 0 } = 55110 ∧
    bglOption mindestOptionPv2026 GSVG.Beitragsgrundlage.hbgMonat2026
      { einkuenfte := -500000, monate := 12, beitraege := 0 } = 109121 := by
  decide

/-- Befund: Bis zum ersten Einkommensteuerbescheid gilt bei Option der Versicherungswert, in der Pensionsversicherung
    mindestens 1 091,21 Euro; mit einem Bescheid die danach maßgebliche Grundlage (höchstens die Höchstgrundlage). -/
theorem option_vorlaeufig :
    bglOptionVorlaeufig hundertsaetze2026 2000 mindestOptionPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 none = 109121 ∧
    bglOptionVorlaeufig hundertsaetze2026 2000 mindestOptionPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 (some 300000) = 300000 ∧
    bglOptionVorlaeufig hundertsaetze2026 2000 mindestOptionPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 (some 900000) = 808500 := by
  decide

/-- Befund: Beispiel Teilung des Einheitswertes: Einheitswert 10 000 Euro, Eigentumsanteil ein Drittel: 3 300 Euro
    (3 333 Euro, abgerundet auf volle 100); Ehegatten, die gemeinsam führen, mit dem ganzen Einheitswert. -/
theorem ew_anteil_beispiel : ewAnteil 10000 1 3 false = 3300 ∧ ewAnteil 10000 1 3 true = 10000 := by
  decide

/-- Befund: Zusatztätigkeiten: 30 % der Einnahmen, ein Zwölftel je Monat; zwölf Monate ergeben höchstens 30 % der
    Jahreseinnahmen. Beispiel: 24 000 Euro Einnahmen ergeben 600 Euro je Monat. -/
theorem nebentaetigkeit_dreissig (e : Nat) :
    12 * nebentaetigkeitMonat e ≤ e * 30 / 100 ∧ nebentaetigkeitMonat 2400000 = 60000 := by
  refine ⟨?_, by decide⟩
  simp only [nebentaetigkeitMonat]
  omega

/-- Befund: Mit der Aufwertungszahl 1,000 bleiben die Hundertsätze gleich. -/
theorem hundertsaetze2027_az1000 : hundertsaetze2027 1000 = hundertsaetze2026 := by
  decide

/-- Beispiel (Nicht-Leerheit): Bei Aufwertungszahl 1,050 (zur Veranschaulichung, keine Prognose) ist der erste
    Hundertsatz 2027 27,96466 (26,63301 mal 1,05). -/
example : (hundertsaetze2027 1050).s1 = 2796466 := by
  decide

/-- Beispiel (Review PR #850, hält die Rundung der Aufwertung fest, Annahme 3): Bei der Aufwertungszahl 1,002 (zur
    Veranschaulichung, keine Prognose) sind 26,63301 mal 1,002 genau 26,68627602, kaufmännisch auf fünf Dezimalstellen
    gerundet 26,68628 (nicht abgeschnitten 26,68627); der zweite Hundertsatz 29,59227 mal 1,002 gibt 29,65145. -/
example : (hundertsaetze2027 1002).s1 = 2668628 ∧ (hundertsaetze2027 1002).s2 = 2965145 := by
  decide

/-! ## Sprungstellen und Grenzbetrag für jeden Einheitswert (2026)

Die Sätze oben rechnen einzelne Einheitswerte. Die folgenden gelten für jeden Einheitswert: wo die Mindest- und die
Höchstbeitragsgrundlage genau greifen und um wie viel der Versicherungswert je weitere 100 Euro Einheitswert steigt. -/

/-- Die Summe des § 23 Abs 2 vor der Rundung auf Cent, in Hunderttausendsteln Cent (`vwRoh` ohne die Rundung). -/
def vwSumme (hs : Hundertsaetze) (e : Nat) : Nat :=
  min e 5000 * hs.s1 + (min e 8700 - 5000) * hs.s2 + (min e 10900 - 8700) * hs.s3 +
    (min e 14500 - 10900) * hs.s4 + (min e 21800 - 14500) * hs.s5 + (min e 29000 - 21800) * hs.s6 +
    (min e 36300 - 29000) * hs.s7 + (min e 43600 - 36300) * hs.s8 + (e - 43600) * hs.s9

/-- Ausgewiesen (entfaltet nur die Definition): `vwRoh` ist `vwSumme`, kaufmännisch auf Cent gerundet. -/
theorem vwRoh_summe (hs : Hundertsaetze) (e : Nat) : vwRoh hs e = (vwSumme hs e + 50000) / 100000 := rfl

/-- Der Hundertsatz der Stufe, in der der Schritt von `x` auf `x + 100` Euro Einheitswert liegt (§ 23 Abs 2 Z 1
    und Z 2: „für je weitere 100 € Einheitswert bei Einheitswerten von 5 100 € bis 8 700 €“ usw.; für `x` unter
    5 000 Euro der Satz der Z 1, Lesart der Stufen wie Annahme 2). -/
def satzBei (hs : Hundertsaetze) (x : Nat) : Nat :=
  if x < 5000 then hs.s1 else if x < 8700 then hs.s2 else if x < 10900 then hs.s3 else
  if x < 14500 then hs.s4 else if x < 21800 then hs.s5 else if x < 29000 then hs.s6 else
  if x < 36300 then hs.s7 else if x < 43600 then hs.s8 else hs.s9

set_option linter.unusedSimpArgs false in
/-- Für beliebige Hundertsätze und jeden auf volle hundert Euro abgerundeten Einheitswert `x`: Weitere 100 Euro
    Einheitswert erhöhen die ungerundete Summe um genau 100 mal den Hundertsatz der Stufe (Lesart der Stufen). -/
theorem summe_schritt (hs : Hundertsaetze) (x : Nat) (h : x % 100 = 0) :
    vwSumme hs (x + 100) = vwSumme hs x + 100 * satzBei hs x := by
  unfold satzBei
  repeat' split
  all_goals
    simp (disch := omega) only [vwSumme, Nat.min_eq_left, Nat.min_eq_right, Nat.sub_eq_zero_of_le,
      Nat.sub_add_comm, Nat.add_mul, Nat.zero_mul]
    omega

/-- Der Grenzbetrag: um so viele Cent steigt der monatliche Versicherungswert, wenn der Einheitswert `ew` um
    100 Euro steigt. -/
def grenzbetrag (hs : Hundertsaetze) (ew : Nat) : Nat :=
  versicherungswert hs (ew + 100) - versicherungswert hs ew

/-- Für beliebige Hundertsätze und jeden Einheitswert: Der Grenzbetrag ist der Hundertsatz der Stufe des
    abgerundeten Einheitswertes mal 100 Euro, in Cent abgerundet, oder einen Cent mehr (die Rundung auf Cent nach
    § 23 Abs 2 Satz 3 wirkt je Versicherungswert, nicht je Stufe). -/
theorem grenzbetrag_satz (hs : Hundertsaetze) (ew : Nat) :
    satzBei hs (abrunden100 ew) / 1000 ≤ grenzbetrag hs ew ∧
    grenzbetrag hs ew ≤ satzBei hs (abrunden100 ew) / 1000 + 1 := by
  have h1 : abrunden100 (ew + 100) = abrunden100 ew + 100 := by simp only [abrunden100]; omega
  have h2 : abrunden100 ew % 100 = 0 := by simp only [abrunden100]; omega
  simp only [grenzbetrag, versicherungswert, h1, vwRoh_summe, summe_schritt hs _ h2]
  generalize vwSumme hs (abrunden100 ew) = S
  generalize satzBei hs (abrunden100 ew) = r
  omega

/-- Ausgewiesen (entfaltet nur die Definition): die Hundertsätze 2026 in `satzBei` eingesetzt. -/
theorem satzBei_2026 (x : Nat) :
    satzBei hundertsaetze2026 x =
      if x < 5000 then 2663301 else if x < 8700 then 2959227 else if x < 10900 then 2404369 else
      if x < 14500 then 1664569 else if x < 21800 then 1350148 else if x < 29000 then 998743 else
      if x < 36300 then 739809 else if x < 43600 then 554858 else 425390 := rfl

/-- Befund: Der Grenzbetrag 2026 je Stufe, für jeden Einheitswert. Weitere 100 Euro Einheitswert erhöhen den
    monatlichen Versicherungswert (die Beitragsgrundlage vor Mindest- und Höchstgrenze) um 26,63 bis 26,64 Euro (unter
    5 000 Euro), 29,59 bis 29,60 Euro (ab 5 000 und unter 8 700 Euro), 24,04 bis 24,05 Euro (unter 10 900), 16,64 bis
    16,65 Euro (unter 14 500), 13,50 bis 13,51 Euro (unter 21 800), 9,98 bis 9,99 Euro (unter 29 000), 7,39 bis 7,40 Euro
    (unter 36 300), 5,54 bis 5,55 Euro (unter 43 600) und 4,25 bis 4,26 Euro ab 43 600 Euro. Die Grenzen der Stufen beziehen sich auf den Einheitswert vor dem Schritt
    (abgerundet auf volle hundert Euro). -/
theorem grenzbetrag_2026 (ew : Nat) :
    let g := grenzbetrag hundertsaetze2026 ew
    (ew < 5000 → 2663 ≤ g ∧ g ≤ 2664) ∧
    (5000 ≤ ew → ew < 8700 → 2959 ≤ g ∧ g ≤ 2960) ∧
    (8700 ≤ ew → ew < 10900 → 2404 ≤ g ∧ g ≤ 2405) ∧
    (10900 ≤ ew → ew < 14500 → 1664 ≤ g ∧ g ≤ 1665) ∧
    (14500 ≤ ew → ew < 21800 → 1350 ≤ g ∧ g ≤ 1351) ∧
    (21800 ≤ ew → ew < 29000 → 998 ≤ g ∧ g ≤ 999) ∧
    (29000 ≤ ew → ew < 36300 → 739 ≤ g ∧ g ≤ 740) ∧
    (36300 ≤ ew → ew < 43600 → 554 ≤ g ∧ g ≤ 555) ∧
    (43600 ≤ ew → 425 ≤ g ∧ g ≤ 426) := by
  intro g
  have hg := grenzbetrag_satz hundertsaetze2026 ew
  have ha : abrunden100 ew ≤ ew ∧ ew < abrunden100 ew + 100 := by simp only [abrunden100]; omega
  have hm : abrunden100 ew % 100 = 0 := by simp only [abrunden100]; omega
  generalize abrunden100 ew = x at hg ha hm
  rw [satzBei_2026] at hg
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> split at hg <;> (try split at hg) <;>
    (try split at hg) <;> (try split at hg) <;> (try split at hg) <;> (try split at hg) <;>
    (try split at hg) <;> (try split at hg) <;> omega

/-- Befund: Die Grenzbelastung steigt zuerst und fällt dann. Der zweite Bereich (Einheitswert 5 000 bis 8 700 Euro) hat
    den höchsten Grenzbetrag: Kein Schritt von 100 Euro erhöht den Versicherungswert 2026 um mehr als 29,60 Euro, unter
    5 000 Euro um höchstens 26,64 Euro, ab 8 700 Euro um höchstens 24,05 Euro. -/
theorem grenzbetrag_hoechst_in_stufe2 (ew : Nat) :
    grenzbetrag hundertsaetze2026 ew ≤ 2960 ∧
    (ew < 5000 → grenzbetrag hundertsaetze2026 ew ≤ 2664) ∧
    (8700 ≤ ew → grenzbetrag hundertsaetze2026 ew ≤ 2405) := by
  have h := grenzbetrag_2026 ew
  simp only at h
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  refine ⟨?_, ?_, ?_⟩
  · by_cases a : ew < 5000; · exact Nat.le_trans (h1 a).2 (by decide)
    by_cases b : ew < 8700; · exact (h2 (by omega) b).2
    by_cases c : ew < 10900; · exact Nat.le_trans (h3 (by omega) c).2 (by decide)
    by_cases d : ew < 14500; · exact Nat.le_trans (h4 (by omega) d).2 (by decide)
    by_cases e : ew < 21800; · exact Nat.le_trans (h5 (by omega) e).2 (by decide)
    by_cases f : ew < 29000; · exact Nat.le_trans (h6 (by omega) f).2 (by decide)
    by_cases g : ew < 36300; · exact Nat.le_trans (h7 (by omega) g).2 (by decide)
    by_cases i : ew < 43600; · exact Nat.le_trans (h8 (by omega) i).2 (by decide)
    exact Nat.le_trans (h9 (by omega)).2 (by decide)
  · intro a; exact (h1 a).2
  · intro a
    by_cases c : ew < 10900; · exact (h3 a c).2
    by_cases d : ew < 14500; · exact Nat.le_trans (h4 (by omega) d).2 (by decide)
    by_cases e : ew < 21800; · exact Nat.le_trans (h5 (by omega) e).2 (by decide)
    by_cases f : ew < 29000; · exact Nat.le_trans (h6 (by omega) f).2 (by decide)
    by_cases g : ew < 36300; · exact Nat.le_trans (h7 (by omega) g).2 (by decide)
    by_cases i : ew < 43600; · exact Nat.le_trans (h8 (by omega) i).2 (by decide)
    exact Nat.le_trans (h9 (by omega)).2 (by decide)

/-- Beispiel (Nicht-Leerheit, beide Enden der Stufe 2): Von 5 000 auf 5 100 Euro Einheitswert steigt der
    Versicherungswert 2026 um 29,59 Euro, von 4 900 auf 5 000 Euro um 26,63 Euro, von 8 700 auf 8 800 Euro um
    24,05 Euro. -/
example :
    grenzbetrag hundertsaetze2026 5000 = 2959 ∧ grenzbetrag hundertsaetze2026 4900 = 2663 ∧
    grenzbetrag hundertsaetze2026 8700 = 2405 := by
  decide

/-- Die Beitragsgrundlage eines Betriebsführers steigt nie, wenn der Einheitswert sinkt (für beliebige
    Hundertsätze, Mindest- und Höchstgrundlage). -/
theorem bgl_monoton (hs : Hundertsaetze) (mind hoechst a b : Nat) (h : a ≤ b) :
    bgl hs a mind hoechst ≤ bgl hs b mind hoechst := by
  have := vw_monoton hs a b h
  simp only [bgl]
  omega

/-- Befund (für jeden Einheitswert, beide Seiten der Grenze): 2026 gilt in der Kranken- und Pensionsversicherung die
    Mindestbeitragsgrundlage (551,10 Euro) genau bei einem Einheitswert unter 2 100 Euro; ab 2 100 Euro liegt die
    Beitragsgrundlage darüber. Vgl. den Rechtssatz VwGH Ro 2014/08/0036 im Kopf, der den Wortlaut des § 23 Abs 10
    wiedergibt: Die Mindestbeitragsgrundlage greift gerade dann, wenn der Versicherungswert niedriger wäre. -/
theorem mindest_genau (ew : Nat) :
    (ew < 2100 → bgl hundertsaetze2026 ew mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 = mindestKvPv2026) ∧
    (2100 ≤ ew → mindestKvPv2026 < bgl hundertsaetze2026 ew mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026) := by
  have a : versicherungswert hundertsaetze2026 2099 = 53266 := by decide
  have b : versicherungswert hundertsaetze2026 2100 = 55929 := by decide
  have m : mindestKvPv2026 = 55110 := by decide
  have hb : GSVG.Beitragsgrundlage.hbgMonat2026 = 808500 := by decide
  constructor
  · intro h
    have := vw_monoton hundertsaetze2026 ew 2099 (by omega)
    simp only [bgl, m, hb]; omega
  · intro h
    have := vw_monoton hundertsaetze2026 2100 ew h
    simp only [bgl, m, hb]; omega

/-- Befund (für jeden Einheitswert, beide Seiten der Grenze): In der Unfallversicherung ohne Option (Mindestgrundlage
    1 091,21 Euro, sublit ab; bei Option nimmt `BSVG.Beitrag` für den Betriebsbeitrag die Mindestgrundlage der
    Krankenversicherung an, Annahme 4, `uv_option_mindest`) und bei der Option bis zum ersten Einkommensteuerbescheid in der Pensionsversicherung
    (ebenfalls 1 091,21 Euro, sublit ba mit Abs 4a Z 2 lit a) greift die Mindestgrundlage 2026 genau bei einem
    Einheitswert unter 4 100 Euro, fast doppelt so weit hinauf wie in der Kranken- und Pensionsversicherung ohne
    Option (2 100 Euro, `mindest_genau`). -/
theorem uv_mindest_genau (ew : Nat) :
    (ew < 4100 → bgl hundertsaetze2026 ew mindestUv2026 GSVG.Beitragsgrundlage.hbgMonat2026 = mindestUv2026 ∧
      bglOptionVorlaeufig hundertsaetze2026 ew mindestOptionPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 none =
        mindestOptionPv2026) ∧
    (4100 ≤ ew → mindestUv2026 < bgl hundertsaetze2026 ew mindestUv2026 GSVG.Beitragsgrundlage.hbgMonat2026 ∧
      mindestOptionPv2026 <
        bglOptionVorlaeufig hundertsaetze2026 ew mindestOptionPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 none) := by
  have a : versicherungswert hundertsaetze2026 4099 = 106532 := by decide
  have b : versicherungswert hundertsaetze2026 4100 = 109195 := by decide
  have hb : GSVG.Beitragsgrundlage.hbgMonat2026 = 808500 := by decide
  constructor
  · intro h
    have := vw_monoton hundertsaetze2026 ew 4099 (by omega)
    simp only [bglOptionVorlaeufig, bgl, mindestUv2026, mindestOptionPv2026, hb]; omega
  · intro h
    have := vw_monoton hundertsaetze2026 4100 ew h
    simp only [bglOptionVorlaeufig, bgl, mindestUv2026, mindestOptionPv2026, hb]; omega

/-- Befund (für jeden Einheitswert, beide Seiten der Grenze): Die Höchstbeitragsgrundlage 2026 (8 085 Euro) ist genau
    ab einem Einheitswert von 87 900 Euro erreicht; darunter liegt die Beitragsgrundlage unter ihr. -/
theorem hoechst_genau (ew : Nat) :
    (ew < 87900 →
      bgl hundertsaetze2026 ew mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 <
        GSVG.Beitragsgrundlage.hbgMonat2026) ∧
    (87900 ≤ ew →
      bgl hundertsaetze2026 ew mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 =
        GSVG.Beitragsgrundlage.hbgMonat2026) := by
  have a : versicherungswert hundertsaetze2026 87899 = 808480 := by decide
  have b : versicherungswert hundertsaetze2026 87900 = 808906 := by decide
  have m : mindestKvPv2026 = 55110 := by decide
  have hb : GSVG.Beitragsgrundlage.hbgMonat2026 = 808500 := by decide
  constructor
  · intro h
    have := vw_monoton hundertsaetze2026 ew 87899 (by omega)
    simp only [bgl, m, hb]; omega
  · intro h
    have := vw_monoton hundertsaetze2026 87900 ew h
    simp only [bgl, m, hb]; omega

/-- Beispiele (die allgemeinen Sätze an konkreten Einheitswerten 2026): `grenzbetrag_satz` bei 6 000 Euro (Hundertsatz
    der Z 2, 29,59 Euro abgerundet, der Schritt bringt 29,60 Euro), `bgl_monoton` für 5 000 und 10 000 Euro (1 331,65 und
    2 739,13 Euro), `hoechst_genau` auf beiden Seiten der Grenze (87 800 Euro darunter, 87 900 Euro genau die
    Höchstbeitragsgrundlage). -/
example :
    satzBei hundertsaetze2026 6000 / 1000 ≤ grenzbetrag hundertsaetze2026 6000 ∧
    grenzbetrag hundertsaetze2026 6000 ≤ satzBei hundertsaetze2026 6000 / 1000 + 1 ∧
    satzBei hundertsaetze2026 6000 / 1000 = 2959 ∧ grenzbetrag hundertsaetze2026 6000 = 2960 ∧
    bgl hundertsaetze2026 5000 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 ≤
      bgl hundertsaetze2026 10000 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 ∧
    bgl hundertsaetze2026 87800 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 <
      GSVG.Beitragsgrundlage.hbgMonat2026 ∧
    bgl hundertsaetze2026 87900 mindestKvPv2026 GSVG.Beitragsgrundlage.hbgMonat2026 =
      GSVG.Beitragsgrundlage.hbgMonat2026 :=
  ⟨(grenzbetrag_satz hundertsaetze2026 6000).1, (grenzbetrag_satz hundertsaetze2026 6000).2, by decide, by decide,
    bgl_monoton _ _ _ 5000 10000 (by decide), (hoechst_genau 87800).1 (by decide), (hoechst_genau 87900).2 (by decide)⟩

end AustrianLawLean.BSVG.Beitragsgrundlage
