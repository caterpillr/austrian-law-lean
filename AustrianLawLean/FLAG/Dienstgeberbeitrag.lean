import AustrianLawLean.KommStG.Kommunalsteuer

/-!
# Dienstgeberbeitrag zum Familienlastenausgleichsfonds (§ 41 FLAG 1967)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. FLAG 1967 § 41 (`NOR40279689`). Ab 1. Jänner 2028 gilt
die Fassung `NOR40279691`: Abs 4 lit f ist aufgehoben („Anm.: lit. f aufgehoben durch Art. 1 Z 2, BGBl. I
Nr. 62/2026“), nach § 55 Abs 72 Z 2 FLAG (`NOR40280955`): „§ 39 Abs. 2 lit. b in der Fassung des genannten
Bundesgesetzes tritt mit 1. Jänner 2028 in Kraft. Gleichzeitig tritt § 41 Abs. 4 lit. f außer Kraft.“ Das
Modell wendet die Ausnahme für Personen ab dem 60. Lebensjahr daher nur bis zum Kalenderjahr 2027 an
(`beitrag`, `ab_60_nur_bis_2027`); die Fassung vom 5. Dezember 2026 (`NOR40279689`) ist die Grundlage der
übrigen Zitate.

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
  Lebensjahr vollendet haben,“ „Übersteigt die Beitragsgrundlage in einem Kalendermonat nicht den
  Betrag von 1 460 €, so verringert sie sich um 1 095 €.“
