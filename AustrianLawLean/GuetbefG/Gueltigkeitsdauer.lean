import AustrianLawLean.Grundlagen.Wertung

/-!
# Gültigkeitsdauer und Nachweisfristen im Güterbeförderungsgesetz 1995 (GütbefG)

Fassung: RIS, Gesamtfassung des Güterbeförderungsgesetzes 1995 (Gesetzesnummer 10007643), Stand 21. Dezember 2026.
Dokumentnummern aus der Titelsuche des RIS (`NOR…`): § 5 `NOR40278984`, § 7a `NOR40270527`, § 7b `NOR40147544`, § 26 `NOR40270545`,
Kopf § 0 `NOR11007775` (BGBl. Nr. 593/1995). CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 5 Abs 1a Satz 1:** „Die in Abs. 1 genannten Voraussetzungen sind der zur Erteilung der Konzession zuständigen Behörde alle zehn Jahre ab Erteilung der Konzession nachzuweisen.“
* **§ 7a Abs 2:** „Die Gemeinschaftslizenz wird für die Dauer von zehn Jahren ausgestellt.“
* **§ 5 Abs 1a Satz 2:** „Überprüfungen im Rahmen der Erteilung einer Gemeinschaftslizenz gemäß Art. 6 in Verbindung mit Art. 4 der Verordnung (EG) Nr. 1072/09 gelten als Überprüfung der Voraussetzungen gemäß Abs. 1 Z 1 bis 4.“
* **§ 7a Abs 5:** „die Gewerbeberechtigung gemäß § 85 GewO 1994 endigt oder“ (Z 1; oder die Konzession wird nach Z 2 entzogen: dann ist die Lizenz abzugeben)
* **§ 7b Abs 2:** „Die Fahrerbescheinigung wird für die Dauer von fünf Jahren ausgestellt.“
* **§ 26 Abs 12:** „Vor dem Inkrafttreten dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. I Nr. 41/2025 ausgestellte Gemeinschaftslizenzen behalten ihr Gültigkeitsdatum.“

§ 5 Abs 1a, § 7a Abs 2 und § 26 Abs 12 in der Fassung von BGBl. I Nr. 41/2025 sind nach § 28 Abs 8 mit Ablauf des Tages der
Kundmachung dieses Gesetzes in Kraft getreten.

## Rechtsprechung

Nicht abgefragt in diesem Modul: Die Suche in der Justiz (Norm „GütbefG“ und Suchworte „Güterbeförderungsgesetz“)
ergab im RIS keine Treffer, doch die Suchform war nicht eindeutig (Normenfeld nicht geklärt). Deshalb gilt: **nicht
abgefragt**, nicht „keine“. Keine Rechtsprechungssätze in diesem Modul.

## Befunde

* **Alte Gemeinschaftslizenzen behalten ihr Datum (`altlizenz_behaelt_datum`):** Die zehn Jahre des § 7a Abs 2 gelten nur für
  Lizenzen, die seit der Novelle BGBl. I Nr. 41/2025 ausgestellt wurden. Ältere behalten ihr Gültigkeitsdatum (§ 26 Abs 12);
  ohne Kenntnis dieses Datums ist das Ergebnis `datumUnbekannt`.
* **Abgabepflicht vor Befristung (`abgabe_vor_befristung`):** Endet die Gewerbeberechtigung oder wird die Konzession wegen
  fehlender Voraussetzungen entzogen, ist die Lizenz abzugeben (§ 7a Abs 5), auch innerhalb der zehn Jahre.
* **Grenze der Befristung:** Mit der Lesart ‚am Jahrestag abgelaufen‘ liegt der 119. Monat noch im Zeitraum, der 120. nicht
  mehr; bei der Fahrerbescheinigung der 59. und der 60.
* **Nachweis alle zehn Jahre:** Ab Erteilung der Konzession nach 120, 240, … Monaten. Eine Überprüfung bei Erteilung einer
  Gemeinschaftslizenz gilt nach § 5 Abs 1a Satz 2 als Überprüfung; ob sie den fälligen Nachweis ersetzt, sagt der Text nicht
  (offen). Satz 2 nennt nur Abs 1 Z 1 bis 4: Die Abstellplätze, die Abs 1 für die Konzession nach § 1 Abs 1 Z 1 überdies
  verlangt, sind auch dann nachzuweisen.

