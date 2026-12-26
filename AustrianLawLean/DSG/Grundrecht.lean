import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende

/-!
# Datenschutzgesetz: Grundrecht auf Datenschutz und Beschwerde (§ 1 und § 24 DSG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. DSG Art. 1 § 1 (`NOR40139563`), Art. 2 § 24
(`NOR40262693`). Art. 2 § 4 (`NOR40212006`, Fassung am 26. Dezember 2026).

**Rang:** Art. 1 § 1 DSG trägt im RIS-Wortlaut die Überschrift „Artikel 1 (Verfassungsbestimmung)
Grundrecht auf Datenschutz“ (`NOR40139563`, Verfassungsbestimmung); Art. 2 § 24 DSG (`NOR40262693`)
trägt keine Verfassungsbestimmungs-Kennzeichnung (einfaches Bundesgesetz).

Zitate:
* **§ 1 Abs 1 DSG:** „Jedermann hat, insbesondere auch im Hinblick auf die Achtung seines Privat-
  und Familienlebens, Anspruch auf Geheimhaltung der ihn betreffenden personenbezogenen Daten, soweit
  ein schutzwürdiges Interesse daran besteht. Das Bestehen eines solchen Interesses ist
  ausgeschlossen, wenn Daten infolge ihrer allgemeinen Verfügbarkeit oder wegen ihrer mangelnden
  Rückführbarkeit auf den Betroffenen einem Geheimhaltungsanspruch nicht zugänglich sind.“
* **§ 1 Abs 2 DSG:** „Soweit die Verwendung von personenbezogenen Daten nicht im lebenswichtigen
  Interesse des Betroffenen oder mit seiner Zustimmung erfolgt, sind Beschränkungen des Anspruchs
  auf Geheimhaltung nur zur Wahrung überwiegender berechtigter Interessen eines anderen zulässig,
  und zwar bei Eingriffen einer staatlichen Behörde nur auf Grund von Gesetzen, die aus den in
  Art. 8 Abs. 2 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten
  (EMRK), BGBl. Nr. 210/1958, genannten Gründen notwendig sind. Derartige Gesetze dürfen die
  Verwendung von Daten, die ihrer Art nach besonders schutzwürdig sind, nur zur Wahrung wichtiger
  öffentlicher Interessen vorsehen und müssen gleichzeitig angemessene Garantien für den Schutz der
  Geheimhaltungsinteressen der Betroffenen festlegen. Auch im Falle zulässiger Beschränkungen darf
  der Eingriff in das Grundrecht jeweils nur in der gelindesten, zum Ziel führenden Art
  vorgenommen werden.“
* **§ 1 Abs 3 DSG:** „Jedermann hat, soweit ihn betreffende personenbezogene Daten zur
  automationsunterstützten Verarbeitung oder zur Verarbeitung in manuell, dh. ohne
  Automationsunterstützung geführten Dateien bestimmt sind, nach Maßgabe gesetzlicher Bestimmungen
  1. das Recht auf Auskunft darüber, wer welche Daten über ihn verarbeitet, woher die Daten
  stammen, und wozu sie verwendet werden, insbesondere auch, an wen sie übermittelt werden; 2. das
  Recht auf Richtigstellung unrichtiger Daten und das Recht auf Löschung unzulässigerweise
  verarbeiteter Daten.“
* **§ 24 Abs 1 Satz 1 DSG:** „Jede betroffene Person hat das Recht auf Beschwerde bei der
  Datenschutzbehörde, wenn sie der Ansicht ist, dass die Verarbeitung der sie betreffenden
  personenbezogenen Daten gegen die DSGVO oder gegen § 1 oder Artikel 2 1. Hauptstück verstößt.“
* **§ 24 Abs 4 DSG:** „Der Anspruch auf Behandlung einer Beschwerde erlischt, wenn der Einschreiter
  sie nicht binnen eines Jahres, nachdem er Kenntnis von dem beschwerenden Ereignis erlangt hat,
  längstens aber binnen drei Jahren, nachdem das Ereignis behaupteter Maßen stattgefunden hat,
  einbringt. Verspätete Beschwerden sind zurückzuweisen.“
* **§ 24 Abs 7 DSG:** „Der Beschwerdeführer wird von der Datenschutzbehörde innerhalb von drei
  Monaten ab Einbringung der Beschwerde über den Stand und das Ergebnis der Ermittlung
  unterrichtet.“
* **§ 24 Abs 8 DSG:** „Jede betroffene Person kann das Bundesverwaltungsgericht befassen, wenn die
  Datenschutzbehörde sich nicht mit der Beschwerde befasst oder die betroffene Person nicht
  innerhalb von drei Monaten über den Stand oder das Ergebnis der erhobenen Beschwerde in Kenntnis
  gesetzt hat.“

* **Art. 2 § 4 Abs 4 DSG** (`NOR40212006`): „Bei einem Angebot von Diensten der Informationsgesellschaft, das einem Kind direkt
  gemacht wird, ist die Einwilligung gemäß Art. 6 Abs. 1 lit. a DSGVO zur Verarbeitung der personenbezogenen Daten des Kindes
  rechtmäßig, wenn das Kind das vierzehnte Lebensjahr vollendet hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DSG §24" --gericht Vwgh`.
* **VwGH Ra 2021/04/0009** (ECLI:AT:VWGH:2026:RA2021040009.L01, DSG § 24 Abs 4), im Wortlaut: »§ 24
  Abs. 4 DSG stellt für den Beginn der Präklusionsfrist darauf ab, wann der Beschwerdeführer Kenntnis
  vom beschwerenden Ereignis erlangt hat. Das beschwerende Ereignis in Zusammenhang mit einer
  Verletzung im Recht auf Löschung ist die Kenntnis von der Weigerung, dem Löschungsbegehren
  nachzukommen.« Das Modell macht daraus nichts Eigenes: Der Aufrufer setzt den Zeitpunkt des
  beschwerenden Ereignisses ein (bei einem Löschungsbegehren also die Ablehnung).
* **VwGH Ra 2024/04/0586** (ECLI:AT:VWGH:2026:RA2024040586.L05, DSG § 1 Abs 1, § 24 Abs 5 und 6), im Wortlaut: »Die Geltendmachung einer Verletzung im Recht auf Geheimhaltung ist nicht auf eine
  Handlung des Verantwortlichen ausgerichtet.« (Nicht modelliert: § 24 Abs 5 und 6.)

## Befunde

* **Ohne schutzwürdiges Interesse kein Geheimhaltungsanspruch
  (`allgemein_verfuegbar_kein_anspruch`):** Sind Daten allgemein verfügbar, besteht nach Abs 1 Satz 2
  kein schutzwürdiges Interesse, auch wenn man es sonst behaupten würde.
* **Eine Behörde braucht ein Gesetz (`behoerde_braucht_gesetz`):** Greift eine staatliche Behörde
  ohne Zustimmung und ohne lebenswichtiges Interesse ein, ist der Eingriff ohne Gesetz nach Art 8
  Abs 2 EMRK nie zulässig, auch nicht bei überwiegendem Interesse und gelindestem Mittel.
* **Zustimmung und lebenswichtiges Interesse stehen außerhalb der Beschränkungen
  (`zustimmung_genuegt`, `beschraenkung_ohne_gelindestes_mittel_unzulaessig`):** Abs 2 Satz 1 regelt
  „Beschränkungen“ für den Fall, dass die Verwendung nicht im lebenswichtigen Interesse oder mit
  Zustimmung erfolgt; Satz 3 („Auch im Falle zulässiger Beschränkungen“) knüpft an diese
  Beschränkungen an. **Lesart (Wortlaut, keine Judikatur):** Das Modell verlangt das gelindeste Mittel
  daher nur auf dem Weg der Beschränkung (überwiegendes Interesse eines anderen), nicht bei
  Zustimmung oder lebenswichtigem Interesse. Die Abfragen `ris.py judikatur "DSG §1"` bei VfGH und
  VwGH ergaben dazu keinen Rechtssatz. Ob Satz 3 auch bei Zustimmung gilt, ist offen; das Modell
  sagt dazu nichts anderes als der Wortlaut.
* **Beschwerdefrist: ein Jahr ab Kenntnis, höchstens drei Jahre ab Ereignis
  (`beschwerde_hoechstens_drei_jahre`, `spaete_kenntnis_hilft_nur_bis_zur_dreijahresfrist`):** Wer
  erst 30 Monate nach dem Ereignis davon erfährt, hat nur mehr sechs Monate. Ist die Zeitfolge
  unmöglich (Kenntnis vor dem Ereignis, Einbringung vor der Kenntnis), liefert das Modell `none`
  statt „rechtzeitig“ (`beschwerde_unmoegliche_zeitfolge`).
