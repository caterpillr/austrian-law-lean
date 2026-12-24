import AustrianLawLean.FinStrG.Geltung

/-!
# Gericht oder Finanzstrafbehörde (§ 53 FinStrG, § 58 Abs 2 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. FinStrG § 53 (`NOR40273562`), § 58
(`NOR40218773`), § 265 (`NOR40279952`). Eine künftige Fassung des § 53 ist im RIS nicht kundgemacht.

Frühere Wertgrenzen (Gericht, in Klammern bei Schmuggel und Eingangsabgaben): 75 000 (37 500) Euro von 2002 bis 2010, 100 000 (50 000) Euro
von 2011 (`NOR40123235`) bis 21. Juli 2023 (`NOR40224325`), 150 000 (75 000) Euro seit 22. Juli 2023 (`NOR40254860`). Spruchsenat: 22 000 (11 000) Euro bis 2010,
33 000 (15 000) Euro seit 2011 (`NOR40123237`, `NOR40205279`), 33 000 (10 000) Euro seit 23. Juli 2019 (`NOR40216020`). Abs 1a gilt seit 23. Juli 2019 (`NOR40216019`; Abs 3 nennt ihn erst seit 1. Jänner 2021, `NOR40224325`), der letzte Satz des Abs 1 seit 2008 (`NOR40088714`, davor `NOR40018922`), Abs 4a seit 2026.

Zitate:
* **§ 53 Abs 1 FinStrG:** „Das Gericht ist zur Ahndung von Finanzvergehen zuständig, wenn das Finanzvergehen
  vorsätzlich begangen wurde und der maßgebliche Wertbetrag, nach dem sich die Strafdrohung richtet
  (strafbestimmender Wertbetrag) 150 000 Euro übersteigt oder wenn die Summe der maßgeblichen
  strafbestimmenden Wertbeträge aus mehreren zusammentreffenden vorsätzlich begangenen Finanzvergehen 150 000
  Euro übersteigt und alle diese Vergehen in die sachliche Zuständigkeit derselben Finanzstrafbehörde fielen.
  Zusammentreffen können nur Finanzvergehen, über die noch nicht rechtskräftig entschieden wurde.“
* **§ 53 Abs 1a FinStrG:** „Zur Ahndung des grenzüberschreitenden Umsatzsteuerbetrugs (§ 40) ist stets das
  Gericht zuständig.“
* **§ 53 Abs 2 FinStrG:** „Im Abs. 1 tritt an die Stelle des Wertbetrages von 150 000 Euro der Wertbetrag von
  75 000 Euro in den Fällen a) des Schmuggels und der Hinterziehung von Eingangs- oder Ausgangsabgaben (§ 35),
  b) der Abgabenhehlerei nach § 37 Abs. 1 mit Sachen oder mit Erzeugnissen aus Sachen, hinsichtlich derer ein
  Schmuggel, eine Verzollungsumgehung oder eine Verkürzung von Eingangs- oder Ausgangsabgaben begangen
  wurde.“
* **§ 53 Abs 3 FinStrG:** „Ist das Gericht nach den Abs. 1, 1a oder 2 zur Ahndung von Finanzvergehen
  zuständig, so ist es auch zur Ahndung von mit diesen zusammentreffenden anderen Finanzvergehen zuständig,
  wenn alle diese Vergehen in die sachliche Zuständigkeit derselben Finanzstrafbehörde fielen.“
* **§ 53 Abs 4a FinStrG:** „Die Zuständigkeit des Gerichts nach den Abs. 1, 1a, 2 oder 3 zur Ahndung von
  Finanzvergehen des Täters begründet auch dessen Zuständigkeit zur Ahndung der Verantwortlichkeit von
  Verbänden für diese Finanzvergehen.“
* **§ 53 Abs 4 FinStrG:** „Die Zuständigkeit des Gerichts zur Ahndung von Finanzvergehen des Täters begründet auch dessen Zuständigkeit zur Ahndung von Finanzvergehen der anderen vorsätzlich an der Tat Beteiligten. Wird jemand nach dieser Bestimmung ausschließlich wegen eines
  sonst in die Zuständigkeit der Finanzstrafbehörde fallenden Finanzvergehens rechtskräftig verurteilt, so sind mit dieser Verurteilung nicht die Folgen einer gerichtlichen Verurteilung, sondern nur die einer Ahndung durch die Finanzstrafbehörde verbunden; dies ist im Urteil festzustellen.“
* **§ 53 Abs 8 FinStrG:** Maßnahmen zur Sicherung der Beweise „sind wegen Unzuständigkeit nicht anfechtbar, wenn sich später die gerichtliche Zuständigkeit herausstellt“.
* **§ 265 Abs 2d FinStrG:** Für Finanzvergehen, „die vor dem 1. Jänner 2021 begangen wurden“, ändert die neue Organisation der Behörden nichts, „wenn das Gericht ausschließlich aufgrund“ dieser Reform zuständig wäre; Abs 2e sagt dasselbe für § 53 Abs 3.
* **§ 53 Abs 5 FinStrG:** „Finanzordnungswidrigkeiten und die selbstverschuldete Berauschung (§ 52) hat das
  Gericht niemals zu ahnden.“
* **§ 53 Abs 6 FinStrG:** „Finanzvergehen, deren Ahndung nicht dem Gericht zukommt, sind von den
  Finanzstrafbehörden zu ahnden.“
