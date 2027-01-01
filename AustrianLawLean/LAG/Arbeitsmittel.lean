import AustrianLawLean.ASchG.ArbeitsmittelPruefung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Arbeitsmittel (§§ 217 bis 222 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 217 (`NOR40232836`), § 218 (`NOR40232837`), § 219 (`NOR40232838`), § 220 (`NOR40232839`), § 221 (`NOR40232840`), § 222 (`NOR40232841`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 220 Abs 8:** „Werden bei einer wiederkehrenden Prüfung Mängel des Arbeitsmittels festgestellt, darf das Arbeitsmittel abweichend von Abs. 7 auch vor Mängelbehebung wieder benutzt werden, wenn 1. die Person, die die Prüfung durchgeführt hat, im Prüfbefund schriftlich festhält, … und 2. die betroffenen Arbeitnehmerinnen und Arbeitnehmer über die Mängel des Arbeitsmittels informiert wurden.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

Keine eigene.

## Vergleich mit anderen Gesetzen

§ 220 Abs 1 bis 8 gleicht § 37 ASchG (`ASchG.ArbeitsmittelPruefung`, Abs 7 und 8 dort `benutzbar`).

## Nicht modelliert

* `@nicht-modelliert 20011524/p217/abs1-4: Begriffe und allgemeine Sorgepflicht`
* `@nicht-modelliert 20011524/p217/abs6: Eignungs- und Rechtskonformität als Beschaffenheitspflicht`
* `@nicht-modelliert 20011524/p217/abs8-9: Auswahl nach Stand der Technik und Gefahrenminderung`
* `@nicht-modelliert 20011524/p218: Anforderungen an die Aufstellung ohne Zahl`
* `@nicht-modelliert 20011524/p219/abs1/satz1: Einleitung der Grundsätze`
* `@nicht-modelliert 20011524/p219/abs1/z1-4: Benutzung nach Herstellerangaben und mit Schutzvorrichtungen, Pflichten`
* `@nicht-modelliert 20011524/p219/abs3: Vorkehrungen, dass Beschäftigte prüfen und melden`
* `@nicht-modelliert 20011524/p219/abs5/satz3: „erforderlichenfalls“ weitere Maßnahmen`
* `@nicht-modelliert 20011524/p220/abs1-5: Prüfarten, Prüfpflicht und Prüfplan, wortgleich § 37 Abs 1 bis 5 ASchG (`ASchG.ArbeitsmittelPruefung`)`
* `@nicht-modelliert 20011524/p220/abs6: Aufzeichnungen aufheben bis zum Ausscheiden, Pflicht ohne Frist`
* `@nicht-modelliert 20011524/p221: Wartung und Wartungsbuch`
* `@nicht-modelliert 20011524/p222: Verordnungsermächtigung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 217 bis 222 LAG (Arbeitsmittel und ihre Prüfung) | `lag_pruefmaengel`

namespace AustrianLawLean.LAG.Arbeitsmittel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 217 Abs 5 Z 1: Darf jemand ein gefährliches Arbeitsmittel benutzen? Ohne eigenen Auftrag nein. Mit Auftrag steht Z 1 nicht entgegen, andere Vorschriften (Unterweisung, Zustand) bleiben: offen.
    @key 20011524/p217/abs5/satz1
    @key 20011524/p217/abs5/z1 -/
def gefaehrlichesMittelBenutzen (gefaehrlich beauftragt : Bool) : Wertung := if gefaehrlich && !beauftragt then .nein else .offen

/-- § 217 Abs 5 Z 2: Wer darf instandsetzen, umbauen, reinigen und warten? Nur eigens befugte und speziell unterwiesene Personen.
    @key 20011524/p217/abs5/z2 -/
def instandsetzenDurch (befugt speziellUnterwiesen : Bool) : Bool := befugt && speziellUnterwiesen

/-- § 217 Abs 7 und § 237 Abs 7: Darf der Betrieb annehmen, dass ein gekennzeichneter Gegenstand den Anforderungen entspricht? Wenn er nach den Rechtsvorschriften gekennzeichnet ist und keine anderen Erkenntnisse vorliegen.
    @key 20011524/p217/abs7
    @key 20011524/p237/abs7 -/
def vermutungAusKennzeichnung (gekennzeichnet andereErkenntnisse : Bool) : Bool := gekennzeichnet && !andereErkenntnisse

/-- § 219 Abs 1 Z 5: Darf das Arbeitsmittel benutzt werden? Nicht bei sicherheitsrelevanten Beschädigungen oder nicht funktionierenden Schutzvorrichtungen.
    @key 20011524/p219/abs1/z5 -/
def trotzZustandBenutzbar (beschaedigungSicherheitsrelevant schutzFunktioniert : Bool) : Bool := !beschaedigungSicherheitsrelevant && schutzFunktioniert

/-- § 219 Abs 2: Benutzung eines über das Vorgesehene hinaus veränderten Arbeitsmittels: nur mit Gefahrenanalyse und Maßnahmen.
    @key 20011524/p219/abs2 -/
def veraenderteBenutzung (gefahrenanalyse massnahmenGetroffen : Bool) : Bool := gefahrenanalyse && massnahmenGetroffen

/-- § 219 Abs 4: Vom Hersteller nicht vorgesehene Kombination: verträglich, analysiert und auf den Bereich der Analyse beschränkt, samt den nötigen zusätzlichen Maßnahmen (`beschraenkt`). Fehlt etwas: nein. Sonst steht Abs 4 nicht entgegen: offen.
    @key 20011524/p219/abs4 -/
def kombinierteBenutzung (herstellerVorgesehen vertraeglich analysiert beschraenkt : Bool) : Wertung :=
  if !herstellerVorgesehen && !(vertraeglich && analysiert && beschraenkt) then .nein else .offen

/-- § 219 Abs 5: Ist ein außer Betrieb genommenes Arbeitsmittel in Ordnung? Entweder mit den Schutzvorrichtungen versehen oder demontiert, unzugänglich oder funktionsunfähig.
    @key 20011524/p219/abs5/satz1
    @key 20011524/p219/abs5/satz2 -/
def ausserBetriebOk (mitSchutzvorrichtungen demontiertOderUnbrauchbar : Bool) : Bool := mitSchutzvorrichtungen || demontiertOderUnbrauchbar

/-- § 220 Abs 7 und 8: Darf das prüfpflichtige Gerät benutzt werden? Wie § 37 Abs 7 und 8 ASchG (`ASchG.ArbeitsmittelPruefung.benutzbar`).
    @key 20011524/p220/abs7
    @key 20011524/p220/abs8 -/
def pruefungBenutzbar (b : ASchG.ArbeitsmittelPruefung.Befund) : Bool := ASchG.ArbeitsmittelPruefung.benutzbar b

/-! ## Sätze -/

/-- Befund (§ 220 Abs 8): Mit Mängeln nach der wiederkehrenden Prüfung nur, wenn der Prüfer es schriftlich festhält und die Betroffenen informiert sind. -/
theorem lag_pruefmaengel :
    pruefungBenutzbar (.maengel true true true) = true ∧ pruefungBenutzbar (.maengel false true true) = false ∧
    pruefungBenutzbar (.maengel true false true) = false ∧ pruefungBenutzbar (.maengel true true false) = false ∧
    pruefungBenutzbar .nichtGeprueft = false := by decide

/-- Befund: Beauftragung, Wartung, Zustand, Veränderung und Kombination. -/
theorem lag_arbeitsmittel_beispiele :
    gefaehrlichesMittelBenutzen true false = .nein ∧ gefaehrlichesMittelBenutzen true true = .offen ∧ gefaehrlichesMittelBenutzen false false = .offen ∧
    instandsetzenDurch true false = false ∧ instandsetzenDurch false true = false ∧ instandsetzenDurch true true = true ∧
    vermutungAusKennzeichnung true false = true ∧ vermutungAusKennzeichnung true true = false ∧ vermutungAusKennzeichnung false false = false ∧
    trotzZustandBenutzbar false true = true ∧ trotzZustandBenutzbar true true = false ∧ trotzZustandBenutzbar false false = false ∧
    veraenderteBenutzung true true = true ∧ veraenderteBenutzung true false = false ∧ veraenderteBenutzung false true = false ∧
    kombinierteBenutzung false true true true = .offen ∧ kombinierteBenutzung false false true true = .nein ∧ kombinierteBenutzung false true false true = .nein ∧
    kombinierteBenutzung false true true false = .nein ∧ kombinierteBenutzung true false false false = .offen ∧
    ausserBetriebOk true false = true ∧ ausserBetriebOk false true = true ∧ ausserBetriebOk false false = false := by decide

end AustrianLawLean.LAG.Arbeitsmittel
