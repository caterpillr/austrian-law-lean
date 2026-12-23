import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Katastrophenfonds: Aufteilung der Fondsmittel (§ 3 Z 1 bis 4 KatFG 1996) und Anerkennung von Schäden

Fassung: RIS, geltende Fassung vom 13. Dezember 2026. Katastrophenfondsgesetz 1996 (Gesetzesnummer 10005030): § 2 (`NOR40154613`),
§ 3 (`NOR40263050`), § 3a (`NOR40216918`), § 7 (`NOR40263052`).

Zitate:
* **§ 2 KatFG:** „Die Mittel des Fonds werden durch Anteile am Aufkommen an Einkommensteuer und Körperschaftsteuer gemäß dem jeweils geltenden Finanzausgleichsgesetz
  aufgebracht. Sie sind dem Fonds jeweils monatlich zu überweisen.“
* **§ 3 Einleitungssatz KatFG:** „Die Mittel des Fonds gemäß § 2, jedoch mit Ausnahme von 10 Millionen Euro jährlich in den Jahren 2008 bis 2021 und von 30 Millionen
  Euro jährlich ab dem Jahr 2022 sowie von allfälligen Aufstockungsbeträgen, sind wie folgt zu verwenden:“
* **§ 3 Z 1 KatFG:** „im Jahr 2002: 2,66 vH und in den Jahren ab 2003: 1,23 vH für den Bund, im Jahr 2002: 3,16 vH und in den Jahren ab 2003: 3,31 vH für die Länder
  und im Jahr 2002: 8,69 vH und in den Jahren ab 2003: 9,09 vH für die Gemeinden für die zusätzliche Finanzierung von Maßnahmen zur Beseitigung von außergewöhnlichen
  Schäden, die durch Hochwasser, Erdrutsch, natürlich induzierte vertikale Bodenbewegungen (insbesondere Erdsenkungen), Vermurung, Lawinen, Erdbeben, Schneedruck,
  Orkan, Bergsturz und Hagel im Vermögen dieser Gebietskörperschaften eingetreten sind.“
* **§ 3 Z 2 KatFG:** „im Jahr 2002: 8,11 vH in den Jahren 2003 und 2004: 8,49 vH und in den Jahren ab 2005: 8,89 vH zur Beschaffung von Einsatzgeräten der Feuerwehren
  durch die Länder.“
* **§ 3 Z 3 KatFG (Einleitung und lit a, erster und zweiter Satz):** „im Jahr 2002: 4,02 vH und in den Jahren ab 2003: 4,21 vH a) zur Deckung außerordentlicher
  Erfordernisse, die einem Land durch finanzielle Hilfe zur Beseitigung außergewöhnlicher Schäden gemäß Z 1 im Vermögen physischer und juristischer Personen mit Ausnahme
  der Gebietskörperschaften entstehen. Hagel- und Frostschäden an landwirtschaftlichen Kulturen und Schäden an landwirtschaftlichen Kulturen infolge ungünstiger
  Witterungsverhältnisse, das sind Dürre, Stürme sowie starke oder anhaltende Regenfälle, sind nicht anzuerkennen, soweit sie versicherbar gewesen sind.“ Dritter und
  vierter Satz: „Das Land hat auch zur Frage der Versicherbarkeit Stellung zu nehmen. Die Fondsmittel dürfen im einzelnen Schadensfall 60 vH der Beihilfe des Landes nicht
  übersteigen.“
* **§ 3 Z 4 KatFG (Einleitung):** „im Jahr 2002: 73,36 vH in den Jahren 2003 und 2004: 73,67 vH und in den Jahren ab 2005: 73,27 vH a) zur Beseitigung und zur Vorbeugung
  von Hochwasser- und Lawinenschäden, zur Finanzierung von passiven Hochwasserschutzmaßnahmen im Sinne des Wasserbautenförderungsgesetzes 1985, BGBl. Nr. 148/1985; […]“
