import AustrianLawLean.DSG.Grundrecht
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Geheimhaltung nach dem Informationsfreiheitsgesetz (§ 6, § 9 Abs 2 und 3, § 13 Abs 2 IFG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (Informationsfreiheitsgesetz, in Kraft seit
1. September 2025). IFG § 6 (`NOR40260540`), § 9 (`NOR40260543`), § 13 (`NOR40260547`), B-VG Art 22a
(`NOR40260260`).

Zitate:
* **§ 6 Abs 1 IFG:** „Nicht zur Veröffentlichung bestimmt und auch nicht auf Antrag zugänglich zu
  machen sind Informationen, soweit und solange dies 1. aus zwingenden integrations- oder
  außenpolitischen Gründen, insbesondere auch gemäß unmittelbar anwendbaren Bestimmungen des Rechts der
  Europäischen Union oder zur Einhaltung völkerrechtlicher Verpflichtungen, 2. im Interesse der
  nationalen Sicherheit, 3. im Interesse der umfassenden Landesverteidigung, 4. im Interesse der
  Aufrechterhaltung der öffentlichen Ordnung und Sicherheit, 5. im Interesse der unbeeinträchtigten
  Vorbereitung einer Entscheidung, im Sinne der unbeeinträchtigten rechtmäßigen Willensbildung und
  ihrer unmittelbaren Vorbereitung, […] 6. zur Abwehr eines erheblichen wirtschaftlichen oder
  finanziellen Schadens der Organe, Gebietskörperschaften oder sonstigen Selbstverwaltungskörper oder
  7. im überwiegenden berechtigten Interesse eines anderen, insbesondere a) zur Wahrung des Rechts auf
  Schutz der personenbezogenen Daten, b) zur Wahrung von Berufs-, Geschäfts- oder Betriebsgeheimnissen,
  c) zur Wahrung des Bankgeheimnisses (§ 38 des Bankwesengesetzes, BGBl. Nr. 532/1993), d) zur Wahrung
  des Redaktionsgeheimnisses (§ 31 des Mediengesetzes, BGBl. Nr. 314/1981) oder e) zur Wahrung der
  Rechte am geistigen Eigentum betroffener Personen, erforderlich und verhältnismäßig und gesetzlich
  nicht anderes bestimmt ist. Zu diesem Zweck sind alle in Betracht kommenden Interessen, einerseits an
  der Erteilung der Information, darunter insbesondere auch an der Ausübung der
  Meinungsäußerungsfreiheit, und andererseits an der Geheimhaltung der Information, gegeneinander
  abzuwägen.“
* **§ 6 Abs 2 IFG:** „Treffen die Voraussetzungen des Abs. 1 nur auf einen Teil der Information zu,
  unterliegt nur dieser der Geheimhaltung.“
* **§ 9 Abs 2 IFG:** „Besteht das Recht auf Information im Hinblick auf die beantragte Information nur
  zum Teil (§ 6 Abs. 2), ist die Information insoweit zu erteilen, sofern dies möglich und damit kein
  unverhältnismäßiger Aufwand verbunden ist.“
* **§ 9 Abs 3 IFG:** „Der Zugang zur Information ist nicht zu gewähren, wenn der Antrag auf
  Information offenbar missbräuchlich erfolgt oder wenn bzw. soweit die Erteilung der Information die
  sonstige Tätigkeit des Organs wesentlich und unverhältnismäßig beeinträchtigen würde.“
