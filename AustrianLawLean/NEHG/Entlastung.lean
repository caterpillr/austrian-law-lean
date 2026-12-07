import AustrianLawLean.NEHG.Preis

/-!
# CO2-Bepreisung: Entlastung der Land- und Forstwirtschaft (§§ 24, 25, 34 Abs 7 NEHG 2022)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (und vom 2. Jänner 2027, unverändert), CC BY 4.0. Nationales
Emissionszertifikatehandelsgesetz 2022 (NEHG 2022) § 24 (`NOR40279929`), § 25 (`NOR40279930`), § 34 (`NOR40279932`);
NEHG-Entlastungsmaßnahmenverordnung für die Land- und Forstwirtschaft (BGBl. II Nr. 222/2024 in der geltenden Fassung) § 4a
(`NOR40281721`), § 11 (`NOR40281720`).

## Zitate

* **§ 24 Abs 1 NEHG 2022:** „Zur Erhaltung der grenzüberschreitenden Wettbewerbsfähigkeit, Vermeidung von Carbon Leakage und
  Abmilderung von besonderen Mehrbelastungen können Betroffene eine (anteilige) Entlastung von jenen Kosten erhalten, die ihnen
  durch die Überwälzung der Kosten der Verpflichtung zur Abgabe von nationalen Emissionszertifikaten entstehen“ (die Kosten heißen
  dort „Mehrbelastung“).
* **§ 24 Abs 2 NEHG 2022 (Obergrenzen):** „Es steht dabei jeweils maximal der in der nachstehenden Tabelle enthaltene Betrag pro
  Entlastungsmaßnahme für ein Kalenderjahr zur Verfügung: 2022 2023 2024 2025 Land- und Forstwirtschaft 7,5 Mio. Euro 31 Mio. Euro
  43 Mio. Euro 53 Mio. Euro Energieintensive Betriebe und Carbon Leakage 75 Mio. Euro 186 Mio. Euro 225 Mio. Euro 250 Mio. Euro In
  den Jahren 2026 und 2027 steht die Entlastungsmaßnahme gemäß § 25 mit einer budgetären Obergrenze von jeweils jährlich maximal 50
  Mio. Euro zur Verfügung. Übersteigen die insgesamt für eine Entlastungsmaßnahme gemäß §§ 25 und 26 und für das Kalenderjahr
  beantragten Entlastungssummen den oben genannten Betrag, wird den Antragstellern der zu vergütende Betrag aliquot bis zu einem
  Gesamtbetrag der Entlastung von der oben genannten Summe gekürzt.“
* **§ 24 Abs 4 NEHG 2022:** „Handelsteilnehmer im Sinne des § 3 Abs. 1 Z 4 sind für Energieträger, die nicht selbst verwendet
  werden, von den Entlastungsmaßnahmen gemäß §§ 25 bis 27 ausgeschlossen. Sofern ein Unternehmer für mehr als eine Maßnahme gemäß
  §§ 25 bis 27 anspruchsberechtigt ist, kann er die Entlastung ausschließlich aufgrund einer der Maßnahmen beantragen.“
* **§ 24 Abs 5 NEHG 2022:** „Die Gewährung der Entlastungsmaßnahmen ist ausgeschlossen für 1. Unternehmen in Schwierigkeiten gemäß
  den Leitlinien der Europäischen Kommission für staatliche Beihilfen zur Rettung und Umstrukturierung nichtfinanzieller Unternehmen
  in Schwierigkeiten (ABl. C 249 vom 31.7.2014, S. 1) und 2. Unternehmen, die einer Rückforderungsanordnung aufgrund einer früheren
  Kommissionsentscheidung zur Feststellung der Rechtswidrigkeit oder Unvereinbarkeit einer Beihilfe mit dem Gemeinsamen Markt
  gemäß Kapitel III der Verordnung (EU) 2015/1589 des Rates vom 13. Juli 2015 über besondere Vorschriften für die Anwendung von
  Artikel 108 des Vertrags über die Arbeitsweise der Europäischen Union (ABl. L 248 vom 24.9.2015, S. 9) nicht Folge geleistet
  haben.“