* **§ 3a KatFG:** „Mittel des Fonds aus Aufstockungsbeträgen sind ausschließlich für Maßnahmen gemäß § 3 Z 1 und Z 3 zu verwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "KatFG 1996" --gericht Vwgh --text` (5 Treffer, alle gelesen), `--gericht Justiz` („KatFG 1996“ und „Katastrophenfondsgesetz“): 0 Treffer; „Katastrophenfondsgesetz“ bei
`--gericht Vwgh`: 0 Treffer (das RIS führt die Norm als „KatFG 1996“).
* **VwGH 2006/17/0381, 30. 1. 2007** (`ECLI:AT:VWGH:2007:2006170381.X01`): »Das KatFG 1996 regelt nur die Bereitstellung von Finanzmitteln durch den Bund, nicht aber die Art und Weise der
  Vergabe von Förderungen (Katastrophenhilfsmittel) durch die Länder.« Das Modell bildet deshalb nur die Mittelströme und die Voraussetzungen ab, an die das Gesetz die Fondsmittel knüpft
  (`zuschussInnerhalbGrenze`, `anerkennung`); den Anspruch eines Geschädigten berechnet es nicht.
* **VwGH 2006/17/0381, 30. 1. 2007** (`ECLI:AT:VWGH:2007:2006170381.X02`): Aus den Bestimmungen des HWG 2005 und des KatFG 1996 ergebe sich keine Zuständigkeit der Landesregierung zur hoheitlichen Vollziehung; die
  Einräumung eines subjektiv-öffentlichen Rechts eines Geschädigten auf Zuschüsse des Bundes sei § 3 Abs 1 HWG 2005 »aber gerade nicht zu entnehmen« (die Gewährung einer solchen Beihilfe zähle zur Privatwirtschaftsverwaltung).
  **Anwendung:** Das Modell sagt deshalb nie „der Geschädigte erhält“; `Anerkennung` spricht nur von der Anerkennbarkeit dem Grunde nach (der Rechtssatz betrifft das HWG 2005 und nicht unmittelbar § 3 Z 3 lit a KatFG).
* **VwGH 2013/15/0149, 30. 6. 2015** (`ECLI:AT:VWGH:2015:2013150149.X07`): Die nach den auf Grundlage des § 3 KatFG 1996 erlassenen Landesrichtlinien ausbezahlte Beihilfe für Forstschäden ist
  »zur Gänze gemäß § 3 Abs. 1 Z 3 lit. a EStG 1988 steuerfrei«. Das betrifft das Einkommensteuerrecht und ist hier nicht modelliert.
* **VwGH 99/17/0184, 21. 5. 2003** (`ECLI:AT:VWGH:2003:1999170184.X01` und `X02`): Zum Übergang vom KatFG 1986 zum KatFG 1996 (§ 7 Abs 2, Abs 2a, Abs 5); nicht modelliert.

## Modellannahmen

* Beträge in Cent, Anteile in Hundertstel vH (Basispunkte): 1,23 vH sind 123, die Summe aller Anteile ist 10 000.
* Der Wortlaut des § 3 nennt Anteile für 2002 und ab 2003 (Z 1 und 3), 2002, 2003/2004 und ab 2005 (Z 2 und 4). Für Jahre vor 2002 gibt die geltende Fassung keine Anteile; das Modell liefert dann `none`.
  Den Vorwegabzug nennt der Einleitungssatz erst ab 2008; die Aufteilung (`teile`) gibt es daher nur ab 2008.

## Lesarten

* **Lesart 1 (Rundung):** Das Gesetz sagt nichts über die Rundung der Teilbeträge. Das Modell rundet jeden Teilbetrag auf volle Cent ab; die Summe der Teilbeträge liegt dann höchstens 5 Cent unter
  der Verteilungsbasis (`teile_summe_grenzen`; Unterschied zur kaufmännischen Rundung: `lesart_rundung_unterscheidet`).
* **Lesart 2 (Mittel unter dem Vorwegabzug):** Der Einleitungssatz nimmt „10 Millionen Euro jährlich“ von den Mitteln aus. Reichen die Mittel eines Jahres dafür nicht, sagt der Wortlaut nichts; das Modell setzt
  die Verteilungsbasis auf 0 (`basis_null_wenn_unter_abzug`).
* **Lesart 3 (Frost, Dürre, Sturm, Regen):** § 3 Z 1 nennt Frost, Dürre und starke Regenfälle nicht in der Liste der Ursachen; § 3 Z 3 lit a verweist für die „außergewöhnlichen Schäden“ auf Z 1, nennt diese
  Ursachen aber im Satz über die Versicherbarkeit. Ob sie dem Grunde nach unter Z 1 fallen, entscheidet das Modell nicht (`Anerkennung.offen`). Steht bei einem Schaden an landwirtschaftlichen Kulturen mit einer dieser Ursachen die Versicherbarkeit fest, ist er in jedem Fall nicht
  anzuerkennen (`versicherbar_schlaegt_offen`).
* **Lesart 4 (Orkan):** Die Liste in Z 1 nennt „Orkan“, der Versicherbarkeitssatz „Stürme“. Das Modell zählt den Orkan als Sturm (`inVersicherbarkeitsSatz`;
  Unterschied: `lesart_orkan_unterscheidet_gdw`).

## Befunde

* **Die Anteile ergeben in jedem Jahr ab 2002 genau 100 vH (`anteile_summe`):** 2002: 14,51 + 8,11 + 4,02 + 73,36; 2003 und 2004: 13,63 + 8,49 + 4,21 + 73,67; ab 2005: 13,63 + 8,89 + 4,21 + 73,27 (Z 1 mit Bund, Ländern und Gemeinden zusammengezählt).
  Das Gesetz nennt die Summe nirgends; es ist eine Eigenschaft der gezählten Zahlen.
* **Es wird nie mehr verteilt als die Basis, und höchstens 5 Cent bleiben übrig (`teile_summe_grenzen`),** und der Vorwegabzug ändert den Anteil des einzelnen Zwecks nicht, nur die Basis (`basis_abzug_2022`).
* **Der Bundeszuschuss zu einer Landesbeihilfe liegt genau bei 60 vH (`zuschuss_grenze_scharf`):** 60 000 Cent bei 100 000 Cent Beihilfe sind zulässig, 60 001 nicht.
* **Versicherbare Hagel- und Frostschäden sind nicht anzuerkennen, auch wenn die Ursache in der Liste des Z 1 steht (`hagel_versicherbar_nein_anerkennbar`, nur bei Schäden an landwirtschaftlichen Kulturen und festgestellter Versicherbarkeit):** Der Wortlaut der Klausel hängt an „soweit versicherbar“, einer Tatsache,
  zu der das Land Stellung nimmt; das Modell führt sie als `Wertung` (ganz versicherbar) und rechnet den
  teilweise versicherbaren Schaden mit `nachVersicherbarkeitCent` („soweit“).

## Nicht modelliert

* Die Verwendung innerhalb der Zwecke (Z 3 lit a bis p, Z 4 lit a bis p mit den Einzelwidmungen und Höchstbeträgen aus den Jahren 2001 bis 2018), die Abwicklung durch Richtlinien und der Anteil der Länder
  an den Beihilfen.
* Die Aufbringung der Mittel nach § 2 (Anteile an Einkommen- und Körperschaftsteuer nach dem Finanzausgleichsgesetz) und die Aufstockungsbeträge (§ 3a): Sie bestimmen die Höhe der Mittel, die als Eingabe kommt.
* Was ein „außergewöhnlicher Schaden“ ist und wann ein Schaden „versicherbar“ war: Das sind Wertungen (Parameter), keine Rechenregel.
* Der Fall des Jahres vor 2008 (anderer Einleitungssatz) und die Fassungen vor 2002.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Z 1 bis 4 KatFG 1996, VwGH 2006/17/0381 | `anteile_summe`, `teile_summe_grenzen`, `zuschuss_grenze_scharf`, `anerkennung_monoton`

namespace AustrianLawLean.KatFG.Verteilung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Anteile der Zwecke nach § 3 Z 1 bis 4 -/

/-- Die Zwecke des § 3: Z 1 für Bund, Länder und Gemeinden (Schäden im eigenen Vermögen), Z 2 (Einsatzgeräte der Feuerwehren),
    Z 3 (Beihilfen und Entgeltfortzahlung über die Länder), Z 4 (Hochwasser- und Lawinenschutz und weitere Widmungen). -/
inductive Zweck where
  /-- § 3 Z 1, erster Anteil: Bund. -/
  | schaedenBund
  /-- § 3 Z 1, zweiter Anteil: Länder. -/
  | schaedenLaender
  /-- § 3 Z 1, dritter Anteil: Gemeinden. -/
  | schaedenGemeinden
  /-- § 3 Z 2: Einsatzgeräte der Feuerwehren. -/
  | einsatzgeraete
  /-- § 3 Z 3: Beihilfen an Private und Entgeltfortzahlung (über die Länder). -/
  | beihilfenLaender
  /-- § 3 Z 4: Hochwasser- und Lawinenschutz, Wassergüte, Warnsystem und weitere Widmungen. -/
  | hochwasserschutz
  deriving DecidableEq, Repr

/-- Alle sechs Zwecke. -/
def alleZwecke : List Zweck :=
  [.schaedenBund, .schaedenLaender, .schaedenGemeinden, .einsatzgeraete, .beihilfenLaender, .hochwasserschutz]

/-- Der Anteil eines Zwecks an der Verteilungsbasis in Hundertstel vH (Basispunkten) für ein Jahr, **§ 3 Z 1 bis 4 KatFG**: Z 1 „im Jahr 2002: 2,66 vH und in den Jahren ab 2003: 1,23 vH für den Bund“ (und
    entsprechend Länder, Gemeinden), Z 2 „im Jahr 2002: 8,11 vH in den Jahren 2003 und 2004: 8,49 vH und in den Jahren ab 2005: 8,89 vH“, Z 3 „im Jahr 2002: 4,02 vH und in den Jahren ab 2003: 4,21 vH“, Z 4 „im Jahr 2002:
    73,36 vH in den Jahren 2003 und 2004: 73,67 vH und in den Jahren ab 2005: 73,27 vH“. Vor 2002: `none` (nicht in der geltenden Fassung). -/
def anteil (jahr : Nat) (z : Zweck) : Option Nat :=
  if jahr < 2002 then none
  else some (match z with
    | .schaedenBund => if jahr = 2002 then 266 else 123
    | .schaedenLaender => if jahr = 2002 then 316 else 331
    | .schaedenGemeinden => if jahr = 2002 then 869 else 909
    | .einsatzgeraete => if jahr = 2002 then 811 else if jahr ≤ 2004 then 849 else 889
    | .beihilfenLaender => if jahr = 2002 then 402 else 421
    | .hochwasserschutz => if jahr = 2002 then 7336 else if jahr ≤ 2004 then 7367 else 7327)

/-- **Satz (Anteile ergeben 100 vH):** In jedem Jahr ab 2002 ergeben die sechs Anteile zusammen genau 10 000 Hundertstel vH. Eine Eigenschaft der Zahlen des § 3 (kein Satz des Gesetzes). -/
theorem anteile_summe (jahr : Nat) (h : 2002 ≤ jahr) :
    (alleZwecke.map fun z => (anteil jahr z).getD 0).sum = 10000 := by
  simp only [alleZwecke, anteil, List.map, List.sum_cons, List.sum_nil]
  have h1 : ¬ jahr < 2002 := by omega
  simp only [h1, ite_false]
  by_cases h2 : jahr = 2002
  · subst h2; simp
  · by_cases h3 : jahr ≤ 2004
    · simp [h2, h3]
    · simp [h2, h3]

/-- Vor 2002 nennt die geltende Fassung keine Anteile. -/
theorem anteil_vor_2002 (z : Zweck) : anteil 2001 z = none := by simp [anteil]

/-- Beispiele an den Jahresgrenzen: 2002 (Bund 2,66 vH), 2003 (Bund 1,23 vH; Einsatzgeräte noch 8,49 vH), 2004 (Einsatzgeräte 8,49 vH), 2005 (Einsatzgeräte 8,89 vH). -/
theorem anteil_beispiele :
    anteil 2002 .schaedenBund = some 266 ∧ anteil 2003 .schaedenBund = some 123 ∧
    anteil 2003 .einsatzgeraete = some 849 ∧ anteil 2004 .einsatzgeraete = some 849 ∧
    anteil 2005 .einsatzgeraete = some 889 ∧ anteil 2025 .hochwasserschutz = some 7327 := by decide

/-! ## Vorwegabzug und Verteilungsbasis -/

/-- Der vorab ausgenommene Betrag in Cent, **§ 3 Einleitungssatz KatFG**: „jedoch mit Ausnahme von 10 Millionen Euro jährlich in den Jahren 2008 bis 2021 und von 30 Millionen Euro jährlich ab dem Jahr
    2022“. Vor 2008 nennt die Fassung keinen Betrag (`none`). Allfällige Aufstockungsbeträge (§ 3a) sind nicht Teil der Mittel gemäß § 2 und hier nicht abgezogen. -/
def vorwegabzug (jahr : Nat) : Option Nat :=
  if jahr < 2008 then none
  else if jahr ≤ 2021 then some 1000000000
  else some 3000000000

/-- Die Basis, auf die die Anteile anzuwenden sind (Lesart 2: Mittel unter dem Abzug ergeben 0), **§ 3 Einleitungssatz KatFG**. -/
def basis (jahr mittel : Nat) : Option Nat :=
  (vorwegabzug jahr).map fun a => mittel - a

/-- **Satz (Lesart 2):** Reichen die Mittel nicht für den Vorwegabzug, ist die Basis 0. -/
theorem basis_null_wenn_unter_abzug (jahr mittel a : Nat) (hj : vorwegabzug jahr = some a) (h : mittel ≤ a) :
    basis jahr mittel = some 0 := by
  simp [basis, hj]; omega

/-- **Satz (Vorwegabzug an der Grenze 2021/2022):** Bei Mitteln von 1 Milliarde Euro (100 000 000 000 Cent) beträgt die Basis 2021 genau 99 000 000 000 Cent, 2022 genau 97 000 000 000 Cent; 2007 gibt es sie nicht. -/
theorem basis_abzug_2022 :
    basis 2021 100000000000 = some 99000000000 ∧ basis 2022 100000000000 = some 97000000000 ∧
    basis 2007 100000000000 = none ∧ basis 2008 100000000000 = some 99000000000 := by decide

/-- Der Teilbetrag eines Zwecks in Cent (Lesart 1: abgerundet): `basis * Anteil / 10 000`, **§ 3 Z 1 bis 4 KatFG** in Verbindung mit dem Einleitungssatz. -/
def teil (jahr mittel : Nat) (z : Zweck) : Option Nat :=
  match basis jahr mittel, anteil jahr z with
  | some b, some a => some (b * a / 10000)
  | _, _ => none

/-- Die Teilbeträge aller sechs Zwecke in der Reihenfolge von `alleZwecke` (nur, wo das Gesetz Anteile und Abzug nennt, also ab 2008). -/
def teile (jahr mittel : Nat) : Option (List Nat) :=
  match basis jahr mittel with
  | none => none
  | some b => if jahr < 2002 then none else some (alleZwecke.map fun z => b * (anteil jahr z).getD 0 / 10000)

/-- Hilfssatz: Abgerundete Teile geben zusammen nie mehr als das Ganze (Anteile als Liste von Basispunkten). -/
theorem summe_abgerundet_le (b : Nat) (as : List Nat) :
    ((as.map fun a => b * a / 10000).sum) * 10000 ≤ b * as.sum := by
  induction as with
  | nil => simp
  | cons a r ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 : (b * a / 10000) * 10000 ≤ b * a := Nat.div_mul_le_self _ _
    rw [Nat.add_mul, Nat.mul_add]
    exact Nat.add_le_add h1 ih

/-- Hilfssatz: Abrunden verliert je Teil weniger als 1 Cent. -/
theorem summe_abgerundet_ge (b : Nat) (as : List Nat) :
    b * as.sum ≤ ((as.map fun a => b * a / 10000).sum) * 10000 + 9999 * as.length := by
  induction as with
  | nil => simp
  | cons a r ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have h1 : b * a ≤ (b * a / 10000) * 10000 + 9999 := by
      have := Nat.div_add_mod (b * a) 10000
      have := Nat.mod_lt (b * a) (show 10000 > 0 by decide)
      omega
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_succ]
    omega

/-- **Satz (Verteilung geht auf bis auf höchstens 5 Cent):** Für jedes Jahr ab 2008 und alle Mittel liegt die Summe der sechs Teilbeträge nie über der Basis und höchstens 5 Cent darunter
    (Lesart 1: Abrunden jedes Teilbetrags). -/
theorem teile_summe_grenzen (jahr mittel : Nat) (hj : 2008 ≤ jahr) :
    ∃ b l, basis jahr mittel = some b ∧ teile jahr mittel = some l ∧ l.sum ≤ b ∧ b ≤ l.sum + 5 := by
  have h2 : ¬ jahr < 2008 := by omega
  have h1 : ¬ jahr < 2002 := by omega
  have hb : ∃ b, basis jahr mittel = some b := by
    unfold basis vorwegabzug
    by_cases h5 : jahr ≤ 2021
    · exact ⟨mittel - 1000000000, by simp [h2, h5]⟩
    · exact ⟨mittel - 3000000000, by simp [h2, h5]⟩
  obtain ⟨b, hb⟩ := hb
  refine ⟨b, alleZwecke.map fun z => b * (anteil jahr z).getD 0 / 10000, hb, ?_, ?_, ?_⟩
  · simp [teile, hb, h1]
  · have := summe_abgerundet_le b (alleZwecke.map fun z => (anteil jahr z).getD 0)
    rw [anteile_summe jahr (by omega), List.map_map] at this
    exact Nat.le_of_mul_le_mul_right (by simpa [Function.comp_def] using this) (by decide : 0 < 10000)
  · have := summe_abgerundet_ge b (alleZwecke.map fun z => (anteil jahr z).getD 0)
    rw [anteile_summe jahr (by omega), List.map_map] at this
    have hl : alleZwecke.length = 6 := rfl
    rw [List.length_map, hl] at this
    simp only [Function.comp_def] at this
    omega

/-- **Beispiel (Nicht-Leerheit):** 2024 bei Mitteln von 1 Milliarde Euro: Basis 97 000 000 000 Cent (nach dem Abzug von 30 Millionen Euro); Z 1 gibt dem Bund 1,23 vH (1 193 100 000 Cent), den Ländern 3,31 vH,
    den Gemeinden 9,09 vH, Z 2 8,89 vH, Z 3 4,21 vH und Z 4 73,27 vH (71 071 900 000 Cent). -/
theorem beispiel_verteilung_2024 :
    teile 2024 100000000000 =
      some [1193100000, 3210700000, 8817300000, 8623300000, 4083700000, 71071900000] := by decide

/-! ## Z 3 lit a: Grenze von 60 vH der Beihilfe des Landes -/

/-- **§ 3 Z 3 lit a, letzter Satz KatFG:** „Die Fondsmittel dürfen im einzelnen Schadensfall 60 vH der Beihilfe des Landes nicht übersteigen.“ Eingabe: Zuschuss aus dem Fonds und Beihilfe des Landes in Cent. -/
def zuschussInnerhalbGrenze (zuschuss beihilfeLand : Nat) : Bool :=
  zuschuss * 100 ≤ 60 * beihilfeLand

/-- Der höchste zulässige Zuschuss in ganzen Cent (abgerundet). -/
def hoechstzuschuss (beihilfeLand : Nat) : Nat := 60 * beihilfeLand / 100

/-- **Satz (Höchstzuschuss ist die scharfe Grenze):** Der Zuschuss ist genau dann innerhalb der Grenze, wenn er den abgerundeten Höchstzuschuss nicht übersteigt. -/
theorem innerhalb_gdw_hoechst (zuschuss beihilfeLand : Nat) :
    zuschussInnerhalbGrenze zuschuss beihilfeLand = true ↔ zuschuss ≤ hoechstzuschuss beihilfeLand := by
  unfold zuschussInnerhalbGrenze hoechstzuschuss
  rw [decide_eq_true_iff, Nat.le_div_iff_mul_le (by omega)]

/-- **Satz (Monotonie):** Wer mit einem Zuschuss innerhalb der Grenze liegt, bleibt es bei jeder höheren Beihilfe. -/
theorem innerhalb_mono (z b b' : Nat) (h : zuschussInnerhalbGrenze z b = true) (hb : b ≤ b') :
    zuschussInnerhalbGrenze z b' = true := by
  unfold zuschussInnerhalbGrenze at *
  simp only [decide_eq_true_iff] at *
  omega

/-- **Satz (Grenze beidseitig):** Bei 1 000 Euro Landesbeihilfe (100 000 Cent) sind 60 000 Cent zulässig, 60 001 nicht; bei 3 Cent Beihilfe ist 1 Cent zulässig (1,8 Cent Grenze), 2 Cent nicht. -/
theorem zuschuss_grenze_scharf :
    zuschussInnerhalbGrenze 60000 100000 = true ∧ zuschussInnerhalbGrenze 60001 100000 = false ∧
    zuschussInnerhalbGrenze 1 3 = true ∧ zuschussInnerhalbGrenze 2 3 = false := by decide

/-! ## Anerkennung von Schäden (§ 3 Z 1 und Z 3 lit a) -/

/-- Die Ursache des Schadens: die zehn Ursachen der Liste in Z 1 und die Ursachen, die Z 3 lit a im Satz über die Versicherbarkeit nennt, ohne dass sie in der Liste stehen. -/
inductive Ursache where
  | hochwasser | erdrutsch | bodenbewegung | vermurung | lawine | erdbeben | schneedruck | orkan | bergsturz | hagel
  /-- Frost: nur im Versicherbarkeitssatz genannt. -/
  | frost
  /-- Dürre: nur im Versicherbarkeitssatz genannt. -/
  | duerre
  /-- Sturm: nur im Versicherbarkeitssatz genannt (die Liste nennt „Orkan“). -/
  | sturm
  /-- Starke oder anhaltende Regenfälle: nur im Versicherbarkeitssatz genannt. -/
  | starkregen
  /-- Jede andere Ursache. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Ursache steht in der Liste des **§ 3 Z 1 KatFG**: „Hochwasser, Erdrutsch, natürlich induzierte vertikale Bodenbewegungen (insbesondere Erdsenkungen), Vermurung, Lawinen, Erdbeben,
    Schneedruck, Orkan, Bergsturz und Hagel“. -/
def inListeZ1 : Ursache → Bool
  | .hochwasser | .erdrutsch | .bodenbewegung | .vermurung | .lawine | .erdbeben | .schneedruck | .orkan | .bergsturz | .hagel => true
  | _ => false

/-- Die Ursache ist eine der im Satz über die Versicherbarkeit genannten (**§ 3 Z 3 lit a, zweiter Satz**): Hagel, Frost, Dürre, Stürme, starke oder anhaltende Regenfälle. Lesart 4: Ein Orkan zählt als Sturm. -/
def inVersicherbarkeitsSatz : Ursache → Bool
  | .hagel | .frost | .duerre | .sturm | .orkan | .starkregen => true
  | _ => false

/-- Das Ergebnis der Prüfung, ob ein Schaden im Vermögen Privater dem Grunde nach unter § 3 Z 3 lit a fällt. Es sagt nichts über einen Anspruch des Geschädigten (VwGH 2006/17/0381). -/
inductive Anerkennung where
  /-- Nicht anzuerkennen: entweder versicherbar bei landwirtschaftlicher Kultur („nicht anzuerkennen, soweit sie versicherbar gewesen sind“) oder kein außergewöhnlicher Schaden. -/
  | nichtAnzuerkennen
  /-- Ursache ohne Bezug zu Z 1 oder zum Versicherbarkeitssatz (Modell: `sonstige`). -/
  | ursacheNichtGenannt
  /-- Nach den Tatsachen anerkennbar: kein Ausschluss, Ursache in der Liste, außergewöhnlich. -/
  | anerkennbar
  /-- Das Modell entscheidet nicht (offene Wertung oder Lesart 3). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Anerkennbarkeit dem Grunde nach, **§ 3 Z 3 lit a in Verbindung mit Z 1 KatFG**. `kultur` sagt, ob es ein Schaden an landwirtschaftlichen Kulturen ist; `versicherbar` ist die Stellungnahme des Landes zur
    Versicherbarkeit (Wertung; `ja` heißt: der ganze Schaden war versicherbar. War er nur zum Teil versicherbar, rechnet
    `nachVersicherbarkeitCent` den Rest, und für diesen Rest ist `nein` einzugeben); `aussergewoehnlich` ist die Wertung „außergewöhnlicher Schaden“. Feststehende Ausschlüsse gehen offenen Wertungen vor. -/
def anerkennung (u : Ursache) (kultur : Bool) (versicherbar aussergewoehnlich : Wertung) : Anerkennung :=
  if kultur && inVersicherbarkeitsSatz u && versicherbar == .ja then .nichtAnzuerkennen
  else if u == .sonstige then .ursacheNichtGenannt
  else if aussergewoehnlich == .nein then .nichtAnzuerkennen
  else if !(inListeZ1 u) then .offen
  else if aussergewoehnlich == .offen then .offen
  else if kultur && inVersicherbarkeitsSatz u && versicherbar == .offen then .offen
  else .anerkennbar

/-- Ergebnis: flacher Ergebnistyp mit dem Offen-Ausgang `Anerkennung.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Anerkennung :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Anerkennung.offen

