import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NO.Amtsantritt
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Ablehnung, Einstellung, unmittelbare Ladung und Kundmachung im Disziplinarverfahren (§§ 176–178 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, NO (Gesetzesnummer `10001677`): § 176 (`NOR40015855`), § 177 (`NOR40015856`),
§ 178 (`NOR40072234`). Frühere Fassung des § 178: `NOR40015857` (bis 2005, mit Anzeige der Amtsentsetzung an den
Justizminister). Die Kundmachung im Amtsblatt zur Wiener Zeitung erfolgt seit 1. Juli 2023 auf EVI (§ 12 Abs 2 WZEVI-Gesetz, `NO.Amtsantritt`).

Zitate:
* **§ 176 NO:** „Erachtet das Disziplinargericht, daß keine als Disziplinarvergehen zu ahndende Pflichtverletzung oder kein Grund zur Fortsetzung des bereits eingeleiteten Disziplinarverfahrens vorliegt, so hat es mit Beschluß im ersten Falle die Einleitung des Disziplinarverfahrens abzulehnen, im zweiten Falle das Disziplinarverfahren einzustellen und in beiden Fällen nach Rechtskraft des Beschlusses die Sache an die Notariatskammer abzutreten.“
* **§ 177 NO:**
  * § 177 Abs 1: „Mit Zustimmung des Ober-Staatsanwaltes kann das Disciplinargericht ohne vorläufige Vernehmung des Beschuldigten und ohne Fassung eines besonderen auf Einleitung der Disciplinaruntersuchung lautenden Beschlusses sofort mit der Anordnung der mündlichen Verhandlung und mit der unmittelbaren Ladung des beschuldigten Notars zu dieser Verhandlung vorgehen.“
  * § 177 Abs 2: „Gegen diese Anordnung steht dem Notare eine Beschwerde nicht zu.“
* **§ 178 NO:**
  * § 178 Abs 1: „Jeder Beschluß auf Einleitung der Disziplinaruntersuchung und jedes freisprechende oder verurteilende Disziplinarerkenntnis sowie ein Beschluß nach § 155 Abs. 3 sind der Notariatskammer mitzuteilen.“
  * § 178 Abs 2: „Der Spruch eines auf Suspension oder auf Entsetzung vom Amte lautenden Erkenntnisses ist im Amtsblatt zur „Wiener Zeitung“ kundzumachen und den dem Oberlandesgericht unterstellten Gerichtshöfen erster Instanz mitzuteilen.“
  * § 178 Abs 4: „Die Bewirkung und Überwachung des Vollzuges der verhängten Strafe obliegt dem Präsidenten des Gerichtshofes erster Instanz, in dessen Sprengel sich der Amtssitz des Notars befindet. Im Falle der Suspension oder der Entsetzung vom Amte hat der Präsident oder der von ihm dazu bestimmte Richter dem Notar das Amtssiegel abzunehmen und der Notariatskammer zur Verwahrung (§ 42) zu übergeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze: `NO §176` 6 Treffer, `NO §177` 1, `NO §178` 2.
* OGH **RS0129411** (`ECLI:AT:OGH0002:2014:RS0129411`, Ds31/13; 8. Mai 2014): »„Grund zur Fortsetzung des bereits eingeleiteten Disziplinarverfahrens“ (§ 176 zweiter Fall NO) besteht nur, wenn die Rechtsfrage bejaht wird, ob das vom Disziplinargericht angenommene Sachverhaltssubstrat ‑ als wahr erwiesen ‑ eine Verletzung einer dem Beschuldigten in der NO oder ein einer anderen Rechtsvorschrift für die Ausübung seines Berufes auferlegten Pflicht und in diesem Fall ein Disziplinarvergehen begründete.«
* OLG Graz **RG0000122** (`ECLI:AT:OLG0639:2015:RG0000122`, Ds1/15; 15. Dezember 2015): »Nicht jede Rechtsverletzung ist Gegenstand des Disziplinarrechts, sondern nur eine solche, die aus general- oder spezialpräventiven Gründen einer disziplinarrechtlichen Ahndung bedarf.«
* OGH **RS0071118** (`ECLI:AT:OGH0002:1995:RS0071118`, Ds32/94; 1995): »Nach Freispruch durch den OGH wird die Frage, ob der Disziplinarbeschuldigte durch das inkriminierte Verhalten eine Ordnungswidrigkeit begangen hat, die zuständige Notariatskammer zu beurteilen haben.«

## Spannungen

**Wortlautfragen:**
* § 176 trennt zwei Fälle (Ablehnung vor der Einleitung, Einstellung danach); die Schwellen unterscheiden sich (‚keine Pflichtverletzung‘ gegen ‚kein Grund zur Fortsetzung‘). Nach RS0129411 ist
  auch der zweite Fall eine Rechtsfrage zum angenommenen Sachverhalt.
* § 177 Abs 2 schließt die Beschwerde des Notars aus; zu einem Rechtsmittel anderer sagt er nichts.

## Befunde

* Nach Rechtskraft geht die Sache in beiden Fällen an die Kammer; diese kann das Ordnungsstrafverfahren führen (§ 169 Abs 1 NO, anderes Modul).
* Für Suspension und Entsetzung ist die Kundmachung angeordnet; für Verweis und Geldbuße sagt § 178 Abs 2 nichts (`nur_suspension_und_entsetzung`).

**Annahmen:**
* Ob die Voraussetzung vorliegt, ist eine Wertung des Disziplinargerichts (Eingabe).

## Nicht modelliert

* Die §§ 112 ff RStDG, auf die § 170 NO für das Verfahren vor dem Disziplinargericht verweist.
* @nicht-modelliert 10001677/p178/abs4/satz1: Nennt nur den Zuständigen für Bewirkung und Überwachung des Vollzugs (Präsident des Gerichtshofs erster Instanz am Amtssitz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 176–178 NO (Ablehnung und Einstellung, unmittelbare Ladung, Mitteilung, Kundmachung, Vollzug), OGH RS0129411, RS0071118, OLG Graz RG0000122 | `abtretung_erst_nach_rechtskraft`, `ladung_ohne_zustimmung`, `nur_suspension_und_entsetzung`

namespace AustrianLawLean.NO.EinleitungUndKundmachung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Amtsantritt (Kundmachungsort kundmachungsort16)

/-- In welchem Stadium das Disziplinargericht entscheidet. -/
inductive Stadium176 where
  | vorEinleitung
  | nachEinleitung
  deriving DecidableEq, Repr

/-- Der Beschluss nach § 176. -/
inductive Beschluss176 where
  | einleitungAblehnen
  | verfahrenEinstellen
  /-- Kein Beschluss nach § 176. -/
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- § 176: Welcher Beschluss ist zu fassen? `keinGrund`: keine als Disziplinarvergehen zu ahndende Pflichtverletzung (vor der Einleitung)
    bzw. kein Grund zur Fortsetzung (danach).
    @key 10001677/p176/t1 -/
def beschluss176 (s : Stadium176) (keinGrund : Wertung) : Beschluss176 :=
  match s, keinGrund with
  | .vorEinleitung, .ja => .einleitungAblehnen
  | .nachEinleitung, .ja => .verfahrenEinstellen
  | _, .nein => .keiner
  | _, .offen => .offen

/-- § 176 letzter Halbsatz: Ist die Sache an die Notariatskammer abzutreten? Nach Rechtskraft eines Beschlusses nach § 176.
    @key 10001677/p176/t1 -/
def abtretungFaellig176 (b : Beschluss176) (rechtskraeftig : Bool) : Bool :=
  (decide (b = .einleitungAblehnen) || decide (b = .verfahrenEinstellen)) && rechtskraeftig

/-- § 177 Abs 1: Darf das Disziplinargericht ohne vorläufige Vernehmung und ohne Einleitungsbeschluss sofort die mündliche Verhandlung
    anordnen und den Notar unmittelbar laden? Mit Zustimmung des Oberstaatsanwalts; ohne sie sagt Abs 1 nichts.
    @key 10001677/p177/abs1 -/
def unmittelbareLadung177 (zustimmungOberstaatsanwalt : Bool) : Ausgang :=
  if zustimmungOberstaatsanwalt then .besteht else .nichtGeregelt

/-- Wer gegen die Anordnung nach § 177 eine Beschwerde erheben will. -/
inductive Person177 where
  | notar
  | oberstaatsanwalt
  deriving DecidableEq, Repr

/-- § 177 Abs 2: Steht gegen die Anordnung eine Beschwerde zu?
    @key 10001677/p177/abs2 -/
def beschwerde177 : Person177 → Ausgang
  | .notar => .ausgeschlossen
  | .oberstaatsanwalt => .nichtGeregelt

/-- Die Entscheidungen, die § 178 Abs 1 nennt oder nicht nennt. -/
inductive Entscheidung178 where
  | einleitungsbeschluss
  | freispruch
  | schuldspruch
  | beschlussNach155Abs3
  | andere
  deriving DecidableEq, Repr

/-- § 178 Abs 1: Ist die Entscheidung der Notariatskammer mitzuteilen?
    @key 10001677/p178/abs1 -/
def mitteilungAnKammer178 : Entscheidung178 → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- Die Strafe, auf die ein Erkenntnis lautet. -/
inductive Spruch178 where
  | suspension
  | entsetzung
  | andereStrafe
  deriving DecidableEq, Repr

/-- § 178 Abs 2: Ist der Spruch kundzumachen und den Gerichtshöfen erster Instanz unter dem Oberlandesgericht mitzuteilen?
    @key 10001677/p178/abs2/satz1
    @key 10001677/p178/abs2/satz2 -/
def kundmachung178 : Spruch178 → Ausgang
  | .suspension => .besteht
  | .entsetzung => .besteht
  | .andereStrafe => .nichtGeregelt

/-- § 178 Abs 2: Wo kundzumachen ist: bis 30. Juni 2023 im Amtsblatt, ab 1. Juli 2023 auf EVI (`NO.Amtsantritt.kundmachungsort16`; `none` vor
    2010). Ohne Kundmachung nach Abs 2 `none`. -/
def ort178 (tag : Datum) (s : Spruch178) : Option Kundmachungsort :=
  if kundmachung178 s = .besteht then kundmachungsort16 tag else none

/-- § 178 Abs 4: Ist das Amtssiegel abzunehmen und der Kammer zu übergeben (durch den Präsidenten des Gerichtshofs erster Instanz am Amtssitz
    oder den von ihm bestimmten Richter)? Bei Suspension oder Entsetzung.
    @key 10001677/p178/abs4/satz2
    @key 10001677/p178/abs4/satz3 -/
def siegelAbzunehmen178 (s : Spruch178) : Ausgang := kundmachung178 s

/-- Ohne Rechtskraft wird nicht abgetreten, auch nicht bei einem Beschluss nach § 176. -/
theorem abtretung_erst_nach_rechtskraft (b : Beschluss176) : abtretungFaellig176 b false = false := by
  cases b <;> decide

/-- Ohne Zustimmung des Oberstaatsanwalts ist die unmittelbare Ladung durch § 177 Abs 1 nicht gedeckt und nicht verboten. -/
theorem ladung_ohne_zustimmung : unmittelbareLadung177 false = .nichtGeregelt ∧ beschwerde177 .notar = .ausgeschlossen := by
  decide

/-- Kundmachung und Abnahme des Siegels hängen an Suspension oder Entsetzung. -/
theorem nur_suspension_und_entsetzung :
    kundmachung178 .andereStrafe = .nichtGeregelt ∧ kundmachung178 .suspension = .besteht ∧ siegelAbzunehmen178 .entsetzung = .besteht := by
  decide

example : beschluss176 .vorEinleitung .ja = .einleitungAblehnen ∧ beschluss176 .nachEinleitung .ja = .verfahrenEinstellen ∧
    beschluss176 .vorEinleitung .nein = .keiner ∧ beschluss176 .nachEinleitung .offen = .offen ∧
    abtretungFaellig176 .verfahrenEinstellen true = true ∧ abtretungFaellig176 .keiner true = false := by
  decide

example : ort178 ⟨2023, 6, 30⟩ .suspension = some .amtsblattZurWienerZeitung ∧ ort178 ⟨2023, 7, 1⟩ .suspension = some .evi ∧
    ort178 ⟨2026, 1, 1⟩ .andereStrafe = none := by
  decide

example : mitteilungAnKammer178 .beschlussNach155Abs3 = .besteht ∧ mitteilungAnKammer178 .andere = .nichtGeregelt := by decide

example : abtretungFaellig176 .einleitungAblehnen true = true := by decide

end AustrianLawLean.NO.EinleitungUndKundmachung
