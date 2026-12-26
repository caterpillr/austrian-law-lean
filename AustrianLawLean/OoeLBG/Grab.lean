import AustrianLawLean.BgldLBG.Grab

/-!
# Oö. Leichenbestattungsgesetz 1985: Bestattungsart, Urne, Asche und Enterdigung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Leichenbestattungsgesetz 1985, Gesetzesnummer 10000224, Fassung vom 25. Dezember 2026, CC BY 4.0. § 17
(`LOO40024876`), § 20 (`LOO40024878`), § 21 (`LOO40024879`), § 21a (`LOO40024880`), alle in Kraft seit 19. April 2024;
§ 26 (`LOO12002821`, in Kraft seit 20. April 1985).

**§ 17 Abs 2:** „Bestattungsart und Bestattungsort richten sich nach dem Willen der bzw. des Verstorbenen. Liegt kein
eindeutig erkennbarer Wille der bzw. des Verstorbenen vor oder ist er nicht durchführbar, steht der Person die Festlegung von
Bestattungsart und Bestattungsort zu, die auf Grund der Verpflichtung gemäß § 15 Abs. 2 und 4 die Bestattung tatsächlich
besorgt.“

**§ 21 Abs 4:** „Die Beisetzung einer Urne in einem Gewässer ist nur zulässig, wenn 1. sich der Friedhof oder Urnenhain
unmittelbar am Ufer eines fließenden Gewässers befindet und die Urne von dort aus in das Gewässer versenkt wird und 2. auf
Grund der Beschaffenheit der Urne und des Gewässers ein unmittelbares, vollständiges Absinken der Urne gewährleistet ist und
3. die Urne aus rasch wasserlöslichem Material besteht.“ Abs 5: „Das Verstreuen von Leichenasche ist nur auf einer dafür
vorgesehenen Wiese eines Friedhofs oder eines Urnenhains zulässig.“

**§ 21a Abs 4:** „Ein Versenken der Urne in ein Gewässer oder Verstreuen der Asche ist nicht zulässig.“

**§ 26 Abs 2:** „Der Bürgermeister hat die Enterdigung zu bewilligen, wenn sanitätspolizeiliche Bedenken nicht
entgegenstehen.“

## Geltungsbeginn

§§ 17, 20, 21 und 21a gelten in dieser Fassung seit 19. April 2024, § 26 seit 20. April 1985. Davor (`LOO40012383`) war bei
Uneinigkeit der Angehörigen zu beerdigen und die nächsten Angehörigen bestimmten die Art. Die Funktionen sagen für Tage vor
der jeweiligen Fassung nichts (`none`).

## Rechnung (Lesarten)

* Teilasche: § 21a Abs 5 verbietet für die entnommene Teilmenge das Verstreuen außerhalb einer Anlage nur an allgemein
  zugänglichen Orten, § 21 Abs 5 und § 21a Abs 4 verbieten das Verstreuen der Asche außerhalb ganz. Ob die Teilmenge an einem
  nicht zugänglichen Ort verstreut werden darf, ist offen; `teilascheOrtVerboten` sagt darüber nichts.

* § 21a Abs 1 verlangt für die Bewilligung, dass „die antragstellende Person und die Umstände der beabsichtigten Beisetzung
  oder Aufbewahrung erwarten lassen, dass die Urne pietät- und würdevoll behandelt wird“; das ist eine Wertung.
* § 26 Abs 2 bindet den Bürgermeister („hat … zu bewilligen“): Stehen keine Bedenken entgegen, ist zu bewilligen. Eine
  Mindestruhefrist nennt das Gesetz dort nicht; die Friedhofsordnung (§ 34 Abs 2) ist nicht modelliert.

**Befund:** Ohne eindeutigen Willen legt nur fest, wer als nächste Angehörige oder nächster Angehöriger bestattet, nicht etwa
ein Freund, der alles organisiert (`ooe_wer_festlegt`).

## Rechtsprechung

