import AustrianLawLean.FLAG.Dienstgeberbeitrag

/-!
# Kammerumlagen der Wirtschaftskammern: Umlage 1 (Vorsteuer) und Umlage 2 (Zuschlag zum Dienstgeberbeitrag), § 122 WKG 1998

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. Wirtschaftskammergesetz 1998 (WKG 1998, BGBl. I Nr. 103/1998), § 122 (`NOR40193339`);
die Paragraphenfassungen zum 1. Jänner 2027 und zum 1. Jänner 2028 lauten im RIS gleich (verglichen mit `ris.py ... --datum`). Die frühere Fassung
(Stand 31. Dezember 2018, `NOR40152463`) hatte die Umlage der Landeskammern in Abs 7 und die der Bundeskammer in Abs 8; heute stehen sie in Abs 8 und 9.
Dazu § 41 FLAG 1967 (seit 1. Jänner 2027 `NOR40283073`, bis 2026 `NOR40279689`, siehe `FLAG.Dienstgeberbeitrag`), der Beitragsgrundlage der Umlage 2.
Die **Hebesätze und Schwellenwerte, die das Erweiterte Präsidium der Bundeskammer beschließt, stehen nicht im RIS** (Beschlüsse der Kammer, kein
Rechtsvorschriften-Dokument im RIS); das Modell hat dafür Parameter und prüft sie nur gegen die gesetzlichen Höchstgrenzen. **Keine Vollständigkeitsbehauptung.**

Zitate:
* **§ 122 Abs 1 WKG:** „Zur Bedeckung der in den genehmigten Jahresvoranschlägen vorgesehenen und durch sonstige Erträge nicht gedeckten
  Aufwendungen der Landeskammern und der Bundeskammer kann von den Kammermitgliedern eine Umlage nach dem Grundsatz der Verhältnismäßigkeit der
  Inanspruchnahme eingehoben werden; […] Die Umlage ist in einem Hundertsatz zu berechnen von jenen Beträgen, die 1. auf Grund der an das
  Kammermitglied für dessen inländische Unternehmensteile von anderen Unternehmern erbrachten Lieferungen oder sonstigen Leistungen vom anderen
  Unternehmer, ausgenommen auf Grund von Geschäftsveräußerungen, als Umsatzsteuer geschuldet werden, 2. als Umsatzsteuerschuld auf Grund der an
  das Kammermitglied für dessen Unternehmen von anderen Unternehmern erbrachten Lieferungen oder sonstigen Leistungen auf das Kammermitglied
  übergegangen ist, 3. auf Grund der Einfuhr von Gegenständen für das Unternehmen des Kammermitglieds oder auf Grund des innergemeinschaftlichen
  Erwerbs für das Unternehmen des Kammermitglieds vom Kammermitglied als Umsatzsteuer geschuldet werden. Der Hundertsatz beträgt für die
  Bundeskammer 0,13 vH und für alle Landeskammern einheitlich 0,19 vH der Bemessungsgrundlagen gemäß Z 1 bis 3. Das Erweiterte Präsidium der
  Bundeskammer kann jeweils geringere Hundertsätze beschließen. Außerdem hat das Erweiterte Präsidium der Bundeskammer zwei unterschiedlich hohe
  Schwellenwerte festzusetzen, wobei der niedrigere EUR 2 Millionen nicht unterschreiten darf. Für jene Teile der Bemessungsgrundlage, die den
  niedrigeren Schwellenwert übersteigen und den höheren nicht überschreiten, kommt der um 5 vH verminderte Teil des Hundertsatzes zur Anwendung, und
  für jene, die den höheren Schwellenwert übersteigen, kommt der um 12 vH verminderte Teil des Hundertsatzes zur Anwendung.“
* **§ 122 Abs 2 WKG:** „Von der Bemessungsgrundlage nach Abs. 1 ist die Umsatzsteuer auf Investitionen in das ertragssteuerliche Anlagevermögen in
  Abzug zu bringen.“
* **§ 122 Abs 3 Z 2 WKG (Versicherungsunternehmen):** „Bei Versicherungsunternehmen ist das Prämienvolumen des direkten inländischen Geschäftes, abzüglich
  eines Abschlages von 80 vH des Prämienvolumens aus Versicherungsgeschäften im Sinne von § 6 Abs. 1 Z 1 Versicherungssteuergesetz 1953, BGBl. Nr. 133/1953,
  heranzuziehen. Um die Verhältnismäßigkeit der Inanspruchnahme dieser Kammermitglieder im Vergleich zu anderen Kammermitgliedern zu gewährleisten, darf
  der für diese Bemessungsgrundlage vom Erweiterten Präsidium der Bundeskammer festzulegende Hundertsatz höchstens 0,041 vH betragen. Das Umlagenaufkommen
  auf Grund dieser Bemessungsgrundlage wird im Verhältnis der für das jeweilige Einhebungsjahr geltenden Hebesätze gemäß Abs. 1 zwischen der Bundeskammer
  und den Landeskammern aufgeteilt. Außerdem hat das Erweiterte Präsidium der Bundeskammer zwei unterschiedlich hohe Schwellenwerte festzusetzen, wobei der
  niedrigere EUR 16 Millionen nicht unterschreiten darf. Für jene Teile der Bemessungsgrundlage, die den niedrigeren Schwellenwert übersteigen und den höheren
  nicht überschreiten, kommt der um 5 vH verminderte Teil des Hundertsatzes und für jene, die den höheren Schwellenwert übersteigen, der um 12 vH verminderte
  Teil des Hundertsatzes zur Anwendung.“
