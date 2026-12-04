import AustrianLawLean.EO.Existenzminimum

/-!
# Staatsbürgerschaft: hinreichend gesicherter Lebensunterhalt (§ 10 Abs 1 Z 7, Abs 1b und 5 StbG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. StbG 1985 § 10 (`NOR40278073`). Den
Richtsatz (§ 293 ASVG, `NOR40270820`) übernimmt das Modul als Parameter, Beträge nur wie im Gesetz.

Zitate:
* **§ 10 Abs 1 Z 7 StbG:** „sein Lebensunterhalt hinreichend gesichert ist oder der Fremde seinen
  Lebensunterhalt aus tatsächlichen, von ihm nicht zu vertretenden Gründen dauerhaft nicht oder nicht
  in ausreichendem Maße sichern kann“
* **§ 10 Abs 1b StbG:** „Nicht zu vertreten hat der Fremde seinen nicht gesicherten Lebensunterhalt
  insbesondere dann, wenn dieser auf einer Behinderung oder auf einer dauerhaften schwerwiegenden
  Krankheit beruht, wobei dies durch ein ärztliches Gutachten nachzuweisen ist.“
* **§ 10 Abs 5 Satz 1 bis 3 StbG:** „Der Lebensunterhalt (Abs. 1 Z 7) ist dann hinreichend
  gesichert, wenn feste und regelmäßige eigene Einkünfte aus Erwerb, Einkommen, gesetzlichen
  Unterhaltsansprüchen oder Versicherungsleistungen zum Entscheidungszeitpunkt im Durchschnitt von
  36 Monaten aus den letzten sechs Jahren vor dem Antragszeitpunkt vom Fremden nachgewiesen werden,
  wobei jedenfalls die letzten geltend gemachten sechs Monate unmittelbar vor dem Antragszeitpunkt
  liegen müssen. Im geltend gemachten Zeitraum müssen die eigenen Einkünfte des Fremden ihm eine
  Lebensführung ohne Inanspruchnahme von Sozialhilfeleistungen der Gebietskörperschaften ermöglichen
  und der Höhe nach dem Durchschnitt der Richtsätze des § 293 des Allgemeinen
  Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955, der letzten drei Jahre entsprechen. Feste
  und regelmäßige eigene Einkünfte werden durch regelmäßige Aufwendungen geschmälert, insbesondere
  durch Mietbelastungen, Kreditbelastungen, Pfändungen und durch Unterhaltszahlungen an Dritte
  nicht im gemeinsamen Haushalt lebende Personen.“
* **Richtsatz, § 293 ASVG** (`NOR40270820`, Anmerkung 2 zu Abs 1 lit a sublit bb, Alleinstehende):
  „für 2024: 1 217,96 € für 2025: 1 273,99 € für 2026: 1 308,39 €“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StbG §10" --gericht Vwgh` (die Treffer betreffen vor allem Z 1 und
Z 6, siehe `StbG/Verleihung.lean`; zu Abs 5 war unter den zehn angezeigten Rechtssätzen keiner).
Keine Rechtsprechung zu Z 7 oder Abs 5 zitiert.

## Befunde

* **Mehr regelmäßige Aufwendungen helfen nie (`hoehere_aufwendungen_nie_besser`):** Steigen die
  monatlichen Aufwendungen (Miete, Kredit, Unterhalt, Pfändung), kann die Einkommensschwelle des
  Abs 5 Satz 2 nicht erst dadurch erreicht werden.
* **Genau am Durchschnitt der drei Richtsätze (`schwelle_genau`):** Mit Richtsätzen von 1 217,96,
  1 273,99 und 1 308,39 Euro (Durchschnitt 1 266,78 Euro) genügen 36 gleiche Monatsnettoeinkünfte von
  1 266,78 Euro; ein Cent weniger genügt nicht. Das gilt für den Richtsatz für Alleinstehende; andere
  Richtsätze sind ein anderer Parameter.
* **Die letzten sechs Monate zählen immer (`ohne_letzte_monate_nicht`):** Fehlt unter den geltend
  gemachten 36 Monaten einer der letzten sechs vor dem Antrag, ist der Zeitraum unzulässig, auch bei
  hohem Einkommen.

