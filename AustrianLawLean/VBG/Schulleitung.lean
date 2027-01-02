import AustrianLawLean.BDG.LehrerLeitung
import AustrianLawLean.VBG.LehrpersonenPflichten

/-!
# Vertragslehrpersonen: Verwendungsbezeichnung, leitende Funktionen, Schulcluster, Schulleitung, Abteilungs- und Fachvorstehung (§§ 43 bis 45b VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 43 (`NOR40160602`), § 43a (`NOR40265677`), § 43b (`NOR40197781`), § 44a (`NOR40249713`), § 45 (`NOR40160606`), § 45a (`NOR40206115`),
§ 45b (`NOR40160608`). Personenkreis: Vertragslehrpersonen des Bundes im Pädagogischen Dienst (bei § 43a Abs 4 und 5 auch ernannte Lehrer
und Vertragsbedienstete im alten Lehramtsrecht nach der Art der Bestellung); nicht Landesvertragslehrpersonen.

Zitate:
* **§ 43 VBG:** „Vertragslehrpersonen führen die Verwendungsbezeichnung Professorin oder Professor.“
* **§ 45 Abs 3 VBG (Auszug):** „ist für einen Zeitraum von fünf Jahren wirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, erste zehn Treffer): `"VBG §43"`, `"VBG §43a"`, `"VBG §43b"`, `"VBG §44a"`,
`"VBG §45a"`, `"VBG §45b"` (je 0), `"VBG §45"` (6). VwGH und VfGH nicht abgefragt.
* **OGH RS0120571, RS0059889, RS0059894, RS0059875, RS0059884, RS0116814:** ergangen zu § 45 in früherer Fassung (Supplierung, Vertragslehrer
  II L) oder zur Abfertigungsbemessung; der heutige § 45 (Abteilungs- und Fachvorstehung) nicht betroffen.

## Befunde

* Die Bestellung zur Abteilungs- oder Fachvorstehung gilt fünf Jahre; eine Wiederbestellung gilt unbefristet (`vbg_lp_wiederbestellung_unbefristet`).

## Annahmen

* Vollbeschäftigungsäquivalente werden in Tausendstel übergeben.
* Das Fenster des § 45 Abs 4 (‚frühestens sechs und spätestens drei Monate vor Ablauf‘) wird mit Monatsrechnung auf dem Datum der Mitteilung geprüft.

## Nicht modelliert

* Verfahren nach §§ 207 bis 207m BDG (§ 43a Abs 3), Dienststellenbegriffe (§ 43b Abs 10 Satz 1 und 3) und Aufgaben ohne Zahl sind je Stelle unten begründet.

## Mutation

