import AustrianLawLean.GSVG.UebergangLeistung
import AustrianLawLean.GSVG.UebergangSpaet
import AustrianLawLean.GSVG.UebergangSchluss
import AustrianLawLean.GSVG.UebergangBeitrag

/-!
# BSVG: Übergangsbestimmungen zu Leistungen (§§ 247, 266, 280, 293, 295, 299, 300, 302, 303, 307, 316, 340, 368)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 247 (`NOR40027162`),
§ 293 (`NOR40053820`), § 295 (`NOR40251095`), § 300 (`NOR40080837`), § 303 (`NOR40080828`), § 307 (`NOR40105294`), § 368
(`NOR40216146`). BGBl. I Nr. 146/2026 und 147/2026 ändern keine dieser Bestimmungen. Weiters BSVG § 266 (`NOR40006381`), § 280 (`NOR40055188`), § 299 (`NOR40066255`), § 302 (`NOR40077450`), § 316 (`NOR40105295`), § 340 (`NOR40146702`), § 368 (`NOR40216146`).

Personenkreis: je Funktion nach Versicherungsfall, Stichtag, Jahrgang oder Antragsdatum.

Zitate:
* **§ 247 Abs 11 BSVG:** „dass der Kinderzuschuss ab 1. Jänner 2002 mindestens 29,07 € beträgt.“
* **§ 293 BSVG:** „ist auf Versicherungsfälle des Todes anzuwenden, die nach dem 1. Juni 2004 eingetreten sind.“
* **§ 300 Abs 5 BSVG:** „an die Stelle dieses Faktors tritt nach Vollendung des 55. Lebensjahres der Faktor 2,22 und nach
  Vollendung des 60. Lebensjahres der Faktor 2,34.“
* **§ 340 Abs 4 BSVG:** „die Leistungen sind frühestens ab 1. Jänner 2013 zu erbringen, wenn der Antrag bis zum Ablauf des
  31. Dezember 2014 gestellt wird; wird der Antrag nach dem 31. Dezember 2014 gestellt, so gebühren die Leistungen frühestens ab
  dem Tag der Antragstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage zu § 340 BSVG (OGH, 1. Jänner 2027): kein Rechtssatz. Zu den übrigen Paragrafen dieses Moduls nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 300 Abs 5 nennt die Faktoren ‚nach Vollendung‘ des 50., 55. und 60. Lebensjahres. Für ein Alter vor dem 50. Geburtstag sagt
  der Satz nichts; `faktor300` gibt dort `none`.

## Befunde

* **Berufskrankheit: Antragsfrist Ende 2014 (`bsvg_340_antrag`):** Später gestellte Anträge wirken erst ab Antragstellung.

## Annahmen

* Versicherungsfall, Stichtag und Antragsdatum sind Eingaben.

## Nicht modelliert

@nicht-modelliert p266/abs1: Inkrafttreten der Novelle 1998
@nicht-modelliert p280/abs1-4: Inkrafttreten und Anwendbarkeit 2001 von Beträgen und Verfahren; abgeschlossen
@nicht-modelliert p293/t1: Anmerkung zum Inkrafttreten
@nicht-modelliert p299/abs1-3: Inkrafttreten 2005 und Rechtskraft
@nicht-modelliert p299/abs5: Anrechnungsbetrag für 2005
@nicht-modelliert p300/abs1-3: Inkrafttreten der Novelle 2006
@nicht-modelliert p300/abs6: Abschlag beim Steigerungsbetrag (Faktoren 2004 bis 2008) für Stichtage bis 2008; längst bemessen
@nicht-modelliert p300/abs7: Gebarung 2006
@nicht-modelliert p302/abs1: Inkrafttreten
@nicht-modelliert p303/abs1: Inkrafttreten der Witwenbemessung 2006
@nicht-modelliert p307/abs1-2: Inkrafttreten 2007
@nicht-modelliert p316/abs1: Inkrafttreten 2009
@nicht-modelliert p340/abs1-3: Inkrafttreten der Novelle 2013
@nicht-modelliert p368/abs1-2: Inkrafttreten und rückwirkende Anwendung 2020

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 247, 293, 295, 300, 303, 340, 368 BSVG | `bsvg_340_antrag`, `bsvg_300_faktor`, `bsvg_uv_stichtage`

