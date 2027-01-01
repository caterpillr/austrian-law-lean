import AustrianLawLean.Grundlagen.Wertung

/-!
# Geltungsbereich, Begriffe und Abtretung (§§ 1 bis 5, 8 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 1 (`NOR40232291`), § 2 (`NOR40033018`), § 3 (`NOR40280884`), § 4 (`NOR40033020`), § 5 (`NOR40033021`), § 8 (`NOR40033024`).

Zitate:
* **§ 1 BMSVG** (`NOR40232291`):
  * § 1 Abs 1 Satz 2: „Teiles gelten für Arbeitsverhältnisse, die auf einem privatrechtlichen Vertrag beruhen.“
  * § 1 Abs 2 Satz 1: „Ausgenommen sind Arbeitsverhältnisse und freie Dienstverhältnisse“
  * § 1 Abs 2 Z 2: „der land- und forstwirtschaftlichen Arbeiter im Sinne des Landarbeitsgesetzes 2021, BGBl. I Nr. 78/2021; für diese ist der 2. Teil anzuwenden;“
* **§ 2 BMSVG** (`NOR40033018`):
  * § 2: „Für Arbeitsverhältnisse, die dem Bauarbeiter-Urlaubs- und Abfertigungsgesetz (BUAG), BGBl. Nr. 414/1972, unterliegen, gelten die Bestimmungen des 1. Teiles sowie §§ 46, 48 und 49 dieses Bundesgesetzes nach Maßgabe der Bestimmungen des BUAG.“
* **§ 3 BMSVG** (`NOR40280884`):
  * § 3 Satz 1: „Im Sinne dieses Bundesgesetzes sind:“
  * § 3 Z 1: „Altabfertigungsanwartschaft: fiktive Abfertigung nach dem Angestelltengesetz, BGBl. Nr. 292/1921, dem Arbeiter-Abfertigungsgesetz, BGBl. Nr. 107/1979, und dem Gutsangestelltengesetz, BGBl. Nr. 538/1923, dem § 32 Abs. 5 und 6 ORF-Gesetz, BGBl. I Nr. 83/2001, fiktive Abfertigungen der Angestellten der Österreichischen Bundesbahnen, auf deren Dienstverhältnisse die allgemeinen Vertragsbedingungen für Dienstverträge bei den Österreichischen Bundesbahnen (AVB) zur Anwendung kommen, sowie fiktives außerordentliches Entgelt nach dem Hausgehilfen- und Hausangestelltengesetz, BGBl. Nr. 235/1962, zum Zeitpunkt des Übertritts nach § 47;“
  * § 3 Z 2: „Anwartschaftsberechtigter: der Arbeitnehmer, für den Beiträge nach §§ 6 oder 7 an die Betriebliche Vorsorgekasse (BV-Kasse) zu leisten sind oder waren oder für den Übertragungsbeträge nach § 47 gezahlt wurden;“
  * § 3 Z 3 Satz 1: „Abfertigungsanwartschaft: die in einer BV-Kasse verwalteten Ansprüche eines Anwartschaftsberechtigten; diese setzen sich zusammen aus“
  * § 3 Z 3 Strich 1: „den in diese BV-Kasse eingezahlten Abfertigungsbeiträgen abzüglich der einbehaltenen Verwaltungskosten und/oder einer allenfalls in diese BV-Kasse übertragenen Altabfertigungsanwartschaft abzüglich der jeweils einbehaltenen Verwaltungskosten zuzüglich“
  * § 3 Z 3 Strich 2: „allfälliger der BV-Kasse zugeflossener Verzugszinsen für Abfertigungsbeiträge und/oder für eine Altabfertigungsanwartschaft zuzüglich“
  * § 3 Z 3 Strich 3: „der allenfalls aus einer anderen BV-Kasse in diese BV-Kasse übertragenen Abfertigungsanwartschaft zuzüglich“
  * § 3 Z 3 Strich 4: „der zugewiesenen Veranlagungsergebnisse;“
  * § 3 Z 4: „dauerhafter Datenträger: ein Medium, das es dem Anwartschaftsberechtigten gestattet, an ihn persönlich gerichtete Informationen derart zu speichern, dass er sie in der Folge für eine für die Zwecke der Informationen angemessene Dauer einsehen kann, und das die unveränderte Wiedergabe der gespeicherten Informationen ermöglicht;“
  * § 3 Z 5: „Nachhaltigkeitsrisiko: ein Nachhaltigkeitsrisiko im Sinne von Art. 2 Nr. 22 der Verordnung (EU) 2019/2088, ABl. Nr. L 317 vom 09.12.2019 S. 1, in der Fassung der Verordnung (EU) 2023/2869, ABl. Nr. L 2023/2869 vom 20.12.2023;“
