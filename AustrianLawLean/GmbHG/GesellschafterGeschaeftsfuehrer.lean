import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GmbHG.Gesellschafter

/-!
# Gesellschafter-Geschäftsführer: Einkunftsart und Versicherung je nach Anteil

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. EStG 1988 § 22 (`NOR40254896`), § 25
(`NOR40280833`); ASVG § 4 (`NOR40242654`); GSVG § 2 (`NOR40264392`); AlVG Art 1 § 1 (`NOR40269857`);
BMSVG § 1 (`NOR40232291`); GmbHG § 39 (`NOR12040500`), § 50 (`NOR12023049`).

Zitate:
* **§ 22 Z 2 EStG 1988:** „Einkünfte aus sonstiger selbständiger Arbeit. Darunter fallen nur: […] Die
  Gehälter und sonstigen Vergütungen jeder Art, die von einer Kapitalgesellschaft an wesentlich
  Beteiligte für ihre sonst alle Merkmale eines Dienstverhältnisses (§ 47 Abs. 2) aufweisende
  Beschäftigung gewährt werden. Eine Person ist dann wesentlich beteiligt, wenn ihr Anteil am
  Grund- oder Stammkapital der Gesellschaft mehr als 25% beträgt. Die Beteiligung durch Vermittlung eines
  Treuhänders oder einer Gesellschaft steht einer unmittelbaren Beteiligung gleich.“
* **§ 25 Abs 1 Z 1 lit b EStG 1988:** „Bezüge und Vorteile von Personen, die an Kapitalgesellschaften
  nicht wesentlich im Sinne des § 22 Z 2 beteiligt sind, auch dann, wenn bei einer sonst alle
  Merkmale eines Dienstverhältnisses (§ 47 Abs. 2) aufweisenden Beschäftigung die Verpflichtung, den
  Weisungen eines anderen zu folgen, auf Grund gesellschaftsvertraglicher Sonderbestimmung fehlt.“
* **§ 4 Abs 1 Z 1 ASVG:** „In der Kranken-, Unfall- und Pensionsversicherung sind auf Grund dieses
  Bundesgesetzes versichert (vollversichert), […] 1. die bei einem oder mehreren Dienstgebern
  beschäftigten Dienstnehmer;“
* **§ 4 Abs 2 Satz 1 ASVG:** „Dienstnehmer im Sinne dieses Bundesgesetzes ist, wer in einem Verhältnis
  persönlicher und wirtschaftlicher Abhängigkeit gegen Entgelt beschäftigt wird; hiezu gehören auch
  Personen, bei deren Beschäftigung die Merkmale persönlicher und wirtschaftlicher Abhängigkeit
  gegenüber den Merkmalen selbständiger Ausübung der Erwerbstätigkeit überwiegen.“
* **§ 2 Abs 1 Z 3 GSVG:** „die zu Geschäftsführern bestellten Gesellschafter einer Gesellschaft mit
  beschränkter Haftung oder Flexiblen Kapitalgesellschaft, sofern diese Gesellschaft Mitglied einer
  der in Z. 1 bezeichneten Kammern ist und diese Personen nicht bereits aufgrund ihrer Beschäftigung
  (§ 4 Abs. 1 Z 1 in Verbindung mit § 4 Abs. 2 des Allgemeinen Sozialversicherungsgesetzes) als
  Geschäftsführer der Teilversicherung in der Unfallversicherung oder der Pflichtversicherung in der
  Pensionsversicherung nach dem Allgemeinen Sozialversicherungsgesetz unterliegen“ (Auszug; die
  Vorschrift nennt weitere Ausnahmen).
* **§ 1 Abs 1 lit a AlVG:** „Für den Fall der Arbeitslosigkeit versichert (arbeitslosenversichert)
  sind a) Dienstnehmer, die bei einem oder mehreren Dienstgebern beschäftigt sind,“
* **§ 1 Abs 1 BMSVG:** „Die Bestimmungen des 1., 2. und 3. Teiles gelten für Arbeitsverhältnisse, die
  auf einem privatrechtlichen Vertrag beruhen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Der Wortlaut von GmbHG
§ 39 Abs 1 und § 50 Abs 1 steht in `GmbHG.Gesellschafter`.

## Rechtsprechung

