import AustrianLawLean.VGG.Frist
import AustrianLawLean.VGG.Behelfe

/-!
# Garantie und Reparaturverpflichtung des Herstellers (§§ 9a, 9b, 9c KSchG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Konsumentenschutzgesetz (KSchG, Gesetzesnummer
`10002462`) § 9a (`NOR40237226`, seit 1. Jänner 2022, unverändert), § 9b (`NOR40279534`), § 9c (`NOR40279535`), beide neu
seit 1. Oktober 2026 (Warenreparaturrichtlinie-Umsetzungsgesetz, BGBl. I Nr. 60/2026). Das Inkrafttreten steht in § 41a
Abs 45 KSchG (`NOR40280301`): „§ 5d samt Überschrift, die §§ 9b bis 9d samt Überschriften, § 28a Abs. 1 und der Anhang I in
der Fassung des Warenreparaturrichtlinie-Umsetzungsgesetzes, BGBl. I Nr. 60/2026, treten mit 1. Oktober 2026 in Kraft.“
Eine Anwendungsregel nach dem Vertragsabschluss enthält Abs 45 nicht. Für die Zeit vor dem 1. Oktober 2026 gibt es zu §§ 9b
und 9c keine Fassung (die Paragraphen bestanden nicht). Eine kundgemachte Fassung ab 2027 gibt es nicht (Stichtag 1. Jänner
2028).

Zitate:
* **§ 9a Abs 1 KSchG:** „Verpflichtet sich ein Unternehmer gegenüber einem Verbraucher, eine Sache zu verbessern,
  auszutauschen, den Kaufpreis zu erstatten oder sonst Abhilfe zu schaffen, falls sie nicht die in der Garantieerklärung
  oder in der Werbung angegebenen Eigenschaften aufweist oder nicht die dort genannten Anforderungen erfüllt (Garantie),
  so ist er an die Zusagen in der Garantieerklärung und an den in der Werbung bekanntgemachten Inhalt der Garantie
  gebunden. Sind die Zusagen in der Garantieerklärung für den Verbraucher weniger vorteilhaft als die Angaben über die
  Garantie in der Werbung, so ist die Garantie zu den in der Werbung angegebenen Bedingungen verbindlich, sofern nicht die
  Werbung noch vor Vertragsabschluss mit der gleichen Wahrnehmbarkeit berichtigt wurde.“
* **§ 9a Abs 2 KSchG:** „Hat der Hersteller einer Sache dem Verbraucher eine Garantie über die Haltbarkeit der Sache für
  einen bestimmten Zeitraum gegeben, so hat der Verbraucher während dieses Zeitraums einen unmittelbaren Anspruch gegen den
  Hersteller auf Verbesserung oder Austausch der Sache.“
* **§ 9a Abs 3 KSchG:** „Die Garantieerklärung muss dem Verbraucher spätestens bei Übergabe der Sache auf einem dauerhaften
  Datenträger zur Verfügung gestellt werden. Sie muss klar und verständlich formuliert sein. Sie muss auf die gesetzliche
  Gewährleistungspflicht des Übergebers und darauf hinweisen, dass diese durch die Garantie nicht eingeschränkt wird.
  Zudem muss die Garantieerklärung den Namen und die Anschrift des Garanten, die Sache, auf die sich die Garantie bezieht,
  die Garantiebestimmungen sowie das zur Inanspruchnahme der Garantie einzuhaltende Vorgehen enthalten.“
* **§ 9a Abs 4 KSchG:** „Ein Verstoß des Garanten gegen Abs. 3 berührt die Verbindlichkeit der Garantie nicht. Der Garant
  haftet überdies dem Verbraucher für den durch den Verstoß verschuldeten Schaden.“
* **§ 9b Abs 1 KSchG:** „Der Hersteller einer Ware, für die in den in Anhang II der Richtlinie (EU) 2024/1799 aufgeführten
  Rechtsakten der Europäischen Union Anforderungen an die Reparierbarkeit festgelegt sind, hat mit einem Verbraucher auf
  dessen Verlangen einen Vertrag über die Reparatur dieser Ware in dem in diesen Rechtsakten festgelegten Umfang
  abzuschließen, es sei denn, eine Reparatur ist nicht möglich. Eine Verpflichtung zum Vertragsabschluss besteht nur,
  soweit und solange der Hersteller die Reparierbarkeit der Ware nach dem dafür geltenden Rechtsakt der Europäischen Union
  sicherstellen muss.“
