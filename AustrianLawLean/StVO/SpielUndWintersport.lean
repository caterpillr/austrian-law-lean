import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StVO.Alter

/-!
# Rodeln, Spielen, Rollschuhfahren und Mini-Scooter auf der Straße (§§ 87, 88, 88a StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 87 (`NOR12146682`) in Kraft ab 1. Jänner 1977, § 88 (`NOR40214084`) in Kraft ab 1. Juni 2019, § 88a (`NOR40147690`) in Kraft ab 31. März 2013.

* **Rodeln und Skifahren** ist auf Straßen im Ortsgebiet, auf Bundes-, Landes- und Vorrangstraßen verboten, außer die Straße ist dafür gesperrt oder wegen des Wetters nicht befahrbar.
* **Spielen auf der Fahrbahn** ist verboten, außer in Wohnstraßen und auf freigegebenen Fahrbahnen.
* **Auf dem Gehsteig** darf gespielt und mit dem Tretroller gefahren werden, in Schrittgeschwindigkeit und ohne andere zu behindern.
* **Rollschuhe und Inlineskates** dürfen auf Gehsteig, Gehweg, Schutzweg und die meisten Radwege.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach §§ 87, 88 und 88a StVO (15 Treffer, Rechtssätze gelesen; einer betrifft Verfahrensrecht).

* **OGH 2Ob243/13v** (`ECLI:AT:OGH0002:2014:RS0129284`): In Fußgängerzonen ist § 88 Abs 2 anzuwenden. Spielen und Laufräder sind dort »zwar nicht generell, aber dann verboten, wenn hiedurch der Verkehr auf der Fahrbahn oder Fußgänger gefährdet oder behindert werden«.
* **OGH 2Ob18/08y** (`ECLI:AT:OGH0002:2008:RS0124214`): Ob der Micro-Scooter am Gehsteig jemanden gefährdet, hängt »von der Neigung oder Breite des Gehsteigs oder Gehwegs, sowie von der Fahrzeug- beziehungsweise der Benutzerfrequenz ab«.
* **OGH 2Ob346/97i** (`ECLI:AT:OGH0002:1998:RS0111362`): »Auf Wohnstraßen darf nur mit "fahrzeugähnlichem Kinderspielzeug" gespielt werden.« Ein Kinderfahrrad zählt dazu, wenn es klein und langsam ist.
* **OGH 2Ob171/04t** (Dokumentnummer `JJR_20040923_OGH0002_0020OB00171_04T0000_001`): »Rollerbladesfahrer müssen auf Gehsteigen nicht Schrittgeschwindigkeit fahren; die Wahl der zulässigen Geschwindigkeit hängt vielmehr von den konkreten Verhältnissen ab.«
* **OGH 2Ob193/69** (Dokumentnummer `JJR_19690704_OGH0002_0020OB00193_6900000_001`): Wer trotz Verbots auf der Straße rodelt und mit einem Auto zusammenstößt, trägt einen Teil des Schadens selbst, im Fall ein Fünftel. Der fast dreizehnjährige Rodler fuhr zu schnell in eine unübersichtliche Kurve. Der Autofahrer trug vier Fünftel, weil er ein Fahrverbot missachtete und vor der Kurve nicht am rechten Fahrbahnrand fuhr.

## Befunde

* **Tretroller und Rollschuhe haben verschiedene Altersgrenzen** (`stvo_aufsicht`): Mit dem Tretroller darf ein Kind schon über 8 allein auf den Gehsteig, mit Rollschuhen erst ab 12, außer es hat einen Radfahrausweis.
* **Rollschuhe in der Wohnstraße** (`stvo_aufsicht`): Dort brauchen Kinder jeden Alters nach der StVO keine Aufsicht.
* **Rodeln auf der Gemeindestraße** (`stvo_wintersport`): Außerhalb des Ortsgebiets verbietet es § 87 auf einer Straße ohne Vorrang nicht.
* **Rollschuhe auf der Fahrbahn** (`stvo_rollschuh`): Überqueren ist erlaubt, entlangfahren nur an den Orten, die das Gesetz aufzählt. Auf dem Radfahrstreifen einer Freilandstraße ist es verboten. Auch auf einem Radweg kann es eine Verordnung verbieten.

## Auslegung