OGH 27. 10. 1999, 7Ob225/99k (ECLI:AT:OGH0002:1999:0070OB00225.99K.1027.000): behandelt neben dem zivilrechtlichen
Bestimmungsrecht der Angehörigen über den Leichnam § 17 in der damaligen Fassung. Die heutige Fassung nennt die besorgende
Person; die Entscheidung ist nicht modelliert. Abfragen am 25. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem
Gesetzesnamen (keine Rechtssätze) sowie nach ‚Enterdigung‘.

## Nicht modelliert

* §§ 1 bis 14 (Totenbeschau, Obduktion; § 10 Abs 5 nur die Reihenfolge, `festlegungsberechtigt`), § 15 und § 16 (Fristen in
  `OoeLBG/Fristen.lean`, Aufbahrung), § 17 Abs 1.
* § 18, § 26 Abs 3, das zivilrechtliche Totenfürsorgerecht; § 18 Abs 2 bis 4 (Totenbeschauschein, Begräbnisstätte außerhalb eines Friedhofs), § 19, § 20 Abs 1 bis 4, § 21 Abs 1 bis 3,
  § 21a Abs 2 und 3 (Ausfolgung der Urne).
* §§ 22 bis 25, 27 bis 29 (Überführung), §§ 30 bis 38b (Bestattungsanlagen, Friedhofsordnung, Behörden), §§ 40 bis 42.
-/

-- Modultabelle: §§ 17, 20 Abs 5, 21, 21a, 26 Oö. Leichenbestattungsgesetz 1985 | `wasser_nur_am_ufer`, `enterdigung_gebunden`

namespace AustrianLawLean.OoeLBG.Grab

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten der Fassung der §§ 17 bis 21a. -/
def inKraft : Datum := ⟨2024, 4, 19⟩

/-- Inkrafttreten des § 26. -/
def inKraft26 : Datum := ⟨1985, 4, 20⟩

/-- Ergebnis nur für Tage ab `ab`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

/-- Die Bestattungsart (§ 17 Abs 1). -/
inductive Art where
  | erde
  | feuer
  deriving DecidableEq, Repr

/-- Wer die Art festlegt (§ 17 Abs 2). -/
inductive Festlegung where
  /-- Der eindeutig erkennbare, durchführbare Wille der oder des Verstorbenen. -/
  | wille (a : Art)
  /-- Die Person, die die Bestattung tatsächlich besorgt. -/
  | besorgende
  deriving DecidableEq, Repr

/-- Die nächsten Angehörigen nach § 10 Abs 5 (Gruppen in der Reihenfolge, in der § 15 Abs 4 die Pflicht auferlegt).
    **Lesart:** Die Nachkommen gehen den Vorfahren vor (§ 10 Abs 5 Satz 2 für Meinungsverschiedenheiten). -/
inductive Naechste where
  | ehegatteOderPartner
  | nachkommen
  | vorfahren
  | geschwister
  deriving DecidableEq, Repr

def naechsteReihenfolge : List Naechste := [.ehegatteOderPartner, .nachkommen, .vorfahren, .geschwister]

/-- § 15 Abs 2 und 4, § 17 Abs 2: Ohne eindeutigen Willen legt die erste vorhandene Person fest, die die Bestattung besorgt;
    andere, etwa Freunde, haben das Recht nicht. -/
def festlegungsberechtigt (besorgt : Naechste → Bool) : Option Naechste := naechsteReihenfolge.find? besorgt

/-- § 17 Abs 2: Unter den Nächsten gilt die Reihenfolge des § 10 Abs 5; niemand davon: `none`. -/
theorem ooe_wer_festlegt :
    festlegungsberechtigt (fun _ => true) = some .ehegatteOderPartner ∧
    festlegungsberechtigt (fun n => n != .ehegatteOderPartner) = some .nachkommen ∧
    festlegungsberechtigt (fun n => n == .vorfahren || n == .geschwister) = some .vorfahren ∧
    festlegungsberechtigt (fun n => n == .geschwister) = some .geschwister ∧
    festlegungsberechtigt (fun _ => false) = none := by decide

