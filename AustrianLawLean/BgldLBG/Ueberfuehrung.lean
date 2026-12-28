import AustrianLawLean.BgldLBG.Grab

/-!
# Burgenländisches Leichen- und Bestattungswesengesetz 2019: Aufbahrung, Bestattungspflicht, Sarg, Urne und Überführung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Leichen- und Bestattungswesengesetz 2019, Gesetzesnummer 20001189, Fassung vom 27. Dezember
2026, CC BY 4.0. §§ 17 bis 26 (`LBG40020400`, `LBG40020401`, `LBG40020402`, `LBG40020403`, `LBG40020404`, `LBG40020405`,
`LBG40020406`, `LBG40020407`, `LBG40020408`, `LBG40020409`), alle in Kraft seit 1. Jänner 2019.

**§ 19 Abs 3 Satz 3:** „Fehlgeburten können auf Wunsch der Eltern bestattet werden.“

**§ 19 Abs 5:** „Wenn niemand zur Besorgung der Bestattung verpflichtet werden kann und die Leiche nicht gemäß § 20 Abs. 3 an
ein anatomisches Institut übergeben wird, hat jene Gemeinde die Bestattung zu besorgen, in der die oder der Verstorbene den
Hauptwohnsitz im Burgenland hatte. Besteht kein Hauptwohnsitz im Burgenland und kann auch kein anderer Hauptwohnsitz in
Österreich ermittelt werden, hat jene Gemeinde die Bestattung zu besorgen, in der die Leiche aufgefunden wurde.“

**§ 24 Abs 1 Satz 3:** „Eine Überführung vor Vorliegen des Totenbeschaubefundes ist unzulässig.“

## Geltungsbeginn

Alle Bestimmungen gelten seit 1. Jänner 2019. Jede Funktion sagt für Tage davor nichts (`none`).

## Rechnung (Lesarten)

* **§ 19 Abs 5:** Hatte die Person ihren Hauptwohnsitz nicht im Burgenland, aber in einem anderen Bundesland, nennt der Absatz
  keine Gemeinde (`nichtGeregelt`).
* **§ 20 Abs 3:** ‚binnen 48 Stunden ab Verständigung‘ in ganzen Stunden; die 48. Stunde ist noch rechtzeitig.
* **§ 23 Abs 3:** Für die Beisetzung direkt im Erdreich ist eine biologisch abbaubare, sonst eine dauerhaft luft- und
  wasserdicht verschlossene Urne zu verwenden.

## Rechtsprechung

Abfragen am 27. Dezember 2026: Suchworte ‚Leichenbestattungsgesetz‘ und ‚Bestattungswesengesetz Burgenland‘ bei Vwgh, Justiz und
Vfgh (Rechtssätze; die Treffer des Vfgh betreffen die Steiermark, Wien und das B-VG) und beim Lvwg (Entscheidungstexte: zwei zu
Tirol, eine zu § 33 Bgld. LBwG, siehe `BgldLBG.Anlagen`); nach Norm bei Vwgh und Lvwg zu §§ 10, 15 und 31 Oö. und §§ 11 und
19 Bgld. (ein Treffer, zu § 31 Oö., siehe `OoeLBG.Anlagen`). Zu den hier modellierten Bestimmungen fand sich keine Entscheidung.

## Nicht modelliert

* Die Verständigung vor der Überführung einer Urne (§ 24 Abs 5) steht in `BgldLBG.Aussen.verstaendigt`.
* § 17 Satz 1 (Zweck), § 18 Satz 3, § 19 Abs 1 und 2 (Frist und Ausnahmen: `BgldLBG.Fristen`), Abs 4 Satz 2 (Berücksichtigung
  des Willens: `BgldLBG.Grab.bestattungsart`).
* § 20 Abs 1 und 2 (Bestattungsarten: `BgldLBG.Grab`), Abs 4 (Bestätigung der Übernahme).
* § 22 Abs 3 Sätze 3 und 4, Abs 4 (Vermerk, Verzeichnis), § 23 Abs 1 und 2 (Beisetzung außerhalb: `BgldLBG.Aussen`),
  § 24 Abs 2 Satz 2 und 3, Abs 3 Satz 3, § 25 Abs 5 (Auflagen der Gemeinde), § 29 (Ausnahmen der Bezirksverwaltungsbehörde für die Kriegsgräberfürsorge): Die Antworten zu §§ 24 bis 26 gelten ohne sie.
