/-!
# Kostenersatz im Zivilprozess (§§ 41, 43, 45 ZPO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Zivilprozessordnung (Gesetzesnummer 10001699).
§ 41 (`NOR12020172`), § 43 (`NOR12020174`), § 45 (`NOR40030163`).

Zitate:
* **§ 41 Abs 1 ZPO:** „Die in dem Rechtsstreite vollständig unterliegende Partei hat ihrem Gegner, sowie
  dem diesem beigetretenen Nebenintervenienten alle durch die Processführung verursachten, zur
  zweckentsprechenden Rechtsverfolgung oder Rechtsvertheidigung nothwendigen Kosten zu ersetzen. Welche
  Kosten als nothwendig anzusehen sind, hat das Gericht bei Feststellung des Kostenbetrages ohne
  Zulassung eines Beweisverfahrens nach seinem von sorgfältiger Würdigung aller Umstände geleiteten
  Ermessen zu bestimmen.“
* **§ 41 Abs 3 Satz 2 ZPO:** „Die Kosten, welche dadurch verursacht wurden, dass für die nämliche Partei
  mehrere Rechtsanwälte beigezogen wurden, sind jedenfalls nur insoweit zu erstatten, als sie die Kosten
  der Beiziehung eines Rechtsanwalts nicht übersteigen, oder als in der Person des Rechtsanwalts ein
  Wechsel eintreten musste.“
* **§ 43 Abs 1 ZPO:** „Wenn jede Partei theils obsiegt, theils unterliegt, so sind die Kosten
  gegeneinander aufzuheben oder verhältnismäßig zu theilen. Der zu ersetzende Theil kann ziffermäßig oder
  im Verhältnis zum Ganzen bestimmt werden. Die von der Partei getragenen Gerichtsgebühren und anderen
  bundesgesetzlich geregelten staatlichen Gebühren, Kosten von Amtshandlungen außerhalb des Gerichtes,
  Gebühren der Zeugen, Sachverständigen, Dolmetscher, Übersetzer und Beisitzer, Kosten der notwendigen
  Verlautbarungen sowie Kosten eines Kurators, die die Partei nach § 10 zu bestreiten hatte, sind ihr
  dabei verhältnismäßig mit dem Teil zuzusprechen, der dem Ausmaß ihres Obsiegens entspricht.“
* **§ 43 Abs 2 ZPO:** „Das Gericht kann jedoch auch bei solchem Ausgange des Rechtsstreites der einen
  Partei den Ersatz der gesammten, dem Gegner und dessen Nebenintervenienten entstandenen Kosten
  auferlegen, wenn der Gegner nur mit einem verhältnismäßig geringfügigen Theile seines Anspruches,
  dessen Geltendmachung überdies besondere Kosten nicht veranlasst hat, unterlegen ist, oder wenn der
  Betrag der von ihm erhobenen Forderung von der Feststellung durch richterliches Ermessen, von der
  Ausmittlung durch Sachverständige, oder von einer gegenseitigen Abrechnung abhängig war.“
* **§ 45 ZPO:** „Hat der Beklagte durch sein Verhalten zur Erhebung der Klage nicht Veranlassung
  gegeben und den in der Klage erhobenen Anspruch sofort bei erster Gelegenheit anerkannt, so fallen die
  Processkosten dem Kläger zur Last. Er hat auch die dem Beklagten durch das eingeleitete gerichtliche
  Verfahren verursachten Kosten zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ZPO §41" --gericht Justiz` (455 Treffer, die ersten zehn gesichtet). Gezeigt
wurden Rechtssätze zum Nebenintervenienten, zur Revisionsbeantwortung und zum auswärtigen Anwalt, etwa:
* **OGH RS0036203:** „Mehrkosten, welche durch die Bestellung eines nicht am Sitz des Prozessgerichtes
  ansässigen Rechtsanwaltes entstehen, sind nur dann zu ersetzen, wenn die Partei selbst nicht am
  Gerichtsort wohnt, es sein denn [sic], es liegen besondere Gründe für die Bestellung des auswärtigen
  Rechtsanwaltes durch die am Gerichtsort wohnhafte Partei vor.“ Das ist ein Fall der Notwendigkeit
  (Parameter `notwendig`), nicht eigens modelliert.

