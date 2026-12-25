import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Jagdgesetz 1988: Jagdgebiete (§§ 5 bis 10)

Fassung: RIS, Landesrecht Vorarlberg, geltende Fassung am 25. Dezember 2026. Jagdgesetz (Vorarlberg), StF LGBl.
Nr. 32/1988, Gesetzesnummer 20000567. Dokumentnummern: § 5 (`LVB40007361`), § 6 (`LVB40007362`), § 7 (`LVB40007363`),
§ 8 (`LVB40007364`), § 9 (`LVB40038830`, seit 4. 9. 2019), § 10 (`LVB40042186`, seit 1. 7. 2022), § 70 (`LVB40033052`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 5:** „Das Jagdjahr beginnt am 1. April und endet am 31. März.“
* **§ 6 Abs 2:** „Ein Jagdgebiet muss aus einer zusammenhängenden Grundfläche bestehen, die so gestaltet ist, dass eine diesem Gesetz
  entsprechende Ausübung des Jagdrechts gewährleistet ist. Die anrechenbare Fläche (Abs. 4) muss bei Genossenschaftsjagdgebieten
  mindestens 300 ha, bei Eigenjagdgebieten mindestens 115 ha betragen.“
* **§ 6 Abs 3:** „Soweit die Behörde aufgrund der besonderen natürlichen Gegebenheiten nichts anderes bestimmt, ist dem Abs. 2 jedenfalls
  nur dann entsprochen, wenn das Jagdgebiet keine weniger als 300 m breiten Schmalstellen aufweist, die mehr als dreimal so lang wie
  breit sind.“
* **§ 6 Abs 4:** „Nicht anrechenbar sind a) geschlossene Siedlungsgebiete (Abs. 5), b) Gebäude und Betriebsanlagen […], c) Bundes-,
  Landes- und Gemeindestraßen sowie Eisenbahntrassen, d) Grundflächen, die so eingezäunt sind, dass Schalenwild nicht eindringen kann,
  ausgenommen Waldflächen, die zum Schutz gegen Wildschäden vorübergehend eingezäunt sind.“
* **§ 6 Abs 6:** „Gletscher sind nur zu einem Viertel anzurechnen. Das Gleiche gilt für stehende Gewässer außerhalb eines an das Ufer
  angrenzenden 50 m breiten Wasserstreifens, sofern sie nicht ein eigenes Jagdgebiet bilden.“
* **§ 7 Abs 1:** „Ein Eigenjagdgebiet ist auf Antrag festzulegen, wenn Grundstücke mit gleichen Eigentumsverhältnissen die
  Voraussetzungen des § 6 erfüllen.“
* **§ 7 Abs 2 (Auszug):** „Liegen sie zwischen zwei Eigenjagdgebieten, fallen sie diesen je zur Hälfte zu.“
* **§ 9 Abs 4 (Satz 2):** „Das Entgelt ist a) für Grundflächen, die gemäß Abs. 2 oder 3 aus einem anderen Eigenjagdgebiet zugeordnet
  worden sind, dem Eigenjagdberechtigten, b) für alle anderen Grundflächen der zuständigen Jagdgenossenschaft zu leisten.“
* **§ 10 Abs 3 (Sätze 1 und 2):** „Änderungen im Bestand oder in der Abgrenzung der Jagdgebiete sind so zu verfügen, dass sie zu Beginn
  des nächsten Jagdjahres wirksam werden. Änderungen verpachteter Jagdgebiete dürfen ohne Zustimmung des Jagdpächters erst nach
  Beendigung des Pachtverhältnisses wirksam werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz trat nach § 70 Abs 1 am 1. Oktober 1988 in Kraft; §§ 6 bis 8 stehen im RIS seit diesem Tag unverändert. Nach § 69 Abs 1
bleiben die damals bestehenden Jagdgebiete bestehen, soweit nicht später eingetretene Umstände eine Änderung erfordern. `gebietZulaessig`
nimmt den Tag der Festlegung als Eingabe und gibt vor dem 1. Oktober 1988 `none`. `entgeltAn` (§ 9, seit 4. September 2019) und
`wirksamAb` (§ 10, seit 1. Juli 2022) haben keinen Stichtag und sagen nichts über frühere Verfügungen.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH, Rechtssätze): „JagdG Vlbg 1988 §6“ und „§7“: je 0 Treffer. Zu §§ 6 bis 10 ist damit keine
Rechtsprechung eingeordnet.

