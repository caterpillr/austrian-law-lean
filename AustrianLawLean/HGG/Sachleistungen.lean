import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.HGG.Bezuege

/-!
# Heeresgebühren: Netzkarte, Auslandsübungszulage, Sachleistungen und Aufwandsersatz (§§ 8a, 10, 12 bis 15, 17 HGG 2001)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001,
Gesetzesnummer `20001214`: § 8a (`NOR40262488`), § 10 (`NOR40047502`), § 12 (`NOR40218280`), § 13 (`NOR40218281`), § 14
(`NOR40218282`), § 15 (`NOR40218283`), § 17 (`NOR40096125`). Zum Vergleich gelesen: die Fassung mit Stichtag 1. Jänner 2010
der §§ 10, 12 bis 15 und 17.

## Geltungsbeginn

Jede Funktion bekommt den Tag der Leistung (`stichtag`) und sagt für frühere Tage als den abgebildeten Wortlaut `none`:
§ 8a seit 1. 9. 2024 (§ 60 Abs 2x), § 10 seit 1. 1. 2004 (Abs 2b), § 17 Abs 4 seit 1. 1. 2008 (Abs 2i). Für §§ 12 Abs 1 bis
3, 13 Abs 1 bis 3, 14, 15 Abs 2 und 3, 17 Abs 2 und 3 stand derselbe Regelungsinhalt in der Fassung zum 1. 1. 2010; frühere
Tage sind nicht gelesen. § 12 Abs 5 gilt seit 1. 10. 2013 (Abs 2o), § 15 Abs 1 (eine Obergrenze für alle Dienstgrade) seit
1. 1. 2014 (Abs 2p), § 13 Abs 4 und § 15 Abs 4 seit 1. 12. 2019 (Abs 2t).

Zitate:
* **§ 8a (Satz 1):** „Wird Anspruchsberechtigten eine bundesweit gültige Netzkarte des öffentlichen Personenverkehrs zur
  Verfügung gestellt, so gelten die Ansprüche auf Fahrtkostenvergütung nach § 7 sowie die Ansprüche auf Freifahrt nach § 8
  als abgegolten.“
* **§ 10 Abs 1 (Satz 2):** „Diese Zulage gebührt unter Anwendung des Auslandszulagen- und -hilfeleistungsgesetzes (AZHG),
  BGBl. I Nr. 66/1999, mit der Maßgabe, dass Anspruchsberechtigten mit dem Dienstgrad Rekrut ein Sockelbetrag von neun
  Werteinheiten nach § 2 Abs. 3 AZHG zukommt.“
* **§ 12 Abs 2 (Satz 2):** „Die Leistung nach Z 1 gebührt ausschließlich beim erstmaligen Antritt des Grundwehrdienstes oder
  Ausbildungsdienstes.“
* **§ 12 Abs 3:** „Die Leibwäsche sowie die Gegenstände nach Abs. 2 gehen mit der Entlassung der Anspruchsberechtigten aus
  dem jeweiligen Wehrdienst in ihr Eigentum über.“
* **§ 13 Abs 3 (Satz 2 und 3, für Prüfungspersonen):** „Dieser Anspruch umfasst auch die Nächtigung unmittelbar vor dem ersten oder nach dem
  letzten Tag dieser Prüfung, sofern die An- oder Rückreise an diesen Tagen nicht zumutbar ist. Wird eine zur Verfügung
  gestellte Unterkunft nicht benützt, so gebührt kein Ersatz von Unterkunftskosten.“
* **§ 14 Abs 4 (letzter Satz):** „Ist diesen Personen die Teilnahme an der Verpflegung aus gesundheitlichen Gründen nicht
  zumutbar, so gebührt ihnen als Aufwandsersatz für ihre Verpflegung das Vierfache des Tageskostgeldes.“
* **§ 15 Abs 2:** „Verlassen Anspruchsberechtigte befehlsgemäß den Garnisonsort, so gebührt ihnen, sofern die Teilnahme an
  der Verpflegung nicht möglich ist, als Aufwandsersatz für ihre Verpflegung das Vierfache des Tageskostgeldes.“
* **§ 17 Abs 4 (Auszug):** „bis zur Höhe des dreifachen Bezugsansatzes zu ersetzen, wenn 1. nach Mitteilung der
  Staatsanwaltschaft das Ermittlungsverfahren eingestellt oder nach dem 11. Hauptstück der Strafprozessordnung 1975 (StPO),
  BGBl. Nr. 631, beendet oder 2. der Anspruchsberechtigte freigesprochen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VwGH 5. 11. 2020, Ra 2020/10/0055 (ECLI:AT:VWGH:2020:RA2020100055.L01): Wer den Grundwehrdienst leistet, hat nach § 13
  Abs 1 Anspruch auf unentgeltliche Unterbringung und nach § 14 Abs 1 auf unentgeltliche Verpflegung; dass er diese
  Leistungen (teilweise) nicht in Anspruch nimmt, begründet keinen Anspruch auf Mindestsicherung. Die Aussage betrifft die
  Tiroler Mindestsicherung; das Modell rechnet daraus nichts.
