import AustrianLawLean.Grundlagen.Datum

/-!
# Eingabengebühr beim Verfassungsgerichtshof (§ 17a VfGG, § 64 Abs 3 ZPO)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, Verfassungsgerichtshofgesetz 1953 (Gesetzesnummer 10000245).
§ 17a (`NOR40270777`, gilt seit 25. Juli 2025, Kundmachung des Informationsfreiheits-Anpassungsgesetzes,
BGBl. I Nr. 50/2025); § 94 Abs 41 und 42 (`NOR40270779`); § 15 (`NOR40147804`); § 35 (`NOR40166292`).
Die früheren Fassungen wurden mit `--datum` abgefragt: bis 30. Juni 2025 `NOR40218006` (Gebühr 240 Euro),
vom 1. Juli bis 24. Juli 2025 `NOR40269428` (340 Euro, noch mit der Verordnungsermächtigung alter Art).
Zivilprozessordnung § 64 (`NOR40243638`). Eine künftige Fassung des § 17a ist nicht kundgemacht: `--datum
2027-06-01` liefert dasselbe Dokument `NOR40270777`.

Zitate:
* **§ 17a Z 1 VfGG:** „Für Anträge gemäß § 15 Abs. 1 einschließlich der Beilagen ist nach Maßgabe der folgenden
  Bestimmungen eine Eingabengebühr zu entrichten: 1. Die Gebühr beträgt 340 Euro. Der Bundeskanzler und der
  Bundesminister für Finanzen werden ermächtigt, zur Abgeltung der Inflation diesen Gebührensatz zu erhöhen.
  Der neue Gebührensatz ist aus dem Gebührensatz des ersten Satzes im Verhältnis der Veränderung der für Jänner
  2025 oder für Jänner des Jahres der letzten Erhöhung verlautbarten Indexzahl zu der für die Neufestsetzung
  maßgebenden Indexzahl zu berechnen. Maßgeblich ist der von der Bundesanstalt „Statistik Österreich“
  verlautbarte Verbraucherpreisindex 2020 oder ein an dessen Stelle tretender Index. Der sich daraus ergebende
  Gebührensatz ist auf ganze Euro kaufmännisch auf- oder abzurunden.“
* **§ 17a Z 2 VfGG:** „Gebietskörperschaften und Mitglieder des Nationalrates in den Angelegenheiten des Art.
  138b Abs. 1 Z 1 bis 6 B-VG sind von der Entrichtung der Gebühr befreit.“
* **§ 17a Z 3 VfGG:** „Die Gebührenschuld entsteht im Zeitpunkt der Überreichung der Eingabe; die Gebühr wird mit
  diesem Zeitpunkt fällig.“
* **§ 17a Z 7 VfGG:** „Im Übrigen sind auf die Gebühr die Bestimmungen des Gebührengesetzes 1957, BGBl. Nr.
  267/1957, über Eingaben mit Ausnahme der §§ 11 Z 1 und 14 anzuwenden.“ (Die Eingabengebühr nach § 14 Tarifpost 6
  GebG tritt also nicht daneben: `AustrianLawLean.GebG.Eingaben`.)
* **§ 15 Abs 1 VfGG:** „Die an den Verfassungsgerichtshof gemäß den Art. 126a, 127c Z 1, 137 bis 145, 148f und 148i
  B-VG gerichteten Anträge sind schriftlich zu stellen.“
* **§ 94 Abs 41 VfGG:** „§ 17a Z 1 tritt mit 1. Juli 2025 in Kraft und ist auf Eingaben anzuwenden, für die die
  Gebührenschuld nach dem 30. Juni 2025 entsteht.“
* **§ 94 Abs 42 Z 3 VfGG:** „§ 17a Z 1 mit Ablauf des Tages der Kundmachung des genannten Bundesgesetzes. § 17a Z 1
  erster Satz ist auf Eingaben anzuwenden, für die die Gebührenschuld nach Ablauf dieses Tages entsteht.“
