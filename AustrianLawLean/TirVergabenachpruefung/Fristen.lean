import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Tiroler Vergabenachprüfungsgesetz 2018: Antrags-, Feststellungs- und Entscheidungsfristen, Mutwillensstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer 20000737. Dokumentnummern (`LTI…`): § 10 `LTI40041112`, § 19 Abs 2 `LTI40041121`, § 21 Abs 7 und 8 `LTI40041123`,
§ 23 `LTI40041125`, § 28 Abs 3 bis 5 `LTI40041935`. Die Fassung des Gesetzes gilt seit 22. August 2018 (Tabelle des RIS); für § 21
Abs 7 Z 2 und Abs 8 gilt eine zweite Fassung ab 1. März 2019 (§ 28 Abs 3 und 4).

Die Antragsfrist des § 10 Abs 1 (zehn Tage elektronisch oder bei Bekanntmachung, 15 Tage auf dem Postweg) und die Verschiebung
nach § 33 Abs 2 AVG sind der gemeinsame Rahmen `LandesVergabe.Nachpruefung`; hier werden sie nur verwendet.

## Modelliert

* § 10 Abs 1: Antrag auf Nachprüfung, zehn bzw. 15 Tage ab Übermittlung oder Bekanntmachung (`antragsEnde`).
* § 10 Abs 2: Direktvergabe, zehn Tage ab Kenntnis oder Kennenmüssen (`direktEnde`).
* § 19 Abs 2: Feststellungsantrag nach § 18 Abs 1, sechs Monate ab Kenntnis vom Zuschlag oder Widerruf (`feststellungsEnde`).
* § 21 Abs 7 und 8: Frist für die Folgen der Abs 2 bis 6 (Nichtigerklärung des Vertrags, Aufhebung), sechs Monate ab dem auf den
  Zuschlag folgenden Tag; für verbliebene Bieter (Z 2 bis 4) und nicht verbliebene Bieter (Z 2) 30 Tage ab Mitteilung bzw.
  Bekanntgabe (`abs7Ende`, `abs7Rechtzeitig`).
* § 23 Abs 1 bis 3: Entscheidungsfristen (zwei Monate; zehn bzw. 15 Tage für die einstweilige Verfügung; vier Monate für die
  Feststellung) (`entscheidungNichtigerklaerung`, `entscheidungEinstweilig`, `entscheidungFeststellung`).
* § 23 Abs 4: Mutwillensstrafe, höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20.000 Euro, bei
  Konzessionsvergaben höchstens 40.000 Euro (`mutwillenstrafeImRahmen`, in Cent, ohne Rundung).

## Geltungsbeginn

Maßgeblich ist nach § 28 Abs 2 der Zeitpunkt der Einleitung des Vergabeverfahrens („nach der zum Zeitpunkt der Einleitung
… geltenden Rechtslage“, für die beim Landesverwaltungsgericht anhängigen Verfahren). Deshalb nehmen alle Funktionen die Eingabe
`einleitung` und liefern für Vergabeverfahren vor dem 22. August 2018 `none`. Die Abweichung des § 21 Abs 7 Z 2 und Abs 8 gilt nach
§ 28 Abs 3 bis 5 erst ab dem 1. März 2019; ihr Ende liefern die Funktionen für Zuschläge davor `none`, weil die zweite Fassung dort
abweicht und hier nicht abgeglichen ist.

## Lesarten

* **Entscheidung = Absendung** (§ 23 Abs 2 und 3): Die Frist ist gewahrt, wenn die Erledigung abgesendet wurde. Für Abs 1 und 3 wird
  dasselbe gelesen (Lesart).
* **Zählweise der Monate** (§ 32 Abs 2 AVG): Die Frist endet am gleichen Tag des letzten Monats wie das Ereignis, fehlt dieser, am
  letzten Tag des Monats (`Datum.plusMonate`). Der Tag des Ereignisses zählt nicht mit.
* **Verschiebung am freien Tag:** Antragsfristen rücken nach § 33 Abs 2 AVG auf den nächsten Werktag, wie im gemeinsamen Rahmen
  (`Fristende.endeAvgOderArt5`). Wo AVG und Art 5 EuFrÜb nicht auf denselben Tag führen, ist das Ende `offen`.
