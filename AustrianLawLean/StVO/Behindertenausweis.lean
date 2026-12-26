import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Parkausweis für Menschen mit Behinderungen (§ 29b StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 29b (`NOR40276970`) in Kraft ab
24. April 2026.

* **Den Ausweis** bekommt, wer einen Behindertenpass mit der Zusatzeintragung hat, dass öffentliche Verkehrsmittel unzumutbar sind.
* **Halten** darf man damit auch im Halte- und Parkverbot und in zweiter Spur, aber nur zum Ein- und Aussteigen samt Rollstuhl.
* **Parken** darf man damit im Parkverbot, in der Kurzparkzone ohne Zeitgrenze und in der Fußgängerzone während der Ladezeit oder wenn sie befahren werden darf.
* **Mitfahren genügt:** Die Rechte gelten auch für den Lenker, solange er jemanden mit Ausweis befördert.
* **Behindertenparkplatz:** Dort darf man mit dem Ausweis halten und parken, aber nur, wenn er sichtbar angebracht ist.
* **Beim Parken** muss der Ausweis gut sichtbar hinter der Windschutzscheibe liegen.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §29b“ und nach § 29b Abs 1, 2 und 4; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **VwGH 2009/02/0307** (Dokumentnummern `JWR_2009020307_20091218X05` und `JWR_2009020307_20091218X04`): Halten nach Abs 2 darf man nur für »die Dauer dieser Tätigkeiten«. Die Begleitung zu einem Ziel gehört nicht dazu; sieben Minuten dafür waren zu lang.
* **VwGH Ra 2023/16/0108** (`ECLI:AT:VWGH:2026:RA2023160108.L01`), zur Linzer Parkgebühr: Es genügt nicht, dass jemand den Ausweis besitzt; das Fahrzeug muss damit gekennzeichnet sein. Ausweise konnten schon vor 2014 befristet sein (`ECLI:AT:VWGH:2026:RA2023160108.L03`).
* **VwGH Ro 2017/02/0019** (`ECLI:AT:VWGH:2018:RO2017020019.J01`): Dass eine Bundesbehörde den Ausweis ausgibt und einzieht, beruht allein auf der Verfassungsbestimmung des Abs 1a.

## Befunde

* **Halteverbot nur zum Aussteigen, Parkverbot zum Parken** (`ausweis_halten_beispiele`, `ausweis_parken_beispiele`): Wer jemanden im Halteverbot ins Haus begleitet, ist nicht mehr gedeckt.
* **Der Ausweis allein genügt nicht** (`ausweis_sichtbar_beispiele`): Beim Parken muss er sichtbar angebracht sein.
* **Behindertenparkplatz: Ausweis immer sichtbar** (`behindertenparkplatz_beispiele`): Dort genügt es auch beim kurzen Halten nicht, ihn auf Verlangen zu zeigen.
* **Ein Tag fehlt im Gesetz** (`ausweis_gueltig_beispiele`): Für Ausweise, die genau am 1. Jänner 2001 ausgestellt wurden, sagt Abs 6 nichts; er regelt nur die davor und die danach.

## Auslegung

* **Ohne sichtbaren Ausweis:** Abs 4 ordnet an, wie der Ausweis anzubringen ist. Das Modell behandelt das als Voraussetzung des Rechts zu parken, wie es der VwGH für die Parkgebühr tut; für § 29b Abs 3 selbst wurde kein Rechtssatz gefunden.
* **Alte Ausweise, die der Verordnung ihrer Zeit nicht entsprechen,** verleihen nach dem Modell keine Rechte. Abs 6 sagt das nicht ausdrücklich; er lässt nur die entsprechenden weitergelten.
* **Behindertenparkplatz:** § 29b Abs 4 setzt voraus, dass man dort mit dem Ausweis halten und parken darf; das Recht selbst folgt aus dem Zeichen mit der Zusatztafel (§ 54 Abs 5 lit h).
* **Fußgängerzone:** „während der Zeit, in der eine Ladetätigkeit vorgenommen“ werden darf, heißt die allgemeine Ladezeit der Zone, nicht eine eigene Ladetätigkeit.

## Zeitlicher Bereich

* Alte Ausweise von vor 2001 gelten seit 1. Jänner 2016 nicht mehr (Abs 6). Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p29b/abs1/satz2: Verordnung über das Aussehen des Ausweises.
* @nicht-modelliert p29b/abs1a: Verfassungsbestimmung über die Besorgung durch Bundesbehörden; keine Rechtsfolge für den Inhaber.
* Voraussetzungen der Zusatzeintragung: `BBG.Zusatzeintragungen`. Befreiung von Parkgebühren: Landes- und Gemeinderecht, etwa `WrParkG.Parkometer`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 29b StVO | `ausweis_halten_beispiele`, `ausweis_parken_beispiele`, `ausweis_sichtbar_beispiele`, `behindertenparkplatz_beispiele`, `ausweis_gueltig_beispiele`

namespace AustrianLawLean.StVO.Behindertenausweis

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Der Ausweis (§ 29b Abs 1, 5 und 6) -/

/-- § 29b Abs 1 Satz 1: Ist der Ausweis auf Antrag auszufolgen? Behindertenpass mit der Zusatzeintragung „Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel wegen dauerhafter Mobilitätseinschränkung aufgrund einer Behinderung“.
    * @key p29b/abs1/satz1 -/
def ausweisAuszufolgen (behindertenpass zusatzeintragungUnzumutbarkeit antrag : Bool) : Bool := behindertenpass && zusatzeintragungUnzumutbarkeit && antrag

/-- Welcher Ausweis vorliegt. -/
inductive Ausweis where
  /-- Nach dem geltenden Abs 1. -/
  | geltend
  /-- Alter Ausweis; `entsprichtAlterVerordnung`: Er entspricht der Verordnung seiner Zeit (BGBl Nr 655/1976 oder BGBl II Nr 252/2000). -/
  | alt (ausgestellt : Datum) (entsprichtAlterVerordnung : Bool)
  /-- Einer ausländischen Behörde oder Organisation; ob er im Wesentlichen einem österreichischen entspricht. -/
  | auslaendisch (entsprichtImWesentlichen : Wertung)
  deriving DecidableEq, Repr

/-- § 29b Abs 5 und 6: Verleiht der Ausweis an diesem Tag die Rechte nach Abs 2 bis 4? Alte Ausweise von vor 2001 nur bis 31. Dezember 2015. Für den 1. Jänner 2001 als Ausstellungstag sagt Abs 6 nichts (`offen`). Eine Befristung oder
    Einziehung im Einzelfall ist nicht berücksichtigt.
    * @key p29b/abs5
    * @key p29b/abs6/satz1
    * @key p29b/abs6 -/
def Ausweis.gilt (amTag : Datum) : Ausweis → Wertung
  | .geltend => ja
  | .alt a entspricht =>
    if !entspricht then nein
    else if a.lt ⟨2001, 1, 1⟩ then ofBool (amTag.le ⟨2015, 12, 31⟩)
    else if (⟨2001, 1, 1⟩ : Datum).lt a then ja
    else offen
  | .auslaendisch e => e

/-- Befund: Ausweise von vor 2001 gelten nicht mehr, jüngere schon. Für den Ausstellungstag 1. Jänner 2001 fehlt eine Regel. Gleichwertige ausländische Ausweise gelten auch in Österreich. -/
theorem ausweis_gueltig_beispiele :
    Ausweis.gilt ⟨2026, 12, 26⟩ .geltend = ja ∧ Ausweis.gilt ⟨2026, 12, 26⟩ (.alt ⟨2000, 12, 31⟩ true) = nein ∧ Ausweis.gilt ⟨2015, 12, 31⟩ (.alt ⟨2000, 12, 31⟩ true) = ja ∧
    Ausweis.gilt ⟨2016, 1, 1⟩ (.alt ⟨2000, 12, 31⟩ true) = nein ∧ Ausweis.gilt ⟨2026, 12, 26⟩ (.alt ⟨2001, 1, 1⟩ true) = offen ∧ Ausweis.gilt ⟨2026, 12, 26⟩ (.alt ⟨2001, 1, 2⟩ true) = ja ∧
    Ausweis.gilt ⟨2026, 12, 26⟩ (.alt ⟨2005, 5, 5⟩ false) = nein ∧ Ausweis.gilt ⟨2026, 12, 26⟩ (.auslaendisch ja) = ja ∧ Ausweis.gilt ⟨2026, 12, 26⟩ (.auslaendisch offen) = offen ∧
    ausweisAuszufolgen true true true = true ∧ ausweisAuszufolgen true false true = false ∧ ausweisAuszufolgen false true true = false ∧ ausweisAuszufolgen true true false = false := by
  decide

/-! ## Halten und Parken (§ 29b Abs 2 bis 4) -/

/-- Wer mit dem Fahrzeug unterwegs ist. -/
inductive Benuetzung where
  /-- Der Inhaber lenkt selbst. -/
  | inhaberLenkt
  /-- Der Inhaber fährt mit und wird gerade befördert. -/
  | inhaberFaehrtMit
  /-- Der Inhaber ist nicht dabei. -/
  | ohneInhaber
  deriving DecidableEq, Repr

/-- Wo das Fahrzeug steht. -/
inductive Ort where
  /-- Zeichen „Halten und Parken verboten“ oder durchgehende gelbe Linie. -/
  | halteUndParkverbot
  /-- Abseits des Fahrbahnrands, etwa in zweiter Spur (§ 23 Abs 2). -/
  | nichtAmRand
  /-- Zeichen „Parken verboten“ oder unterbrochene gelbe Linie. -/
  | parkverbot
  | kurzparkzone
  /-- Parkverbot für ein ganzes Ortsgebiet (§ 44 Abs 4). -/
  | parkverbotOrtsgebiet
  /-- Fußgängerzone; ob gerade Ladezeit ist oder die Zone nach § 76a Abs 2a befahren werden darf. -/
  | fussgaengerzone (offeneZeit : Bool)
  /-- Für Menschen mit Behinderungen freigehaltener Abstellplatz (§ 43 Abs 1 lit d): „Halten und Parken verboten“ mit der Rollstuhltafel. -/
  | behindertenparkplatz
  /-- Andere Verbote, etwa vor einer Einfahrt, auf dem Schutzweg oder dem Gehsteig. -/
  | anderesVerbot
  deriving DecidableEq, Repr

/-- Was mit dem Fahrzeug geschieht. -/
inductive Vorgang where
  /-- Ein- oder Aussteigen des Inhabers samt Ein- oder Ausladen seiner Behelfe, nur so lange, wie das dauert. -/
  | einOderAussteigen
  /-- Jedes längere Stehen, auch die Begleitung zu einem Ziel. -/
  | laengerStehen
  deriving DecidableEq, Repr

/-- § 29b Abs 2 und 3: Erlaubt der Ausweis das Stehen an diesem Ort? Im Halteverbot und in zweiter Spur nur für das Ein- und Aussteigen; im Parkverbot, in der Kurzparkzone, in der offenen Fußgängerzone und auf dem
    Behindertenparkplatz (`Verkehrszeichen.stehenVerboten`, § 54 Abs 5 lit h) auch länger.
    * @key p29b/abs2/satz1
    * @key p29b/abs2/lita
    * @key p29b/abs2/litb
    * @key p29b/abs2/s1
    * @key p29b/abs3/satz1
    * @key p29b/abs3/lita
    * @key p29b/abs3/litb
    * @key p29b/abs3/litc
    * @key p29b/abs3/litd
    * @key p29b/abs3/s1 -/
def erlaubtOrt : Ort → Vorgang → Bool
  | .halteUndParkverbot, v | .nichtAmRand, v => v == .einOderAussteigen
  | .parkverbot, _ | .kurzparkzone, _ | .parkverbotOrtsgebiet, _ | .behindertenparkplatz, _ => true
  | .fussgaengerzone offeneZeit, _ => offeneZeit
  | .anderesVerbot, _ => false

/-- § 29b Abs 4: Wie der Ausweis verwendet wird. -/
structure Verwendung where
  /-- Gut erkennbar hinter der Windschutzscheibe, bei anderen Fahrzeugen an sonst geeigneter Stelle. -/
  sichtbarAngebracht : Bool
  /-- Auf Verlangen vorgewiesen oder kein Verlangen. -/
  vorgewiesenAufVerlangen : Bool
  deriving DecidableEq, Repr

/-- § 29b Abs 4: Ist der Ausweis richtig verwendet? Beim Halten zum Ein- und Aussteigen im Halteverbot oder in zweiter Spur genügt das Vorweisen auf Verlangen, beim Parken muss er sichtbar angebracht sein,
    auf freigehaltenen Behindertenparkplätzen (§ 43 Abs 1 lit d) beim Halten und beim Parken.
    * @key p29b/abs4/satz1
    * @key p29b/abs4/satz2 -/
def richtigVerwendet (o : Ort) (v : Verwendung) : Bool :=
  if o == .halteUndParkverbot || o == .nichtAmRand then v.vorgewiesenAufVerlangen else v.sichtbarAngebracht

/-- § 29b Abs 2 bis 6: Ist das Stehen auf Grund des Ausweises erlaubt? `nein` heißt nur, dass der Ausweis nicht hilft. -/
def erlaubt (amTag : Datum) (a : Ausweis) (b : Benuetzung) (o : Ort) (vorgang : Vorgang) (v : Verwendung) : Wertung :=
  und (a.gilt amTag) (ofBool (b != .ohneInhaber && erlaubtOrt o vorgang && richtigVerwendet o v))

/-- Ausweis sichtbar und vorgewiesen. -/
def richtig : Verwendung := ⟨true, true⟩

/-- Befund: Im Halteverbot darf man mit dem Ausweis zum Aussteigen stehen bleiben, nicht aber warten oder jemanden begleiten. Das gilt auch, wenn der Inhaber nur mitfährt. -/
theorem ausweis_halten_beispiele :
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .halteUndParkverbot .einOderAussteigen richtig = ja ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .halteUndParkverbot .einOderAussteigen richtig = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .halteUndParkverbot .laengerStehen richtig = nein ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .nichtAmRand .einOderAussteigen richtig = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .nichtAmRand .laengerStehen richtig = nein ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .ohneInhaber .halteUndParkverbot .einOderAussteigen richtig = nein ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .anderesVerbot .einOderAussteigen richtig = nein := by
  decide

/-- Befund: Im Parkverbot und in der Kurzparkzone darf man mit dem Ausweis ohne Zeitgrenze parken, in der Fußgängerzone nur während der Ladezeit oder wenn sie befahren werden darf. -/
theorem ausweis_parken_beispiele :
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .parkverbot .laengerStehen richtig = ja ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .kurzparkzone .laengerStehen richtig = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .parkverbotOrtsgebiet .laengerStehen richtig = ja ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt (.fussgaengerzone true) .laengerStehen richtig = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt (.fussgaengerzone false) .laengerStehen richtig = nein ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .ohneInhaber .parkverbot .laengerStehen richtig = nein ∧
    erlaubt ⟨2026, 12, 26⟩ (.alt ⟨1999, 6, 1⟩ true) .inhaberLenkt .parkverbot .laengerStehen richtig = nein ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .anderesVerbot .laengerStehen richtig = nein := by
  decide

/-- Befund: Beim Parken muss der Ausweis sichtbar sein; beim kurzen Halten zum Aussteigen genügt es, ihn auf Verlangen zu zeigen. -/
theorem ausweis_sichtbar_beispiele :
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .kurzparkzone .laengerStehen ⟨false, true⟩ = nein ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .kurzparkzone .laengerStehen ⟨true, false⟩ = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .halteUndParkverbot .einOderAussteigen ⟨false, true⟩ = ja ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .halteUndParkverbot .einOderAussteigen ⟨true, false⟩ = nein ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .nichtAmRand .einOderAussteigen ⟨true, false⟩ = nein := by
  decide

/-- Befund: Auf dem Behindertenparkplatz muss der Ausweis sichtbar sein, auch wenn man nur kurz hält. Ohne den Inhaber hilft er auch dort nicht. -/
theorem behindertenparkplatz_beispiele :
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .behindertenparkplatz .laengerStehen richtig = ja ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .behindertenparkplatz .einOderAussteigen ⟨true, false⟩ = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .behindertenparkplatz .laengerStehen ⟨false, true⟩ = nein ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .behindertenparkplatz .einOderAussteigen ⟨false, true⟩ = nein ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .ohneInhaber .behindertenparkplatz .laengerStehen richtig = nein := by
  decide

end AustrianLawLean.StVO.Behindertenausweis
