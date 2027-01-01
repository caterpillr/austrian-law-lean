import AustrianLawLean.ASchG.Sicherheitsvertrauenspersonen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Sicherheitsvertrauenspersonen (§§ 193 und 194 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 193 (`NOR40232812`), § 194 (`NOR40245764`).

Zeitliche Geltung: seit 1. Juli 2021; § 194 Abs 5 in dieser Fassung (arbeitsmedizinischer Fachdienst) seit 1. Juli 2022 (§ 430 Abs 5). Vor dem 1. Juli 2021 erfolgte Bestellungen bleiben aufrecht (§ 428 Abs 8).

Zitate:
* **§ 193 Abs 1 Satz 1:** „In jedem Betrieb im Sinne des § 276 … in dem bzw. in der dauernd mindestens zehn Arbeitnehmerinnen und Arbeitnehmer beschäftigt werden, ist mindestens eine Sicherheitsvertrauensperson zu bestellen.“
* **§ 193 Abs 2 Satz 4:** „Wenn mindestens ein Drittel der Arbeitnehmerinnen und Arbeitnehmer binnen vier Wochen gegen die beabsichtigte Bestellung schriftlich Einwände erhebt, muss eine andere Person bestellt werden.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

Keine eigene.

## Vergleich mit anderen Gesetzen

**Abweichend von § 10 ASchG:** Schwelle „dauernd mindestens zehn“ statt „regelmäßig mehr als 10“; die Zahl zwei ab mehr als 50 steht im Gesetz selbst (§ 10 ASchG nennt keine Zahl; die Verordnung dazu ist nicht verglichen); vier Wochen, ein Drittel und vier Jahre sind gleich (`mindestensEinDrittel` aus dem ASchG). § 194 Abs 5 kennt keinen Arbeitsschutzausschuss (nicht gerechnet).

## Nicht modelliert

* `@nicht-modelliert 20011524/p193/abs1/satz3: Vertretung „nach Möglichkeit“`
* `@nicht-modelliert 20011524/p193/abs1/satz4: behördliche Anordnung weiterer Personen („kann“)`
* `@nicht-modelliert 20011524/p193/abs5: bezahlte Zeit, Weiterbildung, Behelfe und Unterweisung, Pflichten ohne rechenbare Bedingung`
* `@nicht-modelliert 20011524/p193/abs8: Fachkraft darf zugleich bestellt sein, ohne weitere Bedingung als das Arbeitsverhältnis`
* `@nicht-modelliert 20011524/p193/abs2/satz2: gilt auch für Betriebsratsmitglieder, Rechnung wie Satz 1`
* `@nicht-modelliert 20011524/p193/abs3/satz2: Einleitung der Aufzählung`
* `@nicht-modelliert 20011524/p193/abs3/z1-2: Beispiele („insbesondere“) für die Voraussetzungen`
* `@nicht-modelliert 20011524/p193/abs4/satz2: Pflicht zur Neubestellung`
* `@nicht-modelliert 20011524/p193/abs6: Mitteilungs- und Informationspflichten`
* `@nicht-modelliert 20011524/p193/abs7: Verantwortlichkeit bleibt beim Arbeitgeber, Verweis auf § 198`
* `@nicht-modelliert 20011524/p194/abs1: Aufgaben der Sicherheitsvertrauensperson`
* `@nicht-modelliert 20011524/p194/abs2-4: Weisungsfreiheit, Rechte und Anhörung ohne rechenbare Bedingung`
* `@nicht-modelliert 20011524/p194/abs5: Anhörung und Information im Voraus; Beratung mit der Vertrauensperson ohne Betriebsrat, ohne Arbeitsschutzausschuss-Ausnahme des § 11 Abs 5 ASchG`
* `@nicht-modelliert 20011524/p194/abs6: Beteiligung ohne Betriebsrat, ohne Bedingung außer dessen Fehlen`
* `@nicht-modelliert 20011524/p194/abs7: Zugang, Unterlagen und Informationen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 193, 194 LAG (Sicherheitsvertrauenspersonen) | `lag_svp_ab_zehn`, `lag_svp_drittel`, `lag_svp_vier_jahre`

namespace AustrianLawLean.LAG.Sicherheitsvertrauen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 193 Abs 1 Satz 1 und 2: Mindestzahl der Sicherheitsvertrauenspersonen je Betrieb oder Arbeitsstätte bei dauernder Beschäftigtenzahl: ab zehn eine, bei mehr als 50 zwei. Darunter verlangt Satz 1 keine (Anordnung nach Satz 4 möglich).
    @key 20011524/p193/abs1/satz1
    @key 20011524/p193/abs1/satz2 -/
def mindestzahl (dauerndBeschaeftigt : Nat) : Nat := if 50 < dauerndBeschaeftigt then 2 else if 10 ≤ dauerndBeschaeftigt then 1 else 0

/-- § 193 Abs 2 und 3: Ist die Bestellung wirksam? Mit Betriebsrat braucht sie dessen Zustimmung; ohne Betriebsrat sind alle zu informieren, und ein Drittel (`einwendende`) kann binnen vier Wochen schriftlich widersprechen. `einwendende`: wer binnen vier Wochen schriftlich Einwände erhoben hat. Bestellbar sind nur Arbeitnehmerinnen und Arbeitnehmer, und nur, wer die persönlichen und fachlichen Voraussetzungen erfüllt.
    @key 20011524/p193/abs2/satz1
    @key 20011524/p193/abs2/satz3
    @key 20011524/p193/abs2/satz4
    @key 20011524/p193/abs3/satz1 -/
def bestellungWirksam (betriebsrat betriebsratStimmtZu alleSchriftlichInformiert voraussetzungenErfuellt : Bool) (beschaeftigte einwendende : Nat) : Bool :=
  voraussetzungenErfuellt &&
  (if betriebsrat then betriebsratStimmtZu else alleSchriftlichInformiert && !ASchG.Sicherheitsvertrauenspersonen.mindestensEinDrittel beschaeftigte einwendende)

/-- § 193 Abs 2 Satz 1: Läuft eine Bestellung auf vier Jahre noch (ohne vorzeitige Abberufung)? Vor dem Tag der Bestellung ist nichts gerechnet. Der genaue letzte Tag bei Jahresfristen ist nicht geregelt; der vierte Jahrestag bleibt offen.
    @key 20011524/p193/abs2/satz1 -/
def bestellungLaeuft (bestellt tag : Datum) : Wertung :=
  if Datum.lt tag bestellt then .offen
  else if Datum.lt tag (bestellt.plusJahre 4) then .ja
  else if Datum.le tag (bestellt.plusJahre 4) then .offen else .nein

/-- § 193 Abs 4 Satz 1: Muss vorzeitig abberufen werden? Auf Verlangen des Betriebsrats, ohne Betriebsrat auf Verlangen von mindestens einem Drittel.
    @key 20011524/p193/abs4/satz1 -/
def abberufungZwingend (betriebsrat betriebsratVerlangt : Bool) (beschaeftigte verlangende : Nat) : Bool :=
  if betriebsrat then betriebsratVerlangt else ASchG.Sicherheitsvertrauenspersonen.mindestensEinDrittel beschaeftigte verlangende

/-! ## Sätze -/

/-- Befund (gegen § 10 ASchG): Bei genau zehn dauernd Beschäftigten braucht die Landwirtschaft eine Sicherheitsvertrauensperson, das ASchG erst bei mehr als zehn. -/
theorem lag_svp_ab_zehn :
    mindestzahl 9 = 0 ∧ mindestzahl 10 = 1 ∧ mindestzahl 50 = 1 ∧ mindestzahl 51 = 2 ∧
    ASchG.Sicherheitsvertrauenspersonen.pflicht ⟨10, true⟩ = false ∧ ASchG.Sicherheitsvertrauenspersonen.pflicht ⟨11, true⟩ = true := by decide

/-- Befund: Ohne Betriebsrat blockiert genau ein Drittel die Bestellung. -/
theorem lag_svp_drittel :
    bestellungWirksam false false true true 12 3 = true ∧ bestellungWirksam false false true true 12 4 = false ∧
    bestellungWirksam false true false true 12 0 = false ∧ bestellungWirksam true true false true 12 12 = true ∧
    bestellungWirksam true false true true 12 0 = false ∧ bestellungWirksam true true true false 12 0 = false ∧
    abberufungZwingend false false 12 4 = true ∧ abberufungZwingend false true 12 3 = false ∧
    abberufungZwingend true true 12 0 = true ∧ abberufungZwingend true false 12 12 = false := by decide

/-- Befund: Vier Jahre ab der Bestellung; der Jahrestag ist offen, der Tag davor nicht. -/
theorem lag_svp_vier_jahre :
    bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2031, 2, 28⟩ = .ja ∧ bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2031, 3, 1⟩ = .offen ∧
    bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2031, 3, 2⟩ = .nein := by decide +kernel


end AustrianLawLean.LAG.Sicherheitsvertrauen
