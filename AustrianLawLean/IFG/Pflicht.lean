import AustrianLawLean.IFG.Geheimhaltung
import AustrianLawLean.AVG.Fristen

/-!
# Wer ist informationspflichtig, und was ist proaktiv zu veröffentlichen? (Art 22a B-VG; §§ 1, 2, 4, 13, 20 IFG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. B-VG Art 22a (`NOR40260260`), IFG § 1
(`NOR40260535`), § 2 (`NOR40260536`), § 4 (`NOR40260556`), § 13 (`NOR40260547`), § 20
(`NOR40260554`). Eine künftige Fassung von § 4 (abgefragt mit `--datum 2027-06-01`) ist
unverändert.

Zitate:
* **Art 22a Abs 1 B-VG:** „Die mit der Besorgung von Geschäften der Bundesverwaltung oder der
  Landesverwaltung betrauten Organe, die Organe der ordentlichen Gerichtsbarkeit, die
  Verwaltungsgerichte, der Verwaltungsgerichtshof und der Verfassungsgerichtshof haben Informationen
  von allgemeinem Interesse in einer für jedermann zugänglichen Art und Weise zu veröffentlichen,
  soweit und solange diese nicht gemäß Abs. 2 geheim zu halten sind. Gemeinden mit weniger als 5 000
  Einwohnern sind nicht zur Veröffentlichung verpflichtet; sie können solche Informationen nach
  Maßgabe dieser Bestimmung veröffentlichen.“
* **Art 22a Abs 3 B-VG** (Auszug): „Jedermann hat das Recht auf Zugang zu Informationen gegenüber den
  sonstigen der Kontrolle des Rechnungshofes oder eines Landesrechnungshofes unterliegenden
  Stiftungen, Fonds, Anstalten und Unternehmungen, sofern 1. im Fall der Beteiligung des Bundes, des
  Landes oder der Gemeinde allein oder gemeinsam mit anderen der Zuständigkeit des Rechnungshofes
  unterliegenden Rechtsträgern an der Unternehmung eine Beteiligung von mindestens 50 vH des Stamm-,
  Grund- oder Eigenkapitals besteht oder 2. der Bund, das Land oder die Gemeinde allein oder gemeinsam
  mit anderen der Zuständigkeit des Rechnungshofes unterliegenden Rechtsträgern durch finanzielle oder
  sonstige wirtschaftliche oder organisatorische Maßnahmen die Unternehmung tatsächlich beherrscht
  oder 3. es sich um eine Unternehmung jeder weiteren Stufe, bei der die Voraussetzungen gemäß der
  Z 1 oder der Z 2 vorliegen, handelt. […]“
* **§ 2 Abs 1 IFG:** „Information im Sinne dieses Bundesgesetzes ist jede amtlichen oder
  unternehmerischen Zwecken dienende Aufzeichnung im Wirkungsbereich eines Organs, im Tätigkeitsbereich
  einer Stiftung, eines Fonds oder einer Anstalt oder im Geschäftsbereich einer Unternehmung,
  unabhängig von der Form, in der sie vorhanden und verfügbar ist.“
* **§ 2 Abs 2 IFG:** „Informationen von allgemeinem Interesse im Sinne dieses Bundesgesetzes sind
  Informationen, die einen allgemeinen Personenkreis betreffen oder für einen solchen relevant sind,
  insbesondere solche Geschäftseinteilungen, Geschäftsordnungen, Tätigkeitsberichte, Amtsblätter,
  amtliche Statistiken, von informationspflichtigen Stellen erstellte oder in Auftrag gegebene
  Studien, Gutachten, Umfragen, Stellungnahmen und Verträge. Verträge über einen Wert (§§ 13 bis 18 des
  Bundesvergabegesetzes 2018 – BVergG 2018, BGBl. I Nr. 65/2018) von mindestens 100 000 Euro sind
  jedenfalls von allgemeinem Interesse.“
* **§ 4 Abs 1 IFG:** „Informationen von allgemeinem Interesse sind von den mit der Besorgung von
  Geschäften der Bundesverwaltung oder der Landesverwaltung betrauten Organen, von den Organen der
  ordentlichen Gerichtsbarkeit, von den Verwaltungsgerichten, vom Verwaltungsgerichtshof und vom
  Verfassungsgerichtshof ehestmöglich in einer für jedermann zugänglichen Art und Weise im Internet zu
  veröffentlichen und bereit zu halten, soweit und solange sie nicht der Geheimhaltung (§ 6)
  unterliegen und solange ein allgemeines Interesse daran angenommen werden kann. Gemeinden mit
  weniger als 5 000 Einwohnern sind nicht zur Veröffentlichung verpflichtet; sie können solche
  Informationen nach Maßgabe dieser Bestimmung veröffentlichen.“
* **§ 13 Abs 1 IFG:** „Für die der Kontrolle des Rechnungshofes oder eines Landesrechnungshofes
  unterliegenden Stiftungen, Fonds, Anstalten und Unternehmungen (§ 1 Z 5) und den Rechtsschutz gegen
  deren Entscheidungen gelten, soweit sie nicht mit der Besorgung von Geschäften der Bundesverwaltung
  oder der Landesverwaltung betraut sind, die Bestimmungen des 3. Abschnitts dieses Bundesgesetzes
  sinngemäß und nach Maßgabe der folgenden Bestimmungen.“
