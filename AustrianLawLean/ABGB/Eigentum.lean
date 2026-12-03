/-!
# Eigentumserwerb an beweglichen Sachen (ABGB)

Stark vereinfachtes Modell. Erfasst sind nur:

* § 380 ABGB: „Ohne Titel und ohne rechtliche Erwerbungsart kann kein Eigenthum erlangt werden.“
* § 442 ABGB, letzter Satz: „Ueberhaupt kann niemand einem Andern mehr Recht abtreten, als er selbst hat.“
* § 367 Abs 1 ABGB: gutgläubiger Erwerb vom Nichteigentümer
  (öffentliche Versteigerung, Unternehmer im gewöhnlichen Geschäftsbetrieb, Vertrauensmann).

Nicht modelliert: Miteigentum, Liegenschaften und Grundbuch, Ersitzung, Belastungen (§ 367 Abs 2),
Nichtigkeit und Anfechtung des Titels, Eigentumsvorbehalt, Enteignung (Art 5 StGG) u. v. m.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Eigentum

variable {Person Sache : Type} [DecidableEq Person] [DecidableEq Sache]

/-- Wem gehört welche Sache. Vereinfachung: jede Sache hat genau einen Alleineigentümer. -/
abbrev Zustand (Person Sache : Type) := Sache → Person

/-- Der Eigentümer der Sache `s` wird `p`, alle anderen Sachen bleiben unverändert. -/
def Zustand.setze (z : Zustand Person Sache) (s : Sache) (p : Person) : Zustand Person Sache :=
  fun t => if t = s then p else z t

/-- Die Situationen des § 367 Abs 1 ABGB, plus „sonstig“ (z. B. Kauf vom Dieb). -/
inductive Umstand
  | versteigerung  -- öffentliche Versteigerung
  | unternehmer    -- von einem Unternehmer im gewöhnlichen Betrieb seines Unternehmens
  | anvertraut     -- von jemandem, dem der vorige Eigentümer die Sache anvertraut hatte
  | sonstig
  deriving DecidableEq, Repr

/-- Ein Erwerbsvorgang von `von` an `an`. -/
structure Erwerb (Person Sache : Type) where
  von     : Person
  an      : Person
  sache   : Sache
  titel   : Bool     -- § 380: gültiger Titel, z. B. Kaufvertrag
  modus   : Bool     -- § 380, § 426: rechtliche Erwerbungsart, hier die Übergabe
  redlich : Bool     -- § 367: rechtmäßiger und redlicher Besitzer
  entgelt : Bool     -- § 367: gegen Entgelt
  umstand : Umstand

/-- § 367 Abs 1: redlich, entgeltlich und in einer der drei Situationen. -/
def gutglaeubig (e : Erwerb Person Sache) : Bool :=
  e.redlich && e.entgelt && e.umstand != .sonstig

/-- Der Erwerb wirkt, wenn Titel und Modus vorliegen (§ 380) und der Veräußerer
    Eigentümer ist (§ 442) oder § 367 greift. -/
def wirksam (z : Zustand Person Sache) (e : Erwerb Person Sache) : Bool :=
  e.titel && e.modus && (z e.sache == e.von || gutglaeubig e)

/-- Der Zustand nach dem Erwerbsvorgang. -/
def anwenden (z : Zustand Person Sache) (e : Erwerb Person Sache) : Zustand Person Sache :=
  if wirksam z e then z.setze e.sache e.an else z

/-- § 380: Ohne Titel kein Eigentum, nichts ändert sich. -/
theorem ohne_titel (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (h : e.titel = false) : anwenden z e = z := by
  simp [anwenden, wirksam, h]

/-- § 380: Ohne Übergabe (Modus) kein Eigentum. -/
theorem ohne_modus (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (h : e.modus = false) : anwenden z e = z := by
  simp [anwenden, wirksam, h]

/-- § 442 (nemo plus iuris): Ein Nichteigentümer überträgt nichts,
    außer in den Fällen des § 367. -/
theorem nemo_plus (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (hnicht : z e.sache ≠ e.von) (hkein367 : gutglaeubig e = false) :
    anwenden z e = z := by
  simp [anwenden, wirksam, hnicht, hkein367]

/-- Vom Dieb (Umstand `sonstig`) erwirbt man auch redlich und gegen Entgelt kein Eigentum. -/
theorem vom_dieb (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (hdieb : z e.sache ≠ e.von) (h : e.umstand = .sonstig) :
    anwenden z e = z :=
  nemo_plus z e hdieb (by simp [gutglaeubig, h])

/-- Ein Erwerbsvorgang betrifft nur die eine Sache: alle anderen Sachen behalten ihren Eigentümer. -/
theorem andere_sachen_unberuehrt (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (t : Sache) (ht : t ≠ e.sache) : anwenden z e t = z t := by
  unfold anwenden Zustand.setze
  split <;> simp [ht]

/-- Die Ausnahme ist nicht leer: Es gibt einen Erwerb vom Nichteigentümer,
    der Eigentum verschafft (Kauf beim Händler, dem die Sache nicht gehört). -/
theorem ausnahme_nicht_leer :
    ∃ (z : Zustand Nat Nat) (e : Erwerb Nat Nat),
      z e.sache ≠ e.von ∧ anwenden z e e.sache = e.an := by
  refine ⟨fun _ => 0, ⟨1, 2, 0, true, true, true, true, .unternehmer⟩, ?_, ?_⟩ <;> decide

end AustrianLawLean.ABGB.Eigentum
