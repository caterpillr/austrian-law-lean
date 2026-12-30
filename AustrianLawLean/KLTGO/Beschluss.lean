import AustrianLawLean.Landtag.Mehrheit

/-!
# Kärnten: Beschlüsse des Landtages (K-LTGO § 68a, § 19 Abs 6)

Keine Rechtsauskunft. Siehe README.

Quelle: Geschäftsordnung des Kärntner Landtages (K-LTGO, Gesetzesnummer 10000212), § 68a in der Fassung ab
1. Jänner 2026 (`LKT40020596`), § 19 Abs 6 in der Fassung `LKT40016083` (ab 1. Jänner 2022). Text vom 30. 12. 2026 aus dem RIS.

Wortlaut § 68a Abs 1: „Zu einem Beschluss des Landtages oder seiner Ausschüsse ist, soweit in der Kärntner Landesverfassung,
im Gesetz über Untersuchungsausschüsse des Kärntner Landtages oder in Abs. 2 bis 4 nicht anderes bestimmt ist, die
Anwesenheit von mindestens der Hälfte der Mitglieder und mehr als die Hälfte der abgegebenen Stimmen erforderlich
(Art. 27 Abs. 1 K-LVG).“

Wortlaut § 68a Abs 2: „Abweichend von Abs. 1 ist zu einem Beschluss des Landtages, einen Gesetzesvorschlag innerhalb einer
anderen Frist als von zwei Tagen, bevor er in zweiter Lesung (§ 55) in Beratung gelangt, zu verteilen (§ 20 Abs. 2), die
Anwesenheit von mindestens zwei Dritteln der Mitglieder erforderlich.“

Wortlaut § 19 Abs 6: „Zur Annahme eines Antrages auf Zuerkennung der Dringlichkeit ist die Mehrheit von zwei Dritteln der
abgegebenen Stimmen erforderlich.“

§ 68a Abs 5 verlangt die Anwesenheit nur bei der Abstimmung. Das Modell prüft beides im Augenblick der Abstimmung.

**Modelliert:** die Beschlussarten, die § 68a Abs 1 bis 3 ausdrücklich nennt und die Menschen im Alltag des Landtages
begegnen (Auswahl, siehe unten). Die Zählregeln stehen in `AustrianLawLean.Landtag.Mehrheit`.

**Ausschüsse:** § 68a Abs 1 gilt unmittelbar auch für die Ausschüsse. Abs 4 nennt vier Beschlüsse mit zwei Dritteln
(vertrauliche Sitzung, Redezeit, Tagesordnung, Änderung vor der Verteilung des Berichtes); sie sind hier nicht gesondert modelliert.

**Enthaltungen:** § 65 Abs 2 K-LTGO (`LKT12004117`): „Stimmenthaltung gilt als Gegenstimme.“ Der Aufrufer rechnet Enthaltungen zu `nein`.

## Geltungsbeginn

Die Fassung gilt ab 1. Jänner 2026 (`LKT40020596`). Frühere Fassungen des § 68a (`LKT40016107`, ab 1. Jänner 2022;
`LKT40011540`, ab 1. April 2018) sind nicht gelesen; für Sitzungen vor 2026 gibt das Modell keine Auskunft.

## Befunde

* **Dringlichkeit verlangt zwei Drittel, nicht die einfache Mehrheit (`dringlichkeit_zwei_drittel`):** Bei zehn
  Mitgliedern, fünf Anwesenden und 3 Ja zu 2 Nein ist der Antrag nicht dringlich; 4 zu 1 ist es.
* **Die Anwesenheit der Hälfte reicht für fast alles:** Nur beim Beschluss, von der Zweitagesfrist abzuweichen (Abs 2),
  verlangt das Gesetz die Anwesenheit von zwei Dritteln; dieser Fall ist strenger als der Normalfall
  (`gesetzVerteiltAnders_strenger`).
* **Enthaltung zählt als Gegenstimme (`gueltig .gewoehnlich 10 6 2 2 = false`):** Zwei Ja und zwei Enthaltungen sind nicht mehr als die Hälfte.

## Nicht modelliert

* § 68a Abs 3 lit b, d bis i, o und p (Vereinbarungen zur Landesverfassung, Rechnungshof, Landesvermögen,
  Grenzänderungen, Landesgesetze über Untergang einer Gemeinde): eigene Gesetze oder Verfassungsbestimmungen, nicht hier.
