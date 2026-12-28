import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GSG.Spende

/-!
# Gewebe: Meldung der Entnahmeeinrichtung und Bewilligung der Gewebebank (§§ 3, 19, 22 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewebesicherheitsgesetz (GSG), Gesetzesnummer `20005698`:
§ 1 (`NOR40107316`), § 2 (`NOR40203829`), § 3 (`NOR40107318`), § 19 (`NOR40096686`), § 22 (`NOR40188211`), § 37
(`NOR40153064`), StF BGBl. I Nr. 49/2008.

Frühere Fassungen, gelesen am 25. Dezember 2026: § 3 bis 15. Juli 2009 (`NOR40096670`): ohne Abs 1a. § 22 bis 28. April 2017
(`NOR40096689`): nur Abs 1 und 2.

Zitat (RIS, geltende Fassung):
* **§ 3 Abs 1 und 1a GSG:** „Die Gewinnung von Zellen und Geweben darf nur durch Entnahmeeinrichtungen erfolgen, die dem Bundesamt
  für Sicherheit im Gesundheitswesen gemäß § 19 gemeldet wurden.“ „Abweichend von Abs. 1 darf die Gewinnung von Zellen und Geweben auch
  durch nicht gemeldete Entnahmeeinrichtungen erfolgen, wenn sich im Rahmen eines medizinischen Eingriffs unvorhergesehen entsprechend
  dem Stand der medizinischen Wissenschaft die Notwendigkeit zur späteren autologen Verwendung dieser Zellen und Gewebe ergibt.“
* **§ 22 Abs 4 GSG:** „Nimmt eine einführende Gewebebank eine einmalige Einfuhr von Zellen oder Gewebe vor, die von einem
  Drittstaatslieferanten stammen, der nicht unter ihre geltende Bewilligung fällt, so gilt eine solche Einfuhr dann nicht als
  wesentliche Änderung, wenn die einführende Gewebebank befugt ist, dieselbe Art von Zellen oder Gewebe von einem oder mehreren
  andere(n) Drittstaatslieferanten einzuführen.“

## Rechtsprechung

Suchweg am 25. Dezember 2026: Suchworte ‚Gewebesicherheitsgesetz‘ und ‚Gewebebank‘ bei `Justiz`, `Vwgh`, `Vfgh`, `Lvwg`, `Bvwg`;
Normen ‚GSG §19‘ (`Vwgh`), ‚GSG §5‘ und ‚GSG §18‘ (`Justiz`) ohne Treffer.

* VwGH Ro 2016/11/0002, 3. November 2017, ECLI:AT:VWGH:2017:RO2016110002.J03: Die Aufnahme des Betriebs an einem zweiten Ort ist keine
  bloße Änderung der bewilligten Gewebebank (§ 22 Abs 2), sondern verlangt für diesen örtlich abgegrenzten Betrieb eine eigene
  Bewilligung nach Abs 1. Satz `zweiter_standort`.
* VwGH Ra 2015/11/0113 (§ 1 Abs 3 Z 1): siehe `GSG/Spende.lean`.
* VwGH Ro 2016/11/0002, ECLI:AT:VWGH:2017:RO2016110002.J02: Abs 1 (Betrieb) und Abs 2 (Änderung) sind zu unterscheiden.
* OGH 6 Ob 230/23a, RS0135238 (Eigentum an Stammzellen, § 285 ABGB): betrifft die hier modellierten Bestimmungen nicht.
* BVwG 27. 8. 2026, W127 2349376-1, ECLI:AT:BVWG:2026:W127.2349376.1.00 (Übersiedlung, §§ 22, 27): Der neue Standort braucht eine
  Bewilligung nach Abs 1 (folgt VwGH Ro 2016/11/0002); siehe `GSG/Aufsicht.lean`.
* BVwG W174 2100448-1 (Verfahren zu § 22): nur als Treffer gesehen, nicht ausgewertet.

## Geltungsbeginn

