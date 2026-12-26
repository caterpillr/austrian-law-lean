import AustrianLawLean.APG.Pension
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Pensionskonto: Gutschriften, Abschläge und Zuschläge (§§ 5, 11, 12 APG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. APG § 5 (`NOR40270638`), § 11
(`NOR40071308`), § 12 (`NOR40060236`).

Zitate:
* **§ 5 Abs 1 APG:** „Das Ausmaß der monatlichen Bruttoleistung ergibt sich – unbeschadet eines
  besonderen Steigerungsbetrages nach den §§ 248 Abs. 1 ASVG, 141 Abs. 1 GSVG und 132 Abs. 1 BSVG – aus
  der bis zum Stichtag (§ 223 Abs. 2 ASVG) der jeweiligen Leistung ermittelten Gesamtgutschrift (§ 11
  Z 5) geteilt durch 14.“
* **§ 5 Abs 2 APG:** „Bei einem Pensionsantritt vor dem Monatsersten nach der Erreichung des
  Regelpensionsalters (§§ 4 Abs. 1 und 16 Abs. 6) vermindert sich der nach Abs. 1 ermittelte Wert im
  Fall der Korridorpension (§ 4 Abs. 2) um 0,425 %, sonst um 0,35% für jeden Monat des früheren
  Pensionsantrittes. Handelt es sich jedoch um eine Schwerarbeitspension (§ 4 Abs. 3), so beträgt die
  Verminderung 0,15 % für jeden Monat des früheren Pensionsantrittes. Fällt der Zeitpunkt der
  Erreichung des Regelpensionsalters selbst auf einen Monatsersten, so gilt dieser Tag als Monatserster
  im Sinne des ersten Satzes.“
* **§ 5 Abs 4 Satz 1 APG:** „Bei einem Pensionsantritt nach dem Monatsersten nach der Erreichung des
  Regelpensionsalters (§§ 4 Abs. 1 und 16 Abs. 6) erhöht sich der nach Abs. 1 ermittelte Wert
  frühestens ab dem Vorliegen der Mindestversicherungszeit um 0,425% für jeden Monat des späteren
  Pensionsantrittes, höchstens jedoch um 15,3% der Leistung.“
* **§ 11 Z 4 und 5 APG:** „Für jedes Kalenderjahr der Kontoführung sind folgende Daten kontenmäßig zu
  erfassen: […] 4. die von der versicherten Person im betreffenden Kalenderjahr erworbene Gutschrift
  (Teilgutschrift nach § 12 Abs. 1); 5. die von der versicherten Person vom erstmaligen Eintritt in die
  Versicherung bis zum Ende des betreffenden Kalenderjahres erworbene Gutschrift (Gesamtgutschrift nach
  § 12 Abs. 3);“
* **§ 12 Abs 1 Satz 1 und 2 APG:** „Die Teilgutschrift eines Kalenderjahres ermittelt sich aus der
  Vervielfachung der Summe der Beitragsgrundlagen nach § 11 Z 1 bis 3 mit dem für das betreffende
  Kalenderjahr jeweils gültigen Kontoprozentsatz. Übersteigt die Summe der Beitragsgrundlagen nach § 11
  Z 1 bis 3 das 420fache der täglichen Höchstbeitragsgrundlage (Jahreshöchstbeitragsgrundlage) des
  betreffenden Kalenderjahres, so ist die Teilgutschrift durch Vervielfachung der
  Jahreshöchstbeitragsgrundlage mit dem jeweils gültigen Kontoprozentsatz zu ermitteln.“
* **§ 12 Abs 2 Satz 1 APG:** „Der Kontoprozentsatz beträgt ab dem Jahr 2005 1,78%.“
* **§ 12 Abs 3 APG:** „Die Gesamtgutschrift eines Kalenderjahres ergibt sich aus der Summe folgender
  Gutschriften: 1. der Teilgutschrift des betreffenden Kalenderjahres; 2. der Gesamtgutschrift des dem
  betreffenden Kalenderjahr vorangegangenen Kalenderjahres, die mit der Aufwertungszahl (§ 108a ASVG) des
  dem betreffenden Kalenderjahr nachfolgenden Kalenderjahres zu vervielfachen ist; die Aufwertungszahlen
  für Kalenderjahre vor dem Jahr 2005 sind in der Anlage 2 zu diesem Bundesgesetz festgelegt. In dem
  Kalenderjahr, in das der Stichtag fällt, hat keine Aufwertung der Gesamtgutschrift des
  vorangegangenen Kalenderjahres zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, Abfragen `ris.py judikatur "APG §5"` (4 Treffer) und `"APG §12"` (0 Treffer, Justiz). Zu den
Rechenregeln des § 12 APG (Kontoprozentsatz, Gutschrift) gibt es danach keine Rechtsprechung im RIS.
**RS0134731** (OGH, 10 ObS 110/23h u. a.) betrifft die hinzutretende Leistung (§ 5 Abs 3 APG, nicht modelliert): »Die Verminderung nach § 5 Abs 2 APG für einen zuerkannten Pensionsbezug ist für die
hinzutretende Leistung nach § 5 Abs 3 APG nur insofern heranzuziehen, als diesen Leistungen dieselben
Beitragszeiten zugrunde liegen.«

## Befunde

* **Eine Obergrenze für die Gutschrift (`teilgutschrift_gedeckelt`):** Die Teilgutschrift eines Jahres
  ist nie höher als die der Jahreshöchstbeitragsgrundlage (420 Tage mal Tages-Höchstbeitragsgrundlage;
  2026: 97 020 Euro Beitragsgrundlage, 1 726,95 Euro Gutschrift). Mehr Verdienst über der Grenze
  erhöht das Konto nicht (`ueber_jahreshoechstgrundlage_gleich`).
* **Abschläge je früherem Monat (`abschlag_reihenfolge`):** Der Korridor kostet 0,425 % je Monat, die
  Schwerarbeitspension 0,15 %: die Schwerarbeitspension ist am mildesten, der Korridor am strengsten.
  Zwei Jahre vor dem Regelpensionsalter in Korridorpension sind 10,2 % Abschlag
  (`korridor_zwei_jahre_10_2_prozent`); ein Abschlag erhöht die Pension nie (`abschlag_nie_erhoeht`), und wer früher antritt, bekommt nie mehr
  (`frueher_nie_mehr`).
* **Der Zuschlag hat eine Deckelung (`zuschlag_gedeckelt`):** Je Monat später 0,425 %, ab 36 Monaten
  immer 15,3 % (`zuschlag_ab_36_monaten`).
* **Ein Jahr Vollzeit bringt rund 1,78 % der Beitragsgrundlage:** Bei 3 000 Euro mal 14 im Jahr sind das
  747,60 Euro Gesamtgutschrift, aufs Monatsbrutto umgelegt 53,40 Euro mehr Pension im Monat
  (`ein_jahr_vollzeit`), vor Aufwertung und Abschlag.

**Annahmen:** (1) Beträge in Cent, Prozente in Hunderttausendsteln (0,425 % = 425), der Kontoprozentsatz
in Zehntausendsteln (1,78 % = 178). (2) Der Normtext regelt die Rundung der Teilgutschrift nicht; das
Modell rundet ab. (3) Die Aufwertungszahlen sind eine Eingabe (Tausendstel, 1,073 = 1073; die für 2026
steht in der Verordnung BGBl. II Nr. 263/2025, die für 2027, 1,046, in BGBl. II Nr. 386/2026). (4) Ein „Kontojahr“ im Modell
fasst die Beitragsgrundlagensumme nach § 11 Z 1 bis 3 und die tägliche Höchstbeitragsgrundlage des
Jahres zusammen. (5) Der Zuschlag nach § 5 Abs 4 beginnt „frühestens ab dem Vorliegen der
Mindestversicherungszeit“: das Modell nimmt an, dass sie vorliegt. (6) Die Abschläge zählen volle
Monate zwischen Pensionsantritt (Monatserster) und Regelpensionsalter (siehe `APG.Pension`).

## Nicht modelliert

* Kontoerstgutschrift (§ 5 APG-Übergangsrecht, §§ 4 ff APG-Parallelrechnung, § 15), die
  Parallelrechnung für vor 1955 Geborene, die Kontomitteilung (§ 13), Teilgutschriften für
  Kindererziehungs- und Pflegezeiten (§ 8 und 9 APG, ASVG § 18b) und Ersatzzeiten.
* Die Beschränkung der Verminderung (Verlustdeckel, § 4 APG-Übergangsrecht), der Erhöhungsbetrag (§ 34),
  Aufschub und Teilpension.
* Der Steigerungsbetrag nach § 248 ASVG, die Pensionsanpassung (§ 108h ASVG), Ausgleichszulage.
* Die Abschlagsregeln anderer Pensionsarten (Invaliditätspension, § 6, § 15 APG) und die Verminderung
  bei „sonst“ (0,35 %) kommt nur als Abschlagsart `sonstige` vor: ein Pensionsantritt vor dem
  Regelpensionsalter ist im Modell nur Korridor oder Schwerarbeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 11, 12 APG | `teilgutschrift_gedeckelt`, `korridor_zwei_jahre_10_2_prozent`, `zuschlag_ab_36_monaten`

namespace AustrianLawLean.APG.Pensionskonto

open Pension

/-- Der Kontoprozentsatz ab 2005 in Zehntausendsteln (§ 12 Abs 2 APG: 1,78 %). -/
def kontoprozentsatz : Nat := 178

/-- Die Jahreshöchstbeitragsgrundlage in Cent: das 420fache der täglichen Höchstbeitragsgrundlage
    (§ 12 Abs 1 Satz 2 APG). -/
def jahreshoechstbeitragsgrundlage (hbgTag : Nat) : Nat := 420 * hbgTag

/-- Teilgutschrift eines Kalenderjahres in Cent (§ 12 Abs 1 APG): Beitragsgrundlagensumme, höchstens die
    Jahreshöchstbeitragsgrundlage, mal Kontoprozentsatz; abgerundet (Annahme). -/
def teilgutschrift (hbgTag bglSumme : Nat) : Nat :=
  min bglSumme (jahreshoechstbeitragsgrundlage hbgTag) * kontoprozentsatz / 10000

/-- Ein Kontojahr (§ 11 Z 1 bis 3, § 12 APG). -/
structure Kontojahr where
  /-- Summe der Beitragsgrundlagen des Jahres in Cent (§ 11 Z 1 bis 3). -/
  bglSumme : Nat
  /-- Tägliche Höchstbeitragsgrundlage des Jahres in Cent. -/
  hbgTag : Nat
  /-- Aufwertungszahl des **Folgejahres** in Tausendsteln: Sie vervielfacht die Gesamtgutschrift des
      Vorjahres (§ 12 Abs 3 Z 2). Im Jahr des Stichtags 1000 (keine Aufwertung). -/
  aufwertungFolgejahr : Nat := 1000
  deriving DecidableEq, Repr

/-- Gesamtgutschrift nach den Jahren (älteste zuerst; § 12 Abs 3 APG): Teilgutschrift des Jahres plus
    die mit der Aufwertungszahl des Folgejahres vervielfachte Gesamtgutschrift des Vorjahres. -/
def gesamtgutschrift (jahre : List Kontojahr) : Nat :=
  jahre.foldl (fun acc j => teilgutschrift j.hbgTag j.bglSumme + acc * j.aufwertungFolgejahr / 1000) 0

/-- Monatliche Bruttopension in Cent vor Abschlag: Gesamtgutschrift durch 14 (§ 5 Abs 1 APG). -/
def pensionMonat (gesamt : Nat) : Nat := gesamt / 14

/-- Die Art des Abschlags nach § 5 Abs 2 APG. Der Auffangtatbestand „sonst“ ist keine Regelpension (eine
    Regelpension wird nicht vor dem Regelpensionsalter angetreten, also ohne Abschlag), sondern jeder
    sonstige Antritt vor dem Regelpensionsalter. -/
inductive Abschlagsart where
  /-- Korridorpension (§ 4 Abs 2). -/
  | korridor
  /-- Schwerarbeitspension (§ 4 Abs 3). -/
  | schwerarbeit
  /-- Auffangtatbestand „sonst“ (0,35 % je Monat), im Modell nicht weiter ausgeführt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Abschlag je Monat des früheren Antritts in Hunderttausendsteln (§ 5 Abs 2 APG): Korridorpension
    0,425 % = 425, Schwerarbeitspension 0,15 % = 150, „sonst“ 0,35 % = 350. -/
def abschlagProMonat : Abschlagsart → Nat
  | .korridor => 425
  | .schwerarbeit => 150
  | .sonstige => 350

/-- Pension nach dem Abschlag für `m` Monate früheren Antritts (§ 5 Abs 2 APG), in Cent. -/
def mitAbschlag (a : Abschlagsart) (m p : Nat) : Nat :=
  p * (100000 - abschlagProMonat a * m) / 100000

/-- Zuschlag je Monat späteren Antritts in Hunderttausendsteln (§ 5 Abs 4: 0,425 %), höchstens
    15,3 % = 15300. -/
def zuschlagSatz (m : Nat) : Nat := min (425 * m) 15300

/-- Pension nach dem Zuschlag für `m` Monate späteren Antritts (§ 5 Abs 4 APG), in Cent. -/
def mitZuschlag (m p : Nat) : Nat := p * (100000 + zuschlagSatz m) / 100000

/-- Monate des früheren Antritts vor dem Regelpensionsalter (§ 5 Abs 2): Antritt zum Monatsersten
    `antritt` (fortlaufende Zahl). -/
def monateVorRegel (g : Geschlecht) (b : Geburt) (antritt : Nat) : Nat :=
  fruehesterMonat .regel g b - antritt

/-- Monate des späteren Antritts nach dem Regelpensionsalter (§ 5 Abs 4). -/
def monateNachRegel (g : Geschlecht) (b : Geburt) (antritt : Nat) : Nat :=
  antritt - fruehesterMonat .regel g b

/-- Befund: Die Teilgutschrift eines Jahres ist nie höher als die der Jahreshöchstbeitragsgrundlage;
    wer mehr verdient, erhöht sie nicht. -/
theorem teilgutschrift_gedeckelt (hbgTag s : Nat) :
    teilgutschrift hbgTag s ≤ teilgutschrift hbgTag (jahreshoechstbeitragsgrundlage hbgTag) := by
  simp only [teilgutschrift]
  have : min s (jahreshoechstbeitragsgrundlage hbgTag) * kontoprozentsatz ≤
      min (jahreshoechstbeitragsgrundlage hbgTag) (jahreshoechstbeitragsgrundlage hbgTag) *
        kontoprozentsatz :=
    Nat.mul_le_mul_right _ (by omega)
  exact Nat.div_le_div_right this

/-- Befund: Über der Jahreshöchstbeitragsgrundlage ändert mehr Verdienst die Teilgutschrift nicht. -/
theorem ueber_jahreshoechstgrundlage_gleich (hbgTag s s' : Nat)
    (h : jahreshoechstbeitragsgrundlage hbgTag ≤ s) (h' : jahreshoechstbeitragsgrundlage hbgTag ≤ s') :
    teilgutschrift hbgTag s = teilgutschrift hbgTag s' := by
  simp only [teilgutschrift]
  rw [Nat.min_eq_right h, Nat.min_eq_right h']

/-- Befund: Mehr Beitragsgrundlage führt nie zu einer niedrigeren Teilgutschrift. -/
theorem teilgutschrift_monoton (hbgTag s s' : Nat) (h : s ≤ s') :
    teilgutschrift hbgTag s ≤ teilgutschrift hbgTag s' := by
  simp only [teilgutschrift]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (by omega))

/-- Befund: Je Monat früheren Antritts gilt: Schwerarbeitspension (0,15 %) mildest, dann „sonst“
    (0,35 %), Korridor (0,425 %) am strengsten. -/
theorem abschlag_reihenfolge :
    abschlagProMonat .schwerarbeit < abschlagProMonat .sonstige ∧
    abschlagProMonat .sonstige < abschlagProMonat .korridor := by
  decide

/-- Befund: Zwei Jahre (24 Monate) vor dem Regelpensionsalter in Korridorpension bedeuten 10,2 %
    Abschlag: von 1 000 Euro bleiben 898 Euro; bei Schwerarbeitspension nur 3,6 %: 964 Euro. -/
theorem korridor_zwei_jahre_10_2_prozent :
    24 * abschlagProMonat .korridor = 10200 ∧
    mitAbschlag .korridor 24 100000 = 89800 ∧
    mitAbschlag .schwerarbeit 24 100000 = 96400 := by
  decide

/-- Befund: Ein Abschlag erhöht die Pension nie. -/
theorem abschlag_nie_erhoeht (a : Abschlagsart) (m p : Nat) : mitAbschlag a m p ≤ p := by
  simp only [mitAbschlag]
  have h : p * (100000 - abschlagProMonat a * m) ≤ p * 100000 :=
    Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  have := Nat.div_le_div_right (c := 100000) h
  rw [Nat.mul_div_cancel _ (by decide)] at this
  exact this

/-- Befund: Wer früher antritt, bekommt nie mehr: Mehr Monate früher ergeben nie eine höhere Pension. -/
theorem frueher_nie_mehr (a : Abschlagsart) (m m' p : Nat) (h : m ≤ m') :
    mitAbschlag a m' p ≤ mitAbschlag a m p := by
  simp only [mitAbschlag]
  have h1 : 100000 - abschlagProMonat a * m' ≤ 100000 - abschlagProMonat a * m :=
    Nat.sub_le_sub_left (Nat.mul_le_mul_left _ h) _
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h1)

/-- Befund: Der Zuschlag beträgt höchstens 15,3 %. -/
theorem zuschlag_gedeckelt (m : Nat) : zuschlagSatz m ≤ 15300 := by
  simp only [zuschlagSatz]
  omega

/-- Befund: Ab 36 Monaten späteren Antritts ist der Zuschlag immer 15,3 %. -/
theorem zuschlag_ab_36_monaten (m : Nat) (h : 36 ≤ m) : zuschlagSatz m = 15300 := by
  simp only [zuschlagSatz]
  omega

/-- Befund: Ein Jahr Vollzeit mit 3 000 Euro mal 14 (42 000 Euro) ergibt 747,60 Euro Gesamtgutschrift
    und, durch 14 geteilt, 53 Euro 40 Cent mehr Pension im Monat (vor Aufwertung und Abschlag). -/
theorem ein_jahr_vollzeit :
    teilgutschrift ASVG.Beitragsgrundlage.hbgTag2026 4200000 = 74760 ∧
    pensionMonat (teilgutschrift ASVG.Beitragsgrundlage.hbgTag2026 4200000) = 5340 := by
  decide

/-- Beispiele (Nicht-Leerheit): die Höchstgrenze 2026 mit 1 726,95 Euro Teilgutschrift; die Gesamtgutschrift
    über zwei Jahre, wenn das Vorjahreskonto mit der Aufwertungszahl 1,073 aufgewertet wird (747,60 Euro
    plus 747,60 mal 1,073, abgerundet: 1 549,77 Euro); der Zuschlag für 12 und 40 Monate; die Monate vor
    und nach dem Regelpensionsalter. -/
example :
    teilgutschrift ASVG.Beitragsgrundlage.hbgTag2026 100000000 = 172695 ∧
    gesamtgutschrift [{ bglSumme := 4200000, hbgTag := 23100 },
                      { bglSumme := 4200000, hbgTag := 23100, aufwertungFolgejahr := 1073 }] =
      74760 + 74760 * 1073 / 1000 ∧
    gesamtgutschrift [{ bglSumme := 4200000, hbgTag := 23100 },
                      { bglSumme := 4200000, hbgTag := 23100 }] = 2 * 74760 ∧
    mitZuschlag 12 100000 = 105100 ∧ mitZuschlag 40 100000 = 115300 ∧
    monateVorRegel .maennlich ⟨1965, 3⟩ (datum 2028 3) = 24 ∧
    monateNachRegel .maennlich ⟨1965, 3⟩ (datum 2031 3) = 12 ∧
    monateVorRegel .maennlich ⟨1965, 3⟩ (datum 2031 3) = 0 := by
  decide

end AustrianLawLean.APG.Pensionskonto