* **§ 4 BMSVG** (`NOR40033020`):
  * § 4: „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
* **§ 5 BMSVG** (`NOR40033021`):
  * § 5: „Soweit in diesem Bundesgesetz auf andere Bundesgesetze verwiesen wird, sind diese in der jeweils geltenden Fassung anzuwenden.“
* **§ 8 BMSVG** (`NOR40033024`):
  * § 8 Satz 1: „Die Abtretung oder Verpfändung von Abfertigungsanwartschaften im Sinne des § 3 Z 3 ist rechtsunwirksam, soweit der Anwartschaftsberechtigte darüber nicht als Abfertigungsanspruch verfügen kann.“
  * § 8 Satz 2: „Für die Pfändung gilt die Exekutionsordnung (EO), RGBl. Nr. 79/1896.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Übergangsregeln und Ausblick

* BGBl. I Nr. 88/2026 (ab 1. Jänner 2028, § 73 Abs 43) fügt § 3 die Z 6 bis 9 an (neue
  Begriffsbestimmungen); die Z 1 bis 5 ändert es nicht.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Normsuchen § 2, § 4, § 5, § 8: 0 Treffer; § 3: 1
Treffer (RS0130236, siehe `BMSVG.BesondereBeitraege7`); Volltextsuche zu § 1 nicht durchgeführt.

## Befunde

* **Freie Dienstverhältnisse nur Teil 1 und 2 (`bmsvg_freie_teil1und2`):** und nur die drei in § 1
  Abs 1a genannten Arten; einige Stellen gelten für sie nicht.
* **Bauarbeiter gehen über das BUAG (`bmsvg_buag_eigener_weg`).**
* **Abtreten und verpfänden geht nicht, solange man nicht verfügen kann
  (`bmsvg_abtretung_unwirksam`):** Ob sie danach wirksam sind, sagt § 8 nicht.

**Annahmen:** Die Ausnahmen des § 1 Abs 2 sind Eingaben; ob jemand zum Kreis gehört, wird nicht
geprüft. Die Vertragsart ist eine Eingabe; freie Dienstverträge außerhalb der drei genannten Arten
fallen nicht darunter. Die Ausschlüsse des § 1 Abs 1a Z 2 gibt `anwendbar`; die Funktionen, die
die betroffenen Stellen rechnen, nennen das in ihrem Kopf (`BMSVG.BesondereBeitraege7`,
`BMSVG.KassenAuswahl9`, `BMSVG.AuszahlungFaellig15`).

## Nicht modelliert

* @nicht-modelliert p1/abs1a/z1: die Ersetzung der Begriffe.
* @nicht-modelliert p1/abs1a/z3: monatliches Entgelt freier Dienstnehmer mit längeren Zeiträumen
  nach § 44 Abs 8 ASVG.
* @nicht-modelliert p3/t1/satz1, p3/z1, p3/z4, p3/z5: Begriffe Altabfertigungsanwartschaft,
  dauerhafter Datenträger und Nachhaltigkeitsrisiko.