* Abgefragt am 25. 12. 2026: die Rechtssätze von OGH und VwGH zu ‚HGG 2001 §8a, §10, §12, §13, §14, §15, §17‘; Treffer nur
  zu §§ 13 und 14 (die genannte Entscheidung). Entscheidungstexte sind nicht durchsucht.

**Annahmen.** Der Bezugsansatz für § 17 Abs 4 ist eine Eingabe; welcher Tag maßgeblich ist (Tat, Antrag, Ersatz), sagt
der Text nicht. 2026 gilt ab 1. Juli 3 522,35 Euro, davor 3 409,83 Euro.

Die Person ist anspruchsberechtigt (§ 1 Abs 1) und die Zeit in die Dienstzeit einzurechnen (§ 2 Abs 1); bei
Desertion oder unerlaubter Abwesenheit gibt es die Leistungen des 3. Hauptstückes erst ab Stellung oder Aufgreifen (§ 2 Abs 2
Z 2), was die Funktionen nicht prüfen.

## Lesarten

0. § 12 Abs 2 letzter Satz: Ob ‚erstmalig‘ je Dienstart oder über Grundwehrdienst und Ausbildungsdienst zusammen zählt,
   ist offen; das Ergebnis hängt an der Eingabe.
1. § 8a: Abgegolten sind die Ansprüche nach § 7 und § 8 außer § 7 Abs 1 Z 2 und § 8 Abs 5 (Satz 2).
2. § 14 Abs 1: Aus besonders rücksichtswürdigen persönlichen Interessen „ist“ die Zustimmung zu erteilen, soweit Interessen
   des Dienstbetriebes nicht entgegenstehen; ohne solche Interessen sagt der Satz nichts (`offen`, nicht „nein“).
3. § 15 Abs 1: Übersteigt der Aufwand die Nächtigungsgebühr, kann ein Zuschuss nach § 13 Abs 7 der Reisegebührenvorschrift
   1955 dazukommen; dessen Höhe ist nicht modelliert.

**Weitergaben.** Funktionen, die nur eine Person, eine Konstante oder eine Eingabe zurückgeben, tragen allein den
Geltungstag ihrer Bestimmung (auch in `HGG/Gesundheit.lean`).

## Befunde

* Der Ersatz der Verteidigungskosten hat drei Ausgänge des Strafverfahrens, die zählen: Einstellung, Beendigung nach dem
  11. Hauptstück der StPO und Freispruch; nach einem Schuldspruch gibt es ihn nicht (`ausgang_zaehlt_gdw`).
* Die Gegenstände zur Kleidungspflege gibt es nur beim erstmaligen Antritt, die für den sonstigen persönlichen Bedarf
  auch später (`pflege_nur_erstmals`, Muster in `spaeter_nur_bedarf`).

## Nicht modelliert

* @nicht-modelliert 20001214/p12/abs4/satz1: Die Zuerkennung von Sachprämien ist Ermessen („kann“).
* @nicht-modelliert 20001214/p12/abs4/z1: Anlass des Ermessens.
* @nicht-modelliert 20001214/p12/abs4/z2: Anlass des Ermessens.
* @nicht-modelliert 20001214/p12/abs4/s1/satz1: Zuständigkeit des Bundesministers für die Zuerkennung.
* @nicht-modelliert 20001214/p14/abs1/satz4: Verordnungsermächtigung für die Höhe des Tageskostgeldes.
* @nicht-modelliert 20001214/p10/abs2: Auszahlung und Vorschuss nach §§ 12 und 14 AZHG, das nicht modelliert ist.
* Eine Einstellung oder Diversion erst nach Anklage nennt § 17 Abs 4 Z 1 nicht; dafür gibt es keine Eingabe.
* § 16 (Betreuungseinrichtungen): Zutritt und Preisbildung der Einrichtung, keine Ansprüche in Geld oder Frist.
* Die Höhe des Tageskostgeldes (Verordnung), der Verpflegs- und Sanitätszuschläge, der Nächtigungsgebühr und des Zuschusses
  nach der Reisegebührenvorschrift 1955 (Eingaben), die Werteinheiten des AZHG in Euro.


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8a, 10, 12 bis 15, 17 HGG 2001, VwGH Ra 2020/10/0055 | `netzkarte_laesst_zwei`, `pflege_nur_erstmals`, `verteidigung_hoechstens`

namespace AustrianLawLean.HGG.Sachleistungen

open Grundlagen Grundlagen.Datum Grundlagen.Wertung
open Grundlagen.Wertung.Wertung (ja nein offen)

/-! ## Geltungstage -/

def seit2001 : Datum := ⟨2001, 4, 1⟩
def seit2004 : Datum := ⟨2004, 1, 1⟩
def seit2008 : Datum := ⟨2008, 1, 1⟩
def seit2010 : Datum := ⟨2010, 1, 1⟩
def seit2013 : Datum := ⟨2013, 10, 1⟩
def seit2014 : Datum := ⟨2014, 1, 1⟩
def seit2019 : Datum := ⟨2019, 12, 1⟩
def seit2024 : Datum := ⟨2024, 9, 1⟩