* **§ 58 Abs 2 lit a und b FinStrG:** „Die Durchführung der mündlichen Verhandlung und die Fällung des
  Erkenntnisses obliegt, soweit nicht gerichtliche Zuständigkeit gemäß § 53 gegeben ist, einem Spruchsenat (§
  65) als Organ der Finanzstrafbehörde, a) wenn der strafbestimmende Wertbetrag bei den im § 53 Abs. 2
  bezeichneten Finanzvergehen 10 000 Euro, bei allen übrigen Finanzvergehen 33 000 Euro übersteigt, b) wenn
  der Beschuldigte oder ein Nebenbeteiligter die Fällung des Erkenntnisses durch einen Spruchsenat
  beantragt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "FinStrG §53" --gericht Justiz` (70 Treffer), Vwgh (29 Treffer), "FinStrG §265" bei Vfgh (2 Treffer),
am 23. Dezember 2026; Volltext Justiz »§ 53 Abs 1 FinStrG UND Günstigkeitsvergleich« (9). Das Bundesfinanzgericht ist nicht durchsucht.
* **OGH RS0086282:** »Der Verkürzungs-Vorsatz des Täters muss sich auf die Höhe des (außerhalb des Tatbestands
  gelegenen) strafbestimmenden Wertbetrages nicht erstrecken; genug daran, dass die tatbestandsmäßige
  Verkürzung als solche (dem Grunde nach) vorsätzlich bewirkt wurde.« Darum ist der Wertbetrag hier eine
  objektive Eingabe (`Vergehen.wertCent`), ohne Vorsatzbezug.
* **OGH RS0086992:** »Bei der Abgrenzung der gerichtlichen von der finanzstrafbehördlichen ‚Zuständigkeit‘ zur
  Ahndung von Finanzvergehen in § 53 FinStrG geht es nicht um eine Frage der prozessualen Kompetenz, sondern um
  die gerichtliche Strafbarkeit der betreffenden Delikte überhaupt, also um eine Frage des materiellen
  Rechts.«

* **OGH 13 Os 47/25y vom 15. 10. 2025** (Entscheidungstext `JJT_20251015_OGH0002_0130OS00047_25Y0000_000`, Rz 5 bis 11): § 4 Abs 2 gilt auch für die Wertgrenzen. »Da die angefochtene Entscheidung am 24. September 2024 gefällt wurde, richtete sich die Zuständigkeit des Gerichts
  zur Ahndung der in Rede stehenden Finanzvergehen somit im Sinn des § 4 Abs 2 FinStrG nach der für den Angeklagten günstigeren Fassung des § 53 FinStrG BGBl I 2023/110.« Für Taten vor 2021 prüft der OGH nach § 265 Abs 2d und 2e die örtliche und sachliche Zuständigkeit derselben Behörde. **RS0135543:** abzustellen ist »auf
  die erstinstanzliche Kompetenz«; **RS0135544:** Das ist ein »positives Tatbestandserfordernis«, zu dem es Feststellungen braucht.
* **VfGH G 94/2017** (ECLI:AT:VFGH:2017:G94.2017): Die Weitergeltung der alten, niedrigeren Grenzen für anhängige Verfahren verstieß gegen Art 7 EMRK; mit der Anhebung wurde »nicht bloß eine Zuständigkeitsverschiebung hinsichtlich der Ahndung von Finanzvergehen bewirkt«, § 53 ist auch materielles Recht.
* **OGH RS0111319:** Beteiligter nach Abs 4 ist auch ein Mittäter oder Nebentäter. **RS0086892:** Wird das Verfahren gegen ihn abgetrennt, fällt es nicht an die Finanzstrafbehörde zurück. **RS0131253:** Abs 3 setzt ein Finanzvergehen »vom selben Angeklagten« voraus, das nach Abs 1 oder 2 vor das Gericht gehört.
* **OGH 13 Os 40/26w vom 22. 7. 2026** (Entscheidungstext `JJT_20260722_OGH0002_0130OS00040_26W0000_000`, Rz 17 bis 20) und **RS0134213:** Abs 4 erfasst den Verband nicht, »weil der Verband kein „vorsätzlich an der Tat Beteiligter“ ist«; Abs 4a knüpft nur an die Zuständigkeit für den Täter nach Abs 1, 1a, 2 oder 3 an.
* **OGH RS0086786:** Das Gericht muss auch »bei der Urteilsfällung« noch zuständig sein, sonst ist wegen Unzuständigkeit freizusprechen.

* **OGH 13 Os 2/18w vom 9. 5. 2018, RS0132042** (Entscheidungstext `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJT_20180509_OGH0002_0130OS00002_18W0000_000`):
  »Treffen (wie hier) Finanzvergehen nach § 35 Abs 1 bis 3 FinStrG mit solchen nach § 44 Abs 1 FinStrG zusammen,
  ist die originäre gerichtliche Zuständigkeit dann gegeben, wenn entweder die Summe der strafbestimmenden
  Wertbeträge die Zuständigkeitsgrenze des § 53 Abs 1 FinStrG oder der auf die Finanzvergehen nach § 35 Abs 1
  bis 3 FinStrG entfallende strafbestimmende Wertbetrag jene des § 53 Abs 2 FinStrG übersteigt« (mit Verweis auf
  Lässig in WK² FinStrG § 53 Rz 14). Das Modell rechnet das als `summeUeberGrenze`.
* **OGH 13 Os 58/13y vom 19. 11. 2013, RS0129114** (Entscheidungstext `JJT_20131119_OGH0002_0130OS00058_13Y0000_000`,
  ECLI:AT:OGH0002:2013:0130OS00058.13Y.1119.000). Der Fall betraf acht Hinterziehungen nach § 33 (Umsatzsteuer und Einkommensteuer, je vier Veranlagungsjahre), »deren strafbestimmende Wertbeträge zwar insgesamt, nicht jedoch je für sich die [...] Grenze für die gerichtliche Zuständigkeit [...] übersteigen« (damals 100 000 Euro). Der Rechtssatz (`ECLI:AT:OGH0002:2013:RS0129114`): »Zusammenrechnung der Abgabenbeträge bei
  mehreren Finanzvergehen setzt nach § 53 Abs 1 FinStrG voraus, dass alle diese von einem Täter vorsätzlich
  begangenen Finanzvergehen in die örtliche und sachliche Zuständigkeit derselben Finanzstrafbehörde fielen, womit
  ausschließlich die gleiche gesetzliche sachliche und örtliche Zuständigkeit der Finanzstrafbehörde erster Instanz
  gemeint ist.« Das stützt die Eingabe `dieselbe`. Die Zusammenrechnung von Umsatzsteuer und Einkommensteuer (verschiedene
  Abgabenarten, beide § 33) setzt der OGH dabei voraus, entscheidet sie aber nicht: Er weist die Nichtigkeitsbeschwerde
  der Staatsanwaltschaft zurück, weil Feststellungen zur Zuständigkeit derselben Finanzstrafbehörde fehlten
  (`gemischte_abgabenarten_summe` rechnet nach dem Wortlaut von § 53 Abs 1 und diesem Verständnis).
  Dazu OGH 13 Os 86/15v vom 23. 9. 2015 und 13 Os 80/18s (RS0130300): »Da die abgabenbehördliche Kompetenz
  grundsätzlich die finanzstrafbehördliche nach sich zieht (§ 58 Abs 1 FinStrG), hindert im Regelungsbereich des § 58
  Abs 1 lit f FinStrG ein Wohnsitzwechsel des Abgabepflichtigen nur dann die Zusammenrechung der strafbestimmenden
  Wertbeträge (§ 53 Abs 1 erster Satz FinStrG), wenn vor diesem Wechsel von der damals zuständig gewesenen
  Abgabenbehörde ein Finanzstrafverfahren eingeleitet worden ist« (Schreibweise „Zusammenrechung“ wie im RIS).
* **Abgefragt (Issue #42, Stand 9. 12. 2026):** `ris.py judikatur "FinStrG §53"` Justiz (alle 70 Rechtssätze
  durchgesehen), Volltextsuche Justiz mit ‚Abgabenhehlerei‘, ‚Zusammenrechnung‘, ‚strafbestimmende Wertbeträge‘,
  ‚Zoll‘, ‚Umsatzsteuer‘ (auch mit dem Feld Norm § 53 Abs 1 und Abs 2) und Vwgh mit ‚Zusammenrechnung strafbestimmende
  Wertbeträge‘: keine Entscheidung, die eine Gruppe mit Abgabenhehlerei (§ 37 Abs 1 lit b) oder mit
  Abgabenhinterziehung nach § 33 zusammen mit Eingangsabgabenvergehen zusammenrechnet. Die älteren Rechtssätze
  zu § 53 Abs 1 lit b (etwa RS0086538, RS0086835) betreffen die frühere Fassung des Absatzes.

## Befunde

* **Für die Grenze zum Gericht zählt der Tag der Entscheidung erster Instanz** (`entscheidungstag_ist_am_guenstigsten`, `organ_grenztage_2023`): Diese Beträge sind seit 2002 nur gestiegen, der spätere ist also nie ungünstiger. Wer 2022 vorsätzlich 120 000 Euro hinterzogen hat, wäre am 21. Juli 2023 vor Gericht gestanden, seit 22. Juli
  2023 entscheidet der Spruchsenat.
* **Der kleine Helfer kommt mit vor Gericht, aber ohne die Folgen einer gerichtlichen Verurteilung** (`beteiligter_beispiele`).
* **Grenze ist „übersteigt“ (`grenze_150000`):** 150 000 Euro sind noch Sache der Finanzstrafbehörde, 150 000,01
  Euro schon des Gerichts (bei Vorsatz). Bei Schmuggel und Hinterziehung von Eingangs- oder Ausgangsabgaben
  gilt dasselbe mit 75 000 Euro (`grenze_75000`).
* **Zusammenrechnung (`zusammenrechnung_beispiel`, `gruppe_monoton`):** Zwei vorsätzliche Hinterziehungen mit je
  100 000 Euro sind einzeln Sache der Finanzstrafbehörde, gemeinsam (Summe 200 000 Euro, dieselbe Finanzstrafbehörde)
  Sache des Gerichts; ein weiteres Finanzvergehen macht die Gruppe nie „milder“.
* **Zeitpunkt (`rechtskraeftig_zaehlt_nicht`, `rechtskraeftig_zieht_nicht_mit`):** Ein schon rechtskräftig
  entschiedenes Finanzvergehen zählt weder für die Summe noch zieht es nach Abs 3 andere Vergehen zum
  Gericht mit (§ 53 Abs 1 letzter Satz: nur noch nicht rechtskräftig entschiedene Finanzvergehen „zusammentreffen“).
* **Fahrlässigkeit allein nie Gericht (`fahrlaessig_allein_nie_gericht`);** außer es greift § 53 Abs 3 mit einem
  anderen, vorsätzlichen Vergehen (`abs3_zieht_fahrlaessiges_mit`).
* **Finanzordnungswidrigkeiten nie Gericht (`finanzordnungswidrigkeit_nie_gericht`),** auch nicht nach Abs 3.
* **Grenzüberschreitender Umsatzsteuerbetrug seit 23. Juli 2019 immer Gericht (`ustbetrug_immer_gericht`, `ustbetrug_grenztage`).**
* **Schwellen bei § 53 Abs 2 (`abs2_schwellen_niedriger`, `abs2_gericht_nie_milder`):** Beide Schwellen liegen
  niedriger (75 000 statt 150 000 Euro; 10 000 statt 33 000 Euro); was bei gewöhnlichen Vergehen schon zum Gericht
  gehört, gehört bei § 53 Abs 2 mit demselben Betrag erst recht dorthin.

**Annahmen und Lesart:** Die Summenregel (Abs 1 letzter Halbsatz) rechnet das Modell nach OGH 13 Os 2/18w
(RS0132042, siehe Rechtsprechung): Gericht, wenn die Summe aller Wertbeträge 150 000 Euro oder der Teil der Fälle
nach Abs 2 allein 75 000 Euro übersteigt. Das war früher anders gerechnet (je Art getrennt; die Summe der übrigen
Fälle gegen 150 000 Euro). Entschieden hat der OGH den Fall Schmuggel mit vorsätzlichem Eingriff in Monopolrechte
(§ 44 Abs 1); die Übertragung auf andere gemischte Gruppen (etwa Zollhinterziehung mit Hinterziehung von
Umsatzsteuer) folgt dem Wortlaut („Summe der maßgeblichen strafbestimmenden Wertbeträge“), ist aber nicht
ausdrücklich entschieden. Issue #42, teilweise: Für gleichartige Gruppen aus Umsatz- und Einkommensteuer (beide § 33) geht 13 Os 58/13y von der Zusammenrechnung aus (ohne sie ausdrücklich zu entscheiden);
für § 33 zusammen mit § 35 oder § 37 Abs 1 ist keine Entscheidung gefunden. Die Gruppe des Abs 2 (`Art.eingangsAusgangsabgaben`) umfasst nach dem Wortlaut beide
Fälle: lit a (Schmuggel und Hinterziehung von Eingangs- oder Ausgangsabgaben nach § 35) und lit b
(Abgabenhehlerei nach § 37 Abs 1 mit Sachen, hinsichtlich derer ein Schmuggel, eine Verzollungsumgehung oder
eine Verkürzung von Eingangs- oder Ausgangsabgaben begangen wurde). Das Modell behandelt beide gleich; ob die
Hehlerei im Bedingungsfall (Vortat nach lit b) vorliegt, ist Eingabe (`art`). Die Entscheidung 13 Os 2/18w
betrifft nur § 35, nicht § 37. ‚Dieselbe Finanzstrafbehörde‘ ist ein Parameter der Gruppe.

## Nicht modelliert

* Zusammentreffen mit gerichtlich strafbaren Handlungen nach dem StGB (Abs 7), Wertbetrag im Einzelnen (siehe `FinStrG/Strafrahmen.lean`). Die Finanzstrafbehörden, § 58 Abs 1 und die Antragsfrist stehen in `Behoerden`, die Senate in `Spruchsenate`.
* Vergleich in der ‚Gesamtauswirkung‘ (§ 4 Abs 2): Verglichen werden hier nur die Wertgrenzen, wie in 13 Os 47/25y. Dass das spätere Recht aus anderen Gründen strenger ist, bleibt außer Betracht.
* Zweiter Rechtsgang: Hebt eine höhere Instanz auf und wird neu entschieden, sagt § 4 Abs 2 nicht, ob die erste oder die neue Entscheidung zählt; der Tag ist Eingabe.
* Für Verfahren, die am 1. Jänner 2011 anhängig waren, ließ § 265 Abs 1p die alten Wertgrenzen der §§ 53 und 58 Abs 2 weitergelten. Der Verfassungsgerichtshof hat das aufgehoben (G 94/2017, siehe Rechtsprechung). Dass bis dahin danach entschieden wurde, bildet `organNachRecht` für die Jahre 2011 bis 2017 nicht ab.
* § 265 Abs 2c (alte Taten, die nur wegen der Behördenreform vor den Spruchsenat kämen) steht in `Uebergang.spruchsenatNach2c`.

## Auslegung

* **Spruchsenat bei alten Taten:** Welche Grenze gilt, ist nicht entschieden. Lesart 1 (`organNachRecht`): jene am Tag der Entscheidung, weil die Besetzung Verfahrensrecht ist. Lesart 2 (`organMitSenatsgrenzeNachTatzeit`): die günstigere, weil der Senat eine Freiheitsstrafe verhängen kann. Beispiel: Schmuggel um 12 000 Euro vom
  März 2019, entschieden 2020 (`senatsgrenze_lesarten`). 13 Os 47/25y betrifft nur die Grenze zum Gericht. Die in G 94/2017 aufgehobene Übergangsregel galt auch für Spruchsenate, begründet ist die Aufhebung aber mit der gerichtlichen Strafbarkeit.
* **Umsatzsteuerbetrug von 23. Juli 2019 bis Ende 2020:** Nach dem Wortlaut des Abs 3 zog er andere Vergehen nicht mit; so rechnet `organNachRecht`. Gegenlesart: Abs 1a wurde dort nur vergessen (`ustbetrug_grenztage`).
* **Verband bei Taten vor 2026:** Ob Abs 4a gilt, ist `offen` (`verbandBeimGericht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53, 58 Abs 2, 265 Abs 2d und 2e FinStrG, OGH RS0086282, RS0086992, 13 Os 47/25y | `entscheidungstag_ist_am_guenstigsten`, `organ_grenztage_2023`, `senatsgrenze_lesarten`, `ustbetrug_grenztage`, `alte_taten_verschiedene_finanzaemter`, `beteiligter_beispiele`, `gruppe_monoton`, `finanzordnungswidrigkeit_nie_gericht`, `ustbetrug_immer_gericht`, `zusammenrechnung_beispiel`