* @nicht-modelliert p4/t1: Sprachliche Gleichbehandlung.
* @nicht-modelliert p5/t1: Verweise auf andere Bundesgesetze in der geltenden Fassung.
* @nicht-modelliert p8/t1/satz2: Pfändung nach der EO (`EO.Einmalig291d`, `EO.Forderungen289`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5, 8 BMSVG | `bmsvg_buag_eigener_weg`, `bmsvg_abtretung_unwirksam`, `bmsvg_freie_teil1und2`

namespace AustrianLawLean.BMSVG.GeltungBegriffe2

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 1 Abs 2 Z 1 bis 5: die ausgenommenen Verhältnisse. -/
inductive Ausnahme where
  | laenderGemeinden
  | landForstArbeiter
  | bundDienstrecht
  | vbgEinrichtungen
  | bundesforsteKollektivvertrag
  deriving DecidableEq, Repr

/-- Die Vertragsart. Freie Dienstverhältnisse nennt § 1 Abs 1a nur in drei Arten. -/
inductive Vertragsart where
  | arbeitsverhaeltnis
  | freiAsvg4Abs4
  | freiGeringfuegig
  | freiVorstandsmitglied
  | freiSonstiges
  deriving DecidableEq, Repr

/-- Wie weit das BMSVG gilt. `alleTeile`: die Teile 1 bis 3; `teil1und2`: Teile 1 und 2 samt § 48 Abs 1. -/
inductive Geltung where
  | alleTeile
  | teil1und2
  | nurTeilZwei
  | nicht
  deriving DecidableEq, Repr

/-- § 1 Abs 1, Abs 1a Satz 1 und 2 und Abs 2: privatrechtliche Arbeitsverhältnisse und freie
    Dienstverhältnisse; Ausnahmen (auch für freie); bei land- und forstwirtschaftlichen Arbeitern
    nur der 2. Teil.
    @key p1/abs1/satz1
    @key p1/abs1/satz2
    @key p1/abs1a/satz1
    @key p1/abs1a/satz2
    @key p1/abs2/satz1
    @key p1/abs2/z1
    @key p1/abs2/z2
    @key p1/abs2/z3
    @key p1/abs2/z4
    @key p1/abs2/z5 -/
def geltung (art : Vertragsart) (privatrechtlich : Bool) : Option Ausnahme → Geltung
  | some .landForstArbeiter => .nurTeilZwei
  | some _ => .nicht
  | none =>
    if privatrechtlich then
      match art with
      | .arbeitsverhaeltnis => .alleTeile
      | .freiAsvg4Abs4 | .freiGeringfuegig | .freiVorstandsmitglied => .teil1und2
      | .freiSonstiges => .nicht
    else .nicht

/-- § 1 Abs 1a Z 2: Stellen, die für freie Dienstverhältnisse nicht gelten. -/
inductive Ausschluss where
  | altersteilzeit6abs4
  | freistellung7abs6
  | bildungskarenz7abs6a
  | schlichtung9abs2
  | schlichtung9abs3und4
  | hemmung10abs2und3
  | zeitenNachEnde14abs2
  deriving DecidableEq, Repr

/-- § 1 Abs 1a Z 2: die aufgezählten Stellen. -/
def freieOhne : List Ausschluss :=
  [.altersteilzeit6abs4, .freistellung7abs6, .bildungskarenz7abs6a, .schlichtung9abs2,
    .schlichtung9abs3und4, .hemmung10abs2und3, .zeitenNachEnde14abs2]

/-- § 1 Abs 1a Z 2: Gilt die Stelle für diese Vertragsart? Für Arbeitsverhältnisse jede, für freie
    Dienstverhältnisse die aufgezählten nicht (ob das BMSVG überhaupt gilt, sagt `geltung`).
    @key p1/abs1a/z2/satz1
    @key p1/abs1a/z2/satz2 -/
def anwendbar (art : Vertragsart) (stelle : Ausschluss) : Bool :=
  art == .arbeitsverhaeltnis || !freieOhne.contains stelle

/-- Welche Regeln für Arbeitsverhältnisse nach dem BUAG gelten. -/
inductive Regelwerk where
  | bmsvg
  | nachBuag
  deriving DecidableEq, Repr

/-- § 2: Unterliegt das Arbeitsverhältnis dem BUAG, gelten 1. Teil und §§ 46, 48, 49 nach Maßgabe
    des BUAG (`BUAG.Abfertigung`).
    @key p2/t1 -/
def regelwerk (unterliegtBuag : Bool) : Regelwerk := if unterliegtBuag then .nachBuag else .bmsvg

/-- § 3 Z 2: Anwartschaftsberechtigt ist, für wen Beiträge nach §§ 6 oder 7 zu leisten sind oder
    waren oder Übertragungsbeträge nach § 47 gezahlt wurden.
    @key p3/z2 -/
def anwartschaftsberechtigt (beitraege6oder7 uebertragung47 : Bool) : Bool := beitraege6oder7 || uebertragung47

/-- Bestandteile der Abfertigungsanwartschaft (Cent); Veranlagungsergebnisse können negativ sein. -/
structure Anwartschaft where
  beitraege : Nat
  kostenBeitraege : Nat
  altabfertigung : Nat
  kostenAltabfertigung : Nat
  verzugszinsen : Nat
  uebertragen : Nat
  veranlagung : Int
  deriving DecidableEq, Repr

/-- § 3 Z 3: Summe der Bestandteile, die Beiträge und die Altabfertigung je nach Abzug der Kosten.
    @key p3/z3/satz1
    @key p3/z3/strich1
    @key p3/z3/strich2
    @key p3/z3/strich3
    @key p3/z3/strich4 -/
def anwartschaftCent (a : Anwartschaft) : Int :=
  ((a.beitraege : Int) - a.kostenBeitraege) + ((a.altabfertigung : Int) - a.kostenAltabfertigung) +
    a.verzugszinsen + a.uebertragen + a.veranlagung

/-- § 8 Satz 1: Abtretung oder Verpfändung ist unwirksam, soweit man nicht als Abfertigungsanspruch
    verfügen kann; ob sie sonst wirksam ist, sagt die Stelle nicht.
    @key p8/t1/satz1 -/
def abtretungWirksam (verfuegbarAlsAbfertigung : Bool) : Wertung :=
  if verfuegbarAlsAbfertigung then .offen else .nein

/-- Bauarbeiter nach dem BUAG haben ihr eigenes Regelwerk. -/
theorem bmsvg_buag_eigener_weg : regelwerk true = .nachBuag ∧ regelwerk false = .bmsvg := by decide

/-- Ein freies Dienstverhältnis der genannten Arten unterliegt den Teilen 1 und 2; ein sonstiger
    freier Vertrag nicht, und § 14 Abs 2 Z 4 letzter Satz gilt für freie Dienstverhältnisse nicht. -/
theorem bmsvg_freie_teil1und2 :
    geltung .freiGeringfuegig true none = .teil1und2 ∧ geltung .freiSonstiges true none = .nicht ∧
    anwendbar .freiGeringfuegig .zeitenNachEnde14abs2 = false ∧
    anwendbar .arbeitsverhaeltnis .zeitenNachEnde14abs2 = true := by decide

/-- Solange man nicht verfügen kann, ist die Abtretung unwirksam. -/
theorem bmsvg_abtretung_unwirksam : abtretungWirksam false = .nein ∧ abtretungWirksam true = .offen := by decide

example :
    geltung .arbeitsverhaeltnis true none = .alleTeile ∧ geltung .arbeitsverhaeltnis false none = .nicht ∧
    geltung .freiAsvg4Abs4 true none = .teil1und2 ∧ geltung .freiVorstandsmitglied true none = .teil1und2 ∧
    geltung .freiAsvg4Abs4 false none = .nicht ∧
    geltung .arbeitsverhaeltnis true (some .landForstArbeiter) = .nurTeilZwei ∧
    geltung .freiAsvg4Abs4 true (some .laenderGemeinden) = .nicht ∧
    freieOhne.length = 7 ∧ anwartschaftsberechtigt false true = true ∧
    anwartschaftCent ⟨1000, 20, 500, 10, 5, 7, -100⟩ = 1382 := by
  decide

/-! ### Grenzfälle -/

example : freieOhne = [.altersteilzeit6abs4, .freistellung7abs6, .bildungskarenz7abs6a, .schlichtung9abs2,
      .schlichtung9abs3und4, .hemmung10abs2und3, .zeitenNachEnde14abs2] ∧
    anwartschaftsberechtigt false false = false ∧ anwartschaftsberechtigt true false = true := by decide

end AustrianLawLean.BMSVG.GeltungBegriffe2