/-- **Satz (Feststehend schlägt offen):** Ist der Schaden an einer landwirtschaftlichen Kultur versicherbar gewesen und die Ursache im Versicherbarkeitssatz genannt, ist er nicht anzuerkennen, ob die andere
    Wertung offen ist oder nicht. -/
theorem versicherbar_schlaegt_offen (u : Ursache) (h : inVersicherbarkeitsSatz u = true) (a : Wertung) :
    anerkennung u true .ja a = .nichtAnzuerkennen := by
  simp [anerkennung, h]

/-- **Satz (Monotonie):** Entscheidet man eine offene Wertung (Stellungnahme zur Versicherbarkeit, außergewöhnlicher Schaden), verfeinert sich das Ergebnis. -/
theorem anerkennung_monoton (u : Ursache) (kultur : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung × Wertung => anerkennung u kultur w.1 w.2) := by
  intro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  change Wertung.Verfeinert a a' at ha
  change Wertung.Verfeinert b b' at hb
  change anerkennung u kultur a b = .offen ∨ anerkennung u kultur a b = anerkennung u kultur a' b'
  cases u <;> cases kultur <;> cases a <;> cases a' <;> cases b <;> cases b' <;>
    simp_all [Wertung.Verfeinert, anerkennung, inListeZ1, inVersicherbarkeitsSatz]

