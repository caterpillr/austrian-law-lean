import AustrianLawLean.StVG.Strafzeit

/-!
# Strafvollzug: Vollzugsformen, gelockerter Vollzug und Entlassungsvollzug (§§ 126, 144, 145, 153, 154 StVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG) § 126 (`NOR40281233`), § 144 (`NOR40269740`), § 145
(`NOR40269741`), § 153 (`NOR40281239`), § 154 (`NOR40281240`). Eine Abfrage mit `--datum 2030-01-01` liefert für diese Paragraphen dieselben
Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die Fassung von § 126, § 153 und § 154 gilt seit 1. November 2026.

Der Strafvollzug kennt vier Formen: den Normalvollzug (die Voreinstellung), den **Strafvollzug in gelockerter Form** (§ 126), den **Entlassungsvollzug** (§ 144 ff.) und den
Vollzug durch **elektronisch überwachten Hausarrest** (§ 156b ff., `StVG.Hausarrest`). Dieses Modul rechnet die Voraussetzungen der ersten drei.

Zitate:
* **§ 126 Abs 1 StVG:** „Strafgefangene, an denen zeitliche Freiheitsstrafen vollzogen werden, sind im Strafvollzug in gelockerter Form anzuhalten, soweit Einrichtungen für
  einen solchen Vollzug bestehen, diese Einrichtungen dadurch am besten genützt werden und zu erwarten ist, daß die Strafgefangenen die Lockerungen nicht mißbrauchen werden.“
* **§ 126 Abs 2 StVG:** „Im Strafvollzug in gelockerter Form sind den Strafgefangenen eine oder mehrere der folgenden Lockerungen zu gewähren: 1. Anhaltung ohne Verschließung
  der Aufenthaltsräume oder auch der Tore am Tage; 2. Beschränkung oder Entfall der Bewachung bei der Arbeit, auch außerhalb der Anstalt; 3. Verlassen der Anstalt zum Zweck der
  Berufsausbildung und -fortbildung, der Inanspruchnahme ambulanter Behandlungsmaßnahmen zur Wahrnehmung von Gerichtsterminen und anderen Behördengängen oder zur Erbringung
  gemeinnütziger Leistungen gemäß § 3a; 4. bis zu vier Ausgänge im Sinne des § 99a im Monat auch zu anderen als den dort genannten Zwecken.“
* **§ 126 Abs 3 StVG:** „Die Anordnung, daß ein Strafgefangener Arbeiten ohne Bewachung außerhalb der Anstalt und nicht für einen zur Anstalt gehörenden Wirtschaftsbetrieb
  zu verrichten hat (Freigang), darf nur mit Zustimmung des Strafgefangenen getroffen werden.“
* **§ 126 Abs 5 StVG:** „Die Entscheidung darüber, ob ein Strafgefangener im Strafvollzug in gelockerter Form anzuhalten ist, steht unbeschadet des § 134 dem Anstaltsleiter zu“
* **§ 144 Abs 1 StVG:** „Vor der Entlassung sind die Strafgefangenen zur Vorbereitung auf das Leben in Freiheit im vermehrten Ausmaß erzieherisch (§ 56) und fürsorgerisch zu betreuen.“
* **§ 144 Abs 2 StVG:** „Soweit dies nach den Einrichtungen der Anstalt möglich ist, sind Strafgefangenen, von denen zu erwarten ist, daß sie die Lockerungen nicht mißbrauchen
  werden, im Entlassungsvollzug eine oder mehrere der im § 126 erwähnten Lockerungen zu gewähren.“
* **§ 145 Abs 1 StVG:** „Der Entlassungsvollzug beginnt je nach dem Ausmaß der zu vollziehenden Freiheitsstrafe drei bis 24 Monate vor der voraussichtlichen Entlassung.“
* **§ 145 Abs 2 StVG:** „Ist der Anstaltsleiter der Auffassung, dass der Strafgefangene voraussichtlich bedingt entlassen wird, so ist im Sinne des Abs. 1 der Zeitpunkt der
  voraussichtlichen bedingten Entlassung maßgebend.“