VwGH, Ra 2025/08/0025 (3. September 2026), Rechtssätze (Justiz-Dokumente
`ECLI:AT:VWGH:2026:RA2025080025.L02` und `.L10`), wörtlich: „Ein Beschäftigungsverhältnis nach dem
ASVG kommt von vornherein dann nicht in Betracht, wenn dem Geschäftsführer kraft Gesellschafterstellung
ein maßgebender Einfluss auf die Gestion des Unternehmens zukommt; das trifft etwa zu, wenn er kraft
Gesetzes - insbesondere als Mehrheitsgesellschafter - oder kraft Gesellschaftsvertrages (kraft
Minderheitsrechtes in diesen Belangen) bestimmte Weisungen an die Geschäftsführung herbeiführen oder
zumindest persönliche Weisungen der Generalversammlung an ihn verhindern kann“. Und: „Wird ein
Geschäftsführer und Gesellschafter einer GmbH nicht als Dienstnehmer nach dem ASVG, sondern
selbständig tätig und tritt (mangels Mitgliedschaft der GmbH in den Kammern der gewerblichen
Wirtschaft) auch keine Pflichtversicherung nach § 2 Abs. 1 Z 3 GSVG ein, unterliegt diese Tätigkeit
regelmäßig (bei Überschreiten der Versicherungsgrenze bzw. Abgabe einer Versicherungserklärung) der
Pflichtversicherung nach § 2 Abs. 1 Z 4 GSVG“. Dass eine Sperrminorität bei einfacher Mehrheit erst
ab 50 % entsteht, bei Dreiviertelmehrheit schon ab mehr als 25 %, ist **Anwendung** der Mehrheiten
des GmbHG auf den Rechtssatz, nicht Inhalt des Rechtssatzes.

## Befunde

* **Vier mal 25 % gegen zwei mal 50 % (`vier_mal_25_gegen_zwei_mal_50`):** Hält jede Geschäftsführerin
  genau 25 %, ist sie nicht wesentlich beteiligt (Lohnsteuer nach § 25 Abs 1 Z 1 lit b EStG) und hat
  im Regelfall keinen maßgebenden Einfluss: ASVG-Dienstnehmerin mit Arbeitslosenversicherung und
  Abfertigung neu. Hält jede 50 %, ist sie wesentlich beteiligt (Einkünfte aus sonstiger selbständiger
  Arbeit nach § 22 Z 2 EStG), kann Weisungen blockieren und ist nicht ASVG-, sondern GSVG-versichert.
* **Die Grenze (`grenze_25_prozent`):** Bei genau 25 % ist man nicht wesentlich beteiligt, bei 25,01 %
  (2501 Hundertstelprozent) schon. Dieselbe Grenze trennt, ob man eine Dreiviertelmehrheit sperrt.
* **Zwei Gesetze, zwei Grenzen (`einkunftsart_und_versicherung_laufen_auseinander`):** Mit 30 % ist
  man steuerlich wesentlich beteiligt (sonstige selbständige Einkünfte), bleibt aber, solange die
  Weisungsmehrheit einfach ist, ASVG-Dienstnehmerin; verlangt der Gesellschaftsvertrag eine
  Dreiviertelmehrheit für Weisungen, hat sie eine Sperrminorität und ist GSVG-versichert.
* **Mehr Anteil macht nie abhängiger (`einfluss_monoton`):** Mit mehr Anteil gewinnt man nie
  Abhängigkeit zurück: Hat jemand bei einem Anteil Einfluss, dann auch bei jedem höheren.

* **Wertung Dienstverhältnis-Merkmale (AP 177):** Ob die Beschäftigung sonst alle Merkmale eines
  Dienstverhältnisses aufweist (§ 22 Z 2 EStG), ist eine Wertung und seit AP 177 eine
  `Grundlagen.Wertung.Wertung` (`dienstverhaeltnisMerkmale`, Voreinstellung `offen`, nicht `ja`). Sie wirkt nur bei
  wesentlich Beteiligten: `ja` ergibt `sonstigeSelbstaendig`, `nein` ergibt `andere`, bei `offen` meldet
  `einkunftsart` ausdrücklich `merkmaleOffen`. Wer nicht wesentlich beteiligt ist, ist bei jeder Entscheidung der
  Wertung lohnsteuerpflichtig, und Versicherung, Arbeitslosenversicherung und Abfertigung neu hängen nicht an der
  Wertung (`einkunftsart_offen_bleibt`, `versicherung_unabhaengig_von_merkmalen`).

