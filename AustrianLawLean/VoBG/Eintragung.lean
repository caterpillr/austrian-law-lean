import AustrianLawLean.VoBG.Einleitung
import AustrianLawLean.BVG.Gesetzgebung
import AustrianLawLean.NRWO.Wahlrecht
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Eintragungsverfahren und Ergebnis eines Volksbegehrens (Art 41 Abs 2 B-VG, §§ 6 bis 9, 13, 14, 17 VoBG 2018)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz: Art 41
(`NOR40188242`). Volksbegehrengesetz 2018 (RIS-Abkürzung VoBeG, Gesetzesnummer 20009719): § 6
(`NOR40202848`), § 7 (`NOR40188250`), § 8 (`NOR40250988`), § 9 (`NOR40188252`), § 11 (`NOR40202849`),
§ 13 (`NOR40202850`), § 14 (`NOR40188257`), § 16 (`NOR40188259`), § 17 (`NOR40188260`). Wählerevidenzgesetz
2018 (Gesetzesnummer 20009720): § 2 (`NOR40251002`), § 3 (`NOR40251003`). Eine künftige Fassung ist im RIS
nicht kundgemacht (Abfrage von § 9 VoBG mit `--datum 2027-06-01` ergab denselben Text, die Beträge ändern
sich nur durch Kundmachung nach § 18).

Zitate:
* **Art 41 Abs 2 B-VG:** „Jedes von 100 000 Stimmberechtigten oder von je einem Sechstel der
  Stimmberechtigten dreier Länder unterstützte Volksbegehren ist von der Bundeswahlbehörde dem Nationalrat
  zur Behandlung vorzulegen. Stimmberechtigt ist, wer am letzten Tag des Eintragungszeitraums das
  Wahlrecht zum Nationalrat besitzt. Das Volksbegehren muss eine durch Bundesgesetz zu regelnde
  Angelegenheit betreffen und kann in Form eines Gesetzesantrages gestellt werden.“
* **§ 6 Abs 3 VoBG:** „Der Eintragungszeitraum hat sich grundsätzlich auf acht aufeinanderfolgende Tage zu
  erstrecken und darf nicht an einem Samstag oder Sonntag beginnen oder enden. Kommen jedoch im
  Eintragungszeitraum gesetzliche Feiertage zu liegen, so verlängert sich der Eintragungszeitraum
  entsprechend.“
* **§ 6 Abs 4 VoBG** (Satz 2): „Zwischen dem Tag der Verlautbarung und dem ersten Tag des
  Eintragungszeitraums muss ein Zeitraum von mindestens acht Wochen liegen; außerdem darf der
  Eintragungszeitraum nicht später als sechs Monate nach dem Tag der Verlautbarung enden.“
* **§ 7 VoBG:** „Stimmberechtigt ist, wer am letzten Tag des Eintragungszeitraums (§ 6 Abs. 3) das
  Wahlrecht zum Nationalrat besitzt und zum Stichtag in der Wählerevidenz einer Gemeinde eingetragen
  ist.“
* **§ 8 Abs 2 VoBG:** „Jeder Stimmberechtigte darf nur einmal eine Eintragung tätigen.“
* **§ 9 Abs 2 VoBG** (Satz 1 und 3, Anm. 1 Auszug): „Der Bevollmächtigte hat an den Bund einen Kostenbeitrag
  für die für die Durchführung des Volksbegehrens in der Höhe von 2 250 Euro (Anm. 1) zu entrichten. […]
  Wird der Kostenbeitrag nicht erlegt, so ist kein Eintragungsverfahren durchzuführen.“ Anm. 1: „gemäß
  BGBl. II Nr. 94/2026 ab 1.5.2026: 3 085 Euro“.
* **§ 13 Abs 1 VoBG:** „Anhand der für ein Volksbegehren gebildeten Datenverarbeitung ist am letzten Tag des
  Eintragungszeitraums um 20.15 Uhr 1. die Summe der Stimmberechtigten laut Wählerevidenz, 2. die Summe
  der Eintragungen festzustellen und im Internet zu veröffentlichen.“
* **§ 14 Abs 1 und 2 VoBG:** „Die Bundeswahlbehörde stellt aufgrund der Mitteilung gemäß § 13 Abs. 1 fest:
  1. die Gesamtzahl der in den Wählerevidenzen verzeichneten Stimmberechtigten; 2. die Zahl der gültigen
  Eintragungen; 3. die Zahl der Personen, die den Einleitungsantrag unterstützt haben und deren
  Unterschriften als gültige Eintragungen gemäß § 5 Abs. 2 gelten. (2) Hierauf rechnet die
  Bundeswahlbehörde die Summen gemäß Abs. 1 Z 2 und 3 zusammen und stellt fest, ob ein Volksbegehren im
  Sinn des Art. 41 Abs. 2 B-VG vorliegt oder nicht.“