* **§ 122 Abs 6 Z 4 WKG:** „Von Kammermitgliedern, deren Umsätze gemäß § 1 Abs. 1 Z 1 UStG 1994, BGBl. Nr. 663/1994, jährlich 150 000 Euro nicht übersteigen,
  wird die Umlage nicht erhoben.“ (Z 1: die Umsatzsteuervorschriften sind sinngemäß anzuwenden; Z 2: kalendervierteljährlich selbst zu berechnen und zu entrichten.)
* **§ 122 Abs 8 WKG (Umlage 2 der Landeskammern):** „Die Landeskammern können zur Bedeckung ihrer Aufwendungen festlegen, dass die Kammermitglieder eine weitere
  Umlage zu entrichten haben. Diese ist beim einzelnen Kammermitglied von der Summe der in seiner Unternehmung (seinen Unternehmungen) nach § 2 anfallenden
  Arbeitslöhne zu berechnen, wobei als Bemessungsgrundlage die Beitragsgrundlage nach § 41 Familienlastenausgleichsgesetz 1967, BGBl. Nr. 376/1967, gilt
  (Zuschlag zum Dienstgeberbeitrag). […] Die Umlage ist in einem Hundertsatz dieser Bemessungsgrundlagen zu berechnen. Der Hundertsatz ist vom Wirtschaftsparlament
  der Landeskammer festzusetzen; er darf 0,29 vH der Beitragsgrundlage nicht übersteigen.“
* **§ 122 Abs 9 WKG (Umlage 2 der Bundeskammer):** „Die Bundeskammer kann zur Bedeckung ihrer Aufwendungen eine Umlage nach Abs. 7 festlegen. Abs. 8 ist mit der
  Maßgabe anzuwenden, dass die Umlage 0,15 vH der dort angeführten Beitragsgrundlage nicht übersteigen darf.“ (Der Verweis „Abs. 7“ steht so im Wortlaut; gemeint ist die Umlage nach Abs 8, siehe Spannungen.)
* **§ 41 Abs 4 letzter Satz FLAG, Vorfassung bis 31. Dezember 2026:** „Übersteigt die Beitragsgrundlage in einem Kalendermonat nicht den Betrag von 1 460 €, so verringert sie sich um 1 095 €.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VfGH G126/2016 (6. März 2017, Sammlungsnummer 20138):** Abweisung des Antrags des Bundesfinanzgerichts auf Aufhebung von § 122 Abs 1 bis 3 WKG
  (Fassung BGBl. I Nr. 153/2001). Leitsatz: »Keine Gleichheitswidrigkeit der Regelungen über die umsatzabhängige Kammerumlage 1; keine unsachliche
  Ungleichbehandlung eines nicht unter die Ausnahmebestimmungen fallenden Unternehmens; allenfalls unverhältnismäßige Inanspruchnahme einzelner
  Kammermitglieder auf Grund ihrer Umsätze als Härtefälle hinnehmbar«. Die Vorsteuern sind »ein tauglicher Indikator für die Betriebsgröße«.
* **VwGH Ra 2024/15/0044 (15. Dezember 2025), Rechtssatz L02:** Die Bemessungsgrundlage der Umlage 2 ist mit der Beitragsgrundlage nach § 41 FLAG „ident“
  (§ 122 Abs 8 WKG); was zur Beitragsgrundlage des Dienstgeberbeitrags gehört, bestimmt auch die Umlage 2 (dort: Arbeitslöhne, die Dritte leisten).
* **VwGH Ro 2022/15/0008 (20. Februar 2024), Rechtssätze J03 und J04:** Bei einer Organschaft kann Schuldner der Kammerumlage nur der Organträger sein;
  Sonderbestimmungen für einzelne Kammermitglieder (Banken) gelten nur für das Mitglied, das sie erfüllt; § 122 Abs 1 WKG enthält als lex specialis eigene
  Berechnungsvorschriften, die dem Umsatzsteuergesetz vorgehen. (Die Entscheidung zitiert die Absätze in der Zählung der Fassung BGBl. I Nr. 153/2001.)
* Abfrage `ris.py judikatur "WKG 1998 §122" --gericht Vwgh`: 15 Treffer, zehn gelesen; zu den Schwellenwerten (Staffel) und zu Abs 6 Z 4 keine
  Entscheidung gefunden. Die Lesart der Staffel unten ist daher Wortlautauslegung.

## Spannungen

* **Abs 9 verweist auf „Abs. 7“, gemeint ist Abs 8:** Heute ist Abs 7 die Überweisung an die Bundeskammer; der Verweis stammt erkennbar aus der früheren Zählung (Stand 31. Dezember 2018:
  Abs 7 Umlage der Landeskammern, Abs 8 Umlage der Bundeskammer mit demselben Verweis auf Abs 7). Das Modell liest ihn als Verweis auf die Umlage 2 der Landeskammern (Lesart);
  die Höchstgrenze der Bundeskammer ist 0,15 vH statt 0,29 vH.
