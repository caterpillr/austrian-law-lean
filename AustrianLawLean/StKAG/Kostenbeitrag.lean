import AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Kostenbeitrag je Verpflegstag (§ 74 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 23. Dezember 2026 (Gesetzesnummer 20000106): § 74 (`LST40022192`, seit 1. Jänner
2017, zuletzt geändert durch LGBl. Nr. 3/2018). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 74 Abs 1 Satz 1:** „Von sozialversicherten Patientinnen/Patienten der allgemeinen Gebührenklasse, für deren
  Anstaltspflege als Sachleistung Gebührenersätze zur Gänze durch einen Träger der Sozialversicherung bzw. die
  LKF-Gebührenersätze durch den Gesundheitsfonds Steiermark getragen werden, ist durch den Rechtsträger der
  Krankenanstalt ein Kostenbeitrag in der Höhe von 3,63 Euro pro Verpflegstag einzuheben.“
* **Satz 2 und 3:** „Dieser Betrag ist pro Patientin/Patient für höchstens 28 Kalendertage in jedem Kalenderjahr
  einzuheben. Er ist auch für den Aufnahme- und Entlassungstag zu leisten, jedoch ist dieser Kostenbeitrag, wenn
  Aufnahme und Entlassung innerhalb von 24 Stunden liegen, nur einmal zu entrichten.“
* **§ 74 Abs 1 Z 4:** „Personen, bei denen eine besondere soziale Schutzbedürftigkeit gegeben ist.“ und
  „Jedenfalls ausgenommen von der Verpflichtung zur Entrichtung des Kostenbeitrages sind:“ (lit a, b).

**Betrag:** Die 3,63 Euro sind der Ausgangsbetrag; § 74 Abs 3 valorisiert ihn jährlich. Für 2026 gilt die
Verordnung LGBl. Nr. 122/2025 (§ 1: ‚beträgt 10,30 Euro pro Verpflegstag ab 1. Jänner 2026‘). Eine Verordnung für
2027 wurde am 23. Dezember 2026 im RIS nicht gefunden.

## Geltungsbeginn

Erfasst sind Verpflegstage ab 1. Jänner 2026 (LGBl. Nr. 122/2025, § 2). Für frühere Tage gilt die Vorgängerverordnung
weiter (§ 3 der Verordnung), sie ist nicht modelliert. § 74 Abs 7 gilt seit 1. Jänner 2017.

## Rechtsprechung

Zu § 74 wurde keine Entscheidung gefunden (RIS am 23. Dezember 2026: VwGH mit ‚Kostenbeitrag Krankenanstalt‘
(20 Treffer), LVwG ebenso (49 Treffer), VfGH mit ‚Krankenanstalt Pflegegebühr‘ (11 Treffer); keiner zu § 74). Ein
Befund der Suche, kein Beweis, dass es keine gibt.

## Befunde

* **Höchstens 28 Tage je Jahr:** 2026 also höchstens 288,40 Euro (`hoechstens_2026`).
* **Unter 24 Stunden nur einmal:** Eine Aufnahme am Abend mit Entlassung am nächsten Morgen kostet einen Tag
  (`verpflegstage`).

## Nicht modelliert

* § 74 Abs 2 und 4: Einbringung und Daten, keine Wirkung auf die Höhe.
* § 74 Abs 5 und 6: weitere Beiträge von 1,45 und 0,73 Euro.
* §§ 82 bis 85: Vorauszahlung, Einbringung, Verzugszinsen.
* § 88, § 89, § 96: Leistungsabgeltung und Anspruchsdauer, § 74 bleibt unberührt.
* §§ 75 bis 79: Sondergebühren.
* Übrige Abschnitte (Errichtung, Betrieb, Organisation, Fonds, Strafen, Schluss): ohne Wirkung auf den Kostenbeitrag
  nach § 74 Abs 1.
-/

-- Modultabelle: § 74 StKAG (Kostenbeitrag je Verpflegstag) | `betrag`, `hoechstens_2026`

namespace AustrianLawLean.StKAG.Kostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-- Der kundgemachte Betrag je Verpflegstag in Cent nach Jahr (LGBl. Nr. 122/2025 für 2026).
@key 20000106/p74/abs3 -/
def satzCent : Nat → Option Nat
  | 2026 => some 1030
  | _ => none

/-- § 74 Abs 1 Satz 2: höchstens 28 Kalendertage je Kalenderjahr.
@key 20000106/p74/abs1/satz2 -/
def hoechstdauer : Nat := 28

/-- Die Voraussetzungen nach § 74 Abs 1 Satz 1.
@key 20000106/p74/abs1/satz1 -/
structure Pflicht where
  sozialversichert : Bool
  allgemeineKlasse : Bool
  /-- Gebührenersätze zur Gänze durch einen Sozialversicherungsträger. -/
  ersaetzeSVTraeger : Bool
  /-- LKF-Gebührenersätze durch den Gesundheitsfonds Steiermark. -/
  lkfFonds : Bool

def Pflicht.pflichtig (p : Pflicht) : Bool :=
  p.sozialversichert && p.allgemeineKlasse && (p.ersaetzeSVTraeger || p.lkfFonds)

/-- Ausnahmen nach § 74 Abs 1 Z 1 bis 4. -/
structure Ausnahmen where
  /-- Z 1: Kostenbeitrag nach anderen bundesgesetzlichen Regelungen. -/
  bundesrecht : Bool
  /-- Z 2: Mutterschaft, damit zusammenhängende Krankheit, Niederkunft. -/
  mutterschaft : Bool
  /-- Z 3: Organspende. -/
  organspende : Bool
  /-- Z 4 lit a: nachweislich von der Rezeptgebühr befreit. -/
  rezeptgebuehrBefreit : Bool
  /-- Z 4 lit b: Einkommen nicht über dem Richtsatz nach § 293 ASVG. -/
  einkommenBisRichtsatz : Bool
  /-- Z 4 Satz 1 und 2: besondere soziale Schutzbedürftigkeit nach den Verhältnissen (Wertung). -/
  schutzbeduerftig : Wertung

/-- Eine der Ausnahmen liegt vor. Lit a und b gelten jedenfalls, sonst entscheidet die Wertung.
@key 20000106/p74/abs1/satz4
@key 20000106/p74/abs1/z1-4 -/
def Ausnahmen.befreit (a : Ausnahmen) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (a.bundesrecht || a.mutterschaft || a.organspende || a.rezeptgebuehrBefreit
      || a.einkommenBisRichtsatz))
    a.schutzbeduerftig

