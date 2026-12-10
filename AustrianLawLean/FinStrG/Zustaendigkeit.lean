/-!
# Gericht oder Finanzstrafbehörde (§ 53 FinStrG, § 58 Abs 2 FinStrG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. FinStrG § 53 (`NOR40273562`), § 58
(`NOR40218773`). Eine künftige Fassung des § 53 ist im RIS nicht kundgemacht (`ris.py … --datum
2028-06-01` liefert dieselbe Dokumentnummer).

Zitate:
* **§ 53 Abs 1 FinStrG:** „Das Gericht ist zur Ahndung von Finanzvergehen zuständig, wenn das Finanzvergehen
  vorsätzlich begangen wurde und der maßgebliche Wertbetrag, nach dem sich die Strafdrohung richtet
  (strafbestimmender Wertbetrag) 150 000 Euro übersteigt oder wenn die Summe der maßgeblichen
  strafbestimmenden Wertbeträge aus mehreren zusammentreffenden vorsätzlich begangenen Finanzvergehen 150 000
  Euro übersteigt und alle diese Vergehen in die sachliche Zuständigkeit derselben Finanzstrafbehörde fielen.
  Zusammentreffen können nur Finanzvergehen, über die noch nicht rechtskräftig entschieden wurde.“
* **§ 53 Abs 1a FinStrG:** „Zur Ahndung des grenzüberschreitenden Umsatzsteuerbetrugs (§ 40) ist stets das
  Gericht zuständig.“
* **§ 53 Abs 2 FinStrG:** „Im Abs. 1 tritt an die Stelle des Wertbetrages von 150 000 Euro der Wertbetrag von
  75 000 Euro in den Fällen a) des Schmuggels und der Hinterziehung von Eingangs- oder Ausgangsabgaben (§ 35),
  b) der Abgabenhehlerei nach § 37 Abs. 1 mit Sachen oder mit Erzeugnissen aus Sachen, hinsichtlich derer ein
  Schmuggel, eine Verzollungsumgehung oder eine Verkürzung von Eingangs- oder Ausgangsabgaben begangen
  wurde.“
* **§ 53 Abs 3 FinStrG:** „Ist das Gericht nach den Abs. 1, 1a oder 2 zur Ahndung von Finanzvergehen
  zuständig, so ist es auch zur Ahndung von mit diesen zusammentreffenden anderen Finanzvergehen zuständig,
  wenn alle diese Vergehen in die sachliche Zuständigkeit derselben Finanzstrafbehörde fielen.“
* **§ 53 Abs 4a FinStrG:** „Die Zuständigkeit des Gerichts nach den Abs. 1, 1a, 2 oder 3 zur Ahndung von
  Finanzvergehen des Täters begründet auch dessen Zuständigkeit zur Ahndung der Verantwortlichkeit von
  Verbänden für diese Finanzvergehen.“
* **§ 53 Abs 5 FinStrG:** „Finanzordnungswidrigkeiten und die selbstverschuldete Berauschung (§ 52) hat das
  Gericht niemals zu ahnden.“
* **§ 53 Abs 6 FinStrG:** „Finanzvergehen, deren Ahndung nicht dem Gericht zukommt, sind von den
  Finanzstrafbehörden zu ahnden.“
