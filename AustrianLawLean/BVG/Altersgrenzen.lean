import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.APG.Pension

/-!
# Unterschiedliche Altersgrenzen von Männern und Frauen (BVG BGBl. Nr. 832/1992)

Fassung: RIS, 10. Dezember 2026 (AP 191, Lauf 2), CC BY 4.0. Bundesverfassungsgesetz über unterschiedliche Altersgrenzen von männlichen und
weiblichen Sozialversicherten (Gesetzesnummer 10008799): § 0 `NOR11008950` (BGBl. Nr. 832/1992), § 1 `NOR12106192`, § 2 `NOR12106193`,
§ 3 `NOR12106194`, § 4 `NOR12106195`, § 5 `NOR12106196`.

* **§ 1:** „Gesetzliche Regelungen, die unterschiedliche Altersgrenzen von männlichen und weiblichen Versicherten der gesetzlichen
  Sozialversicherung vorsehen, sind zulässig.“
* **§ 2:** „Beginnend mit 1. Jänner 2019 ist für weibliche Versicherte die Altersgrenze für die vorzeitige Alterspension jährlich bis 2028 mit
  1. Jänner um sechs Monate zu erhöhen.“
* **§ 3:** „Beginnend mit 1. Jänner 2024 ist für weibliche Versicherte die Altersgrenze für die Alterspension jährlich bis 2033 mit 1. Jänner um
  sechs Monate zu erhöhen.“
* **§ 4:** „Dieses Bundesverfassungsgesetz tritt mit 1. Jänner 1993 in Kraft und hinsichtlich des § 2 mit Ablauf des 31. Dezember 2028, hinsichtlich
  der §§ 1 und 3 mit Ablauf des 31. Dezember 2033 außer Kraft.“

§ 16 Abs 6 APG verweist auf dieses Bundesverfassungsgesetz (`APG/Pension.lean`).

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesem Bundesverfassungsgesetz ist **kein Rechtssatz gelesen** (die Abfrage lieferte keine Rechtsprechung, die das Modell trägt). Das Modell
folgt allein dem Wortlaut; das ist bei einer Verfassungsbestimmung, die selbst eine Ausnahme vom Gleichheitssatz schafft, der Wortlaut der Ausnahme.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Die Zeit (Geltung bis Ablauf des 31. 12. 2033) ist Tatsache. Ob eine Regelung unterschiedliche Altersgrenzen von männlichen und weiblichen
Versicherten der gesetzlichen Sozialversicherung vorsieht (Wortlaut des § 1), ist eine Wertung (`gegenstand`); `ja` heißt: von § 1 gedeckt (`gedeckt`). Außerhalb der
Geltung ist das Ergebnis `ausserKraft`, und das heißt **nicht „verboten“**: dann gelten Art 7 Abs 1 B-VG und Art 14 EMRK
(`BVG/Gleichheit.lean`, `EMRK/Diskriminierung.lean`) ohne diese Ausnahme.

**Rechenregel statt Satz:** § 3 erhöht „jährlich bis 2033 mit 1. Jänner um sechs Monate“. Die Altersgrenze am 1. Jänner `Y` ist
`720 + 6 · (Y − 2023)` Monate für `2024 ≤ Y ≤ 2033` (`grenzeWeiblich`), davor 60 Jahre (720), danach 65 Jahre (780, die Männer-Grenze).
**Auslegung:** Die Ausgangsgrenze von 60 Jahren steht nicht in § 3, sondern im ASVG/APG (`APG.Pension.regelalter`); die 780 Monate nach 2033
sind die Grenze der Männer.

## Befunde

* **Die Altersgrenze der Frauen erreicht nach zehn Schritten die der Männer (`grenze_2033_gleich`):** Am 1. 1. 2033 ist die Frauen-Grenze
  780 Monate, gleich der der Männer; bei Geltungsende (Ablauf 31. 12. 2033) gibt es für die Alterspension (§ 3) keinen Unterschied mehr, den die Ausnahme tragen müsste.
  Für andere Regelungen mit unterschiedlichen Altersgrenzen (die § 1 ebenfalls deckt) sagt das Modell nichts.
* **Verbindung zum APG (`regelalter_weiblich_ist_grenze`):** Für Frauen, die nach 1963 geboren sind, ist `APG.Pension.regelalter .weiblich` genau die
  Grenze des BVG am Stichtag `2024 + 2 · (Geburtsjahr − 1964) + (0 oder 1)`: Das APG rechnet in 6-Monats-Stufen je Halbjahr der Geburt, das BVG
  in 6-Monats-Stufen je Jahr der Pensionierung; beides ergibt dieselbe Zahl.
* **Beidseitig begrenzt (`gedeckt_grenzen`):** Gedeckt ist ein Stichtag vom 1. 1. 1993 bis einschließlich 31. 12. 2033; am 31. 12. 1992 ist das
  Gesetz noch nicht, am 1. 1. 2034 nicht mehr in Kraft.

## Nicht modelliert