* **§ 1 Z 7 NeuFöG verweist auf „§ 122 Abs. 7 und 8 WKG“** (alte Zählung); heute stehen dort die Überweisung (Abs 7) und die Umlage der Landeskammern (Abs 8).
  Siehe `WKG.Neugruendung`. VwGH Ra 2021/13/0097 (17. Jänner 2023), Rechtssatz L04, schreibt: „§ 122 Abs. 7 und 8 WKG 1998 verweisen auf diese Bestimmung“ (nämlich § 41 FamLAG 1967); die Entscheidung betrifft aber den
  Dienstgeberbeitrag und den Zuschlag der Jahre 2010 bis 2012, als die frühere Zählung galt, und sagt nichts über die heutige Zählung. Ebenso VwGH 2009/15/0169 (31. Mai 2011, Monate November und Dezember 2008): Der Entscheidungstext
  sagt: „Die im Beschwerdefall anzuwendende Regelung des § 122 Abs. 7 und 8 WKG“ (beim Zuschlag nach der Bemessungsgrundlage der Arbeitslöhne), und der Rechtssatz X02 spricht vom „Fall der Kammerumlage 2 nach dem WKG“; das stützt, dass in der früheren Zählung Abs 7 und 8 die Umlage 2 waren.

## Befunde

* **Die Staffel macht die Umlage 1 nie teurer als der flache Satz (`staffel_nie_teurer`, `staffel_monoton`; bei gültigen Schwellen, der niedrigere nicht über dem höheren):** Bis zum niedrigeren Schwellenwert
  (mindestens 2 Millionen Euro Bemessungsgrundlage) zahlt jeder den vollen Hundertsatz (`unter_schwelle_flach`); darüber sinkt der Satz auf 95 beziehungsweise 88 Prozent
  des Hundertsatzes, nur für den Teil über der jeweiligen Schwelle. Bei Schwellen von 2 und 4 Millionen Euro und 5 Millionen Euro Bemessungsgrundlage zahlt ein
  Mitglied 95,6 Prozent des flachen Betrags (`staffel_beispiel`, erfundene Schwellen). Die Schwellen messen die Bemessungsgrundlage (die Vorsteuern), nicht den Umsatz; die Erhebungsgrenze von 150 000 Euro misst den Umsatz.
* **Erhebungsgrenze 150 000 Euro Umsatz (`unter_grenze_nichts`, `ueber_grenze_voll`):** Bis 150 000 Euro Jahresumsatz wird die Umlage 1 nicht erhoben, bei einem Cent mehr voll
  (Sprung, kein Einschleifen).
* **Die Umlage 2 folgt dem Dienstgeberbeitrag (`ku2_grundlage_wie_db`):** Gleiche Grundlage, bis 2026 samt Freigrenze (bis 1 460 Euro im Monat verringert um 1 095 Euro), bis Ende 2027
  samt der Ausnahme für Personen ab dem 60. Lebensjahr; mit dem Außerkrafttreten von § 41 Abs 4 lit f FLAG am 1. Jänner 2028 fällt die Ausnahme auch für die Umlage 2 weg
  (`ku2_ab_2028_ohne_alterausnahme`).
* **Höchstgrenzen der Umlage 2 (`ku2_hoechst_land`, `ku2_hoechst_bund`, Definitionssätze, ausgewiesen):** höchstens 0,29 vH (Landeskammer) und 0,15 vH (Bundeskammer) der Beitragsgrundlage; beide zusammen höchstens 0,44 vH,
  neben dem Dienstgeberbeitrag von 3,7 vH (2026) und 3,615 vH (2027).

**Annahmen:** (1) Beträge in Cent; Hundertsätze in Hunderttausendsteln (0,13 vH sind 130, 0,19 vH sind 190, 0,29 vH sind 290). (2) Die Beträge werden auf Cent abgerundet; der Normtext regelt die
Rundung nicht. (3) Lesart: „der um 5 vH verminderte Teil des Hundertsatzes“ ist das 0,95fache des Hundertsatzes (relative Minderung), „um 12 vH vermindert“ das 0,88fache; eine Minderung um
Prozentpunkte ergäbe keinen Sinn (0,13 vH minus 5 Prozentpunkte). (4) Die Schwellenwerte und die tatsächlichen Hundertsätze sind Eingaben. Die gesetzlichen Grenzen (nur geringere Hundertsätze, Schwelle mindestens 2 Millionen Euro)
prüft `Saetze.gueltig` und `Staffel.gueltig`. (5) Der Abzug der Umsatzsteuer auf Investitionen (Abs 2) darf die Summe der Z 1 bis 3 nicht unter null bringen (Abschneiden). (6) Die Umsatzgrenze von 150 000 Euro
ist der Jahresumsatz nach § 1 Abs 1 Z 1 UStG 1994 als Eingabe. Ob steuerfreie Umsätze mitzählen, ist nicht entschieden (keine Rechtsprechung): § 1 UStG trägt die Überschrift „Steuerbare Umsätze“, die Befreiungen stehen in § 6 UStG und schließen die Steuerbarkeit nicht aus; nach dem Wortlaut („Umsätze gemäß § 1 Abs. 1 Z 1“) zählen steuerfreie Umsätze im Inland daher eher mit (Wortlautlesart, nicht Rechtsprechung); das Modell nimmt die Zahl als Eingabe. (7) Der Lohnmonat
bestimmt das Kalenderjahr (wie `FLAG.Dienstgeberbeitrag.beitrag`).

