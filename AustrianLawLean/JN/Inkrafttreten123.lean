import AustrianLawLean.Grundlagen.Datum

/-!
# Inkrafttreten und Übergangsbestimmungen des § 123 JN

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 123 (`NOR40283014`).

Zitate:
* **§ 123 JN:**
  * § 123 Abs 1: „Die §§ 49 und 59a in der Fassung des Bundesgesetzes BGBl. I Nr. 148/2020, treten mit 1. Jänner 2021 in Kraft und sind auf Klagen anzuwenden, die nach dem 31. Dezember 2020 eingebracht werden.“
  * § 123 Abs 2 Satz 1: „Für das Inkrafttreten der Zivilverfahrens-Novelle 2022 (ZVN 2022), BGBl. I Nr. 61/2022, gilt Folgendes:“
  * § 123 Abs 2 Z 1 Satz 1: „Die §§ 7, 8, 10, 15 bis 18 samt Überschrift, 92b samt Überschrift, 92c, 101a samt Überschrift, 109b und 118 in der Fassung der ZVN 2022 treten mit 1. Mai 2022 in Kraft.“
  * § 123 Abs 2 Z 1 Satz 2: „Die §§ 7, 8, 10, 15 bis 18 samt Überschrift sind auf nach dem 30. April 2022 zu bestellende fachkundige Laienrichter in Handelssachen anzuwenden.“
  * § 123 Abs 2 Z 1 Satz 3: „§§ 92b und 101a sind in dieser Fassung auf Klagen anzuwenden, die nach dem 30. April 2022 eingebracht werden.“
  * § 123 Abs 2 Z 2: „Die Verordnung der Bundesregierung vom 26. Juli 1933 über Änderungen der Gerichtsverfassung und des gerichtlichen Verfahrens (Achte Gerichtsentlastungsnovelle), BGBl. Nr. 346/1933, und die Verordnung der Minister der Justiz und des Handels vom 1. Juni 1897 über die Ernennung der fachmännischen Laienrichter aus dem Handelsstande und aus dem Kreise der Schiffahrtskundigen, RGBl. Nr. 129/1897, werden mit Ablauf des 30. April 2022 aufgehoben.“
  * § 123 Abs 2 Z 3 Satz 1: „Soweit in anderen Bundesgesetzen auf den Begriff „fachmännischer Laienrichter“ in der jeweiligen grammatikalischen Form Bezug genommen wird, tritt mit Wirkung vom 1. Mai 2022 an dessen Stelle der Begriff „fachkundiger Laienrichter“ in der jeweiligen grammatikalisch richtigen Form.“
  * § 123 Abs 2 Z 3 Satz 2: „Dies gilt nicht für die Verwendung dieses Begriffs in Schluss- und Übergangsbestimmungen sowie in In- und Außerkrafttretensbestimmungen.“
  * § 123 Abs 3 Satz 1: „§ 15 Abs. 4 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, tritt mit 1. September 2025 in Kraft.“
  * § 123 Abs 3 Satz 2: „§ 39 Abs. 3 sowie § 39a Abs. 2 und 3 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 123 Abs 4: „§ 121 samt Überschrift in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, tritt mit 1. August 2026 in Kraft.“
  * § 123 Abs 5 Satz 1: „§§ 92b, 92c, 92d und 104 Abs. 4 jeweils samt Überschriften in der Fassung der Anti-SLAPP-Richtlinie-Umsetzungsnovelle, BGBl. I, Nr. 110/2026, treten mit Ablauf des Tages der Kundmachung in Kraft.“
  * § 123 Abs 5 Satz 2: „§ 92b samt Überschrift ist in dieser Fassung auf Klagen anzuwenden, die nach dem Tag der Kundmachung eingebracht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** Das Informationsfreiheits-Anpassungsgesetz wurde am 24. Juli 2025 kundgemacht; der ‚folgende Tag‘ ist der 25. Juli 2025. Die übrigen Tage
stehen im Text.

## Rechtsprechung

Abfrage ‚JN §123‘ (Justiz): 0 Treffer. VwGH und VfGH: nicht abgefragt.

## Spannungen

Keine gefunden.

## Befunde