* § 2 (vorzeitige Alterspension, bis 2028). Ob eine Regelung unterschiedliche Altersgrenzen „vorsieht“ (`gegenstand`): Wertung des Aufrufers.
* Die Rechtsfolge nach Ablauf: Was mit Regelungen geschieht, die nach 2033 noch unterschiedliche Grenzen haben könnten, ist nicht modelliert
  (bei 780 Monaten für beide gibt es keinen Unterschied mehr, `grenze_2033_gleich`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Altersgrenzen

open Grundlagen.Wertung
open Grundlagen (Datum)

/-- Beginn der Geltung: 1. Jänner 1993 (§ 4). -/
def inKraftSeit : Datum := ⟨1993, 1, 1⟩

/-- Letzter Geltungstag der §§ 1 und 3: 31. Dezember 2033 (§ 4). -/
def letzterTag : Datum := ⟨2033, 12, 31⟩

/-- Ist das Bundesverfassungsgesetz (§§ 1 und 3) am Tag `d` in Kraft? -/
def inKraft (d : Datum) : Bool := Datum.le inKraftSeit d && Datum.le d letzterTag

/-- Ergebnis nach § 1. -/
inductive Ergebnis where
  /-- Gedeckt von § 1: die Regelung ist wegen der unterschiedlichen Altersgrenzen „zulässig“ (Verfassungsbestimmung). -/
  | gedeckt
  /-- Das Bundesverfassungsgesetz gilt am Tag nicht (vor 1993 oder nach 2033): keine Ausnahme; das heißt nicht „verboten“. -/
  | ausserKraft
  /-- Es ist keine Regelung über unterschiedliche Altersgrenzen von Männern und Frauen in der Sozialversicherung: § 1 trägt nicht. -/
  | keinGegenstand
  /-- Nicht entschieden; nie wie „zulässig“ zu lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1: Ob die Regelung (`gegenstand`) eine unterschiedliche Altersgrenze von männlichen und weiblichen Versicherten der gesetzlichen Sozialversicherung
    vorsieht, ist eine Wertung; die Geltung am Tag `d` ist Tatsache. Ein feststehendes `nein` (außer Kraft oder kein Gegenstand) schlägt `offen`. -/
def pruefe (d : Datum) (gegenstand : Wertung) : Ergebnis :=
  if inKraft d = false then .ausserKraft
  else match gegenstand with
    | .ja => .gedeckt
    | .nein => .keinGegenstand
    | .offen => .offen

/-- Die Altersgrenze der Frauen in Monaten zum 1. Jänner des Jahres `y` nach § 3 (und der Ausgangsgrenze von 60 Jahren). -/
def grenzeWeiblich (y : Nat) : Nat :=
  if y < 2024 then 720 else min 780 (720 + 6 * (y - 2023))

/-- Die Altersgrenze der Männer: 65 Jahre. -/
def grenzeMaennlich : Nat := 780

theorem grenze_2023 : grenzeWeiblich 2023 = 720 := by decide
theorem grenze_2024 : grenzeWeiblich 2024 = 726 := by decide
theorem grenze_2033_gleich : grenzeWeiblich 2033 = grenzeMaennlich := by decide

/-- Die Grenze steigt um sechs Monate je Jahr von 2024 bis 2033 und bleibt danach bei 780. -/
theorem grenze_stufen (y : Nat) (h1 : 2024 ≤ y) (h2 : y ≤ 2032) : grenzeWeiblich (y + 1) = grenzeWeiblich y + 6 := by
  unfold grenzeWeiblich
  split <;> split <;> omega

theorem grenze_danach (y : Nat) (h : 2033 ≤ y) : grenzeWeiblich y = 780 := by
  unfold grenzeWeiblich
  split <;> omega

/-- Das Stichtagsjahr (1. Jänner), ab dem die Grenze des BVG für eine nach 1963 geborene Frau mit Geburtsmonat `m` der Grenze des APG entspricht. -/
def stichtagsjahr (b : APG.Pension.Geburt) : Nat := 2024 + 2 * (b.jahr - 1964) + (if b.monat ≤ 6 then 0 else 1)

/-- **Verbindung zum APG:** Für Frauen, die 1964 oder später geboren sind, ist das Regelpensionsalter nach `APG.Pension.regelalter` genau die Altersgrenze
    nach § 3 BVG am Stichtagsjahr. -/
theorem regelalter_weiblich_ist_grenze (b : APG.Pension.Geburt) (h : 1964 ≤ b.jahr) :
    APG.Pension.regelalter .weiblich b = grenzeWeiblich (stichtagsjahr b) := by
  unfold APG.Pension.regelalter grenzeWeiblich stichtagsjahr
  have : ¬ b.jahr < 1964 := by omega
  simp only [this, ite_false]
  split <;> split <;> omega

/-- Männer: immer 65 Jahre, dieselbe Zahl wie die Frauen-Grenze ab 2033. -/
theorem regelalter_maennlich (b : APG.Pension.Geburt) : APG.Pension.regelalter .maennlich b = grenzeMaennlich := rfl

/-- Beidseitige Grenzen der Geltung. -/
theorem gedeckt_grenzen :
    pruefe ⟨1992, 12, 31⟩ .ja = .ausserKraft ∧ pruefe ⟨1993, 1, 1⟩ .ja = .gedeckt ∧
    pruefe ⟨2033, 12, 31⟩ .ja = .gedeckt ∧ pruefe ⟨2034, 1, 1⟩ .ja = .ausserKraft := by decide

/-- Alle Ausgänge erreichbar. Ein feststehendes „außer Kraft“ schlägt die offene Wertung. -/
example :
    pruefe ⟨2026, 12, 10⟩ .nein = .keinGegenstand ∧ pruefe ⟨2026, 12, 10⟩ .offen = .offen ∧
    pruefe ⟨2040, 1, 1⟩ .offen = .ausserKraft := by decide

/-- Eine getroffene Entscheidung kippt nicht. -/
theorem pruefe_bestimmt_bleibt (d : Datum) {g g' : Wertung} (h : Wertung.Verfeinert g g') (hb : pruefe d g ≠ .offen) :
    pruefe d g' = pruefe d g := by
  unfold Wertung.Verfeinert at h
  cases g <;> cases g' <;> simp at h <;> simp_all [pruefe]

end AustrianLawLean.BVG.Altersgrenzen
