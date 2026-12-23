import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.Grundlagen.Fristende

/-!
# Strafvollzug vor der Anstalt für gefährliche Rückfallstäter (§ 151 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 151 (`NOR12037150`).

Zitate:
* **§ 151 StVG:**
  * § 151 Abs 1: „Auf die Anordnung der Unterbringung eines Strafgefangenen in einer Anstalt für gefährliche Rückfallstäter ist im Strafvollzug im allgemeinen und bei der Arbeitszuweisung (§ 47), bei Ausführungen und Überstellungen (§ 98) sowie bei der Unterbringung (§§ 124, 125) besonders Bedacht zu nehmen.“
  * § 151 Abs 2: „Solange nicht entschieden ist, daß die Überstellung des Rechtsbrechers in die Anstalt für gefährliche Rückfallstäter nicht mehr notwendig ist (§ 24 Abs. 2 des Strafgesetzbuches), sind die §§ 144 bis 150 nicht anzuwenden, es sei denn, der Strafgefangene wird voraussichtlich bedingt entlassen (§ 145 Abs. 2 und 3).“
  * § 151 Abs 3 Satz 1: „Wird der Strafgefangene nicht vorzeitig entlassen, so hat das Gericht die Prüfung, ob die Unterbringung in einer Anstalt für gefährliche Rückfallstäter noch notwendig ist (§ 24 Abs. 2 des Strafgesetzbuches), spätestens drei Monate vor dem Ende der Strafzeit vorzunehmen.“
  * § 151 Abs 3 Satz 2: „Wird der Strafgefangene bedingt entlassen, so ist zugleich auszusprechen, daß die Unterbringung nicht mehr notwendig ist (§§ 24 Abs. 2 und 47 Abs. 4 des Strafgesetzbuches).“
  * § 151 Abs 4 Satz 1: „Ist der Verurteilte aus der Strafhaft in eine Anstalt für gefährliche Rückfallstäter zu überstellen, so ist die Überstellung so zeitig vorzunehmen, daß sich der Verurteilte in dem Zeitpunkt, in dem die Strafzeit endet, schon in der Anstalt für gefährliche Rückfallstäter befindet.“
  * § 151 Abs 4 Satz 2: „Zu diesem Zweck kann die Überstellung bis zu zwei Wochen vor dem Ende der Strafzeit eingeleitet werden.“
  * § 151 Abs 4 Satz 3: „Die im Strafvollzug als Eigengeld, Hausgeld oder Rücklage gutgeschriebenen Geldbeträge sind dem Verurteilten mit dem Tag der Überstellung im Vollzug der Unterbringung in einer Anstalt für gefährliche Rückfallstäter gutzuschreiben.“
  * § 151 Abs 4 Satz 4: „Soweit Ordnungsstrafen im Zeitpunkt der Überstellung noch nicht oder noch nicht zur Gänze vollzogen sind, ist ihr Vollzug unbeschadet des § 116 Abs. 6 in der Anstalt für gefährliche Rückfallstäter durchzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): § 151 0 Treffer. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verweise auf das StGB:** § 24 Abs 2 StGB (Unterbringung nach der Strafe, Prüfung vor der Überstellung) und § 47 Abs 4 StGB stehen in der heutigen Fassung (`NOR40250130`, `NOR40250133`, seit der Maßnahmenvollzugsreform). Die §§ 144 bis 150 und 24 und 47 StVG gibt es noch.
* **Ende der Strafzeit an einem freien Tag (Abs 3):** Die Prüfung ist rückwärts befristet (‚spätestens drei Monate vor dem Ende‘). Fällt der letzte Tag auf ein Wochenende oder einen Feiertag, ist offen, ob eine Prüfung am nächsten Werktag noch genügt.

## Befunde

* **Keine Entlassungsregeln, solange die Überstellung nicht für unnötig erklärt ist (`stvgRueckfallEntlassungsregeln`):** §§ 144 bis 150 gelten dann nur bei voraussichtlich bedingter Entlassung.

