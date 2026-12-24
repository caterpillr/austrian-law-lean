import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Rundung
import AustrianLawLean.LandesAbg.Naturabgaben

/-!
# Indexregeln der Naturschutzabgaben in Tirol und Vorarlberg

Fassung: RIS, Landesrecht, gelesen am 24. Dezember 2026 über die Webseite des RIS:

* Tiroler Naturschutzgesetz 2005 § 19 (`LTI40053222`, Fassung ab 1. Jänner 2026; der Text ist in der Fassung vom 24. 12. 2026 gleich). Abs 5a
  und 5b wurden durch LGBl. Nr. 73/2024 eingefügt (Art. 2 Z 6); nach dessen Art. 6 Abs 1 tritt das mit Ablauf des Tages der Kundmachung
  (14. 11. 2024) in Kraft.
* Tiroler Verordnungen nach § 19 Abs 5a: LGBl. Nr. 4/2025 (für 2025, rückwirkend mit 1. 1. 2025), Nr. 84/2025 (für 2026) und Nr. 106/2026
  (für 2027, kundgemacht am 22. 12. 2026), jeweils § 1 und § 2.
* Vorarlberger Gesetz über Naturschutz und Landschaftsentwicklung § 13 (`LVB40038792`, Fassung ab 4. September 2019, LGBl. Nr. 67/2019).

„Die Beträge nach Abs. 3 oder die mit Verordnung nach Abs. 5 festgelegten Beträge erhöhen oder vermindern sich jährlich in dem Ausmaß, das sich
aus der Änderung des von der Statistik Austria verlautbarten Verbraucherpreisindex 2020 oder des an seine Stelle tretenden Index für den Juni des
vorangegangenen Jahres gegenüber dem Juni des zweitvorangegangenen Jahres ergibt, wobei die Erhöhung höchstens 5 v.H. betragen darf. Die sich
ändernden Beträge sind kaufmännisch auf volle Cent zu runden.“ und „Die zuletzt kundgemachten Beträge bilden die Ausgangsbasis für die nächste
Valorisierung.“ sowie „Für das Jahr 2024 ist keine Valorisierung vorzunehmen.“ (Tirol, § 19 Abs 5a)

„Die im Abs. 2 genannten Abgabensätze ändern sich jeweils zu Beginn eines Jahres um jenen Hundertsatz, um den sich der in Vorarlberg allgemein
verwendete Baukostenindex seit dem 1. Jänner 1994 geändert hat. Der neue Abgabensatz nach Abs. 2 lit. b ist auf einen vollen Centbetrag
abzurunden; der neue Abgabensatz nach Abs. 2 lit. a hat die Hälfte dieses abgerundeten Abgabensatzes nach Abs. 2 lit. b zu betragen.“
(Vorarlberg, § 13 Abs 4)

## Geltungsbeginn

* **Tirol:** § 19 Abs 3 in der modellierten Höhe und die Abs 5a und 5b gelten seit 15. 11. 2024 (LGBl. Nr. 73/2024 Art. 6 Abs 1; dort keine
  Übergangsbestimmung zu § 19). Für 2024 keine Valorisierung (Abs 5a letzter Satz). Die Verordnungen gelten je für ein Kalenderjahr (§ 2).
  `verlautbart` gibt für frühere Tage und ab 2028 `none`.
* **Vorarlberg:** § 13 in der Fassung ab 4. 9. 2019 (LGBl. Nr. 67/2019; nur Verweis und Name des Amtsblatts geändert). `vbgSaetze` gibt für
  frühere Tage `none`. Die Fassung davor (LGBl. Nr. 58/2001, gelesen mit Stichtag 1. 1. 2019) rechnet in Abs 2 und 4 gleich; `vbgSaetze` deckt sie
  trotzdem nicht ab.

## Rechtsprechung

Keine gefunden, die eine der beiden Indexregeln auslegt. Abgefragt am 24. 12. 2026 über die Webseite des RIS (Trefferzeilen):