* **§ 145 Abs 3 StVG:** „Sind im Entlassungsvollzug nach § 144 Abs. 2 Lockerungen gewährt worden, so dürfen sie dem Strafgefangenen nicht lediglich deshalb entzogen werden,
  weil seine bedingte Entlassung abgelehnt worden ist.“
* **§ 153 Abs 1 StVG:** „Für den Vollzug von Freiheitsstrafen, deren Strafzeit achtzehn Monate nicht übersteigt, gelten die §§ 131 bis 133b und 147 bis 152b dem Sinne nach, soweit im
  folgenden nichts anderes bestimmt wird.“
* **§ 153 Abs 2 StVG:** „Für den Vollzug von Freiheitsstrafen, deren Strafzeit drei Monate übersteigt, gilt § 135 Abs. 1 bis 3 sinngemäß.“
* **§ 154 StVG:** „Strafgefangene, an denen Freiheitsstrafen vollzogen werden, deren Strafzeit mehr als drei Monate beträgt, sind auf ihre Entlassung im Sinne des § 146 vorzubereiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StVG §126"` (zwei Treffer), `"StVG §144"`, `"StVG §145"`, `"StVG §153"` und `"StVG §154"` (Justiz; zu § 154 keine Treffer). Für das Modell von Belang:
* **RS0104353 (OGH 1Ob27/95 u. a., 4.6.1996, zu § 126 StVG):** „Der Freigang dient nicht nur den Interessen des Strafgefangenen, der in geeigneter Weise auf seine Entlassung vorbereitet werden soll, sondern auch dem Ziel
  eines geordneten und möglichst effizienten Strafvollzugs und demnach der Erfüllung der den Strafvollzugsbehörden übertragenen Aufgaben.“ Das Modell nennt dafür keine Rechenregel; die Aussage bestätigt, dass die
  Voraussetzung „am besten genützt“ (`pruefeGelockert`) auf die Einrichtungen der Anstalt zielt.
* **RS0088376 (OGH 9Os183/79, 18.3.1980, zu §§ 37, 144 StVG):** „Der Besitz von Geld und nicht ordnungsgemäß überlassenen Gegenständen ist dem Strafgefangenen grundsätzlich, also auch im Entlassungsvollzug untersagt.“
  Nicht modelliert.
Die übrigen Rechtssätze zu §§ 126, 145 und 153 betreffen Amtshaftung, die lebenslange Strafe, den Instanzenzug und § 152a StVG und sind nicht modelliert; die unbestimmten Begriffe („am besten genützt“, „nicht mißbrauchen werden“) sind Parameter.

## Befunde

* **Gelockerter Vollzug nur bei zeitlicher Strafe (`lebenslang_nie_gelockert`):** Wer eine lebenslange Freiheitsstrafe verbüßt, fällt nicht unter § 126 Abs 1; das Modell liefert dafür
  „nicht anwendbar“, nicht „keine Lockerung“. Der Wortlaut bestimmt nur, dass zeitliche Freiheitsstrafen im gelockerten Vollzug anzuhalten sind, wenn alle drei Bedingungen
  erfüllt sind; ob der Lebenslängliche in anderer Form gelockert wird, sagt dieser Absatz nicht.
* **Freigang nur mit Zustimmung (`freigang_ohne_zustimmung_nie`):** Die Lockerung Freigang (Abs 3) wird nie ohne Zustimmung des Strafgefangenen angeordnet; die übrigen Lockerungen
  des Abs 2 sind davon unabhängig.
* **Grenze der Ausgänge (`ausgaenge_im_monat_bis_vier`):** Im gelockerten Vollzug höchstens vier Ausgänge im Monat nach Abs 2 Z 4 (ausgewiesen: Definitionssatz).
* **Beginn des Entlassungsvollzugs (`beginn_monate_zulaessig`, `massgebend_nie_nach_strafende`):** Der Beginn liegt drei bis 24 Monate vor der voraussichtlichen Entlassung; die
  Abhängigkeit vom Strafmaß ist im Gesetz nicht festgelegt und bleibt Parameter. Rechnet der Anstaltsleiter mit bedingter Entlassung, zählt deren Zeitpunkt; `massgebend_nie_nach_strafende` setzt voraus, dass dieser vor dem Strafende liegt (ausgewiesen: Definitionssatz).
