import AustrianLawLean.BgldJagdG.Wildschaden
import AustrianLawLean.StmkJagdG.Wildschaden
import AustrianLawLean.TirJagdG.Wildschaden
import AustrianLawLean.VbgJagdG.Wildschaden

/-!
# Fall: Derselbe Verbiss am Acker, vier Länder

Ein erfundener Sachverhalt: Am Montag, 1. Juni 2026, bemerkt eine Landwirtin, dass Rehwild ihr Feld im Jagdgebiet geschädigt
hat (Schaden 2 000 Euro, keine Vereinbarung, nichts vereitelt, das Wild hat eine Jagdzeit). Sie rührt sich erst nach sechs
Wochen, am 13. Juli 2026, und dann schriftlich mit Nachweis und allen Angaben. Eine Verhinderung lag nicht vor.

In allen vier Ländern ist der Schaden dem Grunde nach zu ersetzen. Die Meldung am 13. Juli ist in Burgenland (zwei Wochen) und
in der Steiermark (zwei Wochen) zu spät, in Vorarlberg (drei Monate) rechtzeitig; die Tiroler §§ 54 bis 56 nennen keine
Meldefrist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall Wildschaden in vier Ländern (§ 112 Bgld. JagdG, § 71 StJG, §§ 54, 55 TJG 2004, §§ 59, 60 Vbg. JagdG) | `haftung_in_allen_vier`, `nach_sechs_wochen`

namespace AustrianLawLean.Faelle.WildschadenVerbiss

open AustrianLawLean.Grundlagen (Datum)

/-- Kenntnis und Schadenstag. -/
def schaden : Datum := ⟨2026, 6, 1⟩
/-- Tag der Meldung. -/
def meldung : Datum := ⟨2026, 7, 13⟩

/-- Alle vier Gesetze erfassen den Verbiss am Feld. -/
theorem haftung_in_allen_vier :
    BgldJagdG.Wildschaden.haftet schaden BgldJagdG.Wildschaden.musterSchaden = some true ∧
    StmkJagdG.Wildschaden.haftet schaden StmkJagdG.Wildschaden.musterSchaden = some .nachJagdgesetz ∧
    TirJagdG.Wildschaden.ersatz schaden TirJagdG.Wildschaden.musterSchaden = some .ja ∧
    VbgJagdG.Wildschaden.ersatz schaden VbgJagdG.Wildschaden.musterSchaden = some .ja := by
  decide

/-- Dieselbe Meldung nach sechs Wochen: zu spät in Burgenland und der Steiermark, rechtzeitig in Vorarlberg. -/
theorem nach_sechs_wochen :
    BgldJagdG.Wildschaden.gewahrt
      { wald := false, eintritt := schaden, bekannt := schaden, gemeldet := meldung, nachweislich := true,
        angaben := true, entschuldigt := .nein } = some .nein ∧
    StmkJagdG.Wildschaden.gewahrt
      { schadenstag := schaden, kenntnis := schaden, gemeldet := meldung, form := .sonstigerNachweis,
        schadenCent := 200000 } = some .nein ∧
    VbgJagdG.Wildschaden.meldungRechtzeitig schaden meldung true = some .ja := by
  decide +kernel

end AustrianLawLean.Faelle.WildschadenVerbiss
