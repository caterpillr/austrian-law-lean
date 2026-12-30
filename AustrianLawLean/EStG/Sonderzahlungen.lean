import AustrianLawLean.EStG.Tarif

/-!
# Sonderzahlungen, Jahressechstel und Abfertigungen (§ 67 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026. EStG 1988 (Gesetzesnummer `10004570`): § 67 (`NOR40280879`); für 2027
Inflationsanpassungsverordnung 2027, BGBl. II Nr. 260/2026, § 3 (`NOR40280617`).

Ab 1. Jänner 2028 gilt § 67 in der Fassung `NOR40283076` (BGBl. I Nr. 88/2026, § 124b Z 502): Abs 8
lit e erfasst dann auch „Zahlungen für Pensionsabfindungen aus Pensionskassen auf Grundlage von § 7 Abs. 2a
Pensionskassenvorsorgegesetz“ (Hälfte des Steuersatzes); Abs 8 ist nicht modelliert, der übrige Wortlaut ist gleich.

Zitate:
* **§ 67 Abs 1 EStG:** „Erhält der Arbeitnehmer neben dem laufenden Arbeitslohn von demselben
  Arbeitgeber sonstige, insbesondere einmalige Bezüge (zum Beispiel 13. und 14. Monatsbezug,
  Belohnungen), beträgt die Lohnsteuer für sonstige Bezüge innerhalb des Jahressechstels gemäß Abs. 2
  nach Abzug der in Abs. 12 genannten Beträge 1. für die ersten 620 Euro 0%, 2. für die nächsten
  24 380 Euro 6%, 3. für die nächsten 25 000 Euro 27%, 4. für die nächsten 33 333 Euro 35,75%. Die
  Besteuerung der sonstigen Bezüge mit diesen festen Steuersätzen unterbleibt, wenn das Jahressechstel
  gemäß Abs. 2 höchstens 2 615 Euro (Anm. 1) beträgt.“ Die Anmerkung nennt für 2027: 2 675 Euro.
* **§ 67 Abs 2 EStG:** „Das Jahressechstel beträgt ein Sechstel der bereits zugeflossenen, auf das
  Kalenderjahr umgerechneten laufenden Bezüge. Soweit die sonstigen Bezüge gemäß Abs. 1 mehr als das
  Jahressechstel oder nach Abzug der in Abs. 12 genannten Beträge mehr als 83 333 Euro betragen, sind
  diese übersteigenden Bezüge im Auszahlungsmonat nach Abs. 10 zu besteuern.“
* **§ 67 Abs 3 EStG:** „Ist die Lohnsteuer bei Anwendung des Steuersatzes von 6% niedriger, so erfolgt
  die Besteuerung der Abfertigungen mit 6%.“ und „Die Lohnsteuer von Abfertigungen sowie von
  Kapitalbeträgen (§§ 55 und 67 BMSVG) aus BV-Kassen beträgt 6%.“
* **§ 67 Abs 6 EStG** (Auszug): „Sonstige Bezüge, die bei oder nach Beendigung des Dienstverhältnisses
  anfallen (wie zum Beispiel freiwillige Abfertigungen und Abfindungen […]), sind nach Maßgabe
  folgender Bestimmungen mit dem Steuersatz von 6% zu versteuern: 1. Der Steuersatz von 6% ist auf ein
  Viertel der laufenden Bezüge der letzten zwölf Monate, höchstens aber auf den Betrag anzuwenden, der
  dem Neunfachen der monatlichen Höchstbeitragsgrundlage gemäß § 108 ASVG entspricht. 2. Über das
  Ausmaß der Z 1 hinaus ist bei freiwilligen Abfertigungen der Steuersatz von 6% auf einen Betrag
  anzuwenden, der von der nachgewiesenen Dienstzeit abhängt.“ Die Tabelle der Z 2 lautet: 3 Jahre
  2/12, 5 Jahre 3/12, 10 Jahre 4/12, 15 Jahre 6/12, 20 Jahre 9/12, 25 Jahre 12/12 der laufenden Bezüge
  der letzten 12 Monate. „Ergibt sich jedoch bei Anwendung der dreifachen monatlichen
  Höchstbeitragsgrundlage gemäß § 108 ASVG auf die der Berechnung zu Grunde zu legende Anzahl der
  laufenden Bezüge ein niedrigerer Betrag, ist nur dieser mit 6% zu versteuern.“ Z 3: „Während dieser
  Dienstzeit bereits erhaltene Abfertigungen […] kürzen das sich nach Z 2 ergebende steuerlich
  begünstigte Ausmaß.“
