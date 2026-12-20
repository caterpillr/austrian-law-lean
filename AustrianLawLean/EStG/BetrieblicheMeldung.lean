import AustrianLawLean.EStG.VerrechnungMitteilungenWeitergeltung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Arbeitsplatz und Honorarmeldung
EStG § 4 Abs 4 Z 8 idF 30.6.2026 und 20.12.2026, § 124b Z 495.
§ 109a und BGBl II 417/2001 §§ 1–3, 5 idF II 333/2025 und II 336/2026.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, EStG 1988 § 124b (NOR40280839).

§ 124b Z 495 (Auszug): „§ 4 Abs. 4 Z 8, § 17 Abs. 1 und 3a Z 3 lit. a“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* EStG 1988 § 4 (NOR40279886)
* EStG 1988 § 109a (NOR40263382)
* Mitteilungen nach § 109a EStG § 1 (NOR40282084)
* Mitteilungen nach § 109a EStG § 2 (NOR40025334)
* Mitteilungen nach § 109a EStG § 3 (NOR40074917)
* Mitteilungen nach § 109a EStG § 5 (NOR40282085)

* EStG 1988 § 16 (NOR40274823)
* EStG 1988 § 33 (NOR40279893), Bezug für die Tarifgrenze, keine eigene Tarifberechnung
* BAO § 108 (NOR12043881) und ARG § 7 (NOR40213419)

## Rechtsprechung
VwGH 8.2.2007, 2006/15/0363 erwähnt § 109a im Zusammenhang mit der Abgabenerhebung. Keine Entscheidung über die neuen Betragsgrenzen oder den Übergang beim Arbeitsplatz. Hier nur Gesetzesfälle.

## Nicht modelliert
Nur der Übergang für den Arbeitsplatz sowie Auftraggeberpflichten 2026 und 2027. Weitere Übergangsfälle und das Verfahren der Behörde bleiben getrennt.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004570/p124b/z1-24, 10004570/p124b/z26-33, 10004570/p124b/z33a, 10004570/p124b/z34-173, 10004570/p124b/z175-212, 10004570/p124b/z212a: Nur der Übergang für den Arbeitsplatz sowie Auftraggeberpflichten 2026 und 2027. Weitere Übergangsfälle und das Verfahren der Behörde bleiben getrennt.
@nicht-modelliert 10004570/p124b/z213-217, 10004570/p124b/z217a, 10004570/p124b/z218-311, 10004570/p124b/z311a, 10004570/p124b/z312-322, 10004570/p124b/z324-354: Nur der Übergang für den Arbeitsplatz sowie Auftraggeberpflichten 2026 und 2027. Weitere Übergangsfälle und das Verfahren der Behörde bleiben getrennt.
@nicht-modelliert 10004570/p124b/z354a, 10004570/p124b/z355-374, 10004570/p124b/z376-434, 10004570/p124b/z436-439, 10004570/p124b/z441-494, 10004570/p124b/z496-503: Nur der Übergang für den Arbeitsplatz sowie Auftraggeberpflichten 2026 und 2027. Weitere Übergangsfälle und das Verfahren der Behörde bleiben getrennt.
@nicht-modelliert 20001654/p1/abs1, 20001654/p3/abs1/satz1-2, 20001654/p5/abs1-2, 20001654/p5/abs4/satz2: Nur der Übergang für den Arbeitsplatz sowie Auftraggeberpflichten 2026 und 2027. Weitere Übergangsfälle und das Verfahren der Behörde bleiben getrennt.
## Befunde
Die Fassung des § 4 vom 30. Juni 2026 (NOR40274822) ist wegen § 124b Z 495 einzubeziehen. § 1 der Verordnung im Vergleich mit NOR40274882. Bei gemischten Lizenz- und sonstigen Leistungen bleibt die Reichweite der Ausnahme offen. § 33 ist nur Bezugspunkt für den Grenzbetrag. Keine Tarifberechnung. Ab 2027 muss je Möbelaufwand die bereits erfolgte Berücksichtigung im Arbeitszimmer geprüft werden. Der Raum allein entscheidet darüber nicht.
-/
-- Modultabelle: Arbeitsplatz und Mitteilungen nach § 109a | `pauschale_obergrenze`, `lizenz_melden`
namespace AustrianLawLean.EStG.BetrieblicheMeldung
open AustrianLawLean.Grundlagen
open AustrianLawLean.EStG.VerrechnungMitteilungenWeitergeltung
  (mitteilungsfrist Erbringer Kennzeichen kennzeichen109a Mitteilungsinhalt inhaltVollstaendig)