* **§ 13 Abs 3 IFG:** „Ausgenommen von der Informationspflicht nach diesem Bundesgesetz sind
  börsennotierte Gesellschaften sowie rechtlich selbständige Unternehmungen, die auf Grund von
  Beteiligungen oder sonst unmittelbar oder mittelbar unter dem beherrschenden Einfluss einer
  börsennotierten Gesellschaft stehen (abhängige Unternehmungen).“
* **§ 20 Abs 3 IFG:** „§ 4 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 5/2024 ist nur auf
  Informationen von allgemeinem Interesse anzuwenden, die ab dem 1. September 2025 entstehen; früher
  entstandene Informationen von allgemeinem Interesse können nach Maßgabe der genannten Bestimmung
  veröffentlicht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "IFG §4"` bei VwGH (ein Rechtssatz) und VfGH (kein Treffer).
* **VwGH Ra 2026/09/0032** (ECLI:AT:VWGH:2026:RA2026090032.L01), Rechtssatz: „Informationen von
  allgemeinem Interesse (Art. 22a Abs. 1 B-VG) sind vielmehr bereits nach §§ 4 f IFG ‚proaktiv‘ in einem
  Informationsregister zu veröffentlichen.“ Das Modell kennt das Register nicht (nicht modelliert), nur die
  Pflicht. Der Satz sagt auch, dass für das Informationsbegehren ein öffentliches Interesse nicht
  vorausgesetzt ist (siehe `Zugang.lean`).
Siehe auch die Hinweise in `Geheimhaltung.lean`, `Zugang.lean` und `Verfahren.lean`.

## Befunde

* **Kleine Gemeinden müssen nicht, dürfen aber (`kleine_gemeinde_nie_pflicht`):** Eine Gemeinde mit
  weniger als 5 000 Einwohnern ist nie zur Veröffentlichung verpflichtet (§ 4 Abs 1 Satz 2). Das
  Modell liefert dann `freiwillig`, nicht „verboten“ und nicht „geheim“. Bei genau 5 000 Einwohnern
  gilt die Pflicht (`gemeinde_5000_pflicht`).
* **Altbestand ist freiwillig (`vor_stichtag_nie_pflicht`):** Informationen, die vor dem 1. September 2025
  entstanden sind, müssen nicht veröffentlicht werden (§ 20 Abs 3).
* **Verträge ab 100 000 Euro (`grosser_vertrag_ist_allgemeines_interesse`):** Ein Vertrag mit einem
  Wert ab 100 000 Euro ist stets von allgemeinem Interesse; er ist dann zu veröffentlichen, sobald der
  Stichtag überschritten ist, keine Gemeinde unter 5 000 Einwohnern beteiligt ist und kein
  Geheimhaltungsgrund vorliegt (`vertrag_ab_100000_pflicht`).
* **Gerichte und Selbstverwaltung (`privat_und_selbstverwaltung_nicht_adressat`, `vertrag_ab_100000_pflicht`):**
  Gerichte trifft die Veröffentlichungspflicht (Art 22a Abs 1 B-VG; das Beispiel der Verträge läuft über
  `.gericht`); Selbstverwaltungskörper und Private nennt § 4 Abs 1 nicht (`nichtAdressat`). Für den
  Zugang auf Antrag haben Gerichte keine Pflicht (siehe `Zugang.lean`).
* **Börsennotierte sind ausgenommen (`boersennotiert_nie_informationspflichtig`):** Auch Unternehmungen
  unter beherrschendem Einfluss einer börsennotierten Gesellschaft (§ 13 Abs 3), selbst wenn der Bund
  zu 100 vH beteiligt ist.
* **Offene Geheimhaltungswertung (§ 4 Abs 1 mit § 6 Abs 1 Z 7 lit a IFG, § 1 Abs 1 DSG):** Bleibt
  `Geheimhaltung.geheim i.geheim` wegen einer offenen Wertung in `DSG.Grundrecht.Datum` offen
  (`Geheimhaltung.Ergebnis.offen`), liefert `pflicht` den eigenen Offen-Ausgang `Pflicht.offenGeheimhaltung`,
  nie `Pflicht.pflicht`. Monotonie, Bestimmtheitserhalt und Exaktheit über `Geheimhaltung.Lage.Verfeinert`
  sind bewiesen (`pflicht_monoton`, `pflicht_bestimmt_bleibt`, `pflicht_exakt`).
* **Offene Annahme des allgemeinen Interesses (AP 208, Issue #750; `vertrag_ohne_entscheidung_offen`, `pflicht_exakt_interesse`):**
  „solange ein allgemeines Interesse daran angenommen werden kann“ (§ 4 Abs 1) ist eine Wertung
  (`Information.interesseAngenommen`, Voreinstellung `Wertung.offen`, vorher `Bool := true`). Ist die Information frei und
  von allgemeinem Interesse (§ 2 Abs 2), das Interesse aber offen, liefert `pflicht` den eigenen Ausgang
  `Pflicht.offenInteresse`, nie `Pflicht.pflicht`. Bei `ja` und `nein` rechnet das Modell wie mit dem früheren `true`
  und `false`. `offenGeheimhaltung` geht `offenInteresse` vor (die Geheimhaltung wird zuerst geprüft); Monotonie,
  Bestimmtheitserhalt und Exaktheit gelten für beide Offen-Ausgänge.

**Annahmen:** Ob eine Information einen allgemeinen Personenkreis betrifft (Parameter, `Bool`), ist ein unbestimmter Rechtsbegriff;
ob ein allgemeines Interesse noch angenommen werden kann, ist eine dreiwertige Wertung als Eingabe des Aufrufers. Die Einwohnerzahl ist die
der Gemeinde zum maßgeblichen Zeitpunkt (das Gesetz sagt nicht, welcher; Parameter). Die Prüfung von § 6
IFG (`i.geheim`) übernimmt die dreiwertige Datenschutz-Wertung aus `IFG.Geheimhaltung`.

## Nicht modelliert

* Die Zuständigkeit (§ 3: das Organ, das die Information erstellt oder in Auftrag gegeben hat; die
  Referenzversion bei identischen Kopien), das Informationsregister (§ 4 Abs 2, § 5, Inkrafttreten erst
  drei Monate nach der Kundmachung der Verfügbarkeit, § 20 Abs 1 und 2), Form und Barrierefreiheit der
  Veröffentlichung (§ 5 Abs 2), Gemeindeverbände (§ 1 Z 1) bei der Einwohnergrenze.
* Wer im Einzelfall „mit der Besorgung von Geschäften der Bundesverwaltung oder der Landesverwaltung
  betraut“ ist, und die Berechnung des Werts nach §§ 13 bis 18 BVergG 2018 (Parameter, in Cent).
* Rechtsfolgen bei Verstoß gegen die Veröffentlichungspflicht (das Gesetz nennt keine eigene).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IFG.Pflicht

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.DSG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (entscheideWertung entscheideWertung_ne_offen entscheideWertung_verfeinert)

/-- § 20 Abs 3 IFG: Stichtag 1. September 2025. -/
def stichtag : Tag := tagNr 2025 9 1

/-- § 4 Abs 1 Satz 2 IFG, Art 22a Abs 1 Satz 2 B-VG: Grenze der Einwohnerzahl für Gemeinden. -/
def gemeindeGrenze : Nat := 5000

/-- § 2 Abs 2 Satz 2 IFG: 100 000 Euro in Cent. -/
def grosserVertragCent : Nat := 10000000

/-- § 1 Z 4 und 5, § 13 Abs 1 und 3 IFG, Art 22a Abs 3 B-VG: Eine Stiftung, ein Fonds, eine Anstalt oder
    Unternehmung, die nicht mit Geschäften der Bundes- oder Landesverwaltung betraut ist. -/
structure Privat where
  /-- Stiftung, Fonds oder Anstalt (§ 1 Z 4) statt Unternehmung (§ 1 Z 5). -/
  stiftungFondsAnstalt : Bool
  /-- Sie unterliegt der Kontrolle des Rechnungshofes oder eines Landesrechnungshofes. -/
  rechnungshofKontrolle : Bool
  /-- Beteiligung der öffentlichen Hand am Kapital in vH (§ 1 Z 5 erster Fall). -/
  beteiligungVH : Nat := 0
  /-- Die öffentliche Hand beherrscht die Unternehmung tatsächlich (§ 1 Z 5 zweiter Fall). -/
  beherrscht : Bool := false
  /-- Unternehmung jeder weiteren Stufe, bei der die Voraussetzungen vorliegen (§ 1 Z 5 letzter Fall). -/
  weitereStufe : Bool := false
  /-- Börsennotiert oder abhängig von einer börsennotierten Gesellschaft (§ 13 Abs 3). -/
  boersennotiertOderAbhaengig : Bool := false
  deriving DecidableEq, Repr

/-- § 1 Z 4 und 5, § 13 Abs 3 IFG; Art 22a Abs 3 B-VG: Ist der private Rechtsträger
    informationspflichtig? Stiftungen, Fonds und Anstalten unter Kontrolle des Rechnungshofes immer;
    Unternehmungen bei Beteiligung ab 50 vH, tatsächlicher Beherrschung oder weiterer Stufe; nie die
    börsennotierten und von ihnen abhängigen. -/
def Privat.informationspflichtig (p : Privat) : Bool :=
  p.rechnungshofKontrolle && !p.boersennotiertOderAbhaengig &&
  (p.stiftungFondsAnstalt || decide (50 ≤ p.beteiligungVH) || p.beherrscht || p.weitereStufe)

/-- Wer informationspflichtig sein kann (Art 22a Abs 1 bis 3 B-VG, § 1 IFG). -/
inductive Stelle where
  /-- Organ, das mit Geschäften der Bundes- oder Landesverwaltung betraut ist (§ 1 Z 1 und 3); bei
      einer Gemeinde die Einwohnerzahl. -/
  | verwaltung (gemeindeEinwohner : Option Nat)
  /-- Organ der ordentlichen Gerichtsbarkeit, Verwaltungsgericht, VwGH, VfGH (§ 4 Abs 1); gemeint ist die
      Gerichtsbarkeit; die monokratische Justizverwaltung ist nach den Materialien Bundesverwaltung und wird
      als `verwaltung none` abgebildet (siehe `Zugang.lean`). -/
  | gericht
  /-- Gesetzlich eingerichteter Selbstverwaltungskörper (§ 1 Z 2), nicht mit Geschäften der Bundes- oder
      Landesverwaltung betraut. -/
  | selbstverwaltung
  /-- Stiftung, Fonds, Anstalt oder Unternehmung (§ 1 Z 4 und 5). -/
  | privat (p : Privat)
  deriving DecidableEq, Repr

/-- Eine Information (§ 2 IFG). -/
structure Information where
  /-- Tag der Entstehung (§ 20 Abs 3). -/
  entstehung : Tag
  /-- § 2 Abs 2 Satz 1: betrifft einen allgemeinen Personenkreis oder ist für ihn relevant (Parameter). -/
  allgemeinerPersonenkreis : Bool := false
  /-- § 2 Abs 2 Satz 2: Wert eines Vertrags nach §§ 13 bis 18 BVergG 2018 in Cent; `none`: kein Vertrag. -/
  vertragswertCent : Option Nat := none
  /-- § 4 Abs 1: Ein allgemeines Interesse kann (noch) angenommen werden. Wertung (unbestimmter Rechtsbegriff, „solange ein allgemeines Interesse daran angenommen werden kann“),
      Voreinstellung `Wertung.offen` (AP 208, Issue #750; vorher `Bool := true`). -/
  interesseAngenommen : Wertung := .offen
  /-- Lage nach § 6 IFG. -/
  geheim : Geheimhaltung.Lage := {}
  deriving DecidableEq, Repr

/-- § 2 Abs 2 IFG: Information von allgemeinem Interesse. Verträge ab 100 000 Euro sind es jedenfalls. -/
def Information.allgemeinesInteresse (i : Information) : Bool :=
  i.allgemeinerPersonenkreis ||
  (match i.vertragswertCent with
    | none => false
    | some w => decide (grosserVertragCent ≤ w))

/-- Die Antwort auf die Frage: Muss veröffentlicht werden? -/
inductive Pflicht where
  /-- Zu veröffentlichen (§ 4 Abs 1 Satz 1, Art 22a Abs 1 B-VG). -/
  | pflicht
  /-- Keine Pflicht, aber erlaubt: Gemeinde unter 5 000 Einwohnern (§ 4 Abs 1 Satz 2) oder Information,
      die vor dem 1. September 2025 entstanden ist (§ 20 Abs 3). -/
  | freiwillig
  /-- Nicht zu veröffentlichen: die ganze Information unterliegt der Geheimhaltung (§ 4 Abs 1, § 6). -/
  | geheim
  /-- Nur ein Teil ist geheim, der Rest ist zu veröffentlichen (§ 6 Abs 2). -/
  | teilweiseGeheim
  /-- Die Geheimhaltungsprüfung nach § 6 Abs 1 Z 7 lit a IFG iVm § 1 Abs 1 DSG ist offen; ob
      Veröffentlichungspflicht oder Geheimhaltung greift, steht nicht fest. -/
  | offenGeheimhaltung
  /-- Kein allgemeines Interesse (mehr), keine Veröffentlichungspflicht (§ 4 Abs 1). -/
  | keinAllgemeinesInteresse
  /-- Es besteht kein Geheimhaltungsgrund, die Information ist von allgemeinem Interesse nach § 2 Abs 2, aber ob ein allgemeines Interesse (noch) angenommen werden kann
      (§ 4 Abs 1: „solange ein allgemeines Interesse daran angenommen werden kann“), ist offen (`interesseAngenommen = Wertung.offen`); weder Pflicht noch keine Pflicht steht fest. -/
  | offenInteresse
  /-- § 4 Abs 1 und Art 22a Abs 1 nennen diese Stelle nicht: keine Veröffentlichungspflicht nach
      diesen Bestimmungen. -/
  | nichtAdressat
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Pflicht`: die Offen-Ausgänge `offenGeheimhaltung` und `offenInteresse` werden durch jeden bestimmten Ausgang verfeinert. -/
def Pflicht.Verfeinert (a b : Pflicht) : Prop :=
  a = .offenGeheimhaltung ∨ a = .offenInteresse ∨ a = b

