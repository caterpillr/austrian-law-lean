import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Flurverfassung: Nachbewertung, Übergang, Wirtschaftswald und Flurbereinigung (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesamtfassungen abgerufen am 26. Dezember 2026, CC BY 4.0: Kärntner Flurverfassungs-Landesgesetz 1979 (Gesetzesnummer
10000074) und Flurverfassungs-Landesgesetz des Burgenlandes (Gesetzesnummer 10000082). Hier stehen nur die Regeln, die in beiden
Ländern im Kern gleich lauten; die Fundstellen mit Dokumentnummer, Wortlaut und Geltungsbeginn stehen in den Ländermodulen
`KtnFLG.Plan`, `KtnFLG.Flurbereinigung`, `BgldFLG.Plan` und `BgldFLG.Flurbereinigung`.

## Geltungsbeginn

Die Funktionen hier haben keinen Stichtag; die Ländermodule prüfen ihn.

## Lesarten

* **Übernahme und Bodenwertänderung am selben Tag (Lesart):** „vor der Übernahme“ entscheidet der Tag nicht; das Ergebnis ist
  offen.
* **Noch keine Übernahme:** Eine Änderung, die schon eingetreten ist, liegt vor einer Übernahme, die noch aussteht.
* **Fünfzig vom Hundert (Lesart):** Gemessen wird die Zu- oder Abnahme der Fläche, bezogen auf die alte Fläche der Partei. Genau die
  Hälfte braucht noch keine Zustimmung (‚um mehr als‘). Hatte die Partei keinen Wirtschaftswald, hat ein Hundertsatz keine
  Bezugsgröße; das Ergebnis ist `none`.
* **Vorschüsse und Übereinkommen (Lesart):** „mangels eines Übereinkommens“ steht nur in Abs 1; ob ein Übereinkommen auch die
  Vorschüsse des Abs 2 ordnet, ist offen.
* **Flurbereinigung, Z 1:** Das kleinere Gebiet, die kleinere Zahl von Betrieben und die einzelnen Maßnahmen sind drei
  Wege zur selben Verbesserung; einer genügt.

## Nicht modelliert

* Die Bewertung selbst (Verkehrswert, Waldwertrechnung) und die Wertungen, die die Funktionen als Eingaben nehmen.
-/

namespace AustrianLawLean.Flurverfassung.Plan

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-! ## Nachbewertung -/

/-- Was mit einer während des Verfahrens eingetretenen Bodenwertänderung geschieht. -/
inductive Behandlung where
  /-- Sie wird in den Wert der Abfindungen eingerechnet. -/
  | imWert
  /-- Sie wird gesondert in Geld ausgeglichen. -/
  | inGeld
  /-- Änderung und Übernahme fallen auf denselben Tag. -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1 Satz 3 K-FLG, § 23 Abs 1 Satz 3 Bgld. FLG: vor der Übernahme der Grundabfindungen eingerechnet, sonst in Geld.
`uebernahme` ist `none`, solange nicht übernommen ist. -/
def nachbewertung (aenderung : Datum) (uebernahme : Option Datum) : Behandlung :=
  match uebernahme with
  | none => .imWert
  | some u => if Datum.lt aenderung u then .imWert else if Datum.lt u aenderung then .inGeld else .offen

/-- Ohne Übernahme wird jede Änderung eingerechnet. -/
theorem nachbewertung_vor_uebernahme (a : Datum) : nachbewertung a none = .imWert := rfl

/-- In Geld ausgeglichen wird genau die Änderung nach dem Tag der Übernahme. -/
theorem nachbewertung_inGeld_gdw (a u : Datum) :
    nachbewertung a (some u) = .inGeld ↔ Datum.lt a u = false ∧ Datum.lt u a = true := by
  simp only [nachbewertung]
  cases h : Datum.lt a u <;> cases h' : Datum.lt u a <;> simp

example : nachbewertung ⟨2026, 5, 31⟩ (some ⟨2026, 6, 1⟩) = .imWert ∧ nachbewertung ⟨2026, 6, 1⟩ (some ⟨2026, 6, 1⟩) = .offen ∧
    nachbewertung ⟨2026, 6, 2⟩ (some ⟨2026, 6, 1⟩) = .inGeld := by decide

/-! ## Wirtschaftswald -/

/-- § 43 Abs 2 Satz 1 K-FLG, § 42 Abs 2 Satz 1 Bgld. FLG: Braucht die Änderung des Flächenausmaßes des Wirtschaftswaldes
(in Quadratmetern) die Zustimmung der Partei? `none`, wenn die Partei keinen Wirtschaftswald hatte. -/
def zustimmungNoetig (alt neu : Nat) : Option Bool :=
  if alt = 0 then none
  else some (decide (alt < 2 * (if alt ≤ neu then neu - alt else alt - neu)))

/-- Ob diese Grenze der Änderung des Flächenausmaßes entgegensteht: bei vorhandenem Wirtschaftswald mit Zustimmung nie, ohne sie ab mehr
als der Hälfte. `true` heißt nur: Dieser Satz steht nicht entgegen; die übrigen Anforderungen an die Abfindung prüft er nicht. -/
def waldaenderungZulaessig (alt neu : Nat) (zustimmung : Bool) : Option Bool :=
  (zustimmungNoetig alt neu).map (fun noetig => zustimmung || !noetig)

/-- Für jede gerade alte Fläche, an den vier Grenzpunkten: Verkleinerung und Vergrößerung um genau die Hälfte gehen ohne
Zustimmung, ein Quadratmeter darüber hinaus braucht sie. -/
theorem zustimmung_grenze (k : Nat) (hk : 0 < k) :
    zustimmungNoetig (2 * k) k = some false ∧ zustimmungNoetig (2 * k) (k - 1) = some true ∧
    zustimmungNoetig (2 * k) (3 * k) = some false ∧ zustimmungNoetig (2 * k) (3 * k + 1) = some true := by
  have h2 : ¬ 2 * k = 0 := by omega
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [zustimmungNoetig, ite_eq_right h2, Option.some.injEq]
  · rw [ite_eq_right (by omega), decide_eq_false_iff_not]; omega
  · rw [ite_eq_right (by omega), decide_eq_true_iff]; omega
  · rw [ite_eq_left (by omega), decide_eq_false_iff_not]; omega
  · rw [ite_eq_left (by omega), decide_eq_true_iff]; omega

example : zustimmungNoetig 10000 5000 = some false ∧ zustimmungNoetig 10000 4999 = some true ∧
    zustimmungNoetig 10000 15000 = some false ∧ zustimmungNoetig 10000 15001 = some true ∧ zustimmungNoetig 0 1 = none := by
  decide

/-- Mit Zustimmung steht diese Grenze keiner Änderung entgegen. -/
theorem waldaenderung_mit_zustimmung (alt neu : Nat) (h : 0 < alt) : waldaenderungZulaessig alt neu true = some true := by
  have : ¬ alt = 0 := by omega
  simp [waldaenderungZulaessig, zustimmungNoetig, this]

example : waldaenderungZulaessig 10000 4999 false = some false ∧ waldaenderungZulaessig 10000 4999 true = some true := by decide

/-! ## Flurbereinigung statt Zusammenlegung -/

/-- Die Merkmale des § 44 K-FLG und des § 43 Bgld. FLG. -/
structure Vorhaben where
  /-- Abs 1 Z 1: kleineres Gebiet. -/
  kleineresGebiet : Wertung
  /-- Abs 1 Z 1: kleinere Anzahl land- oder forstwirtschaftlicher Betriebe. -/
  wenigeBetriebe : Wertung
  /-- Abs 1 Z 1: lediglich einzelne Maßnahmen. -/
  einzelneMassnahmen : Wertung
  /-- Abs 1 Z 1: die Besitz-, Benützungs- oder Bewirtschaftungsverhältnisse werden verbessert oder neu gestaltet. -/
  verbessert : Wertung
  /-- Abs 1 Z 2: zweckmäßige Zwischenlösung bis zu einem späteren Zusammenlegungsverfahren. -/
  zwischenloesung : Wertung
  /-- Abs 2: Maßnahmen der Bodenreform oder im öffentlichen Interesse werden vorbereitet, unterstützt oder ihre Folgen beseitigt. -/
  begleitetMassnahmen : Wertung

/-- Ob ein Flurbereinigungsverfahren in Betracht kommt: nach Abs 1 an Stelle der Zusammenlegung, nach Abs 2 auch zur Begleitung
anderer Maßnahmen. `ja` heißt: die Behörde kann es durchführen, nicht: sie muss (‚kann‘). -/
def flurbereinigungMoeglich (v : Vorhaben) : Wertung :=
  (((v.kleineresGebiet.oder v.wenigeBetriebe).oder v.einzelneMassnahmen).und v.verbessert |>.oder v.zwischenloesung).oder
    v.begleitetMassnahmen

/-- Nichts davon trifft zu. -/
def musterVorhaben : Vorhaben :=
  ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩

example : flurbereinigungMoeglich musterVorhaben = .nein := by decide
example : flurbereinigungMoeglich { musterVorhaben with zwischenloesung := .ja } = .ja := by decide
example : flurbereinigungMoeglich { musterVorhaben with einzelneMassnahmen := .ja, verbessert := .ja } = .ja := by decide
example : flurbereinigungMoeglich { musterVorhaben with kleineresGebiet := .ja } = .nein := by decide
example : flurbereinigungMoeglich { musterVorhaben with begleitetMassnahmen := .offen } = .offen := by decide

/-- Ein Vorhaben in kleinem Rahmen ohne Verbesserung, Zwischenlösung oder begleitete Maßnahme reicht nie, gleich welche Größe. -/
theorem ohne_zweck_keine_flurbereinigung (g b m : Wertung) :
    flurbereinigungMoeglich ⟨g, b, m, .nein, .nein, .nein⟩ = .nein := by
  cases g <;> cases b <;> cases m <;> rfl

/-! ## Grundlage der Flurbereinigung: Verträge und Übereinkommen -/

/-- Die zwei Formen, die dem Verfahren zugrunde gelegt werden können, und alles andere. -/
inductive Einigung where
  /-- Vertrag der Parteien in verbücherungsfähiger Form (Flurbereinigungsvertrag). -/
  | vertragVerbuecherungsfaehig
  /-- Parteienübereinkommen, von der Agrarbehörde in einer Niederschrift beurkundet (Flurbereinigungsübereinkommen). -/
  | niederschriftBehoerde
  /-- Jede andere Abrede, etwa mündlich oder nur schriftlich unter den Parteien. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 1 K-FLG, § 45 Abs 1 Satz 1 Bgld. FLG: Zugrunde zu legen ist die Einigung in einer der beiden Formen, wenn die
Behörde mit Bescheid feststellt, dass sie zur Durchführung der Flurbereinigung erforderlich ist. -/
def zugrundeZuLegen (e : Einigung) (erforderlichFestgestellt : Bool) : Bool :=
  decide (e ≠ .sonstige) && erforderlichFestgestellt

/-- Ohne die Feststellung mit Bescheid ist auch der formgerechte Vertrag keine Grundlage. -/
theorem ohne_bescheid_keine_grundlage (e : Einigung) : zugrundeZuLegen e false = false := by simp [zugrundeZuLegen]

example : zugrundeZuLegen .vertragVerbuecherungsfaehig true = true ∧ zugrundeZuLegen .niederschriftBehoerde true = true ∧
    zugrundeZuLegen .sonstige true = false := by decide

/-! ## Aufbringung für gemeinsame Anlagen bei der Waldzusammenlegung -/

/-- Wonach sich Grundaufbringung, Kosten und Vorschüsse richten. -/
inductive Massstab where
  /-- Nach dem Übereinkommen der Parteien. -/
  | uebereinkommen
  /-- Nach den Vorteilen für die Abfindungen. -/
  | vorteileAbfindungen
  /-- Nach den Vorteilen für die der Waldzusammenlegung unterzogenen (alten) Grundstücke. -/
  | vorteileAlteGrundstuecke
  /-- Ein Übereinkommen besteht, es geht aber um einen Vorschuss vor Feststehen der Einteilung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 42 K-FLG, § 41 Bgld. FLG: mangels Übereinkommens nach den Vorteilen für die Abfindungen (Abs 1); Vorschüsse, solange die neue
Flureinteilung nicht feststeht, nach den Vorteilen für die einbezogenen Grundstücke (Abs 2). `vorschuss`: es geht um einen
Vorschuss; `einteilungSteht`: die neue Flureinteilung steht fest. -/
def massstab (uebereinkommen vorschuss einteilungSteht : Bool) : Massstab :=
  if vorschuss && !einteilungSteht then (if uebereinkommen then .offen else .vorteileAlteGrundstuecke)
  else if uebereinkommen then .uebereinkommen
  else .vorteileAbfindungen

example : massstab true false false = .uebereinkommen ∧ massstab false false true = .vorteileAbfindungen ∧
    massstab false true false = .vorteileAlteGrundstuecke ∧ massstab false true true = .vorteileAbfindungen ∧
    massstab true true false = .offen := by decide

/-! ## Einbeziehung in Weingarten- und Waldgebiete -/

/-- § 40 Abs 1 K-FLG und § 40 Abs 1 Bgld. FLG: Waldwert ist die Summe aus Boden- und Bestandswert (in Cent). -/
def waldwert (boden bestand : Nat) : Nat := boden + bestand

example : waldwert 300000 1200000 = 1500000 := by decide

end AustrianLawLean.Flurverfassung.Plan
