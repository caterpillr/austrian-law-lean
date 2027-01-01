import AustrianLawLean.WMG.Mindeststandards

/-!
# Wiener Wohnbeihilfe (§§ 3 bis 8 Wiener Wohnbeihilfegesetz)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Wiener Wohnbeihilfegesetz (Gesetzesnummer 20000697;
im Modell `WWBG`) § 3 (`LWI40017897`), § 4 (`LWI40017898`), § 5 (`LWI40017471`), § 6
(`LWI40017472`), § 7 (`LWI40017899`), § 8 (`LWI40017474`). Die Wohnbeihilfe ist nach § 2 Abs 5 des
Sozialhilfe-Grundsatzgesetzes (Fassung bis 29. Dezember 2026, `NOR40214601`; seither ist der Ausschluss nur mehr zulässig, nicht
zwingend) eine Leistung, die ausschließlich der Minderung des
Wohnaufwandes dient und nicht den Bestimmungen des Grundsatzgesetzes unterliegt, solange sie nicht
gleichzeitig mit den monatlichen Leistungen nach § 5 SHG-G bezogen wird.

Zitate:
* **§ 2 Abs 5 Satz 2 SHG-G** (Fassung bis 29. Dezember 2026): „Die Landesgesetzgebung hat sicherzustellen, dass ein gleichzeitiger Bezug
  dieser Leistungen (mit Ausnahme von Heizkostenzuschüssen) und monatlicher Leistungen gemäß § 5
  ausgeschlossen ist.“
* **§ 3 Abs 5 WWBG:** „Kein Anspruch auf Wohnbeihilfe besteht für Personen, die Mieterin oder Mieter in einem
  Heim im Sinne des § 2 Z 5 Wiener Wohnbauförderungs- und Wohnhaussanierungsgesetz – WWFSG 1989, LGBl. für
  Wien Nr. 18/1989, sind oder für jene Zeiträume, in denen Leistungen nach dem Wiener Mindestsicherungsgesetz
  bezogen werden.“
* **§ 3 Abs 4 Satz 1 WWBG:** „Es besteht kein Anspruch auf Wohnbeihilfe, wenn die Mieterin bzw. der Mieter
  oder die in der Haushaltsgemeinschaft lebenden Personen selbst (Mit)Eigentümerinnen oder
  (Mit)Eigentümer der Liegenschaft sind oder zur Eigentümerin bzw. zum Eigentümer in einem Naheverhältnis
  stehen.“
* **§ 4 Abs 1 und 2 WWBG:** „Wohnbeihilfe darf nur gewährt werden, wenn das Einkommen der
  Haushaltsgemeinschaft den Betrag gemäß Abs. 2 und 3 (Mindesthaushaltseinkommen) erreicht oder übersteigt und
  den Betrag gemäß Abs. 4 (Höchsthaushaltseinkommen) nicht übersteigt. (2) Das erforderliche
  Mindesthaushaltseinkommen beträgt 1. 100 vH des nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz
  festgelegten Mindeststandards, wenn die Haushaltsgemeinschaft aus einer volljährigen Person besteht; 2. 140
  vH des nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz festgelegten Mindeststandards, wenn die
  Haushaltsgemeinschaft aus zwei volljährigen Personen, die miteinander in Ehe, eingetragener Partnerschaft
  oder Lebensgemeinschaft leben, besteht.“
* **§ 4 Abs 3 WWBG:** „Das erforderliche Mindesthaushaltseinkommen erhöht sich 1. für jedes der
  Haushaltsgemeinschaft zugehörige minderjährige Kind oder Enkelkind um einen Betrag in Höhe von je 27 vH des
  nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz festgelegten Mindeststandards; 2. für jedes der
  Haushaltsgemeinschaft zugehörige volljährige Kind oder Enkelkind, welches das 25. Lebensjahr noch nicht
  vollendet hat, um einen Betrag in Höhe von je 75 vH des nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz
  festgelegten Mindeststandards; 3. für jede weitere der Haushaltsgemeinschaft zugehörige volljährige Person
  um einen Betrag in Höhe von je 100 vH des nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz festgelegten
  Mindeststandards.“