inductive Arbeitsplatz where
  | pauschale (cent : Nat)
  | nurMobiliarPruefen
  | ausgeschlossen
  | offen
  deriving Repr, DecidableEq

/-- Nur Beginnjahr 2026 mit maßgebenden aktiven Einkünften 2026 für Tätigkeiten
    mit anderem Raum. Qualifizierte Monate nach lit a und b werden vorgegeben.
    Ab Beginn 2027 ist die tatsächliche Möbelaufwendung gesondert zu prüfen.
    @key 10004570/p124b/z495
    -/
def wohnung (beginn monate : Nat) (andereCent : Int) (zimmer : Bool) : Arbeitsplatz :=
  if beginn < 2026 then .offen
  else if monate > 12 then .offen
  else if beginn ≥ 2027 then .nurMobiliarPruefen
  else if zimmer then .ausgeschlossen
  else if monate = 0 then .ausgeschlossen
  else .pauschale (monate * (if andereCent ≤ 1353900 then 10000 else 2500))

def raum (beginn monate : Nat) (andereCent : Int) (zimmer andererRaum : Bool) : Arbeitsplatz :=
  if beginn = 2026 && andererRaum then .ausgeschlossen else wohnung beginn monate andereCent zimmer

/-- Exakter Centbruch je Betrieb aus einer einzigen Pauschale. -/
def betriebe (betrag : Nat) (einnahmen : List Nat) : Option (List (Nat × Nat)) :=
  if einnahmen.length = 1 then some [(betrag,1)] else if einnahmen.sum = 0 then none else some (einnahmen.map fun n => (betrag*n,einnahmen.sum))

/-- Ergonomisches Mobiliar 2026, Kosten nach Vorprüfung einschließlich Vortrag.
    Keine Teilung zwischen Werbungskosten und Betriebsausgaben. -/
def mobiliar2026 (monate : Nat) (andere : Int) (zimmer alsWerbungskosten : Bool)
    (kosten : Nat) (andererRaum : Bool := false) : Option Nat := do
  guard (monate ≤ 12)
  return if !alsWerbungskosten && andere > 1353900 && 0 < monate &&
      raum 2026 monate andere zimmer andererRaum == .pauschale (2500*monate) then min 30000 kosten else 0

theorem pauschale_obergrenze (j m : Nat) (e : Int) (z : Bool) (n : Nat)
    (h : wohnung j m e z = .pauschale n) : n ≤ 120000 := by
  unfold wohnung at h
  repeat
    first | contradiction | split at h
  all_goals simp_all <;> omega

inductive Art where
  | aufsicht | vertretungZ2 | stiftung | unterricht | zustellung | privatvermittlung
  | funktionZ7 | versicherterFreierVertrag | lizenz99a
  deriving Repr, DecidableEq

inductive Pflicht where
  | ausserhalb | kannUnterbleiben | melden | offen
  deriving Repr, DecidableEq

/-- Je berechtigtem Auftraggeber, Empfänger und Zahlungsjahr alle erfassten
    Leistungen außerhalb eines Dienstverhältnisses. Je Leistung sind die Zahlungen
    einschließlich Reisekosten bereits zusammengefasst. Z 9 ist nie befreit.
    Bei Mischfällen bleibt der Einfluss von Z 9 auf die Grenzen für Z 1–8 offen.
    @key 20001654/p1/abs2, 20001654/p5/abs3, 20001654/p5/abs4/satz1
    -/
