import AustrianLawLean.UStG.Veranlagung

/-!
# Änderung der Nutzung und Erstattungsantrag
§ 12 Abs 10 bis 13 UStG. Bewegliche Anlage, keine Grundstücke.
§ 21 Abs 11 UStG und Art 15–18 RL 2008/9/EG. Formale Vorprüfung
für in Österreich Ansässige im Eurogebiet, keine ausländische Abzugsentscheidung.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 12 (NOR40263528).

§ 12 Abs 10 Satz 1 (Auszug): „Ändern sich bei einem Gegenstand, den der Unternehmer in seinem Unternehmen als Anlagevermögen verwendet oder nutzt,“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 21 (NOR40265464)

## Rechtsprechung
VwGH Ro 2021/15/0017 (ECLI:AT:VWGH:2022:RO2021150017.J00) grenzt die Korrektur einer ursprünglichen Fehlbeurteilung ab. EuGH C-80/20 Wilo betrifft den Erstattungsweg, keine Entscheidung über die Betragsgrenze im Restjahr.

## Nicht modelliert
Nur bewegliche Wirtschaftsgüter und die Vorprüfung des ausgehenden EU-Antrags. Andere Verfahren und das ausländische Abzugsrecht bleiben getrennt.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p12/abs1-9, 10004873/p12/abs10/satz2-6, 10004873/p12/abs14-15, 10004873/p21/abs1-6, 10004873/p21/abs8-10: Nur bewegliche Wirtschaftsgüter und die Vorprüfung des ausgehenden EU-Antrags. Andere Verfahren und das ausländische Abzugsrecht bleiben getrennt.
@nicht-modelliert 10004873/p21/abs10a, 10004873/p21/abs11/satz2-3, 10004873/p21/abs11/satz6: Nur bewegliche Wirtschaftsgüter und die Vorprüfung des ausgehenden EU-Antrags. Andere Verfahren und das ausländische Abzugsrecht bleiben getrennt.
## Befunde
Bei Lieferung im Erstjahr bleibt die Prüfung außerhalb der Fünftelregel offen. Bei Veräußerung kann die Bagatellprüfung pro Jahr oder am Gesamtbetrag unterschiedliche Resultate liefern. Das ausländische materielle Abzugsrecht ist nicht entschieden. Bei bestätigtem Restjahr von drei bis elf Monaten und 50 bis unter 400 Euro bleiben die überlappenden Betragsregeln in Art 17 RL 2008/9/EG sichtbar. Der Erstattungsstaat entscheidet. Anträge ab Erstattungsjahr 2010. Bei Fristüberschreitung zuerst die Frist prüfen. Die Fünftelregel setzt einen tatsächlichen Wechsel voraus.
-/
-- Modultabelle: Berichtigung beweglicher Anlagen und EU-Erstattungsantrag | `beweglich_nach_frist`, `keinWechselDurchIrrtum`
namespace AustrianLawLean.UStG.Vorsteuerwechsel
open AustrianLawLean.Grundlagen

/-- Signierter Betrag in Fünfzigtausendstel Cent. Positiv erhöht den Abzug.
    Im Erstjahr keine Fünftelberichtigung, ein Wechsel nach Abs 11 ist separat zu prüfen. Bezugsgröße ist stets die ursprüngliche Quote in Basispunkten. Bei Lieferung
    wird der Rest im Lieferjahr zusammengefasst. Die Bagatellprüfung bezieht
    sich standardmäßig auf ein Jahresfünftel, alternativ auf den gesamten Rest.
    @key 10004873/p12/abs10/satz1, 10004873/p12/abs13
    -/
def korrekturbetrag (erst jahr vst alt neu : Nat) (lieferung : Bool)
    (jahresLesart : Bool := true) : Option Int := do
  guard (erst ≤ jahr ∧ alt ≤ 10000 ∧ neu ≤ 10000)
  if erst = jahr then
    guard (!lieferung)
    return 0
  let rest := if lieferung then erst + 5 - jahr else min 1 (erst + 5 - jahr)
  let n := (vst : Int) * ((neu : Int) - alt) * rest
  let pruefwert := if jahresLesart then (vst : Int) * ((neu : Int) - alt) else n
  return if pruefwert.natAbs ≤ 6000 * 50000 then 0 else n

/-- Offen bei Lieferung. Jahresbetrag und gesamter Restbetrag können zu
    abweichender Behandlung der Bagatellgrenze führen. -/
def beide (e j v a b : Nat) : Option (Int × Int) := do
  return (← korrekturbetrag e j v a b true false, ← korrekturbetrag e j v a b true true)

example : korrekturbetrag 2026 2026 7000000 10000 0 true = none ∧
    korrekturbetrag 2026 2026 7000000 10000 0 false = some 0 := by decide

example : beide 2025 2026 30000 10000 0 = some (-1200000000,0) := by decide