* **§ 13 Abs 2 IFG** (private Informationspflichtige): „Nicht zugänglich zu machen sind Informationen,
  soweit und solange dies in sinngemäßer Anwendung des § 6 oder zur Abwehr einer Beeinträchtigung von
  deren Wettbewerbsfähigkeit erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "IFG §6"` beim VwGH (ein Rechtssatz), beim VfGH (kein Treffer).
* **VwGH Ra 2026/09/0019** (ECLI:AT:VWGH:2026:RA2026090019.L06), Rechtssatz: „Steht die Möglichkeit
  offen, sich gegenüber der Behörde auf das IFG zu berufen, kommt eine Informationsverweigerung für die
  Behörde in der Folge nur dann in Betracht, sofern einer der Tatbestände des § 6 IFG erfüllt ist.“
  Das Modell setzt das so um: Ohne Tatbestand (und ohne § 9 Abs 3) gibt es keine Verweigerung
  (`ohne_grund_keine_geheimhaltung`, `Zugang.ohne_tatbestand_voller_zugang`).
* **VwGH Ro 2026/09/0010** (12. Oktober 2026, ECLI:AT:VWGH:2026:RO2026090010.J04), Rechtssatz: „Ein besonderes
  öffentliches oder ein bestimmtes rechtliches Interesse an der begehrten Information wird auch im IFG nicht
  verlangt“, und: „Der Umstand einer allenfalls beabsichtigten Veröffentlichung der erhaltenen Information
  kann aber für die bei der Prüfung von Geheimhaltungstatbeständen nach § 6 IFG vorzunehmende
  Interessenabwägung von Bedeutung sein“. Das Modell nimmt das Ergebnis der Interessenabwägung als Eingabe
  (die Veröffentlichungsabsicht ist ein Umstand dieser Abwägung, nicht modelliert); das Interesse verlangt es
  für den Antrag nicht (Modul Zugang).
Beim Bundesverwaltungsgericht gibt es schon viele Erkenntnisse zu § 6 (Abfrage `--gericht Bvwg`,
41 Treffer); sie sind nicht ausgewertet.

## Befunde

* **Ohne Grund keine Geheimhaltung (`ohne_grund_keine_geheimhaltung`):** Liegt keiner der sieben
  Tatbestände vor, ist die Information frei, auch wenn „erforderlich“ oder „gesetzlich anderes“ gesetzt
  sind.
* **Ein Grund allein genügt nicht (`grund_ohne_erforderlichkeit_frei`):** Der Tatbestand muss
  zusätzlich erforderlich und verhältnismäßig sein, und es darf nichts anderes bestimmt sein.
* **Teilgeheimhaltung (`teil_nie_ganz`):** Trifft der Grund nur einen Teil zu, ist die Information
  nie als Ganzes geheim (§ 6 Abs 2); das Modell gibt dann `teilweise` zurück.
* **Datenschutz als Grund (`allgemein_verfuegbare_daten_kein_grund`):** Allgemein verfügbare
  personenbezogene Daten tragen § 6 Abs 1 Z 7 lit a nicht, weil das DSG ein schutzwürdiges Interesse in
  diesem Fall ausschließt (§ 1 Abs 1 Satz 2 DSG, Anschluss `DSG/Grundrecht.lean`).
* **Private sind nie weniger geheim (`private_nie_weniger_geheim`):** Für Stiftungen, Fonds, Anstalten
  und Unternehmungen gelten die Gründe des § 6 sinngemäß und zusätzlich der Wettbewerbsschutz
  (§ 13 Abs 2); wer nach § 6 geheim hält (oder eine offene Datenschutz-Wertung hat), ist es auch nach
  § 13 Abs 2 nicht `frei`, und der Wettbewerbsschutz macht die Information stets (zumindest teilweise)
  geheim (`wettbewerb_macht_geheim`).
* **Offene Datenschutz-Wertung (§ 6 Abs 1 Z 7 lit a mit § 1 Abs 1 DSG):** Bleibt das schutzwürdige
  Interesse in `DSG.Grundrecht.Datum` offen (`Grundrecht.interesseBesteht d = Wertung.offen`) und ist
  kein anderer Geheimhaltungsgrund erfüllt, aber `ueberwiegt` und `erforderlichUndVerhaeltnismaessig`
  bejaht (ohne `gesetzlichAnderes`), liefert `geheim` den eigenen Offen-Ausgang `Ergebnis.offen`, nie
  `Ergebnis.frei`. Verhaltenserhalt auf entschiedenen Eingaben, Monotonie, Bestimmtheitserhalt und
  Exaktheit sind bewiesen (`geheim_entschieden`, `geheim_monoton`, `geheim_bestimmt_bleibt`,
  `geheim_exakt`; in der Sprache von `Grundlagen.WertungSchnittstelle`: `geheim_monoton_exakt`, `geheim_offen_gdw`).

* **Offene Abwägung (AP 208, Issue #750; `erforderlichkeit_offen_nie_frei`, `beispiele_abwaegung_offen`, `geheim_monoton`):** Die Abwägung
  nach § 6 Abs 1 Z 7 („im überwiegenden berechtigten Interesse“, `Z7.ueberwiegt`), die Erforderlichkeit und
  Verhältnismäßigkeit (`Lage.erforderlichUndVerhaeltnismaessig`) und der Wettbewerbsschutz (`geheimPrivat`, § 13 Abs 2)
  sind dreiwertige Wertungen (`Grundlagen.Wertung.Wertung`, Voreinstellung `offen`) statt `Bool`. Ist ein Grund
  erfüllt und eine dieser Wertungen offen (ohne `gesetzlichAnderes`), liefert `geheim` `Ergebnis.offen`, nie
  `Ergebnis.frei` und nie `Ergebnis.geheim`; ein feststehender Mangel (kein Grund, `nein` bei `ueberwiegt` oder
  Erforderlichkeit, `gesetzlichAnderes`) schlägt `offen`. Bei `ja` und `nein` rechnet das Modell wie mit dem früheren
  `true` und `false`.

**Annahmen:** Die Tatbestände des § 6 Abs 1 Z 1 bis 6 und Z 7 lit b bis e sowie `gesetzlichAnderes` und `nurTeil` sind
`Bool`-Parameter; ob sie vorliegen, entscheidet der Aufrufer. Die Interessenabwägung (§ 6 Abs 1 letzter Satz; „im überwiegenden
berechtigten Interesse eines anderen“ in Z 7), die Erforderlichkeit und Verhältnismäßigkeit und der Wettbewerbsschutz
(§ 13 Abs 2) sind dreiwertige Wertungen als Eingabe des Aufrufers (das Modell rechnet die Abwägung nicht). Z 7 lit a
(`Z7.personenbezogen`) trägt mit `DSG.Grundrecht.Datum` dreiwertige Wertungen und wird über `Z7.interesseBetroffen`,
`Z7.erfuellt` und `Lage.grundVorhanden` dreiwertig nach Kleene bis zum Ausgang `Ergebnis.offen` durchgereicht.

## Nicht modelliert

* Die Abwägung selbst (Wertung, Ermessen ist es nicht: unbestimmter Rechtsbegriff), die Dauer („soweit
  und solange“: nur Momentaufnahme), die Abgrenzung der Teile einer Information.
* Bei § 9 Abs 3 nur die ganze Verweigerung; „soweit“ (teilweise Beeinträchtigung) ist nicht abgebildet.
* Das Bank-, Redaktions- und Geschäftsgeheimnis außerhalb des IFG, die gesetzlichen Verschwiegenheits-
  pflichten (sie fallen unter „gesetzlich anderes bestimmt“, ein Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IFG.Geheimhaltung

open AustrianLawLean.DSG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (entscheideWertung entscheideWertung_ne_offen entscheideWertung_oder_ja entscheideWertung_oder_nein entscheideWertung_und_ja entscheideWertung_und_nein entscheideWertung_verfeinert)

/-- Die Gründe des § 6 Abs 1 Z 7 lit a bis e IFG (überwiegendes berechtigtes Interesse eines anderen). -/
structure Z7 where
  /-- Lit a: Recht auf Schutz der personenbezogenen Daten. `none`: keine personenbezogenen Daten;
      sonst die Lage nach § 1 Abs 1 DSG (schutzwürdiges Interesse). -/
  personenbezogen : Option Grundrecht.Datum := none
  /-- Lit b: Berufs-, Geschäfts- oder Betriebsgeheimnis betroffen. -/
  geschaeftsgeheimnis : Bool := false
  /-- Lit c: Bankgeheimnis (§ 38 BWG) betroffen. -/
  bankgeheimnis : Bool := false
  /-- Lit d: Redaktionsgeheimnis (§ 31 MedienG) betroffen. -/
  redaktionsgeheimnis : Bool := false
  /-- Lit e: Rechte am geistigen Eigentum betroffener Personen. -/
  geistigesEigentum : Bool := false
  /-- Ergebnis der Abwägung (§ 6 Abs 1 Z 7 „im überwiegenden berechtigten Interesse eines anderen“ und letzter Satz): Das Geheimhaltungsinteresse
      des anderen überwiegt. Wertung (unbestimmter Rechtsbegriff), Voreinstellung `Wertung.offen`; `offen` heißt: nicht entschieden (AP 208, Issue #750). -/
  ueberwiegt : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Z7`: verfeinert `personenbezogen` (bei `some d` / `some d'` über
    `Grundrecht.Datum.Verfeinert`) und lässt alle übrigen Felder gleich. -/