namespace AustrianLawLean.FinStrG.Zustaendigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-- Art des Finanzvergehens für die Wertgrenzen: § 53 Abs 2 senkt die Grenze bei Schmuggel, Hinterziehung
    von Eingangs- oder Ausgangsabgaben und Abgabenhehlerei nach § 37 Abs 1. -/
inductive Art where
  /-- Alle übrigen Finanzvergehen (etwa Abgabenhinterziehung nach § 33). -/
  | sonstige
  /-- § 53 Abs 2: Schmuggel, Hinterziehung von Eingangs- oder Ausgangsabgaben, Abgabenhehlerei. -/
  | eingangsAusgangsabgaben
  deriving DecidableEq, Repr

/-- Wer ahndet? -/
inductive Organ where
  /-- § 53: das Gericht. -/
  | gericht
  /-- § 58 Abs 2 lit a: Spruchsenat wegen des Wertbetrags (Freiheitsstrafe möglich, § 15 Abs 3). -/
  | spruchsenatWertbetrag
  /-- § 58 Abs 2 lit b: Spruchsenat auf Antrag (ohne Freiheitsstrafe, § 15 Abs 3). -/
  | spruchsenatAufAntrag
  /-- Finanzstrafbehörde ohne Spruchsenat (§ 53 Abs 6). -/
  | finanzstrafbehoerde
  deriving DecidableEq, Repr

/-- Ein Finanzvergehen, dessen Zuständigkeit geprüft wird. Beträge in Cent. -/
structure Vergehen where
  /-- Strafbestimmender Wertbetrag in Cent (objektive Höhe; OGH RS0086282). -/
  wertCent : Nat
  /-- § 53 Abs 1: vorsätzlich begangen. -/
  vorsaetzlich : Bool
  /-- Art für die Wertgrenzen (§ 53 Abs 2). -/
  art : Art := .sonstige
  /-- § 53 Abs 5: Finanzordnungswidrigkeit (nie Gericht). -/
  finanzordnungswidrigkeit : Bool := false
  /-- § 53 Abs 1 letzter Satz: Über das Vergehen wurde noch nicht rechtskräftig entschieden. -/
  nochNichtRechtskraeftig : Bool := true
  /-- § 53 Abs 1a: grenzüberschreitender Umsatzsteuerbetrug (§ 40). -/
  ustBetrug : Bool := false
  deriving DecidableEq, Repr

/-- Die vier Wertgrenzen der §§ 53 Abs 1 und 2, 58 Abs 2 lit a in Cent und die Regeln über den Umsatzsteuerbetrug, die von der Fassung abhängen. -/
structure Grenzen where
  /-- § 53 Abs 1: Gericht. -/
  gericht : Nat
  /-- § 53 Abs 2: Gericht bei Schmuggel, Eingangs- und Ausgangsabgaben und solcher Hehlerei. -/
  gerichtZoll : Nat
  /-- § 58 Abs 2 lit a: Spruchsenat. -/
  senat : Nat
  /-- § 58 Abs 2 lit a: Spruchsenat bei den im § 53 Abs 2 bezeichneten Finanzvergehen. -/
  senatZoll : Nat
  /-- Abs 1a gilt: Umsatzsteuerbetrug gehört stets vor das Gericht (seit 23. Juli 2019). -/
  abs1a : Bool
  /-- Abs 3 nennt auch Abs 1a: Umsatzsteuerbetrug zieht andere Finanzvergehen mit (seit 1. Jänner 2021). -/
  abs3Mit1a : Bool
  deriving DecidableEq, Repr

