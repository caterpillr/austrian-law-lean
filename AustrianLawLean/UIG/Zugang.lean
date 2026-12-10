import AustrianLawLean.UIG.Schranken
import AustrianLawLean.IFG.Verfahren

/-!
# Zugang, Form, Kosten und Fristen im Umweltinformationsgesetz (§§ 4 Abs 1, 5 UIG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. UIG § 4 (`NOR40062555`), § 5 (`NOR40173087`),
§ 9 (`NOR40062561`); AVG § 32 (`NOR12063019`), § 33 (`NOR40254631`); IFG § 8 (`NOR40260542`).

Zitate:
* **§ 4 Abs 1 UIG:** „Das Recht auf freien Zugang zu Umweltinformationen, die bei den
  informationspflichtigen Stellen vorhanden sind oder für sie bereitgehalten werden, wird jeder
  natürlichen oder juristischen Person ohne Nachweis eines Rechtsanspruches oder eines rechtlichen
  Interesses nach Maßgabe der folgenden Bestimmungen gewährleistet. Umweltinformationen sind
  vorhanden, wenn sie sich im Besitz der informationspflichtigen Stelle befinden und von ihr erstellt
  wurden oder bei ihr eingegangen sind. Umweltinformationen werden bereitgehalten, wenn eine
  natürliche oder juristische Person, die selbst nicht informationspflichtige Stelle ist,
  Umweltinformationen für eine informationspflichtige Stelle aufbewahrt und diese Stelle darauf
  einen Übermittlungsanspruch hat.“
* **§ 5 Abs 1 UIG:** „Das Begehren auf Mitteilung von Umweltinformationen kann schriftlich oder
  soweit es der Natur der Sache nach tunlich erscheint, mündlich gestellt werden. Dies kann in jeder
  technischen Form geschehen, die die informationspflichtige Stelle zu empfangen in der Lage ist. Geht
  aus einem angebrachten Begehren der Inhalt oder der Umfang der gewünschten Mitteilung nicht
  ausreichend klar hervor, so ist dem/der Informationssuchenden innerhalb einer zwei Wochen nicht
  übersteigenden Frist eine schriftliche Präzisierung des Ansuchens aufzutragen. Der/Die
  Informationssuchende ist dabei zu unterstützen. Bei Entsprechung dieses Präzisierungsauftrags gilt
  das Begehren als an dem Tag des Einlangens des präzisierten Ansuchens bei der
  informationspflichtigen Stelle eingebracht.“
* **§ 5 Abs 2 UIG:** „Wird das Begehren an eine informationspflichtige Stelle gerichtet, die nicht über
  die Umweltinformationen verfügt, so hat sie es – falls ihr bekannt ist, dass eine andere
  informationspflichtige Stelle über die Informationen verfügt – möglichst rasch an diese
  weiterzuleiten oder den/die Informationssuchende/n auf andere ihr bekannte informationspflichtige
  Stellen hinzuweisen, die über diese Informationen verfügen könnten, sofern dies sachlich geboten
  ist oder im Interesse des/der Informationssuchenden liegt. Der/Die Informationssuchende ist von der
  Weiterleitung seines/ihres Begehrens jedenfalls zu verständigen.“
* **§ 5 Abs 4 UIG** (Auszug): „Die begehrte Mitteilung ist in jener Form zu erteilen, die im Einzelfall
  vom/von der Informationssuchenden verlangt wird oder in einer anderen Form, wenn dies zweckmäßig
  ist, wobei der elektronischen Datenübermittlung, nach Maßgabe vorhandener Mittel, der Vorzug zu
  geben ist. […] Die Gründe für die Wahl eines anderen Formates oder einer anderen Form sind
  anzugeben und dem/der Informationssuchenden so bald wie möglich, spätestens jedoch innerhalb eines
  Monats nach Eingang des Antrags bei der informationspflichtigen Stelle mitzuteilen.“
