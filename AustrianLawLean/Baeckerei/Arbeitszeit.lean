import AustrianLawLean.Grundlagen.Datum

/-!
# Bäckereiarbeiter/innengesetz 1996: Arbeitszeit, Überstunden, Nacht, Wochenendruhe (§§ 2, 3, 5, 7, 8a, 8b, 9 BäckAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bäckereiarbeiter/innengesetz 1996 (Gesetzesnummer `10009018`), Stand 29. Dezember 2026, abgerufen am
28. Dezember 2026. Dokumentnummern: § 2 `NOR12112070`, § 3 `NOR12112071`, § 5 `NOR12112073` (seit 1. 7. 1996),
§ 7 `NOR40044455` (seit 1. 7. 2003; die Vorfassung 1996 bis 2003 ist nicht gelesen, das Modell gilt nur für Sachverhalte
ab dem 1. 7. 2003), § 8a `NOR40034244` (seit 1. 8. 2002), § 8b `NOR40034245` (seit 1. 8. 2002), § 9 `NOR12112077` (seit 1. 7. 1996).

Zeiten sind Minuten: ganz ab Mitternacht (`minuteAmTag`, 0 bis 1439) oder ab Montag 0:00 (Wochenminuten).

Zitate (Wortlaut der Fassung):
* **§ 2 Abs 1:** „Die Tagesarbeitszeit darf acht Stunden, die Wochenarbeitszeit 40 Stunden nicht überschreiten, soweit im folgenden nicht anderes bestimmt wird.“
* **§ 3 Abs 1:** „Die Tagesarbeitszeit darf zehn Stunden, die Wochenarbeitszeit 1. innerhalb eines Durchrechnungszeitraumes von vier Monaten im Durchschnitt 48 Stunden und 2. in den einzelnen Wochen des Durchrechnungszeitraumes 50 Stunden nicht überschreiten.“
* **§ 5:** „Die Arbeit von 20 Uhr bis 6 Uhr ist mit einem Nachtarbeitszuschlag zu entlohnen.“
* **§ 8a Abs 1:** „Als Nacht im Sinne dieses Bundesgesetzes gilt die Zeit zwischen 22.00 Uhr und 05.00 Uhr.“
* **§ 8b Abs 2 Z 1:** „als Nacht gilt die Zeit zwischen 22.00 Uhr und 06.00 Uhr“
* **§ 9 Abs 1:** „eine ununterbrochene Ruhezeit von 36 Stunden, in die der Sonntag zu fallen hat (Wochenendruhe)“
* **§ 9 Abs 2:** „Die Wochenendruhe hat für alle Arbeitnehmer/innen spätestens Samstag um 13 Uhr … zu beginnen und darf frühestens am Sonntag um 20 Uhr enden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS (28. 12. 2026, „Bäckereiarbeiter/innengesetz“): kein Rechtssatz zu diesem Gesetz (Vwgh, Lvwg, Vfgh).
Die Lesarten unten sind eigene Lesarten, keine Rechtsprechung.

## Geltungsbeginn

Die §§ 2, 3, 5 und 9 gelten seit 1. 7. 1996 in dieser Fassung (keine Vorfassung im RIS-Verzeichnis). § 8a und § 8b
seit 1. 8. 2002, § 7 seit 1. 7. 2003 (Vorfassung 1996 bis 2003 nicht gelesen). Übergangsrecht ist nicht gesondert
angewandt; die Lehrlingsregel des § 8 und der Kollektivvertrag bleiben außerhalb des Modells. Sachverhalte vor dem 1. 7. 2003
erhalten von `ruhezeitAm` den Wert `none`; für Nachtregeln vor dem 1. 8. 2002 gibt das Modell keine Aussage.

## Nicht modelliert

* § 1 (Geltungsbereich: Gastgewerbe, Konditoren, Haushalte, Jugendliche): Abgrenzung nach Betriebsart, eine Wertung der
  Betriebsart, nicht als Rechenregel modelliert.
* § 2 Abs 2 bis 5 (Kollektivvertrag: andere Verteilung, Durchrechnung auf 43 Stunden, Schichtplan, Schichtwechsel bis 12 Stunden):
  Die Schichtwechsel-Regel legt nicht fest, wie lange der Wechsel dauern darf; das Modell führt nur die Tagesgrenze mit oder ohne
  Kollektivvertrag. Die Durchrechnung nach Abs 3 und 4 steht unter einem Kollektivvertrag, dessen Inhalt nicht eingegeben ist.
