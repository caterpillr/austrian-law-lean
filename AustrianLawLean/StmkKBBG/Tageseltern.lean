import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: Tageseltern (§§ 50 bis 52)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, abgerufen am 28. 12. 2026, CC BY 4.0. Dokumentnummern: § 50 LST40036594,
§ 51 LST40025128, § 52 LST40036595, § 68c LST40036599.

§ 50 Abs 2 lit. c: in „gemeindeeigenen Räumlichkeiten, wobei pro Standort eine Betreuung von bis zu 8 Tageskindern durch zwei
Tagesmütter/Tagesväter (4 Tageskinder pro Tagesmutter/Tagesvater) erfolgen darf und für jede Tagesmutter/jeden Tagesvater
getrennte Räumlichkeiten entsprechend § 42 Abs. 4 lit. b vorhanden sein müssen. Eine Überschreitung der Kinderhöchstzahlen um
höchstens 2 Kinder pro Tagesmutter/Tagesvater kann in begründeten Fällen von der Landesregierung bewilligt werden.“

§ 50 Abs 3: Fällt eine Ganztagsbetreuung wegen „einer zu geringen Kinderzahl von bis zu vier Kindern“ aus, „so kann in
Abweichung von der Bestimmung des § 3 Abs. 1 lit. f für diese Kinder eine Betreuung durch Tageseltern für den die
Öffnungszeit übersteigenden Zeitraum in den Räumen der jeweiligen Kinderbildungs- und -betreuungseinrichtung erfolgen.“
Ferienbetreuung in stillgelegten Einrichtungen: „Pro Einrichtung können höchstens 8 Tageskinder betreut werden.“

§ 50 Abs 4: Betriebs-Tageseltern dürfen „die Betreuung von bis zu vier Tageskindern übernehmen, sofern mindestens zwei Kinder
von Betriebsangehörigen eingeschrieben sind. Diese Mindestzahl kann kurzfristig unterschritten werden, während dieser Zeit darf
aber kein externes Kind aufgenommen werden. Pro Standort des Betriebes können höchstens 8 Tageskinder betreut werden, wobei die
zweite Betriebstagesmutter/der zweite Betriebstagesvater erst ab dem fünften eingeschriebenen Kind von Betriebsangehörigen
geführt werden darf“.

§ 51 Abs 2: Höchstzahlen der eingeschriebenen und anwesenden Kinder: „alle > 3 4 6 1 Kind < 3 oder 1 Kind mit besonderen
Erziehungsansprüchen 4 4“ (Tageskinder, gesamt mit eigenen Kindern und Enkeln bis 14 Jahre). Abs 3 ab dem 7. Monat in
begründeten Ausnahmefällen: im Schuljahr „alle > 3 5 7 1 Kind < 3 oder 1 Kind mit besonderen Erziehungsansprüchen 5 5“, in
Ferien, an schulfreien Tagen oder bei höchstens zwei Wochen Vertretung „alle > 3 6 8 1 Kind < 3 oder 1 Kind mit besonderen
Erziehungsansprüchen 6 6“.

§ 51 Abs 4: „Es dürfen maximal zwei Kinder mit besonderen Erziehungsansprüchen betreut werden;“ „Die Zahl der anwesenden Kinder
unter drei Jahren einschließlich der eigenen Kinder und Enkelkinder darf bei mehr als vier gleichzeitig anwesenden Kindern
höchstens drei, in den Ferien und an schulfreien Tagen ohne Neuaufnahme von Tageskindern höchstens vier, betragen.“

§ 52 Abs 5 lit. b sublit. bb: Verlässlichkeit, „was durch eine Strafregisterbescheinigung, die nicht älter als drei Monate sein
darf, nachzuweisen“. § 52 Abs 9: Vom Ausbildungsnachweis kann die Behörde absehen, „sofern dieser Nachweis binnen sechs Monaten
nachgereicht wird.“

## Geltungsbeginn

