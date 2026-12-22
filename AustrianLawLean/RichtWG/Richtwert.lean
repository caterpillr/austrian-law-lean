import AustrianLawLean.MRG.Wertsicherung

/-!
# Richtwertgesetz: Normwohnung, Richtwerte je Bundesland und Valorisierung (§§ 1, 2, 5 RichtWG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Richtwertgesetz § 1 (`NOR40022132`), § 2
(`NOR12037194`), § 5 (`NOR40273703`); Kundmachung „Richtwerte nach dem Richtwertgesetz ab 1.4.2023“,
BGBl. II Nr. 81/2023, Art. 1 (`NOR40251861`). Gesetzesnummer des Richtwertgesetzes 10003166, der
Kundmachung 20012215.

Zitate:
* **§ 1 Abs 1 RichtWG:** „Der Richtwert ist jener Betrag, der für die mietrechtliche Normwohnung (§ 2)
  festgesetzt ist. Er bildet die Grundlage für die Berechnung des angemessenen Hauptmietzinses nach
  § 16 Abs. 2 MRG.“
* **§ 2 Abs 1 RichtWG:** „Die mietrechtliche Normwohnung ist eine Wohnung mit einer Nutzfläche zwischen
  30 Quadratmeter und 130 Quadratmeter in brauchbarem Zustand, die aus Zimmer, Küche (Kochnische),
  Vorraum, Klosett und einer dem zeitgemäßen Standard entsprechenden Badegelegenheit (Baderaum oder
  Badenische) besteht, über eine Etagenheizung oder eine gleichwertige stationäre Heizung verfügt und in
  einem Gebäude mit ordnungsgemäßem Erhaltungszustand auf einer Liegenschaft mit durchschnittlicher Lage
  (Wohnumgebung) gelegen ist.“
* **§ 2 Abs 2 Satz 2 RichtWG:** „Ordnungsgemäß ist der Erhaltungszustand des Gebäudes jedenfalls dann
  nicht, wenn im Zeitpunkt der Vermietung Erhaltungsarbeiten im Sinn des § 3 Abs. 3 Z 2 MRG anstehen.“
* **§ 5 Abs 1 RichtWG** (Auszug, wörtlich): „Für den Zeitraum vom 1. April 2019 bis zum 31. März 2022
  gelten folgende Richtwerte: 1. für das Bundesland Burgenland 5,30 Euro 2. für das Bundesland Kärnten
  6,80 Euro 3. für das Bundesland Niederösterreich 5,96 Euro 4. für das Bundesland Oberösterreich
  6,29 Euro 5. für das Bundesland Salzburg 8,03 Euro 6. für das Bundesland Steiermark 8,02 Euro 7. für
  das Bundesland Tirol 7,09 Euro 8. für das Bundesland Vorarlberg 8,92 Euro 9. für das Bundesland Wien
  5,81 Euro.“
* **§ 5 Abs 2 RichtWG** (Auszug, wörtlich): „Am 1. April 2026 und sodann jährlich vermindern oder
  erhöhen sich die Richtwerte gegenüber dem jeweils letzten Änderungszeitpunkt in dem Maß, das der
  durchschnittlichen Veränderung des Verbraucherpreisindex 2010 oder des an seine Stelle tretenden Index
  in dem dem Valorisierungszeitpunkt vorangegangenen Jahr entspricht. Die durchschnittliche Veränderung
  des Verbraucherpreisindex ergibt sich aus dem Vergleich der aufeinanderfolgenden Jahresdurchschnittswerte.
  Am 1. April 2026 können sich die Richtwerte aber um nicht mehr als ein Prozent und am 1. April 2027 um
  nicht mehr als zwei Prozent gegenüber dem jeweils letzten Änderungszeitpunkt erhöhen. Ab dem 1. April
  2028 ist jeweils dann, wenn die durchschnittliche jährliche Veränderung des Verbraucherpreisindex 2010
  oder des an seine Stelle tretenden Index in dem dem Valorisierungszeitpunkt vorangegangenen Jahr drei
  Prozent übersteigt, der drei Prozentpunkte übersteigende Teil nur zur Hälfte zu berücksichtigen. Bei
  der Berechnung der neuen Richtwerte sind Beträge, die einen halben Cent nicht übersteigen, auf den
  nächstniedrigeren ganzen Cent abzurunden und Beträge, die einen halben Cent übersteigen, auf den
  nächsthöheren ganzen Cent aufzurunden. Die neuen Beträge gelten jeweils ab dem 1. April des
  betreffenden Jahres. Die Bundesanstalt Statistik Österreich hat die geänderten Richtwerte und den
  Zeitpunkt, in dem die Richtwertänderung mietrechtlich wirksam wird, auf ihrer Website zu
  veröffentlichen.“
