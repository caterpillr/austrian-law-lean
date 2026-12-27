import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrNeutermin

/-!
# K-GVG 2002: Ausgang der erneuten Versteigerung (§ 25 Abs 6 bis 8)

Fassung: RIS, Gesetzesnummer 20000167, abgefragt am 26. Dezember 2026, § 25 (`LKT40016624`, ab 19. März 2022).

Zitate (wörtlich, RIS):
* **§ 25 Abs 6:** „Treten innerhalb der Frist von vier Wochen (Abs. 2) bei der Behörde keine Bewerber um eine Genehmigung
  auf, so hat die Behörde das Exekutionsgericht unverzüglich zu verständigen; dies gilt in gleicher Weise für Anträge auf
  Ausstellung einer Negativbestätigung. Das Exekutionsgericht hat sodann den neuen Versteigerungstermin anzuberaumen.“
* **§ 25 Abs 7:** „Im Falle des Abs. 6 oder wenn im erneuten Versteigerungstermin keine Bieter (Abs. 1) auftreten oder
  keine gültigen Angebote abgegeben werden, hat das Exekutionsgericht den Beschluss über die Erteilung des Zuschlages an
  den Meistbietenden des ersten Versteigerungstermins für wirksam zu erklären, auszufertigen, zu verlautbaren und die
  Behörde hievon zu verständigen.“
* **§ 25 Abs 8:** „Wird die erneute Versteigerung erforderlich, weil der Meistbietende der ersten Versteigerung die Anträge
  nach § 24 Abs. 1 nicht fristgerecht gestellt hat, so sind die Bestimmungen der Exekutionsordnung über die
  Wiederversteigerung anzuwenden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz, Suchworte ‚Grundverkehr UND erneute Versteigerung UND Meistbietende‘): 0 Treffer.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 25 Abs 6 Satz 2 sagt für den Fall ohne Bewerber, das Gericht habe den neuen Versteigerungstermin ‚anzuberaumen‘,
  obwohl er nach Abs 2 schon bekannt gemacht ist und Abs 7 für denselben Fall den ersten Zuschlag wirksam erklärt. Das
  Burgenland ordnet an derselben Stelle an, den Termin ‚abzuberaumen‘ (§ 22 Abs 5 Bgld. GVG). Zum Termin sagt das Modell nichts;
  für den Zuschlag folgt es Abs 7.

## Geltungsbeginn

`none` vor dem 19. März 2022.

## Befunde

* **Ohne Bewerber wird der erste Zuschlag wirksam (`ohne_bewerber_erster_zuschlag`):** Abs 7 nennt den Fall des Abs 6
  ausdrücklich. Vorausgesetzt ist, dass die erste meistbietende Person ihren Antrag rechtzeitig gestellt hatte.

**Lesart:** Hatte die erste meistbietende Person die Frist des § 24 Abs 1 versäumt und kommt niemand, sagt das Modell
`offen` (Abs 7 gegen Abs 8).

## Nicht modelliert

* Die Wiederversteigerung nach der Exekutionsordnung; das geringste Gebot steht in `KGVG.Verfahren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 25 Abs 6 bis 8 K-GVG | `ohne_bewerber_erster_zuschlag`

namespace AustrianLawLean.KGVG.Zwangsversteigerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.GrundverkehrNeutermin

/-- Beginn der Fassung des § 25. -/
def paragraph25Ab : Datum := ⟨2022, 3, 19⟩

/-- § 25 Abs 7 und 8. `bewerber`: in vier Wochen gab es einen Antrag auf Genehmigung oder Negativbestätigung;
    `bieter`, `gueltigesAnbot`: ein Bieter tritt auf, ein gültiges Anbot liegt vor; `ersterVersaeumt`: die erste
    meistbietende Person hat die Frist nach § 24 Abs 1 versäumt. -/
def neutermin (stichtag : Datum) (bewerber bieter gueltigesAnbot ersterVersaeumt : Bool) : Option Neutermin :=
  if Datum.lt stichtag paragraph25Ab then none
  else if bewerber && bieter && gueltigesAnbot then some .versteigerung
  else if ersterVersaeumt then some .offen
  else some .zuschlagErstenWirksam

/-- Ohne Bewerber wird der erste Zuschlag wirksam, wenn die erste meistbietende Person ihren Antrag rechtzeitig gestellt
    hatte. -/
theorem ohne_bewerber_erster_zuschlag (stichtag : Datum) (b g : Bool) (ht : Datum.lt stichtag paragraph25Ab = false) :
    neutermin stichtag false b g false = some .zuschlagErstenWirksam := by
  unfold neutermin
  simp [ht]

example : neutermin ⟨2026, 6, 1⟩ false false false false = some .zuschlagErstenWirksam :=
  ohne_bewerber_erster_zuschlag _ _ _ (by decide)
example : neutermin ⟨2026, 6, 1⟩ true false false false = some .zuschlagErstenWirksam := by decide
example : neutermin ⟨2026, 6, 1⟩ true true true false = some .versteigerung := by decide
example : neutermin ⟨2026, 6, 1⟩ false false false true = some .offen := by decide
example : neutermin ⟨2022, 3, 18⟩ true true true false = none := by decide

end AustrianLawLean.KGVG.Zwangsversteigerung