**Annahmen:** Anteile in Hundertstelprozent der Stimmen und des Stammkapitals (10 000 sind 100 %),
Stimmen und Kapital gleich verteilt. Ob die Weisungsmehrheit einfach ist oder qualifiziert, ob der
Gesellschaftsvertrag Sonderrechte gibt und ob die Geschäftsführerin trotz fehlenden Einflusses nach
dem Gesamtbild unabhängig tätig ist (`trotzdemUnabhaengig`), sind Parameter. Die Sozialversicherung
wird nur zwischen ASVG, GSVG Z 3 und GSVG Z 4 eingeordnet; Arbeitslosenversicherung und Abfertigung
neu folgen im Modell dem ASVG-Dienstnehmer (Anwendung; BMSVG gilt für Arbeitsverhältnisse auf
privatrechtlichem Vertrag, was hier mit dem ASVG-Dienstnehmer gleichgesetzt wird).

## Nicht modelliert

* Kommunalsteuer und Dienstgeberbeitrag zum FLAF (gelten nach der Lehre auch für wesentlich
  Beteiligte; im RIS hier nicht geprüft), Lohnnebenkosten, Beitragshöhen und Versicherungsgrenzen.
* Mehrere Gesellschafter mit gleichgerichteten Interessen, Syndikate, Treuhandschaft (§ 22 Z 2 Satz 5
  EStG ist zitiert, aber nicht umgesetzt), Beteiligung über andere Gesellschaften.
* Die Einordnung als Einkünfte aus Gewerbebetrieb, wenn die Beschäftigung nicht alle Merkmale eines
  Dienstverhältnisses aufweist (`Einkunftsart.andere`), die Sonderfälle des Fremdgeschäftsführers und
  der Aufsichtsratsvergütung, die Pflichtversicherung nach § 2 Abs 1 Z 4 GSVG im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GmbHG.GesellschafterGeschaeftsfuehrer

open Gesellschafter

/-- § 22 Z 2 Satz 2 EStG: wesentlich beteiligt ist, wessen Anteil am Stammkapital mehr als 25 % beträgt
    (Anteil in Hundertstelprozent). -/
def wesentlichBeteiligt (anteil : Nat) : Bool := decide (2500 < anteil)

/-- Einkunftsart der Geschäftsführerbezüge einer Kapitalgesellschaft. -/
inductive Einkunftsart where
  /-- § 25 Abs 1 Z 1 lit b EStG: nicht wesentlich Beteiligte beziehen Arbeitslohn
      (Lohnsteuer), auch wenn die Weisungsbindung fehlt. -/
  | nichtselbstaendigLohnsteuer
  /-- § 22 Z 2 EStG (zweiter Teilstrich): wesentlich Beteiligte beziehen bei einer sonst alle Merkmale
      eines Dienstverhältnisses aufweisenden Beschäftigung Einkünfte aus sonstiger selbständiger
      Arbeit (Einkommensteuer). -/
  | sonstigeSelbstaendig
  /-- Wesentlich Beteiligte ohne die Merkmale eines Dienstverhältnisses: andere Einkunftsart
      (etwa Gewerbebetrieb); nicht modelliert. -/
  | andere
  /-- Wesentlich Beteiligte, ob die Beschäftigung sonst alle Merkmale eines Dienstverhältnisses aufweist, ist
      offen (Wertung `offen`): sonstige selbständige Einkünfte oder eine andere Einkunftsart; keine
      Entscheidung (AP 177). -/
  | merkmaleOffen
  deriving DecidableEq, Repr

/-- Einkunftsart nach § 22 Z 2 und § 25 Abs 1 Z 1 lit b EStG. `dienstverhaeltnisMerkmale`: Die
    Beschäftigung weist sonst alle Merkmale eines Dienstverhältnisses (§ 47 Abs 2) auf (Wertung, Parameter;
    bei `offen` ist das Ergebnis für wesentlich Beteiligte `merkmaleOffen`). -/
def einkunftsart (anteil : Nat) (dienstverhaeltnisMerkmale : Grundlagen.Wertung.Wertung) : Einkunftsart :=
  if wesentlichBeteiligt anteil then
    match dienstverhaeltnisMerkmale with
    | .ja => .sonstigeSelbstaendig
    | .nein => .andere
    | .offen => .merkmaleOffen
  else .nichtselbstaendigLohnsteuer