/-- § 17 Abs 2. `wille`: eindeutig erkennbarer Wille; `durchfuehrbar`: ob er durchführbar ist. -/
def festlegung (stichtag : Datum) (wille : Option Art) (durchfuehrbar : Bool) : Option Festlegung :=
  ab inKraft stichtag <|
    match wille with
    | some a => if durchfuehrbar then .wille a else .besorgende
    | none => .besorgende

/-- Was bestattet wird (§ 17 Abs 3). -/
inductive Bestattetes where
  | totOderFehlgeburt
  /-- Leichenteile und abgetrennte menschliche Körperteile. -/
  | koerperteil
  /-- Eine andere Leiche: § 17 Abs 3 und 4 sagen dazu nichts. -/
  | leiche
  deriving DecidableEq, Repr

/-- § 17 Abs 3 und 4: Darf es zusammen mit einer anderen Leiche bestattet werden? Tot- oder Fehlgeburten, Leichenteile und
abgetrennte Körperteile dürfen in Sammelbestattung, aber nicht mit einer anderen Leiche; Ausnahme: Tot- oder Fehlgeburt mit
der gemeinsam verstorbenen Mutter. `none` für eine andere Leiche (nicht geregelt). -/
def gemeinsamMitAndererLeiche (stichtag : Datum) (was : Bestattetes) (mitVerstorbenerMutter : Bool) : Option Bool :=
  match was with
  | .totOderFehlgeburt => ab inKraft stichtag mitVerstorbenerMutter
  | .koerperteil => ab inKraft stichtag false
  | .leiche => none

/-- § 21 Abs 1, 4 und 5: was auf einem Friedhof oder in einer Urnenstätte mit Urne oder Asche zulässig ist. -/
structure Gewaesser where
  /-- Friedhof oder Urnenhain unmittelbar am Ufer, Versenken von dort. -/
  amUfer : Bool
  fliessend : Bool
  /-- Unmittelbares, vollständiges Absinken gewährleistet. -/
  sinkt : Bool
  /-- Urne aus rasch wasserlöslichem Material. -/
  wasserloeslich : Bool

/-- § 21 Abs 4: Steht das Gesetz der Beisetzung der Urne im Gewässer nicht entgegen (alle Voraussetzungen zusammen)? `false`:
unzulässig. `true` sagt nur, dass dieses Verbot nicht greift. -/
def wasserStehtNichtEntgegen (stichtag : Datum) (g : Gewaesser) : Option Bool :=
  ab inKraft stichtag (g.amUfer && g.fliessend && g.sinkt && g.wasserloeslich)

/-- § 21 Abs 5: Verstreuen der Asche ist nur auf einer dafür vorgesehenen Wiese eines Friedhofs oder Urnenhains zulässig.
`false`: unzulässig; `true` sagt nur, dass dieses Verbot nicht greift. -/
def wieseStehtNichtEntgegen (stichtag : Datum) (vorgeseheneWieseAufAnlage : Bool) : Option Bool :=
  ab inKraft stichtag vorgeseheneWieseAufAnlage

/-- Ergebnis für die Urne außerhalb einer Bestattungsanlage (§ 21a Abs 1). -/
inductive Aussen where
  /-- Die Bewilligung liegt schon vor. -/
  | bewilligt
  | bewilligungZuErteilen
  | ohneBewilligungUnzulaessig
  | zuVersagen
  | offen
  deriving DecidableEq, Repr

/-- Stand des Antrags nach § 21a Abs 1. -/
inductive Antragsstand where
  | keine
  | beantragt
  | erteilt
  deriving DecidableEq, Repr

/-- § 21a Abs 1: `allgemeinZugaenglich` schließt die Bewilligung aus, auch bei offener Pietätsprognose; eine erteilte Bewilligung
gilt (die Behörde hat beides geprüft). -/
def urneAussen (stichtag : Datum) (stand : Antragsstand) (allgemeinZugaenglich : Bool) (pietaetvoll : Wertung) : Option Aussen :=
  ab inKraft stichtag <|
    match stand with
    | .keine => .ohneBewilligungUnzulaessig
    | .erteilt => .bewilligt
    | .beantragt =>
      if allgemeinZugaenglich then .zuVersagen
      else match pietaetvoll with
        | .ja => .bewilligungZuErteilen
        | .nein => .zuVersagen
        | .offen => .offen