* § 28, insbesondere Abs 2 (Gebeinekiste für Skelettreste abweichend von § 25 Abs 1).
* Was ‚ausreichende Festigkeit‘, ‚dicht schließend‘ und ‚geeignet‘ heißt: Eingaben. § 25 Abs 2 Sätze 2 und 3 (Ausstattung,
  Hygienematerial).
-/

-- Modultabelle: §§ 17 bis 26 Bgld. LBwG 2019 | `keine_ueberfuehrung_vor_befund`, `gruft_nur_metall`, `mischen_nur_ausnahmen`

namespace AustrianLawLean.BgldLBG.Ueberfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldLBG.Grab (abInKraft inKraft)

/-! ## §§ 17 bis 20: Aufbahrung, Sarg, Bestattungspflicht -/

/-- Wo aufgebahrt wird (§ 17). -/
inductive Aufbahrungsort where
  | halle
  /-- Kirche, die zum Ortsgebiet gehört. -/
  | kircheImOrtsgebiet
  /-- Bestattungsbetrieb mit gewerberechtlich genehmigter Betriebsanlage. -/
  | bestattungsbetrieb
  /-- Anderer Ort im Gemeindegebiet im Rahmen von Trauerfeierlichkeiten. -/
  | andererOrtTrauerfeier
  | sonst
  deriving DecidableEq, Repr

/-- § 17: `zugestimmt` ist die Zustimmung des Bürgermeisters (nach Anhörung der Totenbeschau); bei Bedenken ist sie zu
versagen. -/
def aufbahrungZulaessig (stichtag : Datum) (ort : Aufbahrungsort) (zugestimmt bedenken : Bool) : Option Bool :=
  abInKraft stichtag <|
    match ort with
    | .halle | .kircheImOrtsgebiet | .bestattungsbetrieb => true
    | .andererOrtTrauerfeier => zugestimmt && !bedenken
    | .sonst => false

/-- § 18 Satz 1 und 2: Darf die Leiche mit in einen fremden Sarg? Nur tot- oder neugeborenes Kind in den Sarg der Mutter. -/
def fremderSargZulaessig (stichtag : Datum) (totOderNeugeboren sargDerMutter : Bool) : Option Bool :=
  abInKraft stichtag (totOderNeugeboren && sargDerMutter)

/-- Was zu bestatten sein kann (§ 19 Abs 3). -/
inductive Gegenstand where
  | leiche
  | totgeburt
  | koerperteil
  | fehlgeburt
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 3: `pflicht` muss, `aufWunsch` darf auf Wunsch der Eltern, `keine`: Der Text nennt keine Pflicht. -/
inductive Bestattungsrecht where
  | pflicht
  | aufWunsch
  | keine
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 3. `hygienischBeseitigbar`: in Ordination oder Krankenanstalt hygienisch einwandfrei zu beseitigen. -/
def bestattungsrecht (stichtag : Datum) (g : Gegenstand) (hygienischBeseitigbar : Bool) : Option Bestattungsrecht :=
  abInKraft stichtag <|
    match g with
    | .leiche | .totgeburt => .pflicht
    | .koerperteil => if hygienischBeseitigbar then .keine else .pflicht
    | .fehlgeburt => .aufWunsch

/-- Wo die verstorbene Person den Hauptwohnsitz hatte. -/
inductive Wohnsitz (G : Type) where
  | imBurgenland (gemeinde : G)
  | anderswoInOesterreich
  | nichtErmittelbar
  deriving DecidableEq, Repr

/-- Die Gemeinde, die nach § 19 Abs 5 besorgt. -/
inductive Besorgung (G : Type) where
  /-- Die Angehörigen oder andere Verpflichtete (kein Fall des Abs 5). -/
  | verpflichtete
  | anatomie
  | gemeinde (g : G)
  /-- Hauptwohnsitz in einem anderen Bundesland: Der Absatz nennt keine Gemeinde. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 19 Abs 4 und 5. -/
def besorgung {G : Type} (stichtag : Datum) (verpflichteteVorhanden anatomieUebergabe : Bool) (w : Wohnsitz G) (fundgemeinde : G) :
    Option (Besorgung G) :=
  abInKraft stichtag <|
    if verpflichteteVorhanden then .verpflichtete
    else if anatomieUebergabe then .anatomie
    else match w with
      | .imBurgenland g => .gemeinde g
      | .nichtErmittelbar => .gemeinde fundgemeinde
      | .anderswoInOesterreich => .nichtGeregelt