/-- `some w`, wenn der Stichtag ab dem Beginn liegt, sonst `none` (‚die frühere Fassung ist nicht modelliert‘). -/
def ab (beginn stichtag : Datum) {α : Type} (w : α) : Option α := if le beginn stichtag then some w else none

theorem ab_vorher {α : Type} (b s : Datum) (w : α) (h : le b s = false) : ab b s w = none := by simp [ab, h]

/-! ## § 8a: bundesweit gültige Netzkarte -/

/-- Die Fahrtansprüche, die § 8a nennt oder ausnimmt. -/
inductive Fahrtanspruch where
  /-- Fahrtkostenvergütung nach § 7, außer Abs 1 Z 2. -/
  | verguetungP7
  /-- Fahrtkostenvergütung nach § 7 Abs 1 Z 2. -/
  | verguetungP7Abs1Z2
  /-- Freifahrt und Ersatz nach § 8, außer Abs 5. -/
  | freifahrtP8
  /-- Anspruch nach § 8 Abs 5. -/
  | freifahrtP8Abs5
  deriving DecidableEq, Repr

/-- § 8a: Gilt der Anspruch durch die zur Verfügung gestellte Netzkarte als abgegolten? `none` vor dem 1. 9. 2024.
    @key 20001214/p8a/t1/satz1
    @key 20001214/p8a/t1/satz2 -/
def abgegolten (stichtag : Datum) (netzkarte : Bool) (a : Fahrtanspruch) : Option Bool :=
  ab seit2024 stichtag (netzkarte && (a == .verguetungP7 || a == .freifahrtP8))

/-- Ohne Netzkarte ist nichts abgegolten; mit ihr bleiben die zwei in Satz 2 genannten Ansprüche. -/
theorem netzkarte_laesst_zwei (s : Datum) (h : le seit2024 s = true) (a : Fahrtanspruch) :
    abgegolten s false a = some false ∧
      (abgegolten s true a = some true ↔ a ≠ .verguetungP7Abs1Z2 ∧ a ≠ .freifahrtP8Abs5) := by
  cases a <;> simp [abgegolten, ab, h]

example : abgegolten ⟨2024, 8, 31⟩ true .verguetungP7 = none ∧ abgegolten ⟨2024, 9, 1⟩ true .verguetungP7 = some true ∧
    abgegolten ⟨2026, 7, 1⟩ true .freifahrtP8Abs5 = some false := by decide

/-! ## § 10: Auslandsübungszulage -/

/-- § 10 Abs 1: Gebührt die Auslandsübungszulage? Nur für die Dauer der Entsendung zu Übungen und Ausbildungsmaßnahmen nach
    § 1 Z 1 lit. d und Z 2 KSE-BVG (Eingabe).
    @key 20001214/p10/abs1 -/
def auslandsuebungszulage (stichtag : Datum) (entsendetZurUebung : Bool) : Option Bool :=
  ab seit2004 stichtag entsendetZurUebung

/-- § 10 Abs 1 (Satz 2): Sockelbetrag in Werteinheiten nach § 2 Abs 3 AZHG, den die Maßgabe für Rekruten festlegt. Für
    andere Dienstgrade steht die Zahl im AZHG (`none`). -/
def sockelWerteinheiten (stichtag : Datum) (rekrut : Bool) : Option Nat :=
  if le seit2004 stichtag && rekrut then some 9 else none

example : auslandsuebungszulage ⟨2003, 12, 31⟩ true = none ∧ auslandsuebungszulage ⟨2004, 1, 1⟩ true = some true ∧
    auslandsuebungszulage ⟨2026, 7, 1⟩ false = some false ∧ sockelWerteinheiten ⟨2026, 7, 1⟩ true = some 9 ∧
    sockelWerteinheiten ⟨2026, 7, 1⟩ false = none := by decide

/-! ## § 12: Ausstattung und Eigentum -/

/-- § 12 Abs 2 Z 1: Gegenstände zur Pflege der Kleidung. Nur beim erstmaligen Antritt des Grundwehrdienstes oder
    Ausbildungsdienstes; dann „nach Maßgabe militärischer Interessen“ (`interessen`).
    @key 20001214/p12/abs2/satz1
    @key 20001214/p12/abs2/z1
    @key 20001214/p12/abs2/s1 -/
def pflegegegenstaende (stichtag : Datum) (grundOderAusbildungsdienst erstmaligerAntritt : Bool) (interessen : Wertung := .offen) :
    Option Wertung :=
  ab seit2010 stichtag (if grundOderAusbildungsdienst && erstmaligerAntritt then interessen else nein)

/-- § 12 Abs 2 Z 2: Gegenstände für den sonstigen persönlichen Bedarf, nach Maßgabe militärischer Interessen.
    @key 20001214/p12/abs2/z2 -/
def bedarfsgegenstaende (stichtag : Datum) (interessen : Wertung := .offen) : Option Wertung :=
  ab seit2010 stichtag interessen

/-- Die Pflegegegenstände gibt es nur beim erstmaligen Antritt. -/
theorem pflege_nur_erstmals (s : Datum) (d e : Bool) (w : Wertung) (h : pflegegegenstaende s d e w = some ja) :
    d = true ∧ e = true ∧ w = ja := by
  unfold pflegegegenstaende ab at h
  split at h
  · cases d <;> cases e <;> simp_all
  · cases h

