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

Für die Quotenteilung (§ 43 Abs 1) wurde `ris.py judikatur "ZPO §43" --gericht Justiz --text`
abgefragt und zusätzlich im Volltext nach „Quotenkompensation“ gesucht (Issue #19). Der OGH rechnet so
(Entscheidungstexte; der Begriff steht in RS0126888, dort für den zweiseitigen Kostenrekurs):
* **OGH 18. 3. 2026, 6 Ob 78/25a** (Rz 59 f): „Das Obsiegen des Klägers im Revisionsverfahren […]
  entspricht daher 2.500 EUR und einer Obsiegensquote von 11 %, sodass die Kostenersatzansprüche der
  Parteien im Rahmen einer Quotenkompensation zu bestimmen sind. Demnach haben die Beklagten Anspruch
  auf Ersatz von 78 % der Kosten der von ihnen erstatteten Revisionsbeantwortung, wohingegen sie dem
  Kläger 11 % der Pauschalgebühr zu ersetzen haben. Saldiert ergibt dies einen Kostenersatzanspruch der
  Beklagten […]“. Die überwiegend obsiegende Partei erhält also die **Differenz der Quoten** (89 % minus
  11 % = 78 %) von ihren Kosten, die Gerichtsgebühr dagegen **anteilig nach der eigenen Quote** (§ 43
  Abs 1 Satz 3), und beide Ansprüche werden saldiert.
* **OGH 14. 4. 2026, 5 Ob 170/25y** (Rz 28, Außerstreitverfahren, Erfolgsprinzip „einschließlich
  Quotenkompensation“): bei ca 71 % Obsiegen „42 % ihrer Vertretungskosten“ (71 minus 29), während der
  Gegner „Anspruch auf 29 % seiner Barauslagen“ hat.
* **OGH 14. 9. 2021, 8 ObA 44/21k** (Pkt 5.1): Die Quotenkompensation „[…] unabhängig davon erfolgt, in
  welcher Höhe Kosten auf beiden Seiten aufgelaufen sind“, und „selbst dann […], wenn der Gegner
  überhaupt keine Kosten verzeichnet“ (mit Hinweis auf Obermaier, Kostenhandbuch). Bei 40 % Obsiegen
  gebührte dem Kläger für die Klage kein Kostenersatz.
* **OGH 23. 10. 2019, 7 Ob 113/19x:** Wer nur mit 22 % obsiegt, trägt die Kosten seines Kostenrekurses
  selbst.
* **OLG Innsbruck 23. 9. 2020, 4 R 125/20v** (RI0100077, kein Höchstgericht): Fahrtkosten gehören nicht zu
  den in Satz 3 „taxativ aufgezählten Barauslagen“ und unterliegen der Quotenkompensation.

Zu § 43 Abs 2 (Issue #20) gelten diese Rechtssätze des OGH: RS0035993 („Ist der eingeklagte
Forderungsbetrag offenbar viel zu hoch gegriffen, lag eine erkennbare Überklagung vor, so ist die
Anwendung des § 43 Abs 2 ZPO trotz der Festsetzung des zugesprochenen Betrages nach richterlichem
Ermessen ausgeschlossen“); RS0125738 (auch bei einem Durchdringen von knapp 30 % liegt keine
Überklagung vor, wenn der Betrag nach richterlichem Ermessen bemessen wird); RS0035989 und RS0116722
(dem Kläger gebührt voller Kostenersatz, aber nur auf der Basis des ersiegten Betrages); RS0035998
(nur, wenn die ziffernmäßige Höhe festgestellt werden musste, nicht bei teilweisem Unterliegen dem
Grunde nach); RS0123274 und RS0122016 (Zweck: dem Kläger, der sein Begehren beziffern muss, das
Kostenrisiko abnehmen). Für den Beklagten gilt der zweite Fall nicht (LG für ZRS Wien, RWZ0000006,
kein Höchstgericht). Für das Anerkenntnis (§ 45) wurde keine Rechtsprechung abgefragt.

## Befunde

* **Quotenkompensation (`netto`):** Bei verhältnismäßiger Teilung (§ 43 Abs 1) erhält nur die überwiegend
  obsiegende Partei einen Ersatz ihrer Anwaltskosten, nämlich die Quotendifferenz (`ueberhang`;
  `klaeger_ohne_anspruch`, `beklagter_ohne_anspruch`: nie beide), unabhängig von den Kosten des Gegners
  (`netto_unabhaengig_von_gegnerkosten`). Gerichtsgebühren und die anderen Kosten des Satzes 3 werden
  dagegen jeder Partei nach ihrer eigenen Quote zugesprochen (`anteil`); beide Ansprüche werden
  saldiert. Der Nettoanspruch des Klägers sinkt nie, wenn er mehr obsiegt (`netto_monoton`).
* **Die Grenzfälle stimmen mit § 41 überein (`netto_voller_erfolg`, `netto_voller_misserfolg`):** Bei
  vollem Erfolg ersetzt der Beklagte alle Kosten des Klägers, bei vollem Misserfolg der Kläger alle des
  Beklagten.
* **§ 43 Abs 2 zweiter Fall gilt unabhängig von der Hälfte (`ermessensforderung_auch_unter_haelfte`):**
  Hängt der Betrag der Forderung des Klägers von richterlichem Ermessen, Sachverständigen oder einer
  Abrechnung ab und liegt keine offenbare Überklagung vor (RS0035993), ersetzt der Beklagte dem Kläger
  alle Kosten, auch wenn der Kläger nur mit 40 % durchdringt, auf Basis des ersiegten Betrages
  (RS0035989, RS0116722). Die Voraussetzungen sind Parameter (`Ermessen.ermessensforderung`).
* **Anerkenntnis ohne Veranlassung kehrt die Kosten um (`anerkenntnis_nie_bei_veranlassung`):** Hat der
  Beklagte Anlass zur Klage gegeben, greift § 45 nie.
* **Mehrere Anwälte (`mehrere_anwaelte_hoechstens_ein_anwalt`):** Der Ersatz übersteigt ohne
  notwendigen Wechsel nie die Kosten eines Anwalts.

**Annahmen:** Die „verhältnismäßige“ Teilung ist der Anteil Obsiegen zu Streitwert, ganzzahlig
abgerundet. Die Quotenkompensation folgt der Rechnung des OGH (6 Ob 78/25a, siehe oben): Differenz der
Quoten mal Anwaltskosten der überwiegend obsiegenden Partei; die Kosten nach § 43 Abs 1 Satz 3 nach der
eigenen Quote. Welche Kosten unter Satz 3 fallen, entscheidet der Aufrufer (Eingabe `gebuehr`); der
Wortlaut zählt sie auf, und ein OLG rechnet Fahrtkosten nicht dazu. Dass der Überhang von den Kosten
der überwiegend obsiegenden Partei berechnet wird, folgt aus den Beispielen des OGH, nicht aus einem
Rechtssatz. Ob das Gericht aufhebt oder teilt (§ 43 Abs 1) und ob es § 43 Abs 2 anwendet, sind
Parameter (Ermessen). Der Streitwert ist der Klagebetrag, der Erfolg der zugesprochene Betrag, beides in
Cent.

## Nicht modelliert

* Die Notwendigkeit einzelner Kosten (§ 41 Abs 1 Satz 2, Ermessen), Tarife (§ 41 Abs 2, RATG, AHK),
  Nebenintervenienten, Kostenentscheidung bei Vergleich (§ 69 ZPO), Verschulden und Mutwillen (§§ 44, 48).
* § 43 Abs 2: ob die Voraussetzungen vorliegen (geringfügiges Unterliegen, richterliches Ermessen,
  Sachverständige, Abrechnung, keine offenbare Überklagung) und ob das Gericht Gebrauch macht (Ermessen,
  Parameter). Der zweite Fall begünstigt nach der Rechtsprechung den Kläger, dessen Forderung so
  ermittelt wird; die Bemessungsgrundlage ist der ersiegte Betrag (nicht gerechnet: Kostenhöhe).
  Bei der gegenseitigen Abrechnung (Widerklage, Gegenforderung) ist der Begünstigte nicht
  entschieden (die LG-Entscheidung RWZ0000006 verneint es für den Beklagten ohne eigene Forderung).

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
  /-- § 43 Abs 2 zweiter Fall: Der Betrag der Forderung des Klägers hing von richterlichem Ermessen,
      Sachverständigen oder einer gegenseitigen Abrechnung ab und es liegt keine offenbare Überklagung
      vor (RS0035993). Dann erhält der Kläger alle Kosten, auch wenn er nur mit weniger als der Hälfte
      durchdringt. Wirkt nur zusammen mit `gesamtKosten`. -/
  ermessensforderung : Bool := false
  deriving DecidableEq, Repr

/-- §§ 41 Abs 1, 43 ZPO: Kostenfolge nach dem Ausgang. `klagebetrag` ist der eingeklagte Betrag,
    `zugesprochen` der zugesprochene Betrag in Cent. Voller Erfolg: § 41; voller Misserfolg: § 41
    (umgekehrt); teilweiser Erfolg: § 43. -/
def kostenfolge (klagebetrag zugesprochen : Nat) (e : Ermessen) : Kostenfolge :=
  if klagebetrag ≤ zugesprochen then .beklagterErsetztAlles
  else if zugesprochen = 0 then .klaegerErsetztAlles
  else if e.gesamtKosten then
    -- § 43 Abs 2 zweiter Fall: der Kläger mit der von Ermessen abhängigen Forderung erhält alle Kosten;
    -- sonst (erster Fall): die überwiegend obsiegende Partei erhält alle Kosten
    if e.ermessensforderung || klagebetrag ≤ 2 * zugesprochen then .beklagterErsetztAlles
    else .klaegerErsetztAlles
  else if e.aufheben then .aufgehoben
  else .geteilt zugesprochen klagebetrag

/-- § 43 Abs 1 Satz 3: Gerichtsgebühren und die dort genannten Kosten, die die Partei getragen hat,
    werden ihr mit dem Teil zugesprochen, der dem Ausmaß ihres Obsiegens entspricht (abgerundet). -/
def anteil (kosten obsiegen gesamt : Nat) : Nat := kosten * obsiegen / gesamt

/-- § 43 Abs 1 Satz 1 und 2 ZPO, Quotenkompensation nach OGH 6 Ob 78/25a: Die Partei, die mit
    `obsiegen` von `gesamt` überwiegend (mehr als die Hälfte) obsiegt, erhält die Differenz der Quoten
    (Obsiegen minus Unterliegen, also `2 * obsiegen - gesamt` von `gesamt`) ihrer Kosten; obsiegt sie
    höchstens zur Hälfte, ergibt sich 0 (`Nat`-Subtraktion klemmt bei 0, hier gewollt). -/
def ueberhang (kosten obsiegen gesamt : Nat) : Nat := kosten * (2 * obsiegen - gesamt) / gesamt

/-- Nettozahlung des Beklagten an den Kläger bei verhältnismäßiger Teilung (§ 43 Abs 1) nach der
    Rechnung des OGH (Quotenkompensation, 6 Ob 78/25a): Anwaltskosten und übrige Kosten nur als
    Überhang der Quoten für die überwiegend obsiegende Partei (`ueberhang`), die Gerichtsgebühren und
    die anderen Kosten des Satzes 3 (`gebuehr…`) nach der eigenen Quote (`anteil`); beide Ansprüche
    werden saldiert. -/
def netto (anwaltKlaeger anwaltBeklagter gebuehrKlaeger gebuehrBeklagter klagebetrag
    zugesprochen : Nat) : Int :=
  (ueberhang anwaltKlaeger zugesprochen klagebetrag : Int)
    - (ueberhang anwaltBeklagter (klagebetrag - zugesprochen) klagebetrag : Int)
    + (anteil gebuehrKlaeger zugesprochen klagebetrag : Int)
    - (anteil gebuehrBeklagter (klagebetrag - zugesprochen) klagebetrag : Int)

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

theorem netto_voller_erfolg (vk vb gk gb k : Nat) (hk : 0 < k) : netto vk vb gk gb k k = vk + gk := by
  have h1 : vk * (2 * k - k) / k = vk := by
    rw [show 2 * k - k = k by omega]; exact Nat.mul_div_cancel _ hk
  have h2 : gk * k / k = gk := Nat.mul_div_cancel _ hk
  simp only [netto, ueberhang, anteil, Nat.sub_self, Nat.mul_zero, Nat.zero_sub, Nat.zero_div, h1, h2]
  omega

theorem netto_voller_misserfolg (vk vb gk gb k : Nat) (hk : 0 < k) :
    netto vk vb gk gb k 0 = -((vb : Int) + gb) := by
  have h1 : vb * (2 * k - k) / k = vb := by
    rw [show 2 * k - k = k by omega]; exact Nat.mul_div_cancel _ hk
  have h2 : gb * k / k = gb := Nat.mul_div_cancel _ hk
  simp only [netto, ueberhang, anteil, Nat.sub_zero, Nat.mul_zero, Nat.zero_sub, Nat.zero_div, h1, h2]
  omega

/-- Befund: Obsiegt der Kläger höchstens zur Hälfte, erhält er für seine Anwaltskosten nichts
    (Quotenkompensation). -/
theorem klaeger_ohne_anspruch (vk k z : Nat) (h : 2 * z ≤ k) : ueberhang vk z k = 0 := by
  unfold ueberhang
  rw [show 2 * z - k = 0 by omega]; simp

/-- Befund: Obsiegt der Kläger mindestens zur Hälfte, erhält der Beklagte für seine Anwaltskosten
    nichts. Zusammen mit `klaeger_ohne_anspruch`: nie erhalten beide einen Ersatz. -/
theorem beklagter_ohne_anspruch (vb k z : Nat) (hz : z ≤ k) (h : k ≤ 2 * z) :
    ueberhang vb (k - z) k = 0 := by
  unfold ueberhang
  rw [show 2 * (k - z) - k = 0 by omega]; simp

/-- Befund: Die Quotenkompensation ist unabhängig von der Höhe der Anwaltskosten des Gegners (OGH
    8 ObA 44/21k): Obsiegt der Kläger mindestens zur Hälfte, ändern die Kosten des Beklagten an der
    Nettozahlung nichts. -/
theorem netto_unabhaengig_von_gegnerkosten (vk vb vb' gk gb k z : Nat) (hz : z ≤ k) (h : k ≤ 2 * z) :
    netto vk vb gk gb k z = netto vk vb' gk gb k z := by
  simp only [netto, beklagter_ohne_anspruch vb k z hz h, beklagter_ohne_anspruch vb' k z hz h]

/-- Mehr Obsiegen des Klägers macht seinen Nettoanspruch nie kleiner (bei gleichen Kosten und gleichem
    Klagebetrag). -/
theorem netto_monoton (vk vb gk gb k z z' : Nat) (hz : z ≤ z') :
    netto vk vb gk gb k z ≤ netto vk vb gk gb k z' := by
  unfold netto ueberhang anteil
  have h1 : vk * (2 * z - k) / k ≤ vk * (2 * z' - k) / k :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  have h2 : vb * (2 * (k - z') - k) / k ≤ vb * (2 * (k - z) - k) / k :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  have h3 : gk * z / k ≤ gk * z' / k :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ hz)
  have h4 : gb * (k - z') / k ≤ gb * (k - z) / k :=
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

/-- Befund (§ 43 Abs 2 zweiter Fall): Hängt die Forderung des Klägers von Ermessen, Sachverständigen oder
    Abrechnung ab und übt das Gericht das Ermessen aus, erhält der Kläger alle Kosten, auch wenn er mit
    weniger als der Hälfte durchdringt (solange er etwas erhält). -/
theorem ermessensforderung_auch_unter_haelfte (k z : Nat) (h0 : 0 < z) (h : z < k) :
    kostenfolge k z { gesamtKosten := true, ermessensforderung := true } = .beklagterErsetztAlles := by
  have h1 : ¬ k ≤ z := by omega
  have h2 : z ≠ 0 := by omega
  simp [kostenfolge, h1, h2]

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
/-- Zweiter Fall: Der Kläger fordert 10 000 Euro (von einem Gutachten abhängig), zugesprochen werden
    4 000 Euro; er erhält alle Kosten (ohne den zweiten Fall träfe es ihn). -/
example : kostenfolge 1000000 400000 { gesamtKosten := true, ermessensforderung := true } =
    .beklagterErsetztAlles := by decide
example : kostenfolge 1000000 400000 { gesamtKosten := true } = .klaegerErsetztAlles := by decide

/-- Der Kläger bekommt drei Viertel zugesprochen (75 % gegen 25 %, Überhang 50 %). Seine Anwaltskosten:
    1 500 Euro, die des Beklagten 1 200 Euro. Der Beklagte zahlt dem Kläger netto 750 Euro (50 % von
    1 500 Euro; die Saldierung der Quoten, 1 125 minus 300 = 825 Euro, wäre falsch). Mit einer
    Pauschalgebühr von 436 Euro des Klägers kommen drei Viertel davon (327 Euro) dazu. Bei 40 %
    Obsiegen zahlt der Kläger dem Beklagten 20 % von 1 200 Euro (240 Euro) und erhält nichts. -/
example : netto 150000 120000 0 0 480000 360000 = 75000 ∧
    netto 150000 120000 43600 0 480000 360000 = 107700 ∧
    netto 150000 120000 0 0 480000 192000 = -24000 := by decide

example : anerkenntnisKostenKlaeger false true = true := by decide
example : anerkenntnisKostenKlaeger false false = false := by decide
example : anerkenntnisKostenKlaeger true true = false := by decide

example : ersatzMehrereAnwaelte 300000 200000 false = 200000 := by decide
example : ersatzMehrereAnwaelte 300000 200000 true = 300000 := by decide
example : ersatzfaehig 100000 80000 = 80000 := by decide

end AustrianLawLean.ZPO.Kosten
