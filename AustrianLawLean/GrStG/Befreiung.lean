import AustrianLawLean.GrStG.Steuer

/-!
# Grundsteuer: Steuergegenstand und Befreiungen (§§ 1 bis 5, 8, 21, 22, 23 GrStG 1955)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Grundsteuergesetz 1955,
Gesetzesnummer 10003845: § 1 (`NOR12042533`), § 2 (`NOR40100995`), § 2a (`NOR12042535`), § 3
(`NOR40118950`), § 4 (`NOR40118951`), § 5 (`NOR12042538`), § 8 (`NOR12042541`), § 18 (`NOR40019018`), § 21 (`NOR12048895`),
§ 22 (`NOR40263134`), § 23 (`NOR12042556`). Der Steuermessbetrag steht in `GrStG/Steuer.lean`.

Zitate (mit Auslassungen):
* **§ 1 Abs 1:** „Der Grundsteuer unterliegt der inländische Grundbesitz. Grundbesitz ist: 1. Das land- und
  forstwirtschaftliche Vermögen (§§ 29 bis 50 des Bewertungsgesetzes 1955); 2. das Grundvermögen
  (§§ 51 bis 56 des Bewertungsgesetzes 1955); 3. das Betriebsvermögen, soweit es in Betriebsgrundstücken
  besteht (§ 60 des Bewertungsgesetzes 1955).“
* **§ 1 Abs 2:** „Steuergegenstände sind, soweit sie sich auf das Inland erstrecken: 1. Die land- und
  forstwirtschaftlichen Betriebe (§§ 30, 46 und 48 bis 50 des Bewertungsgesetzes 1955). Den land- und
  forstwirtschaftlichen Betrieben stehen die im § 60 Abs. 1 Z 2 des Bewertungsgesetzes 1955
  bezeichneten Betriebsgrundstücke gleich; 2. die Grundstücke (§ 51 des Bewertungsgesetzes 1955). Den
  Grundstücken stehen die im § 60 Abs. 1 Z 1 des Bewertungsgesetzes 1955 bezeichneten Betriebsgrundstücke
  gleich.“
* **§ 2:** „Keine Grundsteuer ist zu entrichten für: 1. Grundbesitz a) des Bundes, eines Landes, einer
  Gemeinde oder eines Gemeindeverbandes, wenn der Grundbesitz vom Eigentümer für einen öffentlichen
  Dienst oder Gebrauch benutzt wird (§ 6), b) der Österreichischen Bundesbahnen, der für ihre Betriebs- oder
  Verwaltungszwecke benutzt wird. Die Befreiung beschränkt sich bei dem Grundbesitz, der für
  Betriebszwecke benutzt wird, auf die Hälfte der an sich zu entrichtenden Steuer; 2. Grundbesitz a) der
  Österreichischen Gesellschaft vom Roten Kreuz und der ihr angeschlossenen Verbände, wenn der
  Grundbesitz vom Eigentümer für seine Aufgaben benutzt wird, b) eines Landes-Feuerwehrverbandes und der
  ihm angeschlossenen Freiwilligen Feuerwehren, wenn der Grundbesitz vom Eigentümer für Aufgaben der
  Feuerwehr benutzt wird; […] 4. Grundbesitz eines Sportvereines, der von ihm für sportliche Zwecke
  benutzt wird (§ 7). Nicht begünstigt sind jedoch a) Sportvereine, deren Aufwendungen erheblich über das
  zur Durchführung ihrer sportlichen Zwecke erforderliche Maß hinausgehen, b) Vereine die den Sport
  gewerbsmäßig betreiben (Berufssport); 5. a) Grundbesitz, der dem Gottesdienst einer gesetzlich
  anerkannten Kirche oder Religionsgesellschaft gewidmet ist, […] 8. Grundbesitz, der für Zwecke einer
  Krankenanstalt gemäß §§ 1 und 2 des Krankenanstaltengesetzes, BGBl. Nr. 1/1957, benutzt wird, wenn die
  Krankenanstalt gemäß §§ 34 bis 36 der Bundesabgabenordnung, BGBl. Nr. 194/1961, als gemeinnützig
  anzusehen ist. […] 9. a) die dem öffentlichen Verkehr dienenden Straßen, Wege, Plätze, Brücken,
  künstlichen Wasserläufe, Häfen und Schienenwege“
