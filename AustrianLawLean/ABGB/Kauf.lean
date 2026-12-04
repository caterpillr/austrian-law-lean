import AustrianLawLean.ABGB.Eigentum

/-!
# Kaufvertrag, Titel und Erwerbsart (ABGB §§ 425, 431, 432, 1053, 1054, 1055, 1062)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 1053 (`NOR12018782`), § 1054
(`NOR12018783`), § 1055 (`NOR12018784`), § 1062 (`NOR12018791`), § 425 (`NOR12018152`), § 431
(`NOR12018158`), § 432 (`NOR12018159`).

Zitate:
* **§ 1053 ABGB:** „Durch den Kaufvertrag wird eine Sache um eine bestimmte Summe Geldes einem Andern
  überlassen. Er gehört, wie der Tausch, zu den Titeln ein Eigenthum zu erwerben. Die Erwerbung
  erfolgt erst durch die Uebergabe des Kaufgegenstandes. Bis zur Uebergabe behält der Verkäufer das
  Eigenthumsrecht.“
* **§ 1054 ABGB, Satz 2:** „Der Kaufpreis muß im barem Gelde bestehen, und darf weder unbestimmt, noch
  gesetzwidrig seyn.“
* **§ 1055 ABGB:** „Wird eine Sache theils gegen Geld, theils gegen eine andere Sache veräußert, so
  wird der Vertrag, je nachdem der Werth am Gelde mehr oder weniger, als der gemeine Werth der
  gegebenen Sache beträgt, zum Kaufe oder Tausche, und bey gleichem Werthe der Sache, zum Kaufe
  gerechnet.“
* **§ 1062 ABGB:** „Der Käufer hingegen ist verbunden, die Sache sogleich, oder zur bedungenen Zeit
  zu übernehmen, zugleich aber auch das Kaufgeld bar abzuführen; widrigen Falls ist der Verkäufer ihm
  die Uebergabe der Sache zu verweigern berechtiget.“
* **§ 425 ABGB:** „Der bloße Titel gibt noch kein Eigenthum. Das Eigenthum und alle dingliche Rechte
  überhaupt können, außer den in dem Gesetze bestimmten Fällen, nur durch die rechtliche Uebergabe und
  Uebernahme erworben werden.“
* **§ 431 ABGB:** „Zur Uebertragung des Eigenthumes unbeweglicher Sachen muß das Erwerbungsgeschäft in
  die dazu bestimmten öffentlichen Bücher eingetragen werden. Diese Eintragung nennt man Einverleibung
  (Intabulation).“
* **§ 432 ABGB:** „Zu diesem Zwecke muß über das Erwerbungsgeschäft eine beglaubigte Urkunde in der
  zur Gültigkeit des Geschäftes vorgeschriebenen Form oder eine öffentliche Urkunde ausgefertigt
  werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um. Die Verbindung zu § 380 ABGB (ohne Titel und
Erwerbungsart kein Eigentum) stellt `ABGB.Eigentum` her (dort die Rechtssätze RS0010872 u. a.).

## Befunde

* **Titel und Modus (`stand_eigentuemer_gdw`):** Eigentümer wird der Käufer nur, wenn ein gültiger
  Kaufvertrag (Titel) und die dem Gegenstand entsprechende Erwerbungsart zusammentreffen: bei
  beweglichen Sachen die Übergabe (§ 1053, § 425), bei Liegenschaften die Einverleibung (§ 431).
* **Schlüssel und Kaufvertrag genügen bei der Wohnung nicht (`liegenschaft_ohne_einverleibung`):**
  Wer eine Liegenschaft gekauft und übernommen hat, aber nicht einverleibt ist, hat nur den
  schuldrechtlichen Anspruch (`Rechtsstand.nurAnspruch`), nie Eigentum. Das gilt auch im
  Zusammenspiel mit § 380 (`kein_eigentum_ohne_modus`, über `Eigentum.anwenden`).
* **Geld oder Sache (`gemischt_gleicher_wert_ist_kauf`):** Bei gleichem Wert ist der gemischte
  Vertrag Kauf; Tausch nur, wenn das Geld weniger wert ist als die Sache.

**Annahmen:** Ob Einwilligung, Geschäftsfähigkeit und Verkehrsfähigkeit der Sache vorliegen („Regeln
der Verträge überhaupt“, § 1054 Satz 1), und ob der Kaufpreis „bestimmt“ ist, sind Parameter. Das
Modell nimmt für den Kaufvertrag selbst keine Formvorschrift an; die Form der Urkunde für die
Verbücherung steht in `GBG.Eintragung`.

## Nicht modelliert