## Befunde

* **Schmalstellen sind ein Hindernis, das die Behörde aufheben kann (`schmalstelle_ohne_anordnung_nein`,
  `schmalstelle_mit_anordnung`):** Der Satz nennt eine notwendige Bedingung („nur dann entsprochen“); die Fläche allein genügt nicht.
* **Gletscher zählen zu einem Viertel (`gletscher_viermal`):** Ein Gebiet nur aus Gletscher braucht für die Eigenjagd 460 ha.
* **Eine Gebietsänderung wirkt nie vor dem nächsten 1. April (`aenderung_nie_vor_jagdjahr`).**

## Nicht modelliert

* § 6 Abs 1 (jedes Grundstück gehört zu einem Jagdgebiet) und Abs 5 (Festlegung der Siedlungsgebiete durch Verordnung; hier Fläche).
* § 7 Abs 2 außer der Hälfte-Regel (Entgelt für anrechenbare Flächen), § 8 Abs 2 (Antrag der Genossenschaften), § 9 Abs 1 bis 3
  (Abrundung, vereinbarter Grenzverlauf), § 10 Abs 1, 2 und 4 (Bescheid, Anzeigepflicht, Antragsunterlagen), § 10 Abs 3 Satz 3
  (mehrere Jagdgebiete: maßgeblich ist das letzte Pachtende; der Aufrufer gibt dieses ein).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 10 Vorarlberger Jagdgesetz: Eigenjagd ab 115 ha, Genossenschaftsjagd ab 300 ha, Schmalstellen, nicht anrechenbare Flächen, Wirksamwerden von Änderungen | `gebiet_grenze`, `gletscher_viermal`, `aenderung_nie_vor_jagdjahr`

namespace AustrianLawLean.VbgJagdG.Jagdgebiet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 70 Abs 1: Inkrafttreten. -/
def inKraft : Datum := ⟨1988, 10, 1⟩

/-- § 6 Abs 2: die zwei Arten von Jagdgebieten mit Mindestfläche. -/
inductive Art where
  | eigenjagd
  | genossenschaft
  deriving DecidableEq, Repr

/-- § 6 Abs 2 Satz 2: Mindestfläche in Quadratmetern (115 ha bzw. 300 ha). -/
def mindestflaeche : Art → Nat
  | .eigenjagd => 1150000
  | .genossenschaft => 3000000

/-- § 6 Abs 4 und 6: die Flächen eines Gebiets in Quadratmetern, nach ihrer Anrechnung getrennt. -/
structure Flaechen where
  /-- Voll anrechenbar (alles, was Abs 4 und 6 nicht nennen; auch der 50 m breite Uferstreifen stehender Gewässer). -/
  voll : Nat
  /-- § 6 Abs 4 lit a bis d: nicht anrechenbar (Siedlungsgebiet, Gebäude, Straßen und Trassen, wilddichte Zäune). -/
  nichtAnrechenbar : Nat
  /-- § 6 Abs 6 Satz 1: Gletscher. -/
  gletscher : Nat
  /-- § 6 Abs 6 Satz 2: stehende Gewässer außerhalb des 50 m breiten Uferstreifens, die kein eigenes Jagdgebiet bilden. -/
  offenesWasser : Nat
  deriving DecidableEq, Repr

/-- § 6 Abs 4 und 6: anrechenbare Fläche in Viertel-Quadratmetern (so bleibt „zu einem Viertel“ ohne Rundung). -/
def anrechenbarViertel (f : Flaechen) : Nat := 4 * f.voll + f.gletscher + f.offenesWasser

/-- § 6 Abs 2 Satz 2: Die anrechenbare Fläche erreicht die Mindestfläche („mindestens“). -/
def flaecheReicht (a : Art) (f : Flaechen) : Bool := 4 * mindestflaeche a ≤ anrechenbarViertel f