* **§ 2a Abs 1:** „Steht der Steuergegenstand im Miteigentum von Körperschaften, Personen,
  Personenvereinigungen oder Vermögensmassen, die nicht alle als begünstigte Eigentümer im Sinne dieses
  Bundesgesetzes anzusehen sind, ist der Grundbesitz von der Entrichtung der Grundsteuer nicht zu
  befreien.“
* **§ 3 Abs 1 Satz 1:** „Grundbesitz, der Wohnzwecken dient, ist nicht als für einen der nach § 2
  begünstigten Zwecke benutzt anzusehen; dies gilt auch für die zugehörigen Hofräume und Hausgärten.“
* **§ 4 Abs 1 bis 3:** „Die Befreiung tritt nur ein, wenn der Steuergegenstand für die in den §§ 2 und
  3 bezeichneten Zwecke unmittelbar benutzt wird. (2) Dient der Steuergegenstand auch anderen Zwecken
  und wird für die steuerbegünstigten Zwecke ein räumlich abgegrenzter Teil des Steuergegenstandes
  benutzt, so ist nur dieser Teil befreit. (3) Dient der Steuergegenstand oder ein Teil des
  Steuergegenstandes sowohl steuerbegünstigten als auch anderen Zwecken, ohne daß eine räumliche
  Abgrenzung für die verschiedenen Zwecke möglich ist, so ist der Steuergegenstand oder der Teil nur
  befreit, wenn die steuerbegünstigten Zwecke überwiegen.“
* **§ 5 Satz 1:** „Die Voraussetzungen für die Steuerbefreiung sind nur dann als erfüllt anzusehen, wenn
  anzunehmen ist, daß die im Gesetz bestimmten Voraussetzungen wenigstens auf die Dauer von zwölf
  Monaten vorliegen werden.“
* **§ 8 Abs 1 und 2:** „Land- und forstwirtschaftlich genutzter Grundbesitz ist auch dann steuerpflichtig,
  wenn er einem der in § 2 bezeichneten Zwecke unmittelbar dient. (2) Die Einschränkung der
  Steuerbefreiung nach Abs. 1 gilt nicht: 1. Für land- und forstwirtschaftlich genutzten Grundbesitz,
  der Lehr- oder Versuchszwecken dient und dessen Fläche 10 Hektar nicht übersteigt. […] 2. für
  Grundbesitz, der unter § 2 Z 9 fällt.“
* **§ 21 Abs 3 lit b:** „Die Fortschreibungsveranlagung gilt […] b) in den Fällen des Abs. 2 erster Satz
  von dem Kalenderjahr an, das dem Eintritt oder Wegfall des Steuerbefreiungsgrundes folgt“
* **§ 22 Abs 4:** „Die Nachveranlagung gilt in den Fällen des Abs. 3 vom Beginn des auf den Wegfall des
  Befreiungsgrundes folgenden Kalenderjahres.“
* **§ 23 Abs 1:** „Die Steuerpflicht für den ganzen Steuergegenstand fällt weg, wenn dieser untergeht
  oder für ihn ein Befreiungsgrund eintritt. Bei Wegfall der Steuerpflicht für den ganzen
  Steuergegenstand ist die Steuer bis zum Schluß des laufenden Kalenderjahres zu entrichten.“
