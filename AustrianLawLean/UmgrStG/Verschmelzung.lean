import AustrianLawLean.Grundlagen.Datum

/-!
# Verschmelzung (Art I UmgrStG: §§ 1, 2, 3, 4, 5, 6)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umgründungssteuergesetz (UmgrStG, BGBl. Nr. 699/1991):
§ 1 (`NOR40254337`), § 2 (`NOR12055741`), § 3 (`NOR40205137`), § 4 (`NOR40043773`), § 5 (`NOR40254338`),
§ 6 (`NOR40218440`). Die sechs Bestimmungen sind in der Fassung vom 1. Jänner 2030 dieselben; eine kundgemachte künftige
Fassung gibt es nicht. (§ 9 UmgrStG, die Umwandlung, hat dagegen eine ab 1. Jänner 2028 geltende zweite Fassung:
siehe `AustrianLawLean.UmgrStG.Umwandlung`.)

Zitate:
* **§ 1 Abs 1 Z 1 bis 4 UmgrStG:** „Verschmelzungen im Sinne dieses Bundesgesetzes sind 1. Verschmelzungen auf Grund
  gesellschaftsrechtlicher Vorschriften, 2. Verschmelzungen im Sinne gesellschaftsrechtlicher Vorschriften auf Grund anderer
  Gesetze, 3. Vermögensübertragungen im Sinne des § 236 des Aktiengesetzes und 4. Verschmelzungen ausländischer Körperschaften
  im Ausland auf Grund vergleichbarer Vorschriften.“
* **§ 1 Abs 2 Satz 1 UmgrStG:** „Abs. 1 Z 1 bis 4 findet nur insoweit Anwendung, als das Besteuerungsrecht der Republik
  Österreich hinsichtlich der stillen Reserven einschließlich eines allfälligen Firmenwertes bei der übernehmenden Körperschaft
  nicht eingeschränkt wird.“
* **§ 1 Abs 3 UmgrStG:** „Auf Verschmelzungen sind die §§ 2 bis 6 anzuwenden“ (so steht der Satz im RIS; ein Nachsatz fehlt).
* **§ 2 Abs 1 UmgrStG:** „Bei der Ermittlung des Gewinnes ist für das mit dem Verschmelzungsstichtag endende Wirtschaftsjahr das
  Betriebsvermögen mit dem Wert anzusetzen, der sich nach den steuerrechtlichen Vorschriften über die Gewinnermittlung ergibt.“
* **§ 2 Abs 3 UmgrStG:** „Das Einkommen der übertragenden Körperschaft ist so zu ermitteln, als ob der Vermögensübergang mit
  Ablauf des Verschmelzungsstichtages erfolgt wäre.“
* **§ 2 Abs 5 UmgrStG:** „Verschmelzungsstichtag ist der Tag, zu dem die Schlußbilanz aufgestellt ist, die der Verschmelzung
  zugrunde gelegt wird. Zum Verschmelzungsstichtag ist weiters eine Verschmelzungsbilanz aufzustellen, in der die nach Abs. 1 oder 2
  steuerlich maßgebenden Buchwerte oder Werte und das sich daraus ergebende Verschmelzungskapital unter Berücksichtigung
  nachträglicher Veränderungen im Sinne des Abs. 4 darzustellen sind.“
* **§ 3 Abs 1 Z 1 UmgrStG:** „Für die übernehmende Körperschaft gilt Folgendes: 1. Sie hat die zum Verschmelzungsstichtag
  steuerlich maßgebenden Buchwerte im Sinne des § 2 fortzuführen.“
* **§ 3 Abs 1 Z 2 UmgrStG:** „Soweit das Besteuerungsrecht der Republik Österreich hinsichtlich des übernommenen Vermögens
  entsteht, gilt Folgendes: – Das übernommene Vermögen ist mit dem gemeinen Wert anzusetzen. – Wird Vermögen ganz oder teilweise
  übernommen, für das die Abgabenschuld bei der übernehmenden Körperschaft oder einer konzernzugehörigen Körperschaft der
  übernehmenden Körperschaft nicht festgesetzt worden ist oder gemäß § 16 Abs. 1a nicht entstanden ist, sind die fortgeschriebenen
  Buchwerte, höchstens aber die gemeinen Werte anzusetzen.“
