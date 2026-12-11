import AustrianLawLean.VerG.Organe
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vereinsgründung: Errichtungsanzeige, Erklärung, Fristen, Auflösung (§§ 11, 12, 13, 14, 29, 31 VerG 2002)

Schließt an `VerG/Organe.lean` an (dort `entstanden` mit ganzen Wochen und `behoerdlichAufloesbar` mit `Bool`).
Hier: die Errichtungsanzeige, die Erklärung „Gründung nicht gestattet“ als Wertung, die Fristen tagesgenau
nach den Fristenbausteinen (`AVG.Fristen`), die behördliche Auflösung als Wertung und die Strafe.

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. VerG 2002 (Gesetzesnummer 20001917): § 11 (`NOR40239112`), § 12
(`NOR40154777`), § 13 (`NOR40154778`), § 14 (`NOR40029825`), § 29 (`NOR40029840`), § 31 (`NOR40202722`).

Zitate:
* **§ 11 Abs 1 VerG:** „Die Errichtung eines Vereins (§ 2 Abs. 1) ist der Vereinsbehörde von den Gründern oder
  den bereits bestellten organschaftlichen Vertretern unter Angabe ihres Namens, ihres Geburtsdatums, ihres
  Geburtsorts und ihrer für Zustellungen maßgeblichen Anschrift (§ 2 Z 4 Zustellgesetz, BGBl. Nr. 200/1982) mit
  einem Exemplar der vereinbarten Statuten schriftlich anzuzeigen.“ **Abs 2:** „Besteht der in den Statuten
  umschriebene Vereinszweck in der Ausübung eines Kultus, hat die Vereinsbehörde die Statuten unverzüglich an
  den Bundeskanzler zu übermitteln.“
* **§ 12 VerG:** „(1) Die Vereinsbehörde hat bei Vorliegen der Voraussetzungen des Art. 11 Abs. 2 der
  Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, mit Bescheid zu
  erklären, dass die Gründung eines Vereins nicht gestattet wird, wenn der Verein nach seinem Zweck, seinem Namen
  oder seiner Organisation gesetzwidrig wäre. (2) Eine Erklärung gemäß Abs. 1 muss ohne unnötigen Aufschub,
  spätestens aber binnen vier Wochen nach Einlangen der Errichtungsanzeige bei der zuständigen Vereinsbehörde
  schriftlich und unter Angabe der Gründe erfolgen. (3) Ergibt eine erste Prüfung der vorgelegten Statuten
  Anhaltspunkte dafür, dass der Verein nach seinem Zweck, seinem Namen oder seiner Organisation gesetzwidrig sein
  könnte, so kann die Vereinsbehörde, wenn dies zur Prüfung dieser Fragen im Interesse eines ordnungsgemäßen
  Ermittlungsverfahrens notwendig ist, die in Abs. 2 angeführte Frist mit Bescheid auf längstens sechs Wochen
  verlängern. (4) Ein Bescheid gemäß Abs. 3 muss ohne unnötigen Aufschub schriftlich und unter Angabe der Gründe
  erlassen werden. Einer gegen einen solchen Bescheid erhobenen Beschwerde kommt keine aufschiebende Wirkung zu.
  (5) Ein Bescheid gemäß Abs. 1 gilt hinsichtlich der in Abs. 2 angeführten und allenfalls gemäß Abs. 3
  verlängerten Frist auch dann als rechtzeitig erlassen, wenn seine Zustellung innerhalb dieser Frist an der in
  der Errichtungsanzeige angegebenen Abgabestelle versucht worden ist.“
* **§ 13 VerG:** „(1) Ergeht binnen vier, im Fall einer Verlängerung gemäß § 12 Abs. 3 binnen längstens sechs
  Wochen nach Einlangen der Errichtungsanzeige keine Erklärung gemäß § 12 Abs. 1, so gilt das Schweigen der
  Vereinsbehörde als Einladung zur Aufnahme der Vereinstätigkeit. Der mit Fristablauf entstandene Verein (§ 2
  Abs. 1) kann seine Tätigkeit beginnen. […] (2) Schon vor Fristablauf kann an die Anzeiger mit Bescheid eine
  ausdrückliche Einladung zur Aufnahme der Vereinstätigkeit ergehen, sobald die Vereinsbehörde zu einer Erklärung
  gemäß § 12 Abs. 1 keinen Anlass sieht.“
