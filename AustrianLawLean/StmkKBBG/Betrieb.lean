import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: Betrieb, Anwesenheit, Ausschluss und Strafen (§§ 10 bis 13, 29, 32, 61)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, abgerufen am 27. 12. 2026, CC BY 4.0. Dokumentnummern: § 10 LST40036574,
§ 11 LST40036575, § 12 LST40025089, § 13 LST40025090, § 29 LST40025106, § 32 LST40025109, § 61 LST40029724.

§ 10: „Das Betriebsjahr beginnt am zweiten Montag im September und endet am Sonntag vor dem zweiten Montag im September des
Folgejahres.“

§ 11 Abs 3: „Jedenfalls an zwei Tagen des Betriebsjahres ist der Betrieb, bevorzugt im Zeitraum vom 27. bis 31. Oktober, auch
ohne Einvernehmen mit den Eltern einzustellen.“

§ 12 Abs 1 Satz 2: Mittagsverpflegung ist in heilpädagogischen Einrichtungen jedenfalls, in den übrigen „ab einer täglichen
Öffnungszeit von mehr als sieben Stunden“ anzubieten.

§ 13 Abs 1: Die Öffnungszeit hat „in a) Halbtagsgruppen täglich höchstens bis zu sechs Stunden, b) Ganztagsgruppen täglich
höchstens bis zu zehn Stunden und c) erweiterten Ganztagsgruppen sowie Nachmittagsbetreuungen zusammen mit Halbtagsgruppen
täglich höchstens bis zu 14 Stunden zu betragen.“ Abs 2: Aufenthaltsdauer des Kindes höchstens sechs Stunden in
Halbtags-, höchstens zehn in Ganztags- und erweiterten Ganztagsgruppen.

§ 29 Abs 1: Ausschluss, wenn die Voraussetzungen des § 28 Abs 3 nicht mehr gegeben sind. Abs 2: möglich im Einvernehmen mit
der Leitung u. a. bei nicht erfüllten Pflichten „ungeachtet einer vorausgegangenen schriftlichen Mahnung“ oder wenn die
Eltern „mit zwei oder mehreren Beiträgen im Rückstand sind und trotz schriftlicher Mahnung ihre Beiträge nicht entrichten“.

§ 32 Abs 1: Das Kind, ausgenommen ein Schulkind, „muss grundsätzlich mindestens vier Stunden pro Tag anwesend sein.“
Abweichungen aus familiären und beruflichen Erfordernissen; „jedenfalls“ Anwesenheit „von zumindest vier Tagen pro Woche“,
bei Kinderkrippen „zumindest drei Tagen“.

§ 61 Abs 3 und 4: Verwaltungsübertretungen nach Abs 1 „mit Geldstrafen bis zu 3 500 Euro“; Erziehungsberechtigte nach Abs 2
(Besuchspflicht) „mit Geldstrafen von 110 Euro bis zu 440 Euro“, keine Ersatzfreiheitsstrafen.

## Geltungsbeginn

§§ 10 und 11 in der modellierten Fassung seit 14. September 2026 (§ 69a Abs 11), §§ 12, 13, 29 und 32 seit 14. September 2020,
§ 61 seit 10. September 2022 (Abs 3). Für frühere Stichtage antworten die Funktionen `none`.

## Lesarten

* **Nachmittag zusammen mit Halbtag** (§ 13 Abs 1 lit. c): Die 14 Stunden gelten für die erweiterte Ganztagsgruppe und für die
  Summe aus Halbtagsgruppe und Nachmittagsbetreuung.
* **Vier Stunden** (§ 32 Abs 1, halbtägige Einschreibung): Bei beruflichen oder familiären Erfordernissen weicht die
  Stundenzahl ab; die Tage bleiben. Ob ohne Erfordernis vier von fünf Tagen genügen, sagt der Text nicht (`none`).
