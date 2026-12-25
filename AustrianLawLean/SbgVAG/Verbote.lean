import AustrianLawLean.SbgVAG.Anmeldung

/-!
# Salzburger Veranstaltungsgesetz 2026: Verbotene Veranstaltungen, Spielapparate und die Bezeichnung der Festspiele (§§ 22, 24)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20001596, gelesen am 25. Dezember 2026: § 22 (`LSB40030566`), § 24
(`LSB40030568`). CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 22 Abs 1: „Verboten sind:“ (lit a) „die Durchführung von Experimenten, durch die teilnehmende Personen der Veranstaltung
gefährdet werden können“; (lit b) „das Aufstellen und der Betrieb von Geldspielapparaten und von Spielapparaten, die eine
verrohende Wirkung ausüben oder das sittliche Empfinden erheblich verletzen. Eine verrohende Wirkung ist jedenfalls anzunehmen,
wenn Gegenstand des Spieles die in naturalistischer Weise dargestellte Tötung oder Verletzung von Menschen ist. Vom Verbot
ausgenommen sind Warenausspielungen im Sinn des § 4 Abs 3 GSpG“; (lit c) „Schaum- und Styroporparties.“

§ 22 Abs 2: „Geldspielapparate im Sinn dieses Gesetzes sind alle Spielapparate, mit denen um vermögenswerte Gewinne oder
Verluste gespielt wird, unabhängig davon, ob die Entscheidung über Gewinn oder Verlust vom Zufall abhängt oder vom Spieler
beeinflusst werden kann und die weder dem Glücksspielgesetz noch dem Salzburger Glücksspielautomatengesetz unterliegen.
Freispiele gelten nicht als Gewinn.“

§ 22 Abs 3: „Als Geldspielapparate im Sinn dieses Gesetzes gelten auch Spielapparate, bei denen das Spielergebnis
ausschließlich oder überwiegend vom Zufall abhängt, wenn sie nach ihrer Art und ihren Vorrichtungen, insbesondere
Aufzählungsvorrichtungen, zur Verwendung als Geldspielapparate geeignet sind.“

§ 24 Abs 1: „Für andere als die vom Salzburger Festspielfonds selbst oder unter seiner Mitwirkung abgehaltenen Veranstaltungen
darf die Bezeichnung“ ‚Salzburger Festspiele‘ „oder eine andere, mit dieser verwechselbare Bezeichnung nicht verwendet werden.
Von diesem Verbot kann die Landesregierung Ausnahmen gewähren, wenn die Veranstaltung nicht während der Zeit vom 15. Juni bis
15. September abgehalten wird und ihre Bezeichnung den Interessen der Salzburger Festspiele nicht abträglich ist.“

## Geltungsbeginn

Das Gesetz gilt seit 1. Mai 2026 (§ 33 Abs 1). Für Tage davor geben die Funktionen `none`.

## Rechtsprechung

Am 25. Dezember 2026 im RIS gesucht (VwGH, LVwG, VfGH; ‚Salzburger Veranstaltungsgesetz Spielapparate‘): keine Rechtssätze.

## Annahmen und Lesarten

1. **Warenausspielungen (§ 22 Abs 1 lit b letzter Satz):** Vom Verbot als Geldspielapparat sind sie ausgenommen. Ob die
   Ausnahme auch einen verrohenden oder das sittliche Empfinden verletzenden Apparat erfasst, ist offen (der Satz steht am
   Ende der lit und unterscheidet nicht; nach dem Zweck betrifft er die Geldspielapparate): `offen`.
2. **Abs 2 und 3:** Die Unterstellung unter das Glücksspielgesetz bzw. das Salzburger Glücksspielautomatengesetz ist eine Tatsache.
   Abs 3 setzt voraus, dass der Apparat diesen Gesetzen nicht unterliegt (**Lesart**: er gilt „auch“ als Geldspielapparat „im Sinn
   dieses Gesetzes“, der nach Abs 2 nicht unter diese Gesetze fällt).
3. **15. Juni bis 15. September (§ 24 Abs 1):** Beide Tage zählen. Dauert die Veranstaltung mehrere Tage und berührt einer davon den
   Zeitraum, scheidet die Ausnahme aus (**Lesart**).

## Befunde

* Ein Apparat, mit dem nur um Freispiele gespielt wird, ist nach Abs 2 kein Geldspielapparat; er kann es nach Abs 3 dennoch sein,
  wenn er zufallsabhängig und zur Verwendung als Geldspielapparat geeignet ist.

## Nicht modelliert

