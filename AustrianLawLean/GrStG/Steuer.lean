import AustrianLawLean.MRG.Mietvertrag

/-!
# Grundsteuer: Steuermessbetrag, Hebesatz, Zerlegung (§§ 9, 18, 19, 24, 26, 27 GrStG 1955)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Grundsteuergesetz 1955, Gesetzesnummer
10003845: § 9 (`NOR12042542`), § 18 (`NOR40019018`), § 19 (`NOR40019021`), § 24 (`NOR40019022`),
§ 26 (`NOR12042559`), § 27 (`NOR12042560`). Mit `--datum 2030-01-01` abgefragt: keine künftige Fassung
des § 19 (die Reform der Einheitswerte steht nicht im Gesetzestext, siehe „Nicht modelliert“).
Mietrechtsgesetz § 21 (`NOR40008322`) nur als Verweis.

Zitate:
* **§ 18 Abs 1:** „Bei der Berechnung der Grundsteuer ist von einem Steuermeßbetrag auszugehen. Dieser
  ist durch Anwendung der Steuermesszahl (§ 19) auf den Einheitswert zu ermitteln und auf volle Cent
  abzurunden oder aufzurunden. Hiebei sind Beträge bis einschließlich 0,5 Cent abzurunden, Beträge über
  0,5 Cent aufzurunden. Steuermessbeträge unter 15 Cent sind nicht festzustellen.“
* **§ 19:** „Die Steuermeßzahl beträgt: 1. Bei land- und forstwirtschaftlichen Betrieben (§ 1 Abs. 2 Z
  1) für die ersten angefangenen oder vollen 3 650 Euro des Einheitswertes 1.6 vom Tausend, für den Rest
  des Einheitswertes 2 vom Tausend; 2. bei Grundstücken (§ 1 Abs. 2 Z 2) allgemein 2 vom Tausend; diese
  Steuermeßzahl ermäßigt sich a) bei Einfamilienhäusern für die ersten angefangenen oder vollen 3 650
  Euro des Einheitswertes auf 0.5 vom Tausend, für die folgenden angefangenen oder vollen 7 300 Euro des
  Einheitswertes auf 1 vom Tausend, b) bei Mietwohngrundstücken und bei gemischtgenutzten Grundstücken
  für die ersten angefangenen oder vollen 3 650 Euro des Einheitswertes auf 1 vom Tausend, für die
  folgenden angefangenen oder vollen 3 650 Euro des Einheitswertes auf 1.5 vom Tausend, c) bei den
  übrigen Grundstücken für die ersten angefangenen oder vollen 3 650 Euro des Einheitswertes auf 1 vom
  Tausend.“
* **§ 27 Abs 1:** „Der Jahresbetrag der Steuer ist nach einem Hundertsatz (Hebesatz) des
  Steuermeßbetrages oder des auf die Gemeinde entfallenden Teiles des Steuermeßbetrages zu berechnen.
  Der Hebesatz wird nach Maßgabe der Bestimmungen des Finanzausgleichsgesetzes in der jeweils geltenden
  Fassung von der Gemeinde festgesetzt.“
* **§ 27 Abs 2:** „Der Hebesatz muß für alle in der Gemeinde gelegenen land- und forstwirtschaftlichen
  Betriebe (§ 1 Abs. 2 Z 1) einheitlich sein. Das gleiche gilt von dem Hebesatz für die in der Gemeinde
  gelegenen Grundstücke (§ 1 Abs. 2 Z 2). Der Hebesatz für die land- und forstwirtschaftlichen Betriebe
  kann jedoch von dem Hebesatz für die Grundstücke abweichen.“
* **§ 24:** „Erstreckt sich der Steuergegenstand über mehrere Gemeinden, so ist der Steuermeßbetrag zu
  zerlegen und auf die einzelnen Gemeinden zu verteilen. Die Zerlegungsanteile sind auf volle Cent
  abzurunden oder aufzurunden. Hierbei sind Beträge bis einschließlich 0,5 Cent abzurunden, Beträge über
  0,5 Cent aufzurunden.“
