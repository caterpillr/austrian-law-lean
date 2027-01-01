import AustrianLawLean.KommStG.Kommunalsteuer

/-!
# Dienstgeberbeitrag zum Familienlastenausgleichsfonds (§ 41 FLAG 1967)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027. FLAG 1967 § 41 (`NOR40283073`, BGBl. I Nr. 139/2026). Ab
1. Jänner 2028 gilt `NOR40283074`: dort ist Abs 4 lit f aufgehoben („Anm.: lit. f aufgehoben durch Art. 1 Z 2,
BGBl. I Nr. 62/2026“), nach § 55 Abs 72 Z 2 FLAG (`NOR40280955`): „§ 39 Abs. 2 lit. b in der Fassung des genannten
Bundesgesetzes tritt mit 1. Jänner 2028 in Kraft. Gleichzeitig tritt § 41 Abs. 4 lit. f außer Kraft.“ Das
Modell wendet die Ausnahme für Personen ab dem 60. Lebensjahr daher nur bis zum Kalenderjahr 2027 an
(`beitrag`, `ab_60_nur_bis_2027`). Die Kalenderjahre bis 2026 rechnet es mit der Vorfassung `NOR40279689`: Freigrenze
von 1 460 Euro mit Abzug von 1 095 Euro (`grundlage`).

Zitate:
* **§ 41 Abs 1 FLAG:** „Den Dienstgeberbeitrag haben alle Dienstgeber zu leisten, die im Bundesgebiet
  Dienstnehmer beschäftigen; als im Bundesgebiet beschäftigt gilt ein Dienstnehmer auch dann, wenn er
  zur Dienstleistung ins Ausland entsendet ist.“
* **§ 41 Abs 2 FLAG:** „Dienstnehmer sind Personen, die in einem Dienstverhältnis im Sinne des § 47
  Abs. 2 des Einkommensteuergesetzes 1988 stehen, freie Dienstnehmer im Sinne des § 4 Abs. 4 ASVG,
  sowie an Kapitalgesellschaften beteiligte Personen im Sinne des § 22 Z 2 des Einkommensteuergesetzes
  1988.“
* **§ 41 Abs 3 Satz 1 FLAG:** „Der Beitrag des Dienstgebers ist von der Summe der Arbeitslöhne zu
  berechnen, die jeweils in einem Kalendermonat an die im Abs. 1 genannten Dienstnehmer gewährt worden
  sind, gleichgültig, ob die Arbeitslöhne beim Empfänger der Einkommensteuer unterliegen oder nicht
  (Beitragsgrundlage).“
* **§ 41 Abs 4 lit f und letzter Satz FLAG:** „Zur Beitragsgrundlage gehören nicht: […] f) Arbeitslöhne
  von Personen, die ab dem Kalendermonat gewährt werden, der dem Monat folgt, in dem sie das 60.
  Lebensjahr vollendet haben,“
* **§ 41 Abs 4 letzter Satz FLAG in der Vorfassung bis 31. Dezember 2026** (`NOR40279689`): „Übersteigt die
  Beitragsgrundlage in einem Kalendermonat nicht den Betrag von 1 460 €, so verringert sie sich um 1 095 €.“
* **§ 41 Abs 5 FLAG:** „Der Beitrag beträgt 4,5 v.H. der Beitragsgrundlage. Im Kalenderjahr 2017
  beträgt der Beitrag 4,1 v.H. und ab dem Kalenderjahr 2018 3,9 v.H. der Beitragsgrundlage. Ab dem
  Kalenderjahr 2025 beträgt der Beitrag 3,7 v.H. der Beitragsgrundlage. Im Kalenderjahr 2027 beträgt der
  Beitrag 3,615 v.H. der Beitragsgrundlage. In den Kalenderjahren 2028 und 2029 beträgt der Beitrag 2,615 v.H.
  der Beitragsgrundlage. Ab dem Kalenderjahr 2030 beträgt der Beitrag 2,7 v.H. der Beitragsgrundlage.“
