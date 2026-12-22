import AustrianLawLean.Grundlagen.Fristende

/-!
# Zurückberechnete Anzeigefristen im Heimrecht („spätestens … vor“, „mindestens … vorher“)

Gemeinsamer Baustein für `KtnHG/Aenderungen`, `TirHPG/Anzeige` und `WrWWPG/Anzeige`. Das Modul setzt selbst keine
Bestimmung um; die Fristen und ihre Wortlaute stehen dort.

Annahmen (Lesarten):
(1) Keines der drei Gesetze sagt, wie eine zurückberechnete Frist zählt oder ob ein freier Tag sie verschiebt. Gerechnet werden
    deshalb zwei Wege: rückwärts vom Tag der Maßnahme (bei Monaten mit Klemmregel am Monatsende; freie Tage nach
    `Fristfunktion.rueckwaerts`: rechnerischer Tag oder vorangehender Werktag) und vorwärts vom Tag der Anzeige (der Aufrufer
    gibt das Ergebnis als `vorwaerts`). Die Antwort ist `ja`, wenn beide Wege und beide Enden die Anzeige tragen, `nein`, wenn
    keiner sie trägt, sonst `offen`. Der Samstag zählt rückwärts als Werktag (`Grundlagen/Fristende`, Annahme 8): Ein Ende am
    Samstag bleibt dort, anders als bei den vorwärts laufenden Fristen nach § 33 Abs 2 AVG.
(2) Verlangt das Gesetz eine schriftliche Anzeige, ist `anzeige` der Tag der schriftlichen; eine mündliche wird nicht eingegeben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Heimrecht.Rueckfrist

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)

/-- Das Datum `n` Monate vor `d`; fehlt der Tag im Zielmonat, dessen letzter Tag (Annahme 1). -/
def monateZurueck (d : Datum) (n : Nat) : Datum :=
  let gm := d.jahr * 12 + (d.monat - 1) - n
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (Datum.tageImMonat j m)⟩

/-- Ist die Anzeige am Tag `anzeige` rechtzeitig? `rechnerisch`: der rückwärts gerechnete letzte Tag (Tageszahl); `vorwaerts`:
    das Ergebnis der Vorwärtsrechnung (Annahme 1). -/
def rechtzeitig (rechnerisch anzeige : Nat) (vorwaerts : Bool) : Wertung :=
  let e := Fristfunktion.rueckwaerts.ende (argKalender .offen) rechnerisch
  if vorwaerts && decide (anzeige ≤ e.frueh) then .ja
  else if !vorwaerts && decide (e.spaet < anzeige) then .nein
  else .offen

/-- **Ein Ja trägt in beiden Wegen:** Dann ist die Vorwärtsrechnung erfüllt und die Anzeige liegt am früheren Rückwärtsende oder davor. -/
theorem rechtzeitig_ja_beide (r a : Nat) (v : Bool) (h : rechtzeitig r a v = .ja) :
    v = true ∧ a ≤ (Fristfunktion.rueckwaerts.ende (argKalender .offen) r).frueh := by
  unfold rechtzeitig at h
  dsimp only at h
  split at h
  · rename_i c
    simpa using c
  · split at h <;> cases h

/-- **Ein Nein trägt in keinem Weg:** Dann ist die Vorwärtsrechnung nicht erfüllt und die Anzeige liegt nach dem späteren Rückwärtsende. -/
theorem rechtzeitig_nein_keiner (r a : Nat) (v : Bool) (h : rechtzeitig r a v = .nein) :
    v = false ∧ (Fristfunktion.rueckwaerts.ende (argKalender .offen) r).spaet < a := by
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

/-- **Am Monatsende zurück:** Drei Monate vor dem 28. Februar 2027 ist der 28. November 2026, drei Monate vor dem 31. Mai 2027
    der 28. Februar 2027. -/
theorem monateZurueck_beispiele :
    monateZurueck ⟨2027, 2, 28⟩ 3 = ⟨2026, 11, 28⟩ ∧ monateZurueck ⟨2027, 5, 31⟩ 3 = ⟨2027, 2, 28⟩ := by
  decide

end AustrianLawLean.Heimrecht.Rueckfrist
