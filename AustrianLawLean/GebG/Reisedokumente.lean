import AustrianLawLean.PassG.Ausstellung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Gebühren für Reisedokumente (§ 14 Tarifpost 9 GebG 1957)

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Gebührengesetz 1957 § 14 (`NOR40282517`, gilt
bis 9. Juli 2027). Die Fassung ab 10. Juli 2027 (`NOR40282518`, mit `--datum 2027-07-10` abgefragt)
hat für Tarifpost 9 dieselben Beträge. Gesetzesnummer 10003882.

Zitate (Tarifpost 9, Abs 1 und 2 mit Auslassungen):
* **Tarifpost 9 Abs 1:** „Reisepässe 1. gewöhnlicher Reisepass, Fremdenpass, Konventionsreisepass […]
  112 Euro 2. Reisepass gemäß § 17 Abs. 2 erster Satz Passgesetz […] 148 Euro 2a. Reisepass gemäß § 17
  Abs. 2 zweiter Satz Passgesetz […] 326 Euro 3. Reisepass gemäß § 8 Abs. 5 Passgesetz […] 44 Euro 4.
  Reisepass gemäß § 8 Abs. 5 in Verbindung mit § 17 Abs. 2 erster Satz Passgesetz […] 67 Euro 4a.
  Reisepass gemäß § 8 Abs. 5 in Verbindung mit § 17 Abs. 2 zweiter Satz Passgesetz […] 245 Euro 5.
  Erweiterung des Geltungsbereiches […] 98 Euro […] 7. sonstige über Antrag erfolgte Änderungen oder
  Ergänzungen, ohne Rücksicht auf deren Anzahl […] 42 Euro 8. Ausstellung eines Identitätsausweises
  […] 91 Euro“
* **Tarifpost 9 Abs 2:** „Passersätze 1. Personalausweis […] 91 Euro, 1a. Personalausweis für eine
  Person, die bei der Antragstellung das 16. Lebensjahr noch nicht vollendet hat […] 39 Euro“
* **Tarifpost 9 Abs 3:** „Die Ausstellung der in den Abs. 1 und 2 angeführten Schriften und die
  Vornahme der darin angeführten Amtshandlungen sind von den Verwaltungsabgaben des Bundes befreit.“
* **Tarifpost 9 Abs 4:** „Die Gebührenschuld entsteht mit der Hinausgabe (Aushändigung) des
  Reisedokumentes durch die Behörde. Gebührenschuldner ist derjenige, für den oder in dessen
  Interesse das Reisedokument ausgestellt wird. Der Gebührenschuldner hat bei Überreichung des
  Antrages auf Ausstellung des Reisedokumentes eine Vorauszahlung in Höhe der voraussichtlichen
  Gebühr zu entrichten. Die Vorauszahlung ist auf Antrag zu erstatten, wenn keine Gebührenschuld
  entsteht.“