/-- Muster: beim zweiten Antritt keine Pflegegegenstände, der persönliche Bedarf bleibt. -/
theorem spaeter_nur_bedarf :
    pflegegegenstaende ⟨2026, 7, 1⟩ true false ja = some nein ∧ bedarfsgegenstaende ⟨2026, 7, 1⟩ ja = some ja ∧
    pflegegegenstaende ⟨2026, 7, 1⟩ true true ja = some ja ∧ pflegegegenstaende ⟨2026, 7, 1⟩ false true ja = some nein := by
  decide

/-- § 12 Abs 5 (Satz 1): Prüflinge haben nach Maßgabe militärischer Interessen Anspruch auf die für die Prüfung erforderlichen
    Gegenstände zur Bekleidung und für den sonstigen persönlichen Bedarf.
    @key 20001214/p12/abs5/satz1 -/
def pruefungsgegenstaende (stichtag : Datum) (interessen : Wertung := .offen) : Option Wertung := ab seit2013 stichtag interessen

example : pruefungsgegenstaende ⟨2026, 7, 1⟩ ja = some ja ∧ pruefungsgegenstaende ⟨2013, 9, 30⟩ ja = none := by decide

/-- Die Arten der ausgegebenen Gegenstände nach § 12 Abs 1, 2 und 5. -/
inductive Gegenstand where
  | waffe
  /-- Leibwäsche. -/
  | leibwaesche
  /-- Sonstige Bekleidungs- und Ausrüstungsgegenstände nach Abs 1. -/
  | ausruestung
  /-- Gegenstände nach Abs 2. -/
  | pflegeOderBedarf
  /-- Als Sachprämie nach Abs 4 zuerkannte Gegenstände. -/
  | sachpraemie
  /-- Gegenstände nach Abs 5 für die Eignungsprüfung. -/
  | pruefung
  deriving DecidableEq, Repr

/-- § 12 Abs 1, 3 und 5: Gehört der Gegenstand nach dem Ende (Entlassung aus dem Wehrdienst, beim Prüfungsgegenstand Abschluss
    der Prüfung) der Person? Die ausgegebenen Waffen, Bekleidungs- und Ausrüstungsgegenstände bleiben Eigentum des Bundes, außer
    der Leibwäsche. Sachprämien gehören der Person schon mit der Übergabe (Abs 4).
    @key 20001214/p12/abs4/s1/satz2
    @key 20001214/p12/abs1/satz2
    @nicht-modelliert 20001214/p12/abs1/satz1: Anspruch auf die militärisch erforderliche Ausstattung; ohne Betrag, Frist oder weitere Voraussetzung.
    @key 20001214/p12/abs3
    @key 20001214/p12/abs5/satz2 -/
def eigentumDerPerson (stichtag : Datum) : Gegenstand → Option Bool
  | .waffe => ab seit2010 stichtag false
  | .ausruestung => ab seit2010 stichtag false
  | .leibwaesche => ab seit2010 stichtag true
  | .pflegeOderBedarf => ab seit2010 stichtag true
  | .sachpraemie => ab seit2010 stichtag true
  | .pruefung => ab seit2013 stichtag true

example : eigentumDerPerson ⟨2026, 7, 1⟩ .waffe = some false ∧ eigentumDerPerson ⟨2026, 7, 1⟩ .ausruestung = some false ∧
    eigentumDerPerson ⟨2026, 7, 1⟩ .leibwaesche = some true ∧ eigentumDerPerson ⟨2026, 7, 1⟩ .pflegeOderBedarf = some true ∧
    eigentumDerPerson ⟨2013, 9, 30⟩ .pruefung = none ∧ eigentumDerPerson ⟨2013, 10, 1⟩ .pruefung = some true := by decide

/-! ## § 13: Unterbringung -/

/-- Wer eine Unterkunft unentgeltlich nützt (Abs 1 bis 3). Bedienstete nach Abs 4 haben keinen Anspruch, ihnen kann nur
    gegen Vergütung zugewiesen werden (`zuweisungGegenVerguetung`). -/
inductive Person where
  /-- Anspruchsberechtigte nach § 1 Abs 1. -/
  | anspruchsberechtigt
  /-- Außerhalb einer Wehrdienstleistung als Organ des Bundes in militärischen Angelegenheiten tätig (Abs 2). -/
  | organ
  /-- In einer verwaltungsbehördlichen Eignungsprüfung (Abs 3). -/
  | prueferling
  deriving DecidableEq, Repr

/-- Der Tag, für den eine Prüfungsperson übernachtet oder isst. -/
inductive Prueftag where
  | amTagVorher
  | waehrend
  | amTagNachher
  | sonst
  deriving DecidableEq, Repr

/-- § 13 Abs 1 und 2: Anspruchsberechtigte und Prüflinge haben Anspruch auf unentgeltliche Unterbringung; Organe dürfen eine zur
    Verfügung gestellte Unterkunft unentgeltlich benützen.
    @key 20001214/p13/abs1
    @key 20001214/p13/abs2 -/