* **§ 3 Abs 2 und 3 UmgrStG:** „Buchgewinne und Buchverluste bleiben bei der Gewinnermittlung außer Ansatz. (3) Unabhängig vom
  Vorliegen eines Buchgewinnes oder -verlustes sind Veränderungen des Betriebsvermögens, die aus der Vereinigung von Aktiven und
  Passiven (Confusio) stammen, in dem dem Verschmelzungsstichtag folgenden Wirtschaftsjahr zu berücksichtigen.“
* **§ 4 Z 1 lit a und c UmgrStG:** „§ 8 Abs. 4 Z 2 des Körperschaftsteuergesetzes 1988 ist nach Maßgabe folgender Bestimmungen
  anzuwenden: 1. a) Verluste der übertragenden Körperschaft, die bis zum Verschmelzungsstichtag entstanden und noch nicht
  verrechnet sind, gelten im Rahmen der Buchwertfortführung ab dem dem Verschmelzungsstichtag folgenden Veranlagungszeitraum der
  übernehmenden Körperschaft insoweit als abzugsfähige Verluste dieser Körperschaft, als sie den übertragenen Betrieben,
  Teilbetrieben oder nicht einem Betrieb zurechenbaren Vermögensteilen zugerechnet werden können. Voraussetzung ist weiters, daß
  das übertragene Vermögen am Verschmelzungsstichtag tatsächlich vorhanden ist. […] c) Ist in den Fällen der lit. a und b der
  Umfang der Betriebe, Teilbetriebe oder nicht einem Betrieb zurechenbaren Vermögensteile am Verschmelzungsstichtag gegenüber
  jenem im Zeitpunkt des Entstehens der Verluste derart vermindert, daß nach dem Gesamtbild der wirtschaftlichen Verhältnisse
  eine Vergleichbarkeit nicht mehr gegeben ist, ist der von diesen Betrieben, Teilbetrieben oder Vermögensteilen verursachte
  Verlust vom Abzug ausgeschlossen.“
* **§ 5 Abs 1 Z 1 und 2 UmgrStG:** „Für die Anteilsinhaber gilt Folgendes: 1. Der Austausch von Anteilen an der übertragenden
  Körperschaft auf Grund der Verschmelzung gilt nicht als Tausch. Die Anteile an der übernehmenden Körperschaft gelten mit Beginn
  des dem Verschmelzungsstichtag folgenden Tages als erworben. 2. Zuzahlungen auf Grund gesellschaftsrechtlicher Vorschriften
  kürzen die Anschaffungskosten oder Buchwerte.“
* **§ 5 Abs 2 UmgrStG:** „Für neue Anteile sind die Anschaffungszeitpunkte der alten Anteile maßgeblich.“
* **§ 6 Abs 2 UmgrStG:** „Entsprechen die Beteiligungsverhältnisse nach der Verschmelzung nicht den Wertverhältnissen, gilt der
  Unterschiedsbetrag, wenn der Wertausgleich nicht auf andere Weise erfolgt, als unentgeltlich zugewendet. Die Wertverhältnisse
  sind im Zweifel durch das Gutachten eines Sachverständigen nachzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UmgrStG §3" --gericht Vwgh --text` und `"UmgrStG §2"` (Vwgh).
* **VwGH Ro 2016/15/0032 (ECLI:AT:VWGH:2018:RO2016150032.J01, zu § 13 UmgrStG, Einbringung):** „Bei der - dem Steuerrecht im
  Allgemeinen fremden - Rückwirkung (auf den Einbringungsstichtag nach § 13 UmgrStG) handelt es sich erst um die Rechtsfolge
  einer Umgründung nach UmgrStG.“ Der Rechtssatz zu § 13 gilt dem Wortlaut nach für die Einbringung; für die Verschmelzung
  (§ 2 Abs 3, § 3 Abs 1 Z 4) ist die Übertragung auf den Verschmelzungsstichtag eine **Analogie**.
* VwGH Ro 2021/13/0015 (ECLI:AT:VWGH:2022:RO2021130015.J03, zitiert in `AustrianLawLean.KStG.Koerperschaftsteuer`): „Der VwGH
  teil die Rechtsansicht, wonach die bisher noch nicht verrechneten Mindeststeuern iSd § 24 Abs. 4 KStG 1988 im Zuge einer dem
  UmgrStG 1991 unterliegenden Verschmelzung auf den Rechtsnachfolger übergehen.“ Mindeststeuern sind hier nicht modelliert.

