import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Gemeindewahlordnung 1998: Einbringung der Wahlvorschläge und Unterschriften (§ 37 SGWO)

Fassung: RIS, Fassung vom 15. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0. Salzburger
Gemeindewahlordnung 1998 – GWO 1998, LGBl. Nr. 117/1998, zuletzt geändert durch LGBl. Nr. 70/2024 (Gesetzesnummer `10001108`).
Dokumentnummer (NOR) von § 37: `LSB40027476`.

Zitate:
* **§ 37 Abs 1 SGWO (Satz 1):** „Vereinigungen von Wahlberechtigten, die sich an der Wahlwerbung beteiligen (Wählergruppen), haben
  ihre Wahlvorschläge für die Wahl der Gemeindevertretung und des Bürgermeisters in der Zeit vom Stichtag bis spätestens am 55. Tag
  vor dem Wahltag bis 13:00 Uhr bei der Gemeindewahlbehörde einzubringen.“
* **§ 37 Abs 2 SGWO:** „Die Wahlvorschläge müssen unterzeichnet sein, und zwar a) von wenigstens einem Mitglied der
  Gemeindevertretung oder b) nach dem Tag der Wahlausschreibung von wenigstens einer solchen Zahl von Wahlberechtigten in der
  Gemeinde, die 1% der Einwohnerzahl der Gemeinde nach der dem Stichtag letztvorangegangenen Volkszählung entspricht. Zumindest
  müssen aber zehn Wahlberechtigte in der Gemeinde den Wahlvorschlag unterzeichnet haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 im RIS, Höchstgericht VwGH, mit den Normen „Gemeindewahlordnung“ und „Gemeinderatswahl“: keine Treffer. Zu § 37 ist daher keine Entscheidung gefunden; die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Die Frist endet 55 Tage vor dem Wahltag (`frist_grenze`, `einbringung_grenzen`):** Am 17. Januar 2027 eingebracht ist der
  Wahlvorschlag für die Wahl am 14. März 2027 rechtzeitig, am 19. Januar verspätet; am 18. Januar hängt es von der Uhrzeit (13 Uhr) ab, die nicht modelliert ist. Der Fristtag selbst ist offen: die Uhrzeit (13:00 Uhr) ist im Modell nicht erfasst, daher gibt es einen
  eigenen Ausgang `amFristtagUhrzeitOffen`.
* **Die Unterschriften steigen mit der Einwohnerzahl, aber nie unter zehn (`erforderlich_monoton`, `erforderlich_grenzen`):** Bei
  1 % von 1 000 Einwohnern sind zehn Unterschriften nötig, bei 1 001 Einwohnern elf (Aufrundung, Annahme (3)).
* **Ein Mitglied der Gemeindevertretung genügt allein (`unterzeichnet_mitglied`):** Lit a verlangt keine Zahl; lit b zählt nur
  Unterschriften, die nach der Wahlausschreibung geleistet wurden (Tatsache, die der Aufrufer angibt).

## Annahmen (Lesarten)

(1) „vom Stichtag“ ist einschließlich des Stichtags gemeint; davor ist die Einbringung ausgeschlossen (`vorStichtag`). (2) Der
55. Tag vor dem Wahltag ist der Fristtag; das Modell zählt Tage als Kalendertage (`Datum.toTag`, `Datum.ofTag`). (3) „1% der
Einwohnerzahl … entspricht“ (lit b): Die Zahl der Unterschriften ist die kleinste ganze Zahl, die mindestens 1 % entspricht,
also aufgerundet (`(E + 99) / 100`); die Regel „zumindest zehn“ gilt als Untergrenze. Der Wortlaut sagt nicht ausdrücklich, ob
abgerundet oder aufgerundet wird; die Aufrundung ist die Lesart, die „wenigstens“ wörtlich nimmt. (4) Die Einwohnerzahl
(nach der letztvorangegangenen Volkszählung) ist eine Tatsache, die der Aufrufer angibt.