/-- § 20 Abs 3: Steht der Übergabe an ein anatomisches Institut nichts entgegen? Ausgenommen sind „Leichen von
Infektionskranken oder -verdächtigen und stark verweste“ Leichen. -/
def anatomieUebergabeStehtNichtEntgegen (stichtag : Datum) (infektionskrankOderVerdaechtig starkVerwest : Bool) : Option Bool :=
  abInKraft stichtag (!infektionskrankOderVerdaechtig && !starkVerwest)

/-- § 20 Abs 3 Satz 2: Abholung binnen 48 Stunden ab Verständigung. -/
def abholungRechtzeitig (stichtag : Datum) (stunden : Nat) : Option Bool :=
  abInKraft stichtag (decide (stunden ≤ 48))

/-! ## §§ 21 bis 23: Erd- und Feuerbestattung, Urne -/

/-- § 21: Erdbestattung nur auf Friedhöfen, mit vorher beigebrachter Kopie des Totenbeschaubefundes (Abs 1). Bewilligte
Begräbnisstätten außerhalb bleiben unberührt (Abs 2); ob dort die Befundpflicht gegenüber der Friedhofsverwaltung gilt, sagt
der Text nicht. Fehlt eine Voraussetzung, `nein`; sonst sind nur diese notwendigen Bedingungen erfüllt (`offen`). -/
def erdbestattungZulaessig (stichtag : Datum) (friedhof altBewilligteStaette befundVorher : Bool) : Option Wertung :=
  abInKraft stichtag <|
    if friedhof then (if befundVorher then .offen else .nein)
    else if altBewilligteStaette then .offen
    else .nein

/-- § 22 Abs 1 und 2. `fristenGewahrt`: die nach Abs 2 Satz 2 sinngemäß geltenden Bestattungsfristen des § 19
(`BgldLBG.Fristen`). Ohne genehmigte Anlage, Befund oder gewahrte Fristen `nein`; sonst sind nur diese notwendigen Bedingungen
erfüllt (`offen`). -/
def einaescherungZulaessig (stichtag : Datum) (genehmigteAnlage befundVorher : Bool) (fristenGewahrt : Wertung) :
    Option Wertung :=
  abInKraft stichtag (if genehmigteAnlage && befundVorher then Wertung.und .offen fristenGewahrt else .nein)

/-- § 22 Abs 3 Satz 2: Wer darf Implantate entnehmen? Nur die Person; der Anlass (Satz 1: Sicherheitsgründe) und das Verhältnis
zu § 14 (operative Eingriffe) sind nicht geprüft. -/
def implantatEntnahmeBerechtigtePerson (stichtag : Datum) (arzt thanatopraktikerBefaehigt : Bool) : Option Bool :=
  abInKraft stichtag (arzt || thanatopraktikerBefaehigt)

/-- § 23 Abs 3 und 4: Genügt die Urne? `imErdreich`: direkt im Erdreich beigesetzt. -/
def urneZulaessig (stichtag : Datum) (imErdreich biologischAbbaubar luftUndWasserdicht gekennzeichnetMitNummer : Bool) :
    Option Bool :=
  abInKraft stichtag (gekennzeichnetMitNummer && (if imErdreich then biologischAbbaubar else luftUndWasserdicht))

/-- § 23 Abs 5: Darf die Asche mehrerer Leichen vermischt werden? `sammelbestattung`: die Sammelbestattung nach § 20 Abs 5
(Tot- und Fehlgeburten), nicht das Sammelgrab für Urnen (§ 38 Abs 4). -/
def vermischenZulaessig (stichtag : Datum) (sammelbestattung totOderNeugeborenMitMutter : Bool) : Option Bool :=
  abInKraft stichtag (sammelbestattung || totOderNeugeborenMitMutter)

/-! ## §§ 24 bis 26: Überführung, Sarg, Transportmittel -/

