import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.LAG.Schutz
import AustrianLawLean.LAG.Kuendigung
import AustrianLawLean.LAG.Urlaub
import AustrianLawLean.LAG.Elternteilzeit
import AustrianLawLean.LAG.GleichbehandlungFolgen
import AustrianLawLean.LAG.ArbeitszeitModelle
import AustrianLawLean.LAG.Betriebsratswahl
import AustrianLawLean.LAG.Lehrverhaeltnis
import AustrianLawLean.LAG.Kuendigungsanfechtung
import AustrianLawLean.LAG.Arbeitgeberzusammenschluss

/-!
# Fristen aus dem Landarbeitsgesetz 2021 für die Übersicht (§§ 54, 100, 110, 114, 115, 143, 160, 268, 301, 354 bis 356, 416 LAG)

Die Zeilen der Fristen-Seite: Anfechtung der Kündigung oder Entlassung nach §§ 114 und 115 (`LAG.Schutz.anfechtungRechtzeitig`; ein freier letzter Tag ist `offen`), Schadenersatz wegen vorzeitiger Auflösung
(`LAG.Kuendigung.schadenersatzFristAbgelaufen`), Austritt nach der Karenz nach § 54 (`LAG.Elternteilzeit.lag_austrittKarenz`), Verjährung des Urlaubs (`LAG.Urlaub.rechnerischAbgelaufen`; freie Tage und Hinweis des Betriebs in `LAG.Urlaub.verjaehrt`), Anfechtung und Ersatz bei diskriminierender Beendigung nach § 143 Abs 2 (`LAG.GleichbehandlungFolgen.lag_frist`) und Anfechtung nach abgelehnten Überstunden nach § 160 Abs 6 (`LAG.ArbeitszeitModelle.lag_ablehnungAnfechtungBis`), Vorlage des Lehrvertrags nach § 268 Abs 3 (`LAG.Lehrverhaeltnis.lag_vorlageRechtzeitig`) und Anfechtung der Betriebsratswahl nach § 301 (`LAG.Betriebsratswahl.lag_anfechtungRechtzeitig`), dazu die allgemeine Anfechtung von Kündigung oder Entlassung nach §§ 354 bis 356 (`LAG.Kuendigungsanfechtung.lag_anfechtungOhneBetriebsrat`), und die Anfechtung im Klein-Arbeitgeberzusammenschluss nach § 416 Abs 7 (`LAG.Arbeitgeberzusammenschluss.lag_kleinAgzAnfechtung`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Landarbeit, Anfechtung, Schadenersatz bei vorzeitiger Auflösung und Urlaubsverjährung (§§ 54, 100, 110, 114, 115, 143, 160, 268, 301, 354 bis 356, 416 LAG) | `lag_fristen_allgemeineAnfechtung`, `lag_fristen_austritt`, `lag_fristen_anfechtung`, `lag_fristen_schadenersatz`, `lag_fristen_urlaub`, `lag_fristen_diskriminierung`, `lag_fristen_ueberstunden`, `lag_fristen_lehrvertrag`, `lag_fristen_betriebsratswahl`, `lag_fristen_zusammenschluss`

namespace AustrianLawLean.Alltagsfristen.LAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anfechtung nach § 114 Abs 2 und § 115 Abs 2. -/
  | landarbeitAnfechtung
  /-- Schadenersatz wegen vorzeitiger Auflösung (§ 110 Abs 6). -/
  | landarbeitSchadenersatz
  /-- Verjährung des Urlaubs (§ 100 Abs 7). -/
  | landarbeitUrlaub
  /-- Austritt aus Anlass der Karenz (§ 54). -/
  | landarbeitAustrittKarenz
  /-- Anfechtung einer diskriminierenden Beendigung (§ 143 Abs 2). -/
  | landarbeitDiskriminierungAnfechtung
  /-- Ersatz bei Hinnahme einer diskriminierenden Beendigung (§ 143 Abs 2). -/
  | landarbeitDiskriminierungErsatz
  /-- Anfechtung der Kündigung wegen abgelehnter Überstunden (§ 160 Abs 6). -/
  | landarbeitUeberstundenAnfechtung
  /-- Vorlage des Lehrvertrags durch den Lehrbetrieb (§ 268 Abs 3). -/
  | landarbeitLehrvertragVorlage
  /-- Anfechtung der Betriebsratswahl (§ 301). -/
  | landarbeitBetriebsratswahl
  /-- Anfechtung der Kündigung oder Entlassung nach §§ 354 bis 356 ohne Betriebsrat, ohne Stellungnahme oder bei Zustimmung. -/
  | landarbeitAllgemeineAnfechtung
  /-- Anfechtung im Klein-Arbeitgeberzusammenschluss (§ 416 Abs 7). -/
  | landarbeitZusammenschlussAnfechtung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .landarbeitAnfechtung => .wochen 2
  | .landarbeitSchadenersatz => .monate 6
  | .landarbeitUrlaub => .jahre 2
  | .landarbeitAustrittKarenz => .wochen 6
  | .landarbeitDiskriminierungAnfechtung => .tage 14
  | .landarbeitDiskriminierungErsatz => .monate 6
  | .landarbeitUeberstundenAnfechtung => .wochen 2
  | .landarbeitLehrvertragVorlage => .wochen 4
  | .landarbeitBetriebsratswahl => .monate 1
  | .landarbeitAllgemeineAnfechtung => .wochen 2
  | .landarbeitZusammenschlussAnfechtung => .wochen 2

def beginn : Zeile → Beginn
  | .landarbeitAnfechtung => .zugangKuendigung
  | .landarbeitSchadenersatz => .anspruchErhebbar
  | .landarbeitUrlaub => .urlaubsjahrEnde
  | .landarbeitAustrittKarenz => .karenzEnde
  | .landarbeitDiskriminierungAnfechtung | .landarbeitUeberstundenAnfechtung => .zugangKuendigung
  | .landarbeitDiskriminierungErsatz => .zugangBeendigung
  | .landarbeitLehrvertragVorlage => .dienstantritt
  | .landarbeitBetriebsratswahl => .bekanntgabe
  | .landarbeitAllgemeineAnfechtung | .landarbeitZusammenschlussAnfechtung => .zugangKuendigung

def frei : Zeile → Frei
  | .landarbeitAnfechtung | .landarbeitSchadenersatz | .landarbeitDiskriminierungAnfechtung | .landarbeitDiskriminierungErsatz
  | .landarbeitUeberstundenAnfechtung | .landarbeitBetriebsratswahl | .landarbeitAllgemeineAnfechtung | .landarbeitZusammenschlussAnfechtung => .offen
  | .landarbeitUrlaub | .landarbeitAustrittKarenz | .landarbeitLehrvertragVorlage => .ohneHeiligabend

/-- Zwei Wochen ab Zugang: am vierzehnten Tag rechtzeitig, am fünfzehnten nicht. -/
theorem lag_fristen_anfechtung :
    dauer .landarbeitAnfechtung = .wochen 2 ∧
    AustrianLawLean.LAG.Schutz.anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.LAG.Schutz.anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-- Sechs Monate ab dem Tag, an dem geklagt werden konnte: am Tag gleicher Benennung noch nicht abgelaufen, am Tag danach schon. -/
theorem lag_fristen_schadenersatz :
    dauer .landarbeitSchadenersatz = .monate 6 ∧
    AustrianLawLean.LAG.Kuendigung.schadenersatzFristAbgelaufen ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = false ∧
    AustrianLawLean.LAG.Kuendigung.schadenersatzFristAbgelaufen ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = true := by decide +kernel

/-- Zwei Jahre ab dem Ende des Urlaubsjahres (rechnerisch): am letzten Tag nicht abgelaufen, am Tag danach schon. -/
theorem lag_fristen_urlaub :
    dauer .landarbeitUrlaub = .jahre 2 ∧
    AustrianLawLean.LAG.Urlaub.rechnerischAbgelaufen ⟨2027, 3, 31⟩ ⟨2029, 3, 31⟩ 0 = false ∧
    AustrianLawLean.LAG.Urlaub.rechnerischAbgelaufen ⟨2027, 3, 31⟩ ⟨2029, 4, 1⟩ 0 = true := by decide +kernel

/-- Sechs Wochen ab dem Ende der Karenz: am 12. Mai noch rechtzeitig, am 13. nicht mehr (Karenz bis 31. März 2027). -/
theorem lag_fristen_austritt :
    dauer .landarbeitAustrittKarenz = .wochen 6 ∧
    AustrianLawLean.LAG.Elternteilzeit.lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 5, 12⟩ = .ja ∧
    AustrianLawLean.LAG.Elternteilzeit.lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 5, 13⟩ = .nein := by decide +kernel

/-- Vierzehn Tage Anfechtung und sechs Monate Ersatz bei diskriminierender Beendigung. -/
theorem lag_fristen_diskriminierung :
    AustrianLawLean.LAG.GleichbehandlungFolgen.lag_frist .anfechtungOderFeststellung = some (.tage 14) ∧
    AustrianLawLean.LAG.GleichbehandlungFolgen.lag_frist .ersatzBeiHinnahme = some (.monate 6) ∧
    dauer .landarbeitDiskriminierungAnfechtung = .tage 14 ∧ dauer .landarbeitDiskriminierungErsatz = .monate 6 := by decide

/-- Zwei Wochen ab Zugang: Zugang am 1. März 2027, letzter Tag 15. März. -/
theorem lag_fristen_ueberstunden :
    dauer .landarbeitUeberstundenAnfechtung = .wochen 2 ∧
    AustrianLawLean.LAG.ArbeitszeitModelle.lag_ablehnungAnfechtungBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-- Vier Wochen ab dem Antritt: Antritt am 1. Juni 2027, letzter Tag 29. Juni. -/
theorem lag_fristen_lehrvertrag :
    dauer .landarbeitLehrvertragVorlage = .wochen 4 ∧
    AustrianLawLean.LAG.Lehrverhaeltnis.lag_vorlageRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ = .ja ∧
    AustrianLawLean.LAG.Lehrverhaeltnis.lag_vorlageRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ = .nein := by decide +kernel

/-- Ein Monat ab der Mitteilung des Wahlergebnisses. -/
theorem lag_fristen_betriebsratswahl :
    dauer .landarbeitBetriebsratswahl = .monate 1 ∧
    AustrianLawLean.LAG.Betriebsratswahl.lag_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧
    AustrianLawLean.LAG.Betriebsratswahl.lag_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel

/-- Zwei Wochen ab Zugang: Zugang am 7. Juni 2027, letzter Tag 21. Juni. -/
theorem lag_fristen_allgemeineAnfechtung :
    dauer .landarbeitAllgemeineAnfechtung = .wochen 2 ∧
    AustrianLawLean.LAG.Kuendigungsanfechtung.lag_anfechtungOhneBetriebsrat ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = .ja ∧
    AustrianLawLean.LAG.Kuendigungsanfechtung.lag_anfechtungOhneBetriebsrat ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = .nein := by decide +kernel
/-- Zwei Wochen ab Zugang: Zugang am 7. Juni 2027, letzter Tag 21. Juni. -/
theorem lag_fristen_zusammenschluss :
    dauer .landarbeitZusammenschlussAnfechtung = .wochen 2 ∧
    AustrianLawLean.LAG.Arbeitgeberzusammenschluss.lag_kleinAgzAnfechtung true ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = .ja ∧
    AustrianLawLean.LAG.Arbeitgeberzusammenschluss.lag_kleinAgzAnfechtung true ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.LAG
