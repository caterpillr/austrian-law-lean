import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Mitwirkung an der Adoption (§ 36 Abs 1, 3 bis 5, §§ 37, 38)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Gesetzesnummer 20001012. Dokumentnummern: § 36 `LST40014822`, § 37
`LST40014823`, § 38 `LST40014824`, § 5 `LST40022780` (ab 10. 7. 2018; die übrigen ab 31. 12. 2013). Quelle:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Aufbewahrung und Auskunft nach § 36 Abs 6 steht in
`StKJHG.Auskunft`.

## Wortlaut

§ 36 Abs 1: „Die Adoptionsvermittlung und Eignungsfeststellung sind dem Kinder- und Jugendhilfeträger vorbehalten. Die Beratung,
Vorbereitung und fachliche Begleitung von AdoptivwerberInnen und die Erstellung von Berichten durch private Kinder- und
Jugendhilfeeinrichtungen sind zulässig.“

§ 36 Abs 3 (Auszug): „Außerdem sind die notwendigen Qualifizierungsmaßnahmen nachzuweisen. AdoptivwerberInnen dürfen keinesfalls
wegen solcher Straftaten vorbestraft sein, die eine Gefahr für das Wohl des Kindes oder Jugendlichen befürchten lassen.“

§ 36 Abs 4: „Die Einhebung eines Entgelts für die Adoptionsvermittlung ist unzulässig.“ Abs 5: „Die gezielte Werbung in den
Medien für die Vermittlung bestimmter beschriebener Kinder oder Jugendlicher ist verboten.“

§ 5 Abs 3 Z 6: „die Mitwirkung an der grenzüberschreitenden Adoption gemäß § 38 Abs. 1 Z 2,“; Abs 5: „Die
Bezirksverwaltungsbehörden haben alle übrigen Aufgaben wahrzunehmen.“

## Rechtsprechung

* Suchen (28. 12. 2026) nach der Norm `StKJHG` (Vwgh, Lvwg, Justiz) und den Wörtern ‚Kinder- und Jugendhilfegesetz
  Steiermark‘: keine Entscheidung zu §§ 36 bis 38 unter den angezeigten Treffern.
* Auch die Suche nach der Norm `KJHG Stmk 2013` (Vwgh, Lvwg) zeigt keinen Rechtssatz zu §§ 36 bis 38.

## Lesarten

* **Eignung.** Abs 3 nennt eine Reihe von Umständen (Gesundheit, Erziehungseinstellung, Alter, Zuverlässigkeit, Familiensystem),
  die „insbesondere“ in Betracht zu ziehen sind: Sie bilden eine Wertung (`persoenlich`). Die Vorstrafe und der fehlende
  Nachweis der Qualifizierung schließen die Eignung unabhängig davon aus.
* **Vermittlung durch Private.** Abs 1 Satz 2 erlaubt Beratung, Vorbereitung, Begleitung und Berichte; Vermittlung und
  Eignungsfeststellung sind vorbehalten. `privatDarf` meint mit Beratung, Vorbereitung und Begleitung nur die der
  Adoptivwerber. Zu anderen Tätigkeiten (etwa Urkundenübermittlung) sagt Abs 1 nichts: `none`.

## Geltungsbeginn

§§ 36 bis 38 seit 31. 12. 2013, § 5 Abs 3 in dieser Fassung seit 10. 7. 2018 (`behoerde` davor `none`).

## Nicht modelliert

* § 36 Abs 2 (Ziel der Vermittlung; „begründete Aussicht“) und Abs 3 Satz 5 (Pflicht zu Auskünften und zur Besichtigung).
* § 38 Abs 2 (Haager Adoptionsübereinkommen, BGBl. III Nr. 145/1999): Staatsvertrag, nicht nachgebaut.
* § 6 Abs 3 (örtliche Zuständigkeit für die Eignungsfeststellung): `StKJHG.Zustaendigkeit.eignungsBezirk`.
-/

-- Modultabelle: §§ 36 Abs 1, 3 bis 5, 37, 38 StKJHG | `stkjhg_vorstrafe_schliesst_eignung_aus`, `stkjhg_vermittlung_nur_traeger`

namespace AustrianLawLean.StKJHG.Adoption

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tätigkeiten rund um die Adoption (§ 36 Abs 1, §§ 37, 38). -/
inductive Taetigkeit where
  | vermittlung
  | eignungsfeststellung
  | beratung
  | vorbereitung
  | begleitung
  | berichte
  /-- § 38 Abs 1 Z 2: Urkunden und Berichte im Austausch mit ausländischen Behörden. -/
  | urkundenAustausch
  deriving DecidableEq, Repr

/-- § 36 Abs 1: Darf eine private Kinder- und Jugendhilfeeinrichtung die Tätigkeit ausüben? Vermittlung und Eignungsfeststellung
sind dem Träger vorbehalten; die in Satz 2 genannten sind zulässig (Beratung, Vorbereitung und Begleitung nur von
Adoptivwerbern; zur Arbeit mit leiblichen Eltern, § 37 Z 1, sagt Satz 2 nichts); sonst sagt Abs 1 nichts. -/
def privatDarf (stichtag : Datum) (t : Taetigkeit) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then none
  else match t with
    | .vermittlung | .eignungsfeststellung => some false
    | .beratung | .vorbereitung | .begleitung | .berichte => some true
    | .urkundenAustausch => none

