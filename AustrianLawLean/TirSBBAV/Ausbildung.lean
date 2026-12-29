import AustrianLawLean.TirSBBG.Zulassung

/-!
# Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung: Ausbildungsmodule, Stunden, Praktika, Ausbildungszeiten

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamttext in Kraft am 29. Dezember 2026, Gesetzesnummer 20000433 (Tirol). Modelliert werden § 2 (LTI40042686, seit
23. August 2019), § 3 (LTI40052310), § 4 (LTI40029155, seit 23. Juli 2010), § 5 (LTI40052311) und § 8 (LTI40029159). Die jüngste Änderung
der modellierten Stellen ist vom 31. Mai 2025 (§§ 3 und 5). Die Verordnung ist die Ausführung des Tiroler Sozialbetreuungsberufegesetzes
(§§ 19 bis 22 dort, Modul `AustrianLawLean.TirSBBG.Zulassung`). Die Summen der Ausbildungsmodule werden dort gegen die Stunden des Gesetzes geprüft.

§ 2 Abs 2 (Auszug): „Die theoretische Ausbildung umfasst folgende Ausbildungsmodule im jeweils nachstehenden Mindestausmaß:“ mit
a) Persönlichkeitsbildung 220 UE, b) Sozialbetreuung allgemein 200 UE, c) Humanwissenschaftliche Grundbildung 80 UE, d) Politische Bildung und
Recht 40 UE, e) Medizin und Pflege 480 UE, f) Lebens-, Sterbe- und Trauerbegleitung 20 UE, g) Haushalt, Ernährung, Diät 80 UE, h) Ausbildungsschwerpunkt-spezifische
Module 80 UE.

§ 8 Abs 2: „Eine Unterrichtseinheit im Rahmen der theoretischen Ausbildung dauert mindestens 45 und höchstens 50 Minuten. Eine Stunde im Rahmen der
praktischen Ausbildung dauert 60 Minuten.“ Abs 1: „Die Dauer der wöchentlichen theoretischen und praktischen Ausbildung hat höchstens 40
Wochenstunden zu betragen.“

## Geltungsbeginn

Diese Verordnung rechnet mit keinem Stichtag: `geltungsbeginn` (31. Mai 2025) ist nur als Angabe geführt. Die Module der §§ 2 und 4 sind älter
(23. August 2019 und 23. Juli 2010); für frühere Fassungen ist nichts gerechnet.

## Befunde

* **Die Module ergeben genau die Stunden des Gesetzes:** Fach-Sozialbetreuung A und BA sowie BB je 1 200 UE (§ 2 Abs 2 und § 3 Abs 2),
  Diplom A, BA und BB 600 UE (§ 4 Abs 2), Diplom F 1 800 UE (§ 5 Abs 2). `modul_fach_a_deckt_gesetz` u. a. zeigen die Summen
  gegen `TirSBBG.theorieUE` (Kreuzprüfung mit dem Gesetzesmodul).
* **Die Mindestpraktika außerhalb der integrierten Ausbildung:** Fach A und BA je 400 Stunden (240 und 160), Diplom A und BA je 600 (240, 240, 120),
  Diplom F mindestens 1 000 (240, 240, 320, 200). Die Summe der Diplom-F-Praktika ist kein Ersatz für das Gesamtmaß: § 5 Abs 4 nennt ein Mindestmaß.
* **Fach BB:** Die Praktikumsmindestwerte von § 3 Abs 3 (320, 160 und 720 Stunden) ergeben zusammen 1 200 Stunden. Nach § 3 Abs 3 ist die
  praktische Ausbildung des Moduls „Unterstützung bei der Basisversorgung“ darin abgedeckt, die 48 Stunden zählen also zu den 1 200 Stunden
  (Wortlaut „abgedeckt“).