/-- Die Sperre eines Beschlusses mit der Mehrheit `m` durch den Anteil `a`, siehe
    `Gesellschafter.blockiert`. -/
abbrev sperrt (m : Mehrheit) (a : Nat) : Bool := blockiert m a

/-- Vertrags- und Einzelfallparameter der Geschäftsführerin. -/
structure Rahmen where
  /-- Mehrheit, mit der die Generalversammlung Weisungen an die Geschäftsführung beschließt:
      § 39 Abs 1 (einfach), soweit der Gesellschaftsvertrag nichts anderes bestimmt. -/
  weisungsMehrheit : Mehrheit := .einfach
  /-- Der Gesellschaftsvertrag gibt ihr ein Minderheitsrecht, Weisungen zu verhindern (VwGH:
      „kraft Minderheitsrechtes in diesen Belangen“). -/
  sonderrechtWeisungen : Bool := false
  /-- Einzelfallwertung: Sie ist trotz fehlenden Einflusses nach dem Gesamtbild nicht persönlich
      abhängig (Ermessen, Parameter). -/
  trotzdemUnabhaengig : Bool := false
  /-- Die GmbH ist Mitglied der Wirtschaftskammer (§ 2 Abs 1 Z 3 GSVG). -/
  kammermitglied : Bool := false
  /-- Die Beschäftigung weist sonst alle Merkmale eines Dienstverhältnisses auf (§ 22 Z 2 EStG; Wertung;
      seit AP 177 `Wertung` mit Voreinstellung `offen`). -/
  dienstverhaeltnisMerkmale : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Maßgebender Einfluss auf die Gestion (VwGH Ra 2025/08/0025): Mehrheitsgesellschafterin (mehr als
    50 %) oder Weisungen verhindern können (Sperre der Weisungsmehrheit oder Sonderrecht). -/
def einfluss (anteil : Nat) (r : Rahmen) : Bool :=
  decide (5000 < anteil) || sperrt r.weisungsMehrheit anteil || r.sonderrechtWeisungen

/-- Sozialversicherungsrechtliche Einordnung einer Gesellschafter-Geschäftsführerin. -/
inductive Versicherung where
  /-- Dienstnehmerin nach § 4 Abs 1 Z 1 und Abs 2 ASVG. -/
  | asvgDienstnehmerin
  /-- Pflichtversichert nach § 2 Abs 1 Z 3 GSVG (Gesellschaft ist Kammermitglied). -/
  | gsvgZ3
  /-- Regelmäßig nach § 2 Abs 1 Z 4 GSVG (bei Überschreiten der Versicherungsgrenze oder auf
      Erklärung; VwGH Ra 2025/08/0025). -/
  | gsvgZ4
  deriving DecidableEq, Repr

/-- Einordnung nach ASVG und GSVG: Ohne maßgebenden Einfluss und ohne die Einzelfallwertung der
    Unabhängigkeit ist sie ASVG-Dienstnehmerin; sonst GSVG Z 3 (Kammermitglied) oder Z 4. -/
def versicherung (anteil : Nat) (r : Rahmen) : Versicherung :=
  if !einfluss anteil r && !r.trotzdemUnabhaengig then .asvgDienstnehmerin
  else if r.kammermitglied then .gsvgZ3 else .gsvgZ4

/-- Die Folgen für eine Geschäftsführerin mit einem Anteil. -/
structure Folgen where
  /-- Einkunftsart (EStG). -/
  einkunftsart : Einkunftsart
  /-- Versicherung (ASVG oder GSVG). -/
  versicherung : Versicherung
  /-- Arbeitslosenversichert (§ 1 Abs 1 lit a AlVG: Dienstnehmer), im Modell gleichgesetzt mit der
      ASVG-Dienstnehmerin. -/
  arbeitslosenversichert : Bool
  /-- Abfertigung neu (BMSVG, Arbeitsverhältnis), im Modell gleichgesetzt mit der
      ASVG-Dienstnehmerin. -/
  abfertigungNeu : Bool
  deriving DecidableEq, Repr

/-- Alle Folgen einer Beteiligung. -/
def folgen (anteil : Nat) (r : Rahmen) : Folgen :=
  let v := versicherung anteil r
  { einkunftsart := einkunftsart anteil r.dienstverhaeltnisMerkmale
    versicherung := v
    arbeitslosenversichert := decide (v = .asvgDienstnehmerin)
    abfertigungNeu := decide (v = .asvgDienstnehmerin) }

