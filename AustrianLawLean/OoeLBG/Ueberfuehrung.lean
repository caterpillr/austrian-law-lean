import AustrianLawLean.OoeLBG.Grab

/-!
# Oö. Leichenbestattungsgesetz 1985: Erdbestattung, Sarg, Einäscherung und Überführung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Leichenbestattungsgesetz 1985, Gesetzesnummer 10000224, Fassung vom 27. Dezember 2026, CC BY 4.0. §§ 18,
20, 22, 24, 25, 27 (`LOO40024877`, `LOO40024878`, `LOO40024881`, `LOO40024882`, `LOO40024883`, `LOO40024884`, in Kraft seit
19. April 2024); §§ 19 und 23 (`LOO40003420`, `LOO40003423`, seit 1. August 2002); § 29 (`LOO12002824`, seit 20. April 1985).

**§ 22 Abs 1:** „Unter Überführung ist die Beförderung einer Leiche zu einer außerhalb der Gemeinde des Sterbeorts gelegenen
Bestattungsanlage, Aufbahrungsstätte oder Einrichtung, in der eine Obduktion gemäß § 10 Abs. 4 oder die Thanatopraxie
durchgeführt wird, zu verstehen. Für die Überführung ist eine Bewilligung der für den Sterbeort zuständigen Behörde dann
erforderlich, wenn der Totenbeschauer im Totenbeschauschein sanitätspolizeiliche Bedenken gegen die Überführung vermerkt
hat. Die Bewilligung darf nur aus zwingenden sanitätspolizeilichen Rücksichten versagt werden.“

**§ 27 Satz 3:** „Die Überführung von Gebeinen, die frei von organischen Verwesungsprodukten sind, bedarf keiner
Bewilligung.“

## Geltungsbeginn

Jede Funktion gibt vor dem Inkrafttreten der genannten Fassung `none`.

## Rechnung (Lesarten)

* **§ 23 Abs 1** gilt für „jede im Sinne des § 22 bewilligungspflichtige Überführung“; für bewilligungsfreie nennt das Gesetz
  keine Sargart (`none` in `sargVorschrift`).
* **§ 27 Satz 1** verlangt für die enterdigte Leiche eine Bewilligung ohne Rücksicht auf den Vermerk; innerhalb der Gemeinde
  ist das Ergebnis `offen` (§ 22 Abs 1 Satz 1).

## Rechtsprechung

Abfragen am 27. Dezember 2026: Suchworte ‚Leichenbestattungsgesetz‘ und ‚Bestattungswesengesetz Burgenland‘ bei Vwgh, Justiz und
Vfgh (Rechtssätze; die Treffer des Vfgh betreffen die Steiermark, Wien und das B-VG) und beim Lvwg (Entscheidungstexte: zwei zu
Tirol, eine zu § 33 Bgld. LBwG, siehe `BgldLBG.Anlagen`); nach Norm bei Vwgh und Lvwg zu §§ 10, 15 und 31 Oö. und §§ 11 und
19 Bgld. (ein Treffer, zu § 31 Oö., siehe `OoeLBG.Anlagen`). Zu den hier modellierten Bestimmungen fand sich keine Entscheidung.

## Nicht modelliert

* § 18 Abs 4 Bedingungen und Auflagen des Bescheids, § 19 Abs 2 und 3 (Material, Verordnung).
* § 29: Die Bestimmungen des Abschnitts gelten sinngemäß auch für Leichenteile, Totgeburten und Leichenreste; keine eigene
  Funktion.
* § 20 Abs 4 (Kennzeichnung bei Sammelbestattungen nicht nötig), Abs 5 (`OoeLBG.Grab.teilascheZulaessig`).
* § 22 Abs 2 Satz 2 (Überführung einer beigesetzten Urne: § 21 Abs 1 sinngemäß), Abs 5 und 6 (Auslands- und Verkehrsrecht).
* § 23 Abs 2 (weitere Auflagen), § 24 Satz 2 und 3, § 25 Abs 4 (Inhalt des Leichenpasses).
* Was ‚zwingende sanitätspolizeiliche Rücksichten‘ sind: Wertung.
-/

-- Modultabelle: §§ 18 bis 20, 22 bis 25, 27, 29 Oö. Leichenbestattungsgesetz 1985 | `ueberfuehrung_bewilligung`, `gebeine_frei`

namespace AustrianLawLean.OoeLBG.Ueberfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OoeLBG.Grab (ab inKraft inKraft26)

/-- Inkrafttreten der Fassung der §§ 19 und 23. -/
def inKraft19 : Datum := ⟨2002, 8, 1⟩

/-! ## §§ 18 bis 20: Wo und wie bestattet wird -/

