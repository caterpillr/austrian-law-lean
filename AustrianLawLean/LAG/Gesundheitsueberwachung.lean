import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Eignungs- und Folgeuntersuchungen (§§ 240 und 241 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 240 (`NOR40232859`), § 241 (`NOR40232860`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Welche Abstände die Folgeuntersuchungen haben, regelt die Verordnung (§ 241 Z 2); hier ist „regelmäßig durchgeführt“ Eingabe.

Zitate:
* **§ 240 Abs 2:** „Abs. 1 gilt weiters für Tätigkeiten, bei denen häufiger und länger andauernd Atemschutzgeräte (Filter- oder Behältergeräte) getragen werden müssen, für Tätigkeiten unter Einwirkung von den Organismus besonders belastender Hitze sowie für Tätigkeiten mit gesundheitsgefährdender Lärmeinwirkung hinsichtlich der Hörfähigkeit.“
* **§ 240 Abs 12 Satz 2:** „Wird bei einer Untersuchung die gesundheitliche Nichteignung festgestellt, so darf die Arbeitnehmerin bzw. der Arbeitnehmer mit dieser Tätigkeit nicht mehr beschäftigt werden.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

Keine eigene.

## Vergleich mit anderen Gesetzen

§ 240 gleicht §§ 49 und 50 ASchG zum größten Teil. **Abweichend:** § 240 Abs 2 nennt Lärm mit (ASchG in § 50), den Gasrettungsdienst des § 49 Abs 2 ASchG aber nicht; die Nichteignung wirkt ohne Bescheid (ASchG § 54 Abs 2: mit Bescheid); eine Vorschreibung im Einzelfall wie § 49 Abs 3 ASchG gibt es nicht.

## Nicht modelliert

* `@nicht-modelliert 20011524/p240/abs3: besondere Untersuchung auf eigenen Wunsch, Ermöglichung`
* `@nicht-modelliert 20011524/p240/abs5-9: Kostenersatz zwischen Unfallversicherung und Ärzten, Vertrag und Auskünfte`
* `@nicht-modelliert 20011524/p240/abs10-11: Anforderungen an die untersuchenden Ärzte und ihr Vorgehen`
* `@nicht-modelliert 20011524/p240/abs12/satz1: Empfänger von Befund und Beurteilung; dem Betrieb nur „geeignet“ oder „nicht geeignet“`
* `@nicht-modelliert 20011524/p240/abs13-15: Überprüfung, Anregung, Zugang und Freistellung unter Entgeltfortzahlung`
* `@nicht-modelliert 20011524/p240/abs16-19: Aufzeichnungen und Aufbewahrung beim Betrieb bis zum Ausscheiden, dann 40 Jahre bei der Unfallversicherung`
* `@nicht-modelliert 20011524/p240/abs20/satz1-3: elektronische Übermittlung und Verschlüsselung`
* `@nicht-modelliert 20011524/p240/abs20/satz5: Verlängerung im Einzelfall`
* `@nicht-modelliert 20011524/p241: Verordnungsermächtigung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 240, 241 LAG (Eignungs- und Folgeuntersuchungen) | `lag_untersuchung_taetigkeiten`, `lag_nichteignung_verbot`

namespace AustrianLawLean.LAG.Gesundheitsueberwachung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tätigkeiten, für die § 240 Abs 1 und 2 Untersuchungen verlangt. -/
inductive Taetigkeit where
  /-- Abs 1: Gefahr einer Berufskrankheit und prophylaktische Bedeutung einer Untersuchung. -/
  | berufskrankheitMitProphylaxe
  /-- Abs 2: häufiges und längeres Tragen von Atemschutzgeräten. -/
  | atemschutz
  /-- Abs 2: den Organismus besonders belastende Hitze. -/
  | hitze
  /-- Abs 2: gesundheitsgefährdender Lärm (Hörfähigkeit). -/
  | laerm
  /-- Nicht genannt, etwa Gasrettungsdienst (§ 49 Abs 2 ASchG nennt ihn). -/
  | andere
  deriving DecidableEq, Repr

/-- § 240 Abs 1 und 2: Ist vor der Aufnahme eine Untersuchung und bei Fortdauer eine Folgeuntersuchung verlangt? Für nicht genannte Tätigkeiten offen (Verordnung, Abs 1).
    @key 20011524/p240/abs1/satz1
    @key 20011524/p240/abs1/z1
    @key 20011524/p240/abs1/z2
    @key 20011524/p240/abs2 -/
def untersuchungPflicht : Taetigkeit → Wertung
  | .berufskrankheitMitProphylaxe | .atemschutz | .hitze | .laerm => .ja
  | .andere => .offen

/-- § 240 Abs 1 und 12 Satz 2 und 3: Ist bei einer Tätigkeit nach Abs 1 oder 2 die Beschäftigung nach diesen Absätzen zulässig? Nur mit Eignungsuntersuchung vor der Aufnahme, bei Fortdauer mit den Folgeuntersuchungen und ohne festgestellte Nichteignung, solange eine Folgeuntersuchung sie nicht aufhebt.
    @key 20011524/p240/abs12/satz2
    @key 20011524/p240/abs12/satz3 -/
def beschaeftigungZulaessig (eignungVorAufnahme fortdauer folgeuntersuchungenRegelmaessig nichteignungFestgestellt eignungSpaeterWiederFestgestellt : Bool) : Bool :=
  eignungVorAufnahme && (!fortdauer || folgeuntersuchungenRegelmaessig) && (!nichteignungFestgestellt || eignungSpaeterWiederFestgestellt)

/-- Wer die Untersuchung bezahlt. -/
inductive Kostentraeger where
  | betrieb
  | versicherungstraeger
  deriving DecidableEq, Repr

/-- § 240 Abs 4 Satz 1 und 2: Kosten der Untersuchungen nach Abs 1 bis 3: der Betrieb; nur bei der besonderen Untersuchung auf Wunsch (Abs 3) nicht, wenn sie auf Kosten eines Versicherungsträgers erfolgt.
    @key 20011524/p240/abs4/satz1
    @key 20011524/p240/abs4/satz2 -/
def zahlt (untersuchungNachAbs3 aufKostenEinesVersicherungstraegers : Bool) : Kostentraeger :=
  if untersuchungNachAbs3 && aufKostenEinesVersicherungstraegers then .versicherungstraeger else .betrieb

/-- § 240 Abs 4 Satz 3 und 4: Hat der Betrieb gegen die Unfallversicherung Anspruch auf Kostenersatz? Nur bei Gefahr einer Berufskrankheit. Dann für schon Beschäftigte und auch für die Eignungsuntersuchung unmittelbar vor Aufnahme einer Tätigkeit, die die Versicherungspflicht erst auslöst.
    @key 20011524/p240/abs4/satz3
    @key 20011524/p240/abs4/satz4 -/
def kostenersatzUV (berufskrankheitsGefahr schonBeschaeftigt unmittelbarVorAufnahme : Bool) : Bool :=
  berufskrankheitsGefahr && (schonBeschaeftigt || unmittelbarVorAufnahme)

/-- § 240 Abs 20 Satz 4 und 5: Bis wann bewahrt die Inspektion den elektronischen Befund auf, bevor sie ihn löscht: zehn Jahre ab Übermittlung, gelöscht mit Ablauf dieses Kalenderjahres. Im Einzelfall kann verlängert werden.
    @key 20011524/p240/abs20/satz4 -/
def befundLoeschung (uebermittelt : Datum) : Datum := ⟨uebermittelt.jahr + 10, 12, 31⟩

/-! ## Sätze -/

/-- Befund (§ 240 Abs 2): Lärm zählt mit; der Gasrettungsdienst ist nicht genannt. -/
theorem lag_untersuchung_taetigkeiten :
    untersuchungPflicht .berufskrankheitMitProphylaxe = .ja ∧ untersuchungPflicht .atemschutz = .ja ∧
    untersuchungPflicht .hitze = .ja ∧ untersuchungPflicht .laerm = .ja ∧ untersuchungPflicht .andere = .offen := by decide

/-- Befund (§ 240 Abs 12): Nach festgestellter Nichteignung nicht mehr, bis die Folgeuntersuchung sie wieder bejaht. -/
theorem lag_nichteignung_verbot :
    beschaeftigungZulaessig true false false false false = true ∧ beschaeftigungZulaessig false false false false false = false ∧
    beschaeftigungZulaessig true true false false false = false ∧ beschaeftigungZulaessig true true true false false = true ∧
    beschaeftigungZulaessig true true true true false = false ∧ beschaeftigungZulaessig true true true true true = true := by decide

/-- Befund: Kosten und Ersatz. -/
theorem lag_untersuchungskosten :
    zahlt false false = .betrieb ∧ zahlt false true = .betrieb ∧ zahlt true false = .betrieb ∧ zahlt true true = .versicherungstraeger ∧
    kostenersatzUV true true false = true ∧ kostenersatzUV true false true = true ∧ kostenersatzUV true false false = false ∧
    kostenersatzUV false true true = false ∧
    befundLoeschung ⟨2027, 3, 1⟩ = ⟨2037, 12, 31⟩ := by decide

end AustrianLawLean.LAG.Gesundheitsueberwachung
