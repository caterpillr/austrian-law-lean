import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Pflichtschulerhaltungsgesetz 2004: Widmung von Liegenschaften und Räumen (§ 53)

Keine Rechtsauskunft. Siehe README.

Fassung: § 53 (`LST40022929`), Gesetzesnummer `20000173`. Zu den Tagen siehe „Geltungsbeginn“.

§ 53 Abs 2: Der Schulerhalter darf die Räume im Einvernehmen mit der Schulleitung „einer längstens drei Monate währenden
Mitverwendung für schulfremde Zwecke zuführen, wenn dadurch die Verwendung für Schulzwecke nicht beeinträchtigt wird“; länger
braucht es die Bewilligung der Bildungsdirektion; eine überwiegend nach dem Lehrplan einer allgemein bildenden Pflichtschule geführte Privatschule ist
ausgeschlossen. Abs 6: Bei Unbenutzbarkeit höchstens vier Wochen in andere Gebäude.

## Lesarten (nicht im Wortlaut entschieden)

* **Bewilligung und kurze Mitverwendung.** Die Bewilligung nennt der Text nur für ‚länger währende oder dauernde‘ Mitverwendung;
  bis drei Monate ersetzt sie weder Einvernehmen noch Unschädlichkeit.

* **‚Längstens drei Monate‘.** Endet die Mitverwendung genau drei Monate nach ihrem ersten Tag (gleiche Tageszahl), ist offen,
  ob sie noch ‚längstens drei Monate‘ währt; am Vortag ja, danach nein.
* **‚Von Katastrophenfällen abgesehen‘.** Für Katastrophenfälle gibt das Modell `nichtGeregelt`.
* **Ferienbetreuung** beeinträchtigt nach Abs 2 Satz 2 ‚jedenfalls‘ nicht.

## Geltungsbeginn

§ 53 in der Fassung seit 1. September 2018 (Datum des RIS); die Bildungsdirektion in Abs 3 und 5 gilt seit 1. Jänner 2019
(§ 57 Abs 14 Z 2), bis dahin trat die Landesregierung an ihre Stelle (§ 55a). Vorher geben die Funktionen `none`; die Vorfassungen sind nicht
gelesen.

## Rechtsprechung

Unter den gelesenen Rechtssätzen zum Gesetz (Stand 30. Dezember 2026) keiner zu diesen Paragraphen.

## Befunde

* **Eine überwiegend nach dem Lehrplan einer allgemein bildenden Pflichtschule geführte Privatschule darf nicht mitbenützen,
  auch nicht mit Bewilligung** (`privatschule_nie`).
* **Nach der Ersatzunterbringung von vier Wochen sagt der Text nichts weiter.**

## Nicht modelliert

* Abs 1 (Grundsatz der Widmung), der Erlass der Verordnung nach Abs 3 (nur ob eine Nutzung erfasst ist, ist Eingabe), Abs 4
  (Beiträge ohne Höhe) und §§ 51, 52. § 12 Abs 2 erstreckt § 53 sinngemäß auf Schülerheime; Praxisschulen sind ausgenommen
  (§ 1 Abs 2).
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 20000173/p53/abs1: Grundsatz der Widmung für Schulzwecke; Folge: die Ausnahmen der Abs 2 bis 6 sind gerechnet.
@nicht-modelliert 20000173/p53/abs3: Verordnung der Bildungsdirektion; nur ob eine Nutzung erfasst ist, ist Eingabe.
@nicht-modelliert 20000173/p53/abs4: Beiträge für die Benützung ohne Höhe; Folge: keine Zahl.
@nicht-modelliert 20000173/p53/abs6/satz2: Novellenvermerk des RIS, kein Normtext.
-/

-- Modultabelle: § 53 StPEG 2004: Mitverwendung von Schulräumen und Ersatzunterbringung | `privatschule_nie`

namespace AustrianLawLean.StmkPflSchErhG.Schulliegenschaften

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassung `LST40022929`. -/
def giltAb : Datum := ⟨2018, 9, 1⟩

/-- Wozu die Räume mitverwendet werden. -/
inductive Zweck where
  | ferienbetreuung
  | schulfremd
  /-- Privatschule, die überwiegend nach dem Lehrplan einer allgemein bildenden Pflichtschule geführt wird. -/
  | pflichtschulPrivatschule
deriving DecidableEq, Repr