* **§ 18 Abs 4 (Steuer.lean):** „Für Grundbesitz, der für Betriebszwecke der Österreichischen
  Bundesbahnen benutzt wird und nach § 2 Z 1 lit. b von der Hälfte der an sich zu entrichtenden
  Grundsteuer befreit ist, ist die Steuerbefreiung in der Weise durchzuführen, daß der Steuermeßbetrag
  nur zur Hälfte festgesetzt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GrStG §2" --gericht Vwgh` (46 Treffer; gelesen die ersten zehn).
* **VwGH 2008/16/0128** (16. Dezember 2010, `ECLI:AT:VWGH:2010:2008160128.X01`): „Nach § 8 GrStG ist
  land- und forstwirtschaftlich genutzter Grundbesitz - abgesehen von den in Abs. 2 genannten Fällen -
  auch dann als steuerpflichtig zu behandeln, wenn er einem der in § 2 bezeichneten Zwecke unmittelbar
  dient.“ Das Modell setzt das als Versagungsgrund `landForstNutzung` um.
* **VwGH 2008/16/0128** (`ECLI:AT:VWGH:2010:2008160128.X02`): bei gemischt genutztem Grundbesitz ohne
  räumliche Abgrenzung sei „zunächst zu prüfen, ob der begünstigte Zweck überwiegt“ (§ 4 Abs 3); dann
  komme bei land- und forstwirtschaftlicher Nutzung eine Befreiung nicht in Betracht (§ 8). Das Modell
  prüft die beiden Fragen getrennt (`mischnutzung`, `befreiung`).
* **VwGH Ro 2020/16/0043** (27. November 2020, `ECLI:AT:VWGH:2020:RO2020160043.J03`): § 2 Z 9 lit a zähle
  Arten von Flächen explizit auf; eine Befreiung „ökologischer Ausgleichsflächen“ käme nur im Wege einer
  analogen Anwendung in Betracht. Das Modell kennt deshalb nur die Verkehrsflächen als Grund
  `verkehrsflaeche`.
* **VwGH 99/16/0091** (19. September 2001, `ECLI:AT:VWGH:2001:1999160091.X02`): bei § 2 Z 3 lit b müsse
  „in jedem Fall ein (nicht notwendigerweise ausschliesslich und unmittelbar) mildtätiger Zweck
  verfolgt werden“. Das Modell hat hierfür nur den Parameter `koerperschaftMildtaetig`.

## Befunde

* **Wohnen ist nie begünstigt (`wohnen_nie_befreit`):** Dient der Grundbesitz Wohnzwecken und ist keine
  der Ausnahmen des § 3 Abs 1 Z 1 bis 6 erfüllt, ist er nicht befreit, gleich welcher Grund nach § 2
  behauptet wird.
* **Land- und Forstwirtschaft bleibt steuerpflichtig (`landforst_nie_befreit`):** Wird der Grund
  land- und forstwirtschaftlich genutzt und gilt keine Ausnahme nach § 8 Abs 2, gibt es keine Befreiung.
* **Bundesbahn-Betrieb höchstens zur Hälfte (`bundesbahn_betrieb_nie_voll`):** Für Betriebszwecke der
  ÖBB ist die Befreiung nie voll, `messbetrag_bundesbahn` zeigt die Halbierung des Messbetrags.
* **Zwölf Monate zählen (`dauer_unter_12_nie_befreit`):** Wird erwartet, dass die Voraussetzungen
  weniger als zwölf Monate bestehen, gibt es keine Befreiung.
* **Folgejahr (`befreit_erst_ab_folgejahr`, `pflichtig_erst_ab_folgejahr`):** Tritt der Befreiungsgrund
  im Jahr 2027 ein, ist für 2027 noch Steuer zu entrichten, ab 2028 nicht mehr; fällt er 2030 weg,
  ist 2030 noch befreit und ab 2031 wieder Steuer zu zahlen.
* **Überwiegen entscheidet (`mischnutzung_ohne_abgrenzung`):** Ohne räumliche Abgrenzung ist der
  Steuergegenstand nur befreit, wenn die begünstigten Zwecke überwiegen (hier: mehr Gewicht als die
  anderen); mit Abgrenzung ist nur der benutzte Teil befreit.