Für die Quotenteilung (§ 43 Abs 1) wurde zusätzlich `ris.py judikatur "ZPO §43" --gericht Justiz --text`
abgefragt: Die gezeigten Rechtssätze (etwa zur Kostengrundentscheidung ohne Ersatzquote und zur
Bewertung des Obsiegens im Besitzstörungsverfahren) legen weder die Proportional- noch die
Kompensationsmethode wörtlich fest. Für das Anerkenntnis (§ 45) wurde keine Rechtsprechung abgefragt.
Das Modell setzt den Wortlaut um; die Methode der Quotenteilung ist **offen** (Issue-Entwurf).

## Befunde

* **Teilerfolg wird anteilig verrechnet:** Bei verhältnismäßiger Teilung (§ 43 Abs 1)
  sinkt der Nettoanspruch des Klägers gegen den Beklagten nie, wenn der Kläger mehr obsiegt (gleiche
  Kosten und gleicher Klagebetrag; Teilsatz `netto_monoton`).
* **Die Grenzfälle stimmen mit § 41 überein (`netto_voller_erfolg`, `netto_voller_misserfolg`):** Bei
  vollem Erfolg ersetzt der Beklagte die Kosten des Klägers, bei vollem Misserfolg der Kläger die des
  Beklagten.
* **Anerkenntnis ohne Veranlassung kehrt die Kosten um (`anerkenntnis_nie_bei_veranlassung`):** Hat der
  Beklagte Anlass zur Klage gegeben, greift § 45 nie.
* **Mehrere Anwälte (`mehrere_anwaelte_hoechstens_ein_anwalt`):** Der Ersatz übersteigt ohne
  notwendigen Wechsel nie die Kosten eines Anwalts.

**Annahmen:** Die „verhältnismäßige“ Teilung ist der Anteil Obsiegen zu Streitwert, ganzzahlig
abgerundet; jede Partei erhält den Anteil ihrer Kosten, der ihrem Obsiegen entspricht, und beide
Ansprüche werden saldiert (`netto`; Quotenmethode mit Saldierung). Die Gegenmeinung, nur die
überwiegend obsiegende Partei erhalte einen Ersatz, und zwar nur in Höhe der Differenz der Quoten
(Kompensation), ist nicht belegt und nicht modelliert; beide Methoden stimmen nur bei gleich hohen
Kosten überein (offen). Die Gerichtsgebühren und die übrigen Kosten nach § 43 Abs 1 Satz 3 werden
nicht von den anderen Kosten getrennt: `anteil` rechnet alle Kosten gleich. Ob das Gericht aufhebt oder teilt (§ 43 Abs 1) und ob es § 43 Abs 2 anwendet, sind
Parameter (Ermessen). Der Streitwert ist der Klagebetrag, der Erfolg der zugesprochene Betrag, beides in
Cent.

## Nicht modelliert

* Die Notwendigkeit einzelner Kosten (§ 41 Abs 1 Satz 2, Ermessen), Tarife (§ 41 Abs 2, RATG, AHK),
  Nebenintervenienten, Kostenentscheidung bei Vergleich (§ 69 ZPO), Verschulden und Mutwillen (§§ 44, 48).
* § 43 Abs 2, zweiter Fall (Forderung von Ermessen, Sachverständigen oder Abrechnung abhängig): Das
  Modell gibt bei `gesamtKosten` stets der überwiegend obsiegenden Partei alle Kosten; nach dem
  Wortlaut begünstigt der zweite Fall den Gegner, dessen Forderung so ermittelt wurde, unabhängig von
  der Hälfte (offen, Issue-Entwurf).
* Die genaue Bestimmung, welche Partei bei § 43 Abs 2 „der Gegner“ ist: das Modell nimmt die
  überwiegend obsiegende Partei an.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZPO.Kosten