/-- Die Grenzen seit 22. Juli 2023: 150 000 und 75 000 Euro für das Gericht, 33 000 und 10 000 Euro für den Spruchsenat. -/
def grenzenHeute : Grenzen := ⟨15000000, 7500000, 3300000, 1000000, true, true⟩

/-- Die Grenzen nach dem Recht des Tages `tag`; `none` vor 2002 (Schillingbeträge, nicht verglichen). Zum maßgeblichen Tag `organNachRecht`. -/
def grenzenAm (tag : Datum) : Option Grenzen :=
  if !seit .euro2002 tag then none
  else if !seit .novelle2011 tag then some ⟨7500000, 3750000, 2200000, 1100000, false, false⟩
  else if !seit .umsatzsteuerbetrug2019 tag then some ⟨10000000, 5000000, 3300000, 1500000, false, false⟩
  else if !seit .verjaehrung2023 tag then some ⟨10000000, 5000000, 3300000, 1000000, true, seit .organisation2021 tag⟩
  else some grenzenHeute

/-- § 53 Abs 1 und 2: Wertgrenze für das Gericht in Cent. -/
def gerichtsGrenzeCent (g : Grenzen) : Art → Nat
  | .sonstige => g.gericht
  | .eingangsAusgangsabgaben => g.gerichtZoll

/-- § 58 Abs 2 lit a: Wertgrenze für den Spruchsenat in Cent. -/
def spruchsenatGrenzeCent (g : Grenzen) : Art → Nat
  | .sonstige => g.senat
  | .eingangsAusgangsabgaben => g.senatZoll

/-- § 53 Abs 1: Das einzelne Finanzvergehen ist vorsätzlich und sein Wertbetrag übersteigt die Grenze.
    Finanzordnungswidrigkeiten sind ausgenommen (Abs 5). -/
def einzelnGericht (g : Grenzen) (v : Vergehen) : Bool :=
  v.vorsaetzlich && !v.finanzordnungswidrigkeit && decide (gerichtsGrenzeCent g v.art < v.wertCent)

/-- § 53 Abs 1 letzter Satz: Zählt das Vergehen für die Zusammenrechnung mit? Vorsätzlich, keine
    Finanzordnungswidrigkeit, noch nicht rechtskräftig entschieden. -/
def zaehlt (v : Vergehen) : Bool :=
  v.vorsaetzlich && !v.finanzordnungswidrigkeit && v.nochNichtRechtskraeftig

/-- Summe der Wertbeträge der mitzählenden Vergehen einer Art (Cent). -/
def summeArt (a : Art) : List Vergehen → Nat
  | [] => 0
  | v :: vs => (if zaehlt v && decide (v.art = a) then v.wertCent else 0) + summeArt a vs

/-- § 53 Abs 1 (Summe) mit Abs 2, nach OGH 13 Os 2/18w (RS0132042; Schmuggel mit Eingriff in Monopolrechte):
    Das Gericht ist zuständig, wenn die Summe aller mitzählenden Wertbeträge (beider Arten zusammen) die Grenze des Abs 1
    (heute 150 000 Euro) übersteigt oder der auf Eingangs- und Ausgangsabgaben entfallende Teil allein jene des Abs 2 (heute 75 000 Euro). Setzt
    voraus, dass alle in die Zuständigkeit derselben Finanzstrafbehörde fielen. -/
def summeUeberGrenze (g : Grenzen) (vs : List Vergehen) : Bool :=
  decide (gerichtsGrenzeCent g .sonstige < summeArt .sonstige vs + summeArt .eingangsAusgangsabgaben vs) ||
  decide (gerichtsGrenzeCent g .eingangsAusgangsabgaben < summeArt .eingangsAusgangsabgaben vs)

/-- Gibt es in der Gruppe ein Vergehen, das für sich zur gerichtlichen Zuständigkeit führt (Abs 1, 1a, 2)?
    Nur Vergehen, über die noch nicht rechtskräftig entschieden wurde, „treffen zusammen“ (Abs 1
    letzter Satz) und können daher andere nach Abs 3 mitziehen. Ein Umsatzsteuerbetrug zieht erst mit, seit Abs 3 auch Abs 1a nennt. -/
def gruppeHatGerichtsfall (g : Grenzen) (vs : List Vergehen) : Bool :=
  vs.any fun v =>
    !v.finanzordnungswidrigkeit && v.nochNichtRechtskraeftig && (einzelnGericht g v || (g.abs3Mit1a && v.ustBetrug))

/-- Ist das Gericht für die Gruppe zuständig (Abs 1, 1a, 2 und die Summenregel; für die Mitglieder
    zusammen mit Abs 3)? `dieselbe`: Alle Vergehen fielen in die sachliche Zuständigkeit derselben
    Finanzstrafbehörde. -/
def gruppeGericht (g : Grenzen) (dieselbe : Bool) (vs : List Vergehen) : Bool :=
  gruppeHatGerichtsfall g vs || (dieselbe && summeUeberGrenze g vs)

/-- § 53 und § 58 Abs 2: Wer ahndet das Vergehen `v` der Gruppe `vs`? Das Gericht, wenn `v` selbst die
    Grenze übersteigt (Abs 1, 1a, 2) oder, bei derselben Finanzstrafbehörde, die Gruppe (Abs 1 Summe,
    Abs 3); nie bei Finanzordnungswidrigkeiten (Abs 5). Sonst der Spruchsenat über der Grenze des § 58 Abs 2 lit a
    oder auf Antrag (lit b), sonst die Finanzstrafbehörde. `g` sind die Wertgrenzen des anzuwendenden Rechts. -/
def organMit (g : Grenzen) (v : Vergehen) (vs : List Vergehen) (dieselbe spruchsenatAntrag : Bool) : Organ :=
  if !v.finanzordnungswidrigkeit && (einzelnGericht g v || (g.abs1a && v.ustBetrug) ||
      (dieselbe && gruppeGericht g true vs)) then .gericht
  else if decide (spruchsenatGrenzeCent g v.art < v.wertCent) then .spruchsenatWertbetrag
  else if spruchsenatAntrag then .spruchsenatAufAntrag
  else .finanzstrafbehoerde

/-- `organMit` mit den Wertgrenzen seit 22. Juli 2023. Für früheres Recht `organNachRecht`. -/
def organ (v : Vergehen) (vs : List Vergehen) (dieselbe spruchsenatAntrag : Bool) : Organ := organMit grenzenHeute v vs dieselbe spruchsenatAntrag

/-- Befund (§ 53 Abs 1): 150 000 Euro (15 000 000 Cent) sind noch nicht Sache des Gerichts, 150 000,01 Euro
    schon; nicht bei Fahrlässigkeit. -/
theorem grenze_150000 :
    organ { wertCent := 15000000, vorsaetzlich := true } [{ wertCent := 15000000, vorsaetzlich := true }]
      true false = .spruchsenatWertbetrag ∧
    organ { wertCent := 15000001, vorsaetzlich := true } [{ wertCent := 15000001, vorsaetzlich := true }]
      true false = .gericht ∧
    organ { wertCent := 15000001, vorsaetzlich := false } [{ wertCent := 15000001, vorsaetzlich := false }]
      true false = .spruchsenatWertbetrag := by
  decide

/-- Befund (§ 53 Abs 2): Bei Hinterziehung von Eingangsabgaben genügen 75 000,01 Euro für das Gericht. -/
theorem grenze_75000 :
    let a : Vergehen := { wertCent := 7500000, vorsaetzlich := true, art := .eingangsAusgangsabgaben }
    let b : Vergehen := { a with wertCent := 7500001 }
    organ a [a] true false = .spruchsenatWertbetrag ∧ organ b [b] true false = .gericht := by
  decide

/-- Befund: Zwei vorsätzliche Hinterziehungen von je 100 000 Euro: einzeln Finanzstrafbehörde (Spruchsenat
    wegen des Wertbetrags über 33 000 Euro), zusammen bei derselben Finanzstrafbehörde Gericht; bei
    verschiedenen Finanzstrafbehörden bleibt es bei der Behörde. -/
theorem zusammenrechnung_beispiel :
    let a : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    organ a [a] true false = .spruchsenatWertbetrag ∧
    organ a [a, a] true false = .gericht ∧
    organ a [a, a] false false = .spruchsenatWertbetrag := by
  decide