* **§ 26:** „Der Steuermeßbetrag ist nach dem Verhältnis zu zerlegen, in dem die Teile des maßgebenden
  Einheitswertes, die auf die einzelnen Gemeinden entfallen (§§ 13 bis 17), zueinander stehen.“
* **§ 9 Abs 1 und 2:** „Schuldner der Grundsteuer ist: 1. Der Eigentümer oder, wenn der Steuergegenstand
  ein grundstücksgleiches Recht ist, der Berechtigte. […] 2. wenn die Betriebsmittel oder Gebäude eines
  land- und forstwirtschaftlichen Betriebes (§ 1 Abs. 2 Z 1) einem anderen als dem Eigentümer des Grund
  und Bodens gehören, der Eigentümer des Grund und Bodens für den gesamten Betrieb; 3. im Falle des
  Baurechtes oder des Erbpachtrechtes der Berechtigte für den Grund und Boden und, wenn dieser bebaut
  ist, auch für die darauf stehenden Gebäude. (2) Gehört der Steuergegenstand mehreren, so sind sie
  Gesamtschuldner.“
* **MRG § 21 Abs 2:** „Die anteilig anrechenbaren öffentlichen Abgaben sind die von der Liegenschaft,
  auf die sich der Mietvertrag bezieht, zu entrichtenden laufenden öffentlichen Abgaben mit Ausnahme
  solcher, die nach landesgesetzlichen Bestimmungen auf die Mieter nicht überwälzt werden dürfen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GrStG §2" --gericht Vwgh` (46 Treffer, nur Befreiungen, siehe
`GrStG/Befreiung.lean`) und `ris.py judikatur "GrStG 1955 §19" --gericht Vwgh` (kein Treffer). Zu den
Steuermesszahlen, zur Rundung und zum Hebesatz keine Rechtsprechung gefunden; das Modell setzt nur den
Wortlaut um.

## Befunde

* **Ermäßigung nie teurer (`ermaessigung_nie_teurer`):** Für jeden Einheitswert ist der Steuermessbetrag
  eines Einfamilienhauses, eines Mietwohn- oder gemischt genutzten Grundstücks und der übrigen
  Grundstücke (§ 19 Z 2 lit a bis c) höchstens so hoch wie der allgemeine Satz von 2 vom Tausend
  (gerechnet vor der Rundung auf Cent).
* **Der Einheitswert steuert (`messbetrag_monoton`):** Ein höherer Einheitswert führt nie zu einem
  niedrigeren Steuermessbetrag; ebenso nie zu einem niedrigeren Jahresbetrag bei gleichem Hebesatz
  (`jahresbetrag_monoton_hebesatz`, `jahresbetrag_monoton_messbetrag`).
* **Einfamilienhaus mit Einheitswert 50 000 Euro:** Messbetrag 87,22 Euro im Modell (3 650 Euro zu 0,5,
  7 300 Euro zu 1, Rest 39 050 Euro zu 2 vom Tausend; 87,225 Euro, 0,5 Cent wird abgerundet), bei einem
  Hebesatz von 500 Prozent im Beispiel 436,10 Euro Jahresbetrag (`beispiel_efh`).
* **Rundung (`runden_halb_ab`):** „Bis einschließlich 0,5 Cent“ wird abgerundet, also 0,5 Cent zu 0 Cent
  und 0,51 Cent zu 1 Cent; die Rechnung `(x + 4999) / 10000` im Modell gibt genau das.
* **Zerlegung kann einen Cent verlieren (`zerlegung_summe_kann_abweichen`):** Teilt man einen
  Steuermessbetrag von 15 Cent gleichmäßig auf zwei Gemeinden, so bekommt jede 7,5 Cent, abgerundet
  7 Cent; die Summe ist 14 Cent. Das Gesetz sieht für diesen Rundungsrest keinen Ausgleich vor.
* **Kleinstbeträge entfallen (`kleinbetrag_nicht_festgestellt`):** Unter 15 Cent wird kein Steuermessbetrag
  festgestellt (`none`), nicht „0 Euro Steuer“.

