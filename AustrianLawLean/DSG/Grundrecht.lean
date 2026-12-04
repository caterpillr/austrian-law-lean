/-!
# Datenschutzgesetz: Grundrecht auf Datenschutz und Beschwerde (§ 1 und § 24 DSG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. DSG Art. 1 § 1 (`NOR40139563`), Art. 2 § 24
(`NOR40262693`).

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DSG §24" --gericht Vwgh`.
* **VwGH Ra 2021/04/0009** (ECLI:AT:VWGH:2026:RA2021040009.L01, DSG § 24 Abs 4), im Wortlaut: „§ 24
  Abs. 4 DSG stellt für den Beginn der Präklusionsfrist darauf ab, wann der Beschwerdeführer Kenntnis
  vom beschwerenden Ereignis erlangt hat. Das beschwerende Ereignis in Zusammenhang mit einer
  Verletzung im Recht auf Löschung ist die Kenntnis von der Weigerung, dem Löschungsbegehren
  nachzukommen.“ Das Modell macht daraus nichts Eigenes: Der Aufrufer setzt den Zeitpunkt des
  beschwerenden Ereignisses ein (bei einem Löschungsbegehren also die Ablehnung).
* **VwGH Ra 2024/04/0586** (ECLI:AT:VWGH:2026:RA2024040586.L05, DSG § 1 Abs 1, § 24 Abs 5 und 6), im
  Wortlaut: „Die Geltendmachung einer Verletzung im Recht auf Geheimhaltung ist nicht auf eine
  Handlung des Verantwortlichen ausgerichtet.“ (Nicht modelliert: § 24 Abs 5 und 6.)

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
  Ab dem vierten Monat ohne Unterrichtung steht der Weg zum Bundesverwaltungsgericht immer offen;
  je länger die Behörde nicht unterrichtet, desto eher, nie umgekehrt.

**Annahmen:** (1) Fristen zählen in ganzen Monaten, „ein Jahr“ sind 12, „drei Jahre“ 36 Monate;
die tagesgenaue Berechnung (§ 32 AVG) ist nicht modelliert. (2) Das schutzwürdige Interesse, der
überwiegende Interessenvorrang und die Frage, ob ein Gesetz aus den Gründen des Art 8 Abs 2 EMRK
notwendig ist, sind Parameter (unbestimmte Begriffe).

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

namespace AustrianLawLean.DSG.Grundrecht

/-! ## § 1 Abs 1 und 2: Geheimhaltungsanspruch und Beschränkung -/

/-- Sachlage zu § 1 Abs 1 DSG. -/
structure Datum where
  /-- Parameter: Besteht (abgesehen von Satz 2) ein schutzwürdiges Interesse an der Geheimhaltung
      (§ 1 Abs 1 Satz 1, unbestimmter Rechtsbegriff)? -/
  schutzwuerdigesInteresse : Bool
  /-- § 1 Abs 1 Satz 2: Die Daten sind infolge ihrer allgemeinen Verfügbarkeit einem
      Geheimhaltungsanspruch nicht zugänglich. -/
  allgemeinVerfuegbar : Bool
  /-- § 1 Abs 1 Satz 2: Die Daten sind wegen mangelnder Rückführbarkeit auf den Betroffenen einem
      Geheimhaltungsanspruch nicht zugänglich. -/
  nichtRueckfuehrbar : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Ein Anspruch auf Geheimhaltung besteht, soweit ein schutzwürdiges Interesse besteht;
    nach Satz 2 ist das Interesse bei allgemeiner Verfügbarkeit oder mangelnder Rückführbarkeit
    ausgeschlossen. -/
def interesseBesteht (d : Datum) : Bool :=
  d.schutzwuerdigesInteresse && !d.allgemeinVerfuegbar && !d.nichtRueckfuehrbar

/-- Wer greift in das Geheimhaltungsinteresse ein? (§ 1 Abs 2 Satz 1: „bei Eingriffen einer
    staatlichen Behörde nur auf Grund von Gesetzen“.) -/
inductive Eingreifer where
  /-- Ein anderer als eine staatliche Behörde (Private, Unternehmen). -/
  | privat
  /-- Eine staatliche Behörde. -/
  | behoerde
  deriving DecidableEq, Repr

