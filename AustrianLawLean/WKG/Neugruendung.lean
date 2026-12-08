import AustrianLawLean.WKG.Kammerumlage

/-!
# Neugründung: Entfall der Umlage 2 für beschäftigte Arbeitnehmer (§ 1 Z 7 und § 4 Abs 2 NeuFöG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026 (gleichlautend mit dem Abruf vom 8. Dezember), CC BY 4.0. Neugründungs-Förderungsgesetz (NeuFöG, BGBl. I Nr. 106/1999): § 1 (`NOR40130996`), § 2 (`NOR40062131`), § 3 (`NOR12057928`),
§ 4 (`NOR40220732`); alle vier lauten im RIS zum 1. Jänner 2027 und zum 1. Jänner 2028 gleich. Die Umlage selbst steht in `WKG.Kammerumlage` (WKG § 122, `NOR40193339`). **Keine Vollständigkeitsbehauptung**; die Befreiungen der Z 1 bis 6 (Gebühren, Grunderwerbsteuer und andere) sind nicht
modelliert.

Zitate:
* **§ 1 Z 7 NeuFöG:** „Zur Förderung der Neugründung von Betrieben werden nach Maßgabe der §§ 2 bis 6 nicht erhoben: […] 7. die für beschäftigte Arbeitnehmer (Dienstnehmer) anfallenden Dienstgeberbeiträge
  zum Familienlastenausgleichsfonds (§§ 41 ff des Familienlastenausgleichsgesetzes 1967), Wohnbauförderungsbeiträge des Dienstgebers oder Auftraggebers (§ 3 Abs. 2 des Bundesgesetzes über die Einhebung eines
  Wohnbauförderungsbeitrages), Beiträge zur gesetzlichen Unfallversicherung (§ 51 Abs. 1 Z 2, § 52 und § 53a des Allgemeinen Sozialversicherungsgesetzes) unbeschadet des Bestandes der Pflichtversicherung in der
  gesetzlichen Unfallversicherung sowie die in diesem Zeitraum für beschäftigte Arbeitnehmer anfallende Kammerumlage nach § 122 Abs. 7 und 8 des Wirtschaftskammergesetzes 1998 nach Maßgabe folgender Bestimmungen:
  – Die Begünstigung kann im Kalendermonat der Neugründung sowie in den folgenden 35 Kalendermonaten für beschäftigte Arbeitnehmer (Dienstnehmer) in Anspruch genommen werden. – Die Begünstigung besteht für den
  Kalendermonat, in dem erstmals ein Arbeitnehmer (Dienstnehmer) beschäftigt wird und die folgenden elf Kalendermonate. Erfolgt die erstmalige Beschäftigung vor der Neugründung, beginnt der Begünstigungszeitraum mit
  dem Kalendermonat der Neugründung. – Ab dem zwölften Kalendermonat, das dem Kalendermonat der Neugründung folgt, ist die Begünstigung nur noch für die ersten drei beschäftigten Arbeitnehmer (Dienstnehmer)
  anzuwenden.“
