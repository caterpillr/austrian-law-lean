import AustrianLawLean.Grundlagen.Datum

/-!
# Krankenanstalten-Arbeitszeitgesetz: Tages- und Wochengrenzen, verlängerte Dienste (§§ 3, 4, 6, 7 KA-AZG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Krankenanstalten-Arbeitszeitgesetz (Gesetzesnummer `10009051`), Stand 29. Dezember 2026,
abgerufen am 28. Dezember 2026. Dokumentnummern: § 3 `NOR40165327` (seit 1. 1. 2015), § 4 `NOR40234838`
(seit 1. 7. 2021), § 6 `NOR12113185` (seit 1. 1. 1997), § 7 `NOR40165329` (seit 1. 1. 2015).
Die Vorfassungen der §§ 3, 4 und 7 sind nicht modelliert: für Zeiten davor gibt das Modell keine Aussage
(`ausnahmeStundenAm` liefert `none` vor dem 1. 7. 2021 und ist dort nicht als Vorfassung zu lesen).

Zeiten sind Minuten (ganze Zahlen), damit keine Stunde gerundet wird. Die Durchrechnungszeiträume sind Wochen.

Zitate (Wortlaut der Fassung):
* **§ 3 Abs 1:** „Die Tagesarbeitszeit darf 13 Stunden nicht überschreiten, soweit im folgenden nicht anderes bestimmt wird.“
* **§ 4 Abs 4:** „Wurden verlängerte Dienste nach Abs. 1 bis 3 zugelassen, darf 1. die Dauer eines verlängerten Dienstes 25 Stunden, 2. die Wochenarbeitszeit innerhalb eines Durchrechnungszeitraumes von 17 Wochen im Durchschnitt 48 Stunden, 3. die Arbeitszeit in den einzelnen Wochen des Durchrechnungszeitraumes 72 Stunden nicht überschreiten.“
* **§ 4 Abs 4b:** „Abweichend von Abs. 4 Z 2 kann durch Betriebsvereinbarung oder im Einvernehmen mit der Personalvertretung zugelassen werden, dass die durchschnittliche Wochenarbeitszeit bis zum 30. Juni 2025 55 Stunden und bis zum 30. Juni 2028 52 Stunden betragen kann.“
* **§ 4 Abs 5 (Satz 1 und 2):** „Ab 1. Jänner 1998 dürfen innerhalb eines Durchrechnungszeitraumes von 17 Wochen im Durchschnitt höchstens zehn verlängerte Dienste pro Monat gemäß Abs. 1 geleistet werden. Diese Höchstanzahl vermindert sich … ab dem 1. Jänner 2004 auf sechs verlängerte Dienste.“
* **§ 6 Abs 1:** „Beträgt die Gesamtdauer der Arbeitszeit mehr als sechs Stunden, so ist die Arbeitszeit durch eine Ruhepause von mindestens 30 Minuten zu unterbrechen.“
* **§ 7 Abs 1:** „… ist den Dienstnehmer/innen eine ununterbrochene Ruhezeit von mindestens elf Stunden zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS (28. 12. 2026): „KA-AZG § 4“ im VwGH (10 Rechtssätze, 2007 bis 2026), Justiz 0 Treffer; Abfrage „KA-AZG“
allgemein 14 Treffer. Die Rechtssätze betreffen fast alle die Fassung 1997 (KA-AZG 1997 §§ 3, 4, 12) und das
Verwaltungsstrafrecht: § 12 Abs 1 Z 1 ist ein Ungehorsamsdelikt nach § 5 Abs 1 VStG, und der Arbeitgeber hat ein
wirksames Kontrollsystem einzurichten (VwGH 2010/11/0079, 2010/11/0193, 2013/11/0123, RS nach Lesart der Fassung 1997).
Eine Aussage zu den Grenzen der heutigen §§ 3 und 4 ist darin nicht enthalten. Die Lesarten unten sind eigene
Lesarten, keine Rechtsprechung. Strafen nach § 12 sind nicht modelliert.

## Geltungsbeginn