* § 23 (Karfreitag und 24. Dezember: `AustrianLawLean.SbgVAG.Anmeldung.verbotenNachAbs1`; Trauer: Ermessen der Landesregierung).
* § 24 Abs 2 (Anhörung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 und 24 Salzburger Veranstaltungsgesetz 2026 | `spielapparat_faelle`, `warenausspielung_nie_ja`, `festspiele_zeitraum`

namespace AustrianLawLean.SbgVAG.Verbote

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgVAG.Anmeldung (geltungsbeginn)

/-- Die Merkmale eines Spielapparats. -/
structure Apparat where
  /-- Es wird um vermögenswerte Gewinne oder Verluste gespielt (Freispiele zählen nicht). -/
  vermoegenswert : Bool
  /-- Unterliegt dem Glücksspielgesetz oder dem Salzburger Glücksspielautomatengesetz. -/
  gluecksspielrecht : Bool
  /-- Ergebnis ausschließlich oder überwiegend vom Zufall abhängig (Abs 3). -/
  zufall : Wertung
  /-- Nach Art und Vorrichtungen zur Verwendung als Geldspielapparat geeignet (Abs 3). -/
  geeignet : Wertung
  /-- Gegenstand ist die naturalistisch dargestellte Tötung oder Verletzung von Menschen. -/
  menschengewalt : Bool
  /-- Übt sonst eine verrohende Wirkung aus. -/
  verrohend : Wertung
  /-- Verletzt das sittliche Empfinden erheblich. -/
  sittlich : Wertung
  /-- Warenausspielung im Sinn des § 4 Abs 3 GSpG. -/
  warenausspielung : Bool
  deriving Repr

/-- § 22 Abs 2 und 3: Geldspielapparat. -/
def geldspielapparat (a : Apparat) : Wertung :=
  if a.gluecksspielrecht then .nein
  else Wertung.oder (Wertung.ofBool a.vermoegenswert) (Wertung.und a.zufall a.geeignet)

/-- § 22 Abs 1 lit b: Sind Aufstellen und Betrieb verboten? -/
def apparatVerboten (tag : Datum) (a : Apparat) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    let inhalt := Wertung.oder (Wertung.oder (Wertung.ofBool a.menschengewalt) a.verrohend) a.sittlich
    some (if a.warenausspielung then (if inhalt == .nein then .nein else .offen)
      else Wertung.oder (geldspielapparat a) inhalt)
  else none

/-- Die Art der Darbietung bei den sonstigen Verboten des § 22 Abs 1. -/
inductive Darbietung where
  | experiment (gefaehrdetTeilnehmende : Wertung)
  | schaumparty
  | styroporparty
  | andere
  deriving Repr

/-- § 22 Abs 1 lit a und c: verboten? `.nein` heißt nur: nicht nach lit a oder c. -/
def darbietungVerboten (tag : Datum) (d : Darbietung) : Option Wertung :=
  if Datum.le geltungsbeginn tag then
    some (match d with
      | .experiment g => g
      | .schaumparty | .styroporparty => .ja
      | .andere => .nein)
  else none

/-- Ergebnis zur Bezeichnung nach § 24 Abs 1. -/
inductive Bezeichnung where
  /-- Das Verbot gilt nicht: Veranstaltung des Festspielfonds oder unter seiner Mitwirkung. -/
  | frei
  /-- Keine verwechselbare Bezeichnung: nicht geregelt. -/
  | nichtBetroffen
  /-- Verboten; die Landesregierung kann eine Ausnahme gewähren. -/
  | verbotenAusnahmeMoeglich
  /-- Verboten; eine Ausnahme scheidet aus. -/
  | verbotenOhneAusnahme
  /-- Verboten; ob eine Ausnahme möglich ist, hängt an der offenen Abträglichkeit. -/
  | verbotenAusnahmeOffen
  /-- Ob die Bezeichnung verwechselbar ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Liegt der Tag (Monat und Tag) im Zeitraum vom 15. Juni bis 15. September? -/
def imFestspielzeitraum (d : Datum) : Bool :=
  (d.monat == 6 && decide (15 ≤ d.tag)) || d.monat == 7 || d.monat == 8 || (d.monat == 9 && decide (d.tag ≤ 15))

/-- § 24 Abs 1: `verwechselbar` ist die Bezeichnung ‚Salzburger Festspiele‘ oder eine damit verwechselbare; `tage` die Tage der
Veranstaltung; `abtraeglich` die Wertung, ob die Bezeichnung den Interessen der Festspiele abträglich ist. -/
def bezeichnung (tage : List Datum) (vomFestspielfonds : Bool) (verwechselbar abtraeglich : Wertung) : Option Bezeichnung :=
  if tage.all (Datum.le geltungsbeginn) && !tage.isEmpty then
    if vomFestspielfonds then some .frei
    else match verwechselbar with
      | .nein => some .nichtBetroffen
      | .offen => some .offen
      | .ja => some (if tage.any imFestspielzeitraum then .verbotenOhneAusnahme
          else match abtraeglich with
            | .ja => .verbotenOhneAusnahme
            | .nein => .verbotenAusnahmeMoeglich
            | .offen => .verbotenAusnahmeOffen)
  else none

/-! ## Beispiele und Sätze -/

/-- Der Tag der Beispiele. -/
def heute : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- Ein Flipperautomat ohne Gewinn und ohne Bedenken. -/
def beispielFlipper : Apparat :=
  { vermoegenswert := false, gluecksspielrecht := false, zufall := .nein, geeignet := .nein, menschengewalt := false,
    verrohend := .nein, sittlich := .nein, warenausspielung := false }

/-- § 22 Abs 1 lit b: die einzelnen Gründe, je allein. -/
theorem spielapparat_faelle :
    apparatVerboten heute beispielFlipper = some .nein ∧
    apparatVerboten heute { beispielFlipper with vermoegenswert := true } = some .ja ∧
    apparatVerboten heute { beispielFlipper with vermoegenswert := true, gluecksspielrecht := true } = some .nein ∧
    apparatVerboten heute { beispielFlipper with zufall := .ja, geeignet := .ja } = some .ja ∧
    apparatVerboten heute { beispielFlipper with zufall := .ja } = some .nein ∧
    apparatVerboten heute { beispielFlipper with zufall := .offen, geeignet := .ja } = some .offen ∧
    apparatVerboten heute { beispielFlipper with menschengewalt := true } = some .ja ∧
    apparatVerboten heute { beispielFlipper with verrohend := .ja } = some .ja ∧
    apparatVerboten heute { beispielFlipper with sittlich := .offen } = some .offen ∧
    apparatVerboten ⟨2026, 4, 30⟩ beispielFlipper = none := by
  decide +kernel

/-- § 22 Abs 1 lit b letzter Satz: Eine Warenausspielung ist nie allein als Geldspielapparat verboten; das Ergebnis ist nie `ja`. -/
theorem warenausspielung_nie_ja (tag : Datum) (a : Apparat) (h : a.warenausspielung = true) :
    apparatVerboten tag a ≠ some .ja := by
  unfold apparatVerboten
  split
  · simp only [ne_eq, Option.some.injEq]
    split <;> simp
  · simp

example : apparatVerboten heute { beispielFlipper with vermoegenswert := true, warenausspielung := true } = some .nein := by
  decide +kernel

example : apparatVerboten heute { beispielFlipper with menschengewalt := true, warenausspielung := true } = some .offen := by
  decide +kernel

/-- § 22 Abs 1 lit a und c. -/
theorem darbietungen :
    darbietungVerboten heute .schaumparty = some .ja ∧ darbietungVerboten heute .styroporparty = some .ja ∧
    darbietungVerboten heute (.experiment .ja) = some .ja ∧ darbietungVerboten heute (.experiment .nein) = some .nein ∧
    darbietungVerboten heute .andere = some .nein ∧ darbietungVerboten ⟨2026, 4, 30⟩ .schaumparty = none := by
  decide +kernel

/-- § 24 Abs 1: die Ränder des Zeitraums. -/
theorem festspiele_zeitraum :
    bezeichnung [⟨2027, 6, 14⟩] false .ja .nein = some .verbotenAusnahmeMoeglich ∧
    bezeichnung [⟨2027, 6, 15⟩] false .ja .nein = some .verbotenOhneAusnahme ∧
    bezeichnung [⟨2027, 9, 15⟩] false .ja .nein = some .verbotenOhneAusnahme ∧
    bezeichnung [⟨2027, 9, 16⟩] false .ja .nein = some .verbotenAusnahmeMoeglich ∧
    bezeichnung [⟨2027, 6, 14⟩, ⟨2027, 6, 15⟩] false .ja .nein = some .verbotenOhneAusnahme ∧
    bezeichnung [⟨2027, 12, 1⟩] false .ja .ja = some .verbotenOhneAusnahme ∧
    bezeichnung [⟨2027, 12, 1⟩] false .ja .offen = some .verbotenAusnahmeOffen ∧
    bezeichnung [⟨2027, 7, 1⟩] true .ja .ja = some .frei ∧
    bezeichnung [⟨2027, 7, 1⟩] false .nein .nein = some .nichtBetroffen ∧
    bezeichnung [⟨2027, 7, 1⟩] false .offen .nein = some .offen ∧
    bezeichnung [] false .ja .nein = none := by
  decide +kernel

end AustrianLawLean.SbgVAG.Verbote