* **§ 25 Abs 1 und 2 NEHG 2022:** „Für Gasöl gemäß Anlage 1 oder Anlage 3 , welches in land- oder forstwirtschaftlichen Fahrzeugen,
  Maschinen und Geräten zum Antrieb unmittelbar im Zusammenhang mit der land- oder forstwirtschaftlichen Haupttätigkeit verwendet
  wird, steht auf Antrag eine Entlastung im Wege der Rückvergütung zu. (2) Vergütungsberechtigt ist der Betriebsinhaber eines
  land- oder forstwirtschaftlichen Betriebes.“
* **§ 25 Abs 3 NEHG 2022:** „Als Mehrbelastung gilt der anteilige Ausgabewert für nationale Emissionszertifikate des jeweiligen
  Kalenderjahres bezogen auf einen Liter Gasöl. Dies sind für das Kalenderjahr – 2022 2,25 Cent/Liter – 2023 9,75 Cent/Liter – 2024
  13,50 Cent/Liter – 2025 16,50 Cent/Liter Für die Jahre 2026 und 2027 wird die Mehrbelastung bezogen auf einen Liter Gasöl unter
  Berücksichtigung der budgetären Obergrenzen gemäß § 24 Abs. 2 und der erwarteten Antragssumme mittels Verordnung festgelegt.
  Kommt für ein Kalenderjahr der Preisstabilitätsmechanismus gemäß § 10 Abs. 2 zur Anwendung, werden die Beträge entsprechend
  angepasst.“
* **§ 25 Abs 4 Satz 1 NEHG 2022:** „Für die Ermittlung des Ausmaßes der Mehrbelastung im Sinne des Abs. 3 ist ein pauschalierter
  Verbrauch an Gasöl, abhängig von Art und dem Ausmaß der bewirtschafteten Flächen anzunehmen.“
* **§ 34 Abs 7 Satz 2 NEHG 2022:** „§ 24 Abs. 2 sowie § 25 Abs. 3 in der Fassung des genannten Bundesgesetzes treten mit Ablauf
  des Tages, an dem jeweils die beihilfenrechtlichen Voraussetzungen vollständig erfüllt sind, in Kraft; der Bundesminister für
  Finanzen hat im Einvernehmen mit dem Bundesminister für Land- und Forstwirtschaft, Klima- und Umweltschutz, Regionen und
  Wasserwirtschaft den Zeitpunkt des Inkrafttretens im Bundesgesetzblatt kundzumachen.“
* **§ 4a Entlastungsmaßnahmenverordnung:** „Die Mehrbelastung bezogen auf einen Liter Gasöl gemäß § 25 Abs. 3 NEHG 2022 wird vom
  Bundesministerium für Finanzen für die Jahre 2026 und 2027 auf Basis des von der AMA ermittelten Gesamtverbrauchs gemäß § 7 und
  unter Berücksichtigung der budgetären Obergrenzen gemäß § 24 Abs. 2 NEHG 2022 sowie des einzubehaltenden Anteils gemäß § 5
  Abs. 5 ermittelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NEHG 2022 §25" --gericht Vwgh` (und Vfgh, Justiz, Bvwg): keine Entscheidung. Keine Rechtsprechung
zu den Beträgen der Mehrbelastung oder zur aliquoten Kürzung.

## Befunde

* **Die Entlastung gibt es nur für Gasöl in der Land- und Forstwirtschaft, nur auf Antrag und nur für Betriebsinhaber
  (`berechtigt`, `entlastung_nur_betriebsinhaber`):** Der Tankkunde, der privat Diesel tankt, hat keine Entlastung. Ein
  Handelsteilnehmer erhält sie nicht für Energieträger, die er nicht selbst verwendet (§ 24 Abs 4).
* **Beträge je Liter 2022 bis 2025 (`mehrbelastung_staffel`):** 2,25 Cent (2022, nur das vierte Quartal), 9,75 Cent (2023), 13,50
  Cent (2024) und 16,50 Cent (2025) je Liter Gasöl.
* **Für 2026 und 2027 nennt das Gesetz keinen Betrag (`mehrbelastung_2026_offen`):** Die Mehrbelastung je Liter ist „mittels
  Verordnung festgelegt“ (§ 25 Abs 3), der Bundesminister für Finanzen ermittelt sie nach § 4a der Verordnung auf Grundlage des
  Gesamtverbrauchs und der Obergrenze von 50 Millionen Euro. Im RIS steht (Stand 7. Dezember 2026) kein Betrag je Liter für 2026
  oder 2027; das Modell gibt `none`.
