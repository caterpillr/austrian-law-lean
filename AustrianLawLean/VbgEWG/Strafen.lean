import AustrianLawLean.Elektrizitaet.Strafrahmen
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Elektrizitätswirtschaftsgesetz: Strafbestimmungen (§ 62)

Fassung: § 62 (`LVB40043884`), Gesetzesnummer 20000617.

**Fassung:** RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000617, § 62 in der Fassung ab 1. März 2024
(`LVB40043884`, LGBl Nr 16/2024), Stand 31. Dezember 2026. Die Fassung vom 3. April 2019 bis 29. Februar 2024
 unterscheidet sich in Abs 1 lit p: dort fehlt bei der Verweisung auf § 45 der Abs 11 (Pflichten der Versorger). Das Modul rechnet ab 3. April 2019 (`rahmenAm`); die geltende Fassung ist die ab 1. März 2024.

**Wortlaut** (Abs 2): „mit einer Geldstrafe bis zu 10.000 Euro zu bestrafen“. Abs 3: „mit einer Geldstrafe von 10.000 Euro
bis 50.000 Euro zu bestrafen“. Abs 4: „an deren Netz mindestens 100.000 Kunden angeschlossen sind, mit einer Geldstrafe von
50.000 Euro bis 100.000 Euro zu bestrafen“.

## Modell

Die 24 Buchstaben des Abs 1 sind als `Tat` aufgezählt (a bis x); jeder ist genau einem Absatz zugeordnet. `rahmen tat kunden`
gibt den Strafrahmen der Tat. Abs 5 (Versuch ist strafbar) und die Bezirkshauptmannschaft als Behörde sind nicht
gerechnet.

Lesart zu Abs 4: Der Satz nennt 10 000 € bis 50 000 € als Rahmen der aufgezählten Buchstaben und für Unternehmen mit
mindestens 100 000 Kunden 50 000 € bis 100 000 €. Das Modell liest den ersten Rahmen als gemeinsamen Rahmen der kleineren
Unternehmen (`rahmen` gibt dort 10 000 bis 50 000 €).

Die Buchstaben c, g, h, i, k, l, n, p, q, s und v gehören zum Rahmen des Abs 4, die Buchstaben j und r zu Abs 3 (ohne
Schwelle), die übrigen zu Abs 2.

## Geltungsbeginn

Die Fassung ab 1. März 2024 folgt aus § 64e (LGBl Nr 16/2024, Inkrafttreten 1. März 2024). Die Strafrahmen der Fassung
vom 3. April 2019 sind gleich; geändert hat sich nur Abs 1 lit p (die Verweisung auf § 45 nennt seit 2024 auch dessen Abs 11). `rahmenAm` gibt
`none` für Taten vor dem 3. April 2019, weil die früheren Fassungen nicht verglichen sind.

## Rechtsprechung

Die RIS-Suche nach *Elektrizitätswirtschaftsgesetz* bei Lvwg ergibt eine Entscheidung (in zwei Zeilen der Liste; LVwG-348-001/13, 31. März 2014,
ECLI:AT:LVWGVO:2014:LVwG.348.001.13) zu § 19 lit a und § 8 Abs 1 in einer früheren Fassung. Sie betreffen die Strafbestimmung
nicht. Kein Rechtssatz eingetragen.

## Befunde

* Ohne Großnetz übersteigt keine Höchststrafe 50 000 € (`vbg_klein_hoechstens_50000`).
* Ein Großnetz wird nie milder bestraft als ein kleines Netz, weder beim Mindest- noch beim Höchstbetrag
  (`vbg_grossNetz_nie_milder`).

## Bundesrecht seit 2025

Das Elektrizitätswirtschaftsgesetz (ElWG, BGBl. I Nr. 91/2025) ist seit 25. Dezember 2025 in Kraft; nach seinem § 1
(Verfassungsbestimmung) sind die meisten seiner Vorschriften Bundessache, den Netzzugang regelt es in §§ 100 bis 104 als
unmittelbar anwendbares Bundesrecht. Ob die Netzzugangs-Straftatbestände der Länder daneben noch gelten, sagt der Text nicht:
**offen**. Ab 1. Jänner 2027 gilt für Energieanlagen das Erneuerbaren-Ausbau-Beschleunigungsgesetz (§§ 13, 56, 63); für solche
Anlagen sind die Tatbestände zu Erzeugungsanlagen daran zu prüfen. Näheres im Kopf von `SbgLEG.Strafen`.

