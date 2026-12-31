import AustrianLawLean.EStG.Krypto
import AustrianLawLean.KryptowaehrungsVO.Anschaffungskosten

/-!
# Kapitalertragsteuer auf Kryptowährungen (§§ 93, 95 EStG 1988; § 124b Z 384 lit d)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. EStG 1988 § 93 (`NOR40282706`), § 95
(`NOR40274900`), § 124b (`NOR40282710`); Kryptowährungsverordnung § 1 (`NOR40248953`).
Zitate ohne Änderungsvermerk wurden am 5. Dezember 2026 gelesen, damals: § 93 `NOR40254915`, § 124b `NOR40280839`.

Zitate:
* **§ 93 Abs 2 Z 3 EStG:** „Inländische Einkünfte aus Kapitalvermögen liegen vor: […] 3. a) Bei laufenden Einkünften aus Kryptowährungen (§ 27 Abs. 4a in Verbindung mit
  § 27b Abs. 2), wenn ein inländischer Schuldner oder inländischer Dienstleister (§ 95 Abs. 2 Z 3)
  vorliegt, der die Kryptowährungen oder sonstigen Entgelte gutschreibt. b) Bei Einkünften aus
  realisierten Wertsteigerungen (§ 27 Abs. 4a in Verbindung mit § 27b Abs. 3), wenn ein inländischer
  Dienstleister (§ 95 Abs. 2 Z 3) vorliegt, der die Realisierung abwickelt.“
* **§ 93 Abs 4a EStG:** „Sind dem Abzugsverpflichteten bei den Einkünften im Sinne des § 27 Abs. 4a die
  tatsächlichen Anschaffungskosten nicht bekannt, ist wie folgt vorzugehen: 1. Die Anschaffungskosten
  und der Anschaffungszeitpunkt sind auf Grundlage der Angaben des Steuerpflichtigen anzusetzen, soweit
  beim Abzugsverpflichteten keine entgegenstehenden Daten vorhanden sind. […] 2. Ist der
  Anschaffungszeitpunkt nicht bekannt oder wurde dieser vom Steuerpflichtigen nicht bzw. nicht richtig
  angegeben, ist von einer Anschaffung nach dem 28. Februar 2021 auszugehen. Sind die Anschaffungskosten
  nicht bekannt oder wurden diese vom Steuerpflichtigen nicht bzw. nicht richtig angegeben, hat der
  Abzugsverpflichtete im Rahmen der späteren Realisierung davon auszugehen, dass die Anschaffungskosten
  dem halben Erlös, im Falle des § 27a Abs. 3 Z 4 lit. b zweiter Teilstrich dem halben gemeinen Wert
  entsprechen. Der Steuerabzug bewirkt in diesem Fall keine Steuerabgeltung gemäß § 97.“
* **§ 93 Abs 6 EStG:** „Die depotführende Stelle gemäß § 95 Abs. 2 Z 2 lit. a hat den Verlustausgleich
  gemäß § 27 Abs. 8 für sämtliche Depots des Steuerpflichtigen nach Maßgabe der folgenden Bestimmungen
  durchzuführen: 1. Werden zunächst negative und zeitgleich oder später positive Einkünfte erzielt, sind
  die negativen Einkünfte mit den zeitgleich oder später erzielten positiven Einkünften auszugleichen.
  2. Werden zunächst positive und später negative Einkünfte erzielt, ist die für die positiven Einkünfte
  einbehaltene Kapitalertragsteuer gutzuschreiben, wobei die Gutschrift höchstens 27,5% der negativen
  Einkünfte betragen darf. 3. Negative Einkünfte dürfen nur einmalig ausgeglichen werden (Z 1) oder zu
  einer Gutschrift führen (Z 2).“
* **§ 93 Abs 7 EStG:** „Der Abzugsverpflichtete gemäß § 95 Abs. 2 Z 3 hat den Verlustausgleich gemäß
  § 27 Abs. 8 für sämtliche von ihm gutgeschriebenen Kryptowährungen bzw. sonstigen Entgelte sowie die
  von ihm abgewickelten Realisierungen von Kryptowährungen (Abs. 2 Z 3) durchzuführen. Abs. 6 ist
  sinngemäß anzuwenden, wobei Abs. 6 Z 4 lit. c auf pauschal ermittelte Werte gemäß Abs. 4a Z 2 zu
  beziehen ist.“
* **§ 95 Abs 2 Z 3 lit b EStG** (Auszug): „Bei Einkünften aus realisierten Wertsteigerungen von
  Kryptowährungen der inländische Dienstleister. Als inländische Dienstleister kommen in Betracht: –
  Anbieter von Kryptowerte-Dienstleistungen im Sinne des § 2 Z 22 FM-GwG mit Sitz, Wohnsitz oder Ort der
  Geschäftsleitung im Inland, – die inländische Zweigstelle oder Betriebsstätte von ausländischen
  Anbietern von Kryptowerte-Dienstleistungen im Sinne des § 2 Z 22 FM-GwG.“