**Annahmen:** Tatfragen sind Eingaben. Ende der Strafzeit und Zeitpunkte werden als Datum übergeben. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* Die Prüfung der Notwendigkeit selbst (§ 24 Abs 2 StGB) und der Vollzug der Ordnungsstrafen nach § 116 Abs 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 151 StVG (Vollzug bei angeordneter Unterbringung für gefährliche Rückfallstäter) | `stvgRueckfallEntlassungsregeln`, `stvgRueckfallPruefungsfrist`, `stvgRueckfallUeberstellung`

namespace AustrianLawLean.StVG.Rueckfallstaeter

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)

/-- § 151 Abs 1: Auf die angeordnete Unterbringung ist im Vollzug allgemein, bei Arbeit (§ 47), Ausführungen und Überstellungen (§ 98) und Unterbringung (§§ 124, 125)
    besonders Bedacht zu nehmen.
@key p151/abs1 -/
def besondereBedachtnahme (unterbringungAngeordnet : Bool) : Folge := Folge.angeordnet (Wertung.ofBool unterbringungAngeordnet)

/-- § 151 Abs 2: Solange nicht entschieden ist, dass die Überstellung nicht mehr notwendig ist, sind die §§ 144 bis 150 nicht anzuwenden, außer die bedingte Entlassung ist
    voraussichtlich (§ 145 Abs 2 und 3). Ohne angeordnete Unterbringung sagt die Regel nichts.
@key p151/abs2 -/
def entlassungsregelnAusgeschlossen (angeordnet entschiedenNichtMehrNotwendig : Bool) (voraussichtlichBedingtEntlassen : Wertung) : Folge :=
  if !angeordnet then .nichtGeregelt
  else if entschiedenNichtMehrNotwendig then .ausgeschlossen
  else Folge.wenn (Wertung.nicht voraussichtlichBedingtEntlassen)

/-- § 151 Abs 3 Satz 1: Wird nicht vorzeitig entlassen, ist die Notwendigkeit spätestens drei Monate vor dem Ende der Strafzeit zu prüfen. Rechtzeitig, wenn drei Monate nach
    der Prüfung das Ende noch nicht überschritten ist; war der letzte rechtzeitige Tag ein freier Tag (Vortag der Prüfung), offen.
@key p151/abs3/satz1 -/
def pruefungRechtzeitig (k : Fristkalender) (pruefung strafende : Datum) : Wertung :=
  if Datum.le (pruefung.plusMonate 3) strafende then .ja
  else if Regel.art5.frei k true (Datum.toTag pruefung - 1) && Datum.le ((Datum.ofTag (Datum.toTag pruefung - 1)).plusMonate 3) strafende then .offen
  else .nein

/-- § 151 Abs 3 Satz 2: Bei bedingter Entlassung ist zugleich auszusprechen, dass die Unterbringung nicht mehr notwendig ist.
@key p151/abs3/satz2 -/
def unterbringungNichtNotwendigAussprechen (unterbringungAngeordnet bedingtEntlassen : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (unterbringungAngeordnet && bedingtEntlassen))

/-- § 151 Abs 4 Satz 1: Die Überstellung ist so zeitig vorzunehmen, dass sich der Verurteilte am Ende der Strafzeit schon in der Anstalt befindet.
@key p151/abs4/satz1 -/
def ueberstellungZeitgerecht (ankunftInAnstalt strafende : Datum) : Bool := Datum.le ankunftInAnstalt strafende

/-- § 151 Abs 4 Satz 2: Die Überstellung kann bis zu zwei Wochen vor dem Ende der Strafzeit eingeleitet werden (früher nicht nach dieser Ermächtigung).
@key p151/abs4/satz2 -/
def einleitungDerUeberstellung (einleitung strafende : Datum) : Folge :=
  if Datum.toTag strafende ≤ Datum.toTag einleitung + 14 then .nichtAusgeschlossen else .ausgeschlossen

/-- § 151 Abs 4 Satz 3: Als Eigengeld, Hausgeld oder Rücklage gutgeschriebene Beträge sind mit dem Tag der Überstellung im Maßnahmenvollzug gutzuschreiben.
@key p151/abs4/satz3 -/
def geldGutschreiben (ueberstellt : Bool) : Folge := Folge.angeordnet (Wertung.ofBool ueberstellt)