namespace AustrianLawLean.BSVG.UebergangLeistung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 247 Abs 10 und 11: Höherversicherungspension und Kinderzuschuss vom 30. Juni 1993 -/

/-- § 247 Abs 10: Besteht die am 30. Juni 1993 bestandene Höherversicherungspension weiter? Solange die damaligen Voraussetzungen
    gegeben sind; `none`, wenn sie damals nicht bestand.
    @key p247/abs10 -/
def hoeherversicherungBleibt247 (bestand1993 voraussetzungen : Bool) : Option Bool :=
  if bestand1993 then some voraussetzungen else none

/-- § 247 Abs 11: der am 30. Juni 1993 bestandene Kinderzuschuss, ab 2002 mindestens 29,07 Euro; `none`, wenn er nicht bestand
    oder die Voraussetzungen wegfielen. Wie § 259 Abs 11 GSVG.
    @key p247/abs11 -/
def kinderzuschuss247 (bestand1993 voraussetzungen : Bool) (betragCent : Nat) (tag : Datum) : Option Nat :=
  GSVG.UebergangLeistung.kinderzuschuss259 bestand1993 voraussetzungen betragCent tag

/-! ## § 293, § 303 Abs 2: Witwen- und Witwerpensionen nach Todesfällen ab Juni 2004 -/

/-- § 293: Gilt § 136 Abs 2 bis 6a in der Fassung 2004? Bei Todesfällen nach dem 1. Juni 2004. Wie § 304 GSVG.
    @key p293 -/
def witwenNeu293 (tod : Datum) : Bool := GSVG.UebergangLeistung.witwenNeu304 tod

/-- § 303 Abs 2: Gilt die Witwenbemessung der Fassung 2006? Todesfälle nach 2005 immer, nach dem 1. Juni 2004 auf Antrag bis Ende
    2008. Wie § 313 GSVG.
    @key p303/abs2 -/
def neueWitwenbemessung303 (tod : Datum) (antrag : Option Datum) : Bool :=
  GSVG.UebergangSpaet.neueWitwenbemessung313 tod antrag

/-! ## § 295 Abs 3, 6 und 7: Jahrgänge vor 1955 -/

/-- § 295 Abs 3 und 6: Für vor dem 1. Jänner 1955 Geborene gelten §§ 107 und 107a weiter (§ 4a neu nicht) und § 28 Abs 1 in der
    Fassung vom 31. Dezember 2004.
    @key p295/abs3
    @key p295/abs6 -/
def altesRechtVor1955 (geburt : Datum) : Bool := geburt.lt ⟨1955, 1, 1⟩

/-- § 295 Abs 7: Nach 2004 gelegene Schulmonate zählen für die Wartezeit bei Todesfall-Leistungen; für frühere Monate und andere
    Leistungen offen. Wie § 306 Abs 7 GSVG.
    @key p295/abs7 -/
def schulmonatTodesfall295 (monat : Datum) (versicherungsfallTod : Bool) : Wertung :=
  GSVG.UebergangLeistung.schulmonatTodesfall monat versicherungsfallTod

/-! ## § 300 Abs 4 und 5: Beitragsrecht 2006 und Nachkauf -/

/-- § 300 Abs 4 Satz 1: Gelten die §§ 34 Abs 3a, 39a und 106 in der Fassung 2006? Nicht für Pensionen mit Stichtag vor 2006.
    Wie § 311 Abs 3 GSVG.
    @key p300/abs4/satz1 -/
def neuesBeitragsrecht300 (pensionStichtag : Option Datum) : Bool :=
  GSVG.UebergangBeitrag.neuesBeitragsrecht311 pensionStichtag