* **§ 41 Abs 5a FLAG für 2023 und 2024** (BGBl. I Nr. 163/2022, `NOR40254092`; außer Kraft mit Ablauf des
  31. Dezember 2024, § 55 Abs 59 und 62 FLAG): „In den Kalenderjahren 2023 und 2024 beträgt der Beitrag 3,7 v.H.,
  soweit dies 1. in einer anderen bundesgesetzlichen Vorschriften, 2. in einer Dienstordnung der
  Gebietskörperschaften, 3. in einer aufsichtsbehördlich genehmigten Dienst(Besoldungs)ordnung der Körperschaften
  des öffentlichen Rechts, 4. in der vom Österreichischen Gewerkschaftsbund für seine Bediensteten festgelegten
  Arbeitsordnung, 5. in einem Kollektivvertrag oder einer Betriebsvereinbarung, die auf Grund besonderer
  kollektivvertraglicher Ermächtigungen abgeschlossen worden ist, 6. in einer Betriebsvereinbarung, die wegen
  Fehlens eines kollektivvertragsfähigen Vertragsteiles (§ 4 des Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974)
  auf der Arbeitgeberseite zwischen einem einzelnen Arbeitgeber und dem kollektivvertragsfähigen Vertragsteil auf
  der Arbeitnehmerseite abgeschlossen wurde, oder 7. innerbetrieblich für alle Dienstnehmer oder bestimmte Gruppen
  von Dienstnehmern festgelegt ist.“