* **§ 5 Abs 5 UIG:** „Der Zugang zu öffentlichen Verzeichnissen oder Listen und die Einsichtnahme in
  die beantragten Umweltinformationen an Ort und Stelle sind unentgeltlich. Kaufpreise oder
  Schutzgebühren für Publikationen bleiben davon unberührt. Für die Bereitstellung von
  Umweltinformationen kann die Bundesregierung mit Verordnung Kostenersätze festlegen. Kaufpreise,
  Schutzgebühren und Kostenersätze für die Bereitstellung von Umweltinformationen dürfen jedoch eine
  angemessene Höhe nicht überschreiten.“
* **§ 5 Abs 6 UIG:** „Dem Begehren ist ohne unnötigen Aufschub unter Berücksichtigung etwaiger
  vom/von der Informationssuchenden angegebener Termine, spätestens aber innerhalb eines Monats zu
  entsprechen. Kann diese Frist auf Grund des Umfanges oder der Komplexität der begehrten Information
  nicht eingehalten werden, besteht die Möglichkeit, diese Frist auf bis zu zwei Monate zu erstrecken.
  In diesem Fall ist der/die Informationssuchende von der Verlängerung der Frist unter Angabe von
  Gründen so bald wie möglich, spätestens jedoch vor Ablauf der einmonatigen Frist zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §8" --gericht Vwgh` (acht Treffer, alle gelesen).
* **VwGH 2013/07/0081** (ECLI:AT:VWGH:2013:2013070081.X01 und .X02), Rechtssätze: Die
  Beantwortungsfrist nach § 5 Abs 6 UIG und ihre Erstreckung beziehen sich auf die faktische
  Informationserteilung oder -verweigerung in der Verfahrensphase, die dem bescheidförmigen Verfahren nach § 8
  UIG vorgelagert ist (X01); Gegenstand des Verfahrens ist das Begehren nach seinem erkennbaren
  Erklärungswert (X02, Stammrechtssatz aus 99/04/0042).
* **VwGH Ro 2023/02/0016** (ECLI:AT:VWGH:2025:RO2023020016.J06): Das Recht nach § 4 Abs 1 UIG besteht
  unabhängig von Rechtsanspruch oder rechtlichem Interesse (in `Schranken.lean` ausgewiesen).

## Befunde

* **Vorhanden oder bereitgehalten (`bereitgehalten_ohne_uebermittlungsanspruch_fehlt`):** Bewahrt ein
  nicht informationspflichtiger Dritter Daten auf, zählen sie nur als „bereitgehalten“, wenn die
  Stelle darauf einen Übermittlungsanspruch hat (§ 4 Abs 1 Satz 3).
* **Zwei Wochen Präzisierung, ein bis zwei Monate Mitteilung (`praezisierungsfrist_grenze`,
  `verspaetete_verlaengerung_unwirksam`):** Eine Präzisierungsfrist über 14 Tagen widerspricht § 5
  Abs 1 Satz 3 („zwei Wochen nicht übersteigend“). Eine Verlängerung der einmonatigen Antwortfrist auf
  zwei Monate wirkt nach § 5 Abs 6 nur, wenn die Gründe vor Ablauf des ersten Monats mitgeteilt
  werden.
* **Ein Monat im UIG gegen vier Wochen im IFG (`ein_monat_uig_vs_vier_wochen_ifg`):** Bei Einlangen am
  4. Mai 2026 enden vier Wochen nach § 8 Abs 1 IFG am 1. Juni 2026, ein Monat nach § 5 Abs 6 UIG
  nach der Lesart unten (mit Verschiebung nach § 33 Abs 2 AVG) wegen Fronleichnam (4. Juni) erst am
  5. Juni 2026, ohne Verschiebung am 4. Juni. Bei der maximalen Erstreckung (2 Monate im UIG gegen
  4 + 4 Wochen im IFG) sind zwei Monate immer länger als acht Wochen (mindestens 59 gegen 56 Tage).
* **Register und Einsicht vor Ort immer kostenlos (`register_und_einsicht_immer_kostenlos`):** Anders
  als Publikationen oder die Bereitstellung gegen Kostenersatz dürfen der Zugang zu öffentlichen
  Verzeichnissen oder Listen (vgl. die Pflicht zu Listen und Verzeichnissen in § 9 Abs 6 Z 3) und die
  Einsichtnahme an Ort und Stelle nicht entgeltpflichtig gemacht werden (§ 5 Abs 5 Satz 1). Der Satz entfaltet
  `kostenPruefung`.