| Abfrage | VwGH | VfGH | LVwG |
|---|---|---|---|
| Norm § 19 Tiroler Naturschutzgesetz 2005 | 9 (3 Geschäftszahlen) | 0 | 11 |
| Norm § 13 Vorarlberger Naturschutzgesetz | 38 | nicht abgefragt | nicht abgefragt |
| Suchworte ‚Naturschutzabgabe Valorisierung‘ | 0 | 0 | 0 |
| Suchworte ‚Naturschutzabgabe Baukostenindex‘ | 5 | 1 (G 92/99, Beschluss) | 0 |

Die gelesenen Tiroler Entscheidungen ergingen alle vor der Einfügung des Abs 5a. Die gelesenen Vorarlberger Entscheidungen (etwa VwGH
2004/17/0211, 2003/17/0009; VfGH G 92/99) geben Abs 4 wieder, teils in der früheren Fassung mit Abrundung auf volle 10 Groschen; eine Auslegung
der Indexrechnung enthalten die Stellen zum Baukostenindex nicht.

## Befunde

* **Die Tiroler Verordnungen passen zur Kette aus den gerundeten Beträgen.** Mit den Faktoren 1,030 (2025), 1,033 (2026) und 1,032 (2027) und der
  Rundung auf volle Cent ergibt jeder der sechs Beträge jedes Jahres aus dem Vorjahresbetrag genau den verordneten (`tirol_kette`). Unter den
  Faktoren in ganzen Promille legt der Höchstbetrag für Sportanlagen jeden der drei eindeutig fest (`tirol_faktor_eindeutig`).
* **Gerechnet wird mit der verlautbarten Jahresveränderung (Lesart).** Das ‚Ausmaß‘ der Änderung ist hier die von der Statistik Austria auf eine
  Nachkommastelle verlautbarte Veränderung gegenüber dem Juni davor: plus 3,0 Prozent im Juni 2024 und plus 3,3 Prozent im Juni 2025 (VPI 2020:
  Juni 2023 120,4, Juni 2024 124,0, Juni 2025 128,1; offene Daten, data.statistik.gv.at, Datensatz `OGD_vpi20_VPI_2020_1`, abgerufen am
  24. 12. 2026). Darauf stützen sich LGBl. Nr. 4/2025 und 84/2025. Die Gegenlesart, der ungerundete Quotient der Indexwerte, passt zu ihnen nicht:
  Höchstbetrag 2025 45.315,61 statt 45.320,00 Euro, Seilbahnen 2026 2,35 statt 2,34 Euro, Höchstbetrag 2026 46.818,48 statt 46.815,56 Euro
  (`gegenlesart_indexquotient_passt_nicht`). Der Faktor 1,032 für 2027 ist **aus der Verordnung zurückgerechnet**; der Wert für Juni 2026 ist nicht
  gelesen.
* **Ohne die Zwischenrundung käme ein anderer Betrag heraus:** Bei den Seilbahnen ergäben die drei Faktoren, auf den Gesetzesbetrag von 2,20 Euro
  auf einmal angewendet, 2,42 statt 2,41 Euro (`kette_statt_gesetzesbetrag`).
* **Der gerundete Betrag kann um mehr als 5 v.H. steigen.** Die Grenze wird hier auf die Änderung des Index angewendet und erst danach gerundet
  (**Lesart**, nach der Reihenfolge der Sätze). Dann wird aus 27,50 Cent bei einem Indexanstieg von 10 v.H. ein Betrag von 29 Cent, das sind 5,45 v.H.
  (`ueber_fuenf_prozent`); mehr als einen halben Cent über den 105 v.H. liegt er nie (`erhoehung_hoechstens`).
* **Die Abbauabgabe bleibt bei kleiner Teuerung stehen.** Weil die gerundeten Beträge die Ausgangsbasis sind, bleiben 30 Cent je m³ bei jedem
  Jahresfaktor von 0,984 bis 1,016 unverändert, auch über beliebig viele Jahre (`abbau_bleibt_stehen`); beim Faktor 1,017 werden daraus 31 Cent
  (`abbau_grenzen`). Gezeigt ist das für 30 Cent.
* **Die Beträge können unter die des Gesetzes fallen:** Die Kappung gilt nur für Erhöhungen; eine Senkung des
  Index kann den Betrag unter den des Gesetzes drücken (bei 27,50 Cent und 2 v.H. auf 27 Cent, `senkung_unter_gesetz`).