§ 50 Abs 2 lit. c, Abs 3 Satz 3 und Abs 4 gelten in der modellierten Fassung seit dem 14. September 2026 (§ 69a Abs 11);
§ 50 Abs 3 Satz 1 und 4 seit dem 11. September 2023 (Abs 4); § 52 Abs 5 und 9 sind seit 2020 nicht geändert, die
Bewilligung wird erst ab dem 14. September 2026 beantwortet, weil bis dahin § 52 Abs 3 zweiter Satz galt (§ 69a Abs 11), der
nicht verglichen ist; § 51 gilt seit dem
1. September 2020 (§ 69 Abs 2). Für frühere Stichtage antworten die Funktionen `none`; die früheren Fassungen sind nicht
verglichen. § 68c Abs 4: In gemeindeeigenen und betrieblichen
Räumen darf vom Erfordernis getrennter Räume abgegangen werden, die Bewilligung nur befristet bis 30. September 2027.
§ 68c Abs 2: Am 14. September 2026 anhängige Verfahren zur Überschreitung der Kinderhöchstzahlen werden nach altem Recht
beendet, Ausnahmebewilligungen für 2026/27 bleiben aufrecht; `belegungZulaessig`, `gemeinderaum` und `betriebstageseltern`
sind auf solche Fälle nicht anzuwenden.

## Lesarten

* **„alle > 3“.** Die Tabelle trennt „> 3“ und „< 3“ und sagt nicht, wohin ein Kind im Alter von genau drei Jahren gehört. Wer
  unter drei ist, gibt der Aufrufer an (`unterDrei`).
* **Spalte „Schuljahr“ und Ferien.** Die Ferienzahlen stehen im selben Absatz 3 wie die des Schuljahres und gelten daher nur ab
  dem 7. Monat in begründeten Ausnahmefällen; die Vertretung nur bis zwei Wochen (vierzehn Tage).
* **Mehr als ein Kind unter drei.** Die Tabelle nennt nur ‚1 Kind < 3‘; das Modell wendet diese Zeile auch auf mehrere an,
  die Grenze für sie steht in Abs 4.
* **Überschreitung und Standortgrenze.** Ob die bewilligte Überschreitung um zwei Kinder je Person auch die acht je Standort
  übersteigen darf, sagt § 50 nicht; dort antwortet das Modell `offen`.

## Rechtsprechung

Abgefragt am 28. 12. 2026: Norm ‚StKBBG‘ (LVwG Steiermark: nur 41.25-5860/2022 zu § 37; VwGH 0) und Entscheidungstexte (0). Keine
Entscheidung zu §§ 50 bis 52.

## Befunde

* Mit einem Kind unter drei darf eine Tagesmutter auch eigene Kinder nur innerhalb derselben Zahl betreuen: Tageskinder und
  gesamt sind gleich (4, 5 oder 6).

## Nicht modelliert

* § 50 Abs 1 und Abs 5 bis 7 (Formen der Tätigkeit, Wochenenden, Ferien und Zeiten nach Vereinbarung), § 51 Abs 1, 6 bis 8.
* § 51 Abs 5 Satz 1: das Ausmaß der „geringfügigen“ Überschreitung; eine solche Bewilligung ist nur als Eingabe
  `mehrBewilligt` erfasst (Ergebnis dann `offen`).
* § 52 Abs 4, 6 bis 8 (Antrag, Strafregisterauskunft, Anzeigen) und die weiteren Voraussetzungen der Räume (§ 42 Abs 4) außer der
  Mindestfläche von 30 Quadratmetern.
* Die Aufsichtspflicht der Tageseltern (§ 51 Abs 7) und die Förderung nach dem StKBFG 2019.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 50 bis 52 StKBBG 2019 (Steiermark): Tageseltern, Höchstzahlen 4, 5, 6 je Phase, Gemeinde- und Betriebsräume, Bewilligung mit höchstens drei Monate alter Strafregisterbescheinigung | `stmk_tageseltern_hoechstzahlen`, `stmk_tageseltern_bewilligung`

namespace AustrianLawLean.StmkKBBG.Tageseltern

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Phase nach § 51 Abs 2 und 3. -/
inductive Phase where
  /-- Regelfall nach Abs 2. -/
  | regel
  /-- Abs 3, Schuljahr. -/
  | schuljahr
  /-- Abs 3, Ferien oder schulfreier Tag. -/
  | ferien
  /-- Abs 3, Vertretung bei unvorhersehbarem Ausfall mit ihrer Dauer in Tagen. -/
  | vertretung (tage : Nat)
  deriving DecidableEq, Repr