* **Ausdruck „ab dem auf die Zuschlagserteilung folgenden Tag“** (§ 21 Abs 7 Satz 1): Das Ereignis ist der Zuschlag; die Frist endet am
  gleichen Tag des sechsten Monats danach.
* **Abweichung in § 21 Abs 7 Satz 2** („Abweichend davon“): Die 30 Tage ersetzen die Sechs-Monats-Frist für die beiden genannten
  Antragsarten. Für einen nicht verbliebenen Bieter mit Z 3 oder 4 nennt Satz 2 keine Frist; das Modell gibt ihm die Sechs-Monats-Frist
  (Lesart, wie bei den anderen Landesgesetzen dieser Familie).
* **Ausnahme des § 21 Abs 8** (Z 2, Vergabe ohne vorherige Bekanntmachung, begründete Entscheidung, Zuschlag nach zehn Tagen): eine
  Eingabe `ausnahme`. Greift sie (`ja`) oder ist sie offen, liefert `abs7Ende` `none`; das Modell prüft sie nicht.

## Rechtsprechung

Abfragen über den Reader (Stand 30. 12. 2026, nach dem Titel „Tiroler Vergabenachprüfungsgesetz“): kein Rechtssatz beim Vwgh, Lvwg,
Vfgh gefunden. Die Lesarten oben sind deshalb solche des Modells, keine Rechtsprechung.

## Befunde

* Für einen verbliebenen Bieter endet die Frist des § 21 Abs 7 Satz 2 Z 1 nach 30 Tagen, sonst nach sechs Monaten (Beispiel unten).
* Die Entscheidungsfristen des § 23 nennen keine ausdrückliche Rechtsfolge; das Modell sagt nur, ob die Erledigung rechtzeitig
  abgesendet wurde.

## Nicht modelliert

* § 10 Abs 3 (Ausschreibung, Anfechtung in der Zeit bis zur Angebotsfrist, bei mehr als 17 Tagen) und § 10 Abs 4 bis 6:
  gemeinsamer Baustein `LandesVergabe.Nachpruefung.ausschreibungsEnde` wäre möglich, hier nicht eingesetzt.
* § 18 Abs 4 (Fortführung als Feststellungsverfahren nach Zuschlag, sechs Wochen ab Kenntnis, längstens sechs Monate nach dem
  Zuschlag, Verfahren ruht bis dahin; die Zeit vor VfGH und VwGH wird nicht eingerechnet): nicht gerechnet.
* § 19 Abs 1 und 3 bis 6 (Inhalt und Zulässigkeit des Feststellungsantrags, Vergebührung, Schlichtung) und § 21 Abs 1 bis 6
  (Voraussetzungen der Nichtigerklärung und Ausnahmen): keine Frist mit Tag, die hier gerechnet werden müsste. Die Geldbuße des
  § 21 Abs 9 bis 11 ist nicht gerechnet.
* § 5 bis § 9, § 11 bis § 17, § 20, § 22 (Auskunft, Akteneinsicht, Zustellung, Verhandlung, einstweilige Verfügung im Einzelnen,
  Parteien, Unwirksamerklärung): keine Frist mit Tag.
* § 24 (Gebühren und Gebührenersatz), § 25 (Datenschutz), § 26 und § 27 (Verweise, Unionsrecht): nicht gerechnet.
* COVID-19-Fristen: `antragsEnde`, `direktEnde`, `feststellungsEnde`, `abs7Ende` liefern `none`, wenn eine Frist in den Zeitraum vom
  22. März bis 30. April 2020 fällt (gemeinsamer Baustein `covidBetroffenAntrag`); das vollständige Ende der Hemmung ist nicht gerechnet.

-/

-- Modultabelle: § 10 Abs 1 und 2, § 19 Abs 2, § 21 Abs 7 und 8, § 23 Abs 1 bis 4 Tiroler Vergabenachprüfungsgesetz 2018: Antragsfristen, Direktvergabe, Feststellung, Abweichung der 30 Tage, Entscheidungsfristen, Mutwillensstrafe | `ti_feststellung_sechs_monate`, `ti_abs7_bieter_kuerzer`, `ti_mutwillen_konzession`