## Nicht modelliert

Jede Bestimmung, die nicht gerechnet wird, steht hier mit Grund.

§ 62 Abs 1 (Eingang) Tatbestände a bis x: nur Strafrahmen. Die Pflichten selbst (Bewilligung, Netzzugang, Konzession,
Bilanzgruppen, Regelzone) sind Tatsachen-Fragen, die das Modell nicht prüft.
§ 62 Abs 5 (Versuch ist strafbar): Die Abgrenzung des Versuchs (§ 8 VStG) ist Tatfrage und nicht gerechnet.
Großnetz-Zahl: die Zahl der angeschlossenen Kunden ist Eingabe (`istGrossNetz`), nicht berechnet.
§ 1 bis § 61 und § 63 bis § 66: Ziele, Begriffe, Verfahren, Auskunft, Übergangs- und Schlussbestimmungen
(§ 64a bis 64e betreffen frühere Novellen); ohne Strafrahmen in diesem Modul.
Verwaltungsübertretungen nach anderen Verwaltungsvorschriften (Vorrang strengerer Strafen): im Text nicht ausdrücklich
geregelt; das Modell prüft es nicht.
Außerordentliche Strafmilderung (VStG § 20) und Unterschreiten der Mindeststrafe: nicht modelliert; die Rahmen gelten ohne sie.

-/
-- Modultabelle: § 62 Vorarlberger Elektrizitätswirtschaftsgesetz: Strafrahmen nach Buchstabe und Netzgröße | `vbg_klein_hoechstens_50000`, `vbg_grossNetz_nie_milder`

namespace AustrianLawLean.VbgEWG

open AustrianLawLean.Elektrizitaet AustrianLawLean.Grundlagen

/-- Die Buchstaben des § 62 Abs 1 Vorarlberger Elektrizitätswirtschaftsgesetz (a bis x). @key 20000617/p62/abs1 -/
inductive Tat where
  | a | b | c | d | e | f | g | h | i | j | k | l | m
  | n | o | p | q | r | s | t | u | v | w | x
  deriving DecidableEq, Repr

/-- Strafrahmen nach § 62 Abs 2 bis 4 (Fassung ab 1. März 2024). `kunden`: Zahl der Kunden, die am Netz des Unternehmens angeschlossen sind, das die Übertretung
begeht (ohne eigenes Netz: 0).
Abs 2: bis 10 000 € für a, b, d, e, f, m, o, t, u, w, x. Abs 3: 10 000 € bis 50 000 € für j und r. Abs 4 (Lesart, siehe
Kopf): für c, g, h, i, k, l, n, p, q, s, v 10 000 € bis 50 000 €, bei Großnetzen 50 000 € bis 100 000 €. @key 20000617/p62/abs2 @key 20000617/p62/abs3 @key 20000617/p62/abs4
@nicht-modelliert 20000617/p62/abs5: Der Versuch ist strafbar; ob eine Handlung Versuch ist, ist Tatfrage (§ 8 VStG) und nicht gerechnet.
-/
def rahmen (tat : Tat) (kunden : Nat) : Strafrahmen :=
  match tat with
  | .a | .b | .d | .e | .f | .m | .o | .t | .u | .w | .x => ⟨0, euro 10000⟩
  | .j | .r => ⟨euro 10000, euro 50000⟩
  | .c | .g | .h | .i | .k | .l | .n | .p | .q | .s | .v =>
      if istGrossNetz kunden then ⟨euro 50000, euro 100000⟩ else ⟨euro 10000, euro 50000⟩

