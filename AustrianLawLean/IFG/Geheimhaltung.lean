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
  (§ 13 Abs 2); wer nach § 6 geheim hält (oder eine offene Datenschutz-Wertung hat), ist es auch nach
  § 13 Abs 2 nicht `frei`, und der Wettbewerbsschutz macht die Information stets (zumindest teilweise)
  geheim (`wettbewerb_macht_geheim`).
* **Offene Datenschutz-Wertung (§ 6 Abs 1 Z 7 lit a mit § 1 Abs 1 DSG):** Bleibt das schutzwürdige
  Interesse in `DSG.Grundrecht.Datum` offen (`Grundrecht.interesseBesteht d = Wertung.offen`) und ist
  kein anderer Geheimhaltungsgrund erfüllt, aber `ueberwiegt` und `erforderlichUndVerhaeltnismaessig`
  bejaht (ohne `gesetzlichAnderes`), liefert `geheim` den eigenen Offen-Ausgang `Ergebnis.offen`, nie
  `Ergebnis.frei`. Verhaltenserhalt auf entschiedenen Eingaben, Monotonie, Bestimmtheitserhalt und
  Exaktheit sind bewiesen (`geheim_entschieden`, `geheim_monoton`, `geheim_bestimmt_bleibt`,
  `geheim_exakt`).

**Annahmen:** Die Tatbestände des § 6 Abs 1 Z 1 bis 6 und Z 7 lit b bis e sowie `ueberwiegt`,
`erforderlichUndVerhaeltnismaessig`, `gesetzlichAnderes`, `nurTeil` und `wettbewerb` (§ 13 Abs 2) sind
`Bool`-Parameter; ob sie vorliegen und ob die Interessenabwägung (§ 6 Abs 1 letzter Satz; „im überwiegenden
berechtigten Interesse eines anderen“ in Z 7) zugunsten der Geheimhaltung ausgeht, entscheidet der Aufrufer (das Modell rechnet die Abwägung
nicht). Nur Z 7 lit a (`Z7.personenbezogen`) trägt mit `DSG.Grundrecht.Datum` dreiwertige Wertungen
(`Grundlagen.Wertung.Wertung`, Voreinstellung `offen`) und wird über `Z7.interesseBetroffen`,
`Z7.erfuellt` und `Lage.grundVorhanden` dreiwertig nach Kleene bis zum Ausgang `Ergebnis.offen`
durchgereicht.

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
  z.ueberwiegt = z'.ueberwiegt

/-- Alle Wertungsfelder in `Z7` (nämlich das optionale `Grundrecht.Datum`) sind entschieden. -/
def Z7.entschieden (z : Z7) : Prop :=
  match z.personenbezogen with
  | none => True
  | some d => d.entschieden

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
    (Kleene-„und“). -/
def Z7.erfuellt (z : Z7) : Wertung :=
  Wertung.und z.interesseBetroffen (Wertung.ofBool z.ueberwiegt)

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
  l.erforderlichUndVerhaeltnismaessig = l'.erforderlichUndVerhaeltnismaessig ∧
  l.gesetzlichAnderes = l'.gesetzlichAnderes ∧
  l.nurTeil = l'.nurTeil

/-- Alle Wertungsfelder einer `Lage` sind entschieden. -/
def Lage.entschieden (l : Lage) : Prop := l.z7.entschieden

/-- Der Ausgang der Prüfung nach § 6. -/
inductive Ergebnis where
  /-- Kein Geheimhaltungsgrund: die Information ist zu veröffentlichen und auf Antrag zugänglich. -/
  | frei
  /-- Die ganze Information unterliegt der Geheimhaltung. -/
  | geheim
  /-- Nur ein Teil unterliegt der Geheimhaltung (§ 6 Abs 2). -/
  | teilweise
  /-- Eine entscheidungserhebliche Wertung nach § 6 Abs 1 Z 7 lit a IFG iVm § 1 Abs 1 DSG ist offen;
      weder Freigabe noch Geheimhaltung steht fest. -/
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
    ist nur dieser geheim (`teilweise`). Ist `l.grundVorhanden = Wertung.offen` (wegen offener Wertung in
    `DSG.Grundrecht.Datum`), bleibt das Ergebnis `Ergebnis.offen`, nie `Ergebnis.frei`. -/
