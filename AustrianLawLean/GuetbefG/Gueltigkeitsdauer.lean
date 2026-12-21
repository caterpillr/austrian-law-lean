/-!
# Gültigkeitsdauer und Nachweisfristen im Güterbeförderungsgesetz 1995 (GütbefG)

Fassung: RIS, Gesamtfassung des Güterbeförderungsgesetzes 1995 (Gesetzesnummer 10007643), Stand 21. Dezember 2026.
Dokumentnummern aus der Titelsuche des RIS (`NOR…`): § 5 `NOR40278984`, § 7a `NOR40270527`, § 7b `NOR40147544`,
Kopf § 0 `NOR11007775` (BGBl. Nr. 593/1995). CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 5 Abs 1a Satz 1:** „Die in Abs. 1 genannten Voraussetzungen sind der zur Erteilung der Konzession zuständigen Behörde alle zehn Jahre ab Erteilung der Konzession nachzuweisen.“
* **§ 7a Abs 2:** „Die Gemeinschaftslizenz wird für die Dauer von zehn Jahren ausgestellt.“
* **§ 7b Abs 2:** „Die Fahrerbescheinigung wird für die Dauer von fünf Jahren ausgestellt.“

## Rechtsprechung

Nicht abgefragt in diesem Modul: Die Suche in der Justiz (Norm „GütbefG“ und Suchworte „Güterbeförderungsgesetz“)
ergab im RIS keine Treffer, doch die Suchform war nicht eindeutig (Normenfeld nicht geklärt). Deshalb gilt: **nicht
abgefragt**, nicht „keine“. Keine Rechtsprechungssätze in diesem Modul.

## Befunde

* **Gemeinschaftslizenz und Fahrerbescheinigung haben verschiedene Laufzeiten (`lizenz_haelt_laenger`):** Die
  Gemeinschaftslizenz gilt nach § 7a Abs 2 zehn Jahre, die Fahrerbescheinigung nach § 7b Abs 2 fünf Jahre. Ist die
  Fahrerbescheinigung am selben Monat noch gültig, ist es auch die Lizenz. Der Satz beweist nur diese eine Richtung.
* **Grenze der Gültigkeit (`gemeinschaftslizenz_grenze`, `fahrerbescheinigung_grenze`):** Mit der Lesart ‚am
  Jahrestag ist sie abgelaufen‘ ist die Lizenz im 119. Monat noch gültig, im 120. nicht mehr; die Bescheinigung im
  59. Monat noch, im 60. nicht mehr.
* **Nachweis alle zehn Jahre (`nachweis_faellig`):** Die Voraussetzungen des § 5 Abs 1 sind ab Erteilung alle zehn
  Jahre nachzuweisen, also nach 120, 240, … Monaten. Die erste Frist ist nach dem Wortlaut „alle zehn Jahre ab
  Erteilung“ die nach 120 Monaten (Lesart: nicht schon sofort).

**Annahmen:** (1) Zeitpunkte sind ganze Monate; „zehn Jahre“ sind 120 Monate, „fünf Jahre“ sind 60 Monate. (2) Die
Gültigkeit endet am Jahrestag (Lesart; das Gesetz sagt dazu nichts). (3) Die Nachweisfrist ist eine Frist ab Erteilung,
keine Frist nach einer anderen Erteilung.

## Nicht modelliert

* Die Überprüfung der Voraussetzungen des § 5 Abs 1 Z 1 bis 4 selbst (Zuverlässigkeit, finanzielle Leistungsfähigkeit,
  fachliche Eignung, Niederlassung); § 5 Abs 1b (Befreiung von der fachlichen Eignung) und § 5 Abs 2 (Ausschluss der
  Zuverlässigkeit).
* Die Anrechnung von Überprüfungen im Rahmen einer Gemeinschaftslizenz (§ 5 Abs 1a Satz 2) und die Pflicht, die
  Voraussetzungen während der ganzen Gewerbeausübung zu erfüllen (§ 5 Abs 1 letzter Satz).