* **§ 17a Z 1 VfGG bis 30. Juni 2025** (`NOR40218006`): „1. Die Gebühr beträgt 240 Euro.“
* **§ 35 Abs 1 VfGG:** „Soweit in diesem Gesetz nicht anderes bestimmt ist, ist auf das Verfahren vor dem
  Verfassungsgerichtshof die Zivilprozessordnung – ZPO, RGBl. Nr. 113/1895, sinngemäß anzuwenden.“
* **§ 64 Abs 1 Z 1 lit a ZPO:** „Die Verfahrenshilfe kann für einen bestimmten Rechtsstreit und ein nach Abschluß des
  Rechtsstreits eingeleitetes Vollstreckungsverfahren die folgenden Begünstigungen umfassen: 1. die einstweilige
  Befreiung von der Entrichtung a) der Gerichtsgebühren und anderen bundesgesetzlich geregelten staatlichen Gebühren;“
* **§ 64 Abs 3 ZPO:** „Soweit die Verfahrenshilfe bewilligt wird, treten die Befreiungen und Rechte nach Abs. 1 mit
  dem Tag ein, an dem sie beantragt worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VfGG §17a" --gericht Vfgh --text` (45 Treffer, die ersten zehn gesichtet):
* **VfGH G274/2016, 16. 9. 2016** (`ECLI:AT:VFGH:2016:G274.2016`), Rechtssatz: „Aus dem Zusammenhalt der
  Anordnungen in §64 Abs3 ZPO ergibt sich zweifelsfrei, dass eine wirksame Befreiung von der Entrichtung der in
  Abs1 Z1 lita des §64 ZPO angeführten "Gerichtsgebühren und anderer bundesgesetzlich geregelten staatlichen
  Gebühren" nicht mehr nachträglich, dh, nachdem die Gebührenschuld bereits entstanden ist, beantragt werden
  kann.“ Die Eingabengebühr sei „längstens bis zum Zeitpunkt der Überreichung des Antrages iSd §15 Abs1 VfGG“
  zu entrichten, „sodass eine Befreiung von der Entrichtung dieser Gebühren vor der Antragseinbringung, spätestens
  aber mit dieser, beantragt werden muss“. Gleich VfGH G662/2015 ua, 10. 10. 2016, VfGH E4253/2019 ua,
  24. 2. 2020 und VfGH E3414/2019, 25. 2. 2020 („nach der Rsp des VfGH nicht mehr nachträglich, also nach
  Entstehen der Gebührenschuld“); VfGH E1559/2021 und E3355/2021 weisen den nach der Beschwerdeerhebung und der
  Entrichtung gestellten Verfahrenshilfeantrag „mangels Rückwirkung“ ab. Das Modell folgt dem in `Verfahrenshilfe`
  und `gebuehr`.
* **VfGH B1037/11, 14. 3. 2013:** kein Zuspruch des Ersatzes der entrichteten Eingabengebühr, „da die
  beschwerdeführende Partei zur Vergebührung ihrer Beschwerde nicht verpflichtet war“ (§ 17a VfGG in Verbindung
  mit § 2 Z 3 GebG 1957). Das Modell kennt die Gebührenbefreiungen nach § 2 GebG nicht (Nicht modelliert).
* Zur Höhe seit 1. Juli 2025 liegt im RIS keine VfGH-Entscheidung vor, die den Betrag auslegt.

## Modellannahmen

* Die Gebührenschuld entsteht mit der Überreichung (Z 3). Das Modell nimmt als Zeitpunkt der Überreichung den
  Tag der Einbringung (`Datum`); die Sonderregeln für elektronische Einbringung (§ 14a VfGG, Einlangen im
  elektronischen Verfügungsbereich) sind nicht modelliert.
* Die Fassung vom 25. Juli 2025 (neue Valorisierungsklausel) und die vom 1. bis 24. Juli 2025 haben denselben
  Betrag (340 Euro). Das Modell unterscheidet nur die Beträge 240 und 340.

## Lesarten

* **Lesart 1 (Befreiung nach Z 2):** Die Wendung „in den Angelegenheiten des Art. 138b Abs. 1 Z 1 bis 6 B-VG“
  bezieht sich nach dem Modell nur auf die Mitglieder des Nationalrates; die Gebietskörperschaften sind
  unbedingt befreit. Grammatisch ließe sich die Wendung auch auf beide beziehen. Offen (`Partei`).
