import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AerzteG.Ausbildungsqualitaet

/-!
# Ärztegesetz 1998: Lehrpraxen, Lehrgruppenpraxen, Lehrambulatorien (§§ 12 bis 13)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 12 (`NOR40279724`), § 12a (`NOR40279726`), § 13 (`NOR40279699`).

Zum Vergleich gelesen: § 12 in der ab 1. Juni 2030 geltenden Fassung. Geltung: § 12 Abs 2 Z 7 und § 12a
Abs 2 Z 7 in dieser Fassung vom 29. März 2024 bis 31. Mai 2030 (§ 254c Abs 3); § 13 Abs 2 Z 1 und 7 seit 1. Juni 2026 (§ 263
Abs 3), § 13 Abs 2 Z 2 seit dem Tag nach der Kundmachung der Novelle BGBl. I Nr. 65/2026. Frühere Fassungen rechnet das
Modul nicht.

Zitate:
* **§ 12 Abs 2 Z 5** (Auszug): „bei Betreuung von zumindest 800 Patientinnen/Patienten pro Quartal in einem
  Durchrechnungszeitraum von einem Jahr gegeben, wobei diese Zahl aus berücksichtigungswürdigen Gründen“ […] „um
  höchstens 50 unterschritten werden darf“.
* **§ 12 Abs 2 Z 12:** „die/der Antragstellende in den letzten 15 Jahren vor der Antragstellung keine Kündigung eines
  Einzelvertrages durch einen Krankenversicherungsträger oder eine Krankenfürsorgeeinrichtung erhalten hat“.
* **§ 13 Abs 8 Satz 2:** „Die Wochendienstzeit darf jedoch um höchstens die Hälfte der Kernausbildungszeit (Abs. 6)
  herabgesetzt werden.“

## Rechtsprechung

Justiz (Rechtssätze, 1. Jänner 2027; auch unter „ÄrzteG §N“ gesucht, dort nur Treffer zu älteren Ärztegesetzen mit anderer
Zählung): zu §§ 12, 12a und 13 je 0 Treffer. VwGH: zu §§ 12 und 12a 0 Treffer, zu § 13 vier Rechtssätze einer
Entscheidung, Ro 2022/11/0008: § 13 enthält eigene Vorschriften für selbständige Ambulatorien, zwischen ihnen und
§ 10 besteht keine freie Wahl (`ECLI:AT:VWGH:2023:RO2022110008.J04`); siehe `AerzteG/Ausbildungsstaetten`. VfGH nicht
abgefragt.

## Spannungen

### § 13 Abs 8 verweist für die Kernausbildungszeit auf Abs 6

**Art:** Wortlaut. **Wortlaut:** „um höchstens die Hälfte der Kernausbildungszeit (Abs. 6)“; die Kernausbildungszeit von
35 Wochenstunden steht in Abs 7, Abs 6 regelt die Ausbildungspflicht. **Modell:** Lesart: Gemeint ist die
Kernausbildungszeit des Abs 7 (`lehrambulatoriumTeilzeitZulaessig`).

## Annahmen

* Ob eine Ordinationsstätte, Praxis oder ein Ambulatorium Ausstattung und Konzept hat, ist Angabe, das
  Leistungsspektrum eine Wertung.
* Die Fristen von 15 und fünf Jahren rechnet das Modell als Jahresfrist vom Tag der Antragstellung zurück: Ein Ereignis
  am Tag 15 (fünf) Jahre vor dem Antrag schadet noch (Lesart).

## Nicht modelliert

