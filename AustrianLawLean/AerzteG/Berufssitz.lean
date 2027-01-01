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

* **OGH RS0131108** (10ObS109/16a, 10ObS21/24x, 10ObS54/24z): »Der Kostenersatzanspruch für die Leistung eines Wahlarztes
  ist auch daran gebunden, dass dieser nach dem ÄrzteG zulässigerweise als Wahlarzt tätig sein kann.« (Zu § 45 Abs 4; die
  Kostenerstattung ist nicht Gegenstand dieses Moduls.)
* **VwGH Ro 2024/11/0015** (`ECLI:AT:VWGH:2026:RO2024110015.J01`): »Bei ärztlichen Tätigkeiten, die weder eine
  Ordinationsstätte erfordern noch in einem Angestelltenverhältnis ausgeübt werden, handelt es sich um wohnsitzärztliche
  Tätigkeiten iSd. § 47 Abs. 1 ÄrzteG 1998; werden wohnsitzärztliche Tätigkeiten von einem niedergelassenen oder
  angestellten Arzt ausgeübt, ist dieser gemäß § 47 Abs. 2 ÄrzteG 1998 als solcher, und nicht als Wohnsitzarzt in die
  Ärzteliste einzutragen«. Passt zu `wohnsitzarzt` und `wanderpraxis`.
* Zu § 47a im RIS nichts verzeichnet („ÄrzteG 1998 §47a“, OGH und VwGH, Rechtssätze).

## Annahmen

* Vollzeitäquivalente werden in Wochenstunden gerechnet: 40 Stunden je Vollzeitäquivalent.
* Die Zahl der Personen hängt an den zulässigen, nicht an den genutzten Vollzeitäquivalenten („berechtigt zur
  Anstellung von höchstens zwei“): In der Einzelordination sind zwei mit zusammen 20 Stunden erlaubt.
* Hat eine Gruppenpraxis Gesellschafter-Vollzeitäquivalente mit Bruchteil (etwa 60 Stunden), sagt das Gesetz nicht, wie viele
  Personen der Bruchteil trägt. Sicher sind zwei je vollem Vollzeitäquivalent (mindestens eine), ausgeschlossen mehr als
  der aufgerundete Anteil; dazwischen offen.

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
    `keineOrdinationNoetig`: nur Tätigkeiten, die weder Ordination noch Anstellung erfordern, wie Vertretungen, Not- und
    Bereitschaftsdienste oder Aktengutachten; die sind ohne Berufssitz erlaubt (§ 47 Abs 1, § 47a Abs 4 und 5). Für
    Nicht-Freiberufliches sagt die Stelle nichts. -/
def wanderpraxis (freiberuflich berufssitzBestimmt keineOrdinationNoetig : Bool) : Wertung :=
  if freiberuflich then Wertung.ofBool (!berufssitzBestimmt && !keineOrdinationNoetig) else .offen

/-- @key 10011138/p46/t1
    § 46: Wer angestellt arbeitet, gibt bei der Anmeldung den Dienstort bekannt. -/
def dienstortAnzugeben (selbstaendigBerechtigt angestellt : Bool) : Wertung :=
  if selbstaendigBerechtigt && angestellt then .ja else .offen

/-- @key 10011138/p47/abs1/satz1, 10011138/p47/abs2
    § 47 Abs 1 und 2: Wer ausschließlich Tätigkeiten ohne Ordination und ohne Anstellung ausübt, gibt den Wohnsitz (ohne
    Inlandswohnsitz den Tätigkeitsort) bekannt; Ordinationsinhaber und Angestellte werden als solche eingetragen. -/
def wohnsitzarzt (ausschliesslichOhneOrdinationUndAnstellung niedergelassenOderAngestellt : Bool) : Bool :=
  ausschliesslichOhneOrdinationUndAnstellung && !niedergelassenOderAngestellt