def geheim (l : Lage) : Ergebnis :=
  if !l.erforderlichUndVerhaeltnismaessig || l.gesetzlichAnderes then .frei
  else match l.grundVorhanden with
    | .ja => if l.nurTeil then .teilweise else .geheim
    | .nein => .frei
    | .offen => .offen

/-- § 13 Abs 2 IFG: Für Private zusätzlich Geheimhaltung zur Abwehr einer Beeinträchtigung der
    Wettbewerbsfähigkeit (`wettbewerb`, Parameter: erforderlich). Ob der Wettbewerbsschutz nur einen Teil
    trifft, bestimmt wieder `nurTeil`. Bei `wettbewerb = true` steht die Geheimhaltung auch bei offenem
    §-6-Tatbestand fest. -/
def geheimPrivat (l : Lage) (wettbewerb : Bool) : Ergebnis :=
  if wettbewerb then (if l.nurTeil then .teilweise else .geheim) else geheim l

/-- Befund: Ohne einen Tatbestand (`grundVorhanden = Wertung.nein`) ist die Information frei
    (VwGH Ra 2026/09/0019). -/
theorem ohne_grund_keine_geheimhaltung (l : Lage) (h : l.grundVorhanden = .nein) :
    geheim l = .frei := by
  unfold geheim
  split
  · rfl
  · simp [h]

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
  rw [h]
  split
  · decide
  · cases l.grundVorhanden <;> decide

/-- Befund: Allgemein verfügbare personenbezogene Daten tragen allein keinen Geheimhaltungsgrund nach
    Z 7 lit a (§ 1 Abs 1 Satz 2 DSG), auch wenn die übrigen Felder von `Grundrecht.Datum` offen sind. -/
theorem allgemein_verfuegbare_daten_kein_grund (d : Grundrecht.Datum) (h : d.allgemeinVerfuegbar = .ja) :
    ({ personenbezogen := some d, ueberwiegt := true } : Z7).erfuellt = .nein := by
  have hi : Grundrecht.interesseBesteht d = .nein := by
    unfold Grundrecht.interesseBesteht
    rw [h]
    cases d.schutzwuerdigesInteresse <;> cases d.nichtRueckfuehrbar <;> rfl
  simp [Z7.erfuellt, Z7.interesseBetroffen, hi, Wertung.ofBool, Wertung.oder, Wertung.und]

/-- Befund: Wer nach § 6 geheim hält (oder eine offene Datenschutz-Wertung hat), ist als Privater
    (§ 13 Abs 2) nie `frei`. -/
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

/-! ### Verhaltenserhalt, Monotonie und Exaktheit (AP 177) -/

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
  rw [← hu]
  exact Wertung.und_mono hi (Wertung.verfeinert_refl _)

/-- **Satz (Monotonie, `Lage.grundVorhanden`).** -/
theorem Lage.grundVorhanden_monoton {l l' : Lage} (h : l.Verfeinert l') :
    Wertung.Verfeinert l.grundVorhanden l'.grundVorhanden := by
  obtain ⟨h1, h2, h3, h4, h5, h6, hz7, _, _, _⟩ := h
  unfold Lage.grundVorhanden
  rw [← h1, ← h2, ← h3, ← h4, ← h5, ← h6]
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) (Z7.erfuellt_monoton hz7)

/-- **Satz (Verhaltenserhalt, `geheim`):** Bei entschiedenen Wertungsfeldern in `Lage` liefert `geheim`
    nie `Ergebnis.offen` und stimmt exakt mit der Bool-Logik (`interesseBesteht d == .ja`) überein. -/
