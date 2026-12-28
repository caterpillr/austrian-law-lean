import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Schischulgesetz: Altbewilligungen und Übergangsfristen (§§ 35, 36 Abs 4a und 6)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10001085, § 35 `LSB40009597`,
§ 36 `LSB40005866`.

* **§ 35 Abs 1 SSchG:** Die beim Inkrafttreten „bestehenden, nach dem Salzburger Schischulgesetz 1955 […] oder dem Salzburger
  Schischulgesetz 1976 erteilten Bewilligungen zur Errichtung und Führung einer Schischule gelten als Schischulbewilligungen im Sinne dieses
  Gesetzes.“
* **§ 35 Abs 3 SSchG:** Frühere Prüfungen gelten als jene Prüfung dieses Gesetzes, „der sie hinsichtlich des Prüfungsstoffes entsprechen“.
* **§ 36 Abs 4a SSchG:** Wer nach dem 1. Oktober 1998 Snowboardunterricht außerhalb einer bewilligten Schischule erteilt hat, durfte bis
  1. Dezember 2000 weitermachen, wenn bis dahin die Snowboardlehrer-Ausbildung und die Unternehmerprüfung abgeschlossen waren; danach nur mit
  einer Bewilligung unter der Bedingung, dass bis 1. Dezember 2002 alle Voraussetzungen nach § 15a Abs 2 Z 1 vorliegen.
* **§ 36 Abs 6 SSchG:** Inhaber von Bewilligungen nach dem Recht vor dem 1. Oktober 1998 hatten bis 1. Dezember 2000 ein Anfängerübungsgelände
  und bis 1. Dezember 2008 den Sammelplatz nachzuweisen; sonst ist die Bewilligung zu entziehen, „es sei denn“, der Nachweis ist aus nicht in
  der Person liegenden Umständen unmöglich „und“ der Fortbestand im öffentlichen Interesse notwendig.

**Wortlautfrage:** § 36 Abs 4a Satz 1 lautet in der Gesamtfassung ‚nach dem 1. Oktober 1998 2000 Snowboardunterricht‘; die zweite Jahreszahl
hat keinen erkennbaren Bezug. Das Modell liest ‚nach dem 1. Oktober 1998‘.

## Geltungsbeginn

Die Fristen des § 36 Abs 4a und 6 sind abgelaufen; die Funktionen rechnen, was am Ende der Frist galt, nicht mehr. § 36 Abs 4 (1. Oktober
1998) nennt die §§, die mit LGBl Nr 73/1998 in Kraft traten; § 35 gilt seit dem Inkrafttreten des Gesetzes (§ 34).
§ 36 Abs 4a trat erst mit 1. Dezember 1999 in Kraft (§ 37 Abs 1); `snowboardUebergang` gibt davor `none`.

## Rechtsprechung

Zu §§ 35 und 36 wurde in den gelesenen Entscheidungen keine Aussage gefunden. Abfragen im RIS am 28. 12. 2026: VwGH, Norm »Slbg SchischulG 1989«, 21 Einträge zu 8 Geschäftszahlen (gelesen: die Entscheidungen ab
2002, nicht die drei aus 1991 und 1994). LVwG Salzburg, dieselbe Norm: 2 Einträge, keiner zu §§ 35 oder 36.

## Befunde

* **Beide Ausnahmebedingungen sind nötig** (`entzug_braucht_beides`): Die Unmöglichkeit ohne öffentliches Interesse, oder das Interesse
  ohne die Unmöglichkeit, verhindern den Entzug nach § 36 Abs 6 nicht.

## Nicht modelliert

* § 35 Abs 2, 4 und 5, § 36 Abs 1 bis 3, 5, 7 und 8 (Verordnungen, Verband, Bestrafungen, Organe); § 37 Abs 1 bis 8 und § 38 (Inkrafttreten
  der Novellen); § 37 Abs 9 steht in `SbgSSchG.Schischulbewilligung`.

@nicht-modelliert 10001085/p35/t1: Überschrift.
@nicht-modelliert 10001085/p35/abs2: Fortgeltung alter Verordnungen.
@nicht-modelliert 10001085/p35/abs3/satz1: Gleichhaltung früherer Ausbildungslehrgänge; Vergleich von Lehrstoff und Ausbildungsziel.
@nicht-modelliert 10001085/p35/abs3/satz3: Recht zur Führung der Bezeichnung und des Abzeichens.
@nicht-modelliert 10001085/p35/abs4: Überleitung des Verbandes und seiner Satzungen und Organe.
@nicht-modelliert 10001085/p35/abs5: Gleichhaltung alter Bestrafungen.
@nicht-modelliert 10001085/p36/t1: Überschrift.
@nicht-modelliert 10001085/p36/abs1: Inkrafttreten einer Novelle.
@nicht-modelliert 10001085/p36/abs2: Inkrafttreten einzelner Bestimmungen.
@nicht-modelliert 10001085/p36/abs3: Schischulen, die beim Inkrafttreten in denselben Gemeinden bestanden; abgeschlossener Sachverhalt.
@nicht-modelliert 10001085/p36/abs4: Inkrafttreten der Novelle 1998.
@nicht-modelliert 10001085/p36/abs5: Fortgeltung von Verordnungen und Beschlüssen.
@nicht-modelliert 10001085/p36/abs7: Besetzung einer Prüfungskommission, solange es keine Snowboardschulleiter gibt.
@nicht-modelliert 10001085/p36/abs8/satz1: Amtsperiode der 1998 im Amt befindlichen Organe; abgelaufen.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35 Abs 1 und 3, 36 Abs 4a und 6 Salzburger Schischulgesetz (Altbewilligungen, Übergangsfristen) | `entzug_braucht_beides`