Gefahrtragung und Nutzungen (§ 1064), Gewährleistung, Wandlung und Rücktritt, Vorkaufs- und
Wiederkaufsrecht (§§ 1068 ff), die zeitliche Abfolge von Zahlung und Übergabe, Ersitzung, die
Erwerbung nach § 432 (Urkundenform) selbst (nur Verweis auf `GBG`), Treuhandabwicklung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Kauf

/-- Art der Sache: bei der Erwerbungsart kommt es darauf an (§ 425, § 431). -/
inductive Sachart where
  /-- Bewegliche Sache: Erwerbung durch Übergabe (§ 1053, § 425). -/
  | beweglich
  /-- Unbewegliche Sache (Liegenschaft, auch Eigentumswohnung): Einverleibung (§ 431). -/
  | unbeweglich
  deriving DecidableEq, Repr

/-- Der Kaufpreis nach § 1054 Satz 2. -/
structure Kaufpreis where
  /-- Betrag in Cent. -/
  cent : Nat
  /-- „im barem Gelde“ (Geld, nicht Sachen). -/
  inGeld : Bool
  /-- Nicht „unbestimmt“ (bestimmt oder bestimmbar; unbestimmter Rechtsbegriff, Parameter). -/
  bestimmt : Bool
  /-- Nicht „gesetzwidrig“. -/
  gesetzmaessig : Bool
  deriving DecidableEq, Repr

/-- § 1054 Satz 2: Der Kaufpreis besteht in Geld und ist weder unbestimmt noch gesetzwidrig. -/
def Kaufpreis.zulaessig (p : Kaufpreis) : Bool :=
  p.inGeld && p.bestimmt && p.gesetzmaessig

/-- Vertragsart bei gemischtem Entgelt. -/
inductive Vertragsart where
  | kauf
  | tausch
  deriving DecidableEq, Repr

/-- § 1055: Teils Geld, teils Sache. Ist das Geld mehr wert als die gegebene Sache, oder gleich
    viel, so ist es ein Kauf; ist es weniger wert, ein Tausch. Beträge in Cent. -/
def gemischt (geld wertSache : Nat) : Vertragsart :=
  if wertSache ≤ geld then .kauf else .tausch

/-- Ein Kaufvertrag als Titel (§ 1053 Satz 2, § 1054). -/
structure Kaufvertrag where
  /-- Art der Sache. -/
  sachart : Sachart
  /-- Der Kaufpreis. -/
  preis : Kaufpreis
  /-- Übereinstimmende Willenserklärungen, Geschäftsfähigkeit, Verkehrsfähigkeit der Sache und
      sonstige Gültigkeit nach den „Regeln der Verträge überhaupt“ (§ 1054 Satz 1). -/
  allgemeineGueltigkeit : Bool
  deriving DecidableEq, Repr

/-- Der Kaufvertrag ist ein gültiger Titel (§ 1053 Satz 2, § 1054). -/
def Kaufvertrag.titelGueltig (k : Kaufvertrag) : Bool :=
  k.allgemeineGueltigkeit && k.preis.zulaessig

/-- Was der Käufer (Erwerber) hat. -/
inductive Rechtsstand where
  /-- Eigentümer: Titel und Erwerbungsart liegen vor. -/
  | eigentuemer
  /-- Nur der schuldrechtliche Anspruch aus dem Titel („Der bloße Titel gibt noch kein Eigenthum“,
      § 425). -/
  | nurAnspruch
  /-- Kein gültiger Titel: auch kein Anspruch aus dem Kaufvertrag. -/
  | nichts
  deriving DecidableEq, Repr

/-- Stand der Abwicklung. -/
structure Abwicklung where
  /-- Die Übergabe (Übernahme) der Sache ist erfolgt. -/
  uebergabe : Bool
  /-- Die Einverleibung ins Grundbuch ist erfolgt (§ 431; Eintragung siehe `GBG.Eintragung`). -/
  einverleibung : Bool
  deriving DecidableEq, Repr

/-- Die für die Sachart maßgebliche Erwerbungsart ist erfüllt: Übergabe bei beweglichen Sachen
    (§ 1053 Satz 3, § 425), Einverleibung bei unbeweglichen (§ 431). -/
def modusErfuellt (s : Sachart) (a : Abwicklung) : Bool :=
  match s with
  | .beweglich => a.uebergabe
  | .unbeweglich => a.einverleibung

/-- Rechtsstand des Käufers nach § 1053, § 425 und § 431. -/
def stand (k : Kaufvertrag) (a : Abwicklung) : Rechtsstand :=
  if k.titelGueltig then
    if modusErfuellt k.sachart a then .eigentuemer else .nurAnspruch
  else .nichts

/-- § 1062: Zahlt der Käufer das Kaufgeld nicht, darf der Verkäufer die Übergabe verweigern. -/
def uebergabeVerweigerbar (kaufgeldGezahlt : Bool) : Bool := !kaufgeldGezahlt