## Nicht modelliert

Die Uhrzeit 13:00 Uhr (Ausgang `amFristtagUhrzeitOffen`), die Form der Wahlvorschläge und die Bezeichnung der Wählergruppe
(§§ 37 bis 40 und die Anlagen), die Prüfung der Unterschriften (Wählerverzeichnis) und das Verfahren nach dem Ablauf der Frist,
die Wahlbewerbung des Bürgermeisters (§ 37 Abs 1 Satz 4: nur mit einem Wahlvorschlag für die Gemeindevertretung), die
Wahlvorschläge für die Gemeinde Salzburg (§ 1: ausgenommen) und die Unterscheidung der Parteibezeichnungen (§ 38).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SbgGWO.Wahlvorschlag

open AustrianLawLean.Grundlagen

/-- Ergebnis der Einbringung eines Wahlvorschlags nach § 37 Abs 1 Satz 1. Die Uhrzeit des letzten Tages ist nicht erfasst. -/
inductive Einbringung where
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
  if Datum.lt eingang stichtag then .vorStichtag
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

/-! ## Sätze -/

/-- **Satz (Unterschriften, § 37 Abs 2 lit b):** Mehr Einwohner verlangen nie weniger Unterschriften. -/
theorem erforderlich_monoton {a b : Nat} (hab : a ≤ b) : unterschriftenErforderlich a ≤ unterschriftenErforderlich b := by
  unfold unterschriftenErforderlich
  omega

/-- **Satz (Grenzen der Unterschriften, § 37 Abs 2 lit b):** Bei 1 000 Einwohnern genau zehn, bei 1 001 schon elf; die Untergrenze
    zehn gilt bis 1 000 Einwohner. -/
theorem erforderlich_grenzen :
    unterschriftenErforderlich 100 = 10 ∧ unterschriftenErforderlich 999 = 10 ∧ unterschriftenErforderlich 1000 = 10 ∧
    unterschriftenErforderlich 1001 = 11 ∧ unterschriftenErforderlich 1099 = 11 ∧ unterschriftenErforderlich 1100 = 11 ∧
    unterschriftenErforderlich 1101 = 12 := by
  decide

/-- **Satz (Frist, § 37 Abs 1 Satz 1):** Für die Wahl am 14. März 2027 endet die Frist am 18. Januar 2027 (55 Kalendertage vorher). -/
theorem frist_grenze : fristEnde ⟨2027, 3, 14⟩ = ⟨2027, 1, 18⟩ := by
  decide +kernel

/-- **Satz (Einbringung an den Grenzen, § 37 Abs 1 Satz 1):** Der letzte Tag, der noch rechtzeitig ist, ist der Tag vor dem
    Fristtag; am Fristtag selbst ist die Uhrzeit offen; danach ist es verspätet; vor dem Stichtag ist es unzulässig. -/
theorem einbringung_grenzen :
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2026, 12, 31⟩ = .vorStichtag ∧
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 1⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 17⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 18⟩ = .amFristtagUhrzeitOffen ∧
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 19⟩ = .verspaetet := by
  decide +kernel

/-- **Satz (Mitglied genügt, § 37 Abs 2 lit a):** Ein Mitglied der Gemeindevertretung macht die Zahl der Unterschriften
    entbehrlich, auch bei null Wahlberechtigten. -/
theorem unterzeichnet_mitglied (einwohner : Nat) : unterzeichnet true 0 einwohner = true := by
  unfold unterzeichnet
  simp

/-! ## Beispiele (Nicht-Leerheit) -/

example : unterzeichnet false 9 1000 = false := by decide
example : unterzeichnet false 10 1000 = true := by decide
example : unterzeichnet false 10 1001 = false := by decide
example : unterzeichnet false 11 1001 = true := by decide
example : einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 18⟩ = .amFristtagUhrzeitOffen := by decide +kernel

end AustrianLawLean.SbgGWO.Wahlvorschlag