**Annahmen:** Die Tatbestände sind nur in Auswahl modelliert; dass der Begünstigte Eigentümer ist, prüft das
Modell nicht (§ 2 Z 2 und 4 sprechen vom Grundbesitz des Roten Kreuzes und „eines Sportvereines“, Z 2 vom
Benutzen „vom Eigentümer“); für einen an den Verein verpachteten Grund ist die Befreiung nach dem Wortlaut nicht eröffnet, der
Aufrufer muss das über die Parameter ausschließen; ob die Voraussetzungen im Einzelnen
vorliegen (Eigentümer, Zweck, Gemeinnützigkeit), steht in den Parametern der Konstruktoren von `Grund`. Das
„Überwiegen“ des § 4 Abs 3 wird als größeres Gewicht (etwa Nutzfläche) verstanden; das Gesetz sagt das
Maß nicht.

## Nicht modelliert

* Befreiungen § 2 Z 3 lit a, Z 5 lit b bis d, Z 6, Z 7 (Unterricht, Erziehung, Wissenschaft), Z 9 lit b
  bis e, Z 11 (internationale Organisationen), § 3 Abs 1 Z 1 bis 6 und Abs 2 im Einzelnen (nur als
  Bool `wohnAusnahme`), § 6 (öffentlicher Dienst im Einzelnen), § 7 (Sportanlagen), § 8 Abs 2 Z 1 im
  Einzelnen (Lehr- und Versuchszwecke, 10 Hektar nur Parameter `landForstAusnahme`).
* Begriff der Gemeinnützigkeit und Mildtätigkeit (§§ 34 bis 37 BAO), Antrags- und Bekanntgabeverfahren.
* Umfang der Teilbefreiung bei räumlicher Abgrenzung in Zahlen (§ 4 Abs 2 sagt nur „dieser Teil“), die
  Aufteilung des Einheitswertes; § 4 Abs 4 und 5, § 2a Abs 2 im Einzelnen (nur als Bool).
* Fortschreibungs- und Nachveranlagung im Verfahren (§§ 21, 22 im Übrigen); nur der Zeitpunkt, ab dem
  die Befreiung wirkt oder wegfällt (Kalenderjahr als Zahl, ohne unterjährige Fälle).
* Das Bewertungsgesetz 1955 (Einheitswert, Betriebsgrundstücke) und die Reform der Grundsteuer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GrStG.Befreiung

open AustrianLawLean.GrStG.Steuer

/-- Arten von Grundbesitz (§ 1 Abs 1 GrStG). -/
inductive Grundbesitz where
  /-- Land- und forstwirtschaftliches Vermögen, Betrieb (§ 1 Abs 1 Z 1, Abs 2 Z 1). -/
  | landForstBetrieb
  /-- Grundvermögen, Grundstück (§ 1 Abs 1 Z 2, Abs 2 Z 2). -/
  | grundvermoegen
  /-- Betriebsgrundstück nach § 60 Abs 1 Z 2 BewG, gleichgestellt dem land- und forstwirtschaftlichen
      Betrieb (§ 1 Abs 2 Z 1 Satz 2). -/
  | betriebsgrundstueckLuF
  /-- Betriebsgrundstück nach § 60 Abs 1 Z 1 BewG, gleichgestellt dem Grundstück
      (§ 1 Abs 2 Z 2 Satz 2). -/
  | betriebsgrundstueckGrund
  deriving DecidableEq, Repr

/-- Zählt der Steuergegenstand als land- und forstwirtschaftlicher Betrieb (§ 1 Abs 2 Z 1)? -/
def Grundbesitz.alsBetrieb : Grundbesitz → Bool
  | .landForstBetrieb | .betriebsgrundstueckLuF => true
  | .grundvermoegen | .betriebsgrundstueckGrund => false