* § 3 Abs 1 Satz 1 („bei Vorliegen eines erhöhten Arbeitsbedarfes“) ist als Voraussetzung nicht geprüft: die Überstundengrenzen
  gelten nur, wenn sie eingegeben werden. § 3 Abs 2 (Überschreitung für unaufschiebbare Arbeiten bei unvorhergesehenen Gründen,
  Betriebsstörung oder Verderb) und Abs 3 (Anzeige an das Arbeitsinspektorat) sind nicht modelliert und erlauben mehr als
  § 3 Abs 1. Für Jugendliche gilt § 3 nicht (§ 1 Abs 4).
* § 4 (Überstundenzuschlag mindestens 50 vH) und § 5 (Höhe des Zuschlags je Minute): Der Lohn je Stunde ist nicht im Modell;
  nur der Prozentsatz nach § 5 ist modelliert.
* § 8 (Lehrlinge ab 4 Uhr, Untersuchung): Lehrlingsrecht, nicht Gegenstand dieses Moduls.
* § 8a Abs 2 bis 5 (Nachtarbeitnehmer nach Kollektivvertrag, Nachtschwerarbeiter, zusätzliche Ruhezeiten): der Kollektivvertrag
  kann Abweichendes vorsehen; die Bezugsgrößen (Durchrechnung 26 Wochen, Überschreitung der acht Stunden) sind keine festen Zahlen.
  Nur die Nachtdefinition und die Schwelle (regelmäßig oder mindestens 48 Nächte im Kalenderjahr, mit mindestens drei Stunden
  Arbeit während der Nacht) sind modelliert; die Zahl der Nächte ist eine Eingabe. § 8b Abs 2 Z 2 (30 Nächte für Untersuchungen)
  ist nicht modelliert.
* § 8b Abs 1 (Untersuchungsansprüche in Abständen) und § 8c, § 8d (Versetzung, Information): Verfahren und Wertung.
* § 9 Abs 2 und 3 (Abschluss-Arbeiten bis 15 Uhr; mehrschichtige Arbeitsweise): Die Überschneidung beider Regeln ist
  nicht geregelt; das Modell gibt dafür `none`. Die Eingabe „Abschlussarbeit“ ist eine Tatsache für jede Person.
* § 10 bis § 12 (Wochenruhe, Schichtarbeit, Ersatzruhe): § 10 Wochenruhe statt Wochenendruhe und § 11 Abs 2 (Kürzung auf
  24 Stunden im Durchrechnungszeitraum von vier Wochen) sind nicht modelliert; § 12 Ersatzruhe ist eine Zuordnungsregel.
* § 14 (Feiertagsruhe von 24 Stunden, Abs 7: fällt der Feiertag auf einen Sonntag, gelten §§ 9 bis 13), § 14a
  (Urlaubsantritt): nicht modelliert.
* § 15 (religiöse Freizeit), § 16 (Entgelt für Feiertage und Ersatzruhe): Anspruch und Entgelt, keine Rechenregel des Modells.
* § 17 (Ausnahmen von der Wochenend- und Feiertagsruhe, Abs 2: höchstens fünfmal im Kalenderjahr an Wochenenden und zweimal
  an Feiertagen; Abs 3: Landeshauptleute): Die Ausnahmen sind Tatsachen mit Zähler und Verordnung. Das Modell prüft die Ruhe
  ohne sie: wer nach § 17 arbeitet, verletzt die Ruhe nicht, deshalb gibt die Funktion dann nichts Gültiges. Nicht modelliert.
* § 18 (Aushang), § 19 (Aufzeichnung): Verfahren, nicht modelliert.
* § 20 (Strafen: 20 bis 1 090 Euro, im Wiederholungsfall 145 bis 2 180 Euro), § 21 bis § 23 (Verweisungen, Übergangs- und
  Inkrafttretensregeln): außerhalb dieses Moduls; das Inkrafttreten der §§ 7 (1. 7. 2003) und 8a, 8b (1. 8. 2002) ist im
  Kopf berücksichtigt. § 22a (Normen der kollektiven Rechtsgestaltung bis 2002) betrifft nur Übergangsrecht.

## Befunde

* **Zwei Nächte im selben Gesetz (`nachtNach8a`, `nachtNach8b`):** Nach § 8a Abs 1 ist die Nacht von 22 bis 5 Uhr, für die
  Untersuchungsansprüche des § 8b Abs 2 Z 1 von 22 bis 6 Uhr. Der Nachtzuschlag des § 5 geht bis 6 Uhr. Eine Arbeit um 5.30 Uhr
  ist also zuschlagspflichtig, aber nur nach § 8b eine Nachtarbeit.
