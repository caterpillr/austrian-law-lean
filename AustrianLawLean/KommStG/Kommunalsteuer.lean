import AustrianLawLean.GmbHG.GesellschafterGeschaeftsfuehrer

/-!
# Kommunalsteuer (§§ 1, 2, 5, 6, 9, 11 KommStG 1993)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. KommStG 1993 § 1 (`NOR12052697`), § 2
(`NOR40105890`), § 5 (`NOR40259170`), § 6 (`NOR40062126`), § 9 (`NOR40025065`), § 11 (`NOR40178486`).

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
* **§ 9 KommStG:** „Die Steuer beträgt 3% der Bemessungsgrundlage. Übersteigt bei einem Unternehmen die
  Bemessungsgrundlage im Kalendermonat nicht 1 460 Euro, wird von ihr 1 095 Euro abgezogen.“
* **§ 11 Abs 1 Satz 1 und Abs 2 Satz 1 KommStG:** „Die Steuerschuld entsteht mit Ablauf des
  Kalendermonates, in dem Lohnzahlungen gewährt, Gestellungsentgelte gezahlt (§ 2 lit. b) oder
  Aktivbezüge ersetzt (§ 2 lit. c) worden sind.“ „Die Kommunalsteuer ist vom Unternehmer für jeden
  Kalendermonat selbst zu berechnen und bis zum 15. des darauffolgenden Monates (Fälligkeitstag) an die
  Gemeinde zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "KommStG 1993 §9" --gericht Vwgh` (3 Treffer).
* VwGH 26.2.2004, 2000/15/0015, ECLI:AT:VWGH:2004:2000150015.X04: „Bei § 9 KommStG idF BGBl. Nr.
  819/1993 handelt es sich um eine auf einfache Handhabung Bedacht nehmende typisierende Regelung für
  Unternehmen geringen Umfanges, die im Rahmen einer Objektsteuer, die an den Begriff der
  Betriebsstätte anknüpft und der Abgeltung von Gemeindelasten dient, sachlich gerechtfertigt ist“. Der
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
* **Der Freibetrag ist eine Freigrenze mit Sprung (`sprung_bei_1460`):** Bei 1 460 Euro Lohn im Monat
  beträgt die Steuer 10,95 Euro, bei 1 460,01 Euro 43,80 Euro. Die Steuer wächst trotzdem mit der
  Bemessungsgrundlage (`steuer_monoton`), sie ist nie höher als 3 % (`steuer_hoechstens_3_prozent`),
  und bis 1 095 Euro ist sie null (`bis_1095_steuerfrei`).
* **Beispiel (`beispiel_4000`):** Bei 4 000 Euro Monatsbezug sind es 120 Euro Kommunalsteuer.

**Annahmen:** Die Bemessungsgrundlage (Summe der Arbeitslöhne eines Kalendermonats einer Gemeinde,
nach den Ausnahmen des § 5 Abs 2) ist die Eingabe. Beträge in Cent, die Steuer wird auf volle Cent
abgerundet. Alle Dienstnehmer eines Unternehmens in der Gemeinde zusammen (die Freigrenze gilt je
Unternehmen und Kalendermonat).

## Nicht modelliert

* Betriebsstätte (§ 4) und Gemeinde (§ 7, mehrgemeindliche Betriebsstätte, Zerlegung nach § 10),
  Arbeitskräfteüberlassung (§ 2 lit b, § 4 Abs 3), die Ausnahmen der Bemessungsgrundlage (§ 5 Abs 2:
  Pensionen, begünstigte Behinderte, Mutterschaftsleistungen u. a.), der Zusammenhang mit der
  unternehmerischen Tätigkeit (§ 5 Abs 3), Befreiungen (§ 8, etwa gemeinnützige Körperschaften),
  Fälligkeit und Selbstberechnung im Einzelnen (§ 11 Abs 2 bis 4), der Dienstgeberbeitrag zum FLAF
  (`FLAG.Dienstgeberbeitrag`).

Keine Rechtsauskunft. Siehe README.
-/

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

/-- § 9 Satz 1 und 2: Die Steuer in Cent für eine Bemessungsgrundlage `b` (Cent) eines
    Kalendermonats: 3 %; liegt `b` bei höchstens 1 460 Euro, werden 1 095 Euro abgezogen. -/
def steuer (b : Nat) : Nat :=
  if b ≤ 146000 then (b - 109500) * 3 / 100 else b * 3 / 100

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

/-- Bis 1 095 Euro Bemessungsgrundlage ist die Steuer null. -/
theorem bis_1095_steuerfrei (b : Nat) (h : b ≤ 109500) : steuer b = 0 := by
  have h1 : b ≤ 146000 := by omega
  have h2 : b - 109500 = 0 := by omega
  simp [steuer, h1, h2]

/-- Die Steuer ist nie höher als 3 % der Bemessungsgrundlage. -/
theorem steuer_hoechstens_3_prozent (b : Nat) : steuer b ≤ b * 3 / 100 := by
  unfold steuer
  split
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right 3 (Nat.sub_le b 109500))
  · exact Nat.le_refl _

/-- Mehr Bemessungsgrundlage, nie weniger Steuer: Trotz des Sprungs an der Grenze von 1 460 Euro. -/
theorem steuer_monoton {a b : Nat} (h : a ≤ b) : steuer a ≤ steuer b := by
  unfold steuer
  split <;> split <;> omega

/-- Der Sprung: Bei 1 460,00 Euro sind es 10,95 Euro, bei 1 460,01 Euro schon 43,80 Euro. -/
theorem sprung_bei_1460 : steuer 146000 = 1095 ∧ steuer 146001 = 4380 := by decide

/-- 4 000 Euro Monatsbezug: 120 Euro Kommunalsteuer. -/
theorem beispiel_4000 : steuer 400000 = 12000 := by decide

/-- Die Gesellschafterin mit 50 % und 4 000 Euro Gehalt: 120 Euro; ein Werkunternehmer: nichts;
    eine Gesellschafterin mit 20 %, die nicht im Dienstverhältnis steht: nichts. -/
example : steuer (bemessung (.beteiligt 5000) 400000) = 12000 ∧
    steuer (bemessung .werkunternehmer 400000) = 0 ∧
    bemessung (.beteiligt 2000) 400000 = 0 ∧ bemessung .dienstverhaeltnis 400000 = 400000 := by decide

example : istDienstnehmer .freierDienstnehmer = true ∧ istDienstnehmer (.beteiligt 2500) = false ∧
    istDienstnehmer (.beteiligt 2501) = true := by decide

end AustrianLawLean.KommStG.Kommunalsteuer