def unentgeltlicheUnterkunft (stichtag : Datum) : Person → Option Bool
  | _ => ab seit2010 stichtag true

/-- § 13 Abs 3 (Satz 1 und 2): Umfasst der Anspruch der Prüfungsperson diese Nacht? Während der Prüfung stets; am Tag davor
    oder danach nur, wenn die Reise an diesem Tag nicht zumutbar ist.
    @key 20001214/p13/abs3/satz1
    @key 20001214/p13/abs3/satz2 -/
def pruefungsnacht (stichtag : Datum) (tag : Prueftag) (reiseZumutbar : Wertung := .offen) : Option Wertung :=
  ab seit2010 stichtag (match tag with
    | .waehrend => ja
    | .amTagVorher | .amTagNachher => reiseZumutbar.nicht
    | .sonst => nein)

/-- § 13 Abs 3 (Satz 3): Ein Prüfling, der die gestellte Unterkunft nicht benützt, bekommt keinen Ersatz von Unterkunftskosten.
    @key 20001214/p13/abs3/satz3 -/
def prueflingErsatzUnterkunft (stichtag : Datum) (unterkunftNichtBenuetzt : Bool) : Option Bool :=
  if le seit2010 stichtag && unterkunftNichtBenuetzt then some false else none

/-- Wem nach § 13 Abs 4 eine Unterkunft gegen Vergütung zugewiesen werden kann. -/
inductive Zuweisungskreis where
  /-- Soldaten in einem Dienstverhältnis nach § 1 Abs 3 Z 2 WG 2001. -/
  | soldatImDienstverhaeltnis
  /-- Sonstige im Zuständigkeitsbereich des Verteidigungsministers Dienst versehende Bedienstete. -/
  | bediensteter
  | andere
  deriving DecidableEq, Repr

/-- § 13 Abs 4: Diesen Bediensteten kann gegen angemessene Vergütung eine Unterkunft zugewiesen werden, wenn und solange dienstliche
    Gründe es erfordern. Für andere Personen sagt Abs 4 nichts (`none`). Es entsteht kein Bestandsverhältnis.
    @key 20001214/p13/abs4 -/
def zuweisungGegenVerguetung (stichtag : Datum) (kreis : Zuweisungskreis) (dienstlicheGruende : Wertung := .offen) : Option Wertung :=
  match kreis with
  | .andere => none
  | .soldatImDienstverhaeltnis | .bediensteter => ab seit2019 stichtag dienstlicheGruende

def bestandsverhaeltnisDurchZuweisung (stichtag : Datum) : Option Bool := ab seit2019 stichtag false

/-- Während der Prüfung ist die Nacht immer erfasst, daneben hängt sie allein an der Zumutbarkeit der Reise. -/
theorem pruefungsnacht_waehrend (s : Datum) (h : le seit2010 s = true) (w : Wertung) :
    pruefungsnacht s .waehrend w = some ja ∧ pruefungsnacht s .sonst w = some nein ∧
      pruefungsnacht s .amTagVorher nein = some ja ∧ pruefungsnacht s .amTagNachher ja = some nein := by
  simp [pruefungsnacht, ab, h, Wertung.nicht]

example : zuweisungGegenVerguetung ⟨2019, 11, 30⟩ .bediensteter ja = none ∧
    zuweisungGegenVerguetung ⟨2026, 7, 1⟩ .andere ja = none ∧
    zuweisungGegenVerguetung ⟨2026, 7, 1⟩ .soldatImDienstverhaeltnis nein = some nein ∧
    unentgeltlicheUnterkunft ⟨2026, 7, 1⟩ .anspruchsberechtigt = some true ∧ pruefungsnacht ⟨2026, 7, 1⟩ .amTagVorher = some offen ∧
    prueflingErsatzUnterkunft ⟨2026, 7, 1⟩ true = some false ∧ prueflingErsatzUnterkunft ⟨2026, 7, 1⟩ false = none ∧
    zuweisungGegenVerguetung ⟨2026, 7, 1⟩ .bediensteter ja = some ja ∧ bestandsverhaeltnisDurchZuweisung ⟨2026, 7, 1⟩ = some false := by
  decide

/-! ## § 14: Verpflegung -/

/-- § 14 Abs 1 (Satz 2 und 3): Nimmt ein Anspruchsberechtigter nicht an der Verpflegung teil, gebührt das Tageskostgeld nur mit
    Zustimmung der militärischen Dienststelle. Aus besonders rücksichtswürdigen Interessen ist sie zu erteilen, soweit nicht
    Interessen des Dienstbetriebes entgegenstehen; sonst sagt der Text nichts (`offen`, Lesart 2).
    @key 20001214/p14/abs1/satz3 -/
def zustimmungZuErteilen (stichtag : Datum) (ruecksichtswuerdig entgegen : Wertung) : Option Wertung :=
  ab seit2010 stichtag (match ruecksichtswuerdig with
    | .ja => entgegen.nicht
    | .nein | .offen => offen)

