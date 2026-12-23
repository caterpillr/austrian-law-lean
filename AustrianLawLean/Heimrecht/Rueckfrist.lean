import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Zurückberechnete Anzeigefristen im Heimrecht („spätestens … vor“, „mindestens … vorher“)

Gemeinsamer Baustein für `KtnHG/Aenderungen`, `TirHPG/Anzeige` und `WrWWPG/Anzeige`. Das Modul setzt selbst keine
Bestimmung um; die Fristen und ihre Wortlaute stehen dort.

Annahmen (Lesarten):
(1) Keines der drei Gesetze sagt, wie eine zurückberechnete Frist zählt oder ob ein freier Tag sie verschiebt. Gerechnet werden
    deshalb zwei Wege: rückwärts vom Tag der Maßnahme (bei Monaten mit Klemmregel am Monatsende) und vorwärts vom Tag der Anzeige
    (der Aufrufer gibt das Ergebnis als `vorwaerts`). Alle Anzeigen gehen an eine Verwaltungsbehörde (Landesregierung,
    Magistrat). Darum gilt rückwärts `Fristfunktion.rueckwaertsBehoerde` (`Grundlagen/Fristende`, Annahme 11): Fällt der
    rechnerische letzte Tag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist zwischen ihm und dem
    vorangehenden nicht freien Tag offen, ob die Anzeige noch rechtzeitig ist (ob § 33 Abs 2 AVG spiegelbildlich gilt, sagt
    der Text nicht). Die Antwort ist `ja`, wenn beide Wege und beide Enden die Anzeige tragen, `nein`, wenn keiner sie trägt,
    sonst `offen`.
(2) Verlangt das Gesetz eine schriftliche Anzeige, ist `anzeige` der Tag der schriftlichen; eine mündliche wird nicht eingegeben.
(3) `anzeige` ist der Tag, an dem die Anzeige bei der Behörde einlangt, nicht der Tag der Aufgabe zur Post. § 33 Abs 3 AVG
    (Postlauf wird in die Frist nicht eingerechnet) rechnet das Modell nicht; ob er auf diese zurückberechneten Fristen wirkt,
    sagen die drei Gesetze nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Heimrecht.Rueckfrist

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)

/-- Ist die Anzeige am Tag `anzeige` rechtzeitig? `rechnerisch`: der rückwärts gerechnete letzte Tag (Tageszahl); `vorwaerts`:
    das Ergebnis der Vorwärtsrechnung (Annahme 1). -/
def rechtzeitig (rechnerisch anzeige : Nat) (vorwaerts : Bool) : Wertung :=
  let e := Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) rechnerisch
  if vorwaerts && decide (anzeige ≤ e.frueh) then .ja
  else if !vorwaerts && decide (e.spaet < anzeige) then .nein
  else .offen

/-- **Ein Ja trägt in beiden Wegen:** Dann ist die Vorwärtsrechnung erfüllt und die Anzeige liegt am früheren Rückwärtsende oder davor. -/
theorem rechtzeitig_ja_beide (r a : Nat) (v : Bool) (h : rechtzeitig r a v = .ja) :
    v = true ∧ a ≤ (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) r).frueh := by
  unfold rechtzeitig at h
  dsimp only at h
  split at h
  · rename_i c
    simpa using c
  · split at h <;> cases h

/-- **Ein Nein trägt in keinem Weg:** Dann ist die Vorwärtsrechnung nicht erfüllt und die Anzeige liegt nach dem späteren Rückwärtsende. -/
theorem rechtzeitig_nein_keiner (r a : Nat) (v : Bool) (h : rechtzeitig r a v = .nein) :
    v = false ∧ (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) r).spaet < a := by
  unfold rechtzeitig at h
  dsimp only at h
  split at h
  · cases h
  · split at h
    · rename_i c
      simpa using c
    · cases h

example : rechtzeitig (⟨2026, 3, 2⟩ : Datum).toTag (⟨2026, 3, 2⟩ : Datum).toTag true = .ja ∧
    rechtzeitig (⟨2026, 3, 2⟩ : Datum).toTag (⟨2026, 3, 3⟩ : Datum).toTag false = .nein := by
  decide +kernel

end AustrianLawLean.Heimrecht.Rueckfrist
