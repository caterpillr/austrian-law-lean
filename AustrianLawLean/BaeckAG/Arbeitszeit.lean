import AustrianLawLean.Grundlagen.Datum

/-!
# Bäckereiarbeiter/innengesetz 1996: Arbeitszeit, Überstunden, Nacht, Wochenendruhe (§§ 2, 3, 5, 7, 8a, 8b, 9 BäckAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bäckereiarbeiter/innengesetz 1996 (Gesetzesnummer `10009018`), Stand 28. Dezember 2026, abgerufen am
28. Dezember 2026. Dokumentnummern: § 2 `NOR12112070`, § 3 `NOR12112071`, § 5 `NOR12112073` (seit 1. 7. 1996),
§ 7 `NOR40044455` (seit 1. 7. 2003), § 8a `NOR40034244` (seit 1. 8. 2002), § 8b `NOR40034245` (seit 1. 8. 2002), § 9 `NOR12112077` (seit 1. 7. 1996).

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

Abfrage im RIS (28. 12. 2026, ‚Bäckereiarbeiter/innengesetz‘): kein Rechtssatz zu diesem Gesetz (Vwgh, Lvwg, Vfgh).
Die Lesarten unten sind eigene Lesarten, keine Rechtsprechung.

## Geltungsbeginn

Die §§ 2, 3, 5 und 9 gelten seit 1. 7. 1996 in dieser Fassung (keine Vorfassung im RIS-Verzeichnis). § 8a und § 8b seit 1. 8. 2002:
`nachtNach8a`, `nachtNach8b` und `istNachtarbeitnehmer` haben keinen Stichtag und gelten nur für Sachverhalte ab diesem Tag. § 7 seit
1. 7. 2003 (in der Fassung 1996 bis 2003 war Abs 1 gleich, die Abs 2 und 3 verlangten für manche Arbeitnehmerinnen eine Ruhe, die
20 bis 5 Uhr einschließt); `ruhezeitAm` gibt davor `none`. Für Jugendliche gelten § 2 Abs 5 und die §§ 3, 7 und 9 nicht (§ 1 Abs 4);
die Modelle setzen Erwachsene voraus.

## Nicht modelliert

* § 1 (Geltungsbereich: Gastgewerbe, Konditoren, Haushalte, Jugendliche): Abgrenzung nach Betriebsart, nicht als Rechenregel modelliert.
* § 2 Abs 1 (Wochenarbeitszeit von 40 Stunden), Abs 2 bis 4 (Verteilung und Durchrechnung bis 43 Stunden durch Kollektivvertrag,
  Schichtplan) und Abs 5 Satz 2 (bis zwölf Stunden aus Anlass des Schichtwechsels): nur die Tagesgrenze von acht oder neun Stunden
  ist modelliert.
* § 3 Abs 1: Die Funktionen prüfen nicht, ob ein erhöhter Arbeitsbedarf vorliegt. § 3 Abs 2 (Überschreitung für unaufschiebbare
  Arbeiten) und Abs 3 (Anzeige) erlauben mehr als Abs 1 und sind nicht modelliert.
* § 4 (Überstundenzuschlag) und die Höhe des Lohns: nur der Prozentsatz nach § 5 ist modelliert.
* § 6 (Ruhepause von einer halben Stunde, davon eine Viertelstunde Arbeitszeit).
* § 8 (Lehrlinge), § 8a Abs 3 bis 5, § 8b Abs 1 und Abs 2 Z 2, § 8c, § 8d.
* § 10 bis § 12 (Wochenruhe, Schichtarbeit, Ersatzruhe), § 13 (Sonntagszuschlag von 100 vH), § 14 und § 14a (Feiertagsruhe),
  § 15 und § 16.
* § 17 (Ausnahmen von der Wochenend- und Feiertagsruhe): Die Funktion zur Wochenendruhe prüft nicht, ob eine Ausnahme greift; ein
  `false` heißt nur, dass § 9 ohne Ausnahme nicht eingehalten ist.
* § 18, § 19 (Aushang, Aufzeichnung), § 20 (Strafen), § 21 bis § 23.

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
  Vereinbarung nur dort). Sie deckt damit den Sonntag ab. Ist Abschlussarbeit und Schichtbetrieb zugleich eingegeben, sagt der
  Text nicht, welche Regel gilt: Das Modell rechnet beide und gibt `none` nur, wenn sie verschieden ausgehen.
-/
-- Modultabelle: §§ 2, 3, 5, 7, 8a, 8b, 9 BäckAG | `nachtNach8a`, `nachtNach8b`, `wochenendruheEingehalten`, `wochenende_frueh_nach_sonntag`

namespace AustrianLawLean.BaeckAG

open AustrianLawLean.Grundlagen

/-- Normale Tagesgrenze nach § 2 Abs 1 (8 Stunden). Neun Stunden (`neunStunden`) durch Kollektivvertrag nach § 2 Abs 2 oder 3, oder kraft
    Gesetzes bei mehrschichtiger Arbeitsweise (Abs 5; nicht für Jugendliche). Die bis zu zwölf Stunden aus Anlass des
    Schichtwechsels (Abs 5 Satz 2) und die Ausnahmen des § 3 Abs 2 sind nicht modelliert. -/
def tagesgrenzeMin (neunStunden : Bool) : Nat := if neunStunden then 540 else 480