theorem geheim_entschieden (l : Lage) (he : l.entschieden) :
    geheim l ≠ .offen ∧
    geheim l =
      (if (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung || l.oeffentlicheOrdnung
          || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden
          || (((match l.z7.personenbezogen with
                | none => false
                | some d => Grundrecht.interesseBesteht d == .ja)
               || l.z7.geschaeftsgeheimnis || l.z7.bankgeheimnis || l.z7.redaktionsgeheimnis
               || l.z7.geistigesEigentum) && l.z7.ueberwiegt))
          && l.erforderlichUndVerhaeltnismaessig && !l.gesetzlichAnderes
       then (if l.nurTeil then .teilweise else .geheim)
       else .frei) := by
  have hp : (match l.z7.personenbezogen with
      | none => Wertung.nein
      | some d => Grundrecht.interesseBesteht d) =
      Wertung.ofBool (match l.z7.personenbezogen with
        | none => false
        | some d => Grundrecht.interesseBesteht d == .ja) := by
    unfold Lage.entschieden Z7.entschieden at he
    cases hpb : l.z7.personenbezogen with
    | none => rfl
    | some d =>
        rw [hpb] at he
        obtain ⟨hs, ha, hn⟩ := he
        unfold Grundrecht.interesseBesteht
        dsimp only
        cases h1 : d.schutzwuerdigesInteresse <;> cases h2 : d.allgemeinVerfuegbar <;>
          cases h3 : d.nichtRueckfuehrbar
        all_goals (try (simp_all; done))
        all_goals rfl
  have hgv : l.grundVorhanden =
      Wertung.ofBool (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung
        || l.oeffentlicheOrdnung || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden
        || (((match l.z7.personenbezogen with
              | none => false
              | some d => Grundrecht.interesseBesteht d == .ja)
             || l.z7.geschaeftsgeheimnis || l.z7.bankgeheimnis || l.z7.redaktionsgeheimnis
             || l.z7.geistigesEigentum) && l.z7.ueberwiegt)) := by
    unfold Lage.grundVorhanden Z7.erfuellt Z7.interesseBetroffen
    rw [hp, (Wertung.bool_vertraeglich _ _).2.1, (Wertung.bool_vertraeglich _ _).1,
        (Wertung.bool_vertraeglich _ _).2.1]
    simp only [Bool.or_assoc]
  unfold geheim
  rw [hgv]
  cases l.erforderlichUndVerhaeltnismaessig <;> cases l.gesetzlichAnderes <;>
    cases (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung || l.oeffentlicheOrdnung
      || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden
      || (((match l.z7.personenbezogen with
            | none => false
            | some d => Grundrecht.interesseBesteht d == .ja)
           || l.z7.geschaeftsgeheimnis || l.z7.bankgeheimnis || l.z7.redaktionsgeheimnis
           || l.z7.geistigesEigentum) && l.z7.ueberwiegt)) <;>
    cases l.nurTeil <;> simp [Wertung.ofBool]

/-- **Satz (Monotonie, `geheim`):** Verfeinert `l'` die Lage `l`, verfeinert `geheim l'` das Ergebnis
    `geheim l`. -/