* **Kundmachung BGBl. II Nr. 81/2023, Art. 1 Z 9** (Auszug, wörtlich): „9. Bundesland Wien: Neuer
  Richtwert (gültig ab 1.4.2023): 6,67 Euro“. Die Richtwerte der anderen Länder nach Z 1 bis 8 stehen
  im Modell in `richtwertAb2023` und sind dort in den Docstrings einzeln belegt.

## Rechtsprechung

Abgefragt: `ris.py judikatur "RichtWG §2"` (Justiz).
* **OGH RS0111204** (`ECLI:AT:OGH0002:1998:RS0111204`): »Die durchschnittliche Lage ist nach der
  allgemeinen Verkehrsauffassung und der Erfahrung des täglichen Lebens zu beurteilen, wobei eine Lage in
  einem sogenannten Gründerzeitviertel höchstens als durchschnittlich einzustufen ist.« Das Modell
  behandelt die Lage deshalb als Parameter (`lageDurchschnittlich`).
* **OGH RS0113014** (`ECLI:AT:OGH0002:2000:RS0113014`): Keine verfassungsrechtlichen Bedenken gegen
  § 16 Abs 4 MRG in Verbindung mit § 2 Abs 3 RichtWG wegen der unbestimmten Begriffe; es ist Sache der
  Rechtsprechung, sie zu konkretisieren.

## Befunde

* **Das RIS kennt nur die Richtwerte bis 1. April 2023; die ab 1. April 2026 stehen in der Verlautbarung der Statistik Austria.** § 5 Abs 2 RichtWG nennt Änderungen am 1. April
  2022 und 2023 und dann erst wieder am 1. April 2026 („Am 1. April 2026 und sodann jährlich“); für den
  1. April 2024 und 2025 sieht der Wortlaut keine Änderung vor. Die Richtwerte von 2023 gelten daher bis
  31. März 2026 (`veraenderung 2024 _ = 0`, `veraenderung 2025 _ = 0`). Die geänderten Richtwerte ab
  1. April 2026 verlautbart nach § 5 Abs 2 letzter Satz RichtWG die Statistik Österreich auf ihrer
  Website, nicht das Bundesgesetzblatt. Das Modell führt `richtwertAb2023` als letzte im RIS
  stehende Kundmachung, `richtwertAb2026` nach der Verlautbarung ‚Valorisierung nach dem Richtwertgesetz und dem Mietrechtsgesetz‘
  (https://www.statistik.at/fileadmin/pages/2114/VOe_Richtwerte_Kategoriemieten_20260401.pdf,
  abgerufen am 22. Dezember 2026) und rechnet die Valorisierung nach Gesetz als Funktion (`richtwertNeu`). Die neuen Werte
  sind in jedem Land die alten plus ein Prozent, gerundet (`richtwerte_ab2026_valorisiert`).
* **Die Valorisierung steigt 2026 und 2027 begrenzt, ab 2028 mit Halbierung über drei Prozent:**
  `richtwert_2026_hoechstens_ein_prozent`, `richtwert_2027_hoechstens_zwei_prozent` (jeweils für jede
  Indexveränderung, die Obergrenze „gegenüber dem jeweils letzten Änderungszeitpunkt“ gilt für den
  Anstieg; sinkt der Index, sinkt der Richtwert).
* **Der Richtwert ist von 2019 auf 2023 in jedem Bundesland gestiegen:** `richtwerte_2023_ueber_2019`.
* **Normwohnung und Abweichungen decken sich:** `normwohnung_gdw_keine_abweichung`.

## Nicht modelliert