/-- Wo beerdigt oder in einer Gruft beigesetzt werden soll. -/
inductive Ort where
  | friedhof
  /-- Bewilligte Begräbnisstätte außerhalb eines Friedhofs. -/
  | bewilligteStaette
  | sonst
  deriving DecidableEq, Repr

/-- § 18 Abs 1 bis 4: Steht der Ort der Erdbestattung dem Gesetz nicht entgegen? In einer bewilligten Begräbnisstätte nur, wenn
die angezeigte Beisetzung mit Bescheid zugelassen ist (Abs 4, `beisetzungBescheid`). -/
def erdbestattungsortZulaessig (stichtag : Datum) (ort : Ort) (beisetzungBescheid : Bool) : Option Bool :=
  ab inKraft stichtag <|
    match ort with
    | .friedhof => true
    | .bewilligteStaette => beisetzungBescheid
    | .sonst => false

/-- § 18 Abs 2: Der Friedhofsinhaber darf „nur“ bei vorher beigebrachtem Totenbeschauschein zulassen: ohne Schein `nein`, mit
ihm ist nur diese notwendige Bedingung erfüllt (`offen`). -/
def beerdigungZulassen (stichtag : Datum) (scheinVorher : Bool) : Option Wertung :=
  ab inKraft stichtag (if scheinVorher then .offen else .nein)

/-- § 18 Abs 3 Satz 2 bis 4: Ist die Begräbnisstätte außerhalb eines Friedhofs zu bewilligen? Grund ist die Bedeutung der
Persönlichkeit im öffentlichen Interesse oder eine Vorschrift einer anerkannten Kirche; `voraussetzungen31` sind die
sinngemäß geltenden § 31 Abs 2 und Abs 3 Z 1 bis 6. Liegt keiner der zwei Gründe vor, sagt der Satz nichts (`offen`). -/
def staetteZuBewilligen (stichtag : Datum) (oeffentlichesInteresse kirchlichVorgeschrieben : Bool) (voraussetzungen31 : Wertung) :
    Option Wertung :=
  ab inKraft stichtag <|
    if oeffentlichesInteresse || kirchlichVorgeschrieben then voraussetzungen31 else .offen

/-- § 19 Abs 1: Leichen dürfen nur in Särgen befördert, aufgebahrt und bestattet werden. -/
def sargNoetigErfuellt (stichtag : Datum) (inSarg : Bool) : Option Bool :=
  ab inKraft19 stichtag inSarg

/-- § 20 Abs 1 und 2: Eingeäschert wird „nur“ in einer bewilligten Feuerbestattungsanstalt und „nur“, wenn die Feuerbestattung
bestimmt und der Schein vorliegt: fehlt eines, `nein`; sonst sind nur diese notwendigen Bedingungen erfüllt (`offen`). -/
def einaescherungZulaessig (stichtag : Datum) (bewilligteAnstalt feuerbestattungBestimmt schein : Bool) : Option Wertung :=
  ab inKraft stichtag (if bewilligteAnstalt && feuerbestattungBestimmt && schein then .offen else .nein)

/-- § 20 Abs 3: Die gesamte Asche in eine Urne; gekennzeichnet (außer in den Fällen des Abs 4). `gesamteAsche`: alles außer
einer nach Abs 5 zulässig entnommenen Teilmenge (`OoeLBG.Grab.teilascheZulaessig`). -/
def urneOrdnungsgemaess (stichtag : Datum) (gesamteAsche gekennzeichnet sammelOderTeile : Bool) : Option Bool :=
  ab inKraft stichtag (gesamteAsche && (gekennzeichnet || sammelOderTeile))

/-! ## §§ 22 bis 29: Überführung -/

/-- Was befördert wird. -/
inductive Was where
  | leiche
  /-- Urne mit Asche. -/
  | urne
  /-- Leiche, auch enterdigt, aus einem anderen Bundesland nach Oberösterreich, Vorschriften dort eingehalten. -/
  | ausAnderemLand
  /-- Enterdigte Leiche oder Leichenreste. -/
  | enterdigt
  /-- Gebeine ohne organische Verwesungsprodukte. -/
  | gebeine
  deriving DecidableEq, Repr

