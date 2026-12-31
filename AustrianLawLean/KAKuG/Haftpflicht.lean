import AustrianLawLean.Grundlagen.Wertung

/-!
# Haftpflichtversicherung von Spitälern (§ 5c KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 5c (`NOR40120533`).

* **Private Häuser:** Sie müssen eine Haftpflichtversicherung haben, solange sie die Betriebsbewilligung haben. Das gilt auch für Ambulatorien.
* **Öffentliche Häuser:** Bund, Land, Gemeinde, andere Körperschaften öffentlichen Rechts und ihre Gesellschaften müssen das nicht. Hat eine solche Gesellschaft keine passende Versicherung, haftet die Körperschaft dahinter.
* **Mindestens zwei Millionen Euro je Schadensfall:** Eine Grenze für das ganze Jahr darf nicht unter zehn Millionen liegen.
* **Klage gegen die Versicherung:** Ist die Versicherung vorgeschrieben, kann der Geschädigte im Rahmen des Vertrags auch direkt die Versicherung klagen. Sie haftet gemeinsam mit dem Spital. Bei einer freiwilligen Versicherung ist das nur für Vorarlberg entschieden.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 5c gilt in dieser Fassung seit 19. August 2010. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §5c`. Zwei Treffer, einer betrifft die Zuständigkeit der Handelsgerichte.

* **OGH RS0131870 (29. 11. 2017, 7 Ob 177/17f):** Nach dem Vorarlberger Spitalgesetz kann man die Versicherung auch dann direkt klagen, wenn das Spital sie freiwillig abgeschlossen hat.

## Zweifel

* **Gesellschaft, die der öffentlichen Hand nur zum Teil gehört:** Das Gesetz sagt nur „im Eigentum“. Das Ergebnis ist `offen`.
* **Grenze je Jahr:** „das Fünffache der Mindestversicherungssumme“ rechnet das Modell von den zwei Millionen aus Z 1, also zehn Millionen. Man könnte auch die im Vertrag vereinbarte Summe je Fall nehmen, dann läge die Grenze bei höheren Summen höher.
* **Freiwillige Versicherung:** Abs 3 unterscheidet nicht, ob die Versicherung Pflicht ist. Der OGH hat die direkte Klage zum Vorarlberger Gesetz bejaht. Für andere Länder ist sie im Modell `offen`. Ob die Vorarlberger Bestimmung heute noch so gilt, ist nicht geprüft.
* **Ordensspitäler:** Ob ein kirchlicher Träger eine Körperschaft öffentlichen Rechts in diesem Sinn ist, ist hier nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10010285/p5c/abs4: Meldungen der Versicherer an die Landesregierung. Sie hängen von jedem Umstand ab, der den Schutz berühren kann, eine Regel zum Rechnen gibt es nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 5c KAKuG, OGH RS0131870: Haftpflichtversicherung von Krankenanstalten, zwei Millionen je Fall, direkte Klage | `privates_spital_muss_versichert_sein`, `zwei_millionen_je_fall`, `versicherung_direkt_klagen`

namespace AustrianLawLean.KAKuG.Haftpflicht

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Wer das Haus betreibt. -/
inductive Betreiber where
  /-- Bund, Land, Gemeinde. -/
  | gebietskoerperschaft
  /-- Sonstige Körperschaft öffentlichen Rechts, etwa ein Sozialversicherungsträger. -/
  | koerperschaftOeffentlichenRechts
  /-- Gesellschaft im Eigentum einer solchen Körperschaft. `ganz`: Sie gehört ihr zur Gänze. -/
  | gesellschaftDerOeffentlichenHand (ganz : Bool)
  | anderer
  deriving DecidableEq, Repr

/-- § 5c Abs 1 Satz 1: Muss das Haus eine Haftpflichtversicherung haben?
    * @key 10010285/p5c/abs1/satz1 -/
def noetig : Betreiber → Wertung
  | .gebietskoerperschaft | .koerperschaftOeffentlichenRechts | .gesellschaftDerOeffentlichenHand true => .nein
  | .gesellschaftDerOeffentlichenHand false => .offen
  | .anderer => .ja

/-- Der Versicherungsvertrag. -/
structure Vertrag where
  /-- Der Versicherer darf in Österreich tätig sein. -/
  versichererBerechtigt : Bool
  /-- Versicherungssumme je Versicherungsfall in Euro. -/
  jeFall : Nat
  /-- Höchstgrenze für alle Fälle einer einjährigen Periode in Euro. `none`: keine Grenze. -/
  jeJahr : Option Nat
  /-- Die Haftung für später gemeldete Schäden ist weder ausgeschlossen noch zeitlich begrenzt. -/
  nachhaftungUnbegrenzt : Bool
  deriving DecidableEq, Repr

/-- Mindestversicherungssumme je Fall in Euro (§ 5c Abs 2 Z 1). -/
def mindestsumme : Nat := 2000000

/-- § 5c Abs 1 Satz 1 und Abs 2: Entspricht der Vertrag dem Gesetz? Die Grenze je Jahr richtet sich nach der gesetzlichen Mindestsumme, nicht nach der vereinbarten.
    * @key 10010285/p5c/abs2 -/
def vertragPasst (v : Vertrag) : Bool :=
  v.versichererBerechtigt && decide (mindestsumme ≤ v.jeFall) && v.jeJahr.all (fun g => decide (5 * mindestsumme ≤ g)) && v.nachhaftungUnbegrenzt

/-- § 5c Abs 1 Satz 2: Haftet nach diesem Satz die Körperschaft hinter der Gesellschaft? Nur, wenn keine passende Versicherung besteht. Für andere Betreiber gilt der Satz nicht.
    * @key 10010285/p5c/abs1/satz2 -/
def koerperschaftHaftet (b : Betreiber) (vertrag : Option Vertrag) : Wertung :=
  match b with
  | .gesellschaftDerOeffentlichenHand ganz => if vertrag.any vertragPasst then .nein else if ganz then .ja else .offen
  | _ => .nein

/-- § 5c Abs 3: Kann man die Versicherung direkt klagen? `gedeckt`: Der Schaden ist vom Vertrag gedeckt. `pflicht`: Die Versicherung war vorgeschrieben. `vorarlberg`: Es gilt das Vorarlberger Spitalgesetz. Das Spital haftet daneben weiter.
    * @key 10010285/p5c/abs3 -/
def versicherungKlagen (gedeckt : Wertung) (pflicht vorarlberg : Bool) : Wertung :=
  if pflicht || vorarlberg then gedeckt else und gedeckt .offen

/-- **Privates Spital:** Es muss versichert sein. Öffentliche Häuser müssen es nicht. -/
theorem privates_spital_muss_versichert_sein :
    noetig .anderer = .ja ∧ noetig .gebietskoerperschaft = .nein ∧ noetig .koerperschaftOeffentlichenRechts = .nein ∧ noetig (.gesellschaftDerOeffentlichenHand true) = .nein ∧ noetig (.gesellschaftDerOeffentlichenHand false) = .offen := by decide

/-- **Zwei Millionen je Fall, zehn Millionen im Jahr:** Ein Euro weniger genügt nicht. Auch die Nachhaftung darf nicht begrenzt sein. -/
theorem zwei_millionen_je_fall :
    vertragPasst ⟨true, 2000000, some 10000000, true⟩ = true ∧ vertragPasst ⟨true, 1999999, some 10000000, true⟩ = false ∧ vertragPasst ⟨true, 2000000, some 9999999, true⟩ = false ∧ vertragPasst ⟨true, 2000000, none, true⟩ = true ∧
    vertragPasst ⟨true, 5000000, some 10000000, true⟩ = true ∧ vertragPasst ⟨true, 2000000, none, false⟩ = false ∧ vertragPasst ⟨false, 2000000, none, true⟩ = false := by decide

/-- **Landesgesellschaft ohne passende Versicherung:** Dann haftet das Land. -/
theorem land_haftet_ohne_versicherung :
    koerperschaftHaftet (.gesellschaftDerOeffentlichenHand true) none = .ja ∧ koerperschaftHaftet (.gesellschaftDerOeffentlichenHand true) (some ⟨true, 1000000, none, true⟩) = .ja ∧ koerperschaftHaftet (.gesellschaftDerOeffentlichenHand true) (some ⟨true, 2000000, none, true⟩) = .nein ∧
    koerperschaftHaftet (.gesellschaftDerOeffentlichenHand false) none = .offen ∧ koerperschaftHaftet .anderer none = .nein := by decide

/-- **Versicherung direkt klagen:** Das geht bei einer Pflichtversicherung, soweit der Vertrag den Schaden deckt. Bei einer freiwilligen ist es nur für Vorarlberg entschieden. -/
theorem versicherung_direkt_klagen :
    versicherungKlagen .ja true false = .ja ∧ versicherungKlagen .nein true false = .nein ∧ versicherungKlagen .ja false false = .offen ∧ versicherungKlagen .ja false true = .ja ∧ versicherungKlagen .nein false false = .nein := by decide

end AustrianLawLean.KAKuG.Haftpflicht