* **Der Überstunden-Tag ist höchstens zehn Stunden, auch mit Kollektivvertrag (`tagesmaxMitUeberstundenMin`):** Ohne Kollektivvertrag
  sind 8 Stunden und zwei Überstunden, also 10 Stunden. Mit einem Kollektivvertrag auf 9 Stunden wären 11 Stunden möglich, aber
  § 3 Abs 1 setzt die Grenze auf zehn Stunden herab. Das Modell nimmt den kleineren Wert. Das gilt für Überstunden nach
  § 3 Abs 1 (bei erhöhtem Arbeitsbedarf, Voraussetzung nicht geprüft); § 3 Abs 2 erlaubt darüber hinaus mehr.
* **Die Nachtzuschläge sind je Minute, und die Stufe wechselt um 4 Uhr (`nachtzuschlagProzent`):** 75 vH von 20 bis 4 Uhr,
  50 vH von 4 bis 6 Uhr. Eine Lesart: der Zuschlag gilt für jede Minute in diesem Zeitraum.
* **Wochenendruhe hat einen spätesten Beginn und ein frühestes Ende (`wochenendruheEingehalten`):** Die Ruhe muss mindestens
  36 Stunden dauern, spätestens am Samstag um 13 Uhr beginnen (15 Uhr bei Abschlussarbeiten, 18 Uhr im Schichtbetrieb) und nicht
  vor Sonntag 20 Uhr enden (Sonntag 18 Uhr im Schichtbetrieb, Sonntag 12 Uhr mit Betriebsvereinbarung oder schriftlicher
  Vereinbarung nur dort). Sie deckt damit den Sonntag ab. Ist Abschlussarbeit und Schichtbetrieb zugleich eingegeben, gibt
  das Modell `none`: der Text sagt nicht, welche Grenze dann gilt.
-/
-- Modultabelle: §§ 2, 3, 5, 7, 8a, 8b, 9 BäckAG | `nachtNach8a`, `nachtNach8b`, `wochenendruheEingehalten`, `wochenende_frueh_nach_sonntag`

namespace AustrianLawLean.Baeckerei

open AustrianLawLean.Grundlagen

/-- Tagesgrenze nach § 2 Abs 1 (8 Stunden). Mit Kollektivvertrag auf neun Stunden nach § 2 Abs 2 und 3 (`kvNeunStunden`). -/
def tagesgrenzeMin (kvNeunStunden : Bool) : Nat := if kvNeunStunden then 540 else 480

/-- Tagesarbeitszeit mit Überstunden nach § 3 Abs 1 (erhöhter Arbeitsbedarf, nicht geprüft): die Grenze plus zwei Stunden,
    höchstens zehn Stunden (§ 3 Abs 1 Satz 1 und 2). -/
def tagesmaxMitUeberstundenMin (kvNeunStunden : Bool) : Nat :=
  min (tagesgrenzeMin kvNeunStunden + 120) 600

/-- Die Wochenarbeitszeit in einzelnen Wochen mit Überstunden: höchstens 50 Stunden (§ 3 Abs 1 Z 2). -/
def wocheUeberstundenMaxMin : Nat := 3000

/-- Überstunden je Woche: höchstens zehn (§ 3 Abs 1 Satz 2). -/
def ueberstundenWocheEingehalten (ueberMin : Nat) : Bool := ueberMin ≤ 600

/-- Durchschnitt über den Durchrechnungszeitraum (§ 3 Abs 1 Z 1: vier Monate, 48 Stunden). Die Anzahl der Wochen ist eine Eingabe
    (Lesart: vier Monate, nach dem Kalender gezählt). Kreuzmultiplikation, ohne Division. -/
def durchschnittEingehalten (summeMin wochen : Nat) : Bool :=
  summeMin ≤ 48 * 60 * wochen

/-- Nachtzuschlag in Prozent des Normallohns für eine Minute des Tages (§ 5): 75 von 20 bis 4 Uhr, 50 von 4 bis 6 Uhr. -/
def nachtzuschlagProzent (minuteAmTag : Nat) : Nat :=
  if 1200 ≤ minuteAmTag ∨ minuteAmTag < 240 then 75
  else if 240 ≤ minuteAmTag ∧ minuteAmTag < 360 then 50
  else 0