* **§ 67 Abs 10 EStG:** „Sonstige Bezüge, die nicht unter Abs. 1 bis 8 fallen, sind wie ein laufender
  Bezug im Zeitpunkt des Zufließens nach dem Lohnsteuertarif des jeweiligen Kalendermonats der
  Besteuerung zu unterziehen. Diese Bezüge erhöhen nicht das Jahressechstel gemäß Abs. 2.“
* **§ 67 Abs 12 EStG:** „Die auf Bezüge, die mit festen Steuersätzen zu versteuern sind,
  entfallenden Beiträge im Sinne des § 62 Z 3, 4 und 5 sind vor Anwendung der festen Steuersätze in
  Abzug zu bringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** LStR 2002 Rz 1057 (BMF-Findok, Fassung 26 ab 18. 12. 2025, GZ 2025-0.951.634; Abschnitt 19.2.2, Kapitelfassung ab 19. 12. 2022; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/lstr-2002/rz-1057`; Quelle: Bundesministerium für Finanzen, Findok): „Bei jeder Auszahlung von sonstigen Bezügen ist das Jahressechstel neu zu berechnen. Wird die Sechstelgrenze überschritten, sind die übersteigenden Teile des sonstigen Bezuges dem laufenden Bezug des Lohnzahlungszeitraumes zuzurechnen, in dem sie ausgezahlt werden. Dabei ist derjenige laufende Bezug, der zusammen mit dem sonstigen Bezug ausgezahlt wird, bereits zu berücksichtigen.“ Verhältnis zum modellierten Gesetz (§ 67 Abs 2 EStG 1988): **deckt** die Anrechnung des gleichzeitig ausgezahlten laufenden Bezugs sowie die Tarifbesteuerung des übersteigenden Teils im Auszahlungsmonat und **ergänzt** die Neuberechnung des Jahressechstels bei jeder einzelnen Auszahlung (das Modell nimmt den bereits auf das Jahr umgerechneten laufenden Bezug als Eingabe).

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §67 Abs1" --gericht Vwgh` (41 Treffer, die ersten zehn
gesichtet).
* VwGH 26.11.2025, Ra 2024/15/0019, ECLI:AT:VWGH:2025:RA2024150019.L02 (Stammrechtssatz GRS wie Ra 2019/13/0093): »Eine direkte Zuordnung des einzigen (einheitlichen) Sozialversicherungs-Beitrags
  zu einem der beiden (steuerlichen) Bezüge (laufend oder sonstige) ist im Gesetz nicht vorgesehen.
  […] Der Beitrag ist demnach anteilig (entsprechend dem Verhältnis der Höhen der beiden Bezüge)
  zuzuordnen.« Umgesetzt in `svAnteilSonstigeCent`.
* VwGH 22.9.2021, Ro 2021/13/0004, ECLI:AT:VWGH:2021:RO2021130004.J03: »Für die Besteuerung von
  sonstigen Bezügen sind nach § 67 Abs. 2 EStG 1988 die vom Arbeitgeber zugeflossenen, auf das
  Kalenderjahr umgerechneten laufenden Bezüge maßgeblich«.

## Befunde

* **Das Jahressechstel deckelt (`fest_basis_hoechstens_sechstel`):** Mit festen Sätzen wird nie mehr
  versteuert als ein Sechstel der laufenden Jahresbezüge. Was darüber liegt, wird wie ein laufender
  Bezug besteuert (`Aufteilung.tarifBasis`).
* **Mehr ist nie weniger (`fest_steuer_monoton`, `fest_steuer_hoechstens_3575`):** Die feste Steuer
  wächst mit dem Bezug, bleibt aber immer unter 35,75 % des Bezugs.
* **Freigrenze, nicht Freibetrag (`freigrenze_sprung`):** Beträgt das Jahressechstel höchstens
  2 615 Euro (2026), entfällt die Begünstigung ganz; ein Euro mehr Sechstel macht die Begünstigung
  wieder möglich. Dann gilt der Freibetrag von 620 Euro.
* **Dienstzeit macht die Abfertigung steuerlich besser (`dienstzeit_monoton`,
  `beguenstigt_monoton_dienstzeit`):** Der begünstigte Betrag der freiwilligen Abfertigung wächst mit
  der Dienstzeit und ist durch die Höchstbeitragsgrundlage gedeckelt (`beguenstigt_hoechstens`).
* **Abfertigung alt: mindestens sechs Prozent (`abfertigung_alt_mindestens_6`).**

**Annahmen:** Geld in Cent; Prozentsätze in Zehntausendstel Cent exakt, die Steuer wird auf ganze
Cent abgerundet (die gesetzliche Rundung der Lohnsteuer ist nicht modelliert). Das Jahressechstel
bekommt der Aufrufer bereits auf das Jahr umgerechnet (`laufendJahrCent`). Die Dienstzeit-Tabelle
des Abs 6 Z 2 liest das Modell »bei einer Dienstzeit von X Jahren« als »ab X Jahren«.

## Nicht modelliert

* @nicht-modelliert 20013291/p3/t1/satz1: Betragstabelle der Verordnung für viele Vorschriften (§ 1 Abs 4, § 33 und andere); in diesem Modul gelten nur die Werte für § 67 und § 41 Abs 4 (Satz 2), die übrigen Zeilen gehören zu anderen Paketen.
* Die Umrechnung der laufenden Bezüge auf das Jahr (das Jahressechstel bekommt der Aufrufer fertig).
  Die übrigen Stellen des § 67 (Abs 1 Satz 4, Abs 2 Satz 3 bis 6, Abs 3 genauer, Abs 4 und 5, Abs 6 Z 4 bis 7, Abs 8
  bis 11) stehen in `SonstigeBezuegeSteuersaetze`; dort auch die Steuer „wie ein laufender Bezug“ nach Abs 10
  (`zusatzLohnsteuer`). Hier weist das Modell nur die Bemessungsgrundlage aus (`tarifBasis`).
* Der Zuordnungsweg der Sozialversicherung (Höchstbeitragsgrundlagen, Sonderzahlungs-Beiträge),
  Abs 6 Z 2 letzter Satz bei mehreren Arbeitgebern, die Höchstbeitragsgrundlage selbst (Parameter).

**Ab 1. Jänner 2027** (`NOR40282689`, § 124b Z 505): § 67 Abs 1 nennt 2 675 Euro selbst (wie im Modell für 2027).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67 Abs 1, 2, 3, 6, 10, 12 EStG, VwGH Ra 2024/15/0019, Ro 2021/13/0004 | `fest_basis_hoechstens_sechstel`, `fest_steuer_monoton`, `freigrenze_sprung`, `dienstzeit_monoton`, `beguenstigt_hoechstens`

namespace AustrianLawLean.EStG.Sonderzahlungen

open Tarif (teil)

/-! ## Beträge pro Kalenderjahr -/

/-- Die jährlich angepassten Grenzen, die § 67 und § 41 Abs 4 EStG nennen (in ganzen Euro). Der
    Freibetrag von 620 Euro und die Stufen des Abs 1 werden von der Verordnung nicht angepasst.
    @key p67/abs1/satz3 -/
structure Werte where
  jahr : Nat
  /-- § 67 Abs 1 Satz 3 (nach der Zählung von `tools/saetze.py`; im Gesetz der zweite Satz) und § 41 Abs 4 Satz 2: „2 615 Euro“ (2027: 2 675). -/
  freigrenzeEuro : Nat
  /-- § 41 Abs 4 Satz 4: „2 490 Euro“ (2027: 2 547). -/
  grenze30Euro : Nat

/-- Werte für 2026 laut Gesetzestext. -/
def werte2026 : Werte := { jahr := 2026, freigrenzeEuro := 2615, grenze30Euro := 2490 }

/-- Werte für 2027 laut § 3 Inflationsanpassungsverordnung 2027 (BGBl. II Nr. 260/2026).
    @key p67/abs12/satz2
    @key 20013291/p3/t1
    @key 20013291/p3/t1/satz2 -/
def werte2027 : Werte := { jahr := 2027, freigrenzeEuro := 2675, grenze30Euro := 2547 }

/-- Die Freigrenze 2027 folgt aus der Rechenvorschrift der Verordnung (+2,2666 % periodisch, auf
    volle Euro aufgerundet, `Tarif.anheben2027`), ebenso die 2 490 Euro. -/
theorem werte2027_nach_verordnung :
    werte2027.freigrenzeEuro = Tarif.anheben2027 werte2026.freigrenzeEuro ∧
    werte2027.grenze30Euro = Tarif.anheben2027 werte2026.grenze30Euro := by
  decide

/-! ## Feste Steuersätze innerhalb des Jahressechstels (Abs 1) -/

/-- § 67 Abs 1 Z 1 bis 4: Obergrenze der Stufen in Cent: 620 Euro, 25 000 Euro, 50 000 Euro und
    83 333 Euro. -/
def stufe1 : Nat := 62000
def stufe2 : Nat := 2500000
def stufe3 : Nat := 5000000
def stufe4 : Nat := 8333300

/-- § 67 Abs 1 Z 1 bis 4: Die feste Lohnsteuer für `x` Cent (nach Abzug der Beiträge nach Abs 12),
    exakt in Zehntausendstel Cent: 0 % bis 620 Euro, 6 % bis 25 000 Euro, 27 % bis 50 000 Euro,
    35,75 % bis 83 333 Euro. Darüber gilt Abs 2 Satz 2 (Besteuerung nach Abs 10), also hier nichts.
    @key p67/abs1/satz1
    @key p67/abs1/satz2 -/
def festSteuerGenau (x : Nat) : Nat :=
  600 * teil x stufe1 stufe2 + 2700 * teil x stufe2 stufe3 + 3575 * teil x stufe3 stufe4

/-- Die feste Lohnsteuer in ganzen Cent (abgerundet). -/
def festSteuerCent (x : Nat) : Nat := festSteuerGenau x / 10000

/-- Satz 1 der Befunde: Die feste Steuer wächst mit dem Bezug. -/
theorem fest_steuer_monoton {x y : Nat} (h : x ≤ y) : festSteuerCent x ≤ festSteuerCent y := by
  unfold festSteuerCent festSteuerGenau teil stufe1 stufe2 stufe3 stufe4
  apply Nat.div_le_div_right
  omega

/-- Die feste Steuer beträgt nie mehr als 35,75 % des Bezugs (in Zehntausendstel Cent). -/
theorem fest_steuer_hoechstens_3575 (x : Nat) : festSteuerGenau x ≤ 3575 * x := by
  unfold festSteuerGenau teil stufe1 stufe2 stufe3 stufe4
  omega

/-- Bis 620 Euro ist der Bezug steuerfrei. -/
theorem bis_620_steuerfrei {x : Nat} (h : x ≤ stufe1) : festSteuerCent x = 0 := by
  have h1 : teil x stufe1 stufe2 = 0 := Tarif.teil_null stufe2 h
  have h2 : teil x stufe2 stufe3 = 0 :=
    Tarif.teil_null stufe3 (Nat.le_trans h (by unfold stufe1 stufe2; omega))
  have h3 : teil x stufe3 stufe4 = 0 :=
    Tarif.teil_null stufe4 (Nat.le_trans h (by unfold stufe1 stufe3; omega))
  unfold festSteuerCent festSteuerGenau
  rw [h1, h2, h3]

/-! ## Jahressechstel und Aufteilung (Abs 1, 2 und 12) -/

/-- Die Angaben zu einem sonstigen Bezug. -/
structure Sonderzahlung where
  /-- Die sonstigen Bezüge nach Abs 1 (z. B. 13. und 14. Monatsbezug), brutto, in Cent. -/
  sonstigeCent : Nat
  /-- Die darauf entfallenden Beiträge nach § 62 Z 3, 4 und 5 (Abs 12), in Cent. -/
  svCent : Nat
  /-- Die laufenden Bezüge, auf das Kalenderjahr umgerechnet, in Cent (Abs 2 Satz 1). -/
  laufendJahrCent : Nat

/-- § 67 Abs 2 Satz 1: Das Jahressechstel.
    @key p67/abs2/satz1 -/
def jahressechstel (laufendJahrCent : Nat) : Nat := laufendJahrCent / 6

/-- Wie ein sonstiger Bezug aufgeteilt wird. -/
structure Aufteilung where
  /-- Bemessungsgrundlage der festen Sätze des Abs 1 (nach Abzug nach Abs 12), in Cent. -/
  festBasis : Nat
  /-- Feste Lohnsteuer darauf in Cent. -/
  festSteuer : Nat
  /-- Teil, der nach Abs 10 wie ein laufender Bezug zu besteuern ist (Bruttobetrag), in Cent. -/
  tarifBasis : Nat
  /-- Auf die festen Sätze angerechneter Abzug nach Abs 12, in Cent. -/
  svAbzug : Nat
  deriving DecidableEq, Repr

/-- § 67 Abs 1 Satz 3 (Zählung wie oben): Die Begünstigung unterbleibt, wenn das Jahressechstel höchstens die
    Freigrenze beträgt. -/
def begruenstigt (w : Werte) (laufendJahrCent : Nat) : Bool :=
  100 * w.freigrenzeEuro < jahressechstel laufendJahrCent

/-- § 67 Abs 1, 2 und 12: Aufteilung eines sonstigen Bezugs. Beträgt das Jahressechstel höchstens die
    Freigrenze, wird alles wie ein laufender Bezug besteuert (Abs 10, Anwendung des Satzes „Die
    Besteuerung der sonstigen Bezüge mit diesen festen Steuersätzen unterbleibt“). Sonst gehen höchstens das Jahressechstel (brutto) in die
    festen Sätze; vom Rest dieses Teils wird der SV-Abzug abgezogen und die Grenze von 83 333 Euro
    angelegt. Alles darüber wird nach Abs 10 besteuert (Abs 2 Satz 2).
    @key p67/abs2/satz2
    @key p67/abs12
    @key p67/abs12/satz1 -/
def aufteilen (w : Werte) (s : Sonderzahlung) : Aufteilung :=
  if begruenstigt w s.laufendJahrCent then
    let innerhalb := min s.sonstigeCent (jahressechstel s.laufendJahrCent)
    let sv := min s.svCent innerhalb
    let basis := min (innerhalb - sv) stufe4
    { festBasis := basis
      festSteuer := festSteuerCent basis
      tarifBasis := s.sonstigeCent - sv - basis
      svAbzug := sv }
  else
    { festBasis := 0, festSteuer := 0, tarifBasis := s.sonstigeCent, svAbzug := 0 }

/-- Die feste Basis übersteigt nie das Jahressechstel. -/
theorem fest_basis_hoechstens_sechstel (w : Werte) (s : Sonderzahlung) :
    (aufteilen w s).festBasis ≤ jahressechstel s.laufendJahrCent := by
  unfold aufteilen
  split <;> dsimp only <;> omega

/-- Nichts geht verloren: feste Basis, Abzug nach Abs 12 und der Rest nach Abs 10 ergeben den
    sonstigen Bezug. -/
theorem aufteilung_vollstaendig (w : Werte) (s : Sonderzahlung) :
    (aufteilen w s).festBasis + (aufteilen w s).svAbzug + (aufteilen w s).tarifBasis =
      s.sonstigeCent := by
  unfold aufteilen
  split <;> dsimp only <;> omega

/-- Die Freigrenze ist ein Sprung: Bei einem Jahressechstel von genau 2 615 Euro (laufende Bezüge
    15 690 Euro im Jahr) wird alles nach Abs 10 besteuert, bei einem Euro mehr Sechstel (15 696 Euro
    im Jahr) greifen die festen Sätze. -/
theorem freigrenze_sprung :
    begruenstigt werte2026 1569000 = false ∧ begruenstigt werte2026 1569600 = true := by
  decide

/-- Nicht-Leerheit und Rechenbeispiel: Laufend 2 800 Euro mal 12 (33 600 Euro, Sechstel 5 600 Euro),
    sonstige Bezüge von 5 600 Euro (13. und 14. Monatsgehalt), darauf angenommen 956 Euro
    SV-Beiträge: Basis 4 644 Euro, davon 620 Euro frei, 4 024 Euro zu 6 %, also 241,44 Euro. -/
theorem beispiel_13_und_14 :
    aufteilen werte2026 { sonstigeCent := 560000, svCent := 95600, laufendJahrCent := 3360000 } =
      { festBasis := 464400, festSteuer := 24144, tarifBasis := 0, svAbzug := 95600 } := by
  decide

/-- Ein Bezug über dem Jahressechstel: laufend 24 000 Euro im Jahr (Sechstel 4 000 Euro), sonstige
    Bezüge 6 000 Euro ohne SV: 4 000 Euro in die festen Sätze, 2 000 Euro nach Abs 10. -/
theorem beispiel_ueber_sechstel :
    aufteilen werte2026 { sonstigeCent := 600000, svCent := 0, laufendJahrCent := 2400000 } =
      { festBasis := 400000, festSteuer := 20280, tarifBasis := 200000, svAbzug := 0 } := by
  decide

/-- Ein Bezug unter der Freigrenze: laufend 12 000 Euro im Jahr (Sechstel 2 000 Euro): alles nach
    Abs 10. -/
theorem beispiel_unter_freigrenze :
    aufteilen werte2026 { sonstigeCent := 200000, svCent := 30000, laufendJahrCent := 1200000 } =
      { festBasis := 0, festSteuer := 0, tarifBasis := 200000, svAbzug := 0 } := by
  decide

/-- Zuordnung eines einheitlichen SV-Beitrags nach VwGH Ra 2024/15/0019: anteilig im Verhältnis der
    Höhen der beiden Bezüge (laufend und sonstig). Sind beide null, null. -/
def svAnteilSonstigeCent (svGesamtCent laufendCent sonstigeCent : Nat) : Nat :=
  if laufendCent + sonstigeCent = 0 then 0
  else svGesamtCent * sonstigeCent / (laufendCent + sonstigeCent)

/-- Der zugeordnete Anteil übersteigt nie den Gesamtbeitrag. -/
theorem sv_anteil_hoechstens_gesamt (sv l s : Nat) : svAnteilSonstigeCent sv l s ≤ sv := by
  unfold svAnteilSonstigeCent
  split
  · omega
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm sv s]
    exact Nat.mul_le_mul_right sv (by omega)

