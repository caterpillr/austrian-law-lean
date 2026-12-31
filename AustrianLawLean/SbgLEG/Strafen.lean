import AustrianLawLean.Elektrizitaet.Strafrahmen
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Landeselektrizitätsgesetz 1999: Verwaltungsstrafen (§ 73)

Fassung: § 73 (`LSB40025590`), Gesetzesnummer 20000005.

**Fassung:** RIS, Landesrecht Salzburg, Gesetzesnummer 20000005, § 73 in der Fassung ab 1. Jänner 2022
(`LSB40025590`, LGBl Nr 115/2021), Stand 31. Dezember 2026. Die Fassung vom 1. April 2018 bis 31. Dezember 2021
(LGBl Nr 39/2018) nennt in Abs 1 Z 6a noch „§ 30 Abs 2a bis 5“ und in Abs 3 nicht den Zusatz
„betreffend § 30 Abs 3“. Das Modul gilt für Taten ab 1. Jänner 2022; für frühere Taten ist nichts gesagt.

**Wortlaut** (Abs 2): „Geldstrafe bis zu 30.000 €“. Abs 3: „Geldstrafe bis zu 10.000 €“, „Mindeststrafe von 10.000 €“,
„Geldstrafe von 50.000 € bis 100.000 €“; die Schwelle „mindestens 100.000 Kunden“. Abs 4 (Beendigung bei Z 2, 3, 10 und 14)
ist ohne Strafrahmen.

## Modell

Die Tatbestände des Abs 1 sind als `Tat` aufgezählt (Z 9a ist entfallen). Z 6a wird geteilt: `z6a30` für
„gegen Verpflichtungen gemäß § 30 Abs 3“, `z6aRest` für § 30 Abs 4 und 5. `rahmen t kunden` gibt den Strafrahmen,
den das Gesetz für die Tat setzt, wenn kein anderes Verwaltungsgesetz strenger straft (Eingang des Abs 1; das Modell
prüft das nicht, siehe „Nicht modelliert“).

Lesart: Der Zusatz „durch Unternehmen, an deren Netz mindestens 100.000 Kunden angeschlossen sind“ gilt nach dem Satzbau für
beide Glieder des Satzes, also für Z 6a betreffend § 30 Abs 3 und für Z 6b: nur bei Großnetzen gibt es dort eine Mindeststrafe
von 10 000 €, sonst gilt Abs 2 (0 bis 30 000 €). Gegenlesart (Mindeststrafe von 10 000 € für § 30 Abs 3 unabhängig von der
Kundenzahl) ist ebenfalls möglich; der Zusatz „betreffend § 30 Abs 3“ schränkt nur Z 6a ein. Welche Lesart gilt, ist offen:
`rahmen` gibt für § 30 Abs 3 ohne Großnetz `none`. Bei Z 6b ist die Wirkung des Zusatzes nicht zweifelhaft gelesen. Der Höchstbetrag ist die Obergrenze von 30 000 €. Für Z 1a, 1b, 1c, 2, 2a bis 2d, 4, 6, 6c, 6d, 8 und 9 setzt
Abs 3 bei Großnetzen 50 000 € bis 100 000 €; ohne Großnetz gilt Abs 2.

## Geltungsbeginn

§ 77c Abs 1 (LGBl Nr 115/2021): § 73 Abs 1 und 3 in dieser Fassung treten mit 1. Jänner 2022 in Kraft; zugleich treten § 28a
und § 30 Abs 2a außer Kraft. Abs 2 und 4 sind seit 2018 gleich (Vergleich mit der Fassung 2018). Für
Taten vor dem 1. Jänner 2022 gibt `rahmenAm` `none` zurück; die frühere Fassung ist nicht gerechnet.

## Rechtsprechung

Keine Entscheidung zu § 73 unter den Treffern der RIS-Suche *Salzburger Landeselektrizitätsgesetz* (Vwgh, Lvwg, Vfgh;
31. Dezember 2026). Kein Rechtssatz eingetragen.

## Befunde

* Ohne Großnetz (weniger als 100 000 Kunden) übersteigt keine Höchststrafe 30 000 € (`sbg_klein_hoechstens_30000`).
* Ohne Großnetz hat keine Tat eine Mindeststrafe, ausgenommen den Verstoß gegen § 30 Abs 3 (Z 6a), für den das offen ist
  (`sbg_klein_mindest_null`).