* **Lockerungen bleiben (`entzug_wegen_ablehnung_unzulaessig`):** Die Ablehnung der bedingten Entlassung allein entzieht keine im Entlassungsvollzug gewährte Lockerung; für einen Entzug
  aus anderem Grund (Missbrauch) sagt § 145 Abs 3 nichts, das Modell antwortet dort „nicht geregelt“ und nicht „zulässig“.
* **Kurze Strafen (`vorbereitung_ab_drei_monaten`, `kurzstrafe`):** Bei Strafzeiten bis 18 Monate gelten die §§ 131 bis 133b und 147 bis 152b dem Sinne nach (§ 153 Abs 1); ein Vollzugsplan
  (§ 135 Abs 1 bis 3, § 153 Abs 2) und die Entlassungsvorbereitung (§ 154) verlangen mehr als drei Monate Strafzeit.

## Annahmen (Lesart)

* **Beginn des Entlassungsvollzugs:** ‚n Monate vor der voraussichtlichen Entlassung‘ wird so gerechnet, dass die Entlassung nicht nach `plusMonate heute n` liegt (Klemmregel des Repositories).
  Wie das Gesetz die Zahl n („drei bis 24 Monate“) aus dem Ausmaß der Strafe ableitet, sagt es nicht; das Modell nimmt n als Parameter und verlangt nur 3 ≤ n ≤ 24.
* **Voraussetzungen des § 126 Abs 1:** Das Vorhandensein der Einrichtungen, ihre beste Nutzung und die Prognose („zu erwarten ist, daß die Strafgefangenen die Lockerungen nicht mißbrauchen werden“)
  sind Parameter. Die Reihenfolge der Prüfung im Modell ist eine Darstellungswahl, keine Anordnung des Gesetzes.
* **Ausgewiesene Sätze:** Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; mehr als die Definition zeigen die Beispiele.
* **Strafzeit** in `Strafzeit.Strafzeit` (Monate und Tage); „achtzehn Monate nicht übersteigt“ und „drei Monate übersteigt“ sind `uebersteigt`.

## Nicht modelliert

* Der Normalvollzug (Erstvollzug § 127, Klassifizierung und Vollzugsplan §§ 134, 135), die Auflagen und die elektronische Aufsicht bei Lockerungen (§ 126 Abs 5), die Teilnahme an
  Ausgängen in kleiner Gruppe und der Aufenthalt im Freien außerhalb der Anstalt (§ 126 Abs 4), die Anordnung der Rückkehrzeit (Abs 3 Satz 2).
* Die Betreuung im Entlassungsvollzug (§ 144 Abs 1), der Informationsaustausch der Justizbehörden (§ 144 Abs 3), die Prüfung des elektronisch überwachten Hausarrests vor Beginn des
  Entlassungsvollzugs (§ 144 Abs 4; Voraussetzungen in `StVG.Hausarrest`), die Vorbereitung der Entlassung (§ 146) und der Ausgang im Entlassungsvollzug (§ 147: `StVG.Ausgang`).
* Wer über den gelockerten Vollzug entscheidet (§ 126 Abs 5, § 134) und die Rechtsmittel.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVG.Vollzugsformen

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.StVG.Strafzeit

/-- Die Vollzugsformen des Strafvollzugs. -/
inductive Form where
  /-- Normalvollzug: Strafvollzug ohne die besonderen Formen. -/
  | normalvollzug
  /-- Strafvollzug in gelockerter Form (§ 126 StVG). -/
  | gelockert
  /-- Entlassungsvollzug (§§ 144, 145 StVG). -/
  | entlassungsvollzug
  /-- Strafvollzug durch elektronisch überwachten Hausarrest (§ 156b StVG). -/
  | hausarrest
  deriving DecidableEq, Repr