/-- Befund (OGH 13 Os 2/18w, gemischte Gruppe; nur bei derselben Finanzstrafbehörde, was seit 2021 für Zoll und Umsatzsteuer im Inland nicht zutrifft, siehe `Behoerden`): 70 000 Euro Zollhinterziehung (unter 75 000) und 100 000 Euro
    sonstige Hinterziehung (unter 150 000) sind einzeln Sache der Behörde, zusammen (170 000 Euro, dieselbe
    Finanzstrafbehörde) Sache des Gerichts; 50 000 Euro Zoll mit 70 000 Euro sonstiger Hinterziehung (zusammen 120 000 Euro)
    bleiben bei der Behörde; 80 000 Euro Zoll sind schon für sich allein Gericht. -/
theorem gemischte_gruppe_gesamtsumme :
    let zoll : Vergehen := { wertCent := 7000000, vorsaetzlich := true, art := .eingangsAusgangsabgaben }
    let sonst : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    let zoll50 : Vergehen := { zoll with wertCent := 5000000 }
    let ust70 : Vergehen := { sonst with wertCent := 7000000 }
    let zoll80 : Vergehen := { zoll with wertCent := 8000000 }
    organ zoll [zoll, sonst] true false = .gericht ∧
    organ sonst [zoll, sonst] true false = .gericht ∧
    organ zoll50 [zoll50, ust70] true false = .spruchsenatWertbetrag ∧
    organ zoll80 [zoll80] true false = .gericht := by
  decide

/-- Befund (Wortlaut § 53 Abs 1; OGH 13 Os 58/13y, RS0129114, setzt es voraus, ohne es auszusprechen): Hinterziehungen von Umsatzsteuer und Einkommensteuer
    (beide § 33, hier Art `sonstige`) werden über die Abgabenarten hinweg zusammengerechnet: 60 000 und 100 000 Euro
    sind einzeln bei der Behörde, zusammen (160 000 Euro) beim Gericht; 60 000 und 80 000 Euro (140 000 Euro) bleiben
    beim Spruchsenat (über 33 000 Euro, nicht Gericht); bei nicht derselben Finanzstrafbehörde gibt es keine Zusammenrechnung. -/
theorem gemischte_abgabenarten_summe :
    let ust : Vergehen := { wertCent := 6000000, vorsaetzlich := true }
    let est : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    let est80 : Vergehen := { est with wertCent := 8000000 }
    organ ust [ust, est] true false = .gericht ∧
    organ ust [ust, est80] true false = .spruchsenatWertbetrag ∧
    organ ust [ust, est] false false = .spruchsenatWertbetrag := by
  decide

/-- Befund (§ 53 Abs 1 letzter Satz): Ein schon rechtskräftig entschiedenes Vergehen zählt nicht mit: das
    zweite Vergehen im Beispiel bleibt dann bei der Finanzstrafbehörde. -/
theorem rechtskraeftig_zaehlt_nicht :
    let a : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    let b : Vergehen := { a with nochNichtRechtskraeftig := false }
    organ a [a, b] true false = .spruchsenatWertbetrag := by
  decide

/-- Befund (§ 53 Abs 1 letzter Satz, Abs 3): Ein schon rechtskräftig entschiedenes großes Vergehen zieht
    ein zusammentreffendes kleines vorsätzliches nicht zum Gericht. -/
theorem rechtskraeftig_zieht_nicht_mit :
    let gross : Vergehen := { wertCent := 20000000, vorsaetzlich := true, nochNichtRechtskraeftig := false }
    let klein : Vergehen := { wertCent := 100000, vorsaetzlich := true }
    organ klein [gross, klein] true false = .finanzstrafbehoerde := by
  decide

/-- Hilfssatz: Die Summe je Art wächst nie, wenn man ein Vergehen hinzufügt. -/
theorem summeArt_mono (a : Art) (v : Vergehen) (vs : List Vergehen) :
    summeArt a vs ≤ summeArt a (v :: vs) := by
  simp only [summeArt]
  omega

/-- Befund: Fügt man einer Gruppe ein Finanzvergehen hinzu, wird das Gericht nie unzuständig. -/
theorem gruppe_monoton (g : Grenzen) (d : Bool) (v : Vergehen) (vs : List Vergehen)
    (h : gruppeGericht g d vs = true) : gruppeGericht g d (v :: vs) = true := by
  have h1 := summeArt_mono .sonstige v vs
  have h2 := summeArt_mono .eingangsAusgangsabgaben v vs
  simp only [gruppeGericht, gruppeHatGerichtsfall, summeUeberGrenze, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq, List.any_cons] at h ⊢
  rcases h with h | h
  · left; right; exact h
  · right
    refine ⟨h.1, ?_⟩
    rcases h.2 with h | h
    · left; omega
    · right; omega

/-- Hilfssatz: Das Gericht ahndet nur, wenn keine Finanzordnungswidrigkeit vorliegt und einer der Gründe
    des § 53 greift. -/
theorem organ_gericht_bedingung {g : Grenzen} {v : Vergehen} {vs : List Vergehen} {d a : Bool}
    (h : organMit g v vs d a = .gericht) :
    (!v.finanzordnungswidrigkeit && (einzelnGericht g v || (g.abs1a && v.ustBetrug) ||
      (d && gruppeGericht g true vs))) = true := by
  unfold organMit at h
  split at h
  · assumption
  · split at h <;> (try split at h) <;> simp at h

/-- Befund (§ 53 Abs 5): Eine Finanzordnungswidrigkeit ahndet nie das Gericht, auch nicht über Abs 3. -/
theorem finanzordnungswidrigkeit_nie_gericht (g : Grenzen) (v : Vergehen) (vs : List Vergehen) (d a : Bool)
    (h : v.finanzordnungswidrigkeit = true) : organMit g v vs d a ≠ .gericht := by
  intro hg
  have := organ_gericht_bedingung hg
  simp [h] at this

/-- Befund (§ 53 Abs 1): Ein nicht vorsätzliches Vergehen allein ist nie Sache des Gerichts, außer es ist
    grenzüberschreitender Umsatzsteuerbetrug (Abs 1a, dort kein Vorsatzerfordernis im Wortlaut). -/
theorem fahrlaessig_allein_nie_gericht (g : Grenzen) (v : Vergehen) (a : Bool) (h : v.vorsaetzlich = false)
    (hu : v.ustBetrug = false) : organMit g v [v] true a ≠ .gericht := by
  intro hg
  have := organ_gericht_bedingung hg
  simp [einzelnGericht, gruppeGericht, gruppeHatGerichtsfall, summeUeberGrenze, summeArt, zaehlt,
    h, hu] at this

/-- Befund (§ 53 Abs 3): Ein vorsätzliches Vergehen über der Grenze zieht ein zusammentreffendes
    fahrlässiges Vergehen derselben Finanzstrafbehörde mit; dieses ist allein bei der Behörde. -/
theorem abs3_zieht_fahrlaessiges_mit :
    let gross : Vergehen := { wertCent := 20000000, vorsaetzlich := true }
    let klein : Vergehen := { wertCent := 100000, vorsaetzlich := false }
    organ klein [gross, klein] true false = .gericht ∧
    organ klein [klein] true false = .finanzstrafbehoerde ∧
    organ klein [gross, klein] false false = .finanzstrafbehoerde := by
  decide

/-- Befund (§ 53 Abs 1a): Grenzüberschreitender Umsatzsteuerbetrug ist stets Sache des Gerichts, auch bei
    kleinstem Betrag, sobald Abs 1a gilt (`hg`; seit 23. Juli 2019, `ustbetrug_grenztage`). -/
theorem ustbetrug_immer_gericht (g : Grenzen) (v : Vergehen) (vs : List Vergehen) (d a : Bool)
    (h : v.ustBetrug = true) (hg : g.abs1a = true) (hf : v.finanzordnungswidrigkeit = false) : organMit g v vs d a = .gericht := by
  simp [organMit, h, hg, hf]

/-- Befund: Die Grenzen bei Eingangs- und Ausgangsabgaben liegen nie höher als sonst, in keiner Fassung seit 2002. -/
theorem abs2_schwellen_niedriger (tag : Datum) (g : Grenzen) (h : grenzenAm tag = some g) : g.gerichtZoll < g.gericht ∧ g.senatZoll < g.senat := by
  unfold grenzenAm at h
  repeat' split at h
  all_goals simp at h
  all_goals subst h
  all_goals simp [grenzenHeute]

/-- Befund: Was als gewöhnliches vorsätzliches Vergehen über der Gerichtsgrenze liegt, liegt mit demselben
    Betrag auch als Vergehen nach § 53 Abs 2 darüber (nie umgekehrt milder). -/
