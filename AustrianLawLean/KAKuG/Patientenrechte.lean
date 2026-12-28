import AustrianLawLean.KAKuG.Aufnahme
import AustrianLawLean.Grundlagen.Wertung

/-!
# Rechte von Patienten im Spital: Besuch, Auskunft, Kosten (§ 5a KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 5a (`NOR40203839`).

* **Besuch:** Es muss ausreichend Besuchszeiten geben. Wird der Zustand nachhaltig schlechter, müssen Vertrauenspersonen auch außerhalb der Besuchszeiten Kontakt haben können. Auch mit Sterbenden müssen sie Kontakt pflegen können.
* **Auskunft:** Auf Wunsch erklärt ein Arzt die Behandlung, dem Patienten oder einer Vertrauensperson, möglichst verständlich und schonend.
* **Seelsorge und psychologische Hilfe:** Beides muss auf Wunsch möglich sein.
* **Kosten:** Das Spital muss Preise nennen, soweit sie bei der Aufnahme vorhersehbar sind und weder Krankenkasse noch Landesgesundheitsfonds zahlen.
* **Warteliste und Versicherung:** Wer auf einer vorgeschriebenen Warteliste für einen Eingriff steht, erfährt auf Verlangen die Wartezeit. Auf Nachfrage sagt das Spital auch, wie es haftpflichtversichert ist.
* **Grundsatzgesetz:** Der Bund verpflichtet hier die Länder, den Spitälern diese Pflichten aufzuerlegen. `ja` heißt: Das Land muss es vorsehen. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 5a gilt in dieser Fassung seit 25. Mai 2018. Frühere Zeiten sind nicht geprüft.