/-- § 151 Abs 4 Satz 4: Noch nicht (ganz) vollzogene Ordnungsstrafen sind unbeschadet des § 116 Abs 6 in der Anstalt zu vollziehen.
@key p151/abs4/satz4 -/
def ordnungsstrafeInDerAnstaltVollziehen (ueberstellt ordnungsstrafeNichtVollzogen : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (ueberstellt && ordnungsstrafeNichtVollzogen))

/-! ## Grenzfälle -/

/-- § 151 Abs 1 und 2. -/
theorem stvgRueckfallEntlassungsregeln :
    besondereBedachtnahme true = .besteht ∧ besondereBedachtnahme false = .nichtGeregelt
      ∧ entlassungsregelnAusgeschlossen true false .nein = .besteht ∧ entlassungsregelnAusgeschlossen true false .ja = .ausgeschlossen
      ∧ entlassungsregelnAusgeschlossen true true .nein = .ausgeschlossen ∧ entlassungsregelnAusgeschlossen false false .nein = .nichtGeregelt
      ∧ entlassungsregelnAusgeschlossen true false .offen = .offen
      ∧ unterbringungNichtNotwendigAussprechen true true = .besteht ∧ unterbringungNichtNotwendigAussprechen true false = .nichtGeregelt
      ∧ unterbringungNichtNotwendigAussprechen false true = .nichtGeregelt := by decide

/-- § 151 Abs 3: Ende der Strafzeit 1. März 2027 (Montag); der 1. Dezember 2026 ist der letzte Tag. -/
theorem stvgRueckfallPruefungsfrist :
    pruefungRechtzeitig kalender2026 ⟨2026, 12, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ pruefungRechtzeitig kalender2026 ⟨2026, 12, 2⟩ ⟨2027, 3, 1⟩ = .nein
      ∧ pruefungRechtzeitig kalender2026 ⟨2026, 10, 31⟩ ⟨2027, 1, 31⟩ = .ja ∧ pruefungRechtzeitig kalender2026 ⟨2026, 11, 2⟩ ⟨2027, 2, 1⟩ = .offen
      ∧ pruefungRechtzeitig kalender2026 ⟨2026, 11, 3⟩ ⟨2027, 2, 1⟩ = .nein := by decide

/-- § 151 Abs 4. -/
theorem stvgRueckfallUeberstellung :
    ueberstellungZeitgerecht ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = true ∧ ueberstellungZeitgerecht ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = false
      ∧ einleitungDerUeberstellung ⟨2026, 12, 17⟩ ⟨2026, 12, 31⟩ = .nichtAusgeschlossen
      ∧ einleitungDerUeberstellung ⟨2026, 12, 16⟩ ⟨2026, 12, 31⟩ = .ausgeschlossen
      ∧ geldGutschreiben true = .besteht ∧ geldGutschreiben false = .nichtGeregelt
      ∧ ordnungsstrafeInDerAnstaltVollziehen true true = .besteht ∧ ordnungsstrafeInDerAnstaltVollziehen true false = .nichtGeregelt
      ∧ ordnungsstrafeInDerAnstaltVollziehen false true = .nichtGeregelt := by decide

/-- Offen nur, wenn genau der Vortag frei war (auch Karfreitag). -/
theorem stvgRueckfallFreierVortag :
    pruefungRechtzeitig kalender2026 ⟨2026, 11, 10⟩ ⟨2027, 2, 9⟩ = .nein
      ∧ pruefungRechtzeitig kalender2026 ⟨2026, 11, 2⟩ ⟨2027, 1, 31⟩ = .nein
      ∧ pruefungRechtzeitig kalender2026 ⟨2026, 11, 7⟩ ⟨2027, 2, 6⟩ = .nein
      ∧ pruefungRechtzeitig kalender2026 ⟨2026, 4, 4⟩ ⟨2026, 7, 3⟩ = .offen := by decide

end AustrianLawLean.StVG.Rueckfallstaeter