## Nicht modelliert

* Die Staffel der Versicherungsunternehmen (Abs 3 Z 2: zwei Schwellenwerte, der niedrigere mindestens 16 Millionen Euro, darüber 95 und 88 Prozent des Hundertsatzes; `versicherung_beispiel` rechnet daher ohne Staffel und ist ein Höchstwert),
  die Bemessungsgrundlage der Kreditinstitute (Abs 3 Z 1: Bruttoprovisionen plus mit einem Faktor vervielfachte Nettozinserträge; den Faktor und die Ausscheidung des Auslandsgeschäfts legt das Erweiterte
  Präsidium fest, nicht im RIS), die Beschlüsse nach Abs 4, 5 und 10 (Teile der Bemessungsgrundlage außer Betracht, Pauschalierung, Alten- und Pflegeheime), Gesellschaften bürgerlichen Rechts (Abs 1 zweiter Satz),
  die Vierteljahresberechnung und Fälligkeit (Abs 6 Z 2), der Finanzausgleich zwischen den Landeskammern (Abs 7, Abs 8 letzter Satz), die Vergütung an den Bund (§ 126 Abs 1: höchstens vier Prozent), das Verfahren
  (Unterbrechung nach Abs 11), Arbeitsgemeinschaften und Komplementärgesellschaften bei der Umlage 2 (Abs 8), die Zuordnung von Personen mit Dienstleistung gegen Kostenersatz.
* Die tatsächlich beschlossenen Hundertsätze und Schwellenwerte: nicht im RIS.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 122 WKG (Umlage 1 mit Staffel und Erhebungsgrenze 150 000 Euro, Umlage 2 als Zuschlag zum Dienstgeberbeitrag, Höchstsätze), § 41 FLAG, VfGH G126/2016, VwGH Ra 2024/15/0044, Ro 2022/15/0008 | `staffel_nie_teurer`, `staffel_monoton`, `unter_schwelle_flach`, `unter_grenze_nichts`, `ueber_grenze_voll`, `teilung_summe`, `ku2_grundlage_wie_db`, `ku2_bis_2027_alter`, `ku2_ab_2028_ohne_alterausnahme`, `ku2_hoechst_land`, `ku2_hoechst_bund`, `ku2_beide_hoechst`

namespace AustrianLawLean.WKG.Kammerumlage

/-- Nenner der Hundertsätze: Hunderttausendstel (100 vH sind 100 000; 0,13 vH sind 130). -/
def NENNER : Nat := 100000

/-- Höchstsatz der Umlage 1 für die Bundeskammer, § 122 Abs 1: 0,13 vH (130 Hunderttausendstel). -/
def hoechstBund : Nat := 130

/-- Höchstsatz der Umlage 1 für alle Landeskammern, § 122 Abs 1: 0,19 vH (190 Hunderttausendstel). -/
def hoechstLand : Nat := 190

/-- Höchstsatz der Umlage 1 für Versicherungsunternehmen, § 122 Abs 3 Z 2: 0,041 vH (41 Hunderttausendstel). -/
def hoechstVersicherung : Nat := 41

/-- Höchstsatz der Umlage 2 der Landeskammern, § 122 Abs 8: 0,29 vH (290 Hunderttausendstel). -/
def hoechstKu2Land : Nat := 290

/-- Höchstsatz der Umlage 2 der Bundeskammer, § 122 Abs 9: 0,15 vH (150 Hunderttausendstel). -/
def hoechstKu2Bund : Nat := 150

/-- Der Hundertsatz der Umlage 1: der beschlossene Satz für die Bundeskammer und für die Landeskammern (in Hunderttausendsteln).
    Das Erweiterte Präsidium kann geringere Sätze beschließen als 0,13 vH und 0,19 vH. -/
structure Saetze where
  /-- Satz der Bundeskammer in Hunderttausendsteln. -/
  bund : Nat
  /-- Einheitlicher Satz der Landeskammern in Hunderttausendsteln. -/
  land : Nat

/-- Die gesetzlichen Höchstsätze selbst (0,13 vH und 0,19 vH). -/
def hoechstSaetze : Saetze := ⟨hoechstBund, hoechstLand⟩

/-- Ein Beschluss ist gültig, wenn er die gesetzlichen Hundertsätze nicht überschreitet (§ 122 Abs 1: „kann jeweils geringere Hundertsätze beschließen“). -/
def Saetze.gueltig (s : Saetze) : Bool := decide (s.bund ≤ hoechstBund ∧ s.land ≤ hoechstLand)

/-- Die zwei Schwellenwerte der Staffel (in Cent), vom Erweiterten Präsidium festgesetzt. -/
structure Staffel where
  /-- Der niedrigere Schwellenwert in Cent. -/
  unten : Nat
  /-- Der höhere Schwellenwert in Cent. -/
  oben : Nat