theorem geheim_monoton {l l' : Lage} (h : l.Verfeinert l') :
    Ergebnis.Verfeinert (geheim l) (geheim l') := by
  have hgv := Lage.grundVorhanden_monoton h
  obtain ⟨_, _, _, _, _, _, _, herf, hges, hteil⟩ := h
  unfold geheim
  rw [← herf, ← hges, ← hteil]
  cases (!l.erforderlichUndVerhaeltnismaessig || l.gesetzlichAnderes)
  · simp only [Bool.false_eq_true, ↓reduceIte]
    cases h1 : l.grundVorhanden <;> cases h2 : l'.grundVorhanden <;>
      simp_all [Ergebnis.Verfeinert, Wertung.Verfeinert]
  · simp [Ergebnis.Verfeinert]

/-- **Satz (bestimmt bleibt bestimmt, `geheim`):** Steht `geheim l` fest (`≠ Ergebnis.offen`), ändert
    keine Verfeinerung der DSG-Wertungen das Ergebnis. -/
theorem geheim_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l') (hb : geheim l ≠ .offen) :
    geheim l' = geheim l := by
  rcases geheim_monoton h with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-- **Satz (Exaktheit, `geheim`):** Liefert `geheim l` den Ausgang `Ergebnis.offen`, existieren zwei
    vollständig entschiedene Verfeinerungen `l1` und `l2` mit verschiedenen bestimmten Ergebnissen
    (`geheim`/`teilweise` einerseits und `frei` andererseits). -/
theorem geheim_exakt (l : Lage) (ho : geheim l = .offen) :
    ∃ l1 l2 : Lage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ l1.entschieden ∧ l2.entschieden ∧
      geheim l1 = (if l.nurTeil then .teilweise else .geheim) ∧ geheim l2 = .frei := by
  have hcond : l.erforderlichUndVerhaeltnismaessig = true ∧ l.gesetzlichAnderes = false ∧
      l.grundVorhanden = .offen := by
    unfold geheim at ho
    cases herf : l.erforderlichUndVerhaeltnismaessig <;> cases hges : l.gesetzlichAnderes <;>
      simp_all
    cases hgv : l.grundVorhanden <;> simp_all
    cases hnt : l.nurTeil <;> simp [hnt] at ho
  obtain ⟨herf, hges, hgv⟩ := hcond
  have hparts : (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung || l.oeffentlicheOrdnung
        || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden) = false ∧
      l.z7.ueberwiegt = true ∧
      (l.z7.geschaeftsgeheimnis || l.z7.bankgeheimnis || l.z7.redaktionsgeheimnis
        || l.z7.geistigesEigentum) = false ∧
      (match l.z7.personenbezogen with
        | none => Wertung.nein
        | some d => Grundrecht.interesseBesteht d) = .offen := by
    unfold Lage.grundVorhanden Z7.erfuellt Z7.interesseBetroffen at hgv
    cases hb1 : (l.aussenpolitik || l.nationaleSicherheit || l.landesverteidigung || l.oeffentlicheOrdnung
        || l.entscheidungsvorbereitung || l.wirtschaftlicherSchaden) <;>
      cases hu : l.z7.ueberwiegt <;>
      cases hb2 : (l.z7.geschaeftsgeheimnis || l.z7.bankgeheimnis || l.z7.redaktionsgeheimnis
        || l.z7.geistigesEigentum) <;>
      cases hp : (match l.z7.personenbezogen with
        | none => Wertung.nein
        | some d => Grundrecht.interesseBesteht d) <;>
      simp_all [Wertung.ofBool, Wertung.oder, Wertung.und]
  obtain ⟨hb1, hu, hb2, hp⟩ := hparts
  cases hpb : l.z7.personenbezogen with
  | none => rw [hpb] at hp; cases hp
  | some d =>
      rw [hpb] at hp
      obtain ⟨d1, d2, hd1, hd2, he1, he2, hi1, hi2⟩ := Grundrecht.interesseBesteht_exakt d hp
      let l1 : Lage := { l with z7 := { l.z7 with personenbezogen := some d1 } }
      let l2 : Lage := { l with z7 := { l.z7 with personenbezogen := some d2 } }
      refine ⟨l1, l2,
        ⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨by simp [l1, hpb]; exact hd1, rfl, rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl⟩,
        ⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨by simp [l2, hpb]; exact hd2, rfl, rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl⟩,
        he1, he2, ?_, ?_⟩
      · have hgv1 : l1.grundVorhanden = .ja := by
          unfold Lage.grundVorhanden Z7.erfuellt Z7.interesseBetroffen
          simp [l1, hb1, hu, hb2, hi1, Wertung.ofBool, Wertung.oder, Wertung.und]
        unfold geheim
        rw [hgv1]
        simp [l1, herf, hges]
      · have hgv2 : l2.grundVorhanden = .nein := by
          unfold Lage.grundVorhanden Z7.erfuellt Z7.interesseBetroffen
          simp [l2, hb1, hu, hb2, hi2, Wertung.ofBool, Wertung.oder, Wertung.und]
        unfold geheim
        rw [hgv2]
        simp [l2, herf, hges]

/-- **Satz (Monotonie, `geheimPrivat`).** -/
theorem geheimPrivat_monoton {l l' : Lage} (h : l.Verfeinert l') (w : Bool) :
    Ergebnis.Verfeinert (geheimPrivat l w) (geheimPrivat l' w) := by
  unfold geheimPrivat
  cases w
  · exact geheim_monoton h
  · obtain ⟨_, _, _, _, _, _, _, _, _, hteil⟩ := h
    simp [hteil, Ergebnis.Verfeinert]

/-- **Satz (bestimmt bleibt bestimmt, `geheimPrivat`).** -/
theorem geheimPrivat_bestimmt_bleibt {l l' : Lage} (h : l.Verfeinert l') (w : Bool)
    (hb : geheimPrivat l w ≠ .offen) : geheimPrivat l' w = geheimPrivat l w := by
  rcases geheimPrivat_monoton h w with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-- **Satz (Exaktheit, `geheimPrivat`).** -/
theorem geheimPrivat_exakt (l : Lage) (w : Bool) (ho : geheimPrivat l w = .offen) :
    ∃ l1 l2 : Lage, l.Verfeinert l1 ∧ l.Verfeinert l2 ∧ l1.entschieden ∧ l2.entschieden ∧
      geheimPrivat l1 w = (if l.nurTeil then .teilweise else .geheim) ∧ geheimPrivat l2 w = .frei := by
  cases w
  · exact geheim_exakt l ho
  · unfold geheimPrivat at ho
    cases h : l.nurTeil <;> simp [h] at ho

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

/-- Beispiel (Datenschutz, alle Ausgänge einschließlich `Ergebnis.offen`): Nicht öffentliche Daten mit
    schutzwürdigem Interesse tragen Z 7 lit a; sind sie allgemein verfügbar (etwa im Firmenbuch), nicht;
    bleiben alle Felder von `Grundrecht.Datum` offen (`some {}`) oder nur `schutzwuerdigesInteresse` offen
    (sonst `nein`), liefert `geheim` ehrlich `Ergebnis.offen`, nie `Ergebnis.frei`. -/
theorem beispiele_datenschutz :
    let privat : Grundrecht.Datum :=
      { schutzwuerdigesInteresse := .ja, allgemeinVerfuegbar := .nein, nichtRueckfuehrbar := .nein }
    let oeffentlich : Grundrecht.Datum := { privat with allgemeinVerfuegbar := .ja }
    let offenInteresse : Grundrecht.Datum := { privat with schutzwuerdigesInteresse := .offen }
    geheim { z7 := { personenbezogen := some privat, ueberwiegt := true },
             erforderlichUndVerhaeltnismaessig := true } = .geheim ∧
    geheim { z7 := { personenbezogen := some oeffentlich, ueberwiegt := true },
             erforderlichUndVerhaeltnismaessig := true } = .frei ∧
    geheim { z7 := { personenbezogen := some {}, ueberwiegt := true },
             erforderlichUndVerhaeltnismaessig := true } = .offen ∧
    geheim { z7 := { personenbezogen := some offenInteresse, ueberwiegt := true },
             erforderlichUndVerhaeltnismaessig := true } = .offen := by
  decide

/-- Beispiel (Private): Ohne Grund nach § 6 ist die Information bei Gefahr für die Wettbewerbsfähigkeit
    trotzdem geheim (§ 13 Abs 2); ohne diese Gefahr frei. -/
theorem beispiele_privat :
    geheimPrivat {} true = .geheim ∧ geheimPrivat { nurTeil := true } true = .teilweise ∧
    geheimPrivat {} false = .frei := by
  decide

end AustrianLawLean.IFG.Geheimhaltung