/-- **Satz (nicht außergewöhnlich schließt aus):** Verneint die Wertung „außergewöhnlicher Schaden“, ist ein Schaden mit einer Ursache aus der Liste nicht anzuerkennen, auch wenn die Versicherbarkeit offen ist. -/
theorem nicht_aussergewoehnlich_schlaegt_offen (u : Ursache) (h : inListeZ1 u = true) :
    anerkennung u true .offen .nein = .nichtAnzuerkennen := by
  cases u <;> simp_all [anerkennung, inListeZ1, inVersicherbarkeitsSatz]

/-- **Beispiele (jeder Ausgang, auch Orkan als Sturm nach Lesart 4):** Hagelschaden an Kulturen, nicht versicherbar und außergewöhnlich: anerkennbar (`hagel_versicherbar_nein_anerkennbar`); versicherbar: nicht anzuerkennen;
    Versicherbarkeit nicht geklärt: offen; Hochwasser im Haus (keine Kultur): anerkennbar, auch wenn „versicherbar“ gelten würde; Ursache `sonstige`: nicht genannt; Frost ohne Versicherbarkeit: offen (Lesart 3). -/
theorem hagel_versicherbar_nein_anerkennbar :
    anerkennung .hagel true .nein .ja = .anerkennbar ∧
    anerkennung .hagel true .ja .ja = .nichtAnzuerkennen ∧
    anerkennung .hagel true .offen .ja = .offen ∧
    anerkennung .hochwasser false .ja .ja = .anerkennbar ∧
    anerkennung .sonstige false .nein .ja = .ursacheNichtGenannt ∧
    anerkennung .frost true .nein .ja = .offen ∧
    anerkennung .frost true .ja .ja = .nichtAnzuerkennen ∧
    anerkennung .hochwasser false .nein .offen = .offen ∧
    anerkennung .orkan true .ja .ja = .nichtAnzuerkennen ∧ anerkennung .orkan true .nein .ja = .anerkennbar := by decide