namespace AustrianLawLean.TirVergabenachpruefung.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung (Zustellweg fristende antragsfristTage direktvergabeFristTage covidBetroffenAntrag)

/-- Die Fassung seit 22. August 2018 (Inkrafttreten nach der Tabelle des RIS), gemessen am Tag der Einleitung des Vergabeverfahrens
(`einleitung`, § 28 Abs 2). `none` heißt: vor diesem Tag nicht geprüft. -/
def inkraft2018 (einleitung : Datum) : Bool := Datum.le ⟨2018, 8, 22⟩ einleitung

/-- Die zweite Fassung der Abweichung des § 21 Abs 7 Z 2 und des Abs 8 (§ 28 Abs 3 bis 5): gilt ab dem 1. März 2019, gemessen am
Zuschlag (der Zeitraum steht im Gesetz, nicht das Vergabeverfahren). -/
def inkraftZ2 (zuschlag : Datum) : Bool := Datum.le ⟨2019, 3, 1⟩ zuschlag

/-- Die Tageszahl (`Datum.toTag`) ist nur für Daten ab dem Jahr 2000 zählbar; jede Frist hier beginnt später. -/
def zaehlbar (d : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ d

/-- § 10 Abs 1: Frist für den Antrag auf Nachprüfung, ab dem Tag der Übermittlung bzw. Bereitstellung (`beginn`). Zehn Tage bei
elektronischem Weg, Telefax oder Bekanntmachung, 15 Tage auf dem Postweg (`Zustellweg`). `none`: nicht geprüft (vor dem
22. 8. 2018 oder in der COVID-Zeit). -/
def antragsEnde (einleitung beginn : Datum) (w : Zustellweg) : Option Fristende.Ende :=
  if !inkraft2018 einleitung || covidBetroffenAntrag beginn (antragsfristTage w) then none
  else some (fristende beginn (antragsfristTage w))

/-- § 10 Abs 2: Direktvergabe, zehn Tage ab dem Tag, an dem der Antragsteller von der Entscheidung Kenntnis erlangt hat oder
erlangen hätte können (`kenntnis`). -/
def direktEnde (einleitung kenntnis : Datum) : Option Fristende.Ende :=
  if !inkraft2018 einleitung || covidBetroffenAntrag kenntnis direktvergabeFristTage then none
  else some (fristende kenntnis direktvergabeFristTage)

/-- § 19 Abs 2: Feststellungsantrag nach § 18 Abs 1, sechs Monate ab dem Tag der Kenntnis vom Zuschlag oder Widerruf (`kenntnis`).
Die Monate werden nach `Datum.plusMonate` gezählt, das Ende nach § 33 Abs 2 AVG verschoben. -/
def feststellungsEnde (einleitung kenntnis : Datum) : Option Fristende.Ende :=
  let e := kenntnis.plusMonate 6
  if !zaehlbar kenntnis || !inkraft2018 einleitung || covidBetroffenAntrag kenntnis (e.toTag - kenntnis.toTag) then none
  else some (Fristende.endeAvgOderArt5 e)

/-- Die Antragsarten des § 21 Abs 7. `bieterZ2bis4`: verbliebener Bieter, Antrag nach § 18 Abs 1 Z 2 bis 4 (Satz 2 Z 1).
`nichtBieterZ2`: kein verbliebener Bieter, Antrag nach § 18 Abs 1 Z 2 (Satz 2 Z 2). `sonst`: kein verbliebener Bieter mit Z 3 oder 4
(Lesart: Satz 1). -/
inductive Antragsart where
  | bieterZ2bis4
  | nichtBieterZ2
  | sonst
  deriving DecidableEq, Repr

/-- § 21 Abs 7 und 8: Ende der Frist, bis zu der der Antrag eingebracht sein muss, damit die Abs 2 bis 6 gelten. Die Sechs-Monats-Frist
zählt ab dem Zuschlag (Satz 1, `sonst`); für die beiden anderen Antragsarten gelten 30 Tage ab Mitteilung bzw. Bekanntgabe (Satz 2).
`ausnahme`: Eingabe des Abs 8 für Z 2 (`ja` oder `offen`: kein Ende hier). `none`: nicht geprüft (Einleitung vor dem 22. 8. 2018,
COVID-Zeit, Z 2 bei einem Zuschlag vor dem 1. 3. 2019). -/
def abs7Ende (a : Antragsart) (ausnahme : Wertung.Wertung) (einleitung zuschlag mitteilung bekanntgabe : Datum) : Option Fristende.Ende :=
  let dreissig (b : Datum) : Option Fristende.Ende :=
    if covidBetroffenAntrag b 30 then none
    else some (fristende b 30)
  if !zaehlbar zuschlag || !inkraft2018 einleitung then none
  else match ausnahme with
  | .nein =>
    match a with
    | .bieterZ2bis4 => dreissig mitteilung
    | .nichtBieterZ2 => if inkraftZ2 zuschlag then dreissig bekanntgabe else none
    | .sonst =>
      let e := zuschlag.plusMonate 6
      if covidBetroffenAntrag zuschlag (e.toTag - zuschlag.toTag) then none
      else some (Fristende.endeAvgOderArt5 e)
  | _ => none

/-- Ob ein Antrag am Tag `antragstag` die Frist des § 21 Abs 7 wahrt. `ja` heißt nur, dass die Frist nicht entgegensteht; ob die
Abs 2 bis 6 im Übrigen gelten, ist nicht geprüft. `nein` nach dem Ende ist die notwendige Bedingung „nur, wenn“ nicht erfüllt.
`offen`, wo kein Ende feststeht (`abs7Ende` ist `none`). -/
def abs7Rechtzeitig (a : Antragsart) (ausnahme : Wertung.Wertung) (einleitung zuschlag mitteilung bekanntgabe antragstag : Datum) : Wertung.Wertung :=
  if !zaehlbar antragstag then .offen else
  match abs7Ende a ausnahme einleitung zuschlag mitteilung bekanntgabe with
  | none => .offen
  | some e => e.rechtzeitig antragstag.toTag

/-- § 23 Abs 1 und 3: Entscheidung über Nichtigerklärung „spätestens jedoch innerhalb von zwei Monaten nach dem Einlangen“, Feststellung
„innerhalb von vier Monaten nach dem Einlangen“ (`monate`). Lesart: gewahrt, wenn abgesendet. -/
def entscheidungNichtigerklaerung (einleitung einlangen entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2018 einleitung then .offen
  else LandesVergabe.Nachpruefung.innerhalbMonate einlangen entscheidung 2

/-- § 23 Abs 3: Feststellung, vier Monate nach Einlangen (Lesart wie oben). -/
def entscheidungFeststellung (einleitung einlangen entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2018 einleitung then .offen
  else LandesVergabe.Nachpruefung.innerhalbMonate einlangen entscheidung 4

/-- § 23 Abs 2: einstweilige Verfügung „spätestens jedoch innerhalb von zehn Tagen nach dem Einlangen“, bei Verbesserung „spätestens
innerhalb von 15 Tagen“ (`verbessert`). Lesart wie oben. -/
def entscheidungEinstweilig (einleitung einlangen entscheidung : Datum) (verbessert : Bool) : Wertung.Wertung :=
  if !inkraft2018 einleitung then .offen
  else LandesVergabe.Nachpruefung.innerhalbTage einlangen entscheidung (if verbessert then 15 else 10)

/-- § 23 Abs 4: Mutwillensstrafe höchstens ein Prozent des geschätzten Auftragswertes, höchstens 20.000 Euro, bei Konzessionsvergaben
höchstens 40.000 Euro (`konzession`). Beträge in Cent, ohne Rundung: `strafeCent * 100 ≤ auftragswertCent` heißt „höchstens ein
Prozent“. `false`: über der Höchstgrenze. `none`: vor der Einleitung 2018 nicht geprüft. -/
def mutwillenstrafeImRahmen (einleitung : Datum) (auftragswertCent strafeCent : Nat) (konzession : Bool) : Option Bool :=
  if !inkraft2018 einleitung then none
  else
    let deckel := if konzession then 4000000 else 2000000
    some (decide (strafeCent * 100 ≤ auftragswertCent) && decide (strafeCent ≤ deckel))

/-- Beispiele für § 10 Abs 1: zehn Tage auf elektronischem Weg, 15 Tage auf der Post. Ein am 25. März 2020 beginnender Antrag fällt
in die Covid-Zeit (`none`); ein am 6. April 2020 beginnender nicht. Ohne Einleitung nach dem 22. August 2018 gibt es kein Ergebnis. -/
example : antragsEnde ⟨2026, 1, 5⟩ ⟨2020, 3, 25⟩ .elektronischOderBekanntmachung = none ∧
    antragsEnde ⟨2026, 1, 5⟩ ⟨2020, 4, 6⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2020, 4, 16⟩)) ∧
    antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .postOderAnders = some (.am (Datum.toTag ⟨2026, 6, 17⟩)) ∧
    antragsEnde ⟨2018, 8, 21⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung = none := by
  decide

/-- Beispiel für § 10 Abs 2: die Kenntnis am 2. Juni 2026 führt auf den 12. Juni 2026 (zehn Tage). -/
example : direktEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide

/-- § 19 Abs 2 (sechs Monate, Monatsende): Die Kenntnis am 31. August 2026 führt auf den 28. Februar 2027, einen Sonntag. Die Frist
rückt nach § 33 Abs 2 AVG auf den 1. März 2027: Ein Antrag am 1. März 2027 ist rechtzeitig, einer am 2. März 2027 nicht. -/
theorem ti_feststellung_sechs_monate :
    (feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 1⟩)) = some .ja ∧
    (feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 2⟩)) = some .nein := by
  decide

