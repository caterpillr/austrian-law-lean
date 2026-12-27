import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrNeutermin

/-!
# NÖ Grundverkehrsgesetz 2007: Ausgang der erneuten Versteigerung (§ 30 Abs 5, § 31 Abs 6 und 7)

Fassung: RIS, Gesetzesnummer 20001061, abgefragt am 26. Dezember 2026. Dokumentnummern: § 30 (`LNO40041054`, ab 7. Mai
2019), § 31 (`LNO40012361`, ab 1. Jänner 2015).

Zitate (wörtlich, RIS):
* **§ 30 Abs 5:** „Wird eine erneute Versteigerung (§ 31) erforderlich, weil der oder die Meistbietende der ersten
  Versteigerung die Anträge nach Abs. 1 nicht fristgerecht gestellt hat, sind die Bestimmungen der Exekutionsordnung über
  die Wiederversteigerung anzuwenden.“
* **§ 31 Abs 6:** „Treten innerhalb der Frist von vier Wochen (Abs. 2) bei der Behörde keine Person um eine Zulassung auf,
  hat die Behörde das Exekutionsgericht unverzüglich zu verständigen“
* **§ 31 Abs 7:** „Im Fall des Abs. 6 oder wenn im erneuten Versteigerungsverfahren kein Bieter oder keine Bieterin
  (Abs. 1) auftritt oder keine gültigen Angebote abgegeben werden, hat das Exekutionsgericht den Beschluss über die
  Erteilung des Zuschlages an den Meistbietenden oder die Meistbietende des ersten Versteigerungstermins für wirksam zu
  erklären, auszufertigen, zu verlautbaren und die Behörde hievon zu verständigen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz, Suchworte ‚Grundverkehr UND erneute Versteigerung UND Meistbietende‘): 0 Treffer.

## Geltungsbeginn

`none` vor dem 7. Mai 2019.

## Befunde

* **Ohne Antrag auf Zulassung wird der erste Zuschlag wirksam (`ohne_zulassungsantrag_erster_zuschlag`):** Fragt in vier
  Wochen niemand um Zulassung an, ist nach Abs 6 und 7 der Zuschlag des ersten Termins wirksam zu erklären, ohne
  besonderen Antrag der meistbietenden Person. Vorausgesetzt ist, dass diese ihren Antrag nach § 30 Abs 1 rechtzeitig
  gestellt hatte.

**Lesart:** Hatte die erste meistbietende Person die Frist des § 30 Abs 1 versäumt und kommt niemand, sagt das Modell
`offen` (Abs 7 gegen § 30 Abs 5).

## Nicht modelliert

* Die Wiederversteigerung nach der Exekutionsordnung und das geringste Gebot.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 31 NÖ GVG 2007 | `ohne_zulassungsantrag_erster_zuschlag`

namespace AustrianLawLean.NoeGVG.Zwangsversteigerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.GrundverkehrNeutermin

/-- Beginn der Fassung des § 30. -/
def paragraph30Ab : Datum := ⟨2019, 5, 7⟩

/-- § 30 Abs 5 und § 31 Abs 6 und 7. `zulassungsantrag`: in vier Wochen hat sich jemand um eine Zulassung bemüht;
    `bieter`, `gueltigesAnbot`: ein Bieter tritt auf, ein gültiges Anbot liegt vor; `ersterVersaeumt`: die erste
    meistbietende Person hat die Frist nach § 30 Abs 1 versäumt. -/
def neutermin (stichtag : Datum) (zulassungsantrag bieter gueltigesAnbot ersterVersaeumt : Bool) : Option Neutermin :=
  if Datum.lt stichtag paragraph30Ab then none
  else if zulassungsantrag && bieter && gueltigesAnbot then some .versteigerung
  else if ersterVersaeumt then some .offen
  else some .zuschlagErstenWirksam

/-- Ohne Zulassungsantrag wird der erste Zuschlag wirksam, wenn die erste meistbietende Person ihren Antrag rechtzeitig gestellt
    hatte. -/
theorem ohne_zulassungsantrag_erster_zuschlag (stichtag : Datum) (b g : Bool) (ht : Datum.lt stichtag paragraph30Ab = false) :
    neutermin stichtag false b g false = some .zuschlagErstenWirksam := by
  unfold neutermin
  simp [ht]

example : neutermin ⟨2026, 6, 1⟩ false false false false = some .zuschlagErstenWirksam :=
  ohne_zulassungsantrag_erster_zuschlag _ _ _ (by decide)
example : neutermin ⟨2026, 6, 1⟩ true false false false = some .zuschlagErstenWirksam := by decide
example : neutermin ⟨2026, 6, 1⟩ true true true true = some .versteigerung := by decide
example : neutermin ⟨2026, 6, 1⟩ true true false true = some .offen := by decide
example : neutermin ⟨2019, 5, 6⟩ true true true false = none := by decide

end AustrianLawLean.NoeGVG.Zwangsversteigerung