/-- § 14 Abs 1 (Satz 1 und 2) und Abs 2 Satz 1: Anspruch auf Verpflegung oder, bei Nichtteilnahme mit Zustimmung, auf das
    Tageskostgeld in Cent. Ohne Zustimmung gibt es keines.
    @key 20001214/p14/abs1/satz1
    @key 20001214/p14/abs1/satz2 -/
def tageskostgeld (stichtag : Datum) (nimmtTeil zustimmung : Bool) (satz : Nat) : Option Nat :=
  ab seit2010 stichtag (if !nimmtTeil && zustimmung then satz else 0)

/-- § 14 Abs 2: Verpflegszuschläge bei außergewöhnlicher körperlicher Beanspruchung; Sanitätszuschläge, soweit es die Rücksicht auf
    den Gesundheitszustand der Truppe erfordert.
    @key 20001214/p14/abs2 -/
def verpflegszuschlag (stichtag : Datum) (aussergewoehnlicheBeanspruchung : Wertung) : Option Wertung :=
  ab seit2010 stichtag aussergewoehnlicheBeanspruchung

def sanitaetszuschlag (stichtag : Datum) (gesundheitErfordert : Wertung) : Option Wertung := ab seit2010 stichtag gesundheitErfordert

example : verpflegszuschlag ⟨2026, 7, 1⟩ ja = some ja ∧ sanitaetszuschlag ⟨2026, 7, 1⟩ offen = some offen := by decide

/-- § 14 Abs 3: Organe dürfen unentgeltlich an der Verpflegung teilnehmen.
    @key 20001214/p14/abs3 -/
def organDarfUnentgeltlichTeilnehmen (stichtag : Datum) : Option Bool := ab seit2010 stichtag true

/-- § 14 Abs 4: `.amTagVorher` meint das Abendessen vor dem ersten, `.amTagNachher` das Frühstück nach dem letzten Prüfungstag;
    andere Mahlzeiten dieser Tage sind nicht erfasst. Ein Prüfling hat Anspruch auf Verpflegung, auch auf das Abendessen vor dem ersten und das Frühstück nach dem
    letzten Tag, wenn die Reise an diesen Tagen nicht zumutbar ist.
    @key 20001214/p14/abs4/satz1
    @key 20001214/p14/abs4/satz2 -/
def pruefungsmahlzeit (stichtag : Datum) (tag : Prueftag) (reiseZumutbar : Wertung := .offen) : Option Wertung :=
  ab seit2010 stichtag (match tag with
    | .waehrend => ja
    | .amTagVorher | .amTagNachher => reiseZumutbar.nicht
    | .sonst => nein)

/-- § 14 Abs 4 (letzter Satz): Ist dem Prüfling die Teilnahme aus gesundheitlichen Gründen nicht zumutbar, gebührt das
    Vierfache des Tageskostgeldes (Cent).
    @key 20001214/p14/abs4/satz3 -/
def pruefungsersatz (stichtag : Datum) (teilnahmeGesundheitlichUnzumutbar : Bool) (satz : Nat) : Option Nat :=
  ab seit2010 stichtag (if teilnahmeGesundheitlichUnzumutbar then 4 * satz else 0)

example : zustimmungZuErteilen ⟨2026, 7, 1⟩ ja nein = some ja ∧ zustimmungZuErteilen ⟨2026, 7, 1⟩ ja ja = some nein ∧
    zustimmungZuErteilen ⟨2026, 7, 1⟩ nein nein = some offen ∧ tageskostgeld ⟨2026, 7, 1⟩ false true 500 = some 500 ∧
    tageskostgeld ⟨2026, 7, 1⟩ false false 500 = some 0 ∧ tageskostgeld ⟨2026, 7, 1⟩ true true 500 = some 0 ∧
    tageskostgeld ⟨2009, 12, 31⟩ false true 500 = none ∧ organDarfUnentgeltlichTeilnehmen ⟨2026, 7, 1⟩ = some true ∧
    pruefungsmahlzeit ⟨2026, 7, 1⟩ .amTagNachher nein = some ja ∧ pruefungsersatz ⟨2026, 7, 1⟩ true 500 = some 2000 ∧
    pruefungsersatz ⟨2026, 7, 1⟩ false 500 = some 0 := by decide

/-! ## § 15: Verlassen des Garnisonsortes -/

/-- Unterkunftsersatz nach § 15 Abs 1: `sicher` Cent; `zuschussMoeglich`, wenn der Aufwand die Nächtigungsgebühr übersteigt
    (Zuschuss nach § 13 Abs 7 RGV, Lesart 3). -/
structure Unterkunftsersatz where
  sicher : Nat
  zuschussMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 3: Ersatz des tatsächlichen, unvermeidbaren Aufwands (Cent) für eine Unterkunft außerhalb des
    Garnisonsortes, höchstens in Höhe der Nächtigungsgebühr; nur bei befehlsgemäßem Verlassen und wenn keine Unterkunft
    zugewiesen werden kann. Während der Entsendung zu Übungen nach KSE-BVG entfällt er. `none` vor dem 1. 1. 2014.
    @key 20001214/p15/abs1/satz1
    @key 20001214/p15/abs1/satz2
    @key 20001214/p15/abs1/satz3
    @key 20001214/p15/abs3 -/
