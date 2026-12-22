import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Umfinanzierung der Herstellungskosten (§§ 17b, 17c WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 17b (`NOR40216883`), § 17c (`NOR40216884`).

Zitate:
* **§ 17b WGG:**
  * § 17b Abs 1 Satz 1: „Abweichend von § 13 Abs. 2 können von der Bauvereinigung zur Finanzierung der gesamten Herstellungskosten eingesetzte Fremdmittel ganz oder teilweise durch Eigenmittel der Bauvereinigung ersetzt oder sonst umfinanziert werden, sofern sich dadurch die gemäß § 14 Abs. 1 der Berechnung des Entgelts zugrunde zu legenden Beträge jedenfalls nicht erhöhen.“
  * § 17b Abs 1 Satz 2: „§ 13 Abs. 2b und § 17a Abs. 3 sind sinngemäß anzuwenden.“
  * § 17b Abs 2: „Macht die Sachlage, insbesondere die Endfälligkeit von Finanzierungsanteilen, eine Um- oder Anschlussfinanzierung nach den Grundsätzen des § 23 Abs. 1 notwendig, so ändert sich das Entgelt entsprechend; die dafür maßgeblichen Grundlagen – insbesondere die Höhe des jeweiligen Zinssatzes – sind bei der nächstfolgenden Entgeltsvorschreibung dem Mieter oder sonstigen Nutzungsberechtigten schriftlich bekanntzugeben (§ 14 Abs. 1 zweiter Satz).“
* **§ 17c WGG:**
  * § 17c Satz 1: „Abweichend von § 13 Abs. 2 können von der Bauvereinigung zur Finanzierung der gesamten Herstellungskosten eingesetzte Eigenmittel ganz oder teilweise durch Fremdmittel ersetzt werden, sofern sich dadurch die gemäß § 14 Abs. 1 der Berechnung des Entgelts zugrunde zu legenden Beträge nicht erhöhen.“
  * § 17c Satz 2: „§ 13 Abs. 2b und § 17a Abs. 3 sind sinngemäß anzuwenden.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §17b“ (1 Treffer), „WGG §17c“ (0). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0129862** (`ECLI:AT:OGH0002:2014:RS0129862`, 5Ob64/14v; 2014-12-16): »Damit ist gemeint, dass sich das von den Mietern periodisch insgesamt zu leistende Entgelt allein aufgrund der fraglichen Umfinanzierungsmaßnahme nicht erhöhen darf.« (`Umfinanzierung.umfinanzierungZulaessig`; derselbe Rechtssatz lässt auch Teile der Kosten zu.)

## Spannungen

**Wortlautfragen:**
* „die … zugrunde zu legenden Beträge“ (Mehrzahl) könnte jeden Betrag einzeln meinen; RS0129862 stellt auf das periodisch insgesamt zu leistende Entgelt ab, das Modell folgt ihm.
* § 17b sagt „jedenfalls nicht erhöhen“, § 17c ohne „jedenfalls“; § 17c ist wie § 17b gerechnet.

## Befunde

* **Nie teurer, außer bei notwendiger Um- oder Anschlussfinanzierung (`zulaessig_erhoeht_nie`, `teurer_nur_bei_notwendigkeit`):** Ein freiwilliger Ersatz ist nur zulässig, wenn die Summe nicht steigt; ist eine Um- oder Anschlussfinanzierung nach Abs 2 notwendig, ändert sich das Entgelt entsprechend, auch nach oben.

**Annahmen:** Beträge in Cent. Die Notwendigkeit nach § 23 Abs 1 ist Wertung; verneint sagt Abs 2 nichts über das Entgelt. Lesart: Das Erhöhungsverbot des Abs 1 gilt nur für den freiwilligen Ersatz, nicht für die nach Abs 2 notwendige Um- oder Anschlussfinanzierung der Fremdmittel; § 17c (Eigenmittel durch Fremdmittel) hat keinen Abs 2. Die sinngemäße Anwendung des § 17a Abs 3 (Beträge nach § 14 Abs 7 Z 1) ist nicht gerechnet.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 25 Mutanten, 25 gültig, 25 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

* Die sinngemäße Anwendung des § 17a Abs 3: Ob die Beträge nach § 14 Abs 7 Z 1 verwendet werden, ist eine Tatsache ohne eigene Grenze.
* Die Höhe der Beträge nach § 14 Abs 1 (siehe `WGG.Entgelt`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17b, 17c WGG, OGH RS0129862 | `umfinanzierung_grenzen`, `teurer_nur_bei_notwendigkeit`, `zulaessig_erhoeht_nie`, `befristung_eigenmittel`, `bekanntgabe_und_aenderung`

namespace AustrianLawLean.WGG.Umfinanzierung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## §§ 17b und 17c: Ersetzen der Finanzierungsmittel -/

/-- Welche Finanzierung wodurch ersetzt wird. -/
inductive Ersatz where
  /-- § 17b Abs 1 Satz 1: Fremdmittel durch Eigenmittel der Bauvereinigung. -/
  | fremdDurchEigen
  /-- § 17b Abs 1 Satz 1: sonstige Umfinanzierung der Fremdmittel. -/
  | fremdSonst
  /-- § 17c Satz 1: Eigenmittel durch Fremdmittel. -/
  | eigenDurchFremd
  | sonstiger
  deriving DecidableEq, Repr

/-- § 17b Abs 1 Satz 1 und § 17c Satz 1: Die Bauvereinigung kann abweichend von § 13 Abs 2 ganz oder teilweise ersetzen, sofern sich die nach
    § 14 Abs 1 der Berechnung zugrunde zu legenden Beträge nicht erhöhen. Verglichen wird das periodisch insgesamt zu leistende Entgelt
    (RS0129862, zu § 17b; für § 17c ebenso gelesen). Ein anderer Ersatz ist in beiden Sätzen nicht genannt. Bei Fremdmitteln gilt das
    Verbot nur, wenn die Um- oder Anschlussfinanzierung nicht nach Abs 2 notwendig ist (notwendigNachAbs2; dann `entgeltAendertSich`); ist
    die Notwendigkeit offen und steigt die Summe, ist die Antwort offen.

    @key p17b/abs1/satz1 p17c/t1/satz1 -/
def umfinanzierungZulaessig (art : Ersatz) (vorherCent nachherCent : Nat) (notwendigNachAbs2 : Wertung) : Wertung :=
  match art with
  | .sonstiger => .offen
  | .fremdDurchEigen | .fremdSonst =>
    if nachherCent ≤ vorherCent then .ja
    else match notwendigNachAbs2 with
      | .ja => .ja
      | .offen => .offen
      | .nein => .nein
  | .eigenDurchFremd => Wertung.ofBool (decide (nachherCent ≤ vorherCent))

/-- § 17b Abs 1 Satz 2 und § 17c Satz 2 mit § 13 Abs 2b Satz 1: Eigenmittel der Bauvereinigung können befristet für mindestens fünf Jahre
    eingesetzt werden, außer für die Grundkosten; die Befristung ist Ermächtigung.

    @key p17b/abs1/satz2 p17c/t1/satz2 -/
def befristeterEigenmitteleinsatz (jahre : Nat) (grundkosten : Bool) : Wertung :=
  Wertung.ofBool (!grundkosten && decide (5 ≤ jahre))

/-- § 13 Abs 2b Satz 2 (sinngemäß): Ist eine (Teil-)Rückzahlung der befristeten Eigenmittel vereinbart, können statt der Absetzung für
    Abnützung die Tilgungsraten angerechnet werden. -/
def tilgungsratenAnrechenbar (befristet rueckzahlungVereinbart : Bool) : Wertung :=
  if befristet && rueckzahlungVereinbart then .ja else .offen

/-! ## § 17b Abs 2: Um- oder Anschlussfinanzierung -/

/-- § 17b Abs 2: Macht die Sachlage nach den Grundsätzen des § 23 Abs 1 eine Um- oder Anschlussfinanzierung notwendig (Wertung), ändert sich
    das Entgelt entsprechend.

    @key p17b/abs2 -/
def entgeltAendertSich (finanzierungNotwendig : Wertung) : Wertung :=
  match finanzierungNotwendig with
  | .ja => .ja
  | .offen => .offen
  | .nein => .offen

/-- § 17b Abs 2: die Bekanntgabe der Grundlagen bei der nächstfolgenden Entgeltsvorschreibung. -/
structure Bekanntgabe where
  tag : Datum
  schriftlich : Bool
  zinssatzGenannt : Bool
  deriving Repr

/-- § 17b Abs 2: erfüllt, wenn die Bekanntgabe spätestens mit der nächstfolgenden Vorschreibung schriftlich und mit den Grundlagen
    (insbesondere Zinssatz) erfolgt. -/
def bekanntgabeErfuellt (naechsteVorschreibung : Datum) (b : Bekanntgabe) : Bool :=
  Datum.le b.tag naechsteVorschreibung && b.schriftlich && b.zinssatzGenannt

/-! ## Sätze -/

/-- Gleich oder weniger ist zulässig, ein Cent mehr beim freiwilligen Ersatz nicht, in allen drei Richtungen; andere Richtungen sind
    nicht genannt. -/
theorem umfinanzierung_grenzen :
    umfinanzierungZulaessig .fremdDurchEigen 50000 50000 .nein = .ja ∧ umfinanzierungZulaessig .fremdDurchEigen 50000 50001 .nein = .nein ∧
    umfinanzierungZulaessig .fremdSonst 50000 49999 .nein = .ja ∧ umfinanzierungZulaessig .fremdSonst 50000 50001 .nein = .nein ∧
    umfinanzierungZulaessig .eigenDurchFremd 50000 50000 .nein = .ja ∧ umfinanzierungZulaessig .eigenDurchFremd 50000 50001 .nein = .nein ∧
    umfinanzierungZulaessig .sonstiger 50000 0 .nein = .offen := by decide

/-- Bei notwendiger Um- oder Anschlussfinanzierung (Abs 2) verbietet Abs 1 die höhere Summe nicht; § 17c kennt keine solche Ausnahme. -/
theorem teurer_nur_bei_notwendigkeit :
    umfinanzierungZulaessig .fremdSonst 50000 60000 .ja = .ja ∧ umfinanzierungZulaessig .fremdDurchEigen 50000 60000 .ja = .ja ∧
    umfinanzierungZulaessig .fremdSonst 50000 60000 .offen = .offen ∧ umfinanzierungZulaessig .eigenDurchFremd 50000 60000 .ja = .nein ∧
    entgeltAendertSich .ja = .ja := by decide

/-- Zulässig heißt beim freiwilligen Ersatz nie ein höheres Entgelt: Ist die Notwendigkeit nach Abs 2 verneint, steigt die Summe nicht. -/
theorem zulaessig_erhoeht_nie (art : Ersatz) (v n : Nat) (h : umfinanzierungZulaessig art v n .nein = .ja) : n ≤ v := by
  unfold umfinanzierungZulaessig at h
  by_cases hle : n ≤ v
  · exact hle
  · cases art <;> simp [hle, Wertung.ofBool] at h

/-- Befristung: fünf Jahre genügen, vier nicht, Grundkosten nie; Tilgungsraten nur mit beidem. -/
theorem befristung_eigenmittel :
    befristeterEigenmitteleinsatz 5 false = .ja ∧ befristeterEigenmitteleinsatz 4 false = .nein ∧
    befristeterEigenmitteleinsatz 10 true = .nein ∧ tilgungsratenAnrechenbar true true = .ja ∧
    tilgungsratenAnrechenbar true false = .offen ∧ tilgungsratenAnrechenbar false true = .offen := by decide

/-- Bekanntgabe: am Vorschreibungstag genügt, danach nicht; Schriftform und Zinssatz sind nötig; die Änderung nur bei Notwendigkeit. -/
theorem bekanntgabe_und_aenderung :
    bekanntgabeErfuellt ⟨2027, 1, 5⟩ ⟨⟨2027, 1, 5⟩, true, true⟩ = true ∧ bekanntgabeErfuellt ⟨2027, 1, 5⟩ ⟨⟨2027, 1, 6⟩, true, true⟩ = false ∧
    bekanntgabeErfuellt ⟨2027, 1, 5⟩ ⟨⟨2027, 1, 1⟩, false, true⟩ = false ∧ bekanntgabeErfuellt ⟨2027, 1, 5⟩ ⟨⟨2027, 1, 1⟩, true, false⟩ = false ∧
    entgeltAendertSich .ja = .ja ∧ entgeltAendertSich .offen = .offen ∧ entgeltAendertSich .nein = .offen := by decide

end AustrianLawLean.WGG.Umfinanzierung