Aufnahme, Entlassung und die Pflicht zu Wartelisten stehen in `KAKuG/Aufnahme.lean`, die Krankengeschichte in `KAKuG/Krankengeschichte.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `KAKuG §5a`. Kein Treffer.

## Zweifel

* **„Unter Beachtung des Anstaltszwecks und des Leistungsangebotes“:** Die Rechte nach Abs 1 gelten in diesem Rahmen. Wie weit er sie im einzelnen Haus einschränkt, sagt das Gesetz nicht.
* **Sterbende außerhalb der Besuchszeiten:** Z 9 nennt keine Besuchszeiten, nur Z 4 bei nachhaltiger Verschlechterung. Das Modell versteht das Sterben als eine solche Verschlechterung und kommt deshalb zu `ja`.
* **Wartezeit ohne vorgeschriebene Warteliste:** Abs 3 meint mit „den Eingriff“ den Eingriff auf der Warteliste nach Abs 2. Für andere Eingriffe ist die Auskunft `offen`.
* **Besuch außerhalb der Besuchszeiten ohne schweren Verlauf:** Das Gesetz sagt dazu nichts, das Ergebnis ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p5a/abs1/satz1: Einleitung, Auftrag an die Länder.
* @nicht-modelliert 10010285/p5a/abs1/z10: üblicher Lebensrhythmus, nur „möglichst“.
* @nicht-modelliert 10010285/p5a/abs1/z11: kindergerechte Räume, nur „möglichst“.
* @nicht-modelliert 10010285/p5a/abs2/satz2: Ablauf der Wartelisten, Sache der Länder.
* @nicht-modelliert 10010285/p5a/abs3/satz2: Auskunft auf elektronischem Weg, nur „tunlichst“.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 5a KAKuG: Besuch, Auskunft, Seelsorge, Preise und Wartezeit im Spital | `besuch_ausserhalb_der_besuchszeit`, `preise_vor_der_aufnahme`, `warteliste_ab_vier_wochen`

namespace AustrianLawLean.KAKuG.Patientenrechte

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Worum ein Patient oder seine Vertrauensperson bittet. -/
inductive Anliegen where
  /-- Informationen über die eigenen Rechte. -/
  | rechte
  | krankengeschichteEinsehen
  /-- Aufklärung über Behandlungen und Risken, Mitentscheiden. -/
  | aufklaerungUndMitentscheiden
  /-- Verständliche Auskunft durch einen Arzt, der selbständig arbeiten darf. `aufWunschDesPatienten`: Er will das, auch wenn die Vertrauensperson die Auskunft bekommt. -/
  | auskunftDurchArzt (aufWunschDesPatienten : Bool)
  /-- Besuch durch eine Vertrauensperson außerhalb der Besuchszeiten. -/
  | besuchAusserhalbDerZeiten (nachhaltigeVerschlechterung sterbend : Bool)
  | seelsorge
  | psychologischeHilfe
  /-- Schutz der Intimsphäre im Mehrbettzimmer. -/
  | intimsphaere
  /-- Ein Arzt für allgemeine medizinische Anliegen, neben den Fachärzten. -/
  | arztFuerAllgemeines
  /-- Wartezeit für einen Eingriff. `vorgemerkt`: Die Person ist dafür vorgemerkt. `regime`: ob für den Eingriff eine Warteliste nach Abs 2 vorgeschrieben ist. -/
  | wartezeit (vorgemerkt : Bool) (regime : Aufnahme.Wartelistenregime)
  /-- Preise. `andereZahlen`: Die Leistungen werden über den Landesgesundheitsfonds abgerechnet oder von einem inländischen Träger der Sozialversicherung oder Krankenfürsorge übernommen. -/
  | preise (vorhersehbar andereZahlen : Bool)
  /-- Auskunft über die Haftpflichtversicherung des Spitals. -/
  | haftpflichtversicherung
  deriving DecidableEq, Repr

/-- § 5a Abs 1, 3, 4 und 5: Muss das Land die Spitäler dazu verpflichten?
    * @key 10010285/p5a/abs1/z1
    * @key 10010285/p5a/abs1/z2
    * @key 10010285/p5a/abs1/z3
    * @key 10010285/p5a/abs1/z4
    * @key 10010285/p5a/abs1/z5
    * @key 10010285/p5a/abs1/z6
    * @key 10010285/p5a/abs1/z7
    * @key 10010285/p5a/abs1/z8
    * @key 10010285/p5a/abs1/z9
    * @key 10010285/p5a/abs3/satz1
    * @key 10010285/p5a/abs4
    * @key 10010285/p5a/abs5 -/
def vorgeschrieben : Anliegen → Wertung
  | .rechte | .krankengeschichteEinsehen | .aufklaerungUndMitentscheiden | .seelsorge | .psychologischeHilfe | .intimsphaere | .arztFuerAllgemeines | .haftpflichtversicherung => .ja
  | .auskunftDurchArzt gewuenscht => if gewuenscht then .ja else .offen
  | .wartezeit vorgemerkt regime => if vorgemerkt && regime = .vorgeschrieben then .ja else .offen
  | .besuchAusserhalbDerZeiten verschlechterung sterbend => if verschlechterung || sterbend then .ja else .offen
  | .preise vorhersehbar andereZahlen => ofBool (vorhersehbar && !andereZahlen)

/-- **Besuch in der Nacht:** Bei einer nachhaltigen Verschlechterung oder beim Sterben muss er möglich sein. -/
theorem besuch_ausserhalb_der_besuchszeit :
    vorgeschrieben (.besuchAusserhalbDerZeiten true false) = .ja ∧ vorgeschrieben (.besuchAusserhalbDerZeiten false true) = .ja ∧ vorgeschrieben (.besuchAusserhalbDerZeiten false false) = .offen := by decide

/-- **Preise vor der Aufnahme:** Das Spital muss sie nennen, wenn sie vorhersehbar sind und niemand anderer zahlt. -/
theorem preise_vor_der_aufnahme :
    vorgeschrieben (.preise true false) = .ja ∧ vorgeschrieben (.preise false false) = .nein ∧ vorgeschrieben (.preise true true) = .nein := by decide

/-- **Auskunft an Angehörige:** Die Vertrauensperson bekommt sie, wenn der Patient es wünscht. Ohne seinen Wunsch gibt dieser Paragraf sie nicht. -/
theorem auskunft_auf_wunsch :
    vorgeschrieben (.auskunftDurchArzt true) = .ja ∧ vorgeschrieben (.auskunftDurchArzt false) = .offen := by decide

/-- **Ohne weitere Bedingung:** Information über Rechte, Einsicht, Aufklärung, Seelsorge, psychologische Hilfe, Intimsphäre, ein Arzt für allgemeine Anliegen und Auskunft über die Versicherung. -/
theorem rechte_ohne_bedingung :
    [Anliegen.rechte, .krankengeschichteEinsehen, .aufklaerungUndMitentscheiden, .seelsorge, .psychologischeHilfe, .intimsphaere, .arztFuerAllgemeines, .haftpflichtversicherung].all (fun a => vorgeschrieben a == .ja) = true := by decide

/-- **Wartezeit erfahren:** Wer in der Orthopädie für eine geplante Operation vorgemerkt ist und länger als vier Wochen wartet, erfährt die Wartezeit auf Verlangen. Ohne vorgeschriebene Warteliste ist es `offen`. -/
theorem wartezeit_auf_verlangen :
    vorgeschrieben (.wartezeit true (Aufnahme.wartelistenregime .orthopaedie true 29)) = .ja ∧ vorgeschrieben (.wartezeit false (Aufnahme.wartelistenregime .orthopaedie true 29)) = .offen ∧ vorgeschrieben (.wartezeit true (Aufnahme.wartelistenregime .anderes true 100)) = .offen := by decide

/-- **Warteliste:** Öffentliche und private gemeinnützige Spitäler, für die das nach Zweck und Angebot in Betracht kommt, müssen sie für geplante Operationen und invasive Diagnostik zumindest in Augenheilkunde, Orthopädie und Neurochirurgie führen, wenn man länger als vier Wochen wartet (`Aufnahme.wartelistenregime`).
    * @key 10010285/p5a/abs2/satz1 -/
theorem warteliste_ab_vier_wochen :
    Aufnahme.wartelistenregime .augenheilkunde true 29 = .vorgeschrieben ∧ Aufnahme.wartelistenregime .augenheilkunde true 28 = .vomGrundsatzgesetzNichtVorgeschrieben := by decide

end AustrianLawLean.KAKuG.Patientenrechte