/-- Sachlage zu § 1 Abs 2 DSG. -/
structure Eingriff where
  /-- Wer verwendet die Daten? -/
  eingreifer : Eingreifer
  /-- § 1 Abs 2 Satz 1: Die Verwendung liegt im lebenswichtigen Interesse des Betroffenen. -/
  lebenswichtigesInteresse : Bool
  /-- § 1 Abs 2 Satz 1: Die Verwendung erfolgt mit Zustimmung des Betroffenen. -/
  zustimmung : Bool
  /-- Parameter: Die Beschränkung dient der Wahrung überwiegender berechtigter Interessen eines
      anderen (Abwägung, unbestimmter Rechtsbegriff). -/
  ueberwiegendesInteresseEinesAnderen : Bool
  /-- § 1 Abs 2 Satz 1: Bei einer Behörde besteht ein Gesetz, das aus den in Art 8 Abs 2 EMRK
      genannten Gründen notwendig ist. -/
  gesetzNachArt8Emrk : Bool
  /-- § 1 Abs 2 Satz 2: Es geht um Daten, die ihrer Art nach besonders schutzwürdig sind. -/
  besondersSchutzwuerdigeDaten : Bool
  /-- § 1 Abs 2 Satz 2: Das Gesetz dient wichtigen öffentlichen Interessen und legt angemessene
      Garantien fest. -/
  wichtigesOeffentlichesInteresseMitGarantien : Bool
  /-- § 1 Abs 2 Satz 3: Der Eingriff erfolgt in der gelindesten, zum Ziel führenden Art. -/
  gelindestesMittel : Bool
  deriving DecidableEq, Repr

/-- Beurteilung einer Verwendung nach § 1 Abs 1 und 2. -/
inductive Beurteilung where
  /-- § 1 Abs 1: Es besteht gar kein Geheimhaltungsanspruch (kein schutzwürdiges Interesse). -/
  | keinGeheimhaltungsanspruch
  /-- Die Beschränkung des Anspruchs ist nach Abs 2 zulässig. -/
  | zulaessig
  /-- Die Beschränkung ist nach den Voraussetzungen des Abs 2 nicht zulässig (Verletzung des
      Grundrechts, soweit der Anspruch besteht). -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 1 Abs 2 DSG: Besteht ein Geheimhaltungsanspruch, ist die Beschränkung zulässig, wenn
    (a) die Verwendung im lebenswichtigen Interesse oder mit Zustimmung erfolgt, oder (b) sie zur
    Wahrung überwiegender berechtigter Interessen eines anderen erfolgt und, bei einer Behörde,
    ein Gesetz nach Art 8 Abs 2 EMRK besteht, das bei besonders schutzwürdigen Daten zusätzlich
    wichtige öffentliche Interessen und Garantien vorsieht. Satz 3 (gelindestes, zum Ziel
    führendes Mittel) knüpft an „zulässige Beschränkungen“ an; das Modell wendet ihn deshalb nur auf
    Fall (b) an (**Lesart** nach dem Wortlaut, keine Judikatur; siehe Befunde). -/
def beurteile (d : Datum) (e : Eingriff) : Beurteilung :=
  if !interesseBesteht d then .keinGeheimhaltungsanspruch
  else if e.lebenswichtigesInteresse || e.zustimmung then .zulaessig
  else if e.gelindestesMittel && e.ueberwiegendesInteresseEinesAnderen
      && (e.eingreifer == .privat
          || (e.gesetzNachArt8Emrk
              && (!e.besondersSchutzwuerdigeDaten || e.wichtigesOeffentlichesInteresseMitGarantien)))
  then .zulaessig
  else .unzulaessig

/-- Befund: Allgemein verfügbare Daten haben kein schutzwürdiges Interesse (§ 1 Abs 1 Satz 2). -/
theorem allgemein_verfuegbar_kein_anspruch (d : Datum) (e : Eingriff)
    (h : d.allgemeinVerfuegbar = true) : beurteile d e = .keinGeheimhaltungsanspruch := by
  simp [beurteile, interesseBesteht, h]

/-- Befund: Eine Behörde ohne Zustimmung, ohne lebenswichtiges Interesse und ohne Gesetz nach
    Art 8 Abs 2 EMRK darf nie eingreifen, wenn ein Geheimhaltungsanspruch besteht. -/
theorem behoerde_braucht_gesetz (d : Datum) (e : Eingriff)
    (hd : interesseBesteht d = true) (hb : e.eingreifer = .behoerde)
    (hl : e.lebenswichtigesInteresse = false) (hz : e.zustimmung = false)
    (hg : e.gesetzNachArt8Emrk = false) : beurteile d e = .unzulaessig := by
  simp [beurteile, hd, hb, hl, hz, hg]

