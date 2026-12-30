import AustrianLawLean.KAAZG.Arbeitszeit
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# KA-AZG: Überstunden, Nachtarbeit, Ausgleichsruhen, außergewöhnliche Fälle, Strafen (§§ 4, 5, 5a bis 5c, 6, 7, 7a, 8, 11b, 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Krankenanstalten-Arbeitszeitgesetz (Gesetzesnummer `10009051`), Stand 29. Dezember 2026, abgerufen am
30. Dezember 2026. Dokumentnummern: § 1 (`NOR40242657`), § 4 (`NOR40234838`), § 5 (`NOR40101222`), § 5a (`NOR40034259`), § 5b (`NOR40034260`),
§ 5c (`NOR40034261`), § 6 (`NOR12113185`), § 7 (`NOR40165329`), § 7a (`NOR40165330`), § 8 (`NOR40165331`), § 11 (`NOR40101223`), § 11b (`NOR40165334`),
§ 12 (`NOR40165332`). In Kraft: § 4 seit 1. 7. 2021, § 5 seit 1. 9. 2008, §§ 5a bis 5c seit 1. 8. 2002, § 6 seit 1. 1. 1997,
§§ 7, 7a, 8, 11b und 12 seit 1. 1. 2015.

Zeiten sind Minuten, Geld sind Cent. Die Funktionen setzen voraus, dass die Person nach § 1 erfasst ist (`erfasst`).

Zitate (Wortlaut der Fassung):
* **§ 5 Abs 3:** „Für Überstundenarbeit gebührt ein Zuschlag von 50 vH.“
* **§ 5 Abs 5 Satz 1:** „Abs. 1 bis 4 gelten nicht für Dienstnehmer/innen, die in einem Dienstverhältnis zu einer Gebietskörperschaft stehen.“
* **§ 5a Abs 1:** „Als Nacht im Sinne dieses Bundesgesetzes gilt die Zeit zwischen 22.00 Uhr und 05.00 Uhr.“
* **§ 5b Abs 1:** „vor Aufnahme der Tätigkeit und danach in Abständen von zwei Jahren, nach Vollendung des 50. Lebensjahres oder nach zehn Jahren als Nachtdienstnehmer/in in jährlichen Abständen“
* **§ 7 Abs 2:** „Beträgt die Tagesarbeitszeit zwischen acht und 13 Stunden, ist jeweils innerhalb der nächsten zehn Kalendertage eine Ruhezeit um vier Stunden zu verlängern.“
* **§ 8 Abs 4 Satz 1:** „ehestens, längstens aber binnen vier Tagen nach Beginn der Arbeiten“
* **§ 11b Abs 1:** „Diese Zustimmung kann mit einer Vorankündigungsfrist von acht Wochen“
* **§ 12 Abs 1:** „mit einer Geldstrafe von 218 Euro bis 2 180 Euro, im Wiederholungsfall von 360 Euro bis 3 600 Euro“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

@nicht-modelliert 10009051/p1/abs1: Liste der Einrichtungen und erfassten Tätigkeiten; Eingabe `einrichtungUndBeruf`.
@nicht-modelliert 10009051/p1/abs2: Liste der Gesundheitsberufe; Eingabe `einrichtungUndBeruf`.
@nicht-modelliert 10009051/p4/abs1: Zulassung verlängerter Dienste durch Betriebsvereinbarung; Eingabe `zugelassen` im Modul `Arbeitszeit`.
@nicht-modelliert 10009051/p4/abs1a: organisatorische Schutzmaßnahmen, Wertung ohne Rechenregel.
@nicht-modelliert 10009051/p4/abs1b: Zulassung in den ersten drei Monaten eines Neubetriebs.
@nicht-modelliert 10009051/p4/abs1c: Benachteiligungsverbot.
@nicht-modelliert 10009051/p4/abs2: Zulassung im Einvernehmen mit der Personalvertretung.
@nicht-modelliert 10009051/p4/abs3: Erstreckung auf öffentlich-rechtliche Bedienstete.
@nicht-modelliert 10009051/p4/abs4: im Modul `Arbeitszeit`.
@nicht-modelliert 10009051/p4/abs4a: ausgelaufene Ausnahme bis 31. 12. 2020.
@nicht-modelliert 10009051/p4/abs4b: im Modul `Arbeitszeit` (`ausnahmeStundenAm`).
@nicht-modelliert 10009051/p4/abs6: abweichender Wochenzeitraum durch Betriebsvereinbarung.
@nicht-modelliert 10009051/p5/abs4: Verweis auf §§ 19c, 19d, 19g AZG.
@nicht-modelliert 10009051/p5/abs5/satz2: Vorbehalt für dienstrechtliche Regelungen, ohne eigene Rechtsfolge.
@nicht-modelliert 10009051/p6/abs1: im Modul `Arbeitszeit` (`pauseNoetig`).
@nicht-modelliert 10009051/p6/abs2: im Modul `Arbeitszeit` (`zweiPausenNoetig`).
@nicht-modelliert 10009051/p7/abs1: im Modul `Arbeitszeit` (`ruhezeitEingehalten`).
@nicht-modelliert 10009051/p7/abs3: im Modul `Arbeitszeit` (`ruheNachVerlaengertemDienst`).
@nicht-modelliert 10009051/p7a/abs1: Befugnis des Kollektivvertrags zur Abweichung vom ARG.
@nicht-modelliert 10009051/p7a/abs2: Befugnis der Betriebsvereinbarung zur Abweichung vom ARG.
@nicht-modelliert 10009051/p7a/abs3/z2: Gestaltungsbefugnis (Lage der Ersatzruhe), ohne Rechenregel.
@nicht-modelliert 10009051/p7a/abs3/z3: Gestaltungsbefugnis (Lage der Feiertagsruhe), ohne Rechenregel; Z 4 ist aufgehoben.
@nicht-modelliert 10009051/p7a/abs4: abweichender Wochenzeitraum, folgt § 4 Abs 6.
@nicht-modelliert 10009051/p8/abs2: Einsätze im Bereich der Landesverteidigung.
@nicht-modelliert 10009051/p8/abs5: Verbot durch Bescheid des Arbeitsinspektorats.
@nicht-modelliert 10009051/p11/abs1: Pflicht, Arbeitsstunden aufzuzeichnen; ohne Rechenregel.
@nicht-modelliert 10009051/p11/abs2: gesonderte Aufzeichnung der Arbeiten nach § 8 Abs 1; ohne Rechenregel.
@nicht-modelliert 10009051/p11/abs4: Hemmung von Verfallsfristen, wenn die Arbeitszeit wegen fehlender Aufzeichnungen nicht feststellbar ist; Wertung ohne Frist.
@nicht-modelliert 10009051/p11b/abs2: Benachteiligungsverbot.
@nicht-modelliert 10009051/p11b/abs3: Führung eines Verzeichnisses.
@nicht-modelliert 10009051/p12/abs1b: Verweis auf die Strafen des ARG.