* **Rechnung: Die Beträge 2023 bis 2025 sind Ausgabewert mal 2,5 kg je Liter mal 1,2 (`mehrbelastung_rechnung`):** 32,50 Euro je
  Tonne mal 2,5 kg je Liter mal 1,2 ergeben 9,75 Cent je Liter; 45 Euro 13,50 Cent; 55 Euro 16,50 Cent. Das ist eine **Rechnung**
  aus den Zahlen des Gesetzes, nicht dessen Wortlaut: Das Gesetz nennt weder die 2,5 noch die 1,2. Dass 2,5 der Faktor für Gasöl
  mit Beimischung (Anlage 1) ist und 1,2 vermutlich der Umsatzsteuer entspricht, ist eine Vermutung. 2022 (nur drei Monate) ist ein
  Viertel des Jahresbetrags von 9 Cent: 2,25 Cent.
* **Aliquote Kürzung (`kuerzung_nie_mehr`, `gesamt_nie_ueber_obergrenze`):** Übersteigen die beantragten Summen die Obergrenze,
  wird jeder Betrag im Verhältnis Obergrenze zu beantragter Gesamtsumme gekürzt; ein Einzelner bekommt nie mehr als beantragt und
  alle zusammen nie mehr als die Obergrenze.

## Nicht modelliert

* Das Verfahren: Antrag über den Mehrfachantrag bei der AMA, Flächenberechnung, pauschalierter Verbrauch je Hektar (§ 25 Abs 4;
  Verordnung § 6 und § 7), der Einbehalt von 0,5 Prozent (Verordnung § 5 Abs 5), die Forstbetriebe (Antragsfrist 31. Oktober 2026
  für 2026, Verordnung § 2 Abs 1 Z 4).
* Die Entlastung für energieintensive Betriebe (§ 26) und die weiteren Maßnahmen (§ 27), die Höhe der Mehrbelastung dort.
* Der Preisstabilitätsmechanismus (§ 25 Abs 3 letzter Satz), der Ausschluss wegen Unternehmen in Schwierigkeiten (§ 24 Abs 5) als
  Wertung der Beihilfenleitlinien (hier Eingabe `inSchwierigkeiten`), Rückforderungen und Strafen.
* **Beihilfenrechtlicher Vorbehalt (erfüllt):** Nach § 34 Abs 7 treten § 24 Abs 2 und § 25 Abs 3 in der Fassung des Budgetbegleitgesetzes
  2027-2028 erst mit Ablauf des Tages in Kraft, an dem die beihilfenrechtlichen Voraussetzungen vollständig erfüllt sind
  (Kundmachung im Bundesgesetzblatt). Die Kundmachung liegt vor: BGBl. I Nr. 102/2026 vom 5. November 2026 (Kundmachung des Bundesministers
  für Finanzen) stellt fest, dass die beihilferechtlichen Voraussetzungen vollständig erfüllt sind (Freistellung nach Art. 44 der
  Verordnung (EU) 651/2014 bei der Europäischen Kommission vorgenommen); § 24 Abs 2 und § 25 Abs 3 treten mit Ablauf dieses Tages in
  Kraft, also ab 6. November 2026. Das Modell wendet die Fassung im RIS an (Stand 7. Dezember 2026), der Vorbehalt ist erfüllt.