**Annahmen und Lesarten:** (1) Die Fristen des § 5 Abs 1 und 6 sind Lesarten. § 5 Abs 6 nennt keinen
Fristbeginn („innerhalb eines Monats“); das Modell beginnt mit dem Einlangen (so sagen es § 5 Abs 4 und § 8 Abs 1
für ihre Fristen) und rechnet nach `AVG/Fristen.lean` (§ 32 Abs 2 AVG Monatsfrist, Verschiebung nach § 33 Abs 2
AVG an freien Tagen). Ob das AVG diese Frist überhaupt erfasst, ist offen: VwGH 2013/07/0081 ordnet sie der
faktischen Phase vor dem Bescheidverfahren zu. Ohne die Verschiebung endet die Frist im Beispiel am 4. Juni 2026.
Dasselbe gilt für „zwei Wochen nicht übersteigend“ in § 5 Abs 1 (gelesen als höchstens 14 Tage) und für
„bis zu zwei Monate“. (2) „Vor Ablauf der einmonatigen Frist“ in § 5 Abs 6 wird als Zugang spätestens am Endtag
dieser Frist abgebildet. (3) Ob das Begehren unklar ist, ein zweckmäßiges anderes Format vorliegt oder
Umfang oder Komplexität die Erstreckung tragen, sind Parameter. (4) Dass ein Kostenersatz nach § 5 Abs 5
Satz 3 nur mit Verordnung der Bundesregierung zulässig ist (`verordnungVorhanden`), ist eine Lesart: Der Satz sagt
„kann … festlegen“, und die Verordnung selbst ist nicht modelliert.

## Nicht modelliert

* Konkrete Sätze von Kostenersätzen durch Verordnung der Bundesregierung (§ 5 Abs 5 Satz 3).
* Unterjährige Teilverlängerungen zwischen einem und zwei Monaten („bis zu zwei Monate“) und die
  Stundenzählung innerhalb des letzten Tags.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UIG.Zugang

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.UIG.Begriff
open AustrianLawLean.UIG.Schranken

/-- Art des Vorliegens bei der Stelle nach § 4 Abs 1 Sätze 2 und 3 UIG. -/
inductive Verfuegbarkeit where
  /-- § 4 Abs 1 Satz 2: Im Besitz der Stelle (erstellt oder eingegangen). -/
  | vorhanden
  /-- § 4 Abs 1 Satz 3: Von einem Dritten für die Stelle aufbewahrt mit Übermittlungsanspruch. -/
  | bereitgehalten (uebermittlungsanspruch : Bool)
  /-- Information liegt weder bei der Stelle noch bereitgehalten vor. -/
  | nichtVorhanden
  deriving DecidableEq, Repr

/-- Liegt die Information im Sinn des § 4 Abs 1 Sätze 2 bis 3 UIG vor? -/
def verfuegbar (v : Verfuegbarkeit) : Bool :=
  match v with
  | .vorhanden => true
  | .bereitgehalten anspruch => anspruch
  | .nichtVorhanden => false

/-- Merkmal des Antrags auf Mitteilung von Umweltinformationen (§§ 4, 5 UIG). -/
structure Begehren where
  /-- Gegenstand nach § 2 UIG samt Bundeskompetenz. -/
  gegenstand : Gegenstand
  /-- Verfügbarkeit bei der angefragten Stelle (§ 4 Abs 1). -/
  verfuegbarkeit : Verfuegbarkeit := .vorhanden
  /-- Schrankenlage (§§ 4 Abs 2, 6 UIG). -/
  schranken : SchrankenLage := {}
  /-- § 5 Abs 1 Satz 1: Schriftlich oder (soweit tunlich) mündlich in empfangbarer technischer Form. -/
  formZulaessig : Bool := true
  /-- § 5 Abs 1 Satz 3: Inhalt oder Umfang ohne Präzisierung noch nicht ausreichend klar. -/
  unklarOhnePraezisierung : Bool := false
  /-- § 5 Abs 2: Bekanntsein einer anderen zuständigen informationspflichtigen Stelle (falls
      `nichtVorhanden`). -/
  andereStelleBekannt : Bool := false
  /-- § 4 Abs 1: Ob der Antragsteller ein rechtliches Interesse nachweist (ohne Bedeutung für das
      Zugangsrecht). -/
  rechtlichesInteresseNachgewiesen : Bool := false
  deriving DecidableEq, Repr