/-- Gültig: der niedrigere Schwellenwert unterschreitet 2 Millionen Euro (200 000 000 Cent) nicht, und die beiden Werte sind unterschiedlich hoch
    (§ 122 Abs 1: „zwei unterschiedlich hohe Schwellenwerte“, „der niedrigere EUR 2 Millionen nicht unterschreiten darf“). -/
def Staffel.gueltig (s : Staffel) : Bool := decide (200000000 ≤ s.unten ∧ s.unten < s.oben)

/-- Die Umsatzsteuerbeträge, aus denen die Bemessungsgrundlage der Umlage 1 besteht (§ 122 Abs 1 Z 1 bis 3 und Abs 2), in Cent. -/
structure Vorsteuer where
  /-- Z 1: von anderen Unternehmern geschuldete Umsatzsteuer für inländische Unternehmensteile, ohne Geschäftsveräußerungen. -/
  lieferer : Nat
  /-- Z 2: Umsatzsteuerschuld, die auf das Kammermitglied übergegangen ist. -/
  uebergang : Nat
  /-- Z 3: Umsatzsteuer aus Einfuhr und innergemeinschaftlichem Erwerb. -/
  einfuhr : Nat
  /-- Abs 2: darin enthaltene Umsatzsteuer auf Investitionen in das ertragsteuerliche Anlagevermögen (wird abgezogen). -/
  investitionen : Nat

/-- Bemessungsgrundlage der Umlage 1 (§ 122 Abs 1 Z 1 bis 3, Abs 2): die Summe der drei Beträge, vermindert um die Umsatzsteuer auf Investitionen. -/
def grundlage (v : Vorsteuer) : Nat := v.lieferer + v.uebergang + v.einfuhr - v.investitionen

/-- Das Gewicht der Bemessungsgrundlage `g` in Hundertstel: Der Teil bis zur unteren Schwelle zählt mit 100, der Teil zwischen den Schwellen mit 95 (um 5 vH
    verminderter Hundertsatz), der Teil über der oberen Schwelle mit 88 (um 12 vH vermindert). Lesart, siehe Dateikopf. -/
def gewicht (s : Staffel) (g : Nat) : Nat :=
  100 * min g s.unten + 95 * (min g s.oben - min g s.unten) + 88 * (g - min g s.oben)

/-- Die Umlage 1 in Cent für eine Körperschaft (Bundeskammer oder Landeskammern) mit Satz `satz` (Hunderttausendstel). -/
def umlage (s : Staffel) (satz g : Nat) : Nat := gewicht s g * satz / (100 * NENNER)

/-- Zum Vergleich: die Umlage ohne Staffel, `satz` von der ganzen Bemessungsgrundlage. -/
def umlageFlach (satz g : Nat) : Nat := g * satz / NENNER

/-- Erhebungsgrenze § 122 Abs 6 Z 4: Bei Jahresumsätzen (§ 1 Abs 1 Z 1 UStG 1994) bis einschließlich 150 000 Euro (15 000 000 Cent) wird die Umlage nicht erhoben. -/
def nichtErhoben (jahresumsatz : Nat) : Bool := decide (jahresumsatz ≤ 15000000)

/-- Die Umlage 1 für ein Kammermitglied in Cent: nichts unter der Erhebungsgrenze, sonst die Umlage nach Staffel. -/
def ku1 (s : Staffel) (satz jahresumsatz g : Nat) : Nat :=
  if nichtErhoben jahresumsatz then 0 else umlage s satz g

/-- Beide Körperschaften zusammen: Bundeskammer und Landeskammern (Umlage 1 insgesamt). -/
def ku1Gesamt (s : Staffel) (sz : Saetze) (jahresumsatz g : Nat) : Nat :=
  ku1 s sz.bund jahresumsatz g + ku1 s sz.land jahresumsatz g

/-- Bemessungsgrundlage der Versicherungsunternehmen (§ 122 Abs 3 Z 2): das Prämienvolumen des direkten inländischen Geschäfts, abzüglich 80 vH des
    Prämienvolumens aus Geschäften nach § 6 Abs 1 Z 1 VersStG 1953 (`teil` ist darin enthalten, Annahme; sonst Abschneiden bei null; auf Cent abgerundet, Annahme 2). -/
def grundlageVersicherung (praemien teil : Nat) : Nat := (100 * praemien - 80 * teil) / 100

/-- Aufteilung des Aufkommens aus der Versicherungs-Grundlage im Verhältnis der Hebesätze nach Abs 1 (Bundeskammer, Landeskammern). Der Anteil der Bundeskammer wird
    abgerundet, der Rest geht an die Landeskammern (Annahme: der Normtext regelt die Rundung nicht). -/
def teilung (auf : Nat) (sz : Saetze) : Nat × Nat :=
  let bund := if sz.bund + sz.land = 0 then 0 else auf * sz.bund / (sz.bund + sz.land)
  (bund, auf - bund)

/-! ## Umlage 2: Zuschlag zum Dienstgeberbeitrag -/

/-- Bemessungsgrundlage der Umlage 2 für einen Lohnmonat (§ 122 Abs 8, § 41 FLAG): die Beitragsgrundlage des Dienstgeberbeitrags, einschließlich der Freigrenze (bis 2026) und
    (bis 2027) der Ausnahme für Personen ab dem 60. Lebensjahr. -/