* Die Ermittlung der Richtwerte aus Grund- und Baukosten (§ 3 RichtWG, Kostenanteile der Kundmachung),
  die Kundmachung durch Verordnung (§§ 1 Abs 2, 4) und der Beirat (§ 7).
* Die Werte ab 1. April 2027 (noch nicht verlautbart). Für 2024 und 2025 gibt es keine
  Änderung (siehe Befunde).
* Die Wendung „zwischen 30 Quadratmeter und 130 Quadratmeter“ ist im Modell einschließlich der Grenzen gelesen
  (`30 ≤ m² ≤ 130`); der Wortlaut sagt nichts zu den Randwerten.
* Die Umstände der Lage (§ 2 Abs 3 RichtWG, Gründerzeitviertel) und des Erhaltungszustands (§ 2 Abs 2)
  sind Parameter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 5 RichtWG, BGBl. II Nr. 81/2023, OGH RS0111204 | `richtwert_2026_hoechstens_ein_prozent`, `richtwert_2027_hoechstens_zwei_prozent`, `richtwerte_2023_ueber_2019`, `richtwerte_ab2026_valorisiert`, `normwohnung_gdw_keine_abweichung`

namespace AustrianLawLean.RichtWG.Richtwert

open MRG.Wertsicherung

/-- Die neun Bundesländer (für die Richtwerte nach § 1 Abs 2 RichtWG). -/
inductive Bundesland
  | burgenland | kaernten | niederoesterreich | oberoesterreich | salzburg
  | steiermark | tirol | vorarlberg | wien
  deriving DecidableEq, Repr

/-- Alle Bundesländer, für Aussagen über jedes Land. -/
def Bundesland.alle : List Bundesland :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg,
   .steiermark, .tirol, .vorarlberg, .wien]

/-- § 5 Abs 1 RichtWG: Richtwert für den Zeitraum 1. April 2019 bis 31. März 2022 in Cent je Quadratmeter
    Nutzfläche und Monat (Burgenland 5,30 Euro bis Wien 5,81 Euro). -/
def richtwertAb2019 : Bundesland → Nat
  | .burgenland => 530
  | .kaernten => 680
  | .niederoesterreich => 596
  | .oberoesterreich => 629
  | .salzburg => 803
  | .steiermark => 802
  | .tirol => 709
  | .vorarlberg => 892
  | .wien => 581

/-- Kundmachung BGBl. II Nr. 81/2023 Art. 1: Richtwert ab 1. April 2023 in Cent je Quadratmeter
    Nutzfläche und Monat. Z 1 Burgenland 6,09 Euro, Z 2 Kärnten 7,81 Euro, Z 3 Niederösterreich
    6,85 Euro, Z 4 Oberösterreich 7,23 Euro, Z 5 Salzburg 9,22 Euro, Z 6 Steiermark 9,21 Euro, Z 7 Tirol
    8,14 Euro, Z 8 Vorarlberg 10,25 Euro, Z 9 Wien 6,67 Euro. Das ist die letzte im RIS kundgemachte
    Fassung; sie galt bis 31. März 2026, seither `richtwertAb2026`. -/
def richtwertAb2023 : Bundesland → Nat
  | .burgenland => 609
  | .kaernten => 781
  | .niederoesterreich => 685
  | .oberoesterreich => 723
  | .salzburg => 922
  | .steiermark => 921
  | .tirol => 814
  | .vorarlberg => 1025
  | .wien => 667

/-- Richtwert ab 1. April 2026 in Cent je Quadratmeter Nutzfläche und Monat nach der Verlautbarung der Statistik Austria
    (§ 5 Abs 2 letzter Satz RichtWG), https://www.statistik.at/fileadmin/pages/2114/VOe_Richtwerte_Kategoriemieten_20260401.pdf,
    abgerufen am 22. Dezember 2026: Burgenland 6,15, Kärnten 7,89, Niederösterreich 6,92, Oberösterreich 7,30, Salzburg 9,31,
    Steiermark 9,30, Tirol 8,22, Vorarlberg 10,35, Wien 6,74 Euro. -/
def richtwertAb2026 : Bundesland → Nat
  | .burgenland => 615
  | .kaernten => 789
  | .niederoesterreich => 692
  | .oberoesterreich => 730
  | .salzburg => 931
  | .steiermark => 930
  | .tirol => 822
  | .vorarlberg => 1035
  | .wien => 674

