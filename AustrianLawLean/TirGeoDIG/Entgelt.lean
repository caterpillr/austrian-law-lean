import AustrianLawLean.GeoDIG.Gemeinsam

/-!
# Tirol: Entgelte für Geodatendienste und Deckel bei der Nutzung

Keine Rechtsauskunft. Siehe README.

Gesetz: Tiroler Geodateninfrastrukturgesetz, Gesetzesnummer 20000437, Fassung in Kraft am 1. Jänner 2027 (RIS-Abruf am 31. Dezember 2026;
§ 10 in der Fassung ab 1. Jänner 2020).

* § 9 Abs 1: Suchdienste und Darstellungsdienste sind unentgeltlich; Abs 2: für Darstellungsdienste ein Entgelt, das die Wartung sichert;
  Abs 3: Download- und Abrufdienste, Gesamteinnahmen höchstens Kosten zuzüglich einer angemessenen Gewinnspanne; Abs 4: elektronischer Geschäftsverkehr.
* § 10 Abs 4: Entgelt für die Nutzung durch öffentliche Stellen höchstens das notwendige Minimum zuzüglich einer angemessenen Gewinnspanne.

Der Wortlaut entspricht dem Oberösterreichs (`OoeGeoDIG.Entgelt`), die Regel steht deshalb in `GeoDIG.Gemeinsam`; dieses Modul
hält die Tiroler Beispiele fest.

## Geltungsbeginn

§ 9 steht in dieser Fassung seit 3. September 2010, § 10 Abs 4 seit 1. Jänner 2020 (frühere Fassungen nicht gelesen).
§ 17 tritt mit Ablauf des Tages der Kundmachung in Kraft. `entgeltErlaubtAm` gibt vor dem 3. September 2010 `offen`.

## Rechtsprechung

Keine Entscheidung gefunden (RIS-Suche, 31. Dezember 2026).

## Befunde

* Der Gesamtdeckel gilt für die Summe der Entgelte eines Abrechnungszeitraums, den Tirol nicht bestimmt. Das Modell rechnet eine Summe je Eingabe.
* Die Spanne ist nicht beziffert (Eingabe, Cent).

## Nicht modelliert

* Berechnungsgrundlagen (Abs 2 letzter Satz, Abs 3): keine Rechenregel.
* Elektronische Abwicklung (Abs 4) und Voraussetzungen der Nutzung: ein `ja` setzt sie voraus, das Modell prüft sie nicht.
* Festlegung und Veröffentlichung der Entgelte im Voraus (§ 10 Abs 5): keine Betragsregel.
-/

namespace AustrianLawLean.TirGeoDIG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GeoDIG

/-- Entgelt für einen Dienst nach § 9 Tirol (Cent). Dieselbe Regel wie in Oberösterreich (`GeoDIG.ooeTirolEntgelt`). -/
abbrev entgeltErlaubt : Dienst → Wertung → Wertung → Nat → Nat → Nat → Wertung :=
  ooeTirolEntgelt

/-- Entgelt für die Nutzung durch öffentliche Stellen (§ 10 Abs 4 Tirol, Cent).
    @key 20000437/p10@LTI40043284/abs4/satz3 -/
abbrev nutzungEntgeltEingehalten : Nat → Nat → Nat → Bool :=
  ooeTirolNutzungEingehalten

/-- Das Entgelt am Stichtag `stichtag` (vor dem 3. September 2010 `offen`).
    @key 20000437/p9@LTI40029248/abs1 @key 20000437/p9@LTI40029248/abs2/satz1 @key 20000437/p9@LTI40029248/abs3/satz1-2 -/
def entgeltErlaubtAm (stichtag : Datum) (d : Dienst) (wartung sonst : Wertung) (einnahmen kosten spanne : Nat) : Wertung :=
  amStichtag stichtag ⟨2010, 9, 3⟩ (entgeltErlaubt d wartung sonst einnahmen kosten spanne)

/-- Beispiel: Gesamteinnahmen 1 100 Euro bei Kosten 1 000 Euro und Spanne 100 Euro sind zulässig, 1 101 Euro nicht. -/
example : entgeltErlaubt .download nein nein 110000 100000 10000 = ja := by decide
example : entgeltErlaubt .download nein nein 110100 100000 10000 = nein := by decide

/-- Beispiel: Für Suchdienste gibt es kein Entgelt. -/
example : entgeltErlaubt .suche ja ja 999999 0 0 = nein := by decide

/-- Beispiel: Darstellungsdienst, der die Wartung sichert, und keine andere Vorschrift: zulässig. -/
example : entgeltErlaubt .darstellung ja nein 0 0 0 = ja := by decide

/-- Beispiel: Nutzung durch eine Landesbehörde: 1 100 Euro bei Minimum 1 000 Euro und Spanne 100 Euro zulässig. -/
example : nutzungEntgeltEingehalten 110000 100000 10000 = true := by decide
example : nutzungEntgeltEingehalten 110100 100000 10000 = false := by decide

/-! Grenze der Fassung: am Vortag `offen`, am ersten Tag das Ergebnis der Regel. -/
example : entgeltErlaubtAm ⟨2010, 9, 2⟩ .suche nein nein 0 0 0 = offen := by decide +kernel
example : entgeltErlaubtAm ⟨2010, 9, 3⟩ .suche nein nein 0 0 0 = nein := by decide +kernel

end AustrianLawLean.TirGeoDIG
