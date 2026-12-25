import AustrianLawLean.TirWFG.Kuendigung
import AustrianLawLean.VbgWBFG.Rueckforderung
import AustrianLawLean.KtnWBFG.Kuendigung

/-!
# Fall: Eine geförderte Wohnung steht wegen eines Berufsaufenthalts leer (Tirol, Vorarlberg, Kärnten)

Ausgedachter Fall. Person A hat eine zur Eigennutzung bestimmte geförderte Wohnung und zieht für vier Jahre (48 Monate) beruflich ins Ausland;
niemand sonst wohnt dort, keine Vermietung ist bewilligt. Die Förderung und der Vertrag sind von 2020.

* **Tirol** (§ 23 Abs 2 lit a TWFG 1991): Zwingende berufliche Gründe entschuldigen eine *vorübergehende* Abwesenheit; eine Höchstdauer nennt
  der Text nicht. Ob vier Jahre noch vorübergehend sind, ist eine Tatsache, die hier als gegeben eingegeben wird.
* **Vorarlberg** (§ 6 Abs 1 lit e): Ebenso „vorübergehend abwesend“, ohne Höchstdauer.
* **Kärnten** (§ 12 Abs 2 Z 1 K-WBFG 2017): Höchstens drei Jahre.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Abs 2 lit a TWFG 1991, § 6 Vbg. WBFG, § 12 K-WBFG 2017 | `drei_laender`

namespace AustrianLawLean.Faelle.WohnbauLeerstand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)

/-- Vertrags- und Antragstag. -/
def vertrag : Datum := ⟨2020, 6, 2⟩
/-- Betrachtungstag. -/
def heute : Datum := ⟨2026, 11, 2⟩

/-- Unter den Annahmen (vorübergehend, zwingend beruflich, 48 Monate) gibt nur Kärnten den Kündigungsgrund. -/
theorem drei_laender :
    AustrianLawLean.TirWFG.Kuendigung.kuendigungsPflicht kalender2026 .twfg1991 heute .nein (.leerstand .ja false false .ja .nein)
      = some .keinGrund ∧
    AustrianLawLean.VbgWBFG.Rueckforderung.kreditklausel kalender2026 vertrag heute (.leerstand .ja false) = some .keine ∧
    AustrianLawLean.KtnWBFG.Kuendigung.kuendigungsKlausel (.andere vertrag) (.nichtbenuetzung false false (.berufOderUnterricht 48))
      = some .kuendigung := by decide

end AustrianLawLean.Faelle.WohnbauLeerstand