* **§ 9b Abs 3 KSchG:** „Die Verpflichtung nach Abs. 1 setzt voraus, dass 1. die Ware von einem Verbraucher erworben wurde
  und 2. der Defekt der Ware außerhalb der Gewährleistungspflicht des Verkäufers eintritt oder offenbar wird.“
* **§ 9b Abs 4 KSchG:** „Eine Reparatur nach Abs. 1 hat 1. entweder unentgeltlich oder zu einem angemessenen Preis und 2.
  innerhalb eines angemessenen Zeitraums ab dem Zeitpunkt, ab dem der Hersteller die Ware physisch in Besitz hat, die Ware
  erhalten hat oder vom Verbraucher Zugang zu der Ware erhalten hat, zu erfolgen.“
* **§ 9b Abs 6 KSchG:** „Der Hersteller darf die Reparatur von Waren, die unter die in Anhang II der Richtlinie (EU)
  2024/1799 aufgeführten Rechtsakte der Europäischen Union fallen, nicht allein deshalb ablehnen, weil eine frühere Reparatur
  von anderen Reparaturbetrieben oder anderen Personen vorgenommen wurde.“
* **§ 9c Abs 1 KSchG (Satz 1):** „Hat der gemäß § 9b zur Reparatur verpflichtete Hersteller seinen Sitz außerhalb der
  Europäischen Union, so hat sein Bevollmächtigter in der Europäischen Union die Verpflichtung des Herstellers zu erfüllen.“
  **Abs 2 (Satz 1):** „Hat der Hersteller in der Europäischen Union auch keinen Bevollmächtigten, so hat der Importeur der
  betreffenden Ware die Verpflichtung des Herstellers zu erfüllen.“ **Abs 3 (Satz 1):** „Gibt es überdies keinen Importeur,
  so hat der Vertreiber der betreffenden Ware die Verpflichtung des Herstellers zu erfüllen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `python3 tools/ris.py judikatur "KSchG §9a" --gericht Justiz --text` (kein Treffer). Zu § 9b und § 9c liegt keine
Rechtsprechung vor (Bestimmungen seit 1. Oktober 2026).

## Befunde

* **Eine Garantie bindet auch dann, wenn die Garantiekarte unvollständig ist (`garantie_bleibt_verbindlich`):** Fehlt der
  Hinweis auf die gesetzliche Gewährleistung, bleibt die Garantie verbindlich; der Garant haftet aber für einen dadurch
  verschuldeten Schaden (`fehlende_angaben_haftung`).
* **Die bessere Werbung schlägt die schlechtere Garantiekarte (`werbung_schlaegt_schlechtere_karte`):** Verspricht die Werbung
  60 Monate und die Karte nur 24, gelten 60 Monate, außer die Werbung wurde vor Vertragsabschluss mit gleicher Wahrnehmbarkeit
  berichtigt. Modellannahme: verglichen wird nur die Dauer (siehe unten).
* **Reparaturpflicht des Herstellers nur außerhalb der Gewährleistung (`reparaturpflicht_nicht_innerhalb_gewaehrleistung`):**
  Wer sein Gerät innerhalb der Gewährleistungsfrist beim Händler hat reparieren lassen können, hat noch keinen Anspruch auf den
  Reparaturvertrag mit dem Hersteller; nach dem Ende der Frist (`ausserhalb_gewaehrleistung_nach_fristende`) kann der Anspruch bestehen, wenn für die Ware
  EU-Anforderungen an die Reparierbarkeit gelten und der Hersteller sie noch sicherstellen muss (`beispiele_reparaturpflicht`).
* **Wer haftet, wenn der Hersteller nicht in der EU sitzt?** Der Bevollmächtigte, sonst der Importeur, sonst der Vertreiber
  (`kette_bevollmaechtigter_vor_importeur`); ein Hersteller in der EU bleibt selbst verpflichtet.