def ku2Grundlage (jahr lohn : Nat) (alterBefreit : Bool) : Nat :=
  if alterBefreit && decide (jahr < 2028) then 0 else FLAG.Dienstgeberbeitrag.grundlage jahr lohn

/-- Die Umlage 2 in Cent für einen Lohnmonat mit dem Satz `satz` (Hunderttausendstel), abgerundet. -/
def ku2 (jahr lohn : Nat) (alterBefreit : Bool) (satz : Nat) : Nat :=
  ku2Grundlage jahr lohn alterBefreit * satz / NENNER

/-- Ein Beschluss der Landeskammer ist gültig, wenn der Satz 0,29 vH nicht übersteigt (§ 122 Abs 8). -/
def ku2LandGueltig (satz : Nat) : Bool := decide (satz ≤ hoechstKu2Land)

/-- Ein Beschluss der Bundeskammer ist gültig, wenn der Satz 0,15 vH nicht übersteigt (§ 122 Abs 9). -/
def ku2BundGueltig (satz : Nat) : Bool := decide (satz ≤ hoechstKu2Bund)

/-! ## Sätze zur Umlage 1 -/

/-- Das Gewicht ist höchstens das Hundertfache der Bemessungsgrundlage: die Staffel vermindert nur (bei `unten ≤ oben`). -/
theorem gewicht_hoechstens_flach (s : Staffel) (h : s.unten ≤ s.oben) (g : Nat) : gewicht s g ≤ 100 * g := by
  unfold gewicht; omega

/-- Das Gewicht wächst mit der Bemessungsgrundlage. -/
theorem gewicht_monoton (s : Staffel) {g g' : Nat} (h : g ≤ g') : gewicht s g ≤ gewicht s g' := by
  unfold gewicht; omega

/-- Bis zur unteren Schwelle zählt jeder Cent voll: das Gewicht ist das Hundertfache (Definitionssatz, ausgewiesen: entfaltet `gewicht`). -/
theorem gewicht_unten (s : Staffel) (g : Nat) (h : g ≤ s.unten) (h2 : s.unten ≤ s.oben) : gewicht s g = 100 * g := by
  unfold gewicht; omega

private theorem flach_gleich (satz g : Nat) : 100 * g * satz / (100 * NENNER) = g * satz / NENNER := by
  rw [Nat.mul_assoc]
  exact Nat.mul_div_mul_left (g * satz) NENNER (by decide)

/-- **Die Staffel macht die Umlage 1 nie teurer als der flache Satz** (bei `unten ≤ oben`). -/
theorem staffel_nie_teurer (s : Staffel) (h : s.unten ≤ s.oben) (satz g : Nat) : umlage s satz g ≤ umlageFlach satz g := by
  unfold umlage umlageFlach
  have h1 : gewicht s g * satz ≤ 100 * g * satz := Nat.mul_le_mul_right satz (gewicht_hoechstens_flach s h g)
  calc gewicht s g * satz / (100 * NENNER) ≤ 100 * g * satz / (100 * NENNER) := Nat.div_le_div_right h1
    _ = g * satz / NENNER := flach_gleich satz g

/-- Bis zur unteren Schwelle ist die Umlage mit Staffel gleich der flachen Umlage. -/
theorem unter_schwelle_flach (s : Staffel) (h : s.unten ≤ s.oben) (satz g : Nat) (hg : g ≤ s.unten) :
    umlage s satz g = umlageFlach satz g := by
  unfold umlage umlageFlach
  rw [gewicht_unten s g hg h]
  exact flach_gleich satz g

/-- Die Umlage wächst mit der Bemessungsgrundlage (Monotonie). -/
theorem staffel_monoton (s : Staffel) (satz : Nat) {g g' : Nat} (h : g ≤ g') : umlage s satz g ≤ umlage s satz g' := by
  unfold umlage
  exact Nat.div_le_div_right (Nat.mul_le_mul_right satz (gewicht_monoton s h))

/-- Die Umlage wächst mit dem Satz. -/
theorem umlage_monoton_satz (s : Staffel) (g : Nat) {a b : Nat} (h : a ≤ b) : umlage s a g ≤ umlage s b g := by
  unfold umlage
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Bis 150 000 Euro Jahresumsatz wird nichts erhoben (Abs 6 Z 4), gleich wie hoch die Bemessungsgrundlage ist (Definitionssatz, ausgewiesen: entfaltet `ku1`). -/
theorem unter_grenze_nichts (s : Staffel) (satz u g : Nat) (h : u ≤ 15000000) : ku1 s satz u g = 0 := by
  unfold ku1 nichtErhoben
  simp [h]

/-- Über 150 000 Euro Jahresumsatz wird die Umlage voll erhoben (Sprung bei einem Cent mehr; Definitionssatz, ausgewiesen: entfaltet `ku1`). -/
theorem ueber_grenze_voll (s : Staffel) (satz u g : Nat) (h : 15000000 < u) : ku1 s satz u g = umlage s satz g := by
  unfold ku1 nichtErhoben
  have : ¬ u ≤ 15000000 := by omega
  simp [this]