## Rechtsprechung

Abfragen in den Rechtssätzen (30. 12. 2026): „KA-AZG § 5“ 2 Treffer (Justiz, zu Feiertagen bei freier Diensteinteilung), 0 (VwGH);
„KA-AZG § 5b“ und „§ 7“ 0 bzw. 1 (Arbeitszeitmessung); „KA-AZG § 8“ 4 und „KA-AZG § 12“ 26 (VwGH).

* VwGH 17. 6. 2013, 2010/11/0079 (ECLI:AT:VWGH:2013:2010110079.X10): »Waren die Arbeitszeitüberschreitungen Ergebnis der regulären Dienstplanung, ist die Beurteilung, ein Ausnahmetatbestand nach § 8 Abs. 1 KA-AZG 1997 sei nicht vorgelegen, nicht zu beanstanden.«
* VwGH 23. 11. 2010, 2007/11/0032 (ECLI:AT:VWGH:2010:2007110032.X01): die Zustimmung des Arbeitnehmers ersetzt die Voraussetzungen des § 8 nicht.
* VwGH 17. 6. 2013, 2010/11/0079 (ECLI:AT:VWGH:2013:2010110079.X11): Pflichtenkollision als Rechtfertigung nur in engen Grenzen; nicht modelliert.
* VwGH 9. 11. 2016, Ro 2014/11/0096 (ECLI:AT:VWGH:2016:RO2014110096.J02): bei Überlassung ist der Beschäftiger verantwortlicher Dienstgeber.

## Geltungsbeginn

Vor dem Tag, an dem die gelesene Fassung gilt, geben die datierten Funktionen `none` oder `nichtGeregelt`: § 5 vor dem 1. 9. 2008,
§§ 5a bis 5c vor dem 1. 8. 2002, §§ 7, 8, 11b und 12 vor dem 1. 1. 2015. Funktionen ohne Datumsangabe gelten nur für Sachverhalte ab diesen Tagen. Frühere Fassungen sind nicht modelliert und wurden nicht
gelesen.

## Nicht modelliert

* § 3 Abs 4a (Abwesenheiten im Durchrechnungszeitraum): der Satz teilt durch eine ‚um die Ausfallstage reduzierte Wochenanzahl‘,
  ohne zu sagen, wie Tage in Wochen umzurechnen sind.
* § 4 Abs 1 bis 1c (Zulassung verlängerter Dienste), Abs 6; § 5 Abs 4 (Verweis auf AZG), § 5 Abs 5 Satz 2.
* § 5d (Information), § 7a Abs 4, § 8 Abs 2 (Landesverteidigung), Abs 5 (Verbot durch Bescheid), § 10, § 11 Abs 1, 2 und 4,
  § 11a (Überlassung), § 11b Abs 2 und 3 (Benachteiligungsverbot, Verzeichnis), § 12 Abs 1b (Verweis auf das ARG), § 13 bis § 15.
* Verschulden (§ 5 Abs 1 VStG), außerordentliche Milderung (§ 20 VStG) und Verjährung (§ 31 VStG) bei den Strafen.

## Befunde

* **Der Überstundenzuschlag des § 5 gilt nicht für Bedienstete einer Gebietskörperschaft (`ueberstunde`):** dort gibt das Modell
  `none`, weil Dienstrecht entscheidet (§ 5 Abs 5).
* **„Zwischen acht und 13 Stunden“ lässt die Ränder offen (`ruheVerlaengerungPflicht`, Lesart):** bei genau 8 und genau 13 Stunden
  gibt das Modell `offen`.
* **Überschreitungen aus dem regulären Dienstplan sind kein außergewöhnlicher Fall (`aussergewoehnlich`):** so der VwGH.
* **Die Strafdrohung trifft Organe einer Gebietskörperschaft nicht (`strafeP12`):** dann ist nur anzuzeigen (§ 12 Abs 2).
-/
-- Modultabelle: §§ 4, 5, 5a bis 5c, 6, 7, 7a, 8, 11b, 12 KA-AZG | `aussergewoehnlich`, `strafeP12`, `widerrufWirksam`, `organ_keine_strafe`

namespace AustrianLawLean.KAAZG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Geltungsbereich und Zählung verlängerter Dienste -/

/-- § 1 Abs 3 und 4: nicht für leitende Dienstnehmer/innen mit maßgeblichen Führungsaufgaben und nicht für Personen, für die das KJBG
    gilt. `einrichtungUndBeruf`: Beschäftigung in einer Einrichtung nach § 1 Abs 1 als Angehörige eines Gesundheitsberufs (Abs 2) oder
    mit einer Tätigkeit, die sonst zur Aufrechterhaltung des Betriebes ununterbrochen erforderlich ist.
    @key 10009051/p1/abs3
    @key 10009051/p1/abs4 -/