* **§ 14 VerG:** „(1) Die §§ 1 bis 13 gelten sinngemäß auch für Statutenänderungen. […] (2) Der Verein hat alle
  seine organschaftlichen Vertreter unter Angabe ihrer statutengemäßen Funktion, ihres Namens, ihres
  Geburtsdatums, ihres Geburtsorts und ihrer für Zustellungen maßgeblichen Anschrift sowie des Beginns ihrer
  Vertretungsbefugnis jeweils binnen vier Wochen nach ihrer Bestellung der Vereinsbehörde bekannt zu geben.
  (3) Der Verein hat der Vereinsbehörde auch jede Änderung seiner für Zustellungen maßgeblichen Anschrift binnen
  vier Wochen mitzuteilen.“
* **§ 29 Abs 1 VerG:** „Jeder Verein kann unbeschadet des Falls nach § 2 Abs. 3 bei Vorliegen der
  Voraussetzungen des Art. 11 Abs. 2 der Europäischen Konvention zum Schutze der Menschenrechte und
  Grundfreiheiten, BGBl. Nr. 210/1958, mit Bescheid aufgelöst werden, wenn er gegen Strafgesetze verstößt, seinen
  statutenmäßigen Wirkungskreis überschreitet oder überhaupt den Bedingungen seines rechtlichen Bestands nicht
  mehr entspricht.“
* **§ 31 VerG** (Auszug): „Wer 1. die Errichtung eines Vereins vor Aufnahme einer über die Vereinbarung von
  Statuten und die allfällige Bestellung der ersten organschaftlichen Vertreter hinausgehenden Vereinstätigkeit
  nicht gemäß § 11 Abs. 1 anzeigt oder 2. trotz Erklärung der Vereinsbehörde gemäß § 12 Abs. 1 eine
  Vereinstätigkeit ausübt oder auf der Grundlage geänderter Statuten fortsetzt (§ 14 Abs. 1) oder 3. nach
  rechtskräftiger Auflösung des Vereins die Vereinstätigkeit fortsetzt oder […] begeht – wenn die Tat nicht von
  den Strafgerichten zu verfolgen ist – eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde, im
  Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, von
  der Landespolizeidirektion, mit Geldstrafe bis zu 218 Euro, im Wiederholungsfall mit Geldstrafe bis zu
  726 Euro zu bestrafen.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen.

* **Kernbereich der Vereinsfreiheit.** VwGH 27. 2. 2018, Ra 2017/01/0105 (Rechtssatz
  `JWR_2017010105_20180227L02`): „Die behördliche Auflösung eines Vereins selbst (§ 29 VerG) wie auch die
  Erklärung, dass die Vereinsgründung nicht gestattet ist (§ 12 VerG), sind, so wie die Beurteilung der Frage,
  ob überhaupt ein Verein iSd Art. 11 EMRK vorliegt, Entscheidungen, die den Kernbereich der Vereinsfreiheit
  betreffen. Eingriffe sind nur zulässig, wenn sie zur Erreichung der in Art. 11 Abs. 2 EMRK genannten Ziele
  zwingend notwendig sind. Eine Entscheidung darüber obliegt (Anm: wie bisher) dem VfGH […]. Fragen des
  Eingriffs in den Kernbereich der Grundrechte auf Versammlungs- und Vereinsfreiheit betreffen sohin
  Rechtssachen, die gemäß Art. 133 Abs. 5 B-VG (nach wie vor) von der Zuständigkeit des VwGH ausgeschlossen
  sind“. Dasselbe Ergebnis später etwa in VwGH 9. 11. 2020, Ra 2020/01/0370 (Rechtssatz
  `JWR_2020010370_20201109L01`).
* **Kein Rechtsanspruch auf Untersagung.** VwGH 20. 1. 2004, 2003/01/0611 (Rechtssatz
  `JWR_2003010611_20040120X01`): „auf die Untersagung eines Vereins [habe] niemand einen Rechtsanspruch“; die
  Maßnahme „diene nicht den Interessen Einzelner, sondern dem öffentlichen Interesse“; „Subjektive Rechte eines
  Einzelnen seien von diesem selbst gegenüber dem Verein geltend zu machen“. (Der Rechtssatz gibt die
  Auffassung des Schrifttums wieder, auf die der VwGH sich stützt.)

## Befunde

* **Frist tagesgenau (`entstanden_*`, `erklaerung_frist_grenzen`):** Die Frist beträgt vier, bei Verlängerung sechs
  Wochen ab Einlangen und endet am gleichen Wochentag (§ 32 Abs 2 AVG). Eine Erklärung am letzten Tag ist
  rechtzeitig, am Tag danach nicht mehr; der Verein entsteht erst mit dem Ablauf, also frühestens am Tag nach dem
  Fristende (`entstanden_grenze`). Die Bool-Fassung `Organe.entstanden` zählt ganze Wochen; die Brücke
  `bruecke_organe` zeigt, dass beide übereinstimmen, wenn man in ganzen Wochen seit dem Einlangen rechnet
  (der Tag des Einlangens wird nicht mitgezählt).
