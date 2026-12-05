import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.AVG.Fristen

/-!
# Hilfsmodul: Kalendertage und Monatsfristen für Wehrdienst, Zivildienst und Arbeitsplatzsicherung

Dieses Modul enthält keine Gesetzeszitate. Es verbindet zwei vorhandene Bausteine: das Datum aus
`Grundlagen.Lebensalter` (für Lebensalter, §§ 902, 903 ABGB) und die Tageszählung samt Monatsfrist
aus `AVG.Fristen` (§ 32 Abs 2 AVG), damit AP 69 nichts doppelt modelliert. Wer einen Dienst „zwei
Monate“ oder „ein Jahr“ nennt, rechnet hier wie bei einer Frist nach Monaten: Ende am Tag mit derselben
Zahl, sonst am letzten Tag des Monats.

## Nicht modelliert

* Sonn- und Feiertage, die ein Fristende verschieben (§ 33 Abs 2 AVG), Uhrzeiten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WG.Zeit

open Grundlagen

/-- Tageszahl (ab 1. Jänner 2000) eines Datums, über `AVG.Fristen.Datum.toTag`. -/
def tagNr (d : Datum) : Nat := AVG.Fristen.Datum.toTag ⟨d.jahr, d.monat, d.tag⟩

/-- Das Datum `n` Monate später (Monatsfrist, § 32 Abs 2 AVG): derselbe Tag, sonst der letzte Tag des
    Monats. -/
def plusMonate (d : Datum) (n : Nat) : Datum :=
  let r := AVG.Fristen.plusMonate ⟨d.jahr, d.monat, d.tag⟩ n
  ⟨r.jahr, r.monat, r.tag⟩

/-- Der Vortag eines Datums. -/
def vortag (d : Datum) : Datum :=
  if 1 < d.tag then ⟨d.jahr, d.monat, d.tag - 1⟩
  else if 1 < d.monat then ⟨d.jahr, d.monat - 1, Datum.tageImMonat d.jahr (d.monat - 1)⟩
  else ⟨d.jahr - 1, 12, 31⟩

example : tagNr ⟨2027, 3, 1⟩ = tagNr ⟨2027, 2, 28⟩ + 1 := by decide
example : plusMonate ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 28⟩ := by decide
example : vortag ⟨2027, 3, 1⟩ = ⟨2027, 2, 28⟩ ∧ vortag ⟨2027, 1, 1⟩ = ⟨2026, 12, 31⟩ := by decide

end AustrianLawLean.WG.Zeit