* Ein Großnetz wird nie milder bestraft als ein kleines Netz, weder beim Mindest- noch beim Höchstbetrag
  (`sbg_grossNetz_nie_milder`).

## Bundesrecht seit 2025

Das Elektrizitätswirtschaftsgesetz (ElWG, BGBl. I Nr. 91/2025) ist seit 25. Dezember 2025 in Kraft. Nach seinem § 1
(Verfassungsbestimmung) sind die meisten seiner Vorschriften Bundessache; den Netzzugang regelt es in §§ 100 bis 104 als
unmittelbar anwendbares Bundesrecht, mit eigenen Verwaltungsstrafen in § 177 (dort nicht für die Verweigerung des Netzzugangs).
Ob die Netzzugangs-Straftatbestände der Länder neben ihm noch gelten, sagt der Text nicht: **offen**. Die Strafrahmen sind nur
die des Landesgesetzes. § 188 Abs 9 verlangt Ausführungsgesetze der Länder binnen sechs Monaten; ob sie ergangen sind,
ist nicht geprüft.

Ab 1. Jänner 2027 brauchen Errichtung, Betrieb und Änderung von Energieanlagen nach dem
Erneuerbaren-Ausbau-Beschleunigungsgesetz (EABG, § 13 Abs 1 bis 4) eine Genehmigung oder Anzeige nach diesem Bundesgesetz
(manche keine, Anhang 1 Spalte 3); Verfahren, die vor dem 1. Jänner 2027 eingeleitet wurden, bleiben beim bisherigen Recht
(§ 63 Abs 1). Verwaltungsstrafen richten sich dort nach § 56 nach den mitanzuwendenden Verwaltungsvorschriften.
Die hier gerechneten Tatbestände zu Erzeugungsanlagen (Z 10) sind ab 2027 für solche Anlagen daran zu prüfen.

## Nicht modelliert

Jede Bestimmung, die nicht gerechnet wird, steht hier mit Grund.

§ 73 Abs 1 Eingang (Subsidiarität: „Sofern die Tat nicht nach anderen Verwaltungsvorschriften mit strengerer Strafe bedroht
ist“): Das Modell prüft nicht, ob ein anderes Gesetz strenger straft; das ist eine Tatfrage außerhalb des Moduls.
§ 73 Abs 2 Ersatzfreiheitsstrafe: nur die Höchstdauer (`ersatzHoechstTage`), nicht die Bemessung.
§ 73 Abs 4 (Dauerdelikte bei Z 2, 3, 10 und 14): Ende der Tat ist Tatsache, kein Strafrahmen.
§ 73 Abs 1 Z 1 bis 1c, 2 bis 2d, 3, 4 bis 9 und 10 bis 19: die Pflichten selbst sind nicht modelliert (Übertragungsnetze, Konzessionen,
Bilanzgruppen, Regelzonen, Bewilligungen); nur die Strafrahmen sind übernommen.
Außerordentliche Strafmilderung (VStG § 20) und Unterschreiten der Mindeststrafe: nicht modelliert; die Rahmen gelten ohne sie.
§ 74 (Wiederherstellung des gesetzmäßigen Zustandes) und § 75 (Verwaltungsabgaben): keine Strafe, keine Rechnung.
§ 76 (Inkrafttreten der Fassung 2001) und §§ 77 bis 78 (Übergangs- und Schlussbestimmungen, Umsetzungshinweise):
ohne Strafrahmen für Taten ab 2022.
§ 1 bis § 72 (übrige Bestimmungen): Ziele, Begriffe, Netz- und Erzeugungspflichten; ohne Rechtsfolge in diesem Modul.
Versuch: im Text nicht ausdrücklich erwähnt (Salzburg kennt keine Versuchsstrafe in § 73).
Großnetz-Zahl: die Zahl der angeschlossenen Kunden ist Eingabe (`istGrossNetz`), nicht berechnet.

-/
-- Modultabelle: § 73 Salzburger Landeselektrizitätsgesetz 1999: Strafrahmen nach Tatbestand und Netzgröße | `sbg_klein_hoechstens_30000`, `sbg_grossNetz_nie_milder`

