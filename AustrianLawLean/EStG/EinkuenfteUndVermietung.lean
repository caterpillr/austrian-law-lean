import AustrianLawLean.EStG.Einkunftsarten
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-! # Einkünfte, Bewirtung und Vermietung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, GrundanteilV § 2 (NOR40180728).

§ 2 Abs 1 (Auszug): „In Gemeinden mit weniger als 100 000 Einwohnern sind als Anteil des Grund und Bodens 20% auszuscheiden, wenn der durchschnittliche Quadratmeterpreis für als Bauland gewidmete und voll aufgeschlossene unbebaute Grundstücke (baureifes Land) weniger als 400 Euro beträgt.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* EStG 1988 § 19 (NOR40246107)
* EStG 1988 § 20 (NOR40248368)
* EStG 1988 § 124b (NOR40280839)
* EStG 1988 § 16 (NOR40274823)
* LVO § 1 (NOR40261129)
* LVO § 2 (NOR40261130)
* LVO § 8 (NOR40261133)
* GrundanteilV § 1 (NOR40180727)
* GrundanteilV § 3 (NOR40180729)

## Rechtsprechung

ErläutRV 1534 BlgNR XXVII. GP zum AbgÄG 2022 betreffen Teilstrich 1 und 2. Die Materialien ersetzen keine Entscheidung zu Teilstrich 3 und 4. Die Besteuerung der Förderung erst 2021 im Test ist eine abweichende Tatsachenannahme.

## Stellen außerhalb der Kernregel

@nicht-modelliert 20009521/p2/abs2/satz1: Einwohnerzahl, Preis und Zahl der Einheiten müssen vorab festgestellt sein.
@nicht-modelliert 20009521/p2/abs3: Einwohnerzahl, Preis und Zahl der Einheiten müssen vorab festgestellt sein.
@nicht-modelliert 20009521/p2/abs4: Einwohnerzahl, Preis und Zahl der Einheiten müssen vorab festgestellt sein.

## Befunde

* **Modellabweichung** (`pauschale`) — GrundanteilV §§ 1–3. Ist die Pauschale anwendbar, können 20 oder 30 Prozent an die Stelle des Grundwerts von 40 Prozent treten. Eine fehlende Tatsachenfeststellung zur Offenkundigkeit bleibt offen.
* **Modellgrenze** (`horizont`) — LVO § 2 Abs. 3 und § 8 Abs. 4. Die Zeiträume gelten nur für die hier erfasste Gebäudeüberlassung. Kleine Vermietung nach § 2 Abs. 4 gesondert prüfen.
* **Modellgrenze** (`abzug`) — EStG § 20 Abs. 1 Z 3. Die Modellgrenze Ende 2026 sagt nichts über einen Wegfall der Regel ab 2027 aus.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wortlautfrage** (`rueckzahlungJahr`) — EStG § 19 Abs. 2 und § 124b Z 399 Satz 3. Gilt die Alternative auch für Teilstrich 3 und 4? Bei Förderung mit Anspruch 2020, Besteuerung 2021 und Rückzahlung 2023 bleibt die Alternative offen. Regeljahr ist im Modell 2023.

## Nicht modelliert

* Kleine Vermietung, Bewirtungsvorsteuer und die verfahrensrechtliche Umsetzung einer abweichenden Zuordnung.
-/
-- Modultabelle: Einkünfte, Bewirtung und Vermietung | `abzug`, `grundfall`, `rueckzahlungJahr`

/- EStG 1988, § 20 Abs. 1 Z 3 Satz 3 und § 124b Z 354, RIS 10004570.
   Bewirtung von Geschäftsfreunden 2020–2026. Keine Pauschalierung,
   keine Aussage über Umsatzsteuer, Mitarbeiteressen oder andere Werbung. -/
namespace AustrianLawLean.EStG.Bewirtung
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

structure Viertelcent where
  anzahl : Nat
  deriving DecidableEq, Repr

/-- Tatsachen beziehen sich auf die erbrachten Nachweise. Das Datum
    bezeichnet das Anfallen der Aufwendungen oder Ausgaben.

    Modellgrenze — EStG § 20 Abs. 1 Z 3. Die Modellgrenze Ende 2026 sagt nichts über einen Wegfall
    der Regel ab 2027 aus. -/
def abzug (tag : Datum) (kostenCent : Nat) (werbung weitausUeberwiegendBetrieblichOderBeruflich : Wertung) :
    Option Viertelcent :=
  if !tag.gueltig || tag.jahr < 2020 || tag.jahr > 2026 then none
  else match werbung.und weitausUeberwiegendBetrieblichOderBeruflich with
    | .nein => some ⟨0⟩
    | .offen => none
    | .ja => some ⟨kostenCent * (if tag.jahr = 2020 ∧ 7 ≤ tag.monat then 3 else 2)⟩

theorem grundfall (d : Datum) (k : Nat) (hg : d.gueltig = true)
    (h : 2021 ≤ d.jahr) (h2 : d.jahr ≤ 2026) :
    abzug d k .ja .ja = some ⟨k * 2⟩ := by
  simp [abzug, hg, Wertung.und, show ¬ d.jahr < 2020 by omega,
    show ¬ d.jahr > 2026 by omega, show d.jahr ≠ 2020 by omega]

