import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Wiener Vergaberechtsschutzgesetz 2020 (WVRG 2020): Antrags-, Feststellungs- und Entscheidungsfristen, Mutwillensstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer 20000606. Dokumentnummern (`LWI…`): § 17 Abs 1 `LWI40014259`, § 19 `LWI40014261`, § 24 `LWI40014266`,
§ 27 `LWI40014269`, § 29 `LWI40014271`, § 30 `LWI40014272`, § 31 `LWI40014273`. Die Fassung gilt seit 12. August 2020
(Tabelle des RIS; § 34 Abs 1: Tag nach der Kundmachung).

Die Antragsfrist des § 19 Abs 1 (zehn Tage elektronisch oder bei Bekanntmachung, 15 Tage auf dem Postweg) und die Verschiebung
nach § 33 Abs 2 AVG sind der gemeinsame Rahmen `LandesVergabe.Nachpruefung`; hier werden sie nur verwendet.

## Modelliert

* § 19 Abs 1: Antrag auf Nichtigerklärung, zehn bzw. 15 Tage ab Übermittlung oder Bekanntmachung (`antragsEnde`).
* § 19 Abs 2: Direktvergabe, zehn Tage ab Kenntnis oder Kennenmüssen (`direktEnde`).
* § 29 Abs 2: Feststellungsantrag nach § 28 Abs 1, sechs Monate ab Kenntnis vom Zuschlag oder Widerruf (`feststellungsEnde`).
* § 31 Abs 6 und 7: Frist für die Folgen der Abs 2 bis 5 (Nichtigerklärung des Vertrags, Aufhebung), sechs Monate ab dem auf die
  Zuschlagserteilung folgenden Tag; für verbliebene Bieter (Z 2 bis 4) und nicht verbliebene Bieter (Z 2) 30 Tage ab Mitteilung bzw.
  nachträglicher Bekanntgabe (`abs6Ende`, `abs6Rechtzeitig`).
* § 24, § 27 Abs 2 und § 30 Abs 2: Entscheidungsfristen (sechs Wochen nach Ablauf der Einwendungsfrist des § 22 Abs 3 für die
  Nichtigerklärung; zehn bzw. 15 Tage für die einstweilige Verfügung; sechs Wochen nach Einlangen für die Feststellung)
  (`entscheidungNichtigerklaerung`, `entscheidungEinstweilig`, `entscheidungFeststellung`).
* § 17 Abs 1: Mutwillensstrafe, höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20 000 Euro
  (`mutwillenstrafeImRahmen`, in Cent, ohne Rundung).

## Geltungsbeginn

Maßgeblich ist nach § 34 Abs 3 der Zeitpunkt der Einleitung des Vergabeverfahrens (‚nach der zum Zeitpunkt der Einleitung des jeweiligen Vergabeverfahrens geltenden Rechtslage‘). Deshalb nehmen alle Funktionen die Eingabe `einleitung` und liefern für Vergabeverfahren vor dem
12. August 2020 `none` (Mutwillensstrafe: `none`). Das Wiener Vergaberechtsschutzgesetz 2014 (LGBl. für Wien Nr. 37/2013, Fassung
Nr. 55/2018) ist nach § 34 Abs 2 außer Kraft getreten und nicht modelliert. Die Änderung des § 34 Abs 4 (LGBl. für Wien Nr. 44/2024) betrifft
nur die Schlichtungs- und Nachprüfungsverfahren, die bereits eingeleitet waren; die hier modellierten Fristen sind unverändert
(nach der Tabelle des RIS seit 12. 8. 2020).

## Lesarten

* **Entscheidung = Absendung** (§ 27 Abs 2): Die Frist ist gewahrt, wenn die Erledigung abgesendet wurde. Für § 24 und § 30 wird dasselbe
  gelesen (Lesart).
* **Zählweise der Monate** (§ 32 Abs 2 AVG): Die Frist endet am gleichen Tag des letzten Monats wie das Ereignis, fehlt dieser, am
  letzten Tag des Monats (`Datum.plusMonate`). Der Tag des Ereignisses zählt nicht mit.