* **Lesart 2 (Ausgangssatz für spätere Erhöhungen):** Der Wortlaut rechnet „aus dem Gebührensatz des ersten
  Satzes“ (340 Euro) im Verhältnis der Indexzahl für „Jänner 2025 oder für Jänner des Jahres der letzten Erhöhung“
  zur neuen Indexzahl. Bei einer zweiten Erhöhung wäre der Ausgangssatz nach dem Sinn der Regel der zuletzt
  festgesetzte Satz; das Modell rechnet in `neuerSatz` mit dem Satz, der als Ausgangswert übergeben wird.
  Die Verordnung selbst steht nicht im RIS (Befund unten).

## Befunde

* **Keine Verordnung gefunden:** Im RIS (Bundesrecht konsolidiert, Titelsuche nach „Eingabengebühr“) ist keine
  Verordnung zur Erhöhung des Satzes nach § 17a Z 1 VfGG gefunden worden; die Gebühr beträgt in der Fassung
  vom 7. Dezember 2026 weiter 340 Euro. „Nicht gefunden“ ist nicht „gibt es nicht“: Das Bundesgesetzblatt
  außerhalb des konsolidierten RIS wurde nicht durchsucht.
* **Stichtag der Schuld entscheidet (`satz`):** Für Eingaben, deren Gebührenschuld bis einschließlich 30. Juni 2025
  entsteht, gilt 240 Euro, danach 340 Euro (Abs 41).
* **Verfahrenshilfe wirkt nicht zurück (`gebuehr`, `nachtraeglich_keine_befreiung`):** Die Befreiung tritt mit dem
  Tag der Antragstellung ein (§ 64 Abs 3 ZPO), die Schuld entsteht mit der Überreichung; wer die
  Verfahrenshilfe erst nach der Überreichung beantragt, zahlt die Gebühr.
* **Befreiung nur einstweilig:** Auch bei bewilligter Verfahrenshilfe bleibt der Betrag gegebenenfalls
  nachzuzahlen (§ 71 ZPO, Modul `AustrianLawLean.ZPO.Verfahrenshilfe`); der Ausgang `einstweilenBefreit` nennt
  deshalb den Betrag.

## Nicht modelliert

* Die Gebührenbefreiungen nach § 2 GebG 1957, die elektronische Einbringung und ihr Zeitpunkt (§ 14a VfGG), die
  Entrichtung und der Nachweis (Z 4 bis 6), die Rechtsfolgen der Nichtentrichtung (§ 34 GebG).
* Der Kostenersatz der Eingabengebühr im Fall des Obsiegens (§ 27 VfGG), die Nachzahlung nach § 71 ZPO.
* Die Verordnung nach Z 1 Satz 2 mit konkreten Indexzahlen: nur die Rechenregel `neuerSatz`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VfGG.Eingabengebuehr

open AustrianLawLean.Grundlagen

/-- Kaufmännisch gerundete Division `z / n` (§ 17a Z 1: „auf ganze Euro kaufmännisch auf- oder abzurunden“). -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-! ## Satz (Z 1, § 94 Abs 41) -/

/-- Der Gebührensatz in ganzen Euro nach dem Tag, an dem die Gebührenschuld entsteht: 240 Euro bis einschließlich
30. Juni 2025, 340 Euro danach (§ 94 Abs 41 VfGG). -/
def satz (schuld : Datum) : Nat :=
  if Datum.le schuld ⟨2025, 6, 30⟩ then 240 else 340

/-- Z 1 Satz 2 bis 5: der neue Satz in ganzen Euro aus dem Ausgangssatz `satz` und den Indexzahlen des
Verbraucherpreisindex 2020: `indexAlt` für Jänner 2025 oder den Jänner des Jahres der letzten Erhöhung,
`indexNeu` für die Neufestsetzung. Kaufmännisch auf ganze Euro gerundet. Lesart 2: Der Ausgangssatz wird übergeben. -/
def neuerSatz (satz indexAlt indexNeu : Nat) : Nat := rundeKaufm (satz * indexNeu) indexAlt