/-- Besteuerbar nach § 1 Abs 1: nur inländischer Grundbesitz. `none` heißt: nicht in der Grundsteuer
    (ausländisch), nicht „steuerfrei“. -/
def steuergegenstand (inland : Bool) (g : Grundbesitz) : Option Bool :=
  if inland then some g.alsBetrieb else none

/-- Grund für die Befreiung (Auswahl aus § 2 GrStG). Die Parameter bündeln die Nebenvoraussetzungen,
    die das Modell nicht nachrechnet. -/
inductive Grund where
  /-- § 2 Z 1 lit a: Bund, Land, Gemeinde, Gemeindeverband; Eigentümer benutzt für öffentlichen
      Dienst oder Gebrauch (§ 6). -/
  | oeffentlicherDienst (eigentuemerGebietskoerperschaft : Bool)
  /-- § 2 Z 1 lit b Satz 1: Bundesbahnen, Verwaltungszwecke. -/
  | bundesbahnVerwaltung
  /-- § 2 Z 1 lit b Satz 2: Bundesbahnen, Betriebszwecke (nur Hälfte). -/
  | bundesbahnBetrieb
  /-- § 2 Z 2 lit a: Rotes Kreuz. -/
  | rotesKreuz
  /-- § 2 Z 2 lit b: Landes-Feuerwehrverband und Freiwillige Feuerwehren. -/
  | feuerwehr
  /-- § 2 Z 3 lit b: mildtätige Körperschaft, Benutzung für mildtätige Zwecke. -/
  | mildtaetig (koerperschaftMildtaetig : Bool)
  /-- § 2 Z 4: Grundbesitz eines Sportvereines (der Verein ist Eigentümer, Annahme); `ausgeschlossen`: Aufwendungen erheblich über dem Erforderlichen oder
      Berufssport (lit a, b). -/
  | sportverein (ausgeschlossen : Bool)
  /-- § 2 Z 5 lit a: dem Gottesdienst einer gesetzlich anerkannten Kirche gewidmet. -/
  | gottesdienst
  /-- § 2 Z 8: Krankenanstalt; nur wenn gemeinnützig (§§ 34 bis 36 BAO). -/
  | krankenanstalt (gemeinnuetzig : Bool)
  /-- § 2 Z 9 lit a: dem öffentlichen Verkehr dienende Verkehrsflächen. -/
  | verkehrsflaeche
  /-- § 2 Z 10: fremder Staat, Botschaft, Gesandtschaft, Konsulat; Gegenseitigkeit nötig. -/
  | botschaft (gegenseitigkeit : Bool)
  deriving DecidableEq, Repr

/-- Sind die Tatbestandsparameter des Grundes erfüllt (§ 2 Z 1 bis 10 in Auswahl)? -/
def Grund.erfuellt : Grund → Bool
  | .oeffentlicherDienst e => e
  | .mildtaetig k => k
  | .sportverein ausgeschlossen => !ausgeschlossen
  | .krankenanstalt g => g
  | .botschaft g => g
  | .bundesbahnVerwaltung | .bundesbahnBetrieb | .rotesKreuz | .feuerwehr | .gottesdienst
  | .verkehrsflaeche => true

/-- Die Bundesbahn-Betriebsbefreiung beschränkt sich auf die Hälfte (§ 2 Z 1 lit b Satz 2). -/
def Grund.nurHaelfte : Grund → Bool
  | .bundesbahnBetrieb => true
  | _ => false