**Annahmen:** (1) Zeitpunkte sind ganze Monate; ‚zehn Jahre‘ sind 120 Monate, ‚fünf Jahre‘ 60. (2) Die Befristung endet am
Jahrestag (Lesart; das Gesetz sagt dazu nichts).

## Nicht modelliert

* Die Voraussetzungen des § 5 Abs 1 Z 1 bis 4 selbst, § 5 Abs 1b bis 9 und § 5a, die Erteilung nach § 7.
* Der Fall des § 3 Abs 2a, den § 7a Abs 5 ausnimmt, und § 7a Abs 4.
* Die Rückerstattung der Fahrerbescheinigung, wenn ihre Voraussetzungen wegfallen (§ 7b Abs 3): `imBefristungszeitraum`
  sagt nur etwas über die Befristung, nicht, ob die Bescheinigung noch verwendet werden darf.
* Die Gestaltung der Dokumente und die Seriennummern (§ 7a Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 1a, 7a Abs 2 und 5, 7b Abs 2, 26 Abs 12 GütbefG | `altlizenz_behaelt_datum`, `abgabe_vor_befristung`

namespace AustrianLawLean.GuetbefG.Gueltigkeitsdauer

open AustrianLawLean.Grundlagen.Wertung

/-- Gültigkeitsdauer der Gemeinschaftslizenz in Monaten: zehn Jahre (§ 7a Abs 2). -/
def gemeinschaftslizenzDauer : Nat := 120

/-- Gültigkeitsdauer der Fahrerbescheinigung in Monaten: fünf Jahre (§ 7b Abs 2). -/
def fahrerbescheinigungDauer : Nat := 60

/-- Liegt der Monat `t` im Befristungszeitraum eines im Monat `ausgestellt` mit der Dauer `dauer` ausgestellten
Dokuments? Vor der Ausstellung nicht, am Jahrestag nicht mehr (Lesart). Sagt nichts über ein früheres Ende. -/
def imBefristungszeitraum (ausgestellt dauer t : Nat) : Bool :=
  decide (ausgestellt ≤ t ∧ t < ausgestellt + dauer)

/-- Wann die Gemeinschaftslizenz ausgestellt wurde (§ 26 Abs 12). -/
inductive Ausstellung where
  /-- Seit dem Inkrafttreten von BGBl. I Nr. 41/2025. -/
  | nachNovelle (monat : Nat)
  /-- Davor; `gueltigBis` ist ihr Gültigkeitsdatum als erster Monat danach, `none`: nicht bekannt. -/
  | vorNovelle (monat : Nat) (gueltigBis : Option Nat)
  deriving DecidableEq, Repr

/-- Stand einer Gemeinschaftslizenz in einem Monat. -/
inductive LizenzStand where
  | innerhalbDerBefristung
  | ausserhalbDerBefristung
  /-- § 7a Abs 5: bei der Konzessionsbehörde abzugeben. -/
  | abzugeben
  | datumUnbekannt
  deriving DecidableEq, Repr

/-- §§ 7a Abs 2 und 5, 26 Abs 12 GütbefG. `abgabegrund`: Die Gewerbeberechtigung hat nach § 85 GewO 1994 geendet oder die
Konzession wurde wegen Nichterfüllung der Voraussetzungen des § 5 Abs 1 entzogen. Das steht vor der Befristung. -/
def lizenzStand (a : Ausstellung) (abgabegrund : Bool) (t : Nat) : LizenzStand :=
  if abgabegrund then .abzugeben
  else match a with
    | .nachNovelle m =>
      if imBefristungszeitraum m gemeinschaftslizenzDauer t then .innerhalbDerBefristung else .ausserhalbDerBefristung
    | .vorNovelle m (some bis) =>
      if m ≤ t ∧ t < bis then .innerhalbDerBefristung else .ausserhalbDerBefristung
    | .vorNovelle _ none => .datumUnbekannt

/-- § 26 Abs 12: Bei einer alten Lizenz entscheidet ihr Datum, nicht die Dauer von zehn Jahren. -/
theorem altlizenz_behaelt_datum (m bis t : Nat) (h : m ≤ t) :
    lizenzStand (.vorNovelle m (some bis)) false t = .innerhalbDerBefristung ↔ t < bis := by
  simp [lizenzStand, h]

/-- Beispiel zum Satz: Eine alte Lizenz bis Monat 60 ist im Monat 70 nicht mehr im Zeitraum, eine neue schon. -/
example : lizenzStand (.vorNovelle 0 (some 60)) false 70 ≠ .innerhalbDerBefristung ∧
    lizenzStand (.nachNovelle 0) false 70 = .innerhalbDerBefristung :=
  ⟨fun h => absurd ((altlizenz_behaelt_datum 0 60 70 (by omega)).1 h) (by omega), by decide⟩

/-- § 7a Abs 5: Besteht ein Abgabegrund, kommt es auf Ausstellung und Monat nicht an. -/
theorem abgabe_vor_befristung (a : Ausstellung) (t : Nat) : lizenzStand a true t = .abzugeben := by
  simp [lizenzStand]

/-- Beispiel zum Satz: innerhalb der zehn Jahre und trotzdem abzugeben. -/
example : lizenzStand (.nachNovelle 0) true 1 = .abzugeben := abgabe_vor_befristung _ 1

/-- Alle Ausgänge und beide Seiten der Grenzen. -/
example : lizenzStand (.nachNovelle 36) false 35 = .ausserhalbDerBefristung ∧
    lizenzStand (.nachNovelle 36) false 36 = .innerhalbDerBefristung ∧
    lizenzStand (.nachNovelle 36) false 155 = .innerhalbDerBefristung ∧
    lizenzStand (.nachNovelle 36) false 156 = .ausserhalbDerBefristung ∧
    lizenzStand (.vorNovelle 0 (some 60)) false 59 = .innerhalbDerBefristung ∧
    lizenzStand (.vorNovelle 0 (some 60)) false 60 = .ausserhalbDerBefristung ∧
    lizenzStand (.vorNovelle 0 none) false 10 = .datumUnbekannt := by decide

/-- Fahrerbescheinigung (§ 7b Abs 2): vor der Ausstellung nicht, im 59. Monat im Zeitraum, im 60. nicht mehr. -/
theorem fahrerbescheinigung_grenze :
    imBefristungszeitraum 1 fahrerbescheinigungDauer 0 = false ∧
    imBefristungszeitraum 0 fahrerbescheinigungDauer 59 = true ∧
    imBefristungszeitraum 0 fahrerbescheinigungDauer 60 = false := by
  decide

/-- § 5 Abs 1a Satz 1: Monat, in dem der (`n` + 1)-te Nachweis nach der Erteilung der Konzession fällig ist. -/
def nachweisFaellig (erteilt n : Nat) : Nat :=
  erteilt + 120 * (n + 1)

/-- Ausgewiesen (entfaltet nur die Definition): Zwischen zwei Nachweisen liegen zehn Jahre. -/
theorem nachweis_abstand (erteilt n : Nat) : nachweisFaellig erteilt (n + 1) = nachweisFaellig erteilt n + 120 := by
  unfold nachweisFaellig; omega

/-- Beispiel zum Satz: Erteilung im Monat 12, erster Nachweis im Monat 132, zweiter im Monat 252. -/
example : nachweisFaellig 12 0 = 132 ∧ nachweisFaellig 12 1 = nachweisFaellig 12 0 + 120 :=
  ⟨by decide, nachweis_abstand 12 0⟩

/-- Ist der fällige Nachweis noch zu erbringen? Ohne Überprüfung im Lizenzverfahren ja (§ 5 Abs 1a Satz 1), ebenso, wenn
Abstellplätze nachzuweisen sind (Konzession nach § 1 Abs 1 Z 1; Satz 2 erfasst nur Abs 1 Z 1 bis 4). Sonst sagt der Text
nicht, ob die Überprüfung (§ 5 Abs 1a Satz 2) diesen Nachweis ersetzt: offen. -/
def nachweisNoetig (ueberprueftImLizenzverfahren abstellplaetzeErforderlich : Bool) : Wertung :=
  if ueberprueftImLizenzverfahren && !abstellplaetzeErforderlich then .offen else .ja

example : nachweisNoetig false false = .ja ∧ nachweisNoetig true false = .offen ∧
    nachweisNoetig true true = .ja := by decide

end AustrianLawLean.GuetbefG.Gueltigkeitsdauer