* **§ 41 Abs 5 FLAG:** „Der Beitrag beträgt 4,5 v.H. der Beitragsgrundlage. Im Kalenderjahr 2017
  beträgt der Beitrag 4,1 v.H. und ab dem Kalenderjahr 2018 3,9 v.H. der Beitragsgrundlage. Ab dem
  Kalenderjahr 2025 beträgt der Beitrag 3,7 v.H. der Beitragsgrundlage. Ab dem Kalenderjahr 2028
  beträgt der Beitrag 2,7 v.H. der Beitragsgrundlage.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "FLAG 1967 §41" --gericht Vwgh`: 0 Treffer unter dieser Schreibweise der
Norm. Keine Rechtsprechung zitiert; die Dienstnehmereigenschaft der wesentlich beteiligten
Gesellschafter-Geschäftsführer folgt aus dem Wortlaut von Abs 2. Unter der Schreibweise ‚FamLAG 1967 §41 Abs4‘ gibt es
Rechtssätze zu den Ausnahmen; siehe `AustrianLawLean.FLAG.BeitragsAusnahmen`.

## Befunde

* **Der Satz sinkt stufenweise (`satz_sinkt`):** 4,5 % bis 2016, 4,1 % 2017, 3,9 % 2018 bis 2024, 3,7 %
  2025 bis 2027, **2,7 % ab 2028**. Bei 4 000 Euro Monatsbezug sind das 148 Euro im Jahr 2026 und 108 Euro
  ab 2028 (`beispiel_4000`).
* **Wie die Kommunalsteuer eine Freigrenze mit Sprung (`sprung_bei_1460`):** Bei 1 460 Euro 365 Euro
  Beitragsgrundlage, bei 1 460,01 Euro die ganze. Der Beitrag wächst trotzdem mit dem Lohn
  (`beitrag_monoton`).
* **Bis 2027: Ab dem Monat nach dem 60. Geburtstag fällt der Beitrag weg (`ab_60_kein_beitrag`); ab 2028
  nicht mehr (`ab_60_nur_bis_2027`).** Abs 4 lit f tritt mit 1. Jänner 2028 außer Kraft, derselbe Tag, an dem
  der Satz auf 2,7 % sinkt. Die Kommunalsteuer kennt diese Ausnahme nie.
* **Gesellschafter-Geschäftsführerin (`wesentlich_beteiligt_beitragspflichtig`):** Wer über 25 % beteiligt
  ist, ist eine an Kapitalgesellschaften beteiligte Person im Sinne des § 22 Z 2 EStG, also Dienstnehmerin
  nach Abs 2, und der Beitrag fällt auf den Bezug an, auch bei GSVG-Versicherung (das Gegenstück zur
  Kommunalsteuer, `KommStG.Kommunalsteuer`).

**Annahmen:** Beitragsgrundlage in Cent je Kalendermonat; die übrigen Ausnahmen des Abs 4 sind
ausgeklammert. Der Monat der Vollendung des 60. Lebensjahres ist ein Parameter (Monate als Zahlen).
Beitrag in Cent, auf volle Cent abgerundet. Die Ausnahme der lit f gilt für Arbeitslöhne bis Dezember 2027
(Außerkrafttreten mit 1. Jänner 2028); das Kalenderjahr `jahr` ist der Stichtag (Annahme: der Arbeitslohn
zählt zum Kalenderjahr, in dem der Kalendermonat liegt).

## Nicht modelliert

* Die weiteren Ausnahmen der Beitragsgrundlage (Abs 4 lit a bis e und g bis j) und die Neugründungsförderung (Abs 6)
  stehen in `AustrianLawLean.FLAG.BeitragsAusnahmen`; dort gilt die Freigrenze für die Summe aller Arbeitslöhne eines Monats.
  Nicht modelliert: Bundesbahnen (Abs 7), Entsendung ins Ausland im Einzelnen, Fälligkeit, Beiträge der Länder (Zuschlag zum
  DB in Wien, Kammerumlage 2, nach anderen Gesetzen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 FLAG 1967 | `satz_sinkt`, `beitrag_monoton`, `ab_60_kein_beitrag`, `wesentlich_beteiligt_beitragspflichtig`

namespace AustrianLawLean.FLAG.Dienstgeberbeitrag

/-- § 41 Abs 5: der Beitragssatz in Promille je Kalenderjahr: 45 bis 2016, 41 (2017), 39 (2018 bis
    2024), 37 (2025 bis 2027), 27 ab 2028. -/
def satz (jahr : Nat) : Nat :=
  if 2028 ≤ jahr then 27 else if 2025 ≤ jahr then 37 else if 2018 ≤ jahr then 39
  else if jahr = 2017 then 41 else 45

/-- § 41 Abs 2: Dienstnehmer im Sinne des FLAG, gleich lautend mit § 2 lit a KommStG. -/
def istDienstnehmer : KommStG.Kommunalsteuer.Person → Bool := KommStG.Kommunalsteuer.istDienstnehmer

/-- § 41 Abs 4 letzter Satz: Beitragsgrundlage nach der Freigrenze. Übersteigt der Arbeitslohn eines
    Kalendermonats 1 460 Euro (146 000 Cent) nicht, verringert er sich um 1 095 Euro (Cent). -/
def grundlage (lohn : Nat) : Nat := if lohn ≤ 146000 then lohn - 109500 else lohn

/-- § 41 Abs 4 lit f: Arbeitslöhne, die ab dem Kalendermonat gewährt werden, der dem Monat folgt,
    in dem das 60. Lebensjahr vollendet wurde, gehören nicht zur Beitragsgrundlage. Monate als
    Zahlen; `monat60` ist der Monat der Vollendung des 60. Lebensjahres. Die Bestimmung gilt nur bis
    31. Dezember 2027 (siehe `beitrag`). -/
def befreitAlter (monat60 lohnmonat : Nat) : Bool := decide (monat60 < lohnmonat)

/-- Der Dienstgeberbeitrag in Cent für einen Monat. `lohn` Arbeitslohn in Cent, `jahr` das
    Kalenderjahr, `alterBefreit` ob lit f zutrifft. Abs 4 lit f ist mit 1. Jänner 2028 außer Kraft
    getreten (§ 55 Abs 72 Z 2 FLAG, `NOR40280955`): Ab dem Kalenderjahr 2028 mindert die Altersgrenze
    die Beitragsgrundlage nicht mehr, `alterBefreit` wird dann nicht beachtet. -/
def beitrag (jahr lohn : Nat) (alterBefreit : Bool) : Nat :=
  if alterBefreit && decide (jahr < 2028) then 0 else grundlage lohn * satz jahr / 1000

/-! ## Sätze -/

/-- Der Beitragssatz steigt nie von einem Jahr zum nächsten: Er bleibt gleich oder sinkt (so wie
    2017, 2018, 2025 und 2028). -/
theorem satz_sinkt (jahr : Nat) : satz (jahr + 1) ≤ satz jahr := by
  unfold satz
  repeat' split
  all_goals omega

/-- Die Sätze der Jahre 2016, 2017, 2018, 2024, 2025, 2027, 2028. -/
example : satz 2016 = 45 ∧ satz 2017 = 41 ∧ satz 2018 = 39 ∧ satz 2024 = 39 ∧ satz 2025 = 37 ∧
    satz 2027 = 37 ∧ satz 2028 = 27 := by decide

/-- 4 000 Euro Monatsbezug: 148 Euro im Jahr 2026, 108 Euro ab 2028. -/
theorem beispiel_4000 : beitrag 2026 400000 false = 14800 ∧ beitrag 2028 400000 false = 10800 := by
  decide

/-- Sprung an der Freigrenze: 1 460 Euro ergeben 365 Euro Beitragsgrundlage, 1 460,01 Euro die ganzen
    1 460,01 Euro. -/
theorem sprung_bei_1460 : grundlage 146000 = 36500 ∧ grundlage 146001 = 146001 := by decide

/-- Trotz des Sprungs gilt: mehr Lohn, nie weniger Beitrag. -/
theorem beitrag_monoton (jahr : Nat) {a b : Nat} (h : a ≤ b) :
    beitrag jahr a false ≤ beitrag jahr b false := by
  have hg : grundlage a ≤ grundlage b := by
    unfold grundlage; split <;> split <;> omega
  simp only [beitrag, Bool.false_and, Bool.false_eq_true, ite_false]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ hg)

/-- Ab dem Monat nach dem 60. Geburtstag entfällt der Beitrag, solange lit f gilt (bis zum Kalenderjahr
    2027). -/
theorem ab_60_kein_beitrag (jahr lohn monat60 lohnmonat : Nat) (hj : jahr < 2028)
    (h : monat60 < lohnmonat) : beitrag jahr lohn (befreitAlter monat60 lohnmonat) = 0 := by
  simp [beitrag, befreitAlter, h, hj]

/-- Ab dem Kalenderjahr 2028 (lit f außer Kraft) ändert die Altersgrenze nichts mehr: Der Beitrag
    ist derselbe, ob die Person über 60 ist oder nicht. -/
theorem ab_60_nur_bis_2027 (jahr lohn : Nat) (hj : 2028 ≤ jahr) (b : Bool) :
    beitrag jahr lohn b = beitrag jahr lohn false := by
  have : ¬ jahr < 2028 := by omega
  simp [beitrag, this]

/-- Beispiel (Nicht-Leerheit): 4 000 Euro Monatsbezug einer Person über 60: im Jahr 2027 kein Beitrag, im
    Jahr 2028 der volle Beitrag von 108 Euro. -/
example : beitrag 2027 400000 true = 0 ∧ beitrag 2028 400000 true = 10800 := by decide

/-- Im Monat der Vollendung selbst gilt die Ausnahme noch nicht. -/
example : befreitAlter 100 100 = false ∧ befreitAlter 100 101 = true := by decide

/-- Eine wesentlich beteiligte Gesellschafter-Geschäftsführerin ist Dienstnehmerin im Sinne des
    § 41 Abs 2 FLAG. -/
theorem wesentlich_beteiligt_beitragspflichtig (anteil : Nat) (h : 2500 < anteil) :
    istDienstnehmer (.beteiligt anteil) = true :=
  KommStG.Kommunalsteuer.wesentlich_beteiligte_ist_dienstnehmerin anteil h

/-- Ein Monatslohn bis zum Freibetrag von 1 095 Euro (er mindert die Beitragsgrundlage) ergibt
    Beitrag null; bei der Freigrenze von 1 460 Euro sind es 13,50 Euro. -/
example : beitrag 2026 109500 false = 0 ∧ beitrag 2026 146000 false = 1350 := by decide

end AustrianLawLean.FLAG.Dienstgeberbeitrag