/-- Nacht nach § 8a Abs 1: 22 bis 5 Uhr. -/
def nachtNach8a (minuteAmTag : Nat) : Bool := 1320 ≤ minuteAmTag ∨ minuteAmTag < 300

/-- Nacht nach § 8b Abs 2 Z 1 (nur für die Untersuchungsansprüche): 22 bis 6 Uhr. -/
def nachtNach8b (minuteAmTag : Nat) : Bool := 1320 ≤ minuteAmTag ∨ minuteAmTag < 360

/-- Nachtarbeitnehmer/in nach § 8a Abs 2 (ohne abweichenden Kollektivvertrag): `regelmaessig` oder `naechte`, die Anzahl der
    Nächte im Kalenderjahr mit mindestens drei Stunden Arbeit während der Nacht (Eingaben), mindestens 48. -/
def istNachtarbeitnehmer (regelmaessig : Bool) (naechte : Nat) : Bool := regelmaessig || 48 ≤ naechte

/-- Tägliche Ruhezeit nach § 7: mindestens elf Stunden (660 Minuten). -/
def ruhezeitEingehalten (ruheMin : Nat) : Bool := 660 ≤ ruheMin

/-- Die Ruhezeit des § 7 nach dem Datum `d` (Fassung seit dem 1. 7. 2003); `none` vor diesem Tag. -/
def ruhezeitAm (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2003, 7, 1⟩ stichtag then some 660 else none

/-- Wochenminute: Montag 0:00 ist 0, Samstag 0:00 ist 5 · 1440, Sonntag 0:00 ist 6 · 1440. -/
def samstagUm (stunde minute : Nat) : Nat := 5 * 1440 + stunde * 60 + minute

/-- Wochenminute eines Sonntags (Lage in der Woche, § 9 Abs 1). -/
def sonntagUm (stunde minute : Nat) : Nat := 6 * 1440 + stunde * 60 + minute

/-- Spätester Beginn der Wochenendruhe (§ 9 Abs 2 Satz 1: Samstag 13 Uhr; Abschlussarbeiten Samstag 15 Uhr; mehrschichtig
    nach Abs 3: Samstag 18 Uhr). -/
def spaetesterBeginn (abschluss mehrschichtig : Bool) : Nat :=
  if mehrschichtig then samstagUm 18 0 else if abschluss then samstagUm 15 0 else samstagUm 13 0

/-- Frühestes Ende der Wochenendruhe (§ 9 Abs 2 Satz 2: Sonntag 20 Uhr; mehrschichtig nach Abs 3: Sonntag 18 Uhr, mit
    Betriebsvereinbarung oder schriftlicher Vereinbarung Sonntag 12 Uhr). -/
def fruehestesEnde (mehrschichtig bvZwoelf : Bool) : Nat :=
  if mehrschichtig then (if bvZwoelf then sonntagUm 12 0 else sonntagUm 18 0) else sonntagUm 20 0

/-- Wochenendruhe nach § 9: beginnt nicht später als der spätester Beginn, endet nicht früher als das früheste Ende,
    und dauert mindestens 36 Stunden (2160 Minuten). `none`, wenn Abschlussarbeit und Schichtbetrieb zugleich gelten
    (der Text regelt das nicht). -/
def wochenendruheEingehalten (beginn ende : Nat) (abschluss mehrschichtig bvZwoelf : Bool) : Option Bool :=
  if abschluss && mehrschichtig then none
  else some (decide (beginn ≤ spaetesterBeginn abschluss mehrschichtig)
    && decide (fruehestesEnde mehrschichtig bvZwoelf ≤ ende) && decide (2160 ≤ ende - beginn))

-- Beispiele und Sätze

/-- Acht Stunden sind die Tagesgrenze ohne Kollektivvertrag, neun mit ihm. -/
example : tagesgrenzeMin false = 480 := by decide
example : tagesgrenzeMin true = 540 := by decide

/-- Die Überstundengrenze am Tag liegt ohne Kollektivvertrag bei zehn Stunden, mit Kollektivvertrag auch (Befund: nicht elf). -/
example : tagesmaxMitUeberstundenMin false = 600 := by decide
example : tagesmaxMitUeberstundenMin true = 600 := by decide

/-- Zehn Überstunden in der Woche sind zulässig, elf nicht (in Minuten: 600 und 601). -/
example : ueberstundenWocheEingehalten 600 = true := by decide
example : ueberstundenWocheEingehalten 601 = false := by decide

/-- Der Vier-Monats-Durchschnitt: bei 17 Wochen sind 48 · 60 · 17 Minuten zulässig, eine Minute mehr nicht. -/
example : durchschnittEingehalten (48 * 60 * 17) 17 = true := by decide
example : durchschnittEingehalten (48 * 60 * 17 + 1) 17 = false := by decide

/-- Nachtzuschlag an den Grenzen: 19.59 Uhr ohne, 20.00 Uhr mit 75 vH, 3.59 Uhr noch 75, 4.00 Uhr 50, 5.59 Uhr noch 50, 6.00 Uhr 0. -/
example : nachtzuschlagProzent 1199 = 0 := by decide
example : nachtzuschlagProzent 1200 = 75 := by decide
example : nachtzuschlagProzent 239 = 75 := by decide
example : nachtzuschlagProzent 240 = 50 := by decide
example : nachtzuschlagProzent 359 = 50 := by decide
example : nachtzuschlagProzent 360 = 0 := by decide

/-- Der Nachtbegriff ist nicht einheitlich: um 5.30 Uhr ist es nach § 8a keine Nacht, nach § 8b schon. -/
example : nachtNach8a 330 = false := by decide
example : nachtNach8b 330 = true := by decide
example : nachtzuschlagProzent 330 = 50 := by decide

/-- Nachtarbeitnehmer: regelmäßig, oder mindestens 48 Nächte im Jahr. -/
example : istNachtarbeitnehmer false 47 = false := by decide
example : istNachtarbeitnehmer false 48 = true := by decide
example : istNachtarbeitnehmer true 0 = true := by decide

/-- Ruhezeit: 659 Minuten sind zu wenig, 660 genug. -/
example : ruhezeitEingehalten 659 = false := by decide
example : ruhezeitEingehalten 660 = true := by decide

/-- Die Ruhezeit des § 7 gilt ab dem 1. 7. 2003; davor sagt das Modell nichts. -/
example : ruhezeitAm ⟨2003, 6, 30⟩ = none := by decide
example : ruhezeitAm ⟨2003, 7, 1⟩ = some 660 := by decide

/-- Wochenendruhe (Normalbetrieb): von Samstag 13 Uhr bis Sonntag 20 Uhr sind 31 Stunden, zu wenig; bis Montag 1 Uhr sind
    36 Stunden, genug. Eine Minute später beginnen reicht nicht. -/
example : wochenendruheEingehalten (samstagUm 13 0) (sonntagUm 20 0) false false false = some false := by decide
example : wochenendruheEingehalten (samstagUm 13 0) (7 * 1440 + 60) false false false = some true := by decide
example : wochenendruheEingehalten (samstagUm 13 1) (7 * 1440 + 60) false false false = some false := by decide
example : wochenendruheEingehalten (samstagUm 14 0) (7 * 1440 + 60) false false false = some false := by decide

/-- Abschlussarbeiten bis Samstag 15 Uhr: Beginn 14 Uhr ist mit Abschlussarbeit zulässig, ohne sie nicht. -/
example : wochenendruheEingehalten (samstagUm 14 0) (7 * 1440 + 120) true false false = some true := by decide
example : wochenendruheEingehalten (samstagUm 14 0) (7 * 1440 + 120) false false false = some false := by decide

/-- Schichtbetrieb: Beginn bis Samstag 18 Uhr, Ende ab Sonntag 18 Uhr; mit Betriebsvereinbarung ab Sonntag 12 Uhr. -/
example : wochenendruheEingehalten (samstagUm 18 0) (7 * 1440 + 18 * 60) false true false = some true := by decide
example : wochenendruheEingehalten (samstagUm 0 0) (sonntagUm 12 0) false true true = some true := by decide
example : wochenendruheEingehalten (samstagUm 0 0) (sonntagUm 12 0) false true false = some false := by decide

/-- Abschlussarbeit und Schichtbetrieb zugleich: der Text regelt das nicht, also `none`. -/
example : wochenendruheEingehalten (samstagUm 14 0) (7 * 1440 + 120) true true false = none := by decide

/-- Ohne Schichtbetrieb endet eine zulässige Wochenendruhe nie vor Sonntag 20 Uhr (§ 9 Abs 2 Satz 2). -/
theorem wochenende_frueh_nach_sonntag (beginn ende : Nat)
    (h : wochenendruheEingehalten beginn ende false false false = some true) : sonntagUm 20 0 ≤ ende := by
  simp [wochenendruheEingehalten, fruehestesEnde, spaetesterBeginn, sonntagUm, samstagUm] at h ⊢
  omega

end AustrianLawLean.Baeckerei