def erfasst (einrichtungUndBeruf leitend jugendlichKjbg : Bool) : Bool := einrichtungUndBeruf && !leitend && !jugendlichKjbg

example : erfasst true false false = true := by decide
example : erfasst true true false = false := by decide
example : erfasst true false true = false := by decide
example : erfasst false false false = false := by decide

/-- § 4 Abs 5 letzter Satz: eine durchgehende Arbeitszeit von mehr als 32 Stunden (1920 Minuten) zählt für die Höchstzahl als zwei
    verlängerte Dienste, sonst als einer.
    @key 10009051/p4/abs5 -/
def zaehltAlsDienste (dauerMin : Nat) : Nat := if 1920 < dauerMin then 2 else 1

/-- Die Zahl der verlängerten Dienste nach § 4 Abs 5 aus den Dauern der einzelnen Dienste (Eingabe für `verlaengerteDiensteZulaessig`). -/
def dienstezahl (dauern : List Nat) : Nat := (dauern.map zaehltAlsDienste).sum

example : zaehltAlsDienste 1920 = 1 := by decide
example : zaehltAlsDienste 1921 = 2 := by decide
example : dienstezahl [1500, 1500, 2000] = 4 := by decide

/-- Die gezählte Zahl ist nie kleiner als die Zahl der Dienste. -/
theorem dienstezahl_ge_laenge (dauern : List Nat) : dauern.length ≤ dienstezahl dauern := by
  induction dauern with
  | nil => exact Nat.le_refl _
  | cons a l ih =>
    have h : 1 ≤ zaehltAlsDienste a := by unfold zaehltAlsDienste; split <;> omega
    simp only [dienstezahl, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    omega

example : [2000, 100].length ≤ dienstezahl [2000, 100] := dienstezahl_ge_laenge _

/-! ## Überstunden (§ 5) -/

/-- § 5 Abs 1 und 5: Liegt Überstundenarbeit vor? Über 8 Stunden am Tag, bei einer anderen Verteilung der Wochenarbeitszeit
    (`andereVerteilung`) über 9 Stunden, oder über 40 Stunden in der Woche. `none`, wenn ein Kollektivvertrag oder eine
    Betriebsvereinbarung Abweichendes regelt, wenn das Dienstverhältnis zu einer Gebietskörperschaft besteht (Abs 5) oder vor dem
    1. 9. 2008.
    @key 10009051/p5/abs1
    @key 10009051/p5/abs5/satz1 -/
def ueberstunde (stichtag : Datum) (gebietskoerperschaft kvAbweichend andereVerteilung : Bool) (tagMin wocheMin : Nat) :
    Option Bool :=
  if gebietskoerperschaft || kvAbweichend || !Datum.le ⟨2008, 9, 1⟩ stichtag then none
  else some (decide ((if andereVerteilung then 540 else 480) < tagMin) || decide (2400 < wocheMin))

example : ueberstunde ⟨2026, 12, 29⟩ false false false 480 2400 = some false := by decide
example : ueberstunde ⟨2026, 12, 29⟩ false false false 481 0 = some true := by decide
example : ueberstunde ⟨2026, 12, 29⟩ false false true 540 0 = some false := by decide
example : ueberstunde ⟨2026, 12, 29⟩ false false true 541 0 = some true := by decide
example : ueberstunde ⟨2026, 12, 29⟩ false false false 0 2401 = some true := by decide
example : ueberstunde ⟨2026, 12, 29⟩ true false false 600 0 = none := by decide
example : ueberstunde ⟨2008, 8, 31⟩ false false false 600 0 = none := by decide
example : ueberstunde ⟨2008, 9, 1⟩ false false false 600 0 = some true := by decide

/-- § 5 Abs 3: der Zuschlag von 50 vH auf den Normallohn der Stunde. Verglichen wird ohne Runden: `120 × Zuschlag ≥ Stundenlohn ×
    Überstunden-Minuten`. Ein höherer Zuschlag aus günstigeren Regeln (§ 13) bleibt zulässig. `none` für Dienstverhältnisse zu einer
    Gebietskörperschaft (Abs 5).
    @key 10009051/p5/abs3 -/
def zuschlagGenuegt (gebietskoerperschaft : Bool) (stundenlohnCent ueberMin zuschlagCent : Nat) : Option Bool :=
  if gebietskoerperschaft then none else some (decide (stundenlohnCent * ueberMin ≤ 120 * zuschlagCent))

/-- 20 Euro Stundenlohn, zwei Überstunden: 20 Euro Zuschlag genügen, ein Cent weniger nicht. -/
example : zuschlagGenuegt false 2000 120 2000 = some true := by decide
example : zuschlagGenuegt false 2000 120 1999 = some false := by decide
example : zuschlagGenuegt true 2000 120 0 = none := by decide

/-- § 5 Abs 2: Außerhalb der festgelegten Einteilung darf zu Überstunden nur herangezogen werden, wenn keine berücksichtigungswürdigen
    Interessen entgegenstehen. `nein`, wenn solche entgegenstehen; sonst `offen`, denn die Bestimmung ist nur eine Schranke. `none`, wenn
    die Überstunde eingeteilt ist (`ausserhalbEinteilung = false`, dazu sagt Abs 2 nichts) und für Dienstverhältnisse zu einer
    Gebietskörperschaft (Abs 5).
    @key 10009051/p5/abs2 -/
def heranziehungSperre (gebietskoerperschaft ausserhalbEinteilung : Bool) (interessenStehenEntgegen : Wertung) : Option Wertung :=
  if gebietskoerperschaft || !ausserhalbEinteilung then none
  else some (match interessenStehenEntgegen with
    | .ja => .nein
    | _ => .offen)

example : heranziehungSperre false true .ja = some .nein := by decide
example : heranziehungSperre false true .nein = some .offen := by decide
example : heranziehungSperre false false .ja = none := by decide
example : heranziehungSperre true true .ja = none := by decide

/-! ## Nachtarbeit (§§ 5a bis 5c) -/

/-- § 5a Abs 2: Nachtdienstnehmer/in ist, wer regelmäßig oder, soweit Betriebsvereinbarung oder Einvernehmen nichts anderes vorsehen,
    in mindestens 48 Nächten im Kalenderjahr während der Nacht (22 bis 5 Uhr, Abs 1) mindestens drei Stunden arbeitet. `naechte`
    zählt nur solche Nächte. `none`, wenn die Zahl der Nächte anders geregelt ist und die Arbeit nicht regelmäßig ist.
    @key 10009051/p5a/abs1
    @key 10009051/p5a/abs2 -/
def nachtdienstnehmer (stichtag : Datum) (regelmaessig andereRegelung : Bool) (naechte : Nat) : Option Bool :=
  if !Datum.le ⟨2002, 8, 1⟩ stichtag then none
  else if regelmaessig then some true
  else if andereRegelung then none
  else some (decide (48 ≤ naechte))

example : nachtdienstnehmer ⟨2026, 12, 29⟩ false false 47 = some false := by decide
example : nachtdienstnehmer ⟨2026, 12, 29⟩ false false 48 = some true := by decide
example : nachtdienstnehmer ⟨2026, 12, 29⟩ true true 0 = some true := by decide
example : nachtdienstnehmer ⟨2026, 12, 29⟩ false true 60 = none := by decide
example : nachtdienstnehmer ⟨2002, 7, 31⟩ true false 60 = none := by decide

/-- § 5b Abs 2: Für die Untersuchungen genügen regelmäßige Arbeit oder mindestens 30 Nächte (22 bis 6 Uhr) mit je drei Stunden.
    Eine Betriebsvereinbarung ändert diese Zahl nicht.
    @key 10009051/p5b/abs2 -/
def untersuchungsBerechtigt (regelmaessig : Bool) (naechte22bis6 : Nat) : Bool := regelmaessig || decide (30 ≤ naechte22bis6)

example : untersuchungsBerechtigt false 29 = false := by decide
example : untersuchungsBerechtigt false 30 = true := by decide
example : untersuchungsBerechtigt true 0 = true := by decide

/-- § 5b Abs 1: Abstand der Untersuchungen in Jahren, gerechnet am Tag `tag`: ein Jahr ab Vollendung des 50. Lebensjahres oder nach zehn
    Jahren als Nachtdienstnehmer/in, sonst zwei. `seitNacht` ist der erste Tag als Nachtdienstnehmer/in (Lesart: die zehn Jahre sind mit
    Ablauf des Tages vor dem zehnten Jahrestag vollendet). `none` vor dem 1. 8. 2002.
    @key 10009051/p5b/abs1 -/
def untersuchungsAbstandJahre (geburt seitNacht tag : Datum) : Option Nat :=
  if !Datum.le ⟨2002, 8, 1⟩ tag then none
  else some (if Datum.vollendetAmAnfang geburt tag 50 || Datum.le (Datum.plusJahre seitNacht 10) tag then 1 else 2)

example : untersuchungsAbstandJahre ⟨1977, 1, 10⟩ ⟨2024, 3, 1⟩ ⟨2026, 12, 29⟩ = some 2 := by decide
example : untersuchungsAbstandJahre ⟨1976, 12, 30⟩ ⟨2024, 3, 1⟩ ⟨2026, 12, 29⟩ = some 2 := by decide
/-- Ab dem 50. Geburtstag (30. 12. 2026) jährlich. -/
example : untersuchungsAbstandJahre ⟨1976, 12, 30⟩ ⟨2024, 3, 1⟩ ⟨2026, 12, 30⟩ = some 1 := by decide
/-- Zehn Jahre als Nachtdienstnehmer/in: ab dem zehnten Jahrestag jährlich, auch mit 30 Jahren. -/
example : untersuchungsAbstandJahre ⟨1996, 1, 10⟩ ⟨2016, 12, 29⟩ ⟨2026, 12, 28⟩ = some 2 := by decide
example : untersuchungsAbstandJahre ⟨1996, 1, 10⟩ ⟨2016, 12, 29⟩ ⟨2026, 12, 29⟩ = some 1 := by decide
example : untersuchungsAbstandJahre ⟨1996, 1, 10⟩ ⟨2001, 1, 1⟩ ⟨2002, 7, 31⟩ = none := by decide

/-- § 5c: Anspruch auf Versetzung auf einen Tagesarbeitsplatz, wenn die Nachtarbeit die Gesundheit nachweislich gefährdet (Z 1) oder
    unbedingt notwendige Betreuungspflichten gegenüber Kindern bis zu zwölf Jahren es verlangen (Z 2), jeweils nur entsprechend den
    betrieblichen Möglichkeiten. „Bis zu zwölf Jahren“ (Lesart): vor dem 12. Geburtstag ja, ab dem 13. nein, dazwischen `offen`. Beide
    Angaben zugleich widersprechen sich: `offen`.
    @key 10009051/p5c -/
def versetzung (nachtdienstnehmerin : Bool) (gesundheitGefaehrdet betreuungNotwendig moeglich : Wertung)
    (kindUnter12 kindAb13 : Bool) : Wertung :=
  if !nachtdienstnehmerin then .nein
  else
    let kind : Wertung := if kindUnter12 && kindAb13 then .offen else if kindUnter12 then .ja else if kindAb13 then .nein else .offen
    Wertung.und (Wertung.oder gesundheitGefaehrdet (Wertung.und betreuungNotwendig kind)) moeglich

example : versetzung true .ja .nein .ja false false = .ja := by decide
example : versetzung true .nein .ja .ja true false = .ja := by decide
example : versetzung true .nein .ja .ja false false = .offen := by decide
example : versetzung true .nein .ja .ja false true = .nein := by decide
example : versetzung true .ja .ja .nein true false = .nein := by decide
example : versetzung true .nein .ja .ja true true = .offen := by decide
example : versetzung false .ja .ja .ja true false = .nein := by decide

/-! ## Ausgleichsruhen (§ 6 Abs 3, § 7 Abs 2) und wöchentliche Ruhe (§ 7a) -/

/-- § 7 Abs 2: Bei einer Tagesarbeitszeit zwischen acht und 13 Stunden ist innerhalb der nächsten zehn Kalendertage eine Ruhezeit um vier
    Stunden zu verlängern. Lesart: die Ränder 480 und 780 Minuten sind `offen`. Über 13 Stunden sagt Abs 2 nichts (`offen`; nach
    verlängerten Diensten verlangt Abs 3 eine Verlängerung).
    @key 10009051/p7/abs2 -/
def ruheVerlaengerungPflicht (tagMin : Nat) : Wertung :=
  if tagMin < 480 then .nein
  else if tagMin == 480 || 780 ≤ tagMin then .offen
  else .ja

example : ruheVerlaengerungPflicht 479 = .nein := by decide
example : ruheVerlaengerungPflicht 480 = .offen := by decide
example : ruheVerlaengerungPflicht 481 = .ja := by decide
example : ruheVerlaengerungPflicht 779 = .ja := by decide
example : ruheVerlaengerungPflicht 780 = .offen := by decide
example : ruheVerlaengerungPflicht 1500 = .offen := by decide

/-- § 7 Abs 2: Wurde die Ruhe am Tag `gewaehrt` rechtzeitig verlängert? Die zehn Kalendertage zählen ab dem Tag nach dem Arbeitstag;
    fällt der zehnte auf einen freien Tag, ist der Zeitraum bis zum nächsten Werktag `offen` (Lesart zu § 903 ABGB). Verlangt sind
    mindestens vier Stunden mehr als die Grundruhe von elf Stunden. Am Arbeitstag selbst ist es `offen` (Zählung der „nächsten“ Tage).
    @key 10009051/p7/abs2 -/
def ausgleichsruheRechtzeitig (arbeitstag gewaehrt : Datum) (ruheMin : Nat) : Wertung :=
  if Datum.lt gewaehrt arbeitstag || ruheMin < 900 then .nein
  else if gewaehrt == arbeitstag then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage arbeitstag 10) gewaehrt