/-- § 21 Abs 7 Satz 2 Z 1: Ein verbliebener Bieter, dessen Zuschlag und Mitteilung am selben Tag liegen, muss binnen 30 Tagen antragen.
Am 40. Tag ist der Antrag für ihn verspätet; nach Satz 1 (sechs Monate) wäre er es nicht. -/
theorem ti_abs7_bieter_kuerzer :
    abs7Rechtzeitig .bieterZ2bis4 .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .nein ∧
    abs7Rechtzeitig .sonst .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .ja := by
  decide

/-- § 21 Abs 8 (Beispiel für die Eingabe): Greift die Ausnahme, gibt das Modul für die Frist keine Auskunft (`offen`). -/
example : abs7Rechtzeitig .nichtBieterZ2 .ja ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ = .offen := by
  decide

/-- § 23 Abs 1: Einlangen am 4. März 2026 (Mittwoch), das Ende ist der 4. Mai 2026 (Montag). Absendung am 4. Mai ist rechtzeitig,
am 5. Mai nicht mehr. -/
example : entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 3, 4⟩ ⟨2026, 5, 4⟩ = .ja ∧
    entscheidungNichtigerklaerung ⟨2026, 1, 5⟩ ⟨2026, 3, 4⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide

/-- § 23 Abs 2 (zehn Tage, bei Verbesserung 15) und Abs 3 (vier Monate) für ein Einlangen am 2. Juni 2026. -/
example : entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 12⟩ false = .ja ∧
    entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 13⟩ false = .nein ∧
    entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 17⟩ true = .ja ∧
    entscheidungFeststellung ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 10, 2⟩ = .ja := by
  decide

/-- § 23 Abs 4: Bei 300 Millionen Cent Auftragswert (3 Millionen Euro) wären ein Prozent 30.000 Euro; der Deckel von 20.000 Euro gilt.
Bei einer Konzessionsvergabe ist der Deckel 40.000 Euro. -/
theorem ti_mutwillen_konzession :
    mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ 300000000 2500000 false = some false ∧
    mutwillenstrafeImRahmen ⟨2026, 1, 5⟩ 300000000 2500000 true = some true := by
  decide

end AustrianLawLean.TirVergabenachpruefung.Fristen