* **§ 4 Abs 4 WWBG:** „Das Höchsthaushaltseinkommen ist wie folgt zu ermitteln: Der anrechnungsfreie Betrag
  gemäß § 7 Abs. 7 (Nullzumutbarkeitsgrenze) ist um einen Betrag in der Höhe von 21 vH des nach § 8 Abs. 2 Z
  1 Wiener Mindestsicherungsgesetz festgelegten Mindeststandards zu erhöhen und mit dem Produkt aus der
  angemessenen Wohnnutzfläche gemäß § 6 Abs. 1 und dem maximal anrechenbaren Wohnungsaufwand pro
  Quadratmeter gemäß § 6 Abs. 4 zu summieren.“
* **§ 6 Abs 1 WWBG:** „Die angemessene Wohnnutzfläche beträgt für eine Person 60 Quadratmeter, erhöht sich
  für die zweite Person um 15 Quadratmeter und für jede weitere Person um 10 Quadratmeter, falls die
  tatsächlich verfügbare Wohnnutzfläche diese Grenzwerte übersteigt. Sollte die Antragsvoraussetzung gemäß §
  1 mit einem vor mehr als 20 Jahren persönlich abgeschlossenen Mietvertrag nachgewiesen werden, ist die
  tatsächliche Wohnnutzfläche als angemessene Wohnnutzfläche heranzuziehen. Unterschreitet die tatsächliche
  Wohnnutzfläche die angemessene Wohnnutzfläche für eine Person, so werden jedenfalls 60 Quadratmeter zur
  Berechnung des Wohnungsaufwandes herangezogen.“
* **§ 6 Abs 4 WWBG:** „Der Wohnungsaufwand ist nur bis zu dem Höchstausmaß anrechenbar, das sich aus dem für
  das Land Wien kundgemachten Richtwert ohne Zuschläge gemäß Richtwertgesetz – RichtWG, BGBl. Nr. 800/1993,
  zuzüglich zwei Euro für Betriebskosten und öffentliche Abgaben pro Quadratmeter Nutzfläche ergibt. Der
  Betrag von zwei Euro erhöht sich um den gleichen Prozentsatz wie der Richtwert.“
* **§ 7 Abs 7 WWBG:** „Der zumutbare Wohnungsaufwand ist wie folgt zu ermitteln: Ein Betrag in Höhe von 75 vH
  des nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz festgelegten Mindeststandards ist jedenfalls
  anrechnungsfrei. Dieser Betrag erhöht sich auf 90 vH, wenn eine oder mehrere Personen im Sinne des § 2 Z 8
  der Haushaltsgemeinschaft angehören. Für das zweite Mitglied der Haushaltsgemeinschaft erhöht sich dieser
  Betrag um 37,5 vH des nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz festgelegten Mindeststandards und
  für jedes weitere Mitglied um weitere 27 vH des nach § 8 Abs. 2 Z 1 Wiener Mindestsicherungsgesetz
  festgelegten Mindeststandards. Das die vorstehenden Beträge (Nullzumutbarkeitsgrenze) übersteigende
  monatliche Haushaltseinkommen wird in Zumutbarkeitsstufen unterteilt, wobei in der 1. Zumutbarkeitsstufe
  50,0%   2. Zumutbarkeitsstufe 70,0%   3. Zumutbarkeitsstufe 90,0%   4. Zumutbarkeitsstufe 100,0%   des
  monatlichen Haushaltseinkommens in der jeweiligen Zumutbarkeitsstufe zur Bestreitung des Wohnungsaufwandes
  zumutbar sind. Die 1. bis 3. Zumutbarkeitsstufe beträgt jeweils 22,5 vH des nach § 8 Abs. 2 Z 1 Wiener
  Mindestsicherungsgesetz festgelegten Mindeststandards, wobei der Betrag auf den nächsthöheren ganzen Euro
  aufzurunden ist. Die 4. Zumutbarkeitsstufe erfasst alle darüber hinausgehenden Beträge.“