* Die Wirkung auf die Mineralölsteuer: Für Gasöl in der Land- und Forstwirtschaft gab es neben der Entlastung nach § 25 die
  temporäre Agrardieselvergütung nach § 7 MinStG (bis 2025, `MinStG.Agrardiesel`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NEHG.Entlastung

/-! ## Mehrbelastung je Liter (§ 25 Abs 3) -/

/-- § 25 Abs 3: die Mehrbelastung je Liter Gasöl in Hundertstel Cent (2,25 Cent sind 225); `none` für 2026 und 2027 (durch
    Verordnung festzulegen, im RIS nicht kundgemacht) und alle anderen Jahre ohne Entlastung. -/
def mehrbelastung : Nat → Option Nat
  | 2022 => some 225
  | 2023 => some 975
  | 2024 => some 1350
  | 2025 => some 1650
  | _ => none

/-- § 24 Abs 2: die Obergrenze für die Land- und Forstwirtschaft je Kalenderjahr in Hunderttausend Euro (2022: 7,5 Mio. Euro sind
    75; 2026 und 2027: je 50 Mio. Euro sind 500). -/
def obergrenzeLandForst : Nat → Option Nat
  | 2022 => some 75
  | 2023 => some 310
  | 2024 => some 430
  | 2025 => some 530
  | 2026 => some 500
  | 2027 => some 500
  | _ => none

/-- Die Angaben zum Antrag auf Entlastung der Land- und Forstwirtschaft. -/
structure Antrag where
  /-- § 25 Abs 1: Gasöl gemäß Anlage 1 oder Anlage 3. -/
  gasoel : Bool := true
  /-- § 25 Abs 1: verwendet in land- oder forstwirtschaftlichen Fahrzeugen, Maschinen und Geräten zum Antrieb unmittelbar im
      Zusammenhang mit der Haupttätigkeit. -/
  landForstVerwendung : Bool := true
  /-- § 25 Abs 2: der Antragsteller ist Betriebsinhaber eines land- oder forstwirtschaftlichen Betriebes. -/
  betriebsinhaber : Bool := true
  /-- § 24 Abs 4: Handelsteilnehmer, der den Energieträger nicht selbst verwendet. -/
  handelsteilnehmerOhneEigenverbrauch : Bool := false
  /-- § 24 Abs 5 Z 1: Unternehmen in Schwierigkeiten. -/
  inSchwierigkeiten : Bool := false
  /-- § 24 Abs 5 Z 2: Rückforderungsanordnung nicht befolgt. -/
  rueckforderungOffen : Bool := false
  deriving DecidableEq, Repr

/-- § 24 Abs 4 und 5, § 25 Abs 1 und 2: Entlastungsberechtigt, wenn Gasöl in der Land- oder Forstwirtschaft verwendet wird, der
    Antragsteller Betriebsinhaber ist und kein Ausschluss besteht. -/
def berechtigt (a : Antrag) : Bool :=
  a.gasoel && a.landForstVerwendung && a.betriebsinhaber && !a.handelsteilnehmerOhneEigenverbrauch &&
    !a.inSchwierigkeiten && !a.rueckforderungOffen

/-- § 25 Abs 3: die Entlastung in ganzen Cent für `liter` Liter (pauschalierter Verbrauch, § 25 Abs 4) im Jahr, ohne Kürzung;
    `none`, wenn für das Jahr kein Betrag je Liter feststeht oder der Antragsteller nicht berechtigt ist. -/
def entlastungCent (jahr liter : Nat) (a : Antrag) : Option Nat :=
  if berechtigt a then (mehrbelastung jahr).map (fun m => liter * m / 100) else none

/-- § 24 Abs 2 letzter Satz: die aliquote Kürzung. `summe`: die insgesamt beantragten Entlastungssummen in Cent, `grenze`: die
    Obergrenze in Cent, `betrag`: der Betrag des Antragstellers. Übersteigt die Summe die Grenze, wird der Betrag im Verhältnis
    Grenze zu Summe gekürzt (abgerundet), sonst nicht. -/
def gekuerzt (summe grenze betrag : Nat) : Nat :=
  if summe ≤ grenze then betrag else betrag * grenze / summe

/-! ## Beispiele -/

/-- Beträge: 2,25 Cent (2022), 9,75, 13,50 und 16,50 Cent je Liter; für 2026 und 2027 und alle anderen Jahre kein Betrag. -/
theorem mehrbelastung_staffel :
    mehrbelastung 2022 = some 225 ∧ mehrbelastung 2023 = some 975 ∧ mehrbelastung 2024 = some 1350 ∧
    mehrbelastung 2025 = some 1650 := by
  decide

/-- Befund: Für 2026 und 2027 steht im Gesetz kein Betrag je Liter, die Entlastung kann nicht gerechnet werden (die Verordnung
    ist nicht kundgemacht). -/
theorem mehrbelastung_2026_offen :
    mehrbelastung 2026 = none ∧ mehrbelastung 2027 = none ∧
    entlastungCent 2026 1000 {} = none ∧ entlastungCent 2027 1000 {} = none := by
  decide

/-- Rechenbeispiel: 1 000 Liter Gasöl 2025 geben 165 Euro (16 500 Cent), 2024 135 Euro; 100 Liter 2023 9,75 Euro (975 Cent). -/
theorem entlastung_beispiele :
    entlastungCent 2025 1000 {} = some 16500 ∧ entlastungCent 2024 1000 {} = some 13500 ∧
    entlastungCent 2023 100 {} = some 975 := by
  decide

/-- Befund: Die Entlastung gibt es nur für Betriebsinhaber, die Gasöl in der Land- oder Forstwirtschaft einsetzen: Wer privat
    tankt, kein Gasöl verwendet, oder wessen Betrieb in Schwierigkeiten ist, hat keinen Anspruch. -/
theorem entlastung_nur_betriebsinhaber :
    berechtigt {} = true ∧ berechtigt { betriebsinhaber := false } = false ∧
    berechtigt { landForstVerwendung := false } = false ∧ berechtigt { gasoel := false } = false ∧
    berechtigt { handelsteilnehmerOhneEigenverbrauch := true } = false ∧
    berechtigt { inSchwierigkeiten := true } = false ∧ berechtigt { rueckforderungOffen := true } = false := by
  decide

/-- Befund (Rechnung): Die Beträge 2023 bis 2025 sind Ausgabewert (Cent je Tonne) mal 3 durch 10 in Hundertstel Cent je Liter
    (Ausgabewert mal 2,5 kg je Liter mal 1,2); 2022 ist ein Viertel davon. Die Jahre 2023 (32,50 Euro nach der Anmerkung zu § 10),
    2024 und 2025 stimmen genau überein. -/
theorem mehrbelastung_rechnung :
    (∀ j, j = 2023 ∨ j = 2024 ∨ j = 2025 →
      (mehrbelastung j).getD 0 * 10 = ((NEHG.Preis.ausgabewert j 12).getD 0) * 3) ∧
    (mehrbelastung 2022).getD 0 * 10 * 4 = ((NEHG.Preis.ausgabewert 2022 12).getD 0) * 3 := by
  refine ⟨?_, by decide⟩
  intro j h
  rcases h with h | h | h <;> subst h <;> decide

/-- Obergrenzen in Hunderttausend Euro: 7,5 Mio. Euro 2022, 31 Mio. 2023, 43 Mio. 2024, 53 Mio. 2025 und je 50 Mio. 2026 und 2027. -/
theorem obergrenzen :
    obergrenzeLandForst 2022 = some 75 ∧ obergrenzeLandForst 2023 = some 310 ∧ obergrenzeLandForst 2024 = some 430 ∧
    obergrenzeLandForst 2025 = some 530 ∧ obergrenzeLandForst 2026 = some 500 ∧ obergrenzeLandForst 2027 = some 500 := by
  decide

/-- Befund: Die Kürzung macht den Betrag nie größer; ist die Summe nicht über der Grenze, bleibt er gleich. -/
theorem kuerzung_nie_mehr (summe grenze betrag : Nat) : gekuerzt summe grenze betrag ≤ betrag ∧
    (summe ≤ grenze → gekuerzt summe grenze betrag = betrag) := by
  constructor
  · unfold gekuerzt
    split
    · exact Nat.le_refl _
    · rename_i h
      have hgt : grenze < summe := Nat.lt_of_not_le h
      exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left betrag (Nat.le_of_lt hgt)))
        (by rw [Nat.mul_div_cancel _ (Nat.lt_of_le_of_lt (Nat.zero_le grenze) hgt)]; exact Nat.le_refl _)
  · intro h
    simp [gekuerzt, h]

/-- Befund: Wenn alle Anträge zusammen (Summe `summe`) gekürzt werden, ist das Ergebnis nie höher als die Obergrenze. -/
theorem gesamt_nie_ueber_obergrenze (summe grenze : Nat) : gekuerzt summe grenze summe ≤ grenze := by
  unfold gekuerzt
  split
  · assumption
  · rename_i h
    have hgt : grenze < summe := Nat.lt_of_not_le h
    have hpos : 0 < summe := Nat.lt_of_le_of_lt (Nat.zero_le grenze) hgt
    rw [Nat.mul_comm, Nat.mul_div_cancel _ hpos]
    exact Nat.le_refl _

/-- Aliquote Kürzung im Beispiel: Beantragt 60 Mio. Euro bei einer Obergrenze von 50 Mio. Euro: ein Betrag von 600 Euro wird auf 500
    Euro gekürzt (Cent: 60 000 auf 50 000). -/
example : gekuerzt 6000000000 5000000000 60000 = 50000 := by decide

end AustrianLawLean.NEHG.Entlastung