/-- § 300 Abs 4 Satz 2: Zählt ein vor 2006 nur wegen § 106 Abs 1 Z 1 unwirksam entrichteter Beitrag ab 2006 als wirksam?
    @key p300/abs4/satz2 -/
def wirksamNach300 (nurDeshalbUnwirksam : Bool) (am : Datum) (pensionStichtag : Option Datum) : Wertung :=
  GSVG.UebergangBeitrag.wirksamNach311 nurDeshalbUnwirksam am pensionStichtag

/-- § 300 Abs 5 Satz 1: Faktor der Beitragsgrundlage in Hundertstel bei Nachkauf nach § 27a Abs 1 für vor 1955 Geborene:
    ab 50 Jahren 1,66, ab 55 2,22, ab 60 2,34; darunter und für später Geborene `none`.
    @key p300/abs5/satz1 -/
def faktor300 (geburt : Datum) (alterBeiEntrichtung : Nat) : Option Nat :=
  if !altesRechtVor1955 geburt then none
  else if 60 ≤ alterBeiEntrichtung then some 234
  else if 55 ≤ alterBeiEntrichtung then some 222
  else if 50 ≤ alterBeiEntrichtung then some 166
  else none

/-- § 300 Abs 5 Satz 2: Erstattung des Aufschlags auf vor 2005 nachgekaufte Zeiten für ab 1955 Geborene bei Anfall einer
    Direktpension (auf Antrag früher); wie § 311 Abs 4 GSVG.
    @key p300/abs5/satz2 -/
def erstattung300 (geburtsjahr : Nat) (bezahltAm : Datum) (mitFaktor direktpensionAngefallen antrag : Bool) :
    Option ASVG.Fortwirkend617.Erstattung :=
  GSVG.UebergangBeitrag.nachkaufErstattung311 geburtsjahr bezahltAm mitFaktor direktpensionAngefallen antrag

/-! ## § 368 Abs 3: Bonus nach dem alten Richtsatz -/

/-- § 368 Abs 3: Bonus in Cent für Bezieher mit Anspruch auf den alten Richtsatz für Langzeitversicherte bis Ende 2019: die höhere
    von alter und neuer Höhe, wenn spätestens 2020 beantragt.
    @key p368/abs3 -/
def bonus368 (altAnspruch : Bool) (antrag : Option Datum) (neu alt : Nat) : Nat :=
  GSVG.UebergangSchluss.bonus375 altAnspruch antrag neu alt

/-! ## § 340 Abs 4: neue Berufskrankheiten ab 2013 -/

/-- § 340 Abs 4: Ab wann gebühren Leistungen der Unfallversicherung für eine Krankheit, die erst durch BGBl. I Nr. 123/2012 als
    Berufskrankheit gilt? Bei Versicherungsfall nach 1955 und Krankheit am 1. Jänner 2013 (oder Tod davor): ab 1. Jänner 2013 bei
    Antrag bis Ende 2014, sonst ab dem Antrag. `none` für andere.
    @key p340/abs4 -/
def berufskrankheitBeginn340 (krankAm2013OderTodDavor : Bool) (versicherungsfall antrag : Datum) : Option Datum :=
  if !(krankAm2013OderTodDavor && Datum.lt ⟨1955, 12, 31⟩ versicherungsfall) then none
  else if antrag.le ⟨2014, 12, 31⟩ then some ⟨2013, 1, 1⟩
  else some antrag

/-! ## Unfallversicherung: wann die neuere Fassung gilt -/

/-- Die Unfallversicherungs-Regeln mit eigener Anwendbarkeit nach Datum. -/
inductive UvRegel where
  /-- § 148 alt, Versicherungsfälle vor 1999 (§ 266 Abs 2). -/
  | p148Alt
  /-- § 149l in der Fassung 101/2001, letzter Versicherungsfall nach Juli 2001 (§ 280 Abs 4a). -/
  | p149l2001
  /-- § 148i Abs 4 Fassung 2005, Pensionsanfall oder Betriebsaufgabe nach Juni 2005 (§ 299 Abs 4). -/
  | p148i4
  /-- §§ 148f Abs 1 und 3 und 149d Abs 1 Fassung 2006, Versicherungsfälle nach März 2005 (§ 302 Abs 2). -/
  | p148f
  /-- § 149d Abs 1 Z 2 Fassung 2007, Versicherungsfälle nach Juni 2007 (§ 307 Abs 5). -/
  | p149d2007
  /-- § 149l Abs 1 dritter Satz, Gesamtrenten nach Juni 2007 zu bilden (§ 307 Abs 6). -/
  | p149l2007
  /-- § 149d Abs 3 Fassung 2009, Versicherungsfälle nach 2006 (§ 316 Abs 2). -/
  | p149d2009