* **Zustellversuch (`rechtzeitige_erklaerung_*`):** Ein Bescheid gilt als rechtzeitig, wenn die Zustellung
  innerhalb der Frist an der angegebenen Abgabestelle versucht wurde (§ 12 Abs 5), auch wenn der Bescheid
  später zugestellt wird; eine Erklärung nach der Frist nützt nichts.
* **Erklärung (`erklaerung_*`):** `geboten`, wenn ein Gesetzwidrigkeitsgrund feststeht und die Voraussetzungen
  des Art 11 Abs 2 EMRK `ja` sind; `keinGrund`, wenn einer von beiden verneint ist; sonst `offen`. Ohne die
  Voraussetzungen des Art 11 Abs 2 gibt es nie eine Erklärung (`erklaerung_ohne_art11_nie_geboten`).
  Niemand hat einen Rechtsanspruch auf die Untersagung eines anderen Vereins (VwGH 2003/01/0611,
  `kein_rechtsanspruch_auf_untersagung`).
* **Unvollständige Anzeige (`unvollstaendig_fristlauf_offen`):** Fehlt eine Angabe nach § 11 Abs 1, ist der
  Fristlauf `offen`, nicht `ja`: Es wurde keine Entscheidung gefunden, ob eine unvollständige Anzeige die Frist in
  Lauf setzt (der Verbesserungsauftrag nach § 13 Abs 3 AVG ist nicht geprüft).
* **Auflösung (`aufloesbarkeit_*`):** Voraussetzungen des Art 11 Abs 2 EMRK und einer der drei Gründe; bei
  entschiedenen Wertungen stimmt das Ergebnis mit `Organe.behoerdlichAufloesbar` überein
  (`aufloesbarkeit_stimmt_mit_organe_ueberein`). „Kann“ ist Ermessen: `aufloesbar` heißt nicht „muss“.
* **Meldungen (`meldung_*`):** vier Wochen ab Bestellung bzw. Änderung, am letzten Tag noch, am Tag danach nicht.
* **Strafe (`paragraph31_*`):** bis 218 Euro, im Wiederholungsfall bis 726 Euro; ein Cent mehr nicht.

**Annahmen:** (1) Die Frist des § 12 Abs 2 wird nach § 32 Abs 2 AVG gerechnet (gleicher Wochentag); ob
§ 33 Abs 2 AVG (Fristende an einem Samstag, Sonntag oder Feiertag) auf die Entscheidungsfrist der Behörde
anzuwenden ist, wurde nicht entschieden (keine Entscheidung gefunden); `fristEnde` nimmt den Kalender als
Parameter: mit leerem Kalender (`kalenderOhneFeiertage`) nur Samstag und Sonntag, wie § 33 Abs 2 AVG; wer die
Verschiebung nicht anwenden will, rechnet mit `fristEndeOhneVerschiebung`. (2) Die Meldung nach § 14 Abs 2 und 3
gilt mit Einlangen bei der Vereinsbehörde als bewirkt (strenge Lesart; ob § 33 Abs 3 AVG den Postlauf
ausnimmt, wurde nicht geprüft). (3) Die Errichtungsanzeige gilt als eingelangt am Tag des Einlangens; der
Zeitpunkt innerhalb des Tages spielt keine Rolle. (4) Die Wertungen (gesetzwidrig, Voraussetzungen des Art 11
Abs 2 EMRK, Verstoß gegen Strafgesetze usw.) sind Eingabe; Voreinstellung `offen`. (5) Von den Angaben des § 11
  Abs 1 prüft `Errichtungsanzeige.vollstaendig` nur die des Satzes 1; die Funktion und der Zeitpunkt der Bestellung
  bereits bestellter Vertreter (Satz 2) und die Anschrift des Vereins (Satz 3) sind nicht modelliert. Ein
  `vollstaendig = true` heißt daher nur „nach Satz 1 vollständig“, und `fristLaeuft = .ja` kann zu optimistisch
  sein.

## Nicht modelliert

* § 11 Abs 2 (Prüfung durch den Bundeskanzler bei Kultusvereinen; die Frist läuft dabei weiter, das Gesetz sagt
  nichts anderes), die Abschrift der Statuten und der Registerauszug (§ 13 Abs 1 Satz 3), § 29 Abs 2 bis 4
  (Register, Sicherung und Abwicklung des Vermögens).