* **Untätigkeit der Datenschutzbehörde (`bvwg_ab_vier_monaten`, `bvwg_ab_vier_monaten_monoton`):**
  Nach Ablauf von drei Monaten ohne Unterrichtung (in Kalendertagen; an freien Tagen offen) steht der Weg zum
  Bundesverwaltungsgericht offen. Vorher rechnete die Funktion ganze Monate und verneinte das noch drei Monate und
  zwanzig Tage nach der Beschwerde; je länger die Behörde nicht unterrichtet, desto eher, nie umgekehrt.

**Annahmen:** (1) § 24 Abs 4 und 8 rechnen in Kalendertagen (`beschwerdeRechtzeitig`, `bvwgAnrufbar`); bei Abs 4 rückt ein
freier letzter Tag (§ 33 Abs 2 AVG bzw. Art 5 EuFrÜb), Postlauf und das COVID-19-Verwaltungsverfahrensrecht von März und April
2020 sind nicht gerechnet. (2) Das schutzwürdige Interesse, allgemeine
Verfügbarkeit, mangelnde Rückführbarkeit sowie die Eingriffsrechtfertigungen des § 1 Abs 2 (lebenswichtiges
Interesse, Zustimmung, überwiegendes berechtigtes Interesse, Gesetz nach Art 8 Abs 2 EMRK, besonders
schutzwürdige Daten, wichtiges öffentliches Interesse mit Garantien, gelindestes Mittel) sind dreiwertige
Wertungsfelder (`Grundlagen.Wertung.Wertung`, Voreinstellung `offen`).

## Wertungen (AP 177)

Die zehn Wertungsfelder in `Datum` (3) und `Eingriff` (7) sind als `Grundlagen.Wertung.Wertung`
(`ja`, `nein`, `offen`) mit Voreinstellung `offen` modelliert:
* `Datum.schutzwuerdigesInteresse` (§ 1 Abs 1 Satz 1: unbestimmter Rechtsbegriff),
  `Datum.allgemeinVerfuegbar` und `Datum.nichtRueckfuehrbar` (§ 1 Abs 1 Satz 2: Ausschlussgründe mit
  wertender Abgrenzung, etwa zur allgemeinen Verfügbarkeit und Rückführbarkeit öffentlicher Register).
* `Eingriff.lebenswichtigesInteresse`, `Eingriff.zustimmung`, `Eingriff.ueberwiegendesInteresseEinesAnderen`,
  `Eingriff.gesetzNachArt8Emrk`, `Eingriff.besondersSchutzwuerdigeDaten`,
  `Eingriff.wichtigesOeffentlichesInteresseMitGarantien` und `Eingriff.gelindestesMittel` (§ 1 Abs 2
  Satz 1 bis 3 DSG).