`tools/mutiere.py` (2. Jänner 2027). Überlebt nur ein gleichwertiger Mutant in `reisegebuehrenDienststelle` (Gleichstand wird vorher abgefangen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 bis 45b VBG (Leitung, Schulcluster, Vorstehung) | `vbg_lp_wiederbestellung_unbefristet`, `vbg_lp_leitung_ohne_unterricht`

namespace AustrianLawLean.VBG.Schulleitung

open AustrianLawLean AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-! ## Verwendungsbezeichnung und leitende Funktionen (§§ 43, 43a)

@nicht-modelliert p43a/abs1/satz1: Einleitung der Aufzählung
@nicht-modelliert p43a/abs3: sinngemäße Anwendung der §§ 207 bis 207m BDG (BDG.LehrerLeitung)
-/

/-- § 43: Verwendungsbezeichnung der Vertragslehrpersonen.
    @key p43/t1 -/
def verwendungsbezeichnung (weiblich : Bool) : String := if weiblich then "Professorin" else "Professor"

example : verwendungsbezeichnung true = "Professorin" ∧ verwendungsbezeichnung false = "Professor" := by decide

/-- Arten der leitenden Funktion. -/
inductive Funktion where
  | schulclusterLeitung
  | schulleitung
  | abteilungsOderFachvorstehung
  | andere
  deriving DecidableEq, Repr

/-- § 43a Abs 1: Leitende Funktion sind Cluster-Leitung, Schulleitung (Abs 2 Satz 1) an Schulen ohne Cluster, Abteilungs- und Fachvorstehung.
    @key p43a/abs1/z1 @key p43a/abs1/z2 @key p43a/abs1/z3 -/
def leitendeFunktion (f : Funktion) (inSchulcluster : Bool) : Bool :=
  match f with
  | .schulclusterLeitung => true
  | .schulleitung => !inSchulcluster
  | .abteilungsOderFachvorstehung => true
  | .andere => false

example : leitendeFunktion .schulclusterLeitung true = true ∧ leitendeFunktion .schulleitung false = true ∧ leitendeFunktion .schulleitung true = false ∧
    leitendeFunktion .abteilungsOderFachvorstehung true = true ∧ leitendeFunktion .andere false = false := by decide

/-- § 43a Abs 2: Ab zehn Vollbeschäftigungsäquivalenten ist eine Schulleitung einzurichten; sonst betraut die Personalstelle eine geeignete
    Lehrkraft (Äquivalente in Tausendstel).
    @key p43a/abs2/satz1 @key p43a/abs2/satz2 -/
def schulleitungEinzurichten (vbae : Nat) : Bool := decide (10000 ≤ vbae)

example : schulleitungEinzurichten 10000 = true ∧ schulleitungEinzurichten 9999 = false := by decide

/-- Wer für die Leitung bestellt oder betraut wird. -/
inductive Person where
  /-- Vertragslehrperson dieses Abschnitts. -/
  | paedagogischerDienst
  /-- Lehrer im Sinn des § 2 Z 4 GehG (ernannt). -/
  | lehrerBeamte
  /-- Vertragslehrperson im Sinn des § 90. -/
  | lehramtAlt
  deriving DecidableEq, Repr

/-- Rechtsfolgen der Bestellung oder Betrauung. -/
inductive Regel where
  /-- §§ 44a und 46b. -/
  | paragraphen44aUnd46b
  /-- 7. Abschnitt 5. Unterabschnitt Besonderer Teil BDG, § 3 BLVG, § 57 GehG. -/
  | bdgBesetzungBlvg57
  /-- § 90a, § 3 BLVG, § 90e Abs 2. -/
  | paragraph90a
  /-- § 40a Abs 17, gegebenenfalls § 46a Abs 10. -/
  | paragraph40aAbs17
  /-- § 3 BLVG und § 59 GehG. -/
  | blvg59
  /-- § 3 BLVG und § 90e Abs 2. -/
  | blvg90e
  deriving DecidableEq, Repr

/-- § 43a Abs 4 und 5: Anwendbare Regeln nach Person und Art (`ausgewaehlt`: Auswahl und Bestellung für die Schulleitung nach Abs 2 Satz 1;
    sonst Betrauung nach Satz 2).
    @key p43a/abs4/satz1 @key p43a/abs4/satz2 @key p43a/abs4/satz3 @key p43a/abs5/satz1 @key p43a/abs5/satz2 @key p43a/abs5/satz3 -/
def regelnBeiSchulleitung (ausgewaehlt : Bool) : Person → Regel
  | .paedagogischerDienst => if ausgewaehlt then .paragraphen44aUnd46b else .paragraph40aAbs17
  | .lehrerBeamte => if ausgewaehlt then .bdgBesetzungBlvg57 else .blvg59
  | .lehramtAlt => if ausgewaehlt then .paragraph90a else .blvg90e

example : regelnBeiSchulleitung true .paedagogischerDienst = .paragraphen44aUnd46b ∧ regelnBeiSchulleitung false .paedagogischerDienst = .paragraph40aAbs17 ∧
    regelnBeiSchulleitung true .lehrerBeamte = .bdgBesetzungBlvg57 ∧ regelnBeiSchulleitung false .lehrerBeamte = .blvg59 ∧
    regelnBeiSchulleitung true .lehramtAlt = .paragraph90a ∧ regelnBeiSchulleitung false .lehramtAlt = .blvg90e := by decide

/-! ## Schulcluster (§ 43b)

@nicht-modelliert p43b/abs2/satz1: Verweis auf die Bestimmungen über die Schulleitung
@nicht-modelliert p43b/abs2/satz2: Zuordnungsvoraussetzungen gelten durch die Verwendung an einer Cluster-Schule als erfüllt
@nicht-modelliert p43b/abs5/satz1: Aufgaben der Leitung ohne Zahl
@nicht-modelliert p43b/abs5/satz2: Sorgfaltspflicht ohne Zahl
@nicht-modelliert p43b/abs5/satz3: Bekanntmachungspflicht ohne Frist
@nicht-modelliert p43b/abs5/satz4: Inhalt der Bekanntmachung
@nicht-modelliert p43b/abs7/satz1: Aufgaben nach § 55d SchUG
@nicht-modelliert p43b/abs7/satz2: Aufgaben der Cluster-Administration
@nicht-modelliert p43b/abs7/satz3: Zuweisung im Rahmen der Lehrfächerverteilung (§ 207n BDG)
@nicht-modelliert p43b/abs8: Unterstützungspflicht mit Bedingung nach § 40a Abs 18c, ohne Zahl
@nicht-modelliert p43b/abs10/satz1: Dienststellenbegriff
@nicht-modelliert p43b/abs10/satz3: Dienststellenbegriff für das Wahlrecht
@nicht-modelliert p43b/abs11: sinngemäße Anwendung des § 207q BDG
-/

/-- § 43b Abs 1: Mit Errichtung des Clusters enden die Schulleitungen; die bisherige Leitung ist im ersten Schuljahr mit der Bereichsleitung
    betraut, außer an der Schule mit der Cluster-Leitung (gleicher Aufbau wie § 207n BDG, `BDG.LehrerLeitung.beiErrichtung`).
    @key p43b/abs1/satz1 @key p43b/abs1/satz2 @key p43b/abs1/satz3 -/
def beiErrichtung (schuleDerClusterLeitung : Bool) : BDG.LehrerLeitung.Bisherige := BDG.LehrerLeitung.beiErrichtung schuleDerClusterLeitung

example : beiErrichtung false = .bereichsleitungImErstenJahr ∧ beiErrichtung true = .endet := by decide

/-- § 43b Abs 3 und 4: Zusätzliche Erfordernisse für die Cluster-Leitung: Schulmanagementkurs oder Hochschullehrgang; bei überwiegend
    Minderheiten-Schulen Unterrichtsbefähigung in der Sprache, sonst bei Beteiligung solcher Schulen Kenntnisse B 1. Dieselbe Rechnung wie
    § 207o BDG (`BDG.LehrerLeitung.clusterErfordernisse`).
    @key p43b/abs3 @key p43b/abs4/satz1 @key p43b/abs4/satz2 -/
def clusterLeitungErfordernisse (kurs hochschullehrgang : Bool) (m : BDG.LehrerLeitung.Minderheitenschulen) (unterrichtsbefaehigung b1 : Bool) : Bool :=
  BDG.LehrerLeitung.clusterErfordernisse kurs hochschullehrgang m unterrichtsbefaehigung b1

example : clusterLeitungErfordernisse true false .keine false false = true ∧ clusterLeitungErfordernisse false false .keine true true = false ∧
    clusterLeitungErfordernisse true false .ueberwiegend false true = false ∧ clusterLeitungErfordernisse false true .minderzahl false true = true := by decide

/-- § 43b Abs 6: Verwendungsbezeichnung der Cluster-Leitung.
    @key p43b/abs6 -/
def bezeichnungClusterLeitung (weiblich : Bool) : String := if weiblich then "Schulcluster-Leiterin" else "Schulcluster-Leiter"

example : bezeichnungClusterLeitung true = "Schulcluster-Leiterin" ∧ bezeichnungClusterLeitung false = "Schulcluster-Leiter" := by decide

/-- § 43b Abs 9: Verminderung der Unterrichtsverpflichtung der Cluster-Leitung: je zugewiesener Werteinheit 1,1 und 0,1 Wochenstunden
    (`LehrpersonenPflichten.werteinheitenVerminderung`).
    @key p43b/abs9 -/
def clusterLeitungVerminderung (werteinheitenTausendstel : Nat) : Nat × Nat := LehrpersonenPflichten.werteinheitenVerminderung werteinheitenTausendstel

example : clusterLeitungVerminderung 20000 = (220000, 20000) := by decide

/-- § 43b Abs 10 Satz 2: Reisegebührenrechtlich ist die Schule Dienststelle, an der überwiegend verwendet wird.
    @key p43b/abs10/satz2 -/
def reisegebuehrenDienststelle (stundenSchuleA stundenSchuleB : Nat) : Option Bool :=
  if stundenSchuleA = stundenSchuleB then none else some (decide (stundenSchuleB < stundenSchuleA))

example : reisegebuehrenDienststelle 10 5 = some true ∧ reisegebuehrenDienststelle 5 10 = some false ∧ reisegebuehrenDienststelle 5 5 = none := by decide

/-! ## Schulleitung (§ 44a)

@nicht-modelliert p44a/abs1/satz1: Aufgabenbeschreibung ohne Zahl
@nicht-modelliert p44a/abs1/satz2: Sorgfaltspflicht ohne Zahl
@nicht-modelliert p44a/abs2/satz1: Anwesenheit ‚in der Regel‘
@nicht-modelliert p44a/abs2/satz2: Vertretungsvorsorge ohne Zahl
@nicht-modelliert p44a/abs2/satz3: Einschränkung durch die Personalstelle, Ermessen
@nicht-modelliert p44a/abs5: Stellungnahme- und Vorschlagsrecht, ohne Bedingung
@nicht-modelliert p44a/abs6/satz2: Schriftform der Zusammenfassung
@nicht-modelliert p44a/abs6/satz3: Ausfertigung für die Lehrperson
@nicht-modelliert p44a/abs7/satz2: Übermittlung an die Schulleitung
@nicht-modelliert p44a/abs8: Beurteilung digitaler Kompetenzen, ohne Zahl
-/

/-- § 44a Abs 3: Die Schulleitung ist von der Unterrichtsverpflichtung befreit (verbleibende Wochenstunden).
    @key p44a/abs3 -/
def unterrichtsverpflichtungDerSchulleitung (inDerFunktion : Bool) : Nat := if inDerFunktion then 0 else LehrpersonenPflichten.unterrichtsverpflichtungWochenstunden

/-- Befund: Wer in der Funktion Schulleitung ist, hat keine Unterrichtsverpflichtung. -/
theorem vbg_lp_leitung_ohne_unterricht : unterrichtsverpflichtungDerSchulleitung true = 0 ∧ unterrichtsverpflichtungDerSchulleitung false = 24 := by decide

/-- § 44a Abs 4: Verwendungsbezeichnung der Schulleitung.
    @key p44a/abs4 -/
def bezeichnungSchulleitung (weiblich : Bool) : String := if weiblich then "Direktorin" else "Direktor"

example : bezeichnungSchulleitung true = "Direktorin" ∧ bezeichnungSchulleitung false = "Direktor" := by decide

/-- § 44a Abs 6 Satz 1: Gespräche zur Fort- und Weiterbildungsplanung für die kommenden drei Schuljahre.
    @key p44a/abs6/satz1 -/
def planungsSchuljahre : Nat := 3

example : planungsSchuljahre = 3 := by decide

/-- § 44a Abs 7 Satz 1: Die Gespräche dürfen einer Abteilungs- oder Fachvorstehung für ihr unterstehende Lehrpersonen übertragen werden.
    @key p44a/abs7/satz1 -/
def gespraecheUebertragbar (anAbteilungsOderFachvorstehung unterstehtIhr : Bool) : Bool := anAbteilungsOderFachvorstehung && unterstehtIhr

example : gespraecheUebertragbar true true = true ∧ gespraecheUebertragbar true false = false ∧ gespraecheUebertragbar false true = false := by decide

/-! ## Abteilungs- und Fachvorstehung (§§ 45, 45a)

@nicht-modelliert p45/abs3/satz2: Abberufung bei Nichtbewährung, Ermessen („kann“) ohne weitere Bedingung
@nicht-modelliert p45/abs2: Rangregel: Abs 3 und 4 anstelle der §§ 207h bis 207k BDG
@nicht-modelliert p45a/abs1/satz1: Unterstützungs- und Leitungsaufgaben ohne Zahl
@nicht-modelliert p45a/abs1/satz2: Vorgesetztenstellung
@nicht-modelliert p45a/abs2/satz1: Einleitung der Staffel
@nicht-modelliert p45a/abs3/satz1: Einleitung der Staffel
@nicht-modelliert p45a/abs4/satz1: Einleitung der Staffel
@nicht-modelliert p45a/abs5/satz1: Einleitung der Staffel
@nicht-modelliert p45a/abs7/satz1: Einleitung der Bezeichnungen
-/

/-- § 45 Abs 1: Wer in die Funktion bestellt wird, auf den sind nach der Art der Person Regeln anzuwenden.
    @key p45/abs1/satz1 @key p45/abs1/satz2 @key p45/abs1/satz3 -/
def regelBeiVorstehung : Person → String
  | .paedagogischerDienst => "§ 45 Abs 2 bis 4 und § 46c"
  | .lehrerBeamte => "7. Abschnitt 5. Unterabschnitt BDG, § 3 BLVG, § 58 GehG"
  | .lehramtAlt => "§ 90a, § 3 BLVG, § 90e Abs 2"

example : regelBeiVorstehung .paedagogischerDienst = "§ 45 Abs 2 bis 4 und § 46c" ∧
    regelBeiVorstehung .lehrerBeamte = "7. Abschnitt 5. Unterabschnitt BDG, § 3 BLVG, § 58 GehG" ∧ regelBeiVorstehung .lehramtAlt = "§ 90a, § 3 BLVG, § 90e Abs 2" := by decide

/-- § 45 Abs 3 Satz 1: Dauer der Bestellung in Jahren.
    @key p45/abs3/satz1 -/
def bestellungEnde (beginn : Datum) : Datum := (beginn.plusJahre 5).vortag

example : bestellungEnde ⟨2027, 9, 1⟩ = ⟨2032, 8, 31⟩ := by decide +kernel

/-- § 45 Abs 4 Satz 2: Die Mitteilung, ob wiederbestellt wird, muss frühestens sechs und spätestens drei Monate vor Ablauf der Frist erfolgen.
    @key p45/abs4/satz2 -/
def mitteilungRechtzeitig (mitteilung ablauf : Datum) : Bool :=
  (ablauf.le (mitteilung.plusMonate 6)) && (mitteilung.plusMonate 3).le ablauf

example : mitteilungRechtzeitig ⟨2032, 3, 1⟩ ⟨2032, 8, 31⟩ = true ∧ mitteilungRechtzeitig ⟨2032, 2, 27⟩ ⟨2032, 8, 31⟩ = false ∧
    mitteilungRechtzeitig ⟨2032, 5, 31⟩ ⟨2032, 8, 31⟩ = true ∧ mitteilungRechtzeitig ⟨2032, 6, 1⟩ ⟨2032, 8, 31⟩ = false := by decide +kernel

/-- Folge nach Ablauf der ersten Bestellung. -/
inductive Nachher where
  /-- Wiederbestellt: unbestimmte Zeit. -/
  | unbefristet
  /-- Nicht wiederbestellt: Dienstverhältnis ohne diese Funktion, Neuausschreibung. -/
  | umwandlungUndAusschreibung
  deriving DecidableEq, Repr

/-- § 45 Abs 4 Satz 1, 3 und 4: Eine Wiederbestellung ist zulässig, braucht keine Ausschreibung und gilt unbefristet; ohne sie wird das
    Dienstverhältnis umgewandelt und die Funktion ausgeschrieben.
    @key p45/abs4/satz1 @key p45/abs4/satz3 @key p45/abs4/satz4 -/
def nachAblauf (wiederbestellt : Bool) : Nachher := if wiederbestellt then .unbefristet else .umwandlungUndAusschreibung

/-- Befund: Die Wiederbestellung gilt unbefristet; ohne sie wird die Funktion neu ausgeschrieben. -/
theorem vbg_lp_wiederbestellung_unbefristet : nachAblauf true = .unbefristet ∧ nachAblauf false = .umwandlungUndAusschreibung := by decide

/-- Ort der Abteilungsvorstehung oder Fachvorstehung für die Staffeln des § 45a. -/
inductive Art where
  /-- Abteilungsvorstehung an berufsbildenden mittleren und höheren Schulen (ohne Bildungsanstalten). -/
  | abteilungBmhs
  /-- Abteilungsvorstehung an Bildungsanstalten für Elementarpädagogik und Sozialpädagogik. -/
  | abteilungBildungsanstalt
  /-- Abteilungsvorstehung an Bundessportakademien. -/
  | abteilungSportakademie
  /-- Fachvorstehung. -/
  | fach
  deriving DecidableEq, Repr

/-- § 45a Abs 2 bis 5: Verminderung der Unterrichtsverpflichtung in Wochenstunden. `zahl` sind die unterstellten Klassen, an der
    Bundessportakademie die betreuten Kurstage.
    @key p45a/abs2/z1 @key p45a/abs2/z2 @key p45a/abs2/z3 @key p45a/abs3/z1 @key p45a/abs3/z2 @key p45a/abs4/z1 @key p45a/abs4/z2
    @key p45a/abs5/z1 @key p45a/abs5/z2 @key p45a/abs5/z3 -/
def verminderung (art : Art) (zahl : Nat) : Nat :=
  match art with
  | .abteilungBmhs => if zahl ≤ 6 then 6 else if zahl ≤ 11 then 12 else 18
  | .abteilungBildungsanstalt => if zahl ≤ 11 then 12 else 18
  | .abteilungSportakademie => if zahl < 250 then 12 else 18
  | .fach => if zahl ≤ 6 then 6 else if zahl ≤ 12 then 12 else 18

example : verminderung .abteilungBmhs 6 = 6 ∧ verminderung .abteilungBmhs 7 = 12 ∧ verminderung .abteilungBmhs 11 = 12 ∧ verminderung .abteilungBmhs 12 = 18 ∧
    verminderung .abteilungBildungsanstalt 11 = 12 ∧ verminderung .abteilungBildungsanstalt 12 = 18 ∧ verminderung .abteilungSportakademie 249 = 12 ∧
    verminderung .abteilungSportakademie 250 = 18 ∧ verminderung .fach 6 = 6 ∧ verminderung .fach 7 = 12 ∧ verminderung .fach 12 = 12 ∧
    verminderung .fach 13 = 18 := by decide

/-- § 45a Abs 6: Beratungsstunden je Unterrichtsjahr in Tausendstel: 3,273 je Wochenstunde der verbleibenden Unterrichtsverpflichtung.
    @key p45a/abs6 -/
def beratungVorstehung (verbleibendeStunden : Nat) : Nat := LehrpersonenPflichten.beratungTeilzeit verbleibendeStunden 0

example : beratungVorstehung 10 = 32730 ∧ beratungVorstehung 0 = 0 := by decide

/-- § 45a Abs 7: Verwendungsbezeichnung.
    @key p45a/abs7/z1 @key p45a/abs7/z2 -/
def bezeichnungVorstehung (fachvorstehung weiblich : Bool) : String :=
  match fachvorstehung, weiblich with
  | false, true => "Abteilungsvorständin"
  | false, false => "Abteilungsvorstand"
  | true, true => "Fachvorständin"
  | true, false => "Fachvorstand"

example : bezeichnungVorstehung false true = "Abteilungsvorständin" ∧ bezeichnungVorstehung false false = "Abteilungsvorstand" ∧
    bezeichnungVorstehung true true = "Fachvorständin" ∧ bezeichnungVorstehung true false = "Fachvorstand" := by decide

/-! ## Mit der Leitung teilbetraute Lehrperson (§ 45b)

@nicht-modelliert p45b/abs1/satz2: Aufgaben der Vertretung während der Abwesenheit
@nicht-modelliert p45b/abs2: Diensteinteilung zur dauernden Vertretung, ohne Zahl
-/

/-- § 45b Abs 1 Satz 1: Wird die Lehrverpflichtung der Leitung herabgesetzt, ist eine geeignete Lehrperson mit der Vertretung im Ausmaß der
    Herabsetzung zu betrauen.
    @key p45b/abs1/satz1 -/
def vertretungZuBetrauen (herabsetzungProzent : Nat) : Option Nat := if herabsetzungProzent = 0 then none else some herabsetzungProzent

example : vertretungZuBetrauen 25 = some 25 ∧ vertretungZuBetrauen 0 = none := by decide

end AustrianLawLean.VBG.Schulleitung