Die Fassungen gelten: § 3 seit 1. 1. 2015 (Vorfassungen 2013/14 und älter nicht modelliert), § 4 seit 1. 7. 2021
(heutiger Abs 4b mit 55 und 52 Stunden: BGBl. I Nr. 168/2021, § 15 Abs 2o; eine frühere Fassung von Abs 4b ab 2015
ist nicht gelesen), § 6 seit 1. 1. 1997, § 7 seit 1. 1. 2015. Übergangs- und Inkrafttretensbestimmungen (§ 15) sind
gelesen; die Fassungen 2015 bis 2022 (§ 15 Abs 2m bis 2p) sind hier nicht angewandt. Sachverhalte vor dem 1. 7. 2021 erhalten von `wochenDurchschnittGrenze` den Wert `none`.

## Nicht modelliert

* § 3 Abs 4 Z 2 und § 4 Abs 4a (Ausnahmen für objektive Gründe bis 52 Wochen; Abs 4a: ausgelaufene
  Ausnahmen für Ärzte und Apotheker bis 31. 12. 2017 bzw. 2020): Wertung der objektiven Gründe, Abs 4a ausgelaufen.
* § 3 Abs 4a (gerechtfertigte Abwesenheitszeiten im Durchrechnungszeitraum): Rechenregel, aber mit Wahl der Bezugsgröße (Diensteinteilung oder tatsächliche Zeiten), keine Eingabe dafür.
* § 4 Abs 1 bis 1c (verlängerte Dienste mit Betriebsvereinbarung und Schutzregeln, Benachteiligungsverbot): Verfahren und Wertung.
* § 8 Abs 3 (vorübergehende Ausnahmen von § 4 Abs 4 Z 1 und 3 sowie Abs 5 durch Betriebsvereinbarung, Anzeige nach Abs 4,
  Verbot durch das Arbeitsinspektorat nach Abs 5): Die Werte 25 Stunden, 72 Wochenstunden und zwei verlängerte Dienste je
  Monat gelten nur ohne diese Ausnahme. Die Ausnahme ist nicht modelliert, deshalb auch nicht für einen Dienst über 25 Stunden.
* § 1 Abs 2, 3 und 4 (Berufsgruppen, leitende Dienstnehmer, Jugendliche nach dem KJBG): Die Modelle gelten nur für
  Dienstnehmer/innen im Geltungsbereich des § 1 Abs 1; das ist nicht eingegeben.
* § 1 Abs 1 Z 11 und § 2 (Begriffe Arbeitszeit ohne Ruhepausen, Tages- und Wochenarbeitszeit Montag bis Sonntag): nur als
  Begriffe; die Eingaben in Minuten sind Arbeitszeit ohne Pausen.
* § 4 Abs 6 (abweichender Wochenzeitraum durch Betriebsvereinbarung), § 4 Abs 4a (ausgelaufene Ausnahmen bis 2020).
* § 5 Abs 1 bis 4 (Überstunden, Zuschlag 50 vH), § 7 Abs 2 (Verlängerung der Ruhezeit um vier Stunden innerhalb von zehn
  Kalendertagen): Die Frist wird nicht von Hand gerechnet. § 7 Abs 3 ist nur als Lesart modelliert (`ruheNachVerlaengertemDienst`).
* § 13 (günstigere Regelungen bleiben), § 14 (Verweisungen): ohne Rechenregel.
* § 5a bis 5d (Nachtdienst, Untersuchungen, Versetzung, Information): siehe Bäckereiarbeiter/innengesetz für die Nachtdefinitionen; hier nicht.
* § 6 Abs 2 und 3 (zwei Ruhepausen über 25 Stunden, Verlängerung bei fehlender Pause): nur Befund unten, kein eigener Satz.
* § 8 (außergewöhnliche Fälle, Anzeige, Verbot durch Bescheid), § 11 (Aufzeichnung), § 11b (Zustimmung und Widerruf mit acht Wochen): Verfahren und Wertung.
* § 12 (Strafen von 218 bis 2 180 Euro): nicht in diesem Modul; Geldstrafen sind keine Rechenregel der Arbeitszeit.
* § 15 (Inkrafttreten): die Fassungsdaten stehen oben; die Vorfassungen sind nicht gelesen.

## Befunde

* **Die Tagesgrenze von 13 Stunden gilt nur, solange kein verlängerter Dienst vorliegt (`tagesarbeitszeitEingehalten`):**
  Ist ein verlängerter Dienst zugelassen und ist dieser Tag einer, darf er 25 Stunden dauern (ohne Ausnahme nach § 8 Abs 3);
  sonst bleibt es bei 13 Stunden.