/-- Arbeitstag 14. 12. 2026: der zehnte Kalendertag ist der 24. Dezember (Donnerstag), ein freier Tag nach dem AVG; bis zum
    nächsten Werktag (Montag, 28. 12.) bleibt es offen. -/
example : ausgleichsruheRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 23⟩ 900 = .ja := by decide
example : ausgleichsruheRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 24⟩ 900 = .ja := by decide
example : ausgleichsruheRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 28⟩ 900 = .offen := by decide
example : ausgleichsruheRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 29⟩ 900 = .nein := by decide
example : ausgleichsruheRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 23⟩ 899 = .nein := by decide
example : ausgleichsruheRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 14⟩ 900 = .offen := by decide
example : ausgleichsruheRechtzeitig ⟨2026, 12, 14⟩ ⟨2026, 12, 13⟩ 900 = .nein := by decide

/-- § 6 Abs 3: Kann aus organisatorischen Gründen keine Ruhepause gewährt werden, ist innerhalb der nächsten zehn Kalendertage eine
    Ruhezeit „entsprechend“ zu verlängern. Lesart: entsprechend heißt mindestens um die entgangene Pausendauer.
    @key 10009051/p6/abs3 -/
def pausenErsatzRechtzeitig (arbeitstag gewaehrt : Datum) (entgangenMin verlaengertUmMin : Nat) : Wertung :=
  if Datum.lt gewaehrt arbeitstag || verlaengertUmMin < entgangenMin then .nein
  else if gewaehrt == arbeitstag then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage arbeitstag 10) gewaehrt

example : pausenErsatzRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 12⟩ 30 30 = .ja := by decide
example : pausenErsatzRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 13⟩ 30 30 = .nein := by decide
example : pausenErsatzRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 12⟩ 30 29 = .nein := by decide

/-- § 7a Abs 3 Z 1: Eine wöchentliche Ruhe unter 36 Stunden ist im Rahmen einer Abweichung nach Abs 1 oder 2 zulässig, wenn im
    festgelegten Zeitraum von `wochen` Wochen im Durchschnitt 36 Stunden erreicht werden; nur Ruhezeiten von mindestens 24 Stunden
    (1440 Minuten) zählen.
    @key 10009051/p7a/abs3/satz1
    @key 10009051/p7a/abs3/z1 -/
def durchschnittsRuheEingehalten (ruhenMin : List Nat) (wochen : Nat) : Bool :=
  decide (2160 * wochen ≤ (ruhenMin.filter (fun r => decide (1440 ≤ r))).sum)

example : durchschnittsRuheEingehalten [1440, 2880] 2 = true := by decide
example : durchschnittsRuheEingehalten [1439, 2880] 2 = false := by decide
example : durchschnittsRuheEingehalten [4320, 0] 2 = true := by decide

/-- Kurze Ruhezeiten unter 24 Stunden ändern das Ergebnis nie: sie zählen nicht. -/
theorem kurze_ruhe_zaehlt_nicht (r : Nat) (hr : r < 1440) (l : List Nat) (w : Nat) :
    durchschnittsRuheEingehalten (r :: l) w = durchschnittsRuheEingehalten l w := by
  have h : decide (1440 ≤ r) = false := decide_eq_false (by omega)
  simp [durchschnittsRuheEingehalten, h]

