import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.VBG.LehrpersonenPflichten
import AustrianLawLean.VBG.PaedagogischerDienst

/-!
# Vertragsbedienstete des Bundes: Übergangsregeln des § 100 VBG, die heute noch jemanden treffen

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 100 (`NOR40277177`).

Fassung: RIS, CC BY 4.0. Vertragsbedienstetengesetz 1948, ergänzend gelesen, historisch (Wortlaut, auf den § 100 verweist):
§ 46 (`NOR12110537`), § 48v (`NOR40249733`), § 48w (`NOR40249735`).

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948, ergänzend gelesen:
§ 38 (`NOR40274585`), § 40a (`NOR40277175`).

Personenkreis: Vertragsbedienstete des Bundes, meist Vertragslehrpersonen und Bedienstete des Schulqualitätsmanagements, je Regel genannt. Beamtinnen und
Beamte, Landes- und Gemeindebedienstete sind nicht erfasst.

Zitate:
* **§ 100 Abs 57 Schlussteil VBG:** „Auf Vertragslehrpersonen des Entlohnungsschemas II L, deren Dienstverhältnis vor dem 1. Jänner 2011 begonnen hat, ist § 46 Abs. 7 weiterhin in der Fassung vom 30. Dezember 2010 anzuwenden.“
* **§ 46 Abs 7 VBG (Fassung vom 30. Dezember 2010):** „Den weiblichen Vertragslehrern gebühren für die Zeit, während der sie nach § 3 Abs. 1 bis 3 und § 5 Abs. 1 des Mutterschutzgesetzes 1979 nicht beschäftigt werden dürfen, keine Bezüge, wenn die laufenden Barleistungen des Sozialversicherungsträgers für diese Zeit die Höhe der vollen Bezüge erreichen; ist dies nicht der Fall, so gebührt ihnen eine Ergänzung auf die vollen Bezüge. Die Zeit, für die nach den angeführten Bestimmungen ein Beschäftigungsverbot besteht, gilt nicht als Dienstverhinderung im Sinne des Abs. 2.“
* **§ 100 Abs 67 Schlussteil Satz 3 VBG:** „Die Nichterfüllung der Voraussetzungen gemäß § 38 Abs. 2 Z 2 steht bis zum Ablauf des 31. August 2029 einer Einreihung in die Entlohnungsgruppe pd nicht entgegen, wenn die Vertragslehrperson sich verpflichtet, das Masterstudium innerhalb von acht Jahren berufsbegleitend zu absolvieren.“
* **§ 100 Abs 85 Z 4 Satz 2 VBG:** „Auf eine Vertragsbedienstete oder einen Vertragsbediensteten des Schulqualitätsmanagements, die oder der vor dem 1. Jänner 2024 einen Anspruch auf die Dienstzulage gemäß § 48v Abs. 7 begründet hat, sind der § 48v Abs. 7 und der § 48w Abs. 4 in der bis zum 31. Dezember 2023 geltenden Fassung weiterhin anzuwenden.“
* **§ 100 Abs 99a Satz 1 VBG:** „Auf eine Vertragslehrperson, die vor dem 1. September 2022 gemäß § 38 Abs. 3 oder Abs. 3a dem Entlohnungsschema pd zugeordnet worden ist, ist § 38 Abs. 3 und Abs. 3a in der bis zum 31. August 2022 geltenden Fassung weiter anzuwenden.“
* **§ 100 Abs 103 VBG:** „haben die vorgesehene pädagogisch-didaktische Ausbildung über 90 ECTS-Anrechnungspunkte bis zum Ablauf des 31. August 2030 erfolgreich zu absolvieren.“
* **§ 100 Abs 107 Satz 1 VBG:** „dürfen mit der Zustimmung der Vertragslehrperson bis zum Schuljahr 2026/2027 abweichend von § 40a Abs. 2 Z 1 auch Vertragslehrpersonen im Entlohnungsschema pd für höchstens vier zu haltende Wochenstunden in der individuellen Lernzeit oder dem Freizeitteil eingesetzt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: RIS Justiz, Rechtssätze zu § 100 VBG, ein Treffer:
* **RS0134598** (8 ObA 42/23v, 8 ObA 43/23s): »Die Übergangsbestimmung des § 100 Abs 94 Z 8 VBG idF BGBl I Nr 137/2022 ist dahin auszulegen, dass die geltende Fassung des § 26 Abs 3 VBG nicht auf solche Dienstverhältnisse anzuwenden ist, bei denen die Feststellung der anrechenbaren Vordienstzeiten bereits vor Inkrafttreten der Neufassung am 1. 1. 2021 erfolgen hätte müssen.« Betrifft die Vordienstzeiten (§ 26, siehe `VBG.Besoldungsdienstalter`, das nur die geltende Fassung rechnet); hier nicht gerechnet.