* **§ 17 Abs 1 und 2 VoBG:** „Wurde die Feststellung der Bundeswahlbehörde, dass ein Volksbegehren im Sinn
  des Art. 41 Abs. 2 B-VG vorliegt, nicht angefochten oder der Anfechtung vom Verfassungsgerichtshof nicht
  stattgegeben, so hat die Bundeswahlbehörde das Volksbegehren samt Begründung und etwaigen Unterlagen
  (§ 3 Abs. 7) dem Nationalrat zur Behandlung vorzulegen. (2) Gleichzeitig ist auf das entsprechend § 3
  Abs. 7 Z 3 bekanntgegebene Bankkonto ein Betrag in der fünffachen Höhe des gemäß § 9 Abs. 2 geleisteten
  Kostenbeitrags sowie des gemäß § 3 Abs. 3 Z 5 geleisteten Kostenbeitrags zu überweisen.“
* **§ 2 Abs 1 Satz 1 WEviG 2018:** „In der Wählerevidenz sind aufgrund der im Melderegister enthaltenen
  Angaben alle Personen zu erfassen, die die österreichische Staatsbürgerschaft besitzen, vor dem 1. Jänner
  des Jahres der Eintragung das 14. Lebensjahr vollendet haben, vom Wahlrecht zum Nationalrat nicht
  ausgeschlossen sind und in der Gemeinde ihren Hauptwohnsitz haben.“
* **§ 2 Abs 2 Satz 1 WEviG 2018:** „Erfasste Personen, die ihren Hauptwohnsitz in eine andere Gemeinde
  verlegen, sind bei Vorliegen der sonstigen Voraussetzungen für die Eintragung in die Wählerevidenz dieser
  Gemeinde einzutragen.“
