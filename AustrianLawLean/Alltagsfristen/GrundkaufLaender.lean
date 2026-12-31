import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BglGVG.Verfahren
import AustrianLawLean.KGVG.Verfahren
import AustrianLawLean.NoeGVG.Verfahren
import AustrianLawLean.OoeGVG.Verfahren
import AustrianLawLean.StmkGVG.Genehmigung
import AustrianLawLean.TGVG.Fristen

/-!
# Fristen nach dem Grundkauf: Antrag, Erklärung oder Anzeige (Länder)

Je Land eine Zeile der Fristen-Seite aus den Grundverkehrsgesetzen. Wien hat keine Zeile, weil das Wiener Ausländergrunderwerbsgesetz für
den Antrag keine Frist nennt. Der Wortlaut steht in den Fachmodulen, für Salzburg und Vorarlberg hier, weil deren Module die Frist nicht
rechnen (RIS, CC BY 4.0):

* § 48 Abs 1 Salzburger Grundverkehrsgesetz 2023 (`LSB40029618`): „innerhalb von längstens drei Monaten nach Abschluss des
  Rechtsgeschäftes“; der Satz nennt daneben unter anderem die rechtskräftige Einantwortung.
* § 15 Abs 2 Vorarlberger Grundverkehrsgesetz (`LVB40042432`): „innerhalb von drei Monaten nach Vertragsabschluss“; für die Erklärung
  § 15a Abs 1 (`LVB40042433`): „Innerhalb von drei Monaten nach Abschluss eines erklärungspflichtigen Rechtsgeschäftes“.

Die Folgen in der Spalte „Versäumt?“ stehen in den §§ 16 und 32 Bgld. GVG, §§ 19 und 34 K-GVG, §§ 25 und 38 NÖ GVG, §§ 15 und 35 Oö. GVG, §§ 51
und 63 S.GVG, §§ 29 und 54 StGVG, §§ 31 und 36 TGVG und §§ 27 und 32 Vbg. GVG.

