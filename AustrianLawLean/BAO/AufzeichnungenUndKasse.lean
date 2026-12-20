import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.BuchfuehrungInventar

/-! # Aufbewahrung, Kassen und Aufzeichnungspflichten

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, BarUV 2015 § 6 (NOR40174697).

§ 6 (Auszug): „Betriebe sind hinsichtlich ihrer Umsätze, bei denen keine Gegenleistung durch Bezahlung mit Bargeld unmittelbar an den Leistungserbringer erfolgt und denen im Wege einer Online-Plattform abgeschlossene Vereinbarungen zugrunde liegen, von der Registrierkassenpflicht nach § 131b BAO ausgenommen.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* BAO § 131 (NOR40274681)
* BAO § 131b (NOR40186000)
* BAO § 132 (NOR12057374)
* BAO § 132a (NOR40274682)
* BAO § 323 (NOR40279883)
* UGB § 190 (NOR40279622)
* UGB § 212 (NOR40167603)
* UStG 1994 § 18 (NOR40263529)
* UStG 1994 § 28 (NOR40279898)
* BarUV 2015 § 1 (NOR40174692)
* BarUV 2015 § 2 (NOR40274671)
* BarUV 2015 § 3 (NOR40185801)
* BarUV 2015 § 4 (NOR40174695)
* BarUV 2015 § 5 (NOR40174696)
* BarUV 2015 § 9 (NOR40274672)
* RKSV § 7 (NOR40185855)
* FinStrG § 49d (NOR40218700)
* FinStrG § 51a (NOR40273561)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Befunde

* **Modellabweichung** (`mitPlattform`) — UStG § 18 Abs. 11–12 und § 28 Abs. 47. Für 2019 ist diese Plattformfrist offen, auch wenn die Bestandsfunktion in UStG.Aufzeichnung ein Fristjahr berechnet. Andere laufende Pflichten haben Vorrang.
* **Annahme** (`aufbewahrung`) — BAO § 132a Abs. 7. Bei vollständig erfasstem Berechtigungsausweis entfällt im Modell die gesonderte Durchschrift. Die Sicherung ist weiterhin zu prüfen.
* **Annahme** (`eintragung`) — BAO § 131 Abs. 1 Z 2 lit. a. Berechnet wird der nominelle Termin ab 2026. Abzugssteuern nach lit. b und die Verschiebung des Fristendes sind getrennt zu prüfen.

## Nicht modelliert

* Automatische Löschfreigabe, vollständige RKSV-Konformität, Schuldbeweis und konkrete Strafbemessung.
-/
-- Modultabelle: Aufbewahrung, Kassen und Aufzeichnungspflichten | `fristjahr`, `status`, `verfahren_geht_vor`

/- RIS 10003940 §§ 131, 132, 10001702 §§ 190, 212, 10004873 § 18 Abs. 10.
   Fristuntergrenzen, keine Löschfreigabe. Spezialfälle nur nach bestätigter
   Zuordnung. Gesetzliche Aufbewahrungspflicht als solche vorausgesetzt. -/
namespace AustrianLawLean.UGB.Unterlagen
open BuchfuehrungInventar

inductive Bezug where
  | baoBuch (jahrFuerDasEingetragenWurde : Nat)
  | baoBeleg (bezugsjahr : Nat)
  | baoAbweichend (wirtschaftsjahrEnde : Nat)
  | ugbBuch (letzteEintragungFuerJahr : Nat)
  | ugbBrief (empfangOderVersandJahr : Nat)
  /-- Inventar, Eröffnungsbilanz, Jahres- und Konzernabschluss, Lagebericht
      und Buchungsbeleg. Bei ungeklärtem Bezugs- bzw. Feststellungsjahr none. -/
  | ugbSonstige (geklaertesBezugsjahr : Option Nat)
  | grundstueck (geklaertesBezugsjahr : Nat)
  /-- Ausschließlich Übertragung nach § 15c WGG, keine Geschäftsräume. -/
  | wggSonderfall (geklaertesBezugsjahr : Nat)
  deriving DecidableEq, Repr

