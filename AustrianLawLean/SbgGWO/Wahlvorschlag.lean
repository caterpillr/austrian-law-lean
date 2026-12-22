import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Gemeindewahlordnung 1998: Einbringung der Wahlvorschläge und Unterschriften (§ 37 SGWO)

Fassung: RIS, Fassung vom 18. Dezember 2026, CC BY 4.0. Salzburger
Gemeindewahlordnung 1998 – GWO 1998, LGBl. Nr. 117/1998, zuletzt geändert durch LGBl. Nr. 70/2024 (Gesetzesnummer `10001108`).
Dokumentnummer (NOR) von § 37: `LSB40027476`; § 88 `LSB12013734`; § 122 `LSB40027562`.

**Gilt ab 1. Dezember 2023** (`giltAb`). Das ist der Beginn der Fassung des § 37 (LGBl. Nr. 78/2023; § 122 Abs 4); § 88 gilt seit
16. Dezember 1998. Wahlen mit einem Wahltag davor sind nicht erfasst (`Einbringung.vorGiltAb`). Die Unterschriften
(`unterzeichnet`) haben keinen Wahltag und gelten für die Fassung.

Zitate:
* **§ 37 Abs 1 SGWO (Satz 1):** „Vereinigungen von Wahlberechtigten, die sich an der Wahlwerbung beteiligen (Wählergruppen), haben
  ihre Wahlvorschläge für die Wahl der Gemeindevertretung und des Bürgermeisters in der Zeit vom Stichtag bis spätestens am 55. Tag
  vor dem Wahltag bis 13:00 Uhr bei der Gemeindewahlbehörde einzubringen.“
* **§ 37 Abs 2 SGWO:** „Die Wahlvorschläge müssen unterzeichnet sein, und zwar a) von wenigstens einem Mitglied der
  Gemeindevertretung oder b) nach dem Tag der Wahlausschreibung von wenigstens einer solchen Zahl von Wahlberechtigten in der
  Gemeinde, die 1% der Einwohnerzahl der Gemeinde nach der dem Stichtag letztvorangegangenen Volkszählung entspricht. Zumindest
  müssen aber zehn Wahlberechtigte in der Gemeinde den Wahlvorschlag unterzeichnet haben.“
* **§ 88 Abs 1 SGWO:** „Der Beginn und Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Samstage, Sonntage, andere
  öffentliche Ruhetage oder den Karfreitag nicht behindert. Falls das Ende einer Frist auf einen solchen Tag fällt, haben die
  mit dem Wahlverfahren befaßten Behörden entsprechend vorzusorgen, daß ihnen die befristeten Handlungen auch an diesen Tagen
  zur Kenntnis gelangen können.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 22. Dezember 2026 im RIS beim VwGH und beim VfGH abgefragt (Normbezeichnungen und Ergebnis siehe `SbgGWO.Wahlrecht`): Unter den
fünf Treffern des VfGH nennt keiner § 37 oder § 88. Die Modelle dieser Datei beruhen daher auf dem Gesetzeswortlaut und den
genannten Lesarten.

## Befunde

* **Die Frist endet 55 Tage vor dem Wahltag und rückt nicht (`frist_ostermontag`):** § 88 Abs 1 verlegt das Ende nicht, die
  Behörden müssen den Empfang sicherstellen. Für die Wahl am 23. Mai 2027 bleibt der Ostermontag, 29. März, der letzte Tag. Die
  Uhrzeit (13 Uhr) ist nicht erfasst.
* **Unterschriften (`sbg_erforderlich_gdw`, `aufgerundet_oder_abgerundet`):** Die verlangte Zahl ist die kleinste, die mindestens zehn
  und mindestens 1 % der Einwohnerzahl ist. Abrunden ergäbe genau dann eine andere Zahl, wenn die Gemeinde mehr als 1 000
  Einwohner hat und die Zahl nicht durch 100 teilbar ist.
* **Ein Mitglied der Gemeindevertretung genügt nach der hier gewählten Lesart allein (`mitglied_lesarten`).**

## Annahmen (Lesarten)

(1) „vom Stichtag“ schließt den Stichtag ein. (2) Der 55. Tag zählt in Kalendertagen. (3) „wenigstens … 1% … entspricht“: aufgerundet.
(4) „Zumindest müssen aber zehn Wahlberechtigte“ gehört zu lit b (der Satz steht dort); es gilt nicht für die Unterschrift eines
Mitglieds nach lit a. Die Gegenlesart (zehn auch dann) steht als `unterzeichnetGegenlesart`. (5) Die Einwohnerzahl ist eine
Tatsache. (6) Der Wahltag entscheidet über die anwendbare Fassung.

## Nicht modelliert