/-- § 21a Abs 4: Außerhalb einer Bestattungsanlage darf weder versenkt noch verstreut werden. -/
def versenkenOderVerstreuenAussen (stichtag : Datum) : Option Bool :=
  ab inKraft stichtag false

/-- Wer eine Teilmenge der Asche verlangen kann (§ 20 Abs 5). -/
inductive Verlangt where
  | ehegatte
  | partner
  | lebensgefaehrte
  | kind
  | elternteil
  | andere
  deriving DecidableEq, Repr

/-- § 20 Abs 5: Teilaschenentnahme, wenn die oder der Verstorbene nicht Gegenteiliges angeordnet hat. Das Unternehmen „kann“:
`true` heißt, dass die Entnahme zulässig ist. -/
def teilascheZulaessig (stichtag : Datum) (gegenteiligeAnordnung : Bool) (wer : Verlangt) : Option Bool :=
  ab inKraft stichtag (!gegenteiligeAnordnung && wer != .andere)

/-- § 21a Abs 5: Die entnommene Teilmenge darf außerhalb einer Anlage nicht an allgemein zugänglichen Orten aufbewahrt,
vergraben oder verstreut werden. `false` heißt nur, dass dieses Verbot nicht greift. -/
def teilascheOrtVerboten (stichtag : Datum) (allgemeinZugaenglich : Bool) : Option Bool :=
  ab inKraft stichtag allgemeinZugaenglich

/-- Ergebnis eines Antrags auf Enterdigung (§ 26). -/
inductive Enterdigung where
  | behoerdlich
  | zuBewilligen
  | zuVersagen
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 1 und 2. -/
def enterdigung (stichtag : Datum) (behoerdlich : Bool) (bedenken : Wertung) : Option Enterdigung :=
  ab inKraft26 stichtag <|
    if behoerdlich then .behoerdlich
    else match bedenken with
      | .nein => .zuBewilligen
      | .ja => .zuVersagen
      | .offen => .offen

/-! ## Sätze -/

/-- Am Gewässer: Fehlt eine einzige Voraussetzung des § 21 Abs 4, ist die Beisetzung unzulässig. -/
theorem wasser_nur_am_ufer (stichtag : Datum) (g : Gewaesser) (h : wasserStehtNichtEntgegen stichtag g = some true) :
    g.amUfer = true ∧ g.fliessend = true ∧ g.sinkt = true ∧ g.wasserloeslich = true := by
  unfold wasserStehtNichtEntgegen ab at h
  split at h
  · simp only [Option.some.injEq, Bool.and_eq_true] at h
    exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩
  · simp at h

/-- Anwendung: alle Voraussetzungen erfüllt. -/
example : (⟨true, true, true, true⟩ : Gewaesser).amUfer = true :=
  (wasser_nur_am_ufer ⟨2026, 1, 1⟩ ⟨true, true, true, true⟩ (by decide)).1

/-- Jede der vier Voraussetzungen fehlt einmal. -/
theorem wasser_faelle_ooe :
    wasserStehtNichtEntgegen ⟨2026, 1, 1⟩ ⟨true, true, true, true⟩ = some true ∧
    wasserStehtNichtEntgegen ⟨2026, 1, 1⟩ ⟨false, true, true, true⟩ = some false ∧
    wasserStehtNichtEntgegen ⟨2026, 1, 1⟩ ⟨true, false, true, true⟩ = some false ∧
    wasserStehtNichtEntgegen ⟨2026, 1, 1⟩ ⟨true, true, false, true⟩ = some false ∧
    wasserStehtNichtEntgegen ⟨2026, 1, 1⟩ ⟨true, true, true, false⟩ = some false ∧
    wasserStehtNichtEntgegen ⟨2024, 4, 18⟩ ⟨true, true, true, true⟩ = none := by decide