/-- Die Lockerungen des § 126 Abs 2 und 3 StVG. -/
inductive Lockerung where
  /-- Abs 2 Z 1: Anhaltung ohne Verschließung der Aufenthaltsräume oder der Tore am Tage. -/
  | offeneAufenthaltsraeume
  /-- Abs 2 Z 2: Beschränkung oder Entfall der Bewachung bei der Arbeit. -/
  | bewachungBeschraenkt
  /-- Abs 2 Z 3: Verlassen der Anstalt zu Ausbildung, Behandlung, Terminen oder gemeinnützigen Leistungen. -/
  | verlassenZumZweck
  /-- Abs 2 Z 4: bis zu vier Ausgänge im Monat. -/
  | ausgaenge
  /-- Abs 3: Arbeiten ohne Bewachung außerhalb der Anstalt (Freigang). -/
  | freigang
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 126 Abs 1 StVG. -/
inductive Pruefung where
  /-- Die Freiheitsstrafe ist nicht zeitlich (lebenslang): § 126 Abs 1 gilt dafür nicht. -/
  | nichtAnwendbar
  /-- Einrichtungen für einen gelockerten Vollzug bestehen nicht. -/
  | keineEinrichtungen
  /-- Die Einrichtungen werden dadurch nicht am besten genützt. -/
  | nichtBestGenuetzt
  /-- Es ist zu erwarten, dass die Lockerungen missbraucht werden. -/
  | missbrauchZuErwarten
  /-- Der Strafgefangene ist im Strafvollzug in gelockerter Form anzuhalten. -/
  | gelockertAnzuhalten
  deriving DecidableEq, Repr

/-- § 126 Abs 1 StVG: Die Prüfung. `zeitlich`: die Freiheitsstrafe ist zeitlich; `einrichtungen`: Einrichtungen für einen solchen Vollzug bestehen;
    `bestGenuetzt`: diese Einrichtungen werden dadurch am besten genützt; `keinMissbrauch`: zu erwarten ist, dass die Lockerungen nicht missbraucht werden (Wertungen, Parameter). -/
def pruefeGelockert (zeitlich einrichtungen bestGenuetzt keinMissbrauch : Bool) : Pruefung :=
  if !zeitlich then .nichtAnwendbar
  else if !einrichtungen then .keineEinrichtungen
  else if !bestGenuetzt then .nichtBestGenuetzt
  else if !keinMissbrauch then .missbrauchZuErwarten
  else .gelockertAnzuhalten

/-- § 126 Abs 3 StVG: Der Freigang darf nur mit Zustimmung des Strafgefangenen angeordnet werden; die anderen Lockerungen des Abs 2 hängen nicht von einer Zustimmung ab. -/
def lockerungAnordenbar (l : Lockerung) (zustimmung : Bool) : Bool :=
  match l with
  | .freigang => zustimmung
  | _ => true

/-- § 126 Abs 2 Z 4 StVG: Höchstens vier Ausgänge im Monat sind nach dieser Ziffer zu gewähren (ausgewiesen: Definitionssatz). -/
def ausgaengeImMonatZulaessig (n : Nat) : Bool := decide (n ≤ 4)

/-- § 145 Abs 1 StVG: Die Zahl der Monate vor der voraussichtlichen Entlassung, ab der der Entlassungsvollzug beginnt, liegt zwischen drei und 24. -/
def beginnMonateZulaessig (n : Nat) : Bool := decide (3 ≤ n ∧ n ≤ 24)

/-- § 145 Abs 2 StVG: Der für den Beginn maßgebliche Zeitpunkt: der der voraussichtlichen bedingten Entlassung, wenn der Anstaltsleiter damit rechnet, sonst das Strafende
    (die voraussichtliche Entlassung ohne bedingte Entlassung). -/
def massgebendeEntlassung (bedingteEntlassung : Option Tag) (strafende : Tag) : Tag :=
  match bedingteEntlassung with
  | some b => b
  | none => strafende

/-- § 145 Abs 1 StVG: Am Tag `heute` hat der Entlassungsvollzug begonnen, wenn die maßgebliche Entlassung innerhalb der nächsten `n` Monate liegt (Lesart: `plusMonate`). -/
def imEntlassungsvollzug (n : Nat) (heute entlassung : Tag) : Bool :=
  beginnMonateZulaessig n && decide (entlassung ≤ Datum.toTag (plusMonate (Datum.ofTag heute) n))