theorem abs2_gericht_nie_milder (w : Nat) (v : Bool) :
    einzelnGericht grenzenHeute { wertCent := w, vorsaetzlich := v } = true →
    einzelnGericht grenzenHeute { wertCent := w, vorsaetzlich := v, art := .eingangsAusgangsabgaben } = true := by
  intro h
  simp [einzelnGericht, gerichtsGrenzeCent, grenzenHeute] at h ⊢
  exact ⟨h.1, decide_eq_true (by have := of_decide_eq_true h.2; omega)⟩

/-- Nicht-Leerheit: jeder Ausgang von `organ` kommt vor (auch der Spruchsenat auf Antrag). -/
theorem beispiele_organ :
    let v : Vergehen := { wertCent := 1000000, vorsaetzlich := true }
    organ v [v] true false = .finanzstrafbehoerde ∧
    organ v [v] true true = .spruchsenatAufAntrag ∧
    organ { v with wertCent := 3300001 } [{ v with wertCent := 3300001 }] true false = .spruchsenatWertbetrag ∧
    organ { v with wertCent := 3300000 } [{ v with wertCent := 3300000 }] true false = .finanzstrafbehoerde ∧
    organ { v with wertCent := 20000000 } [{ v with wertCent := 20000000 }] true false = .gericht := by
  decide

/-- Vier Fälle, in denen nur eine einzelne Regel den Ausschlag gibt: die Spruchsenatsgrenze beim Schmuggel auf den Cent (10 000 Euro); zweimal 50 000 Euro Schmuggel, zusammen über 75 000, aber nicht über 150 000 Euro;
    und ein Umsatzsteuerbetrug, der nach Abs 3 ein kleines Vergehen derselben Finanzstrafbehörde vor das Gericht mitzieht. -/
theorem einzelregeln_zustaendigkeit :
    let zoll : Vergehen := { wertCent := 1000000, vorsaetzlich := true, art := .eingangsAusgangsabgaben }
    let klein : Vergehen := { wertCent := 100000, vorsaetzlich := true }
    let betrug : Vergehen := { klein with ustBetrug := true }
    organ zoll [zoll] true false = .finanzstrafbehoerde ∧ organ { zoll with wertCent := 1000001 } [] true false = .spruchsenatWertbetrag ∧
    (let z := { zoll with wertCent := 5000000 }; organ z [z, z] true false = .gericht ∧ organ z [z] true false = .spruchsenatWertbetrag) ∧
    organ klein [klein, betrug] true false = .gericht ∧ organ klein [klein, betrug] false false = .finanzstrafbehoerde := by
  decide

/-! ## Grenzen früherer Fassungen und ihr Tag -/

/-- Der Tag, zu dem die Fassungen verglichen sind. -/
def heute : Datum := ⟨2026, 12, 23⟩

/-- `organMit`, wenn es an einer Wertung liegt, ob alle Vergehen in die Zuständigkeit derselben Finanzstrafbehörde fielen (`dieselbeBehoerde`): Ist das offen, gibt es nur dann ein Ergebnis, wenn es in beiden Fällen gleich ausfällt. -/
def organMitWertung (g : Grenzen) (v : Vergehen) (vs : List Vergehen) (dieselbe : Wertung) (spruchsenatAntrag : Bool) : Option Organ :=
  match dieselbe with
  | .ja => some (organMit g v vs true spruchsenatAntrag)
  | .nein => some (organMit g v vs false spruchsenatAntrag)
  | .offen => if organMit g v vs true spruchsenatAntrag = organMit g v vs false spruchsenatAntrag then some (organMit g v vs true spruchsenatAntrag) else none

/-- § 53, § 58 Abs 2 nach dem Recht am Tag der Entscheidung erster Instanz. `none` heißt: keine Aussage. Das gilt für Entscheidungen vor 2002, wenn `dieselbe` offen ist und es darauf ankommt, und vor 2008, wenn über ein Vergehen der Gruppe schon rechtskräftig entschieden ist
    (der Satz „Zusammentreffen können nur Finanzvergehen, über die noch nicht rechtskräftig entschieden wurde“ steht erst seit 1. Jänner 2008 im Gesetz).
    Für die Grenzen zum Gericht folgt der Tag aus § 4 Abs 2 (OGH 13 Os 47/25y, `entscheidungstag_ist_am_guenstigsten`). Für den Spruchsenat ist er eine Lesart; die andere steht in `organMitSenatsgrenzeNachTatzeit`. -/
def organNachRecht (entscheidung : Datum) (v : Vergehen) (vs : List Vergehen) (dieselbe : Wertung) (spruchsenatAntrag : Bool) : Option Organ :=
  if !seit .auslieferung2008 entscheidung && vs.any (fun w => !w.nochNichtRechtskraeftig) then none
  else (grenzenAm entscheidung).bind (organMitWertung · v vs dieselbe spruchsenatAntrag)

/-- Gegenlesart für den Spruchsenat: Auch seine Grenze fällt unter den Günstigkeitsvergleich des § 4 Abs 2, weil erst der Senat eine Freiheitsstrafe verhängen kann (§ 15 Abs 3). Dann gilt die höhere der Grenzen vom Tag der Tat und vom Tag der Entscheidung. -/
def organMitSenatsgrenzeNachTatzeit (tat entscheidung : Datum) (v : Vergehen) (vs : List Vergehen) (dieselbe : Wertung) (spruchsenatAntrag : Bool) : Option Organ :=
  if !seit .auslieferung2008 entscheidung && vs.any (fun w => !w.nochNichtRechtskraeftig) then none
  else (grenzenAm tat).bind fun t => (grenzenAm entscheidung).bind fun e =>
    organMitWertung { e with senat := max t.senat e.senat, senatZoll := max t.senatZoll e.senatZoll } v vs dieselbe spruchsenatAntrag

/-- Wo sich die beiden Lesarten unterscheiden: Schmuggel um 12 000 Euro vom März 2019, entschieden 2020. Nach dem Tag der Entscheidung ist der Spruchsenat zuständig (Grenze 10 000 Euro), nach der Tatzeit die Behörde ohne Senat (15 000 Euro). Bei 16 000 Euro, bei einer Tat nach der Senkung
    und bei einer inzwischen gestiegenen Grenze (Tat 2009, 30 000 Euro) sagen beide dasselbe. -/
theorem senatsgrenze_lesarten :
    let z : Vergehen := { wertCent := 1200000, vorsaetzlich := true, art := .eingangsAusgangsabgaben }
    let s : Vergehen := { wertCent := 3000000, vorsaetzlich := true }
    organNachRecht ⟨2020, 3, 2⟩ z [z] .ja false = some .spruchsenatWertbetrag ∧ organMitSenatsgrenzeNachTatzeit ⟨2019, 3, 4⟩ ⟨2020, 3, 2⟩ z [z] .ja false = some .finanzstrafbehoerde ∧
    organMitSenatsgrenzeNachTatzeit ⟨2019, 7, 23⟩ ⟨2020, 3, 2⟩ z [z] .ja false = some .spruchsenatWertbetrag ∧ organMitSenatsgrenzeNachTatzeit ⟨2019, 3, 4⟩ ⟨2020, 3, 2⟩ { z with wertCent := 1600000 } [] .ja false = some .spruchsenatWertbetrag ∧
    organMitSenatsgrenzeNachTatzeit ⟨2009, 3, 2⟩ ⟨2012, 3, 2⟩ s [s] .ja false = some .finanzstrafbehoerde ∧ organNachRecht ⟨2012, 3, 2⟩ s [s] .ja false = some .finanzstrafbehoerde ∧ organNachRecht ⟨2010, 3, 2⟩ s [s] .ja false = some .spruchsenatWertbetrag ∧
    organMitSenatsgrenzeNachTatzeit ⟨2001, 12, 31⟩ ⟨2020, 3, 2⟩ z [z] .ja false = none ∧ organMitSenatsgrenzeNachTatzeit ⟨2003, 3, 3⟩ ⟨2007, 12, 31⟩ z [{ z with nochNichtRechtskraeftig := false }] .ja false = none ∧
    organMitSenatsgrenzeNachTatzeit ⟨2003, 3, 3⟩ ⟨2008, 1, 1⟩ z [{ z with nochNichtRechtskraeftig := false }] .ja false = some .spruchsenatWertbetrag := by
  decide +kernel