/-- Tagesarbeitszeit mit Überstunden nach § 3 Abs 1 (erhöhter Arbeitsbedarf, nicht geprüft): die Grenze plus zwei Stunden,
    höchstens zehn Stunden (§ 3 Abs 1 Satz 1 und 2). -/
def tagesmaxMitUeberstundenMin (neunStunden : Bool) : Nat :=
  min (tagesgrenzeMin neunStunden + 120) 600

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

/-- Nachtarbeitnehmer/in nach § 8a Abs 2 (ohne abweichenden Kollektivvertrag): `regelmaessig` (regelmäßig während der Nacht mindestens
    drei Stunden Arbeit; der Schlussteil gilt auch für Z 1) oder `naechte`, die Anzahl der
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

/-- Die Bedingungen des § 9 für eine gewählte Grenze: Beginn nicht später als `spaetesterBeginn`, Ende nicht früher als
    `fruehestesEnde`, Dauer mindestens 36 Stunden (2160 Minuten). -/
def ruheErfuellt (beginn ende : Nat) (abschluss mehrschichtig bvZwoelf : Bool) : Bool :=
  decide (beginn ≤ spaetesterBeginn abschluss mehrschichtig)
    && decide (fruehestesEnde mehrschichtig bvZwoelf ≤ ende) && decide (2160 ≤ ende - beginn)

/-- Wochenendruhe nach § 9. Gelten Abschlussarbeit und Schichtbetrieb zugleich, rechnet das Modell beide Regeln (Abs 3 und Abs 2)
    und gibt nur bei gleichem Ergebnis eine Antwort, sonst `none`. -/
def wochenendruheEingehalten (beginn ende : Nat) (abschluss mehrschichtig bvZwoelf : Bool) : Option Bool :=
  if abschluss && mehrschichtig then
    (if ruheErfuellt beginn ende false true bvZwoelf == ruheErfuellt beginn ende true false bvZwoelf
     then some (ruheErfuellt beginn ende false true bvZwoelf) else none)
  else some (ruheErfuellt beginn ende abschluss mehrschichtig bvZwoelf)

-- Beispiele und Sätze

/-- Acht Stunden sind die Tagesgrenze, neun mit Kollektivvertrag oder im Schichtbetrieb. -/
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
    36 Stunden, genug. -/
example : wochenendruheEingehalten (samstagUm 13 0) (sonntagUm 20 0) false false false = some false := by decide
example : wochenendruheEingehalten (samstagUm 13 0) (7 * 1440 + 60) false false false = some true := by decide

/-- Spätester Beginn, je eine Minute davor und danach bei genau 36 Stunden Ruhe: 13 Uhr, mit Abschlussarbeiten 15 Uhr, im
    Schichtbetrieb 18 Uhr. -/
example : wochenendruheEingehalten (samstagUm 13 1) (7 * 1440 + 61) false false false = some false := by decide
example : wochenendruheEingehalten (samstagUm 15 0) (7 * 1440 + 3 * 60) true false false = some true := by decide
example : wochenendruheEingehalten (samstagUm 15 1) (7 * 1440 + 3 * 60 + 1) true false false = some false := by decide
example : wochenendruheEingehalten (samstagUm 18 0) (7 * 1440 + 6 * 60) false true false = some true := by decide
example : wochenendruheEingehalten (samstagUm 18 1) (7 * 1440 + 6 * 60 + 1) false true false = some false := by decide

/-- Frühestes Ende, bei genau 36 Stunden Ruhe: Sonntag 20 Uhr, im Schichtbetrieb 18 Uhr, mit Vereinbarung 12 Uhr. -/
example : wochenendruheEingehalten (samstagUm 8 0) (sonntagUm 20 0) false false false = some true := by decide
example : wochenendruheEingehalten (samstagUm 7 59) (sonntagUm 19 59) false false false = some false := by decide
example : wochenendruheEingehalten (samstagUm 6 0) (sonntagUm 18 0) false true false = some true := by decide
example : wochenendruheEingehalten (samstagUm 5 59) (sonntagUm 17 59) false true false = some false := by decide
example : wochenendruheEingehalten (samstagUm 0 0) (sonntagUm 12 0) false true true = some true := by decide
example : wochenendruheEingehalten (4 * 1440 + 23 * 60) (sonntagUm 11 59) false true true = some false := by decide
example : wochenendruheEingehalten (samstagUm 0 0) (sonntagUm 12 0) false true false = some false := by decide

/-- Abschlussarbeit und Schichtbetrieb zugleich: gleiche Ergebnisse beider Regeln werden gegeben, verschiedene nicht. -/
example : wochenendruheEingehalten (samstagUm 14 0) (7 * 1440 + 120) true true false = some true := by decide
example : wochenendruheEingehalten (samstagUm 16 0) (7 * 1440 + 4 * 60) true true false = none := by decide

/-- Ohne Schichtbetrieb endet eine zulässige Wochenendruhe nie vor Sonntag 20 Uhr (§ 9 Abs 2 Satz 2). -/
theorem wochenende_frueh_nach_sonntag (beginn ende : Nat)
    (h : wochenendruheEingehalten beginn ende false false false = some true) : sonntagUm 20 0 ≤ ende := by
  simp [wochenendruheEingehalten, ruheErfuellt, fruehestesEnde, spaetesterBeginn, sonntagUm, samstagUm] at h ⊢
  omega

end AustrianLawLean.BaeckAG