/-- Wem werden die Kosten zugesprochen? -/
inductive Kostenfolge where
  /-- Der Beklagte ersetzt dem Kläger alle notwendigen Kosten (§ 41 Abs 1, Kläger obsiegt voll;
      oder § 43 Abs 2). -/
  | beklagterErsetztAlles
  /-- Der Kläger ersetzt dem Beklagten alle notwendigen Kosten (§ 41 Abs 1, § 45 oder § 43 Abs 2). -/
  | klaegerErsetztAlles
  /-- Gegenseitig aufgehoben (§ 43 Abs 1 Alternative 1). -/
  | aufgehoben
  /-- Verhältnismäßig geteilt (§ 43 Abs 1 Alternative 2): Kläger obsiegt mit `zugesprochen` von
      `klagebetrag`. -/
  | geteilt (zugesprochen klagebetrag : Nat)
  deriving DecidableEq, Repr

/-- Ermessen des Gerichts bei teilweisem Obsiegen (Parameter, nicht erfunden). -/
structure Ermessen where
  /-- § 43 Abs 1: Aufheben statt verhältnismäßiger Teilung. -/
  aufheben : Bool := false
  /-- § 43 Abs 2: Das Gericht ordnet Ersatz der gesamten Kosten an (Voraussetzung geringfügigen
      Unterliegens oder Ermessens- bzw. Abrechnungsforderung liegt vor und das Gericht übt das Ermessen
      aus). -/
  gesamtKosten : Bool := false
  deriving DecidableEq, Repr

/-- §§ 41 Abs 1, 43 ZPO: Kostenfolge nach dem Ausgang. `klagebetrag` ist der eingeklagte Betrag,
    `zugesprochen` der zugesprochene Betrag in Cent. Voller Erfolg: § 41; voller Misserfolg: § 41
    (umgekehrt); teilweiser Erfolg: § 43. -/
def kostenfolge (klagebetrag zugesprochen : Nat) (e : Ermessen) : Kostenfolge :=
  if klagebetrag ≤ zugesprochen then .beklagterErsetztAlles
  else if zugesprochen = 0 then .klaegerErsetztAlles
  else if e.gesamtKosten then
    -- § 43 Abs 2: die überwiegend obsiegende Partei erhält alle Kosten
    if klagebetrag ≤ 2 * zugesprochen then .beklagterErsetztAlles else .klaegerErsetztAlles
  else if e.aufheben then .aufgehoben
  else .geteilt zugesprochen klagebetrag

/-- § 43 Abs 1 Satz 3: Gerichtsgebühren und die dort genannten Kosten, die die Partei getragen hat,
    werden ihr mit dem Teil zugesprochen, der dem Ausmaß ihres Obsiegens entspricht (abgerundet). -/
def anteil (kosten obsiegen gesamt : Nat) : Nat := kosten * obsiegen / gesamt

/-- Nettozahlung des Beklagten an den Kläger bei verhältnismäßiger Teilung (§ 43 Abs 1): Anteil der
    Kosten des Klägers minus Anteil der Kosten des Beklagten, der dem Misserfolg des Klägers entspricht
    (Quotenmethode mit Saldierung; ob die Praxis stattdessen kompensiert, ist offen, siehe Annahmen). -/
def netto (kostenKlaeger kostenBeklagter klagebetrag zugesprochen : Nat) : Int :=
  (anteil kostenKlaeger zugesprochen klagebetrag : Int)
    - (anteil kostenBeklagter (klagebetrag - zugesprochen) klagebetrag : Int)

/-- § 45 ZPO: Die Prozesskosten fallen dem Kläger zur Last, wenn der Beklagte keine Veranlassung zur
    Klage gegeben und sofort bei erster Gelegenheit anerkannt hat. „Veranlassung“ ist ein unbestimmter
    Begriff (Parameter). -/
def anerkenntnisKostenKlaeger (veranlassung sofortAnerkannt : Bool) : Bool :=
  !veranlassung && sofortAnerkannt

/-- § 41 Abs 3 Satz 2: Ersatzfähige Kosten, wenn für dieselbe Partei mehrere Rechtsanwälte beigezogen
    wurden. `gesamt` sind die Kosten aller, `einAnwalt` die Kosten der Beiziehung eines Anwalts. -/
def ersatzMehrereAnwaelte (gesamt einAnwalt : Nat) (wechselNotwendig : Bool) : Nat :=
  if wechselNotwendig then gesamt else min gesamt einAnwalt