/-- § 144 Abs 2 StVG: Im Entlassungsvollzug sind Lockerungen nach § 126 zu gewähren, soweit die Einrichtungen es zulassen und kein Missbrauch zu erwarten ist. -/
def lockerungImEntlassungsvollzug (einrichtungenMoeglich keinMissbrauch : Bool) : Bool := einrichtungenMoeglich && keinMissbrauch

/-- Gründe, aus denen eine Lockerung im Entlassungsvollzug entzogen werden soll. -/
inductive Entzugsgrund where
  /-- Die bedingte Entlassung ist abgelehnt worden (§ 145 Abs 3). -/
  | nurBedingteEntlassungAbgelehnt
  /-- Ein anderer Grund, etwa Missbrauch der Lockerung. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Beurteilung eines Entzugs nach § 145 Abs 3 StVG. -/
inductive Entzug where
  /-- Der Entzug allein aus diesem Grund ist unzulässig (§ 145 Abs 3). -/
  | unzulaessig
  /-- § 145 Abs 3 beantwortet die Frage nicht. -/
  | nichtDurchDieseNormBeantwortet
  deriving DecidableEq, Repr

/-- § 145 Abs 3 StVG: Ein Entzug wegen der Ablehnung der bedingten Entlassung allein ist unzulässig; für andere Gründe sagt die Norm nichts. -/
def entzugWegen : Entzugsgrund → Entzug
  | .nurBedingteEntlassungAbgelehnt => .unzulaessig
  | .andererGrund => .nichtDurchDieseNormBeantwortet

/-- § 154 StVG: Die Entlassungsvorbereitung nach § 146 ist bei einer Strafzeit von mehr als drei Monaten vorzunehmen. -/
def vorbereitungPflicht (s : Strafzeit) : Bool := s.uebersteigt 3

/-- § 153 Abs 1 StVG: Die Strafzeit übersteigt 18 Monate nicht: Die Vorschriften der §§ 131 bis 133b und 147 bis 152b gelten dem Sinne nach. -/
def kurzstrafe (s : Strafzeit) : Bool := !s.uebersteigt 18

/-- § 126 Abs 1 StVG: Eine lebenslange Freiheitsstrafe ist nicht zeitlich; die Prüfung gibt „nicht anwendbar“ und nie „gelockert anzuhalten“. (ausgewiesen: entfaltet die Definition) -/
theorem lebenslang_nie_gelockert (e b m : Bool) : pruefeGelockert false e b m = .nichtAnwendbar := by
  simp [pruefeGelockert]

/-- § 126 Abs 1 StVG: „Gelockert anzuhalten“ nur, wenn alle drei Bedingungen erfüllt sind (und die Strafe zeitlich ist). (ausgewiesen: entfaltet die Definition) -/
theorem gelockert_nur_bei_allen_bedingungen (z e b m : Bool) (h : pruefeGelockert z e b m = .gelockertAnzuhalten) :
    z = true ∧ e = true ∧ b = true ∧ m = true := by
  cases z <;> cases e <;> cases b <;> cases m <;> simp_all [pruefeGelockert]

/-- § 126 Abs 3 StVG: Ohne Zustimmung wird der Freigang nie angeordnet. (ausgewiesen: entfaltet die Definition) -/
theorem freigang_ohne_zustimmung_nie : lockerungAnordenbar .freigang false = false := rfl

/-- Die anderen Lockerungen des § 126 Abs 2 hängen nicht von einer Zustimmung ab. (ausgewiesen: entfaltet die Definition) -/
theorem andere_lockerungen_ohne_zustimmung (l : Lockerung) (h : l ≠ .freigang) : lockerungAnordenbar l false = true := by
  cases l <;> simp_all [lockerungAnordenbar]

/-- § 126 Abs 2 Z 4 StVG: höchstens vier Ausgänge im Monat (ausgewiesen: entfaltet die Definition). -/
theorem ausgaenge_im_monat_bis_vier (n : Nat) : ausgaengeImMonatZulaessig n = true ↔ n ≤ 4 := by
  unfold ausgaengeImMonatZulaessig
  simp

/-- § 145 Abs 1 StVG: Der Entlassungsvollzug beginnt nie weniger als drei und nie mehr als 24 Monate vor der Entlassung: Ein Beginn mit weniger als drei oder mehr als 24 Monaten ist kein
    zulässiger Parameter. (ausgewiesen: entfaltet die Definition) -/