example : durchschnittsRuheEingehalten (1439 :: [1440, 2880]) 2 = durchschnittsRuheEingehalten [1440, 2880] 2 :=
  kurze_ruhe_zaehlt_nicht 1439 (by decide) _ _

/-! ## Außergewöhnliche Fälle und Ausnahmen (§ 8) -/

/-- § 8 Abs 1: Gelten §§ 3, 4, 6 und 7 nicht? Nur in außergewöhnlichen und unvorhersehbaren Fällen, wenn die Betreuung nicht
    unterbrochen werden kann (Z 1) oder sofort nötig ist (Z 2) und andere Maßnahmen nicht abhelfen. Überschreitungen aus der regulären
    Dienstplanung sind kein solcher Fall (VwGH 2010/11/0079, ECLI:AT:VWGH:2013:2010110079.X10). Eine Zustimmung des Einzelnen ersetzt
    die Voraussetzungen nicht und ist deshalb keine Eingabe (VwGH 2007/11/0032, ECLI:AT:VWGH:2010:2007110032.X01).
    @key 10009051/p8/abs1/satz1
    @key 10009051/p8/abs1/z1
    @key 10009051/p8/abs1/z2
    @key 10009051/p8/abs1/s1/satz1 -/
def aussergewoehnlich (betreuungNichtUnterbrechbar sofortNoetig regulaerGeplant : Bool)
    (aussergewoehnlicherFall unvorhersehbar abhilfeMoeglich : Wertung) : Wertung :=
  if !(betreuungNichtUnterbrechbar || sofortNoetig) || regulaerGeplant then .nein
  else Wertung.und aussergewoehnlicherFall (Wertung.und unvorhersehbar (Wertung.nicht abhilfeMoeglich))

example : aussergewoehnlich true false false .ja .ja .nein = .ja := by decide
example : aussergewoehnlich false true false .ja .ja .nein = .ja := by decide
example : aussergewoehnlich false false false .ja .ja .nein = .nein := by decide
example : aussergewoehnlich true true true .ja .ja .nein = .nein := by decide
example : aussergewoehnlich true true false .ja .ja .ja = .nein := by decide
example : aussergewoehnlich true true false .nein .ja .nein = .nein := by decide
example : aussergewoehnlich true true false .ja .offen .nein = .offen := by decide

/-- Ein regulär geplanter Dienst ist nie ein außergewöhnlicher Fall, gleich wie die übrigen Umstände gewertet werden. -/
theorem geplant_nie_aussergewoehnlich (a b : Bool) (f u m : Wertung) : aussergewoehnlich a b true f u m = .nein := by
  simp [aussergewoehnlich]

example : aussergewoehnlich true true true .ja .ja .nein = .nein := geplant_nie_aussergewoehnlich _ _ _ _ _

/-- § 8 Abs 1 letzter Satz: Die durchschnittliche Wochenarbeitszeit darf auch im außergewöhnlichen Fall nur mit schriftlicher Zustimmung
    der einzelnen Person verlängert werden. `nein` ohne diese Zustimmung. Annahme: Die Zustimmung ist wirksam, also nicht im
    Zusammenhang mit der Begründung des Dienstverhältnisses erteilt (`zustimmungWirksam`) und nicht wirksam widerrufen (`widerrufWirksam`, § 11b).
    @key 10009051/p8/abs1/s1/satz2 -/
def wochenschnittVerlaengerbar (fall : Wertung) (schriftlicheZustimmung : Bool) : Wertung :=
  if schriftlicheZustimmung then fall else .nein

example : wochenschnittVerlaengerbar .ja false = .nein := by decide
example : wochenschnittVerlaengerbar .ja true = .ja := by decide

/-- § 8 Abs 3: Vorübergehende Ausnahmen von § 4 Abs 4 Z 1 und 3 sowie Abs 5 durch Betriebsvereinbarung oder Einvernehmen, wenn
    Patienteninteressen oder der Betrieb es nötig machen (Z 1), Sicherheit und Gesundheitsschutz eingehalten sind (Z 2) und keinem
    Nachteile entstehen, der nicht bereit ist (Z 3). Annahme: Die Ausnahme ist nur vorübergehend; eine unbefristete deckt Abs 3 nicht,
    das prüft die Funktion nicht.
    @key 10009051/p8/abs3 -/
def ausnahmeVereinbar (vereinbartMitVertretung : Bool) (notwendig schutzEingehalten keineNachteile : Wertung) : Wertung :=
  if !vereinbartMitVertretung then .nein
  else Wertung.und notwendig (Wertung.und schutzEingehalten keineNachteile)

example : ausnahmeVereinbar true .ja .ja .ja = .ja := by decide
example : ausnahmeVereinbar true .ja .nein .ja = .nein := by decide
example : ausnahmeVereinbar true .ja .offen .ja = .offen := by decide
example : ausnahmeVereinbar false .ja .ja .ja = .nein := by decide

/-- § 8 Abs 4: Die Anzeige an das Arbeitsinspektorat ist „ehestens, längstens aber binnen vier Tagen nach Beginn der Arbeiten“ zu
    erstatten. Fällt der vierte Tag auf einen freien Tag, ist der Zeitraum bis zum nächsten Werktag `offen` (Lesart zu § 33 Abs 2 AVG).
    Ob die Anzeige „ehestens“ war, bleibt offen: `ja` heißt nur, dass die Höchstfrist eingehalten ist. Berührte die Frist den Zeitraum vom
    22. 3. bis 30. 4. 2020, ist eine verspätete Anzeige `offen` (Unterbrechungen der COVID-19-Gesetze). `none` vor dem 1. 1. 2015.
    @key 10009051/p8/abs4 -/