**Annahmen:** Der Einheitswert und der Hebesatz sind Parameter; der Einheitswert ist als Betrag in Cent
gegeben. Die Rundung des Jahresbetrags nach § 27 ist im Gesetz nicht geregelt; das Modell rechnet
`messbetrag * hebesatz / 100` und rundet ab (Annahme des Modells, `jahresbetragCent`).

## Nicht modelliert

* Der Einheitswert selbst (Bewertungsgesetz 1955, Haupt- und Fortschreibungsfeststellung; die
  Einheitswerte stammen großteils aus 1973 und werden vom Finanzamt festgestellt, hier Eingabe).
* Die Zuordnung eines Grundstücks zur Art (Einfamilienhaus, Mietwohngrundstück, gemischt genutzt,
  übrige): Eingabe `Grundstuecksart` (Begriffe des Bewertungsgesetzes), Betriebe der Land- und
  Forstwirtschaft nur mit der Messzahl des § 19 Z 1.
* Lesart der Ermäßigung: Die Staffeln des § 19 Z 2 lit a bis c ermäßigen nur die ersten Stufen; der
  Rest des Einheitswertes bleibt bei 2 vom Tausend (Wortlaut: „diese Steuermeßzahl ermäßigt sich […] für
  die ersten […]“). Das Modell folgt dieser Lesart; eine Rechtsprechungsstelle dazu wurde nicht gefunden.
* Der Höchstsatz des Hebesatzes nach dem Finanzausgleichsgesetz (§ 17 Abs 1 FAG 2024: 500 %, siehe
  `Grundlagen.Abgabenarten`; hier Parameter, nicht geprüft), Haupt- und
  Neuveranlagung (§§ 20 bis 22), Zerlegungsmaßstäbe (§§ 13 bis 17, 25), Jahresbetrag-Festsetzung per
  Bescheid (§ 28), Fälligkeit und Vorauszahlungen (§§ 28a ff nicht gelesen).