/-- Eine geplante Mitverwendung. `letzter` ist der letzte Tag. -/
structure Mitverwendung where
  zweck : Zweck
  erster : Datum
  letzter : Datum
  katastrophe : Bool
  einvernehmenSchulleitung : Bool
  beeintraechtigtNicht : Wertung := .offen
  bewilligungBildungsdirektion : Bool
  /-- Von einer Verordnung nach Abs 3 (Volksbildung, körperliche Ertüchtigung, Berufsfortbildung) erfasst. -/
  durchVerordnungZugelassen : Bool

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  | zulaessig
  | unzulaessig
  | nichtGeregelt
  | offen
deriving DecidableEq, Repr

/-- Abs 2: Währt die Mitverwendung längstens drei Monate?
    @key 20000173/p53/abs2/satz1 -/
def hoechstensDreiMonate (erster letzter : Datum) : Wertung :=
  let g := Datum.plusMonate erster 3
  if Datum.lt letzter g then .ja else if Datum.lt g letzter then .nein else .offen

/-- Abs 2 und 3: Ist die Mitverwendung zulässig? Bis drei Monate entscheidet der Schulerhalter im Einvernehmen mit der
    Schulleitung, wenn die Schulzwecke nicht beeinträchtigt sind; eine Bewilligung ersetzt das nicht. Länger braucht es die
    Bewilligung der Bildungsdirektion; ob dann auch Einvernehmen und Unschädlichkeit nötig sind, sagt der Text nicht (`offen`,
    wenn eines davon fehlt).
    @key 20000173/p53/abs2/satz1
    @key 20000173/p53/abs2/satz2
    @key 20000173/p53/abs2/satz3
    @key 20000173/p53/abs2/satz4 -/
def mitverwendung (stichtag : Datum) (m : Mitverwendung) : Option Ergebnis :=
  if Datum.lt stichtag giltAb ∨ Datum.lt m.letzter m.erster then none
  else some <|
    if m.zweck = .pflichtschulPrivatschule then .unzulaessig
    else if m.durchVerordnungZugelassen then .zulaessig
    else if m.katastrophe then .nichtGeregelt
    else
      let unschaedlich := if m.zweck = .ferienbetreuung then .ja else m.beeintraechtigtNicht
      let kurzErfuellt := (Wertung.ofBool m.einvernehmenSchulleitung).und unschaedlich
      let dauer := hoechstensDreiMonate m.erster m.letzter
      let kurz := dauer.und kurzErfuellt
      let lang := dauer.nicht.und
        (if m.bewilligungBildungsdirektion then (if kurzErfuellt = .ja then .ja else .offen) else .nein)
      match kurz.oder lang with
      | .ja => .zulaessig
      | .nein => .unzulaessig
      | .offen =>
        if m.bewilligungBildungsdirektion && decide (kurzErfuellt = .ja) then .zulaessig else .offen

/-- Wer die Widmung aufhebt. -/
inductive Aufhebung where
  /-- Der gesetzliche Schulerhalter, mit Bewilligung der Bildungsdirektion (Abs 5 Satz 1). -/
  | erhalter (bewilligung : Bool)
  /-- Die Bildungsdirektion von Amts wegen (Abs 5 Satz 2). -/
  | vonAmtsWegen
deriving DecidableEq, Repr

/-- Abs 2 und 5: Kann die Widmung für Schulzwecke aufgehoben werden? Zum Betrieb einer überwiegend nach dem Lehrplan einer
    allgemein bildenden Pflichtschule geführten Privatschule nie. Der Schulerhalter braucht die Bewilligung der
    Bildungsdirektion und die Räume müssen entbehrlich oder nicht mehr geeignet sein; von Amts wegen kommt nur die fehlende
    Eignung in Betracht. `ja` heißt, dass aufgehoben werden kann, nicht dass es muss.
    @key 20000173/p53/abs2/satz4
    @key 20000173/p53/abs5 -/
def widmungAufhebbar (fuerPflichtschulPrivatschule : Bool) (weg : Aufhebung) (entbehrlich nichtGeeignet : Wertung) : Wertung :=
  if fuerPflichtschulPrivatschule then .nein
  else match weg with
    | .erhalter true => entbehrlich.oder nichtGeeignet
    | .erhalter false => .nein
    | .vonAmtsWegen => nichtGeeignet

/-- Abs 6: Ist die Auslagerung des Unterrichts zulässig? `tage` zählt ab dem ersten Tag; `geeignet` betrifft die anderen Gebäude.
    @key 20000173/p53/abs6/satz1 -/
def auslagerung (stichtag : Datum) (tage : Nat) (unbenutzbar geeignet keineGefaehrdung zumutbar : Wertung) : Option Wertung :=
  if Datum.lt stichtag giltAb then none
  else some (if 28 < tage then .nein else ((unbenutzbar.und geeignet).und keineGefaehrdung).und zumutbar)

