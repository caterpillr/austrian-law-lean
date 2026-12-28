import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ASchG.Geltung

/-!
# Fremdfirmen im Haus und Leiharbeit: wer für die Sicherheit sorgt (§§ 8, 9 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 8 (`NOR40026119`), § 9 (`NOR40149485`).

* **Fremdfirmen:** Arbeiten Leute mehrerer Firmen am selben Ort, müssen die Firmen zusammenarbeiten und einander über Gefahren informieren. Das gilt auch, wenn sie nicht gleichzeitig dort sind, etwa bei der Putzfirma am Abend.
* **Eigene Leute:** Für die eigenen Beschäftigten bleibt jede Firma verantwortlich. Für fremde nur, soweit § 8 das ausdrücklich sagt.
* **Baustelle:** Die Firmen müssen die Arbeiten aufeinander abstimmen und auf den Baustellenkoordinator hören. Dessen Bestellung entlastet sie nicht.
* **Leiharbeit:** Solange jemand überlassen ist, gilt der Betrieb, in dem er arbeitet, als Arbeitgeber.
* **Seit wann:** § 8 gilt in dieser Fassung seit 1. Jänner 2002, § 9 seit 1. Jänner 2014. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §8` und `§9`.

* **VwGH 2009/02/0097, 24. 9. 2010** (`ECLI:AT:VWGH:2010:2009020097.X01`, `X02`): § 8 Abs 2 gilt nur in Arbeitsstätten, nicht auf Baustellen. Wer den Sicherheits- und Gesundheitsschutzplan nicht einhält, verletzt die Koordinationspflicht.
* **VwGH 2000/02/0171, 21. 12. 2001** (`ECLI:AT:VWGH:2001:2000020171.X06`): Die Firma, der die Arbeitsstätte gehört, muss die Schutzmaßnahmen für Betriebsfremde zuerst festlegen und dann für ihre Durchführung sorgen.
* **VwGH 2007/02/0290, 14. 12. 2007** (`ECLI:AT:VWGH:2007:2007020290.X04`): Ein Baustellenkoordinator befreit den Arbeitgeber nicht von seiner Verantwortung nach dem Verwaltungsstrafrecht.
* **VwGH 2013/02/0083, 31. 1. 2014** (`ECLI:AT:VWGH:2014:2013020083.X04`): Der Koordinator kann den Plan nicht mündlich ändern.
* **VwGH 2009/02/0302, 26. 2. 2010** (`ECLI:AT:VWGH:2010:2009020302.X01`) und Ro 2021/02/0012 (18. 1. 2024): § 9 erfasst auch Überlassungen, für die das Arbeitskräfteüberlassungsgesetz nicht gilt, auch solche durch ein Land.
* **OGH 2 Ob 211/12m, 19. 9. 2013** (RS0129042): Wer eine Baustelle nur überwacht und keine eigenen Leute dort arbeiten lässt, ist kein Arbeitgeber im Sinn des § 8.

## Zweifel

* **Leiharbeit und weitere Firmen:** § 8 gilt „nicht bei einer Überlassung“ (Abs 6). Das Modell bezieht das nur auf das Verhältnis zur Leiharbeitsfirma. Gegenüber anderen Firmen am selben Ort bleiben die Pflichten.
* **Selbständige:** Auf der Baustelle ist auch auf Personen zu achten, die keine Arbeitnehmer sind (Abs 4 Satz 2), aber nur, soweit das die Arbeitnehmer schützt. Was das im Einzelfall verlangt, sagt das Gesetz nicht.

## Nicht modelliert

* @nicht-modelliert 10008910/p8/abs4/satz2: Bedachtnahme auf Selbständige.
* @nicht-modelliert 10008910/p9/abs1: Ob eine Überlassung vorliegt, ist Eingabe des Modells. Siehe `AUeG.Begriff`.
* @nicht-modelliert 10008910/p9/abs5/satz3: Pflichten des Überlassers bei den Untersuchungen, kommt mit den §§ 49 bis 59.
* Bestellung des Koordinators durch den Bauherrn (Bauarbeitenkoordinationsgesetz).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8, 9 ASchG: Fremdfirmen im Haus, Baustellen mit mehreren Firmen, Leiharbeit | `fremdfirma_im_haus`, `eigene_firma_bleibt_verantwortlich`, `leiharbeit_schutz`

namespace AustrianLawLean.ASchG.MehrereArbeitgeber

open Grundlagen.Wertung (Wertung)
open Geltung (Ortsart)

/-- Pflichten, wenn Leute mehrerer Firmen am selben Ort arbeiten. -/
inductive Pflicht where
  /-- Abs 1: zusammenarbeiten, Tätigkeiten koordinieren, einander und die Beschäftigten informieren. -/
  | zusammenarbeiten
  /-- Abs 2 Z 1: wenn nötig die Betriebsfremden informieren und unterweisen. -/
  | fremdeInformieren
  /-- Abs 2 Z 2: deren Arbeitgebern im nötigen Ausmaß die Schutzdokumente zeigen. -/
  | dokumenteZeigen
  /-- Abs 2 Z 3 und 4: Schutzmaßnahmen im Einvernehmen festlegen und durchführen. Beaufsichtigen muss man die Betriebsfremden nicht. -/
  | massnahmenFestlegenUndDurchfuehren
  /-- Abs 3: Arbeiten auf der Baustelle abstimmen, auch wenn die Firmen nacheinander kommen. -/
  | arbeitenAbstimmen
  /-- Abs 4 Satz 1: Anordnungen und Hinweise des Koordinators berücksichtigen. -/
  | koordinatorBeachten
  deriving DecidableEq, Repr

/-- Lage an einem Ort mit Beschäftigten mehrerer Arbeitgeber. -/
structure Lage where
  ort : Ortsart
  /-- Ist die gefragte Firma für die Arbeitsstätte verantwortlich? -/
  hausherr : Bool
  /-- Gibt es auf der Baustelle Personen mit Koordinationsaufgaben? -/
  koordinator : Bool
  deriving DecidableEq, Repr

/-- Welche andere Firma gemeint ist. -/
inductive Gegenueber where
  /-- Eine andere Firma, deren Leute am selben Ort arbeiten, gleichzeitig oder zu anderen Zeiten. -/
  | fremdfirma
  /-- Die Leiharbeitsfirma oder der Betrieb, dem sie Leute überlässt. Für dieses Verhältnis gilt § 9 statt § 8. -/
  | ausUeberlassung
  deriving DecidableEq, Repr

/-- § 8 Abs 1 bis 4 und 6: Welche Pflichten hat die gefragte Firma gegenüber dieser anderen Firma und deren Leuten? Gleichzeitig müssen sie nicht dort arbeiten.
    * @key 10008910/p8/abs1/satz1
    * @key 10008910/p8/abs1/satz2
    * @key 10008910/p8/abs1/z1
    * @key 10008910/p8/abs1/z2
    * @key 10008910/p8/abs2/satz1
    * @key 10008910/p8/abs2/z1
    * @key 10008910/p8/abs2/z2
    * @key 10008910/p8/abs2/z3
    * @key 10008910/p8/abs2/z4
    * @key 10008910/p8/abs3
    * @key 10008910/p8/abs4/satz1
    * @key 10008910/p8/abs6 -/
def pflichten (l : Lage) (g : Gegenueber) : List Pflicht := match g, l.ort with
  | .ausUeberlassung, _ => []
  | .fremdfirma, .arbeitsstaette => .zusammenarbeiten :: (if l.hausherr then [.fremdeInformieren, .dokumenteZeigen, .massnahmenFestlegenUndDurchfuehren] else [])
  | .fremdfirma, .baustelle => .zusammenarbeiten :: .arbeitenAbstimmen :: (if l.koordinator then [.koordinatorBeachten] else [])
  | .fremdfirma, .auswaertigeArbeitsstelle => [.zusammenarbeiten]

/-- Wie weit eine Firma für jemanden verantwortlich ist. -/
inductive Umfang where
  /-- Für die Einhaltung aller Arbeitnehmerschutzvorschriften. -/
  | voll
  /-- Nur für diese Pflichten aus § 8 Abs 2 bis 4. -/
  | nur (pflichten : List Pflicht)
  deriving DecidableEq, Repr

/-- § 8 Abs 5: Wie weit ist die Firma verantwortlich? `eigene`: Es geht um ihre eigenen Leute; für sie bleibt sie es voll, was immer andere tun. Für fremde nur, soweit Abs 2 bis 4 es ausdrücklich sagen. Die Zusammenarbeit nach Abs 1 zählt nicht dazu.
    * @key 10008910/p8/abs5 -/
def verantwortung (l : Lage) (g : Gegenueber) (eigene : Bool) : Umfang := if eigene then .voll else .nur ((pflichten l g).filter (fun p => p != .zusammenarbeiten))

/-- Wer bei Leiharbeit gemeint ist. -/
inductive Firma where
  /-- Leiharbeitsfirma, mit der der Vertrag besteht. -/
  | ueberlasser
  /-- Betrieb, in dem gearbeitet wird. -/
  | beschaeftiger
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Wer als Arbeitgeber im Sinn des ASchG gilt. `ueberlassen`: Die Überlassung dauert an.
    * @key 10008910/p9/abs2 -/
def giltAlsArbeitgeber (ueberlassen : Bool) : Firma := if ueberlassen then .beschaeftiger else .ueberlasser

/-- § 9 Abs 3 und 4: Wer muss vor der Überlassung wen schriftlich informieren? Der Betrieb informiert die Leiharbeitsfirma, diese informiert die Arbeitskraft. Dasselbe gilt vor jeder Änderung der Verwendung. `true`: Die Information geht an die Arbeitskraft.
    * @key 10008910/p9/abs3/satz1
    * @key 10008910/p9/abs3/z1
    * @key 10008910/p9/abs3/z2
    * @key 10008910/p9/abs3/z3
    * @key 10008910/p9/abs4 -/
def informiert (anArbeitskraft : Bool) : Firma := if anArbeitskraft then .ueberlasser else .beschaeftiger

/-- § 9 Abs 5 Satz 1 und 2: Darf jemand für diese Tätigkeit überlassen werden? `untersuchungVorgeschrieben`: Eignungs- und Folgeuntersuchungen sind vorgeschrieben. `ungeeignet`: Die gesundheitliche Nichteignung wurde festgestellt. Der Betrieb muss sich davon nachweislich überzeugen.
    * @key 10008910/p9/abs5/satz1
    * @key 10008910/p9/abs5/satz2 -/
def ueberlassungErlaubt (untersuchungVorgeschrieben untersucht ungeeignet : Bool) : Bool := !untersuchungVorgeschrieben || (untersucht && !ungeeignet)

/-- **Putzfirma im Büro:** Die Firma, der das Büro gehört, muss die Putzkräfte einer anderen Firma wenn nötig über Gefahren informieren und mit deren Firma die Schutzmaßnahmen festlegen. Die Putzfirma muss zusammenarbeiten, auch wenn sie erst am Abend kommt. -/
theorem fremdfirma_im_haus :
    pflichten ⟨.arbeitsstaette, true, false⟩ .fremdfirma = [.zusammenarbeiten, .fremdeInformieren, .dokumenteZeigen, .massnahmenFestlegenUndDurchfuehren] ∧
    pflichten ⟨.arbeitsstaette, false, false⟩ .fremdfirma = [.zusammenarbeiten] ∧ pflichten ⟨.auswaertigeArbeitsstelle, false, false⟩ .fremdfirma = [.zusammenarbeiten] := by decide

/-- **Baustelle:** Die Firmen müssen zusammenarbeiten und ihre Arbeiten abstimmen, auch wenn sie nacheinander kommen. Gibt es einen Koordinator, sind seine Hinweise zu beachten. -/
theorem baustelle_abstimmen :
    pflichten ⟨.baustelle, false, false⟩ .fremdfirma = [.zusammenarbeiten, .arbeitenAbstimmen] ∧ pflichten ⟨.baustelle, false, true⟩ .fremdfirma = [.zusammenarbeiten, .arbeitenAbstimmen, .koordinatorBeachten] := by decide

/-- **Eigene Leute:** Für die eigenen Beschäftigten bleibt jede Firma voll verantwortlich, in jeder Lage. Für fremde nur im Umfang der einzelnen Pflichten: im eigenen Haus die Information und die Schutzmaßnahmen, auf der Baustelle das Abstimmen. -/
theorem eigene_firma_bleibt_verantwortlich (l : Lage) (g : Gegenueber) :
    verantwortung l g true = .voll ∧ verantwortung ⟨.arbeitsstaette, false, false⟩ .fremdfirma false = .nur [] ∧ verantwortung ⟨.baustelle, false, false⟩ .fremdfirma false = .nur [.arbeitenAbstimmen] ∧
    verantwortung ⟨.arbeitsstaette, true, false⟩ .fremdfirma false = .nur [.fremdeInformieren, .dokumenteZeigen, .massnahmenFestlegenUndDurchfuehren] := by
  refine ⟨by simp [verantwortung], by decide, by decide, by decide⟩

/-- **Leiharbeit:** Während der Überlassung ist der Betrieb, in dem Sie arbeiten, für die Sicherheit zuständig. Die Leiharbeitsfirma informiert Sie vorher schriftlich. Die Pflichten für Fremdfirmen gelten zwischen diesen beiden nicht, gegenüber einer dritten Firma am selben Ort aber schon. -/
theorem leiharbeit_schutz :
    giltAlsArbeitgeber true = .beschaeftiger ∧ giltAlsArbeitgeber false = .ueberlasser ∧ informiert true = .ueberlasser ∧ informiert false = .beschaeftiger ∧
    pflichten ⟨.arbeitsstaette, true, true⟩ .ausUeberlassung = [] ∧ (pflichten ⟨.arbeitsstaette, true, true⟩ .fremdfirma).contains .zusammenarbeiten = true := by decide

/-- **Untersuchung:** Ist eine Untersuchung vorgeschrieben, darf niemand ohne sie überlassen werden, und auch nicht, wer dafür ungeeignet ist. -/
theorem leiharbeit_untersuchung :
    ueberlassungErlaubt true false false = false ∧ ueberlassungErlaubt true true true = false ∧ ueberlassungErlaubt true true false = true ∧ ueberlassungErlaubt false false false = true := by decide

end AustrianLawLean.ASchG.MehrereArbeitgeber