/-! ## Lesarten an Beispielen -/

/-- Gegenlesart zu Lesart 1: kaufmännisch gerundeter Teilbetrag. -/
def teilKaufmaennisch (jahr mittel : Nat) (z : Zweck) : Option Nat :=
  match basis jahr mittel, anteil jahr z with
  | some b, some a => some ((b * a + 5000) / 10000)
  | _, _ => none

/-- **Lesart 1, Unterschied am Beispiel:** Bei einer Basis von 150 Cent ist der Anteil des Bundes (1,23 vH) 1,845 Cent; das Modell
    rundet auf 1 Cent ab, kaufmännische Rundung gäbe 2 Cent. -/
theorem lesart_rundung_unterscheidet :
    teil 2024 (3000000000 + 150) .schaedenBund = some 1 ∧
    teilKaufmaennisch 2024 (3000000000 + 150) .schaedenBund = some 2 := by decide

/-- Gegenlesart zu Lesart 4: Ein Orkan ist kein „Sturm“ des Versicherbarkeitssatzes. -/
def inVersicherbarkeitsSatzOhneOrkan : Ursache → Bool
  | .orkan => false
  | u => inVersicherbarkeitsSatz u

/-- **Lesart 4, Unterschied:** Die beiden Lesarten gehen genau beim Orkan auseinander; dort schließt das Modell den versicherbaren
    Kulturschaden aus. -/