/-- Eigentümer, Nutzung und Dauer eines Steuergegenstands. -/
structure Nutzung where
  /-- Der behauptete Befreiungsgrund nach § 2. -/
  grund : Grund
  /-- Unmittelbare Benutzung für den Zweck (§ 4 Abs 1). -/
  unmittelbar : Bool
  /-- Dient der Grundbesitz Wohnzwecken (§ 3 Abs 1 Satz 1)? -/
  wohnzweck : Bool
  /-- Eine Ausnahme des § 3 Abs 1 Z 1 bis 6 greift (nur als Bool). -/
  wohnAusnahme : Bool
  /-- Land- und forstwirtschaftlich genutzt (§ 8 Abs 1)? -/
  landForstGenutzt : Bool
  /-- Ausnahme des § 8 Abs 2 (Lehr- und Versuchszwecke bis 10 Hektar; Grundbesitz nach § 2 Z 9). -/
  landForstAusnahme : Bool
  /-- Miteigentum sperrt (§ 2a Abs 1) und keine Ausnahme des Abs 2 greift. -/
  miteigentumSperrt : Bool
  /-- Dauer in Monaten, auf die die Voraussetzungen voraussichtlich vorliegen, einschließlich des
      Zeitraums unmittelbar vor dem Stichtag (§ 5). -/
  monate : Nat
  deriving DecidableEq, Repr

/-- Warum die Befreiung nicht eintritt (ehrlicher Ergebnistyp: kein „Tatbestand erfüllt“). -/
inductive Versagung where
  | tatbestandNichtErfuellt
  | nichtUnmittelbar
  | wohnzweck
  | landForstNutzung
  | miteigentum
  | dauerUnterZwoelfMonate
  deriving DecidableEq, Repr

/-- Ergebnis der Befreiungsprüfung. -/
inductive Befreiung where
  /-- Keine Grundsteuer. -/
  | voll
  /-- Halbe Steuer (§ 2 Z 1 lit b Satz 2). -/
  | haelfte
  /-- Keine Befreiung, mit Grund. -/
  | keine (grund : Versagung)
  deriving DecidableEq, Repr

/-- § 2 bis 5 und 8 GrStG: Prüfung der Befreiung in der Reihenfolge Tatbestand, unmittelbare
    Benutzung (§ 4 Abs 1), Wohnzweck (§ 3), land- und forstwirtschaftliche Nutzung (§ 8), Miteigentum
    (§ 2a), Dauer (§ 5). -/
def befreiung (n : Nutzung) : Befreiung :=
  if !n.grund.erfuellt then .keine .tatbestandNichtErfuellt
  else if !n.unmittelbar then .keine .nichtUnmittelbar
  else if n.wohnzweck && !n.wohnAusnahme then .keine .wohnzweck
  else if n.landForstGenutzt && !n.landForstAusnahme then .keine .landForstNutzung
  else if n.miteigentumSperrt then .keine .miteigentum
  else if n.monate < 12 then .keine .dauerUnterZwoelfMonate
  else if n.grund.nurHaelfte then .haelfte
  else .voll

/-- Steuermessbetrag nach der Befreiung (§ 18 Abs 4 für die Hälfte). `none`: nicht festgestellt
    (Steuer.messbetrag). `some 0`: Befreiung. Die Hälfte wird abgerundet (Annahme des Modells). -/
def messbetragNachBefreiung (b : Befreiung) (m : Option Nat) : Option Nat :=
  match b with
  | .voll => some 0
  | .haelfte => m.map (· / 2)
  | .keine _ => m

/-- § 4 Abs 2 und 3: Ergebnis bei gemischter Nutzung. -/
inductive Teil where
  | ganz
  | nurDiesenTeil
  | nichts
  deriving DecidableEq, Repr

/-- § 4 Abs 2 und 3. `beguenstigt` und `anderes` sind Gewichte (etwa Nutzflächen) der begünstigten
    und der anderen Zwecke. Mit räumlicher Abgrenzung ist nur der begünstigte Teil befreit, ohne
    Abgrenzung nur, wenn die begünstigten Zwecke überwiegen. -/
def mischnutzung (abgegrenzt : Bool) (beguenstigt anderes : Nat) : Teil :=
  if abgegrenzt then
    if beguenstigt = 0 then .nichts
    else if anderes = 0 then .ganz
    else .nurDiesenTeil
  else if anderes < beguenstigt then .ganz
  else .nichts

