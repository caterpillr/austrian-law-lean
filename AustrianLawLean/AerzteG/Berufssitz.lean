import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Berufssitz, Dienstort, Wohnsitz, Anstellung in Ordinationen (§§ 45 bis 47a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 45 (`NOR40258968`), § 46 (`NOR12142684`), § 47 (`NOR40258969`), § 47a (`NOR40279708`).

Zitate:
* **§ 45 Abs 3 ÄrzteG** (Auszug): „Der Arzt für Allgemeinmedizin, approbierte Arzt oder Facharzt darf nur zwei
  Berufssitze im Bundesgebiet haben.“
* **§ 45 Abs 4 ÄrzteG:** „Die freiberufliche Ausübung des ärztlichen Berufes ohne bestimmten Berufssitz (Wanderpraxis) ist
  verboten.“
* **§ 47a Abs 1 ÄrzteG** (Auszug): „in Ordinationsstätten einschließlich Lehrpraxen (§ 12) höchstens im Umfang eines
  einzigen Vollzeitäquivalents“ […] „Einem Vollzeitäquivalent entsprechen 40 Wochenstunden. Ein Vollzeitäquivalent
  berechtigt zur Anstellung von höchstens zwei Ärztinnen/Ärzten.“

## Rechtsprechung

* **OGH RS0111593** (4Ob305/98z): »Das Verbot der "Wanderpraxis" […] geht dahin, dass ein Arzt seinen Beruf freiberuflich
  nur ausüben kann, wenn er über einen Berufssitz verfügt und von diesem seinen Patientenkreis betreut. […] Dem Arzt ist
  es dabei unbenommen, Patienten […] auch in seiner Zweitordination […] zu behandeln. Für eine Anwendbarkeit des Verbots
  der Wanderpraxis bleibt in diesem Fall von vornherein kein Raum.«
* **OGH RS0131108** (4Ob184/16p): »Der sorglose Umgang eines Arztes mit geschützten Gesundheitsdaten seiner Patienten
  ist ein wichtiger Grund für die Auflösung eines Bestandvertrags über die Mitbenutzung einer Arztordination.«

## Annahmen

* Bruchteile von Vollzeitäquivalenten werden in Wochenstunden gerechnet: 40 Stunden je Vollzeitäquivalent. Ein
  Teil eines Vollzeitäquivalents berechtigt zur Anstellung so vieler Personen, dass je angefangenem Vollzeitäquivalent
  höchstens zwei angestellt sind (Lesart).
* In einer Gruppenpraxis ist die Obergrenze die Zahl der Gesellschafter-Vollzeitäquivalente, höchstens zwei; die
  Zahl der Personen höchstens zwei je Vollzeitäquivalent.

## Nicht modelliert

Die Planungsvorgaben der Regionalen Strukturpläne, die Primärversorgungsverträge und das Arbeitsrecht.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p45/abs2/satz2: Begriff des Berufssitzes`
* `@nicht-modelliert 10011138/p47/abs1/satz2: Begriffsverweisung für den Wohnsitz`
* `@nicht-modelliert 10011138/p47/abs3: Prüfung der Voraussetzungen durch die Ärztekammer vor der Eintragung`
* `@nicht-modelliert 10011138/p47a/abs3/satz2: Pflicht der Ordinationsinhaber zur persönlichen Berufsausübung, Maß nicht bestimmt`
* `@nicht-modelliert 10011138/p47a/abs3/satz3: freie Arztwahl und medizinische Letztverantwortung der Angestellten`
-/

-- Modultabelle: §§ 45 bis 47a ÄrzteG (Berufssitz, Wanderpraxis, Wohnsitzarzt, Anstellung in Ordinationen) | `aerzteg_hoechstens_zwei_berufssitze`, `aerzteg_wanderpraxis_verboten`, `aerzteg_ein_vollzeitaequivalent_in_der_ordination`

namespace AustrianLawLean.AerzteG.Berufssitz

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p45/abs1
    § 45 Abs 1: Das Recht der Berufsausübung im ganzen Bundesgebiet haben alle Ärztinnen außer den Fällen des § 34 letzter
    Satz und § 35. Für diese sagt die Stelle nichts. -/
def bundesweitBerechtigt (professorOhneKammerentscheidungOderStudienzweck : Bool) : Wertung :=
  if professorOhneKammerentscheidungOderStudienzweck then .offen else .ja

/-- Welche Stellen die Zahl der Berufssitze nicht mitzählt (§ 45 Abs 3 Satz 2). -/
inductive Ort where
  /-- Ordination oder Gruppenpraxis-Berufssitz. -/
  | ordination
  /-- Not-, Bereitschafts- oder Bereitstellungsdienst, Epidemieeinrichtung, Jugendhilfe, Arbeitsmedizin,
      Familienberatung oder vergleichbare Einrichtung. -/
  | besondereEinrichtung
  deriving DecidableEq, Repr

/-- Zählt der Ort als Berufssitz? -/
def zaehlt : Ort → Nat
  | .ordination => 1
  | .besondereEinrichtung => 0

/-- @key 10011138/p45/abs3/satz1, 10011138/p45/abs3/satz2
    § 45 Abs 3: Höchstens zwei Berufssitze; die Dienste und Einrichtungen des Satzes 2 zählen nicht. -/
def berufssitzeZulaessig (orte : List Ort) : Bool := (orte.map zaehlt).sum ≤ 2

/-- @key 10011138/p45/abs2/satz1, 10011138/p45/abs4
    § 45 Abs 2 und 4: Freiberuflich nur mit bestimmtem Berufssitz; ohne ist die Tätigkeit als Wanderpraxis verboten.
    Für Nicht-Freiberufliches sagt die Stelle nichts. -/
def wanderpraxis (freiberuflich berufssitzBestimmt : Bool) : Wertung :=
  if freiberuflich then Wertung.ofBool (!berufssitzBestimmt) else .offen

/-- @key 10011138/p46/t1
    § 46: Wer angestellt arbeitet, gibt bei der Anmeldung den Dienstort bekannt. -/
def dienstortAnzugeben (selbstaendigBerechtigt angestellt : Bool) : Wertung :=
  if selbstaendigBerechtigt && angestellt then .ja else .offen

/-- @key 10011138/p47/abs1/satz1, 10011138/p47/abs2
    § 47 Abs 1 und 2: Wer ausschließlich Tätigkeiten ohne Ordination und ohne Anstellung ausübt, gibt den Wohnsitz (ohne
    Inlandswohnsitz den Tätigkeitsort) bekannt; Ordinationsinhaber und Angestellte werden als solche eingetragen. -/
def wohnsitzarzt (ausschliesslichOhneOrdinationUndAnstellung niedergelassenOderAngestellt : Bool) : Bool :=
  ausschliesslichOhneOrdinationUndAnstellung && !niedergelassenOderAngestellt

/-- @key 10011138/p47a/abs1/satz1, 10011138/p47a/abs1/z1-2, 10011138/p47a/abs1/s1/satz1, 10011138/p47a/abs1/s1/satz2, 10011138/p47a/abs1/s1/satz3, 10011138/p47a/abs2
    § 47a Abs 1 und 2: Anstellung von Ärztinnen in Ordination oder Gruppenpraxis. `stunden`: Wochenstunden der
    Angestellten zusammen, `personen`: ihre Zahl, `gesellschafterVzae`: Gesellschafter-Vollzeitäquivalente (in
    Stunden, nur Gruppenpraxis). Eine Primärversorgungseinheit darf mehr, wenn sie die Planungsvorgaben einhält
    (sonst gilt die Grenze). -/
def anstellungZulaessig (gruppenpraxis : Bool) (gesellschafterStunden stunden personen : Nat)
    (primaerversorgungseinheit planungEingehalten : Bool) : Bool :=
  let grenze := if gruppenpraxis then Nat.min gesellschafterStunden 80 else 40
  (primaerversorgungseinheit && planungEingehalten) ||
    (stunden ≤ grenze && personen ≤ 2 * ((stunden + 39) / 40))

/-- @key 10011138/p47a/abs3/satz1
    § 47a Abs 3: Die Anstellung nur im Fachgebiet der Inhaberin oder der Gesellschafter. -/
def fachgebietPasst (imFachgebietDerInhaber : Bool) : Wertung :=
  if imFachgebietDerInhaber then .offen else .nein

/-- @key 10011138/p47a/abs4, 10011138/p47a/abs5
    § 47a Abs 4 und 5: Vertretung und Not- und Bereitschaftsdienste sind freiberuflich; die Vertretung nur, wenn Vertreter
    und Vertretene nicht überwiegend gleichzeitig tätig sind (sonst offen). -/
def freiberuflicheTaetigkeit (vertretung ueberwiegendGleichzeitig bereitschaftsOderBereitstellungsdienst : Bool) : Wertung :=
  if bereitschaftsOderBereitstellungsdienst then .ja
  else if vertretung && !ueberwiegendGleichzeitig then .ja
  else .offen

/-! ## Befunde -/

/-- Höchstens zwei Berufssitze; Bereitschaftsdienst und Arbeitsmedizin zählen nicht mit. -/
theorem aerzteg_hoechstens_zwei_berufssitze :
    berufssitzeZulaessig [.ordination, .ordination] = true ∧
    berufssitzeZulaessig [.ordination, .ordination, .ordination] = false ∧
    berufssitzeZulaessig [.ordination, .ordination, .besondereEinrichtung] = true ∧ berufssitzeZulaessig [] = true := by
  decide

/-- Ohne bestimmten Berufssitz ist freiberufliche Tätigkeit verboten. -/
theorem aerzteg_wanderpraxis_verboten :
    wanderpraxis true false = .ja ∧ wanderpraxis true true = .nein ∧ wanderpraxis false false = .offen := by
  decide

/-- In der Einzelordination höchstens 40 Wochenstunden und zwei Personen. -/
theorem aerzteg_ein_vollzeitaequivalent_in_der_ordination :
    anstellungZulaessig false 0 40 2 false false = true ∧ anstellungZulaessig false 0 41 2 false false = false ∧
    anstellungZulaessig false 0 40 3 false false = false ∧ anstellungZulaessig false 0 20 2 false false = true ∧
    anstellungZulaessig false 0 20 3 false false = false ∧ anstellungZulaessig true 120 80 4 false false = true ∧
    anstellungZulaessig true 120 81 4 false false = false ∧ anstellungZulaessig true 60 60 4 false false = true ∧
    anstellungZulaessig true 60 61 4 false false = false ∧ anstellungZulaessig false 0 100 9 true true = true ∧
    anstellungZulaessig false 0 100 9 true false = false ∧ anstellungZulaessig false 0 100 9 false true = false ∧
    anstellungZulaessig true 80 41 3 false false = true ∧ anstellungZulaessig true 80 40 3 false false = false := by
  decide

example :
    bundesweitBerechtigt false = .ja ∧ bundesweitBerechtigt true = .offen ∧
    dienstortAnzugeben true true = .ja ∧ dienstortAnzugeben true false = .offen ∧ dienstortAnzugeben false true = .offen ∧
    wohnsitzarzt true false = true ∧ wohnsitzarzt true true = false ∧ wohnsitzarzt false false = false ∧
    fachgebietPasst true = .offen ∧ fachgebietPasst false = .nein ∧
    freiberuflicheTaetigkeit false false true = .ja ∧ freiberuflicheTaetigkeit true false false = .ja ∧
    freiberuflicheTaetigkeit true true false = .offen ∧ freiberuflicheTaetigkeit false false false = .offen := by
  decide

end AustrianLawLean.AerzteG.Berufssitz