* Die Verhältnismäßigkeit der Erklärung und der Auflösung im Einzelfall (Art 11 Abs 2 EMRK: „zwingend notwendig“,
  Kernbereich, VfGH); siehe `StGG/Art12.lean` für die Eingriffsprüfung.
* § 2 Abs 3 VerG (Auflösung wegen Nichtaufnahme der Tätigkeit), § 31 Z 4 und 5 und die Klausel „wenn die Tat
  nicht von den Strafgerichten zu verfolgen ist“ (`strafbarNachParagraph31 = false` heißt nur: nach Z 1 bis 3
  nicht erfüllt, nicht „straflos“).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VerG.Gruendung

open Grundlagen.Wertung AVG.Fristen

/-! ## § 11: Errichtungsanzeige -/

/-- Die Errichtungsanzeige nach § 11 Abs 1. Alle Angaben sind Tatsachen. -/
structure Errichtungsanzeige where
  /-- Tag des Einlangens bei der Vereinsbehörde. -/
  einlangen : Tag
  /-- schriftlich. -/
  schriftlich : Bool
  /-- Name der Anzeiger. -/
  name : Bool
  /-- Geburtsdatum. -/
  geburtsdatum : Bool
  /-- Geburtsort. -/
  geburtsort : Bool
  /-- für Zustellungen maßgebliche Anschrift. -/
  anschrift : Bool
  /-- ein Exemplar der vereinbarten Statuten. -/
  statuten : Bool
  deriving Repr

/-- § 11 Abs 1: alle Angaben vorhanden. -/
def Errichtungsanzeige.vollstaendig (a : Errichtungsanzeige) : Bool :=
  a.schriftlich && a.name && a.geburtsdatum && a.geburtsort && a.anschrift && a.statuten

/-- Läuft die Frist des § 12 Abs 2 ab Einlangen? Bei vollständiger Anzeige `ja`; bei unvollständiger `offen`
    (keine Entscheidung gefunden; nicht `nein` und nicht `ja`). -/
def Errichtungsanzeige.fristLaeuft (a : Errichtungsanzeige) : Wertung :=
  if a.vollstaendig then .ja else .offen

/-- Eine unvollständige Anzeige lässt den Fristlauf offen, nie `ja`. -/
theorem unvollstaendig_fristlauf_offen (a : Errichtungsanzeige) (h : a.vollstaendig = false) :
    a.fristLaeuft = .offen := by
  simp [Errichtungsanzeige.fristLaeuft, h]

/-! ## §§ 12, 13: Fristen -/

/-- Die Frist in Wochen: vier (§ 12 Abs 2), bei Verlängerung nach Abs 3 sechs („längstens“). -/
def fristWochen (verlaengert : Bool) : Nat := if verlaengert then 6 else 4

/-- Ein Kalender, in dem nur Samstag und Sonntag frei sind. -/
def kalenderOhneFeiertage : Kalender := { freieTage := [], keineFeiertage := [] }

/-- Das Ende der Frist: nach § 32 Abs 2 AVG der gleiche Wochentag, `fristWochen` Wochen nach dem Einlangen, mit der
    Verschiebung nach § 33 Abs 2 AVG im Kalender `k` (Annahme 1). -/
def fristEnde (k : Kalender) (einlangen : Tag) (verlaengert : Bool) : Tag :=
  fristEndeWochen k einlangen (fristWochen verlaengert)

/-- Das Ende der Frist ohne Verschiebung (nur § 32 Abs 2 AVG). -/
def fristEndeOhneVerschiebung (einlangen : Tag) (verlaengert : Bool) : Tag :=
  einlangen + 7 * fristWochen verlaengert

/-- § 12 Abs 2, 5: Die Erklärung ist rechtzeitig, wenn der Bescheid spätestens am Fristende erlassen wurde oder
    spätestens am Fristende an der in der Anzeige angegebenen Abgabestelle zuzustellen versucht wurde. -/
def erklaerungRechtzeitig (k : Kalender) (einlangen : Tag) (verlaengert : Bool) (erlassen : Tag)
    (zustellversuch : Option Tag) : Bool :=
  decide (erlassen ≤ fristEnde k einlangen verlaengert) ||
    (match zustellversuch with
     | some z => decide (z ≤ fristEnde k einlangen verlaengert)
     | none => false)

/-- § 2 Abs 1 Satz 3, § 13: Der Verein ist am Tag `heute` entstanden, wenn die Gründung nicht untersagt wurde
    und entweder eine ausdrückliche Einladung durch Bescheid ergangen ist (Abs 2) oder die Frist abgelaufen ist,
    also `heute` nach dem Fristende liegt. -/