§ 3 Abs 1a gilt seit 16. Juli 2009, § 22 Abs 3 und 4 seit 29. April 2017, das GSG selbst seit 20. März 2008. Funktionen mit Stichtag
geben davor `none` oder die frühere Regel. § 37 Abs 1 und 4: Wer am 20. März 2008 schon Zellen gewann, hatte sechs Monate für die
Meldung; ob er bis dahin ungemeldet gewinnen durfte, sagt der Text nicht (`offen`). § 37 Abs 2 (bestehende Gewebebanken dürfen
bis zur Entscheidung weiterbetrieben werden) steht in `GSG/Aufsicht.lean`.

## Befunde

* Für eine nicht gemeldete Einrichtung ohne Altbestand trägt nur der unvorhergesehene Bedarf zur eigenen späteren Verwendung, und
  erst seit dem 16. Juli 2009. Transplantate innerhalb desselben Eingriffs erfasst das GSG nicht (§ 1 Abs 3 Z 1) (`ausnahme_grenze`).
* Ein zweiter, räumlich getrennter Standort braucht eine eigene Bewilligung, auch wenn die Änderung am ersten ohne Belang wäre (`zweiter_standort`,
  ausgewiesen: entfaltet die Definition).
* Eine einmalige Einfuhr von einem nicht erfassten Lieferanten ist nur dann keine wesentliche Änderung, wenn die Bank dieselbe Art
  von Zellen von einem anderen Drittstaatslieferanten einführen darf (`einmalige_einfuhr`).

## Nicht modelliert

* § 3 Abs 2 bis 8 (Ausstattung, Qualitätssystem, Personen), § 19 Abs 2 (Angaben der Meldung), Abs 4 (Unterlagen) und Abs 5
  (Änderungen nach der Meldung), § 23 (Bewilligungsvoraussetzungen und Unterlagen).
* Ob eine Änderung Auswirkungen auf Qualität oder Spenderschutz haben kann (Wertung, Eingabe) und ob Abweichungen „wesentlich“ sind,
  die § 22 Abs 3 Satz 2 nicht aufzählt.
