import AustrianLawLean.Grundlagen.Datum

/-!
# Krankenanstalten-Arbeitszeitgesetz: Tages- und Wochengrenzen, verlängerte Dienste (§§ 3, 4, 6, 7 KA-AZG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Krankenanstalten-Arbeitszeitgesetz (Gesetzesnummer `10009051`), Stand 28. Dezember 2026,
abgerufen am 28. Dezember 2026. Dokumentnummern: § 3 `NOR40165327` (seit 1. 1. 2015), § 4 `NOR40234838`
(seit 1. 7. 2021), § 6 `NOR12113185` (seit 1. 1. 1997), § 7 `NOR40165329` (seit 1. 1. 2015).
Frühere Fassungen der §§ 4 und 7 wichen ab (siehe „Geltungsbeginn“) und sind nicht modelliert: Die datierten Funktionen geben für
Zeiten davor `none`.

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
allgemein 14 Treffer. Die Rechtssätze betreffen fast alle die §§ 3, 4 und 12 (zitiert als KA-AZG 1997) und das
Verwaltungsstrafrecht: § 12 Abs 1 Z 1 ist ein Ungehorsamsdelikt nach § 5 Abs 1 VStG, und der Arbeitgeber hat ein
wirksames Kontrollsystem einzurichten (VwGH 17. 6. 2013, 2010/11/0079, ECLI:AT:VWGH:2013:2010110079.X13; 21. 8. 2014, 2010/11/0193,
ECLI:AT:VWGH:2014:2010110193.X05). Der jüngste (VwGH 12. 2. 2026, Ra 2025/11/0035, ECLI:AT:VWGH:2026:RA2025110035.L01) betrifft die
Stechuhr als Messung der Arbeitszeit.
Eine Aussage zu den Grenzen der heutigen §§ 3 und 4 ist darin nicht enthalten. Die Lesarten unten sind eigene
Lesarten, keine Rechtsprechung. Strafen nach § 12 sind nicht modelliert.

## Geltungsbeginn

Die modellierten Fassungen gelten: § 3 seit 1. 1. 2015, § 4 seit 1. 7. 2021 (§ 4 Abs 4b in der Fassung BGBl. I Nr. 168/2021, § 15 Abs 2o),
§ 6 seit 1. 1. 1997, § 7 seit 1. 1. 2015. Gelesene frühere Fassungen: Von 2015 bis 30. 6. 2021 erlaubte § 4 Abs 4b 60 Stunden (bis 2017)
und 55 Stunden; § 4 Abs 4a erlaubte Ärzten und Apothekern bis 31. 12. 2017 Dienste von 32 (49) Stunden und bis 31. 12. 2020 von
29 Stunden. § 7 Abs 3 in der Fassung 1997 bis 2014 verteilte die zusätzliche Ruhe auf 17 Kalenderwochen. Die Höchstzahl von sechs
verlängerten Diensten gilt ab 1. 1. 2004 (vorher zehn, dann acht). Deshalb geben `tagesarbeitszeitEingehalten` vor dem 1. 1. 2021,
`ruheNachVerlaengertemDienst` vor dem 1. 1. 2015, `verlaengerteDiensteZulaessig` vor dem 1. 1. 2004 und `wochenDurchschnittGrenze`
vor dem 1. 7. 2021 `none`.

## Nicht modelliert

* § 3 Abs 4 (Durchrechnungszeitraum bis 26 Wochen; Z 2: bis 52 Wochen für § 4 Abs 4 Z 2 bei Ärzten und Apothekern aus objektiven
  Gründen): nur die 26 Wochen sind modelliert.
* § 3 Abs 4a (gerechtfertigte Abwesenheitszeiten im Durchrechnungszeitraum): Rechenregel, aber mit Wahl der Bezugsgröße (Diensteinteilung oder tatsächliche Zeiten), keine Eingabe dafür.
* § 4 Abs 1 bis 1c (verlängerte Dienste mit Betriebsvereinbarung und Schutzregeln, Benachteiligungsverbot): Verfahren und Wertung.
* § 4 Abs 4a (ausgelaufene Ausnahmen für Ärzte und Apotheker bis 31. 12. 2020).
* § 4 Abs 5 letzter Satz (eine durchgehende Arbeitszeit von mehr als 32 Stunden zählt als zwei verlängerte Dienste): Die Eingabe
  `anzahl` muss das schon berücksichtigen.
