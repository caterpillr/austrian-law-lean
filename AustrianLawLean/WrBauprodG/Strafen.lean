import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Bauproduktegesetz 2013: Strafbestimmungen (Art. 1 § 24)

Keine Rechtsauskunft. Siehe README.

Fassung: Art. 1 § 24 (`LWI40015481`), Gesetzesnummer `20000459` (RIS, Landesrecht Wien), in Kraft seit 13. 7. 2022
(LGBl. Nr. 34/2022). Die frühere Fassung (`LWI40014631`, LGBl. Nr. 13/2021, 13. 2. 2021 bis 12. 7. 2022) hatte andere
Strafrahmen: Z 1 bis 4 „bis 20.000 Euro“, Z 5 bis 21 „bis 50.000 Euro“ ohne Mindestbetrag, und andere Dauerdelikte.
Sie ist hier nicht modelliert: `ergebnis` gibt für Taten vor dem 13. 7. 2022 `nichtGeregelt` aus.

Wortlaut (Art. 1 § 24):
* Abs 1, Eingang: „Wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der ordentlichen Gerichte fallenden
  strafbaren Handlung bildet, begeht eine Verwaltungsübertretung, wer“ (Z 1 bis 26).
* Abs 2: „in den Fällen der Z 1 bis 4 mit einer Geldstrafe bis 50.000 Euro und in den Fällen der Z 5 bis 26 mit einer
  Geldstrafe von mindestens 2.500 Euro und höchstens 50.000 Euro zu bestrafen.“
* Abs 3: „Die Verwaltungsübertretungen gemäß Abs. 1 Z 1 bis 11 und Z 13 bis 26 gelten als Dauerdelikte.“
* Abs 6: Verfall möglich bei Z 4 bis 11, 14 bis 16, 18, 19, 21 und 26.

Annahmen: Die Tatzeit ist der Tag, an dem die Tat beginnt (Eingabe). Eine Tat, die vor dem 13. 7. 2022 beginnt und danach
andauert (Dauerdelikt), ist `nichtGeregelt`, nicht die neue Fassung. Die Ziffer z ist die Nummer des Abs 1 (1 bis 26);
andere Zahlen sind keine Tatbestände. Ob die Tat eine gerichtlich strafbare Handlung bildet, ist eine Tatfrage und kommt
als Eingabe; die Antwort ‚keine Verwaltungsübertretung‘ gilt nur dann, wenn diese Eingabe `true` ist. Dasselbe gilt für
den Tatbestand der Ziffer: `ergebnis` setzt voraus, dass die Tat die Ziffer erfüllt (Eingabe, nicht geprüft).

## Rechtsprechung

Die Suche nach dem Titel „Wiener Bauproduktegesetz“ (Vwgh, Lvwg, Vfgh) fand keinen Rechtssatz. Die am 30. 12. 2026 gelaufene Norm- und
Wortsuche fand keine Entscheidung, die § 24 nennt; die Wortsuche fand Entscheidungen zu §§ 11 und 12.

## Geltungsbeginn

Art. 2 (Inkrafttreten): „Dieses Gesetz tritt einen Monat nach seiner Kundmachung in Kraft.“ Für § 24 gilt die Fassung
`LWI40015481` seit 13. 7. 2022 (Kopf des RIS-Dokuments, Änderung LGBl. Nr. 34/2022). Taten davor: `ergebnis` gibt `nichtGeregelt`
aus; sie werden nicht nach der Fassung von 2021 gerechnet.

## Befunde

* Das Gesetz kennt zwei Strafrahmen, und die Grenze liegt zwischen Z 4 und Z 5: Z 1 bis 4 haben keinen Mindestbetrag, Z 5 bis
  26 mindestens 2.500 Euro (`grenze_z4_z5`). Beide haben als Obergrenze 50.000 Euro (`hoechst_50000`).
* Die Ziffer 12 (Folge leisten zu Bescheiden) ist die einzige Ziffer von 1 bis 26, die kein Dauerdelikt ist (`dauerdelikt_ausnahme_z12`).
* Die Ziffern mit Verfallsmöglichkeit (Abs 6) sind alle Dauerdelikte (`verfall_nur_dauerdelikt`). Das ist eine Mengenbeziehung zwischen
  den beiden Ziffernlisten, kein Tatbestandsmerkmal des Verfalls.