Das Modul verwendet dieselbe dreiwertige Grundlage (`Wertung` mit Voreinstellung `offen`) wie
`DSG.Beschraenkung`, bildet aber zusätzlich Private als Eingreifer, die Ausschlussgründe des § 1 Abs 1
Satz 2 sowie besonders schutzwürdige Daten und Garantien (§ 1 Abs 2 Satz 2) ab. An der Zustimmungsprüfung stimmen beide überein: `DSG.Beschraenkung.Lage.istBeschraenkung` ist seit AP 208 (Issue #752) dreiwertig, eine offene
`zustimmung` gibt dort den Ausgang `DSG.Beschraenkung.Ergebnis.offenBeschraenkung` (vorher wurde sie wie fehlende Zustimmung
behandelt, bei Verfeinerung auf `zustimmung = ja` kippte `verletzt` zu `keinEingriff`). `DSG.Grundrecht` wertet alle Verknüpfungen streng monoton
nach Kleene aus: `interesseBesteht` und `verwendungZulaessig` liefern `Grundlagen.Wertung.Wertung`,
`beurteile` hat den eigenen Offen-Ausgang `Beurteilung.offen` (ein offenes Ergebnis wirkt nie wie
`zulaessig`, `unzulaessig` oder `keinGeheimhaltungsanspruch`). Für Aufrufer, die nur fragen, ob die
Verwendung insgesamt datenschutzrechtlich zulässig ist (ohne zwischen fehlendem Geheimhaltungsanspruch
und zulässiger Beschränkung zu unterscheiden, etwa `LFG.Betrieb.aufnahme`), steht die exakte
Kleene-Funktion `verwendungZulaessig` bereit: Ist die Beschränkung schon feststehend zulässig (etwa bei
`zustimmung = ja`), liefert sie `ja`, auch wenn `interesseBesteht d` offen bleibt. Verhaltenserhalt auf
entschiedenen Eingaben, Kleene-Monotonie, Bestimmtheitserhalt und Exaktheit (zwei verschiedene
entschiedene Verfeinerungen für jedes `offen`) sind bewiesen (`interesseBesteht_entschieden`,
`interesseBesteht_monoton`, `interesseBesteht_exakt`, `Eingriff.beschraenkungZulaessig_entschieden`,
`Eingriff.beschraenkungZulaessig_monoton`, `Eingriff.beschraenkungZulaessig_exakt`,
`verwendungZulaessig_entschieden`, `verwendungZulaessig_monoton`,
`verwendungZulaessig_bestimmt_bleibt`, `verwendungZulaessig_exakt`,
`verwendungZulaessig_konsistent_beurteile`, `beurteile_entschieden`, `beurteile_monoton`,
`beurteile_bestimmt_bleibt`, `beurteile_exakt`).

**Verbleibende `Bool`-Parameter und ihre Einordnung (Offenlegung nach AGENTS.md 3.2):**
* `bvwgAnrufbar`: `behoerdeBefasstSich : Bool` (Verfahrenstatsache ohne Voreinstellung zu § 24 Abs 8 DSG:
  ob sich die Datenschutzbehörde mit der Beschwerde befasst).
* `Eingriff.eingreifer : Eingreifer` (strukturelle Rolle: privat oder staatliche Behörde).

* **Einwilligung des Kindes in Online-Dienste (`dienste_ab_14`):** Bei einem Dienst, der sich direkt an ein Kind richtet, genügt
  ab vollendetem 14. Lebensjahr die eigene Einwilligung (§ 4 Abs 4). Unter 14 sagt Abs 4 nichts über die Einwilligung der
  Erziehungsberechtigten; das bleibt außen.

## Nicht modelliert

* Welche Daten „besonders schutzwürdig“ sind (Art 9 DSGVO), die Abwägung selbst, § 1 Abs 3 und 4
  (Rechte auf Auskunft, Richtigstellung, Löschung „nach Maßgabe gesetzlicher Bestimmungen“, siehe
  `DSGVO/Betroffenenrechte.lean`).
* Der Inhalt der Beschwerde (§ 24 Abs 2 und 3), die Entscheidung (Abs 5), die nachträgliche
  Beseitigung (Abs 6), die Entscheidungsfrist (Abs 10), das Parlamentarische Datenschutzkomitee
  (§ 35f) und die Rechtsfolgen von Verletzungen (Schadenersatz, Geldbußen).
* Beschwerde bei Verarbeitung durch Gerichte oder Datenschutz im Strafverfahren (Art 2 DSG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1, § 4 Abs 4, § 24 DSG, VwGH Ra 2021/04/0009 | `behoerde_braucht_gesetz`, `beschwerde_hoechstens_drei_jahre`, `bvwg_ab_vier_monaten_monoton`

namespace AustrianLawLean.DSG.Grundrecht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (entscheideWertung entscheideWertung_verfeinert
  entscheideWertung_ne_offen entscheideWertung_und_ja entscheideWertung_und_nein entscheideWertung_oder_ja
  entscheideWertung_oder_nein entscheideWertung_nicht_ja entscheideWertung_nicht_nein)

/-! ## § 1 Abs 1 und 2: Geheimhaltungsanspruch und Beschränkung -/

/-- Sachlage zu § 1 Abs 1 DSG (alle drei Wertungsfelder mit Voreinstellung `Wertung.offen`, AP 177). -/
structure Datum where
  /-- Parameter: Besteht (abgesehen von Satz 2) ein schutzwürdiges Interesse an der Geheimhaltung
      (§ 1 Abs 1 Satz 1, unbestimmter Rechtsbegriff; Wertung, Voreinstellung `Wertung.offen`)? -/
  schutzwuerdigesInteresse : Wertung := .offen
  /-- § 1 Abs 1 Satz 2: Die Daten sind infolge ihrer allgemeinen Verfügbarkeit einem
      Geheimhaltungsanspruch nicht zugänglich (Wertung, Voreinstellung `Wertung.offen`). -/
  allgemeinVerfuegbar : Wertung := .offen
  /-- § 1 Abs 1 Satz 2: Die Daten sind wegen mangelnder Rückführbarkeit auf den Betroffenen einem
      Geheimhaltungsanspruch nicht zugänglich (Wertung, Voreinstellung `Wertung.offen`). -/
  nichtRueckfuehrbar : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Datum`: verfeinert alle drei Wertungsfelder komponentenweise. -/
def Datum.Verfeinert (d d' : Datum) : Prop :=
  Wertung.Verfeinert d.schutzwuerdigesInteresse d'.schutzwuerdigesInteresse ∧
  Wertung.Verfeinert d.allgemeinVerfuegbar d'.allgemeinVerfuegbar ∧
  Wertung.Verfeinert d.nichtRueckfuehrbar d'.nichtRueckfuehrbar

/-- Alle Wertungsfelder eines `Datum` sind entschieden. -/
def Datum.entschieden (d : Datum) : Prop :=
  d.schutzwuerdigesInteresse ≠ .offen ∧
  d.allgemeinVerfuegbar ≠ .offen ∧
  d.nichtRueckfuehrbar ≠ .offen

/-- § 1 Abs 1: Ein Anspruch auf Geheimhaltung besteht, soweit ein schutzwürdiges Interesse besteht;
    nach Satz 2 ist das Interesse bei allgemeiner Verfügbarkeit oder mangelnder Rückführbarkeit
    ausgeschlossen (Kleene-Verknüpfung, AP 177). Schon ein `Wertung.ja` bei `allgemeinVerfuegbar` oder
    `nichtRueckfuehrbar` oder ein `Wertung.nein` bei `schutzwuerdigesInteresse` ergibt `Wertung.nein`,
    auch wenn die übrigen Felder offen sind. -/
def interesseBesteht (d : Datum) : Wertung :=
  Wertung.und d.schutzwuerdigesInteresse
    (Wertung.und (Wertung.nicht d.allgemeinVerfuegbar) (Wertung.nicht d.nichtRueckfuehrbar))

/-- Wer greift in das Geheimhaltungsinteresse ein? (§ 1 Abs 2 Satz 1: „bei Eingriffen einer
    staatlichen Behörde nur auf Grund von Gesetzen“.) -/
inductive Eingreifer where
  /-- Ein anderer als eine staatliche Behörde (Private, Unternehmen). -/
  | privat
  /-- Eine staatliche Behörde. -/
  | behoerde
  deriving DecidableEq, Repr

/-- Sachlage zu § 1 Abs 2 DSG (alle sieben Wertungsfelder mit Voreinstellung `Wertung.offen`, AP 177). -/
structure Eingriff where
  /-- Wer verwendet die Daten? -/
  eingreifer : Eingreifer
  /-- § 1 Abs 2 Satz 1: Die Verwendung liegt im lebenswichtigen Interesse des Betroffenen
      (Wertung, Voreinstellung `Wertung.offen`). -/
  lebenswichtigesInteresse : Wertung := .offen
  /-- § 1 Abs 2 Satz 1: Die Verwendung erfolgt mit Zustimmung des Betroffenen
      (Wertung, Voreinstellung `Wertung.offen`). -/
  zustimmung : Wertung := .offen
  /-- Parameter: Die Beschränkung dient der Wahrung überwiegender berechtigter Interessen eines
      anderen (Abwägung, unbestimmter Rechtsbegriff; Wertung, Voreinstellung `Wertung.offen`). -/
  ueberwiegendesInteresseEinesAnderen : Wertung := .offen
  /-- § 1 Abs 2 Satz 1: Bei einer Behörde besteht ein Gesetz, das aus den in Art 8 Abs 2 EMRK
      genannten Gründen notwendig ist (Wertung, Voreinstellung `Wertung.offen`). -/
  gesetzNachArt8Emrk : Wertung := .offen
  /-- § 1 Abs 2 Satz 2: Es geht um Daten, die ihrer Art nach besonders schutzwürdig sind
      (Wertung, Voreinstellung `Wertung.offen`). -/
  besondersSchutzwuerdigeDaten : Wertung := .offen
  /-- § 1 Abs 2 Satz 2: Das Gesetz dient wichtigen öffentlichen Interessen und legt angemessene
      Garantien fest (Wertung, Voreinstellung `Wertung.offen`). -/
  wichtigesOeffentlichesInteresseMitGarantien : Wertung := .offen
  /-- § 1 Abs 2 Satz 3: Der Eingriff erfolgt in der gelindesten, zum Ziel führenden Art
      (Wertung, Voreinstellung `Wertung.offen`). -/
  gelindestesMittel : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Eingriff`: `eingreifer` bleibt gleich, alle sieben Wertungsfelder werden
    komponentenweise verfeinert. -/
def Eingriff.Verfeinert (e e' : Eingriff) : Prop :=
  e.eingreifer = e'.eingreifer ∧
  Wertung.Verfeinert e.lebenswichtigesInteresse e'.lebenswichtigesInteresse ∧
  Wertung.Verfeinert e.zustimmung e'.zustimmung ∧
  Wertung.Verfeinert e.ueberwiegendesInteresseEinesAnderen e'.ueberwiegendesInteresseEinesAnderen ∧
  Wertung.Verfeinert e.gesetzNachArt8Emrk e'.gesetzNachArt8Emrk ∧
  Wertung.Verfeinert e.besondersSchutzwuerdigeDaten e'.besondersSchutzwuerdigeDaten ∧
  Wertung.Verfeinert e.wichtigesOeffentlichesInteresseMitGarantien e'.wichtigesOeffentlichesInteresseMitGarantien ∧
  Wertung.Verfeinert e.gelindestesMittel e'.gelindestesMittel

/-- Alle sieben Wertungsfelder eines `Eingriff` sind entschieden. -/
def Eingriff.entschieden (e : Eingriff) : Prop :=
  e.lebenswichtigesInteresse ≠ .offen ∧
  e.zustimmung ≠ .offen ∧
  e.ueberwiegendesInteresseEinesAnderen ≠ .offen ∧
  e.gesetzNachArt8Emrk ≠ .offen ∧
  e.besondersSchutzwuerdigeDaten ≠ .offen ∧
  e.wichtigesOeffentlichesInteresseMitGarantien ≠ .offen ∧
  e.gelindestesMittel ≠ .offen

/-- § 1 Abs 2 Satz 1 und 2 DSG: Gesetzliche Grundlage für behördliche Beschränkungen (bei Privaten
    entfällt das Gesetzeserfordernis: `Wertung.ja`). -/
def Eingriff.gesetzGrundlageOk (e : Eingriff) : Wertung :=
  match e.eingreifer with
  | .privat => .ja
  | .behoerde =>
      Wertung.und e.gesetzNachArt8Emrk
        (Wertung.oder (Wertung.nicht e.besondersSchutzwuerdigeDaten)
          e.wichtigesOeffentlichesInteresseMitGarantien)

/-- § 1 Abs 2 DSG: Zulässigkeit der Beschränkung unter der Voraussetzung eines Geheimhaltungsanspruchs
    (Kleene-Verknüpfung). Satz 3 (`gelindestesMittel`) knüpft an „zulässige Beschränkungen“ an; das
    Modell wendet ihn daher nur außerhalb von Zustimmung und lebenswichtigem Interesse an (**Lesart**). -/
def Eingriff.beschraenkungZulaessig (e : Eingriff) : Wertung :=
  Wertung.oder (Wertung.oder e.lebenswichtigesInteresse e.zustimmung)
    (Wertung.und e.gelindestesMittel
      (Wertung.und e.ueberwiegendesInteresseEinesAnderen e.gesetzGrundlageOk))

/-- Beurteilung einer Verwendung nach § 1 Abs 1 und 2. -/
inductive Beurteilung where
  /-- § 1 Abs 1: Es besteht gar kein Geheimhaltungsanspruch (kein schutzwürdiges Interesse). -/
  | keinGeheimhaltungsanspruch
  /-- Die Beschränkung des Anspruchs ist nach Abs 2 zulässig. -/
  | zulaessig
  /-- Die Beschränkung ist nach den Voraussetzungen des Abs 2 nicht zulässig (Verletzung des
      Grundrechts, soweit der Anspruch besteht). -/
  | unzulaessig
  /-- Mindestens eine entscheidungserhebliche Wertung nach § 1 Abs 1 oder Abs 2 DSG ist offen (AP 177). -/
  | offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Beurteilung`: `offen` wird durch jede bestimmte Beurteilung verfeinert. -/
def Beurteilung.Verfeinert (a b : Beurteilung) : Prop :=
  a = .offen ∨ a = b

/-- § 1 Abs 1 und 2 DSG (dreiwertig, AP 177): Ist die Verwendung insgesamt zulässig (entweder kein
    Geheimhaltungsanspruch nach Abs 1 oder zulässige Beschränkung nach Abs 2)? Jede Wertung aus `Datum`
    und `Eingriff` kommt höchstens einmal vor, daher ist die Kleene-Verknüpfung exakt: Steht schon
    `e.beschraenkungZulaessig = Wertung.ja` fest (etwa bei Zustimmung), liefert die Funktion `Wertung.ja`,
    auch wenn `interesseBesteht d` offen ist. -/
def verwendungZulaessig (d : Datum) (e : Eingriff) : Wertung :=
  Wertung.oder (Wertung.nicht (interesseBesteht d)) e.beschraenkungZulaessig

/-- § 1 Abs 1 und 2 DSG (dreiwertig, AP 177): Besteht feststehend kein Geheimhaltungsanspruch
    (`interesseBesteht d = Wertung.nein`), liefert die Funktion `keinGeheimhaltungsanspruch`; ist der
    Anspruch offen, bleibt die Beurteilung `offen`; besteht er (`Wertung.ja`), entscheidet
    `Eingriff.beschraenkungZulaessig` (`ja` → `zulaessig`, `nein` → `unzulaessig`, `offen` → `offen`). -/
def beurteile (d : Datum) (e : Eingriff) : Beurteilung :=
  match interesseBesteht d with
  | .nein => .keinGeheimhaltungsanspruch
  | .offen => .offen
  | .ja =>
      match e.beschraenkungZulaessig with
      | .ja => .zulaessig
      | .nein => .unzulaessig
      | .offen => .offen

/-! ### Verhaltenserhalt, Monotonie und Exaktheit (AP 177) -/

/-- **Satz (Verhaltenserhalt, `interesseBesteht`, AP 177):** Bei entschiedenen Wertungen stimmt
    `interesseBesteht` exakt mit der früheren Bool-Logik überein. -/
theorem interesseBesteht_entschieden (s a n : Bool) :
    interesseBesteht { schutzwuerdigesInteresse := Wertung.ofBool s,
                       allgemeinVerfuegbar := Wertung.ofBool a,
                       nichtRueckfuehrbar := Wertung.ofBool n } =
      Wertung.ofBool (s && !a && !n) := by
  cases s <;> cases a <;> cases n <;> rfl

/-- **Satz (Monotonie, `interesseBesteht`, AP 177).** -/
theorem interesseBesteht_monoton {d d' : Datum} (h : d.Verfeinert d') :
    Wertung.Verfeinert (interesseBesteht d) (interesseBesteht d') := by
  obtain ⟨h1, h2, h3⟩ := h
  exact Wertung.und_mono h1 (Wertung.und_mono (Wertung.nicht_mono h2) (Wertung.nicht_mono h3))

/-- **Satz (bestimmt bleibt bestimmt, `interesseBesteht`, AP 177).** -/
theorem interesseBesteht_bestimmt_bleibt {d d' : Datum} (h : d.Verfeinert d')
    (hb : interesseBesteht d ≠ .offen) : interesseBesteht d' = interesseBesteht d :=
  (Wertung.gleich_wenn_bestimmt (interesseBesteht_monoton h) hb).symm

/-- Hilfsfunktion zur konstruktiven Verfeinerung eines `Datum`: entscheidet jede offene Wertung so, dass für `pos = true` das
    schutzwürdige Interesse besteht (Interesse `ja`, Ausschlussgründe `nein`) und für `pos = false` nicht; entschiedene Wertungen
    bleiben (mit `Grundlagen.WertungSchnittstelle.entscheideWertung`). Auch `IFG.Geheimhaltung.Lage.verfeinere` benutzt sie. -/
def Datum.verfeinere (d : Datum) (pos : Bool) : Datum :=
  let wPos : Wertung := if pos then .ja else .nein
  let wNeg : Wertung := if pos then .nein else .ja
  { schutzwuerdigesInteresse := entscheideWertung d.schutzwuerdigesInteresse wPos
    allgemeinVerfuegbar := entscheideWertung d.allgemeinVerfuegbar wNeg
    nichtRueckfuehrbar := entscheideWertung d.nichtRueckfuehrbar wNeg }

/-- `Datum.verfeinere` verfeinert das `Datum`. -/
theorem Datum.verfeinere_verfeinert (d : Datum) (pos : Bool) :
    d.Verfeinert (d.verfeinere pos) :=
  ⟨entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩

/-- `Datum.verfeinere` entscheidet alle drei Wertungsfelder. -/
theorem Datum.verfeinere_entschieden (d : Datum) (pos : Bool) :
    (d.verfeinere pos).entschieden := by
  have hPos : (if pos then Wertung.ja else Wertung.nein) ≠ .offen := by cases pos <;> decide
  have hNeg : (if pos then Wertung.nein else Wertung.ja) ≠ .offen := by cases pos <;> decide
  exact ⟨entscheideWertung_ne_offen _ _ hPos, entscheideWertung_ne_offen _ _ hNeg,
    entscheideWertung_ne_offen _ _ hNeg⟩

/-- Nach `Datum.verfeinere true` ist `interesseBesteht` die in Richtung `ja` entschiedene Wertung des ursprünglichen `Datum`. -/
theorem interesseBesteht_verfeinere_ja (d : Datum) :
    interesseBesteht (d.verfeinere true) = entscheideWertung (interesseBesteht d) .ja := by
  unfold interesseBesteht Datum.verfeinere
  simp only [↓reduceIte]
  rw [entscheideWertung_und_ja, entscheideWertung_und_ja,
      entscheideWertung_nicht_ja, entscheideWertung_nicht_ja]

/-- Nach `Datum.verfeinere false` ist `interesseBesteht` die in Richtung `nein` entschiedene Wertung. -/
theorem interesseBesteht_verfeinere_nein (d : Datum) :
    interesseBesteht (d.verfeinere false) = entscheideWertung (interesseBesteht d) .nein := by
  unfold interesseBesteht Datum.verfeinere
  simp only [Bool.false_eq_true, ↓reduceIte]
  rw [entscheideWertung_und_nein, entscheideWertung_und_nein,
      entscheideWertung_nicht_nein, entscheideWertung_nicht_nein]

/-- **Satz (Exaktheit, `interesseBesteht`, AP 177):** Liefert `interesseBesteht d` `Wertung.offen`, so
    existieren zwei vollständig entschiedene Verfeinerungen mit Ergebnis `Wertung.ja` und `Wertung.nein`. -/
theorem interesseBesteht_exakt (d : Datum) (ho : interesseBesteht d = .offen) :
    ∃ d1 d2 : Datum, d.Verfeinert d1 ∧ d.Verfeinert d2 ∧ d1.entschieden ∧ d2.entschieden ∧
      interesseBesteht d1 = .ja ∧ interesseBesteht d2 = .nein :=
  ⟨d.verfeinere true, d.verfeinere false,
   d.verfeinere_verfeinert true, d.verfeinere_verfeinert false,
   d.verfeinere_entschieden true, d.verfeinere_entschieden false,
   by rw [interesseBesteht_verfeinere_ja, ho]; rfl,
   by rw [interesseBesteht_verfeinere_nein, ho]; rfl⟩

/-- **Satz (Verhaltenserhalt, `Eingriff.beschraenkungZulaessig`, AP 177):** Bei entschiedenen Wertungen
    stimmt `Eingriff.beschraenkungZulaessig` exakt mit der früheren Bool-Logik überein. -/
theorem Eingriff.beschraenkungZulaessig_entschieden (er : Eingreifer)
    (l z u g b w m : Bool) :
    Eingriff.beschraenkungZulaessig
      { eingreifer := er
        lebenswichtigesInteresse := Wertung.ofBool l
        zustimmung := Wertung.ofBool z
        ueberwiegendesInteresseEinesAnderen := Wertung.ofBool u
        gesetzNachArt8Emrk := Wertung.ofBool g
        besondersSchutzwuerdigeDaten := Wertung.ofBool b
        wichtigesOeffentlichesInteresseMitGarantien := Wertung.ofBool w
        gelindestesMittel := Wertung.ofBool m } =
      Wertung.ofBool
        (l || z || (m && u && (er == .privat || (g && (!b || w))))) := by
  unfold Eingriff.beschraenkungZulaessig Eingriff.gesetzGrundlageOk
  cases er
  · cases l <;> cases z <;> cases u <;> cases m <;> rfl
  · cases l <;> cases z <;> cases u <;> cases g <;> cases b <;> cases w <;> cases m <;> rfl

/-- **Satz (Monotonie, `Eingriff.gesetzGrundlageOk`, AP 177).** -/
theorem Eingriff.gesetzGrundlageOk_monoton {e e' : Eingriff} (h : e.Verfeinert e') :
    Wertung.Verfeinert e.gesetzGrundlageOk e'.gesetzGrundlageOk := by
  obtain ⟨her, _, _, _, hg, hb, hw, _⟩ := h
  unfold Eingriff.gesetzGrundlageOk
  rw [← her]
  cases e.eingreifer
  · exact Wertung.verfeinert_refl _
  · exact Wertung.und_mono hg (Wertung.oder_mono (Wertung.nicht_mono hb) hw)

/-- **Satz (Monotonie, `Eingriff.beschraenkungZulaessig`, AP 177).** -/
theorem Eingriff.beschraenkungZulaessig_monoton {e e' : Eingriff} (h : e.Verfeinert e') :
    Wertung.Verfeinert e.beschraenkungZulaessig e'.beschraenkungZulaessig := by
  have hgg := Eingriff.gesetzGrundlageOk_monoton h
  obtain ⟨_, hl, hz, hu, _, _, _, hm⟩ := h
  exact Wertung.oder_mono (Wertung.oder_mono hl hz)
    (Wertung.und_mono hm (Wertung.und_mono hu hgg))

/-- **Satz (bestimmt bleibt bestimmt, `Eingriff.beschraenkungZulaessig`, AP 177).** -/
theorem Eingriff.beschraenkungZulaessig_bestimmt_bleibt {e e' : Eingriff} (h : e.Verfeinert e')
    (hb : e.beschraenkungZulaessig ≠ .offen) : e'.beschraenkungZulaessig = e.beschraenkungZulaessig :=
  (Wertung.gleich_wenn_bestimmt (Eingriff.beschraenkungZulaessig_monoton h) hb).symm

/-- Hilfsfunktion zur konstruktiven Verfeinerung eines `Eingriff`. -/
private def Eingriff.verfeinere (e : Eingriff) (pos : Bool) : Eingriff :=
  let wPos : Wertung := if pos then .ja else .nein
  let wNeg : Wertung := if pos then .nein else .ja
  { eingreifer := e.eingreifer
    lebenswichtigesInteresse := entscheideWertung e.lebenswichtigesInteresse wPos
    zustimmung := entscheideWertung e.zustimmung wPos
    ueberwiegendesInteresseEinesAnderen := entscheideWertung e.ueberwiegendesInteresseEinesAnderen wPos
    gesetzNachArt8Emrk := entscheideWertung e.gesetzNachArt8Emrk wPos
    besondersSchutzwuerdigeDaten := entscheideWertung e.besondersSchutzwuerdigeDaten wNeg
    wichtigesOeffentlichesInteresseMitGarantien :=
      entscheideWertung e.wichtigesOeffentlichesInteresseMitGarantien wPos
    gelindestesMittel := entscheideWertung e.gelindestesMittel wPos }

private theorem Eingriff.verfeinere_verfeinert (e : Eingriff) (pos : Bool) :
    e.Verfeinert (e.verfeinere pos) :=
  ⟨rfl, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
   entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
   entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
   entscheideWertung_verfeinert _ _⟩

private theorem Eingriff.verfeinere_entschieden (e : Eingriff) (pos : Bool) :
    (e.verfeinere pos).entschieden := by
  have hPos : (if pos then Wertung.ja else Wertung.nein) ≠ .offen := by cases pos <;> decide
  have hNeg : (if pos then Wertung.nein else Wertung.ja) ≠ .offen := by cases pos <;> decide
  exact ⟨entscheideWertung_ne_offen _ _ hPos, entscheideWertung_ne_offen _ _ hPos,
    entscheideWertung_ne_offen _ _ hPos, entscheideWertung_ne_offen _ _ hPos,
    entscheideWertung_ne_offen _ _ hNeg, entscheideWertung_ne_offen _ _ hPos,
    entscheideWertung_ne_offen _ _ hPos⟩

private theorem Eingriff.beschraenkungZulaessig_verfeinere_ja (e : Eingriff) :
    (e.verfeinere true).beschraenkungZulaessig = entscheideWertung e.beschraenkungZulaessig .ja := by
  have hgg : (e.verfeinere true).gesetzGrundlageOk = entscheideWertung e.gesetzGrundlageOk .ja := by
    unfold Eingriff.gesetzGrundlageOk Eingriff.verfeinere
    cases e.eingreifer
    · rfl
    · simp only [↓reduceIte]
      rw [entscheideWertung_und_ja, entscheideWertung_oder_ja, entscheideWertung_nicht_ja]
  unfold Eingriff.beschraenkungZulaessig
  rw [hgg]
  unfold Eingriff.verfeinere
  simp only [↓reduceIte]
  rw [entscheideWertung_oder_ja, entscheideWertung_oder_ja,
      entscheideWertung_und_ja, entscheideWertung_und_ja]

private theorem Eingriff.beschraenkungZulaessig_verfeinere_nein (e : Eingriff) :
    (e.verfeinere false).beschraenkungZulaessig = entscheideWertung e.beschraenkungZulaessig .nein := by
  have hgg : (e.verfeinere false).gesetzGrundlageOk = entscheideWertung e.gesetzGrundlageOk .nein := by
    unfold Eingriff.gesetzGrundlageOk Eingriff.verfeinere
    cases e.eingreifer
    · rfl
    · simp only [Bool.false_eq_true, ↓reduceIte]
      rw [entscheideWertung_und_nein, entscheideWertung_oder_nein, entscheideWertung_nicht_nein]
  unfold Eingriff.beschraenkungZulaessig
  rw [hgg]
  unfold Eingriff.verfeinere
  simp only [Bool.false_eq_true, ↓reduceIte]
  rw [entscheideWertung_oder_nein, entscheideWertung_oder_nein,
      entscheideWertung_und_nein, entscheideWertung_und_nein]

/-- **Satz (Exaktheit, `Eingriff.beschraenkungZulaessig`, AP 177).** -/
theorem Eingriff.beschraenkungZulaessig_exakt (e : Eingriff) (ho : e.beschraenkungZulaessig = .offen) :
    ∃ e1 e2 : Eingriff, e.Verfeinert e1 ∧ e.Verfeinert e2 ∧ e1.entschieden ∧ e2.entschieden ∧
      e1.beschraenkungZulaessig = .ja ∧ e2.beschraenkungZulaessig = .nein :=
  ⟨e.verfeinere true, e.verfeinere false,
   e.verfeinere_verfeinert true, e.verfeinere_verfeinert false,
   e.verfeinere_entschieden true, e.verfeinere_entschieden false,
   by rw [Eingriff.beschraenkungZulaessig_verfeinere_ja, ho]; rfl,
   by rw [Eingriff.beschraenkungZulaessig_verfeinere_nein, ho]; rfl⟩

/-- **Satz (Verhaltenserhalt, `verwendungZulaessig`, AP 177):** Bei entschiedenen Wertungen in `Datum`
    und `Eingriff` stimmt `verwendungZulaessig` exakt mit der Bool-Formel `!(s && !a && !n) || ...`
    überein. -/
theorem verwendungZulaessig_entschieden (s a n : Bool) (er : Eingreifer) (l z u g b w m : Bool) :
    verwendungZulaessig
      { schutzwuerdigesInteresse := Wertung.ofBool s,
        allgemeinVerfuegbar := Wertung.ofBool a,
        nichtRueckfuehrbar := Wertung.ofBool n }
      { eingreifer := er,
        lebenswichtigesInteresse := Wertung.ofBool l,
        zustimmung := Wertung.ofBool z,
        ueberwiegendesInteresseEinesAnderen := Wertung.ofBool u,
        gesetzNachArt8Emrk := Wertung.ofBool g,
        besondersSchutzwuerdigeDaten := Wertung.ofBool b,
        wichtigesOeffentlichesInteresseMitGarantien := Wertung.ofBool w,
        gelindestesMittel := Wertung.ofBool m } =
      Wertung.ofBool
        (!(s && !a && !n) || (l || z || (m && u && (er == .privat || (g && (!b || w)))))) := by
  unfold verwendungZulaessig
  rw [interesseBesteht_entschieden, Eingriff.beschraenkungZulaessig_entschieden,
      (Wertung.bool_vertraeglich _ true).2.2, (Wertung.bool_vertraeglich _ _).2.1]

/-- **Satz (Monotonie, `verwendungZulaessig`, AP 177).** -/
theorem verwendungZulaessig_monoton {d d' : Datum} {e e' : Eingriff}
    (hd : d.Verfeinert d') (he : e.Verfeinert e') :
    Wertung.Verfeinert (verwendungZulaessig d e) (verwendungZulaessig d' e') :=
  Wertung.oder_mono (Wertung.nicht_mono (interesseBesteht_monoton hd))
    (Eingriff.beschraenkungZulaessig_monoton he)

/-- **Satz (bestimmt bleibt bestimmt, `verwendungZulaessig`, AP 177).** -/
theorem verwendungZulaessig_bestimmt_bleibt {d d' : Datum} {e e' : Eingriff}
    (hd : d.Verfeinert d') (he : e.Verfeinert e') (hb : verwendungZulaessig d e ≠ .offen) :
    verwendungZulaessig d' e' = verwendungZulaessig d e :=
  (Wertung.gleich_wenn_bestimmt (verwendungZulaessig_monoton hd he) hb).symm

/-- **Satz (Exaktheit, `verwendungZulaessig`, AP 177):** Liefert `verwendungZulaessig d e` `Wertung.offen`,
    so existieren zwei vollständig entschiedene Verfeinerungspaare `(d1, e1)` und `(d2, e2)` mit Ergebnis
    `Wertung.ja` und `Wertung.nein`. -/
theorem verwendungZulaessig_exakt (d : Datum) (e : Eingriff) (ho : verwendungZulaessig d e = .offen) :
    ∃ d1 d2 : Datum, ∃ e1 e2 : Eingriff,
      d.Verfeinert d1 ∧ d.Verfeinert d2 ∧ e.Verfeinert e1 ∧ e.Verfeinert e2 ∧
      d1.entschieden ∧ d2.entschieden ∧ e1.entschieden ∧ e2.entschieden ∧
      verwendungZulaessig d1 e1 = .ja ∧ verwendungZulaessig d2 e2 = .nein := by
  refine ⟨d.verfeinere false, d.verfeinere true, e.verfeinere true, e.verfeinere false,
    d.verfeinere_verfeinert false, d.verfeinere_verfeinert true,
    e.verfeinere_verfeinert true, e.verfeinere_verfeinert false,
    d.verfeinere_entschieden false, d.verfeinere_entschieden true,
    e.verfeinere_entschieden true, e.verfeinere_entschieden false, ?_, ?_⟩
  · unfold verwendungZulaessig
    rw [interesseBesteht_verfeinere_nein, Eingriff.beschraenkungZulaessig_verfeinere_ja,
        ← entscheideWertung_nicht_ja, ← entscheideWertung_oder_ja]
    change entscheideWertung (verwendungZulaessig d e) .ja = .ja
    rw [ho]; rfl
  · unfold verwendungZulaessig
    rw [interesseBesteht_verfeinere_ja, Eingriff.beschraenkungZulaessig_verfeinere_nein,
        ← entscheideWertung_nicht_nein, ← entscheideWertung_oder_nein]
    change entscheideWertung (verwendungZulaessig d e) .nein = .nein
    rw [ho]; rfl

/-- **Satz (Konsistenz von `verwendungZulaessig` mit `beurteile`, AP 177):** Bei jedem bestimmten Ausgang
    von `beurteile` stimmt `verwendungZulaessig` überein (`keinGeheimhaltungsanspruch` und `zulaessig`
    ergeben `Wertung.ja`, `unzulaessig` ergibt `Wertung.nein`). -/
theorem verwendungZulaessig_konsistent_beurteile (d : Datum) (e : Eingriff) :
    (beurteile d e = .keinGeheimhaltungsanspruch → verwendungZulaessig d e = .ja) ∧
    (beurteile d e = .zulaessig → verwendungZulaessig d e = .ja) ∧
    (beurteile d e = .unzulaessig → verwendungZulaessig d e = .nein) := by
  unfold beurteile verwendungZulaessig
  cases interesseBesteht d <;> cases e.beschraenkungZulaessig <;>
    simp [Wertung.nicht, Wertung.oder]

/-- **Satz (Verhaltenserhalt, `beurteile`, AP 177):** Bei entschiedenen Wertungen in `Datum` und `Eingriff`
    stimmt `beurteile` exakt mit der früheren Bool-Logik überein und liefert nie `Beurteilung.offen`. -/
theorem beurteile_entschieden (s a n : Bool) (er : Eingreifer) (l z u g b w m : Bool) :
    beurteile
      { schutzwuerdigesInteresse := Wertung.ofBool s,
        allgemeinVerfuegbar := Wertung.ofBool a,
        nichtRueckfuehrbar := Wertung.ofBool n }
      { eingreifer := er,
        lebenswichtigesInteresse := Wertung.ofBool l,
        zustimmung := Wertung.ofBool z,
        ueberwiegendesInteresseEinesAnderen := Wertung.ofBool u,
        gesetzNachArt8Emrk := Wertung.ofBool g,
        besondersSchutzwuerdigeDaten := Wertung.ofBool b,
        wichtigesOeffentlichesInteresseMitGarantien := Wertung.ofBool w,
        gelindestesMittel := Wertung.ofBool m } =
      (if !(s && !a && !n) then .keinGeheimhaltungsanspruch
       else if l || z then .zulaessig
       else if m && u && (er == .privat || (g && (!b || w))) then .zulaessig
       else .unzulaessig) := by
  unfold beurteile
  rw [interesseBesteht_entschieden, Eingriff.beschraenkungZulaessig_entschieden]
  cases (s && !a && !n)
  · rfl
  · cases l <;> cases z <;> cases (m && u && (er == .privat || (g && (!b || w)))) <;> rfl

/-- **Satz (Monotonie, `beurteile`, AP 177).** -/
theorem beurteile_monoton {d d' : Datum} {e e' : Eingriff} (hd : d.Verfeinert d') (he : e.Verfeinert e') :
    Beurteilung.Verfeinert (beurteile d e) (beurteile d' e') := by
  have hi := interesseBesteht_monoton hd
  have hb := Eingriff.beschraenkungZulaessig_monoton he
  unfold beurteile
  cases h1 : interesseBesteht d <;> cases h2 : interesseBesteht d' <;>
    simp_all [Beurteilung.Verfeinert, Wertung.Verfeinert]
  cases h3 : e.beschraenkungZulaessig <;> cases h4 : e'.beschraenkungZulaessig <;>
    simp_all

/-- **Satz (bestimmt bleibt bestimmt, `beurteile`, AP 177).** -/
theorem beurteile_bestimmt_bleibt {d d' : Datum} {e e' : Eingriff} (hd : d.Verfeinert d') (he : e.Verfeinert e')
    (hb : beurteile d e ≠ .offen) : beurteile d' e' = beurteile d e := by
  rcases beurteile_monoton hd he with h | h
  · exact absurd h hb
  · exact h.symm

/-- **Satz (Exaktheit, `beurteile`, AP 177):** Liefert `beurteile d e` `Beurteilung.offen`, so existieren
    zwei vollständig entschiedene Verfeinerungspaare `(d1, e1)` und `(d2, e2)` mit verschiedenen Ergebnissen. -/
theorem beurteile_exakt (d : Datum) (e : Eingriff) (ho : beurteile d e = .offen) :
    ∃ d1 d2 : Datum, ∃ e1 e2 : Eingriff,
      d.Verfeinert d1 ∧ d.Verfeinert d2 ∧ e.Verfeinert e1 ∧ e.Verfeinert e2 ∧
      d1.entschieden ∧ d2.entschieden ∧ e1.entschieden ∧ e2.entschieden ∧
      beurteile d1 e1 ≠ beurteile d2 e2 := by
  unfold beurteile at ho
  cases hi : interesseBesteht d with
  | nein => simp [hi] at ho
  | offen =>
      obtain ⟨d1, d2, hd1, hd2, he1, he2, hi1, hi2⟩ := interesseBesteht_exakt d hi
      refine ⟨d1, d2, e.verfeinere true, e.verfeinere true, hd1, hd2,
        e.verfeinere_verfeinert true, e.verfeinere_verfeinert true,
        he1, he2, e.verfeinere_entschieden true, e.verfeinere_entschieden true, ?_⟩
      unfold beurteile
      rw [hi1, hi2]
      cases (e.verfeinere true).beschraenkungZulaessig <;> decide
  | ja =>
      simp only [hi] at ho
      cases hb : e.beschraenkungZulaessig with
      | ja => simp [hb] at ho
      | nein => simp [hb] at ho
      | offen =>
          obtain ⟨e1, e2, hv1, hv2, he1, he2, hb1, hb2⟩ := Eingriff.beschraenkungZulaessig_exakt e hb
          have hd_ja : interesseBesteht (d.verfeinere true) = .ja := by
            rw [interesseBesteht_verfeinere_ja, hi]; rfl
          refine ⟨d.verfeinere true, d.verfeinere true, e1, e2,
            d.verfeinere_verfeinert true, d.verfeinere_verfeinert true, hv1, hv2,
            d.verfeinere_entschieden true, d.verfeinere_entschieden true, he1, he2, ?_⟩
          unfold beurteile
          rw [hd_ja, hb1, hb2]
          decide

/-- **Satz (offen wirkt nie wie `zulaessig`, AP 177):** Bleibt `interesseBesteht d` offen oder (bei
    bestehendem Interesse) `e.beschraenkungZulaessig` offen, liefert `beurteile` `Beurteilung.offen`,
    nie `Beurteilung.zulaessig`. -/
theorem beurteile_offen_nie_zulaessig (d : Datum) (e : Eingriff)
    (h : interesseBesteht d = .offen ∨ (interesseBesteht d = .ja ∧ e.beschraenkungZulaessig = .offen)) :
    beurteile d e = .offen ∧ beurteile d e ≠ .zulaessig := by
  rcases h with h1 | ⟨h1, h2⟩
  · simp [beurteile, h1]
  · simp [beurteile, h1, h2]

/-! ### Fachliche Befunde zu § 1 DSG -/

/-- Befund: Allgemein verfügbare Daten haben feststehend kein schutzwürdiges Interesse (§ 1 Abs 1 Satz 2),
    auch wenn `schutzwuerdigesInteresse`, `nichtRueckfuehrbar` oder der Eingriff offen sind. -/
theorem allgemein_verfuegbar_kein_anspruch (d : Datum) (e : Eingriff)
    (h : d.allgemeinVerfuegbar = .ja) : beurteile d e = .keinGeheimhaltungsanspruch := by
  have hi : interesseBesteht d = .nein := by
    unfold interesseBesteht
    rw [h]
    cases d.schutzwuerdigesInteresse <;> cases d.nichtRueckfuehrbar <;> rfl
  simp [beurteile, hi]

/-- Befund: Eine Behörde ohne Zustimmung (`nein`), ohne lebenswichtiges Interesse (`nein`) und ohne Gesetz
    nach Art 8 Abs 2 EMRK (`nein`) darf nie eingreifen, wenn ein Geheimhaltungsanspruch besteht — auch
    wenn `ueberwiegendesInteresseEinesAnderen`, `gelindestesMittel` oder Satz-2-Wertungen offen sind. -/
theorem behoerde_braucht_gesetz (d : Datum) (e : Eingriff)
    (hd : interesseBesteht d = .ja) (hb : e.eingreifer = .behoerde)
    (hl : e.lebenswichtigesInteresse = .nein) (hz : e.zustimmung = .nein)
    (hg : e.gesetzNachArt8Emrk = .nein) : beurteile d e = .unzulaessig := by
  have hgg : e.gesetzGrundlageOk = .nein := by
    unfold Eingriff.gesetzGrundlageOk
    simp [hb, hg, Wertung.und]
  have hbz : e.beschraenkungZulaessig = .nein := by
    unfold Eingriff.beschraenkungZulaessig
    rw [hl, hz, hgg]
    cases e.gelindestesMittel <;> cases e.ueberwiegendesInteresseEinesAnderen <;> rfl
  simp [beurteile, hd, hbz]

/-- Befund: Mit Zustimmung des Betroffenen (`ja`) ist die Verwendung zulässig, wenn ein
    Geheimhaltungsanspruch besteht; auf das gelindeste Mittel oder offene übrige Wertungen kommt es im
    Modell dabei nicht an (**Lesart**, siehe Befunde). -/
theorem zustimmung_genuegt (d : Datum) (e : Eingriff)
    (hd : interesseBesteht d = .ja) (hz : e.zustimmung = .ja) : beurteile d e = .zulaessig := by
  have hbz : e.beschraenkungZulaessig = .ja := by
    unfold Eingriff.beschraenkungZulaessig
    rw [hz]
    cases e.lebenswichtigesInteresse <;> rfl
  simp [beurteile, hd, hbz]

/-- Befund: Eine Beschränkung (weder Zustimmung noch lebenswichtiges Interesse) ist feststehend unzulässig,
    wenn der Eingriff nicht in der gelindesten, zum Ziel führenden Art erfolgt (`gelindestesMittel = nein`,
    Satz 3), auch bei überwiegendem Interesse eines anderen oder offenen Satz-2-Wertungen. -/
theorem beschraenkung_ohne_gelindestes_mittel_unzulaessig (d : Datum) (e : Eingriff)
    (hd : interesseBesteht d = .ja) (hl : e.lebenswichtigesInteresse = .nein)
    (hz : e.zustimmung = .nein) (hm : e.gelindestesMittel = .nein) :
    beurteile d e = .unzulaessig := by
  have hbz : e.beschraenkungZulaessig = .nein := by
    unfold Eingriff.beschraenkungZulaessig
    rw [hl, hz, hm]
    rfl
  simp [beurteile, hd, hbz]

/-- Ein Datum mit schutzwürdigem Interesse (für die Beispiele; alle drei Wertungen ausdrücklich
    entschieden: `schutzwuerdigesInteresse := Wertung.ja`, `allgemeinVerfuegbar := Wertung.nein`,
    `nichtRueckfuehrbar := Wertung.nein`). -/
def beispielDatum : Datum :=
  { schutzwuerdigesInteresse := .ja, allgemeinVerfuegbar := .nein, nichtRueckfuehrbar := .nein }

/-- Eine private Verwendung mit Zustimmung im gelindesten Mittel (für die Beispiele; alle Wertungen
    ausdrücklich entschieden). -/
def beispielPrivat : Eingriff :=
  { eingreifer := .privat, lebenswichtigesInteresse := .nein, zustimmung := .ja,
    ueberwiegendesInteresseEinesAnderen := .nein, gesetzNachArt8Emrk := .nein,
    besondersSchutzwuerdigeDaten := .nein, wichtigesOeffentlichesInteresseMitGarantien := .nein,
    gelindestesMittel := .ja }

/-- Beispiele zur Lesart: Eine Beschränkung wegen überwiegenden Interesses eines anderen scheitert
    am gelindesten Mittel, die Zustimmung nicht. -/
example :
    beurteile beispielDatum { beispielPrivat with
      zustimmung := .nein, ueberwiegendesInteresseEinesAnderen := .ja } = .zulaessig ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := .nein, ueberwiegendesInteresseEinesAnderen := .ja,
      gelindestesMittel := .nein } = .unzulaessig ∧
    beurteile beispielDatum { beispielPrivat with gelindestesMittel := .nein } = .zulaessig := by
  decide

/-- Beispiele (Nicht-Leerheit, alle vier Ausgänge einschließlich `Beurteilung.offen`): Eine Firma verwendet
    die Telefonnummer eines Kunden mit dessen Zustimmung (zulässig); ohne Zustimmung und ohne überwiegendes
    Interesse (unzulässig); allgemein verfügbare Daten (kein Anspruch, auch bei sonst offenen Wertungen);
    mit offenen Wertungen bleibt das Ergebnis `offen`. Eine Behörde braucht zusätzlich ein Gesetz. -/
example :
    beurteile beispielDatum beispielPrivat = .zulaessig ∧
    beurteile beispielDatum { beispielPrivat with zustimmung := .nein } = .unzulaessig ∧
    beurteile { beispielDatum with allgemeinVerfuegbar := .ja } beispielPrivat
      = .keinGeheimhaltungsanspruch ∧
    beurteile { allgemeinVerfuegbar := .ja } { eingreifer := .behoerde }
      = .keinGeheimhaltungsanspruch ∧
    beurteile {} { eingreifer := .privat } = .offen ∧
    beurteile beispielDatum { eingreifer := .privat } = .offen ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := .nein,
      ueberwiegendesInteresseEinesAnderen := .ja } = .zulaessig ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := .nein,
      ueberwiegendesInteresseEinesAnderen := .ja, eingreifer := .behoerde } = .unzulaessig ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := .nein,
      ueberwiegendesInteresseEinesAnderen := .ja, eingreifer := .behoerde,
      gesetzNachArt8Emrk := .ja } = .zulaessig ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := .nein,
      ueberwiegendesInteresseEinesAnderen := .ja, eingreifer := .behoerde,
      gesetzNachArt8Emrk := .ja, besondersSchutzwuerdigeDaten := .ja } = .unzulaessig ∧
    verwendungZulaessig {} { eingreifer := .privat, zustimmung := .ja } = .ja ∧
    verwendungZulaessig {} { eingreifer := .privat } = .offen ∧
    verwendungZulaessig beispielDatum { beispielPrivat with zustimmung := .nein } = .nein := by
  decide

/-! ## § 24 Abs 4, 7, 8: Beschwerde an die Datenschutzbehörde -/

/-- § 24 Abs 4 DSG: Der Anspruch auf Behandlung einer Beschwerde besteht, wenn sie binnen eines
    Jahres nach Kenntnis vom beschwerenden Ereignis und längstens binnen drei Jahren nach dem Ereignis eingebracht wird.
    Beide Fristen sind Handlungsfristen; ein freier letzter Tag rückt nach § 33 Abs 2 AVG, wie nach Art 5 EuFrÜb
    (`rechtzeitigAvgOderArt5`, dazwischen offen). `einbringung` ist der Tag der Einbringung; der Postlauf ist nicht
    modelliert. Eine unmögliche Zeitfolge (Kenntnis vor dem Ereignis oder Einbringung vor der Kenntnis) ist keine Frage der
    Rechtzeitigkeit: `none`. -/
def beschwerdeRechtzeitig (kenntnis ereignis einbringung : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt kenntnis ereignis || AustrianLawLean.Grundlagen.Datum.lt einbringung kenntnis then none
  else some (Wertung.und (rechtzeitigAvgOderArt5 (AustrianLawLean.Grundlagen.Datum.plusJahre kenntnis 1) einbringung)
    (rechtzeitigAvgOderArt5 (AustrianLawLean.Grundlagen.Datum.plusJahre ereignis 3) einbringung))

/-- Befund: Eine rechtzeitige Beschwerde ist immer auch innerhalb der drei Jahre ab dem Ereignis eingebracht. -/
theorem beschwerde_hoechstens_drei_jahre (k e b : AustrianLawLean.Grundlagen.Datum)
    (h : beschwerdeRechtzeitig k e b = some .ja) : rechtzeitigAvgOderArt5 (AustrianLawLean.Grundlagen.Datum.plusJahre e 3) b = .ja := by
  unfold beschwerdeRechtzeitig at h
  split at h
  · cases h
  · simp only [Option.some.injEq] at h
    generalize rechtzeitigAvgOderArt5 (AustrianLawLean.Grundlagen.Datum.plusJahre k 1) b = x at h
    generalize rechtzeitigAvgOderArt5 (AustrianLawLean.Grundlagen.Datum.plusJahre e 3) b = y at h ⊢
    cases x <;> cases y <;> first | rfl | (exact absurd h (by decide))

/-- Befund: Bei unmöglicher Zeitfolge antwortet das Modell weder „rechtzeitig“ noch „verspätet“. -/
theorem beschwerde_unmoegliche_zeitfolge :
    beschwerdeRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = none ∧
    beschwerdeRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ ⟨2027, 3, 12⟩ = none := by
  decide +kernel

/-- Befund: Erfährt jemand erst zweieinhalb Jahre nach dem Ereignis (10. 3. 2025) davon, endet das Recht mit der
    Dreijahresfrist am 10. 3. 2028, obwohl das Jahr ab Kenntnis länger liefe. -/
theorem spaete_kenntnis_hilft_nur_bis_zur_dreijahresfrist :
    beschwerdeRechtzeitig ⟨2027, 9, 10⟩ ⟨2025, 3, 10⟩ ⟨2028, 3, 10⟩ = some .ja ∧
    beschwerdeRechtzeitig ⟨2027, 9, 10⟩ ⟨2025, 3, 10⟩ ⟨2028, 3, 11⟩ = some .nein := by
  decide +kernel

/-- Befund: Grenztage des Jahres: Kenntnis am 10. 3. 2027, der 10. 3. 2028 (Freitag) ist der letzte Tag. Kenntnis am
    11. 3. 2027: der 11. 3. 2028 ist ein Samstag, das Ende rückt auf Montag, 13. 3. -/
theorem beschwerde_jahr_grenztage :
    beschwerdeRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ = some .ja ∧
    beschwerdeRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2028, 3, 11⟩ = some .nein ∧
    beschwerdeRechtzeitig ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2028, 3, 13⟩ = some .ja ∧
    beschwerdeRechtzeitig ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2028, 3, 14⟩ = some .nein := by
  decide +kernel

/-- § 24 Abs 4 DSG: Kenntnis und Einbringung am Tag des Ereignisses sind eine mögliche Zeitfolge und rechtzeitig. -/
theorem beschwerde_am_ereignistag : beschwerdeRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja := by
  decide +kernel

/-- § 24 Abs 7 und 8 DSG: Das Bundesverwaltungsgericht kann befasst werden, wenn sich die
    Datenschutzbehörde nicht mit der Beschwerde befasst oder die betroffene Person nicht innerhalb
    von drei Monaten über Stand oder Ergebnis informiert hat. `einbringung` ist der Tag der Beschwerde, `pruefTag` der
    Tag, an dem gefragt wird; bis dahin sei keine Unterrichtung erfolgt. Bis zum gleich bezifferten Tag drei Monate
    später `nein`, danach `ja`; ist dieser Tag frei, bis zum nächsten Werktag `offen`. -/
def bvwgAnrufbar (behoerdeBefasstSich : Bool) (einbringung pruefTag : AustrianLawLean.Grundlagen.Datum) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if !behoerdeBefasstSich then .ja
  else AustrianLawLean.Grundlagen.Wertung.Wertung.nicht
    (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung
      (AustrianLawLean.Grundlagen.Datum.plusMonate einbringung 3) pruefTag)

/-- Befund: Einen Tag nach Ablauf von drei Monaten ohne Unterrichtung (Beschwerde am 11. Jänner 2027, Frage am 13. April 2027) ist
    das Bundesverwaltungsgericht anrufbar, ob sich die Behörde befasst oder nicht. -/
theorem bvwg_ab_vier_monaten (b : Bool) : bvwgAnrufbar b ⟨2027, 1, 11⟩ ⟨2027, 4, 13⟩ = .ja := by
  cases b <;> decide +kernel

/-- Befund: Je länger die Unterrichtung ausbleibt, desto eher ist das Bundesverwaltungsgericht
    anrufbar; nie umgekehrt: Ist es an einem Tag anrufbar, so auch an jedem späteren. -/
theorem bvwg_ab_vier_monaten_monoton (b : Bool) (e : AustrianLawLean.Grundlagen.Datum)
    {t u : AustrianLawLean.Grundlagen.Datum} (h : t.toTag ≤ u.toTag) (hm : bvwgAnrufbar b e t = .ja) :
    bvwgAnrufbar b e u = .ja := by
  cases b
  · rfl
  · simp only [bvwgAnrufbar, Bool.not_true, Bool.false_eq_true, ite_false,
      AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung] at hm ⊢
    revert hm
    generalize AustrianLawLean.Grundlagen.Fristende.Ende.aus _ _ = ende
    intro hm
    cases ende with
    | am x =>
      simp only [AustrianLawLean.Grundlagen.Fristende.Ende.rechtzeitig] at hm ⊢
      by_cases ht : t.toTag ≤ x
      · simp [ht, AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool, AustrianLawLean.Grundlagen.Wertung.Wertung.nicht] at hm
      · have : ¬ u.toTag ≤ x := fun h3 => ht (Nat.le_trans h h3)
        simp [this, AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool, AustrianLawLean.Grundlagen.Wertung.Wertung.nicht]
    | offen f s =>
      simp only [AustrianLawLean.Grundlagen.Fristende.Ende.rechtzeitig] at hm ⊢
      by_cases ht : t.toTag ≤ f
      · simp [ht, AustrianLawLean.Grundlagen.Wertung.Wertung.nicht] at hm
      · by_cases hs : s < t.toTag
        · have h1 : ¬ u.toTag ≤ f := fun h3 => ht (Nat.le_trans h h3)
          have h2 : s < u.toTag := Nat.lt_of_lt_of_le hs h
          simp [h1, h2, AustrianLawLean.Grundlagen.Wertung.Wertung.nicht]
        · simp [ht, hs, AustrianLawLean.Grundlagen.Wertung.Wertung.nicht] at hm

/-- Beispiele für beide Ausgänge: Am letzten Tag der drei Monate noch nicht, am Tag danach ja; befasst sich die Behörde
    gar nicht, jederzeit; endet die Frist am Sonntag, dem 11. April 2027, ist am Montag offen. -/
example :
    bvwgAnrufbar true ⟨2027, 2, 10⟩ ⟨2027, 5, 10⟩ = .nein ∧ bvwgAnrufbar true ⟨2027, 2, 10⟩ ⟨2027, 5, 11⟩ = .ja ∧
    bvwgAnrufbar false ⟨2027, 2, 10⟩ ⟨2027, 2, 10⟩ = .ja ∧ bvwgAnrufbar true ⟨2027, 1, 11⟩ ⟨2027, 4, 12⟩ = .offen := by
  decide +kernel

/-! ## § 4 Abs 4: Einwilligung des Kindes -/

/-- § 4 Abs 4 DSG: Ist die Einwilligung des Kindes selbst bei einem ihm direkt angebotenen Dienst der
    Informationsgesellschaft rechtmäßig (ab vollendetem 14. Lebensjahr)? -/
def einwilligungKindDienste (alter : Nat) : Bool := decide (14 ≤ alter)

theorem dienste_ab_14 : einwilligungKindDienste 13 = false ∧ einwilligungKindDienste 14 = true := by decide

end AustrianLawLean.DSG.Grundrecht