/-! ## Tatbestand und Befreiung (Z 2, Z 3, § 64 Abs 3 ZPO) -/

/-- Wer den Antrag stellt (Z 2). Lesart 1: Die Angelegenheit des Art 138b B-VG bezieht sich nur auf die Mitglieder
des Nationalrates. -/
inductive Partei where
  /-- Eine Privatperson oder eine andere Partei ohne Befreiung. -/
  | privat
  /-- Eine Gebietskörperschaft. -/
  | gebietskoerperschaft
  /-- Ein Mitglied des Nationalrates; `inAngelegenheitArt138b` ist wahr in den Angelegenheiten des Art. 138b Abs. 1
  Z 1 bis 6 B-VG. -/
  | nationalratsmitglied (inAngelegenheitArt138b : Bool)
  deriving DecidableEq, Repr

/-- Die Art der Eingabe: ein Antrag nach § 15 Abs 1 VfGG (die dort genannten Artikel des B-VG) oder eine andere
Eingabe, für die § 17a nicht gilt. -/
inductive Eingabe where
  /-- Ein Antrag gemäß § 15 Abs 1 VfGG. -/
  | antragNachParagraf15
  /-- Eine andere Eingabe. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Verfahrenshilfe, soweit sie die Gebühr betrifft (§ 35 VfGG, § 64 ZPO). -/
inductive Verfahrenshilfe where
  /-- Keine Verfahrenshilfe beantragt oder bewilligt. -/
  | keine
  /-- Verfahrenshilfe bewilligt; sie wurde am Tag `beantragtAm` beantragt, und die Bewilligung umfasst die einstweilige
  Befreiung von der Eingabengebühr (§ 64 Abs 2 ZPO) oder nicht. -/
  | bewilligt (beantragtAm : Datum) (umfasstEingabengebuehr : Bool)
  deriving DecidableEq, Repr

/-- Der Grund der Befreiung nach Z 2. -/
inductive Befreiungsgrund where
  /-- Gebietskörperschaft. -/
  | gebietskoerperschaft
  /-- Mitglied des Nationalrates in den Angelegenheiten des Art. 138b Abs. 1 Z 1 bis 6 B-VG. -/
  | nationalratsmitglied
  deriving DecidableEq, Repr

/-- Der Ausgang für eine Eingabe. -/
inductive Ausgang where
  /-- Keine Eingabe im Sinn des § 17a: keine Gebühr. -/
  | keineGebuehrenpflicht
  /-- Nach Z 2 von der Gebühr befreit. -/
  | befreit (grund : Befreiungsgrund)
  /-- Nach § 64 Abs 1 Z 1 lit a ZPO einstweilen befreit; der Betrag in Euro ist gegebenenfalls nachzuzahlen. -/
  | einstweilenBefreit (euro : Nat)
  /-- Gebühr in ganzen Euro. -/
  | gebuehr (euro : Nat)
  deriving DecidableEq, Repr

/-- Z 2: ob die Partei befreit ist, und warum. -/
def befreiung : Partei → Option Befreiungsgrund
  | .privat => none
  | .gebietskoerperschaft => some .gebietskoerperschaft
  | .nationalratsmitglied true => some .nationalratsmitglied
  | .nationalratsmitglied false => none

/-- § 64 Abs 3 ZPO und Rechtsprechung: Die Verfahrenshilfe befreit von der Gebühr, wenn die Bewilligung die Gebühr
umfasst und der Antrag spätestens am Tag der Überreichung (Entstehung der Schuld) gestellt wurde. -/
def verfahrenshilfeBefreit (schuld : Datum) : Verfahrenshilfe → Bool
  | .keine => false
  | .bewilligt beantragtAm umfasst => umfasst && Datum.le beantragtAm schuld

