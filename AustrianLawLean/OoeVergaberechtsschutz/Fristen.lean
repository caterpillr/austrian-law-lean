import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Oö. Vergaberechtsschutzgesetz 2006: Antrags-, Feststellungs- und Entscheidungsfristen, Mutwillensstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer 20000435. Dokumentnummern (`LOO…`): § 4 `LOO40019228`, § 4 Abs 2 und § 13 `LOO40019235`, § 16 Abs 9 und 10
`LOO40019238`, § 20 `LOO40019243`, § 21 `LOO40007394`. Die hier genutzten Bestimmungen gelten nach der Tabelle des RIS seit
5. Oktober 2018 (§ 16 Abs 9 und 10 mit Anmerkung LGBl. Nr. 77/2018); die Fristen davor liefern `none`. Die früheren Fassungen
(2006, 2010, 2014) sind nicht abgeglichen.

Die Antragsfrist des § 4 Abs 1 (zehn Tage elektronisch oder bei Bekanntmachung, 15 Tage auf dem Postweg) und die Verschiebung
nach § 33 Abs 2 AVG sind der gemeinsame Rahmen `LandesVergabe.Nachpruefung`; hier werden sie nur verwendet.

## Modelliert

* § 4 Abs 1: Antrag auf Nachprüfung, zehn bzw. 15 Tage ab Übermittlung oder Bekanntmachung (`antragsEnde`).
* § 4 Abs 2: Direktvergabe, zehn Tage ab Kenntnis oder Kennenmüssen (`direktEnde`).
* § 13: Feststellungsantrag nach § 12 Abs 1, sechs Monate ab Kenntnis vom Zuschlag oder Widerruf (`feststellungsEnde`).
* § 16 Abs 9 und 10: Frist für die Folgen der Abs 2 bis 8 (Nichtigerklärung des Vertrags, Aufhebung), sechs Monate ab
  dem auf den Zuschlag folgenden Tag, für verbliebene Bieter (Z 2 bis 4) und nicht verbliebene Bieter (Z 2) 30 Tage ab Mitteilung
  bzw. Bekanntgabe (`abs9Ende`, `abs9Rechtzeitig`).
* § 20 Abs 1 bis 3: Entscheidungsfristen (zwei Monate; zehn Tage bzw. 15 Tage bei Verbesserung für die einstweilige
  Verfügung; zwei Monate für die Feststellung) (`entscheidungNichtigerklaerung`, `entscheidungEinstweilig`,
  `entscheidungFeststellung`).
* § 21: Mutwillensstrafe, höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20.000 Euro
  (`mutwillenstrafeImRahmen`, in Cent, ohne Rundung).

## Geltungsbeginn

Für Vorgänge vor dem 5. Oktober 2018 liefern die Funktionen `none`, weil dort nicht geprüft ist, welche Fassung galt (§ 16
Abs 9 und 10 und § 4 Abs 1 sind seit LGBl. Nr. 77/2018 so gefasst; die früheren Fassungen von 2006, 2010 und 2014 sind nicht
abgeglichen). Die Übergangsbestimmungen des § 24 Abs 2 bis 4 betreffen das Oö. Vergabenachprüfungsgesetz 2006 und den
unabhängigen Verwaltungssenat; eine Regel, die Vergabeverfahren vor dem 5. Oktober 2018 auf das alte Recht verweist, ist in § 24
Abs 1 bis 4 nicht gefunden. Die Funktionen nehmen deshalb den Tag des Vorgangs (Beginn der Frist, Zuschlag, Einlangen).

## Lesarten

* **Entscheidung = Absendung** (§ 20): Die Frist ist gewahrt, wenn die Erledigung abgesendet wurde. Der Wortlaut sagt das nur für
  Abs 2 („abgesendet“); für Abs 1 und 3 wird dasselbe gelesen (Lesart, sonst bliebe nur „zu entscheiden“ ohne Tag).
* **Zählweise der Monate** (§ 32 Abs 2 AVG): Die Frist endet am gleichen Tag des letzten Monats wie das Ereignis, fehlt dieser,
  am letzten Tag des Monats (`Datum.plusMonate`). Der Tag des Ereignisses zählt nicht mit.