## Befunde

* **Eine Verschmelzung deckt zu Buchwerten nichts auf (`buchwert_deckt_nichts_auf`):** Solange das Besteuerungsrecht
  Österreichs nicht eingeschränkt wird und nicht erst entsteht, setzt die übernehmende Körperschaft die Buchwerte fort; stille
  Reserven bleiben steuerlich unberührt, egal wie groß sie sind (Modell: Unterschied zwischen Verkehrswert und Buchwert, Beispiel
  `verschmelzung_stille_reserven`).
* **Entsteht das Besteuerungsrecht erst durch die Verschmelzung, gilt der gemeine Wert (`gemeinerWert_deckt_reserven_auf`):**
  Die übernehmende Körperschaft setzt das Vermögen mit dem gemeinen Wert an; die Reserven werden bei ihr „aufgedeckt“ in dem
  Sinn, dass der Ansatz um den Unterschied zwischen gemeinem Wert und Buchwert höher ist (wer diesen Betrag wann und wie
  versteuert, steht nicht in § 3).
* **Zuzahlungen kürzen die Anschaffungskosten (`zuzahlung_kuerzt_anschaffungskosten`):** Wer bei der Verschmelzung eine bare
  Zuzahlung erhält, hat entsprechend niedrigere Anschaffungskosten der neuen Anteile; übersteigt die Zuzahlung die Anschaffungskosten,
  wird die Zahl negativ (`zuzahlung_ueber_anschaffungskosten`), und das Gesetz sagt dazu in § 5 nichts.
* **Unentgeltliche Zuwendung bei falschem Umtauschverhältnis (`zwei_gesellschafter_symmetrisch`):** Bei zwei Gesellschaftern ist
  der Betrag, den der eine als unentgeltlich zugewendet gilt, genau der, den der andere erhält (im Modell exakt, Promille-Rechnung).

**Annahmen:** Beträge sind ganze Cent (`Int`). Das Verschmelzungskapital wird als Saldo der steuerlich maßgebenden Buchwerte von
Aktiven und Passiven gelesen (der Wortlaut des § 2 Abs 5 nennt den Saldo nicht ausdrücklich; Lesart). Die Verhältnisse nach § 6 Abs 2
werden in Promille des Gesamtwerts gerechnet, der Unterschiedsbetrag wird abgerundet.

## Nicht modelliert

* Die Anwendung bei eingeschränktem Besteuerungsrecht (§ 1 Abs 2 Satz 1 liefert nur „nicht anzuwenden“; was dann gilt, ist
  allgemeines Steuerrecht, § 20 KStG, nicht modelliert), die Ratenzahlung (§ 1 Abs 2 Satz 2), ausländisches Vermögen (§ 2 Abs 2),
  Ausschüttungen nach dem Stichtag (§ 2 Abs 4), die internationale Schachtelbeteiligung (§ 3 Abs 4, § 5 Abs 7), die Rechtsfolgen
  für ausländische Anteilsinhaber (§ 5 Abs 1 Z 3 bis 6), die Fälle des Unterbleibens der Anteilsgewährung (§ 5 Abs 5 und 6),
  Mindeststeuern, die Verlustkürzung bei verbundenen Körperschaften (§ 4 Z 1 lit d) und der Mantelkauf (§ 4 Z 2), Arbeitgebereigenschaft
  (§ 6 Abs 1), Abfindungsangebot (§ 6 Abs 3), Umsatzsteuer (§ 6 Abs 4: nicht steuerbar; Rechtsnachfolge) und Grunderwerbsteuer
  (§ 6 Abs 5, siehe `AustrianLawLean.UmgrStG.Grunderwerbsteuer`).
* Die gesellschaftsrechtlichen Voraussetzungen (Beschluss, Frist der Schlussbilanz): `AustrianLawLean.UmgrStG.Gesellschaftsrecht`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UmgrStG.Verschmelzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Anwendungsbereich (§ 1) -/