def fristjahr : Bezug → Option Nat
  | .baoBuch j | .baoBeleg j | .baoAbweichend j | .ugbBuch j
  | .ugbBrief j => some (j + 7)
  | .ugbSonstige j => j.map (· + 7)
  | .grundstueck j => some (j + 22)
  | .wggSonderfall j => some (j + 12)

inductive Status where
  | aufbewahren | offen | gepruefteFristenAbgelaufen
  deriving DecidableEq, Repr

/-- Alle einschlägigen Pflichten gemeinsam. Bei anhängigen relevanten
    Verfahren muss die jeweilige Parteistellung bereits geprüft sein. -/
def status (pflichten : List Bezug) (jahr : Nat) (verfahren : Option Bool) : Status :=
  if verfahren == some true || pflichten.any (fun b => (fristjahr b).any (jahr ≤ ·)) then .aufbewahren
  else if verfahren.isNone || pflichten.isEmpty || pflichten.any (fun b => (fristjahr b).isNone)
  then .offen else .gepruefteFristenAbgelaufen

theorem verfahren_geht_vor (bs : List Bezug) (j : Nat) :
    status bs j (some true) = .aufbewahren := by simp [status]

/-- § 190 Abs. 4 und Teilausschnitt § 131 Abs. 1 Z 6 lit. a und b.
    Bei Datenträgern genügen Merkmale der einzelnen Änderung nicht.
    Das Prüfmerkmal verlangt jederzeitige Prüfbarkeit der vollständigen,
    richtigen und lückenlosen Erfassung. Kein vollständiges GoB-Urteil. -/
def aenderung (v : Veraenderung) (datentraeger ursprungGesichert erfassungPruefbar : Bool) : Bool :=
  !verstoesstGegenAbs4 v && (!datentraeger || (ursprungGesichert && erfassungPruefbar))

example : status [.baoBeleg 2026,.grundstueck 2026] 2048 (some false) = .aufbewahren ∧
    status [.wggSonderfall 2026] 2039 (some false) = .gepruefteFristenAbgelaufen ∧
    status [.ugbSonstige none] 2034 (some false) = .offen ∧
    aenderung .zeitpunktUngewiss false true true = false ∧
    aenderung .keine true false true = false := by decide
end AustrianLawLean.UGB.Unterlagen

namespace AustrianLawLean.Kassenpflicht
open AustrianLawLean.UGB.Unterlagen

/- 2026. BAO §§ 131b, 132a, 323 Abs. 45 (10003940), BarUV §§ 1–6,9
   (20009267). Homogene Umsätze je Betrieb. Teilbefreiungen gesondert klären.
      Zugang als vorab geprüfter Status, insbesondere keine geeigneten Einzelaufzeichnungen
   bei vereinfachter Losung und keine §§ 131b, 132a BAO entsprechende Altanlage im Übergang.
   Bereits bestehende Kassenpflicht und deren Wegfall sind nicht Gegenstand. -/
inductive Zugang where
  | normal | erleichtert | nurKasseBefreit | altautomatVor2016NichtKonform2026 | aufschub | teilbefreiung
  deriving DecidableEq, Repr
inductive Start where
  | keine | unmittelbar | abMonat (jahr monat : Nat)
  deriving DecidableEq, Repr
structure Pflichten where
  kasse : Start
  belegBeiBarzahlung : Start
  deriving DecidableEq, Repr

/-- Erstes Überschreiten. Bei § 2 Abs. 2 BarUV muss der angegebene VA-Zeitraum
    die Überschreitung der besonderen Umsatzgrenze betreffen. Nur wenn zugleich
    die allgemeinen Kassengrenzen erfüllt sind, sonst gesonderte Prüfung.
    Bei §§ 5–6 wird nur die Kasse ausgenommen. -/