* **§ 58 Abs 2 lit a und b FinStrG:** „Die Durchführung der mündlichen Verhandlung und die Fällung des
  Erkenntnisses obliegt, soweit nicht gerichtliche Zuständigkeit gemäß § 53 gegeben ist, einem Spruchsenat (§
  65) als Organ der Finanzstrafbehörde, a) wenn der strafbestimmende Wertbetrag bei den im § 53 Abs. 2
  bezeichneten Finanzvergehen 10 000 Euro, bei allen übrigen Finanzvergehen 33 000 Euro übersteigt, b) wenn
  der Beschuldigte oder ein Nebenbeteiligter die Fällung des Erkenntnisses durch einen Spruchsenat
  beantragt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "FinStrG §53" --gericht Justiz` (70 Treffer, die ersten zehn gelesen); für den
Vwgh keine eigene Abfrage zu § 53 (Zuständigkeit des Gerichts ist Sache des OGH), § 53 Abs 1 kommt in
VwGH Ro 2022/16/0020 (ECLI:AT:VWGH:2024:RO2022160020.J04) nur als Vergleich vor (Zusammenrechnung strafbestimmender
Wertbeträge).
* **OGH RS0086282:** „Der Verkürzungs-Vorsatz des Täters muss sich auf die Höhe des (außerhalb des Tatbestands
  gelegenen) strafbestimmenden Wertbetrages nicht erstrecken; genug daran, dass die tatbestandsmäßige
  Verkürzung als solche (dem Grunde nach) vorsätzlich bewirkt wurde.“ Darum ist der Wertbetrag hier eine
  objektive Eingabe (`Vergehen.wertCent`), ohne Vorsatzbezug.
* **OGH RS0086992:** „Bei der Abgrenzung der gerichtlichen von der finanzstrafbehördlichen ‚Zuständigkeit‘ zur
  Ahndung von Finanzvergehen in § 53 FinStrG geht es nicht um eine Frage der prozessualen Kompetenz, sondern um
  die gerichtliche Strafbarkeit der betreffenden Delikte überhaupt, also um eine Frage des materiellen
  Rechts.“

* **OGH 13 Os 2/18w vom 9. 5. 2018, RS0132042** (Entscheidungstext `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJT_20180509_OGH0002_0130OS00002_18W0000_000`):
  „Treffen (wie hier) Finanzvergehen nach § 35 Abs 1 bis 3 FinStrG mit solchen nach § 44 Abs 1 FinStrG zusammen,
  ist die originäre gerichtliche Zuständigkeit dann gegeben, wenn entweder die Summe der strafbestimmenden
  Wertbeträge die Zuständigkeitsgrenze des § 53 Abs 1 FinStrG oder der auf die Finanzvergehen nach § 35 Abs 1
  bis 3 FinStrG entfallende strafbestimmende Wertbetrag jene des § 53 Abs 2 FinStrG übersteigt“ (mit Verweis auf
  Lässig in WK² FinStrG § 53 Rz 14). Das Modell rechnet das als `summeUeberGrenze`.
* **OGH 13 Os 58/13y vom 19. 11. 2013, RS0129114** (Entscheidungstext `JJT_20131119_OGH0002_0130OS00058_13Y0000_000`,
  ECLI:AT:OGH0002:2013:0130OS00058.13Y.1119.000). Der Fall betraf
  acht Hinterziehungen nach § 33 (Umsatzsteuer und Einkommensteuer, je vier Veranlagungsjahre), „deren
  strafbestimmende Wertbeträge zwar insgesamt, nicht jedoch je für sich die [...] Grenze für die gerichtliche
  Zuständigkeit [...] übersteigen“ (damals 100 000 Euro). Der Rechtssatz: „Zusammenrechnung der Abgabenbeträge bei
  mehreren Finanzvergehen setzt nach § 53 Abs 1 FinStrG voraus, dass alle diese von einem Täter vorsätzlich
  begangenen Finanzvergehen in die örtliche und sachliche Zuständigkeit derselben Finanzstrafbehörde fielen, womit
  ausschließlich die gleiche gesetzliche sachliche und örtliche Zuständigkeit der Finanzstrafbehörde erster Instanz
  gemeint ist.“ Das stützt die Eingabe `dieselbe`. Die Zusammenrechnung von Umsatzsteuer und Einkommensteuer (verschiedene
  Abgabenarten, beide § 33) setzt der OGH dabei voraus, entscheidet sie aber nicht: Er weist die Nichtigkeitsbeschwerde
  der Staatsanwaltschaft zurück, weil Feststellungen zur Zuständigkeit derselben Finanzstrafbehörde fehlten
  (`gemischte_abgabenarten_summe` rechnet nach dem Wortlaut von § 53 Abs 1 und diesem Verständnis).
  Dazu OGH 13 Os 86/15v vom 23. 9. 2015 und 13 Os 80/18s (RS0130300): „Da die abgabenbehördliche Kompetenz
  grundsätzlich die finanzstrafbehördliche nach sich zieht (§ 58 Abs 1 FinStrG), hindert im Regelungsbereich des § 58
  Abs 1 lit f FinStrG ein Wohnsitzwechsel des Abgabepflichtigen nur dann die Zusammenrechung der strafbestimmenden
  Wertbeträge (§ 53 Abs 1 erster Satz FinStrG), wenn vor diesem Wechsel von der damals zuständig gewesenen
  Abgabenbehörde ein Finanzstrafverfahren eingeleitet worden ist“ (Schreibweise „Zusammenrechung“ wie im RIS).
* **Abgefragt (Issue #42, Stand 9. 12. 2026):** `ris.py judikatur "FinStrG §53"` Justiz (alle 70 Rechtssätze
  durchgesehen), Volltextsuche Justiz mit „Abgabenhehlerei“, „Zusammenrechnung“, „strafbestimmende Wertbeträge“,
  „Zoll“, „Umsatzsteuer“ (auch mit dem Feld Norm § 53 Abs 1 und Abs 2) und Vwgh mit „Zusammenrechnung strafbestimmende
  Wertbeträge“: keine Entscheidung, die eine Gruppe mit Abgabenhehlerei (§ 37 Abs 1 lit b) oder mit
  Abgabenhinterziehung nach § 33 zusammen mit Eingangsabgabenvergehen zusammenrechnet. Die älteren Rechtssätze
  zu § 53 Abs 1 lit b (etwa RS0086538, RS0086835) betreffen die frühere Fassung des Absatzes.

## Befunde

* **Grenze ist „übersteigt“ (`grenze_150000`):** 150 000 Euro sind noch Sache der Finanzstrafbehörde, 150 000,01
  Euro schon des Gerichts (bei Vorsatz). Bei Schmuggel und Hinterziehung von Eingangs- oder Ausgangsabgaben
  gilt dasselbe mit 75 000 Euro (`grenze_75000`).
* **Zusammenrechnung (`zusammenrechnung_beispiel`, `gruppe_monoton`):** Zwei vorsätzliche Hinterziehungen mit je
  100 000 Euro sind einzeln Sache der Finanzstrafbehörde, gemeinsam (Summe 200 000 Euro, dieselbe Finanzstrafbehörde)
  Sache des Gerichts; ein weiteres Finanzvergehen macht die Gruppe nie „milder“.
* **Zeitpunkt (`rechtskraeftig_zaehlt_nicht`, `rechtskraeftig_zieht_nicht_mit`):** Ein schon rechtskräftig
  entschiedenes Finanzvergehen zählt weder für die Summe noch zieht es nach Abs 3 andere Vergehen zum
  Gericht mit (§ 53 Abs 1 letzter Satz: nur noch nicht rechtskräftig entschiedene Finanzvergehen „zusammentreffen“).
* **Fahrlässigkeit allein nie Gericht (`fahrlaessig_allein_nie_gericht`);** außer es greift § 53 Abs 3 mit einem
  anderen, vorsätzlichen Vergehen (`abs3_zieht_fahrlaessiges_mit`).
* **Finanzordnungswidrigkeiten nie Gericht (`finanzordnungswidrigkeit_nie_gericht`),** auch nicht nach Abs 3.
* **Grenzüberschreitender Umsatzsteuerbetrug immer Gericht (`ustbetrug_immer_gericht`).**
* **Schwellen bei § 53 Abs 2 (`abs2_schwellen_niedriger`, `abs2_gericht_nie_milder`):** Beide Schwellen liegen
  niedriger (75 000 statt 150 000 Euro; 10 000 statt 33 000 Euro); was bei gewöhnlichen Vergehen schon zum Gericht
  gehört, gehört bei § 53 Abs 2 mit demselben Betrag erst recht dorthin.

**Annahmen und Lesart:** Die Summenregel (Abs 1 letzter Halbsatz) rechnet das Modell nach OGH 13 Os 2/18w
(RS0132042, siehe Rechtsprechung): Gericht, wenn die Summe aller Wertbeträge 150 000 Euro oder der Teil der Fälle
nach Abs 2 allein 75 000 Euro übersteigt. Das war früher anders gerechnet (je Art getrennt; die Summe der übrigen
Fälle gegen 150 000 Euro). Entschieden hat der OGH den Fall Schmuggel mit vorsätzlichem Eingriff in Monopolrechte
(§ 44 Abs 1); die Übertragung auf andere gemischte Gruppen (etwa Zollhinterziehung mit Hinterziehung von
Umsatzsteuer) folgt dem Wortlaut („Summe der maßgeblichen strafbestimmenden Wertbeträge“), ist aber nicht
ausdrücklich entschieden. Issue #42, teilweise: Für gleichartige Gruppen aus Umsatz- und Einkommensteuer (beide § 33) geht 13 Os 58/13y von der Zusammenrechnung aus (ohne sie ausdrücklich zu entscheiden);
für § 33 zusammen mit § 35 oder § 37 Abs 1 ist keine Entscheidung gefunden. Die Gruppe des Abs 2 (`Art.eingangsAusgangsabgaben`) umfasst nach dem Wortlaut beide
Fälle: lit a (Schmuggel und Hinterziehung von Eingangs- oder Ausgangsabgaben nach § 35) und lit b
(Abgabenhehlerei nach § 37 Abs 1 mit Sachen, hinsichtlich derer ein Schmuggel, eine Verzollungsumgehung oder
eine Verkürzung von Eingangs- oder Ausgangsabgaben begangen wurde). Das Modell behandelt beide gleich; ob die
Hehlerei im Bedingungsfall (Vortat nach lit b) vorliegt, ist Eingabe (`art`). Die Entscheidung 13 Os 2/18w
betrifft nur § 35, nicht § 37. „Dieselbe Finanzstrafbehörde“ ist ein Parameter der Gruppe.

## Nicht modelliert

* Beteiligte (Abs 4), Verband (Abs 4a: nur in `FinStrG/Verband.lean` als Folge), Zusammentreffen mit gerichtlich
  strafbaren Handlungen nach dem StGB (Abs 7), Sicherungsmaßnahmen bei offener Zuständigkeit (Abs 8),
  Wertbetrag im Einzelnen (siehe `FinStrG/Strafrahmen.lean`), die Finanzstrafbehörden und ihre sachliche
  Zuständigkeit (§ 58 Abs 1), der Spruchsenat im Verfahren (§ 65), Antragsfrist (§ 58 Abs 2 lit b).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FinStrG.Zustaendigkeit

/-- Art des Finanzvergehens für die Wertgrenzen: § 53 Abs 2 senkt die Grenze bei Schmuggel, Hinterziehung
    von Eingangs- oder Ausgangsabgaben und Abgabenhehlerei nach § 37 Abs 1. -/
inductive Art where
  /-- Alle übrigen Finanzvergehen (etwa Abgabenhinterziehung nach § 33). -/
  | sonstige
  /-- § 53 Abs 2: Schmuggel, Hinterziehung von Eingangs- oder Ausgangsabgaben, Abgabenhehlerei. -/
  | eingangsAusgangsabgaben
  deriving DecidableEq, Repr

/-- Wer ahndet? -/
inductive Organ where
  /-- § 53: das Gericht. -/
  | gericht
  /-- § 58 Abs 2 lit a: Spruchsenat wegen des Wertbetrags (Freiheitsstrafe möglich, § 15 Abs 3). -/
  | spruchsenatWertbetrag
  /-- § 58 Abs 2 lit b: Spruchsenat auf Antrag (ohne Freiheitsstrafe, § 15 Abs 3). -/
  | spruchsenatAufAntrag
  /-- Finanzstrafbehörde ohne Spruchsenat (§ 53 Abs 6). -/
  | finanzstrafbehoerde
  deriving DecidableEq, Repr

/-- Ein Finanzvergehen, dessen Zuständigkeit geprüft wird. Beträge in Cent. -/
structure Vergehen where
  /-- Strafbestimmender Wertbetrag in Cent (objektive Höhe; OGH RS0086282). -/
  wertCent : Nat
  /-- § 53 Abs 1: vorsätzlich begangen. -/
  vorsaetzlich : Bool
  /-- Art für die Wertgrenzen (§ 53 Abs 2). -/
  art : Art := .sonstige
  /-- § 53 Abs 5: Finanzordnungswidrigkeit (nie Gericht). -/
  finanzordnungswidrigkeit : Bool := false
  /-- § 53 Abs 1 letzter Satz: Über das Vergehen wurde noch nicht rechtskräftig entschieden. -/
  nochNichtRechtskraeftig : Bool := true
  /-- § 53 Abs 1a: grenzüberschreitender Umsatzsteuerbetrug (§ 40). -/
  ustBetrug : Bool := false
  deriving DecidableEq, Repr

/-- § 53 Abs 1 und 2: Wertgrenze für das Gericht in Cent (150 000 Euro, bei § 53 Abs 2 75 000 Euro). -/
def gerichtsGrenzeCent : Art → Nat
  | .sonstige => 15000000
  | .eingangsAusgangsabgaben => 7500000

/-- § 58 Abs 2 lit a: Wertgrenze für den Spruchsenat in Cent (33 000 Euro, bei § 53 Abs 2 10 000 Euro). -/
def spruchsenatGrenzeCent : Art → Nat
  | .sonstige => 3300000
  | .eingangsAusgangsabgaben => 1000000

/-- § 53 Abs 1: Das einzelne Finanzvergehen ist vorsätzlich und sein Wertbetrag übersteigt die Grenze.
    Finanzordnungswidrigkeiten sind ausgenommen (Abs 5). -/
def einzelnGericht (v : Vergehen) : Bool :=
  v.vorsaetzlich && !v.finanzordnungswidrigkeit && decide (gerichtsGrenzeCent v.art < v.wertCent)

/-- § 53 Abs 1 letzter Satz: Zählt das Vergehen für die Zusammenrechnung mit? Vorsätzlich, keine
    Finanzordnungswidrigkeit, noch nicht rechtskräftig entschieden. -/
def zaehlt (v : Vergehen) : Bool :=
  v.vorsaetzlich && !v.finanzordnungswidrigkeit && v.nochNichtRechtskraeftig

/-- Summe der Wertbeträge der mitzählenden Vergehen einer Art (Cent). -/
def summeArt (a : Art) : List Vergehen → Nat
  | [] => 0
  | v :: vs => (if zaehlt v && decide (v.art = a) then v.wertCent else 0) + summeArt a vs

/-- § 53 Abs 1 (Summe) mit Abs 2, nach OGH 13 Os 2/18w (RS0132042; Schmuggel mit Eingriff in Monopolrechte):
    Das Gericht ist zuständig, wenn die Summe aller mitzählenden Wertbeträge (beider Arten zusammen) 150 000
    Euro übersteigt oder der auf Eingangs- und Ausgangsabgaben entfallende Teil allein 75 000 Euro. Setzt
    voraus, dass alle in die Zuständigkeit derselben Finanzstrafbehörde fielen. -/
def summeUeberGrenze (vs : List Vergehen) : Bool :=
  decide (gerichtsGrenzeCent .sonstige < summeArt .sonstige vs + summeArt .eingangsAusgangsabgaben vs) ||
  decide (gerichtsGrenzeCent .eingangsAusgangsabgaben < summeArt .eingangsAusgangsabgaben vs)

/-- Gibt es in der Gruppe ein Vergehen, das für sich zur gerichtlichen Zuständigkeit führt (Abs 1, 1a, 2)?
    Nur Vergehen, über die noch nicht rechtskräftig entschieden wurde, „treffen zusammen“ (Abs 1
    letzter Satz) und können daher andere nach Abs 3 mitziehen. -/
def gruppeHatGerichtsfall (vs : List Vergehen) : Bool :=
  vs.any fun v =>
    !v.finanzordnungswidrigkeit && v.nochNichtRechtskraeftig && (einzelnGericht v || v.ustBetrug)

/-- Ist das Gericht für die Gruppe zuständig (Abs 1, 1a, 2 und die Summenregel; für die Mitglieder
    zusammen mit Abs 3)? `dieselbe`: Alle Vergehen fielen in die sachliche Zuständigkeit derselben
    Finanzstrafbehörde. -/
def gruppeGericht (dieselbe : Bool) (vs : List Vergehen) : Bool :=
  gruppeHatGerichtsfall vs || (dieselbe && summeUeberGrenze vs)

/-- § 53 und § 58 Abs 2: Wer ahndet das Vergehen `v` der Gruppe `vs`? Das Gericht, wenn `v` selbst die
    Grenze übersteigt (Abs 1, 1a, 2) oder, bei derselben Finanzstrafbehörde, die Gruppe (Abs 1 Summe,
    Abs 3); nie bei Finanzordnungswidrigkeiten (Abs 5). Sonst der Spruchsenat über 33 000 Euro bzw.
    10 000 Euro (§ 58 Abs 2 lit a) oder auf Antrag (lit b), sonst die Finanzstrafbehörde. -/
def organ (v : Vergehen) (vs : List Vergehen) (dieselbe spruchsenatAntrag : Bool) : Organ :=
  if !v.finanzordnungswidrigkeit && (einzelnGericht v || v.ustBetrug ||
      (dieselbe && gruppeGericht true vs)) then .gericht
  else if decide (spruchsenatGrenzeCent v.art < v.wertCent) then .spruchsenatWertbetrag
  else if spruchsenatAntrag then .spruchsenatAufAntrag
  else .finanzstrafbehoerde

/-- Befund (§ 53 Abs 1): 150 000 Euro (15 000 000 Cent) sind noch nicht Sache des Gerichts, 150 000,01 Euro
    schon; nicht bei Fahrlässigkeit. -/
theorem grenze_150000 :
    organ { wertCent := 15000000, vorsaetzlich := true } [{ wertCent := 15000000, vorsaetzlich := true }]
      true false = .spruchsenatWertbetrag ∧
    organ { wertCent := 15000001, vorsaetzlich := true } [{ wertCent := 15000001, vorsaetzlich := true }]
      true false = .gericht ∧
    organ { wertCent := 15000001, vorsaetzlich := false } [{ wertCent := 15000001, vorsaetzlich := false }]
      true false = .spruchsenatWertbetrag := by
  decide

/-- Befund (§ 53 Abs 2): Bei Hinterziehung von Eingangsabgaben genügen 75 000,01 Euro für das Gericht. -/
theorem grenze_75000 :
    let a : Vergehen := { wertCent := 7500000, vorsaetzlich := true, art := .eingangsAusgangsabgaben }
    let b : Vergehen := { a with wertCent := 7500001 }
    organ a [a] true false = .spruchsenatWertbetrag ∧ organ b [b] true false = .gericht := by
  decide

/-- Befund: Zwei vorsätzliche Hinterziehungen von je 100 000 Euro: einzeln Finanzstrafbehörde (Spruchsenat
    wegen des Wertbetrags über 33 000 Euro), zusammen bei derselben Finanzstrafbehörde Gericht; bei
    verschiedenen Finanzstrafbehörden bleibt es bei der Behörde. -/
theorem zusammenrechnung_beispiel :
    let a : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    organ a [a] true false = .spruchsenatWertbetrag ∧
    organ a [a, a] true false = .gericht ∧
    organ a [a, a] false false = .spruchsenatWertbetrag := by
  decide

/-- Befund (OGH 13 Os 2/18w, gemischte Gruppe): 70 000 Euro Zollhinterziehung (unter 75 000) und 100 000 Euro
    sonstige Hinterziehung (unter 150 000) sind einzeln Sache der Behörde, zusammen (170 000 Euro, dieselbe
    Finanzstrafbehörde) Sache des Gerichts; 50 000 Euro Zoll mit 70 000 Euro Umsatzsteuer (zusammen 120 000 Euro)
    bleiben bei der Behörde; 80 000 Euro Zoll sind schon für sich allein Gericht. -/
theorem gemischte_gruppe_gesamtsumme :
    let zoll : Vergehen := { wertCent := 7000000, vorsaetzlich := true, art := .eingangsAusgangsabgaben }
    let sonst : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    let zoll50 : Vergehen := { zoll with wertCent := 5000000 }
    let ust70 : Vergehen := { sonst with wertCent := 7000000 }
    let zoll80 : Vergehen := { zoll with wertCent := 8000000 }
    organ zoll [zoll, sonst] true false = .gericht ∧
    organ sonst [zoll, sonst] true false = .gericht ∧
    organ zoll50 [zoll50, ust70] true false = .spruchsenatWertbetrag ∧
    organ zoll80 [zoll80] true false = .gericht := by
  decide

/-- Befund (Wortlaut § 53 Abs 1; OGH 13 Os 58/13y, RS0129114, setzt es voraus, ohne es auszusprechen): Hinterziehungen von Umsatzsteuer und Einkommensteuer
    (beide § 33, hier Art `sonstige`) werden über die Abgabenarten hinweg zusammengerechnet: 60 000 und 100 000 Euro
    sind einzeln bei der Behörde, zusammen (160 000 Euro) beim Gericht; 60 000 und 80 000 Euro (140 000 Euro) bleiben
    beim Spruchsenat (über 33 000 Euro, nicht Gericht); bei nicht derselben Finanzstrafbehörde gibt es keine Zusammenrechnung. -/
theorem gemischte_abgabenarten_summe :
    let ust : Vergehen := { wertCent := 6000000, vorsaetzlich := true }
    let est : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    let est80 : Vergehen := { est with wertCent := 8000000 }
    organ ust [ust, est] true false = .gericht ∧
    organ ust [ust, est80] true false = .spruchsenatWertbetrag ∧
    organ ust [ust, est] false false = .spruchsenatWertbetrag := by
  decide

/-- Befund (§ 53 Abs 1 letzter Satz): Ein schon rechtskräftig entschiedenes Vergehen zählt nicht mit: das
    zweite Vergehen im Beispiel bleibt dann bei der Finanzstrafbehörde. -/
theorem rechtskraeftig_zaehlt_nicht :
    let a : Vergehen := { wertCent := 10000000, vorsaetzlich := true }
    let b : Vergehen := { a with nochNichtRechtskraeftig := false }
    organ a [a, b] true false = .spruchsenatWertbetrag := by
  decide

/-- Befund (§ 53 Abs 1 letzter Satz, Abs 3): Ein schon rechtskräftig entschiedenes großes Vergehen zieht
    ein zusammentreffendes kleines vorsätzliches nicht zum Gericht. -/
theorem rechtskraeftig_zieht_nicht_mit :
    let gross : Vergehen := { wertCent := 20000000, vorsaetzlich := true, nochNichtRechtskraeftig := false }
    let klein : Vergehen := { wertCent := 100000, vorsaetzlich := true }
    organ klein [gross, klein] true false = .finanzstrafbehoerde := by
  decide

/-- Hilfssatz: Die Summe je Art wächst nie, wenn man ein Vergehen hinzufügt. -/
theorem summeArt_mono (a : Art) (v : Vergehen) (vs : List Vergehen) :
    summeArt a vs ≤ summeArt a (v :: vs) := by
  simp only [summeArt]
  omega

/-- Befund: Fügt man einer Gruppe ein Finanzvergehen hinzu, wird das Gericht nie unzuständig. -/
theorem gruppe_monoton (d : Bool) (v : Vergehen) (vs : List Vergehen)
    (h : gruppeGericht d vs = true) : gruppeGericht d (v :: vs) = true := by
  have h1 := summeArt_mono .sonstige v vs
  have h2 := summeArt_mono .eingangsAusgangsabgaben v vs
  simp only [gruppeGericht, gruppeHatGerichtsfall, summeUeberGrenze, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq, List.any_cons] at h ⊢
  rcases h with h | h
  · left; right; exact h
  · right
    refine ⟨h.1, ?_⟩
    rcases h.2 with h | h
    · left; omega
    · right; omega

/-- Hilfssatz: Das Gericht ahndet nur, wenn keine Finanzordnungswidrigkeit vorliegt und einer der Gründe
    des § 53 greift. -/
theorem organ_gericht_bedingung {v : Vergehen} {vs : List Vergehen} {d a : Bool}
    (h : organ v vs d a = .gericht) :
    (!v.finanzordnungswidrigkeit && (einzelnGericht v || v.ustBetrug ||
      (d && gruppeGericht true vs))) = true := by
  unfold organ at h
  split at h
  · assumption
  · split at h <;> (try split at h) <;> simp at h

/-- Befund (§ 53 Abs 5): Eine Finanzordnungswidrigkeit ahndet nie das Gericht, auch nicht über Abs 3. -/
theorem finanzordnungswidrigkeit_nie_gericht (v : Vergehen) (vs : List Vergehen) (d a : Bool)
    (h : v.finanzordnungswidrigkeit = true) : organ v vs d a ≠ .gericht := by
  intro hg
  have := organ_gericht_bedingung hg
  simp [h] at this

/-- Befund (§ 53 Abs 1): Ein nicht vorsätzliches Vergehen allein ist nie Sache des Gerichts, außer es ist
    grenzüberschreitender Umsatzsteuerbetrug (Abs 1a, dort kein Vorsatzerfordernis im Wortlaut). -/
theorem fahrlaessig_allein_nie_gericht (v : Vergehen) (a : Bool) (h : v.vorsaetzlich = false)
    (hu : v.ustBetrug = false) : organ v [v] true a ≠ .gericht := by
  intro hg
  have := organ_gericht_bedingung hg
  simp [einzelnGericht, gruppeGericht, gruppeHatGerichtsfall, summeUeberGrenze, summeArt, zaehlt,
    h, hu] at this

/-- Befund (§ 53 Abs 3): Ein vorsätzliches Vergehen über der Grenze zieht ein zusammentreffendes
    fahrlässiges Vergehen derselben Finanzstrafbehörde mit; dieses ist allein bei der Behörde. -/
theorem abs3_zieht_fahrlaessiges_mit :
    let gross : Vergehen := { wertCent := 20000000, vorsaetzlich := true }
    let klein : Vergehen := { wertCent := 100000, vorsaetzlich := false }
    organ klein [gross, klein] true false = .gericht ∧
    organ klein [klein] true false = .finanzstrafbehoerde ∧
    organ klein [gross, klein] false false = .finanzstrafbehoerde := by
  decide

/-- Befund (§ 53 Abs 1a): Grenzüberschreitender Umsatzsteuerbetrug ist stets Sache des Gerichts, auch bei
    kleinstem Betrag. -/
theorem ustbetrug_immer_gericht (v : Vergehen) (vs : List Vergehen) (d a : Bool)
    (h : v.ustBetrug = true) (hf : v.finanzordnungswidrigkeit = false) : organ v vs d a = .gericht := by
  simp [organ, h, hf]

/-- Befund: Die Grenzen bei Eingangs- und Ausgangsabgaben liegen nie höher als sonst. -/
theorem abs2_schwellen_niedriger :
    gerichtsGrenzeCent .eingangsAusgangsabgaben ≤ gerichtsGrenzeCent .sonstige ∧
    spruchsenatGrenzeCent .eingangsAusgangsabgaben ≤ spruchsenatGrenzeCent .sonstige := by
  decide

/-- Befund: Was als gewöhnliches vorsätzliches Vergehen über der Gerichtsgrenze liegt, liegt mit demselben
    Betrag auch als Vergehen nach § 53 Abs 2 darüber (nie umgekehrt milder). -/
theorem abs2_gericht_nie_milder (w : Nat) (v : Bool) :
    einzelnGericht { wertCent := w, vorsaetzlich := v } = true →
    einzelnGericht { wertCent := w, vorsaetzlich := v, art := .eingangsAusgangsabgaben } = true := by
  intro h
  simp [einzelnGericht, gerichtsGrenzeCent] at h ⊢
  exact ⟨h.1, decide_eq_true (by have := of_decide_eq_true h.2; omega)⟩

/-- Nicht-Leerheit: jeder Ausgang von `organ` kommt vor (auch der Spruchsenat auf Antrag). -/
theorem beispiele_organ :
    let v : Vergehen := { wertCent := 1000000, vorsaetzlich := true }
    organ v [v] true false = .finanzstrafbehoerde ∧
    organ v [v] true true = .spruchsenatAufAntrag ∧
    organ { v with wertCent := 3300001 } [{ v with wertCent := 3300001 }] true false = .spruchsenatWertbetrag ∧
    organ { v with wertCent := 3300000 } [{ v with wertCent := 3300000 }] true false = .finanzstrafbehoerde ∧
    organ { v with wertCent := 20000000 } [{ v with wertCent := 20000000 }] true false = .gericht := by
  decide

end AustrianLawLean.FinStrG.Zustaendigkeit
