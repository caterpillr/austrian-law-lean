import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Gemeinde-Verwaltungsabgabentarif 2026 und 2027: die Tarifposten

Keine Rechtsauskunft. Siehe README.

Fassung: Tarif 2026 (LGBl. Nr. 83/2025, RIS `LNO40083566`, Gesetzesnummer 20001473, seit 1. 1. 2026) und Tarif 2027
(Kundmachung LGBl. Nr. 71/2026, ausgegeben am 16. 12. 2026, Landesgesetzblatt-Suche des RIS `LGBLA_NI_20261216_71`; gilt ab
1. 1. 2027). Beide ergehen nach § 2 Abs 5 NÖ Landes- und Gemeinde-Verwaltungsabgabengesetz (`LNO40063399`). Sie betreffen die
Angelegenheiten des eigenen Wirkungsbereiches der Gemeinden. Beträge in Cent.

Aus der Kundmachung 2027 (LGBl. Nr. 71/2026, keine RIS-Dokumentnummer): ‚Ab 1. Jänner 2027 lautet der Tarif über das Ausmaß der
Verwaltungsabgaben in den Angelegenheiten des eigenen Wirkungsbereiches der Gemeinden‘; der in § 2 Abs 1 des Gesetzes genannte
Betrag lautet ‚statt € 1.000,– € 1.462,–‘.

Aus dem Tarif 2026 (`LNO40083566`): „Ab 1. Jänner 2026 lautet der Tarif über das Ausmaß der Verwaltungsabgaben in den
Angelegenheiten des eigenen Wirkungsbereiches der Gemeinden:“

## Geltungsbeginn

Der Tarif 2027 wurde am 16. 12. 2026 kundgemacht und gilt ab 1. 1. 2027; keine Rückwirkung. Maßgebend ist der Tag, an dem die
Abgabepflicht entsteht (§ 4 Abs 1, `Berechnung`). Außerhalb der Jahre 2026 und 2027 (frühere Tarife, noch nicht kundgemachte Valorisierung)
liefert `jahrZu` nichts.

## Befunde

* **Dieselbe Nummer, anderer Inhalt:** Die Tarifposten 30 bis 32 sind 2027 neu gefasst. 2026: Nr. 30 andere bauliche Anlagen und
  Abbrüche (79,00 Euro), Nr. 31 Heizkessel und Feuerungsanlagen (49,50), Nr. 32 Lagerung brennbarer Flüssigkeiten (49,50). 2027:
  Nr. 30 ‚sonstige baubehördliche Bewilligungen‘ (81,50), Nr. 31 ‚vereinfachtes Verfahren‘ (51,00), Nr. 32 entfällt
  (`ansatz_32_entfaellt`, `tp31_2026_2027`). Auch Nr. 29 ist enger gefasst: 2027 ‚Neu- und Zubauten von Gebäuden‘.

## Rechtsprechung

Zu den Tarifposten ist keine Entscheidung modelliert; zum Gesetz siehe `Berechnung`.

## Nicht modelliert

* Die Landesverwaltungsabgaben (NÖ Landes-Verwaltungsabgabentarif).
* Ob eine Amtshandlung in den eigenen Wirkungsbereich der Gemeinde fällt und welche Tarifpost sie erfüllt (Eingabe der
  Tarifpost).
* Die Tarife bis 31. 12. 2025.
-/

-- Modultabelle: NÖ Gemeinde-Verwaltungsabgabentarif 2026 und 2027 (LGBl. Nr. 71/2026): alle festen Ansätze, Jahr nach Stichtag, Nummern 30 bis 32 neu belegt | `ansatz_32_entfaellt`, `tp31_2026_2027`, `ansatz_steigt`

namespace AustrianLawLean.NoeGemeindeAbgabentarif

open Grundlagen (Datum)

/-- Das Tarifjahr. -/
inductive Jahr where
  | j2026
  | j2027
  deriving DecidableEq, Repr