/-- Befund: Eigentümer ist der Käufer genau dann, wenn Titel und die passende Erwerbungsart
    zusammentreffen. -/
theorem stand_eigentuemer_gdw (k : Kaufvertrag) (a : Abwicklung) :
    stand k a = .eigentuemer ↔ k.titelGueltig = true ∧ modusErfuellt k.sachart a = true := by
  unfold stand
  cases h1 : k.titelGueltig <;> cases h2 : modusErfuellt k.sachart a <;> simp

/-- Befund (§ 431): Eine Liegenschaft ohne Einverleibung gehört dem Käufer nie, auch nicht bei
    gültigem Vertrag und Übergabe. -/
theorem liegenschaft_ohne_einverleibung (k : Kaufvertrag) (a : Abwicklung)
    (hs : k.sachart = .unbeweglich) (he : a.einverleibung = false) :
    stand k a ≠ .eigentuemer := by
  intro h
  have := (stand_eigentuemer_gdw k a).1 h
  simp [modusErfuellt, hs, he] at this

/-- Befund (§ 1053 Satz 3): Eine bewegliche Sache gehört dem Käufer ohne Übergabe nicht. -/
theorem bewegliche_ohne_uebergabe (k : Kaufvertrag) (a : Abwicklung)
    (hs : k.sachart = .beweglich) (hu : a.uebergabe = false) :
    stand k a ≠ .eigentuemer := by
  intro h
  have := (stand_eigentuemer_gdw k a).1 h
  simp [modusErfuellt, hs, hu] at this

/-- Befund (§ 1055): Bei gleichem Wert ist der gemischte Vertrag ein Kauf. -/
theorem gemischt_gleicher_wert_ist_kauf (x : Nat) : gemischt x x = .kauf := by
  simp [gemischt]

variable {Person Sache : Type} [DecidableEq Person] [DecidableEq Sache]

/-- Der Kaufvertrag samt Abwicklung als Erwerbsvorgang im Sinne von `Eigentum` (Verkäufer ist
    Eigentümer, kein gutgläubiger Erwerb). -/
def Kaufvertrag.alsErwerb (k : Kaufvertrag) (a : Abwicklung) (von an : Person) (s : Sache) :
    Eigentum.Erwerb Person Sache :=
  { von := von, an := an, sache := s, titel := k.titelGueltig,
    modus := modusErfuellt k.sachart a, redlich := true, entgelt := true, umstand := .sonstig }

/-- Befund (Zusammenspiel mit § 380): Wird der Käufer nach § 1053, § 425, § 431 nicht Eigentümer,
    ändert auch `Eigentum.anwenden` nichts am Eigentümer. -/
theorem kein_eigentum_ohne_modus (z : Eigentum.Zustand Person Sache) (k : Kaufvertrag)
    (a : Abwicklung) (von an : Person) (s : Sache) (h : stand k a ≠ .eigentuemer) :
    Eigentum.anwenden z (k.alsErwerb a von an s) = z := by
  by_cases ht : k.titelGueltig = true
  · by_cases hm : modusErfuellt k.sachart a = true
    · exact absurd ((stand_eigentuemer_gdw k a).2 ⟨ht, hm⟩) h
    · exact Eigentum.ohne_modus z _ (by simpa [Kaufvertrag.alsErwerb] using hm)
  · exact Eigentum.ohne_titel z _ (by simpa [Kaufvertrag.alsErwerb] using ht)

/-- Nicht-Leerheit: Es gibt einen Kauf einer Liegenschaft mit Titel, Übergabe und Einverleibung
    (`stand = .eigentuemer`), und ohne Einverleibung dasselbe Geschäft (`.nurAnspruch`). -/
theorem beispiel_wohnungskauf :
    let k : Kaufvertrag :=
      { sachart := .unbeweglich, preis := ⟨30000000, true, true, true⟩, allgemeineGueltigkeit := true }
    stand k ⟨true, true⟩ = .eigentuemer ∧ stand k ⟨true, false⟩ = .nurAnspruch ∧
    stand { k with allgemeineGueltigkeit := false } ⟨true, true⟩ = .nichts ∧
    stand { k with sachart := .beweglich } ⟨true, false⟩ = .eigentuemer ∧
    stand { k with preis := { k.preis with bestimmt := false } } ⟨true, true⟩ = .nichts := by
  decide

/-- Beispiele zu § 1055 und § 1062: 300 000 Euro Geld für einen Wagen im Wert von 20 000 Euro ist
    ein Kauf; 5 000 Euro Geld für denselben Wagen ein Tausch. -/
example : gemischt 30000000 2000000 = .kauf ∧ gemischt 500000 2000000 = .tausch ∧
    uebergabeVerweigerbar false = true ∧ uebergabeVerweigerbar true = false := by
  decide

end AustrianLawLean.ABGB.Kauf