/-- Strafrahmen für eine Tat am Tag `stichtag` (Tag der Tat). `none` vor dem 3. April 2019: die Fassung 2019
(3. April 2019 bis 29. Februar 2024) ist der älteste verglichene Stand, dessen Rahmen gleich ist; ältere Taten sind nicht gerechnet. Vor dem 1. März 2024 erfasst lit p einen Verstoß gegen § 45 Abs 11 noch nicht. -/
def rahmenAm (tat : Tat) (kunden : Nat) (stichtag : Datum) : Option Strafrahmen :=
  if inFassung { jahr := 2019, monat := 4, tag := 3 } stichtag then some (rahmen tat kunden) else none

example : rahmenAm .c 100000 { jahr := 2019, monat := 4, tag := 2 } = none := by decide
example : rahmenAm .c 100000 { jahr := 2019, monat := 4, tag := 3 } = some ⟨euro 50000, euro 100000⟩ := by decide

/-- Ohne Großnetz übersteigt keine Höchststrafe 50 000 €. @key 20000617/p62/abs4 -/
theorem vbg_klein_hoechstens_50000 (tat : Tat) (k : Nat) (hk : k < grossNetzSchwelle) :
    (rahmen tat k).hoechstCent ≤ euro 50000 := by
  have h1 := istGrossNetz_falsch_unter k hk
  cases tat <;> simp [rahmen, h1, euro]

/-- Ein Großnetz wird nie milder bestraft als ein kleineres Netz, bei Mindest- und Höchstbetrag. @key 20000617/p62/abs4 -/
theorem vbg_grossNetz_nie_milder (tat : Tat) (klein gross : Nat) (hk : klein < grossNetzSchwelle)
    (hg : grossNetzSchwelle ≤ gross) :
    (rahmen tat klein).mindestCent ≤ (rahmen tat gross).mindestCent ∧
      (rahmen tat klein).hoechstCent ≤ (rahmen tat gross).hoechstCent := by
  have h1 := istGrossNetz_falsch_unter klein hk
  have h2 := istGrossNetz_wahr_ab gross hg
  cases tat <;> simp [rahmen, h1, h2, euro]

/-- Bei lit c, g, h, i, k, l, n, p, q, s und v hat ein Großnetz mindestens 50 000 € Mindeststrafe. @key 20000617/p62/abs4 -/
theorem vbg_grossNetz_mindest_50000 (tat : Tat) (k : Nat) (hk : grossNetzSchwelle ≤ k)
    (ht : tat = .c ∨ tat = .g ∨ tat = .h ∨ tat = .i ∨ tat = .k ∨ tat = .l ∨ tat = .n ∨ tat = .p ∨ tat = .q ∨ tat = .s ∨ tat = .v) :
    (rahmen tat k).mindestCent = euro 50000 := by
  have h2 := istGrossNetz_wahr_ab k hk
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp [rahmen, h2]

/-- Bis 10 000 € ohne Mindeststrafe (§ 62 Abs 2) sind genau diese Buchstaben. -/
theorem vbg_liste_abs2 (tat : Tat) (k : Nat) :
    rahmen tat k = ⟨0, euro 10000⟩ ↔ tat ∈ [Tat.a, .b, .d, .e, .f, .m, .o, .t, .u, .w, .x] := by
  cases tat <;> simp [rahmen, euro] <;> split <;> simp

/-- Ohne Schwelle 10 000 € bis 50 000 € (§ 62 Abs 3) bei genau j und r, gemessen an einem Großnetz. -/
theorem vbg_liste_abs3 (tat : Tat) :
    rahmen tat grossNetzSchwelle = ⟨euro 10000, euro 50000⟩ ↔ tat ∈ [Tat.j, .r] := by
  cases tat <;> decide

/-! Beispiele: Grenzen auf beiden Seiten und jeder Strafrahmen erreicht. -/

example : rahmen .b 150000 = ⟨0, euro 10000⟩ := by decide
example : rahmen .j 5 = ⟨euro 10000, euro 50000⟩ := by decide
example : rahmen .c 99999 = ⟨euro 10000, euro 50000⟩ := by decide
example : rahmen .c 100000 = ⟨euro 50000, euro 100000⟩ := by decide
example : rahmen .x 0 = ⟨0, euro 10000⟩ := by decide

end AustrianLawLean.VbgEWG