Alle Fristen sind am 31. Dezember 2026 in der Fassung dieses Tages und in der für Jänner 2027 gelesen, sie sind gleich. Ob ein freier Tag am
Ende die Frist verschiebt, ist offen (`frei`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: nach dem Grundkauf Genehmigung beantragen, Erklärung abgeben oder anzeigen (Grundverkehrsgesetze von acht Ländern) | `grundkauf_drei_monate`, `grundkauf_vier_wochen`, `grundkauf_stmk_tirol`, `grundkauf_nur_hier`, `grundkauf_frei_offen`

namespace AustrianLawLean.Alltagsfristen.GrundkaufLaender

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen, je Land eine. -/
inductive Zeile where
  /-- § 9 Abs 3 und § 28 Abs 2 Bgld. GVG 2007. -/
  | bgld
  /-- § 9 Abs 2 und § 14 Abs 2 K-GVG. -/
  | ktn
  /-- § 10 Abs 1 und § 22 Abs 1 NÖ GVG 2007. -/
  | noe
  /-- § 10 Abs 1 Oö. GVG 1994. -/
  | ooe
  /-- § 48 Abs 1 S.GVG 2023; das Fachmodul rechnet diese Frist nicht. -/
  | sbg
  /-- § 7 Abs 1, § 17 Abs 4 und § 27 Abs 1 StGVG. -/
  | stmk
  /-- § 23 Abs 1 TGVG 1996. -/
  | tirol
  /-- § 15 Abs 2 und § 15a Abs 1 Vbg. GVG; das Fachmodul rechnet diese Frist nicht. -/
  | vbg
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bgld => .monate 3
  | .ktn => .wochen 4
  | .noe => .monate 3
  | .ooe => .wochen 4
  | .sbg => .monate 3
  | .stmk => .monate 1
  | .tirol => .wochen 8
  | .vbg => .monate 3

def beginn : Zeile → Beginn
  | .bgld => .vertragsabschluss
  | .ktn => .vertragsabschluss
  | .noe => .vertragsabschluss
  | .ooe => .vertragsabschluss
  | .sbg => .vertragsabschluss
  | .stmk => .vertragsabschluss
  | .tirol => .vertragsabschluss
  | .vbg => .vertragsabschluss

def frei : Zeile → Frei
  | .bgld => .offen
  | .ktn => .offen
  | .noe => .offen
  | .ooe => .offen
  | .sbg => .offen
  | .stmk => .offen
  | .tirol => .offen
  | .vbg => .offen

/-- Der Tag nach dem letzten Tag der Zeile. -/
def tagDanach (z : Zeile) (vertrag : Datum) : Datum := Datum.ofTag (((dauer z).ab vertrag).toTag + 1)

/-- Vertrag am Mittwoch, 13. Jänner 2027, Burgenland und Niederösterreich: Der letzte Tag der Zeile ist rechtzeitig, der Tag danach nicht. -/
theorem grundkauf_drei_monate :
    BglGVG.Verfahren.binnenDreiMonaten ⟨2027, 1, 13⟩ ((dauer .bgld).ab ⟨2027, 1, 13⟩) = some .ja ∧
    BglGVG.Verfahren.binnenDreiMonaten ⟨2027, 1, 13⟩ (tagDanach .bgld ⟨2027, 1, 13⟩) = some .nein ∧
    NoeGVG.Verfahren.antragRechtzeitig ⟨2027, 1, 13⟩ ((dauer .noe).ab ⟨2027, 1, 13⟩) = some .ja ∧
    NoeGVG.Verfahren.antragRechtzeitig ⟨2027, 1, 13⟩ (tagDanach .noe ⟨2027, 1, 13⟩) = some .nein := by decide +kernel

/-- Dasselbe für Kärnten und Oberösterreich mit vier Wochen. -/
theorem grundkauf_vier_wochen :
    KGVG.Verfahren.antragRechtzeitig ⟨2027, 1, 13⟩ ((dauer .ktn).ab ⟨2027, 1, 13⟩) = some .ja ∧
    KGVG.Verfahren.antragRechtzeitig ⟨2027, 1, 13⟩ (tagDanach .ktn ⟨2027, 1, 13⟩) = some .nein ∧
    OoeGVG.Verfahren.antragRechtzeitig ⟨2027, 1, 13⟩ ((dauer .ooe).ab ⟨2027, 1, 13⟩) = some .ja ∧
    OoeGVG.Verfahren.antragRechtzeitig ⟨2027, 1, 13⟩ (tagDanach .ooe ⟨2027, 1, 13⟩) = some .nein := by decide +kernel

/-- Steiermark, Vertrag am Montag, 1. März 2027 (ein Monat); Tirol, Vertrag am Mittwoch, 13. Jänner 2027 (acht Wochen). -/
theorem grundkauf_stmk_tirol :
    StmkGVG.Genehmigung.antragsfrist ⟨2027, 3, 1⟩ ((dauer .stmk).ab ⟨2027, 3, 1⟩) 0 = .ja ∧
    StmkGVG.Genehmigung.antragsfrist ⟨2027, 3, 1⟩ (tagDanach .stmk ⟨2027, 3, 1⟩) 0 = .nein ∧
    TGVG.Fristen.anzeigeRechtzeitig ⟨2027, 1, 13⟩ ((dauer .tirol).ab ⟨2027, 1, 13⟩) = .ja ∧
    TGVG.Fristen.anzeigeRechtzeitig ⟨2027, 1, 13⟩ (tagDanach .tirol ⟨2027, 1, 13⟩) = .nein := by decide +kernel

/-- Salzburg und Vorarlberg: Die Zahl steht nur hier, abgelesen am Wortlaut im Kopf. -/
theorem grundkauf_nur_hier : dauer .sbg = .monate 3 ∧ dauer .vbg = .monate 3 := by decide

/-- Endet die Frist rechnerisch am 24. Dezember 2026, ist der 28. in allen sechs Ländern mit Modell offen. -/
theorem grundkauf_frei_offen :
    (∀ z, (frei z).nachHeiligabend = none) ∧
    KGVG.Verfahren.antragRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    OoeGVG.Verfahren.antragRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    BglGVG.Verfahren.binnenDreiMonaten ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    NoeGVG.Verfahren.antragRechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    StmkGVG.Genehmigung.antragsfrist ⟨2026, 11, 24⟩ ⟨2026, 12, 28⟩ 0 = .offen ∧
    TGVG.Fristen.anzeigeRechtzeitig ⟨2026, 10, 29⟩ ⟨2026, 12, 28⟩ = .offen := by
  refine ⟨fun z => by cases z <;> rfl, ?_⟩
  decide +kernel

end AustrianLawLean.Alltagsfristen.GrundkaufLaender
