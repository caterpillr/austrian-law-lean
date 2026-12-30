import AustrianLawLean.VlbgPflSchG.Bewilligung

/-!
# Meldepflicht für Pflanzenschädlinge in Vorarlberg für die Übersicht (§ 11 Abs 2 Vlbg. Pflanzenschutzgesetz)

Die Zeile der Seite „Meldepflichten“.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Vorarlberg, gefahrdrohende Pflanzenschädlinge melden (§ 11 Abs 2 Vlbg. Pflanzenschutzgesetz) | `vlbg_schaedling_melden`

namespace AustrianLawLean.Meldepflichten.VlbgPflSchG

/-- Wer über das Grundstück verfügt, muss ein gefahrdrohendes atypisches Auftreten melden (§ 11 Abs 2). -/
theorem vlbg_schaedling_melden :
    AustrianLawLean.VlbgPflSchG.Bewilligung.meldepflicht11 ⟨2027, 1, 12⟩ true false .ja .ja = some .ja ∧
    AustrianLawLean.VlbgPflSchG.Bewilligung.meldepflicht11 ⟨2027, 1, 12⟩ false false .ja .ja = some .nein := by decide

end AustrianLawLean.Meldepflichten.VlbgPflSchG