/-- Umsatzsteuerbetrug an den Grenztagen: Stets beim Gericht ist er seit 23. Juli 2019, ein kleines anderes Vergehen zieht er erst seit 1. Jänner 2021 mit. Bis Ende 2020 nannte Abs 3 nur „Abs. 1 oder 2“; dass das ein Versehen war und Abs 1a mitgemeint ist, ließe sich vertreten, steht aber nicht im Gesetz. -/
theorem ustbetrug_grenztage :
    let klein : Vergehen := { wertCent := 100000, vorsaetzlich := true }
    let betrug : Vergehen := { klein with ustBetrug := true }
    organNachRecht ⟨2019, 7, 22⟩ betrug [betrug] .ja false = some .finanzstrafbehoerde ∧ organNachRecht ⟨2019, 7, 23⟩ betrug [betrug] .ja false = some .gericht ∧
    organNachRecht ⟨2020, 12, 31⟩ klein [klein, betrug] .ja false = some .finanzstrafbehoerde ∧ organNachRecht ⟨2021, 1, 1⟩ klein [klein, betrug] .ja false = some .gericht := by
  decide +kernel

/-- Vor 2008 stand die Regel über rechtskräftig entschiedene Vergehen nicht im Gesetz: keine Aussage, sobald eines in der Gruppe ist. -/
theorem rechtskraeftig_grenztag_2008 :
    let a : Vergehen := { wertCent := 5000000, vorsaetzlich := true }
    let b : Vergehen := { a with nochNichtRechtskraeftig := false }
    organNachRecht ⟨2007, 12, 31⟩ a [a, b] .ja false = none ∧ organNachRecht ⟨2008, 1, 1⟩ a [a, b] .ja false = some .spruchsenatWertbetrag ∧ organNachRecht ⟨2007, 12, 31⟩ a [a, a] .ja false = some .gericht := by
  decide +kernel

/-- Wertgrenzen in Cent an den Tagen, an denen sie sich geändert haben, und am Tag davor. -/
theorem grenzen_grenztage :
    grenzenAm ⟨2001, 12, 31⟩ = none ∧ grenzenAm ⟨2002, 1, 1⟩ = some ⟨7500000, 3750000, 2200000, 1100000, false, false⟩ ∧ grenzenAm ⟨2010, 12, 31⟩ = some ⟨7500000, 3750000, 2200000, 1100000, false, false⟩ ∧
    grenzenAm ⟨2011, 1, 1⟩ = some ⟨10000000, 5000000, 3300000, 1500000, false, false⟩ ∧ grenzenAm ⟨2019, 7, 22⟩ = some ⟨10000000, 5000000, 3300000, 1500000, false, false⟩ ∧ grenzenAm ⟨2019, 7, 23⟩ = some ⟨10000000, 5000000, 3300000, 1000000, true, false⟩ ∧
    grenzenAm ⟨2020, 12, 31⟩ = some ⟨10000000, 5000000, 3300000, 1000000, true, false⟩ ∧ grenzenAm ⟨2021, 1, 1⟩ = some ⟨10000000, 5000000, 3300000, 1000000, true, true⟩ ∧
    grenzenAm ⟨2023, 7, 21⟩ = some ⟨10000000, 5000000, 3300000, 1000000, true, true⟩ ∧ grenzenAm ⟨2023, 7, 22⟩ = some grenzenHeute ∧ grenzenAm heute = some grenzenHeute := by
  decide +kernel

/-- Dieselbe Tat vor und nach dem 22. Juli 2023: Bei 120 000 Euro (bei Schmuggel 60 000 Euro) entschied am 21. Juli noch das Gericht, seit 22. Juli ist es der Spruchsenat. Die Grenzbeträge selbst: 100 000 und 150 000 Euro gehören jeweils noch zur Behörde. -/
theorem organ_grenztage_2023 :
    let o := fun tag w a => organNachRecht tag { wertCent := w, vorsaetzlich := true, art := a } [] .ja false
    o ⟨2023, 7, 21⟩ 12000000 .sonstige = some .gericht ∧ o ⟨2023, 7, 22⟩ 12000000 .sonstige = some .spruchsenatWertbetrag ∧
    o ⟨2023, 7, 21⟩ 6000000 .eingangsAusgangsabgaben = some .gericht ∧ o ⟨2023, 7, 22⟩ 6000000 .eingangsAusgangsabgaben = some .spruchsenatWertbetrag ∧
    o ⟨2023, 7, 21⟩ 10000000 .sonstige = some .spruchsenatWertbetrag ∧ o ⟨2023, 7, 21⟩ 10000001 .sonstige = some .gericht ∧
    o ⟨2023, 7, 22⟩ 15000000 .sonstige = some .spruchsenatWertbetrag ∧ o ⟨2023, 7, 22⟩ 15000001 .sonstige = some .gericht ∧
    (let a : Vergehen := { wertCent := 10000000, vorsaetzlich := true }; organNachRecht ⟨2023, 7, 22⟩ a [a, a] .ja false = some .gericht ∧ organNachRecht ⟨2023, 7, 22⟩ a [a, a] .nein false = some .spruchsenatWertbetrag) := by
  decide +kernel

/-- Die früheren Änderungen: 2011 stiegen beide Gerichtsgrenzen (80 000 Euro), 2019 sank die Spruchsenatsgrenze bei Schmuggel (12 000 Euro). Vor 2002 keine Aussage. -/
theorem organ_grenztage_2011_2019 :
    let o := fun tag w a => organNachRecht tag { wertCent := w, vorsaetzlich := true, art := a } [] .ja false
    o ⟨2010, 12, 31⟩ 8000000 .sonstige = some .gericht ∧ o ⟨2011, 1, 1⟩ 8000000 .sonstige = some .spruchsenatWertbetrag ∧
    o ⟨2019, 7, 22⟩ 1200000 .eingangsAusgangsabgaben = some .finanzstrafbehoerde ∧ o ⟨2019, 7, 23⟩ 1200000 .eingangsAusgangsabgaben = some .spruchsenatWertbetrag ∧
    o ⟨2001, 12, 31⟩ 8000000 .sonstige = none := by
  decide +kernel