* **„Außerhalb der Gewährleistungspflicht“ heißt: Frist abgelaufen oder kein bei Übergabe vorliegender Mangel (`ausserhalbGewaehrleistung`,
  `verschleiss_im_18_monat`):** § 9b Abs 3 Z 2 sagt „außerhalb der Gewährleistungspflicht des Verkäufers“, nicht „nach Ablauf der Frist“. Die Erläuterungen
  zur Regierungsvorlage 530 der Beilagen XXVIII. GP (WaRUG, zu § 9b Abs 3; Fassung der Regierungsvorlage, das Gesetz wurde danach geändert, BGBl. I Nr. 60/2026)
  stellen es klar: „Von der Reparaturverpflichtung des Herstellers nach § 9b Abs. 1 erfasst sind also sowohl jene Fälle, in denen die Gewährleistungsfrist bereits abgelaufen
  ist, als auch jene Fälle, in denen der Mangel bei Übergabe noch nicht vorgelegen ist, sondern beispielsweise vom Verbraucher selbst verursacht wurde. Soweit der Verkäufer
  gewährleistungspflichtig ist, besteht demnach keine Reparaturverpflichtung des Herstellers.“ Dazu: „Freilich werden sich der gewährleistungsrechtliche „Mangel“ und der für die
  Reparaturpflicht relevante „Defekt“ häufig überlappen.“ Der Wortlaut trägt das (Verschleiß und Eigenverursachung sind kein Übergabemangel, der Verkäufer ist dafür nicht
  gewährleistungspflichtig). Folge: Ein Defekt im 18. Monat nach Übergabe, der kein bei Übergabe vorliegender Mangel ist (Verschleiß, selbst verursacht), liegt außerhalb der Gewährleistung; die
  Reparaturpflicht des Herstellers besteht dann, die Gewährleistung des Verkäufers bleibt vorrangig, soweit ein Übergabemangel vorliegt. Ob ein Mangel bei Übergabe vorlag, ist Eingabe
  (Beweislast und Vermutung: § 11 VGG). Offen bleibt, ob eine Reparatur beim Händler, die die Frist nach § 10 Abs 2a VGG verlängert, darauf wirkt (nicht Gegenstand
  der Materialien); das Modell rechnet mit der Frist ohne Verlängerung, wie sie der Aufrufer angibt.
* **Ausgewiesen:** `garantie_bleibt_verbindlich` (`rfl`), `fehlende_angaben_haftung`,
  `reparaturpflicht_nicht_innerhalb_gewaehrleistung` und `kette_bevollmaechtigter_vor_importeur` entfalten nur `folge`,
  `reparaturpflicht` und `verpflichteter`; `werbung_schlaegt_schlechtere_karte` hat Gehalt (untere Schranken für die Dauer).

## Modellannahmen

* **Garantiedauer:** § 9a Abs 1 Satz 2 spricht von allen für den Verbraucher weniger vorteilhaften Zusagen; das Modell vergleicht
  nur die Dauer in Monaten (Lesart, nicht durch Rechtsprechung belegt).
* **Beginn der Garantiezeit:** Der Zeitraum der Herstellergarantie läuft im Modell ab der Übergabe (das Gesetz sagt nur „für
  einen bestimmten Zeitraum“).
* **Außerhalb der Gewährleistung (§ 9b Abs 3 Z 2):** Das Modell rechnet die Hilfsfunktion `ausserhalbGewaehrleistung` aus dem Ablauf der Gewährleistungsfrist und der Eingabe,
  ob der Mangel bei Übergabe vorlag; ein Defekt innerhalb der Frist, der kein Übergabemangel ist (Verschleiß, Bedienungsfehler), liegt außerhalb (Erläuterungen zur RV, siehe Befunde).
* **Anhang II der Richtlinie (EU) 2024/1799:** Welche Waren unter einen Rechtsakt mit Reparierbarkeitsanforderungen fallen, ist
  Eingabe; der Anhang selbst steht nicht im RIS-Text des Gesetzes.

## Nicht modelliert