/-- Das Tarifjahr zu einem Tag; `none` für einen unmöglichen Tag und für Tage außerhalb von 2026 und 2027. -/
def jahrZu (d : Datum) : Option Jahr :=
  if d.gueltig = false then none
  else if d.jahr = 2026 then some .j2026
  else if d.jahr = 2027 then some .j2027
  else none

/-- Die Tarifposten mit einem festen Ansatz (Teile `a`, `b`, … nach der Gliederung des Tarifs). Die Posten 29 und 37 (Rechensatz mit
    Mindestbetrag), 34 und 35 (Vielfache) stehen in `Berechnung`; 21, 23 und 36 entfallen in beiden Fassungen. -/
inductive Post where
  | tp1 | tp2 | tp3 | tp4 | tp5 | tp6 | tp7
  | tp8a | tp8b | tp9a | tp9b | tp10a | tp10b | tp11a | tp11b
  | tp12a | tp12b | tp13a | tp13b
  | tp14aa | tp14bb | tp14b | tp14c | tp14d
  | tp15a | tp15b | tp16 | tp17a
  /-- Je angefangenen Monat; höchstens nach `hoechstens17b`. -/
  | tp17b
  | tp18 | tp19 | tp20a | tp20b | tp20c | tp22 | tp24 | tp25 | tp26 | tp27 | tp28
  | tp30 | tp31 | tp32 | tp33
  | tp38a | tp38b | tp38c | tp39 | tp40
  deriving DecidableEq, Repr

/-- Alle Posten mit festem Ansatz. -/
def allePosten : List Post :=
  [.tp1, .tp2, .tp3, .tp4, .tp5, .tp6, .tp7, .tp8a, .tp8b, .tp9a, .tp9b, .tp10a, .tp10b, .tp11a, .tp11b, .tp12a, .tp12b,
   .tp13a, .tp13b, .tp14aa, .tp14bb, .tp14b, .tp14c, .tp14d, .tp15a, .tp15b, .tp16, .tp17a, .tp17b, .tp18, .tp19, .tp20a,
   .tp20b, .tp20c, .tp22, .tp24, .tp25, .tp26, .tp27, .tp28, .tp30, .tp31, .tp32, .tp33, .tp38a, .tp38b, .tp38c, .tp39, .tp40]

/-- Die Liste ist vollständig. -/
theorem allePosten_vollstaendig (p : Post) : p ∈ allePosten := by cases p <;> decide

/-- Der Ansatz des Tarifs in Cent; `none`, wenn die Post im Tarif des Jahres entfallen ist (nur Nr. 32 ab 2027). -/
def ansatz : Jahr → Post → Option Nat
  | .j2026, p => some (match p with
    | .tp1 => 1120 | .tp2 => 1120 | .tp3 => 415 | .tp4 => 415 | .tp5 => 285 | .tp6 => 415 | .tp7 => 415
    | .tp8a => 68000 | .tp8b => 45300 | .tp9a => 2820 | .tp9b => 4240 | .tp10a => 5650 | .tp10b => 8450
    | .tp11a => 9900 | .tp11b => 12700 | .tp12a => 1900 | .tp12b => 4380 | .tp13a => 1900 | .tp13b => 4380
    | .tp14aa => 1190 | .tp14bb => 580 | .tp14b => 3530 | .tp14c => 5900 | .tp14d => 9200
    | .tp15a => 9200 | .tp15b => 29700 | .tp16 => 1900 | .tp17a => 2400 | .tp17b => 5900
    | .tp18 => 1900 | .tp19 => 1550 | .tp20a => 14400 | .tp20b => 21600 | .tp20c => 27600 | .tp22 => 31800
    | .tp24 => 4950 | .tp25 => 4950 | .tp26 => 2110 | .tp27 => 1900 | .tp28 => 3800
    | .tp30 => 7900 | .tp31 => 4950 | .tp32 => 4950 | .tp33 => 4240
    | .tp38a => 1900 | .tp38b => 3800 | .tp38c => 7600 | .tp39 => 1900 | .tp40 => 1900)
  | .j2027, p => match p with
    | .tp32 => none
    | .tp1 => some 1160 | .tp2 => some 1160 | .tp3 => some 430 | .tp4 => some 430 | .tp5 => some 295
    | .tp6 => some 430 | .tp7 => some 430 | .tp8a => some 70100 | .tp8b => some 46700 | .tp9a => some 2910
    | .tp9b => some 4370 | .tp10a => some 5800 | .tp10b => some 8750 | .tp11a => some 10200 | .tp11b => some 13100
    | .tp12a => some 1960 | .tp12b => some 4520 | .tp13a => some 1960 | .tp13b => some 4520 | .tp14aa => some 1230
    | .tp14bb => some 600 | .tp14b => some 3640 | .tp14c => some 6100 | .tp14d => some 9450 | .tp15a => some 9450
    | .tp15b => some 30700 | .tp16 => some 1960 | .tp17a => some 2470 | .tp17b => some 6100 | .tp18 => some 1960
    | .tp19 => some 1600 | .tp20a => some 14800 | .tp20b => some 22300 | .tp20c => some 28500 | .tp22 => some 32800
    | .tp24 => some 5100 | .tp25 => some 5100 | .tp26 => some 2180 | .tp27 => some 1960 | .tp28 => some 3920
    | .tp30 => some 8150 | .tp31 => some 5100 | .tp33 => some 4370 | .tp38a => some 1960 | .tp38b => some 3920
    | .tp38c => some 7800 | .tp39 => some 1960 | .tp40 => some 1960