* Aufteilung der Abgabe auf die einzelnen Mieter (§ 17 MRG, Nutzflächenschlüssel), Abrechnung nach § 21
  Abs 3 ff MRG, Landesrecht über das Überwälzungsverbot (Parameter), Grundsteuer im Wohnungseigentum
  (§ 2a Abs 2 Z 2 GrStG nur in der Befreiung genannt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GrStG.Steuer

open AustrianLawLean.MRG.Mietvertrag

/-- Art des Steuergegenstands für die Steuermesszahl (§ 19 GrStG). -/
inductive Grundstuecksart where
  /-- Land- und forstwirtschaftlicher Betrieb (§ 1 Abs 2 Z 1; § 19 Z 1). -/
  | landForst
  /-- Grundstück, allgemein (§ 19 Z 2, 2 vom Tausend). -/
  | allgemein
  /-- Einfamilienhaus (§ 19 Z 2 lit a). -/
  | einfamilienhaus
  /-- Mietwohngrundstück oder gemischt genutztes Grundstück (§ 19 Z 2 lit b). -/
  | mietwohn
  /-- Übriges Grundstück (§ 19 Z 2 lit c). -/
  | uebrige
  deriving DecidableEq, Repr

/-- Steuermesszahl-Stufen in Zehntel vom Tausend (also Zehntausendstel): Liste von Stufen
    (Breite des Einheitswertes in Cent, Zahl) und die Zahl für den Rest. 1,6 vom Tausend = 16,
    2 vom Tausend = 20, 0,5 vom Tausend = 5. 3 650 Euro = 365 000 Cent. § 19 GrStG. -/
def stufen : Grundstuecksart → List (Nat × Nat) × Nat
  | .landForst => ([(365000, 16)], 20)
  | .allgemein => ([], 20)
  | .einfamilienhaus => ([(365000, 5), (730000, 10)], 20)
  | .mietwohn => ([(365000, 10), (365000, 15)], 20)
  | .uebrige => ([(365000, 10)], 20)

/-- Einheitswert (Cent) mal Messzahl, gestaffelt nach den Stufen; Ergebnis in Zehntausendstel Cent. -/
def staffel : Nat → List (Nat × Nat) → Nat → Nat
  | ev, [], rest => ev * rest
  | ev, (b, z) :: t, rest => min ev b * z + staffel (ev - b) t rest

/-- Rundung auf volle Cent nach § 18 Abs 1 und § 24: Beträge bis einschließlich 0,5 Cent werden
    abgerundet, darüber aufgerundet. Der Eingabewert ist in Zehntausendstel Cent. -/
def runden (x : Nat) : Nat := (x + 4999) / 10000

/-- Steuermessbetrag in Cent vor der Mindestgrenze (§ 18 Abs 1 Satz 1 und 2, § 19). -/
def messbetragRoh (art : Grundstuecksart) (einheitswertCent : Nat) : Nat :=
  runden (staffel einheitswertCent (stufen art).1 (stufen art).2)

/-- Steuermessbetrag in Cent; `none` heißt: unter 15 Cent, „nicht festzustellen“ (§ 18 Abs 1 Satz 4). -/
def messbetrag (art : Grundstuecksart) (einheitswertCent : Nat) : Option Nat :=
  if messbetragRoh art einheitswertCent < 15 then none else some (messbetragRoh art einheitswertCent)

/-- Jahresbetrag der Steuer in Cent: Hebesatz (Prozent, von der Gemeinde festgesetzt) mal
    Steuermessbetrag (§ 27 Abs 1). Rundung nicht im Gesetz geregelt: Annahme des Modells, abgerundet. -/
def jahresbetragCent (messbetragCent hebesatzProzent : Nat) : Nat :=
  messbetragCent * hebesatzProzent / 100

/-- Jahresbetrag aus Art, Einheitswert und Hebesatz; `none` bei nicht festgestelltem Messbetrag. -/
def grundsteuer (art : Grundstuecksart) (einheitswertCent hebesatzProzent : Nat) : Option Nat :=
  (messbetrag art einheitswertCent).map (jahresbetragCent · hebesatzProzent)

/-- Zerlegungsanteil einer Gemeinde in Cent (§§ 24, 26): Messbetrag mal Anteil am Einheitswert,
    gerundet nach § 24 (bis einschließlich 0,5 Cent abwärts). `teil` und `gesamt` sind die auf die
    Gemeinde und insgesamt entfallenden Einheitswertteile (Cent). -/
def zerlegungsanteil (messbetragCent teil gesamt : Nat) : Nat :=
  (2 * (messbetragCent * teil) + gesamt - 1) / (2 * gesamt)

/-- Wer schuldet die Grundsteuer? Die drei Fälle des § 9 Abs 1. -/
inductive Konstellation where
  /-- Regelfall: Eigentümer (Z 1). -/
  | eigentuemer
  /-- Betriebsmittel oder Gebäude eines land- und forstwirtschaftlichen Betriebes gehören einem
      anderen als dem Grundeigentümer (Z 2). -/
  | luFBetriebsmittelFremd
  /-- Baurecht oder Erbpachtrecht (Z 3). -/
  | baurecht
  deriving DecidableEq, Repr

/-- Rolle des Schuldners. -/
inductive Schuldner where
  | eigentuemer
  | eigentuemerDesGrundes
  | baurechtsberechtigter
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Z 1 bis 3 GrStG. -/
def schuldner : Konstellation → Schuldner
  | .eigentuemer => .eigentuemer
  | .luFBetriebsmittelFremd => .eigentuemerDesGrundes
  | .baurecht => .baurechtsberechtigter

/-- § 9 Abs 2 GrStG: Gehört der Steuergegenstand mehreren, sind sie Gesamtschuldner. -/
def gesamtschuldner (eigentuemer : Nat) : Bool := decide (2 ≤ eigentuemer)

/-- Abwälzung (nur Verweis): Im Vollanwendungsbereich des MRG zählen die laufenden öffentlichen
    Abgaben nach § 21 Abs 2 MRG zu den anteilig anrechenbaren Abgaben, soweit nicht Landesrecht die
    Überwälzung verbietet. In den anderen Bereichen gilt § 21 MRG nicht (§ 1 Abs 4 MRG), die Abwälzung
    richtet sich nach dem Vertrag. -/
inductive Abwaelzung where
  /-- Anrechenbar nach § 21 Abs 2 MRG (Aufteilung unter den Mietern nicht modelliert). -/
  | nachMrg21
  /-- Landesrecht verbietet die Überwälzung (§ 21 Abs 2 MRG). -/
  | landesrechtlichVerboten
  /-- § 21 MRG gilt nicht: Vertrag entscheidet, Modell sagt nichts. -/
  | nachVertrag
  deriving DecidableEq, Repr

/-- Abwälzbarkeit der Grundsteuer auf Mieter nach § 21 Abs 2 MRG. -/
def abwaelzung (bereich : Anwendungsbereich) (landesrechtlichVerboten : Bool) : Abwaelzung :=
  match bereich with
  | .voll => if landesrechtlichVerboten then .landesrechtlichVerboten else .nachMrg21
  | .teil | .ausnahme => .nachVertrag

/-! ### Sätze -/

/-- Rundung: genau 0,5 Cent (5000 Zehntausendstel) wird abgerundet, 0,51 Cent aufgerundet. -/
theorem runden_halb_ab : runden 5000 = 0 ∧ runden 5001 = 1 ∧ runden 15000 = 1 ∧ runden 15001 = 2 := by
  decide

/-- Die Rundung steigt mit dem Eingabewert nie ab. -/
theorem runden_monoton {x y : Nat} (h : x ≤ y) : runden x ≤ runden y := by
  unfold runden; omega

/-- Gestaffelte Berechnung steigt mit dem Einheitswert (für jede Stufenliste). -/
theorem staffel_monoton (l : List (Nat × Nat)) (r : Nat) :
    ∀ {x y : Nat}, x ≤ y → staffel x l r ≤ staffel y l r := by
  induction l with
  | nil => intro x y h; simp only [staffel]; exact Nat.mul_le_mul_right _ h
  | cons p t ih =>
    intro x y h
    obtain ⟨b, z⟩ := p
    simp only [staffel]
    have h1 : min x b * z ≤ min y b * z := Nat.mul_le_mul_right _ (by omega)
    have h2 := ih (x := x - b) (y := y - b) (by omega)
    omega

/-- **Befund:** Ein höherer Einheitswert führt nie zu einem niedrigeren Steuermessbetrag (vor der
    Mindestgrenze von 15 Cent). -/
theorem messbetragRoh_monoton (art : Grundstuecksart) {x y : Nat} (h : x ≤ y) :
    messbetragRoh art x ≤ messbetragRoh art y :=
  runden_monoton (staffel_monoton _ _ h)

/-- **Befund:** Die Messbeträge sind mit dem Einheitswert monoton, auch mit der Grenze von 15 Cent:
    Ist der Messbetrag bei einem Einheitswert festgestellt, so auch bei jedem höheren, und nie
    niedriger. -/
theorem messbetrag_monoton (art : Grundstuecksart) {x y a : Nat} (h : x ≤ y)
    (hx : messbetrag art x = some a) : ∃ b, messbetrag art y = some b ∧ a ≤ b := by
  have hm := messbetragRoh_monoton art h
  unfold messbetrag at hx ⊢
  split at hx
  · exact absurd hx (by simp)
  · rename_i hn
    have ha : messbetragRoh art x = a := by simpa using hx
    refine ⟨messbetragRoh art y, ?_, by omega⟩
    split
    · omega
    · rfl

/-- **Befund:** Jede Ermäßigung des § 19 Z 2 lit a bis c ist nie teurer als der allgemeine Satz von
    2 vom Tausend (gerechnet vor der Rundung). -/
theorem ermaessigung_nie_teurer (ev : Nat) :
    staffel ev (stufen .einfamilienhaus).1 (stufen .einfamilienhaus).2 ≤
      staffel ev (stufen .allgemein).1 (stufen .allgemein).2 ∧
    staffel ev (stufen .mietwohn).1 (stufen .mietwohn).2 ≤
      staffel ev (stufen .allgemein).1 (stufen .allgemein).2 ∧
    staffel ev (stufen .uebrige).1 (stufen .uebrige).2 ≤
      staffel ev (stufen .allgemein).1 (stufen .allgemein).2 := by
  simp only [stufen, staffel]
  omega

/-- **Befund:** Der Jahresbetrag steigt mit dem Hebesatz nie ab. -/
theorem jahresbetrag_monoton_hebesatz (m : Nat) {h1 h2 : Nat} (h : h1 ≤ h2) :
    jahresbetragCent m h1 ≤ jahresbetragCent m h2 := by
  unfold jahresbetragCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- **Befund:** Der Jahresbetrag steigt mit dem Messbetrag nie ab. -/
theorem jahresbetrag_monoton_messbetrag (h : Nat) {m1 m2 : Nat} (hm : m1 ≤ m2) :
    jahresbetragCent m1 h ≤ jahresbetragCent m2 h := by
  unfold jahresbetragCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ hm)