* § 4 Abs 6 (abweichender Wochenzeitraum durch Betriebsvereinbarung).
* § 8 Abs 1 (außergewöhnliche und unvorhersehbare Fälle: §§ 3, 4, 6, 7 gelten nicht), Abs 2 (bestimmte Tätigkeiten im Bereich der
  Landesverteidigung), Abs 3 bis 5 (Ausnahmen durch Betriebsvereinbarung, Anzeige, Verbot durch das Arbeitsinspektorat): Die Werte
  25 Stunden, 72 Wochenstunden und die Zahl der verlängerten Dienste gelten nur ohne diese Ausnahmen.
* § 1 Abs 2, 3 und 4 (Berufsgruppen, leitende Dienstnehmer, Jugendliche nach dem KJBG): Die Modelle gelten nur für
  Dienstnehmer/innen im Geltungsbereich des § 1 Abs 1; das ist nicht eingegeben.
* § 1 Abs 1 Z 11 und § 2 (Begriffe): die Eingaben in Minuten sind Arbeitszeit ohne Pausen.
* § 5 (Überstunden, Zuschlag), § 7 Abs 2 (Verlängerung der Ruhezeit um vier Stunden innerhalb von zehn Kalendertagen): Die Frist wird
  nicht gerechnet. § 7 Abs 3 ist nur als Lesart modelliert (`ruheNachVerlaengertemDienst`).
* § 5a bis 5d (Nachtdienstnehmer mit eigener Begriffsbestimmung, Untersuchungen, Versetzung, Information).
* § 6 Abs 3 (Verlängerung bei fehlender Pause); Abs 2 ist nur als Schwelle modelliert (`zweiPausenNoetig`).
* § 7a (wöchentliche Ruhe und Feiertagsruhe nach dem ARG).
* § 11 (Aufzeichnung), § 11b (Zustimmung und Widerruf), § 12 (Strafen), § 13 bis § 15 (Günstigkeit, Verweisungen, Inkrafttreten).

## Befunde

* **Die Tagesgrenze von 13 Stunden gilt nur, solange kein verlängerter Dienst vorliegt (`tagesarbeitszeitEingehalten`):**
  Ist ein verlängerter Dienst zugelassen und ist dieser Tag einer, darf er 25 Stunden dauern (ohne Ausnahme nach § 8 Abs 3);
  sonst bleibt es bei 13 Stunden.
* **Die Ausnahme nach § 4 Abs 4b verlängert die Wochengrenze nur mit zwei Bedingungen (`wochenDurchschnittGrenze`):**
  Betriebsvereinbarung oder Einvernehmen, und die schriftliche Zustimmung der einzelnen Person (§ 4 Abs 4b, letzter Satz).
  Das Modell nimmt beides zusammen als eine Eingabe (`vereinbart`), nie als erfüllt an.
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
    dieser Tag ein verlängerter Dienst ist. Beides sind Eingaben. Vor dem 1. 1. 2021 `none` (§ 4 Abs 4a erlaubte längere Dienste). -/
def tagesarbeitszeitEingehalten (stichtag : Datum) (zugelassen istVerlaengert : Bool) (minuten : Nat) : Option Bool :=
  if Datum.le ⟨2021, 1, 1⟩ stichtag then
    some (if zugelassen && istVerlaengert then decide (minuten ≤ verlaengerterDienstMaxMin)
      else decide (minuten ≤ tagesgrenzeMin))
  else none

/-- Durchschnitt über einen Durchrechnungszeitraum (§ 3 Abs 2 Z 1, § 4 Abs 4 Z 2): die Summe der Arbeitszeit
    ist höchstens `grenzeStunden` mal 60 mal die Anzahl der Wochen. Kreuzmultiplikation, ohne Division. -/
def durchschnittEingehalten (summeMin wochen grenzeStunden : Nat) : Bool :=
  summeMin ≤ grenzeStunden * 60 * wochen

/-- Die Wochengrenze in einzelnen Wochen (§ 3 Abs 2 Z 2: 60 Stunden; § 4 Abs 4 Z 3: 72 Stunden bei verlängerten Diensten). -/
def wocheMaxMin (verlaengert : Bool) : Nat := if verlaengert then 4320 else 3600

/-- Durchrechnungszeitraum in Wochen: 17 nach § 3 Abs 2; für verlängerte Dienste (§ 4 Abs 1, 4, 5) bis 26 mit Betriebsvereinbarung
    (§ 3 Abs 4 Z 1) oder, bei Gebietskörperschaften, im Einvernehmen mit der Personalvertretung (Abs 5). Die 52 Wochen des § 3
    Abs 4 Z 2 sind nicht modelliert. -/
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

