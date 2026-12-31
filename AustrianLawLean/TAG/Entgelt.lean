import AustrianLawLean.Grundlagen.Datum

/-!
# Theaterarbeitsgesetz: fester Bezug bei Arbeitsverhinderung (§ 9 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Theaterarbeitsgesetz (Gesetzesnummer `20007012`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummer: § 9 `NOR40157322` (seit 1. 6. 2014; die Fassung vom 1. 1. 2011 bis 31. 5. 2014 ist nicht gelesen).

Zitate (Wortlaut der Fassung):
* **§ 9 Abs 1 (Auszug):** „behält es seinen Anspruch auf die festen Bezüge bis zur Dauer von sechs Wochen.“
* **§ 9 Abs 1 (Verlängerung):** „so verlängert sich die Frist von sechs Wochen um die Dauer dieser Arbeitsverhinderung, höchstens jedoch um zwei Wochen.“
* **§ 9 Abs 1 (halber Bezug):** „Durch weitere sechs Wochen behält das Mitglied den Anspruch auf die Hälfte der nach Satz 1 entfallenden Bezüge.“

Die Modelle nehmen eine Woche als sieben Kalendertage (Lesart; das Gesetz sagt nur „Wochen“). Die Dauer einer
Verhinderung ist eine Eingabe in ganzen Tagen. Die Ausnahme durch Verhinderungen, die in einem Zeitraum von einem halben Jahr
wiederkehren (§ 9 Abs 3), ist nicht gerechnet: Das Modell kennt nur eine Verhinderung.

## Rechtsprechung

Abfrage im RIS (29. 12. 2026, Nachtabruf und Leser): OGH-Wortsuche „Theaterarbeitsgesetz“ 15 Treffer (ein Rechtssatz, RS0008979, 1990, und 14 Entscheidungen von 2008 bis 2025), VwGH und VfGH 0, BVwG 8 und LVwG 40 (nur gezählt).

Normsuche OGH für § 9, 15, 17, 25, 26, 27 und 44: je 0 Treffer. Von den zehn jüngsten wurden die Stellen zu den modellierten Paragraphen durchsucht; einschlägig sind 9 ObA 11/22s, 8 ObA 58/22w und 9 ObA 77/22x. Die übrigen sind nicht gelesen und können zu den Lesarten etwas sagen. Die Lesarten sind eigene Lesarten.

Frühere Fassung von § 41: Vor dem 1. September 2025 stand die Ausnahme für Gastverträge in § 41 Abs 2 (OGH 9 ObA 77/22x), ohne die Ausnahmen des heutigen Abs 5; für diese Zeit gelten die Verweise dieses Kopfs auf Abs 4 und 5 nicht.

## Geltungsbeginn

Die modellierte Fassung des § 9 gilt seit 1. 6. 2014. Für eine Verhinderung, die früher eintritt, gibt `stufe` `none`
(die Fassung vom 1. 1. 2011 ist nicht gelesen; § 46 Abs 1 nennt für § 9 den Stichtag 1. 1. 2011 für Verhinderungen, die
erstmals nach dem 31. 12. 2010 eintreten).

## Nicht modelliert

* § 9 Abs 1 Satz 4 (Entfallen des Anspruchs, soweit die Zahl der gewährleisteten Spielgelder erreicht ist): Spielgeld
  (§ 8) ist nicht eingegeben.
* § 9 Abs 2 (Verhinderung durch Schwangerschaft oder menstruationsbedingt: „Das Gleiche gilt“): keine eigene Eingabe; die
  Verhinderung wird wie eine nach Abs 1 eingegeben.
* § 9 Abs 3 (wiederkehrende Verhinderung innerhalb eines halben Jahres, halber Bezug für die Zeit über die Fristen hinaus):
  Eingabe der Vorgeschichte fehlt.
* § 9 Abs 4 (acht Wochen nach der Entbindung, wenn kein Wochengeld besteht): Wochengeld-Anspruch ist eine Tatsache, die
  hier nicht eingegeben ist.
* § 9 Abs 5 (Kur- und Erholungsaufenthalte gleich der Verhinderung) und Abs 6 bis 8 (Anzeige, ärztliche Bestätigung, Verlust
  des Anspruchs bei Säumnis, Ansprüche nach Kündigung): Verfahren und Rechtsfolgen ohne Rechenregel.
* § 8 (Spielgeld, Mindestzahl von fünfzehn Spielgeldern im Monat, § 8 Abs 2 und 3): eine Zahl für das Spielgeld, das hier
  nicht gerechnet wird.
* § 41 (Gastverträge): Auf Gastverträge gelten § 9 Abs 1 bis 4 und 6 bis 8 nur in den Fällen des § 41 Abs 5 und nach § 41 Abs 4 gar nicht.
  Die Funktion `stufe` setzt einen Bühnenarbeitsvertrag eines Mitglieds voraus; ob ein Gastvertrag vorliegt, prüft
  `TAG.Gastvertrag.gastvertrag`, ob § 9 dann gilt, `TAG.Gastvertrag.gilt`.

