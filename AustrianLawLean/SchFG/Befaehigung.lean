/-!
# Schifferausweis und Aussetzung des Befähigungszeugnisses (Schifffahrtsgesetz 1997, SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer 10012703), Stand 21. Dezember 2026. Dokumentnummern
der Paragraphen (`NOR…`, RIS-Titelsuche): § 10 `NOR40104737` (gültig ab 26. März 2009), § 125 `NOR40240203` (gültig ab
17. Jänner 2022), Kopf § 0 `NOR40270522`. CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 10 Abs 3:** „Der Schifferausweis eines Fremden ist entsprechend der Dauer der Aufenthaltsberechtigung, längstens jedoch mit fünf Jahren zu befristen; innerhalb dieser Frist ist eine zweimalige Verlängerung zulässig.“
* **§ 125 Abs 2 (Schluss):** „ist die Gültigkeit des Befähigungszeugnisses für die Dauer von sechs Monaten, im ersten Wiederholungsfall innerhalb eines Beobachtungszeitraumes von fünf Jahren ab dem ersten Anlassfall für die Dauer von einem Jahr, im zweiten Wiederholungsfall innerhalb eines Beobachtungszeitraumes von fünf Jahren ab dem ersten Anlassfall für die Dauer von zwei Jahren, auszusetzen.“
  Die Anlässe der Z 1 (gewerbsmäßige Schifffahrt, 0,5 g/l Blutalkohol oder 0,25 mg/l Atemluft), Z 2 (nicht gewerbsmäßige Schifffahrt, 0,8 g/l oder 0,4 mg/l) und Z 3 (Verwaltungsübertretung nach § 42 Abs 2 Z 2a oder Z 3) sind nicht einzeln nachgebildet: jeder Anlass zählt gleich.

## Rechtsprechung

Nicht abgefragt. Keine Rechtsprechungssätze in diesem Modul.

## Befunde

* **Der Schifferausweis ist höchstens bis zum Ende der Aufenthaltsberechtigung und höchstens fünf Jahre gültig
  (`schifferausweis_hoechstens_fuenf_jahre`):** Nur die beiden Obergrenzen sind bewiesen; die Verlängerungen innerhalb
  dieser Frist nach § 10 Abs 3 Satz 2 sind nicht modelliert.
* **Die Aussetzung wächst mit jedem Wiederholungsfall (`aussetzung_werte`):** Ohne früheren Anlass gilt sechs Monate,
  beim ersten Wiederholungsfall ein Jahr, beim zweiten zwei Jahre. Ab dem dritten Wiederholungsfall sagt der Text nichts;
  das Modell gibt dann `none` (nicht geregelt) zurück und keine Dauer.
* **Ein Anlass nach Ablauf des Beobachtungszeitraumes beginnt neu (`aussetzung_neues_fenster`):** Liegt der neue Anlass
  nach dem Ende der fünf Jahre ab dem ersten Anlassfall, zählt er wie ein erster Anlass (sechs Monate). Das ist eine Lesart
  des Wortes „Beobachtungszeitraum“.

**Annahmen:** (1) Zeitpunkte sind ganze Monate; fünf Jahre sind 60 Monate. (2) Die früheren Anlässe sind der Größe nach
sortiert übergeben; der erste ist der Beginn des Beobachtungszeitraumes. (3) Der Beobachtungszeitraum endet bei 60 Monaten
nach dem ersten Anlass; ein Anlass genau dann ist noch im Zeitraum (Lesart: die Grenze zählt noch mit, am Grenzfall getestet).
(4) Die Liste der früheren Anlässe ist vollständig übergeben; Anlässe nach dem Ende des ersten Zeitraumes gehen nicht
in die Zählung ein (sie begründen einen neuen Zeitraum).

## Nicht modelliert

* Die Anlässe selbst (Blutalkohol, Atemalkohol, Suchtmittel, Verwaltungsübertretungen), die Unterscheidung nach gewerbsmäßiger
  und nicht gewerbsmäßiger Schifffahrt und die Verfahrensschritte (Sicherstellung nach § 125 Abs 4 und 7).
* Die vorübergehende Aussetzung aus Gründen der Sicherheit (§ 125 Abs 1), die Aussetzung für die Dauer einer Entziehung nach
  eisenbahn-, luftfahrt- oder kraftfahrrechtlichem Recht (§ 125 Abs 3) und die Entziehung (§ 126).