/-- Lesart (siehe Kopf): `anzahl ≤ Höchstzahl × monate`, die Monate sind eine Eingabe. Vor dem 1. 1. 2004 `none`. -/
def verlaengerteDiensteZulaessig (stichtag : Datum) (anzahl monate : Nat) (bisAcht : Bool) : Option Bool :=
  if Datum.le ⟨2004, 1, 1⟩ stichtag then
    some (decide (anzahl ≤ hoechstzahlVerlaengerterDienste bisAcht * monate))
  else none

/-- Ruhepause nach § 6 Abs 1: über sechs Stunden (360 Minuten) Arbeitszeit ist eine Pause nötig. -/
def pauseNoetig (minuten : Nat) : Bool := 360 < minuten

/-- Zwei Ruhepausen nach § 6 Abs 2: über 25 Stunden (1500 Minuten) verlängerter Dienst. -/
def zweiPausenNoetig (minuten : Nat) : Bool := 1500 < minuten

/-- Tägliche Ruhezeit nach § 7 Abs 1 nach einer Tagesarbeitszeit ohne verlängerten Dienst: mindestens elf Stunden (660 Minuten). -/
def ruhezeitEingehalten (ruheMin : Nat) : Bool := 660 ≤ ruheMin

/-- Ruhezeit nach einem verlängerten Dienst (§ 7 Abs 3, Lesart): die folgende Ruhezeit wird um das Ausmaß verlängert,
    um das der Dienst 13 Stunden überstiegen hat, „mindestens jedoch um elf Stunden“. Das Modell rechnet
    Ruhe = 11 Stunden + max(Dauer − 13 Stunden, 11 Stunden). Bis 13 Stunden gilt die Grundruhe von 11 Stunden. Vor dem 1. 1. 2015 `none` (andere Fassung). -/
def ruheNachVerlaengertemDienst (stichtag : Datum) (dauerMin : Nat) : Option Nat :=
  if Datum.le ⟨2015, 1, 1⟩ stichtag then
    some (if dauerMin ≤ 780 then 660 else 660 + max (dauerMin - 780) 660)
  else none

-- Beispiele und Sätze

/-- Ohne zugelassenen verlängerten Dienst sind 13 Stunden die Grenze, nicht 13 Stunden und eine Minute. -/
example : tagesarbeitszeitEingehalten ⟨2027, 1, 1⟩ false false 780 = some true := by decide
example : tagesarbeitszeitEingehalten ⟨2027, 1, 1⟩ false false 781 = some false := by decide

/-- Ein zugelassener verlängerter Dienst darf 25 Stunden dauern, nicht 25 Stunden und eine Minute. -/
example : tagesarbeitszeitEingehalten ⟨2027, 1, 1⟩ true true 1500 = some true := by decide
example : tagesarbeitszeitEingehalten ⟨2027, 1, 1⟩ true true 1501 = some false := by decide

/-- Zugelassen, aber an einem Tag ohne verlängerten Dienst gilt weiter die Grenze von 13 Stunden. -/
example : tagesarbeitszeitEingehalten ⟨2027, 1, 1⟩ true false 840 = some false := by decide

/-- Vor dem 1. 1. 2021 keine Aussage, ab diesem Tag schon. -/
example : tagesarbeitszeitEingehalten ⟨2020, 12, 31⟩ true true 1740 = none := by decide
example : tagesarbeitszeitEingehalten ⟨2021, 1, 1⟩ true true 1740 = some false := by decide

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
example : verlaengerteDiensteZulaessig ⟨2027, 1, 1⟩ 6 1 false = some true := by decide
example : verlaengerteDiensteZulaessig ⟨2027, 1, 1⟩ 7 1 false = some false := by decide
example : verlaengerteDiensteZulaessig ⟨2027, 1, 1⟩ 8 1 true = some true := by decide
example : verlaengerteDiensteZulaessig ⟨2003, 12, 31⟩ 8 1 false = none := by decide
example : verlaengerteDiensteZulaessig ⟨2004, 1, 1⟩ 8 1 false = some false := by decide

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
example : ruheNachVerlaengertemDienst ⟨2027, 1, 1⟩ (25 * 60) = some 1380 := by decide
example : ruheNachVerlaengertemDienst ⟨2027, 1, 1⟩ (13 * 60) = some 660 := by decide
/-- Eine Minute über 13 Stunden: die Ruhe steigt gleich um die Mindestverlängerung von elf Stunden. -/
example : ruheNachVerlaengertemDienst ⟨2015, 1, 1⟩ 781 = some 1320 := by decide
example : ruheNachVerlaengertemDienst ⟨2014, 12, 31⟩ 781 = none := by decide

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