/-- § 24 Abs 1: Darf überführt werden? `zurBehoerdlichenObduktion`: Überführung in den Obduktionsraum zur behördlich
angeordneten Obduktion. Der Befund darf dann erst nach der Freigabe ausgestellt werden (§ 8 Abs 2), und § 12 Abs 2 und § 24
Abs 4 setzen diese Überführung voraus, während § 24 Abs 1 Satz 3 sie ohne Befund verbietet: ohne Befund `offen`. Der
Abtransport zur Totenbeschau nach § 5 Abs 2 ist nicht Gegenstand dieser Funktion. Fehlt das Unternehmen oder der Befund
(außer zur behördlichen Obduktion), `nein`; sonst sind nur notwendige Bedingungen erfüllt (`offen`). -/
def ueberfuehrungZulaessig (stichtag : Datum) (bestattungsunternehmen befundLiegtVor zurBehoerdlichenObduktion : Bool) :
    Option Wertung :=
  abInKraft stichtag <|
    if !bestattungsunternehmen then .nein
    else if befundLiegtVor || zurBehoerdlichenObduktion then .offen else .nein

/-- Zweck eines Leichentransports. -/
inductive Zweck where
  | bestattung
  | wissenschaft
  | behoerdlicheObduktion
  | thanatopraxie
  | einbalsamierung
  deriving DecidableEq, Repr

/-- §§ 15 Abs 3, 24 Abs 4: Muss die Überführung beim Bürgermeister angezeigt werden? -/
def anzeigeNoetig (stichtag : Datum) (z : Zweck) : Option Bool :=
  abInKraft stichtag <|
    match z with
    | .bestattung => true
    | _ => false

/-- § 24 Abs 3: Ins Ausland braucht es den Leichenpass der Bezirksverwaltungsbehörde. -/
def leichenpassNoetig (stichtag : Datum) (insAusland : Bool) : Option Bool :=
  abInKraft stichtag insAusland

/-- Die Bestattungsart für den Sarg (§ 25). -/
inductive Art where
  | erde
  | gruft
  | feuer
  deriving DecidableEq, Repr

/-- § 25 Abs 1 bis 4. `festUndGefahrlos`: ausreichende Festigkeit und keine Gefahr für Mensch, Umwelt oder
Feuerbestattungsanlage (Abs 1, für jeden Sarg); `behindertZerfall`: nur bei der Erdbestattung (Abs 2). Ohne die Ausnahmen
nach § 29. -/
def sargZulaessig (stichtag : Datum) (art : Art) (festUndGefahrlos holz metallInnensargLoetbar dicht behindertZerfall
    vonAnlageZugelassen : Bool) : Option Bool :=
  abInKraft stichtag <|
    festUndGefahrlos &&
    match art with
    | .erde => holz && dicht && !behindertZerfall
    | .gruft => metallInnensargLoetbar
    | .feuer => holz && vonAnlageZugelassen

/-- § 26: Transport nur versargt mit zugelassenem Kraftfahrzeug (Abs 1). Ausnahmen: Abholung aus Haus oder Heim zur Kühlung in
der Bergetransporttrage (Abs 2); Überführung zur Einbalsamierung oder Thanatopraxie im Sanitätssarg (§ 15 Abs 3, § 16 Abs 4);
Bergung aus unwegsamem Gelände im Sanitätssarg oder in der Trage in einem anderen Transportmittel bis zum Übergabepunkt, und
nach einem Tod im Rettungsfahrzeug darin bis zur nächsten Aufbahrungshalle (Abs 3). Ohne die Ausnahmen nach § 29. -/
def transportZulaessig (stichtag : Datum) (zugelassenesFahrzeug versargt abholungZurKuehlung bergetrage sanitaetssarg
    zurBehandlung bergungBisUebergabepunkt imRettungsfahrzeugVerstorbenBisHalle : Bool) : Option Bool :=
  abInKraft stichtag <|
    (zugelassenesFahrzeug && (versargt || (abholungZurKuehlung && bergetrage) || (zurBehandlung && sanitaetssarg))) ||
    (bergungBisUebergabepunkt && (bergetrage || sanitaetssarg)) || imRettungsfahrzeugVerstorbenBisHalle

/-! ## Sätze -/