def unterkunftsersatz (stichtag : Datum) (befehlsgemaessFort zuweisungMoeglich entsendet : Bool)
    (aufwand naechtigungsgebuehr : Nat) : Option Unterkunftsersatz :=
  ab seit2014 stichtag (if befehlsgemaessFort && !zuweisungMoeglich && !entsendet then
    ⟨min aufwand naechtigungsgebuehr, decide (naechtigungsgebuehr < aufwand)⟩ else ⟨0, false⟩)

/-- § 15 Abs 2 und 3: Verpflegungsersatz (Cent): das Vierfache des Tageskostgeldes und der Wert allfälliger Zuschläge.
    @key 20001214/p15/abs2/satz1
    @key 20001214/p15/abs2/satz2 -/
def verpflegungsersatz (stichtag : Datum) (befehlsgemaessFort teilnahmeMoeglich entsendet : Bool) (satz zuschlaege : Nat) :
    Option Nat :=
  ab seit2010 stichtag (if befehlsgemaessFort && !teilnahmeMoeglich && !entsendet then 4 * satz + zuschlaege else 0)

/-- § 15 Abs 4: Vergütung der Reisekosten (Cent) in der Höhe, die bei Benützung der Eisenbahn anfiele, wenn kein
    Transportmittel kostenlos zur Verfügung steht und kein ungerechtfertigter Aufwand entsteht (`bahnkosten` ist der Betrag
    nach § 7 RGV ohne solchen Aufwand).
    @key 20001214/p15/abs4 -/
def reisekosten (stichtag : Datum) (befehlsgemaessFort kostenlosesTransportmittel : Bool) (bahnkosten : Nat) : Option Nat :=
  ab seit2019 stichtag (if befehlsgemaessFort && !kostenlosesTransportmittel then bahnkosten else 0)

/-- Der sichere Unterkunftsersatz übersteigt nie die Nächtigungsgebühr und nie den Aufwand. -/
theorem unterkunft_hoechstens (s : Datum) (b z e : Bool) (a g : Nat) (u : Unterkunftsersatz)
    (h : unterkunftsersatz s b z e a g = some u) : u.sicher ≤ g ∧ u.sicher ≤ a := by
  unfold unterkunftsersatz ab at h
  split at h
  · split at h <;> (cases h; dsimp; omega)
  · cases h

