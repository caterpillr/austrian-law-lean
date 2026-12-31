import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Gleichbehandlungsgesetz 2023 (StLGBG 2023): Ersatz bei Bewerbung, Aufstieg und Belästigung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001756). Quellen (RIS, Landesnormen, CC BY 4.0): § 17 (LST40030730, seit
1. 6. 2023), § 21 (LST40030734, seit 1. 6. 2023), § 25 (LST40030738, seit 1. 6. 2023). Das Gesetz tritt nach § 58 am 1. 6. 2023 in
Kraft; die Novelle LGBl. Nr. 70/2026 (in Kraft seit 22. 7. 2026, § 58a Abs 2) ändert § 17 und § 21 nicht und § 25 nicht.

## Geltungsbeginn

Die Beträge gelten seit dem 1. 6. 2023 (`geltungsbeginn`). Nur `belaestigungMindestAb` prüft das Datum; die übrigen Funktionen rechnen ohne Datum, und der Aufrufer prüft einen Vorgang vor dem 1. 6. 2023. Das Vorgängergesetz
(Landes-Gleichbehandlungsgesetz L-GBG, LGBl. Nr. 66/2004, außer Kraft nach § 59) ist nicht modelliert. Die Verweise auf die Gehaltsklasse
9 und die Gehaltsstufe 3 nach § 5 L-DBR sind Eingaben: der Betrag steht im Landesdienstrecht, nicht hier.

## Lesarten und Annahmen

* **Monatsbezug und Gehaltsdifferenz** sind Eingaben in Cent. Das Gesetz nennt keine Zahl; die Rechnung ist ein Vielfaches.
* **Ergebnistyp `Ersatz`.** Ein Mindestbetrag (`mindestens`) und eine Obergrenze (`hoechstens`) bleiben getrennt.
* **Der Bezugsbetrag der Z 2 ist ein anderer.** § 17 Abs 2 Z 2 nimmt den Betrag der Gehaltsklasse 9, Gehaltsstufe 3, nicht den
  Monatsbezug der Stelle; das Modell nimmt ihn als eigene Eingabe (`ersatzBessereEignung`).
* **Schadenersatz.** Der Ersatzanspruch umfasst Vermögensschaden und Entschädigung (§ 17 Abs 1); die Monatsbezüge des Abs 2 sind die
  Grenzen dieses ganzen Anspruchs, nicht ein Betrag neben dem Vermögensschaden (Lesart nach „Der Ersatzanspruch beträgt“).

## Befunde

* **Die Bewerberin mit der besseren Eignung einer anderen Person hat nur eine Obergrenze, keine Untergrenze.** § 17 Abs 2 Z 2 nennt
  „bis zu drei Monatsbezügen“; die Untergrenze von sechs Monatsbezügen gilt nur, wenn die Stelle ohne Diskriminierung erhalten worden
  wäre (Z 1, `ersatzHaetteStelle`).
* **Beim beruflichen Aufstieg zählt die Gehaltsdifferenz, nicht der Monatsbezug.** § 21 Abs 2 Z 1: mindestens sechs Monate
  Gehaltsdifferenz; Z 2: bis zu drei Monate. Die Zahlen sechs und drei sind dieselben wie bei der Bewerbung (§ 17), die Bezugsgröße nicht.
* **Der Mindestbetrag bei Belästigung ist eine Schadenersatzsumme von 1 500 Euro.** § 25 Abs 3 nennt „mindestens jedoch“ diesen Betrag,
  ‚soweit der Nachteil nicht in einer Vermögenseinbuße besteht‘ (`belaestigungMindestCent`).

## Rechtsprechung

Abgefragt am 31. 12. 2026 im RIS: Justiz und Landesverwaltungsgerichte mit dem Titel des Gesetzes als Wortfolge, keine Treffer. Andere Schreibweisen und Abkürzungen,
Verwaltungsgerichtshof und Verfassungsgerichtshof sind nicht abgefragt. Zu den Lesarten dieses Moduls steht daher keine Entscheidung dafür oder dagegen.

## Nicht modelliert

* Die Diskriminierungsverbote, die Rechtfertigungsgründe (§§ 5 bis 10, § 30) und das Benachteiligungsverbot (§ 33).
* Die Entgeltdifferenz nach § 18 (Festsetzung des Entgelts): die Fassung von 2026 ändert den Text; eine Zahl steht nicht im Gesetz.
* Die Entschädigung nach § 26 (Höhe): die Bemessung nach dem Gewicht der Beeinträchtigung ist eine Wertung.
* Die Gewährung der Sozialleistungen, der Aus- und Weiterbildung und der gleichen Arbeitsbedingungen (§§ 19, 20, 22): keine Zahl.
-/