Die Uhrzeit 13 Uhr, Inhalt und Zustimmungserklärungen (§ 37 Abs 3 bis 5), die Nachfrist für Mitglieder der Gemeindevertretung,
wenn kein gültiger Vorschlag eingebracht wurde (§ 37 Abs 6 und 7), die Bedingung für den Bürgermeister-Vorschlag (§ 37 Abs 1
Satz 4), die Parteibezeichnungen (§ 38), § 88 Abs 2 (Postlauf). § 1: nicht für die Landeshauptstadt Salzburg. Das Modell bildet
die Fassung vom 18. Dezember 2026 ab.

Außerdem nicht modelliert: Wahlbehörden, Wählerverzeichnis, Wahlkarten, Wahlhandlung, Stimmenermittlung, Anfechtung und alle übrigen hier nicht genannten
Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 88 SGWO (Einbringung 55 Tage vor der Wahl, Unterschriften) | `sbg_erforderlich_gdw`, `aufgerundet_oder_abgerundet`, `frist_ostermontag`

namespace AustrianLawLean.SbgGWO.Wahlvorschlag

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung des § 37 (LGBl. Nr. 78/2023). -/
def giltAb : Datum := ⟨2023, 12, 1⟩

/-- Ergebnis der Einbringung eines Wahlvorschlags nach § 37 Abs 1 Satz 1. Die Uhrzeit des letzten Tages ist nicht erfasst. -/
inductive Einbringung where
  /-- Wahltag vor `giltAb`: nicht erfasst. -/
  | vorGiltAb
  /-- Vor dem Stichtag: nicht zulässig. -/
  | vorStichtag
  /-- Rechtzeitig: vor dem Fristtag. -/
  | rechtzeitig
  /-- Am Fristtag: ob 13:00 Uhr eingehalten ist, ist nicht erfasst. -/
  | amFristtagUhrzeitOffen
  /-- Nach dem Fristtag. -/
  | verspaetet
  deriving DecidableEq, Repr

/-- Letzter Tag der Frist nach § 37 Abs 1 Satz 1: der 55. Tag vor dem Wahltag (Kalendertage, Lesart 2). -/
def fristEnde (wahltag : Datum) : Datum :=
  Datum.ofTag (Datum.toTag wahltag - 55)

/-- § 37 Abs 1 Satz 1: Einbringung zwischen Stichtag und dem 55. Tag vor dem Wahltag. -/
def einbringung (stichtag wahltag eingang : Datum) : Einbringung :=
  if Datum.lt wahltag giltAb then .vorGiltAb
  else if Datum.lt eingang stichtag then .vorStichtag
  else if Datum.lt (fristEnde wahltag) eingang then .verspaetet
  else if decide (eingang = fristEnde wahltag) then .amFristtagUhrzeitOffen
  else .rechtzeitig

/-- § 37 Abs 2 lit b: Zahl der Wahlberechtigten-Unterschriften, 1 % der Einwohnerzahl aufgerundet, mindestens zehn (Lesart 3). -/
def unterschriftenErforderlich (einwohner : Nat) : Nat :=
  max 10 ((einwohner + 99) / 100)

/-- § 37 Abs 2: Der Wahlvorschlag ist unterzeichnet, wenn ein Mitglied der Gemeindevertretung unterschrieben hat (lit a) oder
    genügend Wahlberechtigte nach der Wahlausschreibung (lit b). -/
def unterzeichnet (mitgliedUnterschrieben : Bool) (unterschriftenNachAusschreibung einwohner : Nat) : Bool :=
  mitgliedUnterschrieben || decide (unterschriftenErforderlich einwohner ≤ unterschriftenNachAusschreibung)

/-- Gegenlesart zu Lesart 4: zehn Unterschriften sind auch neben einem Mitglied nötig. -/
def unterzeichnetGegenlesart (mitgliedUnterschrieben : Bool) (unterschriften einwohner : Nat) : Bool :=
  (mitgliedUnterschrieben && decide (10 ≤ unterschriften)) || decide (unterschriftenErforderlich einwohner ≤ unterschriften)

/-- Gegenlesart zu Lesart 3: 1 % abgerundet, mindestens zehn. -/
def unterschriftenAbgerundet (einwohner : Nat) : Nat :=
  max 10 (einwohner / 100)

/-! ## Sätze -/

/-- **Satz (Unterschriften, § 37 Abs 2 lit b):** Mehr Einwohner verlangen nie weniger Unterschriften. -/
theorem sbg_erforderlich_monoton {a b : Nat} (hab : a ≤ b) : unterschriftenErforderlich a ≤ unterschriftenErforderlich b := by
  unfold unterschriftenErforderlich
  omega

/-- **Satz (Grenzen der Unterschriften, § 37 Abs 2 lit b):** Bei 1 000 Einwohnern genau zehn, bei 1 001 schon elf; die Untergrenze
    zehn gilt bis 1 000 Einwohner. -/