* **§ 8 Abs 1 Satz 1 und Abs 2 WWBG:** „Wohnbeihilfe wird in dem Ausmaß, in dem der anrechenbare monatliche
  Wohnungsaufwand den zumutbaren monatlichen Wohnungsaufwand übersteigt, gewährt.“ und „Wohnbeihilfe, die
  eine Höhe von fünf Euro pro Monat nicht übersteigt, ist nicht zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WWBG §7"` beim VwGH und beim Landesverwaltungsgericht (Lvwg): keine
Treffer (die RIS-Abkürzung des Gesetzes ist dabei geraten). Keine Rechtsprechung im Modell.

## Befunde

* **Mehr Einkommen, nie mehr Beihilfe (`mehr_einkommen_nie_mehr_beihilfe`):** Bei gleichem Wohnungsaufwand
  und gleichem Haushalt sinkt die Wohnbeihilfe nie, wenn das Haushaltseinkommen steigt; sie ist nie höher
  als der anrechenbare Wohnungsaufwand (`beihilfe_le_aufwand`).
* **Stufen statt Bruch (`zumutbar_mono`):** Der zumutbare Wohnungsaufwand sinkt nie, wenn das Einkommen
  steigt, und beträgt nie mehr als der Einkommensteil über der Nullzumutbarkeitsgrenze
  (`zumutbar_le_ueberschuss`).
* **Menschen mit Behinderung (`behinderung_erhoeht_nullzumutbarkeitsgrenze`):** Die Nullzumutbarkeitsgrenze
  ist mit Behinderung in der Haushaltsgemeinschaft echt höher (90 statt 75 % des Mindeststandards); die
  höhere Grenze erlaubt mehr anrechnungsfreies Einkommen.
* **Wohnbeihilfe und Mindestsicherung schließen einander aus (`mindestsicherung_schliesst_aus`):** Wer
  Leistungen nach dem Wiener Mindestsicherungsgesetz bezieht, hat in diesem Zeitraum keinen Anspruch
  auf Wohnbeihilfe (§ 3 Abs 5 WWBG), wie es § 2 Abs 5 SHG-G bis 29. Dezember 2026 verlangte.
* **Flächengrenzen (`flaeche_grenzwerte`):** 60, 75, 85 und 95 Quadratmeter für eine bis vier Personen.

**Annahmen:** (1) Beträge in Cent, Mindeststandard nach Z 1 (`ms`), der Wiener Richtwert (`richtwert`, Cent
je Quadratmeter) und der Betriebskostenanteil je Quadratmeter (`bk`, im Gesetz zwei Euro, valorisiert) sind
Parameter. (2) Anteile werden abgerundet; nur die Stufenbeträge werden auf ganze Euro aufgerundet (so steht
es im Gesetz). (3) Einkommen im Sinn des § 7 Abs 1 und 2 ist ein Parameter in Cent.

## Nicht modelliert

* Einkommensbegriff im Einzelnen (§ 7 Abs 1 bis 6, Unterhalt, fiktiver Unterhalt), Mitwirkungspflichten
  (§ 9), Antragszeitpunkt und Rückwirkung (§ 5 Abs 2), Staatsbürgerschaft und Gleichstellung (§ 3 Abs 1 und
  2, Verweis auf § 5 WMG), betreute Personen (§ 3 Abs 6), Mindesthaushaltseinkommen bei Mindestsicherungsablehnung
  (§ 4 Abs 4a: Personen mit Einkommen zwischen 70 und 100 Prozent).
* **Wohnungen über der angemessenen Fläche:** Ob in diesem Fall der Wohnungsaufwand für die angemessene
  Fläche anteilig berechnet wird (§ 8 Abs 1 Satz 2 und 3), ist wegen der Verweise auf den maximal
  anrechenbaren Wohnungsaufwand nicht eindeutig; das Modell gibt dafür `flaecheUeberGrenzwert` zurück statt
  einer Zahl.