def entstanden (k : Kalender) (einlangen : Tag) (verlaengert untersagt einladungDurchBescheid : Bool)
    (heute : Tag) : Bool :=
  !untersagt && (einladungDurchBescheid || decide (fristEnde k einlangen verlaengert < heute))

/-- Hilfssatz: Nach ganzen Wochen im gleichen Wochentag bleibt der Wochentag. -/
theorem wochentag_nach_wochen (t n : Nat) : wtNr (t + 7 * n) = wtNr t := by
  unfold wtNr
  omega

/-- Hilfssatz: Ohne Feiertage endet die Frist an einem Werktag (Mo bis Fr) als Einlangetag am gleichen
    Wochentag, ohne Verschiebung. -/
theorem fristEnde_werktag (einlangen : Tag) (v : Bool) (h : wtNr einlangen < 5) :
    fristEnde kalenderOhneFeiertage einlangen v = einlangen + 7 * fristWochen v := by
  have h1 : wtNr (einlangen + 7 * fristWochen v) < 5 := by rw [wochentag_nach_wochen]; exact h
  have h2 : frei kalenderOhneFeiertage (einlangen + 7 * fristWochen v) = false := by
    simp [frei, kalenderOhneFeiertage]
    omega
  unfold fristEnde fristEndeWochen
  exact werktag_bleibt _ 13 _ h2

/-- **Grenzen der Erklärung:** Wer an einem Werktag Einlangen hat, kann am letzten Tag der Frist noch rechtzeitig
    erklären, am Tag danach nicht mehr (vier und sechs Wochen). -/
theorem erklaerung_frist_grenzen (einlangen : Tag) (h : wtNr einlangen < 5) (v : Bool) :
    erklaerungRechtzeitig kalenderOhneFeiertage einlangen v (einlangen + 7 * fristWochen v) none = true ∧
    erklaerungRechtzeitig kalenderOhneFeiertage einlangen v (einlangen + 7 * fristWochen v + 1) none = false := by
  have he := fristEnde_werktag einlangen v h
  simp [erklaerungRechtzeitig, he]

/-- **Grenzen der Entstehung:** Am letzten Tag der Frist ist der Verein noch nicht entstanden, am Tag danach
    schon (ohne Untersagung und ohne frühere Einladung). -/
theorem entstanden_grenze (einlangen : Tag) (h : wtNr einlangen < 5) (v : Bool) :
    entstanden kalenderOhneFeiertage einlangen v false false (einlangen + 7 * fristWochen v) = false ∧
    entstanden kalenderOhneFeiertage einlangen v false false (einlangen + 7 * fristWochen v + 1) = true := by
  have he := fristEnde_werktag einlangen v h
  simp [entstanden, he]

/-- Vier Wochen beginnen mit dem Einlangen am Montag: am Montag nach vier Wochen ist die Frist noch offen
    (Fristende), der Verein entsteht am Dienstag. Sechs Wochen bei Verlängerung. -/
theorem entstanden_beispiele (montag : Tag) (h : wtNr montag = 0) :
    entstanden kalenderOhneFeiertage montag false false false (montag + 28) = false ∧
    entstanden kalenderOhneFeiertage montag false false false (montag + 29) = true ∧
    entstanden kalenderOhneFeiertage montag true false false (montag + 42) = false ∧
    entstanden kalenderOhneFeiertage montag true false false (montag + 43) = true := by
  have h1 := entstanden_grenze montag (by omega) false
  have h2 := entstanden_grenze montag (by omega) true
  simp [fristWochen] at h1 h2
  refine ⟨h1.1, h1.2, ?_, ?_⟩
  · exact h2.1
  · simpa using h2.2

/-- Die Einladung durch Bescheid (§ 13 Abs 2) lässt den Verein schon vor Fristablauf entstehen, die Untersagung
    nie. -/
theorem einladung_und_untersagung (k : Kalender) (einlangen : Tag) (v : Bool) (heute : Tag) :
    entstanden k einlangen v false true heute = true ∧ entstanden k einlangen v true true heute = false ∧
    entstanden k einlangen v true false heute = false := by
  simp [entstanden]

/-- **Brücke zu `Organe.entstanden`:** Bei Einlangen an einem Werktag und ohne Feiertage stimmt die tagesgenaue Fassung
    mit der Fassung in ganzen Wochen überein, wenn die Wochen seit dem Einlangen gezählt werden, ohne den Tag
    des Einlangens mitzuzählen: `(heute - einlangen - 1) / 7`. -/