* **Verschiebung am freien Tag:** Antragsfristen rücken nach § 33 Abs 2 AVG auf den nächsten Werktag, wie im gemeinsamen Rahmen
  (`Fristende.endeAvgOderArt5`). Wo AVG und Art 5 EuFrÜb nicht auf denselben Tag führen, ist das Ende `offen`.
* **Sechs Wochen nach Ablauf der Einwendungsfrist** (§ 24): Die Einwendungsfrist des § 22 Abs 3 ist eine Eingabe
  (`einwendungsEnde`); gerechnet werden 42 Tage ab ihrem letzten Tag (Lesart: „nach Ablauf“ zählt den letzten Tag mit).
* **Abweichung in § 31 Abs 6 Satz 2** („Abweichend vom ersten Satz“): wie bei den anderen Landesgesetzen dieser Familie. Für einen nicht
  verbliebenen Bieter mit Z 3 oder 4 nennt Satz 2 keine Frist; das Modell gibt ihm die Sechs-Monats-Frist (Lesart).
* **Ausnahme des § 31 Abs 7** (Z 2, vorherige begründete Bekanntmachung, Zuschlag nach zehn Tagen): eine Eingabe `ausnahme`.
  Greift sie (`ja`) oder ist sie offen, liefert `abs6Ende` `none`.

## Rechtsprechung

Abfragen über den Reader (Stand 30. 12. 2026, nach dem Titel „Wiener Vergaberechtsschutzgesetz 2020 – WVRG“): kein Rechtssatz beim Vwgh,
Lvwg, Vfgh gefunden. Die Lesarten oben sind deshalb solche des Modells, keine Rechtsprechung.

## Befunde

* Für einen verbliebenen Bieter endet die Frist des § 31 Abs 6 Satz 2 Z 1 nach 30 Tagen, sonst nach sechs Monaten (Beispiel unten).
* Die Entscheidungsfristen der §§ 24, 27 und 30 nennen keine ausdrückliche Rechtsfolge; das Modell sagt nur, ob die Erledigung
  rechtzeitig abgesendet wurde.

## Nicht modelliert

* § 19 Abs 3 (Ausschreibung, Anfechtung in der Zeit bis zur Angebotsfrist, bei mehr als 17 Tagen) und § 20 Abs 3 und 4 (Umdeutung
  in einen Feststellungsantrag, unrichtige Angaben zur Vergabekontrollbehörde): gemeinsamer Baustein
  `LandesVergabe.Nachpruefung.ausschreibungsEnde` wäre für § 19 Abs 3 möglich, hier nicht eingesetzt.
* § 16 (Wiedereinsetzung in den vorigen Stand, zwei Wochen nach Wegfall des Hindernisses, Abs 2): nicht gerechnet, weil das Ereignis
  (Wegfall des Hindernisses) Tatsache ist, die hier nicht eingegeben wird.
* § 18 bis § 23 im Übrigen (Parteien, Inhalt, Bekanntmachung, Entscheidung), § 25 (Verfahren über die einstweilige Verfügung im
  Einzelnen), § 28 (Verfahren nach Zuschlag), § 31 Abs 1 bis 5 und Abs 8 (Voraussetzungen der Nichtigerklärung, Folgen), § 32 und § 33
  (zivilrechtliche Folgen, Unwirksamerklärung des Widerrufs): keine Frist mit Tag, die hier gerechnet werden müsste.
* § 14 (Gebühren) und § 15 (Gebührenersatz): Höhe und Wahrung nicht gerechnet. § 10 (Auskunftspflicht) und § 17 Abs 2 bis 5
  (Strafbestimmungen): keine Frist mit Tag.
* COVID-19-Fristen: `antragsEnde`, `direktEnde`, `feststellungsEnde`, `abs6Ende` liefern `none`, wenn eine Frist in den Zeitraum vom
  22. März bis 30. April 2020 fällt (gemeinsamer Baustein `covidBetroffenAntrag`); die Vergabeverfahren vor dem 12. August 2020 sind ohnehin nicht
  erfasst.