* Die Gültigkeit des Befähigungszeugnisses bei Schiffsführern (§ 5 Abs 2 und 2b) und das Mindestalter von 18 Jahren.
* Die Verlängerungen des Schifferausweises innerhalb der Frist nach § 10 Abs 3 Satz 2 und die Befristung nach dem Reisepass
  bei österreichischen Staatsbürgern (§ 10 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 Abs 3, 125 Abs 2 SchFG | `schifferausweis_hoechstens_fuenf_jahre`, `aussetzung_werte`, `aussetzung_neues_fenster`

namespace AustrianLawLean.SchFG.Befaehigung

/-- § 10 Abs 3 Satz 1 SchFG: Gültigkeit eines Schifferausweises für einen Fremden, `aufenthalt` Monate
Aufenthaltsberechtigung, höchstens 60 Monate (fünf Jahre). -/
def schifferausweisFremde (aufenthalt : Nat) : Nat :=
  min aufenthalt 60

/-- Satz: Die Befristung endet nie nach dem Aufenthalt und nie nach fünf Jahren. -/
theorem schifferausweis_hoechstens_fuenf_jahre (a : Nat) :
    schifferausweisFremde a ≤ a ∧ schifferausweisFremde a ≤ 60 := by
  unfold schifferausweisFremde
  constructor <;> omega

/-- Beispiel: Aufenthalt von 36 Monaten ergibt 36 Monate, von sieben Jahren 60 Monate. -/
example : schifferausweisFremde 36 = 36 ∧ schifferausweisFremde 84 = 60 := by decide

/-- § 125 Abs 2 SchFG: Dauer der Aussetzung in Monaten, abhängig von den früheren Anlässen `fruehere`
(Monate, sortiert, der erste ist der Beginn des Beobachtungszeitraumes von 60 Monaten) und dem Anlass `jetzt`.
Lesart: jeder Anlass zählt gleich, gewerbliche und nicht gewerbliche Schifffahrt und die Verwaltungsübertretungen
nicht unterschieden; ein Anlass nach dem Ende des Zeitraumes beginnt einen neuen Zeitraum; die Grenze bei 60 Monaten
zählt noch mit. `none`, wenn der Text den Fall nicht regelt (dritter und jeder weitere Wiederholungsfall). -/
def aussetzungDauer (fruehere : List Nat) (jetzt : Nat) : Option Nat :=
  match fruehere.head? with
  | none => some 6
  | some erster =>
    if erster + 60 < jetzt then some 6
    else
      match (fruehere.filter (fun m => decide (m ≤ erster + 60))).length with
      | 1 => some 12
      | 2 => some 24
      | _ => none

/-- Satz: Der Wert ist immer einer der geregelten Werte 6, 12 oder 24 Monate, wenn überhaupt einer gilt. -/
theorem aussetzung_werte (fruehere : List Nat) (jetzt d : Nat)
    (h : aussetzungDauer fruehere jetzt = some d) : d = 6 ∨ d = 12 ∨ d = 24 := by
  unfold aussetzungDauer at h
  split at h
  · simp at h; omega
  · split at h
    · simp at h; omega
    · split at h
      · simp at h; omega
      · simp at h; omega
      · simp at h

/-- Grenzen des Beobachtungszeitraumes: ein Anlass im 60. Monat nach dem ersten zählt noch als erster
Wiederholungsfall (ein Jahr), im 61. Monat beginnt ein neuer Zeitraum (sechs Monate). -/
theorem aussetzung_neues_fenster :
    aussetzungDauer [0] 60 = some 12 ∧ aussetzungDauer [0] 61 = some 6 := by
  decide

/-- Beispiele: erster Anlass (sechs Monate), zweiter Anlass im Zeitraum (ein Jahr), dritter im Zeitraum (zwei Jahre),
und ein vierter Wiederholungsfall, den der Text nicht regelt (`none`). -/
example : aussetzungDauer [] 10 = some 6 ∧ aussetzungDauer [0] 10 = some 12 ∧
    aussetzungDauer [0, 5] 10 = some 24 ∧ aussetzungDauer [0, 5, 8] 10 = none := by decide

end AustrianLawLean.SchFG.Befaehigung
