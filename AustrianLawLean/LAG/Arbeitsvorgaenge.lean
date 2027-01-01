import AustrianLawLean.ASchG.Bildschirmarbeit
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Arbeitsvorgänge, Lärm, Bildschirm, Schutzausrüstung, Fachkenntnisse (§§ 232 bis 239 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 232 (`NOR40232851`), § 233 (`NOR40232852`), § 234 (`NOR40232853`), § 235 (`NOR40232854`), § 236 (`NOR40232855`), § 237 (`NOR40232856`), § 238 (`NOR40232857`), § 239 (`NOR40232858`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Nachweise der Fachkenntnisse, die davor erworben wurden, gelten weiter (§ 428 Abs 6 Satz 1); wofür davor keiner nötig war, waren sie bis 1. Juli 2022 nachzuweisen (§ 428 Abs 6 Satz 2).

Zitate:
* **§ 232 Abs 5:** „An Arbeitsplätzen mit erhöhter Unfallgefahr sowie an abgelegenen Arbeitsplätzen darf eine Arbeitnehmerin oder ein Arbeitnehmer nur allein beschäftigt werden, wenn eine wirksame Überwachung sichergestellt wird.“
* **§ 236 Abs 8:** „… die durchschnittlich ununterbrochen mehr als zwei Stunden oder durchschnittlich mehr als drei Stunden ihrer Tagesarbeitszeit ein Bildschirmgerät benutzen, …“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

Keine eigene.

## Vergleich mit anderen Gesetzen

§ 232 Abs 5 gleicht § 61 Abs 6 ASchG. § 236 Abs 8 Z 2 nennt dieselben Anlässe wie § 68 Abs 3 Z 2 ASchG; der Abstand der Untersuchungen steht dort in der Verordnung und ist hier offen. **Abweichend:** § 236 Abs 8 nennt die Schwellen zwei und drei Stunden selbst (§ 68 Abs 3 ASchG: „nicht unwesentlicher Teil“) und hat keine Ausnahme von der Unterbrechung für Fahrerstände. § 238 Abs 2 zählt Kran-, Arbeitskorb- und Seilbringungsnachweise auf und lässt eine Bescheinigung über fünf Jahre genügen; § 62 ASchG kennt weder das noch § 238 Abs 3.

## Nicht modelliert

* `@nicht-modelliert 20011524/p232/abs1-3: Gestaltungspflichten`
* `@nicht-modelliert 20011524/p232/abs4: ständige Arbeitsplätze im Freien, soweit erforderlich, und Witterungsschutz`
* `@nicht-modelliert 20011524/p233: Lasten ohne Grenzwerte im Gesetz`
* `@nicht-modelliert 20011524/p234: Lärm, Messung und Maßnahmen ohne Schwellenwerte im Gesetz`
* `@nicht-modelliert 20011524/p235: Erschütterungen und andere Einwirkungen „möglichst gering“`
* `@nicht-modelliert 20011524/p236/abs1: Begriffe`
* `@nicht-modelliert 20011524/p236/abs2-4: Gestaltung der Bildschirmarbeitsplätze, auch außerhalb der Arbeitsstätte`
* `@nicht-modelliert 20011524/p236/abs5: zulässige Abweichungen wie § 67 Abs 5 ASchG`
* `@nicht-modelliert 20011524/p236/abs6-7: Evaluierung und Software, wie § 68 Abs 1 und 2 ASchG`
* `@nicht-modelliert 20011524/p236/abs8/z3-4: augenärztliche Untersuchung und Sehhilfe nach Ergebnis`
* `@nicht-modelliert 20011524/p236/abs9-11: keine Mehrkosten, Anwendung auf tragbare Geräte und Sonderfälle`
* `@nicht-modelliert 20011524/p237/abs2: Begriff und Anforderungen an die Ausrüstung`
* `@nicht-modelliert 20011524/p237/abs3-6: Benutzungs-, Zweck-, Reinigungs- und Lagerungspflichten`
* `@nicht-modelliert 20011524/p237/abs8-11: Abstimmung, Bewertung der Ausrüstung und Beschaffenheit der Kleidung`
* `@nicht-modelliert 20011524/p238/abs4: Aussteller des Zeugnisses`
* `@nicht-modelliert 20011524/p238/abs5/satz1-2: Verweis auf die Sprengarbeitenverordnung und Meldung`
* `@nicht-modelliert 20011524/p238/abs6-7: Organisation und Aufsicht „wenn erforderlich“`
* `@nicht-modelliert 20011524/p238/abs8: gilt auch für den Arbeitgeber bei Gefahr für Beschäftigte`
* `@nicht-modelliert 20011524/p239: Verordnungsermächtigung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 232 bis 239 LAG (Arbeitsvorgänge, Alleinarbeit, Bildschirm, Schutzausrüstung, Fachkenntnisse) | `lag_alleinarbeit`, `lag_fuenf_jahre_bescheinigung`

namespace AustrianLawLean.LAG.Arbeitsvorgaenge

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 232 Abs 5: Darf jemand allein arbeiten? An Arbeitsplätzen mit erhöhter Unfallgefahr und an abgelegenen ohne wirksame Überwachung nein. Sonst steht der Absatz nicht entgegen, andere Vorschriften bleiben: offen.
    @key 20011524/p232/abs5 -/
def alleinarbeitErlaubt (erhoehteUnfallgefahr abgelegen wirksameUeberwachung : Bool) : Wertung :=
  if (erhoehteUnfallgefahr || abgelegen) && !wirksameUeberwachung then .nein else .offen

/-- § 236 Abs 8: Wer hat die Rechte bei Bildschirmarbeit? Durchschnittlich mehr als zwei Stunden ununterbrochen oder mehr als drei Stunden der Tagesarbeitszeit (in Minuten). Die Schwelle steht im Gesetz selbst, § 68 Abs 3 ASchG sagt nur „nicht unwesentlicher Teil“.
    @key 20011524/p236/abs8 -/
def bildschirmNutzer (minutenAmStueck minutenAmTag : Nat) : Bool := ASchG.Bildschirmarbeit.nichtUnwesentlich minutenAmStueck minutenAmTag

/-- § 236 Abs 8 Z 2: Besteht jetzt ein Anspruch auf die Augenuntersuchung? Vor Aufnahme der Tätigkeit und bei Sehbeschwerden durch die Bildschirmarbeit. Wann die regelmäßige fällig ist, sagt das Gesetz nicht: offen.
    @key 20011524/p236/abs8/z2 -/
def augenuntersuchung (nutzer : Bool) (a : ASchG.Bildschirmarbeit.Anlass) : Wertung :=
  if !nutzer then .nein else match a with
  | .vorAufnahme => .ja
  | .regelmaessig _ _ => .offen
  | .sehbeschwerden durchBildschirmarbeit => durchBildschirmarbeit

/-- § 236 Abs 8 Z 1: Muss die Bildschirmarbeit regelmäßig unterbrochen werden? Bei Nutzern ja, ohne die Ausnahme des § 68 Abs 6 Satz 2 ASchG für Fahrerstände und Anlagen an Bord.
    @key 20011524/p236/abs8/z1 -/
def unterbrechungPflicht (nutzer : Bool) : Wertung := if nutzer then .ja else .offen

/-- § 237 Abs 1: Muss der Betrieb Schutzausrüstung kostenlos stellen? Wenn ein ausreichender Schutz trotz anderer Maßnahmen nicht erreicht wird oder andere Maßnahmen nicht durchführbar sind. Reicht der Schutz auch ohne Ausrüstung, obwohl andere Maßnahmen nicht durchführbar sind, ist offen, ob die Ausrüstung „notwendig“ ist.
    @key 20011524/p237/abs1/satz1
    @key 20011524/p237/abs1/satz2 -/
def schutzausruestungKostenlos (ohneAusruestungAusreichendGeschuetzt andereMassnahmenDurchfuehrbar : Wertung) : Wertung :=
  match ohneAusruestungAusreichendGeschuetzt with
  | .nein => .ja
  | .offen => if andereMassnahmenDurchfuehrbar = .nein then .ja else .offen
  | .ja => if andereMassnahmenDurchfuehrbar = .ja then .nein else .offen

/-- § 237 Abs 12: Muss der Betrieb Arbeitskleidung auf eigene Kosten stellen und reinigen? Wenn die Tätigkeit zum Schutz eine bestimmte Kleidung verlangt oder Arbeitsstoffe sie gesundheitsgefährdend oder ekelerregend verschmutzen.
    @key 20011524/p237/abs12 -/
def arbeitskleidungVomBetrieb (bestimmteKleidungZumSchutz verschmutztDurchStoffe : Bool) : Wertung :=
  if bestimmteKleidungZumSchutz || verschmutztDurchStoffe then .ja else .offen

/-- Arbeiten, für die § 238 Abs 2 besondere Nachweise verlangt. -/
inductive Nachweisarbeit where
  /-- Z 1: Krane und Hubstapler, Gasrettung, Tauchen, Organisation von Arbeiten unter Hochspannung. -/
  | kranStaplerTauchenUsw
  /-- Z 1: Sprengarbeiten. -/
  | sprengen
  /-- Z 2: Heben von Arbeitskörben. -/
  | arbeitskorb
  /-- Z 3: Aufbau, Betrieb und Abbau von Seilbringungsanlagen. -/
  | seilbringung
  deriving DecidableEq, Repr

/-- § 238 Abs 2: Ist der Nachweis der Fachkenntnisse erbracht? Nachweis nach der Verordnung (bei Seilbringung: Ausbildung an einer forstlichen Ausbildungseinrichtung; bei Arbeitskörben: Kranführer mit Nachweis) oder eine Bescheinigung des Arbeitgebers über mindestens fünf Jahre einschlägige Verwendung, außer bei Sprengarbeiten.
    @key 20011524/p238/abs2/satz1
    @key 20011524/p238/abs2/z1
    @key 20011524/p238/abs2/z2
    @key 20011524/p238/abs2/z3
    @key 20011524/p238/abs2/s1 -/
def nachweisErbracht (a : Nachweisarbeit) (nachweis : Bool) (bescheinigteJahre : Nat) : Bool :=
  nachweis || (a != .sprengen && 5 ≤ bescheinigteJahre)

/-- § 238 Abs 1: Arbeiten mit besonderer Gefahr: Eignung, Nachweis und Berufserfahrung.
    @key 20011524/p238/abs1/satz1
    @key 20011524/p238/abs1/z1
    @key 20011524/p238/abs1/z2
    @key 20011524/p238/abs1/z3 -/
def besondereGefahrZulaessig (geeignet nachweis erfahrung : Bool) : Bool := geeignet && nachweis && erfahrung

/-- § 238 Abs 3: Arbeiten mit Gefahr wie Baumfällen, Jauchegruben, Erntemaschinen: Eignung, Kenntnisse und Berufserfahrung, ein förmlicher Nachweis ist nicht verlangt.
    @key 20011524/p238/abs3 -/
def gefaehrlicheArbeitZulaessig (geeignet kenntnisse erfahrung : Bool) : Bool := geeignet && kenntnisse && erfahrung

/-- § 238 Abs 5 Satz 3: Für Sprengarbeiten müssen Beschäftigte zusätzlich verlässlich sein.
    @key 20011524/p238/abs5/satz3 -/
def sprengarbeitZulaessig (nachweis verlaesslich : Bool) (bescheinigteJahre : Nat) : Bool :=
  nachweisErbracht .sprengen nachweis bescheinigteJahre && verlaesslich

/-! ## Sätze -/

/-- Befund (§ 232 Abs 5): Abgelegen oder gefährlich: allein nur mit Überwachung. -/
theorem lag_alleinarbeit :
    alleinarbeitErlaubt false true false = .nein ∧ alleinarbeitErlaubt true false false = .nein ∧
    alleinarbeitErlaubt false true true = .offen ∧ alleinarbeitErlaubt true true true = .offen ∧ alleinarbeitErlaubt false false false = .offen := by decide

/-- Befund (§ 238 Abs 2): Fünf bescheinigte Jahre ersetzen den Nachweis, bei Sprengarbeiten nicht. -/
theorem lag_fuenf_jahre_bescheinigung :
    nachweisErbracht .kranStaplerTauchenUsw false 5 = true ∧ nachweisErbracht .kranStaplerTauchenUsw false 4 = false ∧
    nachweisErbracht .seilbringung false 5 = true ∧ nachweisErbracht .arbeitskorb false 5 = true ∧
    nachweisErbracht .sprengen false 40 = false ∧ nachweisErbracht .sprengen true 0 = true := by decide

/-- Befund: Bildschirm ab mehr als zwei Stunden am Stück oder drei am Tag. -/
theorem lag_bildschirm_schwelle :
    bildschirmNutzer 120 180 = false ∧ bildschirmNutzer 121 121 = true ∧ bildschirmNutzer 60 181 = true ∧
    augenuntersuchung true .vorAufnahme = .ja ∧ augenuntersuchung false .vorAufnahme = .nein ∧
    augenuntersuchung true (.sehbeschwerden .ja) = .ja ∧ augenuntersuchung true (.regelmaessig ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩) = .offen ∧
    unterbrechungPflicht true = .ja ∧ unterbrechungPflicht false = .offen := by decide

/-- Befund: Ausrüstung, Kleidung, Eignung und Sprengen. -/
theorem lag_ausruestung_beispiele :
    schutzausruestungKostenlos .nein .ja = .ja ∧ schutzausruestungKostenlos .ja .nein = .offen ∧ schutzausruestungKostenlos .offen .nein = .ja ∧
    schutzausruestungKostenlos .ja .ja = .nein ∧ schutzausruestungKostenlos .offen .ja = .offen ∧
    arbeitskleidungVomBetrieb true false = .ja ∧ arbeitskleidungVomBetrieb false true = .ja ∧ arbeitskleidungVomBetrieb false false = .offen ∧
    besondereGefahrZulaessig true true true = true ∧ besondereGefahrZulaessig false true true = false ∧
    besondereGefahrZulaessig true false true = false ∧ besondereGefahrZulaessig true true false = false ∧
    gefaehrlicheArbeitZulaessig true true true = true ∧ gefaehrlicheArbeitZulaessig false true true = false ∧
    gefaehrlicheArbeitZulaessig true false true = false ∧ gefaehrlicheArbeitZulaessig true true false = false ∧
    sprengarbeitZulaessig true true 0 = true ∧ sprengarbeitZulaessig true false 40 = false ∧ sprengarbeitZulaessig false true 40 = false := by decide

end AustrianLawLean.LAG.Arbeitsvorgaenge