/-- § 24 Abs 1: Ohne Totenbeschaubefund darf nicht überführt werden (außer der offenen Lage bei der behördlich angeordneten
Obduktion). -/
theorem keine_ueberfuehrung_vor_befund (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (b : Bool) :
    ueberfuehrungZulaessig stichtag b false false = some .nein := by
  cases b <;> simp [ueberfuehrungZulaessig, abInKraft, h]

example : ueberfuehrungZulaessig ⟨2026, 1, 1⟩ true false false = some .nein := keine_ueberfuehrung_vor_befund _ (by decide) _

/-- § 25 Abs 3: In der Gruft entscheidet, wenn Festigkeit und Gefahrlosigkeit nach Abs 1 gegeben sind, allein der Metallsarg
mit verlötbarem Innensarg. -/
theorem gruft_nur_metall (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (holz m dicht b z : Bool) :
    sargZulaessig stichtag .gruft true holz m dicht b z = some m := by
  simp [sargZulaessig, abInKraft, h]

example : sargZulaessig ⟨2026, 1, 1⟩ .gruft true true false true false true = some false :=
  gruft_nur_metall _ (by decide) _ _ _ _ _

theorem sarg_faelle_bgld :
    sargZulaessig ⟨2026, 1, 1⟩ .erde true true false true false false = some true ∧
    sargZulaessig ⟨2026, 1, 1⟩ .erde true true false false false false = some false ∧
    sargZulaessig ⟨2026, 1, 1⟩ .erde true false true true false true = some false ∧
    sargZulaessig ⟨2026, 1, 1⟩ .erde true true false true true false = some false ∧
    sargZulaessig ⟨2026, 1, 1⟩ .erde false true false true false false = some false ∧
    sargZulaessig ⟨2026, 1, 1⟩ .feuer true true false false false true = some true ∧
    sargZulaessig ⟨2026, 1, 1⟩ .feuer true true false true false false = some false ∧
    sargZulaessig ⟨2026, 1, 1⟩ .feuer true false true true false true = some false ∧
    transportZulaessig ⟨2026, 1, 1⟩ true true false false false false false false = some true ∧
    transportZulaessig ⟨2026, 1, 1⟩ true false true true false false false false = some true ∧
    transportZulaessig ⟨2026, 1, 1⟩ true false true false false false false false = some false ∧
    transportZulaessig ⟨2026, 1, 1⟩ true false false true false false false false = some false ∧
    transportZulaessig ⟨2026, 1, 1⟩ true false false false true true false false = some true ∧
    transportZulaessig ⟨2026, 1, 1⟩ false true false false false false false false = some false ∧
    transportZulaessig ⟨2026, 1, 1⟩ false false false true false false true false = some true ∧
    transportZulaessig ⟨2026, 1, 1⟩ false false false false true false true false = some true ∧
    transportZulaessig ⟨2026, 1, 1⟩ false false false false false false true false = some false ∧
    transportZulaessig ⟨2026, 1, 1⟩ false false false false false false false true = some true := by decide

/-- § 23 Abs 5: nur die zwei genannten Ausnahmen. -/
theorem mischen_nur_ausnahmen (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (a b : Bool) :
    vermischenZulaessig stichtag a b = some true ↔ a = true ∨ b = true := by
  simp [vermischenZulaessig, abInKraft, h]

example : vermischenZulaessig ⟨2026, 1, 1⟩ false true = some true :=
  (mischen_nur_ausnahmen _ (by decide) _ _).2 (Or.inr rfl)

/-- § 19 Abs 3 und 5: Pflicht, Wunsch, keine Pflicht; bei Hauptwohnsitz in einem anderen Land nennt das Gesetz keine
Gemeinde. -/
theorem bestattung_faelle_bgld :
    bestattungsrecht ⟨2026, 1, 1⟩ .leiche true = some .pflicht ∧ bestattungsrecht ⟨2026, 1, 1⟩ .totgeburt true = some .pflicht ∧
    bestattungsrecht ⟨2026, 1, 1⟩ .koerperteil true = some .keine ∧
    bestattungsrecht ⟨2026, 1, 1⟩ .koerperteil false = some .pflicht ∧
    bestattungsrecht ⟨2026, 1, 1⟩ .fehlgeburt false = some .aufWunsch ∧
    besorgung ⟨2026, 1, 1⟩ true false (.imBurgenland "Güssing") "Jennersdorf" = some .verpflichtete ∧
    besorgung ⟨2026, 1, 1⟩ false true (.imBurgenland "Güssing") "Jennersdorf" = some .anatomie ∧
    besorgung ⟨2026, 1, 1⟩ false false (.imBurgenland "Güssing") "Jennersdorf" = some (.gemeinde "Güssing") ∧
    besorgung ⟨2026, 1, 1⟩ false false .nichtErmittelbar "Jennersdorf" = some (.gemeinde "Jennersdorf") ∧
    besorgung ⟨2026, 1, 1⟩ false false (.anderswoInOesterreich : Wohnsitz String) "Jennersdorf" = some .nichtGeregelt ∧
    abholungRechtzeitig ⟨2026, 1, 1⟩ 48 = some true ∧ abholungRechtzeitig ⟨2026, 1, 1⟩ 49 = some false ∧
    anatomieUebergabeStehtNichtEntgegen ⟨2026, 1, 1⟩ false false = some true ∧
    anatomieUebergabeStehtNichtEntgegen ⟨2026, 1, 1⟩ true false = some false ∧
    anatomieUebergabeStehtNichtEntgegen ⟨2026, 1, 1⟩ false true = some false := by decide

theorem bestattung_orte_bgld :
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .halle false true = some true ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .kircheImOrtsgebiet false false = some true ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .bestattungsbetrieb false false = some true ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .andererOrtTrauerfeier true false = some true ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .andererOrtTrauerfeier true true = some false ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .andererOrtTrauerfeier false false = some false ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sonst true false = some false ∧
    fremderSargZulaessig ⟨2026, 1, 1⟩ true true = some true ∧ fremderSargZulaessig ⟨2026, 1, 1⟩ true false = some false ∧
    fremderSargZulaessig ⟨2026, 1, 1⟩ false true = some false ∧
    erdbestattungZulaessig ⟨2026, 1, 1⟩ true false true = some .offen ∧
    erdbestattungZulaessig ⟨2026, 1, 1⟩ false true true = some .offen ∧
    erdbestattungZulaessig ⟨2026, 1, 1⟩ false true false = some .offen ∧
    erdbestattungZulaessig ⟨2026, 1, 1⟩ false false true = some .nein ∧
    erdbestattungZulaessig ⟨2026, 1, 1⟩ true false false = some .nein ∧
    einaescherungZulaessig ⟨2026, 1, 1⟩ true true .ja = some .offen ∧ einaescherungZulaessig ⟨2026, 1, 1⟩ true true .offen = some .offen ∧
    einaescherungZulaessig ⟨2026, 1, 1⟩ true true .nein = some .nein ∧
    einaescherungZulaessig ⟨2026, 1, 1⟩ false true .ja = some .nein ∧
    einaescherungZulaessig ⟨2026, 1, 1⟩ true false .ja = some .nein ∧
    implantatEntnahmeBerechtigtePerson ⟨2026, 1, 1⟩ false true = some true ∧
    implantatEntnahmeBerechtigtePerson ⟨2026, 1, 1⟩ false false = some false ∧
    urneZulaessig ⟨2026, 1, 1⟩ true true false true = some true ∧ urneZulaessig ⟨2026, 1, 1⟩ true false true true = some false ∧
    urneZulaessig ⟨2026, 1, 1⟩ false false true true = some true ∧
    urneZulaessig ⟨2026, 1, 1⟩ false true false true = some false ∧
    urneZulaessig ⟨2026, 1, 1⟩ true true true false = some false := by decide

theorem transport_faelle_bgld :
    ueberfuehrungZulaessig ⟨2026, 1, 1⟩ true true false = some .offen ∧
    ueberfuehrungZulaessig ⟨2026, 1, 1⟩ false true false = some .nein ∧
    ueberfuehrungZulaessig ⟨2026, 1, 1⟩ true false true = some .offen ∧
    anzeigeNoetig ⟨2026, 1, 1⟩ .bestattung = some true ∧ anzeigeNoetig ⟨2026, 1, 1⟩ .wissenschaft = some false ∧
    anzeigeNoetig ⟨2026, 1, 1⟩ .behoerdlicheObduktion = some false ∧ anzeigeNoetig ⟨2026, 1, 1⟩ .thanatopraxie = some false ∧
    anzeigeNoetig ⟨2026, 1, 1⟩ .einbalsamierung = some false ∧
    leichenpassNoetig ⟨2026, 1, 1⟩ true = some true ∧ leichenpassNoetig ⟨2026, 1, 1⟩ false = some false ∧
    ueberfuehrungZulaessig ⟨2018, 12, 31⟩ true true false = none := by decide

end AustrianLawLean.BgldLBG.Ueberfuehrung
