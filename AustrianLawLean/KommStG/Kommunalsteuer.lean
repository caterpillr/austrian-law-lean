import AustrianLawLean.GmbHG.GesellschafterGeschaeftsfuehrer

/-!
# Kommunalsteuer (§§ 1, 2, 5, 6, 9, 11 KommStG 1993)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027. KommStG 1993 § 1 (`NOR12052697`), § 2
(`NOR40105890`), § 5 (`NOR40259170`), § 6 (`NOR40062126`), § 9 (`NOR40282828`, BGBl. I Nr. 140/2026; nach
§ 16 Abs 22, `NOR40282829`, seit 1. Jänner 2027), § 11
(`NOR40178486`). Lohnzahlungsmonate bis Dezember 2026 rechnet das Modell mit der Vorfassung des § 9 (`NOR40025065`,
mit Freibetrag).

Zitate:
* **§ 1 KommStG:** „Der Kommunalsteuer unterliegen die Arbeitslöhne, die jeweils in einem Kalendermonat
  an die Dienstnehmer einer im Inland (Bundesgebiet) gelegenen Betriebsstätte des Unternehmens gewährt
  worden sind.“
* **§ 2 lit a KommStG:** „Dienstnehmer sind: a) Personen, die in einem Dienstverhältnis im Sinne des
  § 47 Abs. 2 des Einkommensteuergesetzes 1988 stehen, freie Dienstnehmer im Sinne des § 4 Abs. 4 ASVG,
  sowie an Kapitalgesellschaften beteiligte Personen im Sinne des § 22 Z 2 des
  Einkommensteuergesetzes 1988.“
* **§ 5 Abs 1 KommStG (Auszug):** „Bemessungsgrundlage ist die Summe der Arbeitslöhne, die an die
  Dienstnehmer der in der Gemeinde gelegenen Betriebsstätte gewährt worden sind, gleichgültig, ob die
  Arbeitslöhne beim Empfänger der Einkommensteuer (Lohnsteuer) unterliegen. Arbeitslöhne sind a) im
  Falle des § 2 lit. a Bezüge gemäß § 25 Abs. 1 Z 1 lit. a und b des Einkommensteuergesetzes 1988 sowie
  Gehälter und sonstige Vergütungen jeder Art im Sinne des § 22 Z 2 des Einkommensteuergesetzes 1988
  und an freie Dienstnehmer im Sinne des § 4 Abs. 4 ASVG,“
* **§ 6 Satz 1 KommStG:** „Steuerschuldner ist der Unternehmer, in dessen Unternehmen die Dienstnehmer
  beschäftigt werden.“
* **§ 9 KommStG:** „Die Steuer beträgt 3% der Bemessungsgrundlage.“
* **§ 9 Satz 2 KommStG in der Vorfassung bis 31. Dezember 2026** (`NOR40025065`): „Übersteigt bei einem Unternehmen die
  Bemessungsgrundlage im Kalendermonat nicht 1 460 Euro, wird von ihr 1 095 Euro abgezogen.“
