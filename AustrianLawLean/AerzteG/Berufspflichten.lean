import AustrianLawLean.Grundlagen.Datum

/-!
# Ärztinnen und Ärzte: Fortbildung, Hilfspersonen, Übertragung von Tätigkeiten (§ 49 ÄrzteG 1998)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998,
Gesetzesnummer 10011138): § 49 (`NOR40279709`, in Kraft seit 30. Juli 2026). Eine kundgemachte künftige
Fassung gibt es nicht (Abfrage mit Fassungsdatum 1. Jänner 2028 liefert dieselbe Dokumentnummer).

Zitate:
* **§ 49 Abs 2 ÄrzteG:** „Die Ärztin/Der Arzt hat ihren/seinen Beruf persönlich und unmittelbar, auch durch
  Anwendung von Telemedizin, erforderlichenfalls in Zusammenarbeit mit anderen Ärztinnen/Ärzten und
  Vertreterinnen/Vertretern einer anderen Wissenschaft oder eines anderen Berufes, auszuüben. Zur Mithilfe
  kann sie/er sich jedoch Hilfspersonen bedienen, wenn diese nach ihren/seinen genauen Anordnungen und unter
  ihrer/seiner ständigen Aufsicht handeln.“
* **§ 49 Abs 2c ÄrzteG:** „Ärzte, die zur selbstständigen Berufsausübung berechtigt sind, haben ihre
  absolvierte Fortbildung zumindest alle fünf Jahre gegenüber der Österreichischen Ärztekammer glaubhaft zu
  machen. Ärzte haben diese Meldungen spätestens bis zum Ablauf von drei Monaten nach dem jeweiligen
  Fortbildungszeitraum (Sammelzeitraum) zu erstatten.“
* **§ 49 Abs 3 ÄrzteG:** „Der Arzt kann im Einzelfall an Angehörige anderer Gesundheitsberufe oder in
  Ausbildung zu einem Gesundheitsberuf stehende Personen ärztliche Tätigkeiten übertragen, sofern diese vom
  Tätigkeitsbereich des entsprechenden Gesundheitsberufes umfasst sind. Er trägt die Verantwortung für die
  Anordnung. Die ärztliche Aufsicht entfällt, sofern die Regelungen der entsprechenden Gesundheitsberufe bei
  der Durchführung übertragener ärztlicher Tätigkeiten keine ärztliche Aufsicht vorsehen.“
* **§ 49 Abs 4 Satz 1 ÄrzteG:** „Die in Ausbildung stehenden Studenten der Medizin sind, sofern sie
  vertrauenswürdig und gesundheitlich geeignet sind, zur unselbständigen Ausübung der im Abs. 5 genannten
  Tätigkeiten unter Anleitung und Aufsicht der ausbildenden Ärzte berechtigt.“
* **§ 49 Abs 5 ÄrzteG:** „Tätigkeiten im Sinne des Abs. 4 sind: 1. Erhebung der Anamnese, 2. einfache
  physikalische Krankenuntersuchung einschließlich Blutdruckmessung, 3. Blutabnahme aus der Vene, 4. die
  Vornahme intramuskulärer und subkutaner Injektionen und 5. einzelne weitere ärztliche Tätigkeiten, sofern
  deren Beherrschung zum erfolgreichen Abschluss des Studiums der Medizin zwingend erforderlich ist und die in
  Ausbildung stehenden Studenten der Medizin nachweislich bereits über die zur gewissenhaften Durchführung
  erforderlichen Kenntnisse und Erfahrungen im Hinblick auf den Schwierigkeitsgrad dieser Tätigkeiten
  verfügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ÄrzteG 1998 §49" --gericht Justiz --text` (0 Treffer). Zu § 49 Abs 2c, 3 bis 5
liegt dem Paket daher keine Rechtsprechung vor; die Lesarten stehen unter „Annahmen“.

## Befunde

* **Übertragung nur im Tätigkeitsbereich (`ausserhalb_taetigkeitsbereich_nie`):** Eine
  ärztliche Tätigkeit darf nur an Angehörige eines Gesundheitsberufs übertragen werden, wenn sie von dessen
  Tätigkeitsbereich umfasst ist; sonst ist die Übertragung unzulässig. Ob die Aufsicht entfällt, hängt allein
  von den Regeln des jeweiligen Gesundheitsberufs ab (`aufsicht_haengt_vom_gesundheitsberuf_ab`). Das
  Gegenstück im Pflegerecht steht in § 15 GuKG (siehe `GuKG.Kompetenz`).
* **Studierende nur Katalog (`student_nur_katalog`):** Medizinstudierende dürfen unter Anleitung und Aufsicht
  nur Anamnese, einfache Untersuchung samt Blutdruckmessung, venöse Blutabnahme und intramuskuläre oder
  subkutane Injektionen vornehmen, weitere Tätigkeiten nur, wenn deren Beherrschung zum Studienabschluss
  zwingend erforderlich ist und die Kenntnisse nachweislich vorhanden sind; Operationen oder andere Eingriffe
  nie (`student_nie_operieren`).
