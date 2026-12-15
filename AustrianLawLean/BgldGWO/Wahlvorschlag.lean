import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländische Gemeindewahlordnung 1992: Stichtag, Frist und Unterschriften der Wahlvorschläge (§§ 3, 31 GWO Bgld)

Fassung: RIS, Fassung vom 15. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0. Gemeindewahlordnung 1992 –
GWO Bgld (Gesetzesnummer `10000304`). Dokumentnummern (NOR): § 3 `LBG40018466`, § 31 `LBG40027753`.

Zitate:
* **§ 3 Abs 2 Z 2 GWO Bgld:** „den Stichtag; dieser muß mindestens zwölf Wochen vor dem Wahltag liegen. Er darf aber nicht vor dem
  Tag der Wahlausschreibung liegen;“
* **§ 31 Abs 2 GWO Bgld (Satz 1):** „Die wahlwerbenden Parteien haben ihre Wahlvorschläge für die Wahl des Gemeinderates spätestens
  am 58. Tage vor dem Wahltag bis 13 Uhr der Gemeindewahlbehörde vorzulegen.“
* **§ 31 Abs 3 GWO Bgld:** „Jeder Wahlvorschlag muß in Gemeinden bis zu 500 Wahlberechtigten von wenigstens 5, in Gemeinden von
  501 bis 1000 Wahlberechtigten von wenigstens 10, in Gemeinden von 1001 bis 2000 Wahlberechtigten von wenigstens 15, in Gemeinden
  von 2001 bis 3000 Wahlberechtigten von wenigstens 20 und in Gemeinden von mehr als 3000 Wahlberechtigten von wenigstens 30
  Wahlberechtigten unterzeichnet sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 im RIS, Höchstgericht VwGH, mit den Normen „Gemeindewahlordnung“ und „Gemeinderatswahl“: keine Treffer. Zu §§ 3 und 31 ist daher keine Entscheidung gefunden; die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Die Unterschriftenzahl hängt an der Zahl der Wahlberechtigten, nicht an den Einwohnern (`unterschriften_grenzen`):** Bei 500
  Wahlberechtigten genügen fünf Unterschriften, bei 501 sind zehn nötig; bei 3 000 genügen 20, bei 3 001 sind 30 nötig. Die Stufen
  sind ganzzahlig und ohne Rundung. Das unterscheidet sich von der Salzburger Regel (1 % der Einwohner, mindestens zehn).
* **Frist 58 Tage vor dem Wahltag (`frist_grenze`, `einbringung_grenzen`):** Der Fristtag ist der 58. Tag; das Gesetz verlangt die
  Einbringung bis 13 Uhr, die Uhrzeit ist im Modell offen (`amFristtagUhrzeitOffen`).
* **Stichtag zwölf Wochen vor der Wahl (`stichtag_zwoelf_wochen`):** Der Stichtag muss mindestens 84 Tage vor dem Wahltag liegen.

## Annahmen (Lesarten)

(1) „bis 13 Uhr“ am Fristtag: die Uhrzeit ist nicht erfasst, der Fristtag ist ein eigener Ausgang. (2) „vor dem Wahltag“ zählt
Kalendertage (`Datum.toTag`, `Datum.ofTag`). (3) „Wahlberechtigte“ in § 31 Abs 3 ist die Zahl der Wahlberechtigten der Gemeinde
am Stichtag; das Modell übernimmt sie als Tatsache. (4) Die Unterschriften werden gezählt, wie sie eingebracht sind; die Gültigkeit
der einzelnen Unterschrift (Wählerevidenz) ist nicht modelliert.

## Nicht modelliert