## Nicht modelliert

* Anwendungsbereich (Art. 1 § 1): ausschließlich dem Bund zugewiesene Angelegenheiten sind ausgenommen, der III. Abschnitt gilt
  nur für serienmäßig hergestellte Produkte. Ob die Tat darunter fällt, gehört zur Eingabe, dass die Ziffer erfüllt ist.
* Abs 1 Z 22 (Bauprodukte nach harmonisierten Normen und ETA der Baustoffliste ÖE): „ohne dass es den in der Baustoffliste
  ÖE kundgemachten Leistungsanforderungen oder Verwendungsbestimmungen entspricht und es das CE-Kennzeichen trägt“. Ob schon
  das Fehlen eines der beiden Merkmale genügt, ist offen; die Bedingung ist nicht modelliert. Die Ziffer hat den Rahmen von
  Abs 2.
* Abs 4 (Etikett, Verpackung, Begleitunterlagen stehen einer Kennzeichnung gleich) und Abs 5 (Zufluss der Geldstrafen an das Institut).
* Abs 6, Bedingung des Verfalls: „wenn der Wirtschaftsakteur oder die Wirtschaftsakteurin nicht sicherstellt, dass diese Bauprodukte
  nicht auf dem Markt bereitgestellt werden“. `verfallMoeglich` sagt nur, welche Ziffern erfasst sind.