* **§ 3 Abs 1 Satz 1 WEviG 2018** (Auslandsösterreicher, Auszug): „Österreicher mit Hauptwohnsitz im
  Ausland, die das 15. Lebensjahr im Jahr der Eintragung vollenden oder vor dem 1. Jänner des Jahres der
  Eintragung vollendet haben und vom Wahlrecht zum Nationalrat nicht ausgeschlossen sind, werden auf
  Antrag für die Dauer ihres Auslandsaufenthaltes in die Wählerevidenz der Gemeinde eingetragen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "B-VG Art41"`, `"VolksbegehrenG 2018 §7"`, `"§14"` und `"§6"` mit
`--gericht Vfgh`):
* **VfGH WIII1/2019** (ECLI:AT:VFGH:2019:WIII1.2019), Rechtssatz im Wortlaut: „Es kommt daher nicht darauf
  an, ob es sich um die Abgabe einer - ausdrücklich so bezeichneten - Unterstützungserklärung iSd §5
  VoBeG oder eine Eintragung iSd §11 VoBeG handelt.“ Die Bundeswahlbehörde stellt nach demselben
  Rechtssatz die ermittelten Zahlen „lediglich“ fest, zählt die Summen der gültigen Eintragungen zusammen
  und stellt fest, „ob die für ein Volksbegehren erforderliche Zahl gültiger Eintragungen erreicht wurde“;
  die Überprüfung der Eintragungen obliegt der Gemeinde bzw. der Datenverarbeitung. Das Modell zählt
  Unterstützungserklärungen und Eintragungen deshalb in einer Liste (`gueltige`).
* **VfGH WIII1/2026** (ECLI:AT:VFGH:2026:WIII1.2026): Gegenstand der Anfechtung nach Art 141 Abs 1 lit h
  B-VG kann nur das Ergebnis eines Volksbegehrens sein, also die Feststellung der Bundeswahlbehörde nach
  § 14 Abs 1 und 2 VoBeG; bei Nichtstattgabe des Einleitungsantrags gibt es sie nicht. Im Modell:
  `Feststellung` entsteht erst nach dem Eintragungsverfahren (Anfechtung selbst nicht modelliert).

## Befunde

* **Stimmberechtigt ist, wer in der Wählerevidenz steht und wahlberechtigt ist (`stimmberechtigt_iff`):**
  Das Wahlrecht zum Nationalrat nach NRWO (Alter 16, Staatsbürgerschaft, kein Ausschluss) wird am letzten
  Tag des Eintragungszeitraums geprüft, die Eintragung in der Wählerevidenz zum Stichtag (§ 7 VoBG). Unter
  16 am letzten Tag ist niemand stimmberechtigt (`unter_16_nicht_stimmberechtigt`).
* **Der 16. Geburtstag am letzten Tag zählt (`geburtstag_letzter_tag`):** Wer erst am letzten Tag des
  Eintragungszeitraums 16 wird, ist stimmberechtigt, wenn die Person zum Stichtag in der Wählerevidenz
  stand; ein Tag später geboren nicht. Dass die Wählerevidenz schon Personen ab dem 15. Lebensjahr im Jahr
  der Eintragung erfasst (§ 2 Abs 1 WEviG), macht das möglich.
* **Lebensalter mit Schalttagsregel (Stand 5. 12. 2026):** Das Alter rechnet `Grundlagen.Datum.lebensalter`
  (§ 902 Abs 2 ABGB: wer am 29. Februar geboren ist, vollendet das Lebensjahr in einem Nicht-Schaltjahr am
  28. Februar). Die frühere eigene Altersfunktion dieses Moduls hatte die Regel nicht und ließ so ein Kind
  erst am 1. März das Lebensjahr vollenden; die Fälle in `Faelle/Volksbegehren.lean` berührt das nicht.
* **Wohnsitzwechsel ändert nichts (`land_aendert_stimmberechtigung_nicht`):** Die Stimmberechtigung hängt
  nur an Wahlrecht und Wählerevidenz zum Stichtag, nicht daran, in welchem Land die Person wohnt.
* **Auslandsösterreicher (`auslandsoesterreicherin_braucht_antrag`):** Sie sind nur stimmberechtigt, wenn
  sie auf Antrag in die Wählerevidenz eingetragen sind (§ 3 Abs 1 WEviG); ohne Antrag zählt die
  Eintragung nicht.
* **Eine Person, eine Stimme (`doppelt_zaehlt_einmal`):** Unterstützungserklärung und Eintragung zählen
  zusammen nur einmal (§ 5 Abs 4, § 8 Abs 2 VoBG).
* **Der zweite Weg greift nur bei kleinen Ländern (`laender_alternative_ueberfluessig`):** Reicht in drei Ländern je ein
  Sechstel, und haben diese drei Länder zusammen mindestens 600 000 Stimmberechtigte, dann sind auch die
  100 000 Eintragungen erreicht. Die Sechstel-Alternative des Art 41 Abs 2 kann das Ergebnis also nur
  ändern, wenn drei Länder zusammen weniger als 600 000 Stimmberechtigte haben (Annahme: gültige
  Eintragungen der drei Länder zählen zur Gesamtzahl). Ob das für Österreichs Länder zutrifft, hängt von
  den Zahlen der Wählerevidenz ab, die im RIS nicht stehen.
* **Mehr Eintragungen schaden nie (`vorliegt_mono`):** Steigt in keinem Land die Zahl der Eintragungen,
  geht ein vorliegendes Volksbegehren nicht verloren.
* **Die Schwelle ist scharf (`schwelle_100000`):** 100 000 reichen, 99 999 nicht (wenn auch die Länder-Alternative
  nicht greift).
* **Rückerstattung (`rueckerstattung_nur_bei_volksbegehren`, `rueckerstattung_fuenffach`):** Der
  Kostenbeitrag wird nur zurückgezahlt, wenn ein Volksbegehren im Sinn des Art 41 Abs 2 vorliegt und die
  Feststellung nicht erfolgreich angefochten wurde, dann das Fünffache beider Beiträge (nach dem Stand
  1. 5. 2026: 5 × (3 085 + 685,40) = 18 852 Euro). Bei 99 999 Eintragungen gibt es nichts zurück.
* **Eintragungszeitraum (`zeitraum_ohne_feiertag_acht_tage`):** Ohne gesetzlichen Feiertag genau acht Tage;
  jeder Feiertag im Zeitraum verlängert ihn um einen Tag (Lesart, siehe Annahmen).

**Annahmen:** (1) Alter, Staatsbürgerschaft und Ausschluss gelten am letzten Tag des Eintragungszeitraums
(Art 41 Abs 2 Satz 2); das Feld `staatsbuergerAmStichtag` aus `NRWO.Wahlrecht` trägt hier den Wert am
letzten Tag. (2) „Jahr der Eintragung“ in der Wählerevidenz ist das Jahr des Stichtags; die Wählerevidenz
erfasst nach § 2 Abs 1 und § 3 Abs 1 WEviG Personen, die vor dem 1. Jänner dieses Jahres 14 (im Inland)
bzw. 15 Jahre alt waren oder im Jahr 15 werden, beides gleichbedeutend mit „Geburtsjahr höchstens Jahr
minus 15“. (3) Jede Eintragung wird dem Land der Wählerevidenz zugerechnet; das Gesetz sagt nicht, welches
Land bei einem Wohnsitzwechsel im Inland zählt (Art 41 Abs 2: „Stimmberechtigten dreier Länder“), das Modell
nimmt es als gegeben (Feld `land`). (4) „Verlängert sich entsprechend“ (§ 6 Abs 3) wird als Länge acht Tage
plus Zahl der gesetzlichen Feiertage im Zeitraum gelesen; eine Rechtsprechung dazu wurde bei der Abfrage nicht
gefunden. „Mindestens acht Wochen“ (§ 6 Abs 4) ist als mindestens 56 Tage zwischen Verlautbarung und erstem
Tag gelesen. (5) Unterstützungserklärungen aus dem Einleitungsverfahren zählen als Eintragungen, wenn die
Person am letzten Tag stimmberechtigt ist (§ 5 Abs 4, § 14 Abs 1 Z 3; VfGH WIII1/2019). (6) Die Zahlen der
Stimmberechtigten je Land sind Parameter.

## Nicht modelliert

* Die Anfechtung der Feststellung beim VfGH binnen vier Wochen (§ 16) und deren Ausgang; ohne
  erfolgreiche Anfechtung ist hier ein Parameter (`anfechtungErfolgreich`). Die Behandlung im Nationalrat
  über die Zuleitung hinaus (Geschäftsordnung; Art 41 Abs 2 verlangt nur die Vorlage, kein Gesetz).
* Eintragungsorte und -zeiten (§ 8 Abs 1), Art der Eintragung online oder bei der Gemeinde (§ 11), Identität
  (§ 11 Abs 3), Hausbesuch (§ 11 Abs 4), Uhrzeiten (20.00 und 20.15 Uhr, §§ 6 Abs 5, 13), Verlautbarungen
  (§ 10), Vertrauenspersonen (§ 15), Datenlöschung (§ 17 Abs 3).
* Der Stichtag selbst (die Entscheidung nach § 6 Abs 2 legt ihn fest, Parameter), Feiertage über einen
  `Kalender` (Parameter), die Höchstdauer von zehn Jahren für Auslandsösterreicher (§ 2 Abs 3 WEviG),
  Staatsbürgerschaftserwerb oder Tod nach dem Stichtag, Personen, die in mehreren Gemeinden stehen.
* Die Wählerevidenz-Eintragung bei Haft (§ 2 Abs 1 Satz 2 WEviG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VoBG.Eintragung

open AVG.Fristen (Tag Datum Kalender wtNr plusMonate)
open Grundlagen.Datum (lebensalter)
open NRWO.Wahlrecht (wahlberechtigt)
open BVG.Gesetzgebung (laenderMitSechstel gelangtAnNationalrat Initiative)

/-! ## Wer ist stimmberechtigt? -/

/-- Eine Person, die beim Volksbegehren unterschrieben hat oder unterschreiben will, mit den Daten, die
    für die Stimmberechtigung zählen. -/
structure Einwohner where
  /-- Nummer der Person (jede Person zählt einmal, § 5 Abs 4 Satz 1, § 8 Abs 2 VoBG). -/
  nummer : Nat
  /-- Index (0 bis 8) des Landes der Gemeinde, in deren Wählerevidenz die Person steht (Annahme 3). -/
  land : Nat
  /-- Österreichische Staatsbürgerschaft (Wert am letzten Tag des Eintragungszeitraums, Annahme 1). -/
  staatsbuerger : Bool
  /-- Vom Wahlrecht zum Nationalrat ausgeschlossen (§ 22 NRWO; Ermessen des Gerichts, Parameter). -/
  ausgeschlossen : Bool := false
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Hauptwohnsitz im Inland. -/
  hauptwohnsitzImInland : Bool := true
  /-- Bei Hauptwohnsitz im Ausland: auf Antrag in die Wählerevidenz eingetragen (§ 3 Abs 1 WEviG). -/
  auslandsAntrag : Bool := false
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und § 3 Abs 1 WEviG: Wählerevidenz zum Stichtag. Staatsbürger, nicht ausgeschlossen,
    Hauptwohnsitz im Inland (oder im Ausland auf Antrag) und vor dem 1. Jänner des Jahres der Eintragung
    14 (Inland) bzw. 15 Jahre alt oder im Jahr der Eintragung 15 werdend (Ausland): beides heißt
    Geburtsjahr höchstens Jahr des Stichtags minus 15 (Annahme 2). -/
def inWaehlerevidenz (stichtag : Datum) (e : Einwohner) : Bool :=
  e.staatsbuerger && !e.ausgeschlossen && (e.hauptwohnsitzImInland || e.auslandsAntrag) &&
    decide (e.geburt.jahr + 15 ≤ stichtag.jahr)

/-- Das Wahlrecht zum Nationalrat nach `NRWO.Wahlrecht` mit den Daten am letzten Tag des
    Eintragungszeitraums (Art 41 Abs 2 Satz 2 B-VG). -/
def wahlrechtAm (letzterTag : Datum) (e : Einwohner) : NRWO.Wahlrecht.Person :=
  ⟨e.staatsbuerger, lebensalter e.geburt letzterTag, e.ausgeschlossen⟩

/-- § 7 VoBG, Art 41 Abs 2 Satz 2 B-VG: stimmberechtigt ist, wer am letzten Tag des Eintragungszeitraums
    das Wahlrecht zum Nationalrat besitzt und zum Stichtag in der Wählerevidenz einer Gemeinde
    eingetragen ist. -/
def stimmberechtigt (stichtag letzterTag : Datum) (e : Einwohner) : Bool :=
  wahlberechtigt (wahlrechtAm letzterTag e) && inWaehlerevidenz stichtag e

/-- Genau: Wahlrecht zum Nationalrat (am letzten Tag) und Eintragung in der Wählerevidenz (zum
    Stichtag). Der Anschluss an `NRWO.Wahlrecht`. -/
theorem stimmberechtigt_iff (st lt : Datum) (e : Einwohner) :
    stimmberechtigt st lt e = true ↔
      wahlberechtigt (wahlrechtAm lt e) = true ∧ inWaehlerevidenz st e = true := by
  simp [stimmberechtigt]

/-- Unter 16 Jahren am letzten Tag ist niemand stimmberechtigt (§ 21 Abs 1 NRWO). -/
theorem unter_16_nicht_stimmberechtigt (st lt : Datum) (e : Einwohner)
    (h : lebensalter e.geburt lt < 16) : stimmberechtigt st lt e = false := by
  have := NRWO.Wahlrecht.unter_16 (wahlrechtAm lt e) h
  simp [stimmberechtigt, this]

/-- Die Zuordnung zu einem Land ändert die Stimmberechtigung nicht (Wohnsitzwechsel im Inland). -/
theorem land_aendert_stimmberechtigung_nicht (st lt : Datum) (e : Einwohner) (l : Nat) :
    stimmberechtigt st lt { e with land := l } = stimmberechtigt st lt e := by
  simp [stimmberechtigt, inWaehlerevidenz, wahlrechtAm]

/-- Wer am letzten Tag des Eintragungszeitraums (Stichtag 1. 3. 2027, letzter Tag 11. 5. 2027) 16 wird,
    ist stimmberechtigt; wer einen Tag später geboren ist, nicht. -/
theorem geburtstag_letzter_tag :
    let st : Datum := ⟨2027, 3, 1⟩
    let lt : Datum := ⟨2027, 5, 11⟩
    stimmberechtigt st lt { nummer := 1, land := 0, staatsbuerger := true, geburt := ⟨2011, 5, 11⟩ } = true ∧
    stimmberechtigt st lt { nummer := 2, land := 0, staatsbuerger := true, geburt := ⟨2011, 5, 12⟩ } = false := by
  decide

/-- Auslandsösterreicherin: mit Antrag in der Wählerevidenz und stimmberechtigt, ohne Antrag nicht. -/
theorem auslandsoesterreicherin_braucht_antrag :
    let st : Datum := ⟨2027, 3, 1⟩
    let lt : Datum := ⟨2027, 5, 11⟩
    stimmberechtigt st lt { nummer := 3, land := 0, staatsbuerger := true, geburt := ⟨1990, 1, 1⟩,
                            hauptwohnsitzImInland := false, auslandsAntrag := true } = true ∧
    stimmberechtigt st lt { nummer := 3, land := 0, staatsbuerger := true, geburt := ⟨1990, 1, 1⟩,
                            hauptwohnsitzImInland := false, auslandsAntrag := false } = false := by
  decide

/-! ## Zählung: eine Person, eine Stimme -/

/-- Streicht spätere Vermerke derselben Person (§ 5 Abs 4 Satz 1, § 8 Abs 2 VoBG). -/
def dedup (vs : List Einwohner) : List Einwohner :=
  vs.foldl (fun acc e => if acc.any (fun a => a.nummer == e.nummer) then acc else acc ++ [e]) []

/-- Die gültigen Eintragungen: Vermerke in der Datenverarbeitung (Unterstützungserklärungen, die nach § 5
    Abs 4 als Eintragungen gelten, und Eintragungen nach § 11) von Stimmberechtigten, jede Person einmal
    (VfGH WIII1/2019: beide Formen zählen gleich). -/
def gueltige (st lt : Datum) (vs : List Einwohner) : List Einwohner :=
  dedup (vs.filter (stimmberechtigt st lt))

/-- Zahl der gültigen Eintragungen je Land (Index 0 bis `n - 1`), § 14 Abs 1 Z 2 und 3 VoBG. -/
def eintragungenJeLand (n : Nat) (gs : List Einwohner) : List Nat :=
  (List.range n).map fun l => (gs.filter (fun e => e.land == l)).length

/-- Zwei Unterschriften derselben Person (eine Unterstützungserklärung, eine Eintragung) und ein Kind von
    15 Jahren: es zählt eine Person. -/
theorem doppelt_zaehlt_einmal :
    let st : Datum := ⟨2027, 3, 1⟩
    let lt : Datum := ⟨2027, 5, 11⟩
    let a : Einwohner := { nummer := 1, land := 0, staatsbuerger := true, geburt := ⟨1980, 1, 1⟩ }
    let kind : Einwohner := { nummer := 2, land := 0, staatsbuerger := true, geburt := ⟨2012, 5, 12⟩ }
    (gueltige st lt [a, a, kind]).length = 1 := by
  decide

/-! ## Das Ergebnis (Art 41 Abs 2 B-VG, § 14 VoBG) -/

/-- Wie die Feststellung der Bundeswahlbehörde nach § 14 Abs 2 VoBG ausgeht und auf welchem Weg des
    Art 41 Abs 2 ein Volksbegehren vorliegt. -/
inductive Feststellung where
  /-- Mindestens 100 000 Stimmberechtigte, aber nicht je ein Sechstel in drei Ländern. -/
  | vorliegtBundesweit
  /-- Je ein Sechstel der Stimmberechtigten dreier Länder, aber weniger als 100 000 insgesamt. -/
  | vorliegtLaender
  /-- Beides. -/
  | vorliegtBeides
  /-- Ein Volksbegehren im Sinn des Art 41 Abs 2 liegt nicht vor. -/
  | liegtNichtVor
  deriving DecidableEq, Repr

/-- Art 41 Abs 2 Satz 1, § 14 Abs 2 VoBG: `stimmberechtigte` sind die Zahlen der Stimmberechtigten je
    Land (§ 14 Abs 1 Z 1), `eintragungen` die gültigen Eintragungen je Land (Z 2 und 3). -/
def feststellung (stimmberechtigte eintragungen : List Nat) : Feststellung :=
  match decide (100000 ≤ eintragungen.sum), decide (3 ≤ laenderMitSechstel (eintragungen.zip stimmberechtigte)) with
  | true, false => .vorliegtBundesweit
  | false, true => .vorliegtLaender
  | true, true => .vorliegtBeides
  | false, false => .liegtNichtVor

/-- Liegt ein Volksbegehren im Sinn des Art 41 Abs 2 vor? -/
def vorliegt (f : Feststellung) : Bool := f != .liegtNichtVor

/-- Das Modell stimmt mit der Gesetzgebungs-Hürde in `BVG.Gesetzgebung` überein: Die Feststellung lautet
    auf „liegt vor“ genau dann, wenn das Volksbegehren an den Nationalrat gelangt. -/
theorem vorliegt_iff_gelangt (s e : List Nat) :
    vorliegt (feststellung s e) = gelangtAnNationalrat (.volksbegehren e.sum (e.zip s)) := by
  unfold feststellung vorliegt gelangtAnNationalrat
  cases h1 : decide (100000 ≤ e.sum) <;> cases h2 : decide (3 ≤ laenderMitSechstel (e.zip s)) <;>
    simp_all

/-- Alles zusammen: aus den Vermerken (Einwohner) zur Feststellung. -/
def ergebnis (st lt : Datum) (stimmberechtigte : List Nat) (vs : List Einwohner) : Feststellung :=
  feststellung stimmberechtigte (eintragungenJeLand stimmberechtigte.length (gueltige st lt vs))

/-- Die Schwelle ist scharf: Mit 100 000 Eintragungen im Land 0 (6 000 000 Stimmberechtigte im Land, kein
    Sechstel in drei Ländern) liegt ein Volksbegehren vor, mit 99 999 nicht. -/
theorem schwelle_100000 :
    feststellung [6000000, 0, 0] [100000, 0, 0] = .vorliegtBundesweit ∧
    feststellung [6000000, 0, 0] [99999, 0, 0] = .liegtNichtVor := by
  decide

/-- Nichtleerheit: Jeder Ausgang kommt vor (erfundene Zahlen). Drei Länder mit je 700 000
    Stimmberechtigten: 100 000 Eintragungen in einem Land (bundesweit), 120 000 in jedem (beides), 99 999
    (keines). Und vier Länder mit 60, 60, 60 und 600 000 Stimmberechtigten, je 10 Eintragungen in den
    ersten dreien: ein Sechstel in drei Ländern bei nur 30 Eintragungen insgesamt (Länder). -/
example :
    feststellung [700000, 700000, 700000] [100000, 0, 0] = .vorliegtBundesweit ∧
    feststellung [60, 60, 60, 600000] [10, 10, 10, 0] = .vorliegtLaender ∧
    feststellung [700000, 700000, 700000] [120000, 120000, 120000] = .vorliegtBeides ∧
    feststellung [700000, 700000, 700000] [99999, 0, 0] = .liegtNichtVor := by
  decide

/-- Hilfsfunktion: Jede Zahl der ersten Liste ist höchstens die entsprechende der zweiten. -/
def punktweiseLe : List Nat → List Nat → Bool
  | a :: as, b :: bs => decide (a ≤ b) && punktweiseLe as bs
  | [], [] => true
  | _, _ => false

theorem sum_mono : ∀ (l l' : List Nat), punktweiseLe l l' = true → l.sum ≤ l'.sum
  | [], [], _ => by simp
  | [], _ :: _, h => by simp [punktweiseLe] at h
  | _ :: _, [], h => by simp [punktweiseLe] at h
  | a :: as, b :: bs, h => by
    simp only [punktweiseLe, Bool.and_eq_true, decide_eq_true_eq] at h
    have := sum_mono as bs h.2
    simp only [List.sum_cons]
    omega

theorem sechstel_mono : ∀ (l l' s : List Nat), punktweiseLe l l' = true →
    laenderMitSechstel (l.zip s) ≤ laenderMitSechstel (l'.zip s)
  | [], [], s, _ => by simp [laenderMitSechstel]
  | [], _ :: _, s, h => by simp [punktweiseLe] at h
  | _ :: _, [], s, h => by simp [punktweiseLe] at h
  | a :: as, b :: bs, [], _ => by simp [laenderMitSechstel]
  | a :: as, b :: bs, c :: cs, h => by
    simp only [punktweiseLe, Bool.and_eq_true, decide_eq_true_eq] at h
    have ih := sechstel_mono as bs cs h.2
    unfold laenderMitSechstel at ih ⊢
    simp only [List.zip_cons_cons, List.filter_cons]
    by_cases h1 : 0 < c ∧ c ≤ 6 * a
    · have h2 : 0 < c ∧ c ≤ 6 * b := ⟨h1.1, by omega⟩
      have e1 : decide (0 < c ∧ c ≤ 6 * a) = true := decide_eq_true h1
      have e2 : decide (0 < c ∧ c ≤ 6 * b) = true := decide_eq_true h2
      simp only [e1, e2, ↓reduceIte, List.length_cons]
      omega
    · have e1 : decide (0 < c ∧ c ≤ 6 * a) = false := decide_eq_false h1
      by_cases h2 : 0 < c ∧ c ≤ 6 * b
      · have e2 : decide (0 < c ∧ c ≤ 6 * b) = true := decide_eq_true h2
        simp only [e1, e2, ↓reduceIte, List.length_cons, Bool.false_eq_true]
        omega
      · have e2 : decide (0 < c ∧ c ≤ 6 * b) = false := decide_eq_false h2
        simp only [e1, e2, ↓reduceIte, Bool.false_eq_true]
        omega

/-- Mehr Eintragungen schaden nie: Hat jedes Land mindestens so viele Eintragungen wie vorher, bleibt ein
    vorliegendes Volksbegehren vorliegend. -/
theorem vorliegt_mono (s e e' : List Nat) (hle : punktweiseLe e e' = true)
    (h : vorliegt (feststellung s e) = true) : vorliegt (feststellung s e') = true := by
  rw [vorliegt_iff_gelangt] at h ⊢
  have h1 := sum_mono e e' hle
  have h2 := sechstel_mono e e' s hle
  unfold gelangtAnNationalrat at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Die Länder-Alternative des Art 41 Abs 2 ändert nur etwas, wenn drei Länder zusammen weniger als
    600 000 Stimmberechtigte haben: Bei mindestens 600 000 (`s1 + s2 + s3`) und einem Sechstel in jedem
    (`s_i ≤ 6 * e_i`) sind schon 100 000 Eintragungen erreicht. Ob es solche Länderdrillinge gibt, folgt
    aus dem Theorem nicht (die Zahlen sind Eingabe); der Name `…_ueberfluessig` gilt nur unter
    dieser Voraussetzung. -/
theorem laender_alternative_ueberfluessig (s1 s2 s3 e1 e2 e3 : Nat)
    (h1 : s1 ≤ 6 * e1) (h2 : s2 ≤ 6 * e2) (h3 : s3 ≤ 6 * e3) (hs : 600000 ≤ s1 + s2 + s3) :
    100000 ≤ e1 + e2 + e3 := by
  omega

/-! ## Kostenbeitrag und Rückerstattung (§ 9 Abs 2, § 17 Abs 2 VoBG) -/

/-- Anm. 1 zu § 9 Abs 2 VoBG: Kostenbeitrag für die Durchführung in Cent, 3 085 Euro ab 1. 5. 2026
    (BGBl. II Nr. 94/2026). Ändert sich nach § 18 jährlich per Kundmachung; Parameter des Modells. -/
def kostenbeitragDurchfuehrungCent : Nat := 308500

/-- § 17 Abs 1 VoBG: Zuleitung an den Nationalrat, wenn ein Volksbegehren im Sinn des Art 41 Abs 2
    vorliegt und die Feststellung nicht angefochten oder die Anfechtung nicht erfolgreich war. -/
def zugeleitet (f : Feststellung) (anfechtungErfolgreich : Bool) : Bool :=
  vorliegt f && !anfechtungErfolgreich

/-- § 17 Abs 2 VoBG: Rückerstattung in Cent: bei Zuleitung das Fünffache des Kostenbeitrags nach § 9
    Abs 2 und des Kostenbeitrags nach § 3 Abs 3 Z 5, sonst nichts. -/
def rueckerstattungCent (durchfuehrung anmeldung : Nat) (f : Feststellung)
    (anfechtungErfolgreich : Bool) : Nat :=
  if zugeleitet f anfechtungErfolgreich then 5 * (durchfuehrung + anmeldung) else 0

/-- Ohne Volksbegehren im Sinn des Art 41 Abs 2 gibt es nichts zurück. -/
theorem rueckerstattung_nur_bei_volksbegehren (d a : Nat) (anf : Bool) :
    rueckerstattungCent d a .liegtNichtVor anf = 0 := by
  simp [rueckerstattungCent, zugeleitet, vorliegt]

/-- Mit Zuleitung gibt es das Fünffache zurück; Stand 1. 5. 2026: 5 × (3 085 + 685,40) = 18 852 Euro. -/
theorem rueckerstattung_fuenffach :
    rueckerstattungCent kostenbeitragDurchfuehrungCent Einleitung.kostenbeitragAnmeldungCent
      .vorliegtBundesweit false = 1885200 ∧
    rueckerstattungCent kostenbeitragDurchfuehrungCent Einleitung.kostenbeitragAnmeldungCent
      .vorliegtBundesweit true = 0 ∧
    rueckerstattungCent kostenbeitragDurchfuehrungCent Einleitung.kostenbeitragAnmeldungCent
      .liegtNichtVor false = 0 := by
  decide

/-! ## Der Eintragungszeitraum (§ 6 Abs 3 und 4 VoBG) -/

/-- Zahl der gesetzlichen Feiertage im Zeitraum von `beginn` bis `ende`. Karfreitag und der 24. Dezember
    (`Kalender.keineFeiertage`) sind keine gesetzlichen Feiertage. -/
def feiertageImZeitraum (k : Kalender) (beginn ende : Tag) : Nat :=
  (((List.range (ende + 1 - beginn)).map (beginn + ·)).filter
    (fun t => k.freieTage.contains t && !k.keineFeiertage.contains t)).length

/-- § 6 Abs 3 VoBG: Beginn und Ende an einem Werktag (nicht Samstag oder Sonntag; `wtNr` 0 bis 4), Länge
    acht Tage plus Zahl der gesetzlichen Feiertage im Zeitraum (Annahme 4). -/
def zeitraumOk (k : Kalender) (beginn ende : Tag) : Bool :=
  decide (beginn ≤ ende) && decide (wtNr beginn < 5) && decide (wtNr ende < 5) &&
    decide (ende + 1 - beginn = 8 + feiertageImZeitraum k beginn ende)

/-- § 6 Abs 4 VoBG: mindestens acht Wochen (56 Tage) zwischen Verlautbarung und erstem Tag; das Ende
    nicht später als sechs Monate nach der Verlautbarung. -/
def fristenOk (verlautbarung : Datum) (beginn ende : Tag) : Bool :=
  decide (verlautbarung.toTag + 56 ≤ beginn) && decide (ende ≤ (plusMonate verlautbarung 6).toTag)

/-- Der Eintragungszeitraum ist zulässig (§ 6 Abs 3 und 4 VoBG). -/
def zeitraumZulaessig (k : Kalender) (verlautbarung : Datum) (beginn ende : Tag) : Bool :=
  zeitraumOk k beginn ende && fristenOk verlautbarung beginn ende

/-- Ohne gesetzlichen Feiertag im Zeitraum dauert er genau acht Tage. -/
theorem zeitraum_ohne_feiertag_acht_tage (k : Kalender) (b e : Nat)
    (h : zeitraumOk k b e = true) (hf : feiertageImZeitraum k b e = 0) : e + 1 = b + 8 := by
  simp only [zeitraumOk, Bool.and_eq_true, decide_eq_true_eq] at h
  rw [hf] at h
  have h1 : b ≤ e := h.1.1.1
  have h2 : e + 1 - b = 8 + 0 := h.2
  clear h
  omega

/-- Nichtleerheit: Montag, 3. 5. 2027 bis Dienstag, 11. 5. 2027 (Christi Himmelfahrt am Donnerstag
    6. 5. 2027 liegt im Zeitraum, daher neun Tage), Verlautbarung am 1. 3. 2027: zulässig. Ohne den
    Verlängerungstag (acht Tage bis Montag, 10. 5.) nicht; zu kurzer Abstand zur Verlautbarung nicht;
    Beginn an einem Samstag nicht. Ein Zeitraum ohne Feiertag (Montag, 15. 3. bis Montag, 22. 3. 2027)
    dauert acht Tage. -/
example :
    let k := AVG.Fristen.kalender2026
    let t := AVG.Fristen.tagNr
    let v : Datum := ⟨2027, 3, 1⟩
    zeitraumZulaessig k v (t 2027 5 3) (t 2027 5 11) = true ∧
    zeitraumZulaessig k v (t 2027 5 3) (t 2027 5 10) = false ∧
    zeitraumZulaessig k v (t 2027 4 12) (t 2027 4 19) = false ∧
    zeitraumZulaessig k v (t 2027 5 8) (t 2027 5 17) = false ∧
    zeitraumZulaessig k v (t 2027 3 15) (t 2027 3 22) = false ∧
    zeitraumOk k (t 2027 3 15) (t 2027 3 22) = true := by
  decide

end AustrianLawLean.VoBG.Eintragung