/-- Die Staffel mit den gesetzlichen Mindestwerten und ein Beispiel mit erfundenen Schwellen von 2 und 4 Millionen Euro (Cent): bei 5 Millionen Euro
    Bemessungsgrundlage (500 Millionen Cent) ist das Gewicht in Hundertsteln 47 800 Millionen, also gewogen 478 Millionen Cent (4,78 Millionen Euro) statt 500 Millionen Cent (95,6 Prozent des flachen Betrags). -/
theorem staffel_beispiel :
    (Staffel.mk 200000000 400000000).gueltig = true ∧
    gewicht ⟨200000000, 400000000⟩ 500000000 = 47800000000 ∧
    umlageFlach hoechstLand 500000000 = 950000 ∧
    umlage ⟨200000000, 400000000⟩ hoechstLand 500000000 = 908200 := by
  decide

/-- Ein Beschluss unter der Grenze von zwei Millionen Euro ist ungültig, ebenso gleich hohe Schwellen. -/
theorem staffel_ungueltig :
    (Staffel.mk 199999999 400000000).gueltig = false ∧ (Staffel.mk 200000000 200000000).gueltig = false := by
  decide

/-- Die gesetzlichen Hundertsätze (0,13 und 0,19 vH) sind gültig, ein höherer nicht; zusammen 0,32 vH. -/
theorem saetze_gueltig :
    hoechstSaetze.gueltig = true ∧ (Saetze.mk 131 190).gueltig = false ∧ (Saetze.mk 130 191).gueltig = false ∧
    hoechstBund + hoechstLand = 320 := by
  decide

/-- Beispiel Umlage 1 mit den gesetzlichen Höchstsätzen (Annahme: es wird der Höchstsatz beschlossen): bei 120 000 Euro Vorsteuern und 5 Millionen Euro Umsatz
    zahlt ein Mitglied 156,00 Euro an die Bundeskammer und 228,00 Euro an die Landeskammer. -/
theorem ku1_beispiel :
    let s : Staffel := ⟨200000000, 400000000⟩
    ku1 s hoechstBund 500000000 12000000 = 15600 ∧ ku1 s hoechstLand 500000000 12000000 = 22800 ∧
    ku1Gesamt s hoechstSaetze 500000000 12000000 = 38400 := by
  decide

/-- Erhebungsgrenze: 150 000 Euro Umsatz: nichts, 150 000,01 Euro: die ganze Umlage. -/
theorem grenze_150000 :
    nichtErhoben 15000000 = true ∧ nichtErhoben 15000001 = false ∧
    ku1 ⟨200000000, 400000000⟩ hoechstLand 15000000 12000000 = 0 ∧
    ku1 ⟨200000000, 400000000⟩ hoechstLand 15000001 12000000 = 22800 := by
  decide

/-- Die Umsatzsteuer auf Investitionen wird abgezogen: bei 10 000 Euro aus Z 1, 2 000 Euro aus Z 2, 500 Euro aus Z 3 und 4 000 Euro Investitionen
    bleiben 8 500 Euro; sie kann die Grundlage nie unter null bringen. -/
theorem investitionen_abzug :
    grundlage ⟨1000000, 200000, 50000, 400000⟩ = 850000 ∧ grundlage ⟨1000, 0, 0, 5000⟩ = 0 := by
  decide

/-- Der Abzug verkleinert die Grundlage nie (Definitionssatz, ausgewiesen: entfaltet `grundlage`). -/
theorem abzug_nie_mehr (v : Vorsteuer) : grundlage v ≤ v.lieferer + v.uebergang + v.einfuhr := by
  unfold grundlage; omega

/-- Versicherungsunternehmen: bei 100 Millionen Euro Prämienvolumen, davon 40 Millionen aus Geschäften nach § 6 Abs 1 Z 1 VersStG, ist die Grundlage
    68 Millionen Euro (100 − 32); bei höchstens 0,041 vH sind das ohne die Staffel des Abs 3 Z 2 (Schwellenwerte ab 16 Millionen Euro, nicht modelliert) höchstens 27 880 Euro, aufgeteilt im Verhältnis 130 : 190 (Bund : Länder). -/
theorem versicherung_beispiel :
    grundlageVersicherung 10000000000 4000000000 = 6800000000 ∧
    6800000000 * hoechstVersicherung / NENNER = 2788000 ∧
    teilung 2788000 hoechstSaetze = (1132625, 1655375) := by
  decide

/-- Die Aufteilung verliert nichts und erfindet nichts: Bundeskammer und Landeskammern erhalten zusammen das Aufkommen. -/
theorem teilung_summe (auf : Nat) (sz : Saetze) : (teilung auf sz).1 + (teilung auf sz).2 = auf := by
  unfold teilung
  by_cases h : sz.bund + sz.land = 0
  · simp [h]
  · simp only [h, ite_false]
    have : auf * sz.bund / (sz.bund + sz.land) ≤ auf := by
      apply Nat.div_le_of_le_mul
      calc auf * sz.bund ≤ auf * (sz.bund + sz.land) := Nat.mul_le_mul_left _ (by omega)
        _ = (sz.bund + sz.land) * auf := Nat.mul_comm _ _
    omega

/-! ## Sätze zur Umlage 2 -/