theorem lesart_orkan_unterscheidet_gdw (u : Ursache) :
    (inVersicherbarkeitsSatz u ≠ inVersicherbarkeitsSatzOhneOrkan u ↔ u = .orkan) ∧
    anerkennung .orkan true .ja .ja = .nichtAnzuerkennen := by
  cases u <;> decide

/-! ## „soweit sie versicherbar gewesen sind“ -/

/-- § 3 Z 3 lit a, Versicherbarkeitssatz: Der Ausschluss reicht nur, **soweit** der Schaden versicherbar war. Vom Schaden (Cent) bleibt
    nach diesem Satz der nicht versicherbar gewesene Teil; das gilt nur für landwirtschaftliche Kulturen und die dort genannten
    Ursachen. Die übrigen Voraussetzungen der Anerkennung prüft `anerkennung`. Ein versicherbarer Teil, der größer ist als der Schaden,
    ist eine unmögliche Eingabe und gibt kein Ergebnis. -/
def nachVersicherbarkeitCent (u : Ursache) (kultur : Bool) (schadenCent versicherbarCent : Nat) : Option Nat :=
  if schadenCent < versicherbarCent then none
  else some (if kultur && inVersicherbarkeitsSatz u then schadenCent - versicherbarCent else schadenCent)

/-- **Satz:** Nie mehr als der Schaden; ohne Kultur bleibt er ganz. -/
theorem nachVersicherbarkeit_grenzen (u : Ursache) (k : Bool) (s v : Nat) (h : v ≤ s) :
    (∃ r, nachVersicherbarkeitCent u k s v = some r ∧ r ≤ s) ∧ nachVersicherbarkeitCent u false s v = some s := by
  unfold nachVersicherbarkeitCent
  simp only [Nat.not_lt.mpr h, ↓reduceIte]
  refine ⟨⟨_, rfl, ?_⟩, by simp⟩
  split <;> omega