/-- Ohne Hebesatz (0 Prozent) fällt keine Steuer an, auch wenn der Messbetrag festgestellt ist. -/
theorem hebesatz_null (m : Nat) : jahresbetragCent m 0 = 0 := by
  simp [jahresbetragCent]

/-! ### Beispiele -/

/-- Einfamilienhaus, Einheitswert 50 000 Euro: 365 000·5 + 730 000·10 + 3 905 000·20 = 87 225 000
    Zehntausendstel Cent. -/
example : staffel 5000000 (stufen .einfamilienhaus).1 (stufen .einfamilienhaus).2 = 87_225_000 := by
  decide

/-- Der Messbetrag eines Einfamilienhauses mit Einheitswert 50 000 Euro beträgt 8 722 Cent (87,225
    Euro, 0,5 Cent abgerundet) und bei 500 Prozent Hebesatz 43 610 Cent. -/
theorem beispiel_efh :
    messbetrag .einfamilienhaus 5000000 = some 8722 ∧
    grundsteuer .einfamilienhaus 5000000 500 = some 43610 := by
  decide

/-- Land- und forstwirtschaftlicher Betrieb mit Einheitswert 7 000 Euro: 365 000·16 + 335 000·20
    = 12 540 000, also 1 254 Cent. -/
example : messbetrag .landForst 700000 = some 1254 := by
  decide