/-- § 22 Abs 1, 2, 4 und § 27: Ist für die Beförderung eine Bewilligung nötig? `ausGemeindeHinaus`: Ziel außerhalb der
Gemeinde des Sterbeorts; `vermerk`: sanitätspolizeiliche Bedenken im Totenbeschauschein. Die enterdigte Leiche braucht sie
außerhalb der Gemeinde immer; innerhalb ist fraglich, ob das eine Überführung ist (`offen`). Kommt sie unter Einhaltung der
dortigen Vorschriften aus einem anderen Bundesland, ist keine weitere nötig (§ 27 mit § 22 Abs 4: `ausAnderemLand`). -/
def bewilligungNoetig (stichtag : Datum) (was : Was) (ausGemeindeHinaus vermerk : Bool) : Option Wertung :=
  ab inKraft stichtag <|
    match was with
    | .leiche => Wertung.ofBool (ausGemeindeHinaus && vermerk)
    | .urne => .nein
    | .ausAnderemLand => .nein
    | .enterdigt => if ausGemeindeHinaus then .ja else .offen
    | .gebeine => .nein

/-- § 22 Abs 1 Satz 3: Darf die Bewilligung versagt werden? Nur aus zwingenden sanitätspolizeilichen Rücksichten. -/
def versagungZulaessig (stichtag : Datum) (zwingendeRuecksichten : Wertung) : Option Wertung :=
  ab inKraft stichtag zwingendeRuecksichten

/-- Die Särge des § 23 Abs 1. -/
inductive Sarg where
  | metallVerloetet
  /-- Holzsarg mit undurchlässiger Einlage, luftdicht abgedichtet. -/
  | holzMitDichterEinlage
  /-- Holzsarg mit Einlage, nicht luftdicht abgedichtet. -/
  | holzNichtAbgedichtet
  | sonst
  deriving DecidableEq, Repr

/-- § 23 Abs 1: Genügt der Sarg bei einer bewilligungspflichtigen Überführung? Ohne Bewilligungspflicht `none`
(das Gesetz nennt dafür keine Sargart). -/
def sargVorschrift (stichtag : Datum) (bewilligungspflichtig : Bool) (s : Sarg) : Option (Option Bool) :=
  ab inKraft19 stichtag <|
    if bewilligungspflichtig then
      some (match s with
        | .metallVerloetet => true
        | .holzMitDichterEinlage => true
        | .holzNichtAbgedichtet => false
        | .sonst => false)
    else none

/-- § 24 Satz 1: „Nur“ Bestattungsunternehmen mit vorschriftsmäßig ausgestatteten Fahrzeugen: fehlt eines, `nein`; sonst ist
nur diese notwendige Bedingung erfüllt (`offen`). -/
def ueberfuehrerBerechtigt (stichtag : Datum) (bestattungsunternehmen fahrzeugOrdnungsgemaess : Bool) : Option Wertung :=
  ab inKraft stichtag (if bestattungsunternehmen && fahrzeugOrdnungsgemaess then .offen else .nein)

/-- Die Schritte um den Leichenpass (§ 22 Abs 7, § 25). -/
inductive Pflicht where
  /-- § 25 Abs 1: Totenbeschauschein dem Ansuchen beilegen. -/
  | scheinBeilegen
  /-- § 25 Abs 3: Leichenpass an die Behörde des Bestimmungsorts übermitteln. -/
  | passUebermitteln
  /-- § 22 Abs 7: den Inhaber der Bestattungsanlage rechtzeitig verständigen. -/
  | anlageVerstaendigen
  deriving DecidableEq, Repr

/-- Die Pflichten des Bestattungsunternehmens. `enterdigt`: § 27 verweist auf § 25 Abs 2 und 3, nicht auf Abs 1. -/
def unternehmerPflichten (stichtag : Datum) (bewilligungspflichtig enterdigt zurBestattungsanlage : Bool) :
    Option (List Pflicht) :=
  ab inKraft stichtag <|
    (if bewilligungspflichtig && !enterdigt then [.scheinBeilegen] else []) ++
    (if bewilligungspflichtig then [.passUebermitteln] else []) ++
    (if zurBestattungsanlage then [.anlageVerstaendigen] else [])

/-! ## Sätze -/

