import AustrianLawLean.Grundlagen.Datum

/-!
# Datum: ein Datum um Monate zurückrechnen

Dieses Modul enthält keine Gesetzeszitate. Es baut auf `Grundlagen/Datum` auf und steht in einer eigenen Datei, weil eine
Änderung an `Datum.lean` sehr viele Module neu bauen ließe. Benutzt von den zurückberechneten Fristen im Heimrecht, in der
ZPO und im UGB. Ob eine zurückgerechnete Frist so zählt, sagt jeweils das aufrufende Modul als Lesart.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.DatumZurueck

open AustrianLawLean.Grundlagen (Datum)

/-- Das Datum `n` Monate vor `d`; fehlt der Tag im Zielmonat, dessen letzter Tag. -/
def monateZurueck (d : Datum) (n : Nat) : Datum :=
  let gm := d.jahr * 12 + (d.monat - 1) - n
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (Datum.tageImMonat j m)⟩

/-- **Am Monatsende zurück:** Drei Monate vor dem 28. Februar 2027 ist der 28. November 2026, drei Monate vor dem 31. Mai 2027
    der 28. Februar 2027, ein Monat vor dem 31. März 2028 der 29. Februar 2028. -/
theorem monateZurueck_beispiele :
    monateZurueck ⟨2027, 2, 28⟩ 3 = ⟨2026, 11, 28⟩ ∧ monateZurueck ⟨2027, 5, 31⟩ 3 = ⟨2027, 2, 28⟩ ∧
      monateZurueck ⟨2028, 3, 31⟩ 1 = ⟨2028, 2, 29⟩ ∧ monateZurueck ⟨2027, 1, 15⟩ 1 = ⟨2026, 12, 15⟩ := by
  decide

end AustrianLawLean.Grundlagen.DatumZurueck