theorem beweglich_nach_frist (e j v a b : Nat) (l : Bool)
    (h : e+5 ≤ j) (ha : a ≤ 10000) (hb : b ≤ 10000) :
    korrekturbetrag e j v a b l = some 0 := by
  have he : e < j := by omega
  simp [korrekturbetrag, Nat.le_of_lt he, Nat.ne_of_lt he, ha, hb, Nat.sub_eq_zero_of_le h, guard]

/-- § 12 Abs 11. Sonstige Gegenstände oder Leistungen außerhalb Abs 10.
    Auch außerhalb des Betriebsvermögens. Geänderte Abzugsberechtigung im Änderungsjahr, signierte Cent.
    @key 10004873/p12/abs11, 10004873/p12/abs12
    -/
def aenderung (verhaeltnisse wechselBesteuerung : Bool) : Bool :=
  verhaeltnisse || wechselBesteuerung

def wechsel (bisher jetzt : Nat) : Int := (jetzt : Int) - bisher

inductive Antrag where
  | andererWeg | falscherKanal
  | ungueltig | unbeachtlich | gesperrt | unterGrenze | mindestbetragOffen | fristPruefen | vorpruefungPositiv
  deriving Repr, DecidableEq

/-- Ganze Kalendermonate eines Jahres. Restjahr ist extern bestätigt.
    Nach dem nominellen 30. September keine automatische Ablehnung.
    Art 18 ist eine vorgeprüfte Sperre.
    @key 10004873/p21/abs11/satz1, 10004873/p21/abs11/satz4, 10004873/p21/abs11/satz5
    -/
def erstattung (jahr von bis cent : Nat) (eingang : Datum)
    (restjahr elektronisch angaben sperre sitzAT andererEUStaat : Bool) : Antrag :=
  if jahr < 2010 || !eingang.gueltig || von < 1 || bis > 12 || von > bis || (restjahr && bis != 12) then .ungueltig
  else if eingang.le ⟨jahr,bis,Datum.tageImMonat jahr bis⟩ then .ungueltig
  else if !sitzAT || !andererEUStaat then .andererWeg
  else if bis-von < 2 && !restjahr then .ungueltig
  else if !elektronisch then .falscherKanal
  else if !angaben then .unbeachtlich
  else if sperre then .gesperrt
  else if !(eingang.le ⟨jahr+1,9,30⟩) then .fristPruefen
  -- Art 17 RL 2008/9/EG erfasst hier sowohl mindestens drei Monate
  -- als auch den Rest des Kalenderjahrs. Die Antragsprüfung im Zielstaat
  -- darf weder eine Ablehnung noch eine positive Antwort vorwegnehmen.
  else if restjahr && 2 ≤ bis-von && bis-von < 11 && 5000 ≤ cent && cent < 40000 then .mindestbetragOffen
  else if cent < (if (restjahr && bis-von < 2) || bis-von == 11 then 5000 else 40000) then .unterGrenze
  else .vorpruefungPositiv

example : erstattung 2026 10 12 5000 ⟨2032,12,31⟩ true true true false true true = .fristPruefen ∧
    erstattung 0 1 12 5000 ⟨1,1,1⟩ false true true false true true = .ungueltig := by decide

example : korrekturbetrag 2026 2026 70000 10000 0 false = some 0 ∧
    erstattung 2026 1 1 5000 ⟨2027,1,1⟩ false true true false true false = .andererWeg := by decide

example : erstattung 2026 10 12 5000 ⟨2027,9,30⟩ true true true false true true = .mindestbetragOffen ∧
    erstattung 2026 10 12 4999 ⟨2027,9,30⟩ true true true false true true = .unterGrenze ∧
    erstattung 2026 10 12 40000 ⟨2027,9,30⟩ true true true false true true = .vorpruefungPositiv ∧
    wechsel 5000 2000 = -3000 := by decide

example : korrekturbetrag 2025 2026 30000 10000 0 false = some 0 ∧
    korrekturbetrag 2025 2026 30005 10000 0 false = some (-300050000) ∧
    korrekturbetrag 2025 2026 30005 0 10000 true = some 1200200000 ∧
    erstattung 2026 1 3 39999 ⟨2027,9,30⟩ false true true false true true = .unterGrenze ∧
    erstattung 2026 12 12 5000 ⟨2027,9,30⟩ true true true false true true = .vorpruefungPositiv := by decide
/-- VwGH 23.11.2022, Ro 2021/15/0017. Eine bloße Neubewertung des von
    Anfang an unveränderten Sachverhalts ist kein nachträglicher Wechsel. -/
inductive Anlass where
  | neueUmstaende | besteuerungswechsel | nurRechtsirrtum
  deriving Repr, DecidableEq

def folge (grund : Anlass) (alt neu : Nat) : Option Int :=
  if aenderung (grund == .neueUmstaende) (grund == .besteuerungswechsel)
  then some (wechsel alt neu) else none

theorem keinWechselDurchIrrtum (a b : Nat) : folge .nurRechtsirrtum a b = none := by rfl

end AustrianLawLean.UStG.Vorsteuerwechsel