/-- Kalenderjahr, ab dem eine eingetretene Befreiung wirkt (§ 21 Abs 3 lit b, § 23 Abs 1): das auf den
    Eintritt folgende Jahr. -/
def erstesBefreitesJahr (eintritt : Nat) : Nat := eintritt + 1

/-- Kalenderjahr, ab dem nach Wegfall des Befreiungsgrundes wieder Steuer zu zahlen ist
    (§ 21 Abs 3 lit b, § 22 Abs 4): das auf den Wegfall folgende Jahr. -/
def erstesPflichtigesJahr (wegfall : Nat) : Nat := wegfall + 1

/-- Ist der Steuergegenstand im Kalenderjahr `j` befreit? `eintritt`: Jahr, in dem der Befreiungsgrund
    eintritt (`none`: nie); `wegfall`: Jahr, in dem er wegfällt (`none`: nie). -/
def befreitImJahr (eintritt wegfall : Option Nat) (j : Nat) : Bool :=
  match eintritt with
  | none => false
  | some e => decide (erstesBefreitesJahr e ≤ j) && (match wegfall with
      | none => true
      | some w => decide (j < erstesPflichtigesJahr w))

/-! ### Sätze -/

/-- **Befund:** Wohnzweck ohne Ausnahme des § 3 Abs 1 Z 1 bis 6 gibt nie eine Befreiung. -/
theorem wohnen_nie_befreit (n : Nutzung) (h1 : n.wohnzweck = true) (h2 : n.wohnAusnahme = false) :
    ∃ v, befreiung n = .keine v := by
  unfold befreiung
  split
  · exact ⟨_, rfl⟩
  · split
    · exact ⟨_, rfl⟩
    · split
      · exact ⟨_, rfl⟩
      · simp_all

/-- **Befund:** Land- und forstwirtschaftlich genutzter Grund ohne Ausnahme des § 8 Abs 2 ist nie
    befreit, auch wenn alle anderen Voraussetzungen vorliegen. -/
theorem landforst_nie_befreit (n : Nutzung) (h1 : n.landForstGenutzt = true)
    (h2 : n.landForstAusnahme = false) :
    befreiung n ≠ .voll ∧ befreiung n ≠ .haelfte := by
  unfold befreiung
  split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all

/-- **Befund:** Unter zwölf Monaten Dauer gibt es nie eine Befreiung. -/
theorem dauer_unter_12_nie_befreit (n : Nutzung) (h : n.monate < 12) :
    befreiung n ≠ .voll ∧ befreiung n ≠ .haelfte := by
  unfold befreiung
  split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all

/-- **Befund:** Die Befreiung der Bundesbahn-Betriebszwecke ist nie vollständig. -/
theorem bundesbahn_betrieb_nie_voll (n : Nutzung) (h : n.grund = .bundesbahnBetrieb) :
    befreiung n ≠ .voll := by
  unfold befreiung
  split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals split <;> simp_all
  all_goals simp [Grund.nurHaelfte]

/-- **Befund:** Eingetretene Befreiung wirkt erst ab dem Folgejahr: im Eintrittsjahr noch nicht
    befreit, danach befreit (ohne Wegfall). -/
theorem befreit_erst_ab_folgejahr (e : Nat) :
    befreitImJahr (some e) none e = false ∧ befreitImJahr (some e) none (e + 1) = true := by
  refine ⟨?_, by simp [befreitImJahr, erstesBefreitesJahr]⟩
  simp [befreitImJahr, erstesBefreitesJahr]
  exact decide_eq_false (by omega)

/-- **Befund:** Fällt der Befreiungsgrund im Jahr `w` weg, ist der Steuergegenstand im Wegfalljahr noch
    befreit und danach nicht mehr. -/
theorem pflichtig_erst_ab_folgejahr (e w : Nat) (h : e < w) :
    befreitImJahr (some e) (some w) w = true ∧ befreitImJahr (some e) (some w) (w + 1) = false := by
  simp [befreitImJahr, erstesBefreitesJahr, erstesPflichtigesJahr]
  exact decide_eq_true (by omega)

