import AustrianLawLean.DSG.Grundrecht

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
  (§ 13 Abs 2); wer nach § 6 geheim hält, ist es auch nach § 13 Abs 2, und der Wettbewerbsschutz macht
  die Information stets (zumindest teilweise) geheim (`wettbewerb_macht_geheim`).

**Annahmen:** Jeder Tatbestand ist ein Bool-Parameter; ob er vorliegt und ob die Interessenabwägung
(§ 6 Abs 1 letzter Satz, „überwiegend“ in Z 7) zugunsten der Geheimhaltung ausgeht, entscheidet der
Aufrufer. Das Modell rechnet die Abwägung nicht.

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
  /-- Ergebnis der Abwägung (§ 6 Abs 1 letzter Satz): das Geheimhaltungsinteresse des anderen
      überwiegt. Parameter. -/
  ueberwiegt : Bool := false
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 7: Ein Interesse im Sinn der lit a bis e ist betroffen. Lit a gilt nur, soweit nach § 1
    Abs 1 DSG ein schutzwürdiges Interesse besteht (nicht bei allgemeiner Verfügbarkeit oder mangelnder
    Rückführbarkeit). -/
def Z7.interesseBetroffen (z : Z7) : Bool :=
  (match z.personenbezogen with
    | none => false
    | some d => Grundrecht.interesseBesteht d)
  || z.geschaeftsgeheimnis || z.bankgeheimnis || z.redaktionsgeheimnis || z.geistigesEigentum

/-- § 6 Abs 1 Z 7: Der Tatbestand liegt vor, wenn ein Interesse betroffen ist und es überwiegt. -/
def Z7.erfuellt (z : Z7) : Bool := z.interesseBetroffen && z.ueberwiegt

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
  /-- Abs 1 am Ende: Die Geheimhaltung ist erforderlich und verhältnismäßig. -/
  erforderlichUndVerhaeltnismaessig : Bool := false
  /-- Abs 1 am Ende: Gesetzlich ist anderes bestimmt (etwa eine Veröffentlichungs- oder
      Auskunftspflicht). -/
  gesetzlichAnderes : Bool := false
  /-- Abs 2: Die Voraussetzungen treffen nur auf einen Teil der Information zu. -/
  nurTeil : Bool := false
  deriving DecidableEq, Repr

/-- Der Ausgang der Prüfung nach § 6. -/
inductive Ergebnis where
  /-- Kein Geheimhaltungsgrund: die Information ist zu veröffentlichen und auf Antrag zugänglich. -/
  | frei
  /-- Die ganze Information unterliegt der Geheimhaltung. -/
  | geheim
  /-- Nur ein Teil unterliegt der Geheimhaltung (§ 6 Abs 2). -/
  | teilweise
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 1 bis 7: Mindestens einer der Tatbestände liegt vor. -/
def Lage.grundVorhanden (l : Lage) : Bool :=
  l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung || l.oeffentlicheOrdnung
  || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden || l.z7.erfuellt

/-- § 6 Abs 1 und 2 IFG: Geheimhaltung, wenn ein Tatbestand vorliegt, die Geheimhaltung erforderlich und
    verhältnismäßig ist und gesetzlich nichts anderes bestimmt ist; trifft das nur auf einen Teil zu,
    ist nur dieser geheim (`teilweise`). -/
def geheim (l : Lage) : Ergebnis :=
  if l.grundVorhanden && l.erforderlichUndVerhaeltnismaessig && !l.gesetzlichAnderes then
    (if l.nurTeil then .teilweise else .geheim)
  else .frei

/-- § 13 Abs 2 IFG: Für Private zusätzlich Geheimhaltung zur Abwehr einer Beeinträchtigung der
    Wettbewerbsfähigkeit (`wettbewerb`, Parameter: erforderlich). Ob der Wettbewerbsschutz nur einen Teil
    trifft, bestimmt wieder `nurTeil`. -/
def geheimPrivat (l : Lage) (wettbewerb : Bool) : Ergebnis :=
  if wettbewerb then (if l.nurTeil then .teilweise else .geheim) else geheim l

/-- Befund: Ohne einen Tatbestand ist die Information frei (VwGH Ra 2026/09/0019). -/
theorem ohne_grund_keine_geheimhaltung (l : Lage) (h : l.grundVorhanden = false) :
    geheim l = .frei := by
  simp [geheim, h]

/-- Befund: Ein Tatbestand allein genügt nicht; fehlt „erforderlich und verhältnismäßig“, ist die
    Information frei. -/