* Der Inhalt der Garantiebestimmungen, der Umfang der Garantie, Garantien gegenüber Unternehmern.
* § 9b Abs 2, 4 und 5 und die Begriffsbestimmungen des § 9c stehen in `KSchG.Herstellerreparatur`; § 9d (Informationspflichten, Richtpreise).
* Die Haftung für Schäden nach § 9a Abs 4 in der Höhe (Verschulden und Schaden sind Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9a, 9b, 9c KSchG (Garantieerklärung, Bindung an die Werbung, Herstellergarantie, Reparaturpflicht des Herstellers und Kette der Verpflichteten ab 1. Oktober 2026) | `garantie_bleibt_verbindlich`, `fehlende_angaben_haftung`, `werbung_schlaegt_schlechtere_karte`, `reparaturpflicht_nicht_innerhalb_gewaehrleistung`, `ausserhalb_gewaehrleistung_nach_fristende`, `kette_bevollmaechtigter_vor_importeur`

namespace AustrianLawLean.VGG.Garantie

open Behelfe (Behelf)

/-- Inhalt und Zugang einer Garantieerklärung nach § 9a Abs 3 KSchG. -/
structure Garantieerklaerung where
  /-- Auf einem dauerhaften Datenträger zur Verfügung gestellt. -/
  aufDauerhaftemDatentraeger : Bool
  /-- Spätestens bei Übergabe der Sache zur Verfügung gestellt. -/
  spaetestensBeiUebergabe : Bool
  /-- Klar und verständlich formuliert. -/
  klarVerstaendlich : Bool
  /-- Hinweis auf die gesetzliche Gewährleistungspflicht des Übergebers. -/
  hinweisAufGewaehrleistung : Bool
  /-- Hinweis darauf, dass die Gewährleistung durch die Garantie nicht eingeschränkt wird. -/
  hinweisKeineEinschraenkung : Bool
  /-- Name und Anschrift des Garanten. -/
  nameUndAnschrift : Bool
  /-- Bezeichnung der Sache, auf die sich die Garantie bezieht. -/
  sacheBezeichnet : Bool
  /-- Die Garantiebestimmungen. -/
  garantiebestimmungen : Bool
  /-- Das zur Inanspruchnahme einzuhaltende Vorgehen. -/
  vorgehenZurInanspruchnahme : Bool
  deriving DecidableEq, Repr

/-- Verstoß gegen § 9a Abs 3 KSchG. -/
inductive Garantiefehler where
  | nichtAufDatentraeger
  | nichtRechtzeitig
  | nichtKlarVerstaendlich
  | hinweisGewaehrleistungFehlt
  | hinweisKeineEinschraenkungFehlt
  | nameAnschriftFehlt
  | sacheFehlt
  | bestimmungenFehlen
  | vorgehenFehlt
  deriving DecidableEq, Repr

/-- Die Verstöße einer Garantieerklärung gegen § 9a Abs 3 KSchG, in der Reihenfolge des Gesetzes. -/
def fehler (e : Garantieerklaerung) : List Garantiefehler :=
  (if e.aufDauerhaftemDatentraeger then [] else [.nichtAufDatentraeger]) ++
  (if e.spaetestensBeiUebergabe then [] else [.nichtRechtzeitig]) ++
  (if e.klarVerstaendlich then [] else [.nichtKlarVerstaendlich]) ++
  (if e.hinweisAufGewaehrleistung then [] else [.hinweisGewaehrleistungFehlt]) ++
  (if e.hinweisKeineEinschraenkung then [] else [.hinweisKeineEinschraenkungFehlt]) ++
  (if e.nameUndAnschrift then [] else [.nameAnschriftFehlt]) ++
  (if e.sacheBezeichnet then [] else [.sacheFehlt]) ++
  (if e.garantiebestimmungen then [] else [.bestimmungenFehlen]) ++
  (if e.vorgehenZurInanspruchnahme then [] else [.vorgehenFehlt])

/-- Rechtsfolge eines Verstoßes (§ 9a Abs 4 KSchG). -/
structure Folge where
  /-- Die Garantie bleibt verbindlich (Abs 4 Satz 1). -/
  verbindlich : Bool
  /-- Der Garant haftet für den durch den Verstoß verschuldeten Schaden (Abs 4 Satz 2); die Haftung setzt Verschulden und
      Schaden voraus: hier nur, dass ein Verstoß vorliegt. -/
  haftungWegenVerstoss : Bool
  deriving DecidableEq, Repr

/-- Rechtsfolge der Garantieerklärung: stets verbindlich, Haftung bei jedem Verstoß gegen Abs 3. -/
def folge (e : Garantieerklaerung) : Folge :=
  { verbindlich := true, haftungWegenVerstoss := !(fehler e).isEmpty }

/-- § 9a Abs 1 Satz 2: Dauer der Garantie in Monaten, an die der Garant gebunden ist: die der Werbung, wenn die Zusagen in
    der Erklärung weniger vorteilhaft sind und die Werbung nicht vor Vertragsabschluss mit gleicher Wahrnehmbarkeit berichtigt
    wurde; sonst die der Erklärung. -/
def garantieMonate (erklaerungMonate werbungMonate : Nat) (werbungBerichtigt : Bool) : Nat :=
  if erklaerungMonate < werbungMonate && !werbungBerichtigt then werbungMonate else erklaerungMonate

/-- § 9a Abs 2: Die Behelfe des Verbrauchers gegen den Hersteller bei einer Haltbarkeitsgarantie: Verbesserung oder
    Austausch während des Garantiezeitraums. `verlangt` ist der Tag, an dem der Verbraucher den Anspruch erhebt; der
    Zeitraum läuft ab der `uebergabe` `garantieMonate` Kalendermonate (Lesart: Beginn mit der Übergabe, kein Verschieben
    eines freien letzten Tages, weil es ein Zeitraum ist und keine Handlungsfrist). -/
def herstellerAnspruch (haltbarkeitsgarantieDesHerstellers : Bool) (uebergabe verlangt : Grundlagen.Datum)
    (garantieMonate : Nat) : List Behelf :=
  if haltbarkeitsgarantieDesHerstellers && Frist.innerhalbFrist uebergabe garantieMonate verlangt then [.verbesserung, .austausch] else []

/-- Gründe, aus denen der Hersteller keinen Reparaturvertrag schuldet (§ 9b Abs 1 und 3 KSchG). -/
inductive Ablehnungsgrund where
  /-- Der Verbraucher verlangt keine Reparatur. -/
  | keinVerlangen
  /-- Für die Ware gibt es keinen Rechtsakt mit Anforderungen an die Reparierbarkeit (Anhang II der Richtlinie). -/
  | keinRechtsakt
  /-- Der Hersteller muss die Reparierbarkeit nicht mehr sicherstellen (Abs 1 Satz 2). -/
  | reparierbarkeitNichtMehrSicherzustellen
  /-- Die Reparatur ist nicht möglich (Abs 1 Satz 1). -/
  | reparaturUnmoeglich
  /-- Die Ware wurde nicht von einem Verbraucher erworben (Abs 3 Z 1). -/
  | nichtVonVerbraucherErworben
  /-- Der Defekt tritt innerhalb der Gewährleistungspflicht des Verkäufers ein oder wird dort offenbar (Abs 3 Z 2). -/
  | innerhalbGewaehrleistung
  deriving DecidableEq, Repr

/-- Sachverhalt für die Reparaturverpflichtung des Herstellers (§ 9b KSchG). -/
structure Reparaturlage where
  /-- Der Verbraucher verlangt die Reparatur. -/
  verbraucherVerlangt : Bool
  /-- Es gibt einen Rechtsakt der Union mit Reparierbarkeitsanforderungen für die Ware (Anhang II). -/
  rechtsaktMitReparierbarkeit : Bool
  /-- Der Hersteller muss die Reparierbarkeit nach dem Rechtsakt noch sicherstellen. -/
  reparierbarkeitNochSicherzustellen : Bool
  /-- Die Reparatur ist möglich. -/
  reparaturMoeglich : Bool
  /-- Die Ware wurde von einem Verbraucher erworben. -/
  vonVerbraucherErworben : Bool
  /-- Der Defekt tritt außerhalb der Gewährleistungspflicht des Verkäufers ein oder wird dort offenbar. -/
  defektAusserhalbGewaehrleistung : Bool
  deriving DecidableEq, Repr

/-- Ergebnis: Pflicht zum Abschluss eines Reparaturvertrags oder ein Ablehnungsgrund (§ 9b Abs 1 und 3). -/
inductive Reparaturpflicht where
  /-- Der Hersteller muss auf Verlangen einen Reparaturvertrag abschließen. -/
  | vertragsschlussPflicht
  /-- Keine Pflicht aus dem genannten Grund (der erste zutreffende in der Reihenfolge des Gesetzes). -/
  | keinePflicht (grund : Ablehnungsgrund)
  deriving DecidableEq, Repr

/-- Reparaturpflicht des Herstellers nach § 9b Abs 1 und 3 KSchG. -/
def reparaturpflicht (l : Reparaturlage) : Reparaturpflicht :=
  if !l.verbraucherVerlangt then .keinePflicht .keinVerlangen
  else if !l.rechtsaktMitReparierbarkeit then .keinePflicht .keinRechtsakt
  else if !l.reparierbarkeitNochSicherzustellen then .keinePflicht .reparierbarkeitNichtMehrSicherzustellen
  else if !l.reparaturMoeglich then .keinePflicht .reparaturUnmoeglich
  else if !l.vonVerbraucherErworben then .keinePflicht .nichtVonVerbraucherErworben
  else if !l.defektAusserhalbGewaehrleistung then .keinePflicht .innerhalbGewaehrleistung
  else .vertragsschlussPflicht

/-- Hilfe für § 9b Abs 3 Z 2: Der Defekt liegt außerhalb der Gewährleistungspflicht des Verkäufers, wenn er nach dem Ende der Gewährleistungsfrist hervorkommt (Fristenrechnung wie bei
    `VGG.Frist.innerhalbFrist`) **oder** wenn kein Mangel vorliegt, der bei Übergabe vorlag (`mangelBeiUebergabe = false`: Verschleiß, vom Verbraucher verursacht). Die Erläuterungen zur Regierungsvorlage 530 der
    Beilagen XXVIII. GP nennen beide Fälle: „sowohl jene Fälle, in denen die Gewährleistungsfrist bereits abgelaufen ist, als auch jene Fälle, in denen der Mangel bei Übergabe noch nicht
    vorgelegen ist, sondern beispielsweise vom Verbraucher selbst verursacht wurde“. -/
def ausserhalbGewaehrleistung (uebergabe : Grundlagen.Datum) (monate : Nat) (hervorgekommen : Grundlagen.Datum)
    (mangelBeiUebergabe : Bool) : Bool :=
  !Frist.innerhalbFrist uebergabe monate hervorgekommen || !mangelBeiUebergabe

/-- § 9b Abs 6: Der Hersteller darf die Reparatur nicht allein deshalb ablehnen, weil eine frühere Reparatur von anderen
    vorgenommen wurde; zulässig ist die Ablehnung nur aus einem anderen Grund. -/
def ablehnungZulaessig (nurWegenFruehererFremdreparatur : Bool) : Bool := !nurWegenFruehererFremdreparatur

/-- Wer die Reparaturpflicht des Herstellers erfüllt (§ 9c KSchG). -/
inductive Verpflichteter where
  | hersteller
  | bevollmaechtigter
  | importeur
  | vertreiber
  /-- Niemand in der Kette ist als Verpflichteter vorhanden (das Gesetz regelt das nicht). -/
  | niemand
  deriving DecidableEq, Repr

/-- § 9c Abs 1 bis 3: Hersteller mit Sitz in der EU: er selbst. Sonst der Bevollmächtigte in der EU, sonst der Importeur,
    sonst der Vertreiber. -/
def verpflichteter (herstellerSitzInEU bevollmaechtigterVorhanden importeurVorhanden vertreiberVorhanden : Bool) :
    Verpflichteter :=
  if herstellerSitzInEU then .hersteller
  else if bevollmaechtigterVorhanden then .bevollmaechtigter
  else if importeurVorhanden then .importeur
  else if vertreiberVorhanden then .vertreiber
  else .niemand

/-! ## Sätze -/

/-- Befund (§ 9a Abs 4 Satz 1): Welche Mängel die Garantieerklärung auch hat, die Garantie bleibt verbindlich. -/
theorem garantie_bleibt_verbindlich (e : Garantieerklaerung) : (folge e).verbindlich = true := rfl

/-- Befund (§ 9a Abs 4 Satz 2): Eine Haftung wegen des Verstoßes kommt dem Grunde nach genau dann in Frage, wenn die
    Garantieerklärung gegen Abs 3 verstößt. -/
theorem fehlende_angaben_haftung (e : Garantieerklaerung) :
    (folge e).haftungWegenVerstoss = true ↔ fehler e ≠ [] := by
  simp [folge]

/-- Befund (§ 9a Abs 1): Die Bindung ist nie kürzer als die Erklärung und ohne Berichtigung nie kürzer als die Werbung. -/
theorem werbung_schlaegt_schlechtere_karte (e w : Nat) (b : Bool) :
    e ≤ garantieMonate e w b ∧ (b = false → w ≤ garantieMonate e w b) := by
  unfold garantieMonate
  cases b
  · by_cases h : e < w <;> simp [h] <;> try omega
  · simp

/-- Befund (§ 9b Abs 3 Z 2): Liegt der Defekt innerhalb der Gewährleistungspflicht, besteht keine Reparaturpflicht des
    Herstellers. -/
theorem reparaturpflicht_nicht_innerhalb_gewaehrleistung (l : Reparaturlage)
    (h : l.defektAusserhalbGewaehrleistung = false) :
    reparaturpflicht l ≠ .vertragsschlussPflicht := by
  unfold reparaturpflicht
  cases l.verbraucherVerlangt <;> cases l.rechtsaktMitReparierbarkeit <;> cases l.reparierbarkeitNochSicherzustellen <;>
    cases l.reparaturMoeglich <;> cases l.vonVerbraucherErworben <;> simp [h]

/-- Befund (§ 9b Abs 3 Z 2 mit der Gewährleistungsfrist): Nach dem Ende der Frist (Übergabe 20. November 2026, 24 Monate:
    bis 20. November 2028) liegt ein am 21. November 2028 hervorgekommener Defekt außerhalb der Gewährleistung, einer am
    20. November 2028 nicht. -/
theorem ausserhalb_gewaehrleistung_nach_fristende :
    ausserhalbGewaehrleistung ⟨2026, 11, 20⟩ 24 ⟨2028, 11, 21⟩ true = true ∧
    ausserhalbGewaehrleistung ⟨2026, 11, 20⟩ 24 ⟨2028, 11, 20⟩ true = false := by
  decide

/-- Befund (§ 9b Abs 3 Z 2 mit den Erläuterungen zur RV): Ein Defekt im 18. Monat nach Übergabe (Übergabe 20. November 2026, Frist 24 Monate: bis 20. November 2028; Hervorkommen am
    20. Mai 2028), der kein bei Übergabe vorliegender Mangel ist (Verschleiß, selbst verursacht), liegt außerhalb der Gewährleistung: Die Reparaturpflicht des Herstellers besteht (bei den
    übrigen Voraussetzungen). Liegt ein Übergabemangel vor, bleibt die Gewährleistung des Verkäufers und es besteht keine Reparaturpflicht des Herstellers. -/
theorem verschleiss_im_18_monat :
    ausserhalbGewaehrleistung ⟨2026, 11, 20⟩ 24 ⟨2028, 5, 20⟩ false = true ∧
    ausserhalbGewaehrleistung ⟨2026, 11, 20⟩ 24 ⟨2028, 5, 20⟩ true = false ∧
    reparaturpflicht
      { verbraucherVerlangt := true, rechtsaktMitReparierbarkeit := true, reparierbarkeitNochSicherzustellen := true,
        reparaturMoeglich := true, vonVerbraucherErworben := true,
        defektAusserhalbGewaehrleistung := ausserhalbGewaehrleistung ⟨2026, 11, 20⟩ 24 ⟨2028, 5, 20⟩ false } =
      .vertragsschlussPflicht ∧
    reparaturpflicht
      { verbraucherVerlangt := true, rechtsaktMitReparierbarkeit := true, reparierbarkeitNochSicherzustellen := true,
        reparaturMoeglich := true, vonVerbraucherErworben := true,
        defektAusserhalbGewaehrleistung := ausserhalbGewaehrleistung ⟨2026, 11, 20⟩ 24 ⟨2028, 5, 20⟩ true } =
      .keinePflicht .innerhalbGewaehrleistung := by
  decide

/-- Befund (§ 9c): Die Kette hat eine feste Reihenfolge; hat der Hersteller keinen Sitz in der EU, aber einen
    Bevollmächtigten, trifft die Pflicht ihn, nie den Importeur. -/
theorem kette_bevollmaechtigter_vor_importeur (i v : Bool) :
    verpflichteter false true i v = .bevollmaechtigter := by
  simp [verpflichteter]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine vollständige Garantieerklärung. -/
def vollstaendig : Garantieerklaerung :=
  { aufDauerhaftemDatentraeger := true, spaetestensBeiUebergabe := true, klarVerstaendlich := true,
    hinweisAufGewaehrleistung := true, hinweisKeineEinschraenkung := true, nameUndAnschrift := true,
    sacheBezeichnet := true, garantiebestimmungen := true, vorgehenZurInanspruchnahme := true }

/-- Garantieerklärung: vollständig, ohne Gewährleistungshinweise (zwei Fehler, trotzdem verbindlich). -/
theorem beispiele_garantieerklaerung :
    fehler vollstaendig = [] ∧ folge vollstaendig = { verbindlich := true, haftungWegenVerstoss := false } ∧
    fehler { vollstaendig with hinweisAufGewaehrleistung := false, hinweisKeineEinschraenkung := false } =
      [.hinweisGewaehrleistungFehlt, .hinweisKeineEinschraenkungFehlt] ∧
    folge { vollstaendig with hinweisAufGewaehrleistung := false } =
      { verbindlich := true, haftungWegenVerstoss := true } := by
  decide

/-- Garantiedauer und Herstelleranspruch: Karte 24 Monate, Werbung 60: 60; berichtigt: 24; Karte besser: 36. -/
theorem beispiele_garantiedauer :
    garantieMonate 24 60 false = 60 ∧ garantieMonate 24 60 true = 24 ∧ garantieMonate 36 24 false = 36 ∧
    herstellerAnspruch true ⟨2027, 3, 10⟩ ⟨2032, 3, 10⟩ 60 = [.verbesserung, .austausch] ∧ herstellerAnspruch true ⟨2027, 3, 10⟩ ⟨2032, 3, 11⟩ 60 = [] ∧
    herstellerAnspruch false ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ 60 = [] := by
  decide

/-- Eine Lage, in der der Hersteller zum Reparaturvertrag verpflichtet ist. -/
def pflichtLage : Reparaturlage :=
  { verbraucherVerlangt := true, rechtsaktMitReparierbarkeit := true, reparierbarkeitNochSicherzustellen := true,
    reparaturMoeglich := true, vonVerbraucherErworben := true, defektAusserhalbGewaehrleistung := true }

/-- Reparaturpflicht: Pflicht und jeder Ablehnungsgrund; Ablehnung wegen Fremdreparatur nie zulässig. -/
theorem beispiele_reparaturpflicht :
    reparaturpflicht pflichtLage = .vertragsschlussPflicht ∧
    reparaturpflicht { pflichtLage with verbraucherVerlangt := false } = .keinePflicht .keinVerlangen ∧
    reparaturpflicht { pflichtLage with rechtsaktMitReparierbarkeit := false } = .keinePflicht .keinRechtsakt ∧
    reparaturpflicht { pflichtLage with reparierbarkeitNochSicherzustellen := false } =
      .keinePflicht .reparierbarkeitNichtMehrSicherzustellen ∧
    reparaturpflicht { pflichtLage with reparaturMoeglich := false } = .keinePflicht .reparaturUnmoeglich ∧
    reparaturpflicht { pflichtLage with vonVerbraucherErworben := false } = .keinePflicht .nichtVonVerbraucherErworben ∧
    reparaturpflicht { pflichtLage with defektAusserhalbGewaehrleistung := false } = .keinePflicht .innerhalbGewaehrleistung ∧
    ablehnungZulaessig true = false ∧ ablehnungZulaessig false = true := by
  decide

/-- Kette der Verpflichteten: jeder Konstruktor kommt vor. -/
theorem beispiele_verpflichteter :
    verpflichteter true false false false = .hersteller ∧ verpflichteter false true true true = .bevollmaechtigter ∧
    verpflichteter false false true true = .importeur ∧ verpflichteter false false false true = .vertreiber ∧
    verpflichteter false false false false = .niemand := by
  decide

end AustrianLawLean.VGG.Garantie