**Annahmen:** (1) „Im Durchschnitt von 36 Monaten“: genau 36 verschiedene Monate aus den letzten
72 vor dem Antragszeitpunkt, darunter die letzten sechs; der Antragsteller wählt den Zeitraum.
(2) Der Durchschnitt der Richtsätze der letzten drei Jahre ist das arithmetische Mittel der drei
Jahresrichtsätze; geprüft wird mit Kreuzmultiplikation (Summe der 36 Nettobeträge mindestens
das Zwölffache der Summe der drei Richtsätze). (3) Das Nettoeinkommen eines Monats sind Einkünfte
minus regelmäßige Aufwendungen und kann negativ sein. (4) Der Richtsatz nach § 293 ASVG ist als
Alleinstehender-Wert gewählt; Ehepaare und Unterhaltsberechtigte (andere Sublit.) sind ein anderer
Parameterwert, nicht modelliert.

## Nicht modelliert

* Der einmalige Freibetrag nach § 292 Abs 3 ASVG (Satz 4), die Unterhaltsansprüche nach dem
  Existenzminimum der EO (Satz 5), Kinderbetreuungsgeld in den letzten sechs Monaten (Satz 6,
  Lebensunterhalt gilt dann jedenfalls als gesichert), die Nachweisführung und die
  Entscheidungszeitpunkt-Regel.
* Ob eine Einkunft „fest und regelmäßig“ ist, ob der Fremde Sozialhilfe bezogen hat (Parameter) und
  ob die Gründe „nicht zu vertreten“ sind (Parameter; Abs 1b nennt Behinderung und dauerhafte
  schwerwiegende Krankheit als Beispiele, mit ärztlichem Gutachten).