* **Halbtag mit Nachmittag** (§ 13 Abs 2): Für diese Verbindung nennt der Text keine Aufenthaltsdauer (`none`).
* **Strafen:** Verschulden, Verjährung und die Zuordnung der Handlung zu Abs 1 sind nicht gerechnet.

## Rechtsprechung

Abgefragt am 27. 12. 2026 (Norm ‚Kinderbildungs- und -betreuungsgesetz‘ und ‚StKBBG‘): keine Entscheidung zu §§ 10 bis 13,
29, 32, 61.

## Befunde

* Eine Halbtagsgruppe mit sechs Stunden und eine Minute ist zu lang.

## Nicht modelliert

* Abweichungen in Modellversuchen (§ 62) und die besonderen Regeln für Heilpädagogische Kindergärten und Horte.
* Für die Nachmittagsbetreuung gelten §§ 12, 14, 15, 19 und 20 nicht (§ 55 Abs 1); die Funktionen prüfen die
  Einrichtungsart nicht.
* § 9 (ganzjährige Öffnung), § 11 Abs 1 (Ferien), § 12 Abs 2 und 3, § 13 Abs 3 und 4.
* § 32 Abs 2 (ganztägige Einschreibung).
* § 30, § 31, § 33 (Beitrag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 13, 29, 32 und 61 StKBBG 2019 (Steiermark): zwei Schließtage, Mittagessen ab mehr als sieben Stunden, Höchstöffnung, Mindestanwesenheit, Ausschluss bei Rückstand, Strafen | `stmk_oeffnung_grenzen`, `stmk_ausschluss_grenzen`, `stmk_strafen_grenzen`

namespace AustrianLawLean.StmkKBBG.Betrieb

open AustrianLawLean.Grundlagen

/-- Formen der Kinderbetreuungsgruppen (§ 12 Abs 1, § 13 Abs 1). -/
inductive Form where
  | halbtag
  | ganztag
  /-- Erweiterte Ganztagsgruppe. -/
  | erweitert
  /-- Nachmittagsbetreuung zusammen mit Halbtagsgruppe. -/
  | halbtagUndNachmittag
  deriving DecidableEq, Repr

/-- § 13 Abs 1: höchste tägliche Öffnungszeit in Minuten. -/
def oeffnungHoechst : Form → Nat
  | .halbtag => 6 * 60
  | .ganztag => 10 * 60
  | .erweitert | .halbtagUndNachmittag => 14 * 60

/-- Die Öffnungszeit hält § 13 Abs 1 ein; `none` vor dem 14. September 2020. -/
def oeffnungZulaessig (stichtag : Datum) (f : Form) (minuten : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none else some (decide (minuten ≤ oeffnungHoechst f))

/-- § 13 Abs 2: Die Aufenthaltsdauer des Kindes (Minuten): höchstens sechs Stunden in Halbtagsgruppen, zehn in Ganztags- und
erweiterten Ganztagsgruppen; für Halbtag mit Nachmittagsbetreuung keine Angabe (`none`). -/
def aufenthaltZulaessig (stichtag : Datum) (f : Form) (minuten : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ || f = .halbtagUndNachmittag then none
  else some (decide (minuten ≤ if f = .halbtag then 6 * 60 else 10 * 60))

/-- § 12 Abs 1 Satz 2: Muss ein Mittagessen angeboten werden? In heilpädagogischen Einrichtungen immer, sonst ab mehr als
sieben Stunden täglicher Öffnungszeit. -/
def mittagessenPflicht (stichtag : Datum) (heilpaedagogisch : Bool) (minuten : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none else some (heilpaedagogisch || decide (7 * 60 < minuten))

/-- § 11 Abs 3: An mindestens zwei Tagen je Betriebsjahr wird der Betrieb auch ohne Einvernehmen mit den Eltern eingestellt. -/
def schliesstage (stichtag : Datum) (tage : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none else some (decide (2 ≤ tage))

/-- § 32 Abs 1: Mindestanwesenheit eines halbtägig eingeschriebenen Kindes, das kein Schulkind ist: vier Stunden pro Tag;
Abweichungen bei familiären oder beruflichen Erfordernissen (`erfordernis`), aber jedenfalls vier Tage pro Woche (Krippe
drei). Bei gerechtfertigter Verhinderung (`verhindert`) ist das Fernbleiben zulässig. Ohne Erfordernis zwischen dieser
Mindestzahl und fünf Tagen keine Aussage (`none`). -/
def anwesenheitGenug (stichtag : Datum) (krippe erfordernis verhindert : Bool) (tage minutenJeTag : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ || 7 < tage then none
  else if verhindert then some true
  else if tage < (if krippe then 3 else 4) then some false
  else if erfordernis then some true
  else if minutenJeTag < 4 * 60 then some false
  else if 5 ≤ tage then some true
  else none

/-- § 29 Abs 1 und 2: Muss oder darf ein Kind ausgeschlossen werden? -/
inductive Ausschluss where
  /-- Abs 1: Voraussetzungen der Aufnahme weggefallen. -/
  | muss
  /-- Abs 2: Ausschluss möglich. -/
  | kann
  | nicht
  deriving DecidableEq, Repr

/-- `voraussetzungenWeg`: § 28 Abs 3 nicht mehr erfüllt; `einvernehmen` mit der Leitung; lit. a: `pflichtMahnung` und
`pflichtVerletzt` (Pflichten nach § 31 Abs 1 bis 4); lit. b: `stoerung` (nachhaltige, schwerwiegende Störung zu befürchten und
keine Verbesserung zu erwarten); lit. c: `beitragMahnung` und `rueckstand` rückständige Beiträge. -/
def ausschluss (stichtag : Datum) (voraussetzungenWeg einvernehmen pflichtMahnung pflichtVerletzt stoerung
    beitragMahnung : Bool) (rueckstand : Nat) : Option Ausschluss :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none
  else some <|
    if voraussetzungenWeg then .muss
    else if einvernehmen && ((pflichtMahnung && pflichtVerletzt) || stoerung || (beitragMahnung && decide (2 ≤ rueckstand)))
    then .kann
    else .nicht

/-- Die Übertretungen des § 61. -/
inductive Tat where
  /-- Abs 1 (ohne Bewilligung betreiben, Anzeigen unterlassen, Mängel nicht beheben). -/
  | erhalter
  /-- Abs 2: Erziehungsberechtigte bei Besuchspflicht trotz kostenlosem Halbtagsplatz. -/
  | eltern
  deriving DecidableEq, Repr

/-- § 61 Abs 3 und 4: Strafrahmen (Mindest- und Höchststrafe in Cent; `erhalter` ohne Mindeststrafe); `none` vor dem 10.
September 2022. -/
def strafrahmen (tattag : Datum) : Tat → Option (Nat × Nat)
  | t =>
    if Datum.lt tattag ⟨2022, 9, 10⟩ then none
    else some <| match t with
      | .erhalter => (0, 3500 * 100)
      | .eltern => (110 * 100, 440 * 100)

/-- § 61 Abs 2: Die Übertretung der Eltern setzt voraus, dass ein zumindest halbtägig kostenloser Betreuungsplatz zur
Verfügung steht. -/
def elternStrafbar (stichtag : Datum) (platzKostenlosVerfuegbar besuchspflichtVerletzt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 9, 10⟩ then none else some <|
    platzKostenlosVerfuegbar && besuchspflichtVerletzt

/-! ## Grenzen und Beispiele -/

/-- Höchstöffnung an den Grenzen. -/
theorem stmk_oeffnung_grenzen :
    oeffnungZulaessig ⟨2026, 12, 27⟩ .halbtag 360 = some true ∧ oeffnungZulaessig ⟨2026, 12, 27⟩ .halbtag 361 = some false ∧
    oeffnungZulaessig ⟨2026, 12, 27⟩ .ganztag 600 = some true ∧ oeffnungZulaessig ⟨2026, 12, 27⟩ .ganztag 601 = some false ∧
    oeffnungZulaessig ⟨2026, 12, 27⟩ .erweitert 840 = some true ∧ oeffnungZulaessig ⟨2026, 12, 27⟩ .erweitert 841 = some false ∧
    aufenthaltZulaessig ⟨2026, 12, 27⟩ .erweitert 600 = some true ∧ aufenthaltZulaessig ⟨2026, 12, 27⟩ .erweitert 601 = some false ∧
    aufenthaltZulaessig ⟨2026, 12, 27⟩ .halbtag 361 = some false ∧
    aufenthaltZulaessig ⟨2026, 12, 27⟩ .halbtagUndNachmittag 1 = none ∧ mittagessenPflicht ⟨2026, 12, 27⟩ false 420 = some false ∧
    mittagessenPflicht ⟨2026, 12, 27⟩ false 421 = some true ∧ mittagessenPflicht ⟨2026, 12, 27⟩ true 0 = some true ∧
    schliesstage ⟨2026, 12, 27⟩ 2 = some true ∧ schliesstage ⟨2026, 12, 27⟩ 1 = some false ∧
    oeffnungZulaessig ⟨2020, 9, 13⟩ .halbtag 1 = none := by
  decide

/-- Vier Stunden und vier Tage (Krippe drei); das Erfordernis hebt nur die Stunden auf; Verhinderung erlaubt Fernbleiben. -/
theorem stmk_anwesenheit_grenzen :
    anwesenheitGenug ⟨2026, 12, 27⟩ false false false 5 240 = some true ∧
    anwesenheitGenug ⟨2026, 12, 27⟩ false false false 4 240 = none ∧
    anwesenheitGenug ⟨2026, 12, 27⟩ false false false 5 239 = some false ∧
    anwesenheitGenug ⟨2026, 12, 27⟩ false false false 3 300 = some false ∧
    anwesenheitGenug ⟨2026, 12, 27⟩ false true false 4 60 = some true ∧
    anwesenheitGenug ⟨2026, 12, 27⟩ false true false 3 60 = some false ∧
    anwesenheitGenug ⟨2026, 12, 27⟩ true true false 3 240 = some true ∧
    anwesenheitGenug ⟨2026, 12, 27⟩ false false true 0 0 = some true := by
  decide

/-- Ausschluss: zwei rückständige Beiträge nur mit Mahnung und Einvernehmen; die Störung trägt ohne Mahnung; ein
weggefallener Aufnahmegrund schließt immer aus. -/
theorem stmk_ausschluss_grenzen :
    ausschluss ⟨2026, 12, 27⟩ false true false false false true 2 = some .kann ∧
    ausschluss ⟨2026, 12, 27⟩ false true false false false true 1 = some .nicht ∧
    ausschluss ⟨2026, 12, 27⟩ false true true false false false 3 = some .nicht ∧
    ausschluss ⟨2026, 12, 27⟩ false false true true true true 3 = some .nicht ∧
    ausschluss ⟨2026, 12, 27⟩ false true true true false false 0 = some .kann ∧
    ausschluss ⟨2026, 12, 27⟩ false true false false true false 0 = some .kann ∧
    ausschluss ⟨2026, 12, 27⟩ true false false false false false 0 = some .muss := by
  decide

/-- Strafrahmen: Erhalter bis 3.500 Euro, Eltern 110 bis 440 Euro und nur bei verfügbarem kostenlosem Platz. -/
theorem stmk_strafen_grenzen :
    strafrahmen ⟨2026, 12, 27⟩ .erhalter = some (0, 350000) ∧ strafrahmen ⟨2026, 12, 27⟩ .eltern = some (11000, 44000) ∧
    strafrahmen ⟨2022, 9, 9⟩ .eltern = none ∧ elternStrafbar ⟨2026, 12, 27⟩ true true  = some true ∧ elternStrafbar ⟨2026, 12, 27⟩ false true  = some false ∧
    elternStrafbar ⟨2026, 12, 27⟩ true false  = some false := by
  decide

end AustrianLawLean.StmkKBBG.Betrieb