/-- Während der Entsendung zu Übungen nach dem KSE-BVG entfallen Unterkunfts- und Verpflegungsersatz. -/
theorem entsendung_entfaellt (s : Datum) (h : le seit2014 s = true) (h' : le seit2010 s = true) (b z t : Bool) (a g sa zu : Nat) :
    unterkunftsersatz s b z true a g = some ⟨0, false⟩ ∧ verpflegungsersatz s b t true sa zu = some 0 := by
  simp [unterkunftsersatz, verpflegungsersatz, ab, h, h']

example : unterkunftsersatz ⟨2026, 7, 1⟩ true false false 9000 7000 = some ⟨7000, true⟩ ∧
    unterkunftsersatz ⟨2026, 7, 1⟩ true false false 7000 7000 = some ⟨7000, false⟩ ∧
    unterkunftsersatz ⟨2026, 7, 1⟩ true true false 9000 7000 = some ⟨0, false⟩ ∧
    unterkunftsersatz ⟨2013, 12, 31⟩ true false false 9000 7000 = none ∧
    verpflegungsersatz ⟨2026, 7, 1⟩ true false false 500 150 = some 2150 ∧
    verpflegungsersatz ⟨2026, 7, 1⟩ false false false 500 150 = some 0 ∧
    reisekosten ⟨2026, 7, 1⟩ true false 1890 = some 1890 ∧ reisekosten ⟨2026, 7, 1⟩ true true 1890 = some 0 := by decide

/-! ## § 17: Sonstiger Aufwandsersatz -/

/-- § 17 Abs 1: Versicherungskosten (Cent) trägt der Bund, wenn die Verwendung bei einem Beamten einen Anspruch nach § 20 Abs 1 GehG
    auf Ersatz des Versicherungsaufwandes begründen würde (Wertung) und die Kosten notwendigerweise erwachsen.
    @key 20001214/p17/abs1 -/
def versicherungskosten (stichtag : Datum) (beamterHaetteAnspruch notwendig : Wertung) (kosten : Nat) : Option (Option Nat) :=
  ab seit2010 stichtag (match beamterHaetteAnspruch.und notwendig with
    | .ja => some kosten
    | .nein => some 0
    | .offen => none)

example : versicherungskosten ⟨2026, 7, 1⟩ ja ja 900 = some (some 900) ∧ versicherungskosten ⟨2026, 7, 1⟩ nein ja 900 = some (some 0) ∧
    versicherungskosten ⟨2026, 7, 1⟩ offen ja 900 = some none := by decide

/-- § 17 Abs 2: Mehraufwand (Cent), wenn eine Dienstfreistellung aus dienstlichen Gründen befehlsgemäß nicht angetreten oder
    fortgesetzt werden kann.
    @key 20001214/p17/abs2 -/
def freistellungsMehraufwand (stichtag : Datum) (dienstlichVerhindert : Bool) (mehraufwand : Nat) : Option Nat :=
  ab seit2010 stichtag (if dienstlichVerhindert then mehraufwand else 0)

/-- § 17 Abs 3: Notwendige Aufwendungen (Cent) für die zwingend erforderlichen Beweismittel im Eignungsverfahren.
    @key 20001214/p17/abs3 -/
def beweismittelersatz (stichtag : Datum) (zwingendErforderlich : Wertung) (kosten : Nat) : Option (Option Nat) :=
  ab seit2010 stichtag (match zwingendErforderlich with
    | .ja => some kosten
    | .nein => some 0
    | .offen => none)

/-- Ausgang des Strafverfahrens, für das der Soldat Verteidigungskosten hatte. -/
inductive Ausgang where
  /-- Einstellung des Ermittlungsverfahrens nach Mitteilung der Staatsanwaltschaft. -/
  | eingestellt
  /-- Beendigung des Ermittlungsverfahrens nach dem 11. Hauptstück der StPO (Rücktritt von der Verfolgung). Ein Rücktritt erst
      durch das Gericht nach Anklage ist damit nicht gemeint und hat keine Eingabe. -/
  | diversion
  | freispruch
  | schuldspruch
  | anhaengig
  deriving DecidableEq, Repr

/-- § 17 Abs 4 Z 1 und 2: die Ausgänge, die den Ersatz tragen.
    @key 20001214/p17/abs4/z1
    @key 20001214/p17/abs4/z2
    @key 20001214/p17/abs4/s1 -/
def Ausgang.zaehlt : Ausgang → Bool
  | .eingestellt | .diversion | .freispruch => true
  | .schuldspruch | .anhaengig => false

theorem ausgang_zaehlt_gdw (a : Ausgang) : a.zaehlt = true ↔ a = .eingestellt ∨ a = .diversion ∨ a = .freispruch := by
  cases a <;> simp [Ausgang.zaehlt]

/-- § 17 Abs 4: Ersatz (Cent) der notwendigen, nachweislich entstandenen Verteidigungskosten auf Antrag, höchstens das
    Dreifache des Bezugsansatzes. Voraussetzung ist eine Anzeige wegen des Verdachts einer in Ausübung des Dienstes
    begangenen gerichtlich strafbaren Handlung und ein Ausgang nach Z 1 oder 2. `none` vor dem 1. 1. 2008.
    @key 20001214/p17/abs4/satz1 -/
def verteidigungskosten (stichtag : Datum) (anzeigeDienstlich antrag : Bool) (ausgang : Ausgang) (notwendigeKosten bezugsansatz : Nat) :
    Option Nat :=
  ab seit2008 stichtag (if anzeigeDienstlich && antrag && ausgang.zaehlt then min notwendigeKosten (3 * bezugsansatz) else 0)

theorem verteidigung_hoechstens (s : Datum) (a b : Bool) (x : Ausgang) (k r n : Nat)
    (h : verteidigungskosten s a b x k r = some n) : n ≤ 3 * r ∧ n ≤ k := by
  unfold verteidigungskosten ab at h
  split at h
  · split at h <;> (cases h; omega)
  · cases h

/-- Mit dem ab 1. 7. 2026 festgestellten Bezugsansatz (3 522,35 Euro, BGBl. II Nr. 220/2026) liegt die Grenze bei 10 567,05 Euro,
    mit dem ab 1. 1. 2025 festgestellten (3 409,83 Euro) bei 10 229,49 Euro. -/
example : verteidigungskosten ⟨2026, 7, 1⟩ true true .freispruch 2000000 HGG.Bezuege.feststellung2026.bezugsansatz =
    some 1056705 ∧ verteidigungskosten ⟨2026, 6, 30⟩ true true .freispruch 2000000 HGG.Bezuege.feststellung2025.bezugsansatz =
    some 1022949 ∧ verteidigungskosten ⟨2026, 7, 1⟩ true true .diversion 100000 352235 = some 100000 ∧
    verteidigungskosten ⟨2026, 7, 1⟩ true true .schuldspruch 100000 352235 = some 0 ∧
    verteidigungskosten ⟨2026, 7, 1⟩ true false .freispruch 100000 352235 = some 0 ∧
    verteidigungskosten ⟨2007, 12, 31⟩ true true .freispruch 100000 352235 = none ∧
    freistellungsMehraufwand ⟨2026, 7, 1⟩ true 3000 = some 3000 ∧
    beweismittelersatz ⟨2026, 7, 1⟩ offen 3000 = some none ∧ beweismittelersatz ⟨2026, 7, 1⟩ ja 3000 = some (some 3000) := by
  decide

/-- Erster Tag der Geltung; ohne Angabe zu den dienstlichen Gründen ist offen. -/
example : zuweisungGegenVerguetung ⟨2019, 12, 1⟩ .bediensteter ja = some ja ∧
    zuweisungGegenVerguetung ⟨2026, 7, 1⟩ .bediensteter = some offen := by decide

end AustrianLawLean.HGG.Sachleistungen