* Der Richtwert selbst: `richtwert` bleibt Parameter, ein Wert wird nicht nach dem Tag gewählt. § 17 Abs 2 WWBG (ergänzend
  gelesen, Fassung vom 1. Jänner 2027) wendet Bundesrecht in der Fassung an, die am 1. Jänner 2025 galt; der Verweis auf das
  RichtWG ist also statisch. Die Beispiele rechnen mit dem letzten im Bundesgesetzblatt kundgemachten Wiener Richtwert (6,67
  Euro, BGBl. II Nr. 81/2023).
  **Offen:** Das RichtWG in der Fassung vom 1. Jänner 2025 (§ 5 Abs 2) sah selbst Änderungen am 1. April 2025 und 2026 vor,
  und § 6 Abs 4 Satz 2 WWBG rechnet mit einem steigenden Richtwert. Eine Änderung 2025 gab es nach dem geltenden RichtWG nicht;
  seit 1. April 2026 verlautbart die Statistik Österreich 6,74 Euro (`RichtWG.Richtwert.richtwertAb2026`). Ob dieser Wert oder
  6,67 Euro gilt, sagt der Wortlaut nicht sicher. Der Zuschlag von zwei Euro ändert sich mit dem Richtwert und ist nicht
  nachgerechnet.
* Zusätzliche Zuschüsse (§ 8 Abs 3 und 4), Verfügungsverbot (§ 8 Abs 5), Dauer der Gewährung, Wegfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 8 Wiener Wohnbeihilfegesetz | `mehr_einkommen_nie_mehr_beihilfe`, `zumutbar_le_ueberschuss`, `mindestsicherung_schliesst_aus`

namespace AustrianLawLean.WWBG.Wohnbeihilfe

/-- Anteil in Promille, abgerundet auf ganze Cent. -/
def anteil (basis promille : Nat) : Nat := basis * promille / 1000

/-- Aufrunden auf den nächsthöheren ganzen Euro (Vielfaches von 100 Cent). -/
def aufEuroAuf (cent : Nat) : Nat := (cent + 99) / 100 * 100

/-- Die Haushaltsgemeinschaft (§ 2 Z 6, § 4 Abs 2 und 3 WWBG). -/
structure Haushalt where
  /-- Volljährige Personen, die nicht volljährige Kinder oder Enkel unter 25 sind (mindestens eine). -/
  erwachsene : Nat := 1
  /-- § 4 Abs 2 Z 2: Die beiden ersten Volljährigen leben in Ehe, eingetragener Partnerschaft oder
      Lebensgemeinschaft. -/
  paar : Bool := false
  /-- Minderjährige Kinder oder Enkel (§ 4 Abs 3 Z 1). -/
  minderjaehrige : Nat := 0
  /-- Volljährige Kinder oder Enkel unter 25 (§ 4 Abs 3 Z 2). -/
  kinderUnter25 : Nat := 0
  /-- § 2 Z 8: Mindestens eine Person mit Behindertenpass gehört zur Haushaltsgemeinschaft. -/
  mitBehinderung : Bool := false
  deriving DecidableEq, Repr

/-- Zahl der Personen der Haushaltsgemeinschaft. -/
def Haushalt.personen (h : Haushalt) : Nat := h.erwachsene + h.minderjaehrige + h.kinderUnter25

/-- § 4 Abs 2 und 3 WWBG: Mindesthaushaltseinkommen in Promille des Mindeststandards (Z 1). -/
def mindestPromille (h : Haushalt) : Nat :=
  (if h.paar && decide (2 ≤ h.erwachsene) then 1400 + 1000 * (h.erwachsene - 2)
   else 1000 + 1000 * (h.erwachsene - 1)) + 270 * h.minderjaehrige + 750 * h.kinderUnter25

/-- § 7 Abs 7 Satz 1 bis 3 WWBG: Nullzumutbarkeitsgrenze in Promille des Mindeststandards: 75 % (90 % mit
    Behinderung), für das zweite Mitglied 37,5 %, für jedes weitere 27 %. -/
def nullzumutbarkeitPromille (h : Haushalt) : Nat :=
  (if h.mitBehinderung then 900 else 750) + (if 2 ≤ h.personen then 375 else 0) + 270 * (h.personen - 2)

/-- § 7 Abs 7 Satz 5 WWBG: Betrag einer der Stufen 1 bis 3: 22,5 % des Mindeststandards, auf den
    nächsthöheren ganzen Euro aufgerundet. -/