/-! ## Sätze und Beispiele -/

/-- Befund: Vier Gesellschafterinnen mit je 25 % (2 500 Hundertstelprozent): jede ist
    ASVG-Dienstnehmerin, arbeitslosenversichert, hat Abfertigung neu und Lohnsteuer. Zwei mit je 50 %:
    jede ist wesentlich beteiligt (sonstige selbständige Einkünfte), nicht ASVG-, sondern
    GSVG-versichert (Z 4; mit Kammermitgliedschaft Z 3), ohne Arbeitslosenversicherung und
    Abfertigung neu. -/
theorem vier_mal_25_gegen_zwei_mal_50 :
    folgen 2500 {} = Folgen.mk .nichtselbstaendigLohnsteuer .asvgDienstnehmerin true true ∧
    folgen 5000 { dienstverhaeltnisMerkmale := .ja } = Folgen.mk .sonstigeSelbstaendig .gsvgZ4 false false ∧
    (folgen 5000 { kammermitglied := true }).versicherung = .gsvgZ3 := by
  decide

/-- Befund (Grenze): Genau 25 % ist nicht wesentlich beteiligt, 25,01 % schon; und genau 25 %
    blockiert eine Dreiviertelmehrheit nicht, 25,01 % schon. -/
theorem grenze_25_prozent :
    wesentlichBeteiligt 2500 = false ∧ wesentlichBeteiligt 2501 = true ∧
    einkunftsart 2500 .ja = .nichtselbstaendigLohnsteuer ∧
    einkunftsart 2501 .ja = .sonstigeSelbstaendig ∧
    sperrt .dreiViertel 2500 = false ∧ sperrt .dreiViertel 2501 = true := by
  decide

/-- Befund: Steuer und Sozialversicherung laufen auseinander. Mit 30 % ist man wesentlich beteiligt
    (sonstige selbständige Einkünfte), bei einfacher Weisungsmehrheit aber ASVG-Dienstnehmerin; mit
    Dreiviertelmehrheit für Weisungen hat man eine Sperrminorität und ist GSVG-versichert. Mit der
    Einzelfallwertung der Unabhängigkeit ebenso. -/
theorem einkunftsart_und_versicherung_laufen_auseinander :
    (folgen 3000 { dienstverhaeltnisMerkmale := .ja }).einkunftsart = .sonstigeSelbstaendig ∧
    (folgen 3000 {}).versicherung = .asvgDienstnehmerin ∧
    (folgen 3000 { weisungsMehrheit := .dreiViertel }).versicherung = .gsvgZ4 ∧
    (folgen 3000 { trotzdemUnabhaengig := true }).versicherung = .gsvgZ4 := by
  decide

/-- **Satz (offene Wertung, AP 177):** Ist das Ergebnis von `einkunftsart` bei offener Wertung nicht
    `merkmaleOffen`, bleibt es bei jeder Entscheidung der Wertung (`ja`, `nein`, `offen`) dasselbe: Wer nicht
    wesentlich beteiligt ist, bezieht Arbeitslohn, gleich wie die Merkmale beurteilt werden. -/
theorem einkunftsart_offen_bleibt (anteil : Nat) (w : Grundlagen.Wertung.Wertung)
    (h : einkunftsart anteil .offen ≠ .merkmaleOffen) :
    einkunftsart anteil w = einkunftsart anteil .offen := by
  unfold einkunftsart at h ⊢
  by_cases hw : wesentlichBeteiligt anteil = true
  · simp [hw] at h
  · simp [hw]

/-- **Satz (offene Wertung, AP 177):** Die Einkunftsart ist bei offener Wertung genau dann offen, wenn die
    Gesellschafterin wesentlich beteiligt ist (mehr als 25 %). -/
theorem einkunftsart_offen_gdw (anteil : Nat) :
    einkunftsart anteil .offen = .merkmaleOffen ↔ wesentlichBeteiligt anteil = true := by
  unfold einkunftsart
  by_cases hw : wesentlichBeteiligt anteil = true <;> simp [hw]

/-- **Satz (offene Wertung, AP 177):** Versicherung, Arbeitslosenversicherung und Abfertigung neu hängen nicht an
    der Wertung `dienstverhaeltnisMerkmale`; sie stehen bei offener Wertung schon fest. -/