/-- Gilt die genannte Regel für das maßgebliche Datum (Versicherungsfall, Pensionsanfall oder Bildung der Gesamtrente)? Bei
    `p148Alt` heißt `true`: die alte Fassung.
    @key p266/abs2
    @key p280/abs4a
    @key p299/abs4
    @key p302/abs2
    @key p307/abs5
    @key p307/abs6
    @key p316/abs2 -/
def uvAnwendbar (r : UvRegel) (datum : Datum) : Bool :=
  match r with
  | .p148Alt => datum.lt ⟨1999, 1, 1⟩
  | .p149l2001 => Datum.lt ⟨2001, 7, 31⟩ datum
  | .p148i4 => Datum.lt ⟨2005, 6, 30⟩ datum
  | .p148f => Datum.lt ⟨2005, 3, 31⟩ datum
  | .p149d2007 | .p149l2007 => Datum.lt ⟨2007, 6, 30⟩ datum
  | .p149d2009 => Datum.lt ⟨2006, 12, 31⟩ datum

/-- § 307 Abs 4a: Gelten §§ 148i Abs 1 bis 3 und 5 sowie 148j Abs 2 (Fassung 2007)? Wenn bei laufender Betriebsrente eine
    Pension wegen geminderter Arbeitsfähigkeit, Erwerbsunfähigkeit oder ein Ruhegenuss nach Juni 2007 erstmals anfällt oder der
    Versicherungsfall nach Juni 2007 eingetreten ist.
    @key p307/abs4a -/
def betriebsrenteNeu307 (erstmaligerAnfall versicherungsfall : Option Datum) : Bool :=
  erstmaligerAnfall.any (fun d => Datum.lt ⟨2007, 6, 30⟩ d) || versicherungsfall.any (fun d => Datum.lt ⟨2007, 6, 30⟩ d)

/-! ## Sätze -/

/-- § 340 Abs 4: Bei Antrag bis Ende 2014 ab 2013, danach ab dem Antrag; vor 1956 eingetretene Fälle nie. -/
theorem bsvg_340_antrag :
    berufskrankheitBeginn340 true ⟨1956, 1, 1⟩ ⟨2014, 12, 31⟩ = some ⟨2013, 1, 1⟩ ∧
    berufskrankheitBeginn340 true ⟨1980, 5, 1⟩ ⟨2015, 1, 1⟩ = some ⟨2015, 1, 1⟩ ∧
    berufskrankheitBeginn340 true ⟨1955, 12, 31⟩ ⟨2014, 1, 1⟩ = none ∧
    berufskrankheitBeginn340 false ⟨1980, 5, 1⟩ ⟨2014, 1, 1⟩ = none := by decide

/-- § 300 Abs 5: Die Stufen 166, 222 und 234 Hundertstel. -/
theorem bsvg_300_faktor :
    faktor300 ⟨1954, 12, 31⟩ 49 = none ∧ faktor300 ⟨1954, 12, 31⟩ 50 = some 166 ∧ faktor300 ⟨1954, 12, 31⟩ 54 = some 166 ∧
    faktor300 ⟨1954, 12, 31⟩ 55 = some 222 ∧ faktor300 ⟨1954, 12, 31⟩ 59 = some 222 ∧ faktor300 ⟨1954, 12, 31⟩ 60 = some 234 ∧
    faktor300 ⟨1955, 1, 1⟩ 60 = none ∧ altesRechtVor1955 ⟨1954, 12, 31⟩ = true ∧ altesRechtVor1955 ⟨1955, 1, 1⟩ = false := by
  decide

