import AustrianLawLean.GeoDIG.Gemeinsam

/-!
# Oberösterreich: Entgelte für Geodatendienste und Deckel bei der Nutzung

Keine Rechtsauskunft. Siehe README.

Gesetz: Oö. Geodateninfrastrukturgesetz, Gesetzesnummer 20000623, Fassung in Kraft am 1. Jänner 2027 (RIS-Abruf am 31. Dezember 2026).

* § 9 Abs 1: Suchdienste und Darstellungsdienste sind unentgeltlich; Abs 2 lässt für Darstellungsdienste ein Entgelt zu, das die Wartung
  sichert; Abs 3: Download- und Abrufdienste, Gesamteinnahmen höchstens Kosten zuzüglich einer angemessenen Gewinnspanne; Abs 4: Lizenzen und Bedingungen (nicht modelliert).
* § 10 Abs 4: Entgelt für die Nutzung durch öffentliche Stellen höchstens das notwendige Minimum zuzüglich einer angemessenen Gewinnspanne.

Die Regel ist dieselbe wie in Tirol (`TirGeoDIG.Entgelt`), die Rechenregeln stehen in `GeoDIG.Gemeinsam`. Beträge in Cent, ohne Rundung.

## Geltungsbeginn

Die Bestimmungen § 9 und § 10 Abs 4 stehen in dieser Fassung seit 18. Dezember 2010 (RIS-Fassungsliste); § 20 tritt mit Ablauf des Tages der
Kundmachung in Kraft. `entgeltErlaubtAm` gibt vor dem 18. Dezember 2010 `offen`.

## Rechtsprechung

Keine Entscheidung gefunden (RIS-Suche, 31. Dezember 2026).

## Befunde

* Der Gesamtdeckel gilt für die Summe aller Entgelte eines Abrechnungszeitraums, nicht für jedes einzelne Entgelt. Das Gesetz nennt den Abrechnungszeitraum
  nicht; das Modell rechnet eine Summe je Eingabe.
* Die Spanne ist nicht beziffert (Eingabe). Ein Entgelt, das nur den Kosten entspricht, ist zulässig, auch wenn die Spanne null ist.

## Nicht modelliert

* Die Berechnungsgrundlagen auf Anfrage (Abs 2 und 3 letzter Satz) und die Buchführungsgrundsätze: keine Rechenregel.
* Die Zustimmung und die elektronische Abwicklung nach Abs 4 sind Voraussetzungen, die das Modell nicht prüft: ein `ja` setzt sie voraus.
* Die Vorgabe, dass Entgelte im Voraus festzulegen und zu veröffentlichen sind (§ 10 Abs 5): keine Betragsregel.
* Die Vereinbarung nach § 6 Abs 6 mit den Gemeinden: nicht gelesen.
-/

namespace AustrianLawLean.OoeGeoDIG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GeoDIG

/-- Entgelt für einen Dienst nach § 9 Oö (Cent): dieselbe Regel wie in Tirol, `GeoDIG.ooeTirolEntgelt`. -/
abbrev entgeltErlaubt : Dienst → Wertung → Wertung → Nat → Nat → Nat → Wertung :=
  ooeTirolEntgelt

/-- Entgelt für die Nutzung durch öffentliche Stellen (§ 10 Abs 4), `GeoDIG.ooeTirolNutzungEingehalten`.
    @key 20000623/p10@LOO40010835/abs4/satz3 -/
abbrev nutzungEntgeltEingehalten : Nat → Nat → Nat → Bool :=
  ooeTirolNutzungEingehalten

/-- Das Entgelt am Stichtag `stichtag` (vor dem 18. Dezember 2010 `offen`).
    @key 20000623/p9@LOO40010834/abs1 @key 20000623/p9@LOO40010834/abs2/satz1 @key 20000623/p9@LOO40010834/abs3/satz1-2 -/
def entgeltErlaubtAm (stichtag : Datum) (d : Dienst) (wartung sonst : Wertung) (einnahmen kosten spanne : Nat) : Wertung :=
  amStichtag stichtag ⟨2010, 12, 18⟩ (entgeltErlaubt d wartung sonst einnahmen kosten spanne)

/-- Suchdienste sind nie entgeltpflichtig (§ 9 Abs 1): für jede Eingabe ist das Ergebnis „nein“. -/
theorem oeEntgelt_suche_nie (wartung sonst : Wertung) (einnahmen kosten spanne : Nat) :
    entgeltErlaubt .suche wartung sonst einnahmen kosten spanne = nein := rfl

/-- Überschreiten die Gesamteinnahmen den Deckel, ist ein Download-Entgelt nie „ja“, auch nicht bei offenen anderen Regeln. -/
theorem oeEntgelt_download_deckel_nein (wartung sonst : Wertung) (einnahmen kosten spanne : Nat)
    (h : deckelEingehalten einnahmen kosten spanne = false) :
    entgeltErlaubt .download wartung sonst einnahmen kosten spanne = nein := by
  simp [entgeltErlaubt, ooeTirolEntgelt, h]

/-- Beispiel: 1 100 Euro Gesamteinnahmen bei 1 000 Euro Kosten und 100 Euro Spanne sind zulässig, 1 101 Euro nicht. -/
example : entgeltErlaubt .download nein nein 110000 100000 10000 = ja := by decide
example : entgeltErlaubt .download nein nein 110100 100000 10000 = nein := by decide

/-- Beispiel: Eine andere Vorschrift (Unentgeltlichkeit oder geringeres Entgelt) macht die Antwort offen, nicht ja. -/
example : entgeltErlaubt .download nein ja 110000 100000 10000 = offen := by decide

/-- Beispiel: Darstellungsdienst ohne Wartungszweck ist nicht zulässig. -/
example : entgeltErlaubt .darstellung nein nein 0 0 0 = nein := by decide

/-- Beispiel: Die Nutzung durch eine Behörde: 1 100 Euro bei Minimum 1 000 Euro und Spanne 100 Euro ist zulässig. -/
example : nutzungEntgeltEingehalten 110000 100000 10000 = true := by decide
example : nutzungEntgeltEingehalten 110100 100000 10000 = false := by decide

/-! Grenze der Fassung: am Vortag `offen`, am ersten Tag das Ergebnis der Regel. -/
example : entgeltErlaubtAm ⟨2010, 12, 17⟩ .suche nein nein 0 0 0 = offen := by decide +kernel
example : entgeltErlaubtAm ⟨2010, 12, 18⟩ .suche nein nein 0 0 0 = nein := by decide +kernel

end AustrianLawLean.OoeGeoDIG