/-- § 6 Abs 3: eine Schmalstelle mit Breite und Länge in Metern. -/
structure Schmalstelle where
  breite : Nat
  laenge : Nat
  deriving DecidableEq, Repr

/-- § 6 Abs 3: Schädlich ist eine Stelle, die weniger als 300 m breit und mehr als dreimal so lang wie breit ist. -/
def schaedlich (s : Schmalstelle) : Bool := decide (s.breite < 300) && decide (3 * s.breite < s.laenge)

/-- Die Angaben über ein Jagdgebiet (§ 6 Abs 2 und 3). -/
structure Gebiet where
  art : Art
  zusammenhaengend : Bool
  /-- § 6 Abs 2 Satz 1: Gestaltung, die eine gesetzmäßige Jagdausübung gewährleistet (Wertung). -/
  gestaltungGeeignet : Wertung
  flaechen : Flaechen
  schmalstellen : List Schmalstelle
  /-- § 6 Abs 3: Die Behörde hat wegen besonderer natürlicher Gegebenheiten anderes bestimmt. -/
  behoerdeAnderes : Bool

/-- § 6 Abs 2 und 3: erfüllt das Gebiet die Erfordernisse, festgelegt am Tag `am`? `none` vor Inkrafttreten. -/
def gebietZulaessig (am : Datum) (g : Gebiet) : Option Wertung :=
  if Datum.lt am inKraft then none
  else some (und (ofBool (g.zusammenhaengend && flaecheReicht g.art g.flaechen &&
      (g.behoerdeAnderes || !g.schmalstellen.any schaedlich))) g.gestaltungGeeignet)

/-- § 7 Abs 1: Ein Eigenjagdgebiet ist festzulegen, wenn Antrag, gleiche Eigentumsverhältnisse und die Erfordernisse des § 6 vorliegen. -/
def eigenjagdFestzulegen (am : Datum) (antrag gleicheEigentuemer : Bool) (g : Gebiet) : Option Wertung :=
  (gebietZulaessig am { g with art := .eigenjagd }).map (und (ofBool (antrag && gleicheEigentuemer)))

/-- § 7 Abs 2 Satz 2: Von einem zwischen zwei Eigenjagdgebieten liegenden Streifen (Straße, Trasse, Fließgewässer) fällt jedem die Hälfte zu
    (Quadratmeter; bei ungerader Zahl bekommt die erste Hälfte den abgerundeten Teil). -/
def haelften (flaeche : Nat) : Nat × Nat := (flaeche / 2, flaeche - flaeche / 2)

/-- § 9 Abs 4 Satz 2: an wen das Entgelt für zugeordnete Flächen geht. -/
inductive Empfaenger where
  | eigenjagdberechtigter
  | jagdgenossenschaft
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Satz 2: Der Eigenjagdberechtigte bekommt es nur für Flächen, die nach Abs 2 oder 3 aus seinem Eigenjagdgebiet zugeordnet wurden.
    Geschuldet ist es nur, soweit die Flächen anrechenbar sind (§ 6); das prüft der Aufrufer. -/
def entgeltAn (nachAbs2oder3 ausEigenjagd : Bool) : Empfaenger :=
  if nachAbs2oder3 && ausEigenjagd then .eigenjagdberechtigter else .jagdgenossenschaft

/-- § 5: der erste Tag des Jagdjahres, das nach dem Tag `d` beginnt (der nächste 1. April, echt nach `d`). -/
def naechstesJagdjahr (d : Datum) : Datum :=
  if d.monat < 4 then ⟨d.jahr, 4, 1⟩ else ⟨d.jahr + 1, 4, 1⟩

/-- § 10 Abs 3 Sätze 1 und 2: Tag, an dem eine am `verfuegt` verfügte Änderung wirksam wird. Bei einem verpachteten Gebiet ohne
    Zustimmung des Pächters erst mit dem ersten Jagdjahr, das nach dem letzten Pachttag `pachtende` beginnt (Lesart: „zu Beginn des
    nächsten Jagdjahres“ gilt weiter). -/
