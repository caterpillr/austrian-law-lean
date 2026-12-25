import AustrianLawLean.Grundlagen.Wertung

/-!
# Urlaub bis zu fünf Wochen: zwei Zählungen

Dieses Modul enthält keine Gesetzeszitate. Die Kindergartengesetze von Kärnten, Tirol und Vorarlberg nennen als Grund des
Fernbleibens Urlaub bis zu fünf Wochen, sagen aber nicht, wie einzelne Tage in Wochen umzurechnen sind. Bei Urlaub am Stück
sind fünf Wochen 35 Kalendertage. Bei einzelnen Tagen kommen zwei Zählungen in Betracht (Lesarten): 35 Kalendertage oder
fünfmal so viele Tage, wie das Kind in der Woche den Kindergarten besucht. Liegt ein Wert zwischen beiden, ist das Ergebnis
`offen`. Ein Überschreiten wird nie verneint: Die Gesetze zählen die Gründe nur beispielhaft auf, ein anderer Grund kann
dazukommen. Gemischte Urlaube (Blöcke und einzelne Tage) rechnet man als einzelne Tage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Urlaub bis fünf Wochen: am Stück in Kalendertagen, einzelne Tage nach zwei Zählungen | `fuenfWochen`

namespace AustrianLawLean.Grundlagen.Urlaubswochen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wie der Urlaub genommen wird. -/
inductive Urlaub where
  /-- Am Stück, gemessen in Kalendertagen (alle Urlaube des Jahres zusammen). -/
  | amStueck (kalendertage : Nat)
  /-- Einzelne Tage: die versäumten Besuchstage und die Besuchstage je Woche (eins bis sieben). -/
  | einzelneTage (besuchstage besuchstageJeWoche : Nat)
  deriving DecidableEq, Repr

/-- Ist der Urlaub durch die Höchstdauer von fünf Wochen gedeckt? `ja`, wenn beide Zählungen ihn decken, sonst `offen`.
Unmögliche Angaben (keine oder mehr als sieben Besuchstage je Woche) geben `offen`. -/
def fuenfWochen : Urlaub → Wertung
  | .amStueck t => if t ≤ 35 then .ja else .offen
  | .einzelneTage t w => if w = 0 ∨ 7 < w then .offen else if t ≤ 5 * w then .ja else .offen

/-- Am Stück liegt die Grenze bei 35 Kalendertagen. -/
theorem am_stueck_grenze : fuenfWochen (.amStueck 35) = .ja ∧ fuenfWochen (.amStueck 36) = .offen := by decide

/-- Bei fünf Besuchstagen je Woche sind 25 einzelne Tage sicher gedeckt; 30 einzelne Freitage sind es nicht, obwohl sie
weniger als 35 Kalendertage sind. -/
theorem einzelne_tage_zwischen_den_zaehlungen :
    fuenfWochen (.einzelneTage 25 5) = .ja ∧ fuenfWochen (.einzelneTage 26 5) = .offen ∧
    fuenfWochen (.einzelneTage 30 5) = .offen ∧ fuenfWochen (.einzelneTage 20 4) = .ja ∧
    fuenfWochen (.einzelneTage 21 4) = .offen ∧ fuenfWochen (.einzelneTage 1 0) = .offen ∧
    fuenfWochen (.einzelneTage 1 8) = .offen := by decide

/-- Gedeckt ist ein Urlaub aus einzelnen Tagen nie über 35 Kalendertage hinaus. -/
theorem einzelne_tage_hoechstens_35 (t w : Nat) (h : fuenfWochen (.einzelneTage t w) = .ja) : t ≤ 35 := by
  unfold fuenfWochen at h
  dsimp only at h
  split at h
  · contradiction
  · split at h
    · omega
    · contradiction

example : fuenfWochen (.einzelneTage 5 1) = .ja ∧ fuenfWochen (.einzelneTage 35 7) = .ja ∧
    fuenfWochen (.einzelneTage 5 8) = .offen := by decide

end AustrianLawLean.Grundlagen.Urlaubswochen