def erstmalig (umsatz bar endeMonat : Nat) (art : Zugang) : Option Pflichten :=
  if bar > umsatz || endeMonat < 1 || endeMonat > 12 then none else
    let ab := Start.abMonat (2026 + (endeMonat+3)/12) ((endeMonat+3)%12+1)
    let erreicht := 1500000 ≤ umsatz && 750000 < bar
    match art with
    | .teilbefreiung => none
    | .altautomatVor2016NichtKonform2026 | .erleichtert => some ⟨.keine,.keine⟩
    | .nurKasseBefreit => some ⟨.keine,.unmittelbar⟩
    | .aufschub => if erreicht && umsatz > 4500000 then some ⟨ab,ab⟩ else none
    | .normal => some ⟨if erreicht then ab else .keine,.unmittelbar⟩

/-- RKSV § 7 (20009390). Quartalsprüfung einer aktiven Kasse. -/
structure Protokoll where
  barMitDatenUndCode : Bool
  training : Bool
  storno : Bool
  elektronischExtern : Bool
  unveraenderbar : Bool
  exportJederzeitExternAnlageZ3 : Bool
  sicherungen : Nat
def protokoll (p : Protokoll) : Bool :=
  p.barMitDatenUndCode && p.training && p.storno && p.elektronischExtern &&
  p.unveraenderbar && p.exportJederzeitExternAnlageZ3 && 0 < p.sicherungen

/-- Ab Erstellung. § 132a Abs. 6 Z 1 BAO für Zweitschrift, neben der
    Sicherung nach § 132 BAO. Deren Bezugsjahr separat ermitteln.

    Annahme — BAO § 132a Abs. 7. Bei vollständig erfasstem Berechtigungsausweis entfällt im Modell die gesonderte Durchschrift. Die Sicherung ist weiterhin zu prüfen. -/
def aufbewahrung (vollstaendigErfassterBerechtigungsausweis : Bool) (ausstellung jahr : Nat) (sicherung : Bezug) (verfahren : Option Bool) : Status :=
  if jahr < ausstellung then .offen
  else if vollstaendigErfassterBerechtigungsausweis then status [sicherung] jahr verfahren
  else status [.baoBeleg ausstellung,sicherung] jahr verfahren

example : aufbewahrung true 2026 2025 (.baoBeleg 2017) (some false) = .offen ∧
  aufbewahrung true 2026 2030 (.baoBeleg 2020) (some false) = .gepruefteFristenAbgelaufen ∧
  aufbewahrung false 2026 2030 (.baoBeleg 2020) (some false) = .aufbewahren := by decide

theorem ohneExport (p : Protokoll) (h : p.exportJederzeitExternAnlageZ3 = false) :
    protokoll p = false := by simp [protokoll,h]
example : erstmalig 1500000 750000 9 .normal = some ⟨.keine,.unmittelbar⟩ ∧
  erstmalig 1500000 750001 9 .normal = some ⟨.abMonat 2027 1,.unmittelbar⟩ ∧
  erstmalig 4500001 750001 12 .aufschub = some ⟨.abMonat 2027 4,.abMonat 2027 4⟩ ∧
  erstmalig 1500000 750001 9 .nurKasseBefreit = some ⟨.keine,.unmittelbar⟩ ∧
  erstmalig 1500000 750001 9 .altautomatVor2016NichtKonform2026 = some ⟨.keine,.keine⟩ ∧
  erstmalig 1500000 750001 9 .teilbefreiung = none ∧
  aufbewahrung false 2026 2033 (.baoBuch 2025) (some false) = .aufbewahren := by decide
end AustrianLawLean.Kassenpflicht

namespace AustrianLawLean.Strafrahmen

/- FinStrG 10003898 Art. 1 §§ 49d und 51a. Abgegrenzte Tatbestandsprüfung
   und Strafobergrenzen in Cent, keine Strafzumessung. Tatsachen einschließlich
   Vorsatz gesondert beurteilen, keine Ableitung aus bloßen technischen Fehlern. -/