/-- § 1 Abs 1 Z 1 bis 4: die vier Arten der Verschmelzung im Sinne des UmgrStG. -/
inductive Art where
  /-- Z 1: Verschmelzung auf Grund gesellschaftsrechtlicher Vorschriften. -/
  | gesellschaftsrechtlich
  /-- Z 2: Verschmelzung im Sinne gesellschaftsrechtlicher Vorschriften auf Grund anderer Gesetze. -/
  | aufGrundAndererGesetze
  /-- Z 3: Vermögensübertragung im Sinne des § 236 AktG. -/
  | vermoegensuebertragung
  /-- Z 4: Verschmelzung ausländischer Körperschaften im Ausland auf Grund vergleichbarer Vorschriften. -/
  | auslaendischImAusland
  deriving DecidableEq, Repr

/-- Was mit dem Besteuerungsrecht der Republik Österreich hinsichtlich der stillen Reserven bei der übernehmenden Körperschaft
    geschieht (§ 1 Abs 2 Satz 1, § 3 Abs 1 Z 2). -/
inductive Besteuerungsrecht where
  /-- Das Besteuerungsrecht bleibt, wie es war. -/
  | unveraendert
  /-- Das Besteuerungsrecht wird eingeschränkt. -/
  | eingeschraenkt
  /-- Das Besteuerungsrecht entsteht erst durch die Verschmelzung. -/
  | entsteht
  deriving DecidableEq, Repr

/-- Ob die §§ 2 bis 6 gelten (§ 1 Abs 2 Satz 1 und Abs 3). -/
inductive Anwendung where
  /-- Die Verschmelzung fällt unter die §§ 2 bis 6. -/
  | anwendbar
  /-- Nur insoweit anwendbar, als das Besteuerungsrecht nicht eingeschränkt wird: bei Einschränkung gelten die §§ 2 bis 6
      nicht (was stattdessen gilt, ist hier nicht modelliert). -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Satz 1 und Abs 3: Bei einer Einschränkung des Besteuerungsrechts hinsichtlich der stillen Reserven bei der
    übernehmenden Körperschaft findet Abs 1 keine Anwendung; sonst sind die §§ 2 bis 6 anzuwenden. -/
def anwendung : Besteuerungsrecht → Anwendung
  | .eingeschraenkt => .nichtAnwendbar
  | .unveraendert => .anwendbar
  | .entsteht => .anwendbar

/-! ## Wertansatz bei der übernehmenden Körperschaft (§ 3 Abs 1 Z 1 und 2) -/

/-- Mit welchem Wert die übernehmende Körperschaft das übernommene Vermögen ansetzt. -/
inductive Ansatz where
  /-- § 3 Abs 1 Z 1: die zum Verschmelzungsstichtag steuerlich maßgebenden Buchwerte werden fortgeführt. -/
  | buchwert
  /-- § 3 Abs 1 Z 2 erster Teilstrich: Besteuerungsrecht entsteht, Ansatz mit dem gemeinen Wert. -/
  | gemeinerWert
  /-- § 3 Abs 1 Z 2 zweiter Teilstrich: Die Abgabenschuld wurde nicht festgesetzt (oder entstand nach § 16 Abs 1a nicht):
      die fortgeschriebenen Buchwerte, höchstens aber die gemeinen Werte. -/
  | buchwertHoechstensGemeinerWert
  /-- Bei Einschränkung des Besteuerungsrechts regelt § 3 keinen Ansatz (das Gesetz ist nach § 1 Abs 2 nicht anzuwenden). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 1 und 2: Der Ansatz bei der übernehmenden Körperschaft. `abgabenschuldNichtFestgesetzt` ist der Parameter für
    den zweiten Teilstrich (die Abgabenschuld bei der übernehmenden oder einer konzernzugehörigen Körperschaft wurde nicht
    festgesetzt oder ist nach § 16 Abs 1a nicht entstanden); er wirkt nur, wenn das Besteuerungsrecht entsteht. -/
def ansatz (b : Besteuerungsrecht) (abgabenschuldNichtFestgesetzt : Bool) : Ansatz :=
  match b with
  | .unveraendert => .buchwert
  | .eingeschraenkt => .nichtGeregelt
  | .entsteht => if abgabenschuldNichtFestgesetzt then .buchwertHoechstensGemeinerWert else .gemeinerWert