Die öffentliche Aufforderung zur Vorlage der Wahlvorschläge zehn Wochen vor dem Wahltag (§ 31 Abs 1), der Inhalt des
Wahlvorschlags (Parteiliste, Kurzbezeichnung, Zustellungsbevollmächtigter, Zustimmung der Bewerber; § 31 Abs 4 bis 5), die
Prüfung der Unterschriften, die Behandlung nicht fristgerechter oder ungültiger Wahlvorschläge (§ 31 Abs 6 und folgende), die
Wahlbewerbung um das Bürgermeisteramt, die Stichwahl (§ 73) und die Verlautbarung durch Anschlag (§ 3 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldGWO.Wahlvorschlag

open AustrianLawLean.Grundlagen

/-- Mindestzahl der Unterschriften nach § 31 Abs 3 (Stufen nach der Zahl der Wahlberechtigten). -/
def unterschriftenMinimum (wahlberechtigte : Nat) : Nat :=
  if wahlberechtigte ≤ 500 then 5
  else if wahlberechtigte ≤ 1000 then 10
  else if wahlberechtigte ≤ 2000 then 15
  else if wahlberechtigte ≤ 3000 then 20
  else 30

/-- § 31 Abs 3: Der Wahlvorschlag ist mit genug Unterschriften versehen. -/
def unterschriftenGenug (wahlberechtigte unterschriften : Nat) : Bool :=
  decide (unterschriftenMinimum wahlberechtigte ≤ unterschriften)

/-- Letzter Tag der Frist nach § 31 Abs 2: der 58. Tag vor dem Wahltag (Lesart 2). -/
def fristEnde (wahltag : Datum) : Datum :=
  Datum.ofTag (Datum.toTag wahltag - 58)

/-- Ergebnis der Einbringung nach § 31 Abs 2. Die Uhrzeit des letzten Tages ist nicht erfasst. -/
inductive Einbringung where
  | rechtzeitig
  | amFristtagUhrzeitOffen
  | verspaetet
  deriving DecidableEq, Repr

/-- § 31 Abs 2: Einbringung bis zum 58. Tag vor dem Wahltag. -/
def einbringung (wahltag eingang : Datum) : Einbringung :=
  if Datum.lt (fristEnde wahltag) eingang then .verspaetet
  else if decide (eingang = fristEnde wahltag) then .amFristtagUhrzeitOffen
  else .rechtzeitig

/-- § 3 Abs 2 Z 2: Der Stichtag liegt mindestens zwölf Wochen (84 Tage) vor dem Wahltag. -/
def stichtagZulaessig (stichtag wahltag : Datum) : Bool :=
  decide (Datum.toTag stichtag + 84 ≤ Datum.toTag wahltag)

/-! ## Sätze -/

/-- **Satz (Unterschriften, § 31 Abs 3):** Mehr Wahlberechtigte verlangen nie weniger Unterschriften. -/
theorem unterschriftenMinimum_monoton {a b : Nat} (hab : a ≤ b) :
    unterschriftenMinimum a ≤ unterschriftenMinimum b := by
  unfold unterschriftenMinimum
  repeat' split
  all_goals omega

/-- **Satz (Stufen, § 31 Abs 3):** An jeder Stufengrenze gilt der niedrigere Wert bis zur Grenze, der höhere ab der nächsten Zahl. -/
theorem unterschriften_grenzen :
    unterschriftenMinimum 500 = 5 ∧ unterschriftenMinimum 501 = 10 ∧ unterschriftenMinimum 1000 = 10 ∧
    unterschriftenMinimum 1001 = 15 ∧ unterschriftenMinimum 2000 = 15 ∧ unterschriftenMinimum 2001 = 20 ∧
    unterschriftenMinimum 3000 = 20 ∧ unterschriftenMinimum 3001 = 30 := by
  decide

/-- **Satz (Frist, § 31 Abs 2):** Für die Wahl am 14. März 2027 endet die Frist am 15. Januar 2027 (58 Kalendertage vorher). -/
theorem frist_grenze : fristEnde ⟨2027, 3, 14⟩ = ⟨2027, 1, 15⟩ := by
  decide +kernel

/-- **Satz (Einbringung an den Grenzen, § 31 Abs 2):** Am Tag vor dem Fristtag ist rechtzeitig, am Fristtag ist die Uhrzeit offen,
    danach ist verspätet. -/
theorem einbringung_grenzen :
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 14⟩ = .rechtzeitig ∧
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 15⟩ = .amFristtagUhrzeitOffen ∧
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 16⟩ = .verspaetet := by
  decide +kernel

/-- **Satz (Stichtag, § 3 Abs 2 Z 2):** Der 84. Tag vor dem Wahltag ist noch zulässig, der 83. nicht. -/
theorem stichtag_zwoelf_wochen :
    stichtagZulaessig ⟨2026, 12, 20⟩ ⟨2027, 3, 14⟩ = true ∧ stichtagZulaessig ⟨2026, 12, 21⟩ ⟨2027, 3, 14⟩ = false := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

example : unterschriftenGenug 501 9 = false := by decide
example : unterschriftenGenug 501 10 = true := by decide
example : unterschriftenGenug 3001 29 = false := by decide
example : unterschriftenGenug 3001 30 = true := by decide
example : einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 15⟩ = .amFristtagUhrzeitOffen := by decide +kernel

end AustrianLawLean.BgldGWO.Wahlvorschlag
