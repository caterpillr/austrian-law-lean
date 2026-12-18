import AustrianLawLean.TirOBG.Strafen
import AustrianLawLean.SbgOBG.Strafen
import AustrianLawLean.StmkOBG.Strafen
import AustrianLawLean.KtnOBG.Strafen

/-!
# Ortsbildschutz in vier Ländern: Vergleich der Strafdrohungen (Tirol, Salzburg, Steiermark, Kärnten)

Vergleicht die Höchstbeträge aus den Modulen `TirOBG.Strafen` (§ 43 SOG 2021), `SbgOBG.Strafen` (§ 37
Salzburger Ortsbildschutzgesetz 1999), `StmkOBG.Strafen` (§ 18 Steiermärkisches Ortsbildgesetz 1977) und
`KtnOBG.Strafen` (§ 15 Kärntner Ortsbildpflegegesetz 1990). Alle Zahlen sind die Obergrenzen des
Gesetzestextes (Stand Abruf im RIS am 16. Dezember 2026), siehe die Dateiköpfe.

**Ehrlichkeit:** Ein Höchstbetrag sagt nichts über die tatsächlich verhängte Strafe. Die Behörde bemisst sie
nach der Schwere (Salzburg, Steiermark), und die Verwaltungsstrafe ist im Einzelfall nicht berechnet. Die
Sätze vergleichen gesetzliche Drohungen, nicht Praxis.

Keine Rechtsauskunft. Siehe README.

## Befunde

* **Tirol droht am meisten (`tirol_hoechste_drohung_*`):** Die Obergrenze von 40 000 Euro in Tirol ist für
  jeden Verstoß in Salzburg (höchstens 25 000), in der Steiermark (höchstens 7 267) und in Kärnten (höchstens
  5 500) höher.
* **Die Steiermark trennt zwei Stufen, die Kärnten nicht kennt:** Das steirische Gebot (727 Euro) liegt
  unter der kärntnerischen Obergrenze (5 500 Euro); die steirische Zuwiderhandlung (7 267) liegt darüber.
* **Nur Salzburg nennt eine Ersatzfreiheitsstrafe (`nur_salzburg_ersatz`, beide Seiten bewiesen):** Tirol, die Steiermark und
  Kärnten sagen dazu nichts; ob und wie lang eine Ersatzfreiheitsstrafe festgesetzt wird, ergibt sich aus dem VStG
  (nicht gelesen, nicht modelliert).
-/

-- Modultabelle: Vergleich der Höchstbeträge von § 43 SOG 2021, § 37 OSchG, § 18 Ortsbildgesetz 1977, § 15 K-OBG | `tirol_hoechste_drohung_salzburg`, `tirol_hoechste_drohung_steiermark`, `tirol_hoechste_drohung_kaernten`, `nur_salzburg_ersatz`

namespace AustrianLawLean.Ortsbild.Vergleich

/-- **Satz:** Jeder Verstoß in Salzburg ist mit weniger als der Tiroler Höchststrafe bedroht. -/
theorem tirol_hoechste_drohung_salzburg (v : SbgOBG.Strafen.Verstoss) :
    SbgOBG.Strafen.geldstrafeBis v < TirOBG.Strafen.geldstrafeBis .abbruch := by
  cases v <;> decide

/-- **Satz:** Jeder Verstoß in der Steiermark ist mit weniger als der Tiroler Höchststrafe bedroht. -/
theorem tirol_hoechste_drohung_steiermark (v : StmkOBG.Strafen.Verstoss) :
    StmkOBG.Strafen.geldstrafeBis v < TirOBG.Strafen.geldstrafeBis .abbruch := by
  cases v <;> decide

/-- **Satz:** Jeder Verstoß in Kärnten ist mit weniger als der Tiroler Höchststrafe bedroht. -/
theorem tirol_hoechste_drohung_kaernten (v : KtnOBG.Strafen.Verstoss) :
    KtnOBG.Strafen.geldstrafeBis v < TirOBG.Strafen.geldstrafeBis .abbruch := by
  cases v <;> decide

/-- **Satz:** Das steirische Gebot (727 Euro) liegt unter der kärntnerischen Obergrenze (5 500 Euro). -/
theorem stmk_gebot_unter_ktn :
    StmkOBG.Strafen.geldstrafeBis .gebot < KtnOBG.Strafen.geldstrafeBis .a := by
  decide

/-- **Satz:** Die steirische Zuwiderhandlung liegt über der kärntnerischen Obergrenze. -/
theorem stmk_zuwiderhandlung_ueber_ktn :
    KtnOBG.Strafen.geldstrafeBis .a < StmkOBG.Strafen.geldstrafeBis .zuwiderhandlung := by
  decide

/-- **Satz:** Nur Salzburg nennt im Landesgesetz eine Ersatzfreiheitsstrafe: in Tirol, der Steiermark und Kärnten
    ist keine genannt, in Salzburg liegt für jeden Verstoß die Höchstgrenze („bis zu“) bei mindestens einer Woche. -/
theorem nur_salzburg_ersatz :
    (∀ v : TirOBG.Strafen.Verstoss, TirOBG.Strafen.ersatzfreiheitsstrafe v = none) ∧
    (∀ v : StmkOBG.Strafen.Verstoss, StmkOBG.Strafen.ersatzfreiheitsstrafe v = none) ∧
    (∀ v : KtnOBG.Strafen.Verstoss, KtnOBG.Strafen.ersatzfreiheitsstrafe v = none) ∧
    (∀ v : SbgOBG.Strafen.Verstoss, 1 ≤ SbgOBG.Strafen.ersatzWochen v) := by
  refine ⟨fun v => TirOBG.Strafen.tirolErsatz_nicht_geregelt v,
    fun v => StmkOBG.Strafen.ersatz_nicht_geregelt v,
    fun v => KtnOBG.Strafen.kaerntenErsatz_nicht_geregelt v,
    fun v => SbgOBG.Strafen.ersatz_hoechstgrenze_mindestens_eine v⟩

/-- Beispiel: Ein Abbruch in Tirol (40 000 Euro) gegen einen Plakatständer in Kärnten (5 500 Euro). -/
example : KtnOBG.Strafen.geldstrafeBis .i < TirOBG.Strafen.geldstrafeBis .abbruch := by decide

/-- Beispiel: Ein steirisches Gebot (727 Euro) gegen eine Umgestaltung in Salzburg (25 000 Euro). -/
example : StmkOBG.Strafen.geldstrafeBis .gebot < SbgOBG.Strafen.geldstrafeBis .umgestaltung := by decide

end AustrianLawLean.Ortsbild.Vergleich