* **Die Ausnahme nach § 4 Abs 4b verlängert die Wochengrenze nur mit zwei Bedingungen (`wochenDurchschnittGrenze`):**
  Betriebsvereinbarung oder Einvernehmen, und die schriftliche Zustimmung der einzelnen Person (§ 4 Abs 4b, letzter Satz).
  Das Modell nimmt beide als Eingaben, nie als erfüllt an.
* **Das Ende der Ausnahme ist eine Lesart:** „bis zum 30. Juni 2025 55 Stunden und bis zum 30. Juni 2028 52 Stunden“
  liest das Modell so, dass 55 bis einschließlich 30. 6. 2025 gilt und 52 ab 1. 7. 2025 bis einschließlich 30. 6. 2028.
  Ab 1. 7. 2028 fällt die Ausnahme weg (`ausnahmeStundenAm`).
* **Die Höchstzahl verlängerter Dienste je Monat ist eine Lesart (`verlaengerteDiensteZulaessig`):**
  Der Text sagt „im Durchschnitt … pro Monat“ über einen Zeitraum von 17 Wochen. Das Modell rechnet
  `Anzahl ≤ Höchstzahl × Monate` mit den Monaten als Eingabe; wie viele Monate 17 Wochen sind, ist nicht festgelegt.
* **Pausen: Die Grenze liegt bei mehr als sechs Stunden, nicht bei sechs (`pauseNoetig`):** 360 Minuten brauchen keine Pause,
  361 Minuten brauchen eine.
* **Die Ruhezeit nach einem langen Dienst ist länger als die Grundruhe (`ruheNachVerlaengertemDienst`, Lesart):**
  Nach 25 Stunden bleiben 23 Stunden Ruhe, nicht 11.
-/
-- Modultabelle: §§ 3, 4, 6, 7 KA-AZG | `tagesarbeitszeitEingehalten`, `wochenDurchschnittGrenze`, `ausnahme_nur_55_oder_52`

namespace AustrianLawLean.KAAZG

open AustrianLawLean.Grundlagen

/-- Tagesgrenze nach § 3 Abs 1 (13 Stunden), ohne zugelassenen verlängerten Dienst. -/
def tagesgrenzeMin : Nat := 780

/-- Obergrenze eines verlängerten Dienstes nach § 4 Abs 4 Z 1 (25 Stunden). -/
def verlaengerterDienstMaxMin : Nat := 1500

/-- Die Tagesarbeitszeit nach § 3 Abs 1; ein zugelassener verlängerter Dienst (§ 4 Abs 4 Z 1) hat 25 Stunden.
    `zugelassen` ist die Tatsache, dass verlängerte Dienste nach § 4 Abs 1 bis 3 zugelassen sind; `istVerlaengert`, dass
    dieser Tag ein verlängerter Dienst ist. Beides sind Eingaben. -/
def tagesarbeitszeitEingehalten (zugelassen istVerlaengert : Bool) (minuten : Nat) : Bool :=
  if zugelassen && istVerlaengert then minuten ≤ verlaengerterDienstMaxMin
  else minuten ≤ tagesgrenzeMin

/-- Durchschnitt über einen Durchrechnungszeitraum (§ 3 Abs 2 Z 1, § 4 Abs 4 Z 2): die Summe der Arbeitszeit
    ist höchstens `grenzeStunden` mal 60 mal die Anzahl der Wochen. Kreuzmultiplikation, ohne Division. -/
def durchschnittEingehalten (summeMin wochen grenzeStunden : Nat) : Bool :=
  summeMin ≤ grenzeStunden * 60 * wochen

/-- Die Wochengrenze in einzelnen Wochen (§ 3 Abs 2 Z 2: 60 Stunden; § 4 Abs 4 Z 3: 72 Stunden bei verlängerten Diensten). -/
def wocheMaxMin (verlaengert : Bool) : Nat := if verlaengert then 4320 else 3600

/-- Längster Durchrechnungszeitraum in Wochen: 17 für die Wochenarbeitszeit nach § 3 Abs 2; für verlängerte Dienste
    (§ 4 Abs 1, 4, 5) 26 mit Betriebsvereinbarung und Einvernehmen (§ 3 Abs 4 Z 1, Abs 5). -/