theorem grund_ohne_erforderlichkeit_frei (l : Lage) (h : l.erforderlichUndVerhaeltnismaessig = false) :
    geheim l = .frei := by
  simp [geheim, h]

/-- Befund: Bestimmt ein Gesetz etwas anderes, ist die Information frei. -/
theorem gesetzlich_anderes_frei (l : Lage) (h : l.gesetzlichAnderes = true) : geheim l = .frei := by
  simp [geheim, h]

/-- Befund (§ 6 Abs 2): Betrifft der Grund nur einen Teil, ist die Information nie ganz geheim. -/
theorem teil_nie_ganz (l : Lage) (h : l.nurTeil = true) : geheim l ≠ .geheim := by
  unfold geheim
  split <;> simp_all

/-- Befund: Allgemein verfügbare personenbezogene Daten tragen allein keinen Geheimhaltungsgrund nach
    Z 7 lit a (§ 1 Abs 1 Satz 2 DSG). -/
theorem allgemein_verfuegbare_daten_kein_grund (d : Grundrecht.Datum) (h : d.allgemeinVerfuegbar = true) :
    ({ personenbezogen := some d, ueberwiegt := true } : Z7).erfuellt = false := by
  simp [Z7.erfuellt, Z7.interesseBetroffen, Grundrecht.interesseBesteht, h]

/-- Befund: Wer nach § 6 geheim hält, ist als Privater (§ 13 Abs 2) nie weniger geheim. -/
theorem private_nie_weniger_geheim (l : Lage) (w : Bool) (h : geheim l ≠ .frei) :
    geheimPrivat l w ≠ .frei := by
  unfold geheimPrivat
  split
  · split <;> simp
  · exact h

/-- Befund: Der Wettbewerbsschutz macht die Information stets zumindest teilweise geheim. -/
theorem wettbewerb_macht_geheim (l : Lage) : geheimPrivat l true ≠ .frei := by
  unfold geheimPrivat
  simp
  split <;> simp

/-! ### Beispiele (alle Ausgänge) -/

/-- Eine Information mit Geschäftsgeheimnis (Z 7 lit b), das überwiegt, ist geheim; mit dem
    Zusatz „nur ein Teil“ teilweise; ohne Überwiegen frei; ohne Erforderlichkeit frei. -/
theorem beispiele_geheim :
    let z : Z7 := { geschaeftsgeheimnis := true, ueberwiegt := true }
    geheim { z7 := z, erforderlichUndVerhaeltnismaessig := true } = .geheim ∧
    geheim { z7 := z, erforderlichUndVerhaeltnismaessig := true, nurTeil := true } = .teilweise ∧
    geheim { z7 := { geschaeftsgeheimnis := true }, erforderlichUndVerhaeltnismaessig := true }
      = .frei ∧
    geheim { z7 := z } = .frei ∧
    geheim { nationaleSicherheit := true, erforderlichUndVerhaeltnismaessig := true } = .geheim ∧
    geheim { nationaleSicherheit := true, erforderlichUndVerhaeltnismaessig := true,
             gesetzlichAnderes := true } = .frei := by
  decide

/-- Beispiel (Datenschutz): Nicht öffentliche Daten mit schutzwürdigem Interesse tragen Z 7 lit a;
    sind sie allgemein verfügbar (etwa im Firmenbuch), nicht. -/
theorem beispiele_datenschutz :
    let privat : Grundrecht.Datum :=
      { schutzwuerdigesInteresse := true, allgemeinVerfuegbar := false, nichtRueckfuehrbar := false }
    let oeffentlich : Grundrecht.Datum := { privat with allgemeinVerfuegbar := true }
    geheim { z7 := { personenbezogen := some privat, ueberwiegt := true },
             erforderlichUndVerhaeltnismaessig := true } = .geheim ∧
    geheim { z7 := { personenbezogen := some oeffentlich, ueberwiegt := true },
             erforderlichUndVerhaeltnismaessig := true } = .frei := by
  decide

/-- Beispiel (Private): Ohne Grund nach § 6 ist die Information bei Gefahr für die Wettbewerbsfähigkeit
    trotzdem geheim (§ 13 Abs 2); ohne diese Gefahr frei. -/
theorem beispiele_privat :
    geheimPrivat {} true = .geheim ∧ geheimPrivat { nurTeil := true } true = .teilweise ∧
    geheimPrivat {} false = .frei := by
  decide

end AustrianLawLean.IFG.Geheimhaltung