def Z7.Verfeinert (z z' : Z7) : Prop :=
  (match z.personenbezogen, z'.personenbezogen with
    | none, none => True
    | some d, some d' => d.Verfeinert d'
    | _, _ => False) ∧
  z.geschaeftsgeheimnis = z'.geschaeftsgeheimnis ∧
  z.bankgeheimnis = z'.bankgeheimnis ∧
  z.redaktionsgeheimnis = z'.redaktionsgeheimnis ∧
  z.geistigesEigentum = z'.geistigesEigentum ∧
  Wertung.Verfeinert z.ueberwiegt z'.ueberwiegt

/-- Alle Wertungsfelder in `Z7` (das optionale `Grundrecht.Datum` und die Abwägung `ueberwiegt`) sind entschieden. -/
def Z7.entschieden (z : Z7) : Prop :=
  (match z.personenbezogen with
    | none => True
    | some d => d.entschieden) ∧
  z.ueberwiegt ≠ .offen

/-- § 6 Abs 1 Z 7: Ein Interesse im Sinn der lit a bis e ist betroffen (Kleene-Verknüpfung). Lit a
    richtet sich nach `Grundrecht.interesseBesteht` (§ 1 Abs 1 DSG): besteht ein schutzwürdiges Interesse
    (`ja`), ist lit a betroffen; bei allgemeiner Verfügbarkeit oder mangelnder Rückführbarkeit (`nein`)
    nicht; ist die DSG-Wertung offen (`offen`) und greift keine der lit b bis e, bleibt das Ergebnis
    `Wertung.offen`. -/
def Z7.interesseBetroffen (z : Z7) : Wertung :=
  Wertung.oder
    (match z.personenbezogen with
      | none => .nein
      | some d => Grundrecht.interesseBesteht d)
    (Wertung.ofBool (z.geschaeftsgeheimnis || z.bankgeheimnis || z.redaktionsgeheimnis || z.geistigesEigentum))

/-- § 6 Abs 1 Z 7: Der Tatbestand liegt vor, wenn ein Interesse betroffen ist und es überwiegt
    (Kleene-„und“; ist die Abwägung `ueberwiegt` offen, bleibt der Tatbestand offen, außer kein Interesse ist betroffen). -/
def Z7.erfuellt (z : Z7) : Wertung :=
  Wertung.und z.interesseBetroffen z.ueberwiegt

/-- Die Lage zu § 6 IFG. -/
structure Lage where
  /-- Z 1: zwingende integrations- oder außenpolitische Gründe. -/
  aussenpolitik : Bool := false
  /-- Z 2: nationale Sicherheit. -/
  nationaleSicherheit : Bool := false
  /-- Z 3: umfassende Landesverteidigung. -/
  landesverteidigung : Bool := false
  /-- Z 4: öffentliche Ordnung und Sicherheit. -/
  oeffentlicheOrdnung : Bool := false
  /-- Z 5: unbeeinträchtigte Vorbereitung einer Entscheidung. -/
  entscheidungsvorbereitung : Bool := false
  /-- Z 6: Abwehr eines erheblichen wirtschaftlichen oder finanziellen Schadens. -/
  wirtschaftlicherSchaden : Bool := false
  /-- Z 7: überwiegendes berechtigtes Interesse eines anderen. -/
  z7 : Z7 := {}
  /-- Abs 1 am Ende: Die Geheimhaltung ist erforderlich und verhältnismäßig. Wertung (unbestimmter Rechtsbegriff, Verhältnismäßigkeitsprüfung),
      Voreinstellung `Wertung.offen` (AP 208, Issue #750). -/
  erforderlichUndVerhaeltnismaessig : Wertung := .offen
  /-- Abs 1 am Ende: Gesetzlich ist anderes bestimmt (etwa eine Veröffentlichungs- oder
      Auskunftspflicht). -/
  gesetzlichAnderes : Bool := false
  /-- Abs 2: Die Voraussetzungen treffen nur auf einen Teil der Information zu. -/
  nurTeil : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Lage`: verfeinert `z7` (über `Z7.Verfeinert`, also das optionale
    `Grundrecht.Datum`) und lässt alle Nicht-DSG-Felder gleich. -/
def Lage.Verfeinert (l l' : Lage) : Prop :=
  l.aussenpolitik = l'.aussenpolitik ∧
  l.nationaleSicherheit = l'.nationaleSicherheit ∧
  l.landesverteidigung = l'.landesverteidigung ∧
  l.oeffentlicheOrdnung = l'.oeffentlicheOrdnung ∧
  l.entscheidungsvorbereitung = l'.entscheidungsvorbereitung ∧
  l.wirtschaftlicherSchaden = l'.wirtschaftlicherSchaden ∧
  l.z7.Verfeinert l'.z7 ∧
  Wertung.Verfeinert l.erforderlichUndVerhaeltnismaessig l'.erforderlichUndVerhaeltnismaessig ∧
  l.gesetzlichAnderes = l'.gesetzlichAnderes ∧
  l.nurTeil = l'.nurTeil

/-- Alle Wertungsfelder einer `Lage` sind entschieden (`z7` samt Abwägung und `erforderlichUndVerhaeltnismaessig`). -/
def Lage.entschieden (l : Lage) : Prop := l.z7.entschieden ∧ l.erforderlichUndVerhaeltnismaessig ≠ .offen

/-- Der Ausgang der Prüfung nach § 6. -/
inductive Ergebnis where
  /-- Kein Geheimhaltungsgrund: die Information ist zu veröffentlichen und auf Antrag zugänglich. -/
  | frei
  /-- Die ganze Information unterliegt der Geheimhaltung. -/
  | geheim
  /-- Nur ein Teil unterliegt der Geheimhaltung (§ 6 Abs 2). -/
  | teilweise
  /-- Eine entscheidungserhebliche Wertung ist offen (Datenschutz nach § 6 Abs 1 Z 7 lit a IFG iVm § 1 Abs 1 DSG, die Abwägung nach Z 7 und die Erforderlichkeit und Verhältnismäßigkeit
      nach dem letzten Satz des Abs 1, bei Privaten der Wettbewerbsschutz nach § 13 Abs 2); weder Freigabe noch Geheimhaltung steht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Ergebnis`: `offen` wird durch jedes bestimmte Ergebnis verfeinert. -/
def Ergebnis.Verfeinert (a b : Ergebnis) : Prop :=
  a = .offen ∨ a = b

/-- § 6 Abs 1 Z 1 bis 7: Mindestens einer der Tatbestände liegt vor (Kleene-„oder“). -/
def Lage.grundVorhanden (l : Lage) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung
      || l.oeffentlicheOrdnung || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden))
    l.z7.erfuellt

/-- § 6 Abs 1 und 2 IFG: Geheimhaltung, wenn ein Tatbestand vorliegt, die Geheimhaltung erforderlich und
    verhältnismäßig ist und gesetzlich nichts anderes bestimmt ist; trifft das nur auf einen Teil zu,
    ist nur dieser geheim (`teilweise`). Tatbestand (`l.grundVorhanden`) und Erforderlichkeit
    (`erforderlichUndVerhaeltnismaessig`) verknüpft die Kleene-„und“: Ein feststehendes `nein` auf einer Seite gibt `frei`, auch wenn die andere offen
    ist (ein feststehender Mangel schlägt Offen); ist keine Seite `nein` und eine offen, bleibt das Ergebnis `Ergebnis.offen`, nie `Ergebnis.frei`. -/
def geheim (l : Lage) : Ergebnis :=
  if l.gesetzlichAnderes then .frei
  else match Wertung.und l.grundVorhanden l.erforderlichUndVerhaeltnismaessig with
    | .ja => if l.nurTeil then .teilweise else .geheim
    | .nein => .frei
    | .offen => .offen