def anzeigeHoechstfrist (beginn anzeige : Datum) : Option Wertung :=
  if !Datum.le ⟨2015, 1, 1⟩ beginn then none
  else
    let ende := Datum.plusTage beginn 4
    let w := Fristende.rechtzeitigMitOderOhneVerschiebung ende anzeige
    some (if Datum.le ⟨2020, 3, 22⟩ ende && Datum.le beginn ⟨2020, 4, 30⟩ && w == .nein then .offen else w)

/-- Beginn Mittwoch, 4. 11. 2026: der vierte Tag ist Sonntag, 8. 11.; am Montag, 9. 11., ist es offen. -/
example : anzeigeHoechstfrist ⟨2026, 11, 4⟩ ⟨2026, 11, 8⟩ = some .ja := by decide
example : anzeigeHoechstfrist ⟨2026, 11, 4⟩ ⟨2026, 11, 9⟩ = some .offen := by decide
example : anzeigeHoechstfrist ⟨2026, 11, 4⟩ ⟨2026, 11, 10⟩ = some .nein := by decide
example : anzeigeHoechstfrist ⟨2014, 12, 31⟩ ⟨2015, 1, 2⟩ = none := by decide
/-- Frühjahr 2020: die verspätete Anzeige ist offen. -/
example : anzeigeHoechstfrist ⟨2020, 4, 1⟩ ⟨2020, 5, 8⟩ = some .offen := by decide +kernel
/-- Beginn am 27. 4. 2020: das rechnerische Ende liegt im Mai, die Frist lief aber noch im April. -/
example : anzeigeHoechstfrist ⟨2020, 4, 27⟩ ⟨2020, 5, 5⟩ = some .offen := by decide +kernel

/-! ## Widerruf der Zustimmung (§ 11b Abs 1) -/

/-- § 11b Abs 1 Satz 1: Die schriftliche Zustimmung nach § 4 Abs 4b oder § 8 Abs 1 darf nicht im Zusammenhang mit der Begründung des
    Dienstverhältnisses stehen. `nein` (nicht wirksam, Lesart), wenn doch.
    @key 10009051/p11b/abs1/satz1 -/
def zustimmungWirksam (schriftlich beiBegruendung : Bool) : Bool := schriftlich && !beiBegruendung

example : zustimmungWirksam true false = true := by decide
example : zustimmungWirksam true true = false := by decide
example : zustimmungWirksam false false = false := by decide

/-- § 11b Abs 1: Widerruf mit acht Wochen Vorankündigung für den nächsten Zeitraum, der am `periodenbeginn` beginnt. Liegen mindestens
    57 Tage zwischen Widerruf und Beginn, `ja`; genau 56 `offen` (Zählung der acht Wochen nicht geregelt), weniger `nein` (dann wirkt er
    erst für einen späteren Zeitraum). Nur der schriftliche Widerruf wirkt. Für Widerrufe vor dem 1. 1. 2015 `offen` (andere Fassung).
    @key 10009051/p11b/abs1/satz2
    @key 10009051/p11b/abs1/z1
    @key 10009051/p11b/abs1/z2
    @key 10009051/p11b/abs1/s1 -/
def widerrufWirksam (schriftlich : Bool) (widerruf periodenbeginn : Datum) : Wertung :=
  if !schriftlich then .nein
  else if !Datum.le ⟨2015, 1, 1⟩ widerruf then .offen
  else if widerruf.toTag + 57 ≤ periodenbeginn.toTag then .ja
  else if widerruf.toTag + 56 = periodenbeginn.toTag then .offen
  else .nein

/-- Zeitraum ab 1. 3. 2027: Widerruf am 3. 1. wirkt, am 4. 1. ist es offen, am 5. 1. nicht. -/
example : widerrufWirksam true ⟨2027, 1, 3⟩ ⟨2027, 3, 1⟩ = .ja := by decide
example : widerrufWirksam true ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ = .offen := by decide
example : widerrufWirksam true ⟨2027, 1, 5⟩ ⟨2027, 3, 1⟩ = .nein := by decide
example : widerrufWirksam false ⟨2027, 1, 3⟩ ⟨2027, 3, 1⟩ = .nein := by decide