* **„Kinder über 8 Jahren“** (§ 88 Abs 2) ist als „ab dem 8. Geburtstag“ gelesen.
* **Schrittgeschwindigkeit** nennt § 88 Abs 2 für Spielzeug und ähnliche Geräte; für Rollschuhe verlangt § 88a Abs 3, die Geschwindigkeit dem Fußgängerverkehr anzupassen.
* **Fußgängerzone:** Spielen richtet sich nach § 88 Abs 2 (OGH 2Ob243/13v).

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p87/abs1/satz2, p87/abs2, p88/abs1/satz2, p88/abs1a: Verordnung und Kundmachung; ob es eine gibt, ist Eingabe.
* @nicht-modelliert p88/abs1/satz4: Verordnung für Rollschuhe; ist Eingabe.
* E-Scooter: siehe `StVO.Radverkehr`. Strafen: siehe `StVO.Strafkatalog`. Haftung der Eltern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87, 88, 88a StVO, OGH 2Ob243/13v, 2Ob18/08y, 2Ob171/04t | `stvo_wintersport`, `stvo_spielen`, `stvo_aufsicht`, `stvo_rollschuh`

namespace AustrianLawLean.StVO.SpielUndWintersport

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Wintersport (§ 87) -/

/-- Die Straße, auf der gerodelt oder Ski gefahren wird. -/
structure Strasse where
  ortsgebiet : Bool
  bundesOderLandesstrasse : Bool
  vorrangstrasse : Bool
  /-- Durch Verordnung für den Wintersport freigegeben und für Fahrzeuge gesperrt. -/
  freigegeben : Bool
  /-- Wegen des Wetters für Fahrzeuge unbenützbar. -/
  wetterUnbenuetzbar : Wertung
  deriving DecidableEq, Repr

/-- § 87 Abs 1: Ist Wintersport auf dieser Straße verboten?
    * @key p87/abs1/satz1 -/
def wintersportVerboten (s : Strasse) : Wertung := und (ofBool ((s.ortsgebiet || s.bundesOderLandesstrasse || s.vorrangstrasse) && !s.freigegeben)) (nicht s.wetterUnbenuetzbar)

/-- § 87 Abs 3: Verletzt der Rodler oder Skifahrer seine Pflicht? Er muss Rücksicht nehmen und ausweichen, auch wo es erlaubt ist.
    * @key p87/abs3 -/
def ruecksichtVerletzt (ruecksichtGenommen ausgewichen : Wertung) : Wertung := nicht (und ruecksichtGenommen ausgewichen)

/-- Befund: In der Ortsstraße verboten; auf der Gemeindestraße draußen ohne Vorrang nicht. Ausweichen muss immer der Rodler. -/
theorem stvo_wintersport :
    wintersportVerboten ⟨true, false, false, false, nein⟩ = ja ∧ wintersportVerboten ⟨false, true, false, false, nein⟩ = ja ∧ wintersportVerboten ⟨false, false, true, false, nein⟩ = ja ∧ wintersportVerboten ⟨false, false, false, false, nein⟩ = nein ∧
    wintersportVerboten ⟨true, false, false, true, nein⟩ = nein ∧ wintersportVerboten ⟨true, false, false, false, ja⟩ = nein ∧ wintersportVerboten ⟨true, false, false, false, offen⟩ = offen ∧
    ruecksichtVerletzt ja ja = nein ∧ ruecksichtVerletzt ja nein = ja ∧ ruecksichtVerletzt nein ja = ja := by
  decide

/-! ## Spielen (§ 88) -/

/-- Wo gespielt oder mit Spielzeug gefahren wird. -/
inductive Ort where
  | fahrbahn
  | wohnstrasse
  /-- Fahrbahn, die durch Verordnung zum Spielen freigegeben ist. -/
  | freigegebeneFahrbahn
  /-- Gehsteig, Gehweg oder Fußgängerzone. -/
  | gehsteig
  deriving DecidableEq, Repr

/-- Was jemand tut. -/
inductive Taetigkeit where
  /-- Ball spielen, Tempelhüpfen und Ähnliches. -/
  | spielen
  /-- Mit Tretroller, Skateboard, Laufrad oder ähnlichem Gerät fahren. -/
  | geraetFahren
  deriving DecidableEq, Repr

/-- Die Umstände. -/
structure Umstaende where
  /-- Die Fahrbahn hat keine oder nur eine geringe Neigung. -/
  geringeNeigung : Wertung
  schrittgeschwindigkeit : Wertung
  /-- Der Verkehr auf der Fahrbahn oder Fußgänger werden gefährdet oder behindert. -/
  gefaehrdetOderBehindert : Wertung
  deriving DecidableEq, Repr

/-- § 88 Abs 1 und Abs 2 Satz 1: Ist das nach § 88 erlaubt?
    * @key p88/abs1/satz1
    * @key p88/abs1/satz3
    * @key p88/abs2/satz1 -/