/-- § 13 Abs 2 IFG: Für Private zusätzlich Geheimhaltung zur Abwehr einer Beeinträchtigung der
    Wettbewerbsfähigkeit (`wettbewerb`, Wertung: ist die Geheimhaltung dazu erforderlich?). Ob der Wettbewerbsschutz nur einen Teil
    trifft, bestimmt wieder `nurTeil`. Bei `wettbewerb = .ja` steht die Geheimhaltung auch bei offenem §-6-Tatbestand fest; bei `.nein` entscheidet allein
    `geheim`; bei `.offen` steht sie fest, wenn schon `geheim` sie ergibt (`geheim` oder `teilweise`, derselbe Ausgang wie bei `.ja`), sonst ist das Ergebnis `offen`
    (auch bei `geheim l = frei`: der Wettbewerbsschutz könnte sie noch begründen). -/
def geheimPrivat (l : Lage) (wettbewerb : Wertung) : Ergebnis :=
  match wettbewerb with
  | .ja => if l.nurTeil then .teilweise else .geheim
  | .nein => geheim l
  | .offen =>
    match geheim l with
    | .geheim => .geheim
    | .teilweise => .teilweise
    | _ => .offen

/-- Befund: Ohne einen Tatbestand (`grundVorhanden = Wertung.nein`) ist die Information frei
    (VwGH Ra 2026/09/0019). -/
theorem ohne_grund_keine_geheimhaltung (l : Lage) (h : l.grundVorhanden = .nein) :
    geheim l = .frei := by
  unfold geheim
  split
  · rfl
  · simp [h, Wertung.und]

/-- Befund: Ein Tatbestand allein genügt nicht; ist die Geheimhaltung nicht erforderlich und verhältnismäßig (`nein`), ist die
    Information frei, auch wenn der Tatbestand offen ist. -/
theorem grund_ohne_erforderlichkeit_frei (l : Lage) (h : l.erforderlichUndVerhaeltnismaessig = .nein) :
    geheim l = .frei := by
  unfold geheim
  split
  · rfl
  · cases l.grundVorhanden <;> simp [h, Wertung.und]

/-- Befund: Bestimmt ein Gesetz etwas anderes, ist die Information frei. -/
theorem gesetzlich_anderes_frei (l : Lage) (h : l.gesetzlichAnderes = true) : geheim l = .frei := by
  simp [geheim, h]

/-- Befund (§ 6 Abs 2): Betrifft der Grund nur einen Teil, ist die Information nie ganz geheim. -/
theorem teil_nie_ganz (l : Lage) (h : l.nurTeil = true) : geheim l ≠ .geheim := by
  unfold geheim
  rw [h]
  split
  · decide
  · cases Wertung.und l.grundVorhanden l.erforderlichUndVerhaeltnismaessig <;> decide

/-- Hilfssatz: Ein ganz geheimes Ergebnis gibt es nur ohne `nurTeil`. -/
theorem geheim_geheim_nurTeil (l : Lage) (h : geheim l = .geheim) : l.nurTeil = false := by
  unfold geheim at h
  split at h
  · cases h
  · cases hu : Wertung.und l.grundVorhanden l.erforderlichUndVerhaeltnismaessig <;> simp_all

/-- Hilfssatz: Ein teilweise geheimes Ergebnis gibt es nur mit `nurTeil`. -/
theorem geheim_teilweise_nurTeil (l : Lage) (h : geheim l = .teilweise) : l.nurTeil = true := by
  unfold geheim at h
  split at h
  · cases h
  · cases hu : Wertung.und l.grundVorhanden l.erforderlichUndVerhaeltnismaessig <;> simp_all

/-- Befund: Allgemein verfügbare personenbezogene Daten tragen allein keinen Geheimhaltungsgrund nach
    Z 7 lit a (§ 1 Abs 1 Satz 2 DSG), auch wenn die übrigen Felder von `Grundrecht.Datum` offen sind und gleichgültig, wie die Abwägung ausgeht. -/
theorem allgemein_verfuegbare_daten_kein_grund (d : Grundrecht.Datum) (h : d.allgemeinVerfuegbar = .ja) (w : Wertung) :
    ({ personenbezogen := some d, ueberwiegt := w } : Z7).erfuellt = .nein := by
  have hi : Grundrecht.interesseBesteht d = .nein := by
    unfold Grundrecht.interesseBesteht
    rw [h]
    cases d.schutzwuerdigesInteresse <;> cases d.nichtRueckfuehrbar <;> rfl
  simp [Z7.erfuellt, Z7.interesseBetroffen, hi, Wertung.ofBool, Wertung.oder, Wertung.und]

/-- Befund: Wer nach § 6 geheim hält (oder eine offene Wertung hat), ist als Privater
    (§ 13 Abs 2) nie `frei`. -/
theorem private_nie_weniger_geheim (l : Lage) (w : Wertung) (h : geheim l ≠ .frei) :
    geheimPrivat l w ≠ .frei := by
  unfold geheimPrivat
  cases w
  · cases l.nurTeil <;> simp
  · exact h
  · cases hg : geheim l <;> simp_all

/-- Befund: Der Wettbewerbsschutz macht die Information stets zumindest teilweise geheim. -/
theorem wettbewerb_macht_geheim (l : Lage) : geheimPrivat l .ja ≠ .frei := by
  unfold geheimPrivat
  cases l.nurTeil <;> simp

/-! ### Verhaltenserhalt, Monotonie und Exaktheit (AP 177, AP 208) -/

/-- **Satz (Monotonie, `Z7.interesseBetroffen`).** -/
theorem Z7.interesseBetroffen_monoton {z z' : Z7} (h : z.Verfeinert z') :
    Wertung.Verfeinert z.interesseBetroffen z'.interesseBetroffen := by
  obtain ⟨hp, hg, hb, hr, he, _⟩ := h
  unfold Z7.interesseBetroffen
  rw [← hg, ← hb, ← hr, ← he]
  apply Wertung.oder_mono _ (Wertung.verfeinert_refl _)
  cases h1 : z.personenbezogen <;> cases h2 : z'.personenbezogen <;> simp_all
  · exact Wertung.verfeinert_refl _
  · exact Grundrecht.interesseBesteht_monoton hp

/-- **Satz (Monotonie, `Z7.erfuellt`).** -/
theorem Z7.erfuellt_monoton {z z' : Z7} (h : z.Verfeinert z') :
    Wertung.Verfeinert z.erfuellt z'.erfuellt := by
  have hi := Z7.interesseBetroffen_monoton h
  obtain ⟨_, _, _, _, _, hu⟩ := h
  unfold Z7.erfuellt
  exact Wertung.und_mono hi hu

/-- **Satz (Monotonie, `Lage.grundVorhanden`).** -/
theorem Lage.grundVorhanden_monoton {l l' : Lage} (h : l.Verfeinert l') :
    Wertung.Verfeinert l.grundVorhanden l'.grundVorhanden := by
  obtain ⟨h1, h2, h3, h4, h5, h6, hz7, _, _, _⟩ := h
  unfold Lage.grundVorhanden
  rw [← h1, ← h2, ← h3, ← h4, ← h5, ← h6]
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) (Z7.erfuellt_monoton hz7)

