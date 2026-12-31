import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreich: Wann der Einsatz der Arbeitskraft nicht verlangt werden darf (§ 12 Oö. SOHAG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Oö. Sozialhilfe-Ausführungsgesetz (Oö.
SOHAG, Gesetzesnummer `20001049`) § 12 (`LOO40026609`, in Kraft seit 1. Februar 2026, LGBl. Nr. 98/2025).
Frühere Fassungen: `LOO40020514` (1. 1. 2020 bis 31. 12. 2022) und `LOO40023700` (1. 1. 2023 bis
31. 1. 2026); die Ausnahmen des Abs 3 sowie die Abs 4 und 5 sind in diesen Fassungen im verglichenen
Umfang dieselben, geändert wurden Abs 1 und der neue Abs 2a.

Zitate:
* **§ 12 Abs 2 Oö. SOHAG:** „Bei der Beurteilung der Zumutbarkeit ist auf die persönliche und familiäre
  Situation der hilfesuchenden Person sowie auf die Eigenart und Ursache der sozialen Notlage Bedacht zu
  nehmen.“
* **§ 12 Abs 3 Oö. SOHAG** (Eingang): „Der Einsatz der eigenen Arbeitskraft darf insbesondere nicht
  verlangt werden von“
* **§ 12 Abs 3 Z 3 Oö. SOHAG:** „jenem Elternteil, der das im gemeinsamen Haushalt lebende,
  unterhaltsberechtigte Kind bis zur Vollendung des 3. Lebensjahrs überwiegend selbst pflegt oder erzieht,
  sofern auf Grund mangelnder Betreuungsmöglichkeit keine Beschäftigung aufgenommen werden kann,“
* **§ 12 Abs 4 Oö. SOHAG:** „Nicht von Abs. 3 Z 7 lit. a erfasst sind Personen, die bereits nach Abschluss
  der Pflichtschule eine weiterführende allgemeinbildende oder berufsbildende Ausbildung absolviert haben,
  sofern deren vorhandene Ausbildung am Arbeitsmarkt verwertbar ist.“
* **§ 12 Abs 5 Oö. SOHAG:** „Hilfebedürftige fallen nicht unter Abs. 3 Z 7, wenn ihr letztes
  Arbeitsverhältnis in den letzten sechs Monaten von ihnen oder im Einvernehmen gelöst wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Januar 2020 (§ 45 Abs 1). Für Tage davor gibt `ausnahme` `offen` zurück; für die
drei Fassungen ab 2020 sind die modellierten Ausnahmen gleich.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (`ris.py judikatur "SHG AusführungsG OÖ 2020 §12" --gericht Vwgh`): ein Treffer.
* **VwGH 10. 9. 2026, Ra 2025/10/0185** (`ECLI:AT:VWGH:2026:RA2025100185.L01`): Bei der Beurteilung der
  dauernden Bereitschaft zum Einsatz der Arbeitskraft bindet kein rechtskräftiger Bescheid nach dem AlVG
  die Sozialhilfebehörde. Das Modell nimmt die Bereitschaft daher nirgends aus einem AlVG-Bescheid.

## Befunde

* **Die Aufzählung ist nicht abschließend:** Trifft keine Ziffer zu,
  antwortet das Modell `offen`, nie `nein`: Die Ausnahmen gelten „insbesondere“, und Abs 2 verlangt eine
  Zumutbarkeitsprüfung.

**Annahmen:** (1) „Bis zur Vollendung des 3. Lebensjahrs“: bis zum Tag vor dem dritten Geburtstag sicher;
am dritten Geburtstag selbst `offen` (Lesart nach § 902 ABGB oder § 32 AVG nicht entschieden); Geburtstag am
29. Februar: der 28. Februar des dritten Jahres ist der Tag des dritten Geburtstags im Modell und daher
`offen`. (2) Das Regelpensionsalter nach dem ASVG ist eine Eingabe. (3) Die Geldleistung des Bundes
(Schlussteil der Z 7, „dieser Maßnahme“) ist für lit b Voraussetzung; ob auch für lit a, ist offen (**Lesart**:
ohne Geldleistung ist lit a `offen`).

## Nicht modelliert

* § 12 Abs 1 und 2a (Pflichten im Einzelnen) und die Zumutbarkeit nach Abs 2 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Abs 3 bis 5 Oö. SOHAG (Ausnahmen vom Einsatz der Arbeitskraft) | `kind_unter_drei_ausgenommen`, `regelpension_ausgenommen`

namespace AustrianLawLean.SOHAG.Arbeitskraft

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Der erste Tag, an dem das Gesetz gilt (§ 45 Abs 1). -/
def geltungsbeginn : Datum := ⟨2020, 1, 1⟩

/-- § 12 Abs 3 Z 3: ob das Kind am Tag `tag` das dritte Lebensjahr noch nicht vollendet hat. Am Tag des dritten
    Geburtstags offen (Annahme 1). @key p12/abs3/z3 -/
def kindUnterDrei (geburt tag : Datum) : Wertung :=
  if Datum.lt tag (Datum.plusJahre geburt 3) then .ja
  else if tag = Datum.plusJahre geburt 3 then .offen
  else .nein

/-- § 12 Abs 3 Z 3: Elternteil, der das Kind im gemeinsamen Haushalt überwiegend selbst pflegt oder erzieht, und
    wegen mangelnder Betreuungsmöglichkeit keine Beschäftigung aufnehmen kann. -/
def kinderbetreuung (geburtKind tag : Datum) (istElternteil imHaushaltUndUnterhaltsberechtigt ueberwiegendSelbst : Bool)
    (keineBetreuungsmoeglichkeit : Wertung := .offen) : Wertung :=
  und (ofBool (istElternteil && imHaushaltUndUnterhaltsberechtigt && ueberwiegendSelbst))
    (und (kindUnterDrei geburtKind tag) keineBetreuungsmoeglichkeit)

/-- § 12 Abs 3 Z 4 lit a: überwiegende Betreuung von nahen Angehörigen, Lebensgefährtin, Lebensgefährten,
    Lebenspartnerin oder Lebenspartner mit Pflegegeld mindestens der Stufe 3, wenn mangels zumutbarer
    alternativer Betreuungsmöglichkeiten keine Beschäftigung aufgenommen werden kann.
    @key p12/abs3/z4/lita -/
def pflege (angehoerig ueberwiegend : Bool) (pflegegeldstufe : Nat)
    (keineAlternative : Wertung := .offen) : Wertung :=
  und (ofBool (angehoerig && ueberwiegend && decide (3 ≤ pflegegeldstufe))) keineAlternative

/-- § 12 Abs 3 Z 7 mit Abs 4 und 5: Ausbildung zum Pflichtschulabschluss oder zum ersten Lehrabschluss (lit a)
    oder mindestens dreimonatige Maßnahme (lit b), jeweils im Einvernehmen mit dem Träger und mit einer
    regelmäßigen Geldleistung des Bundes; nicht bei Lösung des letzten Arbeitsverhältnisses in den letzten sechs
    Monaten durch die Person oder einvernehmlich (Abs 5). -/
structure Qualifizierung where
  /-- Unter Z 5 (Schülerin oder Schüler mit vor dem 18. Geburtstag begonnener Ausbildung). -/
  faelltUnterZ5 : Bool
  einvernehmen : Bool
  /-- lit a: zielstrebige Ausbildung zum Pflichtschulabschluss oder zum erstmaligen Lehrabschluss. -/
  ausbildungZielstrebig : Wertung
  /-- Abs 4: bereits eine weiterführende Ausbildung nach der Pflichtschule absolviert. -/
  weiterfuehrendeAusbildung : Bool
  /-- Abs 4: und diese ist am Arbeitsmarkt verwertbar. -/
  verwertbar : Wertung
  /-- lit b: Dauer der Maßnahme in Monaten. -/
  massnahmeMonate : Nat
  erleichtertEingliederung : Wertung
  bundesleistung : Bool
  /-- Abs 5: letztes Arbeitsverhältnis in den letzten sechs Monaten selbst oder einvernehmlich gelöst. -/
  selbstGeloest : Bool

/-- § 12 Abs 3 Z 7 lit a mit Abs 4: Die Ausbildung zählt nicht, wenn eine verwertbare weiterführende Ausbildung
    schon vorhanden ist. @key p12/abs4 -/
def qualifizierungLitA (q : Qualifizierung) : Wertung :=
  und q.ausbildungZielstrebig
    (nicht (und (ofBool q.weiterfuehrendeAusbildung) q.verwertbar))

/-- § 12 Abs 3 Z 7 lit b: berufsbegleitende oder sonstige beschäftigungsfördernde Maßnahme von mindestens drei
    Monaten, die die Eingliederung maßgeblich erleichtert. -/
def qualifizierungLitB (q : Qualifizierung) : Wertung :=
  und (ofBool (decide (3 ≤ q.massnahmeMonate))) q.erleichtertEingliederung

/-- § 12 Abs 3 Z 7 mit Abs 5. @key p12/abs3/z7 @key p12/abs5 -/
def qualifizierung (q : Qualifizierung) : Wertung :=
  und (ofBool (!q.faelltUnterZ5 && q.einvernehmen && !q.selbstGeloest))
    (oder (und (qualifizierungLitA q) (if q.bundesleistung then .ja else .offen))
      (und (qualifizierungLitB q) (ofBool q.bundesleistung)))

/-- Die festgestellten Umstände zu den Ziffern des § 12 Abs 3. Z 3, Z 4 lit a und Z 7 werden mit `kinderbetreuung`,
    `pflege` und `qualifizierung` vorher ausgewertet; ohne Kind, Pflegefall oder Maßnahme ist ihr Wert `nein`. -/
structure Umstaende where
  arbeitsunfaehig : Wertung
  regelpensionsalter : Bool
  kinderbetreuung : Wertung
  pflege : Wertung
  /-- Z 4 lit b: Sterbebegleitung oder Begleitung schwersterkrankter Kinder. -/
  sterbebegleitung : Bool
  /-- Z 5: Schülerin oder Schüler, Ausbildung vor dem 18. Geburtstag begonnen und zielstrebig verfolgt. -/
  schule : Wertung
  /-- Z 6: freiwilliges Integrationsjahr im Einvernehmen mit dem regionalen Träger. -/
  integrationsjahr : Bool
  qualifizierung : Wertung

/-- § 12 Abs 3: ob eine der genannten Ziffern zutrifft. @key p12/abs3
    @nicht-modelliert p12/abs1: Pflichten im Einzelnen (AMS, Arbeitssuche, Sprache, Begleitung), Verhaltenspflichten ohne Rechenfolge.
    @nicht-modelliert p12/abs2: Zumutbarkeit im Einzelfall, eine Abwägung ohne Maßstab; `ausnahme` bleibt deshalb `offen`.
    @nicht-modelliert p12/abs2a: stellt klar, dass die Pflichten auch bei nicht bedarfsdeckender Beschäftigung bestehen. -/
def tatbestand (u : Umstaende) : Wertung :=
  oder u.arbeitsunfaehig (oder (ofBool u.regelpensionsalter) (oder u.kinderbetreuung (oder u.pflege
    (oder (ofBool u.sterbebegleitung) (oder u.schule (oder (ofBool u.integrationsjahr) u.qualifizierung))))))

/-- § 12 Abs 3 am Tag `tag`: `ja` heißt, der Einsatz der Arbeitskraft darf nicht verlangt werden. Trifft keine
    Ziffer sicher zu, ist das Ergebnis `offen`, nie `nein` („insbesondere“, Abs 2). Vor 2020 `offen`. -/
def ausnahme (u : Umstaende) (tag : Datum) : Wertung :=
  if Datum.lt tag geltungsbeginn then .offen
  else if tatbestand u = .ja then .ja else .offen

/-- **Ausgewiesen (entfaltet nur die Definition):** Die Antwort ist nie ein sicheres Nein. -/
theorem ohne_tatbestand_nie_nein_sicher (u : Umstaende) (tag : Datum) : ausnahme u tag ≠ .nein := by
  unfold ausnahme
  repeat' split
  all_goals simp

/-- **Satz:** Wer das Regelpensionsalter erreicht hat, von dem darf der Einsatz der Arbeitskraft ab 2020 nicht
    verlangt werden, gleich was sonst gilt. -/
theorem regelpension_ausgenommen (u : Umstaende) (tag : Datum) (ht : Datum.lt tag geltungsbeginn = false)
    (h : u.regelpensionsalter = true) : ausnahme u tag = .ja := by
  have : tatbestand u = .ja := by
    unfold tatbestand
    rw [h]
    cases u.arbeitsunfaehig <;> simp [ofBool, oder]
  simp [ausnahme, ht, this]

/-- **Satz:** Bis zum Tag vor dem dritten Geburtstag gilt die Ausnahme für den betreuenden Elternteil, wenn die
    übrigen Voraussetzungen feststehen. -/
theorem kind_unter_drei_ausgenommen (geburt tag : Datum) (h : Datum.lt tag (Datum.plusJahre geburt 3) = true) :
    kinderbetreuung geburt tag true true true .ja = .ja := by
  simp [kinderbetreuung, kindUnterDrei, h, ofBool, und]

/-- **Satz:** Pflegegeld der Stufe 2 reicht nicht, was immer sonst gilt. -/
theorem pflege_unter_stufe_drei (a u : Bool) (s : Nat) (k : Wertung) (h : s < 3) : pflege a u s k = .nein := by
  have : decide (3 ≤ s) = false := by simp; omega
  simp [pflege, this, ofBool, und]

/-- **Satz:** Wer das letzte Arbeitsverhältnis in den letzten sechs Monaten selbst gelöst hat, fällt nicht unter
    Z 7. -/
theorem selbst_geloest_keine_qualifizierung (q : Qualifizierung) (h : q.selbstGeloest = true) :
    qualifizierung q = .nein := by
  simp [qualifizierung, h, ofBool, und]

/-- Beispiel: Kind geboren am 15. März 2023: am 14. März 2026 unter drei, am 15. März 2026 offen, danach nicht. -/
example : kindUnterDrei ⟨2023, 3, 15⟩ ⟨2026, 3, 14⟩ = .ja ∧ kindUnterDrei ⟨2023, 3, 15⟩ ⟨2026, 3, 15⟩ = .offen ∧
    kindUnterDrei ⟨2023, 3, 15⟩ ⟨2026, 3, 16⟩ = .nein := by decide +kernel

/-- Beispiel: Kind am 29. Februar 2024 geboren; am 27. Februar 2027 unter drei, am 28. Februar 2027 offen. -/
example : kindUnterDrei ⟨2024, 2, 29⟩ ⟨2027, 2, 27⟩ = .ja ∧ kindUnterDrei ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = .offen ∧
    kinderbetreuung ⟨2024, 2, 29⟩ ⟨2027, 2, 27⟩ true true true .ja = .ja ∧
    kinderbetreuung ⟨2024, 2, 29⟩ ⟨2027, 2, 27⟩ false true true .ja = .nein := by decide +kernel

/-- Muster: keine Ziffer trifft zu. -/
def musterKeine : Umstaende :=
  { arbeitsunfaehig := .nein, regelpensionsalter := false, kinderbetreuung := .nein, pflege := .nein,
    sterbebegleitung := false, schule := .nein, integrationsjahr := false, qualifizierung := .nein }

/-- Beispiele: Pflege der Stufe 3 ohne Alternative; Regelpensionsalter; keine Ziffer; vor 2020. -/
example : pflege true true 3 .ja = .ja ∧ pflege true true 2 .ja = .nein ∧ pflege true true 3 .nein = .nein ∧
    ausnahme { musterKeine with regelpensionsalter := true } ⟨2020, 1, 1⟩ = .ja ∧
    ausnahme { musterKeine with regelpensionsalter := true } ⟨2019, 12, 31⟩ = .offen ∧
    ausnahme musterKeine ⟨2026, 6, 1⟩ = .offen ∧
    ausnahme { musterKeine with sterbebegleitung := true } ⟨2026, 6, 1⟩ = .ja := by decide +kernel

/-- Muster einer Lehre ohne frühere Ausbildung mit Bundesleistung. -/
def musterLehre : Qualifizierung :=
  { faelltUnterZ5 := false, einvernehmen := true, ausbildungZielstrebig := .ja, weiterfuehrendeAusbildung := false,
    verwertbar := .offen, massnahmeMonate := 0, erleichtertEingliederung := .nein, bundesleistung := true,
    selbstGeloest := false }

/-- Beispiele zu Z 7: Lehre zählt; mit verwertbarer früherer Ausbildung nicht; nach Selbstkündigung nicht; eine
    Maßnahme von zwei Monaten nicht, von drei Monaten ja. -/
example : qualifizierung musterLehre = .ja ∧
    qualifizierung { musterLehre with weiterfuehrendeAusbildung := true, verwertbar := .ja } = .nein ∧
    qualifizierung { musterLehre with weiterfuehrendeAusbildung := true } = .offen ∧
    qualifizierung { musterLehre with selbstGeloest := true } = .nein ∧
    qualifizierung { musterLehre with bundesleistung := false } = .offen ∧
    qualifizierungLitB { musterLehre with massnahmeMonate := 2, erleichtertEingliederung := .ja } = .nein ∧
    qualifizierungLitB { musterLehre with massnahmeMonate := 3, erleichtertEingliederung := .ja } = .ja := by decide

end AustrianLawLean.SOHAG.Arbeitskraft