example : abzug ⟨2020,6,30⟩ 1 .ja .ja = some ⟨2⟩ ∧
    abzug ⟨2020,7,1⟩ 1 .ja .ja = some ⟨3⟩ ∧
    abzug ⟨2020,12,31⟩ 1 .ja .ja = some ⟨3⟩ ∧
    abzug ⟨2021,1,1⟩ 1 .ja .ja = some ⟨2⟩ ∧
    abzug ⟨2026,1,1⟩ 9699 .ja .offen = none ∧
    abzug ⟨2026,1,1⟩ 9699 .nein .offen = some ⟨0⟩ := by decide
end AustrianLawLean.EStG.Bewirtung

/- § 19 Abs. 2, § 124b Z 399 EStG 1988, RIS 10004570.
   Zeitliche Zuordnung einer abzugsfähigen, einzelnen Rückzahlung außerhalb
   der Gewinnermittlung und Wiederkehrregel. § 16 Abs. 2 vorab geprüft.
   Bei Pensionen muss ein Bescheid vorliegen, der Bezug nach § 25 muss
   Abs. 1 Z 1 lit. c erfüllen. Nur bereits qualifizierte Einnahmen. -/
namespace AustrianLawLean.EStG.Einkunftsarten

inductive Alternative where
  | keine
  | moeglich (jahr : Nat)
  | auslegungOffen
  deriving DecidableEq, Repr

structure Zuordnung where
  regeljahr : Nat
  /-- Mögliches abweichendes Jahr nach § 124b Z 399 Satz 3, keine Automatik. -/
  alternativ : Alternative
  deriving DecidableEq, Repr

/-- Altfälle vor 2022 der ersten beiden Teilstriche nur bei Antrag im
    offenen Verfahren. Keine Aussage über die verfahrensrechtliche Umsetzung.

    Wortlautfrage — EStG § 19 Abs. 2 und § 124b Z 399 Satz 3. Gilt die Alternative auch für
    Teilstrich 3 und 4? Bei Förderung mit Anspruch 2020, Besteuerung 2021 und Rückzahlung 2023
    bleibt die Alternative offen. Regeljahr ist im Modell 2023. -/
def rueckzahlungJahr (art : RueckwirkendeEinnahme)
    (anspruch besteuert abfluss : Nat) (antragImOffenenVerfahren : Bool) : Option Zuordnung :=
  if anspruch > abfluss || besteuert > abfluss then none else
  let neu := decide (2022 ≤ abfluss) || antragImOffenenVerfahren
  match art with
  | .pensionNachzahlung | .bezugNachParagraph25
  | .rehabilitationsgeldWiedereingliederungsgeld
  | .arbeitslosengeldUmschulungsgeldNotstandshilfe =>
    if neu then some ⟨rueckzahlungAbflussJahr anspruch,
      if besteuert != anspruch then .moeglich besteuert else .keine⟩ else none
  | .insolvenzNachzahlung | .foerderungOeffentlicheMittel =>
    -- § 19 Abs. 2 Satz 1. Für Teilstrich 3 und 4 wird aus dem offenen
    -- Wortlaut von Z 399 Satz 3 kein weiteres Abflussjahr abgeleitet.
    some ⟨abfluss, if neu && besteuert != anspruch && besteuert != abfluss
      then .auslegungOffen else .keine⟩

theorem unmoeglicheReihenfolge (art : RueckwirkendeEinnahme) (a b c : Nat)
    (h : c < a) (antrag : Bool) : rueckzahlungJahr art a b c antrag = none := by
  simp [rueckzahlungJahr, h]

example : rueckzahlungJahr .insolvenzNachzahlung 2020 2023 2023 false = some ⟨2023,.keine⟩ ∧
    rueckzahlungJahr .foerderungOeffentlicheMittel 2020 2021 2023 false = some ⟨2023,.auslegungOffen⟩ ∧
    rueckzahlungJahr .pensionNachzahlung 2024 2025 2026 false = some ⟨2024,.moeglich 2025⟩ ∧
    rueckzahlungJahr .pensionNachzahlung 2024 2024 2026 false = some ⟨2024,.keine⟩ ∧
    rueckzahlungJahr .insolvenzNachzahlung 2020 2020 2021 false = some ⟨2021,.keine⟩ ∧
    rueckzahlungJahr .pensionNachzahlung 2020 2020 2021 false = none ∧
    rueckzahlungJahr .pensionNachzahlung 2020 2020 2021 true = some ⟨2020,.keine⟩ ∧
    rueckzahlungJahr .pensionNachzahlung 2025 2024 2023 false = none := by decide
end AustrianLawLean.EStG.Einkunftsarten

namespace AustrianLawLean.Liebhaberei
open AustrianLawLean.Grundlagen.Wertung
/- LVO 10004804 § 2 Abs. 1–3 und § 8 Abs. 4. Nur § 1 Abs. 1, Ertragsteuer,
   keine Fälle §§ 4–6. Ununterbrochene Jahreszählung auch bei Übertragung.
   Vorbereitung bezeichnet nur die Lage im Fünfjahresfenster. -/