/-- Der Betrag, mit dem angesetzt wird, bei Buchwert `b` und gemeinem Wert `w` (in Cent); `none`, wenn § 3 keinen Ansatz regelt. -/
def betrag (a : Ansatz) (b w : Int) : Option Int :=
  match a with
  | .buchwert => some b
  | .gemeinerWert => some w
  | .buchwertHoechstensGemeinerWert => some (min b w)
  | .nichtGeregelt => none

/-- Der Unterschied zwischen dem Ansatz und dem Buchwert (in Cent): positiv, wenn stille Reserven in den Ansatz übergehen, negativ
    bei einer Abwertung auf den niedrigeren gemeinen Wert; `none`, wenn § 3 keinen Ansatz regelt. -/
def aufgedeckt (a : Ansatz) (b w : Int) : Option Int :=
  (betrag a b w).map (· - b)

/-- Befund (§ 3 Abs 1 Z 1): Bei Buchwertfortführung ist der Unterschied zwischen Ansatz und Buchwert null, welchen gemeinen Wert das
    Vermögen auch hat. -/
theorem buchwert_deckt_nichts_auf (b w : Int) : aufgedeckt .buchwert b w = some 0 := by
  simp [aufgedeckt, betrag]

/-- Befund (§ 3 Abs 1 Z 2 erster Teilstrich): Entsteht das Besteuerungsrecht (und ist keine Abgabenschuld offen), ist der Ansatz der
    gemeine Wert; der Unterschied zum Buchwert ist der Unterschied zwischen gemeinem Wert und Buchwert (die stillen Reserven). -/
theorem gemeinerWert_deckt_reserven_auf (b w : Int) :
    aufgedeckt (ansatz .entsteht false) b w = some (w - b) := by
  simp [aufgedeckt, betrag, ansatz]

/-- Befund (§ 3 Abs 1 Z 2 zweiter Teilstrich): Mit nicht festgesetzter Abgabenschuld wird nie über den gemeinen Wert angesetzt und nie
    mehr als der Buchwert: der Unterschied zum Buchwert ist höchstens null. -/
theorem fortgeschrieben_nie_aufdeckung (b w : Int) :
    ∃ x, aufgedeckt (ansatz .entsteht true) b w = some x ∧ x ≤ 0 := by
  refine ⟨min b w - b, ?_, ?_⟩
  · simp [aufgedeckt, betrag, ansatz]
  · omega

/-- Ausgewiesen (entfaltet die Definition): Bei eingeschränktem Besteuerungsrecht regelt § 3 keinen Ansatz und die §§ 2 bis 6 sind
    nach § 1 Abs 2 nicht anzuwenden. -/
theorem eingeschraenkt_nicht_anwendbar (a : Bool) (b w : Int) :
    anwendung .eingeschraenkt = .nichtAnwendbar ∧
    aufgedeckt (ansatz .eingeschraenkt a) b w = none := by
  simp [anwendung, aufgedeckt, betrag, ansatz]

/-! ## Verschmelzungskapital (§ 2 Abs 5) -/

/-- § 2 Abs 5 Satz 2 (Lesart): Das Verschmelzungskapital ist der Saldo der steuerlich maßgebenden Buchwerte der Aktiven und Passiven
    in der Verschmelzungsbilanz (in Cent; negativ, wenn die Passiven überwiegen). -/
def verschmelzungskapital (aktiva passiva : Int) : Int := aktiva - passiva

/-- Ein negatives Verschmelzungskapital bedeutet: Das übertragene Vermögen hat einen negativen Buchwert (die Passiven übersteigen die
    Aktiven). -/
theorem negatives_kapital_iff (a p : Int) : verschmelzungskapital a p < 0 ↔ a < p := by
  unfold verschmelzungskapital; omega

/-! ## Anteilsinhaber (§ 5 Abs 1 Z 1 und 2, Abs 2) -/

/-- § 5 Abs 1 Z 2: Die Anschaffungskosten (oder Buchwerte) der neuen Anteile sind die alten, gekürzt um erhaltene Zuzahlungen (in
    Cent). Übersteigt die Zuzahlung die alten Anschaffungskosten, ergibt sich ein negativer Wert; was das Gesetz dazu ordnet, steht
    nicht in § 5. -/