/-- **Teilweise versicherbar:** Von 10 000 Euro Hagelschaden an Kulturen waren 6 000 Euro versicherbar: 4 000 Euro bleiben; beim
    Hochwasser im Wohnhaus bleibt alles, ebenso bei Kulturen mit einer Ursache außerhalb des Versicherbarkeitssatzes. -/
theorem nachVersicherbarkeit_beispiel :
    nachVersicherbarkeitCent .hagel true 1000000 600000 = some 400000 ∧ nachVersicherbarkeitCent .hochwasser false 1000000 600000 = some 1000000 ∧
    nachVersicherbarkeitCent .hochwasser true 1000000 600000 = some 1000000 ∧
    nachVersicherbarkeitCent .orkan true 1000000 600000 = some 400000 := by
  decide

/-- **Grenze der unmöglichen Eingabe:** Der ganze Schaden versicherbar gibt null Cent, ein Cent mehr gibt kein Ergebnis. -/
theorem nachVersicherbarkeit_unmoeglich :
    nachVersicherbarkeitCent .hagel true 1000000 1000000 = some 0 ∧ nachVersicherbarkeitCent .hagel true 1000000 1000001 = none ∧
    nachVersicherbarkeitCent .hochwasser false 1000000 1000001 = none := by
  decide

end AustrianLawLean.KatFG.Verteilung