namespace AustrianLawLean.SbgSSchG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Herkunft einer Schischulbewilligung. -/
inductive Herkunft where
  /-- Nach dem Salzburger Schischulgesetz 1955 oder 1976. -/
  | gesetz1955oder1976
  | diesesGesetz
  | sonstiges
  deriving DecidableEq, Repr

/-- § 35 Abs 1: Gilt eine Bewilligung als Schischulbewilligung dieses Gesetzes? Eine alte nur, wenn sie beim Inkrafttreten bestand.

    @key 10001085/p35/abs1 -/
def giltAlsSchischulbewilligung (h : Herkunft) (bestandBeiInkrafttreten : Bool) : Bool :=
  match h with
  | .diesesGesetz => true
  | .gesetz1955oder1976 => bestandBeiInkrafttreten
  | .sonstiges => false

/-- § 35 Abs 3 Satz 2: Eine früher erfolgreich abgelegte Prüfung gilt als jene Prüfung, der sie im Prüfungsstoff entspricht.

    @key 10001085/p35/abs3/satz2 -/
def altePruefungGilt (bestanden : Bool) (stoffEntspricht : Wertung) : Wertung := und (ofBool bestanden) stoffEntspricht

/-- § 36 Abs 4a Satz 1: Durfte eine Person, die nach dem 1. Oktober 1998 außerhalb einer Schischule Snowboardunterricht erteilt hat, am `tag`
    weitermachen? Bis 1. Dezember 2000, wenn sie bis dahin Ausbildung und Unternehmerprüfung abgeschlossen hat (**Lesart**: die Bedingung wird
    rückblickend beurteilt). `none` nach dem 1. Dezember 2000 (dann gilt Satz 2) und vor dem
    1. Dezember 1999: Erst dann trat Abs 4a in Kraft (§ 37 Abs 1).

    @key 10001085/p36/abs4a/satz1 -/
def snowboardUebergang (tag : Datum) (vorherErteilt ausbildungBisDez2000 unternehmerBisDez2000 : Bool) : Option Bool :=
  if Datum.lt tag ⟨1999, 12, 1⟩ || Datum.lt ⟨2000, 12, 1⟩ tag then none
  else some (vorherErteilt && ausbildungBisDez2000 && unternehmerBisDez2000)

/-- § 36 Abs 4a Satz 2: Befugnis ab dem 1. Dezember 2000 aus einer an die Bedingung geknüpften Bewilligung: Sie trägt, solange die
    Bedingung bis zum 1. Dezember 2002 erfüllt wird; danach muss sie erfüllt sein. Befugt sind nur „diese Personen“, die
    nach dem 1. Oktober 1998 außerhalb einer Schischule unterrichtet haben (`vorherErteilt`). `none` vor dem 1. Dezember 2000.

    @key 10001085/p36/abs4a/satz2 -/
def bedingteBewilligungTraegt (tag : Datum) (vorherErteilt bedingteBewilligung voraussetzungenBisDez2002 : Bool) : Option Wertung :=
  if Datum.lt tag ⟨2000, 12, 1⟩ then none
  else some (if Datum.le tag ⟨2002, 12, 1⟩ then ofBool (vorherErteilt && bedingteBewilligung)
    else ofBool (vorherErteilt && bedingteBewilligung && voraussetzungenBisDez2002))

/-- § 36 Abs 6: Ist eine nach früherem Recht erteilte Schischulbewilligung zu entziehen? `gelaendeBis2000`, `sammelplatzBis2008`: die
    Nachweise rechtzeitig erbracht. Am `tag` ist ein Nachweis erst fällig, wenn seine Frist abgelaufen ist. Nicht entzogen wird nur bei
    unverschuldet unmöglichem Nachweis **und** notwendigem Fortbestand; die Unmöglichkeit
    ist je fälligem und fehlendem Nachweis gefragt (`gelaendeUnmoeglich`, `sammelplatzUnmoeglich`).

    @key 10001085/p36/abs6 -/