def erlaubt (o : Ort) (t : Taetigkeit) (u : Umstaende) : Wertung :=
  match o with
  | .fahrbahn => nein
  | .wohnstrasse => ja
  | .freigegebeneFahrbahn => if t == .geraetFahren then u.geringeNeigung else ja
  | .gehsteig => und (nicht u.gefaehrdetOderBehindert) (if t == .geraetFahren then u.schrittgeschwindigkeit else ja)

/-- § 88 Abs 3: Ist es verboten, Steine zu werfen, mit Schleudern zu schießen, zu knallen, Eis zu schießen oder mit Spiegeln zu blenden? Ja, wenn es den Verkehr stört oder jemanden belästigt.
    * @key p88/abs3 -/
def stoerungVerboten (stoert belaestigt : Wertung) : Wertung := oder stoert belaestigt

/-- Befund: Ball spielen auf der Fahrbahn ist verboten, in der Wohnstraße erlaubt. Am Gehsteig geht es, solange niemand behindert wird. -/
theorem stvo_spielen :
    erlaubt .fahrbahn .spielen ⟨ja, ja, nein⟩ = nein ∧ erlaubt .fahrbahn .geraetFahren ⟨ja, ja, nein⟩ = nein ∧ erlaubt .wohnstrasse .spielen ⟨nein, nein, nein⟩ = ja ∧ erlaubt .freigegebeneFahrbahn .spielen ⟨nein, nein, nein⟩ = ja ∧
    erlaubt .freigegebeneFahrbahn .geraetFahren ⟨nein, ja, nein⟩ = nein ∧ erlaubt .freigegebeneFahrbahn .geraetFahren ⟨ja, nein, nein⟩ = ja ∧
    erlaubt .gehsteig .geraetFahren ⟨nein, ja, nein⟩ = ja ∧ erlaubt .gehsteig .geraetFahren ⟨nein, nein, nein⟩ = nein ∧ erlaubt .gehsteig .spielen ⟨nein, nein, nein⟩ = ja ∧ erlaubt .gehsteig .spielen ⟨ja, ja, ja⟩ = nein ∧ erlaubt .gehsteig .spielen ⟨ja, ja, offen⟩ = offen ∧
    stoerungVerboten nein ja = ja ∧ stoerungVerboten ja nein = ja ∧ stoerungVerboten nein nein = nein := by
  decide

/-! ## Aufsicht über Kinder (§ 88 Abs 2, § 88a Abs 4) -/

/-- Womit das Kind fährt. -/
inductive Geraet where
  /-- Tretroller, Skateboard, Laufrad: nur mit Muskelkraft. -/
  | muskelkraft
  /-- Ähnliches Gerät mit Motor, das kein E-Scooter und kein Fahrrad ist. -/
  | motor
  | rollschuhe
  deriving DecidableEq, Repr

/-- § 88 Abs 2 Satz 2 und 3, § 88a Abs 4: Braucht das Kind auf der Straße eine Aufsichtsperson ab 16? Für Rollschuhe gilt das nicht in der Wohnstraße. `none`: Wo mit dem Gerät gespielt wird, regelt das Gesetz die Aufsicht nur für Gehsteig und Gehweg.
    * @key p88/abs2/satz2
    * @key p88/abs2/satz3
    * @key p88a/abs4 -/
def aufsichtNoetig (g : Geraet) (o : Ort) (alter : Nat) (radfahrausweis : Bool) : Option Bool :=
  match g with
  | .rollschuhe => some (o != .wohnstrasse && !Alter.alleinErlaubt alter radfahrausweis)
  | .muskelkraft => if o == .gehsteig then some (!Alter.alleinErlaubt alter radfahrausweis && decide (alter < 8)) else none
  | .motor => if o == .gehsteig then some (!Alter.alleinErlaubt alter radfahrausweis) else none

/-- Befund: Mit 8 darf das Kind allein mit dem Tretroller auf den Gehsteig, mit Rollschuhen erst mit 12 oder mit Radfahrausweis. -/
theorem stvo_aufsicht :
    aufsichtNoetig .muskelkraft .gehsteig 7 false = some true ∧ aufsichtNoetig .muskelkraft .gehsteig 8 false = some false ∧ aufsichtNoetig .motor .gehsteig 11 false = some true ∧ aufsichtNoetig .motor .gehsteig 12 false = some false ∧ aufsichtNoetig .motor .gehsteig 10 true = some false ∧
    aufsichtNoetig .rollschuhe .gehsteig 11 false = some true ∧ aufsichtNoetig .rollschuhe .gehsteig 12 false = some false ∧ aufsichtNoetig .rollschuhe .gehsteig 9 true = some false ∧ aufsichtNoetig .rollschuhe .wohnstrasse 5 false = some false ∧ aufsichtNoetig .rollschuhe .freigegebeneFahrbahn 11 false = some true ∧
    aufsichtNoetig .muskelkraft .wohnstrasse 5 false = none ∧ aufsichtNoetig .motor .freigegebeneFahrbahn 11 false = none := by
  decide