* **§ 11 Abs 1 Satz 1 und Abs 2 Satz 1 KommStG:** „Die Steuerschuld entsteht mit Ablauf des
  Kalendermonates, in dem Lohnzahlungen gewährt, Gestellungsentgelte gezahlt (§ 2 lit. b) oder
  Aktivbezüge ersetzt (§ 2 lit. c) worden sind.“ „Die Kommunalsteuer ist vom Unternehmer für jeden
  Kalendermonat selbst zu berechnen und bis zum 15. des darauffolgenden Monates (Fälligkeitstag) an die
  Gemeinde zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "KommStG 1993 §9" --gericht Vwgh` (3 Treffer).
* VwGH 26.2.2004, 2000/15/0015, ECLI:AT:VWGH:2004:2000150015.X04: »Bei § 9 KommStG idF BGBl. Nr.
  819/1993 handelt es sich um eine auf einfache Handhabung Bedacht nehmende typisierende Regelung für
  Unternehmen geringen Umfanges, die im Rahmen einer Objektsteuer, die an den Begriff der
  Betriebsstätte anknüpft und der Abgeltung von Gemeindelasten dient, sachlich gerechtfertigt ist«. Der
  Rechtssatz bezieht sich auf die Fassung BGBl. 819/1993 (damals war der Freibetrag auf Unternehmen mit
  einer Betriebsstätte beschränkt, so der Rechtssatz X03); der heutige Wortlaut von § 9 spricht nur
  von „einem Unternehmen“. Im Modell wird die Betriebsstättenzahl nicht geprüft.

## Befunde

* **Kommunalsteuer auf den Gehaltsbezug einer Gesellschafter-Geschäftsführerin
  (`wesentlich_beteiligte_ist_dienstnehmerin`):** Eine an der GmbH wesentlich (über 25 %) beteiligte
  Geschäftsführerin ist nach § 2 lit a eine an Kapitalgesellschaften beteiligte Person im Sinne des
  § 22 Z 2 EStG und damit Dienstnehmerin im Sinne des KommStG, auch wenn sie Einkünfte aus sonstiger
  selbständiger Arbeit bezieht und GSVG-versichert ist. Ihr Bezug gehört zur Bemessungsgrundlage
  (`bezug_gesellschafterin_in_bemessung`). Voraussetzung ist, dass ihre Beschäftigung
  sonst alle Merkmale eines Dienstverhältnisses erfüllt (§ 22 Z 2 EStG; im Modell vorausgesetzt). Das schließt eine offene Frage in
  `GmbHG.GesellschafterGeschaeftsfuehrer` (dort „Nicht modelliert“).
* **Bis 2026 war der Freibetrag eine Freigrenze mit Sprung (`sprung_bei_1460`):** Bei 1 460 Euro Lohn im Monat
  betrug die Steuer 10,95 Euro, bei 1 460,01 Euro 43,80 Euro, und bis 1 095 Euro war sie null
  (`bis_1095_steuerfrei`). Die Steuer wächst mit der Bemessungsgrundlage (`steuer_monoton`) und ist nie höher als
  3 % (`steuer_hoechstens_3_prozent`). Ab 2027 sind es immer 3 % (`ab_2027_ohne_freibetrag`): Bei 1 095 Euro
  Löhnen sind 2027 32,85 Euro fällig, die 2026 nicht zu zahlen waren.
* **Beispiel (`beispiel_4000`):** Bei 4 000 Euro Monatsbezug sind es 120 Euro Kommunalsteuer.

**Annahmen:** Die Bemessungsgrundlage (Summe der Arbeitslöhne eines Kalendermonats einer Gemeinde,
nach den Ausnahmen des § 5 Abs 2) ist die Eingabe. Beträge in Cent, die Steuer wird auf volle Cent
abgerundet. Alle Dienstnehmer eines Unternehmens in der Gemeinde zusammen (die Freigrenze bis 2026 gilt je
Unternehmen und Kalendermonat). Das Jahr `jahr` ist das Kalenderjahr des Kalendermonats.

## Nicht modelliert

* Betriebsstätte (§ 4) und Gemeinde (§ 7, mehrgemeindliche Betriebsstätte, Zerlegung nach § 10),
  Arbeitskräfteüberlassung (§ 2 lit b, § 4 Abs 3), die Ausnahmen der Bemessungsgrundlage (§ 5 Abs 2:
  Pensionen, begünstigte Behinderte, Mutterschaftsleistungen u. a.), der Zusammenhang mit der
  unternehmerischen Tätigkeit (§ 5 Abs 3), Befreiungen (§ 8, etwa gemeinnützige Körperschaften),
  Fälligkeit und Selbstberechnung im Einzelnen (§ 11 Abs 2 bis 4), der Dienstgeberbeitrag zum FLAF
  (`FLAG.Dienstgeberbeitrag`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 5, 6, 9, 11 KommStG 1993 | `wesentlich_beteiligte_ist_dienstnehmerin`, `steuer_monoton`, `ab_2027_ohne_freibetrag`, `sprung_bei_1460`

namespace AustrianLawLean.KommStG.Kommunalsteuer

open GmbHG.GesellschafterGeschaeftsfuehrer

/-- Wer im Unternehmen tätig ist: für § 2 lit a. -/
inductive Person where
  /-- Dienstverhältnis im Sinne des § 47 Abs 2 EStG (Arbeitnehmer, auch nicht wesentlich beteiligte
      Gesellschafter-Geschäftsführer, § 25 Abs 1 Z 1 lit b EStG). -/
  | dienstverhaeltnis
  /-- Freier Dienstnehmer im Sinne des § 4 Abs 4 ASVG. -/
  | freierDienstnehmer
  /-- Eine an einer Kapitalgesellschaft beteiligte Person, die für die Gesellschaft tätig ist und
      deren Beschäftigung sonst alle Merkmale eines Dienstverhältnisses erfüllt (so verlangt es
      § 22 Z 2 EStG; das Beschäftigungsmerkmal wird hier vorausgesetzt, nicht geprüft). Der Anteil
      am Stammkapital in Hundertstelprozent (10 000 sind 100 %). -/
  | beteiligt (anteil : Nat)
  /-- Selbständiger Werkunternehmer (kein Dienstnehmer). -/
  | werkunternehmer
  deriving DecidableEq, Repr

/-- § 2 lit a: Ist die Person Dienstnehmerin im Sinne des Kommunalsteuergesetzes? Beteiligte Personen
    nur, wenn sie im Sinne des § 22 Z 2 EStG beteiligt, also wesentlich beteiligt sind (mehr als
    25 %, `wesentlichBeteiligt`). Nicht wesentlich Beteiligte stehen im Dienstverhältnis
    (`.dienstverhaeltnis`) und sind dadurch Dienstnehmer. -/
def istDienstnehmer : Person → Bool
  | .dienstverhaeltnis => true
  | .freierDienstnehmer => true
  | .beteiligt anteil => wesentlichBeteiligt anteil
  | .werkunternehmer => false

/-- § 5 Abs 1: Zur Bemessungsgrundlage gehören die Arbeitslöhne der Dienstnehmer; ein Betrag in Cent. -/
def bemessung (p : Person) (lohn : Nat) : Nat := if istDienstnehmer p then lohn else 0

/-- § 9: Die Steuer in Cent für eine Bemessungsgrundlage `b` (Cent) eines Kalendermonats des Jahres `jahr`:
    3 %. Bis 2026 (Vorfassung, Satz 2) werden 1 095 Euro abgezogen, wenn `b` höchstens 1 460 Euro ist. -/
def steuer (jahr b : Nat) : Nat :=
  if jahr < 2027 then (if b ≤ 146000 then (b - 109500) * 3 / 100 else b * 3 / 100) else b * 3 / 100

/-! ## Sätze -/

/-- Eine wesentlich beteiligte Geschäftsführerin (über 25 %) ist Dienstnehmerin im Sinne des
    KommStG, sofern ihre Beschäftigung die übrigen Merkmale eines Dienstverhältnisses erfüllt (§ 22
    Z 2 EStG; im Modell vorausgesetzt, siehe `Person.beteiligt`). -/
theorem wesentlich_beteiligte_ist_dienstnehmerin (anteil : Nat) (h : 2500 < anteil) :
    istDienstnehmer (.beteiligt anteil) = true := by
  simp [istDienstnehmer, wesentlichBeteiligt, h]

/-- Bei 25 % und weniger Beteiligung ist die beteiligte Person als solche keine Dienstnehmerin nach
    der dritten Alternative des § 2 lit a (§ 22 Z 2 EStG); sie kann es über ein Dienstverhältnis
    (erste Alternative) sein. -/
theorem bis_25_prozent_nicht_beteiligt_im_sinne_22 (anteil : Nat) (h : anteil ≤ 2500) :
    istDienstnehmer (.beteiligt anteil) = false := by
  simp [istDienstnehmer, wesentlichBeteiligt]; omega

/-- Der Bezug der wesentlich beteiligten Gesellschafterin gehört voll zur Bemessungsgrundlage. -/
theorem bezug_gesellschafterin_in_bemessung (anteil lohn : Nat) (h : 2500 < anteil) :
    bemessung (.beteiligt anteil) lohn = lohn := by
  simp [bemessung, wesentlich_beteiligte_ist_dienstnehmerin anteil h]

/-- Bis 2026: Bis 1 095 Euro Bemessungsgrundlage ist die Steuer null. -/
theorem bis_1095_steuerfrei (jahr b : Nat) (hj : jahr < 2027) (h : b ≤ 109500) : steuer jahr b = 0 := by
  have h1 : b ≤ 146000 := by omega
  have h2 : b - 109500 = 0 := by omega
  simp [steuer, hj, h1, h2]

/-- Ab 2027 sind es 3 % der Bemessungsgrundlage, ohne Abzug. -/
theorem ab_2027_ohne_freibetrag (jahr b : Nat) (h : 2027 ≤ jahr) : steuer jahr b = b * 3 / 100 := by
  simp [steuer, show ¬ jahr < 2027 by omega]

/-- Die Steuer ist nie höher als 3 % der Bemessungsgrundlage. -/
theorem steuer_hoechstens_3_prozent (jahr b : Nat) : steuer jahr b ≤ b * 3 / 100 := by
  unfold steuer
  split
  · split
    · exact Nat.div_le_div_right (Nat.mul_le_mul_right 3 (Nat.sub_le b 109500))
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Mehr Bemessungsgrundlage, nie weniger Steuer: auch trotz des Sprungs bis 2026 an der Grenze von 1 460 Euro. -/
theorem steuer_monoton (jahr : Nat) {a b : Nat} (h : a ≤ b) : steuer jahr a ≤ steuer jahr b := by
  unfold steuer
  split
  · split <;> split <;> omega
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right 3 h)

/-- Der Sprung bis 2026: Bei 1 460,00 Euro sind es 10,95 Euro, bei 1 460,01 Euro schon 43,80 Euro; 2027 sind es bei
    beiden Beträgen 43,80 Euro. -/
theorem sprung_bei_1460 : steuer 2026 146000 = 1095 ∧ steuer 2026 146001 = 4380 ∧ steuer 2027 146000 = 4380 ∧
    steuer 2027 146001 = 4380 := by decide

/-- Jahreswechsel bei 1 095 Euro: 2026 nichts, 2027 32,85 Euro. -/
theorem jahreswechsel_2027 : steuer 2026 109500 = 0 ∧ steuer 2027 109500 = 3285 := by decide

/-- 4 000 Euro Monatsbezug: 120 Euro Kommunalsteuer. -/
theorem beispiel_4000 : steuer 2026 400000 = 12000 ∧ steuer 2027 400000 = 12000 := by decide

/-- Die Gesellschafterin mit 50 % und 4 000 Euro Gehalt: 120 Euro; ein Werkunternehmer: nichts;
    eine Gesellschafterin mit 20 %, die nicht im Dienstverhältnis steht: nichts. -/
example : steuer 2027 (bemessung (.beteiligt 5000) 400000) = 12000 ∧
    steuer 2027 (bemessung .werkunternehmer 400000) = 0 ∧
    bemessung (.beteiligt 2000) 400000 = 0 ∧ bemessung .dienstverhaeltnis 400000 = 400000 := by decide

example : istDienstnehmer .freierDienstnehmer = true ∧ istDienstnehmer (.beteiligt 2500) = false ∧
    istDienstnehmer (.beteiligt 2501) = true := by decide

end AustrianLawLean.KommStG.Kommunalsteuer