theorem versicherung_unabhaengig_von_merkmalen (anteil : Nat) (r : Rahmen)
    (w : Grundlagen.Wertung.Wertung) :
    (folgen anteil { r with dienstverhaeltnisMerkmale := w }).versicherung = (folgen anteil r).versicherung ∧
    (folgen anteil { r with dienstverhaeltnisMerkmale := w }).arbeitslosenversichert =
      (folgen anteil r).arbeitslosenversichert ∧
    (folgen anteil { r with dienstverhaeltnisMerkmale := w }).abfertigungNeu = (folgen anteil r).abfertigungNeu :=
  ⟨rfl, rfl, rfl⟩

/-- Beispiele (offene Wertung): Mit 50 % ist die Einkunftsart bei offener Wertung `merkmaleOffen`, bei `ja`
    `sonstigeSelbstaendig`, bei `nein` `andere`; die Versicherung (GSVG Z 4) steht schon fest. Mit 25 % steht
    die Lohnsteuer fest, gleich wie die Merkmale beurteilt werden (`einkunftsart_offen_bleibt`). -/
theorem beispiele_merkmale_offen :
    (folgen 5000 {}).einkunftsart = .merkmaleOffen ∧
    (folgen 5000 {}).versicherung = .gsvgZ4 ∧
    (folgen 5000 { dienstverhaeltnisMerkmale := .nein }).einkunftsart = .andere ∧
    (folgen 2500 {}).einkunftsart = .nichtselbstaendigLohnsteuer ∧
    (folgen 2500 { dienstverhaeltnisMerkmale := .nein }).einkunftsart = .nichtselbstaendigLohnsteuer := by
  decide

example : einkunftsart 2500 .offen ≠ .merkmaleOffen := by decide

example (w : Grundlagen.Wertung.Wertung) : einkunftsart 2500 w = .nichtselbstaendigLohnsteuer := by
  have := einkunftsart_offen_bleibt 2500 w (by decide)
  rw [this]; decide

/-- Hilfssatz: Wer eine Mehrheit sperrt, sperrt sie auch mit mehr Anteil. -/
theorem sperrt_monoton (m : Mehrheit) (a b : Nat) (h : a ≤ b) (hb : b ≤ 10000)
    (hs : sperrt m a = true) : sperrt m b = true := by
  have ha : a ≤ 10000 := by omega
  have := sperre_ist_nichtannahme a ha
  have := sperre_ist_nichtannahme b hb
  cases m <;> simp_all <;> omega

/-- Befund: Mehr Anteil bringt nie weniger Einfluss (Anteile bis 100 %). -/
theorem einfluss_monoton (a b : Nat) (r : Rahmen) (h : a ≤ b) (hb : b ≤ 10000)
    (hi : einfluss a r = true) : einfluss b r = true := by
  simp only [einfluss, Bool.or_eq_true, decide_eq_true_eq] at *
  rcases hi with (hi | hi) | hi
  · left; left; omega
  · left; right; exact sperrt_monoton _ a b h hb hi
  · right; exact hi

/-- Hilfssatz: Mit höchstens 25 % und ohne Sonderrecht und Einzelfallwertung ist man bei jeder
    Weisungsmehrheit außer der Einstimmigkeit ASVG-Dienstnehmerin und lohnsteuerpflichtig. -/
theorem bis_25_prozent_dienstnehmerin (a : Nat) (h : a ≤ 2500) (m : Mehrheit) (hm : m ≠ .einstimmig)
    (hz : 0 < a) :
    folgen a { weisungsMehrheit := m } =
      Folgen.mk .nichtselbstaendigLohnsteuer .asvgDienstnehmerin true true := by
  have h1 := sperre_ist_nichtannahme a (by omega)
  have h2 : sperrt m a = false := by
    cases m
    · cases hh : sperrt .einfach a
      · rfl
      · have := h1.1.mp hh
        omega
    · cases hh : sperrt .dreiViertel a
      · rfl
      · have := h1.2.1.mp hh
        omega
    · exact absurd rfl hm
  have h3 : einfluss a { weisungsMehrheit := m } = false := by
    simp [einfluss, h2]; omega
  have h4 : wesentlichBeteiligt a = false := by simp [wesentlichBeteiligt]; omega
  simp [folgen, versicherung, h3, einkunftsart, h4]

end AustrianLawLean.GmbHG.GesellschafterGeschaeftsfuehrer