* **Tarifpost 9 Abs 5:** „Erfolgt die Ausstellung des Reisedokumentes durch eine Behörde eines Landes
  oder einer Gemeinde, steht dieser Gebietskörperschaft je Reisedokument ein Pauschalbetrag zu. 1. Der
  Pauschalbetrag beträgt in den Fällen – des Abs. 1 Z 1 60 Euro, – des Abs. 1 Z 2 87 Euro, – des Abs.
  1 Z 2a 209 Euro, – des Abs. 1 Z 5 35 Euro, – des Abs. 1 Z 8 31 Euro, – des Abs. 2 Z 1 41 Euro. 2. In
  den Fällen des Abs. 1 Z 3, 4 und 4a sowie des Abs. 2 Z 1a und 2 steht der Gebietskörperschaft der
  gesamte Betrag zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **GebR 2025 Rz 536** (BMF-Findok, Fassung 2 ab 17. 4. 2025, GZ 2025-0.288.445; Abschnitt 10.8.2, Kapitelfassung ab 1. 4. 2025; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/gebr-2025/rz-536`; Quelle: Bundesministerium für Finanzen, Findok): „Z 1 gewöhnlicher Reisepass, Fremdenpass, Konventionsreisepass 75,90 Euro“ und „Z 2 Reisepass gemäß § 17 Abs. 2 erster Satz Passgesetz 1992 (Expresspass) 100 Euro“ (die Tabelle nennt ebenso für Z 3 30 Euro, für Z 8 und für den Personalausweis nach Abs 2 Z 1 je 61,50 Euro). Verhältnis zum modellierten Gesetz (§ 14 TP 9 Abs 1 und 2 GebG 1957, `NOR40282517`): **weicht ab (überholt)**. Die Beträge der Richtlinie sind genau die Beträge des Gesetzes bis 30. Juni 2025 (Fassung mit `--datum 2025-06-30` abgefragt: 75,90, 100, 220, 30, 45, 165, 66, 28,50 und 61,50 Euro; auch die Pauschalbeträge 59,10 und 85,07 Euro der zweiten Spalte stehen dort in Abs 5 Z 3). Seit 1. Juli 2025 gelten die höheren Beträge des Gesetzes (`--datum 2025-07-01`: 112, 148, 326, 44, 67, 245, 98, 42 und 91 Euro; § 14 in der Fassung BGBl. I Nr. 20/2025, § 37 Abs 52 GebG), mit denen das Modul rechnet. Die Kapitelfassung der Richtlinie (ab 1. April 2025) ist älter als diese Erhöhung; für Anträge ab dem 1. Juli 2025 darf das Modul diese Randzahl nicht als Betrag verwenden.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GebG §14 TP9" --gericht Vwgh` (ein Treffer, betrifft andere
Tarifposten) und `ris.py judikatur "PassG §11" --gericht Vwgh` (ein Treffer aus 2001 zur
Passversagung, keine Aussage zu Gebühren). Keine Rechtsprechung zur Tarifpost 9; das Modell setzt
nur den Wortlaut um.

## Befunde

* **Expresspass kostet mehr (`express_nie_billiger`):** Für jedes Reisepass-Dokument gilt: normal ≤
  Expresspass ≤ Ein-Tages-Expresspass, für Erwachsene (112, 148, 326 Euro) wie für Kinder unter 12
  Jahren (44, 67, 245 Euro).
* **Kinderpass kostet weniger (`kinderpass_billiger`):** Der Reisepass nach § 8 Abs 5 PassG (Kinder
  bis zur Vollendung des 12. Lebensjahres) ist in jeder Zustellart billiger als der gewöhnliche.
* **Alter bei der Antragstellung zählt (`personalausweis_stichtag_antrag`):** Wer am Antragstag 15
  ist und bei der Aushändigung 16, zahlt noch 39 statt 91 Euro, weil „bei der Antragstellung“ das
  16. Lebensjahr noch nicht vollendet sein darf.
* **Pauschale nie mehr als die Gebühr (`pauschale_le_gebuehr`, `verteilung_summe`):** Wo Abs 5 es regelt,
  teilen Bund und Land oder Gemeinde die Gebühr ohne Rest. Für Änderungen (Z 7) nennt Abs 5 nichts
  (`aenderung_verteilung_ungeregelt`).
* **Versagung heißt Rückerstattung (`versagung_keine_schuld`):** Wird der Pass nicht ausgestellt,
  entsteht keine Gebührenschuld und die Vorauszahlung ist voll zu erstatten (auf Antrag).

**Annahme:** Das Alter wird nach der zivilrechtlichen Regel (`Grundlagen/Lebensalter.lean`) am Tag
der Antragstellung gerechnet; für den Kinderpass nach § 8 Abs 5 ist das Alter am Antragstag nur die
Lesart des Modells (siehe `PassG/Ausstellung.lean`).

## Nicht modelliert

* Fremdenpass, Konventionsreisepass und Identitätsausweis als eigene Dokumente (Betrag nur als
  Funktionswert zu Z 8), Dienstpässe und Diplomatenpässe (nicht in Tarifpost 9; § 23 PassG nimmt sie
  von Bundes-Verwaltungsabgaben aus), Konsulargebühren im Ausland (Konsulargebührengesetz, siehe
  `AustrianLawLean.KGG.Konsulargebuehren`).
* Die Gebühr für die Beilagen und Eingaben (Tarifpost 5 und 6, siehe `AustrianLawLean.GebG.Eingaben`), die Verwaltungsabgaben nach der
  Bundesverwaltungsabgabenverordnung (siehe `AustrianLawLean.BVwAbgV.Tarif`; nach Abs 3 befreit), § 241 BAO sinngemäß, Aushändigung nur
  nach Zahlung (Abs 4 letzter Satz), Rundung und Fälligkeit.
* Ob Land oder Gemeinde ausstellt (Parameter `landOderGemeinde`); bei einer Vertretungsbehörde im
  Ausland ist die Verteilung nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 Tarifpost 9 GebG 1957 | `express_nie_billiger`, `kinderpass_billiger`, `personalausweis_stichtag_antrag`, `verteilung_summe`, `versagung_keine_schuld`

namespace AustrianLawLean.GebG.Reisedokumente

open Grundlagen

/-- Zustellart des gewöhnlichen Reisepasses nach § 17 Abs 2 PassG. -/
inductive Zustellung where
  /-- Normale Ausstellung (Tarifpost 9 Abs 1 Z 1 und 3). -/
  | normal
  /-- Expresspass (§ 17 Abs 2 erster Satz, Z 2 und 4). -/
  | express
  /-- Ein-Tages-Expresspass (§ 17 Abs 2 zweiter Satz, Z 2a und 4a). -/
  | einTagesExpress
  deriving DecidableEq, Repr

/-- Ein gebührenpflichtiges Reisedokument oder eine Amtshandlung (Tarifpost 9 Abs 1 und 2). -/
inductive Dokument where
  /-- Gewöhnlicher Reisepass; `ohnePapillarlinien`: Reisepass nach § 8 Abs 5 PassG (Minderjährige
      bis zur Vollendung des 12. Lebensjahres). Abs 1 Z 1 bis 4a. -/
  | reisepass (z : Zustellung) (ohnePapillarlinien : Bool)
  /-- Erweiterung des Geltungsbereiches, Abs 1 Z 5. -/
  | erweiterungGeltungsbereich
  /-- Sonstige Änderungen oder Ergänzungen über Antrag, Abs 1 Z 7. -/
  | aenderung
  /-- Ausstellung eines Identitätsausweises, Abs 1 Z 8. -/
  | identitaetsausweis
  /-- Personalausweis; `unter16`: bei der Antragstellung das 16. Lebensjahr noch nicht vollendet,
      Abs 2 Z 1 und 1a. -/
  | personalausweis (unter16 : Bool)
  deriving DecidableEq, Repr

/-- Gebühr in Cent nach § 14 Tarifpost 9 Abs 1 und 2 GebG. -/
def gebuehrCent : Dokument → Nat
  | .reisepass .normal false => 11200
  | .reisepass .express false => 14800
  | .reisepass .einTagesExpress false => 32600
  | .reisepass .normal true => 4400
  | .reisepass .express true => 6700
  | .reisepass .einTagesExpress true => 24500
  | .erweiterungGeltungsbereich => 9800
  | .aenderung => 4200
  | .identitaetsausweis => 9100
  | .personalausweis false => 9100
  | .personalausweis true => 3900

/-- `gebuehrCent` im Jahr `jahr`: Für 2026 und 2027 ist keine Änderung kundgemacht (die Fassung ab 10. Juli 2027,
    `NOR40282518`, nennt dieselben Beträge); für andere Jahre `none`. -/
def gebuehrImJahrCent (jahr : Nat) (d : Dokument) : Option Nat :=
  if 2026 ≤ jahr ∧ jahr ≤ 2027 then some (gebuehrCent d) else none

/-- **Satz:** 2026 und 2027 dieselben Gebühren; davor und danach `none`. -/
theorem gebuehrImJahr_grenzen :
    gebuehrImJahrCent 2025 (.personalausweis false) = none ∧ gebuehrImJahrCent 2026 (.personalausweis false) = some 9100 ∧
    gebuehrImJahrCent 2027 (.reisepass .normal true) = some 4400 ∧ gebuehrImJahrCent 2028 (.personalausweis false) = none := by decide

/-- Tarifpost 9 Abs 2 Z 1a: Der Personalausweis ist ermäßigt, wenn die Person „bei der
    Antragstellung das 16. Lebensjahr noch nicht vollendet“ hat (Alter am Antragstag). -/
def personalausweisFuer (geburt antragstag : Datum) : Dokument :=
  .personalausweis (Datum.lebensalter geburt antragstag < 16)

/-- Tarifpost 9 Abs 1 Z 3 bis 4a: Reisepass ohne Papillarlinienabdrücke für Minderjährige bis zur
    Vollendung des 12. Lebensjahres (§ 8 Abs 5 PassG, Alter am Antragstag). -/
def reisepassFuer (geburt antragstag : Datum) (z : Zustellung) : Dokument :=
  .reisepass z (Datum.lebensalter geburt antragstag < 12)

/-- Befund: Normal ≤ Expresspass ≤ Ein-Tages-Expresspass, für Erwachsene und für Kinder. -/
theorem express_nie_billiger (k : Bool) :
    gebuehrCent (.reisepass .normal k) ≤ gebuehrCent (.reisepass .express k) ∧
    gebuehrCent (.reisepass .express k) ≤ gebuehrCent (.reisepass .einTagesExpress k) := by
  cases k <;> decide

/-- Befund: Der Reisepass nach § 8 Abs 5 PassG ist in jeder Zustellart billiger. -/
theorem kinderpass_billiger (z : Zustellung) :
    gebuehrCent (.reisepass z true) < gebuehrCent (.reisepass z false) := by
  cases z <;> decide

/-- Befund: Der Personalausweis für unter 16-Jährige ist billiger als der gewöhnliche. -/
theorem personalausweis_unter16_billiger :
    gebuehrCent (.personalausweis true) < gebuehrCent (.personalausweis false) := by
  decide

/-- Befund: Wer am Antragstag (4. Dezember 2026) 15 Jahre alt ist (geboren 5. Dezember 2010) und bei
    der Aushändigung (6. Dezember 2026) 16, zahlt noch 39 Euro; ab dem Antragstag am 5. Dezember
    zahlt er 91 Euro. -/
theorem personalausweis_stichtag_antrag :
    gebuehrCent (personalausweisFuer ⟨2010, 12, 5⟩ ⟨2026, 12, 4⟩) = 3900 ∧
    gebuehrCent (personalausweisFuer ⟨2010, 12, 5⟩ ⟨2026, 12, 5⟩) = 9100 := by
  decide

/-- Beispiel: Eine Neunjährige zahlt für den Express-Reisepass 67 Euro, eine Erwachsene 148 Euro. -/
example :
    gebuehrCent (reisepassFuer ⟨2017, 3, 1⟩ ⟨2026, 12, 5⟩ .express) = 6700 ∧
    gebuehrCent (reisepassFuer ⟨1985, 3, 1⟩ ⟨2026, 12, 5⟩ .express) = 14800 := by
  decide

/-! ## Verteilung auf Bund und Länder oder Gemeinden (Abs 5) -/

/-- Tarifpost 9 Abs 5: Pauschalbetrag in Cent, der der Gebietskörperschaft zusteht, wenn eine Behörde
    eines Landes oder einer Gemeinde ausstellt. Z 1: 60, 87, 209, 35, 31 und 41 Euro. Z 2: bei
    Kinderpässen (Z 3, 4, 4a) und beim ermäßigten Personalausweis (Abs 2 Z 1a) der gesamte Betrag.
    Für die Änderung (Abs 1 Z 7) nennt Abs 5 nichts: `none` heißt „nicht geregelt“, nicht „0 Euro“. -/
def pauschaleCent : Dokument → Option Nat
  | .reisepass .normal false => some 6000
  | .reisepass .express false => some 8700
  | .reisepass .einTagesExpress false => some 20900
  | .reisepass z true => some (gebuehrCent (.reisepass z true))
  | .erweiterungGeltungsbereich => some 3500
  | .aenderung => none
  | .identitaetsausweis => some 3100
  | .personalausweis false => some 4100
  | .personalausweis true => some 3900

/-- Anteil von Land oder Gemeinde in Cent (`none`: von Abs 5 nicht geregelt). Stellt eine andere
    Behörde aus, steht ihnen nichts zu. -/
def anteilLandGemeinde (d : Dokument) (landOderGemeinde : Bool) : Option Nat :=
  if landOderGemeinde then pauschaleCent d else some 0

/-- Anteil des Bundes: Rest der Gebühr (`none`, wenn der Anteil von Land oder Gemeinde nicht
    geregelt ist). -/
def anteilBund (d : Dokument) (landOderGemeinde : Bool) : Option Nat :=
  (anteilLandGemeinde d landOderGemeinde).map fun a => gebuehrCent d - a

/-- Befund: Die Pauschale ist nie höher als die Gebühr. -/
theorem pauschale_le_gebuehr (d : Dokument) (p : Nat) (h : pauschaleCent d = some p) :
    p ≤ gebuehrCent d := by
  rcases d with ⟨z, k⟩ | _ | _ | _ | u
  · cases z <;> cases k <;> simp [pauschaleCent, gebuehrCent] at h ⊢ <;> omega
  · simp [pauschaleCent, gebuehrCent] at h ⊢; omega
  · simp [pauschaleCent] at h
  · simp [pauschaleCent, gebuehrCent] at h ⊢; omega
  · cases u <;> simp [pauschaleCent, gebuehrCent] at h ⊢ <;> omega

/-- Befund: Bund und Land oder Gemeinde teilen die Gebühr ohne Rest, wo Abs 5 es regelt. -/
theorem verteilung_summe (d : Dokument) (b : Bool) (l bund : Nat)
    (hl : anteilLandGemeinde d b = some l) (hb : anteilBund d b = some bund) :
    bund + l = gebuehrCent d := by
  have h : l ≤ gebuehrCent d := by
    cases b
    · simp [anteilLandGemeinde] at hl; omega
    · exact pauschale_le_gebuehr d l (by simpa [anteilLandGemeinde] using hl)
  simp [anteilBund, hl] at hb
  omega

/-- Befund: Für die Änderung (Abs 1 Z 7) ist die Verteilung bei Ausstellung durch Land oder Gemeinde
    nicht geregelt. -/
theorem aenderung_verteilung_ungeregelt :
    anteilLandGemeinde .aenderung true = none ∧ anteilBund .aenderung true = none := by
  decide

/-- Beispiel: Stellt die Bezirkshauptmannschaft den Express-Reisepass (148 Euro) aus, bekommt das Land
    87 Euro und der Bund 61 Euro; beim Kinderpass (44 Euro) bekommt das Land alles; bei anderer
    Behörde bekommt der Bund alles. -/
example :
    anteilLandGemeinde (.reisepass .express false) true = some 8700 ∧
    anteilBund (.reisepass .express false) true = some 6100 ∧
    anteilBund (.reisepass .normal true) true = some 0 ∧
    anteilBund (.reisepass .normal false) false = some 11200 := by
  decide

/-! ## Gebührenschuld, Vorauszahlung und Erstattung (Abs 4) -/

/-- Abs 4 Satz 1: Die Gebührenschuld entsteht mit der Hinausgabe (Aushändigung) des Dokuments. -/
def gebuehrenschuldCent (d : Dokument) (ausgehaendigt : Bool) : Nat :=
  if ausgehaendigt then gebuehrCent d else 0

/-- Abs 4 Satz 4: Die Vorauszahlung ist auf Antrag zu erstatten, wenn keine Gebührenschuld entsteht. -/
def erstattungCent (d : Dokument) (vorauszahlungCent : Nat) (ausgehaendigt : Bool) : Nat :=
  if gebuehrenschuldCent d ausgehaendigt = 0 then vorauszahlungCent else 0

/-- Zuordnung zu `PassG.Ausstellung`: Nur ein ausgestellter Pass kann ausgehändigt werden. -/
def kannAusgehaendigtWerden (e : PassG.Ausstellung.Ergebnis) : Bool :=
  e == PassG.Ausstellung.Ergebnis.ausgestellt

/-- Befund: Wird der Antrag versagt oder fehlt eine Zustimmung oder Genehmigung, entsteht keine
    Gebührenschuld; die Vorauszahlung ist zu erstatten. -/
theorem versagung_keine_schuld (d : Dokument) (e : PassG.Ausstellung.Ergebnis)
    (h : e ≠ PassG.Ausstellung.Ergebnis.ausgestellt) (v : Nat) :
    gebuehrenschuldCent d (kannAusgehaendigtWerden e) = 0 ∧
    erstattungCent d v (kannAusgehaendigtWerden e) = v := by
  have hk : kannAusgehaendigtWerden e = false := by simp [kannAusgehaendigtWerden, h]
  simp [gebuehrenschuldCent, erstattungCent, hk]

/-- Befund: Mit der Aushändigung entsteht die Schuld in voller Höhe; eine Erstattung gibt es nur,
    wenn die Gebühr 0 wäre (nie bei Tarifpost 9). -/
theorem aushaendigung_schuld_gleich_gebuehr (d : Dokument) :
    gebuehrenschuldCent d true = gebuehrCent d := by
  simp [gebuehrenschuldCent]

/-- Beispiel: Vorauszahlung 112 Euro; ausgehändigt: keine Erstattung; nicht ausgehändigt (Antrag
    zurückgenommen): 112 Euro zurück. -/
example :
    erstattungCent (.reisepass .normal false) 11200 true = 0 ∧
    erstattungCent (.reisepass .normal false) 11200 false = 11200 := by
  decide

end AustrianLawLean.GebG.Reisedokumente