/-- @key 10011138/p47a/abs1/satz1, 10011138/p47a/abs1/z1-2, 10011138/p47a/abs1/s1/satz1, 10011138/p47a/abs1/s1/satz2, 10011138/p47a/abs1/s1/satz3, 10011138/p47a/abs2, 10011138/p47a/abs3/satz1
    § 47a Abs 1 bis 3: Anstellung von Ärztinnen in Ordination oder Gruppenpraxis. `stunden`: Wochenstunden der
    Angestellten zusammen, `personen`: ihre Zahl, `gesellschafterStunden`: Gesellschafter-Vollzeitäquivalente (in
    Stunden, nur Gruppenpraxis). Eine Primärversorgungseinheit darf mehr, wenn sie die Planungsvorgaben einhält
    (sonst gilt die Grenze). Angestellt werden darf nur im Fachgebiet der Inhaberin oder der Gesellschafter (Abs 3). -/
def anstellungZulaessig (gruppenpraxis : Bool) (gesellschafterStunden stunden personen : Nat)
    (primaerversorgungseinheit planungEingehalten imFachgebiet : Bool) : Wertung :=
  let grenze := if gruppenpraxis then Nat.min gesellschafterStunden 80 else 40
  if !imFachgebiet then .nein
  else if primaerversorgungseinheit && planungEingehalten then .ja
  else if grenze < stunden || (2 * grenze + 39) / 40 < personen then .nein
  else if personen ≤ Nat.max 1 (2 * (grenze / 40)) then .ja
  else .offen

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

/-- Ohne bestimmten Berufssitz ist freiberufliche Tätigkeit verboten, außer sie erfordert keine Ordination. -/
theorem aerzteg_wanderpraxis_verboten :
    wanderpraxis true false false = .ja ∧ wanderpraxis true true false = .nein ∧ wanderpraxis true false true = .nein ∧
    wanderpraxis false false false = .offen := by
  decide

/-- In der Einzelordination höchstens 40 Wochenstunden und zwei Personen, in der Gruppenpraxis höchstens 80 und vier; bei
    Bruchteilen ist die Zahl der Personen zum Teil offen. -/
theorem aerzteg_ein_vollzeitaequivalent_in_der_ordination :
    anstellungZulaessig false 0 40 2 false false true = .ja ∧ anstellungZulaessig false 0 41 2 false false true = .nein ∧
    anstellungZulaessig false 0 40 3 false false true = .nein ∧ anstellungZulaessig false 0 20 2 false false true = .ja ∧
    anstellungZulaessig false 0 20 3 false false true = .nein ∧ anstellungZulaessig false 0 40 2 false false false = .nein ∧
    anstellungZulaessig true 120 80 4 false false true = .ja ∧ anstellungZulaessig true 120 81 4 false false true = .nein ∧
    anstellungZulaessig true 120 80 5 false false true = .nein ∧ anstellungZulaessig true 80 40 4 false false true = .ja ∧
    anstellungZulaessig true 60 60 2 false false true = .ja ∧ anstellungZulaessig true 60 60 3 false false true = .offen ∧
    anstellungZulaessig true 60 60 4 false false true = .nein ∧ anstellungZulaessig true 60 61 2 false false true = .nein ∧
    anstellungZulaessig true 20 20 1 false false true = .ja ∧ anstellungZulaessig true 20 20 2 false false true = .nein ∧
    anstellungZulaessig true 21 20 2 false false true = .offen ∧ anstellungZulaessig true 39 39 2 false false true = .offen ∧
    anstellungZulaessig false 0 100 9 true true true = .ja ∧ anstellungZulaessig false 0 100 9 true true false = .nein ∧
    anstellungZulaessig false 0 100 9 true false true = .nein ∧
    anstellungZulaessig false 0 100 9 false true true = .nein := by
  decide

example :
    bundesweitBerechtigt false = .ja ∧ bundesweitBerechtigt true = .offen ∧
    dienstortAnzugeben true true = .ja ∧ dienstortAnzugeben true false = .offen ∧ dienstortAnzugeben false true = .offen ∧
    wohnsitzarzt true false = true ∧ wohnsitzarzt true true = false ∧ wohnsitzarzt false false = false ∧
    freiberuflicheTaetigkeit false false true = .ja ∧ freiberuflicheTaetigkeit true false false = .ja ∧
    freiberuflicheTaetigkeit true true false = .offen ∧ freiberuflicheTaetigkeit false false false = .offen := by
  decide

end AustrianLawLean.AerzteG.Berufssitz