* **Verschiebung am freien Tag:** Antragsfristen rücken nach § 33 Abs 2 AVG auf den nächsten Werktag, wie im gemeinsamen Rahmen
  (`Fristende.endeAvgOderArt5`). Wo AVG und Art 5 EuFrÜb nicht auf denselben Tag führen, ist das Ende `offen`.
* **Ausdruck „ab dem auf die Zuschlagserteilung folgenden Tag“** (§ 16 Abs 9 Satz 1): Das Ereignis ist der Zuschlag; die Frist endet
  am gleichen Tag des sechsten Monats danach (wie `NÖ` § 17 Abs 7).
* **Abweichung in § 16 Abs 9 Satz 2** („Abweichend vom ersten Satz“): Die 30 Tage ersetzen die Sechs-Monats-Frist für die beiden
  genannten Antragsarten. Für einen nicht verbliebenen Bieter, der Z 3 oder 4 beantragt, nennt Satz 2 keine Frist; das Modell
  gibt ihm die Sechs-Monats-Frist des Satzes 1 (Lesart; die andere Lesart, dass die Absätze 2 bis 8 für ihn nie gelten, bleibt
  offen).
* **Ausnahme des § 16 Abs 10** (Z 2, Vergabe ohne vorherige Bekanntmachung, begründete Entscheidung, Zuschlag nach zehn Tagen):
  eine Eingabe `ausnahme`. Greift sie (`ja`), liefert `abs9Ende` `none`; ob sie greift, prüft das Modell nicht.

## Rechtsprechung

Abfragen über den Reader (Stand 30. 12. 2026, nach dem Titel „Oö. Vergaberechtsschutzgesetz“): kein Rechtssatz beim Vwgh, Lvwg,
Vfgh gefunden. Zu den Fristen gibt es deshalb keine Rechtsprechung im Modul; die Lesarten oben sind solche des Modells.

## Befunde

* Für einen verbliebenen Bieter endet die Frist des § 16 Abs 9 Satz 2 Z 1 nach 30 Tagen, sonst nach sechs Monaten
  (Beispiel unten).
* Die Entscheidungsfristen des § 20 nennen keine ausdrückliche Rechtsfolge; das Modell sagt nur, ob die Erledigung rechtzeitig
  abgesendet wurde.

## Nicht modelliert

* § 4 Abs 3 (Ausschreibung, Anfechtung in der Zeit bis zur Angebotsfrist, bei mehr als 17 Tagen): gemeinsamer Baustein
  `LandesVergabe.Nachpruefung.ausschreibungsEnde`, hier nicht eingesetzt.
* § 4 Abs 3 bis 7 (weitere Absätze zu Ausschreibung und Auftraggeber-Angaben) und § 5 bis § 11 (Inhalt des Antrags, Parteien,
  einstweilige Verfügung, Wirkungen): keine eigene Frist, soweit sie nicht ausdrücklich auf § 4 Abs 1 verweisen.
* § 12 Abs 4 (Fortführung als Feststellungsverfahren nach Zuschlag, sechs Wochen ab Kenntnis, längstens sechs Monate nach
  dem Zuschlag, Verfahren ruht bis dahin): nicht gerechnet, weil die Hemmung durch das Verfahren vor VfGH und VwGH hinzukommt.
* § 14, § 15, § 16 außer Abs 9 und 10 (Inhalt, Nichtigerklärung, Geldbuße des Abs 7), § 16a (Unwirksamerklärung des Widerrufs),
  § 17, § 18 (Auskunftspflicht, Bekanntmachungen, Zustellung): keine Frist, die hier gerechnet werden müsste (ungelesen im Einzelnen:
  keine Rechtsfolge einer Frist mit Tag gefunden).
* § 22 bis § 24 (Gebühren, Gebührenersatz, Schlussbestimmungen): Höhe der Gebühren per Verordnung, nicht gerechnet.
* COVID-19-Fristen: `antragsEnde`, `direktEnde`, `feststellungsEnde`, `abs9Ende` liefern `none`, wenn eine Frist in den Zeitraum vom
  22. März bis 30. April 2020 fällt (gemeinsamer Baustein `covidBetroffenAntrag`); das vollständige Ende der Hemmung ist nicht gerechnet.