def honorar (jahr : Nat) (adressatenErfasst : Bool) (posten : List (Art × Nat)) (art : Art) : Pflicht :=
  if jahr < 2026 then .offen
  else if !adressatenErfasst || !(posten.any fun p => p.1 == art) then .ausserhalb
  else if !(posten.any fun p => p.1 == art && p.2 != 0) then .ausserhalb
  else if art == .lizenz99a then .melden
  else
    let limit := if jahr = 2026 then 45000 else 90000
    let klein := fun ps : List (Art × Nat) =>
      decide ((ps.map Prod.snd).sum ≤ 2*limit) && ps.all fun p => decide (p.2 ≤ limit)
    if klein posten then .kannUnterbleiben
    else if klein (posten.filter fun p => p.1 != .lizenz99a) then .offen else .melden

example : mobiliar2026 12 1400000 false false 40000 true = some 0 := by decide

example : betriebe 500 [0] = some [(500,1)] ∧ mobiliar2026 12 1400000 false false 40000 = some 30000 ∧
    honorar 2027 true [(.lizenz99a,1),(.unterricht,90001)] .unterricht = .melden ∧
    honorar 2027 true [(.lizenz99a,1),(.unterricht,100)] .unterricht = .kannUnterbleiben := by decide

/-- Bei Meldepflicht an das Umsatzsteuerfinanzamt und an den Empfänger.
    Kalenderanker wie bei § 109b, hier ausdrücklich nach § 3 der VO.
    Empfängerfrist nominell, Verschiebung offen. Das Feldschema folgt dem vorhandenen § 109a-Modell.
    @key 20001654/p3/abs1/satz3, 20001654/p3/abs2, 20001654/p3/abs3
    -/
def meldedaten (jahr : Nat) (elektronischZumutbar : Bool) (daten : Mitteilungsinhalt)
    (person : Erbringer) (sv : Bool) (kennung : Kennzeichen) :
    Option (Datum × Datum) := do
  guard (decide (jahr ≥ 2026) && inhaltVollstaendig daten && kennung == kennzeichen109a person sv)
  return (Fristende.fristendeAvg33 (mitteilungsfrist jahr elektronischZumutbar),
    mitteilungsfrist jahr false)

example : honorar 2027 true [(.lizenz99a,0)] .lizenz99a = .ausserhalb := by decide

theorem lizenz_melden (j n : Nat) (h : 2026 ≤ j) (hn : n ≠ 0) :
    honorar j true [(.lizenz99a,n)] .lizenz99a = .melden := by
  simp [honorar, Nat.not_lt.mpr h, hn]

example : meldedaten 2026 true ⟨true,true,true,true⟩ .natuerlichePerson true .geburtsdatum = none ∧
    wohnung 2027 13 0 false = .offen ∧
    raum 2026 12 0 false true = .ausgeschlossen := by decide +kernel

example : wohnung 2027 12 0 true = .nurMobiliarPruefen ∧
    honorar 2027 true [(.lizenz99a,90001),(.unterricht,100)] .unterricht = .offen := by decide

example : wohnung 2026 12 1353900 false = .pauschale 120000 ∧
    wohnung 2026 6 1353901 false = .pauschale 15000 ∧
    wohnung 2027 12 0 false = .nurMobiliarPruefen ∧
    betriebe 120000 [2,1] = some [(240000,3),(120000,3)] ∧
    honorar 2026 true [(.unterricht,45001)] .unterricht = .melden ∧
    honorar 2027 true [(.unterricht,45001)] .unterricht = .kannUnterbleiben ∧
    honorar 2027 true [(.lizenz99a,1)] .lizenz99a = .melden ∧
    honorar 2027 true [(.unterricht,90000),(.unterricht,90000)] .unterricht = .kannUnterbleiben := by decide
end AustrianLawLean.EStG.BetrieblicheMeldung