* **§ 124b Z 384 lit d EStG:** „Die Verpflichtung zum Kapitalertragsteuerabzug für Einkünfte aus
  Kryptowährungen gilt erstmals für Kapitalerträge, die nach dem 31. Dezember 2023 anfallen. Für in den
  Kalenderjahren 2022 und 2023 anfallende Kapitalerträge kann freiwillig eine Kapitalertragsteuer
  einbehalten werden; die §§ 93 bis 97 gelten diesfalls sinngemäß.“
* **§ 1 Abs 1 KryptowährungsVO:** „Sind dem Abzugsverpflichteten bei den Einkünften im Sinne des § 27
  Abs. 4a EStG 1988 der tatsächliche Anschaffungszeitpunkt bzw. die tatsächlichen Anschaffungskosten
  nicht bekannt, können durch den Steuerpflichtigen diese Steuerdaten nach Maßgabe der folgenden
  Bestimmungen bekannt gegeben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **EStR 2000 Rz 7709d** (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitt 29.2.2a, Kapitelfassung ab 13. 3. 2024; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/estr-2000/rz-7709d`; Quelle: Bundesministerium für Finanzen, Findok): „Gemäß § 93 Abs. 2 Z 3 EStG 1988 liegen inländische Einkünfte aus Kryptowährungen vor, wenn bei laufenden Einkünften aus Kryptowährungen ein inländischer Schuldner oder ein inländischer Dienstleister gemäß § 95 Abs. 2 Z 3 EStG 1988 vorliegt, der die Kryptowährungen oder sonstigen Entgelte gutschreibt und bei Einkünften aus realisierten Wertsteigerungen ein inländischer Dienstleister gemäß § 95 Abs. 2 Z 3 EStG 1988 vorliegt, der die Realisierung abwickelt.“ Verhältnis zum modellierten Gesetz (§ 93 Abs 2 Z 3 lit a und b EStG 1988, `NOR40254915`): **deckt** beide Fälle; die Randzahl gibt den Wortlaut des Gesetzes wieder und fügt nichts hinzu. Das Modell bildet sie in `inlaendisch` ab (`inland_laufend_schuldner_genuegt`, `inland_realisiert_nur_dienstleister`).

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §93" --gericht Vwgh` (134 Treffer, zwei gesehen: Rechtssätze zu
verdeckter Ausschüttung, VwGH Ra 2025/15/0022). Keine Rechtsprechung zu Kryptowährungen gefunden.

## Befunde

* **Ohne Angaben zieht die Börse von der Hälfte des Erlöses ab, und das gilt nicht als Abgeltung
  (`ohne_angaben_pauschal`)**: Wer dem inländischen Dienstleister weder Anschaffungszeitpunkt noch
  Anschaffungskosten nennt, wird wie ein Neubestand behandelt; der Abzug von 13,75 % des Erlöses
  (27,5 % der Hälfte) ist nicht abgeltend, die Einkünfte sind in die Steuererklärung aufzunehmen. Mit
  vollständigen Angaben ist der Abzug abgeltend im Sinn dieser Regel (`mit_angaben_abgeltung`); die
  weiteren Voraussetzungen des § 97 sind nicht modelliert.
* **Pauschal angesetzte Werte bleiben beim Verlustausgleich des Dienstleisters außen vor
  (`pauschal_nicht_im_verlustausgleich`)**, und die Gutschrift der Steuer ist mit 27,5 % des Verlusts
  gedeckelt (`gutschrift_hoechstens_27_5`).
* **Abzug erst für 2024**: Für Erträge der Jahre 2022 und 2023 darf der Dienstleister freiwillig
  einbehalten, pflichtig wird es ab 2024 (`abzug_pflicht_ab_2024`). Ein Dienstleister im Ausland
  macht keinen Abzug nach § 93, dann wird veranlagt (`auslaendischer_dienstleister_kein_abzug`).

**Annahmen:** Zeitpunkte sind Kalenderjahre des Anfalls; die Regel gilt für Kapitalerträge, nicht
für den Zufluss von Entgelten im Einzelnen. Die Frage, ob eine Anschaffung nach dem 28. Februar 2021
erfolgte, entscheidet `EStG.Krypto.altbestand` (Jahr und Monat).

## Nicht modelliert

* Wer „Abzugsverpflichteter“ (§ 95 Abs 2 Z 3) im Einzelnen ist (Kryptowerte-Dienstleister nach
  § 2 Z 22 FM-GwG ist Parameter `inland`), Anmeldung und Abfuhr (§ 96), die weiteren Voraussetzungen
  der Abgeltung (§ 97), Verlustausgleichsoption (§ 97 Abs 2), die Ausschlüsse des Verlustausgleichs
  für Depots mit mehreren Inhabern oder betrieblichem Zweck (§ 93 Abs 6 Z 4 lit a, b, d).
* Entgegenstehende Daten beim Abzugsverpflichteten (§ 93 Abs 4a Z 1) und Plausibilitätsprüfung
  (§ 1 Abs 4 KryptowährungsVO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 93, 95 EStG, § 124b Z 384 lit d | `ohne_angaben_pauschal`, `abzug_pflicht_ab_2024`, `gutschrift_hoechstens_27_5`

namespace AustrianLawLean.EStG.KryptoAbzug

/-- Art der Einkünfte für die Frage, ob inländische Einkünfte vorliegen (§ 93 Abs 2 Z 3). -/
inductive Art where
  /-- § 93 Abs 2 Z 3 lit a: laufende Einkünfte. -/
  | laufend
  /-- § 93 Abs 2 Z 3 lit b: realisierte Wertsteigerungen. -/
  | realisiert
  deriving DecidableEq, Repr

/-- § 93 Abs 2 Z 3: inländische Einkünfte aus Kryptowährungen. Laufende Einkünfte: ein inländischer
    Schuldner oder ein inländischer Dienstleister, der gutschreibt. Realisierte Wertsteigerungen:
    ein inländischer Dienstleister, der die Realisierung abwickelt. -/
def inlaendisch (a : Art) (schuldnerInland dienstleisterInland : Bool) : Bool :=
  match a with
  | .laufend => schuldnerInland || dienstleisterInland
  | .realisiert => dienstleisterInland

/-- Wirkung des Steuerabzugs. -/
inductive Abzug where
  /-- Nicht inländisch im Sinn des § 93 Abs 2 Z 3: kein Abzug, die Einkünfte werden veranlagt. -/
  | keinAbzug
  /-- Vor 2022 gibt es den Abzug nicht (§ 124b Z 384 lit d regelt erst 2022 ff). -/
  | nichtVorgesehen
  /-- 2022 und 2023: der Abzug darf freiwillig erfolgen (§ 124b Z 384 lit d Satz 2). -/
  | freiwillig
  /-- Ab 2024: Pflicht zum Kapitalertragsteuerabzug (§ 124b Z 384 lit d Satz 1). -/
  | pflicht
  deriving DecidableEq, Repr

/-- § 124b Z 384 lit d: Abzug nach dem Jahr, in dem die Kapitalerträge anfallen. -/
def abzug (inland : Bool) (jahr : Nat) : Abzug :=
  if !inland then .keinAbzug
  else if jahr < 2022 then .nichtVorgesehen
  else if jahr < 2024 then .freiwillig
  else .pflicht

/-- Angaben des Steuerpflichtigen gegenüber dem Abzugsverpflichteten (VO § 1 Abs 2). -/
structure Angaben where
  /-- Anschaffungsmonat (Jahr, Monat), falls angegeben. -/
  zeitpunkt : Option (Nat × Nat) := none
  /-- Anschaffungskosten in Cent, falls angegeben. -/
  kosten : Option Nat := none
  deriving DecidableEq, Repr

/-- Der Ansatz des Abzugsverpflichteten. -/
structure Ansatz where
  /-- Altbestand (Anschaffung vor dem 1. März 2021)? -/
  altbestand : Bool
  /-- Anschaffungskosten in Cent. -/
  kosten : Nat
  /-- Bewirkt der Abzug Steuerabgeltung nach § 97 (soweit es von den Angaben abhängt)? -/
  abgeltung : Bool
  deriving DecidableEq, Repr

/-- § 93 Abs 4a Z 1 und 2: Ansatz aus den Angaben und dem Erlös (Cent). Ohne Zeitpunkt: Anschaffung nach
    dem 28. Februar 2021. Ohne Kosten: halber Erlös (abgerundet), und keine Steuerabgeltung. -/
def ansatz (a : Angaben) (erloes : Nat) : Ansatz where
  altbestand := match a.zeitpunkt with
    | some (j, m) => Krypto.altbestand j m
    | none => false
  kosten := a.kosten.getD (erloes / 2)
  abgeltung := a.kosten.isSome

/-- Kapitalertragsteuer (Cent) beim Verkauf, 27,5 % des Erlöses minus Kosten (ohne Haltefrist,
    Neubestand; Altbestand `none`: nach § 31, hier nicht einbehalten, siehe `Krypto`). -/
def kestAbzug (a : Angaben) (erloes : Nat) : Option Nat :=
  let s := ansatz a erloes
  if s.altbestand then none else some (Krypto.steuer ((erloes : Int) - s.kosten))

/-- § 93 Abs 6 Z 2 und Abs 7: Die Gutschrift für früher einbehaltene Steuer (`einbehalten`, Cent)
    bei einem späteren Verlust (Cent) beträgt höchstens 27,5 % des Verlusts. -/
def gutschrift (einbehalten verlust : Nat) : Nat := min einbehalten (verlust * 275 / 1000)

/-- § 93 Abs 7 mit Abs 6 Z 4 lit c: pauschal ermittelte Werte sind vom Verlustausgleich
    des Dienstleisters ausgeschlossen. -/
def imVerlustausgleich (pauschal : Bool) : Bool := !pauschal

/-! ## Sätze -/

/-- Ohne Angaben: Neubestand, halber Erlös als Kosten, keine Abgeltung. -/
theorem ohne_angaben_pauschal (erloes : Nat) :
    (ansatz {} erloes).altbestand = false ∧ (ansatz {} erloes).kosten = erloes / 2 ∧
      (ansatz {} erloes).abgeltung = false := by
  simp [ansatz]

/-- Mit genannten Kosten: diese werden angesetzt, und der Abzug ist insoweit abgeltend. -/
theorem mit_angaben_abgeltung (z : Option (Nat × Nat)) (k erloes : Nat) :
    (ansatz { zeitpunkt := z, kosten := some k } erloes).kosten = k ∧
      (ansatz { zeitpunkt := z, kosten := some k } erloes).abgeltung = true := by
  simp [ansatz]

/-- Die Gutschrift übersteigt nie 27,5 % des Verlusts und nie die einbehaltene Steuer. -/
theorem gutschrift_hoechstens_27_5 (e v : Nat) :
    gutschrift e v ≤ v * 275 / 1000 ∧ gutschrift e v ≤ e :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-- Pauschal ermittelte Werte kommen nicht in den Verlustausgleich. -/
theorem pauschal_nicht_im_verlustausgleich : imVerlustausgleich true = false := rfl

/-- Pflicht ab 2024, nur im Inland. -/
theorem abzug_pflicht_ab_2024 (jahr : Nat) (h : 2024 ≤ jahr) : abzug true jahr = .pflicht := by
  have h1 : ¬ jahr < 2022 := by omega
  have h2 : ¬ jahr < 2024 := by omega
  simp [abzug, h1, h2]

/-- Ein ausländischer Dienstleister macht in keinem Jahr einen Abzug nach § 93. -/
theorem auslaendischer_dienstleister_kein_abzug (jahr : Nat) : abzug false jahr = .keinAbzug := by
  simp [abzug]

/-- Laufende Einkünfte: schon der inländische Schuldner genügt; realisierte Wertsteigerungen:
    nur der inländische Dienstleister. -/
theorem inland_laufend_schuldner_genuegt (d : Bool) : inlaendisch .laufend true d = true := by
  simp [inlaendisch]

theorem inland_realisiert_nur_dienstleister (s : Bool) :
    inlaendisch .realisiert s false = false := by
  simp [inlaendisch]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Verkauf für 14 000 Euro ohne Angaben: Kosten 7 000 Euro, Abzug 1 925 Euro (27,5 % von 7 000
    Euro), keine Abgeltung. Mit Kosten 10 000 Euro: 1 100 Euro, abgeltend. Altbestand: kein Abzug
    nach diesem Modell. -/
example : ansatz {} 1400000 = { altbestand := false, kosten := 700000, abgeltung := false } ∧
    kestAbzug {} 1400000 = some 192500 ∧
    kestAbzug { zeitpunkt := some (2022, 5), kosten := some 1000000 } 1400000 = some 110000 ∧
    kestAbzug { zeitpunkt := some (2020, 1), kosten := some 100000 } 1400000 = none := by decide

example : abzug false 2026 = .keinAbzug ∧ abzug true 2021 = .nichtVorgesehen ∧
    abzug true 2022 = .freiwillig ∧ abzug true 2023 = .freiwillig ∧ abzug true 2024 = .pflicht := by
  decide

example : inlaendisch .laufend true false = true ∧ inlaendisch .laufend false true = true ∧
    inlaendisch .laufend false false = false ∧ inlaendisch .realisiert true false = false ∧
    inlaendisch .realisiert false true = true := by decide

/-- Bei 100 Euro früher einbehaltener Steuer und 200 Euro Verlust: Gutschrift 55 Euro; bei 1 000 Euro
    Verlust die ganze einbehaltene Steuer. -/
example : gutschrift 10000 20000 = 5500 ∧ gutschrift 10000 100000 = 10000 := by decide

example : imVerlustausgleich false = true := by decide

end AustrianLawLean.EStG.KryptoAbzug