/-- § 74 Abs 1 Satz 3: Verpflegstage aus Aufnahme- und Entlassungstag (laufende Tagesnummern); `none` bei
unmöglichen Angaben (Entlassung vor Aufnahme, oder innerhalb von 24 Stunden bei zwei Tagen Abstand).
@key 20000106/p74/abs1/satz3 -/
def verpflegstage (auf ab : Nat) (innerhalb24h : Bool) : Option Nat :=
  if ab < auf then none
  else if innerhalb24h then (if ab ≤ auf + 1 then some 1 else none)
  else some (kalendertage auf ab)

/-- Der Beitrag für die Tage eines Kalenderjahres. § 74 Abs 7: nicht für unter 18-Jährige.
@key 20000106/p74/abs7
@nicht-modelliert 20000106/p74/abs2: Einbringung, ohne Wirkung auf die Höhe.
@nicht-modelliert 20000106/p74/abs4: Datenbeschaffung der Rechtsträger.
@nicht-modelliert 20000106/p74/abs5: weiterer Beitrag von 1,45 Euro, nicht Teil des Kostenbeitrags nach Abs 1.
@nicht-modelliert 20000106/p74/abs6: weiterer Beitrag von 0,73 Euro, nicht Teil des Kostenbeitrags nach Abs 1. -/
def betrag (jahr : Nat) (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  Krankenanstalten.Kostenbeitrag.betrag (satzCent jahr) hoechstdauer
    { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := minderjaehrig,
      befreit := a.befreit }

/-- 2026 kostet kein Jahr mehr als 288,40 Euro. -/
theorem hoechstens_2026 (p : Pflicht) (a : Ausnahmen) (m : Bool) (tage vorher c : Nat)
    (h : betrag 2026 p a m tage vorher = .cent c) : c ≤ 28840 := by
  unfold betrag Krankenanstalten.Kostenbeitrag.betrag at h
  split at h
  · cases h; omega
  · split at h
    · cases h; omega
    · cases h
    · simp [satzCent] at h
      subst h
      have := zaehltage_le_hoechst hoechstdauer
        { tage := tage, vorher := vorher, pflichtig := p.pflichtig, minderjaehrig := m, befreit := a.befreit }
      simp only [hoechstdauer] at this ⊢
      omega

/-- Musterfälle nur für die Beispiele. -/
def musterPflicht : Pflicht := ⟨true, true, true, false⟩
def musterAusnahmen : Ausnahmen := ⟨false, false, false, false, false, .nein⟩

example : betrag 2026 musterPflicht musterAusnahmen false 40 0 = .cent 28840 := by decide
/-- Anwendung von `hoechstens_2026`. -/
example : (28840 : Nat) ≤ 28840 :=
  hoechstens_2026 musterPflicht musterAusnahmen false 40 0 28840 (by decide)
example : betrag 2026 musterPflicht musterAusnahmen false 1 27 = .cent 1030 := by decide
example : betrag 2026 musterPflicht musterAusnahmen false 1 28 = .cent 0 := by decide
example : betrag 2027 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2025 musterPflicht musterAusnahmen false 3 0 = .keinBetragErfasst := by decide
example : betrag 2026 musterPflicht musterAusnahmen true 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with sozialversichert := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with allgemeineKlasse := false } musterAusnahmen false 3 0 = .cent 0 := by decide
example : betrag 2026 { musterPflicht with ersaetzeSVTraeger := false } musterAusnahmen false 3 0 = .cent 0 := by
  decide
example : betrag 2026 { musterPflicht with ersaetzeSVTraeger := false, lkfFonds := true } musterAusnahmen
    false 3 0 = .cent 3090 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with schutzbeduerftig := .offen } false 3 0 = .offen := by
  decide
example : betrag 2026 musterPflicht { musterAusnahmen with rezeptgebuehrBefreit := true, schutzbeduerftig := .offen }
    false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with bundesrecht := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with mutterschaft := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with organspende := true } false 3 0 = .cent 0 := by decide
example : betrag 2026 musterPflicht { musterAusnahmen with einkommenBisRichtsatz := true } false 3 0 = .cent 0 := by
  decide
example : verpflegstage 10 11 true = some 1 := by decide
example : verpflegstage 10 11 false = some 2 := by decide
example : verpflegstage 10 10 false = some 1 := by decide
example : verpflegstage 10 12 true = none := by decide
example : verpflegstage 10 9 false = none := by decide

end AustrianLawLean.StKAG.Kostenbeitrag
