import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte: Optionsrechte in neue Besoldungsgruppen (§§ 249, 250, 253, 254, 262, 268, 269 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. BDG 1979, Gesetzesnummer `10008470`: § 249 (`NOR40034509`),
§ 250 (`NOR12114505`), § 253 (`NOR40133750`), § 254 (`NOR40189203`), § 262 (`NOR40010575`), § 268 (`NOR40133751`), § 269 (`NOR40010585`).
Personenkreis: Beamtinnen und Beamte des Bundes des Dienststandes in den jeweils genannten alten Verwendungsgruppen.
Die Erklärungen haben keine Frist.

Zitate:
* **§ 254 Abs 1 BDG:** „Ein Beamter des Dienststandes, der einer der Verwendungsgruppen A bis E oder P 1 bis P 5 angehört, kann durch
  schriftliche Erklärung seine Überleitung in den Allgemeinen Verwaltungsdienst und damit in eine der Verwendungsgruppen A 1 bis A 7
  bewirken. Eine solche schriftliche Erklärung ist rechtsunwirksam, wenn ihr der Beamte eine Bedingung beigefügt hat.“
* **§ 254 Abs 7 BDG:** „Die Überleitung wird mit dem Monatsersten wirksam, der der Abgabe der Erklärung folgt.“
* **§ 254 Abs 15 BDG:** „Die schriftliche Erklärung nach den Abs. 1und 2 tritt rückwirkend außer Kraft, wenn 1. die Dienstbehörde den
  Beamten bei gleichgebliebenem Arbeitsplatz in eine andere Einstufung des neuen Schemas überleitet, als dem Beamten vor Abgabe der
  schriftlichen Erklärung von der Dienstbehörde mitgeteilt worden ist, und 2. der Beamte innerhalb dreier Monate ab der Bekanntgabe
  seiner tatsächlichen Einstufung im neuen Schema die schriftliche Erklärung widerruft.“
* **§ 249 Abs 2 BDG:** „Die Überleitung wird mit 1. Jänner 1990 wirksam, wenn der Beamte die Erklärung nicht später als zwölf Monate nach
  diesem Tag abgibt. Wird diese Erklärung später abgegeben, so wird die Überleitung mit dem auf die Abgabe der Erklärung folgenden
  Monatsersten wirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesen Paragrafen wurde in diesem Paket keine Rechtsprechung abgefragt.

## Befunde

* **Optionen ohne Ablauftermin (`bdg_option_wirkt_mit_folgemonat`):** Die Überleitung wirkt mit dem Monatsersten nach der Abgabe; eine Frist für die
  Erklärung nennen die Bestimmungen nicht.
* **Rückwirkender Widerruf (`bdg_widerruf_drei_monate`):** Weicht die tatsächliche Einstufung von der mitgeteilten ab, kann die Erklärung innerhalb von
  drei Monaten ab der Bekanntgabe widerrufen werden; das Fristende auf einem freien Tag verschiebt sich (§ 33 Abs 2 AVG, DVG).

**Annahmen:** Die Handlungsfrist des Widerrufs gegenüber der Dienstbehörde rechnet nach § 33 Abs 2 AVG. Ein Widerruf vor der Bekanntgabe ist offen.

**Mutation:** Nach den Beispielen zu den Grenzen der Funktionsgruppen und Stichtage sind alle gültigen Mutanten getötet.

## Nicht modelliert

@nicht-modelliert p249/abs2/satz1: verbraucht: Wirksamkeit zum 1. Jänner 1990 nur bei Abgabe bis Ende 1990
@nicht-modelliert p249/abs1/satz2: verbraucht: befristete Betrauung nur bei Abgabe mit den Funktionen des § 230a, dessen Befristung längst abgelaufen ist
@nicht-modelliert p249/abs6: Verweisung auf § 229 (Verwendungszeiten), Paket 6
@nicht-modelliert p249/abs7: Grundausbildung und Schulabschluss gelten nach den Vorschriften von vor 1990 als erfüllt; Anrechnung nach Anlage 1, Paket 8
@nicht-modelliert p254/abs5/s1: Satzschluss der Aufzählung, in `feststellungAntrag254` mitgerechnet
@nicht-modelliert p254/abs8/satz1: Aufhebungsvermerk zu Abs 9
@nicht-modelliert p254/abs11: Verweisung auf §§ 139 und 149 (Verwendungszeiten), Paket 5
@nicht-modelliert p254/abs12: Ausbildungen gelten als erfüllt; Anrechnung nach Anlage 1, Paket 8
@nicht-modelliert p254/abs13: Ende eines Sondervertrags mit der Überleitung; Einzelfälle, Vertragsrecht
@nicht-modelliert p254/abs14: Zuordnungstabelle der Funktionsgruppen bei höherwertiger Verwendung; im RIS-Text nicht eindeutig lesbar
@nicht-modelliert p254/abs16: Rechnungshof und Parlamentsdirektion, Überleitung zum 1. Jänner 1998 verbraucht
@nicht-modelliert p262/abs5: Aufhebungsvermerk
@nicht-modelliert p262/abs7: Verweisung auf § 144 (Verwendungszeiten), Paket 5
@nicht-modelliert p262/abs8: Ausbildungen gelten als erfüllt; Anrechnung nach Anlage 1, Paket 8
@nicht-modelliert p262/abs9: Aufhebungsvermerk
@nicht-modelliert p262/abs10: Zuordnungstabelle bei höherwertiger Verwendung; im RIS-Text nicht eindeutig lesbar
@nicht-modelliert p269/abs7: Aufhebungsvermerk
@nicht-modelliert p269/abs9: Verweisung auf § 149 (Verwendungszeiten), Paket 5
@nicht-modelliert p269/abs10: Ausbildungen gelten als erfüllt; Anrechnung nach Anlage 1, Paket 8
@nicht-modelliert p269/abs11: Zuordnungstabelle bei höherwertiger Verwendung; im RIS-Text nicht eindeutig lesbar
@nicht-modelliert p269/abs13: Ende eines Sondervertrags mit der Überleitung; Einzelfälle, Vertragsrecht
@nicht-modelliert p250/t1/satz2: Einreihung in die Verwendungsgruppe, deren Ernennungserfordernisse nach der Anlage 1 erfüllt sind (Paket 8)
@nicht-modelliert p268/abs2/satz1: seit 1998 keine ständige Betrauung mit zeitlich begrenzten Funktionen für Berufsoffiziere; betrifft nur die Besetzung der Funktion
@nicht-modelliert p268/abs3: Grundausbildung und Generalstabsausbildung nach Bedarf, Organisation
@nicht-modelliert p268/abs4: Ausbildungserfordernis setzt der Bundesminister fest
@nicht-modelliert p253/abs2: Befristungsverbot in den alten Besoldungsgruppen, betrifft nur die Besetzung der Funktion
@nicht-modelliert p253/abs3: Ausnahme vom Befristungsverbot für Versetzungsdienstbereiche (§ 41), betrifft nur die Besetzung der Funktion

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 249, 250, 253, 254, 262, 268, 269 BDG (Optionen in neue Besoldungsgruppen, Widerruf, Einreihung) | `bdg_option_wirkt_mit_folgemonat`, `bdg_widerruf_drei_monate`, `bdg_option_254_ausschluesse`, `bdg_alte_gruppen_nur_fuer_angehoerige`, `bdg_einreihung_hoechste_erfuellte`

namespace AustrianLawLean.BDG.Optionen

open Grundlagen
open Grundlagen.Wertung
open Grundlagen.Datum

/-- Der Monatserste, der auf den Tag `d` folgt. -/
def folgenderMonatserster (d : Datum) : Datum :=
  plusMonate ⟨d.jahr, d.monat, 1⟩ 1

/-- Die Art der Option. -/
inductive Option_ where
  /-- § 254 Abs 1 und 2: Beamte der Allgemeinen Verwaltung oder in handwerklicher Verwendung. -/
  | verwaltung254
  /-- § 262 Abs 1: Wachebeamte in den Exekutivdienst. -/
  | exekutiv262
  /-- § 269 Abs 1: Berufsoffiziere H 1 und H 2 in den Militärischen Dienst. -/
  | militaer269
  deriving DecidableEq, Repr

/-- Persönliche Voraussetzungen einer Option nach §§ 254, 262, 269. -/
structure Lage where
  /-- Im Dienststand. -/
  dienststand : Bool
  /-- Gehört der alten Verwendungsgruppe an (A bis E oder P 1 bis P 5; W 1 oder W 2; H 1 oder H 2). -/
  alteGruppe : Bool
  /-- § 254 Abs 3 Z 1: Beamte im PTA-Bereich. -/
  ptaBereich : Bool
  /-- § 254 Abs 3 Z 2: erfüllt die Voraussetzungen des § 231a (Krankenpflege). -/
  krankenpflege231a : Bool
  /-- § 254 Abs 3 Z 3: im Sondervertrag mit einer Funktion nach § 7 Abs 11 BMG betraut. -/
  sondervertragFunktion : Bool
  deriving DecidableEq, Repr

/-- Zielschema. -/
inductive Ziel where
  /-- Allgemeiner Verwaltungsdienst (A 1 bis A 7). -/
  | verwaltungsdienst
  /-- Militärischer Dienst, Verwendungsgruppe M BUO (§ 254 Abs 2). -/
  | militaerMBUO
  /-- Exekutivdienst (E 1, E 2a, E 2b, E 2c). -/
  | exekutivdienst
  /-- Berufsmilitärperson (M BO 1 oder M BO 2). -/
  | militaerMBO
  deriving DecidableEq, Repr

/-- Wirkung einer Erklärung. -/
inductive Wirkung where
  /-- Rechtsunwirksam wegen beigefügter Bedingung. -/
  | unwirksamBedingung
  /-- Die Voraussetzungen oder ein Ausschluss stehen entgegen. -/
  | ausgeschlossen
  /-- Überleitung in dieses Schema mit diesem Tag. -/
  | wirksam (ziel : Ziel) (ab : Datum)
  deriving DecidableEq, Repr

/-- §§ 254 Abs 1 bis 3 und 7, 262 Abs 1 und 3, 269 Abs 1 und 5: Wirkung der Erklärung. `unteroffizier61` und `militaerArbeitsplatz`
    zählen nur für § 254 Abs 2. Die Wirkung ist die Überleitung; ob auch die sonstigen Erfordernisse erfüllt sind,
    bestimmt die Verwendungsgruppe (`einreihung`).

    @key p254/abs1/satz1, p254/abs1/satz2, p254/abs2, p254/abs3/satz1, p254/abs3/z1, p254/abs3/z2, p254/abs3/z3, p254/abs7
    @key p262/abs1/satz1, p262/abs1/satz2, p262/abs3, p269/abs1/satz1, p269/abs1/satz2, p269/abs5 -/
def wirkung (art : Option_) (l : Lage) (unteroffizier61 militaerArbeitsplatz bedingt : Bool) (abgabe : Datum) : Wirkung :=
  if !l.dienststand || !l.alteGruppe then .ausgeschlossen
  else if art == .verwaltung254 && (l.ptaBereich || l.krankenpflege231a || l.sondervertragFunktion) then .ausgeschlossen
  else if bedingt then .unwirksamBedingung
  else
    let ziel : Ziel := match art with
      | .verwaltung254 => if unteroffizier61 && militaerArbeitsplatz then .militaerMBUO else .verwaltungsdienst
      | .exekutiv262 => .exekutivdienst
      | .militaer269 => .militaerMBO
    .wirksam ziel (folgenderMonatserster abgabe)

/-- §§ 254 Abs 8 und 10, 249 Abs 4 und 5, 262 Abs 4 und 6, 269 Abs 6 und 8: Die Verwendungsgruppe der Einreihung. Gruppen sind
    Rangzahlen (höhere Zahl, höhere Gruppe). `verwendung` ist die Gruppe der am Wirksamkeitstag dauernden Verwendung, `erfuellt`
    die Gruppen, deren sonstige Erfordernisse erfüllt sind. Erfüllt die Person die der Verwendung nicht, gilt die höchste
    niedrigere erfüllte; sonst `none` (dann sagt der Text keine Gruppe).

    @key p254/abs8/z1, p254/abs8/z2, p254/abs8/s1/satz1, p254/abs8/s1/satz2, p254/abs10/satz1, p254/abs10/satz2
    @key p249/abs4, p249/abs5/satz1, p249/abs5/satz2, p262/abs4/satz1, p262/abs4/satz2, p262/abs6/satz1, p262/abs6/satz2
    @key p269/abs6/satz1, p269/abs6/satz2, p269/abs8/satz1, p269/abs8/satz2 -/
def einreihung (verwendung : Nat) (erfuellt : List Nat) : Option Nat :=
  (erfuellt.filter (· ≤ verwendung)).max?

/-- §§ 254 Abs 15, 262 Abs 11, 269 Abs 12: Tritt die Erklärung rückwirkend außer Kraft? Voraussetzungen: gleicher Arbeitsplatz,
    andere Einstufung als vorher mitgeteilt, Widerruf binnen drei Monaten ab der Bekanntgabe der tatsächlichen Einstufung
    (Fristende nach § 33 Abs 2 AVG verschoben). Ein Widerruf vor der Bekanntgabe ist offen.

    @key p254/abs15/satz1, p254/abs15/z1, p254/abs15/z2, p262/abs11/satz1, p262/abs11/z1, p262/abs11/z2
    @key p269/abs12/satz1, p269/abs12/z1, p269/abs12/z2 -/
def ausserKraft (gleicherArbeitsplatz andereEinstufung : Bool) (bekanntgabe widerruf : Datum) : Wertung :=
  if !gleicherArbeitsplatz || !andereEinstufung then .nein
  else if lt widerruf bekanntgabe then .offen
  else .ofBool (le widerruf (Fristende.fristendeAvg33 (plusMonate bekanntgabe 3)))

/-- § 249 Abs 1, 2 Satz 2, 3 und 8: Wann wirkt die heute abgegebene Erklärung eines Beamten im PTA-Bereich? Mit dem Monatsersten nach der
    Abgabe; erfüllt er die Erfordernisse erst später, frühestens mit dem Monatsersten danach (außer in den Fällen des Abs 8,
    `uebrige`). `angehoerig` meint die in Abs 1 oder 8 genannten Beamten; sonst `none`.

    @key p249/abs1/satz1, p249/abs2/satz2, p249/abs3, p249/abs8/satz1, p249/abs8/satz2 -/
def wirksamPost (angehoerig uebrige : Bool) (abgabe : Datum) (erfuelltAm : Datum) : Option Datum :=
  if !angehoerig then none
  else
    let n := folgenderMonatserster abgabe
    let e := folgenderMonatserster erfuelltAm
    if !uebrige && lt n e then some e else some n

/-- § 250: Überleitung in die Besoldungsgruppe der Beamten des Krankenpflegedienstes: Wer die Erfordernisse des § 231a (allenfalls
    mit § 231b) erfüllt, mit dem Monatsersten nach der Abgabe.

    @key p250/t1/satz1, p250/t1/satz3 -/
def wirksamKrankenpflege (dienststand erfordernisse231a : Bool) (abgabe : Datum) : Option Datum :=
  if dienststand && erfordernisse231a then some (folgenderMonatserster abgabe) else none

/-- §§ 254 Abs 4, 269 Abs 2: Wer in eine der Funktionsgruppen 7 bis 9 (A 1 oder M BO 1) käme und optiert, ist ab der Wirksamkeit
    für fünf Jahre befristet betraut, außer in einem Dienstbereich mit Versetzungen nach § 41 (nur § 254). Monate.

    @key p254/abs4/satz1, p254/abs4/satz2, p269/abs2 -/
def befristetMonate (art : Option_) (funktionsgruppe : Nat) (versetzungsDienstbereich : Bool) : Option Nat :=
  if art == .exekutiv262 || funktionsgruppe < 7 || 9 < funktionsgruppe then none
  else if art == .verwaltung254 && versetzungsDienstbereich then none
  else some 60

/-- § 254 Abs 5 und 6: Kann vor der Erklärung eine Feststellung beantragt werden? Abs 5: bei Einstufung in die Funktionsgruppen 7 bis 9
    der Verwendungsgruppe A 1 (welche Funktionen entsprochen haben). Abs 6: bei Funktionsgruppe 5 oder 6 (A 1) oder 8 (A 2) mit
    Dienstalterszulage der Gehaltsstufe 19 jetzt oder in höchstens zwei Jahren. `verwendungsgruppe` ist 1 für A 1 und 2 für A 2.

    @key p254/abs5/satz1, p254/abs5/z1, p254/abs5/z2, p254/abs5/z3, p254/abs6/satz1, p254/abs6/z1, p254/abs6/z2, p254/abs6/s1 -/
def feststellungAntrag254 (verwendungsgruppe funktionsgruppe : Nat) (gehaltsstufe19MitZulage : Bool)
    (monateBisZulage : Nat) : Bool :=
  (verwendungsgruppe == 1 && 7 ≤ funktionsgruppe && funktionsgruppe ≤ 9) ||
  (((verwendungsgruppe == 1 && (funktionsgruppe == 5 || funktionsgruppe == 6)) || (verwendungsgruppe == 2 && funktionsgruppe == 8)) &&
    (gehaltsstufe19MitZulage || monateBisZulage ≤ 24))

/-- § 254 Abs 5 und 6 an den Grenzen: A 1 Funktionsgruppen 7 bis 9 ohne weiteres; 5, 6 (A 1) und 8 (A 2) nur mit der Zulage. -/
example : ([4, 5, 6, 7, 8, 9, 10].map (feststellungAntrag254 1 · false 25)) = [false, false, false, true, true, true, false] ∧
    ([4, 5, 6, 7].map (feststellungAntrag254 1 · false 24)) = [false, true, true, true] ∧
    ([7, 8, 9].map (feststellungAntrag254 2 · true 99)) = [false, true, false] := by decide

/-- § 262 Abs 2 und § 269 Abs 3 und 4: Feststellung vor der Erklärung. § 262 Abs 2: Funktionsgruppe 8 bis 11 der Verwendungsgruppe E 1
    mit Gehaltsstufe 19. § 269 Abs 3: Funktionsgruppe 7 bis 9 (M BO 1); Abs 4: 5 oder 6 (M BO 1) oder 8 oder 9 (M BO 2) mit
    Gehaltsstufe 19 samt Zulage jetzt oder in höchstens zwei Jahren.

    @key p262/abs2, p269/abs3/satz1, p269/abs3/z1, p269/abs3/z2, p269/abs3/z3, p269/abs3/s1, p269/abs4/satz1, p269/abs4/z1, p269/abs4/z2, p269/abs4/s1 -/
def feststellungAntragAndere (art : Option_) (verwendungsgruppe funktionsgruppe : Nat) (gehaltsstufe19 : Bool)
    (monateBisZulage : Nat) : Option Bool :=
  match art with
  | .verwaltung254 => none
  | .exekutiv262 => some (verwendungsgruppe == 1 && 8 ≤ funktionsgruppe && funktionsgruppe ≤ 11 && gehaltsstufe19)
  | .militaer269 => some ((verwendungsgruppe == 1 && 7 ≤ funktionsgruppe && funktionsgruppe ≤ 9) ||
      (((verwendungsgruppe == 1 && (funktionsgruppe == 5 || funktionsgruppe == 6)) ||
        (verwendungsgruppe == 2 && (funktionsgruppe == 8 || funktionsgruppe == 9))) && (gehaltsstufe19 || monateBisZulage ≤ 24)))

/-- § 262 Abs 2 und § 269 Abs 3 und 4 an den Grenzen. -/
example : ([7, 8, 11, 12].map (feststellungAntragAndere .exekutiv262 1 · true 0)) = [some false, some true, some true, some false] ∧
    feststellungAntragAndere .exekutiv262 2 9 true 0 = some false := by decide

example : ([4, 5, 6, 7, 9, 10].map (feststellungAntragAndere .militaer269 1 · false 25))
      = [some false, some false, some false, some true, some true, some false] ∧
    ([4, 5, 6, 7].map (feststellungAntragAndere .militaer269 1 · false 24)) = [some false, some true, some true, some true] ∧
    ([7, 8, 9, 10].map (feststellungAntragAndere .militaer269 2 · true 99)) = [some false, some true, some true, some false] ∧
    feststellungAntragAndere .militaer269 3 8 true 0 = some false ∧
    feststellungAntragAndere .militaer269 0 5 true 0 = some false ∧
    feststellungAntragAndere .militaer269 2 5 true 0 = some false ∧
    feststellungAntragAndere .militaer269 3 5 false 99 = some false := by decide

/-- Ernennungen in den alten Gruppen: welche Gruppe. -/
inductive AlteGruppe where
  /-- E, D, C, P 1 bis P 5. -/
  | untere
  /-- A oder B. -/
  | obere
  /-- H 1 oder H 2 (§ 268 Abs 1). -/
  | offiziere
  /-- W 1 oder W 2 (§ 261 Abs 3). -/
  | wache
  deriving DecidableEq, Repr

/-- §§ 253 Abs 1, 261 Abs 3, 268 Abs 1 und 2: Ist die Ernennung in eine alte Verwendungsgruppe nach dem Stichtag noch zulässig?
    Nur für Beamte, die einer der betroffenen Gruppen schon angehören (`gehoertAn`). Vor dem Stichtag sagt der Satz nichts (`none`).

    @key p253/abs1/satz1, p253/abs1/z1, p253/abs1/z2, p253/abs1/s1, p261/abs3, p268/abs1 -/
def ernennungAlt (g : AlteGruppe) (wirkung : Datum) (gehoertAn : Bool) : Option Bool :=
  match g with
  | .untere => if lt ⟨1994, 12, 31⟩ wirkung then some gehoertAn else none
  | .obere => if lt ⟨1997, 12, 31⟩ wirkung then some gehoertAn else none
  | .offiziere => if lt ⟨1997, 12, 31⟩ wirkung then some gehoertAn else none
  | .wache => some gehoertAn

/-- § 268 Abs 1: Der Stichtag ist der 31. Dezember 1997. -/
example : ernennungAlt .offiziere ⟨1997, 12, 31⟩ false = none ∧ ernennungAlt .offiziere ⟨1998, 1, 1⟩ false = some false := by
  decide

/-- § 268 Abs 2 Satz 2: Gelten die Bestimmungen über die Befristung? Nicht für einen Berufsoffizier, der mit der Funktion schon bis zum
    31. Dezember 1997 unbefristet betraut war, solange er Berufsoffizier ist und sie ausübt.

    @key p268/abs2/satz2 -/
def befristungsRegelnGelten (berufsoffizier vorherUnbefristetBetraut : Bool) : Bool :=
  !(berufsoffizier && vorherUnbefristetBetraut)

/-- Beispiele: Eine Erklärung am 15. März 2027 wirkt ab 1. April 2027, eine am 1. März ebenso ab 1. April, eine am
    31. Dezember ab 1. Jänner. -/
theorem bdg_option_wirkt_mit_folgemonat :
    folgenderMonatserster ⟨2027, 3, 15⟩ = ⟨2027, 4, 1⟩ ∧ folgenderMonatserster ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ ∧
    folgenderMonatserster ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide

/-- Beispiele zur Dreimonatsfrist: Bekanntgabe 10. Februar 2027, Ende 10. Mai 2027; Bekanntgabe 8. Februar, Ende Samstag 8. Mai,
    verschoben auf Montag 10. Mai. Ohne andere Einstufung oder bei anderem Arbeitsplatz nichts; vor der Bekanntgabe offen. -/
theorem bdg_widerruf_drei_monate :
    ausserKraft true true ⟨2027, 2, 10⟩ ⟨2027, 5, 10⟩ = .ja ∧ ausserKraft true true ⟨2027, 2, 10⟩ ⟨2027, 5, 11⟩ = .nein ∧
    ausserKraft true true ⟨2027, 2, 8⟩ ⟨2027, 5, 10⟩ = .ja ∧ ausserKraft true true ⟨2027, 2, 8⟩ ⟨2027, 5, 11⟩ = .nein ∧
    ausserKraft true true ⟨2027, 2, 10⟩ ⟨2027, 2, 9⟩ = .offen ∧ ausserKraft false true ⟨2027, 2, 10⟩ ⟨2027, 3, 1⟩ = .nein ∧
    ausserKraft true false ⟨2027, 2, 10⟩ ⟨2027, 3, 1⟩ = .nein := by decide +kernel

/-- Beispiele zur Option nach § 254 und den Ausschlüssen. -/
theorem bdg_option_254_ausschluesse :
    let l : Lage := ⟨true, true, false, false, false⟩
    let tag : Datum := ⟨2027, 3, 15⟩
    wirkung .verwaltung254 l false false false tag = .wirksam .verwaltungsdienst ⟨2027, 4, 1⟩ ∧
    wirkung .verwaltung254 l true true false tag = .wirksam .militaerMBUO ⟨2027, 4, 1⟩ ∧
    wirkung .verwaltung254 l true false false tag = .wirksam .verwaltungsdienst ⟨2027, 4, 1⟩ ∧
    wirkung .exekutiv262 l true true false tag = .wirksam .exekutivdienst ⟨2027, 4, 1⟩ ∧
    wirkung .militaer269 l false false false tag = .wirksam .militaerMBO ⟨2027, 4, 1⟩ ∧
    wirkung .verwaltung254 l false false true tag = .unwirksamBedingung ∧
    wirkung .verwaltung254 { l with ptaBereich := true } false false false tag = .ausgeschlossen ∧
    wirkung .verwaltung254 { l with krankenpflege231a := true } false false false tag = .ausgeschlossen ∧
    wirkung .verwaltung254 { l with sondervertragFunktion := true } false false false tag = .ausgeschlossen ∧
    wirkung .exekutiv262 { l with ptaBereich := true } false false false tag = .wirksam .exekutivdienst ⟨2027, 4, 1⟩ ∧
    wirkung .verwaltung254 { l with dienststand := false } false false false tag = .ausgeschlossen ∧
    wirkung .verwaltung254 { l with alteGruppe := false } false false false tag = .ausgeschlossen := by decide

/-- Beispiele zur Einreihung: Rang 5 für die Verwendung; erfüllt nur 3 und 7: 3; nur 7: keine. -/
theorem bdg_einreihung_hoechste_erfuellte :
    einreihung 5 [2, 5, 7] = some 5 ∧ einreihung 5 [3, 7, 2] = some 3 ∧ einreihung 5 [7] = none ∧ einreihung 5 [] = none := by
  decide

/-- Beispiele zu den alten Gruppen, je Gruppe um den Stichtag. -/
theorem bdg_alte_gruppen_nur_fuer_angehoerige :
    ernennungAlt .untere ⟨1995, 1, 1⟩ false = some false ∧ ernennungAlt .untere ⟨1994, 12, 31⟩ false = none ∧
    ernennungAlt .obere ⟨1998, 1, 1⟩ true = some true ∧ ernennungAlt .obere ⟨1997, 12, 31⟩ true = none ∧
    ernennungAlt .offiziere ⟨2027, 1, 1⟩ false = some false ∧ ernennungAlt .offiziere ⟨1997, 12, 31⟩ false = none ∧
    ernennungAlt .wache ⟨2027, 1, 1⟩ false = some false ∧
    befristungsRegelnGelten true true = false ∧ befristungsRegelnGelten true false = true ∧
    befristungsRegelnGelten false true = true := by decide

/-- Beispiele zu Post und Krankenpflege. -/
example :
    wirksamPost true false ⟨2027, 3, 15⟩ ⟨2027, 5, 2⟩ = some ⟨2027, 6, 1⟩ ∧
    wirksamPost true false ⟨2027, 3, 15⟩ ⟨2027, 1, 2⟩ = some ⟨2027, 4, 1⟩ ∧
    wirksamPost true true ⟨2027, 3, 15⟩ ⟨2027, 5, 2⟩ = some ⟨2027, 4, 1⟩ ∧
    wirksamPost false true ⟨2027, 3, 15⟩ ⟨2027, 1, 2⟩ = none ∧
    wirksamKrankenpflege true true ⟨2027, 3, 15⟩ = some ⟨2027, 4, 1⟩ ∧
    wirksamKrankenpflege true false ⟨2027, 3, 15⟩ = none ∧ wirksamKrankenpflege false true ⟨2027, 3, 15⟩ = none := by decide

/-- Beispiele zur befristeten Betrauung und den Feststellungsanträgen. -/
example :
    befristetMonate .verwaltung254 7 false = some 60 ∧ befristetMonate .verwaltung254 9 false = some 60 ∧
    befristetMonate .verwaltung254 6 false = none ∧ befristetMonate .verwaltung254 10 false = none ∧
    befristetMonate .verwaltung254 8 true = none ∧ befristetMonate .militaer269 8 true = some 60 ∧
    befristetMonate .exekutiv262 8 false = none ∧
    feststellungAntrag254 1 7 false 99 = true ∧ feststellungAntrag254 1 5 false 24 = true ∧
    feststellungAntrag254 1 6 false 25 = false ∧ feststellungAntrag254 2 8 true 99 = true ∧
    feststellungAntrag254 2 7 true 0 = false ∧ feststellungAntrag254 1 10 true 0 = false ∧
    feststellungAntragAndere .exekutiv262 1 8 true 99 = some true ∧ feststellungAntragAndere .exekutiv262 1 11 false 0 = some false ∧
    feststellungAntragAndere .militaer269 1 8 false 99 = some true ∧ feststellungAntragAndere .militaer269 2 9 false 24 = some true ∧
    feststellungAntragAndere .militaer269 2 9 false 25 = some false ∧ feststellungAntragAndere .verwaltung254 1 8 true 0 = none := by
  decide

end AustrianLawLean.BDG.Optionen