/-- Eine Wohnung mit den Merkmalen der mietrechtlichen Normwohnung (§ 2 Abs 1 RichtWG). -/
structure Wohnung where
  /-- Nutzfläche in ganzen Quadratmetern. -/
  nutzflaecheM2 : Nat
  /-- In brauchbarem Zustand. -/
  brauchbar : Bool := true
  /-- Besteht aus Zimmer, Küche (Kochnische), Vorraum, Klosett und zeitgemäßer Badegelegenheit. -/
  ausstattungKomplett : Bool := true
  /-- Etagenheizung oder gleichwertige stationäre Heizung. -/
  stationaereHeizung : Bool := true
  /-- Anstehende Erhaltungsarbeiten im Sinn des § 3 Abs 3 Z 2 MRG im Zeitpunkt der Vermietung
      (dann ist der Erhaltungszustand nach § 2 Abs 2 Satz 2 nicht ordnungsgemäß). -/
  erhaltungsarbeitenAnstehend : Bool := false
  /-- Liegenschaft mit durchschnittlicher Lage (Wohnumgebung), § 2 Abs 3 (Parameter). -/
  lageDurchschnittlich : Bool := true
  deriving DecidableEq, Repr

/-- Die Merkmale, in denen eine Wohnung von der Normwohnung abweichen kann. -/
inductive Abweichung
  | nutzflaeche | nichtBrauchbar | ausstattung | heizung | erhaltungszustand | lage
  deriving DecidableEq, Repr

/-- § 2 Abs 1 RichtWG: Ist die Wohnung eine mietrechtliche Normwohnung? Nutzfläche zwischen 30 und
    130 Quadratmetern (einschließlich), brauchbar, vollständig ausgestattet, stationäre Heizung,
    Gebäude im ordnungsgemäßen Erhaltungszustand (keine anstehenden Erhaltungsarbeiten), durchschnittliche
    Lage. -/
def istNormwohnung (w : Wohnung) : Bool :=
  30 ≤ w.nutzflaecheM2 && w.nutzflaecheM2 ≤ 130 && w.brauchbar && w.ausstattungKomplett &&
    w.stationaereHeizung && !w.erhaltungsarbeitenAnstehend && w.lageDurchschnittlich

/-- Die Abweichungen einer Wohnung von der Normwohnung (jede löst einen Zu- oder Abschlag nach § 16
    Abs 2 MRG aus oder spricht gegen die Anwendung des Richtwerts). -/
def abweichungen (w : Wohnung) : List Abweichung :=
  (if 30 ≤ w.nutzflaecheM2 && w.nutzflaecheM2 ≤ 130 then [] else [.nutzflaeche]) ++
  (if w.brauchbar then [] else [.nichtBrauchbar]) ++
  (if w.ausstattungKomplett then [] else [.ausstattung]) ++
  (if w.stationaereHeizung then [] else [.heizung]) ++
  (if w.erhaltungsarbeitenAnstehend then [.erhaltungszustand] else []) ++
  (if w.lageDurchschnittlich then [] else [.lage])

/-- § 5 Abs 2 RichtWG: Veränderung des Richtwerts am 1. April `jahr` bei einer durchschnittlichen
    Veränderung des Verbraucherpreisindex im Vorjahr um `bp` Hundertstel Prozent. Am 1. April 2026
    höchstens plus 1 Prozent, am 1. April 2027 höchstens plus 2 Prozent, ab 1. April 2028 wird der
    drei Prozent übersteigende Teil nur zur Hälfte berücksichtigt. Am 1. April 2024 und 2025 sieht § 5
    Abs 2 keine Änderung vor (Veränderung 0). -/
def veraenderung (jahr : Nat) (bp : Int) : Int :=
  if jahr == 2024 || jahr == 2025 then 0
  else if jahr == 2026 then min bp 100
  else if jahr == 2027 then min bp 200
  else if 2028 ≤ jahr then halbierung bp
  else bp

/-- § 5 Abs 2 RichtWG: Neuer Richtwert in Cent am 1. April `jahr`, gerundet auf den ganzen Cent (halber
    Cent wird abgerundet). -/