theorem bruecke_organe (einlangen heute : Nat) (h : wtNr einlangen < 5) (v : Bool) :
    entstanden kalenderOhneFeiertage einlangen v false false heute =
      Organe.entstanden ((heute - einlangen - 1) / 7) v false false := by
  have he := fristEnde_werktag einlangen v h
  cases v
  · simp [entstanden, Organe.entstanden, he, fristWochen]
    change einlangen + 28 < heute ↔ 4 ≤ (heute - einlangen - 1) / 7
    omega
  · simp [entstanden, Organe.entstanden, he, fristWochen]
    change einlangen + 42 < heute ↔ 6 ≤ (heute - einlangen - 1) / 7
    omega

/-- Mit Zustellversuch innerhalb der Frist gilt die Erklärung als rechtzeitig, auch wenn der Bescheid erst
    danach erlassen oder zugestellt wurde (§ 12 Abs 5). -/
theorem rechtzeitige_erklaerung_zustellversuch (k : Kalender) (einlangen : Tag) (v : Bool) (erlassen z : Tag)
    (hz : z ≤ fristEnde k einlangen v) :
    erklaerungRechtzeitig k einlangen v erlassen (some z) = true := by
  simp [erklaerungRechtzeitig, hz]

/-- Liegen Erlassung und Zustellversuch nach dem Fristende, ist die Erklärung nicht rechtzeitig. -/
theorem erklaerung_nach_frist_zu_spaet (k : Kalender) (einlangen : Tag) (v : Bool) (erlassen z : Tag)
    (h1 : fristEnde k einlangen v < erlassen) (h2 : fristEnde k einlangen v < z) :
    erklaerungRechtzeitig k einlangen v erlassen (some z) = false := by
  unfold erklaerungRechtzeitig
  have a1 : decide (erlassen ≤ fristEnde k einlangen v) = false := by simp; omega
  have a2 : decide (z ≤ fristEnde k einlangen v) = false := by simp; omega
  simp [a1, a2]

/-! ## § 12 Abs 1: Erklärung, dass die Gründung nicht gestattet wird -/

/-- Die Gründe der Erklärung. Alle Wertungen haben die Voreinstellung `offen`. -/
structure Gesetzwidrigkeit where
  /-- Der Verein wäre „nach seinem Zweck“ gesetzwidrig. -/
  zweck : Wertung := .offen
  /-- … „seinem Namen“ … -/
  name : Wertung := .offen
  /-- … „seiner Organisation“ … -/
  organisation : Wertung := .offen
  /-- Die Voraussetzungen des Art 11 Abs 2 EMRK liegen vor (Eingriff zwingend notwendig). -/
  art11Abs2 : Wertung := .offen
  deriving Repr

/-- Der Verein wäre nach Zweck, Namen oder Organisation gesetzwidrig (Kleene-„oder“). -/
def Gesetzwidrigkeit.wuerdeGesetzwidrigSein (g : Gesetzwidrigkeit) : Wertung :=
  Wertung.oder (Wertung.oder g.zweck g.name) g.organisation

/-- Ergebnis nach § 12 Abs 1: `geboten` („hat … zu erklären“), `keinGrund` oder `offen`. -/
inductive Erklaerung where
  | geboten
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 1: Gesetzwidrigkeit und Voraussetzungen des Art 11 Abs 2 EMRK. -/
def erklaerung (g : Gesetzwidrigkeit) : Erklaerung :=
  match Wertung.und g.wuerdeGesetzwidrigSein g.art11Abs2 with
  | .ja => .geboten
  | .nein => .keinGrund
  | .offen => .offen

/-- Ohne die Voraussetzungen des Art 11 Abs 2 EMRK gibt es nie eine Erklärung, wie gesetzwidrig der Verein
    auch wäre (VwGH Ra 2017/01/0105: Eingriff nur, wenn zwingend notwendig). -/
theorem erklaerung_ohne_art11_nie_geboten (g : Gesetzwidrigkeit) (h : g.art11Abs2 = .nein) :
    erklaerung g = .keinGrund := by
  cases hg : g.wuerdeGesetzwidrigSein <;> simp [erklaerung, hg, h, Wertung.und]

/-- Ein verneinter Gesetzwidrigkeitsgrund (alle drei `nein`) gibt keinen Grund zur Erklärung, auch wenn Art 11
    Abs 2 offen ist. -/
theorem erklaerung_ohne_gesetzwidrigkeit (w : Wertung) :
    erklaerung { zweck := .nein, name := .nein, organisation := .nein, art11Abs2 := w } = .keinGrund := by
  cases w <;> rfl

/-- Alle drei Ausgänge werden erreicht; ein offener Grund bleibt offen. -/
theorem erklaerung_alle_ausgaenge :
    erklaerung { zweck := .ja, art11Abs2 := .ja } = .geboten ∧
    erklaerung { zweck := .nein, name := .nein, organisation := .nein, art11Abs2 := .ja } = .keinGrund ∧
    erklaerung { zweck := .ja } = .offen ∧
    erklaerung {} = .offen := by
  decide