* **Diplom BB:** Das Spezialpraktikum von 600 Stunden steht nach § 4 Abs 3 lit c als Schlussteil (RIS-Gliederung: ‚Schlussteil zu allen Unterpunkten dieses Punkts‘);
  das Modell liest es als Praktikum des Schwerpunkts BB (Lesart). Keine Liste im Text nennt dafür die 600 Stunden ausdrücklich. Der Schlussteil ist dem Wortlaut nach zu ‚allen Unterpunkten dieses Punkts‘ gesetzt (RIS-Gliederung); ob es auch A und BA trifft, ist offen,
  und das Modell nimmt es für A und BA nicht an.
* **Einzelne Stunden sind keine Ausbildungstage:** `ueDauerGueltig` prüft die Dauer einer Unterrichtseinheit (45 bis 50 Minuten),
  `wochenstundenGueltig` die Wochenstunden (höchstens 40). Beide Regeln sind Beispiel-Prüfungen, keine Ausbildungsplanung.

## Rechtsprechung

* Suche im RIS (Stand 29. 12. 2026): zum Titel „Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung“ keine Entscheidung in VwGH, LVwG und
  VfGH. Keine Entscheidung klärt daher die Lesart zum Fach BB oder zum Diplom BB.

## Nicht modelliert

* § 2 Abs 1 und § 2 Abs 3 Satz 2: Die Pflegeassistenz (1 600 Stunden, mindestens die Hälfte theoretisch und ein Drittel praktisch) ist
  integriert; ihre Aufteilung wird nicht gerechnet. Die Mindestmaße außerhalb der Integration (400 UE, § 2 Abs 3) sind als Konstanten erfasst,
  ohne Aufteilung auf die Module.
* § 3 Abs 2 (Basisversorgung 118 UE, Supervision im Modul) und § 3 Abs 3 (Praxis ‚abgedeckt‘): Stunden der Module sind erfasst, die Art der Aufsicht ist nicht gerechnet.
* § 4 Abs 1 (Ausbildungszeit des Diplomaufbaus, mindestens ein Ausbildungsjahr) und § 5 Abs 1 (drei Ausbildungsjahre): Aufteilung auf
  Jahre ist nicht gerechnet.
* § 5 Abs 4 Gesamtpraktika (240 ambulant, 240 Lernfamilien, 320 Behinderteneinrichtungen, 200 sozialpädagogisch): als Mindestmaße erfasst, die
  Summe der Diplom-F-Praktika über alle vier Einrichtungsarten wird nicht mit dem Gesamtumfang verglichen.
* § 6, § 7 (didaktische Grundsätze, Ausstattung), § 9 bis § 12 (Unterbrechung, Einsatz fachkompetenter Personen, gemeinsamer Unterricht,
  Praktikum nach zwei Monaten theoretischer Ausbildung in § 12 Abs 4): nicht gerechnet, Verfahrensregeln.
* §§ 13 bis 26 (Einzelprüfungen, Beurteilung, Wiederholen, Fach- und Diplomprüfung): keine Stunde und kein Datum.
* Anlagen 1 bis 4 (Ausbildungsbestätigung, Zeugnisse): Vordrucke, nicht modelliert.

-/
-- Modultabelle: §§ 2 bis 5 (Ausbildungsmodule und Praktika der Sozialbetreuungsberufe in Tirol), § 8 (Unterrichtseinheit, Wochenstunden) | `modul_fach_a_deckt_gesetz`, `ue_beispiel`

namespace AustrianLawLean.TirSBBAV

open AustrianLawLean.Grundlagen
open AustrianLawLean.TirSBBG

/-- Geltungsbeginn der modellierten Fassung (jüngste Änderung der §§ 3 und 5, 31. Mai 2025). Davor `offen`. -/
def geltungsbeginn : Datum := { jahr := 2025, monat := 5, tag := 31 }

/-- Summe einer Liste von Stundenzahlen. -/
def summe (xs : List Nat) : Nat := xs.foldl (· + ·) 0

/-- Module der Fach-Sozialbetreuung A und BA (§ 2 Abs 2 lit a bis h), Unterrichtseinheiten in der Reihenfolge des Verordnungstextes. -/
def modulFachAB : List Nat := [220, 200, 80, 40, 480, 20, 80, 80]

/-- Module der Fach-Sozialbetreuung BB (§ 3 Abs 2 lit a bis h). -/
def modulFachBB : List Nat := [340, 200, 80, 80, 120, 20, 80, 280]

