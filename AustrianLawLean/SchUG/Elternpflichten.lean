import AustrianLawLean.SchUG.Suspendierung
import AustrianLawLean.SchUG.Kopftuchverbot

/-!
# Strafen für Eltern nach Suspendierung und Schulabbruch (§ 80b Abs 2 Z 1 und 2 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 80b (`NOR40273736`), § 44 (`NOR40273727`).

Seit 1. September 2026 können Eltern bestraft werden, wenn sie nach einer Suspendierung nicht mitwirken oder ein Perspektivengespräch versäumen. Die Schulbehörde zeigt an, die Bezirksverwaltungsbehörde straft: 150 bis 800 Euro (`Kopftuchverbot.imStrafrahmen`). Die Tatbestände zum Kopftuch (Z 3 und 4) rechnet `SchUG.Kopftuchverbot`.

* **Nach einer Suspendierung (Z 1):** Strafbar ist erst, wer auch die Nachfrist verstreichen lässt, die ihm die Behörde in einem Gespräch gesetzt hat.
* **Perspektivengespräch (Z 2):** Strafbar ist nur, wer beim zweiten Termin fehlt, dem mit der Schulbehörde. Das erste Gespräch führt die Schule.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §80b` und `SchUG 1986 §80b` beim VwGH, `SchulunterrichtsG §80b` beim VfGH, `SchUG §80b` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): beim VfGH ein Treffer, sonst keiner. Er betrifft nur das Kopftuchverbot (VfGH G 76/2026, 25. 6. 2026, `ECLI:AT:VFGH:2026:G76.2026`). Strafen verhängt die Bezirksverwaltungsbehörde. Dagegen entscheiden Landesverwaltungsgerichte; dort ist nicht gesucht.

## Zweifel

* **Grund für das Fehlen:** Eine Strafe setzt Schuld voraus (§ 5 VStG). Ob ein Grund entschuldigt, ist eine Eingabe als Wertung.
* **Andere Pflichten (§ 44 Abs 6):** Die Behörde kann den Eltern auch anderes auftragen. Strafbar sind nur die drei Arten, die § 80b nennt.
* **Ob das zweite Gespräch noch das „Perspektivengespräch“ ist:** § 44 Abs 9 nennt es nur „weiterer Gesprächstermin“. Das Modell bejaht das, weil § 80b vom Gespräch „mit der Schulbehörde“ spricht und es nur dieses gibt. Eine Pflicht, auch zum weiteren Termin zu kommen, spricht § 44 Abs 9 nicht ausdrücklich aus.

## Nicht modelliert

* @nicht-modelliert 10009600/p80b/abs1: Anzeige durch die Schulbehörde; den Strafrahmen rechnet `SchUG.Kopftuchverbot`.
* @nicht-modelliert 10009600/p80b/abs2/satz1: Täter sind die Erziehungsberechtigten.
* @nicht-modelliert 10009600/p80b/abs2/z3: Gespräch zum Kopftuchverbot; das rechnet `SchUG.Kopftuchverbot`.
* @nicht-modelliert 10009600/p80b/abs2/z4: Kopftuchverbot; das rechnet `SchUG.Kopftuchverbot`.
* Die Höhe der Strafe im Einzelfall und das Strafverfahren.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 80b Abs 2 Z 1 und 2 SchUG: Strafen für Eltern nach Suspendierung und beim Perspektivengespräch | `erst_nach_der_nachfrist`, `erstes_gespraech_straflos`, `nur_eltern_von_minderjaehrigen`

namespace AustrianLawLean.SchUG.Elternpflichten

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.SchUG.Suspendierung (Gespraech elternteilMussKommen inKraft)

/-- Was die Behörde den Eltern im Bescheid über die Suspendierung aufgetragen hat. -/
inductive Pflicht where
  | dokumente
  | erklaerung
  /-- Teilnahme an einem bestimmten Termin. -/
  | termin
  | andere
  deriving DecidableEq, Repr

/-- § 80b Abs 2 Z 1: Machen sich Eltern strafbar? `tag`: der Tag, an dem die Nachfrist abläuft; vor dem 1. September 2026 gab es diese Strafe nicht. `bekanntgegeben`: Die Pflicht steht im Bescheid. `nachfristGesetzt`: Die Behörde hat eine angemessene Nachfrist gesetzt. `erfuellt`: Die Pflicht ist spätestens in der Nachfrist erfüllt. `verschulden`: Die Eltern sind daran schuld.
    * @key 10009600/p80b/abs2/z1 -/
def mitwirkungStrafbar (tag : Datum) (p : Pflicht) (bekanntgegeben nachfristGesetzt erfuellt : Bool) (verschulden : Wertung) : Wertung :=
  if inKraft tag && p != .andere && bekanntgegeben && nachfristGesetzt && !erfuellt then verschulden else .nein

/-- Wer zum Gespräch geladen hat. -/
inductive Termin where
  /-- Der erste Termin, mit der Schule. -/
  | schule
  /-- Der weitere Termin, mit der Schulbehörde. -/
  | behoerde
  deriving DecidableEq, Repr

/-- § 80b Abs 2 Z 2: Machen sich Eltern strafbar, wenn kein Elternteil zum Perspektivengespräch kommt? `tag`: der Tag des Gesprächs, wie oben erst ab 1. September 2026. `g`: ob das Gespräch Pflicht ist (`Suspendierung.perspektivengespraech`).
    * @key 10009600/p80b/abs2/z2 -/
def gespraechStrafbar (tag : Datum) (g : Gespraech) (minderjaehrig : Bool) (t : Termin) (elternteilErschienen : Bool) (verschulden : Wertung) : Wertung :=
  if inKraft tag && elternteilMussKommen g minderjaehrig && t == .behoerde && !elternteilErschienen then verschulden else .nein

/-! ### Sätze -/

/-- **Erst nach der Nachfrist:** Wer ein verlangtes Dokument nicht vorlegt, wird erst strafbar, wenn auch die Nachfrist vorbei ist. Wer es in der Nachfrist nachbringt, bleibt straflos. -/
theorem erst_nach_der_nachfrist (d : Datum) (p : Pflicht) (b e : Bool) (v : Wertung) :
    mitwirkungStrafbar d p b false e v = .nein ∧ mitwirkungStrafbar d p b true true v = .nein ∧ mitwirkungStrafbar d p false true e v = .nein ∧
    mitwirkungStrafbar ⟨2027, 1, 11⟩ .dokumente true true false .ja = .ja := by
  refine ⟨?_, ?_, ?_, by decide⟩ <;> simp [mitwirkungStrafbar]

/-- Strafbar bei Dokumenten, Erklärungen und Terminen, nicht bei anderen Aufträgen. Ohne Schuld gibt es keine Strafe. -/
theorem mitwirkung_drei_arten :
    mitwirkungStrafbar ⟨2027, 1, 11⟩ .erklaerung true true false .ja = .ja ∧ mitwirkungStrafbar ⟨2027, 1, 11⟩ .termin true true false .ja = .ja ∧ mitwirkungStrafbar ⟨2027, 1, 11⟩ .andere true true false .ja = .nein ∧
    mitwirkungStrafbar ⟨2027, 1, 11⟩ .termin true true false .nein = .nein ∧ mitwirkungStrafbar ⟨2027, 1, 11⟩ .termin true true false .offen = .offen := by decide

/-- **Das erste Gespräch zu versäumen ist nicht strafbar,** auch wenn es Pflicht ist. Strafbar ist das Fehlen beim Termin der Schulbehörde. -/
theorem erstes_gespraech_straflos (d : Datum) (g : Gespraech) (m e : Bool) (v : Wertung) :
    gespraechStrafbar d g m .schule e v = .nein ∧ gespraechStrafbar ⟨2027, 1, 11⟩ .pflicht true .behoerde false .ja = .ja ∧ gespraechStrafbar ⟨2027, 1, 11⟩ .pflicht true .behoerde true .ja = .nein := by
  refine ⟨?_, by decide, by decide⟩
  simp [gespraechStrafbar]

/-- **Nur bei Minderjährigen und nur beim Pflichtgespräch:** Ist der Schüler volljährig oder das Gespräch freiwillig, gibt es keine Strafe. -/
theorem nur_eltern_von_minderjaehrigen (d : Datum) (g : Gespraech) (t : Termin) (m e : Bool) (v : Wertung) :
    gespraechStrafbar d g false t e v = .nein ∧ gespraechStrafbar d .moeglich m t e v = .nein := by
  constructor
  · simp [gespraechStrafbar, elternteilMussKommen]
  · simp [gespraechStrafbar, elternteilMussKommen]

/-- **Erst seit 1. September 2026:** Davor gab es keine dieser Strafen. -/
theorem elternstrafe_stichtag :
    mitwirkungStrafbar ⟨2026, 8, 31⟩ .dokumente true true false .ja = .nein ∧ mitwirkungStrafbar ⟨2026, 9, 1⟩ .dokumente true true false .ja = .ja ∧
    gespraechStrafbar ⟨2026, 8, 31⟩ .pflicht true .behoerde false .ja = .nein ∧ gespraechStrafbar ⟨2026, 9, 1⟩ .pflicht true .behoerde false .ja = .ja := by decide

/-- **Strafrahmen:** 150 bis 800 Euro, derselbe wie beim Kopftuchverbot. -/
theorem elternstrafe_rahmen :
    Kopftuchverbot.imStrafrahmen 15000 = true ∧ Kopftuchverbot.imStrafrahmen 80000 = true ∧ Kopftuchverbot.imStrafrahmen 14900 = false ∧ Kopftuchverbot.imStrafrahmen 80100 = false := by decide

end AustrianLawLean.SchUG.Elternpflichten
