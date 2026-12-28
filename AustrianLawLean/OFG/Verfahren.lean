import AustrianLawLean.Grundlagen.Fristende

/-!
# Antrag und Fristen: §§ 3, 16 Abs 3 und 18 Abs 6, 10, 12, 13 Satz 3, 14 und 15 OFG 1947

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 3 (`NOR40149294`, seit 1. 1. 2014), § 16 (`NOR40149291`, seit 1. 1. 2014), § 18 (`NOR40136932`, seit 1. 4. 2012). Quelle
aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 3 Abs 2 OFG** (Auszug): „Von Personen, die ihren dauernden Aufenthalt im Ausland haben, ist der Antrag bei der
  österreichischen Vertretungsbehörde, in deren Bereich der Antragsteller seinen Aufenthalt hat, oder beim Bundesamt für
  Soziales und Behindertenwesen einzubringen.“
* **§ 16 Abs 3 OFG** (Auszug): „besteht nur, wenn dies der Versorgungsberechtigte innerhalb einer Frist von zwei Monaten nach
  der Auszahlung der geänderten Rente beantragt.“
* **§ 18 Abs 6 OFG** (Auszug): „bis zum 30. September 1995 eingebracht, sind die Rentenleistungen ab dem Monat, in dem die
  Voraussetzungen vorliegen, frühestens jedoch ab 1. Jänner 1995, zu gewähren.“
* **§ 18 Abs 10 OFG** (Auszug): „innerhalb eines Jahres nach In-Kraft-Treten dieses Bundesgesetzes eingebracht, ist die
  Leistung vom Zeitpunkt des Zutreffens der Voraussetzungen, frühestens jedoch vom Zeitpunkt des In-Kraft-Tretens dieses
  Bundesgesetzes zuzuerkennen.“
* **§ 18 Abs 12 OFG** (Auszug): „innerhalb eines Jahres nach dem In-Kraft-Treten des BGBl. I Nr. 86/2005“
* **§ 18 Abs 13 Satz 3 OFG** (Auszug): „innerhalb eines Jahres ab In-Kraft-Treten des BGBl. I Nr. 86/2005 eingebracht“
* **§ 18 Abs 15 OFG** (Auszug): „das Verfahren noch nicht rechtskräftig abgeschlossen ist“
* **§ 18 Abs 14 OFG** (Auszug): „innerhalb eines Jahres ab Inkrafttreten des Bundesgesetzes BGBl. I Nr. 16/2008 eingebracht,
  ist die Leistung bei Zutreffen der Voraussetzungen ab diesem Zeitpunkt des Inkrafttretens zuzuerkennen.“

## Geltungsbeginn

§ 19 Abs 7 (BGBl. I Nr. 12/2001: 1. März 2002, für §§ 5a Abs 2 und 11 Abs 14), Abs 10 (BGBl. I Nr. 86/2005: 1. Juli 2005) und
Abs 11 (BGBl. I Nr. 16/2008: 1. Jänner 2008) geben den Beginn der Jahresfristen. **Lesart:** „dieses Bundesgesetzes“ in
§ 18 Abs 10 ist die Novelle BGBl. I Nr. 12/2001, die die genannten Leistungen einführte. Die Regelung des § 16 Abs 3 wird
nur für Auszahlungen ab 1. Jänner 2014 (Fassung `NOR40149291`) gerechnet.

## Rechtsprechung

Abfragen vom 27. Dezember 2026, Rechtssätze: VwGH `OFG §3` 28 Treffer (10 gelesen), `§16` 24 Treffer (10 gelesen), `§18`
ein Treffer (VwGH 0713/48, zum Übergang 1947); Justiz zu §§ 3, 16 und 18 keiner. Keine der gelesenen Entscheidungen
betrifft die hier gerechneten Fristen. VwGH 2013/09/0136 (24. 1. 2014) zu § 3 Abs 2 letzter Satz: Beweislast der
antragstellenden Person (nicht gerechnet).

## Befunde

