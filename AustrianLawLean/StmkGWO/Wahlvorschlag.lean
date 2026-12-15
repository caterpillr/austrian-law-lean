import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkische Gemeindewahlordnung 2009: Gemeindewahlvorschlag, Frist und Unterstützung (§ 42 GWO Stmk)

Fassung: RIS, Fassung vom 15. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0. Gemeindewahlordnung 2009 –
GWO Stmk (Gesetzesnummer `20000769`). Dokumentnummer (NOR) von § 42: `LST40031843`.

Zitate:
* **§ 42 Abs 1 GWO Stmk (Satz 1):** „Eine wahlwerbende Partei hat ihren Wahlvorschlag spätestens am 37. Tag vor dem Wahltag bis 13
  Uhr bei der Gemeindewahlbehörde einzubringen; § 94 ist nicht anzuwenden.“
* **§ 42 Abs 2 GWO Stmk (Satz 1):** „Der Wahlvorschlag muss in Gemeinden mit bis zu 1.000 Einwohnerinnen/Einwohnern von mindestens
  fünf, in Gemeinden mit 1.001 bis 3.000 Einwohnerinnen/Einwohnern von mindestens zehn, in Gemeinden mit 3.001 bis 5.000
  Einwohnerinnen/Einwohnern von mindestens 15 und in Gemeinden mit über 5.000 Einwohnerinnen/Einwohnern von mindestens 20 Personen,
  die am Stichtag in der Gemeinde als wahlberechtigt in der Wählerevidenz eingetragen waren, unterstützt sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 im RIS, Höchstgericht VwGH, mit den Normen „Gemeindewahlordnung“ und „Gemeinderatswahl“: keine Treffer. Zu § 42 ist daher keine Entscheidung gefunden; die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Die Frist endet 37 Tage vor dem Wahltag (`frist_grenze`, `einbringung_grenzen`):** Für die Wahl am 14. März 2027 ist der letzte
  Tag der 5. Februar 2027; der Fristtag selbst hat wie im Burgenland eine offene Uhrzeit (13 Uhr).
* **Die Unterstützung ist eine Stufenregel nach Einwohnern (`unterstuetzung_grenzen`):** 5, 10, 15 oder 20 Personen; die Stufen
  wechseln bei 1 000, 3 000 und 5 000 Einwohnern, jeweils mit dem kleineren Wert bis zur Grenze.
* **Stufen steigen nie (`unterstuetzung_monoton`):** Mehr Einwohner verlangen nie weniger Unterstützende.

## Annahmen (Lesarten)

(1) „spätestens am 37. Tag vor dem Wahltag bis 13 Uhr“: der Fristtag ist ein eigener Ausgang, die Uhrzeit ist nicht erfasst.
(2) Tage sind Kalendertage (`Datum.toTag`, `Datum.ofTag`). (3) Die Einwohnerzahl ist eine Tatsache aus der amtlichen Statistik
(§ 3 Abs 3 GWO Stmk). (4) Die Zahl der Unterstützenden ist eine Tatsache, die der Aufrufer nach der Prüfung der Wählerevidenz angibt.

## Nicht modelliert

Die Pflicht zur Verbesserung bei offensichtlichen Mängeln (§ 42 Abs 1 Sätze 2 bis 4), die Form der Unterstützungserklärungen
(Muster Anlage 3, eigenhändige Unterschrift), der Inhalt des Wahlvorschlags (§ 42 Abs 3), die zustellungsbevollmächtigte Person
(§ 44), die Überprüfung durch die Gemeindewahlbehörde (§ 45), Ergänzungsvorschläge (§ 46), die Ausnahme der Landeshauptstadt Graz
(§ 1 und § 4) und die Wahl mit Wahlvorschlägen nach § 94 (nicht angewendet).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkGWO.Wahlvorschlag

open AustrianLawLean.Grundlagen

/-- Mindestzahl der Unterstützenden nach § 42 Abs 2 (Stufen nach der Einwohnerzahl). -/
def unterstuetzungMinimum (einwohner : Nat) : Nat :=
  if einwohner ≤ 1000 then 5
  else if einwohner ≤ 3000 then 10
  else if einwohner ≤ 5000 then 15
  else 20

/-- Letzter Tag der Frist nach § 42 Abs 1: der 37. Tag vor dem Wahltag (Lesart 2). -/
def fristEnde (wahltag : Datum) : Datum :=
  Datum.ofTag (Datum.toTag wahltag - 37)

/-- Ergebnis der Einbringung nach § 42 Abs 1. Die Uhrzeit des letzten Tages ist nicht erfasst. -/
inductive Einbringung where
  | rechtzeitig
  | amFristtagUhrzeitOffen
  | verspaetet
  deriving DecidableEq, Repr

/-- § 42 Abs 1: Einbringung bis zum 37. Tag vor dem Wahltag. -/
def einbringung (wahltag eingang : Datum) : Einbringung :=
  if Datum.lt (fristEnde wahltag) eingang then .verspaetet
  else if decide (eingang = fristEnde wahltag) then .amFristtagUhrzeitOffen
  else .rechtzeitig

/-- § 42 Abs 2: genug Unterstützende (Tatsache: deren Zahl nach der Prüfung der Wählerevidenz). -/
def unterstuetztGenug (einwohner unterstuetzende : Nat) : Bool :=
  decide (unterstuetzungMinimum einwohner ≤ unterstuetzende)

/-! ## Sätze -/

/-- **Satz (Unterstützung, § 42 Abs 2):** Mehr Einwohner verlangen nie weniger Unterstützende. -/
theorem unterstuetzung_monoton {a b : Nat} (hab : a ≤ b) : unterstuetzungMinimum a ≤ unterstuetzungMinimum b := by
  unfold unterstuetzungMinimum
  repeat' split
  all_goals omega

/-- **Satz (Stufen, § 42 Abs 2):** Die Stufen wechseln an den Grenzen 1 000, 3 000 und 5 000 Einwohnern. -/
theorem unterstuetzung_grenzen :
    unterstuetzungMinimum 1000 = 5 ∧ unterstuetzungMinimum 1001 = 10 ∧ unterstuetzungMinimum 3000 = 10 ∧
    unterstuetzungMinimum 3001 = 15 ∧ unterstuetzungMinimum 5000 = 15 ∧ unterstuetzungMinimum 5001 = 20 := by
  decide

/-- **Satz (Frist, § 42 Abs 1):** Für die Wahl am 14. März 2027 endet die Frist am 5. Februar 2027. -/
theorem frist_grenze : fristEnde ⟨2027, 3, 14⟩ = ⟨2027, 2, 5⟩ := by
  decide +kernel

/-- **Satz (Einbringung an den Grenzen, § 42 Abs 1):** Am Tag vor dem Fristtag ist rechtzeitig; am Fristtag ist die Uhrzeit offen;
    danach ist verspätet. -/
theorem einbringung_grenzen :
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 2, 4⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 2, 5⟩ = .amFristtagUhrzeitOffen ∧
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 2, 6⟩ = .verspaetet := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

example : unterstuetztGenug 1000 4 = false := by decide
example : unterstuetztGenug 1000 5 = true := by decide
example : unterstuetztGenug 5001 19 = false := by decide
example : unterstuetztGenug 5001 20 = true := by decide
example : einbringung ⟨2027, 3, 14⟩ ⟨2027, 2, 5⟩ = .amFristtagUhrzeitOffen := by decide +kernel

end AustrianLawLean.StmkGWO.Wahlvorschlag