-/

-- Modultabelle: § 19 Abs 1 und 2, § 24, § 27 Abs 2, § 29 Abs 2, § 30 Abs 2, § 31 Abs 6 und 7, § 17 Abs 1 WVRG 2020: Antragsfristen, Direktvergabe, Feststellung, Abweichung der 30 Tage, Entscheidungsfristen, Mutwillensstrafe | `wien_abs6_bieter_kuerzer`, `wien_feststellung_sechs_monate`, `wien_mutwillen_deckel`

namespace AustrianLawLean.WienVergaberechtsschutz.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung (Zustellweg fristende antragsfristTage direktvergabeFristTage covidBetroffenAntrag)

/-- Die Fassung seit 12. August 2020 (§ 34 Abs 1, Tabelle des RIS), gemessen am Tag der Einleitung des Vergabeverfahrens (`einleitung`,
§ 34 Abs 3). `none` heißt: vor diesem Tag nicht geprüft. -/
def inkraft2020 (einleitung : Datum) : Bool := Datum.le ⟨2020, 8, 12⟩ einleitung

/-- Die Tageszahl (`Datum.toTag`) ist nur für Daten ab dem Jahr 2000 zählbar; jede Frist hier beginnt später. -/
def zaehlbar (d : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ d

/-- § 19 Abs 1: Frist für den Antrag auf Nichtigerklärung, ab dem Tag der Übermittlung bzw. Bereitstellung (`beginn`). Zehn Tage bei
elektronischem Weg oder Bekanntmachung, 15 Tage auf dem Postweg (`Zustellweg`). `none`: nicht geprüft (vor dem 12. 8. 2020 oder in
der COVID-Zeit). -/
def antragsEnde (einleitung beginn : Datum) (w : Zustellweg) : Option Fristende.Ende :=
  if !inkraft2020 einleitung || covidBetroffenAntrag beginn (antragsfristTage w) then none
  else some (fristende beginn (antragsfristTage w))

/-- § 19 Abs 2: Direktvergabe, zehn Tage ab dem Tag der Kenntnis oder des Kennenmüssens (`kenntnis`). -/
def direktEnde (einleitung kenntnis : Datum) : Option Fristende.Ende :=
  if !inkraft2020 einleitung || covidBetroffenAntrag kenntnis direktvergabeFristTage then none
  else some (fristende kenntnis direktvergabeFristTage)

/-- § 29 Abs 2: Feststellungsantrag nach § 28 Abs 1, sechs Monate ab dem Tag der Kenntnis vom Zuschlag oder Widerruf (`kenntnis`).
Die Monate werden nach `Datum.plusMonate` gezählt, das Ende nach § 33 Abs 2 AVG verschoben. -/
def feststellungsEnde (einleitung kenntnis : Datum) : Option Fristende.Ende :=
  let e := kenntnis.plusMonate 6
  if !zaehlbar kenntnis || !inkraft2020 einleitung || covidBetroffenAntrag kenntnis (e.toTag - kenntnis.toTag) then none
  else some (Fristende.endeAvgOderArt5 e)

/-- Die Antragsarten des § 31 Abs 6. `bieterZ2bis4`: verbliebener Bieter, Antrag nach § 28 Abs 1 Z 2 bis 4 (Satz 2 Z 1).
`nichtBieterZ2`: kein verbliebener Bieter, Antrag nach § 28 Abs 1 Z 2 (Satz 2 Z 2). `sonst`: kein verbliebener Bieter mit Z 3 oder 4
(Lesart: Satz 1). -/
inductive Antragsart where
  | bieterZ2bis4
  | nichtBieterZ2
  | sonst
  deriving DecidableEq, Repr

/-- § 31 Abs 6 und 7: Ende der Frist, bis zu der der Antrag eingebracht sein muss, damit die Abs 2 bis 5 gelten. Die Sechs-Monats-Frist
zählt ab dem Zuschlag (Satz 1, `sonst`); für die beiden anderen Antragsarten gelten 30 Tage ab Mitteilung (`mitteilung`) bzw.
nachträglicher Bekanntgabe (`bekanntgabe`, Satz 2). `ausnahme`: Eingabe des Abs 7 für Z 2 (`ja` oder `offen`: kein Ende hier).
`none`: nicht geprüft (Einleitung vor dem 12. 8. 2020 oder COVID-Zeit). -/
def abs6Ende (a : Antragsart) (ausnahme : Wertung.Wertung) (einleitung zuschlag mitteilung bekanntgabe : Datum) : Option Fristende.Ende :=
  let dreissig (b : Datum) : Option Fristende.Ende :=
    if covidBetroffenAntrag b 30 then none
    else some (fristende b 30)
  if !zaehlbar zuschlag || !inkraft2020 einleitung then none
  else match ausnahme with
  | .nein =>
    match a with
    | .bieterZ2bis4 => dreissig mitteilung
    | .nichtBieterZ2 => dreissig bekanntgabe
    | .sonst =>
      let e := zuschlag.plusMonate 6
      if covidBetroffenAntrag zuschlag (e.toTag - zuschlag.toTag) then none
      else some (Fristende.endeAvgOderArt5 e)
  | _ => none

/-- Ob ein Antrag am Tag `antragstag` die Frist des § 31 Abs 6 wahrt. `ja` heißt nur, dass die Frist nicht entgegensteht; ob die
Abs 2 bis 5 im Übrigen gelten, ist nicht geprüft. `nein` nach dem Ende ist die notwendige Bedingung „nur, wenn“ nicht erfüllt.
`offen`, wo kein Ende feststeht (`abs6Ende` ist `none`). -/
def abs6Rechtzeitig (a : Antragsart) (ausnahme : Wertung.Wertung) (einleitung zuschlag mitteilung bekanntgabe antragstag : Datum) : Wertung.Wertung :=
  if !zaehlbar antragstag then .offen else
  match abs6Ende a ausnahme einleitung zuschlag mitteilung bekanntgabe with
  | none => .offen
  | some e => e.rechtzeitig antragstag.toTag

/-- § 24: Entscheidung über den Nichtigerklärungsantrag „spätestens jedoch sechs Wochen nach Ablauf der Frist zur Erhebung von
Einwendungen gemäß § 22 Abs 3“ (`einwendungsEnde`, Eingabe). 42 Tage ab dem letzten Tag dieser Frist, Lesart wie oben. -/
def entscheidungNichtigerklaerung (einleitung einwendungsEnde entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2020 einleitung then .offen
  else LandesVergabe.Nachpruefung.innerhalbTage einwendungsEnde entscheidung 42

/-- § 27 Abs 2: einstweilige Verfügung „längstens jedoch binnen 10 Tagen nach Einlangen des Antrages“, bei Verbesserung „längstens binnen 15
Tagen“ (`verbessert`). Lesart wie oben. -/
def entscheidungEinstweilig (einleitung einlangen entscheidung : Datum) (verbessert : Bool) : Wertung.Wertung :=
  if !inkraft2020 einleitung then .offen
  else LandesVergabe.Nachpruefung.innerhalbTage einlangen entscheidung (if verbessert then 15 else 10)

/-- § 30 Abs 2: Feststellung „längstens jedoch binnen sechs Wochen nach Einlangen des Antrages“ (42 Tage). Lesart wie oben. -/
def entscheidungFeststellung (einleitung einlangen entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2020 einleitung then .offen
  else LandesVergabe.Nachpruefung.innerhalbTage einlangen entscheidung 42

/-- § 17 Abs 1: Die Mutwillensstrafe ist höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20 000 Euro. Beträge in Cent,
ohne Rundung: `strafeCent * 100 ≤ auftragswertCent` heißt genau „höchstens ein Prozent“. `false`: über der Höchstgrenze. -/
def mutwillenstrafeImRahmen (auftragswertCent strafeCent : Nat) : Bool :=
  decide (strafeCent * 100 ≤ auftragswertCent) && decide (strafeCent ≤ 2000000)

/-- § 17 Abs 1 (Höchstgrenze): Die Strafe ist nie höher als 20 000 Euro, auch bei einem sehr großen Auftragswert. -/
theorem wien_mutwillen_deckel (a s : Nat) (h : mutwillenstrafeImRahmen a s = true) : s ≤ 2000000 := by
  simp only [mutwillenstrafeImRahmen, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Beispiele für § 19 Abs 1: zehn Tage auf elektronischem Weg, 15 Tage auf der Post. Ein am 25. März 2020 beginnender Antrag fällt in die
Covid-Zeit (`none`); ein am 6. April 2020 beginnender nicht. Vergabeverfahren vor dem 12. August 2020 haben kein Ergebnis. -/
example : antragsEnde ⟨2026, 1, 5⟩ ⟨2020, 3, 25⟩ .elektronischOderBekanntmachung = none ∧
    antragsEnde ⟨2026, 1, 5⟩ ⟨2020, 4, 6⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2020, 4, 16⟩)) ∧
    antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .postOderAnders = some (.am (Datum.toTag ⟨2026, 6, 17⟩)) ∧
    antragsEnde ⟨2020, 8, 11⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung = none := by
  decide

/-- Beispiel für § 19 Abs 2: die Kenntnis am 2. Juni 2026 führt auf den 12. Juni 2026 (zehn Tage). -/
example : direktEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide

/-- § 29 Abs 2 (sechs Monate, Monatsende): Die Kenntnis am 31. August 2026 führt auf den 28. Februar 2027, einen Sonntag. Die Frist
rückt nach § 33 Abs 2 AVG auf den 1. März 2027: Ein Antrag am 1. März 2027 ist rechtzeitig, einer am 2. März 2027 nicht. -/
theorem wien_feststellung_sechs_monate :
    (feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 1⟩)) = some .ja ∧
    (feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 2⟩)) = some .nein := by
  decide