* **Die Jahresfristen für die Rückwirkung enden 2003, 2006 und 2009 nicht am Kalendertag (`jahresfristen_enden`):** Der
  1. März 2003 und der 1. Juli 2006 sind Samstage, der 1. Jänner 2009 ist ein Feiertag; nach § 33 Abs 2 AVG endet die Frist am
  3. März 2003, 3. Juli 2006 und 2. Jänner 2009. **Lesart:** § 33 Abs 2 AVG gilt für die Einbringung beim Amt.
* **Nach der Frist nennt § 18 keine Rückwirkung mehr (`rueckwirkung_nach_frist`):** Die allgemeinen Regeln (KOVG) werden
  nicht gerechnet.

**Annahmen:** (1) Kalender und Feiertage sind Eingaben (`Fristkalender`). (2) Monate werden als Jahr × 12 + Monat gezählt.

## Nicht modelliert

* § 3 Abs 3 und 4, § 3a (Senat mit Laienrichter), § 11c (Rentenkommission), § 17 (Kommission): Zusammensetzung und
  Zuständigkeit ohne Rechenregel.
* § 11b (Pfändung und Abtretung: die Frist der Zustimmungsfiktion ist sprachlich nicht eindeutig), § 16 Abs 1 und 2 (Verweis
  auf das KOVG, Nichtigkeit).
* § 18 Abs 1 bis 5, 7 bis 9, 11, 16 bis 21 (Übergang alter Bescheide, Zuständigkeitswechsel 2012).

## Stellen ohne Modell

@nicht-modelliert 10008113/p3/t1: Aufgehoben (Anmerkung zu Abs 1)
@nicht-modelliert 10008113/p3/abs2/satz3: Nachweislast des Antragstellers ohne eigene Regel; die Voraussetzungen des § 1 sind anderswo Eingaben
@nicht-modelliert 10008113/p3/abs3: Befugnis zur gemeinsamen Geltendmachung; Zuständigkeit ohne Rechenregel
@nicht-modelliert 10008113/p3/abs4: Zuständigkeit des Bundesamts
@nicht-modelliert 10008113/p16/abs1: Verweis auf das Verfahren des Kriegsopferversorgungsgesetzes 1957, das hier nicht modelliert ist
@nicht-modelliert 10008113/p16/abs2: Nichtigkeitsdrohung ohne eigenes Verfahren; setzt die materielle Prüfung des Bescheids voraus
@nicht-modelliert 10008113/p18/abs1: Übergang vom Opferfürsorgegesetz 1945 ohne heutige Rechenregel
@nicht-modelliert 10008113/p18/abs2: Übergang vom Opferfürsorgegesetz 1945 ohne heutige Rechenregel
@nicht-modelliert 10008113/p18/abs3: Übergang vom Opferfürsorgegesetz 1945 ohne heutige Rechenregel
@nicht-modelliert 10008113/p18/abs4: Übergang vom Opferfürsorgegesetz 1945 ohne heutige Rechenregel
@nicht-modelliert 10008113/p18/abs5: Übergang vom Opferfürsorgegesetz 1945 ohne heutige Rechenregel
@nicht-modelliert 10008113/p18/abs6/satz2: Erhöhung bereits zuerkannter Renten von Amts wegen; die Höhe folgt § 11 Abs 5
@nicht-modelliert 10008113/p18/abs7: Kein Anspruch auf neuerliche Entscheidung über eine alte Beihilfe (§ 11 Abs 7); Härteausgleich nicht im Modell
@nicht-modelliert 10008113/p18/abs8: Überleitungsfiktion für früher zuerkannte Ansprüche; keine Frist und kein Betrag
@nicht-modelliert 10008113/p18/abs9: Überleitungsfiktion für früher zuerkannte Ansprüche; keine Frist und kein Betrag
@nicht-modelliert 10008113/p18/abs11: Überleitungsfiktion für früher zuerkannte Ansprüche; keine Frist und kein Betrag
@nicht-modelliert 10008113/p18/abs13/satz1: Amtswegige Überleitung der Beihilfe in die Hinterbliebenenrente; die Rente selbst ist in diesem Modul nicht geregelt
@nicht-modelliert 10008113/p18/abs13/satz2: Umdeutung offener Anträge; keine Frist und kein Betrag
@nicht-modelliert 10008113/p18/abs16: Zuständigkeitsübergang 2012 (Länder an das Bundesamt) und Vollziehung; keine Rechtsfolge für Anspruch oder Höhe im Modell
@nicht-modelliert 10008113/p18/abs17: Zuständigkeitsübergang 2012 (Länder an das Bundesamt) und Vollziehung; keine Rechtsfolge für Anspruch oder Höhe im Modell
@nicht-modelliert 10008113/p18/abs18: Zuständigkeitsübergang 2012 (Länder an das Bundesamt) und Vollziehung; keine Rechtsfolge für Anspruch oder Höhe im Modell
@nicht-modelliert 10008113/p18/abs19: Zuständigkeitsübergang 2012 (Länder an das Bundesamt) und Vollziehung; keine Rechtsfolge für Anspruch oder Höhe im Modell
@nicht-modelliert 10008113/p18/abs20: Zuständigkeitsübergang 2012 (Länder an das Bundesamt) und Vollziehung; keine Rechtsfolge für Anspruch oder Höhe im Modell
@nicht-modelliert 10008113/p18/abs21: Zuständigkeitsübergang 2012 (Länder an das Bundesamt) und Vollziehung; keine Rechtsfolge für Anspruch oder Höhe im Modell

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 2, 16 Abs 3 und 18 Abs 6, 10, 12, 13 Satz 3, 14 und 15 OFG | `jahresfristen_enden`, `rueckwirkung_nach_frist`