/-- **Satz (Verhaltenserhalt, `geheim`):** Bei entschiedenen Wertungsfeldern in `Lage` (auch `ueberwiegt` und `erforderlichUndVerhaeltnismaessig`)
    liefert `geheim` nie `Ergebnis.offen` und stimmt exakt mit der früheren Bool-Logik überein (`ja` wie `true`, `nein` wie `false`;
    `interesseBesteht d == .ja`). -/
theorem geheim_entschieden (l : Lage) (he : l.entschieden) :
    geheim l ≠ .offen ∧
    geheim l =
      (if (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung || l.oeffentlicheOrdnung
          || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden
          || (((match l.z7.personenbezogen with
                | none => false
                | some d => Grundrecht.interesseBesteht d == .ja)
               || l.z7.geschaeftsgeheimnis || l.z7.bankgeheimnis || l.z7.redaktionsgeheimnis
               || l.z7.geistigesEigentum) && (l.z7.ueberwiegt == .ja)))
          && (l.erforderlichUndVerhaeltnismaessig == .ja) && !l.gesetzlichAnderes
       then (if l.nurTeil then .teilweise else .geheim)
       else .frei) := by
  unfold Lage.entschieden Z7.entschieden at he
  obtain ⟨⟨hd, hue⟩, hef⟩ := he
  have hp : (match l.z7.personenbezogen with
      | none => Wertung.nein
      | some d => Grundrecht.interesseBesteht d) =
      Wertung.ofBool (match l.z7.personenbezogen with
        | none => false
        | some d => Grundrecht.interesseBesteht d == .ja) := by
    cases hpb : l.z7.personenbezogen with
    | none => rfl
    | some d =>
        rw [hpb] at hd
        obtain ⟨hs, ha, hn⟩ := hd
        unfold Grundrecht.interesseBesteht
        dsimp only
        cases h1 : d.schutzwuerdigesInteresse <;> cases h2 : d.allgemeinVerfuegbar <;>
          cases h3 : d.nichtRueckfuehrbar
        all_goals (try (simp_all; done))
        all_goals rfl
  have hu : l.z7.ueberwiegt = Wertung.ofBool (l.z7.ueberwiegt == .ja) := by
    cases h : l.z7.ueberwiegt
    · rfl
    · rfl
    · exact absurd h hue
  have hr : l.erforderlichUndVerhaeltnismaessig = Wertung.ofBool (l.erforderlichUndVerhaeltnismaessig == .ja) := by
    cases h : l.erforderlichUndVerhaeltnismaessig
    · rfl
    · rfl
    · exact absurd h hef
  have hgv : l.grundVorhanden =
      Wertung.ofBool (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung
        || l.oeffentlicheOrdnung || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden
        || (((match l.z7.personenbezogen with
              | none => false
              | some d => Grundrecht.interesseBesteht d == .ja)
             || l.z7.geschaeftsgeheimnis || l.z7.bankgeheimnis || l.z7.redaktionsgeheimnis
             || l.z7.geistigesEigentum) && (l.z7.ueberwiegt == .ja))) := by
    unfold Lage.grundVorhanden Z7.erfuellt Z7.interesseBetroffen
    rw [hp]
    conv => lhs; rw [hu]
    rw [(Wertung.bool_vertraeglich _ _).2.1, (Wertung.bool_vertraeglich _ _).1,
        (Wertung.bool_vertraeglich _ _).2.1]
    simp only [Bool.or_assoc]
  obtain ⟨B, hB, hBeq⟩ : ∃ B : Bool, l.grundVorhanden = Wertung.ofBool B ∧
      B = (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung || l.oeffentlicheOrdnung
        || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden
        || (((match l.z7.personenbezogen with
              | none => false
              | some d => Grundrecht.interesseBesteht d == .ja)
             || l.z7.geschaeftsgeheimnis || l.z7.bankgeheimnis || l.z7.redaktionsgeheimnis
             || l.z7.geistigesEigentum) && (l.z7.ueberwiegt == .ja))) := ⟨_, hgv, rfl⟩
  obtain ⟨R, hRr, hReq⟩ : ∃ R : Bool, l.erforderlichUndVerhaeltnismaessig = Wertung.ofBool R ∧
      R = (l.erforderlichUndVerhaeltnismaessig == .ja) := ⟨_, hr, rfl⟩
  rw [← hBeq, ← hReq]
  unfold geheim
  rw [hB, hRr, (Wertung.bool_vertraeglich _ _).1]
  cases l.gesetzlichAnderes <;> cases B <;> cases R <;> cases l.nurTeil <;> simp [Wertung.ofBool]