/-! ## Rollschuhe (§ 88a) -/

/-- Wo jemand mit Rollschuhen oder Inlineskates fährt. -/
inductive Rollschuhort where
  | gehsteigGehwegSchutzweg
  | fahrbahnUeberqueren
  /-- Der Fahrbahn entlang, ohne dass eine Ausnahme gilt. -/
  | fahrbahnEntlang
  /-- Radfahrstreifen; ob im Ortsgebiet. -/
  | radfahrstreifen (ortsgebiet : Bool)
  /-- Andere Radfahranlage, etwa ein Radweg. -/
  | radweg
  | wohnstrasseBegegnungszoneFussgaengerzone
  /-- Zum Spielen oder für Rollschuhe freigegebene Fahrbahn. -/
  | freigegeben
  deriving DecidableEq, Repr

/-- § 88a Abs 1: Darf man hier nach dem Gesetz mit Rollschuhen fahren? Die Behörde kann Rollschuhfahrern die Benützung von Radfahranlagen durch Verordnung verbieten (§§ 43, 94d Z 4 lit c); das prüft diese Funktion nicht.
    * @key p88a/abs1/satz1
    * @key p88a/abs1/satz2
    * @key p88a/abs1/z1
    * @key p88a/abs1/z2
    * @key p88a/abs1/z3
    * @key p88a/abs1/z4 -/
def rollschuhErlaubt : Rollschuhort → Bool
  | .fahrbahnEntlang => false
  | .radfahrstreifen ortsgebiet => ortsgebiet
  | _ => true

/-- § 88a Abs 2 und 3: Welche Regeln gelten für den Rollschuhfahrer? Auf der Radfahranlage die für Radfahrer samt Fahrtrichtung, sonst die für Fußgänger.
    * @key p88a/abs2
    * @key p88a/abs3/satz2 -/
def giltRadfahrerregel : Rollschuhort → Bool
  | .radfahrstreifen _ | .radweg => true
  | _ => false

/-- § 88a Abs 3 Satz 1: Verhält sich der Rollschuhfahrer richtig? Er darf niemanden gefährden oder behindern und muss sich dort, wo Fußgänger sind, ihrem Tempo anpassen.
    * @key p88a/abs3/satz1 -/
def verhaltenRichtig (o : Rollschuhort) (gefaehrdetOderBehindert tempoAngepasst : Wertung) : Wertung :=
  und (nicht gefaehrdetOderBehindert) (match o with
    | .gehsteigGehwegSchutzweg | .wohnstrasseBegegnungszoneFussgaengerzone => tempoAngepasst
    | _ => ja)

/-- Befund: Rollschuhe dürfen auf den Radweg, aber nicht auf den Radfahrstreifen der Freilandstraße. -/
theorem stvo_rollschuh :
    rollschuhErlaubt .gehsteigGehwegSchutzweg = true ∧ rollschuhErlaubt .fahrbahnUeberqueren = true ∧ rollschuhErlaubt .fahrbahnEntlang = false ∧ rollschuhErlaubt (.radfahrstreifen true) = true ∧ rollschuhErlaubt (.radfahrstreifen false) = false ∧ rollschuhErlaubt .radweg = true ∧
    rollschuhErlaubt .wohnstrasseBegegnungszoneFussgaengerzone = true ∧ rollschuhErlaubt .freigegeben = true ∧ giltRadfahrerregel .radweg = true ∧ giltRadfahrerregel (.radfahrstreifen true) = true ∧ giltRadfahrerregel .gehsteigGehwegSchutzweg = false ∧
    verhaltenRichtig .gehsteigGehwegSchutzweg nein nein = nein ∧ verhaltenRichtig .wohnstrasseBegegnungszoneFussgaengerzone nein offen = offen ∧ verhaltenRichtig .radweg nein nein = ja ∧ verhaltenRichtig .radweg ja ja = nein := by
  decide

end AustrianLawLean.StVO.SpielUndWintersport
