import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Agrargemeinschaftengesetz 1985: Bewertung der Gegenleistungen (§ 21)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Agrargemeinschaftengesetz 1985 (Steiermark, Gesetzesnummer `20000882`), Gesamtfassung abgerufen am 2. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrStmk_20000882_2027-01-02.html`).
Fassung: § 21 (`LST40012629`, seit 23. Jänner 1986, unverändert).

Wortlaut: § 21: „Die die Gegenleistung betreffenden Forderungsrechte sind mit dem zwanzigfachen Betrag des reinen Wertes der auf das Jahr
entfallenden Abgabe oder Verbindlichkeiten zu bewerten, wobei in Ermangelung bestimmter Rechtstitel die tatsächlichen Verhältnisse in den
dem Einleitungsbescheid vorausgegangenen letzten zehn Jahren zugrunde zu legen sind.“

## Geltungsbeginn

§ 21 gilt seit 23. Jänner 1986 unverändert.

## Lesarten und Annahmen

* **Geld in ganzen Cent.** Der Jahresbetrag wird in Cent angegeben (`Nat`), das Ergebnis ebenso. Kein Runden im Text.
* **Jahresbetrag.** Das Gesetz bewertet immer „mit dem zwanzigfachen Betrag“. Den Jahresbetrag stellt ein bestimmter Rechtstitel fest; fehlt er,
  legt der Text die tatsächlichen Verhältnisse der letzten zehn Jahre zugrunde oder ermittelt „auf anderer angemessener Grundlage“ (§ 21 Satz 2).
  Diese Ermittlung ist nicht gebaut. Das Modell nimmt den festgestellten Jahresbetrag als Eingabe und gibt `none`, solange er nicht festgestellt ist.
* **Verminderungen.** „Rechtlich nicht begründete Verminderungen oder gänzliche Entziehungen … sind nicht zu berücksichtigen.“ Ob eine
  Verminderung rechtlich begründet ist, prüft das Modell nicht: Der eingegebene Jahresbetrag ist der, der sich ohne solche
  Verminderungen ergibt.

## Befunde

* Der Wert ist das Zwanzigfache des festgestellten Jahresbetrags. Ist der Jahresbetrag nicht festgestellt, rechnet das Modell nichts (`none`).

## Rechtsprechung

Zu § 21 ergab die Abfrage im RIS keinen Rechtssatz (Vwgh 0 Treffer, Lvwg 0 Treffer, Abfrage vom 2. Jänner 2027).

## Nicht modelliert

* @nicht-modelliert 20000882/p21/t1/satz2: Ermittlung auf anderer angemessener Grundlage bei fehlendem Nachweis oder nicht jährlicher
  Leistung; der Text nennt keine Methode.
* @nicht-modelliert 20000882/p21/t1/satz3: Rechtlich nicht begründete Verminderungen bleiben außer Betracht; Beurteilung im Einzelfall.
-/

-- Modultabelle: § 21 Stmk. AgrGG 1985 (Gegenleistungen, zwanzigfacher Jahreswert) | `stmk_gegenleistung_monoton`

namespace AustrianLawLean.StmkAgrG.Bewertung

open AustrianLawLean.Grundlagen

/-- Erster Tag der Fassung von § 21 (23. Jänner 1986, Inkrafttreten des Gesetzes). -/
def geltungsbeginn : Datum := ⟨1986, 1, 23⟩

/-- § 21 Satz 1: das Zwanzigfache des festgestellten Jahresbetrags in Cent; ist der Betrag nicht festgestellt, `none`.
    Der Jahresbetrag ist der reine Wert der auf das Jahr entfallenden Abgabe oder Verbindlichkeit.
    @key p21/t1/satz1
    -/
def gegenleistungswert (festgestellterJahresbetrag : Option Nat) : Option Nat :=
  festgestellterJahresbetrag.map (fun j => 20 * j)

/-- `gegenleistungswert` mit dem Stichtag: vor dem Inkrafttreten des Gesetzes (23. Jänner 1986) gibt es die Regel nicht, also `none`. -/
def gegenleistungswertAm (tag : Datum) (festgestellterJahresbetrag : Option Nat) : Option Nat :=
  if Datum.lt tag geltungsbeginn then none else gegenleistungswert festgestellterJahresbetrag

/-! ## Sätze -/

/-- Beispiel: Vor dem 23. Jänner 1986 gibt es keine Regel, danach das Zwanzigfache. -/
example : gegenleistungswertAm ⟨1986, 1, 22⟩ (some 15000) = none ∧
    gegenleistungswertAm ⟨1986, 1, 23⟩ (some 15000) = some 300000 := by decide

/-- Beispiel: Eine Abgabe von 150 Euro im Jahr (15 000 Cent) ergibt 3 000 Euro (300 000 Cent). -/
example : gegenleistungswert (some 15000) = some 300000 := by decide

/-- Ohne festgestellten Jahresbetrag rechnet das Modell nichts. -/
example : gegenleistungswert none = none := by decide

/-- Der Wert wächst mit dem Jahresbetrag: aus einem höheren Jahresbetrag folgt nie ein niedrigerer Wert. -/
theorem stmk_gegenleistung_monoton (a b : Nat) (h : a ≤ b) :
    ∃ x y, gegenleistungswert (some a) = some x ∧ gegenleistungswert (some b) = some y ∧ x ≤ y :=
  ⟨20 * a, 20 * b, rfl, rfl, Nat.mul_le_mul_left 20 h⟩

end AustrianLawLean.StmkAgrG.Bewertung