/-- § 41 Abs 1: Ersatzfähig sind nur die notwendigen Kosten. Die Notwendigkeit bestimmt das Gericht
    nach Ermessen (Parameter `notwendig`, Cent). -/
def ersatzfaehig (aufgewendet notwendig : Nat) : Nat := min aufgewendet notwendig

/-! ## Sätze -/

theorem netto_voller_erfolg (kk kb k : Nat) (hk : 0 < k) : netto kk kb k k = kk := by
  have h : kk * k / k = kk := Nat.mul_div_cancel _ hk
  simp only [netto, anteil, Nat.sub_self, Nat.mul_zero, Nat.zero_div, h]
  omega

theorem netto_voller_misserfolg (kk kb k : Nat) (hk : 0 < k) : netto kk kb k 0 = -(kb : Int) := by
  have h : kb * k / k = kb := Nat.mul_div_cancel _ hk
  simp only [netto, anteil, Nat.sub_zero, Nat.mul_zero, Nat.zero_div, h]
  omega

/-- Mehr Obsiegen des Klägers (bei gleichen Kosten und gleichem Klagebetrag) macht seinen Nettoanspruch
    nie kleiner. -/
theorem netto_monoton (kk kb k z z' : Nat) (hz : z ≤ z') :
    netto kk kb k z ≤ netto kk kb k z' := by
  unfold netto anteil
  have h1 : kk * z / k ≤ kk * z' / k :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ hz)
  have h2 : kb * (k - z') / k ≤ kb * (k - z) / k :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.sub_le_sub_left hz _))
  omega

theorem anerkenntnis_nie_bei_veranlassung (s : Bool) :
    anerkenntnisKostenKlaeger true s = false := by
  cases s <;> rfl

theorem mehrere_anwaelte_hoechstens_ein_anwalt (g a : Nat) :
    ersatzMehrereAnwaelte g a false ≤ a := by
  simp only [ersatzMehrereAnwaelte]
  exact Nat.min_le_right _ _

theorem ersatz_nie_mehr_als_aufgewendet (a n : Nat) : ersatzfaehig a n ≤ a := by
  simp only [ersatzfaehig]
  exact Nat.min_le_left _ _

/-- Voller Erfolg und voller Misserfolg gehen dem Ermessen vor: § 43 gilt nur bei teilweisem
    Obsiegen. -/
theorem voller_erfolg_ohne_ermessen (k z : Nat) (h : k ≤ z) (e : Ermessen) :
    kostenfolge k z e = .beklagterErsetztAlles := by
  simp [kostenfolge, h]

/-! ## Beispiele (jeder Ausgang) -/

/-- Klage über 4 800 Euro: voller Erfolg, voller Misserfolg, Aufheben, Teilung, § 43 Abs 2. -/
example : kostenfolge 480000 480000 {} = .beklagterErsetztAlles := by decide
example : kostenfolge 480000 0 {} = .klaegerErsetztAlles := by decide
example : kostenfolge 480000 360000 { aufheben := true } = .aufgehoben := by decide
example : kostenfolge 480000 360000 {} = .geteilt 360000 480000 := by decide
example : kostenfolge 480000 470000 { gesamtKosten := true } = .beklagterErsetztAlles := by decide
example : kostenfolge 480000 10000 { gesamtKosten := true } = .klaegerErsetztAlles := by decide

/-- Der Kläger bekommt drei Viertel zugesprochen. Seine Kosten: 1 500 Euro, die des Beklagten
    1 200 Euro. Der Beklagte zahlt dem Kläger netto 825 Euro (1 125 Euro minus 300 Euro). -/
example : netto 150000 120000 480000 360000 = 82500 := by decide

example : anerkenntnisKostenKlaeger false true = true := by decide
example : anerkenntnisKostenKlaeger false false = false := by decide
example : anerkenntnisKostenKlaeger true true = false := by decide

example : ersatzMehrereAnwaelte 300000 200000 false = 200000 := by decide
example : ersatzMehrereAnwaelte 300000 200000 true = 300000 := by decide
example : ersatzfaehig 100000 80000 = 80000 := by decide

end AustrianLawLean.ZPO.Kosten
