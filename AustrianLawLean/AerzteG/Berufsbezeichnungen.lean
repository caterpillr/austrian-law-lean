import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Amtsärzte, Demonstrationen, Berufsbezeichnungen (§§ 41 bis 44, 262)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 41 (`NOR40279707`), § 42 (`NOR40022857`), § 43 (`NOR40258967`), § 44 (`NOR40243890`); § 262 (`NOR40279720`), die Bezeichnung „Fachärztin für Allgemeinmedizin und Familienmedizin“. § 41
Abs 8 gilt in der Fassung des BGBl. I Nr. 65/2026 seit dem Tag nach der Kundmachung (§ 254c Abs 2), § 262 Abs 1, 2, 4
bis 6 seit 1. Jänner 2025 (§ 263 Abs 2), Abs 3 seit 1. Juni 2026 (§ 263 Abs 3).

Zitate:
* **§ 41 Abs 4:** „Dieses Bundesgesetz ist auf Amtsärzte hinsichtlich ihrer amtsärztlichen Tätigkeit nicht anzuwenden.
  Dies gilt nicht für Polizeiärzte in Ausübung kurativer Tätigkeiten für die Dienstbehörde.“
* **§ 42 Abs 2:** „Die Tätigkeit gemäß Abs. 1 darf sich längstens über sechs Monate erstrecken. Eine Verlängerung ist
  nicht zulässig.“
* **§ 43 Abs 3:** „Jede Bezeichnung oder Titelführung im allgemeinen Verkehr, die geeignet ist, die Berechtigung zur
  Ausübung des ärztlichen Berufes oder einzelner Zweige dieses Berufes vorzutäuschen, ist verboten.“
* **§ 262 Abs 2** (Auszug): „zumindest 24 Monaten in Vollzeitbeschäftigung (zumindest 30 Stunden pro Woche)“ […]
  „Davon sind zumindest sechs Monate innerhalb der letzten zwei Jahre vor Antragstellung nachzuweisen.“

## Rechtsprechung

OGH (Rechtssätze): zu §§ 41, 42, 44 unter „ÄrzteG §N“ nichts; zu § 43 nur zur Bettenabteilung (RS0120826, 4Ob54/06d:
Krankenabteilung ist die bettenführende, sanitätsbehördlich bewilligte und in der Anstaltsordnung angeführte
Organisationseinheit einer Krankenanstalt).

## Annahmen

* „Zwei Jahre vor Antragstellung“: die Monate in diesem Fenster werden als Zahl eingegeben.
* Die Vollzeitäquivalente bei Teilzeit („entsprechend länger“) rechnet der Aufrufer in Vollzeitmonate um.

## Nicht modelliert