/-- Hilfssatz: Was an einem Tag schon in Kraft ist, ist es auch später. -/
theorem seit_bleibt (n : Geltung.Novelle) (a b : Datum) (h : Datum.le a b = true) (hs : seit n a = true) : seit n b = true := by
  simp only [seit, Datum.le, Datum.lt, Bool.not_eq_true', Bool.or_eq_true, Bool.or_eq_false_iff, Bool.and_eq_true, Bool.and_eq_false_iff, decide_eq_true_eq, decide_eq_false_iff_not, beq_iff_eq, beq_eq_false_iff_ne] at *
  omega

/-- **Befund (§ 4 Abs 2):** Die Grenzen für das Gericht sind seit 2002 nie gesunken. Eine höhere Grenze ist für den Beschuldigten günstiger (OGH 13 Os 47/25y). Was die Beträge des Abs 1 und 2 angeht, ist deshalb der Tag der Entscheidung erster Instanz nie ungünstiger als der Tag der Tat.
    Für Abs 1a, Abs 3, die Regel über dieselbe Behörde und die Grenze des Spruchsenates sagt der Satz nichts. -/
theorem entscheidungstag_ist_am_guenstigsten (tat entscheidung : Datum) (h : Datum.le tat entscheidung = true) (g₁ g₂ : Grenzen) (h₁ : grenzenAm tat = some g₁) (h₂ : grenzenAm entscheidung = some g₂) :
    g₁.gericht ≤ g₂.gericht ∧ g₁.gerichtZoll ≤ g₂.gerichtZoll := by
  have a := seit_bleibt .novelle2011 _ _ h
  have b := seit_bleibt .umsatzsteuerbetrug2019 _ _ h
  have c := seit_bleibt .verjaehrung2023 _ _ h
  unfold grenzenAm at h₁ h₂
  repeat' split at h₁
  all_goals repeat' split at h₂
  all_goals simp_all
  all_goals subst h₁ h₂
  all_goals simp [grenzenHeute]

/-! ## Taten vor 2021: dieselbe Finanzstrafbehörde (§ 265 Abs 2d und 2e) -/

/-- § 53 Abs 1 und 3 mit § 265 Abs 2d und 2e: Fielen die Finanzvergehen „in die sachliche Zuständigkeit derselben Finanzstrafbehörde“? `heuteDieselbe`: nach § 58 Abs 1 seit 2021 (`Behoerden.sachlichDieselbe`); `ende2020`: nach dem Recht vom
    31. Dezember 2020, damals auch örtlich. Für Taten vor 2021 darf das Gericht nicht nur wegen der neuen Organisation zuständig werden: Dann müssen beide zutreffen. Bei alten und neuen Taten zusammen ist das Ergebnis `offen`, wenn es auf das alte Recht ankommt. -/
def dieselbeBehoerde (taten : List Datum) (heuteDieselbe ende2020 : Bool) : Wertung :=
  if !heuteDieselbe then .nein
  else if ende2020 || taten.all (seit .organisation2021 ·) then .ja
  else if taten.any (seit .organisation2021 ·) then .offen
  else .nein

/-- Zwei Hinterziehungen von je 100 000 Euro, entschieden im März 2026: Fielen beide vor 2021 an und waren damals verschiedene Finanzämter zuständig, bleibt es beim Spruchsenat; bei demselben Finanzamt oder bei Taten seit 2021 entscheidet das Gericht. Liegt eine vor und eine nach
    dem 1. Jänner 2021, gibt es keine Aussage, wenn das alte Recht dagegen spricht; bei kleinen Beträgen kommt es darauf nicht an. -/
theorem alte_taten_verschiedene_finanzaemter :
    let a : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    let k : Vergehen := { wertCent := 1000000, vorsaetzlich := true }
    let o := fun (v : Vergehen) (taten : List Datum) (ende2020 : Bool) => organNachRecht ⟨2026, 3, 2⟩ v [v, v] (dieselbeBehoerde taten true ende2020) false
    o a [⟨2020, 5, 4⟩, ⟨2020, 12, 31⟩] false = some .spruchsenatWertbetrag ∧ o a [⟨2020, 5, 4⟩, ⟨2020, 12, 31⟩] true = some .gericht ∧ o a [⟨2021, 1, 1⟩, ⟨2024, 5, 6⟩] false = some .gericht ∧
    o a [⟨2020, 5, 4⟩, ⟨2024, 5, 6⟩] false = none ∧ o k [⟨2020, 5, 4⟩, ⟨2024, 5, 6⟩] false = some .finanzstrafbehoerde ∧
    organNachRecht ⟨2026, 3, 2⟩ k [k, k] .nein true = some .spruchsenatAufAntrag ∧ organNachRecht ⟨2026, 3, 2⟩ k [k, k] .nein false = some .finanzstrafbehoerde ∧ organNachRecht ⟨2026, 3, 2⟩ k [k, k] .offen true = some .spruchsenatAufAntrag := by
  decide +kernel

/-- Beispiele: zwei Hinterziehungen, für die 2020 verschiedene Finanzämter zuständig gewesen wären. -/
theorem dieselbe_behoerde_beispiele :
    dieselbeBehoerde [⟨2020, 5, 4⟩, ⟨2020, 12, 31⟩] true false = .nein ∧ dieselbeBehoerde [⟨2020, 5, 4⟩, ⟨2020, 12, 31⟩] true true = .ja ∧ dieselbeBehoerde [⟨2021, 1, 1⟩, ⟨2024, 5, 6⟩] true false = .ja ∧
    dieselbeBehoerde [⟨2020, 5, 4⟩, ⟨2024, 5, 6⟩] true false = .offen ∧ dieselbeBehoerde [⟨2020, 5, 4⟩, ⟨2024, 5, 6⟩] true true = .ja ∧ dieselbeBehoerde [⟨2024, 5, 6⟩] false true = .nein := by
  decide +kernel

/-! ## Andere Beteiligte und Verbände (§ 53 Abs 4 und 4a) -/

/-- § 53 Abs 4 und 5: Wer ahndet die Tat eines anderen Beteiligten? `allein`: das Organ, das ohne Abs 4 zuständig wäre; `taeter`: das Organ für den Täter. -/
def organBeteiligter (taeter allein : Organ) (vorsaetzlich finanzordnungswidrigkeit : Bool) : Organ :=
  if decide (taeter = .gericht) && vorsaetzlich && !finanzordnungswidrigkeit then .gericht else allein

/-- § 53 Abs 4 Satz 2: Hat die Verurteilung durch das Gericht nur die Folgen einer Ahndung durch die Finanzstrafbehörde? Ja, wenn das Gericht ausschließlich nach Abs 4 zuständig war. Das ist im Urteil festzustellen. -/
def nurBehoerdlicheFolgen (taeter allein : Organ) (vorsaetzlich finanzordnungswidrigkeit : Bool) : Bool :=
  decide (organBeteiligter taeter allein vorsaetzlich finanzordnungswidrigkeit = .gericht) && decide (allein ≠ .gericht)

/-- Beispiele: ein Helfer mit kleinem eigenem Betrag neben einem Täter vor Gericht. -/
theorem beteiligter_beispiele :
    organBeteiligter .gericht .finanzstrafbehoerde true false = .gericht ∧ nurBehoerdlicheFolgen .gericht .finanzstrafbehoerde true false = true ∧ nurBehoerdlicheFolgen .gericht .gericht true false = false ∧
    organBeteiligter .gericht .finanzstrafbehoerde false false = .finanzstrafbehoerde ∧ organBeteiligter .gericht .finanzstrafbehoerde true true = .finanzstrafbehoerde ∧ organBeteiligter .spruchsenatWertbetrag .finanzstrafbehoerde true false = .finanzstrafbehoerde ∧
    nurBehoerdlicheFolgen .gericht .finanzstrafbehoerde false false = false := by
  decide

/-- § 53 Abs 4a (seit 2026): Ist das Gericht des Täters auch für den Verband zuständig? `taeterOhneAbs4`: Das Gericht ist für den Täter nach Abs 1, 1a, 2 oder 3 zuständig, nicht bloß nach Abs 4. Vor 2026 gab es diese Regel nicht; Abs 4 erfasst den Verband nicht (OGH 13 Os 40/26w): `none`
    heißt, dass § 53 für den Verband dann keine eigene Regel enthält. Ob Abs 4a auch für Taten vor 2026 gilt, ist `offen`: Der OGH verweist dazu nur auf den Günstigkeitsvergleich nach § 4 Abs 2 (Rz 19), ohne zu entscheiden. -/
def verbandBeimGericht (tat entscheidung : Datum) (taeterOhneAbs4 : Bool) : Option Wertung :=
  if !seit .zuschlag2026 entscheidung then none else some (if !taeterOhneAbs4 then .nein else if seit .zuschlag2026 tat then .ja else .offen)

/-- § 53 Abs 4a Satz 2 („Abs. 4 zweiter Satz gilt sinngemäß.“): Hat die Entscheidung des Gerichts über den Verband nur die Folgen einer Ahndung durch die Finanzstrafbehörde? Ja, wenn das Gericht ausschließlich nach Abs 4a zuständig war. `verbandAllein`: das Organ, das ohne Abs 4a über den Verband entschiede. -/
def nurBehoerdlicheFolgenVerband (beimGerichtNach4a : Bool) (verbandAllein : Organ) : Bool := beimGerichtNach4a && decide (verbandAllein ≠ .gericht)

/-- Grenztag 1. Jänner 2026 für Tat und Entscheidung, und die Folgen für den Verband. -/
theorem verband_beim_gericht_grenztag :
    verbandBeimGericht ⟨2025, 3, 3⟩ ⟨2025, 12, 31⟩ true = none ∧ verbandBeimGericht ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ true = some .ja ∧ verbandBeimGericht ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ true = some .offen ∧ verbandBeimGericht ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ false = some .nein ∧
    nurBehoerdlicheFolgenVerband true .finanzstrafbehoerde = true ∧ nurBehoerdlicheFolgenVerband true .gericht = false ∧ nurBehoerdlicheFolgenVerband false .finanzstrafbehoerde = false := by
  decide +kernel

/-- § 53 Abs 8 Satz 2: Kann eine Maßnahme zur Sicherung von Beweisen wegen Unzuständigkeit angefochten werden? Nicht, wenn sie gesetzt wurde, solange die Zuständigkeit noch nicht geprüft werden konnte, und sich später das Gericht als zuständig herausstellt. Für andere Fälle sagt Abs 8 nichts. -/
def beweissicherungAnfechtbar (pruefungNochNichtMoeglich gerichtStelltSichHeraus : Bool) : Wertung := if pruefungNochNichtMoeglich && gerichtStelltSichHeraus then .nein else .offen

/-- Ausgewiesen (alle Fälle, § 53 Abs 8 Satz 2). -/
theorem beweissicherung_anfechtbar_faelle :
    beweissicherungAnfechtbar true true = .nein ∧ beweissicherungAnfechtbar true false = .offen ∧ beweissicherungAnfechtbar false true = .offen ∧ beweissicherungAnfechtbar false false = .offen := by
  decide

end AustrianLawLean.FinStrG.Zustaendigkeit