/-- **Die Umlage 2 hat die Grundlage des Dienstgeberbeitrags** (Definitionssatz, ausgewiesen; § 122 Abs 8, VwGH Ra 2024/15/0044 L02): Der Dienstgeberbeitrag ist die
    Beitragsgrundlage mal dem Beitragssatz; die Beitragsgrundlage ist die der Umlage 2. -/
theorem ku2_grundlage_wie_db (jahr lohn : Nat) (b : Bool) (f : Option Bool) (s : Nat)
    (hs : FLAG.Dienstgeberbeitrag.satz jahr f = some s) :
    FLAG.Dienstgeberbeitrag.beitrag jahr lohn b f = some (ku2Grundlage jahr lohn b * s / 100000) := by
  unfold FLAG.Dienstgeberbeitrag.beitrag ku2Grundlage
  by_cases h : (b && decide (jahr < 2028)) = true <;> simp [h, hs]

/-- Bis 2027 fällt für Personen ab dem 60. Lebensjahr keine Umlage 2 an (Grundlage null, § 41 Abs 4 lit f FLAG; Definitionssatz, ausgewiesen: entfaltet `ku2Grundlage`). -/
theorem ku2_bis_2027_alter (jahr lohn : Nat) (h : jahr < 2028) : ku2Grundlage jahr lohn true = 0 := by
  simp [ku2Grundlage, h]

/-- Ab 2028 ist die Ausnahme für Personen ab dem 60. Lebensjahr aufgehoben: Die Umlage 2 fällt auch für sie an (Grundlage wie für jeden anderen; Definitionssatz, ausgewiesen: entfaltet `ku2Grundlage`, der Gehalt liegt in FLAG § 41 und § 55 Abs 72 Z 2 FLAG). -/
theorem ku2_ab_2028_ohne_alterausnahme (jahr lohn : Nat) (b : Bool) (h : 2028 ≤ jahr) :
    ku2Grundlage jahr lohn b = FLAG.Dienstgeberbeitrag.grundlage jahr lohn := by
  have : ¬ jahr < 2028 := by omega
  simp [ku2Grundlage, this]

/-- Die Höchstgrenze der Landeskammern: bei gültigem Beschluss höchstens 0,29 vH der Beitragsgrundlage (Definitionssatz, ausgewiesen: folgt aus `ku2LandGueltig`; der Gehalt liegt in § 122 Abs 8). -/
theorem ku2_hoechst_land (jahr lohn : Nat) (b : Bool) {satz : Nat} (h : ku2LandGueltig satz = true) :
    ku2 jahr lohn b satz ≤ ku2Grundlage jahr lohn b * hoechstKu2Land / NENNER := by
  unfold ku2
  have h' : satz ≤ hoechstKu2Land := by simpa [ku2LandGueltig] using h
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h')

/-- Die Höchstgrenze der Bundeskammer: bei gültigem Beschluss höchstens 0,15 vH der Beitragsgrundlage (Definitionssatz, ausgewiesen: folgt aus `ku2BundGueltig`; der Gehalt liegt in § 122 Abs 9). -/
theorem ku2_hoechst_bund (jahr lohn : Nat) (b : Bool) {satz : Nat} (h : ku2BundGueltig satz = true) :
    ku2 jahr lohn b satz ≤ ku2Grundlage jahr lohn b * hoechstKu2Bund / NENNER := by
  unfold ku2
  have h' : satz ≤ hoechstKu2Bund := by simpa [ku2BundGueltig] using h
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h')

/-- Die Grundlage wächst mit dem Lohn (die Freigrenze von 1 460 Euro bis 2026 springt nach oben, nie nach unten). -/
theorem ku2_grundlage_monoton (jahr : Nat) (b : Bool) {a c : Nat} (h : a ≤ c) :
    ku2Grundlage jahr a b ≤ ku2Grundlage jahr c b := by
  unfold ku2Grundlage FLAG.Dienstgeberbeitrag.grundlage
  split
  · exact Nat.zero_le _
  · split
    · split <;> split <;> omega
    · exact h

/-- Beispiel (Höchstsätze angenommen): bei 4 000 Euro Monatslohn 2026 sind 0,29 vH 11,60 Euro und 0,15 vH 6,00 Euro; bei 1 400 Euro Lohn wirkt die Freigrenze
    (Grundlage 305 Euro), bei 1 500 Euro nicht, 2027 ist sie weg; wer 2027 über 60 ist, zahlt nichts, 2028 aber doch. -/
theorem ku2_beispiele :
    ku2 2026 400000 false hoechstKu2Land = 1160 ∧ ku2 2026 400000 false hoechstKu2Bund = 600 ∧
    ku2Grundlage 2026 140000 false = 30500 ∧ ku2Grundlage 2026 150000 false = 150000 ∧
    ku2Grundlage 2027 140000 false = 140000 ∧
    ku2 2027 400000 true hoechstKu2Land = 0 ∧ ku2 2028 400000 true hoechstKu2Land = 1160 := by
  decide

/-- Die Gesamtbelastung durch beide Höchstgrenzen der Umlage 2: 0,44 vH (Definitionssatz, ausgewiesen: Summe der beiden Konstanten). -/
theorem ku2_beide_hoechst : hoechstKu2Land + hoechstKu2Bund = 440 := by decide

end AustrianLawLean.WKG.Kammerumlage