def neueAnschaffungskosten (alt zuzahlung : Int) : Int := alt - zuzahlung

/-- Befund (§ 5 Abs 1 Z 2): Je höher die Zuzahlung, desto niedriger die Anschaffungskosten der neuen Anteile. -/
theorem zuzahlung_kuerzt_anschaffungskosten (alt z z' : Int) (h : z ≤ z') :
    neueAnschaffungskosten alt z' ≤ neueAnschaffungskosten alt z := by
  unfold neueAnschaffungskosten; omega

/-- Befund: Ohne Zuzahlung bleiben die Anschaffungskosten gleich (der Austausch gilt nicht als Tausch, § 5 Abs 1 Z 1). -/
theorem ohne_zuzahlung_gleich (alt : Int) : neueAnschaffungskosten alt 0 = alt := by
  unfold neueAnschaffungskosten; omega

/-- Befund: Eine Zuzahlung über den Anschaffungskosten ergibt im Modell einen negativen Wert. -/
theorem zuzahlung_ueber_anschaffungskosten :
    neueAnschaffungskosten 100000 150000 < 0 := by
  decide

/-- § 5 Abs 1 Z 1 Satz 2: Die Anteile an der übernehmenden Körperschaft gelten mit Beginn des dem Verschmelzungsstichtag folgenden
    Tages als erworben. -/
def erworbenAb (stichtag : Datum) : Datum := folgetag stichtag

/-- § 5 Abs 2: Für neue Anteile sind die Anschaffungszeitpunkte der alten Anteile maßgeblich. -/
def massgeblicherAnschaffungszeitpunkt (alterZeitpunkt : Datum) : Datum := alterZeitpunkt

/-- Beispiel: Verschmelzungsstichtag 31. Dezember 2025: Die neuen Anteile gelten ab 1. Jänner 2026 als erworben; der maßgebliche
    Anschaffungszeitpunkt bleibt der der alten Anteile (hier 15. März 2019). -/
theorem anteile_zeitpunkte :
    erworbenAb ⟨2025, 12, 31⟩ = ⟨2026, 1, 1⟩ ∧
    massgeblicherAnschaffungszeitpunkt ⟨2019, 3, 15⟩ = ⟨2019, 3, 15⟩ := by
  decide

/-! ## Wertverhältnisse und unentgeltliche Zuwendung (§ 6 Abs 2) -/

/-- § 6 Abs 2: Der Unterschiedsbetrag, der als unentgeltlich zugewendet gilt, wenn die Beteiligung eines Gesellschafters nach der
    Verschmelzung (`beteiligungPromille`) kleiner ist als sein Anteil am Wert (`wertPromille`) und der Wertausgleich nicht auf andere
    Weise erfolgt: `gesamtwert` in Cent, Promille von 0 bis 1000, abgerundet. Ist die Beteiligung nicht kleiner, ist es null (der
    Gesellschafter erhält, statt zuzuwenden). -/
def zugewendet (gesamtwert wertPromille beteiligungPromille : Nat) : Nat :=
  (wertPromille - beteiligungPromille) * gesamtwert / 1000

/-- Der Betrag, den ein Gesellschafter durch das abweichende Verhältnis erhält (Gegenstück zu `zugewendet`). -/
def erhalten (gesamtwert wertPromille beteiligungPromille : Nat) : Nat :=
  (beteiligungPromille - wertPromille) * gesamtwert / 1000

/-- Befund (§ 6 Abs 2): Bei zwei Gesellschaftern ist der Betrag, den der eine als zugewendet hat, genau der, den der andere erhält. -/
theorem zwei_gesellschafter_symmetrisch (g wa ba : Nat) (ha : wa ≤ 1000) (_hb : ba ≤ 1000) :
    zugewendet g wa ba = erhalten g (1000 - wa) (1000 - ba) := by
  unfold zugewendet erhalten
  have : 1000 - ba - (1000 - wa) = wa - ba := by omega
  rw [this]

/-- Stimmen die Beteiligungen mit den Wertverhältnissen überein, gibt es keine Zuwendung. -/
theorem gleiche_verhaeltnisse_keine_zuwendung (g w : Nat) : zugewendet g w w = 0 := by
  simp [zugewendet]