def richtwertNeu (alt : Nat) (jahr : Nat) (bp : Int) : Nat :=
  valorisiere alt (veraenderung jahr bp)

/-! ## Sätze -/

/-- § 5 Abs 2 RichtWG: Am 1. April 2026 steigt der Richtwert um höchstens ein Prozent, wie hoch der
    Index im Vorjahr auch stieg. -/
theorem richtwert_2026_hoechstens_ein_prozent (bp : Int) : veraenderung 2026 bp ≤ 100 := by
  unfold veraenderung; simp; omega

/-- § 5 Abs 2 RichtWG: Am 1. April 2027 steigt der Richtwert um höchstens zwei Prozent. -/
theorem richtwert_2027_hoechstens_zwei_prozent (bp : Int) : veraenderung 2027 bp ≤ 200 := by
  unfold veraenderung; simp; omega

/-- Von 2019 auf 2023 ist der Richtwert in jedem Bundesland gestiegen. -/
theorem richtwerte_2023_ueber_2019 :
    ∀ b ∈ Bundesland.alle, richtwertAb2019 b < richtwertAb2023 b := by
  decide

/-- Die verlautbarten Richtwerte ab 1. April 2026 sind in jedem Bundesland die von 2023, um ein Prozent erhöht und auf
    ganze Cent gerundet (§ 5 Abs 2 RichtWG: Deckel von einem Prozent, halber Cent ab). -/
theorem richtwerte_ab2026_valorisiert :
    ∀ b ∈ Bundesland.alle, richtwertAb2026 b = valorisiere (richtwertAb2023 b) 100 := by
  decide

/-- § 2 Abs 1 RichtWG: Eine Wohnung ist genau dann Normwohnung, wenn sie in keinem Merkmal abweicht. -/
theorem normwohnung_gdw_keine_abweichung (w : Wohnung) :
    istNormwohnung w = true ↔ abweichungen w = [] := by
  obtain ⟨f, a, b, c, d, e⟩ := w
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
    simp [istNormwohnung, abweichungen] <;> omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Die Wiener Richtwerte: 5,81 Euro (ab 2019), 6,67 Euro (ab 2023); Burgenland 6,09 Euro. -/
theorem beispiel_wien :
    richtwertAb2019 .wien = 581 ∧ richtwertAb2023 .wien = 667 ∧ richtwertAb2023 .burgenland = 609 := by
  decide

/-- Eine Wohnung mit 60 m² und allen Merkmalen ist Normwohnung. Ohne stationäre Heizung, mit
    anstehenden Erhaltungsarbeiten oder mit 29 bzw. 131 m² ist sie es nicht. -/
theorem beispiel_normwohnung :
    istNormwohnung { nutzflaecheM2 := 60 } = true ∧
    istNormwohnung { nutzflaecheM2 := 60, stationaereHeizung := false } = false ∧
    istNormwohnung { nutzflaecheM2 := 60, erhaltungsarbeitenAnstehend := true } = false ∧
    istNormwohnung { nutzflaecheM2 := 29 } = false ∧
    istNormwohnung { nutzflaecheM2 := 131 } = false ∧
    abweichungen { nutzflaecheM2 := 60, lageDurchschnittlich := false } = [.lage] := by
  decide

/-- Valorisierung des Wiener Richtwerts von 6,67 Euro: Bei 3,6 Prozent Index am 1. April 2026 höchstens
    plus 1 Prozent (6,74 Euro: 667 mal 1,01 = 673,67, aufgerundet auf 674 Cent); am 1. April 2027 bei
    1,5 Prozent plus 1,5 Prozent, ab 2028 bei 5 Prozent nur 4 Prozent (3 plus die Hälfte von 2). -/
theorem beispiel_valorisierung :
    richtwertNeu 667 2026 360 = 674 ∧ veraenderung 2027 150 = 150 ∧ veraenderung 2027 450 = 200 ∧
    veraenderung 2028 500 = 400 ∧ richtwertNeu 667 2026 (-200) = 654 ∧
    veraenderung 2024 400 = 0 ∧ veraenderung 2025 (-100) = 0 ∧ richtwertNeu 667 2025 360 = 667 := by
  decide

end AustrianLawLean.RichtWG.Richtwert