* **Vorarlberg rechnet anders:** immer vom 1. 1. 1994 aus, ohne Kette; lit b wird abgerundet und lit a ist genau die Hälfte davon
  (`vbg_haelfte`, `vbg_abrundung`). **Anwendung** auf kleine Indexänderungen: Wegen des Abrundens von 41,40 Cent senkt ein Anstieg des Index um
  1 v.H. seit 1994 den Satz von 41,40 auf 41 Cent, bei 1,5 v.H. sind es 42 Cent (`vbg_kleiner_anstieg_senkt`). Der tatsächliche Index ist nicht gelesen.

## Nicht modelliert

* Die Erhöhung durch Verordnung nach Tirol § 19 Abs 5 (bis zum Doppelten); sie bildet dann die Ausgangsbasis. Die Titelsuche im Landesgesetzblatt
  nach ‚Naturschutzabgabe‘ fand nur die drei Verordnungen nach Abs 5a.
* Die früheren Fassungen (Tirol vor dem 15. 11. 2024; Vorarlberg vor dem 4. 9. 2019) und LGBl. Nr. 72/2025, die letzte Änderung des § 19 (nicht gelesen).
* Welche Verordnung für einen Abgabenanspruch gilt (§ 19 Abs 4, siehe Annahmen in `AustrianLawLean.LandesAbg.Naturabgaben`).
* Die Verlautbarung der Statistik Austria selbst: Die Veränderung ist Eingabe.
* Die Vorarlberger Indexwerte und die Verlautbarungen im Amtsblatt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Indexregeln der Naturschutzabgaben: Tirol § 19 Abs 5a und 5b (Kette aus den zuletzt kundgemachten, gerundeten Beträgen, Kappung der Erhöhung, Verordnungen 2025 bis 2027) und Vorarlberg § 13 Abs 4 (Baukostenindex seit 1994) | `tirol_kette`, `erhoehung_hoechstens`, `abbau_bleibt_stehen`, `vbg_abrundung`

namespace AustrianLawLean.LandesAbg.NaturabgabenIndex

open AustrianLawLean.Grundlagen

/-! ## Tirol: die Rechenregel (§ 19 Abs 5a)

Beträge in **Hundertstel Cent** (27,50 Cent = 2750). -/

/-- Kaufmännisch auf volle Cent gerundet (§ 19 Abs 5a zweiter Satz): `b` mal `z` durch `n`, Ergebnis wieder in Hundertstel Cent. -/
def runden (b z n : Nat) : Nat := rundeKaufmaennisch (b * z) n 100

/-- Der neue Betrag aus dem zuletzt kundgemachten `b` und der Jahresveränderung des Index als `faktor` in Promille (1030 = plus 3,0 Prozent,
    fallende Preise unter 1000): Ändert sich der Index nicht, ändert sich der Betrag nicht (gerundet werden nur „Die sich ändernden Beträge“);
    eine Erhöhung ist mit 5 v.H. begrenzt, eine Senkung nicht. `none` beim unmöglichen Faktor 0.
    **Lesart:** `faktor` ist die von der Statistik Austria verlautbarte, auf eine Nachkommastelle gerundete Veränderung für den Juni des
    vorangegangenen gegenüber dem Juni des zweitvorangegangenen Jahres, nicht der ungerundete Quotient der Indexwerte
    (`gegenlesart_indexquotient_passt_nicht`).
    **Lesart:** zuerst die Grenze, dann die Rundung.
    **Lesart:** Ohne Indexänderung bleibt auch ein Betrag mit halbem Cent ungerundet (`ohne_aenderung`).
    @key 20000252/p19/abs5a/satz1
    @key 20000252/p19/abs5a/satz2
    @key 20000252/p19/abs5a/satz4 -/
def valorisiert (b faktor : Nat) : Option Nat :=
  if faktor = 0 then none
  else if faktor = 1000 then some b
  else some (runden b (min faktor 1050) 1000)

/-- Ohne Veränderung bleiben 27,50 Cent; schon ein Rückgang um 0,1 v.H. ändert den Betrag, der dann auf 27 Cent gerundet wird. Zum unmöglichen
    Faktor 0 gibt es keinen Betrag. -/