/-- Die Belegung einer Tagesmutter oder eines Tagesvaters. -/
structure Belegung where
  /-- Eingeschriebene (zu den vereinbarten Zeiten auch abwesende) und anwesende Tageskinder. -/
  tageskinder : Nat
  /-- Eigene Kinder und Enkelkinder bis 14 Jahre. -/
  eigene : Nat
  /-- Darunter Kinder unter drei Jahren, für die Tabelle (Abs 2 und 3). -/
  unterDrei : Nat
  /-- Darunter Kinder mit besonderen Erziehungsansprüchen. -/
  besondere : Nat
  /-- In den Ferien ohne Neuaufnahme von Tageskindern. -/
  ferienOhneNeuaufnahme : Bool
  /-- Gleichzeitig anwesende Kinder, Tageskinder, eigene und Enkelkinder (Abs 4). -/
  anwesend : Nat
  /-- Darunter anwesende Kinder unter drei Jahren (Abs 4). -/
  unterDreiAnwesend : Nat
  deriving DecidableEq, Repr

/-- § 51 Abs 2 und 3: Höchstzahl (Tageskinder, gesamt) je Phase und dem Umstand, ob ein Kind unter drei oder mit besonderen
Erziehungsansprüchen dabei ist. -/
def tabelle (phase : Phase) (kleinOderBesonders : Bool) : Nat × Nat :=
  let (t, g) := match phase with
    | .regel => (4, 6)
    | .schuljahr => (5, 7)
    | .ferien => (6, 8)
    | .vertretung _ => (6, 8)
  (t, if kleinOderBesonders then t else g)

/-- § 51 Abs 3: Ist die Phase zulässig? Die erhöhten Zahlen gelten ab dem 7. Monat der Betreuungstätigkeit in begründeten
Ausnahmefällen; die Vertretung nur bis zwei Wochen. Die Regelzahlen sind immer zulässig. Der 7. Monat
beginnt sechs Monate nach dem Beginn der Tätigkeit. -/
def phaseOffen (phase : Phase) (stichtag beginn : Datum) (begruendet : Wertung) : Wertung :=
  let abSiebtem := Datum.le (Datum.plusMonate beginn 6) stichtag
  match phase with
  | .regel => .ja
  | .vertretung t => if abSiebtem && decide (t ≤ 14) then begruendet else .nein
  | _ => if abSiebtem then begruendet else .nein

/-- § 51 Abs 4: die zusätzlichen Grenzen. -/
def abs4Eingehalten (b : Belegung) : Bool :=
  decide (b.besondere ≤ 2) &&
  (decide (b.anwesend ≤ 4) ||
    decide (b.unterDreiAnwesend ≤ (if b.ferienOhneNeuaufnahme then 4 else 3)))

/-- Passen die Zahlen der Belegung zueinander (Anwesende und Teilmengen nie über der Gesamtzahl)? -/
def schluessig (b : Belegung) : Bool :=
  decide (b.anwesend ≤ b.tageskinder + b.eigene) && decide (b.unterDrei ≤ b.tageskinder + b.eigene) &&
  decide (b.unterDreiAnwesend ≤ b.unterDrei) && decide (b.unterDreiAnwesend ≤ b.anwesend) &&
  decide (b.besondere ≤ b.tageskinder + b.eigene)

/-- Die Zahlen der Belegung passen in die Tabelle der Phase. -/
def inTabelle (phase : Phase) (b : Belegung) : Bool :=
  let (t, g) := tabelle phase (decide (0 < b.unterDrei) || decide (0 < b.besondere))
  decide (b.tageskinder ≤ t) && decide (b.tageskinder + b.eigene ≤ g)