/-- Beispiel: Ein Gesellschafter hat nach dem Wert 600 Promille, bekommt aber nur 500 Promille der Anteile an einem
    Gesamtvermögen von 1 000 000 Euro: Er wendet 100 000 Euro zu (im Modell, in Cent 10 000 000). -/
theorem beispiel_zuwendung :
    zugewendet 100000000 600 500 = 10000000 ∧ erhalten 100000000 400 500 = 10000000 := by
  decide

/-! ## Verlustübergang (§ 4 Z 1 lit a und c) -/

/-- § 4 Z 1 lit a und c: Der Verlust der übertragenden Körperschaft, der bei der übernehmenden als abzugsfähig gilt: höchstens der den
    übertragenen Betrieben, Teilbetrieben oder Vermögensteilen zurechenbare Teil (`zurechenbar`), und nur, wenn das Vermögen am
    Verschmelzungsstichtag tatsächlich vorhanden ist (`vorhanden`) und die Vergleichbarkeit nach dem Gesamtbild nicht verloren ist
    (`vergleichbar`; Wertung, Parameter). Beträge in Cent. -/
def abzugsfaehigerVerlust (verlust zurechenbar : Nat) (vorhanden vergleichbar : Bool) : Nat :=
  if vorhanden && vergleichbar then min verlust zurechenbar else 0

/-- Befund: Der übergehende Verlust ist nie größer als der Verlust und nie größer als der zurechenbare Teil. -/
theorem verlust_hoechstens_zurechenbar (v z : Nat) (a b : Bool) :
    abzugsfaehigerVerlust v z a b ≤ v ∧ abzugsfaehigerVerlust v z a b ≤ z := by
  unfold abzugsfaehigerVerlust
  split <;> omega

/-- Befund: Fehlt eine der beiden Voraussetzungen, geht kein Verlust über. -/
theorem ohne_voraussetzung_kein_verlust (v z : Nat) (a b : Bool) (h : (a && b) = false) :
    abzugsfaehigerVerlust v z a b = 0 := by
  unfold abzugsfaehigerVerlust
  simp [h]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Das übertragene Vermögen hat einen Buchwert von 400 000 Euro und einen gemeinen Wert von 1 000 000 Euro. Bei
    unverändertem Besteuerungsrecht werden 0 Euro aufgedeckt; entstünde das Besteuerungsrecht erst durch die Verschmelzung, wären es
    600 000 Euro Unterschied im Ansatz; bei Einschränkung ist die Verschmelzung nicht anwendbar (`none`). Alle drei Ausgänge treten auf. -/
theorem verschmelzung_stille_reserven :
    aufgedeckt (ansatz .unveraendert false) 40000000 100000000 = some 0 ∧
    aufgedeckt (ansatz .entsteht false) 40000000 100000000 = some 60000000 ∧
    aufgedeckt (ansatz .eingeschraenkt false) 40000000 100000000 = none ∧
    anwendung .eingeschraenkt = .nichtAnwendbar ∧ anwendung .unveraendert = .anwendbar ∧
    anwendung .entsteht = .anwendbar := by
  decide

/-- Beispiel (Verlust): Verlust 80 000 Euro, davon 50 000 Euro den übertragenen Betrieben zurechenbar: Mit tatsächlich vorhandenem und
    vergleichbarem Vermögen gehen 50 000 Euro über; ist die Vergleichbarkeit verloren (oder das Vermögen nicht vorhanden), 0. -/
theorem beispiel_verlust :
    abzugsfaehigerVerlust 8000000 5000000 true true = 5000000 ∧
    abzugsfaehigerVerlust 8000000 5000000 true false = 0 ∧
    abzugsfaehigerVerlust 8000000 5000000 false true = 0 := by
  decide

/-- Beispiel (Verschmelzungskapital): Aktiven 500 000 Euro, Passiven 350 000 Euro: Verschmelzungskapital 150 000 Euro; mit Passiven
    600 000 Euro negativ (100 000 Euro, im Modell als negative Zahl). -/
theorem beispiel_verschmelzungskapital :
    verschmelzungskapital 50000000 35000000 = 15000000 ∧
    verschmelzungskapital 50000000 60000000 = -10000000 := by
  decide

end AustrianLawLean.UmgrStG.Verschmelzung