* § 25 (Wechsel des Inhabers) und § 25a (Einstellung des Betriebs).
* Das Verfahren und die Strafen (`GSG/Strafen.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 19, 22 GSG: gemeldete Entnahmeeinrichtung, Untersagung, Bewilligung der Gewebebank und wesentliche Einfuhränderung (VwGH Ro 2016/11/0002) | `ausnahme_grenze`, `einmalige_einfuhr`

namespace AustrianLawLean.GSG.Einrichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten des GSG (20. März 2008). -/
def inkrafttreten : Datum := { jahr := 2008, monat := 3, tag := 20 }

/-- § 3 Abs 1a gilt seit 16. Juli 2009. -/
def abs1aAb : Datum := { jahr := 2009, monat := 7, tag := 16 }

/-- § 22 Abs 3 und 4 gelten seit 29. April 2017. -/
def einfuhrRegelAb : Datum := { jahr := 2017, monat := 4, tag := 29 }

/-- § 37 Abs 1: sechs Monate ab dem 20. März 2008. Der 20. September 2008 ist ein Samstag; das Ende verschiebt sich auf Montag, den
22. September 2008 (§ 33 Abs 2 AVG, die Meldung geht an eine Behörde). -/
def altbetriebFristEnde : Datum := { jahr := 2008, monat := 9, tag := 22 }

/-- § 3 Abs 1 und 1a: ob die Meldevoraussetzung für die Gewinnung erfüllt ist. `verwendung` entscheidet, ob das GSG gilt (§ 1 Abs 3 Z 1),
`altbetrieb` heißt, dass schon am 20. März 2008 gewonnen wurde (§ 37 Abs 1), `untersagt` ist eine Untersagung nach § 19 Abs 3,
`unvorhergesehenAutolog` die Wertung zum unvorhergesehenen Bedarf. `none` vor dem 20. März 2008 und außerhalb des Geltungsbereichs. -/
def meldungGedeckt (stichtag : Datum) (verwendung : GSG.Spende.Verwendung) (gemeldet altbetrieb untersagt : Bool)
    (unvorhergesehenAutolog : Wertung) : Option Wertung :=
  if Datum.lt stichtag inkrafttreten || !GSG.Spende.erfasst verwendung then none
  else some (
    if untersagt then .nein
    else if gemeldet then .ja
    else
      let ausnahme : Wertung :=
        if Datum.lt stichtag abs1aAb || verwendung != .autologAusserhalb then .nein else unvorhergesehenAutolog
      if altbetrieb && Datum.le stichtag altbetriebFristEnde then ausnahme.oder .offen else ausnahme)

/-- Die Untersagungsgründe des § 19 Abs 3 Z 1 bis 5. -/
inductive Grund where
  | bewilligungenOderAnlage
  | ausstattung
  | aufgabenNichtFestgelegt
  | dokumentationOderQualitaet
  | nichtStandDerTechnik
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 19 Abs 3, jede als Wertung der Behörde. -/
structure Betrieb where
  bewilligungenUndAnlage : Wertung := .offen
  ausstattung : Wertung := .offen
  organisationsplan : Wertung := .offen
  dokumentationUndQualitaet : Wertung := .offen
  standDerTechnik : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 19 Abs 3: die feststehenden Untersagungsgründe (Wertung `nein`: die Voraussetzung fehlt). -/
def festgestellteGruende (b : Betrieb) : List Grund :=
  (if b.bewilligungenUndAnlage == .nein then [.bewilligungenOderAnlage] else []) ++
  (if b.ausstattung == .nein then [.ausstattung] else []) ++
  (if b.organisationsplan == .nein then [.aufgabenNichtFestgelegt] else []) ++
  (if b.dokumentationUndQualitaet == .nein then [.dokumentationOderQualitaet] else []) ++
  (if b.standDerTechnik == .nein then [.nichtStandDerTechnik] else [])

/-- § 19 Abs 3: Muss die Behörde die Gewinnung untersagen? Ein feststehender Grund genügt; sonst nur dann `nein`, wenn alle
Voraussetzungen bejaht sind. -/
def untersagungPflicht (b : Betrieb) : Wertung :=
  ((b.bewilligungenUndAnlage.und b.ausstattung).und
    (b.organisationsplan.und (b.dokumentationUndQualitaet.und b.standDerTechnik))).nicht

/-! ## Gewebebank -/

/-- Welche Bewilligung ein Vorgang verlangt. -/
inductive Erfordernis where
  /-- Bewilligung für den Betrieb (§ 22 Abs 1). -/
  | betriebsbewilligung
  /-- Bewilligung der Änderung (§ 22 Abs 2). -/
  | aenderungsbewilligung
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 22 Abs 1 und 2 für einen Standort: `standortBewilligt` ist die Bewilligung für genau diesen örtlich abgegrenzten Betrieb
(VwGH Ro 2016/11/0002), `aenderung` heißt, dass am Betrieb etwas geändert wird, `kannWirken` die Wertung zur Auswirkung auf die
Qualität. -/
def erfordernis (standortBewilligt aenderung : Bool) (kannWirken : Wertung) : Erfordernis :=
  if !standortBewilligt then .betriebsbewilligung
  else if !aenderung then .keine
  else match kannWirken with
    | .ja => .aenderungsbewilligung
    | .nein => .keine
    | .offen => .offen

/-- Eine Änderung der Einfuhr (§ 22 Abs 3 und 4). -/
inductive Einfuhraenderung where
  /-- Andere Art der eingeführten Zellen oder Gewebe. -/
  | artDerZellen
  /-- Andere Tätigkeiten im Drittstaat, die sich auf Qualität und Sicherheit auswirken können. -/
  | taetigkeitenImDrittstaat
  /-- Anderer Drittstaatslieferant. `einmalig` und `befugtBeiAnderem` sind die Voraussetzungen des Abs 4. -/
  | lieferant (einmalig befugtBeiAnderem : Bool)
  deriving DecidableEq, Repr

/-- Ob die Einfuhränderung wesentlich ist und darum vorher bewilligt sein muss. `none` vor dem 29. April 2017 (keine solche Regel). -/
def wesentlicheEinfuhraenderung (stichtag : Datum) : Einfuhraenderung → Option Bool
  | a =>
    if Datum.lt stichtag einfuhrRegelAb then none
    else some (match a with
      | .artDerZellen => true
      | .taetigkeitenImDrittstaat => true
      | .lieferant einmalig befugt => !(einmalig && befugt))

/-! ## Sätze -/

/-- Ohne Meldung trägt nur die Ausnahme (seit 16. Juli 2009); Sie betrifft nur die spätere autologe Verwendung, nie die allogene; Altbetriebe
sind bis 22. September 2008 offen; im selben Eingriff gilt das GSG nicht. -/
theorem ausnahme_grenze :
    meldungGedeckt ⟨2009, 7, 15⟩ .autologAusserhalb false false false .ja = some .nein ∧
    meldungGedeckt ⟨2009, 7, 16⟩ .autologAusserhalb false false false .ja = some .ja ∧
    meldungGedeckt ⟨2026, 1, 1⟩ .autologAusserhalb false false false .nein = some .nein ∧
    meldungGedeckt ⟨2026, 1, 1⟩ .autologAusserhalb false false false .offen = some .offen ∧
    meldungGedeckt ⟨2026, 1, 1⟩ .allogen true false false .nein = some .ja ∧
    meldungGedeckt ⟨2026, 1, 1⟩ .allogen true false true .ja = some .nein ∧
    meldungGedeckt ⟨2026, 1, 1⟩ .allogen false false false .ja = some .nein ∧
    meldungGedeckt ⟨2008, 9, 22⟩ .allogen false true false .nein = some .offen ∧
    meldungGedeckt ⟨2008, 9, 23⟩ .allogen false true false .nein = some .nein ∧
    meldungGedeckt ⟨2026, 1, 1⟩ .autologInEingriff false false false .nein = none ∧
    meldungGedeckt ⟨2008, 3, 19⟩ .allogen true false false .ja = none := by decide

/-- Ein feststehender Grund genügt für die Untersagung, auch wenn die anderen offen sind; sind alle bejaht, wird nicht untersagt. -/
theorem untersagung_faelle :
    untersagungPflicht { ausstattung := .nein } = .ja ∧ untersagungPflicht {} = .offen ∧
    untersagungPflicht ⟨.ja, .ja, .ja, .ja, .ja⟩ = .nein ∧
    festgestellteGruende { ausstattung := .nein, standDerTechnik := .nein } = [.ausstattung, .nichtStandDerTechnik] ∧
    festgestellteGruende {} = [] := by decide

/-- Ausgewiesen (entfaltet die Definition): Ohne Bewilligung für den Standort ist der Betrieb bewilligungspflichtig nach Abs 1, nicht
nur eine Änderung (VwGH Ro 2016/11/0002). -/
theorem zweiter_standort (aenderung : Bool) (w : Wertung) : erfordernis false aenderung w = .betriebsbewilligung := by
  simp [erfordernis]

/-- Am bewilligten Standort entscheidet die Auswirkung auf die Qualität. -/
theorem aenderung_faelle :
    erfordernis true true .ja = .aenderungsbewilligung ∧ erfordernis true true .nein = .keine ∧
    erfordernis true true .offen = .offen ∧ erfordernis true false .ja = .keine := by decide

/-- Nur die einmalige Einfuhr mit Befugnis bei einem anderen Lieferanten ist nicht wesentlich. -/
theorem einmalige_einfuhr :
    wesentlicheEinfuhraenderung ⟨2017, 4, 29⟩ (.lieferant true true) = some false ∧
    wesentlicheEinfuhraenderung ⟨2017, 4, 29⟩ (.lieferant true false) = some true ∧
    wesentlicheEinfuhraenderung ⟨2017, 4, 29⟩ (.lieferant false true) = some true ∧
    wesentlicheEinfuhraenderung ⟨2017, 4, 29⟩ .artDerZellen = some true ∧
    wesentlicheEinfuhraenderung ⟨2017, 4, 29⟩ .taetigkeitenImDrittstaat = some true ∧
    wesentlicheEinfuhraenderung ⟨2017, 4, 28⟩ (.lieferant true true) = none := by decide

end AustrianLawLean.GSG.Einrichtung