/-- Befund (AP 208, Issue #750): Ist die Erforderlichkeit und Verhältnismäßigkeit offen, ohne dass der Grund fehlt oder gesetzlich anderes bestimmt ist,
    ist die Information nie `frei` (und nie sicher geheim): das Ergebnis ist `Ergebnis.offen`. -/
theorem erforderlichkeit_offen_nie_frei (l : Lage) (hg : l.gesetzlichAnderes = false)
    (hv : l.grundVorhanden ≠ .nein) (he : l.erforderlichUndVerhaeltnismaessig = .offen) :
    geheim l = .offen := by
  unfold geheim
  rw [hg, he]
  cases h : l.grundVorhanden <;> simp_all [Wertung.und]

/-- **Satz (Monotonie, `geheim`):** Verfeinert `l'` die Lage `l`, verfeinert `geheim l'` das Ergebnis
    `geheim l`. -/
theorem geheim_monoton {l l' : Lage} (h : l.Verfeinert l') :
    Ergebnis.Verfeinert (geheim l) (geheim l') := by
  have hgv := Lage.grundVorhanden_monoton h
  obtain ⟨_, _, _, _, _, _, _, herf, hges, hteil⟩ := h
  have hu := Wertung.und_mono hgv herf
  unfold geheim
  rw [← hges, ← hteil]
  cases l.gesetzlichAnderes
  · simp only [Bool.false_eq_true, ↓reduceIte]
    cases h1 : Wertung.und l.grundVorhanden l.erforderlichUndVerhaeltnismaessig <;>
      cases h2 : Wertung.und l'.grundVorhanden l'.erforderlichUndVerhaeltnismaessig <;>
      simp_all [Ergebnis.Verfeinert, Wertung.Verfeinert]
  · simp [Ergebnis.Verfeinert]

/-- **Satz (bestimmt bleibt bestimmt, `geheim`):** Steht `geheim l` fest (`≠ Ergebnis.offen`), ändert
    keine Verfeinerung der Wertungen das Ergebnis. -/
theorem geheim_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l') (hb : geheim l ≠ .offen) :
    geheim l' = geheim l := by
  rcases geheim_monoton h with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-! #### Konstruktive Verfeinerung (Hilfsmittel der Exaktheit) -/

/-- Hilfssatz: Eine Wertung aus einem `Bool` ist nie offen, `entscheideWertung` lässt sie also unverändert. -/
theorem entscheideWertung_ofBool (b : Bool) (w : Wertung) :
    entscheideWertung (Wertung.ofBool b) w = Wertung.ofBool b := by
  cases b <;> rfl

/-- Entscheidet jede offene Wertung der Lage (das `Grundrecht.Datum`, die Abwägung `ueberwiegt` und `erforderlichUndVerhaeltnismaessig`) für `pos = true`
    zugunsten der Geheimhaltung (`ja`, beim `Datum` so, dass das schutzwürdige Interesse besteht) und für `pos = false` dagegen (`nein`); entschiedene Wertungen bleiben. -/
def Lage.verfeinere (l : Lage) (pos : Bool) : Lage :=
  { l with
    z7 := { l.z7 with
      personenbezogen := l.z7.personenbezogen.map (fun d => d.verfeinere pos)
      ueberwiegt := entscheideWertung l.z7.ueberwiegt (if pos then .ja else .nein) }
    erforderlichUndVerhaeltnismaessig :=
      entscheideWertung l.erforderlichUndVerhaeltnismaessig (if pos then .ja else .nein) }

/-- `Lage.verfeinere` verfeinert die Lage. -/
theorem Lage.verfeinere_verfeinert (l : Lage) (pos : Bool) : l.Verfeinert (l.verfeinere pos) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨?_, rfl, rfl, rfl, rfl, ?_⟩, ?_, rfl, rfl⟩
  · simp only [Lage.verfeinere]
    cases h : l.z7.personenbezogen with
    | none => simp
    | some d => simpa using Grundrecht.Datum.verfeinere_verfeinert d pos
  · exact entscheideWertung_verfeinert _ _
  · exact entscheideWertung_verfeinert _ _

/-- `Lage.verfeinere` entscheidet alle Wertungsfelder. -/
theorem Lage.verfeinere_entschieden (l : Lage) (pos : Bool) : (l.verfeinere pos).entschieden := by
  have hPos : (if pos then Wertung.ja else Wertung.nein) ≠ .offen := by cases pos <;> decide
  refine ⟨⟨?_, entscheideWertung_ne_offen _ _ hPos⟩, entscheideWertung_ne_offen _ _ hPos⟩
  simp only [Lage.verfeinere]
  cases h : l.z7.personenbezogen with
  | none => simp
  | some d => simpa using Grundrecht.Datum.verfeinere_entschieden d pos

/-- Der Tatbestand nach `Lage.verfeinere true` ist die zugunsten entschiedene Wertung des ursprünglichen. -/
theorem Lage.grundVorhanden_verfeinere_ja (l : Lage) :
    (l.verfeinere true).grundVorhanden = entscheideWertung l.grundVorhanden .ja := by
  unfold Lage.grundVorhanden Z7.erfuellt Z7.interesseBetroffen
  simp only [Lage.verfeinere, ↓reduceIte]
  rw [entscheideWertung_oder_ja, entscheideWertung_und_ja, entscheideWertung_oder_ja,
    entscheideWertung_ofBool, entscheideWertung_ofBool]
  cases hp : l.z7.personenbezogen with
  | none => simp [entscheideWertung]
  | some d => simp [Grundrecht.interesseBesteht_verfeinere_ja]

/-- Der Tatbestand nach `Lage.verfeinere false` ist die zulasten entschiedene Wertung des ursprünglichen. -/
theorem Lage.grundVorhanden_verfeinere_nein (l : Lage) :
    (l.verfeinere false).grundVorhanden = entscheideWertung l.grundVorhanden .nein := by
  unfold Lage.grundVorhanden Z7.erfuellt Z7.interesseBetroffen
  simp only [Lage.verfeinere, Bool.false_eq_true, ↓reduceIte]
  rw [entscheideWertung_oder_nein, entscheideWertung_und_nein, entscheideWertung_oder_nein,
    entscheideWertung_ofBool, entscheideWertung_ofBool]
  cases hp : l.z7.personenbezogen with
  | none => simp [entscheideWertung]
  | some d => simp [Grundrecht.interesseBesteht_verfeinere_nein]

/-- **Satz (Exaktheit, `geheim`):** Liefert `geheim l` den Ausgang `Ergebnis.offen`, existieren zwei
    vollständig entschiedene Verfeinerungen `l1` und `l2` mit verschiedenen bestimmten Ergebnissen
    (`geheim`/`teilweise` einerseits und `frei` andererseits). -/
theorem geheim_exakt (l : Lage) (ho : geheim l = .offen) :
    ∃ l1 l2 : Lage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ l1.entschieden ∧ l2.entschieden ∧
      geheim l1 = (if l.nurTeil then .teilweise else .geheim) ∧ geheim l2 = .frei := by
  have hu : l.gesetzlichAnderes = false ∧
      Wertung.und l.grundVorhanden l.erforderlichUndVerhaeltnismaessig = .offen := by
    unfold geheim at ho
    cases hg : l.gesetzlichAnderes
    · refine ⟨rfl, ?_⟩
      simp only [hg, Bool.false_eq_true, ↓reduceIte] at ho
      cases hw : Wertung.und l.grundVorhanden l.erforderlichUndVerhaeltnismaessig with
      | ja => rw [hw] at ho; cases hn : l.nurTeil <;> simp [hn] at ho
      | nein => rw [hw] at ho; simp at ho
      | offen => rfl
    · simp [hg] at ho
  refine ⟨l.verfeinere true, l.verfeinere false, l.verfeinere_verfeinert true, l.verfeinere_verfeinert false,
    l.verfeinere_entschieden true, l.verfeinere_entschieden false, ?_, ?_⟩
  · have e : Wertung.und (l.verfeinere true).grundVorhanden (l.verfeinere true).erforderlichUndVerhaeltnismaessig = .ja := by
      rw [Lage.grundVorhanden_verfeinere_ja]
      show Wertung.und _ (entscheideWertung _ Wertung.ja) = _
      rw [← entscheideWertung_und_ja, hu.2]
      rfl
    unfold geheim
    have hga : (l.verfeinere true).gesetzlichAnderes = false := hu.1
    have hnt : (l.verfeinere true).nurTeil = l.nurTeil := rfl
    rw [hga, e, hnt]
    simp
  · have e : Wertung.und (l.verfeinere false).grundVorhanden (l.verfeinere false).erforderlichUndVerhaeltnismaessig = .nein := by
      rw [Lage.grundVorhanden_verfeinere_nein]
      show Wertung.und _ (entscheideWertung _ Wertung.nein) = _
      rw [← entscheideWertung_und_nein, hu.2]
      rfl
    unfold geheim
    have hga : (l.verfeinere false).gesetzlichAnderes = false := hu.1
    rw [hga, e]
    simp

/-- **Satz (Monotonie, `geheimPrivat`):** Verfeinern der Lage und der Wettbewerbs-Wertung verfeinert das Ergebnis. -/
theorem geheimPrivat_monoton {l l' : Lage} (h : l.Verfeinert l') {w w' : Wertung} (hw : Wertung.Verfeinert w w') :
    Ergebnis.Verfeinert (geheimPrivat l w) (geheimPrivat l' w') := by
  have hm := geheim_monoton h
  have hnt : l.nurTeil = l'.nurTeil := h.2.2.2.2.2.2.2.2.2
  have h1 : geheim l = .geheim → l'.nurTeil = false := fun hg => hnt ▸ geheim_geheim_nurTeil l hg
  have h2 : geheim l = .teilweise → l'.nurTeil = true := fun hg => hnt ▸ geheim_teilweise_nurTeil l hg
  unfold Wertung.Verfeinert at hw
  unfold Ergebnis.Verfeinert at hm ⊢
  unfold geheimPrivat
  rcases hw with rfl | rfl
  · cases w' <;> simp only [] <;>
      (generalize geheim l = g at *; generalize geheim l' = g' at *
       cases g <;> cases g' <;> simp_all)
  · cases w
    · simp [hnt]
    · exact hm
    · generalize geheim l = g at *; generalize geheim l' = g' at *
      cases g <;> cases g' <;> simp_all

/-- **Satz (bestimmt bleibt bestimmt, `geheimPrivat`).** -/
theorem geheimPrivat_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l') {w w' : Wertung} (hw : Wertung.Verfeinert w w')
    (hb : geheimPrivat l w ≠ .offen) : geheimPrivat l' w' = geheimPrivat l w := by
  rcases geheimPrivat_monoton h hw with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-- **Satz (Exaktheit, `geheimPrivat`):** Liefert `geheimPrivat l w` den Ausgang `Ergebnis.offen`, existieren zwei vollständig entschiedene Verfeinerungen
    der Lage und der Wettbewerbs-Wertung mit verschiedenen bestimmten Ergebnissen (`geheim`/`teilweise` einerseits und `frei` andererseits). -/
theorem geheimPrivat_exakt (l : Lage) (w : Wertung) (ho : geheimPrivat l w = .offen) :
    ∃ l1 l2 : Lage, ∃ w1 w2 : Wertung, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ Wertung.Verfeinert w w1 ∧ Wertung.Verfeinert w w2 ∧
      l1.entschieden ∧ l2.entschieden ∧ w1 ≠ .offen ∧ w2 ≠ .offen ∧
      geheimPrivat l1 w1 = (if l.nurTeil then .teilweise else .geheim) ∧ geheimPrivat l2 w2 = .frei := by
  cases w with
  | ja => simp only [geheimPrivat] at ho; cases hn : l.nurTeil <;> simp [hn] at ho
  | nein =>
      obtain ⟨l1, l2, h1, h2, e1, e2, r1, r2⟩ := geheim_exakt l (by simpa [geheimPrivat] using ho)
      exact ⟨l1, l2, .nein, .nein, h1, h2, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, e1, e2, by decide, by decide,
        by simpa [geheimPrivat] using r1, by simpa [geheimPrivat] using r2⟩
  | offen =>
      have hg : geheim l = .offen ∨ geheim l = .frei := by
        cases h : geheim l <;> simp_all [geheimPrivat]
      rcases hg with hg | hg
      · obtain ⟨l1, l2, h1, h2, e1, e2, r1, r2⟩ := geheim_exakt l hg
        refine ⟨l1, l2, .ja, .nein, h1, h2, Wertung.offen_verfeinert _, Wertung.offen_verfeinert _, e1, e2, by decide, by decide, ?_, ?_⟩
        · have : l1.nurTeil = l.nurTeil := by
            have := (h1 : l.Verfeinert l1); exact this.2.2.2.2.2.2.2.2.2.symm
          simp [geheimPrivat, this]
        · simpa [geheimPrivat] using r2
      · refine ⟨l.verfeinere true, l.verfeinere false, .ja, .nein, l.verfeinere_verfeinert true, l.verfeinere_verfeinert false,
          Wertung.offen_verfeinert _, Wertung.offen_verfeinert _, l.verfeinere_entschieden true, l.verfeinere_entschieden false,
          by decide, by decide, ?_, ?_⟩
        · simp [geheimPrivat, Lage.verfeinere]
        · have := geheim_bestimmt_bleibt (l.verfeinere_verfeinert false) (by rw [hg]; decide)
          simpa [geheimPrivat, hg] using this

/-! ### Anschluss an die Schnittstelle `Grundlagen.WertungSchnittstelle` (AP 209b)

Die Sätze `geheim_monoton`, `geheim_exakt`, `geheimPrivat_monoton` und `geheimPrivat_exakt` in der Sprache der Schnittstelle;
daraus folgt mit `Grundlagen.WertungSchnittstelle.offen_gdw` die Gleichwertigkeit aus Issue #675 (`geheim_offen_gdw`). -/

/-- Die Lage als Eingabe: verfeinert nach `Lage.Verfeinert`, entschieden nach `Lage.entschieden`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Lage := ⟨Lage.Verfeinert, Lage.entschieden⟩

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen` (die Ordnung ist `Ergebnis.Verfeinert`). -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- **Satz (Monotonie und Exaktheit, `geheim`, Schnittstelle):** aus `geheim_monoton` und `geheim_exakt`. -/
theorem geheim_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton geheim ∧ Grundlagen.WertungSchnittstelle.Exakt geheim := by
  refine ⟨fun _ _ h => geheim_monoton h, fun l ho => ?_⟩
  obtain ⟨l1, l2, h1, h2, _, _, r1, r2⟩ := geheim_exakt l (Decidable.of_not_not ho)
  refine ⟨l1, l2, h1, h2, ?_, ?_, ?_⟩
  · show geheim l1 ≠ .offen
    rw [r1]; cases l.nurTeil <;> decide
  · show geheim l2 ≠ .offen
    rw [r2]; decide
  · show ¬ (geheim l1 = .offen ∨ geheim l1 = geheim l2)
    rw [r1, r2]; cases l.nurTeil <;> decide

/-- **Satz (offen genau bei zwei verschiedenen Verfeinerungen, `geheim`, Issue #675):** `geheim l` ist genau dann offen, wenn
    zwei Verfeinerungen der Lage entschiedene, verschiedene Ergebnisse haben. Die Richtung „⇐“ ist neu gegenüber
    `geheim_exakt`; sie folgt aus der Monotonie. -/
theorem geheim_offen_gdw (l : Lage) :
    geheim l = .offen ↔
      ∃ l1 l2 : Lage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ geheim l1 ≠ .offen ∧ geheim l2 ≠ .offen ∧
        geheim l1 ≠ geheim l2 :=
  Decidable.not_not.symm.trans
    (Grundlagen.WertungSchnittstelle.offen_gdw (Grundlagen.WertungSchnittstelle.Verfeinerbar.flach_maximal Ergebnis.offen)
      geheim_monoton_exakt.1 geheim_monoton_exakt.2 l)

/-- **Satz (Monotonie und Exaktheit, `geheimPrivat`, Schnittstelle):** Eingabe ist das Paar aus Lage und Wettbewerbs-Wertung
    (komponentenweise verfeinert); aus `geheimPrivat_monoton` und `geheimPrivat_exakt`. -/
theorem geheimPrivat_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton (fun p : Lage × Wertung => geheimPrivat p.1 p.2) ∧
      Grundlagen.WertungSchnittstelle.Exakt (fun p : Lage × Wertung => geheimPrivat p.1 p.2) := by
  refine ⟨fun _ _ h => geheimPrivat_monoton h.1 h.2, fun ⟨l, w⟩ ho => ?_⟩
  obtain ⟨l1, l2, w1, w2, h1, h2, hw1, hw2, _, _, _, _, r1, r2⟩ := geheimPrivat_exakt l w (Decidable.of_not_not ho)
  refine ⟨(l1, w1), (l2, w2), ⟨h1, hw1⟩, ⟨h2, hw2⟩, ?_, ?_, ?_⟩
  · show geheimPrivat l1 w1 ≠ .offen
    rw [r1]; cases l.nurTeil <;> decide
  · show geheimPrivat l2 w2 ≠ .offen
    rw [r2]; decide
  · show ¬ (geheimPrivat l1 w1 = .offen ∨ geheimPrivat l1 w1 = geheimPrivat l2 w2)
    rw [r1, r2]; cases l.nurTeil <;> decide

/-! ### Beispiele (alle Ausgänge) -/

/-- Eine Information mit Geschäftsgeheimnis (Z 7 lit b), das überwiegt, ist geheim; mit dem
    Zusatz „nur ein Teil“ teilweise; ohne Überwiegen frei; ohne Erforderlichkeit frei. Die Wertungen sind hier ausdrücklich entschieden. -/
theorem beispiele_geheim :
    let z : Z7 := { geschaeftsgeheimnis := true, ueberwiegt := .ja }
    geheim { z7 := z, erforderlichUndVerhaeltnismaessig := .ja } = .geheim ∧
    geheim { z7 := z, erforderlichUndVerhaeltnismaessig := .ja, nurTeil := true } = .teilweise ∧
    geheim { z7 := { geschaeftsgeheimnis := true, ueberwiegt := .nein }, erforderlichUndVerhaeltnismaessig := .ja }
      = .frei ∧
    geheim { z7 := z, erforderlichUndVerhaeltnismaessig := .nein } = .frei ∧
    geheim { nationaleSicherheit := true, erforderlichUndVerhaeltnismaessig := .ja } = .geheim ∧
    geheim { nationaleSicherheit := true, erforderlichUndVerhaeltnismaessig := .ja,
             gesetzlichAnderes := true } = .frei := by
  decide

/-- Beispiel (offene Abwägung, Issue #750): Ein Geschäftsgeheimnis ohne entschiedene Abwägung und ohne entschiedene Erforderlichkeit ist weder geheim noch frei, sondern `Ergebnis.offen`;
    ein feststehender Mangel schlägt das Offene: Überwiegt das Geheimhaltungsinteresse nicht (`nein`) oder ist die Geheimhaltung nicht erforderlich (`nein`), ist die Information `frei`,
    auch wenn die andere Wertung offen ist; fehlt jeder Tatbestand, ist sie `frei`, auch bei offener Erforderlichkeit (Voreinstellung). -/
theorem beispiele_abwaegung_offen :
    geheim { z7 := { geschaeftsgeheimnis := true } } = .offen ∧
    geheim { z7 := { geschaeftsgeheimnis := true, ueberwiegt := .ja } } = .offen ∧
    geheim { z7 := { geschaeftsgeheimnis := true }, erforderlichUndVerhaeltnismaessig := .ja } = .offen ∧
    geheim { z7 := { geschaeftsgeheimnis := true, ueberwiegt := .nein } } = .frei ∧
    geheim { z7 := { geschaeftsgeheimnis := true }, erforderlichUndVerhaeltnismaessig := .nein } = .frei ∧
    geheim { z7 := { geschaeftsgeheimnis := true, ueberwiegt := .ja }, erforderlichUndVerhaeltnismaessig := .nein } = .frei ∧
    geheim {} = .frei ∧
    geheim { gesetzlichAnderes := true, nationaleSicherheit := true } = .frei ∧
    geheim { nationaleSicherheit := true } = .offen := by
  decide

/-- Beispiel (Datenschutz, alle Ausgänge einschließlich `Ergebnis.offen`): Nicht öffentliche Daten mit
    schutzwürdigem Interesse tragen Z 7 lit a; sind sie allgemein verfügbar (etwa im Firmenbuch), nicht;
    bleiben alle Felder von `Grundrecht.Datum` offen (`some {}`) oder nur `schutzwuerdigesInteresse` offen
    (sonst `nein`), liefert `geheim` ehrlich `Ergebnis.offen`, nie `Ergebnis.frei`. Abwägung und Erforderlichkeit sind hier entschieden (`ja`). -/
theorem beispiele_datenschutz :
    let privat : Grundrecht.Datum :=
      { schutzwuerdigesInteresse := .ja, allgemeinVerfuegbar := .nein, nichtRueckfuehrbar := .nein }
    let oeffentlich : Grundrecht.Datum := { privat with allgemeinVerfuegbar := .ja }
    let offenInteresse : Grundrecht.Datum := { privat with schutzwuerdigesInteresse := .offen }
    geheim { z7 := { personenbezogen := some privat, ueberwiegt := .ja },
             erforderlichUndVerhaeltnismaessig := .ja } = .geheim ∧
    geheim { z7 := { personenbezogen := some oeffentlich, ueberwiegt := .ja },
             erforderlichUndVerhaeltnismaessig := .ja } = .frei ∧
    geheim { z7 := { personenbezogen := some {}, ueberwiegt := .ja },
             erforderlichUndVerhaeltnismaessig := .ja } = .offen ∧
    geheim { z7 := { personenbezogen := some offenInteresse, ueberwiegt := .ja },
             erforderlichUndVerhaeltnismaessig := .ja } = .offen := by
  decide

/-- Beispiel (Private, alle Wertungen des Wettbewerbsschutzes): Ohne Grund nach § 6 ist die Information bei bejahter Gefahr für die Wettbewerbsfähigkeit
    trotzdem geheim (§ 13 Abs 2), bei verneinter frei, bei offener Wertung offen; steht die Geheimhaltung nach § 6 schon fest, ändert die offene Wertung nichts. -/
theorem beispiele_privat :
    geheimPrivat {} .ja = .geheim ∧ geheimPrivat { nurTeil := true } .ja = .teilweise ∧
    geheimPrivat {} .nein = .frei ∧ geheimPrivat {} .offen = .offen ∧
    geheimPrivat { nationaleSicherheit := true, erforderlichUndVerhaeltnismaessig := .ja } .offen = .geheim ∧
    geheimPrivat { nationaleSicherheit := true, erforderlichUndVerhaeltnismaessig := .ja, nurTeil := true } .offen = .teilweise := by
  decide

end AustrianLawLean.IFG.Geheimhaltung