/-- Niemand hat einen Rechtsanspruch darauf, dass einem anderen Verein die Gründung untersagt wird (VwGH
    2003/01/0611, gibt die Ansicht des Schrifttums wieder): Die Maßnahme dient dem öffentlichen Interesse, nicht
    dem Einzelnen. **Setzung des Modells:** die Funktion ist konstant `.nein`. -/
def rechtsanspruchAufUntersagung (_betroffenerDritter : Bool) : Wertung := .nein

/-- Auch ein betroffener Dritter hat keinen Rechtsanspruch (folgt aus der Setzung, kein eigener Beweis der
    Rechtslage). -/
theorem kein_rechtsanspruch_auf_untersagung (b : Bool) : rechtsanspruchAufUntersagung b = .nein := rfl

/-! ## § 14: Meldungen binnen vier Wochen -/

/-- § 14 Abs 2 und 3: Die Meldung (Bestellung eines organschaftlichen Vertreters, Änderung der Anschrift) ist
    binnen vier Wochen zu erstatten; sie ist rechtzeitig, wenn sie spätestens am Fristende einlangt (Annahme 2). -/
def meldungRechtzeitig (k : Kalender) (anlass einlangen : Tag) : Bool :=
  decide (einlangen ≤ fristEndeWochen k anlass 4)

/-- Grenzen: Bei Anlass an einem Werktag ist die Meldung 28 Tage später noch rechtzeitig, 29 Tage später nicht. -/
theorem meldung_grenze (t : Tag) (h : wtNr t < 5) :
    meldungRechtzeitig kalenderOhneFeiertage t (t + 28) = true ∧
    meldungRechtzeitig kalenderOhneFeiertage t (t + 29) = false := by
  have he := fristEnde_werktag t false h
  simp [fristEnde, fristWochen] at he
  simp [meldungRechtzeitig, he]

/-! ## § 29 Abs 1: behördliche Auflösung -/

/-- Die Gründe der Auflösung. Alle Wertungen haben die Voreinstellung `offen`. -/
structure Aufloesungsgrund where
  /-- Der Verein verstößt gegen Strafgesetze. -/
  strafgesetzVerstoss : Wertung := .offen
  /-- Er überschreitet seinen statutenmäßigen Wirkungskreis. -/
  wirkungskreisUeberschritten : Wertung := .offen
  /-- Er entspricht „überhaupt den Bedingungen seines rechtlichen Bestands nicht mehr“. -/
  bedingungenEntfallen : Wertung := .offen
  /-- Die Voraussetzungen des Art 11 Abs 2 EMRK liegen vor. -/
  art11Abs2 : Wertung := .offen
  deriving Repr

/-- Ergebnis nach § 29 Abs 1: `aufloesbar` („kann … aufgelöst werden“, Ermessen), `nichtAufloesbar`, `offen`. -/
inductive Aufloesbarkeit where
  | aufloesbar
  | nichtAufloesbar
  | offen
  deriving DecidableEq, Repr

/-- Einer der drei Gründe (Kleene-„oder“). -/
def Aufloesungsgrund.grund (a : Aufloesungsgrund) : Wertung :=
  Wertung.oder (Wertung.oder a.strafgesetzVerstoss a.wirkungskreisUeberschritten) a.bedingungenEntfallen

/-- § 29 Abs 1: Voraussetzungen des Art 11 Abs 2 EMRK und einer der drei Gründe. -/
def aufloesbarkeit (a : Aufloesungsgrund) : Aufloesbarkeit :=
  match Wertung.und a.art11Abs2 a.grund with
  | .ja => .aufloesbar
  | .nein => .nichtAufloesbar
  | .offen => .offen

/-- Der Aufruf mit entschiedenen Werten aus `Organe.behoerdlichAufloesbar`. -/
def Aufloesungsgrund.ofBool (art11 strafgesetz wirkungskreis bedingungen : Bool) : Aufloesungsgrund :=
  { strafgesetzVerstoss := Wertung.ofBool strafgesetz, wirkungskreisUeberschritten := Wertung.ofBool wirkungskreis,
    bedingungenEntfallen := Wertung.ofBool bedingungen, art11Abs2 := Wertung.ofBool art11 }

/-- Brücke: Bei entschiedenen Wertungen stimmt das Ergebnis mit der Bool-Fassung `Organe.behoerdlichAufloesbar`
    überein. -/