* § 68a Abs 3 lit l und m (Umstellung der Tagesordnung, Redezeit) und Abs 4 (Ausschuss): nur der Grundsatz.
* § 68a Abs 6 (Feststellung der Beschlussfähigkeit durch den Präsidenten oder Obmann): eine Verfahrensfrage ohne Zahl.
* Enthaltungen: siehe Kopf (Gegenstimme nach § 65 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: K-LTGO § 68a, Beschlussarten mit Anwesenheit und Mehrheit (Auswahl) | `gueltig`, `dringlichkeit_zwei_drittel`

namespace AustrianLawLean.KLTGO

open AustrianLawLean.Landtag.Mehrheit

/-- Beschlussarten des Landtages nach § 68a K-LTGO (Auswahl, siehe Kopf). -/
inductive Beschluss where
  /-- § 68a Abs 1: gewöhnlicher Beschluss, Anwesenheit der Hälfte, mehr als die Hälfte der abgegebenen Stimmen. -/
  | gewoehnlich
  /-- § 68a Abs 2: Beschluss, von der Zweitagesfrist vor der zweiten Lesung abzuweichen; Anwesenheit zwei Drittel. -/
  | gesetzVerteiltAnders
  /-- § 68a Abs 3 lit a: Landesverfassungsgesetz. -/
  | verfassungsgesetz
  /-- § 68a Abs 3 lit c: Änderung oder Aufhebung der Geschäftsordnung. -/
  | geschaeftsordnung
  /-- § 68a Abs 3 lit n, § 19 Abs 6: Zuerkennung der Dringlichkeit. -/
  | dringlichkeit
  /-- § 68a Abs 3 lit j, § 43 Abs 3: nichtöffentliche Sitzung für vertraulich erklären. -/
  | vertraulich
  /-- § 68a Abs 3 lit k, § 43 Abs 7: Auskunftspersonen beiziehen. -/
  | auskunftspersonen
  deriving DecidableEq, Repr

/-- Art der erforderlichen Mehrheit: § 68a Abs 1 und 2 verlangen mehr als die Hälfte, die übrigen Beschlüsse zwei Drittel. -/
def art : Beschluss → Art
  | .gewoehnlich => .mehrAlsHaelfte
  | .gesetzVerteiltAnders => .mehrAlsHaelfte
  | _ => .zweiDrittel

/-- Anwesenheit: § 68a Abs 1 verlangt mindestens die Hälfte der Mitglieder, Abs 2 mindestens zwei Drittel. -/
def anwesenheitReicht : Beschluss → Nat → Nat → Bool
  | .gesetzVerteiltAnders, m, a => anwesendZweiDrittel m a
  | _, m, a => anwesendMindestensHaelfte m a

/-- Ein Beschluss ist gültig, wenn Anwesenheit und Mehrheit reichen (`m` Mitglieder, `a` anwesend, `ja`/`nein` Stimmen). -/
def gueltig (b : Beschluss) (m a ja nein : Nat) : Bool :=
  anwesenheitReicht b m a && mehrheitErreicht (art b) ja nein && moeglich m a ja nein

/-- Die Dringlichkeit (§ 19 Abs 6) braucht zwei Drittel der abgegebenen Stimmen; die Anwesenheit bleibt die Hälfte. -/
theorem dringlichkeit_zwei_drittel (m a ja nein : Nat) :
    art .dringlichkeit = .zweiDrittel ∧
    gueltig .dringlichkeit m a ja nein =
      (anwesendMindestensHaelfte m a && mehrheitErreicht .zweiDrittel ja nein && moeglich m a ja nein) := by
  constructor <;> rfl

/-- Eine Mehrheit von zwei Dritteln erfüllt auch die einfache Mehrheit: bei jedem Beschluss mit zwei Dritteln
    ist die einfache Mehrheit erreicht. -/
theorem zweiDrittel_gueltig_impl_mehrheit (b : Beschluss) (hb : art b = .zweiDrittel) (m a ja nein : Nat)
    (h : gueltig b m a ja nein = true) : mehrheitErreicht .mehrAlsHaelfte ja nein = true := by
  unfold gueltig at h
  rw [hb] at h
  simp only [Bool.and_eq_true] at h
  exact zweiDrittel_impl_mehrAlsHaelfte ja nein h.1.2

/-- Der Gesetzesvorschlag mit Frist unter zwei Tagen ist strenger als der gewöhnliche Beschluss. -/
theorem gesetzVerteiltAnders_strenger (m a ja nein : Nat)
    (h : gueltig .gesetzVerteiltAnders m a ja nein = true) : gueltig .gewoehnlich m a ja nein = true := by
  unfold gueltig anwesenheitReicht art at h ⊢
  simp only [Bool.and_eq_true] at h ⊢
  exact ⟨⟨zweiDrittel_anwesend_impl_haelfte m a h.1.1, h.1.2⟩, h.2⟩

-- Beispiele: beide Seiten der Grenzen.
example : gueltig .gewoehnlich 10 6 2 (0 + 2) = false := by decide
example : gueltig .dringlichkeit 10 5 4 1 = true := by decide
example : gueltig .dringlichkeit 10 5 3 2 = false := by decide
example : gueltig .gewoehnlich 9 5 3 1 = true := by decide
example : gueltig .gesetzVerteiltAnders 9 5 4 0 = false := by decide
example : gueltig .gesetzVerteiltAnders 9 6 4 0 = true := by decide
example : gueltig .gewoehnlich 10 6 3 3 = false := by decide

end AustrianLawLean.KLTGO