def entziehungPflicht (tag : Datum) (altesRecht gelaendeBis2000 sammelplatzBis2008 : Bool)
    (gelaendeUnmoeglich sammelplatzUnmoeglich fortbestandNotwendig : Wertung) : Wertung :=
  let gel : Bool := Datum.lt ⟨2000, 12, 1⟩ tag && !gelaendeBis2000
  let sam : Bool := Datum.lt ⟨2008, 12, 1⟩ tag && !sammelplatzBis2008
  let unmoeglich : Wertung := und (if gel then gelaendeUnmoeglich else ja) (if sam then sammelplatzUnmoeglich else ja)
  und (ofBool (altesRecht && (gel || sam))) (nicht (und unmoeglich fortbestandNotwendig))

/-! ## Sätze und Beispiele -/

theorem alt_bewilligung_nur_bestehende :
    giltAlsSchischulbewilligung .gesetz1955oder1976 true = true ∧ giltAlsSchischulbewilligung .gesetz1955oder1976 false = false ∧
    giltAlsSchischulbewilligung .diesesGesetz false = true ∧ giltAlsSchischulbewilligung .sonstiges true = false := by
  decide

example : altePruefungGilt true ja = ja ∧ altePruefungGilt false ja = nein ∧ altePruefungGilt true offen = offen := by decide

theorem snowboard_uebergang_grenze :
    snowboardUebergang ⟨2000, 12, 1⟩ true true true = some true ∧ snowboardUebergang ⟨2000, 12, 2⟩ true true true = none ∧
    snowboardUebergang ⟨1999, 12, 1⟩ true false true = some false ∧ snowboardUebergang ⟨1999, 11, 30⟩ true true true = none ∧
    snowboardUebergang ⟨2000, 1, 1⟩ false true true = some false ∧ snowboardUebergang ⟨2000, 1, 1⟩ true true false = some false := by
  decide

theorem bedingte_bewilligung_grenze :
    bedingteBewilligungTraegt ⟨2002, 12, 1⟩ true true false = some ja ∧ bedingteBewilligungTraegt ⟨2002, 12, 2⟩ true true false = some nein ∧
    bedingteBewilligungTraegt ⟨2003, 1, 1⟩ true true true = some ja ∧ bedingteBewilligungTraegt ⟨2001, 1, 1⟩ true false true = some nein ∧
    bedingteBewilligungTraegt ⟨2001, 1, 1⟩ false true true = some nein ∧ bedingteBewilligungTraegt ⟨2000, 11, 30⟩ true true true = none := by
  decide

/-- Fehlt nur der Sammelplatz, entfällt der Entzug nur, wenn seine Unmöglichkeit und die Notwendigkeit beide bejaht sind. -/
theorem entzug_braucht_beides (g u n : Wertung) (h : entziehungPflicht ⟨2009, 1, 1⟩ true true false g u n = nein) : u = ja ∧ n = ja := by
  revert h
  cases g <;> cases u <;> cases n <;> decide

example : entziehungPflicht ⟨2009, 1, 1⟩ true true false nein ja ja = nein := by decide
example : entziehungPflicht ⟨2009, 1, 1⟩ true true false ja ja nein = ja := by decide
example : entziehungPflicht ⟨2009, 1, 1⟩ true true false ja nein ja = ja := by decide
/-- Fehlen beide Nachweise, muss jeder für sich unmöglich gewesen sein. -/
example : entziehungPflicht ⟨2009, 1, 1⟩ true false false nein ja ja = ja ∧ entziehungPflicht ⟨2009, 1, 1⟩ true false false ja ja ja = nein := by
  decide

theorem entzug_fristen :
    entziehungPflicht ⟨2000, 12, 1⟩ true false false nein nein nein = nein ∧
    entziehungPflicht ⟨2000, 12, 2⟩ true false true nein nein nein = ja ∧
    entziehungPflicht ⟨2008, 12, 1⟩ true true false nein nein nein = nein ∧
    entziehungPflicht ⟨2008, 12, 2⟩ true true false nein nein nein = ja ∧
    entziehungPflicht ⟨2009, 1, 1⟩ false false false nein nein nein = nein ∧
    entziehungPflicht ⟨2009, 1, 1⟩ true true true nein nein nein = nein ∧
    entziehungPflicht ⟨2009, 1, 1⟩ true true false nein offen ja = offen := by
  decide

/-- § 36 Abs 8 Satz 2: Solange nicht zumindest zwei Snowboardlehrer oder Snowboardschulleiter Pflichtmitglieder sind, gilt § 30 in der
    Fassung vor LGBl Nr 73/1998. Ist § 30 in der geltenden Fassung (die `SbgSSchG.Verband` rechnet) anzuwenden?

    @key 10001085/p36/abs8/satz2 -/
def neuerParagraph30Anwendbar (snowboardPflichtmitglieder : Nat) : Bool := decide (2 ≤ snowboardPflichtmitglieder)

example : neuerParagraph30Anwendbar 1 = false ∧ neuerParagraph30Anwendbar 2 = true := by decide

end AustrianLawLean.SbgSSchG.Uebergang
