import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrNeutermin

/-!
# Oö. Grundverkehrsgesetz 1994: Ausgang der erneuten Versteigerung (§ 21 Abs 5 und 6)

Fassung: RIS, Gesetzesnummer 10000413, abgefragt am 26. Dezember 2026, § 21 (`LOO40018986`, ab 28. Juli 2018).

Zitate (wörtlich, RIS):
* **§ 21 Abs 5:** „Wenn im erneuten Versteigerungstermin keine Bieter (Abs. 1) auftreten oder keine gültigen Anbote abgegeben
  werden, hat das Exekutionsgericht den Beschluss über die Erteilung des Zuschlags an den Meistbietenden des ersten
  Versteigerungstermins für wirksam zu erklären, auszufertigen, zu verlautbaren und die Behörde hievon zu verständigen.“
* **§ 21 Abs 6:** „Wird die erneute Versteigerung erforderlich, weil der Meistbietende der ersten Versteigerung den Antrag
  gemäß § 20 Abs. 1 nicht fristgerecht gestellt hat oder eine Erklärung gemäß § 16 Abs. 1 Z 3 nicht fristgerecht
  vorgelegt hat, so sind die Bestimmungen der Exekutionsordnung über die Wiederversteigerung anzuwenden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz, Suchworte ‚Grundverkehr UND erneute Versteigerung UND Meistbietende‘): 0 Treffer.

## Geltungsbeginn

`none` vor dem 28. Juli 2018.

## Befunde

* **Ohne Bieter fällt der erste Zuschlag nicht weg (`ohne_bieter_erster_zuschlag`):** Treten im neuen Termin keine
  zugelassenen Bieter auf oder gibt es kein gültiges Anbot, wird der Zuschlag an die erste meistbietende Person wirksam,
  wenn diese ihren Antrag rechtzeitig gestellt hatte.

**Lesart:** Hatte die erste meistbietende Person die Frist des § 20 Abs 1 versäumt und kommt niemand zum neuen Termin,
sagt Abs 5 nach dem Wortlaut auch dann ‚für wirksam erklären‘; Abs 6 verweist für diesen Fall auf die Wiederversteigerung
der Exekutionsordnung. Das Modell sagt dann `offen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 21 Abs 5 nimmt den Fall nicht aus, dass die Behörde den Erwerb der ersten meistbietenden Person versagt hatte, während
  nach § 20 Abs 1 der Zuschlag erst bei Vorliegen der Eintragungsvoraussetzung nach § 16 Abs 1 wirksam wird. Das Modell
  fragt nicht nach einer Versagung und gibt die Anordnung des Abs 5 wieder.

## Nicht modelliert

* Die Wiederversteigerung nach der Exekutionsordnung und das geringste Gebot nach § 151 Abs 1 EO. Der Verweis in
  § 21 Abs 4 Oö. GVG zeigt auf eine frühere Nummerierung: § 151 EO regelt heute (`NOR40233739`) die Löschung bücherlicher Anmerkungen.
* Die freiwillige Feilbietung, auf die § 23 die §§ 19 bis 22 erstreckt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 21 Abs 5 und 6 Oö. GVG 1994 | `ohne_bieter_erster_zuschlag`

namespace AustrianLawLean.OoeGVG.Zwangsversteigerung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.GrundverkehrNeutermin

/-- Beginn der Fassung des § 21. -/
def paragraph21Ab : Datum := ⟨2018, 7, 28⟩

/-- § 21 Abs 5 und 6. `bieter`: ein zugelassener Bieter tritt auf; `gueltigesAnbot`: ein gültiges Anbot liegt vor;
    `ersterVersaeumt`: die erste meistbietende Person hat die Frist des § 20 Abs 1 versäumt. -/
def neutermin (stichtag : Datum) (bieter gueltigesAnbot ersterVersaeumt : Bool) : Option Neutermin :=
  if Datum.lt stichtag paragraph21Ab then none
  else if bieter && gueltigesAnbot then some .versteigerung
  else if ersterVersaeumt then some .offen
  else some .zuschlagErstenWirksam

/-- Ohne Bieter oder ohne gültiges Anbot wird der Zuschlag des ersten Termins wirksam, wenn die meistbietende Person ihren
Antrag rechtzeitig gestellt hat (Voraussetzung der Funktion). -/
theorem ohne_bieter_erster_zuschlag (stichtag : Datum) (b g : Bool) (ht : Datum.lt stichtag paragraph21Ab = false)
    (h : (b && g) = false) : neutermin stichtag b g false = some .zuschlagErstenWirksam := by
  unfold neutermin
  simp [ht, h]

example : neutermin ⟨2026, 6, 1⟩ false false false = some .zuschlagErstenWirksam :=
  ohne_bieter_erster_zuschlag _ _ _ (by decide) rfl
example : neutermin ⟨2026, 6, 1⟩ true false false = some .zuschlagErstenWirksam := by decide
example : neutermin ⟨2026, 6, 1⟩ true true true = some .versteigerung := by decide
example : neutermin ⟨2026, 6, 1⟩ false false true = some .offen := by decide
example : neutermin ⟨2018, 7, 27⟩ false false false = none := by decide

end AustrianLawLean.OoeGVG.Zwangsversteigerung