namespace AustrianLawLean.SbgLEG

open AustrianLawLean.Elektrizitaet AustrianLawLean.Grundlagen

/-- Tatbestände des § 73 Abs 1 Salzburger Landeselektrizitätsgesetz 1999 (Z 9a entfallen). Z 6a ist geteilt in
`z6a30` (§ 30 Abs 3) und `z6aRest` (§ 30 Abs 4 und 5). @key 20000005/p73/abs1 -/
inductive Tat where
  | z1 | z1a | z1b | z1c
  | z2 | z2a | z2b | z2c | z2d
  | z3 | z4 | z5 | z6
  | z6a30 | z6aRest | z6b | z6c | z6d
  | z7 | z8 | z9
  | z10 | z11 | z12 | z13 | z14 | z15 | z16 | z17 | z18 | z19
  deriving DecidableEq, Repr

/-- Strafrahmen nach § 73 Abs 2 und 3 (Fassung ab 1. Jänner 2022). `kunden`: Zahl der Kunden, die am Netz des Unternehmens angeschlossen sind, das die
Übertretung begeht (ohne eigenes Netz: 0). Abs 2: Obergrenze 30 000 €. Abs 3: 10 000 € Obergrenze für Z 3, 12, 13 und 15 bis 19;
Mindeststrafe 10 000 € für Z 6a betreffend § 30 Abs 3 und für Z 6b bei Großnetzen; 50 000 € bis 100 000 € für die übrigen
genannten Ziffern bei Großnetzen. `none` für Z 6a betreffend § 30 Abs 3 ohne Großnetz (Lesart offen, siehe Kopf). @key 20000005/p73/abs2 @key 20000005/p73/abs3 @nicht-modelliert 20000005/p73/abs4: Ende des strafbaren Tatbestands bei Z 2, 3, 10 und 14 ist eine Tatsache, kein Strafrahmen.
-/
def rahmen (t : Tat) (kunden : Nat) : Option Strafrahmen :=
  match t with
  | .z3 | .z12 | .z13 | .z15 | .z16 | .z17 | .z18 | .z19 => some ⟨0, euro 10000⟩
  | .z6a30 => if istGrossNetz kunden then some ⟨euro 10000, euro 30000⟩ else none
  | .z6b => some (if istGrossNetz kunden then ⟨euro 10000, euro 30000⟩ else ⟨0, euro 30000⟩)
  | .z1a | .z1b | .z1c | .z2 | .z2a | .z2b | .z2c | .z2d | .z4 | .z6 | .z6c | .z6d | .z8 | .z9 =>
      some (if istGrossNetz kunden then ⟨euro 50000, euro 100000⟩ else ⟨0, euro 30000⟩)
  | .z1 | .z5 | .z6aRest | .z7 | .z10 | .z11 | .z14 => some ⟨0, euro 30000⟩

/-- Strafrahmen für eine Tat am Tag `stichtag` (Tag der Tat). `none` vor dem 1. Jänner 2022, dem Inkrafttreten dieser
Fassung (§ 77c Abs 1): über frühere Taten sagt das Modell nichts; `none` auch, wo `rahmen` offen ist. -/
def rahmenAm (t : Tat) (kunden : Nat) (stichtag : Datum) : Option Strafrahmen :=
  if inFassung { jahr := 2022, monat := 1, tag := 1 } stichtag then rahmen t kunden else none

example : rahmenAm .z2 100000 { jahr := 2021, monat := 12, tag := 31 } = none := by decide
example : rahmenAm .z2 100000 { jahr := 2022, monat := 1, tag := 1 } = some ⟨euro 50000, euro 100000⟩ := by decide

/-- Ohne Großnetz übersteigt keine Höchststrafe 30 000 €. @key 20000005/p73/abs2 -/
theorem sbg_klein_hoechstens_30000 (t : Tat) (k : Nat) (hk : k < grossNetzSchwelle) (r : Strafrahmen)
    (h : rahmen t k = some r) : r.hoechstCent ≤ euro 30000 := by
  have h1 := istGrossNetz_falsch_unter k hk
  cases t <;> simp [rahmen, h1] at h <;> subst h <;> simp [euro]

