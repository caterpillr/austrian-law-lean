import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrNeutermin
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bgld. Grundverkehrsgesetz 2007: Ausgang der erneuten Versteigerung (§ 22 Abs 5 bis 7)

Fassung: RIS, Gesetzesnummer 20000615, abgefragt am 26. Dezember 2026, § 22 (`LBG40007715`, ab 6. April 2007).

Zitate (wörtlich, RIS):
* **§ 22 Abs 5:** „Werden innerhalb von vier Wochen (Abs. 4) keine Anträge auf Genehmigung oder Entscheidung gemäß § 5
  Abs. 2, § 10 Abs. 2 oder § 12 Abs. 2 eingebracht oder keine Erklärung gemäß § 9 abgegeben, so hat die
  Grundverkehrsbehörde dies dem Exekutionsgericht unverzüglich mitzuteilen. Das Gericht hat sodann den neuen
  Versteigerungstermin abzuberaumen.“
* **§ 22 Abs 6:** „Im Falle des Abs. 5 oder wenn im erneuten Versteigerungstermin keine Bieter auftreten oder keine gültigen
  Anbote abgegeben werden, hat das Exekutionsgericht den Beschluss über die Erteilung des Zuschlags an die Meistbietende
  oder den Meistbietenden des ersten Versteigerungstermins über deren oder dessen Antrag für wirksam zu erklären,
  auszufertigen, zu verlautbaren und die Grundverkehrsbehörde hievon zu verständigen.“
* **§ 22 Abs 7:** „Wird die erneute Versteigerung erforderlich, weil die Meistbietende oder der Meistbietende der ersten
  Versteigerung den Antrag oder die Erklärung gemäß § 21 Abs. 1 nicht fristgerecht gestellt oder abgegeben hat, so sind
  die Bestimmungen der Exekutionsordnung über die Wiederversteigerung anzuwenden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz, Suchworte ‚Grundverkehr UND erneute Versteigerung UND Meistbietende‘): 0 Treffer.

## Geltungsbeginn

`none` vor dem 6. April 2007.

## Befunde

* **Unter den vier verglichenen Ländern braucht der erste Zuschlag nur im Burgenland einen Antrag (`ohne_bieter_nur_auf_antrag`):** Kommt niemand, wird der
  Zuschlag an die erste meistbietende Person im Modell nur auf deren Antrag wirksam (Abs 6; vorausgesetzt ist ihr
  rechtzeitiger Antrag nach § 21 Abs 1); Oberösterreich,
  Niederösterreich und Kärnten nennen keinen Antrag.
* **Ohne Antrag in vier Wochen fällt der neue Termin weg (`ohne_antrag_termin_abberaumt`).**

**Lesart:** Hatte die erste meistbietende Person die Frist des § 21 Abs 1 versäumt und kommt niemand, sagt das Modell
`offen` (Abs 6 gegen Abs 7).

## Nicht modelliert

* Die Wiederversteigerung nach der Exekutionsordnung und das geringste Gebot nach § 151 Abs 1 EO. Der Verweis in
  § 22 Abs 3 Bgld. GVG zeigt auf eine frühere Nummerierung: § 151 EO regelt heute (`NOR40233739`) die Löschung bücherlicher Anmerkungen.
* Die freiwillige Feilbietung, auf die § 24 die §§ 20 bis 23 erstreckt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 Abs 5 bis 7 Bgld. GVG 2007 | `ohne_bieter_nur_auf_antrag`

namespace AustrianLawLean.BglGVG.Zwangsversteigerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.GrundverkehrNeutermin
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung des § 22. -/
def paragraph22Ab : Datum := ⟨2007, 4, 6⟩

/-- § 22 Abs 5: Ist der neue Versteigerungstermin abzuberaumen, weil in vier Wochen nichts eingebracht wurde?
    `eingebracht`: mindestens ein Antrag oder eine Erklärung; `ersterVersaeumt` wie bei `neutermin`: Dann gilt die
    Exekutionsordnung über die Wiederversteigerung (Abs 7), und das Modell sagt `offen`. -/
def terminAbzuberaumen (stichtag : Datum) (eingebracht ersterVersaeumt : Bool) : Option Wertung :=
  if Datum.lt stichtag paragraph22Ab then none
  else some (if eingebracht then .nein else if ersterVersaeumt then .offen else .ja)

/-- § 22 Abs 6 und 7. `eingebracht`: es gab fristgerecht Anträge oder Erklärungen; `bieter`, `gueltigesAnbot`: ein
    Bieter tritt auf, ein gültiges Anbot liegt vor; `ersterVersaeumt`: die erste meistbietende Person hat die Frist
    nach § 21 Abs 1 versäumt. -/
def neutermin (stichtag : Datum) (eingebracht bieter gueltigesAnbot ersterVersaeumt : Bool) : Option Neutermin :=
  if Datum.lt stichtag paragraph22Ab then none
  else if eingebracht && bieter && gueltigesAnbot then some .versteigerung
  else if ersterVersaeumt then some .offen
  else some .zuschlagErstenNurAufAntrag

/-- Kommt niemand zum neuen Termin, wird der erste Zuschlag nur auf Antrag wirksam (vorausgesetzt ist der rechtzeitige Antrag
auf Genehmigung nach § 21 Abs 1, dessen Versäumen `ersterVersaeumt` meldet). -/
theorem ohne_bieter_nur_auf_antrag (stichtag : Datum) (e g : Bool) (ht : Datum.lt stichtag paragraph22Ab = false) :
    neutermin stichtag e false g false = some .zuschlagErstenNurAufAntrag := by
  unfold neutermin
  simp [ht]

/-- Ohne Antrag und Erklärung in den vier Wochen ist der Termin abzuberaumen. -/
theorem ohne_antrag_termin_abberaumt (stichtag : Datum) (ht : Datum.lt stichtag paragraph22Ab = false) :
    terminAbzuberaumen stichtag false false = some .ja := by
  unfold terminAbzuberaumen
  simp [ht]

example : terminAbzuberaumen ⟨2026, 6, 1⟩ false false = some .ja := ohne_antrag_termin_abberaumt _ (by decide)
example : terminAbzuberaumen ⟨2026, 6, 1⟩ false true = some .offen := by decide
example : terminAbzuberaumen ⟨2026, 6, 1⟩ true false = some .nein := by decide
example : terminAbzuberaumen ⟨2007, 4, 5⟩ false false = none := by decide
example : neutermin ⟨2026, 6, 1⟩ true false false false = some .zuschlagErstenNurAufAntrag :=
  ohne_bieter_nur_auf_antrag _ _ _ (by decide)
example : neutermin ⟨2026, 6, 1⟩ false true true false = some .zuschlagErstenNurAufAntrag := by decide
example : neutermin ⟨2026, 6, 1⟩ true true true true = some .versteigerung := by decide
example : neutermin ⟨2026, 6, 1⟩ false false false true = some .offen := by decide
example : neutermin ⟨2007, 4, 5⟩ true true true false = none := by decide

end AustrianLawLean.BglGVG.Zwangsversteigerung
