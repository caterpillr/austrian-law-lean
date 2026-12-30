/-!
# Einkommensteuertarif (§ 33 Abs 1 EStG 1988)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, <https://ris.bka.gv.at/eli/bgbl/1988/400/P33/NOR40282717>.
Abs 1 lautete am 1. Jänner 2026 gleich, und ebenso in der ab 1. Jänner 2027 geltenden Fassung
(<https://ris.bka.gv.at/eli/bgbl/1988/400/P33/NOR40282789>): Auch dort stehen die Grenzbeträge für
2026. Die Anmerkungen des RIS sind weggelassen.
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 33 `NOR40279893`, § 33 (ab 2027) `NOR40279911`.

§ 33 Abs 1: „Die Einkommensteuer beträgt jährlich
    für die ersten 13 539 Euro                               0%
    für Einkommensteile über 13 539 Euro bis 21 992 Euro    20%
    für Einkommensteile über 21 992 Euro bis 36 458 Euro    30%
    für Einkommensteile über 36 458 Euro bis 70 365 Euro    40%
    für Einkommensteile über 70 365 Euro bis 104 859 Euro   48%
    für Einkommensteile über 104 859 Euro                   50%
Für Einkommensteile über eine Million Euro beträgt der Steuersatz in den Kalenderjahren 2016 bis
2029 55%.“

§ 33 Abs 1a (Anfang): „Die für die Anwendung der Steuersätze für Einkommensteile bis eine Million
Euro festgesetzten Grenzbeträge […] unterliegen einer Inflationsanpassung nach Maßgabe des § 33a.“

§ 39 Abs 3 (<https://ris.bka.gv.at/eli/bgbl/1988/400/P39/NOR40263365>): „Die im Bescheid
festgesetzte Einkommensteuer ist auf volle Euro abzurunden oder aufzurunden. Dabei sind Beträge
unter 0,50 Euro abzurunden, Beträge ab 0,50 Euro aufzurunden.“

Inflationsanpassungsverordnung 2027, BGBl. II Nr. 260/2026
(<https://www.ris.bka.gv.at/eli/bgbl/II/2026/260/20260831>), § 2: „Die nach § 33a Abs. 3 EStG 1988
ermittelte Inflationsrate beträgt 3,4%, weshalb die für das Kalenderjahr 2026 geltenden Beträge für
das Kalenderjahr 2027 um 2,2666% periodisch anzuheben und auf volle Euro aufzurunden sind.“
§ 3 nennt für § 33 Abs. 1 die Beträge 13 846, 22 491, 37 285, 71 960 und 107 236 Euro.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Der Gesetzestext nennt die Grenzbeträge für 2026, auch in der Fassung, die ab 2027 gilt. Die Werte
  für 2027 stehen nicht im Gesetz, sondern in einer Verordnung; im RIS erscheinen sie beim
  Paragraphen nur als Anmerkung.
  Die Tabelle der Verordnung passt zu ihrer eigenen Rechenvorschrift (`tarif2027_nach_verordnung`).
* Die Grenze von einer Million Euro wird nicht angepasst: Abs 1a erfasst nur die Grenzbeträge
  „bis eine Million Euro“.
* Ohne Rundung bedeutet mehr Einkommen nie weniger netto (`mehr_brutto_mehr_netto`). Mit der
  Rundung des § 39 Abs 3 stimmt das nicht mehr ganz: Ein Cent mehr Einkommen kann einen Euro mehr
  Steuer kosten (`ein_cent_mehr`). Der Verlust bleibt aber unter einem Euro
  (`rundung_kostet_weniger_als_einen_euro`).

## Nicht modelliert

* Absetzbeträge (§ 33 Abs 2 bis 8). Die Rundung des § 39 Abs 3 gilt für die festgesetzte Steuer
  nach Abzug der Absetzbeträge; hier wird sie direkt auf die Tarifsteuer angewandt.
* Die Ermittlung des Einkommens (§ 2), negatives Einkommen (hier ist das Einkommen eine natürliche
  Zahl von Cent) und die Frage, ob das Einkommen selbst gerundet wird.
* Durchschnittssteuersatz und Progressionsvorbehalt (§ 33 Abs 10), besondere Steuersätze
  (etwa § 27a, § 30a, § 67), die Lohnsteuer.
* Die Inflationsanpassung nach § 33a selbst. Nachgerechnet wird nur die Verordnung für 2027.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** LStR 2002 Rz 767 und 767a (BMF-Findok, Fassung 26 ab 18. 12. 2025, GZ 2025-0.951.634; Abschnitte 11.1 und 11.1a, Kapitelfassung jeweils ab 18. 12. 2025; abgerufen am 14. 12. 2026; Quelle: Bundesministerium für Finanzen, Findok):
* **LStR 2002 Rz 767** (Register-Id `bmf-findok/lstr-2002/rz-767`): „Die Einkommensteuer beträgt im Jahr 2026 für die ersten 13.539 Euro 0% für Einkommensteile über 13.539 Euro bis 21.992 Euro 20% für Einkommensteile über 21.992 Euro bis 36.458 Euro 30% für Einkommensteile über 36.458 Euro bis 70.365 Euro 40% für Einkommensteile über 70.365 Euro bis 104.859 Euro 48% für Einkommensteile über 104.859 Euro 50%“. Und: „Einkommensteile über 1 Million Euro werden in den Kalenderjahren 2016 bis 2029 mit 55% besteuert.“ Verhältnis zum modellierten Gesetz (§ 33 Abs 1 EStG 1988, `NOR40279893`): **deckt** die Grenzbeträge und Sätze für 2026 und den Satz von 55 % über einer Million Euro. Die Randzahl führt die Jahre 2022 bis 2026 auf und kennt die Werte für 2027 nicht (Fassung vom 18. 12. 2025, die Verordnung BGBl. II Nr. 260/2026 ist jünger): Für 2027 (13 846, 22 491, 37 285, 71 960 und 107 236 Euro laut Verordnung, siehe oben) ist sie **offen**, nicht überholt, weil sie nur vergangene und das laufende Jahr nennt.
* **LStR 2002 Rz 767a** (Register-Id `bmf-findok/lstr-2002/rz-767a`): „Von der Erhöhung sind nur Betragswerte und keine Prozentwerte umfasst. Die ermittelten Beträge sind auf ganze Euro aufzurunden.“ Verhältnis zum modellierten Gesetz (§ 33 Abs 1a und § 33a Abs 4 EStG 1988, `NOR40279893`): **deckt** die Aufzählung der angepassten Beträge, die die Randzahl aus § 33 Abs 1a übernimmt (Grenzbeträge bis eine Million Euro, Absetzbeträge, § 34 Abs 4, § 99 Abs 2 Z 2 und andere), und die Rundung auf volle Euro nach oben (`tarif2027_nach_verordnung`: Anhebung um 2,2666 % periodisch, aufgerundet). Die Richtlinie sagt nichts zur Höhe der Anpassung (zwei Drittel der Inflationsrate, § 33a Abs 4 Satz 1); die Anpassung selbst ist im Modul nicht modelliert.

## Rechtsprechung

* Quelle für die Modellierung: VwGH 9.3.2026, Ra 2024/15/0009, ECLI:AT:VWGH:2026:RA2024150009.L01 (Stammrechtssatz Ra 2020/15/0111): »Der Steuertarif nach § 33 EStG 1988 bemisst sich nach dem
  Gesamteinkommen«. Deshalb ist die Eingabe des Tarifs eine einzige Zahl, das Einkommen.
* Offen: Der Progressionsvorbehalt (ebenda, L03 und L06) als Satz. Dafür braucht es zuerst die
  Progression des Durchschnittssteuersatzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 33 Abs 1 und § 39 Abs 3 EStG 1988, Inflationsanpassungsverordnung 2027 | `steuerfrei`, `monoton`, `grenzsteuersatz`, `mehr_brutto_mehr_netto`, `ein_cent_mehr`, `tarif2027_nach_verordnung`

namespace AustrianLawLean.EStG.Tarif

/-! ## Der Tarif -/

/-- „eine Million Euro“. Nach Abs 1a nicht inflationsangepasst. -/
def eineMillion : Nat := 1000000

/-- Steuersatz in Prozent für Einkommensteile über einer Million Euro: 55 % in den Kalenderjahren
    2016 bis 2029, sonst gilt der Satz der Stufe darunter, 50 %. -/
def spitzensatz (jahr : Nat) : Nat :=
  if 2016 ≤ jahr ∧ jahr ≤ 2029 then 55 else 50

theorem spitzensatz_fall (jahr : Nat) : spitzensatz jahr = 55 ∨ spitzensatz jahr = 50 := by
  unfold spitzensatz; split <;> simp

/-- Ein Tarif nach § 33 Abs 1 für ein Kalenderjahr. Die Steuersätze stehen fest im Gesetz;
    jährlich angepasst werden nur die fünf Grenzbeträge (in Euro). -/
structure Tarif where
  jahr : Nat
  g1 : Nat
  g2 : Nat
  g3 : Nat
  g4 : Nat
  g5 : Nat
  geordnet : g1 ≤ g2 ∧ g2 ≤ g3 ∧ g3 ≤ g4 ∧ g4 ≤ g5 ∧ g5 ≤ eineMillion

/-- „Einkommensteile über `a` bis `b`“ des Einkommens `x`, alles in Cent. Liegt `x` unter `a`,
    ist der Teil null (die Subtraktion natürlicher Zahlen schneidet bei null ab). -/
def teil (x a b : Nat) : Nat := min x b - a

/-- Die Tarifsteuer für ein Einkommen von `x` Cent, exakt in Hundertstel Cent
    (Prozentsatz mal Cent). -/
def steuerGenau (t : Tarif) (x : Nat) : Nat :=
  20 * teil x (100 * t.g1) (100 * t.g2) +
  30 * teil x (100 * t.g2) (100 * t.g3) +
  40 * teil x (100 * t.g3) (100 * t.g4) +
  48 * teil x (100 * t.g4) (100 * t.g5) +
  50 * teil x (100 * t.g5) (100 * eineMillion) +
  spitzensatz t.jahr * (x - 100 * eineMillion)

/-- § 39 Abs 3: die Steuer in vollen Euro, unter 0,50 Euro ab-, ab 0,50 Euro aufgerundet.
    Ein Euro sind 10 000 Hundertstel Cent. -/
def festgesetzt (t : Tarif) (x : Nat) : Nat := (steuerGenau t x + 5000) / 10000

/-- Was vom Einkommen bleibt, exakt, in Hundertstel Cent. -/
def nettoGenau (t : Tarif) (x : Nat) : Int := 100 * (x : Int) - steuerGenau t x

/-- Was vom Einkommen bleibt, nach Rundung der Steuer, in Cent. -/
def netto (t : Tarif) (x : Nat) : Int := (x : Int) - 100 * festgesetzt t x

/-! ## Die Jahre 2026 und 2027 -/

/-- Die Grenzbeträge laut Gesetzestext (Fassungen vom 1. Jänner und 3. Dezember 2026). -/
def tarif2026 : Tarif where
  jahr := 2026
  g1 := 13539
  g2 := 21992
  g3 := 36458
  g4 := 70365
  g5 := 104859
  geordnet := by decide

/-- Die Grenzbeträge laut § 3 der Inflationsanpassungsverordnung 2027. -/
def tarif2027 : Tarif where
  jahr := 2027
  g1 := 13846
  g2 := 22491
  g3 := 37285
  g4 := 71960
  g5 := 107236
  geordnet := by decide

/-- § 2 der Verordnung: um 2,2666 % **periodisch** anheben und auf volle Euro aufrunden. 2,2666… %
    sind zwei Drittel der Inflationsrate von 3,4 % (= 17/750); der Faktor ist also exakt 767/750,
    nicht die abgeschnittene Dezimalzahl 1,022666. -/
def anheben2027 (g : Nat) : Nat := (g * 767 + 749) / 750

/-- Der periodische Satz macht einen Unterschied: Bei 1 500 000 Euro ergibt der exakte Faktor genau
    1 534 000 Euro; mit der abgeschnittenen Dezimalzahl 1,022666 wären es (aufgerundet) nur
    1 533 999 Euro. Für die Beträge der Verordnung stimmen beide überein
    (`tarif2027_nach_verordnung`). -/
example : anheben2027 1500000 = 1534000 ∧ (1500000 * 1022666 + 999999) / 1000000 = 1533999 := by
  decide

/-- Die Tabelle in § 3 der Verordnung folgt aus der Rechenvorschrift in § 2. -/
theorem tarif2027_nach_verordnung :
    tarif2027.g1 = anheben2027 tarif2026.g1 ∧ tarif2027.g2 = anheben2027 tarif2026.g2 ∧
    tarif2027.g3 = anheben2027 tarif2026.g3 ∧ tarif2027.g4 = anheben2027 tarif2026.g4 ∧
    tarif2027.g5 = anheben2027 tarif2026.g5 := by
  decide

/-- 30 000 Euro Einkommen: 2026 sind es 4 093 Euro Tarifsteuer, 2027 nur 3 982 Euro. -/
example : festgesetzt tarif2026 3000000 = 4093 := by decide
example : festgesetzt tarif2027 3000000 = 3982 := by decide

/-- Der Satz von 55 % ist befristet. -/
example : spitzensatz 2029 = 55 ∧ spitzensatz 2030 = 50 := by decide

/-! ## Hilfssätze über einen Einkommensteil -/

theorem teil_null {x a : Nat} (b : Nat) (h : x ≤ a) : teil x a b = 0 := by
  unfold teil; omega

theorem teil_monoton {x y : Nat} (a b : Nat) (h : x ≤ y) : teil x a b ≤ teil y a b := by
  unfold teil; omega

/-- Aneinandergrenzende Teile ergeben zusammen den Teil über die ganze Strecke. -/
theorem teil_summe (x : Nat) {a b c : Nat} (hab : a ≤ b) (hbc : b ≤ c) :
    teil x a b + teil x b c = teil x a c := by
  unfold teil; omega

/-- Der Teil bis `b` und alles über `b` ergeben zusammen das Einkommen über `a`. -/
theorem teil_rest (x : Nat) {a b : Nat} (h : a ≤ b) : teil x a b + (x - b) = x - a := by
  unfold teil; omega

/-! ## Sätze -/

/-- Bis zum ersten Grenzbetrag ist die Tarifsteuer null. -/
theorem steuerfrei (t : Tarif) {x : Nat} (h : x ≤ 100 * t.g1) : steuerGenau t x = 0 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := t.geordnet
  unfold steuerGenau
  rw [teil_null _ h, teil_null _ (by omega : x ≤ 100 * t.g2), teil_null _ (by omega : x ≤ 100 * t.g3),
    teil_null _ (by omega : x ≤ 100 * t.g4), teil_null _ (by omega : x ≤ 100 * t.g5),
    (by omega : x - 100 * eineMillion = 0)]
  simp

/-- Mehr Einkommen, nie weniger Tarifsteuer. -/
theorem monoton (t : Tarif) {x y : Nat} (h : x ≤ y) : steuerGenau t x ≤ steuerGenau t y := by
  have := teil_monoton (100 * t.g1) (100 * t.g2) h
  have := teil_monoton (100 * t.g2) (100 * t.g3) h
  have := teil_monoton (100 * t.g3) (100 * t.g4) h
  have := teil_monoton (100 * t.g4) (100 * t.g5) h
  have := teil_monoton (100 * t.g5) (100 * eineMillion) h
  unfold steuerGenau
  rcases spitzensatz_fall t.jahr with hs | hs <;> rw [hs] <;> omega

/-- Der Grenzsteuersatz ist höchstens 55 %: Steigt das Einkommen um `y - x` Cent, steigt die Steuer
    um höchstens 55 Hundertstel Cent je Cent. Insbesondere hat der Tarif keine Sprungstellen. -/
theorem grenzsteuersatz (t : Tarif) {x y : Nat} (h : x ≤ y) :
    steuerGenau t y ≤ steuerGenau t x + 55 * (y - x) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := t.geordnet
  have := teil_monoton (100 * t.g1) (100 * t.g2) h
  have := teil_monoton (100 * t.g2) (100 * t.g3) h
  have := teil_monoton (100 * t.g3) (100 * t.g4) h
  have := teil_monoton (100 * t.g4) (100 * t.g5) h
  have := teil_monoton (100 * t.g5) (100 * eineMillion) h
  -- Die fünf Teile ergeben zusammen den Teil vom ersten Grenzbetrag bis zur Million.
  have kette : ∀ z, teil z (100 * t.g1) (100 * t.g2) + teil z (100 * t.g2) (100 * t.g3) +
      teil z (100 * t.g3) (100 * t.g4) + teil z (100 * t.g4) (100 * t.g5) +
      teil z (100 * t.g5) (100 * eineMillion) = teil z (100 * t.g1) (100 * eineMillion) := by
    intro z
    rw [teil_summe z (by omega : 100 * t.g1 ≤ 100 * t.g2) (by omega : 100 * t.g2 ≤ 100 * t.g3),
      teil_summe z (by omega : 100 * t.g1 ≤ 100 * t.g3) (by omega : 100 * t.g3 ≤ 100 * t.g4),
      teil_summe z (by omega : 100 * t.g1 ≤ 100 * t.g4) (by omega : 100 * t.g4 ≤ 100 * t.g5),
      teil_summe z (by omega : 100 * t.g1 ≤ 100 * t.g5) (by omega : 100 * t.g5 ≤ 100 * eineMillion)]
  have kx := kette x
  have ky := kette y
  -- Zusammen mit dem Teil über der Million: alles über dem ersten Grenzbetrag.
  have rx := teil_rest x (by omega : 100 * t.g1 ≤ 100 * eineMillion)
  have ry := teil_rest y (by omega : 100 * t.g1 ≤ 100 * eineMillion)
  unfold steuerGenau
  rcases spitzensatz_fall t.jahr with hs | hs <;> rw [hs] <;> omega

/-- Ohne Rundung gilt: mehr Einkommen, nie weniger netto. -/
theorem mehr_brutto_mehr_netto (t : Tarif) {x y : Nat} (h : x ≤ y) :
    nettoGenau t x ≤ nettoGenau t y := by
  have := grenzsteuersatz t h
  unfold nettoGenau
  omega

/-- Auch die gerundete Steuer steigt mit dem Einkommen. -/
theorem festgesetzt_monoton (t : Tarif) {x y : Nat} (h : x ≤ y) :
    festgesetzt t x ≤ festgesetzt t y := by
  have := monoton t h
  unfold festgesetzt
  omega

/-- Mit der Rundung des § 39 Abs 3 kann ein Cent mehr Einkommen netto 99 Cent weniger bedeuten:
    Bei 13 541,49 Euro beträgt die Tarifsteuer 2026 genau 0,498 Euro und wird abgerundet, bei
    13 541,50 Euro genau 0,50 Euro und wird auf einen Euro aufgerundet. -/
theorem ein_cent_mehr : netto tarif2026 1354150 + 99 = netto tarif2026 1354149 := by
  decide

/-- Mehr als das kostet die Rundung nie: Wer mehr verdient, hat netto höchstens 99 Cent weniger. -/
theorem rundung_kostet_weniger_als_einen_euro (t : Tarif) {x y : Nat} (h : x ≤ y) :
    netto t x < netto t y + 100 := by
  have := grenzsteuersatz t h
  unfold netto festgesetzt
  omega

end AustrianLawLean.EStG.Tarif