/-- Ein sehr kleiner Einheitswert (50 Euro, allgemeiner Satz) ergibt weniger als 15 Cent und wird nicht
    festgestellt. -/
theorem kleinbetrag_nicht_festgestellt : messbetrag .allgemein 5000 = none := by
  decide

/-- Bei Einheitswert 100 Euro (allgemein) ist der Messbetrag 20 Cent und wird festgestellt. -/
example : messbetrag .allgemein 10000 = some 20 := by
  decide

/-- Zerlegung eines Messbetrags von 15 Cent auf zwei gleich große Teile: zweimal 7 Cent. -/
theorem zerlegung_summe_kann_abweichen :
    zerlegungsanteil 15 1 2 = 7 ∧ zerlegungsanteil 15 1 2 + zerlegungsanteil 15 1 2 ≠ 15 := by
  decide

/-- Zerlegung ohne Rest: 100 Cent im Verhältnis 1 : 3 ergibt 25 und 75. -/
example : zerlegungsanteil 100 1 4 = 25 ∧ zerlegungsanteil 100 3 4 = 75 := by decide

/-- Alle drei Fälle des § 9 Abs 1 erreichen ihre Rolle; zwei Miteigentümer sind Gesamtschuldner. -/
example : schuldner .eigentuemer = .eigentuemer ∧
    schuldner .luFBetriebsmittelFremd = .eigentuemerDesGrundes ∧
    schuldner .baurecht = .baurechtsberechtigter ∧
    gesamtschuldner 2 = true ∧ gesamtschuldner 1 = false := by decide

/-- Abwälzung: nur im Vollanwendungsbereich nach MRG, sonst Vertrag; Landesrecht kann sperren. -/
example : abwaelzung .voll false = .nachMrg21 ∧ abwaelzung .voll true = .landesrechtlichVerboten ∧
    abwaelzung .teil false = .nachVertrag ∧ abwaelzung .ausnahme true = .nachVertrag := by decide

end AustrianLawLean.GrStG.Steuer