theorem beginn_monate_zulaessig (n : Nat) : beginnMonateZulaessig n = true ↔ 3 ≤ n ∧ n ≤ 24 := by
  unfold beginnMonateZulaessig
  simp

/-- § 145 Abs 2 StVG: Rechnet der Anstaltsleiter mit bedingter Entlassung vor dem Strafende, ist der maßgebende Zeitpunkt nie nach dem Strafende. (ausgewiesen: entfaltet die Definition) -/
theorem massgebend_nie_nach_strafende (b strafende : Tag) (h : b ≤ strafende) :
    massgebendeEntlassung (some b) strafende ≤ strafende := h

/-- § 145 Abs 3 StVG: Die Ablehnung der bedingten Entlassung allein entzieht keine Lockerung. (ausgewiesen: entfaltet die Definition) -/
theorem entzug_wegen_ablehnung_unzulaessig : entzugWegen .nurBedingteEntlassungAbgelehnt = .unzulaessig := rfl

/-- Für einen Entzug aus anderem Grund beantwortet § 145 Abs 3 die Frage nicht (kein „zulässig“). (ausgewiesen: entfaltet die Definition) -/
theorem anderer_entzug_nicht_beantwortet : entzugWegen .andererGrund = .nichtDurchDieseNormBeantwortet := rfl

/-- Die Entlassungsvorbereitung (§ 154) ist erst ab mehr als drei Monaten Pflicht: Bei drei Monaten genau nicht, bei drei Monaten und einem Tag schon. -/
theorem vorbereitung_ab_drei_monaten :
    vorbereitungPflicht { monate := 3 } = false ∧ vorbereitungPflicht { monate := 3, tage := 1 } = true := by
  decide

/-- Beispiele: Entlassung am 4. Jänner 2028, heute der 4. Juli 2027: bei sechs Monaten vor der Entlassung ist der Entlassungsvollzug schon im Gang (6 Monate: 4. Jänner 2028), bei fünf Monaten
    noch nicht; mit bedingter Entlassung am 4. Oktober 2027 ist der Entlassungsvollzug bei fünf Monaten im Gang (die maßgebliche Entlassung ist die bedingte). Ein Parameter von zwei oder 25 Monaten
    ist unzulässig. -/
theorem entlassungsvollzug_beispiele :
    imEntlassungsvollzug 6 (tagNr 2027 7 4) (tagNr 2028 1 4) = true ∧
    imEntlassungsvollzug 5 (tagNr 2027 7 4) (tagNr 2028 1 4) = false ∧
    imEntlassungsvollzug 5 (tagNr 2027 7 4) (massgebendeEntlassung (some (tagNr 2027 10 4)) (tagNr 2028 1 4)) = true ∧
    imEntlassungsvollzug 2 (tagNr 2027 7 4) (tagNr 2027 8 4) = false ∧
    imEntlassungsvollzug 25 (tagNr 2027 7 4) (tagNr 2027 8 4) = false := by
  decide

/-- Beispiele zu `pruefeGelockert`: Jeder Ausgang kommt vor (Nicht-Leerheit der Entscheidungsfunktion). -/
theorem pruefeGelockert_beispiele :
    pruefeGelockert false true true true = .nichtAnwendbar ∧
    pruefeGelockert true false true true = .keineEinrichtungen ∧
    pruefeGelockert true true false true = .nichtBestGenuetzt ∧
    pruefeGelockert true true true false = .missbrauchZuErwarten ∧
    pruefeGelockert true true true true = .gelockertAnzuhalten := by
  decide

/-- Beispiele zu Kurzstrafen: Eine Strafe von 18 Monaten ist Kurzstrafe, eine von 18 Monaten und einem Tag nicht; eine Strafe von zwei Monaten verlangt keine Entlassungsvorbereitung nach § 154. -/
theorem kurzstrafe_beispiele :
    kurzstrafe { monate := 18 } = true ∧ kurzstrafe { monate := 18, tage := 1 } = false ∧ vorbereitungPflicht { monate := 2 } = false := by
  decide

end AustrianLawLean.StVG.Vollzugsformen