Die Tage der ZVN 2022 (Abs 2 Z 1) und des Abs 4 stehen in den Modulen, die die jeweiligen Paragraphen rechnen (`JN.Laienrichter`,
`JN.WahlgerichtsstandNetzUndReise` (auch Abs 5 Satz 2), `JN.RealUndGrundbuchsgericht`, `JN.BeglaubigungBezirksgericht`).

## Annahmen

‚Klagen, die nach dem … eingebracht werden‘ sind Klagen ab dem folgenden Tag.

## Nicht modelliert

* @nicht-modelliert 10001697/p123/abs5/satz1: Inkrafttreten der umnummerierten Bestimmungen ab 24. Dezember 2026 ohne Rücksicht auf den Tag der Klage; das Modell der JN rechnet die neuen Nummern.
* @nicht-modelliert 10001697/p123/abs2/satz1: Einleitungssatz; die Regeln stehen in Z 1 bis 3.
* @nicht-modelliert 10001697/p123/abs2/z2: Aufhebung zweier anderer Verordnungen mit Ablauf des 30. April 2022; die JN rechnet darüber nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 123 JN | `jn123_stichtag_2021`, `jn123_begriff_laienrichter`, `jn123_informationsfreiheit`

namespace AustrianLawLean.JN.Inkrafttreten123

open AustrianLawLean.Grundlagen (Datum)

/-- § 123 Abs 1: Sind §§ 49 und 59a in der Fassung BGBl. I Nr. 148/2020 auf diese Klage anzuwenden (Klagen nach dem 31. Dezember 2020)?
@key 10001697/p123/abs1 -/
def neufassung148_2020 (klageAm : Datum) : Bool := Datum.lt ⟨2020, 12, 31⟩ klageAm

/-- Die beiden Bezeichnungen des Laienrichters. -/
inductive Begriff where
  | fachmaennisch
  | fachkundig
  deriving DecidableEq, Repr

/-- § 123 Abs 2 Z 3: Welcher Begriff gilt, wenn ein anderes Bundesgesetz auf den fachmännischen Laienrichter Bezug nimmt? Ab 1. Mai 2022 der
neue, außer die Verwendung steht in einer Schluss-, Übergangs- oder In- und Außerkrafttretensbestimmung.
@key 10001697/p123/abs2/z3/satz1
@key 10001697/p123/abs2/z3/satz2 -/
def laienrichterBegriff (am : Datum) (inSchlussUebergangsOderKraftBestimmung : Bool) : Begriff :=
  if Datum.lt am ⟨2022, 5, 1⟩ || inSchlussUebergangsOderKraftBestimmung then .fachmaennisch else .fachkundig

/-- Kundmachung des BGBl. I Nr. 50/2025. -/
def kundmachung2025 : Datum := ⟨2025, 7, 24⟩

/-- § 123 Abs 3 Satz 2: Gelten § 39 Abs 3 und § 39a Abs 2 und 3 in der Fassung 2025 (ab dem Tag nach der Kundmachung)?
@key 10001697/p123/abs3/satz2 -/
def neufassungPar39 (am : Datum) : Bool := Datum.le (Datum.folgetag kundmachung2025) am

/-- Die Klage vom 31. Dezember 2020 fällt nicht darunter, die vom 1. Jänner 2021 schon. -/
theorem jn123_stichtag_2021 :
    neufassung148_2020 ⟨2020, 12, 31⟩ = false ∧ neufassung148_2020 ⟨2021, 1, 1⟩ = true := by decide

/-- Am 30. April 2022 noch der alte Begriff, ab dem 1. Mai der neue, außer in Schluss- und Übergangsbestimmungen. -/
theorem jn123_begriff_laienrichter :
    laienrichterBegriff ⟨2022, 4, 30⟩ false = .fachmaennisch ∧ laienrichterBegriff ⟨2022, 5, 1⟩ false = .fachkundig ∧
      laienrichterBegriff ⟨2026, 1, 1⟩ true = .fachmaennisch := by decide

/-- Kundgemacht am 24. Juli 2025: in Kraft ab dem 25. Juli 2025. -/
theorem jn123_informationsfreiheit :
    neufassungPar39 ⟨2025, 7, 24⟩ = false ∧ neufassungPar39 ⟨2025, 7, 25⟩ = true := by decide

end AustrianLawLean.JN.Inkrafttreten123
