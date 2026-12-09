import AustrianLawLean.Grundlagen.Datum

/-!
# Abfallwirtschaftsgesetz 2002: Mehrwegangebot im Lebensmitteleinzelhandel (§ 14b und § 13q AWG 2002)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Abfallwirtschaftsgesetz 2002 (AWG 2002, Gesetzesnummer 20002086) § 14b (`NOR40263164`) und § 13q (`NOR40239386`). Beide Bestimmungen lauten in der Fassung vom
1. Jänner 2031 (Abfrage mit `--datum 2031-01-01`) gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 14b Abs 2 AWG:** „Jeder Letztvertreiber, der Getränke im Lebensmitteleinzelhandel abgibt, ist verpflichtet ab dem 1. Jänner 2024 in mindestens 35% seiner Verkaufsstellen über 400 m 2 , ab dem 1. Jänner 2025 in mindestens 90% seiner Verkaufsstellen über 400 m 2 und längstens mit Ablauf des Kalenderjahres 2025 in allen Verkaufsstellen über 400 m 2 Getränke in Mehrwegverpackungen in den in Abs. 1 genannten Getränkekategorien und unter Einhaltung der Quoten gemäß Abs. 3 anzubieten.“
* **§ 14b Abs 3 AWG:** „Folgende Mehrwegquoten gemäß Abs. 2 bezogen auf die Anzahl der insgesamt angebotenen Artikel in den einzelnen Getränkekategorien sind einzuhalten: Für Bier und Wässer jeweils mindestens 15%; für Saft, alkoholfreie Erfrischungsgetränke und Milch jeweils mindestens 10%. Bei der Berechnung der Mehrwegquote für Wässer, Saft und alkoholfreie Erfrischungsgetränke werden vom Geltungsbereich des § 14c umfasste Getränke in Kunststoff-Einwegverpackungen und Einwegdosen bis einschließlich 0,5 l nicht einbezogen.“
* **§ 14b Abs 4 Satz 1 AWG:** „Die Verpflichtung gemäß Abs. 2 gilt auch als erfüllt, wenn ein Letztvertreiber, der Getränke im Lebensmitteleinzelhandel abgibt, insgesamt über alle Getränkekategorien gemäß Abs. 1 ab dem Kalenderjahr 2024 25% des Volumens in Mehrwegverpackungen abgibt.“
* **§ 14b Abs 6 Satz 1 AWG:** „Der Letztvertreiber gemäß Abs. 2 und 4 hat Nachweise über die Erfüllung der Verpflichtung gemäß Abs. 2 oder 4 bis zum 15. März des Folgejahres in einem vom Bundesministerium […] vorgegebenen Format elektronisch […] an die Bundesministerin […] zu übermitteln.“
* **§ 13q Sätze 1 und 3 AWG:** „Letztvertreiber gemäß § 14b Abs. 2 und 4 von Getränkeverpackungen sind verpflichtet, Einweg- und Mehrweggetränkeverpackungen in der Verkaufsstelle deutlich sicht- und lesbar auszuzeichnen. […] Von dieser Verpflichtung ausgenommen sind jene Letztvertreiber, die nur Standorte betreiben, die weniger als 400 m² Verkaufsfläche aufweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "AWG 2002 §14b" --gericht Vwgh --text`: keine Entscheidung gefunden (die Bestimmung gilt seit 2024). Keine Rechtsprechung zu § 13q gelesen.

## Befunde

* **Die Quoten gelten je Kategorie und nach der Zahl der Artikel (`quote_kategorie`):** Bier und Wasser 15 %, Saft, alkoholfreie Erfrischungsgetränke und Milch je 10 %. Bei Wasser, Saft und Erfrischungsgetränken werden Einwegkunststoff und Dosen bis 0,5 l, die in den Geltungsbereich des § 14c fallen, nicht eingerechnet (`bereinigung_kleinpfand`).
* **Der Anteil der Verkaufsstellen steigt in Stufen (`verkaufsstellen_mindestanteil`):** 2024 mindestens 35 %, 2025 mindestens 90 %, ab 2026 alle Verkaufsstellen über 400 m². Die Alternative der 25 % des Volumens (Abs 4) ersetzt nur die Quoten, nicht das Angebot in den Verkaufsstellen (`alternative_volumen`).
* **Die Grenze ist nicht dieselbe in § 14b und § 13q (`grenze_400_unterschied`):** § 14b Abs 2 erfasst Verkaufsstellen „über 400 m²“, § 13q nimmt Letztvertreiber aus, die nur Standorte mit „weniger als 400 m²“ betreiben. Ein Standort mit genau 400 m² liegt dazwischen: er zählt nicht zu den Verkaufsstellen des § 14b Abs 2, ist aber nicht von der Auszeichnung ausgenommen.
  Wie das Gesetz das auflöst (die Auszeichnungspflicht trifft „Letztvertreiber gemäß § 14b Abs. 2 und 4“), ist nicht entschieden.

**Annahmen:** (1) Ob ein Getränk in eine der fünf Kategorien fällt, ist Eingabe (Abs 1); die Zählung nach Artikeln und die Mengen sind Eingaben. (2) „Längstens mit Ablauf des Kalenderjahres 2025“ wird als Pflicht für alle Verkaufsstellen ab 2026 gelesen; im Jahr 2025 gilt 90 %. (3) Ein Jahr vor 2024 hat kein Mindestanteil (die Pflicht
beginnt am 1. Jänner 2024). (4) Hat der Letztvertreiber in einer Kategorie keinen Artikel, ist die Quote weder erfüllt noch verfehlt (`keineArtikel`); ob dann ein Mehrweg-Angebot verlangt wird, steht nicht im Wortlaut. (5) Die Nachweisfrist „bis zum 15. März des Folgejahres“ ist ein Kalendertag; das Modell verschiebt ihn nicht auf einen Werktag.

## Nicht modelliert

* Der Begriff der Mehrweg-Getränkeverpackung (Abs 5), die Mehrwegquote als Ziel (Abs 1 Satz 1), die Berichte der Ministerin (Abs 6 Satz 3), der Fernabsatz (Abs 2 Satz 2), die Auszeichnung im Versandhandel (§ 13q Satz 4), das Volumen in Litern im Einzelnen, die Verordnung nach § 14c (siehe `AWG.Pfand`);
  die Strafen (siehe `AWG.Strafen`, Tatbestände `mehrwegAngebotFehlt`, `mehrwegAbgabeFehlt`, `auszeichnungFehlt`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AWG.Mehrweg

open AustrianLawLean.Grundlagen

/-- Die fünf Getränkekategorien des § 14b Abs 1 AWG. -/
inductive Kategorie where
  /-- Bier (einschließlich alkoholfreies Bier und Biermischgetränke). -/
  | bier
  /-- Wässer (Mineralwasser, Tafelwasser, Sodawasser und sonstiges abgefülltes Wasser; ohne Aromatisierung). -/
  | wasser
  /-- Saft (Fruchtsaft, Gemüsesaft und Nektar). -/
  | saft
  /-- Alkoholfreie Erfrischungsgetränke. -/
  | erfrischung
  /-- Milch (ausgenommen haltbare Konsummilch). -/
  | milch
  deriving DecidableEq, Repr

/-- § 14b Abs 3 AWG: Die Mehrwegquote in Prozent der angebotenen Artikel: Bier und Wasser 15, Saft, Erfrischungsgetränke und Milch 10. -/
def Kategorie.quotePct : Kategorie → Nat
  | .bier => 15
  | .wasser => 15
  | .saft => 10
  | .erfrischung => 10
  | .milch => 10

/-- § 14b Abs 3 Satz 2 AWG: Bei Wässern, Saft und alkoholfreien Erfrischungsgetränken werden Kunststoff-Einwegverpackungen und Einwegdosen bis 0,5 l im Geltungsbereich des § 14c nicht einbezogen; bei Bier und Milch zählen sie mit. -/
def Kategorie.kleinpfandAbziehen : Kategorie → Bool
  | .bier => false
  | .wasser => true
  | .saft => true
  | .erfrischung => true
  | .milch => false

/-- Der Ausgang der Quotenprüfung je Kategorie. -/
inductive Quote where
  /-- Die Mindestquote ist erreicht. -/
  | erfuellt
  /-- Die Mindestquote ist nicht erreicht. -/
  | verfehlt
  /-- Es sind keine Artikel in der Kategorie angeboten: Der Wortlaut verlangt hier weder noch (Annahme 4). -/
  | keineArtikel
  deriving DecidableEq, Repr

/-- Die Gesamtzahl der Artikel, auf die sich die Quote bezieht: bei Wasser, Saft und Erfrischung ohne die kleinen Einwegverpackungen im Geltungsbereich des § 14c (Abs 3 Satz 2), sonst alle Artikel. Nat-Subtraktion klemmt bei null; die Zahl der kleinen Einwegartikel
    ist höchstens die Gesamtzahl (Eingabe). -/
def bereinigteGesamtzahl (k : Kategorie) (artikelGesamt einwegKlein : Nat) : Nat :=
  if k.kleinpfandAbziehen then artikelGesamt - einwegKlein else artikelGesamt

/-- § 14b Abs 3 AWG: Die Mehrwegquote einer Kategorie ist erreicht, wenn die Mehrwegartikel mindestens den vorgeschriebenen Prozentsatz der (bereinigten) Artikel ausmachen. Ganzzahlig durch Kreuzmultiplikation: `quote · gesamt ≤ 100 · mehrweg`. -/
def pruefeQuote (k : Kategorie) (artikelGesamt einwegKlein mehrwegArtikel : Nat) : Quote :=
  let g := bereinigteGesamtzahl k artikelGesamt einwegKlein
  if g = 0 then .keineArtikel
  else if k.quotePct * g ≤ 100 * mehrwegArtikel then .erfuellt else .verfehlt

/-- § 14b Abs 2 AWG: Der Mindestanteil der Verkaufsstellen über 400 m² in Prozent, in denen Mehrweg angeboten werden muss: 2024 35, 2025 90, ab 2026 100 (längstens mit Ablauf des Kalenderjahres 2025 alle). Vor 2024 `none`: keine Pflicht. -/
def verkaufsstellenMindestanteil (jahr : Nat) : Option Nat :=
  if jahr < 2024 then none else if jahr = 2024 then some 35 else if jahr = 2025 then some 90 else some 100

/-- Ob eine Verkaufsstelle für § 14b Abs 2 zählt: „über 400 m²“ (nur größere als 400 m², Abs 2). -/
def verkaufsstelleZaehlt (flaecheM2 : Nat) : Bool := decide (400 < flaecheM2)

/-- § 13q Satz 3 AWG: Ausgenommen sind Letztvertreiber, die nur Standorte mit weniger als 400 m² Verkaufsfläche betreiben. -/
def auszeichnungAusgenommen (flaechenM2 : List Nat) : Bool := flaechenM2.all (fun f => decide (f < 400))

/-- § 14b Abs 2: Prüfung des Anteils der Verkaufsstellen über 400 m², in denen Mehrweg angeboten wird (Kreuzmultiplikation: `mindestanteil · gesamt ≤ 100 · mitMehrweg`). `none` heißt: für das Jahr gibt es keine Pflicht
    oder keine Verkaufsstelle über 400 m². -/
def verkaufsstellenErfuellt (jahr : Nat) (verkaufsstellenUeber400 mitMehrweg : Nat) : Option Bool :=
  match verkaufsstellenMindestanteil jahr with
  | none => none
  | some p => if verkaufsstellenUeber400 = 0 then none else some (decide (p * verkaufsstellenUeber400 ≤ 100 * mitMehrweg))

/-- § 14b Abs 4 Satz 1: Die Alternative: 25 % des Volumens über alle Kategorien als Mehrweg (Kreuzmultiplikation, `25 · gesamt ≤ 100 · mehrweg`, beide in derselben Einheit, etwa Litern). Ersetzt die Quoten nach Abs 3. -/
def alternativeVolumen (volumenGesamt volumenMehrweg : Nat) : Bool := decide (25 * volumenGesamt ≤ 100 * volumenMehrweg)

/-- § 14b Abs 6 Satz 1: Nachweis bis zum 15. März des Folgejahres (der Tag selbst ist noch rechtzeitig; Lesart: Kalendertag, keine Verschiebung). -/
def nachweisFrist (berichtsjahr : Nat) : Datum := ⟨berichtsjahr + 1, 3, 15⟩

/-- Der Nachweis ist rechtzeitig, wenn er spätestens am 15. März des Folgejahres übermittelt wird (Vergleich nach Tageszahl). -/
def nachweisRechtzeitig (berichtsjahr : Nat) (uebermittelt : Datum) : Bool :=
  decide (uebermittelt.toTag ≤ (nachweisFrist berichtsjahr).toTag)

/-- Die Quote je Kategorie. -/
theorem quote_kategorie :
    Kategorie.bier.quotePct = 15 ∧ Kategorie.wasser.quotePct = 15 ∧ Kategorie.saft.quotePct = 10 ∧
    Kategorie.erfrischung.quotePct = 10 ∧ Kategorie.milch.quotePct = 10 := by
  decide

/-- Der Mindestanteil der Verkaufsstellen nach Jahr: keiner vor 2024, 35 % (2024), 90 % (2025), 100 % ab 2026. -/
theorem verkaufsstellen_mindestanteil :
    verkaufsstellenMindestanteil 2023 = none ∧ verkaufsstellenMindestanteil 2024 = some 35 ∧
    verkaufsstellenMindestanteil 2025 = some 90 ∧ verkaufsstellenMindestanteil 2026 = some 100 ∧
    verkaufsstellenMindestanteil 2027 = some 100 := by
  decide

/-- Wer in einem Jahr ab 2024 die Quote einer Kategorie erreicht, erreicht sie auch mit mehr Mehrwegartikeln: Die Prüfung ist in der Zahl der Mehrwegartikel monoton (bei gleichem Gesamtangebot). -/
theorem quote_monoton (k : Kategorie) (g e m m' : Nat) (h : m ≤ m') (he : pruefeQuote k g e m = .erfuellt) :
    pruefeQuote k g e m' = .erfuellt := by
  unfold pruefeQuote at he ⊢
  by_cases h0 : bereinigteGesamtzahl k g e = 0
  · simp [h0] at he
  · by_cases h1 : k.quotePct * bereinigteGesamtzahl k g e ≤ 100 * m
    · have h2 : k.quotePct * bereinigteGesamtzahl k g e ≤ 100 * m' := Nat.le_trans h1 (Nat.mul_le_mul_left 100 h)
      simp [h0, h2]
    · simp [h0, h1] at he

/-- Ohne Mehrwegartikel ist bei mindestens einem angebotenen Artikel die Quote verfehlt: Die Mindestquote ist positiv. -/
theorem quote_ohne_mehrweg_verfehlt (k : Kategorie) (g e : Nat) (h : 0 < bereinigteGesamtzahl k g e) :
    pruefeQuote k g e 0 = .verfehlt := by
  have hq : 0 < k.quotePct := by cases k <;> decide
  have h2 : 0 < k.quotePct * bereinigteGesamtzahl k g e := Nat.mul_pos hq h
  unfold pruefeQuote
  have h3 : ¬ (bereinigteGesamtzahl k g e = 0) := by omega
  have h4 : ¬ (k.quotePct * bereinigteGesamtzahl k g e ≤ 100 * 0) := by omega
  simp [h3, h4]

/-- Die Bereinigung nützt dem Letztvertreiber: Zählt man kleine Einwegverpackungen nicht mit, ist die Quote in Wasser, Saft und Erfrischung leichter zu erreichen (Beispiel unten) und nie schwerer. -/
theorem bereinigung_nie_schwerer (k : Kategorie) (g e m : Nat) (h : pruefeQuote k g 0 m = .erfuellt) (hg : 0 < bereinigteGesamtzahl k g e) :
    pruefeQuote k g e m = .erfuellt := by
  have hb : bereinigteGesamtzahl k g e ≤ bereinigteGesamtzahl k g 0 := by
    unfold bereinigteGesamtzahl; split <;> omega
  unfold pruefeQuote at h ⊢
  have hne : ¬ (bereinigteGesamtzahl k g 0 = 0) := by omega
  have hne2 : ¬ (bereinigteGesamtzahl k g e = 0) := by omega
  by_cases h1 : k.quotePct * bereinigteGesamtzahl k g 0 ≤ 100 * m
  · have h2 : k.quotePct * bereinigteGesamtzahl k g e ≤ 100 * m := Nat.le_trans (Nat.mul_le_mul_left _ hb) h1
    simp [hne2, h2]
  · simp [hne, h1] at h

/-- Beispiel zur Bereinigung: Bei Wasser mit 40 Artikeln, davon 10 Einwegflaschen aus Kunststoff bis 0,5 l im Pfandbereich, und 5 Mehrwegartikeln: bereinigt 30 Artikel, Mindestanzahl 15 % · 30 = 4,5, also 5 Artikel: erfüllt. Ohne Bereinigung wären 15 % von 40 = 6 Artikel nötig: verfehlt.
    Bei Bier zählt nichts ab: 40 Artikel, 5 Mehrweg: 6 nötig, verfehlt. Keine Artikel: `keineArtikel`. -/
theorem bereinigung_kleinpfand :
    pruefeQuote .wasser 40 10 5 = .erfuellt ∧ pruefeQuote .wasser 40 0 5 = .verfehlt ∧
    pruefeQuote .bier 40 10 5 = .verfehlt ∧ pruefeQuote .milch 0 0 0 = .keineArtikel := by
  decide

/-- Beispiele zum Anteil der Verkaufsstellen: 20 Verkaufsstellen über 400 m²; 2024 sind 7 (35 %) genug, 6 nicht; 2025 sind 18 (90 %) genug, 17 nicht; 2026 braucht es alle 20. Vor 2024 und ohne große Verkaufsstellen: keine Aussage. -/
theorem verkaufsstellen_beispiele :
    verkaufsstellenErfuellt 2024 20 7 = some true ∧ verkaufsstellenErfuellt 2024 20 6 = some false ∧
    verkaufsstellenErfuellt 2025 20 18 = some true ∧ verkaufsstellenErfuellt 2025 20 17 = some false ∧
    verkaufsstellenErfuellt 2026 20 20 = some true ∧ verkaufsstellenErfuellt 2026 20 19 = some false ∧
    verkaufsstellenErfuellt 2023 20 0 = none ∧ verkaufsstellenErfuellt 2026 0 0 = none := by
  decide

/-- Die Alternative: 25 % des Volumens genügen genau bei 250 000 von 1 000 000 Litern, 249 999 nicht. -/
theorem alternative_volumen :
    alternativeVolumen 1000000 250000 = true ∧ alternativeVolumen 1000000 249999 = false := by
  decide

/-- Die Grenze liegt in § 14b Abs 2 und § 13q verschieden: Eine Verkaufsstelle mit genau 400 m² zählt nicht für § 14b Abs 2 (nur „über 400 m²“) und gehört doch nicht zu den „weniger als 400 m²“, für die § 13q die Auszeichnung erlässt:
    Ein Letztvertreiber, der nur Standorte mit genau 400 m² betreibt, ist nach dem Wortlaut des § 13q nicht ausgenommen. -/
theorem grenze_400_unterschied :
    verkaufsstelleZaehlt 400 = false ∧ verkaufsstelleZaehlt 401 = true ∧
    auszeichnungAusgenommen [399, 399] = true ∧ auszeichnungAusgenommen [400] = false ∧ auszeichnungAusgenommen [399, 400] = false := by
  decide

/-- Nachweis: Für das Berichtsjahr 2026 bis zum 15. März 2027: am 15. März rechtzeitig, am 16. März nicht. -/
theorem nachweis_beispiel :
    nachweisFrist 2026 = ⟨2027, 3, 15⟩ ∧ nachweisRechtzeitig 2026 ⟨2027, 3, 15⟩ = true ∧ nachweisRechtzeitig 2026 ⟨2027, 3, 16⟩ = false := by
  decide +kernel

end AustrianLawLean.AWG.Mehrweg