/-- § 22 Abs 1: Ohne Vermerk im Totenbeschauschein oder innerhalb der Gemeinde braucht die Leiche keine Bewilligung. -/
theorem ueberfuehrung_bewilligung (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (g v : Bool) :
    bewilligungNoetig stichtag .leiche g v = some .ja ↔ g = true ∧ v = true := by
  cases g <;> cases v <;> simp [bewilligungNoetig, ab, h, Wertung.ofBool]

example : bewilligungNoetig ⟨2026, 1, 1⟩ .leiche true true = some .ja :=
  (ueberfuehrung_bewilligung _ (by decide) _ _).2 ⟨rfl, rfl⟩

theorem ooe_ueberfuehrung_faelle :
    bewilligungNoetig ⟨2026, 1, 1⟩ .leiche false true = some .nein ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .leiche true false = some .nein ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .urne true true = some .nein ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .ausAnderemLand true true = some .nein ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .enterdigt true false = some .ja ∧
    bewilligungNoetig ⟨2026, 1, 1⟩ .enterdigt false false = some .offen ∧
    bewilligungNoetig ⟨2024, 4, 18⟩ .leiche true true = none := by decide

/-- § 27 Satz 3: Gebeine brauchen keine Bewilligung, die übrige enterdigte Leiche außerhalb der Gemeinde schon. -/
theorem gebeine_frei (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (g v : Bool) :
    bewilligungNoetig stichtag .gebeine g v = some .nein ∧ bewilligungNoetig stichtag .enterdigt true v = some .ja := by
  simp [bewilligungNoetig, ab, h]

example : bewilligungNoetig ⟨2026, 1, 1⟩ .gebeine true true = some .nein := (gebeine_frei _ (by decide) true true).1

/-- § 22 Abs 1 Satz 3: Versagt werden darf nur aus zwingenden Rücksichten; steht keine fest, nicht. -/
theorem versagen_nur_zwingend :
    versagungZulaessig ⟨2026, 1, 1⟩ .nein = some .nein ∧ versagungZulaessig ⟨2026, 1, 1⟩ .ja = some .ja ∧
    versagungZulaessig ⟨2026, 1, 1⟩ .offen = some .offen := by decide

theorem sarg_und_unternehmen :
    sargVorschrift ⟨2026, 1, 1⟩ true .metallVerloetet = some (some true) ∧
    sargVorschrift ⟨2026, 1, 1⟩ true .holzMitDichterEinlage = some (some true) ∧
    sargVorschrift ⟨2026, 1, 1⟩ true .sonst = some (some false) ∧
    sargVorschrift ⟨2026, 1, 1⟩ true .holzNichtAbgedichtet = some (some false) ∧
    sargVorschrift ⟨2026, 1, 1⟩ false .sonst = some none ∧
    ueberfuehrerBerechtigt ⟨2026, 1, 1⟩ true true = some .offen ∧ ueberfuehrerBerechtigt ⟨2026, 1, 1⟩ false true = some .nein ∧
    ueberfuehrerBerechtigt ⟨2026, 1, 1⟩ true false = some .nein ∧
    unternehmerPflichten ⟨2026, 1, 1⟩ true false true = some [.scheinBeilegen, .passUebermitteln, .anlageVerstaendigen] ∧
    unternehmerPflichten ⟨2026, 1, 1⟩ true false false = some [.scheinBeilegen, .passUebermitteln] ∧
    unternehmerPflichten ⟨2026, 1, 1⟩ false false true = some [.anlageVerstaendigen] ∧
    unternehmerPflichten ⟨2026, 1, 1⟩ true true false = some [.passUebermitteln] := by decide

theorem erdbestattung_und_einaescherung :
    erdbestattungsortZulaessig ⟨2026, 1, 1⟩ .friedhof false = some true ∧
    erdbestattungsortZulaessig ⟨2026, 1, 1⟩ .bewilligteStaette true = some true ∧
    erdbestattungsortZulaessig ⟨2026, 1, 1⟩ .bewilligteStaette false = some false ∧
    erdbestattungsortZulaessig ⟨2026, 1, 1⟩ .sonst true = some false ∧
    beerdigungZulassen ⟨2026, 1, 1⟩ true = some .offen ∧ beerdigungZulassen ⟨2026, 1, 1⟩ false = some .nein ∧
    staetteZuBewilligen ⟨2026, 1, 1⟩ true false .ja = some .ja ∧
    staetteZuBewilligen ⟨2026, 1, 1⟩ false true .offen = some .offen ∧
    staetteZuBewilligen ⟨2026, 1, 1⟩ false false .ja = some .offen ∧
    sargNoetigErfuellt ⟨2026, 1, 1⟩ false = some false ∧ sargNoetigErfuellt ⟨2002, 7, 31⟩ true = none ∧
    einaescherungZulaessig ⟨2026, 1, 1⟩ true true true = some .offen ∧
    einaescherungZulaessig ⟨2026, 1, 1⟩ false true true = some .nein ∧
    einaescherungZulaessig ⟨2026, 1, 1⟩ true false true = some .nein ∧
    einaescherungZulaessig ⟨2026, 1, 1⟩ true true false = some .nein ∧
    urneOrdnungsgemaess ⟨2026, 1, 1⟩ true false true = some true ∧
    urneOrdnungsgemaess ⟨2026, 1, 1⟩ true false false = some false ∧
    urneOrdnungsgemaess ⟨2026, 1, 1⟩ false true false = some false := by decide

end AustrianLawLean.OoeLBG.Ueberfuehrung