/-- Ausgang des Mitteilungsbegehrens nach §§ 3, 4, 5, 6 UIG. -/
inductive Ausgang where
  /-- § 3 Abs 1: Angefragte Stelle ist nach dem Bundes-UIG nicht informationspflichtig (oder es fehlt
      die Bundesgesetzgebungskompetenz). -/
  | nichtInformationspflichtig
  /-- § 2 UIG: Keine Umweltinformation im Sinn des Gesetzes. -/
  | keineUmweltinformation
  /-- § 5 Abs 1 Satz 1: Nicht in einer empfangbaren oder tunlichen Form beantragt. -/
  | formmangel
  /-- § 5 Abs 1 Satz 3: Schriftliche Präzisierung binnen höchstens 14 Tagen aufzutragen. -/
  | praezisierungAuftragen
  /-- § 5 Abs 2: Weiterleitung an bekannte andere Stelle oder Hinweis darauf (samt Verständigung). -/
  | weiterleitenOderHinweisen
  /-- Information ist weder bei der Stelle vorhanden noch ist eine andere Stelle bekannt. -/
  | nichtVorhandenKeineAndereBekannt
  /-- §§ 4 Abs 1, 5 Abs 3, 6 Abs 4: Umweltinformation ist mitzuteilen. -/
  | mitteilung
  /-- § 6 Abs 1: Mitteilung darf unterbleiben. -/
  | ablehnungAbs1
  /-- § 6 Abs 2: Mitteilung darf unterbleiben (nur bei Nicht-Kerndaten). -/
  | ablehnungAbs2
  deriving DecidableEq, Repr

/-- §§ 2 bis 6 UIG: Entscheidung über ein Umweltinformationsbegehren. -/
def entscheide (s : Stelle) (b : Begehren) : Ausgang :=
  if !Begriff.informationspflichtig s b.gegenstand.bundeskompetenz then .nichtInformationspflichtig
  else if !Begriff.istUmweltinformation b.gegenstand then .keineUmweltinformation
  else if !b.formZulaessig then .formmangel
  else if b.unklarOhnePraezisierung then .praezisierungAuftragen
  else if !verfuegbar b.verfuegbarkeit then
    if b.andereStelleBekannt then .weiterleitenOderHinweisen
    else .nichtVorhandenKeineAndereBekannt
  else
    match pruefeSchranken b.schranken with
    | .frei => .mitteilung
    | .ablehnbarAbs1 => .ablehnungAbs1
    | .ablehnbarAbs2 => .ablehnungAbs2

/-- Befund (§ 4 Abs 1 Satz 1 UIG), Definitionssatz: Das Ergebnis hängt niemals davon ab, ob der Antragsteller
    ein rechtliches Interesse oder einen Rechtsanspruch nachweist. `entscheide` liest das Feld
    `rechtlichesInteresseNachgewiesen` nicht; der Satz zeigt das, er beweist nichts darüber hinaus. -/
theorem ohne_rechtsinteresse_gleicher_ausgang (s : Stelle) (b : Begehren) (r : Bool) :
    entscheide s { b with rechtlichesInteresseNachgewiesen := r } = entscheide s b := by
  rfl

/-- Befund (§ 4 Abs 1 Satz 3): Die Information, die ein Dritter aufbewahrt, ist nur dann „bereitgehalten“,
    wenn die Stelle darauf einen Übermittlungsanspruch hat; ohne ihn liegt sie nicht vor. -/
theorem bereitgehalten_ohne_uebermittlungsanspruch_fehlt :
    verfuegbar (.bereitgehalten false) = false ∧ verfuegbar (.bereitgehalten true) = true := by
  decide

/-! ## Fristen (§ 5 Abs 1 und Abs 6 UIG) -/