/-- Tagesgrenzen der Unfallversicherungs-Regeln. -/
theorem bsvg_uv_stichtage :
    uvAnwendbar .p148Alt ⟨1998, 12, 31⟩ = true ∧ uvAnwendbar .p148Alt ⟨1999, 1, 1⟩ = false ∧
    uvAnwendbar .p149l2001 ⟨2001, 7, 31⟩ = false ∧ uvAnwendbar .p149l2001 ⟨2001, 8, 1⟩ = true ∧
    uvAnwendbar .p148i4 ⟨2005, 6, 30⟩ = false ∧ uvAnwendbar .p148i4 ⟨2005, 7, 1⟩ = true ∧
    uvAnwendbar .p148f ⟨2005, 3, 31⟩ = false ∧ uvAnwendbar .p148f ⟨2005, 4, 1⟩ = true ∧
    uvAnwendbar .p149d2007 ⟨2007, 6, 30⟩ = false ∧ uvAnwendbar .p149d2007 ⟨2007, 7, 1⟩ = true ∧
    uvAnwendbar .p149l2007 ⟨2007, 6, 30⟩ = false ∧ uvAnwendbar .p149l2007 ⟨2007, 7, 1⟩ = true ∧
    uvAnwendbar .p149d2009 ⟨2006, 12, 31⟩ = false ∧ uvAnwendbar .p149d2009 ⟨2007, 1, 1⟩ = true := by decide

theorem bsvg_307_4a :
    betriebsrenteNeu307 (some ⟨2007, 7, 1⟩) none = true ∧ betriebsrenteNeu307 (some ⟨2007, 6, 30⟩) none = false ∧
    betriebsrenteNeu307 none (some ⟨2007, 7, 1⟩) = true ∧ betriebsrenteNeu307 none (some ⟨2007, 6, 30⟩) = false ∧
    betriebsrenteNeu307 none none = false := by decide

theorem bsvg_uebergang_leistung_beispiele :
    hoeherversicherungBleibt247 true true = some true ∧ hoeherversicherungBleibt247 true false = some false ∧
    hoeherversicherungBleibt247 false true = none ∧ kinderzuschuss247 true true 2000 ⟨2002, 1, 1⟩ = some 2907 ∧
    kinderzuschuss247 true true 2000 ⟨2001, 12, 31⟩ = some 2000 ∧ witwenNeu293 ⟨2004, 6, 1⟩ = false ∧
    witwenNeu293 ⟨2004, 6, 2⟩ = true ∧ neueWitwenbemessung303 ⟨2005, 12, 31⟩ (some ⟨2008, 12, 31⟩) = true ∧
    neueWitwenbemessung303 ⟨2005, 12, 31⟩ (some ⟨2009, 1, 1⟩) = false ∧ schulmonatTodesfall295 ⟨2005, 1, 1⟩ true = ja ∧
    schulmonatTodesfall295 ⟨2004, 12, 31⟩ true = offen ∧ neuesBeitragsrecht300 (some ⟨2005, 12, 31⟩) = false ∧
    neuesBeitragsrecht300 (some ⟨2006, 1, 1⟩) = true ∧ wirksamNach300 true ⟨2006, 1, 1⟩ none = ja ∧
    bonus368 true (some ⟨2020, 12, 31⟩) 100 200 = 200 ∧ bonus368 true (some ⟨2021, 1, 1⟩) 100 200 = 100 ∧
    erstattung300 1955 ⟨2004, 12, 31⟩ true true false = some .vonAmtsWegen ∧
    erstattung300 1955 ⟨2004, 12, 31⟩ true false true = some .aufAntrag ∧
    erstattung300 1960 ⟨2004, 6, 1⟩ true false false = some .nochNicht ∧
    erstattung300 1960 ⟨2004, 6, 1⟩ false true true = none := by decide

end AustrianLawLean.BSVG.UebergangLeistung