/-- Die Eingabengebühr für eine Eingabe, die am Tag `schuld` überreicht wird (dann entsteht die Gebührenschuld, Z 3).
Reihenfolge: keine Eingabe nach § 15 Abs 1, dann Befreiung nach Z 2, dann Verfahrenshilfe, sonst die Gebühr. -/
def gebuehr (eingabe : Eingabe) (partei : Partei) (hilfe : Verfahrenshilfe) (schuld : Datum) : Ausgang :=
  match eingabe with
  | .sonstige => .keineGebuehrenpflicht
  | .antragNachParagraf15 =>
    match befreiung partei with
    | some g => .befreit g
    | none =>
      if verfahrenshilfeBefreit schuld hilfe then .einstweilenBefreit (satz schuld)
      else .gebuehr (satz schuld)

/-! ## Beispiele (jeder Ausgang kommt vor) -/

/-- Beispiel (Beträge): Überreichung am 30. Juni 2025 kostet 240 Euro, am 1. Juli 2025 340 Euro, am 7. Dezember 2026
340 Euro. -/
theorem satz_beispiele :
    satz ⟨2025, 6, 30⟩ = 240 ∧ satz ⟨2025, 7, 1⟩ = 340 ∧ satz ⟨2026, 12, 7⟩ = 340 ∧ satz ⟨2013, 1, 1⟩ = 240 := by
  decide

/-- Beispiel (alle vier Ausgänge): ein Privater zahlt 340 Euro; eine Gebietskörperschaft ist befreit; ein Privater mit
vor der Überreichung beantragter und die Gebühr umfassender Verfahrenshilfe ist einstweilen befreit; eine sonstige
Eingabe ist nicht gebührenpflichtig. -/
theorem gebuehr_beispiele :
    gebuehr .antragNachParagraf15 .privat .keine ⟨2026, 3, 10⟩ = .gebuehr 340 ∧
    gebuehr .antragNachParagraf15 .gebietskoerperschaft .keine ⟨2026, 3, 10⟩ = .befreit .gebietskoerperschaft ∧
    gebuehr .antragNachParagraf15 (.nationalratsmitglied true) .keine ⟨2026, 3, 10⟩ = .befreit .nationalratsmitglied ∧
    gebuehr .antragNachParagraf15 .privat (.bewilligt ⟨2026, 3, 1⟩ true) ⟨2026, 3, 10⟩ = .einstweilenBefreit 340 ∧
    gebuehr .sonstige .privat .keine ⟨2026, 3, 10⟩ = .keineGebuehrenpflicht := by
  decide

/-- Beispiel (Grenzfälle): Antrag auf Verfahrenshilfe am Tag der Überreichung genügt („spätestens aber mit dieser“);
einen Tag später nicht; ohne Umfang auf die Gebühr nicht; ein Mitglied des Nationalrates außerhalb des Art 138b zahlt
(Lesart 1); vor dem 1. Juli 2025 betrug die Gebühr 240 Euro. -/
theorem gebuehr_grenzfaelle :
    gebuehr .antragNachParagraf15 .privat (.bewilligt ⟨2026, 3, 10⟩ true) ⟨2026, 3, 10⟩ = .einstweilenBefreit 340 ∧
    gebuehr .antragNachParagraf15 .privat (.bewilligt ⟨2026, 3, 11⟩ true) ⟨2026, 3, 10⟩ = .gebuehr 340 ∧
    gebuehr .antragNachParagraf15 .privat (.bewilligt ⟨2026, 3, 1⟩ false) ⟨2026, 3, 10⟩ = .gebuehr 340 ∧
    gebuehr .antragNachParagraf15 (.nationalratsmitglied false) .keine ⟨2026, 3, 10⟩ = .gebuehr 340 ∧
    gebuehr .antragNachParagraf15 .privat .keine ⟨2025, 6, 30⟩ = .gebuehr 240 := by
  decide

/-! ## Sätze -/

/-- Eine Gebietskörperschaft ist bei einem Antrag nach § 15 Abs 1 stets befreit, unabhängig von Verfahrenshilfe und
Zeitpunkt. -/
theorem gebietskoerperschaft_befreit (h : Verfahrenshilfe) (d : Datum) :
    gebuehr .antragNachParagraf15 .gebietskoerperschaft h d = .befreit .gebietskoerperschaft := by
  rfl