inductive Schuld where | vorsatz | grob | sonst | offen deriving DecidableEq, Repr
def plattform (pflichtverletzungUStG18Abs11Oder12 : Bool) (schuld : Schuld) : Option Nat :=
  if !pflichtverletzungUStG18Abs11Oder12 then some 0 else
    match schuld with
    | .vorsatz => some 5000000
    | .grob => some 2500000
    | .sonst => some 0
    | .offen => none

inductive Pruefung where
  | andererTatbestandVorrangig | nichtErfuellt | offen | obergrenzeCent (betrag : Nat)
  deriving DecidableEq, Repr

/-- Abgaben- oder monopolrechtlich verpflichtende elektronische Bücher,
    Aufzeichnungen oder Systeme einschließlich Registrierkassen.
    Verfälschung durch Gestaltung oder Einsatz eines geeigneten Programms. -/
def verfälschung (pflichtSystem durchProgrammVerfaelscht anderesDeliktAusser51 : Bool)
    (schuld : Schuld) : Pruefung :=
  if anderesDeliktAusser51 then .andererTatbestandVorrangig
  else if !pflichtSystem || !durchProgrammVerfaelscht then .nichtErfuellt
  else match schuld with
    | .offen => .offen
    | .vorsatz => .obergrenzeCent 2500000
    | _ => .nichtErfuellt

theorem systemeingriffSubsidiaritaet (a b : Bool) (s : Schuld) :
    verfälschung a b true s = .andererTatbestandVorrangig := by simp [verfälschung]
example : plattform true .offen = none ∧ plattform true .grob = some 2500000 ∧
  verfälschung true true false .grob = .nichtErfuellt ∧
  verfälschung true true false .vorsatz = .obergrenzeCent 2500000 := by decide
end AustrianLawLean.Strafrahmen

namespace AustrianLawLean.BAO.AufzeichnungenUndKasse
open AustrianLawLean AustrianLawLean.Grundlagen
/- BAO § 132a Abs. 3 und 7. Nur Belegmerkmale, weitere Anforderungen
   der RKSV und umsatzsteuerliche Rechnungsmerkmale getrennt prüfen. -/
def barbeleg (unternehmen laufendeEindeutigeNummer datum leistung betragErmittelbar : Bool)
    (vollstaendigErfassterBerechtigungsausweis : Bool := false) :=
  unternehmen && (vollstaendigErfassterBerechtigungsausweis || (laufendeEindeutigeNummer && datum)) && leistung && betragErmittelbar

/- UStG § 18 Abs. 11–12, § 28 Abs. 47 Z 1 ab 2020. Plattformpflicht vorausgesetzt.
   Fristjahr der Aufbewahrung und nomineller Termin ohne Aufforderung. -/
def plattform (jahr umsatzCent : Nat) : Option (Nat × Option (Nat × Nat × Nat)) :=
  if jahr < 2020 then none else some (jahr+10, if umsatzCent > 100000000 then some (jahr+1,1,31) else none)

open UGB.Unterlagen in
/-- Modellabweichung — UStG § 18 Abs. 11–12 und § 28 Abs. 47. Für 2019 ist diese Plattformfrist
    offen, auch wenn die Bestandsfunktion in UStG.Aufzeichnung ein Fristjahr berechnet. Andere
    laufende Pflichten haben Vorrang. -/
def mitPlattform (jahr ursprung : Nat) (weitere : List Bezug) (verfahren : Option Bool) : Status :=
  let sonst := status weitere jahr verfahren
  if sonst == .aufbewahren then .aufbewahren
  else if ursprung < 2020 || jahr < ursprung then .offen
  else if jahr ≤ ursprung + 10 then .aufbewahren
  else if weitere.isEmpty && verfahren == some false then .gepruefteFristenAbgelaufen
  else sonst

open UGB.Unterlagen in
theorem verfahrenVorrang (j u : Nat) (bs : List Bezug) :
    mitPlattform j u bs (some true) = .aufbewahren := by
  simp [mitPlattform, verfahren_geht_vor]

