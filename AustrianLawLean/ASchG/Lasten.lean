import AustrianLawLean.Grundlagen.Wertung

/-!
# Schwere Lasten heben und tragen (§ 64 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 64 (`NOR12108961`).

* **Zuerst vermeiden:** Der Betrieb muss mit guter Organisation oder Hilfsmitteln wie Hubwagen dafür sorgen, dass niemand schwer heben muss.
* **Geht es nicht anders:** Dann muss er die Belastung prüfen und so gering wie möglich halten. Heben darf nur, wer körperlich geeignet ist, genug darüber weiß und unterwiesen wurde.
* **Keine Kilo-Grenze im Gesetz:** § 64 nennt kein Höchstgewicht. § 72 Abs 1 Z 2 sieht eine Verordnung mit Grenzwerten vor, sobald es gesicherte Erkenntnisse gibt. Für Schwangere und Jugendliche gibt es eigene Regeln.
* **Seit wann:** § 64 gilt in dieser Fassung seit 1. Jänner 1995.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §64`, kein Treffer.

## Zweifel

* **Wann ist eine Last zu schwer?** Erfasst ist nur Heben, Tragen, Schieben oder Ziehen, das eine Gefährdung mit sich bringt, vor allem für Rücken und Gelenke. Das hängt von Last und Umständen ab und ist hier eine Angabe.

## Nicht modelliert

* @nicht-modelliert 10008910/p64/abs3/satz1: was bei der Beurteilung der Last zu berücksichtigen ist.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 64 ASchG: schwere Lasten vermeiden, Voraussetzungen für das Heben, keine Kilo-Grenze im Gesetz | `heben_nur_mit_eignung_und_unterweisung`, `erst_vermeiden_dann_erleichtern`

namespace AustrianLawLean.ASchG.Lasten

open Grundlagen.Wertung (Wertung)

/-- Eine Arbeit, bei der eine Last bewegt oder gestützt wird. -/
structure Arbeit where
  /-- Beschäftigte befördern oder stützen die Last selbst. -/
  vonHand : Bool
  /-- Wegen der Last oder ungünstiger Umstände bringt das eine Gefährdung mit sich, vor allem für den Bewegungs- und Stützapparat. -/
  gefaehrdend : Wertung
  /-- Mit Organisation oder Hilfsmitteln lässt es sich vermeiden. -/
  vermeidbar : Wertung
  deriving DecidableEq, Repr

/-- § 64 Abs 1: Ist das eine manuelle Handhabung im Sinn des Gesetzes?
    * @key 10008910/p64/abs1 -/
def erfasst (a : Arbeit) : Wertung := Wertung.und (Wertung.ofBool a.vonHand) a.gefaehrdend

/-- Pflichten des Arbeitgebers bei schweren Lasten. -/
inductive Pflicht where
  /-- Organisation ändern oder Hilfsmittel einsetzen, damit niemand die Last bewegen muss. -/
  | vermeiden
  /-- Maßnahmen treffen, damit Rücken und Gelenke nicht oder nur wenig gefährdet werden. -/
  | belastungSenken
  /-- Über die Gefahr informieren und genaue Anweisungen geben, wie man richtig hebt. -/
  | anweisen
  /-- Das genaue Gewicht und andere Merkmale der Last nennen. -/
  | gewichtNennen
  deriving DecidableEq, Repr

/-- § 64 Abs 2, 3 und 5: Trifft den Arbeitgeber diese Pflicht? Anweisungen brauchen alle, die schwere Lasten bewegen, auch wenn es vermeidbar wäre. Das genaue Gewicht ist nur „nach Möglichkeit“ zu nennen, deshalb ist es höchstens `offen`.
    * @key 10008910/p64/abs2
    * @key 10008910/p64/abs3/satz2
    * @key 10008910/p64/abs5 -/
def trifft (a : Arbeit) : Pflicht → Wertung
  | .vermeiden => Wertung.und (erfasst a) a.vermeidbar
  | .belastungSenken => Wertung.und (erfasst a) a.vermeidbar.nicht
  | .anweisen => erfasst a
  | .gewichtNennen => Wertung.und (erfasst a) .offen

/-- § 64 Abs 4: Ist es verboten, diese Person schwere Lasten bewegen zu lassen? `nein` heißt nur, dass dieses Verbot nicht greift.
    * @key 10008910/p64/abs4 -/
def hebenVerboten (a : Arbeit) (geeignet kenntnisse unterwiesen : Wertung) : Wertung :=
  Wertung.und (erfasst a) (Wertung.und geeignet (Wertung.und kenntnisse unterwiesen)).nicht

/-- **Schwer heben:** nur, wer geeignet ist, genug weiß und unterwiesen wurde. Bei leichten Sachen greift das Verbot nicht. -/
theorem heben_nur_mit_eignung_und_unterweisung :
    hebenVerboten ⟨true, .ja, .nein⟩ .ja .ja .ja = .nein ∧ hebenVerboten ⟨true, .ja, .nein⟩ .nein .ja .ja = .ja ∧ hebenVerboten ⟨true, .ja, .nein⟩ .ja .nein .ja = .ja ∧ hebenVerboten ⟨true, .ja, .nein⟩ .ja .ja .nein = .ja ∧
    hebenVerboten ⟨true, .nein, .nein⟩ .nein .nein .nein = .nein ∧ hebenVerboten ⟨false, .ja, .nein⟩ .nein .nein .nein = .nein ∧ hebenVerboten ⟨true, .offen, .nein⟩ .nein .ja .ja = .offen := by decide

/-- **Zuerst vermeiden:** Gibt es einen Hubwagen, muss ihn der Betrieb einsetzen. Nur wenn sich das Heben nicht vermeiden lässt, genügen Erleichterungen. Anweisungen muss er immer geben, wenn jemand schwer hebt. -/
theorem erst_vermeiden_dann_erleichtern :
    trifft ⟨true, .ja, .ja⟩ .vermeiden = .ja ∧ trifft ⟨true, .ja, .ja⟩ .belastungSenken = .nein ∧ trifft ⟨true, .ja, .nein⟩ .vermeiden = .nein ∧ trifft ⟨true, .ja, .nein⟩ .belastungSenken = .ja ∧
    trifft ⟨true, .ja, .ja⟩ .anweisen = .ja ∧ trifft ⟨true, .ja, .ja⟩ .gewichtNennen = .offen ∧ trifft ⟨true, .ja, .nein⟩ .anweisen = .ja ∧ trifft ⟨true, .ja, .nein⟩ .gewichtNennen = .offen ∧ trifft ⟨true, .nein, .nein⟩ .gewichtNennen = .nein ∧ trifft ⟨true, .nein, .nein⟩ .anweisen = .nein := by decide

end AustrianLawLean.ASchG.Lasten