def stufenbetrag (ms : Nat) : Nat := aufEuroAuf (anteil ms 225)

/-- § 7 Abs 7 Satz 4 und 5 WWBG: Zumutbarer monatlicher Wohnungsaufwand in Cent bei Haushaltseinkommen
    `hhe` und Nullzumutbarkeitsgrenze `nzg`: 50 %, 70 %, 90 % des Einkommens in den ersten drei Stufen von
    je `s` Cent, 100 % darüber (abgerundet). -/
def zumutbar (nzg s hhe : Nat) : Nat :=
  let e := hhe - nzg
  (min e s * 50 + min (e - s) s * 70 + min (e - 2 * s) s * 90 + (e - 3 * s) * 100) / 100

/-- § 6 Abs 1 WWBG: Angemessene Wohnnutzfläche in Quadratmetern (Grenzwerte 60, 75, 85, …). -/
def angemesseneFlaeche (personen : Nat) : Nat :=
  if personen ≤ 1 then 60 else 75 + 10 * (personen - 2)

/-- § 6 Abs 4 WWBG: Maximal anrechenbarer Wohnungsaufwand je Quadratmeter in Cent: Richtwert zuzüglich
    Betriebskostenanteil. -/
def maxProQm (richtwert bk : Nat) : Nat := richtwert + bk

/-- Die Wohnung des Haushalts. -/
structure Wohnung where
  /-- Tatsächlicher Wohnungsaufwand in Cent je Monat (§ 6 Abs 2 und 3). -/
  aufwand : Nat
  /-- Tatsächliche Wohnnutzfläche in Quadratmetern. -/
  flaeche : Nat
  /-- § 6 Abs 1 Satz 2: Mietvertrag, persönlich vor mehr als 20 Jahren abgeschlossen. -/
  langerMietvertrag : Bool := false
  deriving DecidableEq, Repr

/-- § 6 Abs 1 bis 4 WWBG: Anrechenbarer Wohnungsaufwand in Cent. `none`, wenn die Wohnung größer als die
    angemessene Fläche ist und der Mietvertrag nicht über 20 Jahre alt ist (nicht modelliert). -/
def anrechenbarerAufwand (h : Haushalt) (w : Wohnung) (richtwert bk : Nat) : Option Nat :=
  if w.langerMietvertrag then some (min w.aufwand (w.flaeche * maxProQm richtwert bk))
  else if angemesseneFlaeche h.personen < w.flaeche then none
  else some (min w.aufwand (max w.flaeche 60 * maxProQm richtwert bk))

/-- § 4 Abs 4 WWBG: Höchsthaushaltseinkommen in Cent. -/
def hoechsthaushaltseinkommen (h : Haushalt) (w : Wohnung) (ms richtwert bk : Nat) : Nat :=
  anteil ms (nullzumutbarkeitPromille h) + anteil ms 210
    + (if w.langerMietvertrag then w.flaeche else angemesseneFlaeche h.personen) * maxProQm richtwert bk

/-- Voraussetzungen außerhalb der Einkommensrechnung (§ 3 Abs 1, 2, 4, 5, § 5 Abs 1 WWBG). -/
structure Voraussetzungen where
  /-- § 3 Abs 1 und 2: anspruchsberechtigte Person (Volljährigkeit, Staatsbürgerschaft oder Gleichstellung). -/
  anspruchsberechtigt : Bool := true
  /-- § 3 Abs 4: Weder (Mit)Eigentum noch Naheverhältnis zur Eigentümerin oder zum Eigentümer. -/
  keinEigentumNaheverhaeltnis : Bool := true
  /-- § 3 Abs 5: Kein Heim und im Zeitraum kein Bezug von Mindestsicherung nach dem WMG. -/
  keinHeimKeinMindestsicherungsbezug : Bool := true
  /-- § 5 Abs 1: Alle Mitglieder haben ihren Hauptwohnsitz in der Wohnung in Wien. -/
  hauptwohnsitzWien : Bool := true
  deriving DecidableEq, Repr