def wirksamAb (verfuegt : Datum) (pachtende : Option Datum) (zustimmung : Bool) : Datum :=
  let n := naechstesJagdjahr verfuegt
  match pachtende with
  | none => n
  | some e => if zustimmung then n else
      let m := naechstesJagdjahr e
      if Datum.lt n m then m else n

/-! ## Sätze -/

/-- § 6 Abs 2: An der Grenze: 115 ha reichen für die Eigenjagd, ein Quadratmeter weniger nicht; 300 ha für die Genossenschaftsjagd. -/
theorem gebiet_grenze :
    flaecheReicht .eigenjagd ⟨1150000, 0, 0, 0⟩ = true ∧ flaecheReicht .eigenjagd ⟨1149999, 0, 0, 0⟩ = false ∧
    flaecheReicht .genossenschaft ⟨3000000, 0, 0, 0⟩ = true ∧ flaecheReicht .genossenschaft ⟨2999999, 0, 0, 0⟩ = false := by
  decide

/-- § 6 Abs 4: Nicht anrechenbare Flächen ändern nichts, auch wenn sie noch so groß sind. -/
theorem nichtAnrechenbar_egal (a : Art) (f : Flaechen) (n : Nat) :
    flaecheReicht a { f with nichtAnrechenbar := n } = flaecheReicht a f := rfl

/-- § 6 Abs 6: Nur aus Gletscher reicht es für die Eigenjagd erst ab 460 ha. -/
theorem gletscher_viermal (g : Nat) : flaecheReicht .eigenjagd ⟨0, 0, g, 0⟩ = true ↔ 4600000 ≤ g := by
  simp [flaecheReicht, anrechenbarViertel, mindestflaeche]

/-- § 6 Abs 6 Satz 2: Offenes Wasser zählt wie Gletscher zu einem Viertel. -/
theorem wasser_wie_gletscher (a : Art) (v n g w : Nat) :
    flaecheReicht a ⟨v, n, g, w⟩ = flaecheReicht a ⟨v, n, w, g⟩ := by
  have h : 4 * v + g + w = 4 * v + w + g := by omega
  simp only [flaecheReicht, anrechenbarViertel, h]
  rfl

/-- § 6 Abs 3 an den Grenzen: 299 m breit und 898 m lang ist schädlich (mehr als dreimal), 897 m nicht; 300 m breit nie. -/
theorem schmalstelle_grenzen :
    schaedlich ⟨299, 898⟩ = true ∧ schaedlich ⟨299, 897⟩ = false ∧ schaedlich ⟨300, 5000⟩ = false := by
  decide

/-- § 6 Abs 3: Ohne andere Anordnung der Behörde hindert eine schädliche Schmalstelle das Gebiet, gleich wie groß es ist. -/
theorem schmalstelle_ohne_anordnung_nein (am : Datum) (g : Gebiet) (s : Schmalstelle) (h : s ∈ g.schmalstellen)
    (hs : schaedlich s = true) (hb : g.behoerdeAnderes = false) (hd : Datum.lt am inKraft = false) :
    gebietZulaessig am g = some nein := by
  have ha : g.schmalstellen.any schaedlich = true := List.any_eq_true.mpr ⟨s, h, hs⟩
  unfold gebietZulaessig
  rw [ha, hb, hd]
  cases g.gestaltungGeeignet <;> simp [ofBool, und]

/-- § 6 Abs 3: Mit anderer Anordnung der Behörde hindert dieselbe Stelle nicht; Beispiel: 200 ha mit schädlicher Stelle. -/
theorem schmalstelle_mit_anordnung :
    gebietZulaessig ⟨2026, 12, 25⟩ ⟨.eigenjagd, true, ja, ⟨2000000, 0, 0, 0⟩, [⟨100, 301⟩], true⟩ = some ja ∧
    gebietZulaessig ⟨2026, 12, 25⟩ ⟨.eigenjagd, true, ja, ⟨2000000, 0, 0, 0⟩, [⟨100, 301⟩], false⟩ = some nein := by
  decide

