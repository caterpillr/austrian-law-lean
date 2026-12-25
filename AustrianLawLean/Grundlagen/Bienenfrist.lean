import AustrianLawLean.Grundlagen.Fristende

/-!
# Fristen der Bienenzuchtgesetze: Vorlauf und Höchstfrist

Gemeinsame Rechnungen für die Fristen der Bienengesetze der Länder (Anzeige vor der Zuwanderung, Untersagung binnen weniger
Tage, Räumung binnen eines Jahres). Die Gesetze sagen nicht, ob ein Fristende auf einem freien Tag rückt; darum führt jede
Rechnung beide Lesarten und antwortet dazwischen `offen`.

**Annahmen (Lesarten):** (1) Eine Höchstfrist (`bisW`) zählt kalendarisch; bis zum rechnerischen Ende `ja`, nach dem nach § 33
Abs 2 AVG verschobenen Ende `nein`, dazwischen `offen`. (2) Ein Vorlauf von `n` Tagen (`vorlaufW`) ist gewahrt, wenn zwischen
Meldung und Ankunft wenigstens `n` Tage liegen; fällt der so berechnete letzte Tag auf einen freien Tag, ist eine Meldung nach
dem vorangehenden Werktag `offen`. Gerechnet wird ab dem Jahr 2000; früher ist das Ergebnis `none`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Bienenfrist

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Beide Tage sind Kalendertage ab 2000. -/
def rechenbar (a b : Datum) : Bool :=
  a.gueltig && b.gueltig && decide (2000 ≤ a.jahr) && decide (2000 ≤ b.jahr)

/-- Ist eine Handlung am Tag `tag` bis zum Ende `ende` rechtzeitig? -/
def bisW (ende tag : Datum) : Option Wertung :=
  if rechenbar ende tag then some (rechtzeitigMitOderOhneVerschiebung ende tag) else none

/-- Ist die Meldung am Tag `meldung` wenigstens `n` Tage vor der Ankunft am Tag `ankunft` erfolgt? -/
def vorlaufW (n : Nat) (meldung ankunft : Datum) : Option Wertung :=
  if rechenbar meldung ankunft then
    some (if ankunft.toTag < meldung.toTag + n then .nein
      else (Fristfunktion.rueckwaertsBehoerde.ende argKalender (ankunft.toTag - n)).rechtzeitig meldung.toTag)
  else none

/-- Ein Vorlauf von 8 Tagen auf beiden Seiten: Meldung am Montag, 3. Mai 2027, Ankunft am Dienstag, 11. Mai 2027, genügt; Ankunft
am 10. Mai nicht. Ist der letzte Tag ein Sonntag (9. Mai 2027, Ankunft am 17. Mai), ist eine Meldung bis Freitag, 7. Mai,
sicher rechtzeitig und eine am Sonntag `offen`. -/
theorem bienenfrist_vorlauf_grenzen :
    vorlaufW 8 ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .ja ∧ vorlaufW 8 ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .nein ∧
    vorlaufW 8 ⟨2027, 5, 7⟩ ⟨2027, 5, 17⟩ = some .ja ∧ vorlaufW 8 ⟨2027, 5, 9⟩ ⟨2027, 5, 17⟩ = some .offen ∧
    vorlaufW 8 ⟨1999, 5, 3⟩ ⟨1999, 5, 11⟩ = none := by decide +kernel

end AustrianLawLean.Grundlagen.Bienenfrist