def durchrechnungMaxWochen (verlaengerterDienst bv26 : Bool) : Nat :=
  if verlaengerterDienst && bv26 then 26 else 17

/-- Die Ausnahme des § 4 Abs 4b nach dem Datum `d`: 55 Stunden vom 1. 7. 2021 bis 30. 6. 2025, 52 Stunden vom
    1. 7. 2025 bis 30. 6. 2028 (Lesart, siehe Kopf). `none`: keine Ausnahme. -/
def ausnahmeStundenAm (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2021, 7, 1⟩ stichtag && Datum.le stichtag ⟨2025, 6, 30⟩ then some 55
  else if Datum.le ⟨2025, 7, 1⟩ stichtag && Datum.le stichtag ⟨2028, 6, 30⟩ then some 52
  else none

/-- Wochengrenze für verlängerte Dienste am Datum `d` (Stunden im Durchschnitt), Fassung seit dem 1. 7. 2021.
    Die Ausnahme gilt nur mit Betriebsvereinbarung oder Einvernehmen **und** schriftlicher Zustimmung der Person
    (`vereinbart`, Eingabe). Vor dem 1. 7. 2021 `none`: diese Fassung gilt dort nicht. -/
def wochenDurchschnittGrenze (stichtag : Datum) (vereinbart : Bool) : Option Nat :=
  if Datum.le ⟨2021, 7, 1⟩ stichtag then
    some (match ausnahmeStundenAm stichtag with
      | some h => if vereinbart then h else 48
      | none => 48)
  else none

/-- Höchstzahl verlängerter Dienste je Monat (§ 4 Abs 5): sechs ab 1. 1. 2004, acht mit Betriebsvereinbarung. -/
def hoechstzahlVerlaengerterDienste (bisAcht : Bool) : Nat := if bisAcht then 8 else 6

/-- Lesart (siehe Kopf): `anzahl ≤ Höchstzahl × monate`, die Monate sind eine Eingabe. -/
def verlaengerteDiensteZulaessig (anzahl monate : Nat) (bisAcht : Bool) : Bool :=
  anzahl ≤ hoechstzahlVerlaengerterDienste bisAcht * monate

/-- Ruhepause nach § 6 Abs 1: über sechs Stunden (360 Minuten) Arbeitszeit ist eine Pause nötig. -/
def pauseNoetig (minuten : Nat) : Bool := 360 < minuten

/-- Zwei Ruhepausen nach § 6 Abs 2: über 25 Stunden (1500 Minuten) verlängerter Dienst. -/
def zweiPausenNoetig (minuten : Nat) : Bool := 1500 < minuten

/-- Tägliche Ruhezeit nach § 7 Abs 1 nach einer Tagesarbeitszeit ohne verlängerten Dienst: mindestens elf Stunden (660 Minuten). -/
def ruhezeitEingehalten (ruheMin : Nat) : Bool := 660 ≤ ruheMin

/-- Ruhezeit nach einem verlängerten Dienst (§ 7 Abs 3, Lesart): die folgende Ruhezeit wird um das Ausmaß verlängert,
    um das der Dienst 13 Stunden überstiegen hat, „mindestens jedoch um elf Stunden“. Das Modell rechnet
    Ruhe = 11 Stunden + max(Dauer − 13 Stunden, 11 Stunden). Bis 13 Stunden gilt die Grundruhe von 11 Stunden. -/
def ruheNachVerlaengertemDienst (dauerMin : Nat) : Nat :=
  if dauerMin ≤ 780 then 660 else 660 + max (dauerMin - 780) 660

-- Beispiele und Sätze

/-- Ohne zugelassenen verlängerten Dienst sind 13 Stunden die Grenze, nicht 13 Stunden und eine Minute. -/
example : tagesarbeitszeitEingehalten false false 780 = true := by decide
example : tagesarbeitszeitEingehalten false false 781 = false := by decide

/-- Ein zugelassener verlängerter Dienst darf 25 Stunden dauern, nicht 25 Stunden und eine Minute. -/
example : tagesarbeitszeitEingehalten true true 1500 = true := by decide
example : tagesarbeitszeitEingehalten true true 1501 = false := by decide

/-- Zugelassen, aber an einem Tag ohne verlängerten Dienst gilt weiter die Grenze von 13 Stunden. -/
example : tagesarbeitszeitEingehalten true false 840 = false := by decide

/-- Durchschnitt 48 Stunden über 17 Wochen: genau 48 960 Minuten ist zulässig, eine Minute mehr nicht. -/
example : durchschnittEingehalten (48 * 60 * 17) 17 48 = true := by decide
example : durchschnittEingehalten (48 * 60 * 17 + 1) 17 48 = false := by decide

/-- Die Ausnahme nach § 4 Abs 4b an den Grenzen des Zeitraums (Lesart). -/
example : ausnahmeStundenAm ⟨2021, 6, 30⟩ = none := by decide
example : ausnahmeStundenAm ⟨2021, 7, 1⟩ = some 55 := by decide
example : ausnahmeStundenAm ⟨2025, 6, 30⟩ = some 55 := by decide
example : ausnahmeStundenAm ⟨2025, 7, 1⟩ = some 52 := by decide
example : ausnahmeStundenAm ⟨2028, 6, 30⟩ = some 52 := by decide
example : ausnahmeStundenAm ⟨2028, 7, 1⟩ = none := by decide

/-- Am 28. 12. 2026 gilt die Ausnahme auf 52 Stunden, aber nur mit Vereinbarung; ohne bleibt es bei 48. -/
example : wochenDurchschnittGrenze ⟨2026, 12, 28⟩ true = some 52 := by decide
example : wochenDurchschnittGrenze ⟨2026, 12, 28⟩ false = some 48 := by decide
example : wochenDurchschnittGrenze ⟨2028, 7, 1⟩ true = some 48 := by decide
example : wochenDurchschnittGrenze ⟨2021, 6, 30⟩ true = none := by decide

/-- Höchstzahl: sechs verlängerte Dienste je Monat, acht mit Betriebsvereinbarung (Lesart: Monate als Eingabe). -/
example : verlaengerteDiensteZulaessig 6 1 false = true := by decide
example : verlaengerteDiensteZulaessig 7 1 false = false := by decide
example : verlaengerteDiensteZulaessig 8 1 true = true := by decide

/-- Pause nach § 6 Abs 1: genau sechs Stunden brauchen keine, 6 Stunden und eine Minute brauchen eine. -/
example : pauseNoetig 360 = false := by decide
example : pauseNoetig 361 = true := by decide

/-- Zwei Pausen nach § 6 Abs 2 erst über 25 Stunden. -/
example : zweiPausenNoetig 1500 = false := by decide
example : zweiPausenNoetig 1501 = true := by decide

/-- Ruhezeit: 659 Minuten sind zu wenig, 660 genug. -/
example : ruhezeitEingehalten 659 = false := by decide
example : ruhezeitEingehalten 660 = true := by decide

/-- Nach einem 25-Stunden-Dienst (Lesart) bleiben 23 Stunden Ruhe, nach 13 Stunden die Grundruhe. -/
example : ruheNachVerlaengertemDienst (25 * 60) = 1380 := by decide
example : ruheNachVerlaengertemDienst (13 * 60) = 660 := by decide

/-- Grenzen der Wochen und Dienste (ausgewiesen, Werte aus § 3 Abs 2 und § 4 Abs 4 Z 3). -/
example : wocheMaxMin false = 3600 := by decide
example : wocheMaxMin true = 4320 := by decide
example : durchrechnungMaxWochen false true = 17 := by decide
example : durchrechnungMaxWochen true true = 26 := by decide
example : durchrechnungMaxWochen true false = 17 := by decide

/-- Die Ausnahme nach § 4 Abs 4b ist nur 55 oder 52 Stunden, nie mehr (Satz über alle Daten). -/
theorem ausnahme_nur_55_oder_52 (stichtag : Datum) (h : Nat) (hd : ausnahmeStundenAm stichtag = some h) :
    h = 55 ∨ h = 52 := by
  unfold ausnahmeStundenAm at hd
  split at hd
  · left
    exact (Option.some.inj hd).symm
  · split at hd
    · right
      exact (Option.some.inj hd).symm
    · cases hd

end AustrianLawLean.KAAZG