/-! ## Abfertigungen (Abs 3 und Abs 6) -/

/-- § 67 Abs 3 Satz 1 und 2: Abfertigung alt. Die Lohnsteuer ist die tarifmäßige Lohnsteuer des laufenden
    Arbeitslohnes mal dem Mehrfachen (`mehrfaches`); ist das weniger als 6 % der Abfertigung, gilt
    6 %. Beträge in Cent, 6 % abgerundet.
    @key p67/abs3/satz1
    @key p67/abs3/satz2 -/
def abfertigungAltCent (tarifLohnsteuerMonatCent mehrfaches abfertigungCent : Nat) : Nat :=
  max (tarifLohnsteuerMonatCent * mehrfaches) (6 * abfertigungCent / 100)

/-- Die Abfertigung alt wird nie niedriger als mit 6 % besteuert. -/
theorem abfertigung_alt_mindestens_6 (t m a : Nat) : 6 * a / 100 ≤ abfertigungAltCent t m a := by
  unfold abfertigungAltCent
  exact Nat.le_max_right _ _

/-- § 67 Abs 3 Schlussteil Satz 2: Abfertigungen und Kapitalbeträge aus BV-Kassen (Abfertigung neu): 6 %.
    @key p67/abs3/s2/satz2 -/
def bvKasseCent (kapitalCent : Nat) : Nat := 6 * kapitalCent / 100

