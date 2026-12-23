import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Strafvollzugsgesetzes (§ 0 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), BGBl. Nr. 144/1969, Gesetzesnummer `10002135`: § 0 (`NOR40269735`, Kopfdokument).

Zitate:
* **§ 0 StVG (Kopfdokument), Titel:** „Bundesgesetz vom 26. März 1969 über den Vollzug der Freiheitsstrafen und der mit Freiheitsentziehung
  verbundenen vorbeugenden Maßnahmen (Strafvollzugsgesetz – StVG)“
* **§ 0 StVG, Stammfassung:** „StF: BGBl. Nr. 144/1969“.
* **§ 0 StVG, jüngste genannte Novelle:** „BGBl. I Nr. 91/2026“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Die jüngste genannte Novelle ist die Strafvollzugsnovelle 2026 (`stvgKopfNovelleNachStammfassung`).**

**Annahme:** Keine.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge. Modelliert sind nur die Daten; die einzelnen Novellen sind nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 StVG (Kopf: Stammfassung, Titeldatum, jüngste Novelle) | `stvgKopfNovelleNachStammfassung`

namespace AustrianLawLean.StVG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Jahr der Stammfassung (§ 0, „StF: BGBl. Nr. 144/1969“). -/
def stammfassungJahr : Nat := 1969

/-- Titeldatum („vom 26. März 1969“). -/
def beschluss : Datum := ⟨1969, 3, 26⟩

/-- Jüngste im Kopf genannte Novelle („BGBl. I Nr. 91/2026“): Nummer und Jahr. -/
def juengsteNovelleBgbl : Nat × Nat := (91, 2026)

/-- § 0: die Daten des Kopfes; die jüngste Novelle liegt nach der Stammfassung. -/
theorem stvgKopfNovelleNachStammfassung :
    stammfassungJahr = 1969 ∧ beschluss = ⟨1969, 3, 26⟩ ∧ juengsteNovelleBgbl = (91, 2026) ∧ stammfassungJahr < juengsteNovelleBgbl.2 := by decide

end AustrianLawLean.StVG.Gesetzeskopf