theorem aufloesbarkeit_stimmt_mit_organe_ueberein (a s w b : Bool) :
    aufloesbarkeit (Aufloesungsgrund.ofBool a s w b) =
      if Organe.behoerdlichAufloesbar a s w b then .aufloesbar else .nichtAufloesbar := by
  cases a <;> cases s <;> cases w <;> cases b <;> rfl

/-- Ohne die Voraussetzungen des Art 11 Abs 2 EMRK nie auflösbar, wie schwer der Verstoß auch ist. -/
theorem aufloesbarkeit_ohne_art11 (a : Aufloesungsgrund) (h : a.art11Abs2 = .nein) :
    aufloesbarkeit a = .nichtAufloesbar := by
  cases hg : a.grund <;> simp [aufloesbarkeit, hg, h, Wertung.und]

/-- Ein offener Grund bleibt offen, auch wenn Art 11 Abs 2 `ja` ist: Es gibt keine Auflösung auf Verdacht. -/
theorem aufloesbarkeit_offener_grund :
    aufloesbarkeit { art11Abs2 := .ja } = .offen ∧
    aufloesbarkeit { strafgesetzVerstoss := .ja, art11Abs2 := .ja } = .aufloesbar ∧
    aufloesbarkeit { strafgesetzVerstoss := .nein, wirkungskreisUeberschritten := .nein,
                     bedingungenEntfallen := .nein, art11Abs2 := .offen } = .nichtAufloesbar := by
  decide

/-! ## § 31: Strafe -/

/-- § 31: Geldstrafe bis 218 Euro (21 800 Cent), im Wiederholungsfall bis 726 Euro (72 600 Cent). -/
def paragraph31HoechstCent (wiederholung : Bool) : Nat := if wiederholung then 72600 else 21800

/-- Ob die Geldstrafe in Cent im Rahmen liegt. -/
def paragraph31Erlaubt (wiederholung : Bool) (cent : Nat) : Bool :=
  decide (cent ≤ paragraph31HoechstCent wiederholung)

/-- Die Tatsachen für § 31 Z 1 bis 3. -/
structure Vereinstaetigkeit where
  /-- Es besteht eine über die Vereinbarung der Statuten und die Bestellung der ersten Vertreter hinausgehende
      Tätigkeit. -/
  ueberStatutenHinaus : Bool
  /-- Die Errichtung wurde angezeigt (§ 11 Abs 1). -/
  angezeigt : Bool
  /-- Es ist eine Erklärung nach § 12 Abs 1 ergangen. -/
  erklaerungErgangen : Bool
  /-- Der Verein ist tätig. -/
  taetig : Bool
  /-- Der Verein wurde rechtskräftig aufgelöst. -/
  rechtskraeftigAufgeloest : Bool
  deriving Repr

/-- § 31 Z 1 bis 3: Tätigkeit ohne Anzeige, trotz Erklärung oder nach rechtskräftiger Auflösung. `true` heißt: nach
    Z 1 bis 3 erfüllt; `false` heißt nur, dass Z 1 bis 3 nicht erfüllt sind (Z 4 und 5 und die Subsidiarität
    gegenüber den Strafgerichten sind nicht modelliert), nicht „straflos“. -/
def strafbarNachParagraph31 (t : Vereinstaetigkeit) : Bool :=
  (t.ueberStatutenHinaus && !t.angezeigt) || (t.erklaerungErgangen && t.taetig) ||
    (t.rechtskraeftigAufgeloest && t.taetig)

/-- Der Strafrahmen: 218 Euro erlaubt, 219 nicht; im Wiederholungsfall 726 erlaubt, 727 nicht. -/
theorem paragraph31_strafrahmen :
    paragraph31Erlaubt false 21800 = true ∧ paragraph31Erlaubt false 21801 = false ∧
    paragraph31Erlaubt true 72600 = true ∧ paragraph31Erlaubt true 72601 = false := by
  decide

/-- Wer nur Statuten vereinbart und Vertreter bestellt hat, ohne darüber hinaus tätig zu sein, ist nicht
    strafbar, auch ohne Anzeige; wer tätig wird, ohne anzuzeigen, ist strafbar. -/
theorem paragraph31_beispiele :
    strafbarNachParagraph31 ⟨false, false, false, false, false⟩ = false ∧
    strafbarNachParagraph31 ⟨true, false, false, true, false⟩ = true ∧
    strafbarNachParagraph31 ⟨true, true, false, true, false⟩ = false ∧
    strafbarNachParagraph31 ⟨true, true, true, true, false⟩ = true ∧
    strafbarNachParagraph31 ⟨true, true, false, true, true⟩ = true := by
  decide

end AustrianLawLean.VerG.Gruendung