* Das Anerkennungsverfahren, das Verzeichnis und die Richtzahlen der Verordnung.
* Die Mitarbeit der Turnusärzte außerhalb der Praxis (§ 12 Abs 6 Satz 5, § 12a Abs 7 Satz 5) und die Information der
  Patienten (Satz 4 bzw. 3).

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p13/abs8/satz4: Vermerk über die Aufhebung des Abs 9, kein Normsatz`
* `@nicht-modelliert 10011138/p12/abs2/s1: Antrag mit Unterlagen zu den Voraussetzungen; Verfahren ohne eigene Rechtsfolge`
* `@nicht-modelliert 10011138/p12a/abs2/s1: Antrag mit Unterlagen; Verfahren ohne eigene Rechtsfolge`
* `@nicht-modelliert 10011138/p13/abs2/s1: Antrag mit Unterlagen; Verfahren ohne eigene Rechtsfolge`
* `@nicht-modelliert 10011138/p12/abs1: Begriff der Lehrpraxis und Verzeichnis`
* `@nicht-modelliert 10011138/p12a/abs1: Begriff der Lehrgruppenpraxis und Verzeichnis`
* `@nicht-modelliert 10011138/p13/abs1: Begriff des Lehrambulatoriums und Verzeichnis`
* `@nicht-modelliert 10011138/p12/abs6/satz2: Ausbildungspflicht ohne genannte Folge`
* `@nicht-modelliert 10011138/p12/abs6/satz3: laufende Überprüfung der Kenntnisse ohne genannte Folge`
* `@nicht-modelliert 10011138/p12/abs6/satz4: Mitarbeit und Information der Patienten`
* `@nicht-modelliert 10011138/p12/abs6/satz5: Mitarbeit außerhalb der Lehrpraxis „sofern dienlich“`
* `@nicht-modelliert 10011138/p12a/abs7/satz1: Ausbildungspflicht ohne genannte Folge`
* `@nicht-modelliert 10011138/p12a/abs7/satz2: bestqualifizierende Ausbildung in kürzester Zeit ohne Maß`
* `@nicht-modelliert 10011138/p12a/abs7/satz3: laufende Überprüfung der Kenntnisse`
* `@nicht-modelliert 10011138/p12a/abs7/satz4: Mitarbeit und Information der Patienten`
* `@nicht-modelliert 10011138/p12a/abs7/satz5: Mitarbeit außerhalb der Praxis „sofern dienlich“`
* `@nicht-modelliert 10011138/p13/abs6: Ausbildungspflicht, Unterstützung, Überprüfung und Mitarbeit ohne Rechengröße`
* `@nicht-modelliert 10011138/p12a/abs4/satz2: Inhalt des Bescheids (Bestimmung der Sonderfächer) ohne genannte Folge`
* `@nicht-modelliert 10011138/p12/abs5a: Meldung der Umstrukturierung; die Anerkennung bleibt bei erfüllten Voraussetzungen (Anerkennungsprüfung)`
* `@nicht-modelliert 10011138/p12a/abs6a: Meldung der Umstrukturierung; die Anerkennung bleibt bei erfüllten Voraussetzungen`
-/

-- Modultabelle: §§ 12, 12a, 13 ÄrzteG (Anerkennung, Patientenfrequenz, Erfahrung, Ausschlüsse, Plätze, Erlöschen) | `aerzteg_patientenfrequenz_toleranz`, `aerzteg_lehrpraxis_erfahrung_uebergang`, `aerzteg_ausschlussfristen`

namespace AustrianLawLean.AerzteG.Lehrpraxen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p12/abs2/z5, 10011138/p12a/abs2/z5, 10011138/p13/abs2/z7
    Patientenfrequenz bei Allgemeinmedizin: 800 Patienten je Quartal im Jahresschnitt, je Vollzeitäquivalent (bei der
    Lehrpraxis ist `vzae` gleich 1); aus berücksichtigungswürdigen Gründen um höchstens 50 weniger. Lesart: „diese Zahl“
    sind die 800 je Vollzeitäquivalent, die 50 gelten also ebenfalls je Vollzeitäquivalent. -/
def patientenfrequenzGenuegt (patientenProQuartal vzae : Nat) (grund : Wertung) : Wertung :=
  if vzae == 0 then .offen
  else if 800 * vzae ≤ patientenProQuartal then .ja
  else if 750 * vzae ≤ patientenProQuartal then grund
  else .nein

/-- Die berufliche Erfahrung nach Z 7. -/
inductive Erfahrung where
  /-- Arzt für Allgemeinmedizin mit mindestens dreijähriger freiberuflicher Erfahrung. -/
  | allgemeinmedizin
  /-- Facharzt des entsprechenden Sonderfaches mit mindestens dreijähriger freiberuflicher Erfahrung. -/
  | facharztDesFaches
  /-- Keine der beiden. -/
  | keine
  deriving DecidableEq, Repr

/-- @key 10011138/p12/abs2/z7, 10011138/p12a/abs2/z7, 10011138/p254c/abs3
    § 12 Abs 2 Z 7, § 12a Abs 2 Z 7 nach § 254c Abs 3: Vom 29. März 2024 bis 31. Mai 2030 genügt auch ein Arzt für
    Allgemeinmedizin, danach wieder nur der Facharzt des Sonderfaches. Vor dem 29. März 2024 offen. -/
def erfahrungGenuegt (tag : Datum) : Erfahrung → Wertung
  | .facharztDesFaches => if Datum.le ⟨2024, 3, 29⟩ tag then .ja else .offen
  | .allgemeinmedizin =>
      if Datum.lt tag ⟨2024, 3, 29⟩ then .offen else Wertung.ofBool (Datum.le tag ⟨2030, 5, 31⟩)
  | .keine => if Datum.le ⟨2024, 3, 29⟩ tag then .nein else .offen

/-- @key 10011138/p12/abs2/z12, 10011138/p12a/abs2/z12, 10011138/p13/abs2/z13
    Keine Kündigung eines Einzelvertrages durch Krankenversicherungsträger oder Krankenfürsorge in den letzten 15 Jahren
    vor dem Antrag. Eine Kündigung nach dem Antrag fällt nicht in diese Zeit. -/
def keineKuendigungIn15Jahren (kuendigung : Option Datum) (antrag : Datum) : Bool :=
  match kuendigung with
  | none => true
  | some k => Datum.lt antrag k || Datum.lt (Datum.plusJahre k 15) antrag

/-- @key 10011138/p12/abs2/z13, 10011138/p12a/abs2/z13, 10011138/p13/abs2/z14
    Keine rechtskräftige Honorarrückzahlungsentscheidung nach einem Schiedskommissionsverfahren in den letzten fünf
    Jahren vor dem Antrag. Eine Entscheidung nach dem Antrag fällt nicht in diese Zeit. -/
def keineRueckzahlungIn5Jahren (entscheidung : Option Datum) (antrag : Datum) : Bool :=
  match entscheidung with
  | none => true
  | some k => Datum.lt antrag k || Datum.lt (Datum.plusJahre k 5) antrag

/-- Die Voraussetzungen, die alle drei Einrichtungen haben (§ 12 Abs 2, § 12a Abs 2, § 13 Abs 2). -/
structure Voraussetzungen where
  /-- Z 1 (§ 13: Z 3): räumliche Ausstattung mit eigenem Untersuchungsraum. -/
  raeume : Bool
  /-- Z 2 (§ 13: Z 4): apparative oder fachliche Ausstattung. -/
  apparate : Bool
  /-- Z 3 (§ 13: Z 5): adäquate EDV, bei Kassenvertrag den Gesamtverträgen entsprechend. -/
  edv : Bool
  /-- Z 4 (§ 13: Z 6): ausreichendes Leistungsspektrum (Wertung). -/
  leistungsspektrum : Wertung
  /-- Patientenfrequenz: bei Allgemeinmedizin nach `patientenfrequenzGenuegt`, sonst nach der Wertung. -/
  patientenfrequenz : Wertung
  /-- Schriftliches Ausbildungskonzept mit Evaluierungsgespräch. -/
  konzept : Bool
  /-- Erfahrung oder Beschäftigung (Z 7 bzw. § 13 Abs 2 Z 1 und 2), etwa nach `erfahrungGenuegt`. -/
  anleitung : Wertung
  /-- Zwölfstündiges Lehrpraxisleitungsseminar. -/
  seminar : Bool
  /-- Kenntnisse der Gesundheitsökonomie. -/
  oekonomie : Bool
  /-- Gültiges Fortbildungsdiplom. -/
  fortbildungsdiplom : Bool
  /-- Grundsätze ökonomischer Verschreibung befolgt. -/
  oekonomischeVerschreibung : Bool
  /-- Keine Kündigung in den letzten 15 Jahren. -/
  keineKuendigung : Bool
  /-- Keine Rückzahlungsentscheidung in den letzten fünf Jahren. -/
  keineRueckzahlung : Bool
  /-- Anhörung des Dachverbandes erfolgt. -/
  anhoerung : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p12/abs2/satz1, 10011138/p12/abs2/z1, 10011138/p12/abs2/z2, 10011138/p12/abs2/z3, 10011138/p12/abs2/z4, 10011138/p12/abs2/z6, 10011138/p12/abs2/z8-11, 10011138/p12/abs2/z14, 10011138/p12a/abs2/satz1, 10011138/p12a/abs2/z1-4, 10011138/p12a/abs2/z6, 10011138/p12a/abs2/z8-11, 10011138/p12a/abs2/z14, 10011138/p13/abs2/satz1, 10011138/p13/abs2/z3-6, 10011138/p13/abs2/z8-12, 10011138/p13/abs2/z15
    Anerkennung: zu erteilen, wenn alle Voraussetzungen nachweislich vorliegen. -/
def anerkennung (v : Voraussetzungen) : Wertung :=
  if !v.raeume || !v.apparate || !v.edv || !v.konzept || !v.seminar || !v.oekonomie || !v.fortbildungsdiplom ||
      !v.oekonomischeVerschreibung || !v.keineKuendigung || !v.keineRueckzahlung || !v.anhoerung then .nein
  else Wertung.und v.leistungsspektrum (Wertung.und v.patientenfrequenz v.anleitung)

/-- @key 10011138/p13/abs2/z1, 10011138/p13/abs2/z2
    § 13 Abs 2 Z 1 und 2: Im Lehrambulatorium ist zumindest ein Facharzt des Sonderfaches als
    Ausbildungsverantwortlicher beschäftigt, und während der Betriebszeiten ist er oder sein Stellvertreter so da, dass
    nur unter Anleitung und Aufsicht gearbeitet wird. -/
def lehrambulatoriumAufsicht (facharztBeschaeftigt anwesenheitDecktBetriebszeiten : Bool) : Bool :=
  facharztBeschaeftigt && anwesenheitDecktBetriebszeiten

/-- @key 10011138/p12/abs6/satz1
    § 12 Abs 6: je Planstellen-Vollzeitäquivalent eine Turnusärztin in Vollzeit oder höchstens zwei in Teilzeit; gemischt
    zählt jede Vollzeitkraft wie zwei Teilzeitkräfte. Für Lehrgruppenpraxen sagt § 12a Abs 2 Z 7 dasselbe. -/
def lehrpraxisPlaetzeEingehalten (vzae vollzeit teilzeit : Nat) : Bool :=
  decide (2 * vollzeit + teilzeit ≤ 2 * vzae)

/-- @key 10011138/p12/abs6/satz6
    § 12 Abs 6: Ausbildung im Arbeitsverhältnis, Kernausbildungszeit mindestens 30 Wochenstunden untertags, jedenfalls
    die Ordinationszeiten. Das Maß gilt für Vollzeit; für Teilzeit siehe `praxisTeilzeitZulaessig`. -/
def lehrpraxisKernzeit (arbeitsverhaeltnis : Bool) (wochenstunden : Nat) (umfasstOrdinationszeiten : Bool) : Bool :=
  arbeitsverhaeltnis && decide (30 ≤ wochenstunden) && umfasstOrdinationszeiten

/-- @key 10011138/p12a/abs7/satz6
    § 12a Abs 7: Ausbildung in der Lehrgruppenpraxis im Arbeitsverhältnis, mindestens 30 Wochenstunden untertags
    (Vollzeit; für Teilzeit siehe `praxisTeilzeitZulaessig`). -/
def lehrgruppenpraxisKernzeit (arbeitsverhaeltnis : Bool) (wochenstunden : Nat) : Bool :=
  arbeitsverhaeltnis && decide (30 ≤ wochenstunden)

/-- @key 10011138/p12/abs7, 10011138/p12a/abs8
    § 12 Abs 7, § 12a Abs 8: Teilzeit nur auf Wunsch, die Wochendienstzeit höchstens auf die Hälfte herabgesetzt; dann
    verlängert sich die Dauer (`teilzeitVerlaengert`). -/
def praxisTeilzeitZulaessig (aufWunsch : Bool) (teilzeitStunden vollzeitStunden : Nat) (qualitaetGewahrt : Wertung) : Wertung :=
  if !aufWunsch || decide (2 * teilzeitStunden < vollzeitStunden) then .nein else qualitaetGewahrt

/-- @key 10011138/p12/abs7/satz3, 10011138/p12a/abs8/satz3, 10011138/p13/abs8/satz3
    Mindest- und Höchstdauer verlängern sich „entsprechend“; Lesart: Im Verhältnis zur Vollzeit, wie nach § 11 Abs 9.
    Ist die verlängerte Mindestdauer erreicht? -/
def teilzeitVerlaengert (monateTeilzeit teilzeitStunden vollzeitStunden mindestMonate : Nat) : Bool :=
  Ausbildungsqualitaet.teilzeitDauerErreicht monateTeilzeit teilzeitStunden vollzeitStunden mindestMonate

/-- @key 10011138/p13/abs7
    § 13 Abs 7: 35 Wochenstunden Kernausbildungszeit untertags, davon mindestens 25 zwischen 7 und 16 Uhr (Vollzeit; für
    Teilzeit siehe `lehrambulatoriumTeilzeitZulaessig`). -/
def lehrambulatoriumKernzeit (wochenstunden zwischen7und16 : Nat) : Bool :=
  decide (wochenstunden = 35) && decide (25 ≤ zwischen7und16)

/-- @key 10011138/p13/abs8/satz1, 10011138/p13/abs8/satz2
    § 13 Abs 8: Teilzeit auf Wunsch; die Wochendienstzeit höchstens um die Hälfte der Kernausbildungszeit
    (35 Stunden) herabgesetzt, also um höchstens 17 und eine halbe Stunde (in halben Stunden gerechnet). -/
def lehrambulatoriumTeilzeitZulaessig (aufWunsch : Bool) (herabsetzungHalbeStunden : Nat) (qualitaetGewahrt : Wertung) : Wertung :=
  if !aufWunsch || decide (35 < herabsetzungHalbeStunden) then .nein else qualitaetGewahrt

/-- @key 10011138/p13/abs4, 10011138/p12a/abs4/satz1
    § 13 Abs 4, § 12a Abs 4: Mit der Anerkennung ist die Zahl der Ausbildungsstellen festzusetzen; ohne Anerkennung gibt
    es keine. -/
def ausbildungsstellenFestsetzbar (anerkannt : Bool) (stellen : Nat) : Wertung :=
  if !anerkannt && decide (0 < stellen) then .nein else .offen

/-- @key 10011138/p13/abs5
    § 13 Abs 5: je Ausbildungsstelle mindestens ein Facharzt-Vollzeitäquivalent des Faches. -/
def lehrambulatoriumStellenDeckel (stellen vzaeFachaerzte : Nat) : Bool :=
  decide (stellen ≤ vzaeFachaerzte)

/-- @key 10011138/p12/abs4, 10011138/p12a/abs5, 10011138/p13/abs10
    Rücknahme bei ursprünglichem Mangel, Wegfall, Nichterfüllung der Anforderungen oder Veränderungen, die die Ausbildung
    nicht mehr gewährleisten. -/
def ruecknahmePflicht (urspruenglich weggefallen nichtErfuellt veraenderungen : Bool) : Bool :=
  urspruenglich || weggefallen || nichtErfuellt || veraenderungen

/-- @key 10011138/p12/abs5, 10011138/p12a/abs6
    § 12 Abs 5, § 12a Abs 6: Die Anerkennung erlischt mit Schließung oder freiwilliger Zurücklegung, mit Einstellung,
    Untersagung oder Erlöschen der Berufsberechtigung (Inhaber bzw. Ausbildungsverantwortlicher) erst, wenn dieses Datum in
    die Ärzteliste eingetragen ist (`eingetragen`). -/
def anerkennungErlischt (geschlossen berufsausuebungEingestelltOderUntersagt berechtigungErloschen eingetragen
    zurueckgelegt : Bool) : Bool :=
  geschlossen || ((berufsausuebungEingestelltOderUntersagt || berechtigungErloschen) && eingetragen) || zurueckgelegt

/-- Die Patientenzahl je Quartal und Vollzeitäquivalent: ab 800 genügt sie, 750 bis 799 nur aus berücksichtigungswürdigen
    Gründen. -/
theorem aerzteg_patientenfrequenz_toleranz :
    patientenfrequenzGenuegt 800 1 .nein = .ja ∧ patientenfrequenzGenuegt 799 1 .ja = .ja ∧
    patientenfrequenzGenuegt 799 1 .nein = .nein ∧ patientenfrequenzGenuegt 750 1 .ja = .ja ∧
    patientenfrequenzGenuegt 749 1 .ja = .nein ∧ patientenfrequenzGenuegt 1600 2 .nein = .ja ∧
    patientenfrequenzGenuegt 1599 2 .nein = .nein ∧ patientenfrequenzGenuegt 1500 2 .ja = .ja ∧
    patientenfrequenzGenuegt 1499 2 .ja = .nein ∧ patientenfrequenzGenuegt 800 0 .ja = .offen := by
  decide

/-- Der Arzt für Allgemeinmedizin genügt in der Lehrpraxis nur bis 31. Mai 2030. -/
theorem aerzteg_lehrpraxis_erfahrung_uebergang :
    erfahrungGenuegt ⟨2027, 1, 1⟩ .allgemeinmedizin = .ja ∧ erfahrungGenuegt ⟨2030, 5, 31⟩ .allgemeinmedizin = .ja ∧
    erfahrungGenuegt ⟨2030, 6, 1⟩ .allgemeinmedizin = .nein ∧ erfahrungGenuegt ⟨2030, 6, 1⟩ .facharztDesFaches = .ja ∧
    erfahrungGenuegt ⟨2024, 3, 29⟩ .allgemeinmedizin = .ja ∧ erfahrungGenuegt ⟨2024, 3, 28⟩ .allgemeinmedizin = .offen ∧
    erfahrungGenuegt ⟨2024, 3, 28⟩ .facharztDesFaches = .offen ∧ erfahrungGenuegt ⟨2027, 1, 1⟩ .keine = .nein ∧
    erfahrungGenuegt ⟨2024, 3, 28⟩ .keine = .offen := by
  decide

/-- Eine Kündigung schadet 15 Jahre lang, eine Rückzahlungsentscheidung fünf Jahre lang. -/
theorem aerzteg_ausschlussfristen :
    keineKuendigungIn15Jahren (some ⟨2012, 3, 1⟩) ⟨2027, 3, 1⟩ = false ∧
    keineKuendigungIn15Jahren (some ⟨2012, 3, 1⟩) ⟨2027, 3, 2⟩ = true ∧ keineKuendigungIn15Jahren none ⟨2027, 1, 1⟩ = true ∧
    keineRueckzahlungIn5Jahren (some ⟨2022, 3, 1⟩) ⟨2027, 3, 1⟩ = false ∧
    keineRueckzahlungIn5Jahren (some ⟨2022, 3, 1⟩) ⟨2027, 3, 2⟩ = true ∧ keineRueckzahlungIn5Jahren none ⟨2027, 1, 1⟩ = true ∧
    keineKuendigungIn15Jahren (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = false ∧ keineKuendigungIn15Jahren (some ⟨2027, 3, 2⟩) ⟨2027, 3, 1⟩ = true ∧
    keineRueckzahlungIn5Jahren (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = false ∧ keineRueckzahlungIn5Jahren (some ⟨2027, 3, 2⟩) ⟨2027, 3, 1⟩ = true := by
  decide

/-- Beispiel: alle Voraussetzungen erfüllt. -/
def praxisErfuellt : Voraussetzungen :=
  { raeume := true, apparate := true, edv := true, leistungsspektrum := .ja, patientenfrequenz := .ja, konzept := true,
    anleitung := .ja, seminar := true, oekonomie := true, fortbildungsdiplom := true, oekonomischeVerschreibung := true,
    keineKuendigung := true, keineRueckzahlung := true, anhoerung := true }

example :
    anerkennung praxisErfuellt = .ja ∧ anerkennung { praxisErfuellt with raeume := false } = .nein ∧
    anerkennung { praxisErfuellt with apparate := false } = .nein ∧ anerkennung { praxisErfuellt with edv := false } = .nein ∧
    anerkennung { praxisErfuellt with konzept := false } = .nein ∧ anerkennung { praxisErfuellt with seminar := false } = .nein ∧
    anerkennung { praxisErfuellt with oekonomie := false } = .nein ∧
    anerkennung { praxisErfuellt with fortbildungsdiplom := false } = .nein ∧
    anerkennung { praxisErfuellt with oekonomischeVerschreibung := false } = .nein ∧
    anerkennung { praxisErfuellt with keineKuendigung := false } = .nein ∧
    anerkennung { praxisErfuellt with keineRueckzahlung := false } = .nein ∧
    anerkennung { praxisErfuellt with anhoerung := false } = .nein ∧
    anerkennung { praxisErfuellt with leistungsspektrum := .offen } = .offen ∧
    anerkennung { praxisErfuellt with patientenfrequenz := .nein } = .nein ∧
    anerkennung { praxisErfuellt with anleitung := .offen } = .offen := by
  decide

example :
    lehrambulatoriumAufsicht true true = true ∧ lehrambulatoriumAufsicht false true = false ∧
    lehrambulatoriumAufsicht true false = false ∧
    lehrpraxisPlaetzeEingehalten 1 1 0 = true ∧ lehrpraxisPlaetzeEingehalten 1 0 2 = true ∧
    lehrpraxisPlaetzeEingehalten 1 0 3 = false ∧ lehrpraxisPlaetzeEingehalten 1 1 1 = false ∧
    lehrpraxisPlaetzeEingehalten 2 1 2 = true ∧
    lehrpraxisKernzeit true 30 true = true ∧ lehrpraxisKernzeit false 30 true = false ∧
    lehrpraxisKernzeit true 29 true = false ∧ lehrpraxisKernzeit true 30 false = false ∧
    lehrgruppenpraxisKernzeit true 30 = true ∧ lehrgruppenpraxisKernzeit true 29 = false ∧
    lehrgruppenpraxisKernzeit false 30 = false := by
  decide

example :
    praxisTeilzeitZulaessig true 20 40 .ja = .ja ∧ praxisTeilzeitZulaessig true 19 40 .ja = .nein ∧
    praxisTeilzeitZulaessig false 30 40 .ja = .nein ∧ praxisTeilzeitZulaessig true 30 40 .offen = .offen ∧
    teilzeitVerlaengert 12 20 40 6 = true ∧ teilzeitVerlaengert 11 20 40 6 = false ∧
    lehrambulatoriumKernzeit 35 25 = true ∧ lehrambulatoriumKernzeit 35 24 = false ∧
    lehrambulatoriumKernzeit 34 25 = false ∧ lehrambulatoriumKernzeit 36 25 = false ∧
    lehrambulatoriumTeilzeitZulaessig true 35 .ja = .ja ∧ lehrambulatoriumTeilzeitZulaessig true 36 .ja = .nein ∧
    lehrambulatoriumTeilzeitZulaessig false 10 .ja = .nein ∧ lehrambulatoriumTeilzeitZulaessig true 10 .offen = .offen := by
  decide

example :
    ausbildungsstellenFestsetzbar false 1 = .nein ∧ ausbildungsstellenFestsetzbar false 0 = .offen ∧
    ausbildungsstellenFestsetzbar true 2 = .offen ∧
    lehrambulatoriumStellenDeckel 2 2 = true ∧ lehrambulatoriumStellenDeckel 3 2 = false ∧
    ruecknahmePflicht false false false false = false ∧ ruecknahmePflicht true false false false = true ∧
    ruecknahmePflicht false true false false = true ∧ ruecknahmePflicht false false true false = true ∧
    ruecknahmePflicht false false false true = true ∧
    anerkennungErlischt false false false true false = false ∧ anerkennungErlischt true false false false false = true ∧
    anerkennungErlischt false true false true false = true ∧ anerkennungErlischt false false true true false = true ∧
    anerkennungErlischt false true true false false = false ∧ anerkennungErlischt false false false false true = true := by
  decide

/-- Der erste Tag der Übergangszeit (29. März 2024) und zwei Vollzeitkräfte auf eine Planstelle. -/
example :
    erfahrungGenuegt ⟨2024, 3, 29⟩ .facharztDesFaches = .ja ∧ erfahrungGenuegt ⟨2024, 3, 28⟩ .facharztDesFaches = .offen ∧
    erfahrungGenuegt ⟨2024, 3, 29⟩ .keine = .nein ∧ erfahrungGenuegt ⟨2024, 3, 28⟩ .keine = .offen ∧
    lehrpraxisPlaetzeEingehalten 1 2 0 = false := by
  decide

end AustrianLawLean.AerzteG.Lehrpraxen