/-- Wer früher widerruft, steht nie schlechter: wirkt ein Widerruf, so wirkt auch jeder frühere ab dem 1. 1. 2015. -/
theorem widerruf_frueher (w w' p : Datum) (h15 : Datum.le ⟨2015, 1, 1⟩ w' = true) (h : w'.toTag ≤ w.toTag)
    (hw : widerrufWirksam true w p = .ja) : widerrufWirksam true w' p = .ja := by
  unfold widerrufWirksam at hw ⊢
  rw [h15]
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hw ⊢
  split at hw
  · cases hw
  · split at hw
    · rw [ite_eq_left (by omega)]
    · split at hw <;> cases hw

example : widerrufWirksam true ⟨2026, 12, 1⟩ ⟨2027, 3, 1⟩ = .ja :=
  widerruf_frueher ⟨2027, 1, 3⟩ ⟨2026, 12, 1⟩ ⟨2027, 3, 1⟩ (by decide) (by decide) (by decide)

/-! ## Aufzeichnung der Ruhepausen (§ 11 Abs 3) -/

/-- § 11 Abs 3: Ruhepausen müssen nicht aufgezeichnet werden, wenn durch Betriebsvereinbarung oder Einvernehmen Beginn und Ende
    festgelegt oder den Dienstnehmer/innen innerhalb eines Zeitraums überlassen sind (Z 1), keine längeren Pausen als das Mindestmaß
    vorgesehen sind (Z 2) und davon nicht abgewichen wird (Z 3).
    @key 10009051/p11/abs3 -/
def pausenAufzeichnungEntfaellt (vereinbart zeitFestgelegtOderUeberlassen laengerePausenVorgesehen abgewichen : Bool) : Bool :=
  vereinbart && zeitFestgelegtOderUeberlassen && !laengerePausenVorgesehen && !abgewichen

example : pausenAufzeichnungEntfaellt true true false false = true := by decide
example : pausenAufzeichnungEntfaellt true true false true = false := by decide
example : pausenAufzeichnungEntfaellt true true true false = false := by decide
example : pausenAufzeichnungEntfaellt false true false false = false := by decide

/-! ## Strafen (§ 12) -/

/-- Die Übertretungen des § 12 Abs 1 Z 1 bis 6. -/
inductive Uebertretung where
  /-- Z 1: über die Grenzen der §§ 3 oder 4 beschäftigt. -/
  | arbeitszeit
  /-- Z 2: Ruhepausen nach § 6 nicht gewährt. -/
  | pausen
  /-- Z 3: Ruhezeit nach § 7 nicht gewährt. -/
  | ruhezeit
  /-- Z 4: Aufzeichnungspflicht nach § 11 verletzt. -/
  | aufzeichnung
  /-- Z 5: Pflichten zu den Untersuchungen nach § 5b Abs 1 verletzt. -/
  | untersuchung
  /-- Z 6: Anzeigepflicht nach § 8 Abs 4 verletzt. -/
  | anzeige
  deriving DecidableEq, Repr

/-- Das Ergebnis des § 12 für eine Tat. -/
inductive Strafe where
  /-- Geldstrafe in Euro von `min` bis `max` (Bezirksverwaltungsbehörde). -/
  | rahmen (min max : Nat)
  /-- Nach anderen Vorschriften strenger bedroht: § 12 Abs 1 gilt nicht. -/
  | strengereVorschrift
  /-- Organ einer Gebietskörperschaft: keine Strafe nach Abs 1, aber Anzeige (§ 12 Abs 2). -/
  | nurAnzeige
  /-- Vor dem 1. 1. 2015: andere Fassung, nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 2: der Strafrahmen. Er ist für alle sechs Übertretungen derselbe; `wiederholung` ist die Tatsache des
    Wiederholungsfalls. `tattag` wählt die Fassung.
    @key 10009051/p12/abs1
    @key 10009051/p12/abs2 -/
def strafeP12 (tattag : Datum) (_u : Uebertretung) (wiederholung strengerBedroht organGebietskoerperschaft : Bool) : Strafe :=
  if !Datum.le ⟨2015, 1, 1⟩ tattag then .nichtModelliert
  else if organGebietskoerperschaft then .nurAnzeige
  else if strengerBedroht then .strengereVorschrift
  else if wiederholung then .rahmen 360 3600 else .rahmen 218 2180

example : strafeP12 ⟨2026, 12, 29⟩ .arbeitszeit false false false = .rahmen 218 2180 := by decide
example : strafeP12 ⟨2026, 12, 29⟩ .pausen true false false = .rahmen 360 3600 := by decide
example : strafeP12 ⟨2026, 12, 29⟩ .ruhezeit false true false = .strengereVorschrift := by decide
example : strafeP12 ⟨2026, 12, 29⟩ .anzeige false false true = .nurAnzeige := by decide
example : strafeP12 ⟨2014, 12, 31⟩ .arbeitszeit false false false = .nichtModelliert := by decide
example : strafeP12 ⟨2015, 1, 1⟩ .aufzeichnung false false false = .rahmen 218 2180 := by decide

/-- Der Rahmen ist für alle sechs Übertretungen derselbe. Ausgewiesen: folgt durch Entfalten der Definition (`rfl`). -/
theorem strafe_unabhaengig_von_der_ziffer (t : Datum) (u v : Uebertretung) (w s o : Bool) :
    strafeP12 t u w s o = strafeP12 t v w s o := rfl

example : strafeP12 ⟨2026, 1, 1⟩ .pausen false false false = strafeP12 ⟨2026, 1, 1⟩ .anzeige false false false :=
  strafe_unabhaengig_von_der_ziffer _ _ _ _ _ _

/-- Gegen Organe einer Gebietskörperschaft gibt es nach § 12 Abs 1 keinen Strafrahmen, bei keiner Übertretung (§ 12 Abs 2). -/
theorem organ_keine_strafe (t : Datum) (u : Uebertretung) (w s : Bool) (a b : Nat) :
    strafeP12 t u w s true ≠ .rahmen a b := by
  unfold strafeP12
  split
  · exact fun h => by cases h
  · simp

example : strafeP12 ⟨2026, 1, 1⟩ .arbeitszeit true false true ≠ .rahmen 360 3600 := organ_keine_strafe _ _ _ _ _ _

/-- § 12 Abs 1a: Verstöße gegen die Aufzeichnungspflicht sind je Dienstnehmer/in gesondert zu bestrafen, wenn dadurch die Feststellung der
    tatsächlichen Arbeitszeit unmöglich oder unzumutbar wird. Sonst sagt der Satz nichts (`none`).
    @key 10009051/p12/abs1a -/
def aufzeichnungsStrafen (dienstnehmer : Nat) (feststellungUnmoeglich : Bool) : Option Nat :=
  if feststellungUnmoeglich then some dienstnehmer else none

example : aufzeichnungsStrafen 12 true = some 12 := by decide
example : aufzeichnungsStrafen 12 false = none := by decide

end AustrianLawLean.KAAZG