## Befunde

* **Die Unfall-Verlängerung hat eine Obergrenze von zwei Wochen (`vollTage`):** Dauert der Unfall 3 Tage, ist die Frist 45 Tage
  (für diese Verhinderung ohne Wirkung; ein Tag nach ihrem Ende gibt `none`). Dauert er 60 Tage, verlängert er sich nur um 14 Tage: der volle Bezug reicht bis zum 56. Tag, der
  halbe bis zum 98. Tag. Die Dauer ist eine Eingabe, die mit dem Tag der Verhinderung zusammenpassen muss (`unfallDauerTage` ist die
  Dauer dieser Verhinderung).
* **Vorsatz und grobe Fahrlässigkeit schließen den Anspruch ganz aus (`stufe`):** Das ist eine Tatsache, kein Anteil.
* **Der Stichtag der Fassung ist der Eintritt der Verhinderung (`stufe`):** Vor dem 1. 6. 2014 gibt es kein Ergebnis.
-/

-- Modultabelle: § 9 Abs 1 TAG | `vollTage`, `stufe`, `vollTage_hoechstens_56`

namespace AustrianLawLean.TAG.Entgelt

open AustrianLawLean.Grundlagen (Datum)

/-- Stufe des festen Bezuges an einem Tag der Arbeitsverhinderung. -/
inductive Stufe where
  /-- Voller Bezug. -/
  | voll
  /-- Halber Bezug. -/
  | halb
  /-- Kein Bezug aus § 9 Abs 1. -/
  | keiner
  deriving DecidableEq, Repr

/-- Tage mit vollem Bezug: sechs Wochen zu sieben Tagen; bei Arbeitsunfall oder Berufskrankheit verlängert um die
Dauer der Verhinderung, höchstens um zwei Wochen (§ 9 Abs 1 Satz 2). `unfallDauerTage` ist die Dauer dieser Verhinderung. -/
def vollTage (unfall : Bool) (unfallDauerTage : Nat) : Nat :=
  42 + (if unfall then min unfallDauerTage 14 else 0)

/-- Stufe am `tag`-ten Tag einer Arbeitsverhinderung (ab 1), § 9 Abs 1. `none` für Verhinderungen, die vor dem
1. 6. 2014 eintreten (Vorfassung nicht gelesen). Vorsatz oder grobe Fahrlässigkeit (`verschuldet`) schließen den
Anspruch aus. Nach dem vollen Bezug folgen sechs Wochen mit halbem Bezug, dann nichts. -/
def stufe (stichtag : Datum) (verschuldet unfall : Bool) (unfallDauerTage tag : Nat) : Option Stufe :=
  if Datum.lt stichtag ⟨2014, 6, 1⟩ = true then none
  else if unfall && decide (unfallDauerTage < tag) then none
  else if verschuldet then some .keiner
  else if tag ≤ vollTage unfall unfallDauerTage then some .voll
  else if tag ≤ vollTage unfall unfallDauerTage + 42 then some .halb
  else some .keiner

/-! ## Beispiele an den Grenzen -/

example : stufe ⟨2020, 1, 1⟩ false false 0 42 = some .voll := by decide
example : stufe ⟨2020, 1, 1⟩ false false 0 43 = some .halb := by decide
example : stufe ⟨2020, 1, 1⟩ false false 0 84 = some .halb := by decide
example : stufe ⟨2020, 1, 1⟩ false false 0 85 = some .keiner := by decide
/-- Unfall von drei Tagen: die Frist des vollen Bezugs ist 45 Tage; einen 45. Tag dieser Verhinderung gibt es nicht (`none`). -/
example : vollTage true 3 = 45 := by decide
example : stufe ⟨2020, 1, 1⟩ false true 3 45 = none := by decide
example : stufe ⟨2020, 1, 1⟩ false true 3 3 = some .voll := by decide
/-- Unfall von 60 Tagen: die Verlängerung ist auf 14 Tage begrenzt, der volle Bezug endet am 56. Tag. -/
example : stufe ⟨2020, 1, 1⟩ false true 60 56 = some .voll := by decide
example : stufe ⟨2020, 1, 1⟩ false true 60 57 = some .halb := by decide
/-- Vorsatz oder grobe Fahrlässigkeit: kein Anspruch am ersten Tag. -/
example : stufe ⟨2020, 1, 1⟩ true false 0 1 = some .keiner := by decide
/-- Stichtag: eine Verhinderung am 31. 5. 2014 ist nach der Vorfassung zu beurteilen (`none`). -/
example : stufe ⟨2014, 5, 31⟩ false false 0 1 = none := by decide

/-- Der volle Bezug reicht nie über 56 Tage hinaus (sechs Wochen plus höchstens zwei Wochen Unfall). -/
theorem vollTage_hoechstens_56 (u : Bool) (d : Nat) : vollTage u d ≤ 56 := by
  have h := Nat.min_le_right d 14
  unfold vollTage
  cases u <;> simp <;> omega

end AustrianLawLean.TAG.Entgelt