theorem sbg_erforderlich_grenzen :
    unterschriftenErforderlich 100 = 10 ∧ unterschriftenErforderlich 999 = 10 ∧ unterschriftenErforderlich 1000 = 10 ∧
    unterschriftenErforderlich 1001 = 11 ∧ unterschriftenErforderlich 1099 = 11 ∧ unterschriftenErforderlich 1100 = 11 ∧
    unterschriftenErforderlich 1101 = 12 := by
  decide

/-- **Satz (Aufrundung, § 37 Abs 2 lit b):** Für jede Einwohnerzahl genügen `n` Unterschriften genau dann, wenn `n` mindestens
    zehn ist und hundertmal `n` die Einwohnerzahl erreicht. -/
theorem sbg_erforderlich_gdw (einwohner n : Nat) :
    unterschriftenErforderlich einwohner ≤ n ↔ 10 ≤ n ∧ einwohner ≤ 100 * n := by
  unfold unterschriftenErforderlich
  omega

/-- **Satz (Wo die Rundung zählt):** Auf- und Abrunden unterscheiden sich genau über 1 000 Einwohnern, wenn die Zahl nicht durch
    100 teilbar ist. -/
theorem aufgerundet_oder_abgerundet (einwohner : Nat) :
    unterschriftenAbgerundet einwohner < unterschriftenErforderlich einwohner ↔ 1000 < einwohner ∧ einwohner % 100 ≠ 0 := by
  unfold unterschriftenAbgerundet unterschriftenErforderlich
  omega

/-- **Satz (Die beiden Lesarten zum Mitglied):** Ohne weitere Unterschrift gehen sie auseinander. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem mitglied_lesarten (einwohner : Nat) :
    unterzeichnet true 0 einwohner = true ∧ unterzeichnetGegenlesart true 0 einwohner = false := by
  have h : ¬ unterschriftenErforderlich einwohner ≤ 0 := by rw [sbg_erforderlich_gdw]; omega
  simp [unterzeichnet, unterzeichnetGegenlesart, h]

/-- **Satz (Frist, § 37 Abs 1 Satz 1):** Für die Wahl am 14. März 2027 endet die Frist am 18. Januar 2027 (55 Kalendertage vorher). -/
theorem sbg_frist_grenze : fristEnde ⟨2027, 3, 14⟩ = ⟨2027, 1, 18⟩ := by
  decide +kernel

/-- **Satz (Einbringung an den Grenzen, § 37 Abs 1 Satz 1):** Sicher rechtzeitig ist zuletzt der Tag vor dem
    Fristtag; am Fristtag selbst ist die Uhrzeit offen; danach ist es verspätet; vor dem Stichtag ist es unzulässig; ein Wahltag
    vor `giltAb` ist nicht erfasst. -/
theorem sbg_einbringung_grenzen :
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2026, 12, 31⟩ = .vorStichtag ∧
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 1⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 17⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 18⟩ = .amFristtagUhrzeitOffen ∧
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 19⟩ = .verspaetet ∧
    einbringung ⟨2023, 9, 1⟩ ⟨2023, 11, 30⟩ ⟨2023, 9, 1⟩ = .vorGiltAb ∧
    einbringung ⟨2023, 9, 1⟩ ⟨2023, 12, 1⟩ ⟨2023, 9, 1⟩ = .rechtzeitig := by
  decide +kernel

/-- **Satz (Kein Verschieben, § 88 Abs 1; ohne die Nachfrist des § 37 Abs 6 für Mitglieder der Gemeindevertretung):** Für die Wahl am 23. Mai 2027 ist der Ostermontag (29. März) der letzte Tag, und am
    Dienstag danach ist es zu spät. -/
theorem frist_ostermontag :
    fristEnde ⟨2027, 5, 23⟩ = ⟨2027, 3, 29⟩ ∧
    einbringung ⟨2027, 3, 1⟩ ⟨2027, 5, 23⟩ ⟨2027, 3, 30⟩ = .verspaetet := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

example : unterschriftenErforderlich 1001 ≤ 11 := (sbg_erforderlich_gdw 1001 11).mpr ⟨by omega, by omega⟩
example : unterschriftenAbgerundet 1001 < unterschriftenErforderlich 1001 :=
  (aufgerundet_oder_abgerundet 1001).mpr ⟨by omega, by omega⟩
example : unterzeichnetGegenlesart true 0 500 = false := (mitglied_lesarten 500).2
example : unterzeichnet false 9 1000 = false := by decide
example : unterzeichnet false 10 1000 = true := by decide
example : unterzeichnet false 10 1001 = false := by decide
example : unterzeichnet false 11 1001 = true := by decide
example : einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 18⟩ = .amFristtagUhrzeitOffen := by decide +kernel

end AustrianLawLean.SbgGWO.Wahlvorschlag