Die Bewilligung ausländischer Titel im Einzelnen, Amtstitel und die Verordnungen zu den Bezeichnungen.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p41/abs1: Begriff der Amtsärzte`
* `@nicht-modelliert 10011138/p41/abs2: Begriff der Polizeiärzte`
* `@nicht-modelliert 10011138/p41/abs3: Begriff der Militärärzte`
* `@nicht-modelliert 10011138/p41/abs6: Mitteilung der Amtsärzte an die Ärztekammer durch die Dienstbehörde`
* `@nicht-modelliert 10011138/p262/abs4: Verordnungsermächtigung`
* `@nicht-modelliert 10011138/p262/abs5: Zuständigkeit der Ärztekammer im Verfahren nach § 27`
-/

-- Modultabelle: §§ 41 bis 44, 262 ÄrzteG (Amtsärzte, Demonstration, Berufsbezeichnungen, Primararzt, neue Bezeichnung) | `aerzteg_demonstration_hoechstens_sechs_monate`, `aerzteg_primararzt_leitung`, `aerzteg_facharzt_allgfam_bis_mai_2032`

namespace AustrianLawLean.AerzteG.Berufsbezeichnungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Amtsärzte (§ 41) -/

/-- Die Tätigkeit einer Amtsärztin, eines Polizei- oder Militärarztes. -/
inductive Amtstaetigkeit where
  /-- Amtsärztliche (behördliche) Tätigkeit; dazu zählen Arbeitsinspektions-, Unterbringungs- und Epidemieärzte
      (Abs 8). -/
  | amtlich
  /-- Kurative Tätigkeit eines Polizeiarztes für die Dienstbehörde. -/
  | polizeilichKurativ
  /-- Private ärztliche Tätigkeit neben dem Amt. -/
  | privat
  /-- Militärarzt als Amtssachverständiger der Militärbehörde. -/
  | militaerSachverstaendig
  deriving DecidableEq, Repr

/-- @key 10011138/p41/abs4/satz1, 10011138/p41/abs4/satz2, 10011138/p41/abs5, 10011138/p41/abs7, 10011138/p41/abs8
    § 41 Abs 4, 5, 7 und 8: Gilt das Ärztegesetz für diese Tätigkeit? Amtsärztliche und militärgutachterliche nicht,
    kurative polizeiärztliche und private ja. -/
def gesetzAnwendbar : Amtstaetigkeit → Bool
  | .amtlich | .militaerSachverstaendig => false
  | .polizeilichKurativ | .privat => true

/-! ## Demonstrationen (§ 42) -/

/-- @key 10011138/p42/abs1, 10011138/p42/abs2/satz1, 10011138/p42/abs2/satz2
    § 42 Abs 1 und 2: Nicht zur ärztlichen Berufsausübung Berechtigte dürfen komplementär- oder alternativmedizinische
    Verfahren zu Demonstrationszwecken in Aus- und Fortbildungen (mit einer Ärztekammer) höchstens sechs Monate
    vorführen; keine Verlängerung. -/
def demonstrationZulaessig (inFortbildungMitKammer zuDemonstrationszwecken : Bool) (beginn ende : Datum) : Wertung :=
  if Datum.lt ende beginn then .offen
  else Wertung.ofBool (inFortbildungMitKammer && zuDemonstrationszwecken && Datum.lt ende (Datum.plusMonate beginn 6))

/-- @key 10011138/p42/abs2/satz3
    § 42 Abs 2: Eine neue Einladung erst nach Ablauf eines Jahres ab Beendigung. -/
def neueEinladungZulaessig (beendet einladung : Datum) : Bool :=
  Datum.lt (Datum.plusJahre beendet 1) einladung

/-! ## Berufsbezeichnungen (§§ 43, 44) -/

/-- @key 10011138/p43/abs1, 10011138/p43/abs2, 10011138/p44/abs1
    § 43 Abs 2 und § 44 Abs 1: Berufsbezeichnungen darf führen, wer die Voraussetzungen (§§ 4, 27, 44) erfüllt, und zwar
    die, mit der er in die Ärzteliste eingetragen ist. `ausgenommen`: Abs 5 greift (`auslandsaufenthaltAusgenommen`); dann
    gelten Abs 1 und 2 nicht, das Täuschungsverbot des Abs 3 bleibt (offen). -/
def bezeichnungZulaessig (voraussetzungenErfuellt istEingetrageneBezeichnung ausgenommen : Bool) : Wertung :=
  if ausgenommen then .offen else Wertung.ofBool (voraussetzungenErfuellt && istEingetrageneBezeichnung)

/-- @key 10011138/p43/abs2a
    § 43 Abs 2a: Beim partiellen Berufszugang ist die Bezeichnung des Herkunftsstaats mit Hinweis auf den partiellen
    Zugang zu führen und die festgelegte deutsche Bezeichnung, falls eine festgelegt ist. -/
def partielleBezeichnungKorrekt (herkunftsBezeichnung hinweisPartiell deutscheFestgelegt deutscheGefuehrt : Bool) :
    Bool :=
  herkunftsBezeichnung && hinweisPartiell && (!deutscheFestgelegt || deutscheGefuehrt)

/-- @key 10011138/p43/abs3
    § 43 Abs 3: Jede Bezeichnung, die geeignet ist, eine Berechtigung vorzutäuschen, ist verboten. Ist sie nicht
    geeignet, sagt diese Bestimmung nichts. -/
def bezeichnungVerboten (geeignetBerechtigungVorzutaeuschen : Wertung) : Wertung :=
  match geeignetBerechtigungVorzutaeuschen with
  | .ja => .ja
  | _ => .offen

/-- Die Zusätze zur Bezeichnung (§ 43 Abs 4). -/
inductive Zusatz where
  /-- Z 1: auf die gegenwärtige Verwendung hinweisend. -/
  | verwendung
  /-- Z 2: Ausbildung in einem Additivfach. -/
  | additivfach
  /-- Z 3: von der Ärztekammer verliehene oder anerkannte Fortbildungsdiplome. -/
  | fortbildungsdiplom
  /-- Z 4: in- oder ausländische Titel, die mit inländischen Amts- oder Berufstiteln verwechselbar sind; `bewilligt`:
      mit Bewilligung oder in der festgelegten Form. -/
  | titelVerwechselbar (bewilligt : Bool)
  /-- Z 5: Hinweise nach § 4 Abs 9 ÄsthOpG. -/
  | aesthOp
  /-- Sonst. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- @key 10011138/p43/abs4/satz1, 10011138/p43/abs4/z1-5
    § 43 Abs 4: Welche wahrheitsgemäßen Zusätze zulässig sind. -/
def zusatzZulaessig (wahr : Bool) : Zusatz → Bool
  | .verwendung | .additivfach | .fortbildungsdiplom | .aesthOp => wahr
  | .titelVerwechselbar b => wahr && b
  | .sonstiger => false

/-- @key 10011138/p43/abs5
    § 43 Abs 5: Abs 1 und 2 gelten nicht für im Ausland Berechtigte, die nur vorübergehend und nicht zur
    Berufsausübung im Inland sind. -/
def auslandsaufenthaltAusgenommen (imAuslandBerechtigt voruebergehend zurBerufsausuebung : Bool) : Bool :=
  imAuslandBerechtigt && voruebergehend && !zurBerufsausuebung

/-- Die Leitung, an die die Bezeichnung „Primararzt“ anknüpft. -/
inductive Leitung where
  /-- Z 1: dauernd ärztliche Leitung einer bettenführenden Abteilung einer Krankenanstalt. -/
  | bettenabteilung (dauernd : Bool)
  /-- Z 2: Leitung einer Organisationseinheit für Krankenbehandlung oder eines selbständigen Ambulatoriums;
      `vollzeitaequivalente`: Zahl der unterstellten selbständig Berechtigten in Zehnteln. -/
  | organisationseinheit (zehntelVzae : Nat)
  /-- Sonst. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p43/abs6/satz1, 10011138/p43/abs6/z1-2
    § 43 Abs 6: „Primarärztin“ darf führen, wer dauernd eine bettenführende Abteilung leitet, oder eine
    Organisationseinheit oder ein Ambulatorium mit mindestens zwei unterstellten selbständig Berechtigten (zwei
    Vollzeitäquivalente, also 20 Zehntel). -/
def primarBezeichnung : Leitung → Bool
  | .bettenabteilung d => d
  | .organisationseinheit z => 20 ≤ z
  | .andere => false

/-- @key 10011138/p44/abs2/satz1, 10011138/p44/abs2/z1-2
    § 44 Abs 2: Staatsangehörige aus EU, EWR und Schweiz mit selbständiger Berechtigung, Dienstleistungs- oder
    partiellem Zugang dürfen die ausländische Ausbildungsbezeichnung führen, wenn Ausbildungsstätte oder
    Prüfungsausschuss angegeben sind und keine Verwechslung mit einer nicht erworbenen Zusatzausbildung möglich ist. -/
def ausbildungsbezeichnungZulaessig (berechtigt rechtmaessigImHerkunftsstaat stelleAngegeben verwechselbar : Bool) : Bool :=
  berechtigt && rechtmaessigImHerkunftsstaat && stelleAngegeben && !verwechselbar

/-! ## Bezeichnung Allgemeinmedizin und Familienmedizin (§ 262) -/

/-- Die Angaben zum Antrag nach § 262. -/
structure AntragAllgFam where
  /-- Diplom in der Allgemeinmedizin oder entsprechende Qualifikation nach § 5 Z 2 oder § 5a. -/
  diplom : Bool
  /-- Eintragung in die Ärzteliste. -/
  eingetragen : Bool
  /-- Monate Berufserfahrung (Vollzeit oder entsprechend länger) in der Primärversorgung. -/
  monateErfahrung : Nat
  /-- Davon Monate in den letzten zwei Jahren vor dem Antrag. -/
  monateLetzteZweiJahre : Nat
  /-- Die fachärztliche Prüfung für das Sonderfach ist bestanden. -/
  facharztpruefung : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p262/abs1, 10011138/p262/abs2, 10011138/p262/abs3
    § 262 Abs 1 bis 3: Wer ein Diplom in der Allgemeinmedizin hat und eingetragen ist, darf die neue Bezeichnung mit
    24 Monaten Erfahrung (davon sechs in den letzten zwei Jahren) oder mit der Facharztprüfung führen; Antrag bis 31. Mai
    2032. Vor 2025 offen, ebenso die Prüfungsvariante vor dem 1. Juni 2026. -/
def bezeichnungAllgFam (antrag : Datum) (a : AntragAllgFam) : Wertung :=
  if Datum.lt antrag ⟨2025, 1, 1⟩ then .offen
  else if Datum.lt ⟨2032, 5, 31⟩ antrag then .nein
  else if !(a.diplom && a.eingetragen) then .nein
  else if 24 ≤ a.monateErfahrung && 6 ≤ a.monateLetzteZweiJahre then .ja
  else if a.facharztpruefung then (if Datum.lt antrag ⟨2026, 6, 1⟩ then .offen else .ja)
  else .nein

/-- @key 10011138/p262/abs6
    § 262 Abs 6: Bis 31. Mai 2026 gelten für sie die Bestimmungen für Ärzte für Allgemeinmedizin. -/
def alsAllgemeinmedizinerBehandelt (bezeichnungErworben : Bool) (heute : Datum) : Bool :=
  bezeichnungErworben && Datum.le heute ⟨2026, 5, 31⟩

/-! ## Befunde -/

/-- Vorführen darf nur, wer in höchstens sechs Monaten bleibt; eine neue Einladung erst nach einem Jahr. -/
theorem aerzteg_demonstration_hoechstens_sechs_monate :
    demonstrationZulaessig true true ⟨2027, 3, 2⟩ ⟨2027, 9, 1⟩ = .ja ∧
    demonstrationZulaessig true true ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ = .nein ∧
    demonstrationZulaessig true true ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen ∧
    demonstrationZulaessig true true ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧
    demonstrationZulaessig false true ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = .nein ∧
    demonstrationZulaessig true false ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = .nein ∧
    neueEinladungZulaessig ⟨2027, 3, 2⟩ ⟨2028, 3, 2⟩ = false ∧ neueEinladungZulaessig ⟨2027, 3, 2⟩ ⟨2028, 3, 3⟩ = true := by
  decide

/-- Primararzt: dauernde Abteilungsleitung oder mindestens zwei Vollzeitäquivalente unterstellt. -/
theorem aerzteg_primararzt_leitung :
    primarBezeichnung (.bettenabteilung true) = true ∧ primarBezeichnung (.bettenabteilung false) = false ∧
    primarBezeichnung (.organisationseinheit 20) = true ∧ primarBezeichnung (.organisationseinheit 19) = false ∧
    primarBezeichnung .andere = false := by
  decide

/-- Die neue Bezeichnung: Antrag bis 31. Mai 2032, 24 Monate mit sechs aus den letzten zwei Jahren oder Prüfung. -/
theorem aerzteg_facharzt_allgfam_bis_mai_2032 :
    bezeichnungAllgFam ⟨2032, 5, 31⟩ ⟨true, true, 24, 6, false⟩ = .ja ∧
    bezeichnungAllgFam ⟨2032, 6, 1⟩ ⟨true, true, 24, 6, false⟩ = .nein ∧
    bezeichnungAllgFam ⟨2025, 1, 1⟩ ⟨true, true, 24, 6, false⟩ = .ja ∧
    bezeichnungAllgFam ⟨2024, 12, 31⟩ ⟨true, true, 24, 6, false⟩ = .offen ∧
    bezeichnungAllgFam ⟨2027, 1, 1⟩ ⟨false, true, 24, 6, false⟩ = .nein ∧
    bezeichnungAllgFam ⟨2027, 1, 1⟩ ⟨true, false, 24, 6, false⟩ = .nein ∧
    bezeichnungAllgFam ⟨2027, 1, 1⟩ ⟨true, true, 23, 6, false⟩ = .nein ∧
    bezeichnungAllgFam ⟨2027, 1, 1⟩ ⟨true, true, 24, 5, false⟩ = .nein ∧
    bezeichnungAllgFam ⟨2027, 1, 1⟩ ⟨true, true, 0, 0, true⟩ = .ja ∧
    bezeichnungAllgFam ⟨2026, 6, 1⟩ ⟨true, true, 0, 0, true⟩ = .ja ∧
    bezeichnungAllgFam ⟨2026, 5, 31⟩ ⟨true, true, 0, 0, true⟩ = .offen ∧
    alsAllgemeinmedizinerBehandelt true ⟨2026, 5, 31⟩ = true ∧ alsAllgemeinmedizinerBehandelt true ⟨2026, 6, 1⟩ = false ∧
    alsAllgemeinmedizinerBehandelt false ⟨2026, 1, 1⟩ = false := by
  decide

example :
    gesetzAnwendbar .amtlich = false ∧ gesetzAnwendbar .militaerSachverstaendig = false ∧
    gesetzAnwendbar .polizeilichKurativ = true ∧ gesetzAnwendbar .privat = true ∧
    bezeichnungZulaessig true true false = .ja ∧ bezeichnungZulaessig false true false = .nein ∧
    bezeichnungZulaessig true false false = .nein ∧ bezeichnungZulaessig false false true = .offen ∧
    partielleBezeichnungKorrekt true true false false = true ∧ partielleBezeichnungKorrekt true true true false = false ∧
    partielleBezeichnungKorrekt true true true true = true ∧ partielleBezeichnungKorrekt false true false false = false ∧
    partielleBezeichnungKorrekt true false false false = false ∧
    bezeichnungVerboten .ja = .ja ∧ bezeichnungVerboten .nein = .offen ∧ bezeichnungVerboten .offen = .offen ∧
    zusatzZulaessig true .verwendung = true ∧ zusatzZulaessig false .additivfach = false ∧
    zusatzZulaessig true .fortbildungsdiplom = true ∧ zusatzZulaessig true .aesthOp = true ∧
    zusatzZulaessig true (.titelVerwechselbar false) = false ∧ zusatzZulaessig true (.titelVerwechselbar true) = true ∧
    zusatzZulaessig false (.titelVerwechselbar true) = false ∧ zusatzZulaessig true .sonstiger = false ∧
    auslandsaufenthaltAusgenommen true true false = true ∧ auslandsaufenthaltAusgenommen true true true = false ∧
    auslandsaufenthaltAusgenommen true false false = false ∧ auslandsaufenthaltAusgenommen false true false = false ∧
    ausbildungsbezeichnungZulaessig true true true false = true ∧
    ausbildungsbezeichnungZulaessig true true true true = false ∧
    ausbildungsbezeichnungZulaessig true true false false = false ∧
    ausbildungsbezeichnungZulaessig true false true false = false ∧
    ausbildungsbezeichnungZulaessig false true true false = false := by
  decide

end AustrianLawLean.AerzteG.Berufsbezeichnungen