/-- Bestimmung der Art: der Wille, sonst (auch wenn er nicht durchführbar ist) die besorgende Person. -/
theorem festlegung_faelle :
    festlegung ⟨2026, 1, 1⟩ (some .feuer) true = some (.wille .feuer) ∧
    festlegung ⟨2026, 1, 1⟩ (some .erde) false = some .besorgende ∧
    festlegung ⟨2026, 1, 1⟩ none true = some .besorgende ∧
    festlegung ⟨2024, 4, 18⟩ (some .erde) true = none := by decide

/-- § 26 bindet: Ohne Bedenken ist zu bewilligen, mit Bedenken zu versagen. -/
theorem enterdigung_gebunden (stichtag : Datum) (h : Datum.le inKraft26 stichtag = true) :
    enterdigung stichtag false .nein = some .zuBewilligen ∧ enterdigung stichtag false .ja = some .zuVersagen := by
  simp [enterdigung, ab, h]

/-- Anwendung des Satzes, dazu die offene Wertung, die behördliche Anordnung und ein Tag vor dem Gesetz. -/
example : enterdigung ⟨2000, 1, 1⟩ false .nein = some .zuBewilligen := (enterdigung_gebunden _ (by decide)).1

theorem enterdigung_faelle_ooe :
    enterdigung ⟨2026, 1, 1⟩ false .offen = some .offen ∧ enterdigung ⟨2026, 1, 1⟩ true .ja = some .behoerdlich ∧
    enterdigung ⟨1985, 4, 19⟩ false .nein = none := by decide

/-- Urne außerhalb der Anlage: ohne Bewilligung unzulässig; an allgemein zugänglichem Ort zu versagen, auch bei offener
Prognose. -/
theorem urne_aussen :
    urneAussen ⟨2026, 1, 1⟩ .keine false .ja = some .ohneBewilligungUnzulaessig ∧
    urneAussen ⟨2026, 1, 1⟩ .erteilt false .offen = some .bewilligt ∧
    urneAussen ⟨2026, 1, 1⟩ .beantragt true .offen = some .zuVersagen ∧
    urneAussen ⟨2026, 1, 1⟩ .beantragt false .ja = some .bewilligungZuErteilen ∧
    urneAussen ⟨2026, 1, 1⟩ .beantragt false .nein = some .zuVersagen ∧
    urneAussen ⟨2026, 1, 1⟩ .beantragt false .offen = some .offen := by decide

/-- Asche: Verstreuen nur auf der dafür vorgesehenen Wiese, außerhalb der Anlage weder Versenken noch Verstreuen; die
Teilmenge für nahe Angehörige nur ohne gegenteilige Anordnung. -/
theorem asche_faelle :
    wieseStehtNichtEntgegen ⟨2026, 1, 1⟩ true = some true ∧ wieseStehtNichtEntgegen ⟨2026, 1, 1⟩ false = some false ∧
    versenkenOderVerstreuenAussen ⟨2026, 1, 1⟩ = some false ∧
    teilascheZulaessig ⟨2026, 1, 1⟩ false .kind = some true ∧ teilascheZulaessig ⟨2026, 1, 1⟩ true .kind = some false ∧
    teilascheZulaessig ⟨2026, 1, 1⟩ false .andere = some false ∧
    teilascheOrtVerboten ⟨2026, 1, 1⟩ true = some true ∧ teilascheOrtVerboten ⟨2026, 1, 1⟩ false = some false ∧
    gemeinsamMitAndererLeiche ⟨2026, 1, 1⟩ .totOderFehlgeburt true = some true ∧
    gemeinsamMitAndererLeiche ⟨2026, 1, 1⟩ .totOderFehlgeburt false = some false ∧
    gemeinsamMitAndererLeiche ⟨2026, 1, 1⟩ .koerperteil true = some false ∧
    gemeinsamMitAndererLeiche ⟨2026, 1, 1⟩ .leiche false = none := by decide

/-- Vor dem 19. April 2024 keine Antwort. -/
example : wieseStehtNichtEntgegen ⟨2024, 4, 18⟩ true = none ∧ urneAussen ⟨2024, 4, 18⟩ .keine false .ja = none ∧
    versenkenOderVerstreuenAussen ⟨2024, 4, 18⟩ = none := by decide

end AustrianLawLean.OoeLBG.Grab