/-- Alle Voraussetzungen erfüllt. -/
def Voraussetzungen.alle (v : Voraussetzungen) : Bool :=
  v.anspruchsberechtigt && v.keinEigentumNaheverhaeltnis && v.keinHeimKeinMindestsicherungsbezug
    && v.hauptwohnsitzWien

/-- § 8 Abs 1 Satz 1 und Abs 2 WWBG: Betrag der Wohnbeihilfe in Cent: Unterschied zwischen anrechenbarem
    und zumutbarem Wohnungsaufwand; bis einschließlich fünf Euro wird nichts gewährt. -/
def betrag (anrechenbar zumutbar : Nat) : Nat :=
  if 500 < anrechenbar - zumutbar then anrechenbar - zumutbar else 0

/-- Ergebnis der Prüfung. -/
inductive Ausgang where
  /-- Eine Voraussetzung nach § 3 oder § 5 Abs 1 fehlt. -/
  | nichtAnspruchsberechtigt
  /-- Das Haushaltseinkommen liegt unter dem Mindesthaushaltseinkommen (§ 4 Abs 1 bis 3). -/
  | einkommenZuNiedrig
  /-- Das Haushaltseinkommen liegt über dem Höchsthaushaltseinkommen (§ 4 Abs 4). -/
  | einkommenZuHoch
  /-- Die Wohnung ist größer als die angemessene Fläche (nicht modelliert). -/
  | flaecheUeberGrenzwert
  /-- Der Betrag übersteigt fünf Euro nicht (§ 8 Abs 2). -/
  | zuGering
  /-- Monatliche Wohnbeihilfe in Cent. -/
  | beihilfe (cent : Nat)
  deriving DecidableEq, Repr

/-- Wohnbeihilfe nach §§ 3 bis 8 WWBG. `ms` ist der Mindeststandard nach § 8 Abs 2 Z 1 WMG, `hhe` das
    monatliche Haushaltseinkommen, alles in Cent. `ausnahmeMindesteinkommen`: § 4 Abs 5 (überwiegend
    selbständig Erwerbstätige oder wegen Vermögens abgelehnte Mindestsicherung, im Haushaltsrahmen des
    Abs 5), dann entfällt die Untergrenze. -/
def wohnbeihilfe (v : Voraussetzungen) (h : Haushalt) (w : Wohnung) (ms richtwert bk hhe : Nat)
    (ausnahmeMindesteinkommen : Bool) : Ausgang :=
  if !v.alle then .nichtAnspruchsberechtigt
  else if hhe < anteil ms (mindestPromille h) && !ausnahmeMindesteinkommen then .einkommenZuNiedrig
  else if hoechsthaushaltseinkommen h w ms richtwert bk < hhe then .einkommenZuHoch
  else match anrechenbarerAufwand h w richtwert bk with
    | none => .flaecheUeberGrenzwert
    | some a =>
        let b := betrag a (zumutbar (anteil ms (nullzumutbarkeitPromille h)) (stufenbetrag ms) hhe)
        if b = 0 then .zuGering else .beihilfe b

/-- Beispiele (Mindeststandard 1 229,89 Euro, Richtwert 6,67 Euro, Betriebskostenanteil 2 Euro). Eine
    alleinlebende Person mit 1 500 Euro Einkommen, 650 Euro Wohnungsaufwand auf 50 Quadratmetern: anrechenbar
    sind 60 mal 8,67 Euro gleich 520,20 Euro; zumutbar sind 353,63 Euro; Wohnbeihilfe 166,57 Euro. Weitere
    Ausgänge: zu niedriges Einkommen, zu hohes Einkommen, Betrag unter fünf Euro, zu große Wohnung,
    Mindestsicherungsbezug. -/
