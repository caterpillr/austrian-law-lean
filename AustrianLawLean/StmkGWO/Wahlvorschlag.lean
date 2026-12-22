import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkische Gemeindewahlordnung 2009: Gemeindewahlvorschlag, Frist und Unterstützung (§ 42 GWO Stmk)

Fassung: RIS, Fassung vom 18. Dezember 2026, CC BY 4.0. Gemeindewahlordnung 2009 –
GWO Stmk (Gesetzesnummer `20000769`). Dokumentnummer (NOR) von § 42: `LST40031843`; § 95 `LST40017395`.

Zitate:
* **§ 42 Abs 1 GWO Stmk (Satz 1):** „Eine wahlwerbende Partei hat ihren Wahlvorschlag spätestens am 37. Tag vor dem Wahltag bis 13
  Uhr bei der Gemeindewahlbehörde einzubringen; § 94 ist nicht anzuwenden.“
* **§ 42 Abs 2 GWO Stmk (Satz 1):** „Der Wahlvorschlag muss in Gemeinden mit bis zu 1.000 Einwohnerinnen/Einwohnern von mindestens
  fünf, in Gemeinden mit 1.001 bis 3.000 Einwohnerinnen/Einwohnern von mindestens zehn, in Gemeinden mit 3.001 bis 5.000
  Einwohnerinnen/Einwohnern von mindestens 15 und in Gemeinden mit über 5.000 Einwohnerinnen/Einwohnern von mindestens 20 Personen,
  die am Stichtag in der Gemeinde als wahlberechtigt in der Wählerevidenz eingetragen waren, unterstützt sein.“
* **§ 95 Abs 1 GWO Stmk:** „Der Beginn und Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Sonntage oder gesetzliche
  Feiertage nicht behindert. Das Gleiche gilt für Samstage und den Karfreitag. Fällt das Ende einer Frist auf einen Samstag, auf
  einen Sonntag oder einen gesetzlichen Feiertag, so haben die mit dem Wahlverfahren befassten Behörden entsprechend
  vorzusorgen, dass ihnen die befristeten Handlungen auch an diesen Tagen zur Kenntnis gelangen können.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 22. Dezember 2026 im RIS beim VwGH und beim VfGH mit der Normbezeichnung „GdWO Stmk 2009“ abgefragt (VwGH auch mit „GWO Stmk
2009“): keine Treffer. Die Modelle dieser Datei beruhen daher nur auf dem Gesetzeswortlaut und den genannten Lesarten.

## Befunde

* **Die Frist rückt nicht (`frist_karfreitag`):** § 95 Abs 1 verlegt das Ende nicht; für die Wahl am 2. Mai 2027 bleibt der
  Karfreitag, 26. März, der letzte Tag.
* **Die Frist endet 37 Tage vor dem Wahltag (`frist_grenze`, `einbringung_grenzen`):** Für die Wahl am 14. März 2027 ist der letzte
  Tag der 5. Februar 2027; der Fristtag selbst hat wie im Burgenland eine offene Uhrzeit (13 Uhr).
* **Die Unterstützung ist eine Stufenregel nach Einwohnern (`unterstuetzung_grenzen`):** 5, 10, 15 oder 20 Personen; die Stufen
  wechseln bei 1 000, 3 000 und 5 000 Einwohnern, jeweils mit dem kleineren Wert bis zur Grenze.
* **Die Stufen sinken nie (`unterstuetzung_monoton`):** Mehr Einwohner verlangen nie weniger Unterstützende.

## Annahmen (Lesarten)

(1) „spätestens am 37. Tag vor dem Wahltag bis 13 Uhr“: der Fristtag ist ein eigener Ausgang, die Uhrzeit ist nicht erfasst.
(2) Tage sind Kalendertage (`Datum.toTag`, `Datum.ofTag`). (3) Die Einwohnerzahl ist eine Tatsache aus der amtlichen Statistik
(§ 3 Abs 3 GWO Stmk). (4) Die Zahl der Unterstützenden ist eine Tatsache, die der Aufrufer nach der Prüfung der Wählerevidenz angibt.

## Nicht modelliert

Die Pflicht zur Verbesserung bei offensichtlichen Mängeln (§ 42 Abs 1 Sätze 2 bis 4), die Form der Unterstützungserklärungen
(Muster Anlage 3, eigenhändige Unterschrift), der Inhalt des Wahlvorschlags (§ 42 Abs 3), die zustellungsbevollmächtigte Person
(§ 44), die Überprüfung durch die Gemeindewahlbehörde (§ 45), Ergänzungsvorschläge (§ 46), die Ausnahme der Landeshauptstadt Graz
(§ 1), die nach § 42 Abs 1 nicht anzuwendende Regel über schriftliche Anbringen (§ 94), der Fall ohne gültigen Wahlvorschlag
(§ 42 Abs 6) und § 95 Abs 2 (Postenlauf). Das Modell bildet die Fassung vom 18. Dezember 2026 ab.

Außerdem nicht modelliert: Wahlbehörden, Wählerverzeichnis, Wahlkarten, Wahlhandlung, Stimmenermittlung, Anfechtung und alle übrigen hier nicht genannten
Paragraphen. Dass der Wahltag ein Sonntag oder gesetzlicher Feiertag ist (§ 2 Z 6), wird nicht geprüft; § 96b erlaubt bei
außerordentlichen Verhältnissen abweichende Termine durch Verordnung; Übergang: § 98.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42, 95 GWO Stmk (Frist 37 Tage, Unterstützungserklärungen) | `unterstuetzung_monoton`, `unterstuetzung_grenzen`, `frist_karfreitag`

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

/-- **Satz (Kein Verschieben, § 95 Abs 1):** Für die Wahl am 2. Mai 2027 ist der Karfreitag (26. März) der letzte Tag, und am
    Dienstag nach Ostern ist es zu spät. -/
theorem frist_karfreitag :
    fristEnde ⟨2027, 5, 2⟩ = ⟨2027, 3, 26⟩ ∧ einbringung ⟨2027, 5, 2⟩ ⟨2027, 3, 30⟩ = .verspaetet := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

example : unterstuetztGenug 1000 4 = false := by decide
example : unterstuetztGenug 1000 5 = true := by decide
example : unterstuetztGenug 5001 19 = false := by decide
example : unterstuetztGenug 5001 20 = true := by decide
example : einbringung ⟨2027, 3, 14⟩ ⟨2027, 2, 5⟩ = .amFristtagUhrzeitOffen := by decide +kernel

end AustrianLawLean.StmkGWO.Wahlvorschlag