VwGH und VfGH nicht abgefragt.

## Annahmen

* Abs 107: „bis zum Schuljahr 2026/2027“ schließt dieses Schuljahr ein (Gegenlesart: nur bis davor).
* Abs 103 und Abs 67: Die Ausbildung und die Einreihung haben Stichtage; ein Wochenende verschiebt sie nicht (31. August 2030 ist ein Samstag; Gegenlesart: bis Montag, 2. September).
* Abs 85 Z 4: Referenzbetrag nach § 3 Abs 4 GehG ist Eingabe; Rundung auf ganze Cent (§ 18 Abs 3).
* Abs 67 Satz 3: Die übrigen Voraussetzungen des § 38 Abs 2 sind wie dort zu erfüllen; nur der fehlende Master steht nicht entgegen.

## Mutation

Die Überlebenden in `einreihungTrotzFehlendemMaster` ändern Argumente der Lehrbefähigung, die bei festem Master ohne Religion, Umweltstudium und Anlage 1 nichts bewirken: gleichwertig.

## Nicht modelliert

Der Rest des § 100 ordnet das Inkrafttreten und Außerkrafttreten der Novellen oder betrifft abgeschlossene Fälle:
@nicht-modelliert 10008115/p100/abs1-10: Inkrafttreten der Novellen 1993 bis 2005 und befristete Übergänge daraus (Rahmenzeiten bis 2007, Erklärungen bis 2008), abgeschlossen
@nicht-modelliert 10008115/p100/abs12-29: Inkrafttreten der Novellen 1993 bis 2005 und befristete Übergänge daraus (Rahmenzeiten bis 2007, Erklärungen bis 2008), abgeschlossen
@nicht-modelliert 10008115/p100/abs31-42: Inkrafttreten der Novellen 1993 bis 2005 und befristete Übergänge daraus (Rahmenzeiten bis 2007, Erklärungen bis 2008), abgeschlossen
@nicht-modelliert 10008115/p100/abs44-46: Inkrafttreten 2006 bis 2010 und abgelaufene Übergänge (Karenzurlaube ab 2009, Erklärungen bis 31. März 2010)
@nicht-modelliert 10008115/p100/abs48-56: Inkrafttreten 2006 bis 2010 und abgelaufene Übergänge (Karenzurlaube ab 2009, Erklärungen bis 31. März 2010)
@nicht-modelliert 10008115/p100/abs57/satz1: Inkrafttreten (Budgetbegleitgesetz 2011)
@nicht-modelliert 10008115/p100/abs57/z1: Inkrafttreten
@nicht-modelliert 10008115/p100/abs57/z2: Inkrafttreten
@nicht-modelliert 10008115/p100/abs58-66: Inkrafttreten 2011 bis 2013; Übergang der Kündigungen 2011/2012 (Abs 60) abgelaufen
@nicht-modelliert 10008115/p100/abs68-82: Inkrafttreten 2014 bis 2018; Antragsfristen und Besoldungsübergang 2015 abgeschlossen
@nicht-modelliert 10008115/p100/abs84: Inkrafttreten 1. August 2018
@nicht-modelliert 10008115/p100/abs86-98: Inkrafttreten 2019 bis 2021, COVID-Befristungen (§§ 27e Abs 1a, 29p, 35a) und Übergänge 2020, abgelaufen; Abs 94 Z 8 siehe „Rechtsprechung“
@nicht-modelliert 10008115/p100/abs99a/satz2: Antrag auf Zuordnung nach § 38 Abs 3a, Frist mit 31. August 2025 abgelaufen
@nicht-modelliert 10008115/p100/abs99a/satz3: Wirksamkeit dieser Anträge, abgelaufen
@nicht-modelliert 10008115/p100/abs99a/satz4: Antragsfrist 31. August 2025, abgelaufen
@nicht-modelliert 10008115/p100/abs67/satz1: Inkrafttreten und Außerkrafttreten (Dienstrechts-Novelle 2013)
@nicht-modelliert 10008115/p100/abs67/z1: Inkrafttreten und Außerkrafttreten (Dienstrechts-Novelle 2013)
@nicht-modelliert 10008115/p100/abs67/z2: Inkrafttreten und Außerkrafttreten (Dienstrechts-Novelle 2013)
@nicht-modelliert 10008115/p100/abs67/s1/satz1: Inkrafttreten und Außerkrafttreten (Dienstrechts-Novelle 2013)
@nicht-modelliert 10008115/p100/abs67/s1/satz2: Festlegung für im Schuljahr 2014/2015 Aufgenommene, abgeschlossen
@nicht-modelliert 10008115/p100/abs67/s1/satz6: Rückwirkung der Zuordnung nach Satz 5 während der ersten sechs Monate: Beginn dieser Monate und Wirkung eines späteren Antrags sind dem Text nicht zu entnehmen
@nicht-modelliert 10008115/p100/abs83/satz1: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z1: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z2: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z3: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z4: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z5: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z6: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z7: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z8: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z9/satz1: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z10: Inkrafttreten (Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs83/z9/satz3: Wirksamkeit der Neubemessung mit dem Datum der letzten Bemessung nach § 15 Abs 1 Z 1 bis 3 (ein Datum aus dem Verwaltungsakt)
@nicht-modelliert 10008115/p100/abs85/satz1: Inkrafttreten und Außerkrafttreten (2. Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs85/z1: Inkrafttreten und Außerkrafttreten (2. Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs85/z2: Inkrafttreten und Außerkrafttreten (2. Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs85/z3: Inkrafttreten und Außerkrafttreten (2. Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs85/z4/satz1: Inkrafttreten und Außerkrafttreten (2. Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs85/z5: Inkrafttreten und Außerkrafttreten (2. Dienstrechts-Novelle 2018)
@nicht-modelliert 10008115/p100/abs99: Inkrafttreten (§ 29p Abs 5)
@nicht-modelliert 10008115/p100/abs100/satz1: Inkrafttreten (Dienstrechts-Novelle 2022)
@nicht-modelliert 10008115/p100/abs100/z3: Inkrafttreten (Dienstrechts-Novelle 2022)
@nicht-modelliert 10008115/p100/abs100/z4: Inkrafttreten (Dienstrechts-Novelle 2022)
@nicht-modelliert 10008115/p100/abs100/z5: Inkrafttreten (Dienstrechts-Novelle 2022)
@nicht-modelliert 10008115/p100/abs100/z1: Neueinstufung nach § 94b (Übergangsabschnitt, gesondertes Paket)
@nicht-modelliert 10008115/p100/abs108: Inkrafttreten (§ 29p Abs 5)
@nicht-modelliert 10008115/p100/abs101: Auswahlverfahren für Anstellungen ab dem Schuljahr 2023/24, überholt
@nicht-modelliert 10008115/p100/abs102: Induktionsphase, die vor 2022/23 begonnen wurde, abgeschlossen
@nicht-modelliert 10008115/p100/abs104: Einführende Lehrveranstaltungen 2022/23, abgeschlossen
@nicht-modelliert 10008115/p100/abs105: Sommerschule 2022, abgeschlossen
@nicht-modelliert 10008115/p100/abs106: Klassenvorstand in der Induktionsphase 2022/23, abgeschlossen
@nicht-modelliert 10008115/p100/abs108a: Inkrafttreten 2023
@nicht-modelliert 10008115/p100/abs109: Inkrafttreten (2. Dienstrechts-Novelle 2022)
@nicht-modelliert 10008115/p100/abs111-121: Inkrafttreten 2023 bis 2026; Antragsfrist Vorbildungsausgleich bis 31. Dezember 2023 (Abs 111) und Anrechnungsfrist bis 31. Dezember 2026 (Abs 115 Z 9) abgelaufen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 100 VBG (laufende Übergangsregeln: II L, Master bis 2029, Schulqualitätsmanagement, Ausbildung bis 2030), OGH RS0134598 | `vbg_ii_l_altbestand_ergaenzung_nie_ueber_bezuege`

namespace AustrianLawLean.VBG.Uebergangsrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GehG.Bezuege (rundeKaufm)

/-! ## Mutterschutz im Schema II L (Abs 57) -/

/-- § 100 Abs 57 Schlussteil: Gilt für eine Lehrperson noch § 46 Abs 7 in der Fassung vom 30. Dezember 2010?
    @key 10008115/p100/abs57/s1 -/
def altfassung46 (schemaIIL : Bool) (beginn : Datum) : Bool := schemaIIL && Datum.lt beginn ⟨2011, 1, 1⟩

/-- Alter § 46 Abs 7: Ergänzung im Beschäftigungsverbot auf die vollen Bezüge (Cent), wenn die laufenden Barleistungen der Sozialversicherung
    darunter liegen; `none`: die Altfassung gilt nicht oder kein Verbot.
    @key 10008115/p100/abs57/s1 -/
def mutterschutzErgaenzung (altfassung beschaeftigungsverbot : Bool) (vollbezuege barleistungen : Nat) : Option Nat :=
  if altfassung && beschaeftigungsverbot then some (vollbezuege - barleistungen) else none

/-- Befund: Ergänzung und Barleistung zusammen erreichen höchstens die vollen Bezüge, wenn die Barleistung darunter liegt. -/
theorem vbg_ii_l_altbestand_ergaenzung_nie_ueber_bezuege (v b z : Nat) (h : mutterschutzErgaenzung true true v b = some z) : z ≤ v := by
  simp [mutterschutzErgaenzung] at h
  omega

example : altfassung46 true ⟨2010, 12, 31⟩ = true ∧ altfassung46 true ⟨2011, 1, 1⟩ = false ∧ altfassung46 false ⟨2005, 9, 1⟩ = false ∧
    mutterschutzErgaenzung true true 300000 250000 = some 50000 ∧ mutterschutzErgaenzung true true 300000 310000 = some 0 ∧
    mutterschutzErgaenzung false true 300000 250000 = none ∧ mutterschutzErgaenzung true false 300000 250000 = none := by decide

/-! ## Vertragslehrpersonen pd (Abs 67, 99a, 103) -/

/-- § 100 Abs 67 Satz 3: Steht der fehlende Lehramts-Master einer Einreihung in pd nicht entgegen, weil sich die Lehrperson zum Nachholen binnen acht
    Jahren verpflichtet? Nur in Gegenständen der Allgemeinbildung (§ 38 Abs 2), bis 31. August 2029; die übrigen Voraussetzungen des § 38 Abs 2 müssen erfüllt sein (Bachelor, bei Praxislehrpersonen die
    Lehrpraxis). `false` heißt nur, dass dieser Weg nicht offen steht, nicht, dass keine Einreihung möglich ist (etwa nach § 38 Abs 3).
    @key 10008115/p100/abs67/s1/satz3 -/
def einreihungTrotzFehlendemMaster (bachelorEcts : Nat) (praxislehrperson : Bool) (lehrpraxisMonate : Nat) (verpflichtung : Bool)
    (stichtag : Datum) : Bool :=
  VBG.PaedagogischerDienst.lehrbefaehigungAllgemein bachelorEcts 60 0 false 0 0 false false praxislehrperson lehrpraxisMonate &&
    verpflichtung && Datum.le stichtag ⟨2029, 8, 31⟩

set_option maxRecDepth 100000 in
example : einreihungTrotzFehlendemMaster 180 false 0 true ⟨2029, 8, 31⟩ = true ∧ einreihungTrotzFehlendemMaster 180 false 0 true ⟨2029, 9, 1⟩ = false ∧
    einreihungTrotzFehlendemMaster 179 false 0 true ⟨2027, 1, 2⟩ = false ∧ einreihungTrotzFehlendemMaster 180 false 0 false ⟨2027, 1, 2⟩ = false ∧
    einreihungTrotzFehlendemMaster 180 true 12 true ⟨2027, 1, 2⟩ = true ∧ einreihungTrotzFehlendemMaster 180 true 11 true ⟨2027, 1, 2⟩ = false := by decide

/-- § 100 Abs 67 Satz 4: Werden an einer Praxisschule die Zuordnungsvoraussetzungen durch eine Lehrbefähigung für eine andere Schulart erfüllt?
    Bis zum Ende des Schuljahres 2028/2029 (`schuljahr` = Jahr des Beginns), wenn keine Person mit der passenden Befähigung verfügbar ist oder sich die
    Person als besonders geeignet erweist. `offen`: Diese Regel erfasst den Fall nicht.
    @key 10008115/p100/abs67/s1/satz4 -/
def praxisschuleAndereSchulart (schuljahr : Nat) (andereSchulartBefaehigung keinePersonVerfuegbar : Bool) (besondersGeeignet : Wertung) : Wertung :=
  if 2028 < schuljahr || !andereSchulartBefaehigung then .offen
  else if keinePersonVerfuegbar then .ja else besondersGeeignet

example : praxisschuleAndereSchulart 2028 true true .nein = .ja ∧ praxisschuleAndereSchulart 2028 true false .ja = .ja ∧
    praxisschuleAndereSchulart 2027 true false .nein = .nein ∧ praxisschuleAndereSchulart 2027 true false .offen = .offen ∧
    praxisschuleAndereSchulart 2029 true true .ja = .offen ∧ praxisschuleAndereSchulart 2027 false true .ja = .offen := by decide

/-- § 100 Abs 67 Satz 5: Zuordnung zu pd auf Antrag bei einem Sondervertrag nach § 36 mit § 38 Abs 11a und abgeschlossenem Lehramtsstudium.
    @key 10008115/p100/abs67/s1/satz5 -/
def sondervertragZuPd (sondervertragNach38Abs11a lehramtsstudium antrag : Bool) : Wertung :=
  if sondervertragNach38Abs11a && lehramtsstudium && antrag then .ja else .offen

example : sondervertragZuPd true true true = .ja ∧ sondervertragZuPd true true false = .offen ∧ sondervertragZuPd true false true = .offen ∧
    sondervertragZuPd false true true = .offen := by decide

/-- § 100 Abs 99a Satz 1: Gilt für die Lehrperson § 38 Abs 3 und 3a in der bis 31. August 2022 geltenden Fassung weiter?
    @key 10008115/p100/abs99a/satz1 -/
def alteFassung38 (zugeordnetNachAbs3oder3a : Bool) (zuordnung : Datum) : Bool := zugeordnetNachAbs3oder3a && Datum.lt zuordnung ⟨2022, 9, 1⟩

example : alteFassung38 true ⟨2022, 8, 31⟩ = true ∧ alteFassung38 true ⟨2022, 9, 1⟩ = false ∧ alteFassung38 false ⟨2019, 9, 1⟩ = false := by decide

/-- § 100 Abs 103: Bis zum Ablauf welches Tages die pädagogisch-didaktische Ausbildung (90 ECTS) zu absolvieren ist: aufgenommen nach § 38 Abs 3a in
    der Fassung BGBl. I Nr. 138/2017 und das Masterstudium nicht vor dem 1. September 2022 begonnen. `none`: der Absatz erfasst die Person nicht.
    @key 10008115/p100/abs103 -/
def ausbildung90Bis (nachAbs3a2017Aufgenommen masterVor2022Begonnen : Bool) : Option Datum :=
  if nachAbs3a2017Aufgenommen && !masterVor2022Begonnen then some ⟨2030, 8, 31⟩ else none

example : ausbildung90Bis true false = some ⟨2030, 8, 31⟩ ∧ ausbildung90Bis true true = none ∧ ausbildung90Bis false false = none := by decide

/-! ## Lernzeit und Freizeitteil (Abs 107) -/

/-- § 100 Abs 107 Satz 1: Ausnahmsweiser Einsatz in der individuellen Lernzeit oder im Freizeitteil: Vertragslehrperson pd an allgemein bildender
    höherer Schule oder Praxisschule, bis zum Schuljahr 2026/2027, nur solange trotz Ausschreibung keine geeigneten Personen gefunden werden, mit
    Zustimmung und höchstens vier zu haltende Wochenstunden. `offen`: Die Ausnahme erfasst den Fall nicht, dann gilt § 40a Abs 2 Z 1.
    `nein`: Eine Bedingung fehlt, diese Ausnahme trägt den Einsatz nicht.
    @key 10008115/p100/abs107/satz1 -/
def lernzeitEinsatz (schuljahr : Nat) (pd ahsOderPraxisschule ausgeschrieben niemandGefunden zustimmung : Bool) (wochenstunden : Nat) : Wertung :=
  if 2026 < schuljahr || !pd || !ahsOderPraxisschule then .offen
  else if ausgeschrieben && niemandGefunden && zustimmung && decide (wochenstunden ≤ 4) then .ja else .nein

example : lernzeitEinsatz 2026 true true true true true 4 = .ja ∧ lernzeitEinsatz 2026 true true true true true 5 = .nein ∧
    lernzeitEinsatz 2027 true true true true true 4 = .offen ∧ lernzeitEinsatz 2026 false true true true true 4 = .offen ∧
    lernzeitEinsatz 2026 true false true true true 4 = .offen ∧ lernzeitEinsatz 2026 true true false true true 4 = .nein ∧
    lernzeitEinsatz 2026 true true true false true 4 = .nein ∧ lernzeitEinsatz 2026 true true true true false 4 = .nein := by decide

/-- § 100 Abs 107 Satz 2: Einrechnung in die Unterrichtsverpflichtung sinngemäß wie die Aufsicht nach § 40a Abs 19 Z 4: je zwei gehaltene Stunden
    1,26 Wochenstunden (in Hundertsteln).
    @key 10008115/p100/abs107/satz2 -/
def lernzeitAnrechnung (zweiStundenBloecke : Nat) : Nat :=
  zweiStundenBloecke * VBG.LehrpersonenPflichten.erzieherAnrechnung .aufsichtZweiStunden

example : lernzeitAnrechnung 1 = 126 ∧ lernzeitAnrechnung 2 = 252 ∧ lernzeitAnrechnung 0 = 0 := by decide

/-! ## Vorbildungsausgleich und § 15 (Abs 83, 100, 110) -/

/-- § 100 Abs 83 Z 9 Satz 2: Neubemessung des Vorbildungsausgleichs auf Antrag, wenn er schon vor der Kundmachung der Dienstrechts-Novelle 2018 bemessen
    war. `none`: der Satz erfasst den Fall nicht.
    @key 10008115/p100/abs83/z9/satz2 -/
def neubemessung83 (bemessenVorKundmachung2018 antrag : Bool) : Option Bool :=
  if bemessenVorKundmachung2018 then some antrag else none

/-- § 100 Abs 100 Z 2: Ist auf den Vorbildungsausgleich § 15 in der bis 30. Juni 2022 geltenden Fassung anzuwenden? Anlass (Einreihung oder
    Studienabschluss) bis dahin, ohne Antrag auf die neue Fassung. Ein Antrag wirkt ab dem Monatsersten der Antragstellung.
    @key 10008115/p100/abs100/z2 -/
def alteFassung15 (anlass : Datum) (antragNeueFassung : Bool) : Bool := Datum.le anlass ⟨2022, 6, 30⟩ && !antragNeueFassung

/-- § 100 Abs 110: Vorbildungsausgleich auf Antrag neu bemessen: Vertragsbedienstete im pädagogischen Dienst mit Akademie-Diplom nach dem
    Akademien-Studiengesetz 1999 und Nachqualifizierung (39 ECTS, § 65a HG). `none`: der Absatz erfasst den Fall nicht.
    @key 10008115/p100/abs110/satz1 -/
def neubemessung110 (paedagogischerDienst akademieDiplom nachqualifizierung39 antrag : Bool) : Option Bool :=
  if paedagogischerDienst && akademieDiplom && nachqualifizierung39 then some antrag else none

/-- § 100 Abs 110 Satz 2: Die Neubemessung wirkt ab dem Monatsersten nach Absolvierung des Lehrgangs.
    @key 10008115/p100/abs110/satz2 -/
def neubemessung110Ab (abschluss : Datum) : Datum := plusMonate ⟨abschluss.jahr, abschluss.monat, 1⟩ 1

example : neubemessung83 true true = some true ∧ neubemessung83 true false = some false ∧ neubemessung83 false true = none ∧
    alteFassung15 ⟨2022, 6, 30⟩ false = true ∧ alteFassung15 ⟨2022, 7, 1⟩ false = false ∧ alteFassung15 ⟨2020, 1, 1⟩ true = false ∧
    neubemessung110 true true true true = some true ∧ neubemessung110 true true true false = some false ∧ neubemessung110 true false true true = none ∧
    neubemessung110 true true false true = none ∧ neubemessung110 false true true true = none ∧ neubemessung110Ab ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ ∧
    neubemessung110Ab ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ := by decide

/-! ## Schulqualitätsmanagement (Abs 85) -/

/-- § 100 Abs 85 Z 4 mit § 48v Abs 7 und § 48w Abs 4 in der Fassung bis 31. Dezember 2023: Dienstzulage (Cent) für Bedienstete, die den Anspruch vor
    2024 begründet haben: 12,5 % des Referenzbetrags, nicht in der Leitung einer Bildungsregion (dort 0). `none`: die Altfassung gilt nicht; dann
    besteht dieser Anspruch nicht aus diesem Satz.
    @key 10008115/p100/abs85/z4/satz2 -/
def dienstzulageAlt (anspruchVor2024 leitungBildungsregion : Bool) (referenzbetrag : Nat) : Option Nat :=
  if !anspruchVor2024 then none else if leitungBildungsregion then some 0 else some (rundeKaufm (referenzbetrag * 125) 1000)

example : dienstzulageAlt true false 320000 = some 40000 ∧ dienstzulageAlt true false 100004 = some 12501 ∧
    dienstzulageAlt true true 320000 = some 0 ∧ dienstzulageAlt false false 320000 = none := by decide

end AustrianLawLean.VBG.Uebergangsrecht