/-- Der feste Ansatz nach dem Tarif des Tages `stichtag`; `none` außerhalb von 2026 und 2027 und für die entfallene Post. -/
def ansatzAm (stichtag : Datum) (p : Post) : Option Nat := (jahrZu stichtag).bind fun j => ansatz j p

example : ansatzAm ⟨2026, 12, 31⟩ .tp32 = some 4950 ∧ ansatzAm ⟨2027, 1, 1⟩ .tp32 = none ∧ ansatzAm ⟨2025, 12, 31⟩ .tp32 = none := by
  decide

/-- **Satz:** Von den Posten mit festem Ansatz entfällt nur Nr. 32, und nur im Tarif 2027. -/
theorem ansatz_32_entfaellt (j : Jahr) (p : Post) : ansatz j p = none ↔ j = .j2027 ∧ p = .tp32 := by
  cases j <;> cases p <;> simp [ansatz]

/-- **Satz:** Nr. 31 kostet 2026 49,50 Euro (Heizkessel, Feuerungsanlagen, Blockheizkraftwerke) und 2027 51,00 Euro
    (vereinfachtes Verfahren); Nr. 30 steigt von 79,00 auf 81,50 Euro. Der Gegenstand der Posten ist verschieden (Dateikopf). -/
theorem tp31_2026_2027 :
    ansatz .j2026 .tp31 = some 4950 ∧ ansatz .j2027 .tp31 = some 5100 ∧
    ansatz .j2026 .tp30 = some 7900 ∧ ansatz .j2027 .tp30 = some 8150 := by decide

/-- **Satz:** Keine Post ist 2027 billiger als 2026 (bei den Posten 30 und 31 ist dabei nur die Nummer verglichen). -/
theorem ansatz_steigt (p : Post) (a b : Nat) (ha : ansatz .j2026 p = some a) (hb : ansatz .j2027 p = some b) : a < b := by
  cases p <;> simp [ansatz] at ha hb <;> omega

/-- Die Posten sind nicht leer: Eine Bewilligung (Nr. 1) kostet 11,20 bzw. 11,60 Euro, der Jahreswechsel entscheidet. -/
example : (jahrZu ⟨2026, 12, 31⟩).bind (ansatz · .tp1) = some 1120 ∧ (jahrZu ⟨2027, 1, 1⟩).bind (ansatz · .tp1) = some 1160 ∧
    jahrZu ⟨2025, 12, 31⟩ = none ∧ jahrZu ⟨2028, 1, 1⟩ = none ∧ jahrZu ⟨2027, 2, 29⟩ = none := by decide

example : ansatz .j2027 .tp32 = none := (ansatz_32_entfaellt _ _).mpr ⟨rfl, rfl⟩

end AustrianLawLean.NoeGemeindeAbgabentarif