/-- § 51: Ist die Belegung zulässig? `bescheid` ist eine Einschränkung der Höchstzahl der Tageskinder (Abs 5 Satz 2),
`mehrBewilligt` eine bewilligte „geringfügige“ Überschreitung nach Abs 5 Satz 1 (bis zum Ende des 6. Monats oder bei mehr als
zwei Wochen Vertretung; ihr Ausmaß ist nicht gerechnet, daher `offen`). `none` vor dem 1. September 2020 und bei
widersprüchlichen Zahlen; die Ferienerleichterung des Abs 4 gibt es nicht zugleich mit der Spalte „Schuljahr“.
@key 20001503/p51/abs2
@key 20001503/p51/abs3
@key 20001503/p51/abs4 -/
def belegungZulaessig (stichtag beginn : Datum) (phase : Phase) (begruendet : Wertung) (bescheid : Option Nat)
    (mehrBewilligt : Bool) (b : Belegung) : Option Wertung :=
  let satz1 := mehrBewilligt &&
    (Datum.lt stichtag (Datum.plusMonate beginn 6) || (match phase with | .vertretung t => decide (14 < t) | _ => false))
  if Datum.lt stichtag ⟨2020, 9, 1⟩ || !schluessig b || (b.ferienOhneNeuaufnahme && decide (phase = .schuljahr)) then none
  else if !abs4Eingehalten b then some .nein
  else if (match bescheid with | some n => decide (n < b.tageskinder) | none => false) then some .nein
  else if inTabelle .regel b then some .ja
  else
    let w := if inTabelle phase b then phaseOffen phase stichtag beginn begruendet else .nein
    some (if w = .nein && satz1 then .offen else w)

