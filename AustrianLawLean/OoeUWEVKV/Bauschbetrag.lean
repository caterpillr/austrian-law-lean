import AustrianLawLean.Grundlagen.Datum

/-!
# Oberösterreichische Verordnung über den Ersatz der Kosten der Unionsbürger-Wählerevidenz (Bauschbetrag)

Fassung: RIS, in Kraft am 31. Dezember 2026 (Gesetzesnummer 20000170). Dokumentnummer (`LOO40002588`) für § 1, seit 16. Februar 2002,
ohne frühere Fassung im RIS; § 2 (Inkrafttreten mit Ablauf des Tages der Kundmachung im Landesgesetzblatt) ist ohne Dokumentnummer zitiert. Der Text enthält keinen
Anpassungsmechanismus: Der Betrag gilt, bis die Verordnung geändert wird. Ob eine spätere Änderung im Landesgesetzblatt steht,
ist nicht nachgelesen; die Gültigkeit ist deshalb nur für den Stand des RIS am 31. Dezember 2026 belegt.

§ 1: Den Gemeinden werden die Kosten der Führung der Unionsbürger-Wählerevidenz zur Hälfte in Form eines Bauschbetrags ersetzt.
Der Bauschbetrag beträgt 2,18 Euro für jede zum Ende des Jahres in der Unionsbürger-Wählerevidenz erfasste Person.
Modelliert wird der Betrag, nicht der Kostenersatz: Die tatsächlichen Kosten der Gemeinde sind nicht Eingabe, deshalb rechnet das
Modell weder, dass der Betrag der Hälfte der Kosten entspricht, noch dass die Kosten gedeckt sind.

## Geltungsbeginn

Die Verordnung tritt nach § 2 mit Ablauf des Tages ihrer Kundmachung im Landesgesetzblatt in Kraft. Die RIS-Liste führt § 1 seit
16. Februar 2002 ohne frühere Fassung; das Kundmachungsdatum ist im gelesenen Text nicht angegeben. Der Betrag gilt also in der Fassung am
31. Dezember 2026 (Funktion `bauschbetragZum`, `none` für 2001 und früher); eine frühere Verordnung mit anderem Betrag ist nicht gelesen, das Modell rechnet nur mit diesem Betrag.

Nicht modelliert: § 2 (Inkrafttreten, eine Verlautbarung); die gesetzliche Grundlage der Verordnung nennt der Text im RIS nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeUWEVKV

open AustrianLawLean.Grundlagen


/-- § 1: der Bauschbetrag je erfasster Person am Jahresende, 2,18 Euro, in ganzen Cent. -/
def betragJePersonCent : Nat := 218

/-- § 1 Satz 1: Der Bauschbetrag einer Gemeinde mit `personen` in der Unionsbürger-Wählerevidenz am Jahresende, in Cent. Die Zahl
    der Personen ist eine Eingabe (zum Stichtag 31. Dezember), kein Festwert. -/
def bauschbetragCent (personen : Nat) : Nat :=
  betragJePersonCent * personen

/-- Der Bauschbetrag zum Stichtag `stichtag` (Eingabe; nach § 1 ist das der Jahresende-Tag, also 31. Dezember). Die RIS-Liste führt
    § 1 seit dem 16. Februar 2002: davor gibt es diese Fassung nicht (`none`); andere Fassungen sind nicht gelesen. -/
def bauschbetragZum (stichtag : Datum) (personen : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 2, 16⟩ then none else some (bauschbetragCent personen)

/-- Vor dem 16. Februar 2002 gilt diese Fassung nicht: kein Bauschbetrag (`none`, nicht 0). -/
theorem bauschbetrag_vor_fassung_none : bauschbetragZum ⟨2001, 12, 31⟩ 1 = none := by decide +kernel

/-- Zum Jahresende 2026 mit einer erfassten Person: 218 Cent. -/
theorem bauschbetrag_2026_eins : bauschbetragZum ⟨2026, 12, 31⟩ 1 = some 218 := by decide +kernel

/-- Ohne erfasste Person gibt es keinen Bauschbetrag. -/
theorem bauschbetrag_null : bauschbetragCent 0 = 0 := rfl

/-- Eine erfasste Person: 2,18 Euro, also 218 Cent. -/
theorem bauschbetrag_eins : bauschbetragCent 1 = 218 := rfl

/-- Jede weitere Person erhöht den Bauschbetrag um genau 218 Cent (Satz für beliebige Zahlen, nicht nur Beispiele). -/
theorem bauschbetrag_schritt (n : Nat) : bauschbetragCent (n + 1) = bauschbetragCent n + 218 := by
  unfold bauschbetragCent betragJePersonCent
  rw [Nat.mul_succ]

/-- Der Bauschbetrag wächst nicht mit weniger Personen (für beliebige Zahlen). -/
theorem bauschbetrag_monoton (a b : Nat) (h : a ≤ b) : bauschbetragCent a ≤ bauschbetragCent b := by
  unfold bauschbetragCent
  exact Nat.mul_le_mul_left betragJePersonCent h

/-- Beispiel: 1 000 Personen ergeben 2 180 Euro. -/
theorem bauschbetrag_tausend : bauschbetragCent 1000 = 218000 := rfl

end AustrianLawLean.OoeUWEVKV