-- Modultabelle: §§ 17, 21, 25 Abs 3 Steiermärkisches Landes-Gleichbehandlungsgesetz 2023 | `ersatzHaetteStelle`, `ersatzBessereEignung`, `aufstiegErsatz`, `belaestigungMindestCent`

namespace AustrianLawLean.StmkLGlBG.Entschaedigung

open AustrianLawLean.Grundlagen

/-- Der Ersatz in Cent: ein Mindestbetrag (`mindestens`) oder eine Obergrenze (`hoechstens`). -/
inductive Ersatz where
  /-- Der Ersatz beträgt mindestens so viel. -/
  | mindestens (cent : Nat)
  /-- Der Ersatz beträgt höchstens so viel. -/
  | hoechstens (cent : Nat)
  deriving DecidableEq, Repr

/-- Beginn der Geltung des Gesetzes (§ 58, 1. 6. 2023). -/
def geltungsbeginn : Datum := ⟨2023, 6, 1⟩

/-- § 17 Abs 2 Z 1: die Stelle hätte die Bewerberin bei diskriminierungsfreier Auswahl erhalten: mindestens sechs Monatsbezüge
(Monatsbezug der Stelle in Cent). -/
def ersatzHaetteStelle (monatsbezug : Nat) : Ersatz := .mindestens (6 * monatsbezug)

/-- § 17 Abs 2 Z 2: die Stelle hätte wegen der besseren Eignung einer anderen Person auch ohne Diskriminierung nicht erhalten: bis zu drei
Monatsbezüge des Betrags der Gehaltsklasse 9, Gehaltsstufe 3 (Eingabe in Cent). -/
def ersatzBessereEignung (gehaltsklasse9Stufe3 : Nat) : Ersatz := .hoechstens (3 * gehaltsklasse9Stufe3)

/-- Der Fall des § 21 Abs 2: Z 1 (bei diskriminierungsfreier Auswahl aufgestiegen): Gehaltsdifferenz für mindestens sechs Monate;
Z 2 (bessere Eignung einer anderen Person): bis zu drei Monate. -/
inductive Aufstiegsfall where
  /-- § 21 Abs 2 Z 1. -/
  | waereAufgestiegen
  /-- § 21 Abs 2 Z 2. -/
  | besserEignungAnderer
  deriving DecidableEq, Repr

/-- Der Ersatz nach § 21 Abs 2 in Cent, monatliche Gehaltsdifferenz als Eingabe. -/
def aufstiegErsatz : Aufstiegsfall → Nat → Ersatz
  | .waereAufgestiegen, differenzMonat => .mindestens (6 * differenzMonat)
  | .besserEignungAnderer, differenzMonat => .hoechstens (3 * differenzMonat)

/-- Der Mindestbetrag nach § 25 Abs 3 bei einer Belästigung, soweit der Nachteil nicht in einer Vermögenseinbuße besteht: 1 500 Euro (150 000 Cent). -/
def belaestigungMindestCent : Nat := 150000

/-- Der Mindestbetrag bei einem Vorgang am Tag `tag`; davor gibt es das Gesetz nicht (`none`). -/
def belaestigungMindestAb (tag : Datum) : Option Nat :=
  if Datum.le geltungsbeginn tag then some belaestigungMindestCent else none

/-! ## Beispiele und Grenzfälle -/

/-- Monatsbezug 3 000 Euro: Z 1 mindestens 18 000 Euro. -/
example : ersatzHaetteStelle 300000 = .mindestens 1800000 := rfl

/-- Gehaltsklasse 9, Stufe 3: Eingabe 2 500 Euro; Z 2 höchstens 7 500 Euro. -/
example : ersatzBessereEignung 250000 = .hoechstens 750000 := rfl

/-- Gehaltsdifferenz 400 Euro im Monat: Z 1 mindestens 2 400 Euro, Z 2 höchstens 1 200 Euro. -/
example : aufstiegErsatz .waereAufgestiegen 40000 = .mindestens 240000 := rfl
example : aufstiegErsatz .besserEignungAnderer 40000 = .hoechstens 120000 := rfl

/-- Grenzfall: vor dem 1. 6. 2023 gibt es den Mindestbetrag nicht, am 1. 6. 2023 ja. -/
example : belaestigungMindestAb ⟨2023, 5, 31⟩ = none := by decide +kernel
example : belaestigungMindestAb ⟨2023, 6, 1⟩ = some 150000 := by decide +kernel

end AustrianLawLean.StmkLGlBG.Entschaedigung