* **Fortbildung alle fünf Jahre, Meldung binnen drei Monaten (`meldung_am_letzten_tag_noch_rechtzeitig`):**
  Wer den Sammelzeitraum am 31. Dezember 2026 beendet, meldet spätestens am 31. März 2027.

**Annahmen:** (1) Der Sammelzeitraum der Fortbildung dauert fünf Jahre; die Ärztekammer legt ihn im
Einzelnen fest (nicht modelliert). Die Meldung ist rechtzeitig, wenn sie spätestens am Tag drei Monate nach
dem Ende des Sammelzeitraums erfolgt (Monatsfrist mit Klemmregel, `Grundlagen.Datum.plusMonate`); „bis zum Ablauf von
drei Monaten“ wird als dieser Tag gelesen (Lesart, keine Rechtsprechung). (2) Ob eine Tätigkeit vom
Tätigkeitsbereich eines Gesundheitsberufs „umfasst“ ist, ist ein Wahrheitswert; die Antwort steht in den
jeweiligen Berufsgesetzen.

## Nicht modelliert

* Das Fortbildungsprogramm der Ärztekammer und der Umfang der nachzuweisenden Fortbildung (Verordnung), die
  Folgen unterlassener Meldung (Disziplinarrecht).
* Die Haftung für die Anordnung im Einzelfall (ABGB, Schadenersatz).
* Persönliche Ausübung, Evaluierung, e-card, Vertretung durch Turnusärzte, Nostrifikanden: `AerzteG.Behandlungspflichten`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 49 ÄrzteG (Übertragung ärztlicher Tätigkeiten, Studierende, Meldung) | `ausserhalb_taetigkeitsbereich_nie`, `aufsicht_haengt_vom_gesundheitsberuf_ab`, `student_nie_operieren`, `student_nur_katalog`, `meldung_am_letzten_tag_noch_rechtzeitig`

namespace AustrianLawLean.AerzteG.Berufspflichten

open Grundlagen

/-! ## Übertragung ärztlicher Tätigkeiten (Abs 3) -/

/-- Ob und wie eine ärztliche Tätigkeit übertragen werden darf (Abs 3). -/
inductive Uebertragung where
  /-- Unzulässig: Die Tätigkeit ist nicht vom Tätigkeitsbereich des Gesundheitsberufs umfasst. -/
  | unzulaessig
  /-- Zulässig, die ärztliche Aufsicht bleibt (die Regeln des Gesundheitsberufs sehen sie vor). -/
  | zulaessigMitAufsicht
  /-- Zulässig, die ärztliche Aufsicht entfällt (die Regeln des Gesundheitsberufs sehen keine vor). -/
  | zulaessigOhneAufsicht
  deriving DecidableEq, Repr

/-- @key 10011138/p49/abs3/satz1
    § 49 Abs 3: Eine ärztliche Tätigkeit kann im Einzelfall übertragen werden, „sofern diese vom
    Tätigkeitsbereich des entsprechenden Gesundheitsberufes umfasst sind“; die ärztliche Aufsicht entfällt,
    „sofern die Regelungen der entsprechenden Gesundheitsberufe […] keine ärztliche Aufsicht vorsehen“. Die
    Verantwortung für die Anordnung trägt in allen Fällen die Ärztin oder der Arzt (im Ergebnistyp nicht
    abgebildet). -/
def uebertragung (imTaetigkeitsbereich berufsregelVerlangtAufsicht : Bool) : Uebertragung :=
  if !imTaetigkeitsbereich then .unzulaessig
  else if berufsregelVerlangtAufsicht then .zulaessigMitAufsicht
  else .zulaessigOhneAufsicht

/-- Befund (§ 49 Abs 3 Satz 1): Außerhalb des Tätigkeitsbereichs des Gesundheitsberufs ist die Übertragung
    nie zulässig, auch wenn dessen Regeln keine Aufsicht verlangen. -/
theorem ausserhalb_taetigkeitsbereich_nie (a : Bool) :
    uebertragung false a = .unzulaessig := by
  simp [uebertragung]

/-- Befund (§ 49 Abs 3 Satz 3): Innerhalb des Tätigkeitsbereichs hängt die ärztliche Aufsicht allein davon
    ab, ob die Regeln des Gesundheitsberufs sie vorsehen. -/
theorem aufsicht_haengt_vom_gesundheitsberuf_ab (a : Bool) :
    uebertragung true a = (if a then .zulaessigMitAufsicht else .zulaessigOhneAufsicht) := by
  cases a <;> simp [uebertragung]

/-- Beispiele für alle drei Ausgänge. -/
example :
    uebertragung false true = .unzulaessig ∧ uebertragung true true = .zulaessigMitAufsicht ∧
    uebertragung true false = .zulaessigOhneAufsicht := by
  decide

/-! ## Medizinstudierende (Abs 4 und 5) -/