/-- § 5 Abs 1 Satz 3 UIG: Ein Präzisierungsauftrag darf zwei Wochen nicht übersteigen. Lesart: höchstens
    14 Tage. -/
def praezisierungsfristZulaessig (tage : Nat) : Bool :=
  decide (tage ≤ 14)

/-- § 5 Abs 1 Satz 3 UIG: Beidseitige Grenzabsicherung der Lesart: 14 Tage zulässig, 15 Tage überschreiten
    zwei Wochen. -/
theorem praezisierungsfrist_grenze :
    praezisierungsfristZulaessig 14 = true ∧ praezisierungsfristZulaessig 15 = false := by
  decide

/-- § 5 Abs 6 Satz 1 UIG: Regelantwortfrist von einem Monat. Lesart: ab Einlangen des Begehrens und gerechnet
    wie eine AVG-Frist (§ 32 Abs 2, § 33 Abs 2 AVG; siehe Annahmen). -/
def standardFristEnde (k : Kalender) (einlangen : Datum) : Tag :=
  fristEndeMonate k einlangen 1

/-- § 5 Abs 6 Satz 2 UIG: Höchstens mögliche Erstreckung auf zwei Monate. Lesart wie bei `standardFristEnde`
    (ab Einlangen, § 32 Abs 2 und § 33 Abs 2 AVG). Die Erstreckung „auf bis zu zwei Monate“ um weniger ist nicht
    modelliert. -/
def verlaengerteFristEnde (k : Kalender) (einlangen : Datum) : Tag :=
  fristEndeMonate k einlangen 2

/-- § 5 Abs 6 Satz 2 und 3 UIG: Die Erstreckung ist wirksam, wenn Umfang oder Komplexität sie
    erfordern und der Antragsteller unter Angabe von Gründen „vor Ablauf der einmonatigen Frist“ verständigt
    wird. Lesart: spätestens am letzten Tag der einmonatigen Frist (der Endtag zählt noch mit). -/
def verlaengerungWirksam (k : Kalender) (einlangen : Datum) (umfangOderKomplexitaet : Bool)
    (verstaendigtAm : Option Tag) : Bool :=
  umfangOderKomplexitaet && (match verstaendigtAm with
    | none => false
    | some t => decide (t ≤ standardFristEnde k einlangen))

/-- Geltendes Ende der Antwortfrist nach § 5 Abs 6 UIG. -/
def geltendeFristEnde (k : Kalender) (einlangen : Datum) (umfangOderKomplexitaet : Bool)
    (verstaendigtAm : Option Tag) : Tag :=
  if verlaengerungWirksam k einlangen umfangOderKomplexitaet verstaendigtAm then
    verlaengerteFristEnde k einlangen
  else standardFristEnde k einlangen

/-- Befund (§ 5 Abs 6 Satz 3, Lesart des Fristendes): Erfolgt die Verständigung erst nach Ablauf der
    Einmonatsfrist, bleibt es bei der Einmonatsfrist. -/
theorem verspaetete_verlaengerung_unwirksam (k : Kalender) (e : Datum) (t : Tag) (u : Bool)
    (h : standardFristEnde k e < t) :
    geltendeFristEnde k e u (some t) = standardFristEnde k e := by
  have hnot : ¬ t ≤ standardFristEnde k e := Nat.not_le.mpr h
  simp [geltendeFristEnde, verlaengerungWirksam, hnot]

/-- Befund (§ 5 Abs 6 UIG vs. § 8 Abs 1 IFG, Lesart der Fristrechnung): Bei Einlangen am 4. Mai 2026 enden vier
    Wochen nach § 8 Abs 1 IFG am 1. Juni 2026, ein Monat nach § 5 Abs 6 UIG wegen Fronleichnam (4. Juni) mit
    Verschiebung nach § 33 Abs 2 AVG erst am 5. Juni 2026 (vier Tage später). -/
theorem ein_monat_uig_vs_vier_wochen_ifg :
    IFG.Verfahren.zugangsfristEnde kalender2026 (tagNr 2026 5 4) = tagNr 2026 6 1 ∧
    standardFristEnde kalender2026 ⟨2026, 5, 4⟩ = tagNr 2026 6 5 ∧
    tagNr 2026 6 1 < tagNr 2026 6 5 := by
  decide