/-- Befund: Mit Zustimmung des Betroffenen (oder bei lebenswichtigem Interesse) ist die Verwendung
    zulässig, wenn ein Geheimhaltungsanspruch besteht; auf das gelindeste Mittel kommt es im Modell
    dabei nicht an (**Lesart**, siehe Befunde). -/
theorem zustimmung_genuegt (d : Datum) (e : Eingriff)
    (hd : interesseBesteht d = true) (hz : e.zustimmung = true) : beurteile d e = .zulaessig := by
  simp [beurteile, hd, hz]

/-- Befund: Eine Beschränkung (weder Zustimmung noch lebenswichtiges Interesse) ist unzulässig, wenn
    der Eingriff nicht in der gelindesten, zum Ziel führenden Art erfolgt (Satz 3), auch bei
    überwiegendem Interesse eines anderen. -/
theorem beschraenkung_ohne_gelindestes_mittel_unzulaessig (d : Datum) (e : Eingriff)
    (hd : interesseBesteht d = true) (hl : e.lebenswichtigesInteresse = false)
    (hz : e.zustimmung = false) (hm : e.gelindestesMittel = false) :
    beurteile d e = .unzulaessig := by
  simp [beurteile, hd, hl, hz, hm]

/-- Ein Datum mit schutzwürdigem Interesse (für die Beispiele). -/
def beispielDatum : Datum :=
  { schutzwuerdigesInteresse := true, allgemeinVerfuegbar := false, nichtRueckfuehrbar := false }

/-- Eine private Verwendung mit Zustimmung im gelindesten Mittel (für die Beispiele). -/
def beispielPrivat : Eingriff :=
  { eingreifer := .privat, lebenswichtigesInteresse := false, zustimmung := true,
    ueberwiegendesInteresseEinesAnderen := false, gesetzNachArt8Emrk := false,
    besondersSchutzwuerdigeDaten := false, wichtigesOeffentlichesInteresseMitGarantien := false,
    gelindestesMittel := true }

/-- Beispiele zur Lesart: Eine Beschränkung wegen überwiegenden Interesses eines anderen scheitert
    am gelindesten Mittel, die Zustimmung nicht. -/
example :
    beurteile beispielDatum { beispielPrivat with
      zustimmung := false, ueberwiegendesInteresseEinesAnderen := true } = .zulaessig ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := false, ueberwiegendesInteresseEinesAnderen := true,
      gelindestesMittel := false } = .unzulaessig ∧
    beurteile beispielDatum { beispielPrivat with gelindestesMittel := false } = .zulaessig := by
  decide

/-- Beispiele (Nicht-Leerheit, alle drei Ausgänge): Eine Firma verwendet die Telefonnummer eines
    Kunden mit dessen Zustimmung (zulässig); ohne Zustimmung und ohne überwiegendes Interesse
    (unzulässig); allgemein verfügbare Daten (kein Anspruch). Eine Behörde braucht zusätzlich ein
    Gesetz. -/
example :
    beurteile beispielDatum beispielPrivat = .zulaessig ∧
    beurteile beispielDatum { beispielPrivat with zustimmung := false } = .unzulaessig ∧
    beurteile { beispielDatum with allgemeinVerfuegbar := true } beispielPrivat
      = .keinGeheimhaltungsanspruch ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := false,
      ueberwiegendesInteresseEinesAnderen := true } = .zulaessig ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := false,
      ueberwiegendesInteresseEinesAnderen := true, eingreifer := .behoerde } = .unzulaessig ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := false,
      ueberwiegendesInteresseEinesAnderen := true, eingreifer := .behoerde,
      gesetzNachArt8Emrk := true } = .zulaessig ∧
    beurteile beispielDatum { beispielPrivat with
      zustimmung := false,
      ueberwiegendesInteresseEinesAnderen := true, eingreifer := .behoerde,
      gesetzNachArt8Emrk := true, besondersSchutzwuerdigeDaten := true } = .unzulaessig := by
  decide

/-! ## § 24 Abs 4, 7, 8: Beschwerde an die Datenschutzbehörde -/