/-- Ohne Großnetz hat keine Tat eine Mindeststrafe; für § 30 Abs 3 (Z 6a) ist der Rahmen offen. @key 20000005/p73/abs3 -/
theorem sbg_klein_mindest_null (t : Tat) (k : Nat) (hk : k < grossNetzSchwelle) (r : Strafrahmen)
    (h : rahmen t k = some r) : r.mindestCent = 0 := by
  have h1 := istGrossNetz_falsch_unter k hk
  cases t <;> simp [rahmen, h1] at h <;> subst h <;> rfl

/-- Ein Großnetz wird nie milder bestraft als ein kleineres Netz, bei Mindest- und Höchstbetrag, soweit beide Rahmen
feststehen. @key 20000005/p73/abs3 -/
theorem sbg_grossNetz_nie_milder (t : Tat) (klein gross : Nat) (hk : klein < grossNetzSchwelle)
    (hg : grossNetzSchwelle ≤ gross) (a b : Strafrahmen) (ha : rahmen t klein = some a) (hb : rahmen t gross = some b) :
    a.mindestCent ≤ b.mindestCent ∧ a.hoechstCent ≤ b.hoechstCent := by
  have h1 := istGrossNetz_falsch_unter klein hk
  have h2 := istGrossNetz_wahr_ab gross hg
  cases t <;> simp [rahmen, h1] at ha <;> simp [rahmen, h2] at hb <;> subst ha <;> subst hb <;> simp [euro]

/-- Höchstdauer der Ersatzfreiheitsstrafe in Tagen (§ 73 Abs 2: „bis sechs Wochen“). Abs 2 nennt sie für die Taten, für
die sich aus Abs 3 nichts anderes ergibt; nur dort gibt die Funktion 42, für die Fälle des Abs 3 `none` (Lesart: offen, ob sie
auch dort gilt). -/
def ersatzHoechstTage (t : Tat) (kunden : Nat) : Option Nat :=
  if rahmen t kunden = some ⟨0, euro 30000⟩ then some 42 else none

example : ersatzHoechstTage .z1 0 = some 42 := by decide
example : ersatzHoechstTage .z3 0 = none := by decide

/-- Bei einem Großnetz liegt der Rahmen bei genau diesen Ziffern zwischen 50 000 € und 100 000 € (§ 73 Abs 3 Satz 3). -/
theorem sbg_liste_grossNetz (t : Tat) :
    rahmen t grossNetzSchwelle = some ⟨euro 50000, euro 100000⟩ ↔
      t ∈ [Tat.z1a, .z1b, .z1c, .z2, .z2a, .z2b, .z2c, .z2d, .z4, .z6, .z6c, .z6d, .z8, .z9] := by
  cases t <;> decide

/-- Höchstens 10 000 € gilt bei genau den Ziffern 3, 12, 13 und 15 bis 19 (§ 73 Abs 3 Satz 1). -/
theorem sbg_liste_10000 (t : Tat) :
    rahmen t grossNetzSchwelle = some ⟨0, euro 10000⟩ ↔
      t ∈ [Tat.z3, .z12, .z13, .z15, .z16, .z17, .z18, .z19] := by
  cases t <;> decide

/-! Beispiele: Grenzen auf beiden Seiten und jeder Strafrahmen erreicht. -/

/-! Abs 3 Satz 2 ohne Großnetz ist für § 30 Abs 3 offen; mit Großnetz steht die Mindeststrafe fest. -/
example : rahmen .z6a30 99999 = none ∧ rahmen .z6a30 100000 = some ⟨euro 10000, euro 30000⟩ := by decide
example : ersatzHoechstTage .z6a30 0 = none := by decide

example : rahmen .z2 99999 = some ⟨0, euro 30000⟩ := by decide
example : rahmen .z2 100000 = some ⟨euro 50000, euro 100000⟩ := by decide
example : rahmen .z6b 99999 = some ⟨0, euro 30000⟩ := by decide
example : rahmen .z6b 100000 = some ⟨euro 10000, euro 30000⟩ := by decide
example : rahmen .z6aRest 1000000 = some ⟨0, euro 30000⟩ := by decide
example : rahmen .z16 100000 = some ⟨0, euro 10000⟩ := by decide
example : rahmen .z14 200000 = some ⟨0, euro 30000⟩ := by decide

end AustrianLawLean.SbgLEG