* Die Richtsätze künftiger Jahre (Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StbG.Lebensunterhalt

/-- Der Richtsatz für Alleinstehende 2024 in Cent (§ 293 ASVG, Anmerkung 2): 1 217,96 Euro. Die
    Richtsätze 2025 und 2026 stehen in `EO.Existenzminimum`. -/
def richtsatz2024 : Nat := 121796

/-- Die Richtsätze der letzten drei Jahre (Parameter), jeweils in Cent pro Monat. -/
structure Richtsaetze where
  /-- Erstes der drei Jahre. -/
  jahr1 : Nat
  /-- Zweites der drei Jahre. -/
  jahr2 : Nat
  /-- Drittes (letztes) der drei Jahre. -/
  jahr3 : Nat
  deriving DecidableEq, Repr

/-- Die Richtsätze 2024 bis 2026 (Entscheidung im Dezember 2026). -/
def richtsaetze2024bis2026 : Richtsaetze :=
  { jahr1 := richtsatz2024, jahr2 := EO.Existenzminimum.richtsatz2025,
    jahr3 := EO.Existenzminimum.richtsatz2026 }

/-- Ein vom Fremden geltend gemachter Monat (§ 10 Abs 5 Satz 1 und 3). -/
structure Monat where
  /-- Wie viele Monate vor dem Antragszeitpunkt (1 = der Monat unmittelbar davor, höchstens 72). -/
  vorAntrag : Nat
  /-- Feste und regelmäßige eigene Einkünfte des Monats in Cent. -/
  einkuenfte : Nat
  /-- Regelmäßige Aufwendungen des Monats in Cent (Miete, Kredit, Pfändung, Unterhalt, Satz 3). -/
  aufwendungen : Nat
  deriving DecidableEq, Repr

/-- Einkünfte abzüglich regelmäßiger Aufwendungen (§ 10 Abs 5 Satz 3), in Cent, möglicherweise
    negativ. -/
def Monat.netto (m : Monat) : Int := (m.einkuenfte : Int) - (m.aufwendungen : Int)

/-- Summe der Nettobeträge. -/
def summe : List Monat → Int
  | [] => 0
  | m :: ms => m.netto + summe ms

/-- § 10 Abs 5 Satz 1: Der geltend gemachte Zeitraum sind 36 verschiedene Monate aus den letzten
    72 (sechs Jahre) vor dem Antragszeitpunkt, und die letzten sechs Monate unmittelbar vor dem
    Antragszeitpunkt müssen darunter sein. -/
def zeitraumZulaessig (ms : List Monat) : Bool :=
  ms.length == 36
    && ms.all (fun m => 1 ≤ m.vorAntrag && m.vorAntrag ≤ 72)
    && decide ((ms.map (·.vorAntrag)).Nodup)
    && (List.range 6).all (fun i => ms.any (fun m => m.vorAntrag == i + 1))

/-- § 10 Abs 5 Satz 2: Der Durchschnitt der Nettoeinkünfte der 36 Monate erreicht den Durchschnitt
    der Richtsätze der letzten drei Jahre. Mit 36 Monaten und drei Richtsätzen heißt das
    `Summe ≥ 12 · (Summe der Richtsätze)`. -/
def schwelleErreicht (r : Richtsaetze) (ms : List Monat) : Bool :=
  decide (12 * ((r.jahr1 + r.jahr2 + r.jahr3 : Nat) : Int) ≤ summe ms)

/-- § 10 Abs 1 Z 7 mit Abs 5: Der Lebensunterhalt ist hinreichend gesichert, wenn der Zeitraum
    zulässig ist, die Schwelle erreicht wird und der Fremde ohne Sozialhilfe leben kann (Parameter
    `ohneSozialhilfe`); oder wenn er ihn aus von ihm nicht zu vertretenden Gründen dauerhaft nicht
    sichern kann (Parameter `unverschuldetDauerhaftNichtSicherbar`, Abs 1b). -/
def lebensunterhaltGesichert (r : Richtsaetze) (ms : List Monat) (ohneSozialhilfe : Bool)
    (unverschuldetDauerhaftNichtSicherbar : Bool) : Bool :=
  (zeitraumZulaessig ms && schwelleErreicht r ms && ohneSozialhilfe)
    || unverschuldetDauerhaftNichtSicherbar

/-- Befund: Höhere regelmäßige Aufwendungen machen die Summe der Nettoeinkünfte nie größer. -/
theorem summe_aufwendungen_mono (ms : List Monat) (x : Nat) :
    summe (ms.map fun m => { m with aufwendungen := m.aufwendungen + x }) ≤ summe ms := by
  induction ms with
  | nil => simp [summe]
  | cons m ms ih =>
    simp only [List.map, summe, Monat.netto] at ih ⊢
    omega

/-- Befund: Steigen die Aufwendungen aller Monate um `x` Cent und wird die Einkommensschwelle
    trotzdem erreicht, dann wurde sie auch vorher erreicht; höhere Aufwendungen helfen nie. -/
theorem hoehere_aufwendungen_nie_besser (r : Richtsaetze) (ms : List Monat) (x : Nat)
    (h : schwelleErreicht r (ms.map fun m => { m with aufwendungen := m.aufwendungen + x }) = true) :
    schwelleErreicht r ms = true := by
  have := summe_aufwendungen_mono ms x
  simp only [schwelleErreicht, decide_eq_true_eq] at h ⊢
  omega

/-- Hilfsfunktion für Beispiele: 36 gleiche Monate unmittelbar vor dem Antrag. -/
def monate36 (einkuenfte aufwendungen : Nat) : List Monat :=
  (List.range 36).map fun i =>
    { vorAntrag := i + 1, einkuenfte := einkuenfte, aufwendungen := aufwendungen }

/-- Befund: Genau am Durchschnitt der drei Richtsätze (126 678 Cent) ist die Schwelle erreicht, einen
    Cent weniger nicht. -/
theorem schwelle_genau :
    schwelleErreicht richtsaetze2024bis2026 (monate36 126678 0) = true ∧
    schwelleErreicht richtsaetze2024bis2026 (monate36 126677 0) = false := by
  decide

/-- Befund: Fehlt einer der letzten sechs Monate (hier der unmittelbar vor dem Antrag liegende,
    stattdessen ein Monat 37 Monate davor), ist der Zeitraum unzulässig. -/
theorem ohne_letzte_monate_nicht :
    zeitraumZulaessig (monate36 200000 0) = true ∧
    zeitraumZulaessig ({ vorAntrag := 37, einkuenfte := 200000, aufwendungen := 0 } ::
      (monate36 200000 0).tail) = false := by
  decide

/-- Beispiele (jeder Ausgang): 1 900 Euro Einkünfte bei 450 Euro Miete reichen; 1 600 Euro bei 450
    Euro nicht; die Ausnahme nach Abs 1b (Krankheit mit Gutachten) rettet trotzdem; Sozialhilfebezug
    schadet. -/
example :
    lebensunterhaltGesichert richtsaetze2024bis2026 (monate36 190000 45000) true false = true ∧
    lebensunterhaltGesichert richtsaetze2024bis2026 (monate36 160000 45000) true false = false ∧
    lebensunterhaltGesichert richtsaetze2024bis2026 (monate36 160000 45000) true true = true ∧
    lebensunterhaltGesichert richtsaetze2024bis2026 (monate36 190000 45000) false false = false := by
  decide

end AustrianLawLean.StbG.Lebensunterhalt