/-- § 24 Abs 4 DSG: Der Anspruch auf Behandlung einer Beschwerde besteht, wenn sie binnen eines
    Jahres (12 Monate) nach Kenntnis vom beschwerenden Ereignis und längstens binnen drei Jahren
    (36 Monate) nach dem Ereignis eingebracht wird. Alle Zeitpunkte sind Monate seit einem
    beliebigen Bezugspunkt. Eine unmögliche Zeitfolge (Kenntnis vor dem Ereignis oder Einbringung
    vor der Kenntnis) ist keine Frage der Rechtzeitigkeit: `none`. -/
def beschwerdeRechtzeitig (kenntnis ereignis einbringung : Nat) : Option Bool :=
  if kenntnis < ereignis || einbringung < kenntnis then none
  else some (decide (einbringung ≤ kenntnis + 12 ∧ einbringung ≤ ereignis + 36))

/-- Befund: Eine rechtzeitige Beschwerde ist nie später als drei Jahre nach dem Ereignis
    eingebracht. -/
theorem beschwerde_hoechstens_drei_jahre (k e b : Nat)
    (h : beschwerdeRechtzeitig k e b = some true) : b ≤ e + 36 := by
  unfold beschwerdeRechtzeitig at h
  split at h
  · cases h
  · simp at h
    omega

/-- Befund: Bei unmöglicher Zeitfolge antwortet das Modell weder „rechtzeitig“ noch „verspätet“. -/
theorem beschwerde_unmoegliche_zeitfolge :
    beschwerdeRechtzeitig 10 10 0 = none ∧ beschwerdeRechtzeitig 0 5 3 = none := by
  decide

/-- Befund: Erfährt jemand erst 30 Monate nach dem Ereignis davon (sonst gilt das Jahr ab
    Kenntnis), bleiben ihm nur sechs Monate; im 7. Monat nach der Kenntnis ist es zu spät. -/
theorem spaete_kenntnis_hilft_nur_bis_zur_dreijahresfrist :
    beschwerdeRechtzeitig 30 0 36 = some true ∧ beschwerdeRechtzeitig 30 0 37 = some false := by
  decide

/-- Beispiele für beide Ausgänge: Ereignis und Kenntnis im Monat 0; im Monat 12 ist die
    Beschwerde rechtzeitig, im Monat 13 nicht. -/
example :
    beschwerdeRechtzeitig 0 0 12 = some true ∧ beschwerdeRechtzeitig 0 0 13 = some false := by
  decide

/-- § 24 Abs 7 und 8 DSG: Das Bundesverwaltungsgericht kann befasst werden, wenn sich die
    Datenschutzbehörde nicht mit der Beschwerde befasst oder die betroffene Person nicht innerhalb
    von drei Monaten über Stand oder Ergebnis informiert hat. `monateOhneUnterrichtung` sind die
    Monate seit Einbringung der Beschwerde, in denen keine Unterrichtung erfolgt ist. -/
def bvwgAnrufbar (behoerdeBefasstSich : Bool) (monateOhneUnterrichtung : Nat) : Bool :=
  !behoerdeBefasstSich || 3 < monateOhneUnterrichtung

/-- Befund: Ab dem vierten Monat ohne Unterrichtung ist das Bundesverwaltungsgericht immer
    anrufbar. -/
theorem bvwg_ab_vier_monaten (b : Bool) (m : Nat) (h : 4 ≤ m) : bvwgAnrufbar b m = true := by
  cases b <;> simp [bvwgAnrufbar] <;> omega

/-- Befund: Je länger die Unterrichtung ausbleibt, desto eher ist das Bundesverwaltungsgericht
    anrufbar; nie umgekehrt. Ab dem vierten Monat ohne Unterrichtung steht der Weg offen. -/
theorem bvwg_ab_vier_monaten_monoton (b : Bool) {m n : Nat} (h : m ≤ n)
    (hm : bvwgAnrufbar b m = true) : bvwgAnrufbar b n = true := by
  cases b <;> simp [bvwgAnrufbar] at hm ⊢ <;> omega

/-- Beispiele für beide Ausgänge: Nach drei Monaten ohne Unterrichtung noch nicht, nach vier
    Monaten ja; befasst sich die Behörde gar nicht, jederzeit. -/
example :
    bvwgAnrufbar true 3 = false ∧ bvwgAnrufbar true 4 = true ∧ bvwgAnrufbar false 0 = true := by
  decide

end AustrianLawLean.DSG.Grundrecht