/-- Eignung der Adoptivwerber (§ 36 Abs 3). -/
structure Werber where
  /-- Vorbestraft wegen Straftaten, die eine Gefahr für das Wohl des Kindes befürchten lassen. -/
  gefaehrdendeVorstrafe : Wertung
  /-- Die notwendigen Qualifizierungsmaßnahmen sind nachgewiesen (Tatsache). -/
  qualifizierungNachgewiesen : Bool
  /-- Persönliche Eignung nach den übrigen Umständen des Abs 3 (Gesundheit, Erziehungsfähigkeit, Umfeld, Alter …). -/
  persoenlich : Wertung

/-- § 36 Abs 3: Sind die Werber geeignet? Eine gefährdende Vorstrafe und der fehlende Nachweis schließen aus. -/
def geeignet (stichtag : Datum) (w : Werber) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ then .offen
  else Wertung.und (Wertung.und (Wertung.nicht w.gefaehrdendeVorstrafe) (.ofBool w.qualifizierungNachgewiesen)) w.persoenlich

/-- § 36 Abs 4: Darf für die Adoptionsvermittlung ein Entgelt eingehoben werden? `false` heißt: verboten. -/
def vermittlungsEntgeltZulaessig (entgeltCent : Nat) : Bool := entgeltCent == 0

/-- § 36 Abs 5: Ist die Werbung in den Medien verboten? Verboten ist die gezielte Werbung für die Vermittlung bestimmter,
beschriebener Kinder; zu anderer Werbung sagt Abs 5 nichts (`false` heißt hier nur: Abs 5 greift nicht). -/
def werbeverbotGreift (inMedien gezielt bestimmteKinderBeschrieben fuerVermittlung : Bool) : Bool :=
  inMedien && gezielt && bestimmteKinderBeschrieben && fuerVermittlung

/-- Zuständige Stelle. -/
inductive Behoerde where
  | landesregierung
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 5 Abs 3 Z 6 und Abs 5: Wer nimmt an der Adoption mit? Die Landesregierung am Urkundenaustausch nach § 38 Abs 1 Z 2, die
Bezirksverwaltungsbehörden an allem Übrigen. `none` vor dem 10. 7. 2018. -/
def behoerde (stichtag : Datum) (t : Taetigkeit) : Option Behoerde :=
  if Datum.lt stichtag ⟨2018, 7, 10⟩ then none
  else some (if t = .urkundenAustausch then .landesregierung else .bezirksverwaltungsbehoerde)

/-! ## Sätze und Beispiele -/

/-- Eine gefährdende Vorstrafe schließt die Eignung aus, wie immer die übrigen Umstände liegen. -/
theorem stkjhg_vorstrafe_schliesst_eignung_aus (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 31⟩ = false) (w : Werber)
    (v : w.gefaehrdendeVorstrafe = .ja) : geeignet stichtag w = .nein := by
  obtain ⟨g, q, p⟩ := w
  subst v
  cases q <;> cases p <;> simp [geeignet, h, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- Vermitteln darf keine private Einrichtung; was sie darf, ist nie die Eignungsfeststellung. -/
theorem stkjhg_vermittlung_nur_traeger (stichtag : Datum) (t : Taetigkeit) (h : privatDarf stichtag t = some true) :
    t ≠ .vermittlung ∧ t ≠ .eignungsfeststellung := by
  refine ⟨?_, ?_⟩ <;> intro e <;> subst e <;> unfold privatDarf at h <;> split at h <;> simp at h

/-- Muster: unbescholtene, qualifizierte, geeignete Werber. -/
def musterWerber : Werber := ⟨.nein, true, .ja⟩

example : geeignet ⟨2026, 1, 1⟩ musterWerber = .ja := by decide
example : geeignet ⟨2026, 1, 1⟩ { musterWerber with gefaehrdendeVorstrafe := .ja } = .nein :=
  stkjhg_vorstrafe_schliesst_eignung_aus ⟨2026, 1, 1⟩ (by decide) _ rfl
example : geeignet ⟨2026, 1, 1⟩ { musterWerber with qualifizierungNachgewiesen := false } = .nein := by decide
example : geeignet ⟨2026, 1, 1⟩ { musterWerber with persoenlich := .offen } = .offen := by decide
example : geeignet ⟨2013, 12, 30⟩ musterWerber = .offen := by decide
example : privatDarf ⟨2026, 1, 1⟩ .beratung = some true := by decide
example : privatDarf ⟨2026, 1, 1⟩ .vermittlung = some false := by decide
example : privatDarf ⟨2026, 1, 1⟩ .urkundenAustausch = none := by decide
example : vermittlungsEntgeltZulaessig 0 = true := by decide
example : vermittlungsEntgeltZulaessig 1 = false := by decide
example : werbeverbotGreift true true true true = true := by decide
example : werbeverbotGreift true false true true = false := by decide
example : behoerde ⟨2026, 1, 1⟩ .urkundenAustausch = some .landesregierung := by decide
example : behoerde ⟨2026, 1, 1⟩ .vermittlung = some .bezirksverwaltungsbehoerde := by decide
example : behoerde ⟨2018, 7, 9⟩ .vermittlung = none := by decide

end AustrianLawLean.StKJHG.Adoption