/-- Informationsordnung auf `Information`: verfeinert `geheim` über `Geheimhaltung.Lage.Verfeinert` und
    lässt die übrigen Felder gleich. -/
def Information.Verfeinert (i i' : Information) : Prop :=
  i.entstehung = i'.entstehung ∧
  i.allgemeinerPersonenkreis = i'.allgemeinerPersonenkreis ∧
  i.vertragswertCent = i'.vertragswertCent ∧
  Wertung.Verfeinert i.interesseAngenommen i'.interesseAngenommen ∧
  i.geheim.Verfeinert i'.geheim

/-- Alle Wertungsfelder einer `Information` (`interesseAngenommen` und im Feld `geheim`) sind entschieden. -/
def Information.entschieden (i : Information) : Prop := i.geheim.entschieden ∧ i.interesseAngenommen ≠ .offen

/-- § 4 Abs 1 am Ende: Nach der Geheimhaltung bleibt die Frage des allgemeinen Interesses. Ein Vertrag oder eine Information für einen allgemeinen Personenkreis (`ai`) ist zu veröffentlichen, solange ein
    allgemeines Interesse daran angenommen werden kann (`ia = ja`); bei `nein` oder ohne Information von allgemeinem Interesse (§ 2 Abs 2) gilt `keinAllgemeinesInteresse`; bei `offen` `offenInteresse`
    (nie „Pflicht“ und nie „keine Pflicht“). Bei entschiedener Wertung wie das frühere `ai && interesseAngenommen`. -/
def Pflicht.nachInteresse (ai : Bool) (ia : Wertung) : Pflicht :=
  if ai then
    match ia with
    | .ja => .pflicht
    | .nein => .keinAllgemeinesInteresse
    | .offen => .offenInteresse
  else .keinAllgemeinesInteresse

/-- Der Ausgang nach der Geheimhaltungsprüfung: geheim, teilweise geheim, offen (Geheimhaltung) oder, wenn die Information frei ist, die Frage des allgemeinen Interesses (`Pflicht.nachInteresse`). -/
def Pflicht.nachGeheimhaltung (g : Geheimhaltung.Ergebnis) (ai : Bool) (ia : Wertung) : Pflicht :=
  match g with
  | .geheim => .geheim
  | .teilweise => .teilweiseGeheim
  | .offen => .offenGeheimhaltung
  | .frei => Pflicht.nachInteresse ai ia

/-- § 4 Abs 1, § 20 Abs 3 IFG; Art 22a Abs 1 B-VG: Muss die Stelle die Information proaktiv
    veröffentlichen? Geprüft in dieser Reihenfolge: Adressat; kleine Gemeinde; Altbestand; Geheimhaltung;
    allgemeines Interesse. Die Reihenfolge ist keine gesetzliche Vorgabe, sie entscheidet nur, welcher
    Grund gemeldet wird. Ist die Geheimhaltung offen, steht `offenGeheimhaltung` vor der Frage des allgemeinen Interesses; ist die Information frei und
    das allgemeine Interesse nicht entschieden (`interesseAngenommen = offen`), steht `offenInteresse`, nie `pflicht`. -/
def pflicht (s : Stelle) (i : Information) : Pflicht :=
  match s with
  | .selbstverwaltung | .privat _ => .nichtAdressat
  | s =>
    let kleineGemeinde : Bool := match s with
      | .verwaltung (some n) => decide (n < gemeindeGrenze)
      | _ => false
    if kleineGemeinde then .freiwillig
    else if i.entstehung < stichtag then .freiwillig
    else Pflicht.nachGeheimhaltung (Geheimhaltung.geheim i.geheim) i.allgemeinesInteresse i.interesseAngenommen

/-- Befund: Eine Gemeinde mit weniger als 5 000 Einwohnern ist nie zur Veröffentlichung verpflichtet. -/
theorem kleine_gemeinde_nie_pflicht (n : Nat) (h : n < gemeindeGrenze) (i : Information) :
    pflicht (.verwaltung (some n)) i = .freiwillig := by
  simp [pflicht, h]

/-- Befund: Bei genau 5 000 Einwohnern gilt die Pflicht (die Ausnahme verlangt „weniger als“): ein
    aktueller Tätigkeitsbericht ohne Geheimhaltungsgrund ist zu veröffentlichen. -/
theorem gemeinde_5000_pflicht :
    pflicht (.verwaltung (some 5000))
      { entstehung := tagNr 2026 3 1, allgemeinerPersonenkreis := true, interesseAngenommen := .ja } = .pflicht := by
  decide

/-- Befund: Altbestand vor dem 1. September 2025 ist nie zu veröffentlichen (freiwillig möglich). -/
theorem vor_stichtag_nie_pflicht (s : Stelle) (i : Information) (h : i.entstehung < stichtag)
    (hs1 : s ≠ .selbstverwaltung) (hs2 : ∀ p, s ≠ .privat p) : pflicht s i = .freiwillig := by
  cases s with
  | verwaltung n => cases n <;> simp [pflicht, h]
  | gericht => simp [pflicht, h]
  | selbstverwaltung => exact absurd rfl hs1
  | privat p => exact absurd rfl (hs2 p)

/-- Befund (§ 2 Abs 2 Satz 2): Ein Vertrag ab 100 000 Euro ist stets von allgemeinem Interesse. -/
theorem grosser_vertrag_ist_allgemeines_interesse (i : Information) (w : Nat)
    (hw : grosserVertragCent ≤ w) (hv : i.vertragswertCent = some w) :
    i.allgemeinesInteresse = true := by
  simp [Information.allgemeinesInteresse, hv, hw]

/-- Befund: Ein Vertrag ab 100 000 Euro, entstanden nach dem Stichtag, ohne Geheimhaltungsgrund und bei
    einer Stelle mit Veröffentlichungspflicht ist zu veröffentlichen, solange das Interesse nicht
    weggefallen ist (`interesseAngenommen = ja`: ohne diese Entscheidung ist das Ergebnis `offenInteresse`, siehe `vertrag_ohne_entscheidung_offen`). -/
theorem vertrag_ab_100000_pflicht (e : Tag) (w : Nat) (he : stichtag ≤ e) (hw : grosserVertragCent ≤ w) :
    pflicht .gericht { entstehung := e, vertragswertCent := some w, interesseAngenommen := .ja } = .pflicht := by
  have h1 : ¬ e < stichtag := Nat.not_lt.mpr he
  simp [pflicht, h1, Information.allgemeinesInteresse, hw, Geheimhaltung.geheim, Pflicht.nachGeheimhaltung,
    Pflicht.nachInteresse, Geheimhaltung.Lage.grundVorhanden, Geheimhaltung.Z7.erfuellt, Geheimhaltung.Z7.interesseBetroffen,
    Wertung.oder, Wertung.und, Wertung.ofBool]

/-- Hilfssatz (Fallunterscheidung): Welcher Zweig von `pflicht` gilt, hängt nur von der Stelle und vom Entstehungstag ab: kein Adressat, Altbestand oder kleine Gemeinde (`freiwillig`)
    oder der Hauptast (`Pflicht.nachGeheimhaltung`). -/
theorem pflicht_gabel (s : Stelle) (i : Information) :
    (∀ i' : Information, i.entstehung = i'.entstehung → pflicht s i' = .nichtAdressat) ∨
    (∀ i' : Information, i.entstehung = i'.entstehung → pflicht s i' = .freiwillig) ∨
    (∀ i' : Information, i.entstehung = i'.entstehung →
      pflicht s i' = Pflicht.nachGeheimhaltung (Geheimhaltung.geheim i'.geheim) i'.allgemeinesInteresse i'.interesseAngenommen) := by
  cases s with
  | selbstverwaltung => left; intro i' _; simp [pflicht]
  | privat p => left; intro i' _; simp [pflicht]
  | gericht =>
      by_cases h : i.entstehung < stichtag
      · right; left; intro i' he; simp [pflicht, h, ← he]
      · right; right; intro i' he; simp [pflicht, h, ← he]
  | verwaltung n =>
      cases n with
      | none =>
          by_cases h : i.entstehung < stichtag
          · right; left; intro i' he; simp [pflicht, h, ← he]
          · right; right; intro i' he; simp [pflicht, h, ← he]
      | some n =>
          by_cases hn : n < gemeindeGrenze
          · right; left; intro i' he; simp [pflicht, hn]
          · by_cases h : i.entstehung < stichtag
            · right; left; intro i' he; simp [pflicht, hn, h, ← he]
            · right; right; intro i' he; simp [pflicht, hn, h, ← he]

/-- Hilfssatz: `Pflicht.nachGeheimhaltung` ist monoton in der Geheimhaltungsprüfung und im allgemeinen Interesse. -/
theorem Pflicht.nachGeheimhaltung_monoton {g g' : Geheimhaltung.Ergebnis} (ai : Bool) {ia ia' : Wertung}
    (hg : Geheimhaltung.Ergebnis.Verfeinert g g') (hi : Wertung.Verfeinert ia ia') :
    Pflicht.Verfeinert (Pflicht.nachGeheimhaltung g ai ia) (Pflicht.nachGeheimhaltung g' ai ia') := by
  unfold Geheimhaltung.Ergebnis.Verfeinert at hg
  unfold Wertung.Verfeinert at hi
  unfold Pflicht.Verfeinert
  cases g <;> cases g' <;> cases ai <;> cases ia <;> cases ia' <;>
    simp_all [Pflicht.nachGeheimhaltung, Pflicht.nachInteresse]

/-- **Satz (Monotonie, `pflicht`):** Verfeinerung der Wertungen in `i.geheim` und von `interesseAngenommen` verfeinert das Ergebnis
    von `pflicht`. -/
theorem pflicht_monoton (s : Stelle) {i i' : Information} (h : i.Verfeinert i') :
    Pflicht.Verfeinert (pflicht s i) (pflicht s i') := by
  obtain ⟨he, hp, hv, hi, hg⟩ := h
  have hai : i.allgemeinesInteresse = i'.allgemeinesInteresse := by
    simp [Information.allgemeinesInteresse, hp, hv]
  have hk := Pflicht.nachGeheimhaltung_monoton i.allgemeinesInteresse (Geheimhaltung.geheim_monoton hg) hi
  rcases pflicht_gabel s i with H | H | H
  · rw [H i rfl, H i' he]; exact Or.inr (Or.inr rfl)
  · rw [H i rfl, H i' he]; exact Or.inr (Or.inr rfl)
  · rw [H i rfl, H i' he, ← hai]; exact hk

/-- **Satz (bestimmt bleibt bestimmt, `pflicht`):** Steht das Ergebnis fest (weder `offenGeheimhaltung` noch `offenInteresse`), ändert keine Verfeinerung der Wertungen es. -/
theorem pflicht_bestimmt_bleibt (s : Stelle) {i i' : Information} (h : i.Verfeinert i')
    (hb : pflicht s i ≠ .offenGeheimhaltung) (hb2 : pflicht s i ≠ .offenInteresse) : pflicht s i' = pflicht s i := by
  rcases pflicht_monoton s h with ho | ho | heq
  · exact absurd ho hb
  · exact absurd ho hb2
  · exact heq.symm

/-- Hilfssatz: Ist `pflicht s i` einer der beiden Offen-Ausgänge, liegt die Stelle im Hauptast (Adressat, keine kleine Gemeinde, kein Altbestand), und `pflicht` ersetzt dort
    jede Lage und jede Wertung des allgemeinen Interesses ohne Verzweigung (`Pflicht.nachGeheimhaltung`). -/
theorem pflicht_hauptast (s : Stelle) (i : Information) (ho : pflicht s i = .offenGeheimhaltung ∨ pflicht s i = .offenInteresse) :
    pflicht s i = Pflicht.nachGeheimhaltung (Geheimhaltung.geheim i.geheim) i.allgemeinesInteresse i.interesseAngenommen ∧
    ∀ (g : Geheimhaltung.Lage) (ia : Wertung),
      pflicht s { i with geheim := g, interesseAngenommen := ia } =
        Pflicht.nachGeheimhaltung (Geheimhaltung.geheim g) i.allgemeinesInteresse ia := by
  rcases pflicht_gabel s i with H | H | H
  · have := H i rfl; rw [this] at ho; simp at ho
  · have := H i rfl; rw [this] at ho; simp at ho
  · exact ⟨H i rfl, fun g ia => H _ rfl⟩


/-- **Satz (Exaktheit, `pflicht`):** Liefert `pflicht s i` den Ausgang `Pflicht.offenGeheimhaltung`,
    existieren zwei entschiedene Verfeinerungen `i1` und `i2` mit verschiedenen bestimmten Ergebnissen
    (`geheim`/`teilweiseGeheim` einerseits und `pflicht`/`keinAllgemeinesInteresse` andererseits). -/
theorem pflicht_exakt (s : Stelle) (i : Information) (ho : pflicht s i = .offenGeheimhaltung) :
    ∃ i1 i2 : Information, i.Verfeinert i1 ∧ i.Verfeinert i2 ∧ i1.entschieden ∧ i2.entschieden ∧
      pflicht s i1 ≠ pflicht s i2 := by
  obtain ⟨h0, h1⟩ := pflicht_hauptast s i (Or.inl ho)
  have hgo : Geheimhaltung.geheim i.geheim = .offen := by
    rw [h0] at ho
    revert ho
    cases h : Geheimhaltung.geheim i.geheim <;> simp [Pflicht.nachGeheimhaltung, Pflicht.nachInteresse] <;>
      (cases i.allgemeinesInteresse <;> cases i.interesseAngenommen <;> simp)
  obtain ⟨g1, g2, hg1, hg2, he1, he2, hres1, hres2⟩ := Geheimhaltung.geheim_exakt i.geheim hgo
  have hia := entscheideWertung_verfeinert i.interesseAngenommen .ja
  have hia2 : entscheideWertung i.interesseAngenommen .ja ≠ .offen :=
    entscheideWertung_ne_offen _ _ (by decide)
  refine ⟨{ i with geheim := g1, interesseAngenommen := entscheideWertung i.interesseAngenommen .ja },
    { i with geheim := g2, interesseAngenommen := entscheideWertung i.interesseAngenommen .ja },
    ⟨rfl, rfl, rfl, hia, hg1⟩, ⟨rfl, rfl, rfl, hia, hg2⟩, ⟨he1, hia2⟩, ⟨he2, hia2⟩, ?_⟩
  rw [h1, h1, hres1, hres2]
  generalize entscheideWertung i.interesseAngenommen .ja = x
  cases i.geheim.nurTeil <;> cases i.allgemeinesInteresse <;> cases x <;> simp [Pflicht.nachGeheimhaltung, Pflicht.nachInteresse]

/-- **Satz (Exaktheit, `pflicht`, offenes allgemeines Interesse):** Liefert `pflicht s i` den Ausgang `Pflicht.offenInteresse`, existieren zwei entschiedene Verfeinerungen `i1` und `i2`
    mit den verschiedenen bestimmten Ergebnissen `pflicht` (allgemeines Interesse bejaht) und `keinAllgemeinesInteresse` (verneint). -/
theorem pflicht_exakt_interesse (s : Stelle) (i : Information) (ho : pflicht s i = .offenInteresse) :
    ∃ i1 i2 : Information, i.Verfeinert i1 ∧ i.Verfeinert i2 ∧ i1.entschieden ∧ i2.entschieden ∧
      pflicht s i1 = .pflicht ∧ pflicht s i2 = .keinAllgemeinesInteresse := by
  obtain ⟨h0, h1⟩ := pflicht_hauptast s i (Or.inr ho)
  rw [h0] at ho
  have hgf : Geheimhaltung.geheim i.geheim = .frei := by
    cases h : Geheimhaltung.geheim i.geheim <;> simp_all [Pflicht.nachGeheimhaltung, Pflicht.nachInteresse]
  have hai : i.allgemeinesInteresse = true ∧ i.interesseAngenommen = .offen := by
    rw [hgf] at ho
    simp only [Pflicht.nachGeheimhaltung, Pflicht.nachInteresse] at ho
    cases hb : i.allgemeinesInteresse <;> cases hw : i.interesseAngenommen <;> simp_all
  have hne : Geheimhaltung.geheim i.geheim ≠ .offen := by rw [hgf]; decide
  have hg1 := Geheimhaltung.geheim_bestimmt_bleibt (i.geheim.verfeinere_verfeinert true) hne
  have hg2 := Geheimhaltung.geheim_bestimmt_bleibt (i.geheim.verfeinere_verfeinert false) hne
  rw [hgf] at hg1 hg2
  refine ⟨{ i with geheim := i.geheim.verfeinere true, interesseAngenommen := .ja },
    { i with geheim := i.geheim.verfeinere false, interesseAngenommen := .nein },
    ⟨rfl, rfl, rfl, by rw [hai.2]; exact Wertung.offen_verfeinert _, i.geheim.verfeinere_verfeinert true⟩,
    ⟨rfl, rfl, rfl, by rw [hai.2]; exact Wertung.offen_verfeinert _, i.geheim.verfeinere_verfeinert false⟩,
    ⟨i.geheim.verfeinere_entschieden true, by simp⟩, ⟨i.geheim.verfeinere_entschieden false, by simp⟩, ?_, ?_⟩
  · rw [h1, hg1, hai.1]; simp [Pflicht.nachGeheimhaltung, Pflicht.nachInteresse]
  · rw [h1, hg2, hai.1]; simp [Pflicht.nachGeheimhaltung, Pflicht.nachInteresse]

/-- Befund: Private und Selbstverwaltungskörper sind keine Adressaten der Veröffentlichungspflicht
    nach § 4 Abs 1. -/
theorem privat_und_selbstverwaltung_nicht_adressat (p : Privat) (i : Information) :
    pflicht (.privat p) i = .nichtAdressat ∧ pflicht .selbstverwaltung i = .nichtAdressat := by
  simp [pflicht]

/-- Befund (§ 13 Abs 3): Ein börsennotierter oder von einem börsennotierten abhängiger Rechtsträger ist
    nie informationspflichtig, auch bei 100 vH Beteiligung der öffentlichen Hand. -/
theorem boersennotiert_nie_informationspflichtig (p : Privat) (h : p.boersennotiertOderAbhaengig = true) :
    p.informationspflichtig = false := by
  simp [Privat.informationspflichtig, h]

/-- Beispiele für `Privat.informationspflichtig` (beide Ausgänge): Eine Landes-GmbH mit 100 vH
    Beteiligung unter Kontrolle des Landesrechnungshofes ist es; mit 49 vH ohne Beherrschung nicht; eine
    börsennotierte nicht; ohne Rechnungshofkontrolle nicht; eine Stiftung unter Kontrolle immer. -/
theorem beispiele_privat :
    ({ stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 100 } : Privat).informationspflichtig = true ∧
    ({ stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 49 } : Privat).informationspflichtig = false ∧
    ({ stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 100,
       boersennotiertOderAbhaengig := true } : Privat).informationspflichtig = false ∧
    ({ stiftungFondsAnstalt := false, rechnungshofKontrolle := false, beteiligungVH := 100 } : Privat).informationspflichtig = false ∧
    ({ stiftungFondsAnstalt := true, rechnungshofKontrolle := true } : Privat).informationspflichtig = true ∧
    ({ stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 30,
       beherrscht := true } : Privat).informationspflichtig = true := by
  decide

/-- Beispiele für `pflicht` (alle Ausgänge einschließlich `offenGeheimhaltung` und `offenInteresse`). Eine Stadt mit 12 000
    Einwohnern, Tätigkeitsbericht 2026 (allgemeines Interesse angenommen): Pflicht; Gemeinde mit 4 200: freiwillig; Bericht von 2024:
    freiwillig; mit Geheimhaltung (Z 7 lit b überwiegt): geheim, mit Teil: teilweise geheim; mit offenem
    `DSG.Grundrecht.Datum` bei überwiegender und erforderlicher Geheimhaltung: `offenGeheimhaltung`; ohne
    allgemeines Interesse; bei offener Annahme des Interesses: `offenInteresse`; Gemeinde ohne Veröffentlichungspflicht im Gesetz (Selbstverwaltung). -/
theorem beispiele_pflicht :
    let bericht : Information :=
      { entstehung := tagNr 2026 3 1, allgemeinerPersonenkreis := true, interesseAngenommen := .ja }
    let geheimLage : Geheimhaltung.Lage :=
      { z7 := { geschaeftsgeheimnis := true, ueberwiegt := .ja },
        erforderlichUndVerhaeltnismaessig := .ja }
    let offenLage : Geheimhaltung.Lage :=
      { z7 := { personenbezogen := some {}, ueberwiegt := .ja },
        erforderlichUndVerhaeltnismaessig := .ja }
    pflicht (.verwaltung (some 12000)) bericht = .pflicht ∧
    pflicht (.verwaltung (some 4200)) bericht = .freiwillig ∧
    pflicht (.verwaltung none) { bericht with entstehung := tagNr 2024 5 1 } = .freiwillig ∧
    pflicht (.verwaltung none) { bericht with geheim := geheimLage } = .geheim ∧
    pflicht (.verwaltung none) { bericht with geheim := { geheimLage with nurTeil := true } }
      = .teilweiseGeheim ∧
    pflicht (.verwaltung none) { bericht with geheim := offenLage } = .offenGeheimhaltung ∧
    pflicht (.verwaltung none) { bericht with allgemeinerPersonenkreis := false }
      = .keinAllgemeinesInteresse ∧
    pflicht (.verwaltung none) { bericht with interesseAngenommen := .nein }
      = .keinAllgemeinesInteresse ∧
    pflicht (.verwaltung none) { bericht with interesseAngenommen := .offen }
      = .offenInteresse ∧
    pflicht .selbstverwaltung bericht = .nichtAdressat := by
  decide

/-- Beispiel (Verträge): Ein Bauvertrag über 120 000 Euro von September 2026 ist (bei angenommenem Interesse) zu veröffentlichen, einer
    über 99 999,99 Euro nicht (kein Vertrag „jedenfalls“ von allgemeinem Interesse; ohne Parameter für den
    allgemeinen Personenkreis). Ohne Entscheidung über das Interesse ist der große Vertrag `offenInteresse`. -/
theorem beispiele_vertraege :
    pflicht .gericht { entstehung := tagNr 2026 9 1, vertragswertCent := some 12000000, interesseAngenommen := .ja }
      = .pflicht ∧
    pflicht .gericht { entstehung := tagNr 2026 9 1, vertragswertCent := some 9999999, interesseAngenommen := .ja }
      = .keinAllgemeinesInteresse ∧
    pflicht .gericht { entstehung := tagNr 2026 9 1, vertragswertCent := some 12000000 } = .offenInteresse := by
  decide

/-- Befund (AP 208, Issue #750): Ohne Entscheidung über das allgemeine Interesse (Voreinstellung `Wertung.offen`) ist ein Vertrag ab 100 000 Euro ohne Geheimhaltungsgrund nicht „Pflicht“,
    sondern `offenInteresse`. -/
theorem vertrag_ohne_entscheidung_offen (e : Tag) (w : Nat) (he : stichtag ≤ e) (hw : grosserVertragCent ≤ w) :
    pflicht .gericht { entstehung := e, vertragswertCent := some w } = .offenInteresse := by
  have h1 : ¬ e < stichtag := Nat.not_lt.mpr he
  simp [pflicht, h1, Information.allgemeinesInteresse, hw, Geheimhaltung.geheim, Pflicht.nachGeheimhaltung,
    Pflicht.nachInteresse, Geheimhaltung.Lage.grundVorhanden, Geheimhaltung.Z7.erfuellt, Geheimhaltung.Z7.interesseBetroffen,
    Wertung.oder, Wertung.und, Wertung.ofBool]

end AustrianLawLean.IFG.Pflicht