-/

-- Modultabelle: § 4 Abs 1 und 2, § 13, § 16 Abs 9 und 10, § 20 Abs 1 bis 3, § 21 OÖ Vergaberechtsschutzgesetz 2006: Antragsfristen, Direktvergabe, Feststellung, Abweichung der 30 Tage, Entscheidungsfristen, Mutwillensstrafe | `oo_feststellung_sechs_monate`, `oo_abs9_bieter_kuerzer`, `oo_mutwillen_deckel`

namespace AustrianLawLean.OoeVergaberechtsschutz.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung (Zustellweg fristende antragsfristTage direktvergabeFristTage covidBetroffenAntrag)

/-- Die Fassung seit 5. Oktober 2018 (LGBl. Nr. 77/2018). Vor dem Tag liefern die Funktionen `none`. -/
def inkraft2018 (stichtag : Datum) : Bool := Datum.le ⟨2018, 10, 5⟩ stichtag

/-- Die Tageszahl (`Datum.toTag`) ist nur für Daten ab dem Jahr 2000 zählbar; jede Frist hier beginnt später. -/
def zaehlbar (d : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ d

/-- § 4 Abs 1: Frist für den Antrag auf Nachprüfung, ab dem Tag der Übermittlung bzw. Bereitstellung (`beginn`). Zehn Tage bei
elektronischem Weg, Telefax oder Bekanntmachung, 15 Tage auf dem Postweg (`Zustellweg`). `none`: nicht geprüft (vor dem
5. 10. 2018 oder in der COVID-Zeit). -/
def antragsEnde (beginn : Datum) (w : Zustellweg) : Option Fristende.Ende :=
  if !inkraft2018 beginn || covidBetroffenAntrag beginn (antragsfristTage w) then none
  else some (fristende beginn (antragsfristTage w))

/-- § 4 Abs 2: Direktvergabe, zehn Tage ab dem Tag, an dem der Antragsteller von der Entscheidung Kenntnis erlangt hat oder erlangen
hätte können (`kenntnis`). -/
def direktEnde (kenntnis : Datum) : Option Fristende.Ende :=
  if !inkraft2018 kenntnis || covidBetroffenAntrag kenntnis direktvergabeFristTage then none
  else some (fristende kenntnis direktvergabeFristTage)

/-- § 13: Feststellungsantrag nach § 12 Abs 1, sechs Monate ab dem Tag der Kenntnis vom Zuschlag oder Widerruf (`kenntnis`).
Die Monate werden nach `Datum.plusMonate` gezählt, das Ende nach § 33 Abs 2 AVG verschoben. -/
def feststellungsEnde (kenntnis : Datum) : Option Fristende.Ende :=
  let e := kenntnis.plusMonate 6
  if !zaehlbar kenntnis || !inkraft2018 kenntnis || covidBetroffenAntrag kenntnis (e.toTag - kenntnis.toTag) then none
  else some (Fristende.endeAvgOderArt5 e)

/-- Die Antragsarten des § 16 Abs 9. `bieterZ2bis4`: verbliebener Bieter, Antrag nach § 12 Abs 1 Z 2 bis 4 (Satz 2 Z 1).
`nichtBieterZ2`: kein verbliebener Bieter, Antrag nach § 12 Abs 1 Z 2 (Satz 2 Z 2). `sonst`: kein verbliebener Bieter mit Z 3 oder 4
(Lesart: Satz 1). -/
inductive Antragsart where
  | bieterZ2bis4
  | nichtBieterZ2
  | sonst
  deriving DecidableEq, Repr

/-- § 16 Abs 9 und 10: Ende der Frist, bis zu der der Antrag eingebracht sein muss, damit die Abs 2 bis 8 gelten. Die Sechs-Monats-
Frist zählt ab dem Zuschlag (Satz 1, `sonst`); für die beiden anderen Antragsarten gelten 30 Tage ab Mitteilung bzw. Bekanntgabe
(Satz 2). `ausnahme`: Eingabe des Abs 10 für Z 2 (`ja` heißt: die Absätze 2 bis 9 gelten nicht, es gibt dann keine Frist hier;
`offen` ebenso). `none`: nicht geprüft (vor dem 5. 10. 2018, COVID-Zeit, Ausnahme nicht verneint). -/
def abs9Ende (a : Antragsart) (ausnahme : Wertung.Wertung) (zuschlag mitteilung bekanntgabe : Datum) : Option Fristende.Ende :=
  let dreissig (b : Datum) : Option Fristende.Ende :=
    if !inkraft2018 b || covidBetroffenAntrag b 30 then none
    else some (fristende b 30)
  if !zaehlbar zuschlag || !inkraft2018 zuschlag then none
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

/-- Ob ein Antrag am Tag `antragstag` die Frist des § 16 Abs 9 wahrt. `ja` heißt nur, dass die Frist nicht entgegensteht; ob
die Abs 2 bis 8 im Übrigen gelten, ist nicht geprüft. `nein` nach dem Ende ist die notwendige Bedingung „nur, wenn“ nicht erfüllt.
`offen`, wo kein Ende feststeht (`abs9Ende` ist `none`), auch bei der Ausnahme des Abs 10. -/
def abs9Rechtzeitig (a : Antragsart) (ausnahme : Wertung.Wertung) (zuschlag mitteilung bekanntgabe antragstag : Datum) : Wertung.Wertung :=
  if !zaehlbar antragstag then .offen else
  match abs9Ende a ausnahme zuschlag mitteilung bekanntgabe with
  | none => .offen
  | some e => e.rechtzeitig antragstag.toTag

/-- § 20 Abs 1 und 3: Entscheidung über Nichtigerklärung und Feststellung „spätestens aber zwei Monate nach Einlangen des Antrags“;
Lesart „gewahrt, wenn abgesendet“ (Kopf). -/
def entscheidungNichtigerklaerung (einlangen entscheidung : Datum) : Wertung.Wertung :=
  if !inkraft2018 einlangen then .offen
  else LandesVergabe.Nachpruefung.innerhalbMonate einlangen entscheidung 2

/-- § 20 Abs 2: einstweilige Verfügung „längstens jedoch binnen zehn Tagen nach Einlangen des Antrags“, bei Verbesserung „längstens binnen
15 Tagen“ (`verbessert`). Die Frist ist gewahrt, wenn die Erledigung abgesendet wurde (Lesart wie oben). -/
def entscheidungEinstweilig (einlangen entscheidung : Datum) (verbessert : Bool) : Wertung.Wertung :=
  if !inkraft2018 einlangen then .offen
  else LandesVergabe.Nachpruefung.innerhalbTage einlangen entscheidung (if verbessert then 15 else 10)

/-- § 20 Abs 3: Feststellungsantrag nach § 12 Abs 1 und 2, zwei Monate nach Einlangen. -/
def entscheidungFeststellung (einlangen entscheidung : Datum) : Wertung.Wertung :=
  entscheidungNichtigerklaerung einlangen entscheidung

/-- § 21: Die Mutwillensstrafe ist höchstens ein Prozent des geschätzten Auftragswertes und höchstens 20.000 Euro. Beträge in Cent,
ohne Rundung: `strafeCent * 100 ≤ auftragswertCent` heißt genau „höchstens ein Prozent“. `false` heißt: über der Höchstgrenze. -/
def mutwillenstrafeImRahmen (auftragswertCent strafeCent : Nat) : Bool :=
  decide (strafeCent * 100 ≤ auftragswertCent) && decide (strafeCent ≤ 2000000)

/-- § 21 (Höchstgrenze): Die Strafe ist nie höher als 20.000 Euro, auch bei einem sehr großen Auftragswert. -/
theorem oo_mutwillen_deckel (a s : Nat) (h : mutwillenstrafeImRahmen a s = true) : s ≤ 2000000 := by
  simp only [mutwillenstrafeImRahmen, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Beispiele für § 4 Abs 1: zehn Tage auf elektronischem Weg, 15 Tage auf der Post. Ein am 25. März 2020 beginnender Antrag fällt
in die Covid-Zeit (`none`); ein am 6. April 2020 beginnender nicht. Vor dem 5. Oktober 2018 gibt es kein Ergebnis. -/
example : antragsEnde ⟨2020, 3, 25⟩ .elektronischOderBekanntmachung = none ∧
    antragsEnde ⟨2020, 4, 6⟩ .elektronischOderBekanntmachung = some (.am (Datum.toTag ⟨2020, 4, 16⟩)) ∧
    antragsEnde ⟨2026, 6, 2⟩ .postOderAnders = some (.am (Datum.toTag ⟨2026, 6, 17⟩)) ∧
    antragsEnde ⟨2018, 10, 4⟩ .elektronischOderBekanntmachung = none := by
  decide

/-- Beispiel für § 4 Abs 2: die Kenntnis am 2. Juni 2026 führt auf den 12. Juni 2026 (zehn Tage). -/
example : direktEnde ⟨2026, 6, 2⟩ = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide

/-- § 13 (sechs Monate, Monatsende): Die Kenntnis am 31. August 2026 führt auf den 28. Februar 2027, einen Sonntag. Die Frist
rückt nach § 33 Abs 2 AVG auf den 1. März 2027: Ein Antrag am 1. März 2027 ist rechtzeitig, einer am 2. März 2027 nicht. -/
theorem oo_feststellung_sechs_monate :
    (feststellungsEnde ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 1⟩)) = some .ja ∧
    (feststellungsEnde ⟨2026, 8, 31⟩).map (fun e => e.rechtzeitig (Datum.toTag ⟨2027, 3, 2⟩)) = some .nein := by
  decide

/-- § 16 Abs 9 Satz 2 Z 1: Ein verbliebener Bieter, dessen Zuschlag und Mitteilung am selben Tag liegen, muss binnen 30 Tagen
antragen. Am 40. Tag ist der Antrag für ihn verspätet; nach Satz 1 (sechs Monate) wäre er es nicht. Die Daten rechnet das Modell
nach. -/
theorem oo_abs9_bieter_kuerzer :
    abs9Rechtzeitig .bieterZ2bis4 .nein ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .nein ∧
    abs9Rechtzeitig .sonst .nein ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 11⟩ = .ja := by
  decide

/-- § 16 Abs 10 (Beispiel für die Eingabe): Greift die Ausnahme, gibt das Modul für die Frist keine Auskunft (`offen`). -/
example : abs9Rechtzeitig .nichtBieterZ2 .ja ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ = .offen := by
  decide

/-- § 20 Abs 1 (zwei Monate): Einlangen am 4. März 2026 (Mittwoch), das rechnerische Ende ist der 4. Mai 2026 (Montag), kein freier Tag.
Absendung am 4. Mai ist rechtzeitig, am 5. Mai nicht mehr. Fiele das Ende auf einen Samstag, rückt es nach § 33 Abs 2 AVG; dann
liefert das Modell `offen` zwischen den Tagen. -/
example : entscheidungNichtigerklaerung ⟨2026, 3, 4⟩ ⟨2026, 5, 4⟩ = .ja ∧ entscheidungNichtigerklaerung ⟨2026, 3, 4⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide

/-- § 20 Abs 2: zehn Tage, bei Verbesserung fünfzehn. Einlangen am 2. Juni 2026. -/
example : entscheidungEinstweilig ⟨2026, 6, 2⟩ ⟨2026, 6, 12⟩ false = .ja ∧
    entscheidungEinstweilig ⟨2026, 6, 2⟩ ⟨2026, 6, 13⟩ false = .nein ∧
    entscheidungEinstweilig ⟨2026, 6, 2⟩ ⟨2026, 6, 17⟩ true = .ja := by
  decide

/-- § 21: Bei 300 Millionen Cent Auftragswert (3 Millionen Euro) wären ein Prozent 30.000 Euro; der Deckel von 20.000 Euro gilt.
Eine Strafe von 25.000 Euro ist unzulässig, 20.000 Euro zulässig. -/
example : mutwillenstrafeImRahmen 300000000 2500000 = false ∧ mutwillenstrafeImRahmen 300000000 2000000 = true := by
  decide

end AustrianLawLean.OoeVergaberechtsschutz.Fristen