/-- Eine Verfahrenshilfe, die erst nach der Überreichung beantragt wird (die Schuld ist schon entstanden), befreit nicht
von der Gebühr; die Gebühr ist die des Tages der Schuld (VfGH G274/2016 mit § 64 Abs 3 ZPO). -/
theorem nachtraeglich_keine_befreiung (b d : Datum) (u : Bool) (h : Datum.lt d b = true) :
    gebuehr .antragNachParagraf15 .privat (.bewilligt b u) d = .gebuehr (satz d) := by
  have hle : Datum.le b d = false := Datum.le_eq_false_of_lt b d h
  simp [gebuehr, befreiung, verfahrenshilfeBefreit, hle]

/-- Ist die Verfahrenshilfe rechtzeitig beantragt und umfasst sie die Gebühr, so zahlt die Partei zunächst nichts,
der Betrag bleibt aber ausgewiesen (einstweilige Befreiung). -/
theorem rechtzeitige_verfahrenshilfe (b d : Datum) (h : Datum.le b d = true) :
    gebuehr .antragNachParagraf15 .privat (.bewilligt b true) d = .einstweilenBefreit (satz d) := by
  simp [gebuehr, befreiung, verfahrenshilfeBefreit, h]

/-- Eine Eingabe, die kein Antrag nach § 15 Abs 1 ist, löst keine Gebühr aus. -/
theorem sonstige_keine_gebuehr (p : Partei) (h : Verfahrenshilfe) (d : Datum) :
    gebuehr .sonstige p h d = .keineGebuehrenpflicht := by
  rfl

/-- Definitionssatz, ausgewiesen: Für Gebührenschuld bis einschließlich 30. Juni 2025 gilt 240 Euro, danach 340 Euro
(§ 94 Abs 41 VfGG). -/
theorem satz_stichtag (d : Datum) :
    satz d = if Datum.le d ⟨2025, 6, 30⟩ then 240 else 340 := by
  rfl

/-- Nicht-Leerheit des Hauptsatzes: Es gibt eine Eingabe, die 340 Euro kostet. -/
theorem gebuehr_nicht_leer :
    ∃ d, gebuehr .antragNachParagraf15 .privat .keine d = .gebuehr 340 :=
  ⟨⟨2026, 12, 7⟩, by decide⟩

/-- Gleiche Indexzahl, gleicher Satz: Ohne Preissteigerung bleibt es beim Ausgangssatz (Nenner positiv). -/
theorem neuerSatz_gleich (s i : Nat) (hi : 0 < i) : neuerSatz s i i = s := by
  unfold neuerSatz rundeKaufm
  have e2 : s * (2 * i) = 2 * (s * i) := Nat.mul_left_comm s 2 i
  have e3 : (s + 1) * (2 * i) = 2 * (s * i) + 2 * i := by rw [Nat.add_mul, Nat.one_mul, e2]
  apply Nat.div_eq_of_lt_le
  · rw [e2]; omega
  · rw [e3]; omega

/-- Steigt der Verbraucherpreisindex (`indexAlt ≤ indexNeu`, Nenner positiv), sinkt der Satz nicht: Die Erhöhung zur
Abgeltung der Inflation kann nie eine Senkung sein. -/
theorem neuerSatz_nicht_kleiner (s a n : Nat) (ha : 0 < a) (h : a ≤ n) : s ≤ neuerSatz s a n := by
  unfold neuerSatz rundeKaufm
  apply (Nat.le_div_iff_mul_le (by omega)).2
  have h1 : s * a ≤ s * n := Nat.mul_le_mul_left s h
  have h2 : s * (2 * a) = 2 * (s * a) := by rw [Nat.mul_left_comm]
  omega

/-- Beispiel: Steigt der Index von 100 auf 106, wird aus 340 Euro der Betrag 360 Euro (360,4 kaufmännisch auf ganze Euro
gerundet); bei 100 auf 101 bleibt es bei 343 Euro. Erfundene Indexzahlen: Eine Verordnung dazu ist nicht gefunden. -/
theorem neuerSatz_beispiele :
    neuerSatz 340 100 106 = 360 ∧ neuerSatz 340 100 101 = 343 ∧ neuerSatz 340 100 100 = 340 := by
  decide

end AustrianLawLean.VfGG.Eingabengebuehr