/-- § 67 Abs 6 Z 2: Zähler der Zwölftel zur Dienstzeit (in Jahren): 3 Jahre 2, 5 Jahre 3, 10 Jahre 4,
    15 Jahre 6, 20 Jahre 9, 25 Jahre 12; darunter 0. -/
def dienstzeitZwoelftel (jahre : Nat) : Nat :=
  if jahre ≥ 25 then 12 else if jahre ≥ 20 then 9 else if jahre ≥ 15 then 6
  else if jahre ≥ 10 then 4 else if jahre ≥ 5 then 3 else if jahre ≥ 3 then 2 else 0

/-- Mehr Dienstjahre geben nie weniger Zwölftel. -/
theorem dienstzeit_monoton {a b : Nat} (h : a ≤ b) : dienstzeitZwoelftel a ≤ dienstzeitZwoelftel b := by
  unfold dienstzeitZwoelftel
  (repeat' split) <;> omega

/-- § 67 Abs 6 Z 1 bis 3: Der mit 6 % zu besteuernde Teil einer **freiwilligen Abfertigung** (in Cent; Z 2 gilt nur für freiwillige Abfertigungen, für Abfindungen gilt nur Z 1, siehe `SonstigeBezuegeSteuersaetze.abs6Beguenstigt`):
    Z 1 ein Viertel der laufenden Bezüge der letzten zwölf Monate, höchstens das Neunfache der
    monatlichen Höchstbeitragsgrundlage; dazu Z 2 der Dienstzeit-Betrag (Zwölftel der laufenden
    Bezüge, höchstens die dreifache Höchstbeitragsgrundlage mal der Zahl der Zwölftel), vermindert
    nach Z 3 um bereits erhaltene Abfertigungen.
    @key p67/abs6/z1
    @key p67/abs6/z2/satz1
    @key p67/abs6/z2/satz2
    @key p67/abs6/z2/satz3
    @key p67/abs6/z3 -/
def beguenstigtCent (hbgMonatCent laufend12Cent dienstjahre schonErhaltenCent : Nat) : Nat :=
  let z1 := min (laufend12Cent / 4) (9 * hbgMonatCent)
  let k := dienstzeitZwoelftel dienstjahre
  let z2 := min (laufend12Cent * k / 12) (3 * hbgMonatCent * k)
  z1 + (z2 - schonErhaltenCent)

/-- Der begünstigte Teil wächst mit der Dienstzeit. -/
theorem beguenstigt_monoton_dienstzeit (hbg l s : Nat) {a b : Nat} (h : a ≤ b) :
    beguenstigtCent hbg l a s ≤ beguenstigtCent hbg l b s := by
  have hk := dienstzeit_monoton h
  unfold beguenstigtCent
  dsimp only
  have h1 : l * dienstzeitZwoelftel a / 12 ≤ l * dienstzeitZwoelftel b / 12 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left l hk)
  have h2 : 3 * hbg * dienstzeitZwoelftel a ≤ 3 * hbg * dienstzeitZwoelftel b :=
    Nat.mul_le_mul_left _ hk
  omega