namespace AustrianLawLean.OFG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 3 Abs 2 OFG: Stelle, bei der der Antrag (Amtsbescheinigung, Opferausweis, orthopädische Versorgung, Sterbegeld)
eingebracht werden darf. `ausland`: dauernder Aufenthalt im Ausland; `vertretung`: bei der österreichischen Vertretungsbehörde
des Aufenthaltsbereichs. Sonst ist es das Bundesamt für Soziales und Behindertenwesen. `none` vor dem 1. April 2012 (§ 19
Abs 15: Zuständigkeit des Bundesamtes; davor der Landeshauptmann, nicht modelliert). `false` heißt nur, dass § 3 Abs 2 diese
Stelle nicht nennt, nicht, dass der Antrag unwirksam ist: Für die Anmeldung bei einer nicht zuständigen Stelle verweist § 16
Abs 1 auf das Kriegsopferversorgungsgesetz 1957, dessen Regel hier nicht gelesen und nicht gerechnet ist.
@key 10008113/p3/abs2/satz1
@key 10008113/p3/abs2/satz2 -/
def einbringungZulaessig (stichtag : Datum) (ausland vertretung : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2012, 4, 1⟩ then none else some (!vertretung || ausland)

theorem einbringung_werte :
    einbringungZulaessig ⟨2026, 1, 1⟩ false false = some true ∧ einbringungZulaessig ⟨2026, 1, 1⟩ false true = some false ∧
    einbringungZulaessig ⟨2026, 1, 1⟩ true true = some true ∧ einbringungZulaessig ⟨2026, 1, 1⟩ true false = some true ∧
    einbringungZulaessig ⟨2012, 3, 31⟩ false false = none ∧ einbringungZulaessig ⟨2012, 4, 1⟩ false false = some true := by
  decide

/-- § 16 Abs 3 OFG: Ist der Antrag auf den Neubemessungsbescheid am Tag `antrag` noch innerhalb von zwei Monaten nach der
Auszahlung? Ende nach § 32 Abs 2 AVG (gleiche Tageszahl) und § 33 Abs 2 AVG. `none`: Auszahlung vor dem 1. 1. 2014 (frühere
Fassung nicht gelesen). Bis zum unverlängerten Ende ist der Antrag jedenfalls rechtzeitig; danach `offen`, wenn das verschobene Ende
in die COVID-19-Fristenunterbrechung (22. März bis 30. April 2020) reicht (ob sie diese Antragsfrist erfasst, ist nicht
geprüft); nach dem 1. Juli 2020 (zwei volle Monate ab 1. Mai 2020, dem spätesten möglichen Neubeginn) ist er jedenfalls
verspätet. `antrag` ist der Tag der Postaufgabe oder des Einlangens ohne Postlauf (§ 33 Abs 3 AVG). **Lesart:** § 33 Abs 2 AVG
gilt für die Frist des § 16 Abs 3. Ein Antrag vor der Auszahlung ist `offen` (‚nach der Auszahlung‘). **Lesart:** Die Frist rechnet ab dem Auszahlungstag.
@key 10008113/p16/abs3 -/
def neubemessungRechtzeitig (k : Fristkalender) (auszahlung antrag : Datum) : Option Wertung :=
  if Datum.lt auszahlung ⟨2014, 1, 1⟩ then none
  else if Datum.lt antrag auszahlung then some .offen
  else
    let ende := Regel.avg33.ende k (Datum.toTag (auszahlung.plusMonate 2))
    match ende.rechtzeitig (Datum.toTag antrag) with
    | .ja => some .ja
    | e =>
      if Datum.le auszahlung ⟨2020, 4, 30⟩ && decide (Datum.toTag ⟨2020, 3, 22⟩ ≤ ende.spaet) &&
          Datum.le antrag ⟨2020, 7, 1⟩ then some .offen else some e

/-- Rechnerisches Ende Sonntag, 3. Jänner 2027: bis Montag, 4. Jänner 2027, rechtzeitig. -/
theorem neubemessung_wochenende :
    neubemessungRechtzeitig {} ⟨2026, 11, 3⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    neubemessungRechtzeitig {} ⟨2026, 11, 3⟩ ⟨2027, 1, 5⟩ = some .nein ∧
    neubemessungRechtzeitig {} ⟨2013, 12, 31⟩ ⟨2014, 1, 5⟩ = none ∧
    neubemessungRechtzeitig {} ⟨2020, 2, 3⟩ ⟨2020, 5, 1⟩ = some .offen ∧
    neubemessungRechtzeitig {} ⟨2020, 2, 3⟩ ⟨2020, 2, 4⟩ = some .ja ∧
    neubemessungRechtzeitig {} ⟨2020, 1, 21⟩ ⟨2020, 3, 24⟩ = some .offen ∧
    neubemessungRechtzeitig {} ⟨2026, 11, 3⟩ ⟨2026, 11, 2⟩ = some .offen ∧
    neubemessungRechtzeitig {} ⟨2020, 1, 21⟩ ⟨2020, 3, 23⟩ = some .ja ∧
    neubemessungRechtzeitig {} ⟨2020, 5, 4⟩ ⟨2020, 7, 6⟩ = some .ja ∧
    neubemessungRechtzeitig {} ⟨2020, 2, 3⟩ ⟨2020, 7, 1⟩ = some .offen ∧
    neubemessungRechtzeitig {} ⟨2020, 2, 3⟩ ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

/-- Die Regeln des § 18 mit Rückwirkung bei rechtzeitigem Antrag. -/
inductive Fenster where
  /-- Abs 6: Anträge bis 30. September 1995, frühestens ab 1. Jänner 1995. -/
  | abs6
  /-- Abs 10: ein Jahr ab 1. März 2002 (§ 5a Abs 2, § 11 Abs 14). -/
  | abs10
  /-- Abs 12: ein Jahr ab 1. Juli 2005. -/
  | abs12
  /-- Abs 14: ein Jahr ab 1. Jänner 2008 (Opferrente). -/
  | abs14
  deriving DecidableEq, Repr

/-- Rechnerischer letzter Tag der Einbringung. -/
def rechnerischesEnde : Fenster → Datum
  | .abs6 => ⟨1995, 9, 30⟩
  | .abs10 => ⟨2003, 3, 1⟩
  | .abs12 => ⟨2006, 7, 1⟩
  | .abs14 => ⟨2009, 1, 1⟩

/-- Monat (Jahr × 12 + Monat), ab dem die Leistung frühestens gebührt. -/
def fruehesterMonat : Fenster → Nat
  | .abs6 => 1995 * 12 + 1
  | .abs10 => 2002 * 12 + 3
  | .abs12 => 2005 * 12 + 7
  | .abs14 => 2008 * 12 + 1

/-- Ergebnis der Rückwirkungsregeln des § 18. -/
inductive Rueckwirkung where
  /-- Die Leistung gebührt ab diesem Monat (Jahr × 12 + Monat). -/
  | ab (monat : Nat)
  /-- Antrag nach der Frist: keine Rückwirkung nach § 18 (die allgemeine Regel ist nicht modelliert). -/
  | keine
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Liegt der Antrag in der Jahres- bzw. Antragsfrist? Für Abs 6 (1995) rechnet das Modell keine Tagesnummern (`Datum.toTag`
zählt erst ab 2000): vor dem 1. Jänner 1995 (Inkrafttreten der Novelle, § 19 Abs 3; kundgemacht erst am 30. Juni 1995,
BGBl. Nr. 433/1995) `offen`, danach bis 30. September 1995 `ja`, am Sonntag, 1., und Montag, 2. Oktober 1995 `offen`
(Verschiebung nicht gerechnet), danach `nein`.
Angenommen ist bei allen Fenstern, dass Antrag und Person zu den in der jeweiligen Bestimmung genannten gehören. Für die übrigen Fenster ist ein Antrag vor dem Inkrafttreten `offen`. -/
def inFrist (k : Fristkalender) (f : Fenster) (antrag : Datum) : Wertung :=
  match f with
  | .abs6 =>
    if Datum.lt antrag ⟨1995, 1, 1⟩ then .offen
    else if Datum.le antrag ⟨1995, 9, 30⟩ then .ja else if Datum.le antrag ⟨1995, 10, 2⟩ then .offen else .nein
  | f =>
    let beginn : Datum := ⟨(rechnerischesEnde f).jahr - 1, (rechnerischesEnde f).monat, (rechnerischesEnde f).tag⟩
    if Datum.lt antrag beginn then .offen
    else (Regel.avg33.ende k (Datum.toTag (rechnerischesEnde f))).rechtzeitig (Datum.toTag antrag)

/-- § 18 Abs 6, 10, 12, 13 Satz 3 und 14 OFG (Abs 13 Satz 3 hat Frist und Stichtag wie Abs 12, Fenster `.abs12`): ab wann die Leistung gewährt wird, wenn der Antrag am Tag `antrag` eingebracht ist und
die Voraussetzungen ab dem Monat `voraussetzungen` (Jahr × 12 + Monat) vorliegen. `abs11`: die Voraussetzungen des § 18
Abs 11 sind schon gegeben (im Weg der Nachsicht zuerkannte Ansprüche); dann greift Abs 12 nicht, und das Modell sagt `offen`.
Für die anderen Fenster (auch Abs 13 Satz 3 im Fenster `.abs12`: `false`) ohne Wirkung. @key 10008113/p18/abs6
@key 10008113/p18/abs10 @key 10008113/p18/abs12 @key 10008113/p18/abs14
@key 10008113/p18/abs13/satz3 -/
def leistungAbMonat (k : Fristkalender) (f : Fenster) (antrag : Datum) (voraussetzungen : Nat) (abs11 : Bool) :
    Rueckwirkung :=
  if f = .abs12 ∧ abs11 = true then .offen else
  match inFrist k f antrag with
  | .ja => .ab (max voraussetzungen (fruehesterMonat f))
  | .nein => .keine
  | .offen => .offen

/-- § 18 Abs 15 OFG: Monat (Jahr × 12 + Monat), ab dem die Opferrente nach der Änderung des KOVG durch BGBl. I Nr. 16/2008
gebührt, wenn der Antrag vor dem Inkrafttreten (1. Jänner 2008) eingebracht und das Verfahren noch nicht rechtskräftig
abgeschlossen war; `voraussetzungen`: Monat, ab dem die Voraussetzungen nach dem durch BGBl. I Nr. 16/2008 geänderten KOVG vorliegen (eine schon nach altem Recht gebührende
Opferrente wird nicht auf 2008 verschoben). `none`: Abs 15 ist nicht anzuwenden.
@key 10008113/p18/abs15 -/
def opferrenteAbAnhaengig (antragVorher rechtskraeftig : Bool) (voraussetzungen : Nat) : Option Nat :=
  if antragVorher && !rechtskraeftig then some (max voraussetzungen (fruehesterMonat .abs14)) else none

theorem anhaengiges_verfahren :
    opferrenteAbAnhaengig true false (2000 * 12 + 1) = some (2008 * 12 + 1) ∧
    opferrenteAbAnhaengig true false (2008 * 12 + 5) = some (2008 * 12 + 5) ∧
    opferrenteAbAnhaengig true true 0 = none ∧ opferrenteAbAnhaengig false false 0 = none := by decide

/-- Kalender mit Neujahr 2009 als Feiertag. -/
def kalender : Fristkalender := { freieTage := [Datum.toTag ⟨2009, 1, 1⟩] }

theorem jahresfristen_enden :
    inFrist kalender .abs10 ⟨2003, 3, 3⟩ = .ja ∧ inFrist kalender .abs10 ⟨2003, 3, 4⟩ = .nein ∧
    inFrist kalender .abs12 ⟨2006, 7, 3⟩ = .ja ∧ inFrist kalender .abs12 ⟨2006, 7, 4⟩ = .nein ∧
    inFrist kalender .abs14 ⟨2009, 1, 2⟩ = .ja ∧ inFrist kalender .abs14 ⟨2009, 1, 3⟩ = .nein ∧
    inFrist kalender .abs12 ⟨2005, 6, 30⟩ = .offen := by decide +kernel

/-- Frühestens ab Inkrafttreten, später ab dem Monat der Voraussetzungen. -/
theorem fruehester_monat :
    leistungAbMonat kalender .abs12 ⟨2005, 8, 1⟩ (2000 * 12 + 1) false = .ab (2005 * 12 + 7) ∧
    leistungAbMonat kalender .abs12 ⟨2005, 8, 1⟩ (2006 * 12 + 2) false = .ab (2006 * 12 + 2) := by decide +kernel

example : leistungAbMonat kalender .abs12 ⟨2005, 8, 1⟩ (2000 * 12 + 1) true = .offen := by decide +kernel

/-- Befund: Vor dem Inkrafttreten der Novelle 1995 sagt § 18 Abs 6 nichts über die Frist. -/
theorem abs6_vor_1995_offen :
    inFrist kalender .abs6 ⟨1980, 5, 1⟩ = .offen ∧ inFrist kalender .abs6 ⟨1994, 12, 31⟩ = .offen ∧
    inFrist kalender .abs6 ⟨1995, 1, 1⟩ = .ja ∧ leistungAbMonat kalender .abs6 ⟨1980, 5, 1⟩ 0 false = .offen ∧
    inFrist kalender .abs6 ⟨1995, 10, 1⟩ = .offen ∧ inFrist kalender .abs10 ⟨2002, 3, 1⟩ = .ja := by
  decide +kernel

theorem rueckwirkung_nach_frist :
    leistungAbMonat kalender .abs6 ⟨1995, 9, 30⟩ 0 false = .ab (1995 * 12 + 1) ∧
    leistungAbMonat kalender .abs6 ⟨1995, 10, 2⟩ 0 false = .offen ∧ leistungAbMonat kalender .abs6 ⟨1995, 10, 3⟩ 0 false = .keine ∧
    leistungAbMonat kalender .abs10 ⟨2003, 3, 4⟩ 0 false = .keine := by decide +kernel

end AustrianLawLean.OFG.Verfahren