* **§ 3 NeuFöG:** „Als Kalendermonat der Neugründung gilt jener, in dem der Betriebsinhaber erstmals werbend nach außen in Erscheinung tritt.“
* **§ 4 Abs 2 NeuFöG:** „Die Wirkungen nach § 1 Z 7 treten nur dann ein, wenn der Betriebsinhaber ein amtliches Formular im Sinne des Abs. 1 erstellt.“
* **§ 2 NeuFöG (Begriff, gekürzt):** Die Neugründung liegt vor, wenn 1. durch Schaffung einer bisher nicht vorhandenen betrieblichen Struktur ein Betrieb neu eröffnet wird, der der Erzielung von Einkünften im Sinne des § 2 Abs. 3
  Z 1 bis 3 EStG 1988 dient, 2. die die Betriebsführung innerhalb von zwei Jahren beherrschende Person sich bisher nicht in vergleichbarer Art beherrschend betrieblich betätigt hat, 3. keine bloße Änderung der Rechtsform
  vorliegt, 4. kein bloßer Wechsel in der Person des Betriebsinhabers vorliegt und 5. im Kalendermonat der Neugründung und in den folgenden elf Kalendermonaten die betriebliche Struktur nicht durch Erweiterung um bereits
  bestehende andere Betriebe oder Teilbetriebe verändert wird.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "NeuFöG §1" --gericht Vwgh`: 12 Treffer, zehn gelesen; sie betreffen Z 3 und Z 4 (Gebühren, Grunderwerbsteuer), keine zu Z 7. `--gericht Vfgh`: 0 Treffer. **Zur Zählung der Kammerumlage und zur Auslegung der drei
Zeitregeln liegt keine Entscheidung vor** (die Lesarten unten sind Wortlautauslegung).

## Spannungen

* **Veralteter Verweis „§ 122 Abs. 7 und 8 WKG“:** Heute ist Abs 7 die Überweisung der Umlage an die Bundeskammer und Abs 8 die Umlage der Landeskammern; die Umlage der Bundeskammer steht in Abs 9. Die Umlage der Landeskammern stand
  nach der Fassung vom 31. Dezember 2018 (`NOR40152463`) in Abs 7, die der Bundeskammer in Abs 8. Das Modell liest den Verweis als die **Umlage 2 beider Körperschaften** (heute Abs 8 und 9; Lesart nach der früheren Zählung); wörtlich nach
  heutiger Zählung wäre die Umlage der Bundeskammer (Abs 9) nicht erfasst. Die Umlage 1 (Abs 1) ist in keiner Lesart erfasst. VwGH Ra 2021/13/0097 (17. Jänner 2023), Rechtssatz L04, schreibt: „§ 122 Abs. 7 und 8 WKG 1998 verweisen auf diese Bestimmung“ (§ 41 FamLAG 1967); das betrifft aber Zuschläge der Jahre 2010 bis 2012, als die frühere Zählung galt, und sagt nichts über die heutige Zählung. VwGH 2009/15/0169 (Monate November und Dezember 2008) nennt Abs 7 und 8 als die „im Beschwerdefall anzuwendende Regelung“ der „Kammerumlage 2“ (Rechtssatz X02), ebenfalls in der damaligen Zählung.
* **Drei Zeitregeln, zwei Lesarten (`je_dienstnehmer_grosszuegiger`, `lesarten_klaffen`):** Der Wortlaut „in dem erstmals ein Arbeitnehmer (Dienstnehmer) beschäftigt wird“ kann den ersten Arbeitnehmer des Betriebs meinen (Lesart B: ein
  Zeitraum von zwölf Monaten für den Betrieb) oder für jeden Arbeitnehmer gelten (Lesart A: zwölf Monate ab seiner Beschäftigung). In beiden Lesarten gelten die 36 Monate seit der Neugründung und ab dem zwölften Monat nach der
  Neugründung die Beschränkung auf die ersten drei Arbeitnehmer. Lesart A ist für den Arbeitnehmer nie ungünstiger; wer nach Monaten eingestellt wird, gewinnt oder verliert die Befreiung je nach Lesart.

## Befunde

* **Befreit ist nur die Umlage 2, nicht die Umlage 1:** Neugründer zahlen die Umlage 1 (Vorsteuer, bei Jahresumsätzen über 150 000 Euro) trotz Förderung; nur der Zuschlag zum Dienstgeberbeitrag entfällt für die begünstigten Arbeitnehmer. Das ist Wortlautauslegung: § 1 Z 7 nennt „die in diesem Zeitraum für beschäftigte Arbeitnehmer anfallende Kammerumlage“ nach den (früheren) Absätzen der Umlage 2, die Umlage 1 hängt nicht an Arbeitnehmern; Rechtsprechung dazu gibt es nicht.
* **Ohne amtliches Formular keine Befreiung (`ohne_formular_nichts`).**
* **Nach 36 Monaten ist Schluss (`nach_36_monaten_nichts`); ab dem zwölften Monat nur noch für die ersten drei Arbeitnehmer (`ab_monat_12_nur_drei`).**

**Annahmen:** (1) Monate sind fortlaufende Zahlen (zum Beispiel 12 mal Jahr plus Monat); „Kalendermonat der Neugründung“ ist `gruendung`. (2) Der Rang eines Arbeitnehmers ist die Reihenfolge seiner Beschäftigung im Betrieb
(1 für den ersten); wer mit der Zählung „die ersten drei beschäftigten Arbeitnehmer“ gemeint ist (gleichzeitig Beschäftigte oder der Reihe nach Eingestellte), ist nicht entschieden; das Modell nimmt den Rang als Eingabe. (3) Der Wegfall
der Beiträge der Z 7 außer der Umlage 2 (Dienstgeberbeitrag, Wohnbauförderung, Unfallversicherung) ist nicht modelliert. (4) Die Voraussetzungen des § 2 sind Eingaben ohne Vorgabe.

## Nicht modelliert

* Z 1 bis 6 (Gebühren, Grunderwerbsteuer, Gesellschaftsteuer und andere), die Beratung der Berufsvertretung nach § 4 Abs 3, die elektronische Erklärung nach § 4 Abs 4, die Befreiung von Dienstgeberbeitrag, Wohnbauförderungsbeitrag und
  Unfallversicherungsbeitrag, die Nachversteuerung bei Wegfall der Voraussetzungen, die Fälle der Z 7 mit mehreren Betriebsinhabern.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WKG.Neugruendung

/-- Die Voraussetzungen der Neugründung nach § 2 NeuFöG als fünf Ja-Nein-Eingaben (ohne Vorgabe). -/
structure Voraussetzungen where
  /-- Z 1: neue betriebliche Struktur, Betrieb für Einkünfte nach § 2 Abs 3 Z 1 bis 3 EStG 1988. -/
  neueStruktur : Bool
  /-- Z 2: die beherrschende Person hat sich bisher nicht in vergleichbarer Art betrieblich betätigt. -/
  nichtVergleichbarBetaetigt : Bool
  /-- Z 3: keine bloße Änderung der Rechtsform. -/
  keineRechtsformaenderung : Bool
  /-- Z 4: kein bloßer Wechsel des Betriebsinhabers. -/
  keinWechselDesInhabers : Bool
  /-- Z 5: keine Erweiterung um bestehende Betriebe in den ersten zwölf Monaten. -/
  keineErweiterung : Bool

/-- Neugründung im Sinn des § 2 NeuFöG: alle fünf Voraussetzungen erfüllt. -/
def neugruendung (v : Voraussetzungen) : Bool :=
  v.neueStruktur && v.nichtVergleichbarBetaetigt && v.keineRechtsformaenderung && v.keinWechselDesInhabers && v.keineErweiterung

/-- Das Fenster der Begünstigung (1. und 2. Strich in § 1 Z 7): Beginn `start` (der Monat der erstmaligen Beschäftigung, nicht vor der Neugründung `gruendung`), zwölf Monate
    (`start` und die folgenden elf), und höchstens bis zum 35. Monat nach der Neugründung. -/
def fenster (start gruendung m : Nat) : Bool := decide (start ≤ m ∧ m ≤ start + 11 ∧ m ≤ gruendung + 35)

/-- Dritter Strich: ab dem zwölften Kalendermonat nach der Neugründung nur noch für die ersten drei Arbeitnehmer (`rang` ≤ 3). -/
def hoechstensDrei (gruendung m rang : Nat) : Bool := decide (m < gruendung + 12 ∨ rang ≤ 3)

/-- **Lesart A:** Für jeden Arbeitnehmer gilt der Zeitraum von zwölf Monaten ab seiner Beschäftigung (`einstellung`, Monat); beginnt er vor der Neugründung, mit dem Monat der Neugründung. -/
def lesartJeDienstnehmer (gruendung einstellung m rang : Nat) : Bool :=
  fenster (max gruendung einstellung) gruendung m && hoechstensDrei gruendung m rang

/-- **Lesart B:** Der Zeitraum von zwölf Monaten gilt ab der erstmaligen Beschäftigung eines Arbeitnehmers im Betrieb (`erste`, Monat) für alle Arbeitnehmer, die in `m` beschäftigt sind
    (`einstellung ≤ m`). -/
def lesartErsterDienstnehmer (gruendung erste einstellung m rang : Nat) : Bool :=
  decide (einstellung ≤ m) && fenster (max gruendung erste) gruendung m && hoechstensDrei gruendung m rang

/-- Ist die Umlage 2 für einen Arbeitnehmer im Monat `m` nicht zu erheben? Voraussetzungen: Neugründung (§ 2), amtliches Formular erstellt (§ 4 Abs 2), Zeitregeln (Lesart A oder B). -/
def befreit (v : Voraussetzungen) (formular : Bool) (zeit : Bool) : Bool := neugruendung v && formular && zeit

/-- Die Umlage 2 eines Lohnmonats in Cent nach Neugründungsförderung: null, wenn befreit, sonst nach `WKG.Kammerumlage.ku2`. -/
def ku2Neu (befreit : Bool) (jahr lohn : Nat) (alterBefreit : Bool) (satz : Nat) : Nat :=
  if befreit then 0 else WKG.Kammerumlage.ku2 jahr lohn alterBefreit satz

/-! ## Sätze -/

/-- Ohne amtliches Formular tritt die Befreiung nicht ein (§ 4 Abs 2), gleich wie die Zeitregeln (Definitionssatz, ausgewiesen: entfaltet `befreit`). -/
theorem ohne_formular_nichts (v : Voraussetzungen) (zeit : Bool) : befreit v false zeit = false := by
  simp [befreit]

/-- Ohne Neugründung (§ 2) keine Befreiung (Definitionssatz, ausgewiesen: entfaltet `befreit`). -/
theorem ohne_neugruendung_nichts (v : Voraussetzungen) (h : neugruendung v = false) (f zeit : Bool) : befreit v f zeit = false := by
  simp [befreit, h]

/-- Nach den 36 Monaten (Neugründungsmonat und die folgenden 35) gibt es in keiner Lesart eine Begünstigung (Definitionssatz, ausgewiesen: entfaltet `fenster`; der Gehalt liegt im ersten Strich von § 1 Z 7). -/
theorem nach_36_monaten_nichts (g e m rang : Nat) (h : g + 35 < m) :
    lesartJeDienstnehmer g e m rang = false ∧ lesartErsterDienstnehmer g e e m rang = false := by
  constructor
  · simp only [lesartJeDienstnehmer, fenster, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    left; omega
  · simp only [lesartErsterDienstnehmer, fenster, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    left; right; omega

/-- Ab dem zwölften Kalendermonat nach der Neugründung bekommt der vierte und jeder weitere Arbeitnehmer in keiner Lesart eine Begünstigung (Definitionssatz, ausgewiesen: entfaltet `hoechstensDrei`; der Gehalt liegt im dritten Strich von § 1 Z 7). -/
theorem ab_monat_12_nur_drei (g e m rang : Nat) (hm : g + 12 ≤ m) (hr : 4 ≤ rang) :
    lesartJeDienstnehmer g e m rang = false ∧ lesartErsterDienstnehmer g e e m rang = false := by
  have h : hoechstensDrei g m rang = false := by
    simp only [hoechstensDrei, decide_eq_false_iff_not]; omega
  simp [lesartJeDienstnehmer, lesartErsterDienstnehmer, h]

/-- In den ersten zwölf Monaten (Monat der Neugründung und die folgenden elf), beginnend mit der Beschäftigung im Gründungsmonat, bekommt jeder Arbeitnehmer in Lesart A
    die Begünstigung (gleich welcher Rang). -/
theorem erste_zwoelf_monate_alle (g m rang : Nat) (h : m ≤ g + 11) (h0 : g ≤ m) :
    lesartJeDienstnehmer g g m rang = true := by
  simp only [lesartJeDienstnehmer, fenster, hoechstensDrei, Nat.max_self, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beginnt die Beschäftigung vor der Neugründung, beginnt der Begünstigungszeitraum mit dem Monat der Neugründung (zweiter Strich, zweiter Satz; Definitionssatz, ausgewiesen: rechnet nur `max`). -/
theorem beschaeftigung_vor_gruendung (g e : Nat) (h : e ≤ g) : max g e = g := by
  omega

/-- **Lesart A ist nie ungünstiger als Lesart B:** Wer in Lesart B (ab der ersten Beschäftigung des Betriebs) befreit ist, ist es in Lesart A (ab seiner eigenen Beschäftigung) auch, soweit er
    in dem Monat beschäftigt ist und nicht vor dem ersten Arbeitnehmer des Betriebs eingestellt wurde. -/
theorem je_dienstnehmer_grosszuegiger (g erste einst m rang : Nat) (h1 : erste ≤ einst) (h2 : einst ≤ m)
    (hB : lesartErsterDienstnehmer g erste einst m rang = true) : lesartJeDienstnehmer g einst m rang = true := by
  simp only [lesartErsterDienstnehmer, lesartJeDienstnehmer, fenster, hoechstensDrei, Bool.and_eq_true, decide_eq_true_eq] at hB ⊢
  omega

/-- Beispiel: Neugründung im Monat 0, erster Arbeitnehmer im Monat 0, ein zweiter im Monat 20 (Rang 2) und ein vierter im Monat 3 (Rang 4). In Lesart A ist der zweite Arbeitnehmer im Monat 25 befreit,
    in Lesart B nicht; der vierte ist im Monat 11 befreit und im Monat 12 nicht mehr (in beiden Lesarten ab Monat 12 nicht). -/
theorem lesarten_klaffen :
    lesartJeDienstnehmer 0 20 25 2 = true ∧ lesartErsterDienstnehmer 0 0 20 25 2 = false ∧
    lesartJeDienstnehmer 0 3 11 4 = true ∧ lesartJeDienstnehmer 0 3 12 4 = false ∧
    lesartErsterDienstnehmer 0 0 3 11 4 = true ∧ lesartErsterDienstnehmer 0 0 3 12 4 = false := by
  decide

/-- Grenzen der 36 Monate und der Zwölf-Monats-Fenster in Lesart A: Monat 35 ja (Neugründung Monat 0, Einstellung Monat 30, Rang 2), Monat 36 nein; zwölf Monate ab Einstellung 5
    (Monate 5 bis 16): Monat 16 ja für Rang 3, Monat 17 nein. -/
theorem grenzen :
    lesartJeDienstnehmer 0 30 35 2 = true ∧ lesartJeDienstnehmer 0 30 36 2 = false ∧
    lesartJeDienstnehmer 0 5 16 3 = true ∧ lesartJeDienstnehmer 0 5 17 3 = false := by
  decide

/-- Beispiel: Die Neugründung mit allen Voraussetzungen und Formular befreit die Umlage 2 (11,60 Euro bei 4 000 Euro Lohn und 0,29 vH 2026); ohne Formular fällt sie an. -/
theorem ku2_neu_beispiel :
    let v : Voraussetzungen := ⟨true, true, true, true, true⟩
    ku2Neu (befreit v true (lesartJeDienstnehmer 0 0 5 1)) 2026 400000 false WKG.Kammerumlage.hoechstKu2Land = 0 ∧
    ku2Neu (befreit v false (lesartJeDienstnehmer 0 0 5 1)) 2026 400000 false WKG.Kammerumlage.hoechstKu2Land = 1160 := by
  decide

end AustrianLawLean.WKG.Neugruendung