/-- § 31 Abs 6 Satz 2 Z 1: Ein verbliebener Bieter, dessen Zuschlag und Mitteilung am selben Tag liegen, muss binnen 30 Tagen antragen.
Am 40. Tag ist der Antrag für ihn verspätet; nach Satz 1 (sechs Monate) wäre er es nicht. -/
theorem wien_abs6_bieter_kuerzer :
    abs6Rechtzeitig .bieterZ2bis4 .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .nein ∧
    abs6Rechtzeitig .sonst .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .ja := by
  decide

/-- § 31 Abs 7 (Beispiel für die Eingabe): Greift die Ausnahme, gibt das Modul für die Frist keine Auskunft (`offen`). -/
example : abs6Rechtzeitig .nichtBieterZ2 .ja ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ = .offen := by
  decide

/-- § 30 Abs 2 und § 27 Abs 2: Einlangen am 2. Juni 2026; einstweilige Verfügung binnen zehn Tagen bis 12. Juni, bei Verbesserung
binnen 15 Tagen bis 17. Juni; Feststellung binnen sechs Wochen bis 14. Juli 2026 (Dienstag). -/
example : entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 12⟩ false = .ja ∧
    entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 13⟩ false = .nein ∧
    entscheidungEinstweilig ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 17⟩ true = .ja ∧
    entscheidungFeststellung ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ ⟨2026, 7, 14⟩ = .ja := by
  decide

/-- § 17 Abs 1: Bei 300 Millionen Cent Auftragswert (3 Millionen Euro) wären ein Prozent 30.000 Euro; der Deckel von 20.000 Euro gilt.
Eine Strafe von 25.000 Euro ist unzulässig, 20.000 Euro zulässig. -/
example : mutwillenstrafeImRahmen 300000000 2500000 = false ∧ mutwillenstrafeImRahmen 300000000 2000000 = true := by
  decide

end AustrianLawLean.WienVergaberechtsschutz.Fristen