/-- Module der Diplom-Sozialbetreuung A, BA und BB (§ 4 Abs 2 lit a bis e). -/
def modulDiplomAufbau : List Nat := [120, 120, 40, 80, 240]

/-- Module der Diplom-Sozialbetreuung F (§ 5 Abs 2 lit a bis i). -/
def modulDiplomF : List Nat := [340, 200, 200, 80, 480, 20, 80, 80, 320]

theorem modul_fach_a_deckt_gesetz : summe modulFachAB = theorieUE .fach := by decide

theorem modul_fach_bb_deckt_gesetz : summe modulFachBB = theorieUE .fach := by decide

theorem modul_diplom_deckt_gesetz : summe modulDiplomAufbau = theorieUE .diplomAufbau := by decide

theorem modul_diplom_f_deckt_gesetz : summe modulDiplomF = theorieUE .diplomF := by decide

/-- Mindestpraktika außerhalb der integrierten Ausbildung, Fach A und BA (§ 2 Abs 4 lit a und b): 240 und 160 Stunden. -/
def fachPraxisAusserhalbAB : List Nat := [240, 160]

/-- Mindestpraktika Fach BB (§ 3 Abs 3 lit a bis c): 320, 160 und 720 Stunden (Summe gleich dem Gesamtumfang; siehe Befunde, offen). -/
def fachPraxisBB : List Nat := [320, 160, 720]

/-- Mindestpraktika Diplom A und BA (§ 4 Abs 3 lit a und b): 240, 240 und 120 Stunden. -/
def diplomPraxisAB : List Nat := [240, 240, 120]

/-- Mindestpraktika Diplom F außerhalb der integrierten Ausbildung (§ 5 Abs 4 lit a bis d). -/
def diplomPraxisF : List Nat := [240, 240, 320, 200]

theorem fach_praxis_ab_summe : summe fachPraxisAusserhalbAB = 400 := by decide

theorem fach_praxis_bb_summe : summe fachPraxisBB = praxisStunden .fach := by decide

theorem diplom_praxis_ab_summe : summe diplomPraxisAB = 600 := by decide

theorem diplom_praxis_f_summe : summe diplomPraxisF = 1000 := by decide

/-- Mindestumfang der theoretischen Ausbildung außerhalb der integrierten Ausbildung (§ 2 Abs 3): 400 Unterrichtseinheiten. -/
def fachTheorieAusserhalbUE : Nat := 400

/-- Mindestumfang der theoretischen Ausbildung außerhalb der integrierten Ausbildung (§ 5 Abs 3): 1 000 Unterrichtseinheiten. -/
def diplomFTheorieAusserhalbUE : Nat := 1000

theorem fach_theorie_ausserhalb_passt : fachTheorieAusserhalbUE ≤ theorieUE .fach := by decide

theorem diplom_f_theorie_ausserhalb_passt : diplomFTheorieAusserhalbUE ≤ theorieUE .diplomF := by decide

/-- Eine Unterrichtseinheit der theoretischen Ausbildung dauert mindestens 45 und höchstens 50 Minuten (§ 8 Abs 2 Satz 1). -/
def ueDauerGueltig (minuten : Nat) : Bool := decide (45 ≤ minuten) && decide (minuten ≤ 50)

/-- Die Dauer der wöchentlichen Ausbildung ist höchstens 40 Wochenstunden (§ 8 Abs 1). -/
def wochenstundenGueltig (stunden : Nat) : Bool := decide (stunden ≤ 40)

/-- Beispiele: 45 und 50 Minuten sind zulässig, 44 Minuten nicht. -/
theorem ue_beispiel : ueDauerGueltig 45 = true ∧ ueDauerGueltig 50 = true ∧ ueDauerGueltig 44 = false := by decide

/-- Beispiele: 40 Wochenstunden sind zulässig, 41 nicht. -/
theorem wochen_beispiel : wochenstundenGueltig 40 = true ∧ wochenstundenGueltig 41 = false := by decide

end AustrianLawLean.TirSBBAV