/-- Eine Tätigkeit, die eine Medizinstudentin oder ein Medizinstudent vornehmen soll. -/
inductive Taetigkeit where
  /-- Abs 5 Z 1: Erhebung der Anamnese. -/
  | anamnese
  /-- Abs 5 Z 2: einfache physikalische Krankenuntersuchung einschließlich Blutdruckmessung. -/
  | einfacheUntersuchung
  /-- Abs 5 Z 3: Blutabnahme aus der Vene. -/
  | blutabnahmeVene
  /-- Abs 5 Z 4: intramuskuläre und subkutane Injektionen. -/
  | injektionImSc
  /-- Abs 5 Z 5: eine weitere ärztliche Tätigkeit; zwingendFuerStudium: ihre Beherrschung ist zum
      Studienabschluss zwingend erforderlich; `kenntnisseNachgewiesen`: die Kenntnisse und Erfahrungen für
      die gewissenhafte Durchführung sind nachweislich vorhanden (Wertungen). -/
  | weitere (zwingendFuerStudium kenntnisseNachgewiesen : Bool)
  /-- Jede andere Tätigkeit (etwa ein Eingriff). -/
  | andere
  deriving DecidableEq, Repr

/-- § 49 Abs 5: Die Tätigkeit steht im Katalog der Studierenden. -/
def Taetigkeit.imKatalog : Taetigkeit → Bool
  | .anamnese => true
  | .einfacheUntersuchung => true
  | .blutabnahmeVene => true
  | .injektionImSc => true
  | .weitere z k => z && k
  | .andere => false

/-- Das Ergebnis für Studierende. -/
inductive Studierende where
  /-- Erlaubt, aber nur unselbständig unter Anleitung und Aufsicht der ausbildenden Ärzte. -/
  | nurUnterAnleitungUndAufsicht
  /-- Nicht erlaubt. -/
  | nichtErlaubt
  deriving DecidableEq, Repr

/-- @key 10011138/p49/abs4/satz1, 10011138/p49/abs5/satz1, 10011138/p49/abs5/z1-5
    § 49 Abs 4 und 5: Studierende der Medizin dürfen die Tätigkeiten des Katalogs vornehmen, wenn sie
    vertrauenswürdig und gesundheitlich geeignet sind, und nur unter Anleitung und Aufsicht. -/
def student (vertrauenswuerdigUndGeeignet : Bool) (t : Taetigkeit) : Studierende :=
  if vertrauenswuerdigUndGeeignet && t.imKatalog then .nurUnterAnleitungUndAufsicht else .nichtErlaubt

/-- Befund (§ 49 Abs 5): Alles außerhalb des Katalogs ist für Studierende nie erlaubt. -/
theorem student_nie_operieren (v : Bool) : student v .andere = .nichtErlaubt := by
  simp [student, Taetigkeit.imKatalog]

/-- Befund (§ 49 Abs 4 und 5): Studierende dürfen genau die Tätigkeiten des Katalogs, und auch die nur
    bei Vertrauenswürdigkeit und gesundheitlicher Eignung. -/
theorem student_nur_katalog (v : Bool) (t : Taetigkeit) :
    student v t = .nurUnterAnleitungUndAufsicht ↔ (v = true ∧ t.imKatalog = true) := by
  unfold student
  by_cases h : (v && t.imKatalog) = true <;> simp_all

/-- Beispiele (§ 49 Abs 5): venöse Blutabnahme ja; eine weitere Tätigkeit nur mit beiden Voraussetzungen;
    ohne Eignung nichts. -/
example :
    student true .blutabnahmeVene = .nurUnterAnleitungUndAufsicht ∧
    student true (.weitere true true) = .nurUnterAnleitungUndAufsicht ∧
    student true (.weitere true false) = .nichtErlaubt ∧
    student false .anamnese = .nichtErlaubt := by
  decide

/-! ## Fortbildung (Abs 2c) -/

/-- @key 10011138/p49/abs2c/satz2
    § 49 Abs 2c: Die Fortbildung ist „spätestens bis zum Ablauf von drei Monaten nach dem jeweiligen
    Fortbildungszeitraum (Sammelzeitraum)“ zu melden: Die Meldung ist rechtzeitig, wenn sie spätestens am Tag
    drei Monate nach dem Ende des Sammelzeitraums erfolgt (Lesart, siehe Annahmen). -/
def meldungRechtzeitig (ende meldung : Datum) : Bool :=
  Datum.le meldung (Datum.plusMonate ende 3)

/-- Befund (§ 49 Abs 2c): Endet der Sammelzeitraum am 31. Dezember 2026, ist die Meldung am 31. März 2027
    noch rechtzeitig, am 1. April 2027 nicht mehr. -/
theorem meldung_am_letzten_tag_noch_rechtzeitig :
    meldungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = true ∧
    meldungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 4, 1⟩ = false := by
  decide

/-- Beispiele (§ 49 Abs 2c): Endet der Sammelzeitraum am 30. November 2026, endet die Frist wegen der
    Klemmregel am 28. Februar 2027; eine Meldung am Tag des Endes ist rechtzeitig. -/
example :
    meldungRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 11, 30⟩ = true ∧
    meldungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true ∧
    meldungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = false := by
  decide

end AustrianLawLean.AerzteG.Berufspflichten