* Verjährung (Abs 3 Satz 2, Beginn ab Herstellung des rechtskonformen Zustands) und § 31 VStG: nur als Text, keine Frist gerechnet.
* Versuch (§ 24 ordnet, anders als Vorarlberg § 36 Abs 6, keine Versuchsstrafbarkeit an), Teilnahme, Zusammentreffen mit anderen Verwaltungsstrafbestimmungen (VStG § 22 Abs 2, § 1 Abs 2 für Taten vor 2022).
* Strafbemessung innerhalb des Rahmens (VStG § 19), Unterschreiten des Mindestbetrags (VStG § 20, außerordentliche Milderung), Ersatzfreiheitsstrafe (nur als Text: bis sechs Wochen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 1 § 24 Wiener Bauproduktegesetz 2013 (Strafrahmen, Dauerdelikt, Verfall, Subsidiarität; Fassung ab 13. 7. 2022) | `grenze_z4_z5`, `dauerdelikt_ausnahme_z12`

namespace AustrianLawLean.WrBauprodG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Der Strafrahmen in Euro. `mindest = none`: die Norm nennt keinen Mindestbetrag (kein Wert gesetzt). -/
structure Strafrahmen where
  mindest : Option Nat
  hoechst : Nat
  deriving DecidableEq, Repr

/-- Ergebnis für eine Tat: ein Rahmen, oder ein benannter Grund, warum § 24 nicht gilt oder nichts sagt. -/
inductive Ergebnis where
  /-- Verwaltungsübertretung nach § 24 Abs 1 mit diesem Rahmen. -/
  | rahmen (r : Strafrahmen)
  /-- Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung (Abs 1, Eingang): keine Verwaltungsübertretung. -/
  | gerichtlichStrafbar
  /-- Das Modell sagt nichts: die Ziffer ist kein Tatbestand des Abs 1 oder die Tat liegt vor dem 13. 7. 2022. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Inkrafttreten der modellierten Fassung (LGBl. Nr. 34/2022). -/
def inkraft : Datum := ⟨2022, 7, 13⟩

/-- Abs 2: Strafrahmen je Ziffer. Z 1 bis 4 ohne Mindestbetrag, Z 5 bis 26 mindestens 2.500 Euro, beide höchstens 50.000
    Euro. `none` für Ziffern außerhalb von 1 bis 26. -/
def rahmenZ (z : Nat) : Option Strafrahmen :=
  if 1 ≤ z ∧ z ≤ 4 then some ⟨none, 50000⟩
  else if 5 ≤ z ∧ z ≤ 26 then some ⟨some 2500, 50000⟩
  else none

/-- Abs 3 Satz 1: Dauerdelikt bei Z 1 bis 11 und Z 13 bis 26; Z 12 ist keines. -/
def dauerdelikt (z : Nat) : Bool := decide (1 ≤ z ∧ z ≤ 26) && decide (z ≠ 12)

/-- Abs 6: Verfall möglich bei Z 4 bis 11, 14 bis 16, 18, 19, 21 und 26. -/
def verfallMoeglich (z : Nat) : Bool :=
  decide ((4 ≤ z ∧ z ≤ 11) ∨ (14 ≤ z ∧ z ≤ 16) ∨ z = 18 ∨ z = 19 ∨ z = 21 ∨ z = 26)

/-- Ergebnis für eine Tat, die am `tatbeginn` anfängt, Ziffer `z`. `gerichtlich` ist die Tatfrage aus Abs 1 (Eingabe). -/
def ergebnis (tatbeginn : Datum) (z : Nat) (gerichtlich : Bool) : Ergebnis :=
  if Datum.lt tatbeginn inkraft then .nichtGeregelt
  else match rahmenZ z with
    | some r => if gerichtlich then .gerichtlichStrafbar else .rahmen r
    | none => .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- Z 4 hat keinen Mindestbetrag, Z 5 mindestens 2.500 Euro; beide höchstens 50.000 Euro (Abs 2; Entfaltung der Definition). Ab Z 5 gilt der Mindestbetrag für alle Ziffern: `mindest_ab_z5`. -/
theorem grenze_z4_z5 :
    rahmenZ 4 = some ⟨none, 50000⟩ ∧ rahmenZ 5 = some ⟨some 2500, 50000⟩ := by
  decide

/-- Für alle Ziffern 1 bis 26 ist die Höchststrafe 50.000 Euro (Abs 2). Der Mindestbetrag steht in `mindest_ab_z5`. -/
theorem hoechst_50000 :
    ∀ z : Fin 27, (1 ≤ z.val ∧ z.val ≤ 26) → (rahmenZ z.val).map (·.hoechst) = some 50000 := by
  decide

theorem mindest_ab_z5 :
    ∀ z : Fin 27, 5 ≤ z.val → z.val ≤ 26 → (rahmenZ z.val).map (·.mindest) = some (some 2500) := by
  decide

/-- Z 12 ist die einzige Ziffer von 1 bis 26, die kein Dauerdelikt ist (Abs 3 Satz 1). -/
theorem dauerdelikt_ausnahme_z12 :
    ∀ z : Fin 27, (1 ≤ z.val ∧ z.val ≤ 26) → (dauerdelikt z.val = false ↔ z.val = 12) := by
  decide

/-- Jede Ziffer mit Verfallsmöglichkeit (Abs 6) ist auch ein Dauerdelikt (Abs 3); Mengenbeziehung, keine Voraussetzung des Verfalls. -/
theorem verfall_nur_dauerdelikt :
    ∀ z : Fin 27, verfallMoeglich z.val = true → dauerdelikt z.val = true := by
  decide

/-- Beispiel Z 5 in Wien, Tat im Jahr 2026, keine gerichtliche Strafbarkeit: Rahmen 2.500 bis 50.000 Euro. -/
theorem beispiel_z5_2026 :
    ergebnis ⟨2026, 3, 1⟩ 5 false = .rahmen ⟨some 2500, 50000⟩ := by
  decide

/-- Beispiel: Die Tat bildet eine gerichtliche Straftat (Eingabe `true`): keine Verwaltungsübertretung nach § 24. -/
theorem beispiel_wien_gerichtlich :
    ergebnis ⟨2026, 3, 1⟩ 5 true = .gerichtlichStrafbar := by
  decide

/-- Grenze zum Inkrafttreten: am 12. 7. 2022 nichts Geregeltes, am 13. 7. 2022 der Rahmen der Ziffer 4. -/
theorem stichtag_2022 :
    ergebnis ⟨2022, 7, 12⟩ 4 false = .nichtGeregelt ∧
    ergebnis ⟨2022, 7, 13⟩ 4 false = .rahmen ⟨none, 50000⟩ := by
  decide

end AustrianLawLean.WrBauprodG.Strafen