* **Abs 5a der Jahre 2018 bis 2022** (BGBl. I Nr. 144/2015, `NOR40188452`: 3,8 v.H. bei unterschrittenen
  Zielwerten für die Beschäftigung Älterer) hat nie gewirkt: Laut Kundmachung BGBl. II Nr. 278/2017 waren alle drei
  Zielwerte zum 30. Juni 2017 überschritten.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "FLAG 1967 §41" --gericht Vwgh`: 0 Treffer unter dieser Schreibweise der
Norm. Keine Rechtsprechung zitiert; die Dienstnehmereigenschaft der wesentlich beteiligten
Gesellschafter-Geschäftsführer folgt aus dem Wortlaut von Abs 2. Unter der Schreibweise ‚FamLAG 1967 §41 Abs4‘ gibt es
Rechtssätze zu den Ausnahmen; siehe `AustrianLawLean.FLAG.BeitragsAusnahmen`.

## Befunde

* **Der Satz sinkt stufenweise und steigt 2030 wieder (`satz_sinkt`):** 4,5 % bis 2016, 4,1 % 2017, 3,9 % 2018 bis
  2024, 3,7 % 2025 und 2026, 3,615 % 2027, **2,615 % 2028 und 2029**, 2,7 % ab 2030.
* **2023 und 2024 galten auch 3,7 % (`festgelegt_2023_2024`):** wenn der niedrigere Satz etwa in einem
  Kollektivvertrag, einer Betriebsvereinbarung oder innerbetrieblich festgelegt war. Ist das nicht bekannt, gibt
  das Modell keinen Satz aus (`satz_offen_2023_2024`). Bei 4 000 Euro Monatsbezug sind das 148 Euro im Jahr 2026,
  144,60 Euro 2027, 104,60 Euro 2028 und 2029 und 108 Euro ab 2030 (`beispiel_4000`).
* **Bis 2026 eine Freigrenze mit Sprung (`sprung_bei_1460`):** Bei 1 460 Euro 365 Euro Beitragsgrundlage, bei
  1 460,01 Euro die ganze. Der Beitrag wächst trotzdem mit dem Lohn (`beitrag_monoton`). Ab 2027 gibt es sie
  nicht mehr: Die Beitragsgrundlage ist der Arbeitslohn (`ab_2027_ohne_freibetrag`); ein kleiner Arbeitslohn bis
  1 095 Euro, der 2026 beitragsfrei war, ist damit 2027 beitragspflichtig (`kleiner_lohn_2027`).
* **Bis 2027: Ab dem Monat nach dem 60. Geburtstag fällt der Beitrag weg (`ab_60_kein_beitrag`); ab 2028
  nicht mehr (`ab_60_nur_bis_2027`).** Abs 4 lit f tritt mit 1. Jänner 2028 außer Kraft, derselbe Tag, an dem
  der Satz auf 2,615 % sinkt. Die Kommunalsteuer kennt diese Ausnahme nie.
* **Gesellschafter-Geschäftsführerin (`wesentlich_beteiligt_beitragspflichtig`):** Wer über 25 % beteiligt
  ist, ist eine an Kapitalgesellschaften beteiligte Person im Sinne des § 22 Z 2 EStG, also Dienstnehmerin
  nach Abs 2, und der Beitrag fällt auf den Bezug an, auch bei GSVG-Versicherung (das Gegenstück zur
  Kommunalsteuer, `KommStG.Kommunalsteuer`).

**Annahmen:** Beitragsgrundlage in Cent je Kalendermonat; die übrigen Ausnahmen des Abs 4 sind
ausgeklammert. Der Monat der Vollendung des 60. Lebensjahres ist ein Parameter (Monate als Zahlen).
Beitrag in Cent, auf volle Cent abgerundet. Der Satz steht in Hunderttausendsteln (3 700 sind 3,7 %). Die Ausnahme der lit f gilt für Arbeitslöhne bis Dezember 2027
(Außerkrafttreten mit 1. Jänner 2028); das Kalenderjahr `jahr` ist der Stichtag (Annahme: der Arbeitslohn
zählt zum Kalenderjahr, in dem der Kalendermonat liegt).

## Nicht modelliert

* Die ‚soweit‘-Grenze des Abs 5a: `festgelegt` gilt für die ganze Beitragsgrundlage. Gilt die Festlegung nur für
  einzelne Gruppen, ist je Gruppe zu rechnen; wie dann die Freigrenze des Abs 4 aufzuteilen ist (nur bis 2026),
  ist nicht modelliert.

* Die weiteren Ausnahmen der Beitragsgrundlage (Abs 4 lit a bis e und g bis j) und die Neugründungsförderung (Abs 6)
  stehen in `AustrianLawLean.FLAG.BeitragsAusnahmen`; dort gilt die Freigrenze für die Summe aller Arbeitslöhne eines Monats.
  Nicht modelliert: Bundesbahnen (Abs 7), Entsendung ins Ausland im Einzelnen, Fälligkeit, Beiträge der Länder (Zuschlag zum
  DB in Wien, Kammerumlage 2, nach anderen Gesetzen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 FLAG 1967 | `satz_sinkt`, `ab_2027_ohne_freibetrag`, `festgelegt_2023_2024`, `beitrag_monoton`, `ab_60_kein_beitrag`, `wesentlich_beteiligt_beitragspflichtig`

namespace AustrianLawLean.FLAG.Dienstgeberbeitrag

/-- § 41 Abs 5: der allgemeine Beitragssatz in Hunderttausendsteln (3 700 sind 3,7 %) je Kalenderjahr: 4 500 bis 2016,
    4 100 (2017), 3 900 (2018 bis 2024), 3 700 (2025 und 2026), 3 615 (2027), 2 615 (2028 und 2029), 2 700 ab 2030. Ohne
    den abweichenden Satz des Abs 5a (siehe `satz`).

    @key 10008220/p41/abs5/satz1
    @key 10008220/p41/abs5/satz2
    @key 10008220/p41/abs5/satz3
    @key 10008220/p41/abs5/satz4
    @key 10008220/p41/abs5/satz5
    @key 10008220/p41/abs5/satz6 -/
def satzAbs5Pcm (jahr : Nat) : Nat :=
  if 2030 ≤ jahr then 2700 else if 2028 ≤ jahr then 2615 else if 2027 ≤ jahr then 3615
  else if 2025 ≤ jahr then 3700 else if 2018 ≤ jahr then 3900 else if jahr = 2017 then 4100 else 4500

/-- § 41 Abs 5 und 5a: der anzuwendende Satz in Hunderttausendsteln. `festgelegt`: der Satz von 3,7 v.H. ist in einer der
    Quellen des Abs 5a Z 1 bis 7 festgelegt; `none`: nicht bekannt. Die Eingabe zählt nur 2023 und 2024; dann gibt
    `none` kein Ergebnis. -/
def satz (jahr : Nat) (festgelegt : Option Bool) : Option Nat :=
  if jahr = 2023 ∨ jahr = 2024 then festgelegt.map (fun f => if f then 3700 else 3900)
  else some (satzAbs5Pcm jahr)

/-- § 41 Abs 2: Dienstnehmer im Sinne des FLAG, gleich lautend mit § 2 lit a KommStG. -/
def istDienstnehmer : KommStG.Kommunalsteuer.Person → Bool := KommStG.Kommunalsteuer.istDienstnehmer

/-- Beitragsgrundlage nach der Freigrenze des § 41 Abs 4 letzter Satz in der Vorfassung `NOR40279689`, für die
    Kalenderjahre bis 2026: Übersteigt der Arbeitslohn eines Kalendermonats 1 460 Euro (146 000 Cent) nicht, verringert
    er sich um 1 095 Euro (Cent). Ab dem Kalenderjahr 2027 (`NOR40283073`) gibt es den Abzug nicht mehr. -/
def grundlage (jahr lohn : Nat) : Nat :=
  if jahr < 2027 then (if lohn ≤ 146000 then lohn - 109500 else lohn) else lohn

/-- § 41 Abs 4 lit f: Arbeitslöhne, die ab dem Kalendermonat gewährt werden, der dem Monat folgt,
    in dem das 60. Lebensjahr vollendet wurde, gehören nicht zur Beitragsgrundlage. Monate als
    Zahlen; `monat60` ist der Monat der Vollendung des 60. Lebensjahres. Die Bestimmung gilt nur bis
    31. Dezember 2027 (siehe `beitrag`). -/
def befreitAlter (monat60 lohnmonat : Nat) : Bool := decide (monat60 < lohnmonat)

/-- Der Dienstgeberbeitrag in Cent für einen Monat (`none`: 2023 oder 2024, `festgelegt` nicht bekannt und die
    beiden Sätze geben verschiedene Beträge). `lohn` Arbeitslohn in Cent, `jahr` das
    Kalenderjahr, `alterBefreit` ob lit f zutrifft. Abs 4 lit f ist mit 1. Jänner 2028 außer Kraft
    getreten (§ 55 Abs 72 Z 2 FLAG, `NOR40280955`): Ab dem Kalenderjahr 2028 mindert die Altersgrenze
    die Beitragsgrundlage nicht mehr, `alterBefreit` wird dann nicht beachtet. Zu `festgelegt` siehe `satz`. -/
def beitrag (jahr lohn : Nat) (alterBefreit : Bool) (festgelegt : Option Bool) : Option Nat :=
  if alterBefreit && decide (jahr < 2028) then some 0
  else match satz jahr festgelegt with
    | some s => some (grundlage jahr lohn * s / 100000)
    | none => if grundlage jahr lohn * satzAbs5Pcm jahr / 100000 = 0 then some 0 else none

/-! ## Sätze -/

/-- Rundung auf Cent bei großer Lohnsumme. -/
example : beitrag 2027 100000000 false none = some 3615000 := by decide

/-- Der allgemeine Beitragssatz (Abs 5) steigt nie von einem Jahr zum nächsten, ausgenommen von 2029 auf 2030:
    Sonst bleibt er gleich oder sinkt. -/
theorem satz_sinkt (jahr : Nat) (h : jahr ≠ 2029) : satzAbs5Pcm (jahr + 1) ≤ satzAbs5Pcm jahr := by
  unfold satzAbs5Pcm
  repeat' split
  all_goals omega

/-- Die Sätze an den Jahresgrenzen; außerhalb von 2023 und 2024 zählt `festgelegt` nicht. -/
example : satz 2016 none = some 4500 ∧ satz 2017 none = some 4100 ∧ satz 2018 none = some 3900 ∧
    satz 2022 (some true) = some 3900 ∧ satz 2025 (some false) = some 3700 ∧ satz 2026 none = some 3700 ∧
    satz 2027 none = some 3615 ∧ satz 2028 none = some 2615 ∧ satz 2029 none = some 2615 ∧
    satz 2030 none = some 2700 := by decide

/-- 2023 und 2024 richtet sich der Satz nach der Festlegung: 3,7 % mit, 3,9 % ohne. -/
theorem festgelegt_2023_2024 :
    satz 2023 (some true) = some 3700 ∧ satz 2023 (some false) = some 3900 ∧
    satz 2024 (some true) = some 3700 ∧ satz 2024 (some false) = some 3900 := by decide

/-- Ist die Festlegung nicht bekannt, gibt es für 2023 und 2024 keinen Satz und keinen Betrag; bei 4 000 Euro
    macht sie im Jahr 2024 den Unterschied zwischen 148 und 156 Euro. Ohne Beitragsgrundlage (Lohn bis
    1 095 Euro) und ab 60 bleibt der Beitrag sicher null. -/
theorem satz_offen_2023_2024 :
    satz 2023 none = none ∧ satz 2024 none = none ∧
    beitrag 2024 400000 false (some true) = some 14800 ∧ beitrag 2024 400000 false (some false) = some 15600 ∧
    beitrag 2024 400000 false none = none ∧ beitrag 2024 109500 false none = some 0 ∧
    beitrag 2024 400000 true none = some 0 := by decide

/-- 4 000 Euro Monatsbezug: 148 Euro (2026), 144,60 Euro (2027), 104,60 Euro (2028, 2029), 108 Euro (ab 2030). -/
theorem beispiel_4000 : beitrag 2026 400000 false none = some 14800 ∧ beitrag 2027 400000 false none = some 14460 ∧
    beitrag 2028 400000 false none = some 10460 ∧ beitrag 2029 400000 false none = some 10460 ∧
    beitrag 2030 400000 false none = some 10800 := by
  decide

/-- Sprung an der Freigrenze bis 2026: 1 460 Euro ergeben 365 Euro Beitragsgrundlage, 1 460,01 Euro die ganzen
    1 460,01 Euro. -/
theorem sprung_bei_1460 : grundlage 2026 146000 = 36500 ∧ grundlage 2026 146001 = 146001 := by decide

/-- Ab dem Kalenderjahr 2027 ist die Beitragsgrundlage der Arbeitslohn, ohne Abzug. -/
theorem ab_2027_ohne_freibetrag (jahr lohn : Nat) (h : 2027 ≤ jahr) : grundlage jahr lohn = lohn := by
  simp [grundlage, show ¬ jahr < 2027 by omega]

/-- Ein kleiner Monatslohn: 1 095 Euro waren 2026 beitragsfrei, 2027 sind 39,58 Euro fällig. -/
theorem kleiner_lohn_2027 : beitrag 2026 109500 false none = some 0 ∧ beitrag 2027 109500 false none = some 3958 := by
  decide

/-- Trotz des Sprungs gilt: mehr Lohn, nie weniger Beitrag (bei bekanntem Satz). -/
theorem beitrag_monoton (jahr : Nat) (f : Option Bool) (s : Nat) (hs : satz jahr f = some s) {a b : Nat}
    (h : a ≤ b) : (beitrag jahr a false f).getD 0 ≤ (beitrag jahr b false f).getD 0 := by
  have hg : grundlage jahr a ≤ grundlage jahr b := by
    unfold grundlage; split
    · split <;> split <;> omega
    · exact h
  simp only [beitrag, Bool.false_and, Bool.false_eq_true, ite_false, hs, Option.getD_some]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ hg)

/-- Ab dem Monat nach dem 60. Geburtstag entfällt der Beitrag, solange lit f gilt (bis zum Kalenderjahr
    2027). -/
theorem ab_60_kein_beitrag (jahr lohn monat60 lohnmonat : Nat) (f : Option Bool) (hj : jahr < 2028)
    (h : monat60 < lohnmonat) : beitrag jahr lohn (befreitAlter monat60 lohnmonat) f = some 0 := by
  simp [beitrag, befreitAlter, h, hj]

/-- Ab dem Kalenderjahr 2028 (lit f außer Kraft) ändert die Altersgrenze nichts mehr: Der Beitrag
    ist derselbe, ob die Person über 60 ist oder nicht. -/
theorem ab_60_nur_bis_2027 (jahr lohn : Nat) (hj : 2028 ≤ jahr) (b : Bool) (f : Option Bool) :
    beitrag jahr lohn b f = beitrag jahr lohn false f := by
  have : ¬ jahr < 2028 := by omega
  simp [beitrag, this]

/-- Beispiel (Nicht-Leerheit): 4 000 Euro Monatsbezug einer Person über 60: im Jahr 2027 kein Beitrag, im
    Jahr 2028 der volle Beitrag von 104,60 Euro. -/
example : beitrag 2027 400000 true none = some 0 ∧ beitrag 2028 400000 true none = some 10460 := by decide

/-- Im Monat der Vollendung selbst gilt die Ausnahme noch nicht. -/
example : befreitAlter 100 100 = false ∧ befreitAlter 100 101 = true := by decide

/-- Eine wesentlich beteiligte Gesellschafter-Geschäftsführerin ist Dienstnehmerin im Sinne des
    § 41 Abs 2 FLAG. -/
theorem wesentlich_beteiligt_beitragspflichtig (anteil : Nat) (h : 2500 < anteil) :
    istDienstnehmer (.beteiligt anteil) = true :=
  KommStG.Kommunalsteuer.wesentlich_beteiligte_ist_dienstnehmerin anteil h

/-- Bis 2026: Ein Monatslohn bis zum Freibetrag von 1 095 Euro ergibt Beitrag null; bei der Freigrenze von 1 460 Euro
    sind es 13,50 Euro. -/
example : beitrag 2026 109500 false none = some 0 ∧ beitrag 2026 146000 false none = some 1350 := by decide

/-- 2023 und 2024 ohne Angabe zur Festlegung: null nur, wenn der Beitrag bei jedem der beiden Sätze null ist. -/
example : satzAbs5Pcm 2024 = 3900 ∧ satzAbs5Pcm 2025 = 3700 ∧ beitrag 2024 109520 false none = some 0 ∧
    beitrag 2024 110500 false none = none := by decide

end AustrianLawLean.FLAG.Dienstgeberbeitrag