/-- § 50 Abs 2 lit. c: Gemeindeeigene Räume; die übrigen Anforderungen des § 42 Abs 4 lit. b sind nicht geprüft. `personen` sind die Tageseltern, `kinder` die Tageskinder je Person (die
größte), `gesamt` alle am Standort; `ueberschreitungBewilligt` ist die Bewilligung nach Satz 2; „ja“ heißt, dass § 50 nicht entgegensteht (die Bewilligung nach
§ 52 bleibt nötig); widersprechen sich die Zahlen (`gesamt` über `personen` mal `kinder`), ist die Antwort `none`; `raeumeGetrennt` sind die
getrennten Räume, `befreiungBis` eine befristete Erleichterung nach § 68c Abs 4. `none` vor dem 14. September 2026.
@key 20001503/p50/abs1/litc -/
def gemeinderaum (stichtag : Datum) (personen kinder gesamt : Nat) (ueberschreitungBewilligt raeumeGetrennt : Bool)
    (befreiungBis : Option Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ || decide (personen * kinder < gesamt) then none
  else
    let raum := raeumeGetrennt ||
      (match befreiungBis with
        | some d => Datum.le stichtag d && Datum.le d ⟨2027, 9, 30⟩
        | none => false)
    let grenze := if ueberschreitungBewilligt then 6 else 4
    if !raum || decide (2 < personen) || decide (grenze < kinder) then some .nein
    else if gesamt ≤ 8 then some .ja
    else if ueberschreitungBewilligt && decide (gesamt ≤ 12) then some .offen
    else some .nein

/-- § 50 Abs 4: Betriebs-Tageseltern. `personen` Tageseltern am Standort, `jePerson` die Kinder bei der am stärksten
belegten Person, `gesamt` alle Tageskinder, `betriebskinder` die eingeschriebenen Kinder von Betriebsangehörigen,
`kurzfristig` die nur kurzfristige Unterschreitung der zwei Kinder, `externeAufnahme` ob währenddessen ein externes Kind
neu aufgenommen wird, `raeumeErfuellt` die Raumerfordernisse des § 42 Abs 4 lit. b für jede Person (mit der Erleichterung
nach § 68c Abs 4). Ob eine dritte Person zulässig ist, sagt der Text nicht (`offen`). Widersprechen sich die Zahlen, `none`;
ebenso vor dem 14. September 2026.
@key 20001503/p50/abs3/satz5-9 -/
def betriebstageseltern (stichtag : Datum) (personen jePerson gesamt betriebskinder : Nat)
    (ueberschreitungBewilligt kurzfristig externeAufnahme raeumeErfuellt : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ || decide (personen * jePerson < gesamt) || decide (gesamt < betriebskinder) then none
  else
    let grenze := if ueberschreitungBewilligt then 6 else 4
    if !raeumeErfuellt || decide (grenze < jePerson) || (decide (2 ≤ personen) && decide (betriebskinder < 5)) then
      some .nein
    else if decide (betriebskinder < 2) && (!kurzfristig || externeAufnahme) then some .nein
    else if gesamt ≤ 8 then (if decide (2 < personen) then some .offen else some .ja)
    else if ueberschreitungBewilligt && decide (gesamt ≤ 12) then some .offen
    else some .nein

/-- § 50 Abs 3: Tageseltern in den Räumen einer Einrichtung. Im Ganztagsfall sind es die Kinder, für die die Ganztagsbetreuung
mangels Zahl nicht stattfindet (bis vier); in der Ferienbetreuung einer stillgelegten Einrichtung, die die Mindestzahl der
Personalförderung nicht erreicht, höchstens acht je Einrichtung und vier je Person. `ganztagNichtMoeglich`: In Krippe,
Kindergarten, Hort, Kinderhaus, Alterserweiterter Gruppe oder Heilpädagogischem Kindergarten kann die Ganztagsbetreuung
wegen zu geringer Kinderzahl nicht stattfinden. `true` heißt, dass Abs 3 nicht entgegensteht. `none` in den
Ferien vor dem 14. September 2026, sonst vor dem 11. September 2023.
@key 20001503/p50/abs3/satz1-4 -/
def inEinrichtung (stichtag : Datum) (ferienStillgelegt ganztagNichtMoeglich mindestzahlNichtErreicht : Bool)
    (jePerson gesamt : Nat) :
    Option Bool :=
  if Datum.lt stichtag (if ferienStillgelegt then ⟨2026, 9, 14⟩ else ⟨2023, 9, 11⟩) then none
  else if ferienStillgelegt then
    some (mindestzahlNichtErreicht && decide (jePerson ≤ 4) && decide (gesamt ≤ 8))
  else some (ganztagNichtMoeglich && decide (gesamt ≤ 4) && decide (jePerson ≤ gesamt))

/-- Die Lage eines Antrags auf Betreuungsbewilligung (§ 52). -/
structure Antrag where
  /-- Ausstellungstag der ältesten Strafregisterbescheinigung: Bewerberin oder Bewerber und alle im gemeinsamen Haushalt. -/
  strafregister : Datum
  /-- Abgehen von den 30 Quadratmetern in begründeten Fällen (§ 42 Abs 6; Lesart: gilt auch für Tageseltern). -/
  abgehen : Wertung
  /-- Verlässlichkeit aller dieser Personen nach Bescheinigung und Sonderauskunft (Abs 5 lit. b sublit. bb, Abs 6). -/
  verlaesslich : Wertung
  /-- Fläche für die Kinder in Quadratmetern ohne Sanitär- und Abstellräume. -/
  flaecheM2 : Nat
  /-- Ausbildung nachgewiesen. -/
  ausbildung : Bool
  /-- Die Behörde sieht vom Nachweis ab, er wird binnen sechs Monaten nachgereicht. -/
  nachreichung : Bool
  /-- Keine gesundheitsgefährdende Erkrankung bei Bewerber und Haushalt. -/
  gesund : Wertung
  /-- Kein Zweifel an der Betreuung der eigenen Kinder. -/
  eigeneKinderVersorgt : Wertung
  /-- Die übrigen Anforderungen an Räume und Freispielflächen (§ 42 Abs 4). -/
  raeumeSonst : Wertung
  deriving DecidableEq, Repr

/-- § 52 Abs 5: Ist die Bewilligung zu erteilen? Die Strafregisterbescheinigung darf am Tag der Entscheidung nicht älter als drei
Monate sein; 30 Quadratmeter (§ 42 Abs 4); Ausbildung oder Nachreichung (Abs 9). `none` vor dem 14. September 2026.
@key 20001503/p52/abs5
@key 20001503/p52/abs9 -/
def bewilligungZuErteilen (stichtag : Datum) (a : Antrag) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none
  else
    let fest := Datum.le stichtag (Datum.plusMonate a.strafregister 3) && (a.ausbildung || a.nachreichung)
    some (Wertung.und (.ofBool fest) (Wertung.und (if 30 ≤ a.flaecheM2 then .ja else a.abgehen)
      (Wertung.und a.verlaesslich (Wertung.und a.gesund (Wertung.und a.eigeneKinderVersorgt a.raeumeSonst)))))

/-! ## Beispiele -/

/-- Ein Stichtag nach Inkrafttreten.

Im RIS-Dokument zu § 50 sind die Absatzzahlen (2) und (4) mit Leerzeichen gesetzt („( 2)“, „( 4 )“); die Stellenschlüssel
führen Abs 2 lit. c deshalb als `p50/abs1/litc` und Abs 4 als Sätze 5 bis 9 von `p50/abs3`.
@nicht-modelliert 20001503/p50/abs1/satz1: Formen der Tätigkeit und Arbeitsplatz im eigenen Haushalt, ohne Rechenregel.
@nicht-modelliert 20001503/p50/abs1/satz2: Aufzählung der weiteren Orte; die Regeln dazu stehen bei den Funktionen.
@nicht-modelliert 20001503/p50/abs1/lita: Verweis auf die Orte, keine eigene Regel.
@nicht-modelliert 20001503/p50/abs1/litb: Verweis auf die Orte, keine eigene Regel.
@nicht-modelliert 20001503/p50/abs5: Befugnis zur Betreuung an Wochenenden und Feiertagen.
@nicht-modelliert 20001503/p50/abs6: Ferien nach Vereinbarung.
@nicht-modelliert 20001503/p50/abs7: Betreuungszeiten nach Vereinbarung.
@nicht-modelliert 20001503/p51/abs1: Ausschluss der Gruppenbildung.
@nicht-modelliert 20001503/p51/abs5: Überschreitung oder Einschränkung mit Bescheid: Ermessen ohne Zahl; eine Einschränkung ist Eingabe von `belegungZulaessig`.
@nicht-modelliert 20001503/p51/abs6: Ausschluss von Personalbestimmungen.
@nicht-modelliert 20001503/p51/abs7: Aufsichtspflicht der Tageseltern, ohne Rechenregel über § 23 Abs 4 hinaus.
@nicht-modelliert 20001503/p51/abs8: Vertretungsregel ohne Zahl.
@nicht-modelliert 20001503/p52/abs1: Ausschluss der Errichtungsbewilligung.
@nicht-modelliert 20001503/p52/abs2: Sinngemäße Geltung des § 41: Wertung, Teil von `raeumeSonst`.
@nicht-modelliert 20001503/p52/abs3: Verweis auf § 42 Abs 4; die 30 Quadratmeter und `raeumeSonst` bilden ihn ab.
@nicht-modelliert 20001503/p52/abs4: Antrag, Zuständigkeit und Beilagen.
@nicht-modelliert 20001503/p52/abs6: Sonderauskunft aus dem Strafregister; ihr Ergebnis fließt in `verlaesslich` ein.
@nicht-modelliert 20001503/p52/abs7: Anzeige der Aufnahme der Tätigkeit.
@nicht-modelliert 20001503/p52/abs8: Anzeige späterer Änderungen. -/
def beispielStichtag : Datum := ⟨2027, 3, 1⟩

/-- Tätigkeit seit dem 1. März 2027: im ersten Monat. -/
def beispielNeu : Datum := ⟨2027, 3, 1⟩

/-- Tätigkeit seit dem 1. September 2026: am 1. März 2027 beginnt der 7. Monat. -/
def beispielErfahren : Datum := ⟨2026, 9, 1⟩

/-- Tätigkeit seit dem 2. September 2026: am 1. März 2027 noch im 6. Monat. -/
def beispielSechsterMonat : Datum := ⟨2026, 9, 2⟩

/-- Ein vollständiger Antrag. -/
def musterAntrag : Antrag :=
  { strafregister := ⟨2027, 1, 15⟩, flaecheM2 := 30, ausbildung := true, nachreichung := false,
    abgehen := .nein, verlaesslich := .ja, gesund := .ja, eigeneKinderVersorgt := .ja, raeumeSonst := .ja }

/-! ## Sätze -/

/-- Höchstzahlen: regulär vier Tageskinder und sechs gesamt; mit einem Kind unter drei vier insgesamt; ab dem 7. Monat in
begründeten Fällen fünf, in den Ferien sechs. -/
theorem stmk_tageseltern_hoechstzahlen :
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨4, 2, 0, 0, false, 6, 0⟩ = some .ja ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨5, 0, 0, 0, false, 5, 0⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨4, 3, 0, 0, false, 7, 0⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨3, 1, 1, 0, false, 4, 1⟩ = some .ja ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨4, 1, 1, 0, false, 5, 1⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielErfahren .schuljahr .ja none false ⟨5, 2, 0, 0, false, 7, 0⟩ = some .ja ∧
    belegungZulaessig beispielStichtag beispielSechsterMonat .schuljahr .ja none false ⟨5, 2, 0, 0, false, 7, 0⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielErfahren .schuljahr .offen none false ⟨5, 2, 0, 0, false, 7, 0⟩ = some .offen ∧
    belegungZulaessig beispielStichtag beispielErfahren .ferien .ja none false ⟨6, 2, 0, 0, false, 8, 0⟩ = some .ja ∧
    belegungZulaessig beispielStichtag beispielErfahren (.vertretung 14) .ja none false ⟨6, 0, 0, 0, false, 6, 0⟩ = some .ja ∧
    belegungZulaessig beispielStichtag beispielErfahren (.vertretung 15) .ja none false ⟨6, 0, 0, 0, false, 6, 0⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielErfahren .ferien .ja none false ⟨6, 3, 0, 0, false, 9, 0⟩ = some .nein := by
  decide

/-- Die Zusatzgrenzen: höchstens zwei Kinder mit besonderen Erziehungsansprüchen; bei mehr als vier anwesenden höchstens drei
unter drei Jahren, in den Ferien ohne Neuaufnahme vier. Die Einschränkung durch Bescheid gilt immer. -/
theorem stmk_tageseltern_zusatz :
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨4, 0, 0, 3, false, 4, 0⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielErfahren .ferien .ja none false ⟨6, 0, 4, 0, false, 6, 4⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielErfahren .ferien .ja none false ⟨6, 0, 4, 0, true, 6, 4⟩ = some .ja ∧
    belegungZulaessig beispielStichtag beispielErfahren .ferien .ja none false ⟨6, 0, 5, 0, true, 6, 5⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨4, 0, 4, 0, false, 4, 4⟩ = some .ja ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen (some 3) false ⟨4, 0, 0, 0, false, 4, 0⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen (some 3) false ⟨3, 0, 0, 0, false, 3, 0⟩ = some .ja ∧
    belegungZulaessig ⟨2020, 8, 31⟩ beispielNeu .regel .offen none false ⟨1, 0, 0, 0, false, 1, 0⟩ = none ∧
    belegungZulaessig ⟨2020, 9, 1⟩ beispielNeu .regel .offen none false ⟨1, 0, 0, 0, false, 1, 0⟩ = some .ja ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨4, 2, 1, 0, false, 5, 0⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none true ⟨5, 0, 0, 0, false, 5, 0⟩ = some .offen ∧
    belegungZulaessig beispielStichtag beispielErfahren .regel .offen none true ⟨5, 0, 0, 0, false, 5, 0⟩ = some .nein ∧
    belegungZulaessig beispielStichtag beispielNeu .regel .offen none false ⟨4, 0, 0, 0, false, 5, 0⟩ = none ∧
    belegungZulaessig beispielStichtag beispielErfahren .schuljahr .ja none false ⟨4, 0, 0, 0, true, 4, 0⟩ = none := by
  decide

/-- Gemeinderäume: zwei Personen mit je vier Kindern, bis sechs mit Bewilligung (über acht am Standort offen); getrennte Räume,
außer befristet bis 30. 9. 2027. -/
theorem stmk_tageseltern_gemeinde :
    gemeinderaum beispielStichtag 2 4 8 false true none = some .ja ∧
    gemeinderaum beispielStichtag 2 5 8 false true none = some .nein ∧
    gemeinderaum beispielStichtag 3 4 8 false true none = some .nein ∧
    gemeinderaum beispielStichtag 2 6 8 true true none = some .ja ∧
    gemeinderaum beispielStichtag 2 6 12 true true none = some .offen ∧
    gemeinderaum beispielStichtag 2 7 8 true true none = some .nein ∧
    gemeinderaum beispielStichtag 1 4 4 false false none = some .nein ∧
    gemeinderaum beispielStichtag 1 4 4 false false (some ⟨2027, 9, 30⟩) = some .ja ∧
    gemeinderaum beispielStichtag 1 4 4 false false (some ⟨2027, 10, 1⟩) = some .nein ∧
    gemeinderaum ⟨2027, 10, 1⟩ 1 4 4 false false (some ⟨2027, 9, 30⟩) = some .nein ∧
    gemeinderaum ⟨2026, 9, 13⟩ 1 4 4 false true none = none := by
  decide

/-- Betriebs-Tageseltern: mindestens zwei Betriebskinder, die zweite Person erst ab dem fünften, Räume für jede Person; in
Einrichtungen höchstens vier beziehungsweise in den Ferien acht. -/
theorem stmk_tageseltern_betrieb :
    betriebstageseltern beispielStichtag 1 4 4 2 false false false true = some .ja ∧
    betriebstageseltern beispielStichtag 1 4 4 2 false false false false = some .nein ∧
    betriebstageseltern beispielStichtag 1 5 5 2 false false false true = some .nein ∧
    betriebstageseltern beispielStichtag 1 4 4 1 false false false true = some .nein ∧
    betriebstageseltern beispielStichtag 1 4 4 1 false true false true = some .ja ∧
    betriebstageseltern beispielStichtag 1 4 4 1 false true true true = some .nein ∧
    betriebstageseltern beispielStichtag 2 4 8 4 false false false true = some .nein ∧
    betriebstageseltern beispielStichtag 2 4 8 5 false false false true = some .ja ∧
    betriebstageseltern beispielStichtag 3 4 8 5 false false false true = some .offen ∧
    betriebstageseltern beispielStichtag 1 4 5 5 false false false true = none ∧
    inEinrichtung beispielStichtag false true false 4 4 = some true ∧
    inEinrichtung beispielStichtag false false false 4 4 = some false ∧
    inEinrichtung beispielStichtag false true false 5 5 = some false ∧
    inEinrichtung beispielStichtag true false true 4 8 = some true ∧
    inEinrichtung beispielStichtag true false true 4 9 = some false ∧
    inEinrichtung beispielStichtag true false false 4 4 = some false := by
  decide

/-- Bewilligung: Strafregisterbescheinigung höchstens drei Monate alt, 30 Quadratmeter, Ausbildung oder Nachreichung, und die
Wertungen bleiben offen, solange sie es sind. -/
theorem stmk_tageseltern_bewilligung :
    bewilligungZuErteilen ⟨2027, 4, 15⟩ musterAntrag = some .ja ∧
    bewilligungZuErteilen ⟨2027, 4, 16⟩ musterAntrag = some .nein ∧
    bewilligungZuErteilen beispielStichtag { musterAntrag with flaecheM2 := 29 } = some .nein ∧
    bewilligungZuErteilen beispielStichtag { musterAntrag with ausbildung := false } = some .nein ∧
    bewilligungZuErteilen beispielStichtag { musterAntrag with ausbildung := false, nachreichung := true } = some .ja ∧
    bewilligungZuErteilen beispielStichtag { musterAntrag with gesund := .offen } = some .offen ∧
    bewilligungZuErteilen beispielStichtag { musterAntrag with verlaesslich := .nein } = some .nein ∧
    bewilligungZuErteilen beispielStichtag { musterAntrag with flaecheM2 := 29, gesund := .offen } = some .nein ∧
    bewilligungZuErteilen beispielStichtag { musterAntrag with flaecheM2 := 29, abgehen := .offen } = some .offen ∧
    bewilligungZuErteilen ⟨2026, 9, 13⟩ musterAntrag = none := by
  decide

end AustrianLawLean.StmkKBBG.Tageseltern