/-! ### Beispiele -/

/-- Muster-Nutzung: Rotes-Kreuz-Heim, unmittelbar benutzt, kein Wohnzweck, 24 Monate. -/
def rotesKreuzHeim : Nutzung :=
  { grund := .rotesKreuz, unmittelbar := true, wohnzweck := false, wohnAusnahme := false,
    landForstGenutzt := false, landForstAusnahme := false, miteigentumSperrt := false, monate := 24 }

/-- Jeder Ausgang der Befreiungsprüfung wird erreicht (Nicht-Leerheit). -/
theorem beispiele_ausgaenge :
    befreiung rotesKreuzHeim = .voll ∧
    befreiung { rotesKreuzHeim with grund := .bundesbahnBetrieb } = .haelfte ∧
    befreiung { rotesKreuzHeim with grund := .sportverein true } = .keine .tatbestandNichtErfuellt ∧
    befreiung { rotesKreuzHeim with unmittelbar := false } = .keine .nichtUnmittelbar ∧
    befreiung { rotesKreuzHeim with wohnzweck := true } = .keine .wohnzweck ∧
    befreiung { rotesKreuzHeim with wohnzweck := true, wohnAusnahme := true } = .voll ∧
    befreiung { rotesKreuzHeim with landForstGenutzt := true } = .keine .landForstNutzung ∧
    befreiung { rotesKreuzHeim with landForstGenutzt := true, landForstAusnahme := true } = .voll ∧
    befreiung { rotesKreuzHeim with miteigentumSperrt := true } = .keine .miteigentum ∧
    befreiung { rotesKreuzHeim with monate := 11 } = .keine .dauerUnterZwoelfMonate := by
  decide

/-- Halber Messbetrag der Bundesbahn (§ 18 Abs 4): 8 722 Cent werden zu 4 361 Cent. -/
theorem messbetrag_bundesbahn :
    messbetragNachBefreiung .haelfte (messbetrag .einfamilienhaus 5000000) = some 4361 ∧
    messbetragNachBefreiung .voll (messbetrag .einfamilienhaus 5000000) = some 0 ∧
    messbetragNachBefreiung (.keine .wohnzweck) (messbetrag .einfamilienhaus 5000000) = some 8722 := by
  decide

/-- Alle Ausgänge der gemischten Nutzung (§ 4 Abs 2 und 3). -/
theorem mischnutzung_ohne_abgrenzung :
    mischnutzung false 60 40 = .ganz ∧ mischnutzung false 40 60 = .nichts ∧
    mischnutzung false 50 50 = .nichts ∧
    mischnutzung true 30 70 = .nurDiesenTeil ∧ mischnutzung true 0 70 = .nichts ∧
    mischnutzung true 70 0 = .ganz := by
  decide

/-- Zwei Steuergegenstände aus § 1: Inland und Betriebsgrundstück nach § 60 Abs 1 Z 2 BewG ist wie ein
    Betrieb, ausländischer Grundbesitz ist nicht Gegenstand. -/
example : steuergegenstand true .betriebsgrundstueckLuF = some true ∧
    steuergegenstand true .grundvermoegen = some false ∧
    steuergegenstand false .grundvermoegen = none := by decide

/-- Befreiung ab Jahr 2028, wenn der Befreiungsgrund 2027 eintritt; 2031 wieder steuerpflichtig bei
    Wegfall 2030. -/
example : befreitImJahr (some 2027) none 2027 = false ∧ befreitImJahr (some 2027) none 2028 = true ∧
    befreitImJahr (some 2027) (some 2030) 2030 = true ∧
    befreitImJahr (some 2027) (some 2030) 2031 = false ∧ befreitImJahr none none 2030 = false := by
  decide

end AustrianLawLean.GrStG.Befreiung