/-- Eine überwiegend nach dem Lehrplan einer allgemein bildenden Pflichtschule geführte Privatschule ist nie zulässig, auch mit Bewilligung. -/
theorem privatschule_nie (s : Datum) (m : Mitverwendung) (hz : m.zweck = .pflichtschulPrivatschule) :
    mitverwendung s m ≠ some .zulaessig := by
  unfold mitverwendung
  split
  · simp
  · simp

/-- Eine Mitverwendung im Einvernehmen, ohne Beeinträchtigung, zwei Monate lang. -/
def musterMitverwendung : Mitverwendung :=
  { zweck := .schulfremd, erster := ⟨2027, 3, 1⟩, letzter := ⟨2027, 4, 30⟩, katastrophe := false, einvernehmenSchulleitung := true,
    beeintraechtigtNicht := .ja, bewilligungBildungsdirektion := false,
    durchVerordnungZugelassen := false }

/-- Eine Privatschule nach dem Lehrplan einer allgemein bildenden Pflichtschule mit Bewilligung. -/
def beispielPrivatschule : Mitverwendung :=
  { musterMitverwendung with
    zweck := Zweck.pflichtschulPrivatschule
    bewilligungBildungsdirektion := true }

example : mitverwendung ⟨2027, 1, 1⟩ beispielPrivatschule ≠ some .zulaessig := privatschule_nie _ _ rfl
example : mitverwendung ⟨2027, 1, 1⟩ musterMitverwendung = some .zulaessig ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with letzter := ⟨2027, 5, 31⟩ } = some .zulaessig ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with letzter := ⟨2027, 6, 1⟩ } = some .offen ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with letzter := ⟨2027, 6, 2⟩ } = some .unzulaessig ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with letzter := ⟨2027, 6, 2⟩, bewilligungBildungsdirektion := true }
      = some .zulaessig ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with einvernehmenSchulleitung := false } = some .unzulaessig ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with beeintraechtigtNicht := .offen } = some .offen ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with zweck := .ferienbetreuung, beeintraechtigtNicht := .offen }
      = some .zulaessig ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with katastrophe := true } = some .nichtGeregelt ∧
    mitverwendung ⟨2018, 8, 31⟩ musterMitverwendung = none ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with letzter := ⟨2027, 2, 28⟩ } = none := by decide
example : widmungAufhebbar false (.erhalter true) .ja .nein = .ja ∧ widmungAufhebbar false (.erhalter true) .nein .ja = .ja ∧
    widmungAufhebbar false (.erhalter true) .nein .nein = .nein ∧ widmungAufhebbar false (.erhalter false) .ja .ja = .nein ∧
    widmungAufhebbar false .vonAmtsWegen .ja .nein = .nein ∧ widmungAufhebbar false .vonAmtsWegen .nein .ja = .ja ∧
    widmungAufhebbar false .vonAmtsWegen .nein .offen = .offen ∧
    widmungAufhebbar true (.erhalter true) .ja .ja = .nein := by decide
-- Kurz, ohne Einvernehmen: auch eine Bewilligung hilft nicht. Lang mit Bewilligung ohne Einvernehmen: offen.
example : mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with
      einvernehmenSchulleitung := false, beeintraechtigtNicht := .nein, bewilligungBildungsdirektion := true }
      = some .unzulaessig ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with
      letzter := ⟨2027, 12, 31⟩, einvernehmenSchulleitung := false, bewilligungBildungsdirektion := true } = some .offen ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with
      letzter := ⟨2027, 6, 1⟩, bewilligungBildungsdirektion := true } = some .zulaessig ∧
    mitverwendung ⟨2027, 1, 1⟩ { musterMitverwendung with
      einvernehmenSchulleitung := false, durchVerordnungZugelassen := true } = some .zulaessig := by decide
example : auslagerung ⟨2027, 1, 1⟩ 28 .ja .ja .ja .ja = some .ja ∧ auslagerung ⟨2027, 1, 1⟩ 29 .ja .ja .ja .ja = some .nein ∧
    auslagerung ⟨2027, 1, 1⟩ 7 .ja .nein .ja .ja = some .nein ∧ auslagerung ⟨2027, 1, 1⟩ 7 .ja .ja .nein .ja = some .nein ∧
    auslagerung ⟨2027, 1, 1⟩ 7 .ja .ja .ja .offen = some .offen ∧
    auslagerung ⟨2018, 8, 31⟩ 7 .ja .ja .ja .ja = none := by decide

end AustrianLawLean.StmkPflSchErhG.Schulliegenschaften