inductive Bewertung where | datenFehlen | davor | vorbereitung | gebaeudePrognose | anlauf | gesamtbild
  deriving DecidableEq, Repr

def beurteile (beginn kosten jahr : Nat) (gebaeude : Bool) (endeVorGewinn : Wertung) :=
  if beginn = 0 ∨ kosten = 0 ∨ jahr = 0 then Bewertung.datenFehlen
  else if jahr < min beginn kosten then .davor
  else if gebaeude then .gebaeudePrognose
  else if beginn + 3 ≤ jahr ∨ kosten + 5 ≤ jahr then .gesamtbild
  else if jahr < beginn then .vorbereitung
  else match endeVorGewinn with
    | .offen => .datenFehlen
    | .ja => .gesamtbild
    | .nein => .anlauf

/-- Nur die Längen der Prognosezeiträume ab Überlassung bzw. Erstaufwand.
    Maßgeblicher Zeitraum vorab festgestellt, Stand ab 2000.

    Modellgrenze — LVO § 2 Abs. 3 und § 8 Abs. 4. Die Zeiträume gelten nur für die hier erfasste
    Gebäudeüberlassung. Kleine Vermietung nach § 2 Abs. 4 gesondert prüfen. -/
def horizont (beginnZeitraum : Nat) : Option (Nat × Nat) :=
  if beginnZeitraum < 2000 then none
  else if beginnZeitraum < 2024 then some (25,28) else some (30,33)

theorem anlaufzeitraumFrist (b k j : Nat) (g : Bool) (e : Wertung)
    (h : beurteile b k j g e = .anlauf) : b ≤ j ∧ j < b + 3 ∧ j < k + 5 := by
  unfold beurteile at h
  repeat' (split at h <;> try contradiction)
  all_goals omega
example : beurteile 2025 2022 2023 false .nein = .vorbereitung ∧
  beurteile 2026 2020 2025 false .nein = .gesamtbild ∧
  beurteile 2025 2026 2025 false .nein = .anlauf ∧
  horizont 2023 = some (25,28) ∧ horizont 2024 = some (30,33) := by decide
end AustrianLawLean.Liebhaberei

namespace AustrianLawLean.Grundanteil

/- GrundanteilV 20009521 §§ 1–3, EStG § 16 Abs. 1 Z 8 lit. d.
   Private Vermietung, entgeltlicher Erwerb 2026, keine Herstellung,
   kein Betriebsvermögen oder GmbH. Einwohner vom letzten vor Jahresbeginn
   veröffentlichten Zensus des ersten AfA-Jahres. Baureifes Land in Cent/m².
   Geschäftseinheiten je angefangene 400 m² mindestens, bereits ermittelt.
   Keine pauschale Aufteilung bei § 3. -/
/-- § 2 Abs 1.
    @key 20009521/p2/abs1, 20009521/p2/abs2/strich1, 20009521/p2/abs2/strich2 -/
def grundProzent (einwohner preis einheiten : Nat) :=
  if einwohner < 100000 ∧ preis < 40000 then 20 else if einheiten > 10 then 30 else 40

inductive Befund where | offen | keineOffenkundigkeit | offenkundig (basispunkte : Nat)
inductive Ergebnis where
  | ungueltig | offen | nachgewiesen | abweichung | pauschal (prozent : Nat)
  deriving DecidableEq, Repr

/-- Modellabweichung — GrundanteilV §§ 1–3. Ist die Pauschale anwendbar, können 20 oder 30 Prozent
    an die Stelle des Grundwerts von 40 Prozent treten. Eine fehlende Tatsachenfeststellung zur
    Offenkundigkeit bleibt offen. -/
def pauschale (einwohner preis einheiten : Nat) (nachweis : Bool) (lage : Befund) : Ergebnis :=
  let p := grundProzent einwohner preis einheiten
  let b := p*100
  if einheiten = 0 then .ungueltig
  else if nachweis then .nachgewiesen
  else match lage with
    | .offen => .offen
    | .keineOffenkundigkeit => .pauschal p
    | .offenkundig t =>
      if t > 10000 then .ungueltig
      else if 2*(t-b+(b-t)) ≥ b then .abweichung else .pauschal p

theorem nachweisGehtVor (e p n : Nat) (t : Befund) (h : n ≠ 0) :
    pauschale e p n true t = .nachgewiesen := by simp [pauschale,h]
example : pauschale 99999 39999 10 false .keineOffenkundigkeit = .pauschal 20 ∧
  pauschale 100000 39999 11 false .keineOffenkundigkeit = .pauschal 30 ∧
  pauschale 99999 40000 10 false (.offenkundig 5999) = .pauschal 40 ∧
  pauschale 99999 40000 10 false (.offenkundig 6000) = .abweichung ∧
  pauschale 99999 40000 10 false .offen = .offen ∧
  pauschale 99999 40000 0 false .offen = .ungueltig := by decide
end AustrianLawLean.Grundanteil