example : plattform 2019 100000001 = none ∧
  plattform 2020 100000000 = some (2030,none) ∧
  plattform 2026 100000001 = some (2036,some (2027,1,31)) ∧
  mitPlattform 2037 2026 [] (some false) = .gepruefteFristenAbgelaufen ∧
  mitPlattform 2037 2026 [] none = .offen ∧
  mitPlattform 2025 2026 [.baoBeleg 2024] (some true) = .aufbewahren ∧
  mitPlattform 2025 2026 [.baoBeleg 2024] (some false) = .aufbewahren ∧
  barbeleg true false false true true true = true ∧
  barbeleg true false false true true false = false ∧
  mitPlattform 2036 2026 [.baoBeleg 2026] (some false) = .aufbewahren ∧
  mitPlattform 2037 2026 [.grundstueck 2026] (some false) = .aufbewahren ∧
  barbeleg true false true true true = false := by decide
open AustrianLawLean AustrianLawLean.Grundlagen
/- BAO § 131 Abs. 1 Z 2 lit. a. Nomineller Termin nur für die dort
   genannten Aufzeichnungen ohne Abzugssteuern. Quartal nach UVA-Rhythmus.
   Ab 2026, ein Monat und 15 Tage ab Periodenende, ohne lit. b. -/
/-- Annahme — BAO § 131 Abs. 1 Z 2 lit. a. Berechnet wird der nominelle Termin ab 2026.
    Abzugssteuern nach lit. b und die Verschiebung des Fristendes sind getrennt zu prüfen. -/
def eintragung (jahr monat : Nat) (quartal : Bool) : Option Datum :=
  if jahr < 2026 ∨ monat = 0 ∨ monat > 12 then none else
    let letzter := if quartal then (monat+2)/3*3 else monat
    some (Datum.plusMonate ⟨jahr,letzter,15⟩ 2)

example : eintragung 2026 10 true = some ⟨2027,2,15⟩ ∧
  eintragung 2026 10 false = some ⟨2026,12,15⟩ ∧ eintragung 2026 0 false = none := by decide

/- BAO § 131 Abs. 4 Z 1 sowie BarUV §§ 1–2. 2026, pro Art und
   Abgabepflichtigem. Nur jeweils qualifizierende Umsätze, keine Aussage
   über Wegfall oder Aufschub des Beginns nach § 2 Abs. 2 BarUV.
   Teilumsätze nur bei lit. a–b. Für lit. c–d Gesamtumsatz vorausgesetzt. -/
inductive Bereich where
  | imFreienOhneRaumbezug | huette | buschenschank (tage : Nat) | vereinskantine (tage : Nat)

def erleichterung (b : Bereich) (jahresCent : Nat) (einzeln : Bool)
    (teilumsatz : Bool := false) : Bool :=
  let teilZulaessig := match b with
    | .imFreienOhneRaumbezug | .huette => true
    | _ => false
  (!teilumsatz || teilZulaessig) && !einzeln && jahresCent ≤ 4500000 &&
    match b with
    | .imFreienOhneRaumbezug | .huette => true
    | .buschenschank tage => decide (tage ≤ 14)
    | .vereinskantine tage => decide (tage ≤ 52)

/-- BarUV § 6 befreit diese Umsätze nur von der Registrierkassenpflicht.
    @key 20009267/p6/t1 -/
def onlineKassenausnahme (plattformvertrag direktBargeld : Bool) :=
  plattformvertrag && !direktBargeld

example : erleichterung (.buschenschank 14) 4500000 false = true ∧
  erleichterung (.buschenschank 15) 4500000 false = false ∧
  erleichterung (.vereinskantine 52) 4500001 false = false ∧
  erleichterung (.buschenschank 14) 100 false true = false ∧
  erleichterung .huette 100 false true = true ∧
  onlineKassenausnahme true true = false := by decide
end AustrianLawLean.BAO.AufzeichnungenUndKasse