theorem ohne_aenderung : valorisiert 2750 1000 = some 2750 ∧ valorisiert 2750 999 = some 2700 ∧ valorisiert 2750 0 = none := by decide

/-- Die Beträge des § 19 Abs 3 und der Verordnungen: fünf Vorhaben und der Höchstbetrag für Sportanlagen. -/
inductive Posten where
  /-- lit a, je m³. -/
  | abbau
  /-- lit b, je Meter Trasse. -/
  | seilbahn
  /-- lit c, je m². -/
  | sportanlage
  /-- lit c, Höchstbetrag. -/
  | sportHoechst
  /-- lit d, je tausend m³. -/
  | schnee
  /-- lit e, je Sekundenliter. -/
  | strom
  deriving DecidableEq, Repr

/-- Die Beträge des Gesetzes (§ 19 Abs 3 in der Fassung LGBl. Nr. 73/2024).
    @key 20000252/p19/abs3/satz2
    @key 20000252/p19/abs3/lita
    @key 20000252/p19/abs3/litb
    @key 20000252/p19/abs3/litc
    @key 20000252/p19/abs3/litd
    @key 20000252/p19/abs3/lite
    @nicht-modelliert 20000252/p19/abs1: Tatbestand und Ausnahme für Körperschaften; hier geht es nur um die Höhe.
    @nicht-modelliert 20000252/p19/abs2: Ertragsverwendung ohne Wirkung auf die Höhe.
    @nicht-modelliert 20000252/p19/abs3/satz1: Schuldner, ohne Wirkung auf die Höhe.
    @nicht-modelliert 20000252/p19/abs4: Entstehen und Fälligkeit; welches Jahr zählt, ist die Lesart des Ausgangsmoduls.
    @nicht-modelliert 20000252/p19/abs5: Erhöhung durch Verordnung bis zum Doppelten; eine solche Verordnung wurde nicht gefunden.
    @nicht-modelliert 20000252/p19/abs5a/satz3: Pflicht zur Kundmachung, keine Rechenregel.
    @nicht-modelliert 20000252/p19/abs5a/satz5: Ausgangsbasis nach einer Erhöhung nach Abs 5; der Betrag ist in `valorisiert` ohnehin Eingabe, die Erhöhung selbst nicht modelliert.
    @nicht-modelliert 20000252/p19/abs5b: Befugnis zur Rückwirkung; `verlautbart` gibt die tatsächlich kundgemachten Geltungsjahre.
    @nicht-modelliert 20000252/p19/abs6: nachträgliche Vorschreibung.
    @nicht-modelliert 20000252/p19/abs7: Teilbeträge.
    @nicht-modelliert 20000252/p19/abs8: Erstattung. -/
def gesetz : Posten → Nat
  | .abbau => 2750
  | .seilbahn => 22000
  | .sportanlage => 11000
  | .sportHoechst => 440000000
  | .schnee => 330000
  | .strom => 11000

/-- LGBl. Nr. 4/2025 § 1 (für 2025). -/
def vo2025 : Posten → Nat
  | .abbau => 2800
  | .seilbahn => 22700
  | .sportanlage => 11300
  | .sportHoechst => 453200000
  | .schnee => 339900
  | .strom => 11300

/-- LGBl. Nr. 84/2025 § 1 (für 2026). -/
def vo2026 : Posten → Nat
  | .abbau => 2900
  | .seilbahn => 23400
  | .sportanlage => 11700
  | .sportHoechst => 468155600
  | .schnee => 351100
  | .strom => 11700

/-- LGBl. Nr. 106/2026 § 1 (für 2027). -/
def vo2027 : Posten → Nat
  | .abbau => 3000
  | .seilbahn => 24100
  | .sportanlage => 12100
  | .sportHoechst => 483136600
  | .schnee => 362300
  | .strom => 12100

/-- Der Betrag, der an einem Tag gilt: Gesetz bis Ende 2024 („Für das Jahr 2024 ist keine Valorisierung vorzunehmen.“), danach die Verordnung
    des Jahres. `none` vor dem 15. 11. 2024 (frühere Fassung, nicht modelliert) und ab 2028 (keine Verordnung kundgemacht; die für 2027 tritt
    mit Ablauf des 31. 12. 2027 außer Kraft). Die Verordnung für 2025 wurde rückwirkend erlassen (Abs 5b).
    @key 20000252/p19/abs5a/satz6 -/