/-! ## Kosten (§ 5 Abs 5 UIG) -/

/-- Art des Zugangs für die Kostenprüfung nach § 5 Abs 5 UIG. -/
inductive Zugangsart where
  /-- Zugang zu öffentlichen Verzeichnissen oder Listen (§ 5 Abs 5 Satz 1). -/
  | verzeichnisOderListe
  /-- Einsichtnahme an Ort und Stelle (§ 5 Abs 5 Satz 1). -/
  | einsichtVorOrt
  /-- Kaufpreis oder Schutzgebühr für Publikationen (§ 5 Abs 5 Satz 2). -/
  | publikation (betragCent : Nat) (angemessen : Bool)
  /-- Verordnungsweiser Kostenersatz für Bereitstellung (§ 5 Abs 5 Satz 3). -/
  | bereitstellung (betragCent : Nat) (verordnungVorhanden : Bool) (angemessen : Bool)
  deriving DecidableEq, Repr

/-- Ergebnis der Kostenprüfung nach § 5 Abs 5 UIG. -/
inductive KostenErgebnis where
  /-- Unentgeltlich (0 Cent). -/
  | kostenlos
  /-- Zulässiger Kostenersatz bzw. Kaufpreis in Cent. -/
  | entgeltCent (cent : Nat)
  /-- Unzulässig: unangemessene Höhe (§ 5 Abs 5 Satz 4) oder, nach der Lesart in den Annahmen, fehlende
      Verordnung (§ 5 Abs 5 Satz 3). -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 5 Abs 5 UIG: Prüfung von Unentgeltlichkeit und Kostenersatz. -/
def kostenPruefung : Zugangsart → KostenErgebnis
  | .verzeichnisOderListe => .kostenlos
  | .einsichtVorOrt => .kostenlos
  | .publikation c ang => if ang then .entgeltCent c else .unzulaessig
  | .bereitstellung c vo ang => if vo && ang then .entgeltCent c else .unzulaessig

/-- Befund (§ 5 Abs 5 Satz 1), Definitionssatz: Zugang zu Verzeichnissen/Listen und Einsichtnahme vor Ort
    sind immer kostenlos (`kostenPruefung` entfaltet). -/
theorem register_und_einsicht_immer_kostenlos :
    kostenPruefung .verzeichnisOderListe = .kostenlos ∧
    kostenPruefung .einsichtVorOrt = .kostenlos := by
  decide

/-- Nicht-Leerheit: Jeder Ausgang von `entscheide` und alle Varianten von `kostenPruefung` werden
    erreicht. -/
example :
    let g : Gegenstand := { kategorie := some .z1Umweltbestandteile }
    let gKern : Gegenstand := { kategorie := some .z2Faktoren }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    entscheide s { gegenstand := { g with bundeskompetenz := false } } = .nichtInformationspflichtig ∧
    entscheide s { gegenstand := { g with materielleForm := false } } = .keineUmweltinformation ∧
    entscheide s { gegenstand := g, formZulaessig := false } = .formmangel ∧
    entscheide s { gegenstand := g, unklarOhnePraezisierung := true } = .praezisierungAuftragen ∧
    entscheide s { gegenstand := g, verfuegbarkeit := .nichtVorhanden, andereStelleBekannt := true }
      = .weiterleitenOderHinweisen ∧
    entscheide s { gegenstand := g, verfuegbarkeit := .nichtVorhanden }
      = .nichtVorhandenKeineAndereBekannt ∧
    entscheide s { gegenstand := g } = .mitteilung ∧
    entscheide s { gegenstand := g, schranken := { abs1 := { interneMitteilung := true } } }
      = .ablehnungAbs1 ∧
    entscheide s { gegenstand := gKern, schranken := { abs2 := { z5GeistigesEigentum := true } } }
      = .ablehnungAbs2 ∧
    kostenPruefung (.publikation 500 true) = .entgeltCent 500 ∧
    kostenPruefung (.bereitstellung 5000 true false) = .unzulaessig := by
  decide

end AustrianLawLean.UIG.Zugang