/-- Der begünstigte Teil übersteigt nie das Neunfache plus das Sechsunddreißigfache der
    Höchstbeitragsgrundlage (3 mal 12 Zwölftel). -/
theorem beguenstigt_hoechstens (hbg l j s : Nat) :
    beguenstigtCent hbg l j s ≤ 9 * hbg + 3 * hbg * 12 := by
  have hk : dienstzeitZwoelftel j ≤ 12 := by
    unfold dienstzeitZwoelftel
    (repeat' split) <;> omega
  have h2 : 3 * hbg * dienstzeitZwoelftel j ≤ 3 * hbg * 12 := Nat.mul_le_mul_left _ hk
  unfold beguenstigtCent
  dsimp only
  omega

/-- Nicht-Leerheit und Rechenbeispiel: Laufende Bezüge der letzten zwölf Monate 42 000 Euro, 12
    Dienstjahre, nichts bereits erhalten, Höchstbeitragsgrundlage (Parameter) 6 000 Euro: Z 1 ein
    Viertel, 10 500 Euro; Z 2 vier Zwölftel, 14 000 Euro; zusammen 24 500 Euro mit 6 %. -/
theorem beispiel_freiwillige_abfertigung :
    beguenstigtCent 600000 4200000 12 0 = 2450000 := by
  decide

/-- Dasselbe mit nur 2 Dienstjahren: nur Z 1, 10 500 Euro. Eine bereits erhaltene Abfertigung von
    5 000 Euro kürzt bei 12 Dienstjahren nur den Z-2-Betrag. -/
theorem beispiel_abfertigung_kuerzung :
    beguenstigtCent 600000 4200000 2 0 = 1050000 ∧
    beguenstigtCent 600000 4200000 12 500000 = 1050000 + 900000 := by
  decide

end AustrianLawLean.EStG.Sonderzahlungen