def verlautbart (p : Posten) (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2024, 11, 15⟩ then none
  else if stichtag.jahr = 2024 then some (gesetz p)
  else if stichtag.jahr = 2025 then some (vo2025 p)
  else if stichtag.jahr = 2026 then some (vo2026 p)
  else if stichtag.jahr = 2027 then some (vo2027 p)
  else none

/-- Grenztage: 14. und 15. 11. 2024, Jahreswechsel 2024/2025 und 2026/2027, Ende 2027. -/
theorem verlautbart_grenzen :
    verlautbart .abbau ⟨2024, 11, 14⟩ = none ∧ verlautbart .abbau ⟨2024, 11, 15⟩ = some 2750 ∧
    verlautbart .abbau ⟨2024, 12, 31⟩ = some 2750 ∧ verlautbart .abbau ⟨2025, 1, 1⟩ = some 2800 ∧
    verlautbart .abbau ⟨2026, 12, 31⟩ = some 2900 ∧ verlautbart .abbau ⟨2027, 1, 1⟩ = some 3000 ∧
    verlautbart .abbau ⟨2027, 12, 31⟩ = some 3000 ∧ verlautbart .abbau ⟨2028, 1, 1⟩ = none := by decide

/-- Die Verordnungen passen zur Regel: Jeder Betrag jedes Jahres entsteht aus dem Betrag des Vorjahres mit dem Faktor 1,030, 1,033 bzw. 1,032
    (1,030 und 1,033 wie verlautbart, 1,032 aus der Verordnung zurückgerechnet). -/
theorem tirol_kette (p : Posten) :
    valorisiert (gesetz p) 1030 = some (vo2025 p) ∧
    valorisiert (vo2025 p) 1033 = some (vo2026 p) ∧
    valorisiert (vo2026 p) 1032 = some (vo2027 p) := by
  cases p <;> decide

/-- Anwendung: die Abbauabgabe von 27,50 Cent über 28 und 29 auf 30 Cent. -/
example : valorisiert 2750 1030 = some 2800 ∧ valorisiert 2800 1033 = some 2900 ∧
    valorisiert 2900 1032 = some 3000 := tirol_kette .abbau

/-- Unter den Faktoren in ganzen Promille passt zum Höchstbetrag jedes Jahres nur der eine. -/
theorem tirol_faktor_eindeutig (f : Nat) :
    (valorisiert (gesetz .sportHoechst) f = some (vo2025 .sportHoechst) ↔ f = 1030) ∧
    (valorisiert (vo2025 .sportHoechst) f = some (vo2026 .sportHoechst) ↔ f = 1033) ∧
    (valorisiert (vo2026 .sportHoechst) f = some (vo2027 .sportHoechst) ↔ f = 1032) := by
  simp only [valorisiert, runden, rundeKaufmaennisch, gesetz, vo2025, vo2026, vo2027]
  refine ⟨?_, ?_, ?_⟩ <;> split <;> (try split) <;> simp <;> omega

/-- **Gegenlesart:** Mit dem ungerundeten Quotienten der Indexwerte (in Zehnteln: 120,4, 124,0, 128,1) kämen drei Beträge anders heraus als
    verordnet: der Höchstbetrag 2025, der Betrag für Seilbahnen 2026 und der Höchstbetrag 2026. -/
theorem gegenlesart_indexquotient_passt_nicht :
    runden (gesetz .sportHoechst) 1240 1204 = 453156100 ∧ vo2025 .sportHoechst = 453200000 ∧
    runden (vo2025 .seilbahn) 1281 1240 = 23500 ∧ vo2026 .seilbahn = 23400 ∧
    runden (vo2025 .sportHoechst) 1281 1240 = 468184800 ∧ vo2026 .sportHoechst = 468155600 := by decide

/-- Die drei Faktoren auf einmal auf den Gesetzesbetrag für Seilbahnen angewendet ergäben 2,42 Euro; kundgemacht sind 2,41 Euro, wie es der
    Kette aus den gerundeten Beträgen entspricht. -/
theorem kette_statt_gesetzesbetrag :
    runden (gesetz .seilbahn) (1030 * 1033 * 1032) (1000 * 1000 * 1000) = 24200 ∧ vo2027 .seilbahn = 24100 := by decide

/-! ## Tirol: Grenzen der Regel -/

/-- Auch bei beliebig starkem Indexanstieg liegt der neue Betrag höchstens einen halben Cent (50) über 105 v.H. des alten. -/
theorem erhoehung_hoechstens (b faktor r : Nat) (h : valorisiert b faktor = some r) :
    100 * r ≤ 105 * b + 5000 := by
  unfold valorisiert at h
  split at h
  · cases h
  split at h
  · cases h; omega
  cases h
  unfold runden rundeKaufmaennisch
  have hm : b * min faktor 1050 ≤ b * 1050 := Nat.mul_le_mul_left b (Nat.min_le_right ..)
  generalize b * min faktor 1050 = x at hm ⊢
  omega

/-- Der gerundete Betrag kann über 105 v.H. liegen: Aus 27,50 Cent werden bei 10 v.H. Indexanstieg 29 Cent (5,45 v.H.). -/
theorem ueber_fuenf_prozent :
    valorisiert (gesetz .abbau) 1100 = some 2900 ∧ 105 * gesetz .abbau < 100 * 2900 := by decide

/-- Anwendung der Schranke auf dieses Beispiel. -/
example : 100 * 2900 ≤ 105 * gesetz .abbau + 5000 := erhoehung_hoechstens _ 1100 2900 ueber_fuenf_prozent.1

/-- Die Kappung gilt nur nach oben: Bei 2 v.H. Indexrückgang fällt die Abbauabgabe unter den Gesetzesbetrag; steigt der Index nach 10 v.H. Rückgang
    wieder auf den alten Stand (plus 11,1 v.H.), kommt der alte Betrag wegen der Grenze nicht zurück. -/
theorem senkung_unter_gesetz :
    valorisiert (gesetz .abbau) 980 = some 2700 ∧ 2700 < gesetz .abbau ∧
    valorisiert 10000 900 = some 9000 ∧ valorisiert 9000 1111 = some 9500 := by decide

/-- Ein Betrag in ganzen Cent (`c` Cent) bleibt genau dann gleich, wenn der Faktor in Promille weniger als einen halben Cent ausmacht. -/
theorem bleibt_stehen_gdw (c f : Nat) :
    runden (100 * c) f 1000 = 100 * c ↔ 1000 * c ≤ c * f + 500 ∧ c * f < 1000 * c + 500 := by
  unfold runden rundeKaufmaennisch
  rw [Nat.mul_assoc 100 c f]
  generalize c * f = x
  omega

/-- Anwendung: 30 Cent bleiben beim Faktor 1,016 und steigen beim Faktor 1,017; sie bleiben bei 0,984 und sinken bei 0,983. -/
theorem abbau_grenzen :
    valorisiert 3000 1016 = some 3000 ∧ valorisiert 3000 1017 = some 3100 ∧
    valorisiert 3000 984 = some 3000 ∧ valorisiert 3000 983 = some 2900 := by decide

/-- 30 Cent je m³ bleiben über beliebig viele Jahre 30 Cent, solange jeder Jahresfaktor in Promille zwischen 984 und 1016 liegt. -/
theorem abbau_bleibt_stehen (faktoren : List Nat) (h : ∀ f ∈ faktoren, 984 ≤ f ∧ f ≤ 1016) :
    faktoren.foldl (fun b f => runden b f 1000) 3000 = 3000 := by
  induction faktoren with
  | nil => rfl
  | cons f rest ih =>
    have hf := h f (by simp)
    have h1 : runden 3000 f 1000 = 3000 := (bleibt_stehen_gdw 30 f).2 (by omega)
    simp only [List.foldl_cons, h1]
    exact ih (fun g hg => h g (by simp [hg]))

/-- Anwendung: fünf Jahre mit 1,6 v.H. Teuerung. -/
example : [1016, 1016, 1016, 1016, 1016].foldl (fun b f => runden b f 1000) 3000 = 3000 :=
  abbau_bleibt_stehen _ (by simp)

/-! ## Vorarlberg (§ 13 Abs 4) -/

/-- Die Sätze nach lit a (Steine) und lit b (Sand, Kies, Schutt) in Hundertstel Cent je Tonne. -/
structure Saetze where
  /-- lit a. -/
  steine : Nat
  /-- lit b. -/
  sand : Nat
  deriving DecidableEq, Repr

/-- Die Sätze an einem Tag aus dem Baukostenindex am 1. 1. 1994 (`basis`) und dem maßgebenden Wert (`aktuell`): Ohne Änderung die Sätze des
    Abs 2 (20,70 und 41,40 Cent; **Lesart:** abgerundet wird nur „Der neue Abgabensatz“), sonst lit b auf volle Cent abgerundet und lit a die
    Hälfte davon. `none` vor dem 4. 9. 2019 (frühere Fassung) und ohne Indexwerte.
    @key 20000466/p13/abs4/satz1
    @key 20000466/p13/abs4/satz2
    @nicht-modelliert 20000466/p13/abs4/satz3: Pflicht zur Verlautbarung; die Werte im Amtsblatt sind nicht gelesen.
    @nicht-modelliert 20000466/p13/abs4/satz4: Fassungsvermerk des RIS.
    @nicht-modelliert 20000466/p13/abs1: Schuldner, im Ausgangsmodul.
    @nicht-modelliert 20000466/p13/abs2: Sätze, im Ausgangsmodul; hier als Werte ohne Indexänderung.
    @nicht-modelliert 20000466/p13/abs3: Ausnahme bei drohender Gefahr, ohne Wirkung auf den Satz. -/
def vbgSaetze (stichtag : Datum) (basis aktuell : Nat) : Option Saetze :=
  if Datum.lt stichtag ⟨2019, 9, 4⟩ ∨ basis = 0 ∨ aktuell = 0 then none
  else if aktuell = basis then some ⟨2070, 4140⟩
  else
    let b := 4140 * aktuell / (100 * basis) * 100
    some ⟨b / 2, b⟩

/-- Steine zahlen immer genau die Hälfte von Sand, Kies und Schutt. -/
theorem vbg_haelfte (t : Datum) (basis aktuell : Nat) (s : Saetze) (h : vbgSaetze t basis aktuell = some s) :
    2 * s.steine = s.sand := by
  unfold vbgSaetze at h
  by_cases h0 : Datum.lt t ⟨2019, 9, 4⟩ = true ∨ basis = 0 ∨ aktuell = 0
  · rw [ite_eq_left h0] at h; cases h
  rw [ite_eq_right h0] at h
  by_cases he : aktuell = basis
  · rw [ite_eq_left he] at h; cases h; rfl
  rw [ite_eq_right he] at h
  simp only [Option.some.injEq] at h
  subst h
  dsimp only
  omega

/-- Bei geändertem Index ist lit b der größte volle Centbetrag, der 41,40 Cent mal Indexverhältnis nicht übersteigt. -/
theorem vbg_abrundung (t : Datum) (basis aktuell : Nat) (s : Saetze) (hne : aktuell ≠ basis)
    (h : vbgSaetze t basis aktuell = some s) :
    s.sand % 100 = 0 ∧ s.sand * basis ≤ 4140 * aktuell ∧ 4140 * aktuell < (s.sand + 100) * basis := by
  unfold vbgSaetze at h
  by_cases h0 : Datum.lt t ⟨2019, 9, 4⟩ = true ∨ basis = 0 ∨ aktuell = 0
  · rw [ite_eq_left h0] at h; cases h
  rw [ite_eq_right h0, ite_eq_right hne] at h
  simp only [Option.some.injEq] at h
  subst h
  have hb : 0 < basis := by omega
  dsimp only
  have h1 := Nat.div_mul_le_self (4140 * aktuell) (100 * basis)
  have h2 := Nat.lt_mul_div_succ (4140 * aktuell) (show 0 < 100 * basis by omega)
  generalize 4140 * aktuell / (100 * basis) = q at h1 h2 ⊢
  have e1 : q * 100 * basis = q * (100 * basis) := Nat.mul_assoc ..
  have e2 : (q * 100 + 100) * basis = 100 * basis * (q + 1) := by
    rw [Nat.mul_add, Nat.add_mul, Nat.mul_one, e1, Nat.mul_comm (100 * basis) q]
  exact ⟨Nat.mul_mod_left q 100, by omega, by omega⟩

/-- Beispiele: verdoppelt sich der Index, gelten 41 und 82 Cent (aus 82,80 abgerundet 82); bei 1,5 mal sind es 31 und 62 Cent. -/
theorem vbg_beispiele :
    vbgSaetze ⟨2027, 1, 1⟩ 100 200 = some ⟨4100, 8200⟩ ∧ vbgSaetze ⟨2027, 1, 1⟩ 100 150 = some ⟨3100, 6200⟩ ∧
    vbgSaetze ⟨2027, 1, 1⟩ 100 100 = some ⟨2070, 4140⟩ ∧
    vbgSaetze ⟨2019, 9, 3⟩ 100 150 = none ∧ vbgSaetze ⟨2019, 9, 4⟩ 100 150 = some ⟨3100, 6200⟩ := by decide

/-- Anwendung von Hälfte und Abrundung auf das Beispiel mit 1,5. -/
example : 2 * 3100 = 6200 ∧ 6200 * 100 ≤ 4140 * 150 ∧ 4140 * 150 < (6200 + 100) * 100 :=
  ⟨vbg_haelfte _ 100 150 ⟨3100, 6200⟩ vbg_beispiele.2.1, (vbg_abrundung _ 100 150 ⟨3100, 6200⟩ (by decide) vbg_beispiele.2.1).2⟩

/-- **Anwendung der Abrundung:** Ein Anstieg um 1 v.H. senkt den Satz für Sand von 41,40 auf 41 Cent; bei 1,5 v.H. sind es 42 Cent. -/
theorem vbg_kleiner_anstieg_senkt :
    vbgSaetze ⟨2027, 1, 1⟩ 1000 1010 = some ⟨2050, 4100⟩ ∧ vbgSaetze ⟨2027, 1, 1⟩ 1000 1015 = some ⟨2100, 4200⟩ := by decide

/-! ## Tirol: Sportanlage 2027 und Abgleich mit dem Ausgangsmodul -/

open Naturabgaben (tirolVorhaben)

/-- 2027 greift der Höchstbetrag von 48.313,66 Euro ab 39.929 m². -/
theorem sport_grenze_2027 (m : Nat) :
    (m < 39929 → tirolVorhaben .ab2027 .geltend .sportanlage m = .cent (m * 121)) ∧
    (39929 ≤ m → tirolVorhaben .ab2027 .geltend .sportanlage m = .cent 4831366) := by
  constructor <;> intro h <;> simp only [tirolVorhaben, Naturabgaben.Betrag.cent.injEq] <;> omega

/-- Anwendung: 30.000 m² und 40.000 m². -/
example : tirolVorhaben .ab2027 .geltend .sportanlage 30000 = .cent 3630000 ∧
    tirolVorhaben .ab2027 .geltend .sportanlage 40000 = .cent 4831366 :=
  ⟨(sport_grenze_2027 30000).1 (by omega), (sport_grenze_2027 40000).2 (by omega)⟩

/-- Die Sätze des Ausgangsmoduls für 2026 und 2027 sind die der Verordnungen. -/
theorem abgleich_ausgangsmodul :
    Naturabgaben.satz .tirol .stichtag2026 .geltend .lockergestein = .satz (vo2026 .abbau) ∧
    Naturabgaben.satz .tirol .ab2027 .geltend .lockergestein = .satz (vo2027 .abbau) ∧
    Naturabgaben.satz .tirol .stichtag2026 .grundbetrag .lockergestein = .satz (gesetz .abbau) ∧
    tirolVorhaben .ab2027 .geltend .seilbahn 1 = .cent (vo2027 .seilbahn / 100) ∧
    tirolVorhaben .ab2027 .geltend .schnee 1 = .cent (vo2027 .schnee / 100) ∧
    tirolVorhaben .ab2027 .geltend .strom 1 = .cent (vo2027 .strom / 100) := by decide

end AustrianLawLean.LandesAbg.NaturabgabenIndex