* Die Gestaltung der Dokumente (Sicherheitsmerkmale, Muster nach Verordnung (EG) Nr. 1072/09), die Rückerstattung der
  Fahrerbescheinigung nach § 7b Abs 3 und die Seriennummern nach § 7a Abs 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 1a, 7a Abs 2, 7b Abs 2 GütbefG | `lizenz_haelt_laenger`, `gemeinschaftslizenz_grenze`, `fahrerbescheinigung_grenze`, `nachweis_faellig`

namespace AustrianLawLean.GuetbefG.Gueltigkeitsdauer

/-- Gültigkeitsdauer der Gemeinschaftslizenz in Monaten: zehn Jahre (§ 7a Abs 2). -/
def gemeinschaftslizenzDauer : Nat := 120

/-- Gültigkeitsdauer der Fahrerbescheinigung in Monaten: fünf Jahre (§ 7b Abs 2). -/
def fahrerbescheinigungDauer : Nat := 60

/-- Ein Dokument, das im Monat `ausgestellt` mit der Dauer `dauer` ausgestellt wurde, ist im Monat `t` gültig,
solange `t` vor dem Ende `ausgestellt + dauer` liegt (Lesart: am Jahrestag abgelaufen). -/
def gueltig (ausgestellt dauer t : Nat) : Bool :=
  decide (t < ausgestellt + dauer)

/-- § 5 Abs 1a Satz 1 GütbefG: Nachweis der Voraussetzungen alle zehn Jahre ab Erteilung `erteilt`,
also im k-ten Nachweis nach `120 * k` Monaten. Vorausgesetzt wird k ≥ 1 (k = 0 wäre die Erteilung selbst); der Aufrufer
muss das sicherstellen. -/
def nachweisFaellig (erteilt k : Nat) : Nat :=
  erteilt + 120 * k

/-- Satz: Eine Fahrerbescheinigung, die am selben Tag ausgestellt wurde, ist nie länger gültig als eine
Gemeinschaftslizenz; gilt die Bescheinigung noch, gilt auch die Lizenz. -/
theorem lizenz_haelt_laenger (a t : Nat) :
    gueltig a fahrerbescheinigungDauer t = true → gueltig a gemeinschaftslizenzDauer t = true := by
  unfold gueltig fahrerbescheinigungDauer gemeinschaftslizenzDauer
  intro h
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Grenze der Gemeinschaftslizenz: im 119. Monat gültig, im 120. nicht mehr (ausgestellt im Monat 0). -/
theorem gemeinschaftslizenz_grenze :
    gueltig 0 gemeinschaftslizenzDauer 119 = true ∧ gueltig 0 gemeinschaftslizenzDauer 120 = false := by
  decide

/-- Grenze der Fahrerbescheinigung: im 59. Monat gültig, im 60. nicht mehr. -/
theorem fahrerbescheinigung_grenze :
    gueltig 0 fahrerbescheinigungDauer 59 = true ∧ gueltig 0 fahrerbescheinigungDauer 60 = false := by
  decide

/-- Beispiel: Ausgestellt im Monat 36, die Lizenz ist im Monat 150 noch gültig, im Monat 156 nicht mehr. -/
example : gueltig 36 gemeinschaftslizenzDauer 150 = true ∧ gueltig 36 gemeinschaftslizenzDauer 156 = false := by
  decide

/-- Satz (ausgewiesen: entfaltet nur die Definition): Der erste Nachweis liegt zehn Jahre nach der Erteilung, der zweite
zwanzig Jahre danach. -/
theorem nachweis_faellig (erteilt : Nat) :
    nachweisFaellig erteilt 1 = erteilt + 120 ∧ nachweisFaellig erteilt 2 = erteilt + 240 := by
  unfold nachweisFaellig
  constructor <;> omega

/-- Beispiel: Erteilung im Monat 12 führt zum ersten Nachweis im Monat 132 und zum zweiten im Monat 252. -/
example : nachweisFaellig 12 1 = 132 ∧ nachweisFaellig 12 2 = 252 := by decide

end AustrianLawLean.GuetbefG.Gueltigkeitsdauer