/-- § 70 Abs 1: Am Tag vor dem Inkrafttreten gibt das Modell keine Antwort, am Tag selbst schon. -/
theorem vbg_gebiet_vor_inkrafttreten :
    gebietZulaessig ⟨1988, 9, 30⟩ ⟨.eigenjagd, true, ja, ⟨2000000, 0, 0, 0⟩, [], false⟩ = none ∧
    gebietZulaessig ⟨1988, 10, 1⟩ ⟨.eigenjagd, true, offen, ⟨2000000, 0, 0, 0⟩, [], false⟩ = some offen := by
  decide

/-- § 7 Abs 1: Ohne Antrag wird kein Eigenjagdgebiet festgelegt, auch bei genug Fläche; mit Antrag und gleichen Eigentümern schon. -/
theorem eigenjagd_beispiele :
    eigenjagdFestzulegen ⟨2026, 12, 25⟩ false true ⟨.eigenjagd, true, ja, ⟨2000000, 0, 0, 0⟩, [], false⟩ = some nein ∧
    eigenjagdFestzulegen ⟨2026, 12, 25⟩ true true ⟨.genossenschaft, true, ja, ⟨1200000, 0, 0, 0⟩, [], false⟩ = some ja ∧
    eigenjagdFestzulegen ⟨2026, 12, 25⟩ true false ⟨.eigenjagd, true, ja, ⟨2000000, 0, 0, 0⟩, [], false⟩ = some nein := by
  decide

/-- § 7 Abs 2: Die beiden Hälften ergeben zusammen die ganze Fläche. -/
theorem vbg_haelften_summe (n : Nat) : (haelften n).1 + (haelften n).2 = n := by
  simp [haelften]; omega

example : haelften 1001 = (500, 501) := by decide

/-- § 9 Abs 4: Nur die Zuordnung nach Abs 2 oder 3 aus einer anderen Eigenjagd führt zum Eigenjagdberechtigten. -/
theorem vbg_entgelt_beispiele :
    entgeltAn true true = .eigenjagdberechtigter ∧ entgeltAn false true = .jagdgenossenschaft ∧
    entgeltAn true false = .jagdgenossenschaft := by decide

/-- § 10 Abs 3: Eine verfügte Änderung wirkt nie vor dem nächsten 1. April. -/
theorem aenderung_nie_vor_jagdjahr (v : Datum) (e : Option Datum) (z : Bool) :
    Datum.lt (wirksamAb v e z) (naechstesJagdjahr v) = false := by
  have h0 : ∀ d : Datum, Datum.lt d d = false := by
    intro d; simp [Datum.lt]
  have h1 : ∀ a b : Datum, Datum.lt a b = true → Datum.lt b a = false := by
    intro a b h
    cases hb : Datum.lt b a with
    | false => rfl
    | true =>
      simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h hb
      omega
  unfold wirksamAb
  cases e with
  | none => exact h0 _
  | some e =>
    cases z
    · cases hc : Datum.lt (naechstesJagdjahr v) (naechstesJagdjahr e)
      · simp [hc, h0]
      · simp [hc, h1 _ _ hc]
    · simp [h0]

/-- § 10 Abs 3 mit § 5: am 31. März verfügt wirkt es am nächsten Tag, am 1. April erst ein Jahr später; die Pacht bis 31. März 2030
    verschiebt ohne Zustimmung auf den 1. April 2030, endet sie früher als das nächste Jagdjahr, bleibt es dabei. -/
theorem vbg_wirksam_beispiele :
    wirksamAb ⟨2027, 3, 31⟩ none false = ⟨2027, 4, 1⟩ ∧ wirksamAb ⟨2027, 4, 1⟩ none false = ⟨2028, 4, 1⟩ ∧
    wirksamAb ⟨2027, 1, 10⟩ (some ⟨2030, 3, 31⟩) false = ⟨2030, 4, 1⟩ ∧
    wirksamAb ⟨2027, 1, 10⟩ (some ⟨2030, 3, 31⟩) true = ⟨2027, 4, 1⟩ ∧
    wirksamAb ⟨2027, 5, 10⟩ (some ⟨2027, 3, 31⟩) false = ⟨2028, 4, 1⟩ := by
  decide

end AustrianLawLean.VbgJagdG.Jagdgebiet