example :
    let h : Haushalt := {}
    let w : Wohnung := { aufwand := 65000, flaeche := 50 }
    wohnbeihilfe {} h w 122989 667 200 150000 false = .beihilfe 16657 ∧
    wohnbeihilfe {} h w 122989 667 200 100000 false = .einkommenZuNiedrig ∧
    wohnbeihilfe {} h w 122989 667 200 100000 true = .beihilfe 48141 ∧
    wohnbeihilfe {} h w 122989 667 200 175000 false = .einkommenZuHoch ∧
    wohnbeihilfe {} h { w with aufwand := 35800 } 122989 667 200 150000 false = .zuGering ∧
    wohnbeihilfe {} h { w with flaeche := 80 } 122989 667 200 150000 false = .flaecheUeberGrenzwert ∧
    wohnbeihilfe { keinHeimKeinMindestsicherungsbezug := false } h w 122989 667 200 150000 false
      = .nichtAnspruchsberechtigt := by
  decide +kernel

/-- Befund: Der zumutbare Wohnungsaufwand wächst mit dem Einkommen (er sinkt nie, wenn das Einkommen
    steigt). -/
theorem zumutbar_mono (nzg s e e' : Nat) (h : e ≤ e') : zumutbar nzg s e ≤ zumutbar nzg s e' := by
  unfold zumutbar
  dsimp only
  have h1 : e - nzg ≤ e' - nzg := by omega
  generalize e - nzg = a at *
  generalize e' - nzg = b at *
  apply Nat.div_le_div_right
  omega

/-- Befund: Der zumutbare Wohnungsaufwand ist nie höher als der Einkommensteil über der
    Nullzumutbarkeitsgrenze. -/
theorem zumutbar_le_ueberschuss (nzg s hhe : Nat) : zumutbar nzg s hhe ≤ hhe - nzg := by
  unfold zumutbar
  dsimp only
  generalize hhe - nzg = a
  apply Nat.div_le_of_le_mul
  omega

/-- Befund: Die Wohnbeihilfe ist nie höher als der anrechenbare Wohnungsaufwand. -/
theorem beihilfe_le_aufwand (a z : Nat) : betrag a z ≤ a := by
  unfold betrag; split <;> omega

/-- Befund: Steigt das Einkommen, sinkt der Betrag der Wohnbeihilfe nie (bei gleichem anrechenbarem
    Aufwand und gleicher Nullzumutbarkeitsgrenze). -/
theorem mehr_einkommen_nie_mehr_beihilfe (a nzg s e e' : Nat) (h : e ≤ e') :
    betrag a (zumutbar nzg s e') ≤ betrag a (zumutbar nzg s e) := by
  have := zumutbar_mono nzg s e e' h
  unfold betrag
  split <;> split <;> omega

/-- Befund: Mit Behinderung in der Haushaltsgemeinschaft ist die Nullzumutbarkeitsgrenze echt höher
    (90 statt 75 Prozent). -/
theorem behinderung_erhoeht_nullzumutbarkeitsgrenze (h : Haushalt) :
    nullzumutbarkeitPromille { h with mitBehinderung := false }
      < nullzumutbarkeitPromille { h with mitBehinderung := true } := by
  have hp : ({ h with mitBehinderung := false } : Haushalt).personen
      = ({ h with mitBehinderung := true } : Haushalt).personen := rfl
  unfold nullzumutbarkeitPromille
  rw [hp]
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

/-- Befund: Bei Bezug von Mindestsicherung nach dem WMG gibt es keine Wohnbeihilfe (§ 3 Abs 5). -/
theorem mindestsicherung_schliesst_aus (v : Voraussetzungen)
    (h : v.keinHeimKeinMindestsicherungsbezug = false) (hh : Haushalt) (w : Wohnung)
    (a b c d : Nat) (e : Bool) : wohnbeihilfe v hh w a b c d e = .nichtAnspruchsberechtigt := by
  simp [wohnbeihilfe, Voraussetzungen.alle, h]

/-- Befund: Die angemessene Wohnnutzfläche beträgt 60, 75, 85 und 95 Quadratmeter für eine bis vier
    Personen. -/
theorem flaeche_grenzwerte :
    angemesseneFlaeche 1 = 60 ∧ angemesseneFlaeche 2 = 75 ∧ angemesseneFlaeche 3 = 85 ∧
    angemesseneFlaeche 4 = 95 := by decide

end AustrianLawLean.WWBG.Wohnbeihilfe
