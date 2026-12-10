import AustrianLawLean.UIG.Schranken
import AustrianLawLean.IFG.Verfahren

/-!
# Zugang, Form, Kosten und Fristen im Umweltinformationsgesetz (§§ 4 Abs 1, 5, 16 UIG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. UIG § 4 (`NOR40062555`), § 5 (`NOR40173087`),
§ 9 (`NOR40062561`), § 16 (`NOR40062565`); B-VG Art 18 (`NOR40139660`); AVG § 32 (`NOR12063019`), § 33
(`NOR40254631`); IFG § 8 (`NOR40260542`), § 12 (`NOR40260546`).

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
* **§ 5 Abs 3 Satz 1 UIG:** „Die informationspflichtigen Stellen haben Umweltinformationen unter
  Bedachtnahme auf die Mitteilungsschranken und Ablehnungsgründe (§ 6) sowie in möglichst aktueller,
  exakter, vergleichbarer und allgemein verständlicher Form mitzuteilen.“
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
* **§ 16 UIG:** „Begehren auf Mitteilung und Mitteilungen von Umweltinformationen nach diesem
  Bundesgesetz unterliegen nicht der Pflicht zur Entrichtung von Stempelgebühren des Bundes und von
  Bundesverwaltungsabgaben.“
* **Art 18 Abs 1 B-VG:** „Die gesamte staatliche Verwaltung darf nur auf Grund der Gesetze ausgeübt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §5" --gericht Vwgh` (neun Treffer, alle gelesen),
`"UIG §8" --gericht Vwgh` (acht Treffer, alle gelesen), `"UIG §5 Abs5" --gericht Vwgh` (0 Treffer),
`--suchworte "UIG Kostenersatz" --gericht Vwgh` (0 Treffer),
`--suchworte "Umweltinformationsgesetz Kostenersatz" --gericht Bvwg` (0 Treffer) sowie RIS-Bundesrecht
(`Umweltinformationsgesetz Kostenersatz`, Titel `Umweltinformation`, `"§ 5 Abs. 5" Umweltinformationsgesetz`:
keine Kostenersatz-Verordnung der Bundesregierung nach § 5 Abs 5 Satz 3 UIG im RIS gefunden).
* **VwGH 2013/07/0081** (ECLI:AT:VWGH:2013:2013070081.X01 und .X02), Rechtssätze: Die
  Beantwortungsfrist nach § 5 Abs 6 UIG und ihre Erstreckung beziehen sich auf die faktische
  Informationserteilung oder -verweigerung in der Verfahrensphase, die dem bescheidförmigen Verfahren nach § 8
  UIG vorgelagert ist (X01); Gegenstand des Verfahrens ist das Begehren nach seinem erkennbaren
  Erklärungswert (X02, Stammrechtssatz aus 99/04/0042). X01 sagt nur, auf welche Phase sich § 5 Abs 6 bezieht; ob das AVG
  (und damit § 76 AVG zu Barauslagen) in der faktischen Phase vor § 8 UIG gilt, sagt der Rechtssatz nicht.
  Dass es dort „nicht ohne Weiteres“ gilt, ist eine **Lesart** des Moduls (Folgerung aus der Trennung der Phasen),
  keine Aussage des VwGH.
* **VwGH Ra 2021/04/0016** (12. 11. 2021, ECLI:AT:VWGH:2021:RA2021040016.L02 und .L03), Rechtssätze: Die
  übermittelte Umweltinformation ist eine Wissenserklärung und kein Bescheid (L03); sind Informationen bei
  einer anderen informationspflichtigen Stelle vorhanden, greift die Weiterleitungs- bzw. Hinweispflicht nach
  § 5 Abs 2 UIG (L02).
* **VwGH Ra 2018/07/0346** (24. 5. 2018, ECLI:AT:VWGH:2018:RA2018070346.L01, Rechtssatz zu Art 4 Abs 4
  RL 2003/4/EG und Art 4 Abs 6 Aarhus-Konvention aus einem Verfahren zum NÖ AuskunftsG 1988): Teilmitteilung
  durch Aussonderung von vornherein trennbarer freier Informationen; Verankerung in § 5 Abs 3 UIG als
  **richtlinienkonforme Anwendung / Analogie** (`entscheideMitAussonderung`, siehe auch `UIG/Schranken.lean`).
* **VwGH Ro 2023/02/0016** (ECLI:AT:VWGH:2025:RO2023020016.J06): Das Recht nach § 4 Abs 1 UIG besteht
  unabhängig von Rechtsanspruch oder rechtlichem Interesse (in `Schranken.lean` ausgewiesen).

## Befunde

* **Vorhanden oder bereitgehalten (`bereitgehalten_ohne_uebermittlungsanspruch_fehlt`):** Bewahrt ein
  nicht informationspflichtiger Dritter Daten auf, zählen sie nur als „bereitgehalten“, wenn die
  Stelle darauf einen Übermittlungsanspruch hat (§ 4 Abs 1 Satz 3).
* **Fristbeginn nach Präzisierung und Lesarten der faktischen Frist (`praezisierung_verschiebt_beginn_grenze`,
  `beantwortungsfrist_werktag_grenze`, `beantwortungsfrist_feiertag_lesarten_grenze`,
  `ohne_avg33_le_mit_avg33`, `lesarten_einig_am_werktag`):** Bei Entsprechung eines Präzisierungsauftrags
  ordnet § 5 Abs 1 Satz 5 UIG ausdrücklich den Tag des Einlangens des präzisierten Ansuchens als neuen
  Einbringungstag an (`fristBeginn`). Für die faktische Beantwortungsfrist des § 5 Abs 6 UIG (die
  VwGH 2013/07/0081 vom AVG-Bescheidverfahren nach § 8 trennt) stellt `pruefeBeantwortungsfrist` beide
  Lesarten (mit und ohne Feiertagsverschiebung nach § 33 Abs 2 AVG) gegenüber: An normalen Werktagen sind
  beide Lesarten einig; fällt das Monatsende auf einen Feiertag (z. B. Fronleichnam, 4. Juni 2026), bleibt
  der Verschiebungstag (5. Juni 2026) ehrlich `offenFristLesart`.
* **Zwei Wochen Präzisierung, ein bis zwei Monate Mitteilung (`praezisierungsfrist_grenze`,
  `verlaengerung_mitteilung_grenze`, `verspaetete_verlaengerung_unwirksam`):** Eine Präzisierungsfrist über
  14 Tagen widerspricht § 5 Abs 1 Satz 3 („zwei Wochen nicht übersteigend“). Eine Verlängerung der
  einmonatigen Antwortfrist auf zwei Monate wirkt nach § 5 Abs 6 nur, wenn die Gründe vor Ablauf des ersten
  Monats mitgeteilt werden (`verlaengerungWirksam` und `geltendeFristEnde` sind nach `FristLesart`
  parametrisiert: bei Einlangen am 4. Mai 2026 liegt die Grenze ohne § 33 Abs 2 AVG zwischen 4. und 5. Juni,
  mit Verschiebung zwischen 5. und 6. Juni; an Werktagen stimmen beide überein).
* **Ein Monat im UIG gegen vier Wochen im IFG (`ein_monat_uig_vs_vier_wochen_ifg`):** Bei Einlangen am
  4. Mai 2026 enden vier Wochen nach § 8 Abs 1 IFG am 1. Juni 2026, ein Monat nach § 5 Abs 6 UIG
  nach der Lesart mit Verschiebung nach § 33 Abs 2 AVG wegen Fronleichnam (4. Juni) erst am
  5. Juni 2026, ohne Verschiebung am 4. Juni. Bei der maximalen Erstreckung (2 Monate im UIG gegen
  4 + 4 Wochen im IFG) sind zwei Monate immer länger als acht Wochen (mindestens 59 gegen 56 Tage).
* **Register und Einsicht vor Ort immer kostenlos (`register_und_einsicht_immer_kostenlos`), Kostenersatz-Verordnung
  und § 16 UIG (`bereitstellung_angemessenheit_grenze`, `bereitstellung_verordnung_tarif_grenze`,
  `ohne_verordnung_nie_zulaessig_entschieden`, `ueber_obergrenze_immer_unzulaessig`,
  `kostenpruefung_ohne_verordnung_konsistent`, `uig16_vs_ifg12_abgabenfreiheit`):** Zugang zu
  Verzeichnissen/Listen (§ 9 Abs 6 Z 3) und Einsichtnahme vor Ort sind unentgeltlich (§ 5 Abs 5 Satz 1). Eine
  Bundesverordnung nach § 5 Abs 5 Satz 3 wurde im RIS nicht gefunden: Beide Funktionen (`kostenPruefung` und
  `pruefeBereitstellungsKosten`) weisen eine positive Bereitstellungsforderung ohne Verordnung konsistent
  nicht als zulässig aus, sondern unterscheiden zwischen behördlichen Stellen unter Art 18 Abs 1 B-VG
  (`KostenBeurteilung.offenOhneVerordnung`) und privaten Stellen nach § 3 Abs 1 Z 4 UIG (`offenOhneVerordnungPrivat`). Nach
  § 16 UIG sind Begehren und Mitteilungen von Bundesstempelgebühren und Bundesverwaltungsabgaben befreit;
  Landes- und Gemeindeverwaltungsabgaben nennt § 16 UIG anders als § 12 Abs 2 IFG nicht
  (`nichtInUig16Geregelt`).
* **Teilmitteilung im Gesamtverfahren (`teilmitteilung_bei_trennbarer_schranke`):** `entscheideMitAussonderung`
  verbindet die Zugangsentscheidung mit `Schranken.pruefeMitAussonderung` (§ 5 Abs 3 UIG als richtlinienkonforme
  Anwendung / Analogie zu VwGH Ra 2018/07/0346 L01 aus einem NÖ-Verfahren).

**Annahmen und Lesarten:** (1) Die Fristen des § 5 Abs 1 und 6 sind Lesarten. § 5 Abs 6 nennt keinen
Fristbeginn („innerhalb eines Monats“); das Modell beginnt mit `fristBeginn` (Einlangen bzw. nach § 5 Abs 1
Satz 5 Einlangen der Präzisierung, so auch § 5 Abs 4 und § 8 Abs 1). Ob § 33 Abs 2 AVG die faktische Frist
des § 5 Abs 6 verschiebt, ist offen (VwGH 2013/07/0081): `standardFristEnde` rechnet die AVG-Lesart,
`verlaengerungWirksam`, `geltendeFristEnde` und `pruefeBeantwortungsfrist` trennen beide Lesarten über
`FristLesart`. Dasselbe gilt für „zwei Wochen nicht übersteigend“ in § 5 Abs 1 (gelesen als höchstens 14 Tage)
und für „bis zu zwei Monate“. (2) „Vor Ablauf der einmonatigen Frist“ in § 5 Abs 6 wird als Zugang spätestens
am Endtag dieser Frist abgebildet. (3) Ob das Begehren unklar ist, ein zweckmäßiges anderes Format vorliegt
oder Umfang oder Komplexität die Erstreckung tragen, sind Parameter. (4) **Kostenersatz ohne Verordnung
(§ 5 Abs 5 Satz 3–4 UIG, Art 18 Abs 1 B-VG, VwGH 2013/07/0081):** Für staatliche Stellen (§ 3 Abs 1 Z 1–3 UIG)
verlangt das Legalitätsprinzip (Art 18 Abs 1 B-VG) eine gesetzliche Grundlage für Kostenersätze; weil
VwGH 2013/07/0081 X01 die faktische Phase des § 5 UIG vom Bescheidverfahren nach § 8 UIG trennt, nimmt das Modell
als **Lesart** an (X01 sagt das nicht ausdrücklich), dass § 76 AVG in der faktischen Phase keine unmittelbare
Gebührengrundlage bietet, und eine Verordnung der Bundesregierung
nach § 5 Abs 5 Satz 3 („kann … mit Verordnung Kostenersätze festlegen“) wurde im RIS nicht gefunden. Weil
Satz 3 eine Kann-Bestimmung ist, Satz 4 „Kostenersätze“ allgemein mit einer angemessenen Höhe begrenzt und
keine VwGH-Rechtsprechung vorliegt (Abfragen `UIG §5 Abs5`, `UIG Kostenersatz`), folgt das Modell einheitlich
in `kostenPruefung` und `pruefeBereitstellungsKosten` der ehrlichen Lesart, positive Kostenforderungen ohne
Verordnung innerhalb der angemessenen Obergrenze nicht als zulässig zu entscheiden, sondern als
`KostenBeurteilung.offenOhneVerordnung` bzw. `KostenErgebnis.offenOhneVerordnung` auszuweisen. Für **private Stellen nach § 3 Abs 1 Z 4 UIG** gilt Art 18 Abs 1 B-VG nicht
unmittelbar wie für Verwaltungsbehörden; `pruefeBereitstellungsKosten` trennt diese Konstellation daher
gesondert als `offenOhneVerordnungPrivat` (weiterhin gebunden an die Angemessenheitsgrenze des § 5 Abs 5
Satz 4, parametrisiert als `angemesseneObergrenzeCent`).

## Nicht modelliert

* Konkrete Sätze einer etwaigen Kostenersatz-Verordnung nach § 5 Abs 5 Satz 3 UIG (im RIS Bundesrecht nicht
  gefunden) sowie landesrechtliche Kostenverordnungen nach den Landes-UIG.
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

/-- Lesart für die Berechnung der faktischen Beantwortungsfrist (§ 5 Abs 6 UIG): Ob §§ 32, 33 AVG in der
    dem Bescheidverfahren (§ 8 Abs 2 UIG) vorgelagerten faktischen Phase (VwGH 2013/07/0081 X01) eine
    Feiertags- und Wochenendverschiebung (§ 33 Abs 2 AVG) bewirken, ist nicht entschieden. -/
inductive FristLesart where
  /-- Monatsfrist nach § 32 Abs 2 AVG mit Verschiebung bei freiem Endtag nach § 33 Abs 2 AVG. -/
  | mitAvg33Verschiebung
  /-- Monatsfrist nach Kalendermonat ohne Verschiebung nach § 33 Abs 2 AVG. -/
  | ohneAvg33Verschiebung
  deriving DecidableEq, Repr

/-- Fristende nach `monate` Monaten unter der gewählten `FristLesart`. -/
def fristEndeNachLesart (l : FristLesart) (k : Kalender) (beginn : Datum) (monate : Nat) : Tag :=
  match l with
  | .mitAvg33Verschiebung => fristEndeMonate k beginn monate
  | .ohneAvg33Verschiebung => (plusMonate beginn monate).toTag

/-- § 5 Abs 6 Satz 1 UIG: Regelantwortfrist von einem Monat. Lesart: ab Einlangen des Begehrens und gerechnet
    wie eine AVG-Frist (§ 32 Abs 2, § 33 Abs 2 AVG; siehe Annahmen). -/
def standardFristEnde (k : Kalender) (einlangen : Datum) : Tag :=
  fristEndeMonate k einlangen 1

/-- § 5 Abs 6 Satz 2 UIG: Höchstens mögliche Erstreckung auf zwei Monate. Lesart wie bei `standardFristEnde`
    (ab Einlangen, § 32 Abs 2 und § 33 Abs 2 AVG). Die Erstreckung „auf bis zu zwei Monate“ um weniger ist nicht
    modelliert. -/
def verlaengerteFristEnde (k : Kalender) (einlangen : Datum) : Tag :=
  fristEndeMonate k einlangen 2

/-- § 5 Abs 6 Satz 2 und 3 UIG: Die Erstreckung ist wirksam, wenn Umfang oder Komplexität sie erfordern und
    der Antragsteller unter Angabe von Gründen „vor Ablauf der einmonatigen Frist“ verständigt wird.
    Parametrisiert nach `FristLesart` (Lesart: spätestens am letzten Tag der einmonatigen Frist). -/
def verlaengerungWirksam (l : FristLesart) (k : Kalender) (einlangen : Datum)
    (umfangOderKomplexitaet : Bool) (verstaendigtAm : Option Tag) : Bool :=
  umfangOderKomplexitaet && (match verstaendigtAm with
    | none => false
    | some t => decide (t ≤ fristEndeNachLesart l k einlangen 1))

/-- Geltendes Ende der Antwortfrist nach § 5 Abs 6 UIG unter der gewählten `FristLesart`. -/
def geltendeFristEnde (l : FristLesart) (k : Kalender) (einlangen : Datum)
    (umfangOderKomplexitaet : Bool) (verstaendigtAm : Option Tag) : Tag :=
  if verlaengerungWirksam l k einlangen umfangOderKomplexitaet verstaendigtAm then
    fristEndeNachLesart l k einlangen 2
  else fristEndeNachLesart l k einlangen 1

/-- Befund (§ 5 Abs 6 Satz 3, für beide Fristlesarten): Erfolgt die Verständigung erst nach Ablauf der
    Einmonatsfrist der jeweiligen `FristLesart`, bleibt es bei der Einmonatsfrist. -/
theorem verspaetete_verlaengerung_unwirksam (l : FristLesart) (k : Kalender) (e : Datum) (t : Tag) (u : Bool)
    (h : fristEndeNachLesart l k e 1 < t) :
    geltendeFristEnde l k e u (some t) = fristEndeNachLesart l k e 1 := by
  have hnot : ¬ t ≤ fristEndeNachLesart l k e 1 := Nat.not_le.mpr h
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
  /-- Verordnungsweiser Kostenersatz für Bereitstellung (§ 5 Abs 5 Satz 3 und 4). -/
  | bereitstellung (betragCent : Nat) (verordnungVorhanden : Bool) (angemessen : Bool)
  deriving DecidableEq, Repr

/-- Ergebnis der Kostenprüfung nach § 5 Abs 5 UIG (konsistent mit `pruefeBereitstellungsKosten`). -/
inductive KostenErgebnis where
  /-- Unentgeltlich (0 Cent). -/
  | kostenlos
  /-- Zulässiger Kostenersatz bzw. Kaufpreis in Cent. -/
  | entgeltCent (cent : Nat)
  /-- Unzulässig: unangemessene Höhe (§ 5 Abs 5 Satz 4). -/
  | unzulaessig
  /-- Positive Bereitstellungsforderung innerhalb angemessener Höhe ohne Verordnung nach § 5 Abs 5 Satz 3
      (im RIS nicht gefunden; siehe Annahme 4 zu Art 18 Abs 1 B-VG und VwGH 2013/07/0081). -/
  | offenOhneVerordnung
  deriving DecidableEq, Repr

/-- § 5 Abs 5 UIG: Prüfung von Unentgeltlichkeit und Kostenersatz (einheitliche Lesart mit
    `pruefeBereitstellungsKosten`: ohne Verordnung wird ein positiver Bereitstellungskostenersatz innerhalb
    angemessener Höhe nicht als zulässig entschieden, sondern als `KostenErgebnis.offenOhneVerordnung` ausgewiesen). -/
def kostenPruefung : Zugangsart → KostenErgebnis
  | .verzeichnisOderListe => .kostenlos
  | .einsichtVorOrt => .kostenlos
  | .publikation c ang => if !ang then .unzulaessig else if c = 0 then .kostenlos else .entgeltCent c
  | .bereitstellung c vo ang =>
      if !ang then .unzulaessig
      else if c = 0 then .kostenlos
      else if vo then .entgeltCent c
      else .offenOhneVerordnung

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
    kostenPruefung (.bereitstellung 500 false true) = .offenOhneVerordnung ∧
    kostenPruefung (.bereitstellung 5000 true false) = .unzulaessig := by
  decide

/-! ## Vertiefung § 5 Abs 3 UIG: Entscheidung mit Teilmitteilung und Aussonderung -/

/-- Ausgang des Mitteilungsbegehrens einschließlich Teilmitteilung nach § 5 Abs 3 UIG (richtlinienkonforme
    Anwendung / Analogie zu Art 4 Abs 4 RL 2003/4/EG und VwGH Ra 2018/07/0346 L01 aus einem NÖ-Verfahren). -/
inductive AusgangMitAussonderung where
  | nichtInformationspflichtig
  | keineUmweltinformation
  | formmangel
  | praezisierungAuftragen
  | weiterleitenOderHinweisen
  | nichtVorhandenKeineAndereBekannt
  /-- Vollständige Mitteilung aller begehrten Umweltinformationen. -/
  | vollMitteilung
  /-- Teilweise Mitteilung der von vornherein trennbaren nicht geschützten Bestandteile (§ 5 Abs 3 UIG als
      richtlinienkonforme Anwendung von Art 4 Abs 4 RL 2003/4/EG). -/
  | teilmitteilung
  | ablehnungAbs1
  | ablehnungAbs2
  deriving DecidableEq, Repr

/-- §§ 2 bis 6 UIG mit Aussonderung (§ 5 Abs 3 UIG als richtlinienkonforme Anwendung / Analogie zu
    VwGH Ra 2018/07/0346 L01): Bei nur teilweise betroffenen, von vornherein trennbaren Informationen ergeht
    statt pauschaler Ablehnung eine Teilmitteilung. -/
def entscheideMitAussonderung (s : Stelle) (b : Begehren) (t : Teilbarkeit) : AusgangMitAussonderung :=
  if !Begriff.informationspflichtig s b.gegenstand.bundeskompetenz then .nichtInformationspflichtig
  else if !Begriff.istUmweltinformation b.gegenstand then .keineUmweltinformation
  else if !b.formZulaessig then .formmangel
  else if b.unklarOhnePraezisierung then .praezisierungAuftragen
  else if !verfuegbar b.verfuegbarkeit then
    if b.andereStelleBekannt then .weiterleitenOderHinweisen
    else .nichtVorhandenKeineAndereBekannt
  else
    match pruefeMitAussonderung b.schranken t with
    | .vollMitteilung => .vollMitteilung
    | .teilmitteilung => .teilmitteilung
    | .vollAblehnungAbs1 => .ablehnungAbs1
    | .vollAblehnungAbs2 => .ablehnungAbs2

/-- Befund (§ 5 Abs 3 UIG als richtlinienkonforme Anwendung / Analogie zu VwGH Ra 2018/07/0346 L01): Trifft ein
    Geschäftsgeheimnis (§ 6 Abs 2 Z 4) außerhalb der Kerndaten nur einen von vornherein trennbaren Teil, ergeht
    Teilmitteilung statt Vollablehnung; lässt sich der geheime Teil hingegen nur durch aktive Schwärzungen
    abtrennen, bleibt es bei der Vollablehnung. -/
theorem teilmitteilung_bei_trennbarer_schranke :
    let g : Gegenstand := { kategorie := some .z3Massnahmen }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    let b : Begehren :=
      { gegenstand := g,
        schranken := { abs2 := { z4Geschaeftsgeheimnis :=
          { geschuetzt := true, rueckschlussMoeglich := true, nichtGeringfuegigerNachteil := true } } } }
    entscheideMitAussonderung s b { nurTeilBetroffen := true, vonVornhereinTrennbar := true }
      = .teilmitteilung ∧
    entscheideMitAussonderung s b
      { nurTeilBetroffen := true, vonVornhereinTrennbar := false, nurDurchSchwaerzungTrennbar := true }
      = .ablehnungAbs2 := by
  decide

/-! ## Vertiefung § 5 Abs 1 Satz 5 und Abs 6 UIG: Fristbeginn und Fristlesarten in der faktischen Phase -/

/-- Eingangsdaten eines Informationsbegehrens für die Bestimmung des Fristbeginns (§ 5 Abs 1 Satz 5 UIG). -/
structure AntragsEingang where
  /-- Tag des ursprünglichen Einlangens bei der informationspflichtigen Stelle. -/
  einlangen : Datum
  /-- § 5 Abs 1 letzter Satz UIG: Bei Entsprechung eines Präzisierungsauftrags gilt das Begehren als an dem
      Tag des Einlangens des präzisierten Ansuchens eingebracht (`none`: kein Präzisierungsauftrag). -/
  praezisierungEingelangt : Option Datum := none
  deriving DecidableEq, Repr

/-- § 5 Abs 1 letzter Satz UIG: Maßgebliches Einbringungsdatum für den Fristbeginn. -/
def fristBeginn (a : AntragsEingang) : Datum :=
  a.praezisierungEingelangt.getD a.einlangen

/-- Ergebnis der Fristprüfung über beide Lesarten von § 5 Abs 6 UIG. -/
inductive FristPruefung where
  /-- Nach beiden Lesarten noch innerhalb der Frist. -/
  | rechtzeitig
  /-- Nach beiden Lesarten außerhalb der Frist. -/
  | verspaetet
  /-- Zwischen unverschobenem Kalendermonatsende und dem nach § 33 Abs 2 AVG verschobenen Endtag: hängt von
      der Anwendbarkeit des § 33 Abs 2 AVG in der faktischen Phase ab (offen). -/
  | offenFristLesart
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Satz 5 und Abs 6 UIG: Prüfung eines Antworttags `tag` gegenüber der Monatsfrist (`monate` = 1
    oder 2) über beide Lesarten. -/
def pruefeBeantwortungsfrist (k : Kalender) (a : AntragsEingang) (monate : Nat) (tag : Tag) :
    FristPruefung :=
  let beginn := fristBeginn a
  let ohne := fristEndeNachLesart .ohneAvg33Verschiebung k beginn monate
  let mit := fristEndeNachLesart .mitAvg33Verschiebung k beginn monate
  if tag ≤ ohne then .rechtzeitig
  else if mit < tag then .verspaetet
  else .offenFristLesart

/-- Befund (§ 33 Abs 2 AVG): Die unverschobene Lesart endet niemals später als die AVG-Verschiebungslesart. -/
theorem ohne_avg33_le_mit_avg33 (k : Kalender) (d : Datum) (m : Nat) :
    fristEndeNachLesart .ohneAvg33Verschiebung k d m ≤
      fristEndeNachLesart .mitAvg33Verschiebung k d m := by
  exact verschiebe_nie_frueher k maxVerschiebung (plusMonate d m).toTag

/-- Befund: Fällt das rechnerische Monatsende auf einen Werktag (nicht frei nach § 33 Abs 2 AVG), stimmen
    beide Fristlesarten exakt überein. -/
theorem lesarten_einig_am_werktag (k : Kalender) (d : Datum) (m : Nat)
    (h : frei k (plusMonate d m).toTag = false) :
    fristEndeNachLesart .mitAvg33Verschiebung k d m =
      fristEndeNachLesart .ohneAvg33Verschiebung k d m := by
  unfold fristEndeNachLesart fristEndeMonate maxVerschiebung
  exact werktag_bleibt k 13 (plusMonate d m).toTag h

/-- Beidseitige Grenzabsicherung (§ 5 Abs 1 Satz 5 UIG): Ursprüngliches Begehren am 4. Mai 2026,
    Präzisierung eingelangt am 18. Mai 2026; die Einmonatsfrist endet am Donnerstag, 18. Juni 2026
    (kein Feiertag): am 18. Juni rechtzeitig, am 19. Juni verspätet in beiden Lesarten. -/
theorem praezisierung_verschiebt_beginn_grenze :
    let a : AntragsEingang := { einlangen := ⟨2026, 5, 4⟩, praezisierungEingelangt := some ⟨2026, 5, 18⟩ }
    fristBeginn a = ⟨2026, 5, 18⟩ ∧
    pruefeBeantwortungsfrist kalender2026 a 1 (tagNr 2026 6 18) = .rechtzeitig ∧
    pruefeBeantwortungsfrist kalender2026 a 1 (tagNr 2026 6 19) = .verspaetet := by
  decide

/-- Beidseitige Grenzabsicherung am Werktag: Einlangen am 10. März 2026, ein Monat endet am Freitag,
    10. April 2026: am 10. April rechtzeitig, am 11. April verspätet. -/
theorem beantwortungsfrist_werktag_grenze :
    let a : AntragsEingang := { einlangen := ⟨2026, 3, 10⟩ }
    pruefeBeantwortungsfrist kalender2026 a 1 (tagNr 2026 4 10) = .rechtzeitig ∧
    pruefeBeantwortungsfrist kalender2026 a 1 (tagNr 2026 4 11) = .verspaetet := by
  decide

/-- Beidseitige Grenzabsicherung an einem Feiertag (Fronleichnam, 4. Juni 2026): Bei Einlangen am 4. Mai 2026
    ist der 4. Juni in beiden Lesarten rechtzeitig, der 5. Juni offen (ohne § 33 Abs 2 AVG verspätet, mit
    Verschiebung noch rechtzeitig) und der 6. Juni in beiden Lesarten verspätet. -/
theorem beantwortungsfrist_feiertag_lesarten_grenze :
    let a : AntragsEingang := { einlangen := ⟨2026, 5, 4⟩ }
    fristEndeNachLesart .ohneAvg33Verschiebung kalender2026 a.einlangen 1 = tagNr 2026 6 4 ∧
    fristEndeNachLesart .mitAvg33Verschiebung kalender2026 a.einlangen 1 = tagNr 2026 6 5 ∧
    pruefeBeantwortungsfrist kalender2026 a 1 (tagNr 2026 6 4) = .rechtzeitig ∧
    pruefeBeantwortungsfrist kalender2026 a 1 (tagNr 2026 6 5) = .offenFristLesart ∧
    pruefeBeantwortungsfrist kalender2026 a 1 (tagNr 2026 6 6) = .verspaetet := by
  decide

/-- Beidseitige Grenzabsicherung der Verlängerungsverständigung (§ 5 Abs 6 Satz 3 UIG) für beide Fristlesarten:
    Bei Einlangen am 4. Mai 2026 liegt die Grenze ohne Verschiebung (§ 33 Abs 2 AVG) zwischen 4. und 5. Juni
    2026 (Fronleichnam), mit Verschiebung zwischen 5. und 6. Juni 2026; am Werktag (Einlangen 10. März 2026)
    stimmen beide Lesarten überein (10. April wirksam, 11. April verspätet). -/
theorem verlaengerung_mitteilung_grenze :
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ true (some (tagNr 2026 6 4)) = true ∧
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ true (some (tagNr 2026 6 5)) = false ∧
    verlaengerungWirksam .mitAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ true (some (tagNr 2026 6 5)) = true ∧
    verlaengerungWirksam .mitAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ true (some (tagNr 2026 6 6)) = false ∧
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ true (some (tagNr 2026 4 10)) = true ∧
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ true (some (tagNr 2026 4 11)) = false ∧
    verlaengerungWirksam .mitAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ true (some (tagNr 2026 4 10)) = true ∧
    verlaengerungWirksam .mitAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ true (some (tagNr 2026 4 11)) = false := by
  decide

/-! ## Vertiefung § 5 Abs 5 Satz 3 und 4 sowie § 16 UIG: Kostenersatz-Verordnung und Abgabenfreiheit -/

/-- Parameter einer Kostenersatzforderung für die Bereitstellung von Umweltinformationen (§ 5 Abs 5 Sätze 3
    und 4 UIG). Eine Bundesverordnung nach Satz 3 wurde im RIS Bundesrecht nicht gefunden. -/
structure BereitstellungsKosten where
  /-- Geforderter Kostenersatz in Cent. -/
  betragCent : Nat
  /-- Parameter für § 5 Abs 5 Satz 4 („eine angemessene Höhe nicht überschreiten“): höchstens angemessener
      Betrag in Cent. -/
  angemesseneObergrenzeCent : Nat
  /-- Durch eine Verordnung der Bundesregierung nach § 5 Abs 5 Satz 3 gedeckter Höchstsatz in Cent (`none`,
      wenn keine Verordnung besteht bzw. im RIS nicht gefunden wurde). -/
  verordnungTarifCent : Option Nat := none
  /-- Handelt es sich um eine private informationspflichtige Stelle nach § 3 Abs 1 Z 4 UIG (für die Art 18
      Abs 1 B-VG nicht unmittelbar wie für Verwaltungsbehörden gilt)? -/
  privateStelleZ4 : Bool := false
  deriving DecidableEq, Repr

/-- Ehrliche Beurteilung einer Kostenersatzforderung für die Bereitstellung (§ 5 Abs 5 Sätze 3 und 4 UIG). -/
inductive KostenBeurteilung where
  /-- Kein Kostenersatz verlangt (0 Cent). -/
  | kostenlos
  /-- Durch Verordnung (§ 5 Abs 5 Satz 3) und Angemessenheitsgrenze (Satz 4) gedeckt. -/
  | zulaessigCent (cent : Nat)
  /-- Unzulässig: überschreitet die angemessene Höhe (§ 5 Abs 5 Satz 4) oder den Verordnungstarif. -/
  | unzulaessigUeberObergrenze
  /-- Behördliche Stelle (§ 3 Abs 1 Z 1–3 UIG) ohne im RIS gefundene Verordnung nach § 5 Abs 5 Satz 3
      innerhalb der angemessenen Höhe: Art 18 Abs 1 B-VG und die Abgrenzung zur AVG-Phase (Lesart zu VwGH 2013/07/0081 X01:
      kein § 76 AVG) sprechen gegen eine Gebühr ohne Verordnung, mangels VwGH-Rechtsprechung zu Satz 3/4
      bleibt das Modell offen. -/
  | offenOhneVerordnung
  /-- Private Stelle nach § 3 Abs 1 Z 4 UIG ohne im RIS gefundene Verordnung innerhalb der angemessenen Höhe
      (§ 5 Abs 5 Satz 4): Art 18 Abs 1 B-VG bindet private Stellen nicht wie Verwaltungsbehörden; mangels
      Rechtsprechung bleibt auch hier offen, ob ohne Verordnung ein angemessener Kostenersatz zulässig ist. -/
  | offenOhneVerordnungPrivat
  deriving DecidableEq, Repr

/-- § 5 Abs 5 Sätze 3 und 4 UIG: Beurteilung eines Kostenersatzes für die Bereitstellung (unterscheidet
    behördliche Stellen nach § 3 Abs 1 Z 1–3 von privaten Stellen nach § 3 Abs 1 Z 4 UIG). -/
def pruefeBereitstellungsKosten (b : BereitstellungsKosten) : KostenBeurteilung :=
  if b.betragCent = 0 then .kostenlos
  else if b.angemesseneObergrenzeCent < b.betragCent then .unzulaessigUeberObergrenze
  else match b.verordnungTarifCent with
    | none => if b.privateStelleZ4 then .offenOhneVerordnungPrivat else .offenOhneVerordnung
    | some tarif => if b.betragCent ≤ tarif then .zulaessigCent b.betragCent else .unzulaessigUeberObergrenze

/-- Befund (§ 5 Abs 5 Satz 4 UIG): Übersteigt die Forderung die angemessene Höhe, ist sie auch bei vorhandener
    Verordnung und unabhängig vom Stellentyp stets unzulässig. -/
theorem ueber_obergrenze_immer_unzulaessig (b : BereitstellungsKosten)
    (h : b.angemesseneObergrenzeCent < b.betragCent) :
    pruefeBereitstellungsKosten b = .unzulaessigUeberObergrenze := by
  have hne : b.betragCent ≠ 0 := by omega
  simp [pruefeBereitstellungsKosten, hne, h]

/-- Befund (§ 5 Abs 5 Satz 3 UIG): Ohne Verordnung (`verordnungTarifCent = none`) wird eine positive
    Kostenersatzforderung im Modell weder für behördliche noch für private Stellen als zulässig ausgewiesen. -/
theorem ohne_verordnung_nie_zulaessig_entschieden (b : BereitstellungsKosten) (c : Nat)
    (hvo : b.verordnungTarifCent = none) :
    pruefeBereitstellungsKosten b ≠ .zulaessigCent c := by
  unfold pruefeBereitstellungsKosten
  split
  · simp
  · split
    · simp
    · simp only [hvo]
      cases b.privateStelleZ4 <;> simp

/-- Konsistenzsatz (§ 5 Abs 5 Satz 3 und 4 UIG): Bei einer positiven, angemessenen Forderung ohne Verordnung
    widersprechen `kostenPruefung` und `pruefeBereitstellungsKosten` einander nicht — beide weisen für
    behördliche Stellen `KostenBeurteilung.offenOhneVerordnung` bzw. `KostenErgebnis.offenOhneVerordnung` (und für private Stellen § 3 Abs 1 Z 4 `offenOhneVerordnungPrivat`)
    aus. -/
theorem kostenpruefung_ohne_verordnung_konsistent (c o : Nat) (hc : 0 < c) (ho : c ≤ o) :
    kostenPruefung (.bereitstellung c false true) = .offenOhneVerordnung ∧
    pruefeBereitstellungsKosten
      { betragCent := c, angemesseneObergrenzeCent := o, verordnungTarifCent := none, privateStelleZ4 := false }
      = .offenOhneVerordnung ∧
    pruefeBereitstellungsKosten
      { betragCent := c, angemesseneObergrenzeCent := o, verordnungTarifCent := none, privateStelleZ4 := true }
      = .offenOhneVerordnungPrivat := by
  have hne : c ≠ 0 := by omega
  have hnot : ¬ o < c := by omega
  simp [kostenPruefung, pruefeBereitstellungsKosten, hne, hnot]

/-- Beidseitige Grenzabsicherung der Angemessenheitsgrenze (§ 5 Abs 5 Satz 4 UIG): Bei angemessener Obergrenze
    von 10,00 Euro (1000 Cent) und Verordnungstarif 12,00 Euro sind 1000 Cent zulässig, 1001 Cent unzulässig. -/
theorem bereitstellung_angemessenheit_grenze :
    pruefeBereitstellungsKosten
      { betragCent := 1000, angemesseneObergrenzeCent := 1000, verordnungTarifCent := some 1200 }
      = .zulaessigCent 1000 ∧
    pruefeBereitstellungsKosten
      { betragCent := 1001, angemesseneObergrenzeCent := 1000, verordnungTarifCent := some 1200 }
      = .unzulaessigUeberObergrenze := by
  decide

/-- Beidseitige Grenzabsicherung des Verordnungstarifs (§ 5 Abs 5 Satz 3 UIG): Bei Tarif 8,00 Euro (800 Cent)
    und angemessener Obergrenze 20,00 Euro sind 800 Cent zulässig, 801 Cent unzulässig. -/
theorem bereitstellung_verordnung_tarif_grenze :
    pruefeBereitstellungsKosten
      { betragCent := 800, angemesseneObergrenzeCent := 2000, verordnungTarifCent := some 800 }
      = .zulaessigCent 800 ∧
    pruefeBereitstellungsKosten
      { betragCent := 801, angemesseneObergrenzeCent := 2000, verordnungTarifCent := some 800 }
      = .unzulaessigUeberObergrenze := by
  decide

/-- Abgabenarten im Vergleich zwischen § 16 UIG und § 12 IFG. -/
inductive AbgabeArt where
  /-- Stempelgebühren des Bundes (Gebührengesetz 1957). -/
  | bundesstempelgebuehr
  /-- Bundesverwaltungsabgaben. -/
  | bundesverwaltungsabgabe
  /-- Verwaltungsabgaben der Länder und Gemeinden (in § 12 Abs 2 IFG als Verfassungsbestimmung befreit, in
      § 16 UIG nicht erwähnt). -/
  | landesOderGemeindeverwaltungsabgabe
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 16 UIG. -/
inductive AbgabenBefreiung where
  /-- Ausdrücklich nach § 16 UIG befreit. -/
  | befreit
  /-- In § 16 UIG nicht genannt (Befreiung richtet sich ggf. nach Landesrecht; nicht modelliert). -/
  | nichtInUig16Geregelt
  deriving DecidableEq, Repr

/-- § 16 UIG: Stempelgebühren- und Abgabenfreiheit für Begehren und Mitteilungen von Umweltinformationen. -/
def abgabenfreiheitUig16 : AbgabeArt → AbgabenBefreiung
  | .bundesstempelgebuehr => .befreit
  | .bundesverwaltungsabgabe => .befreit
  | .landesOderGemeindeverwaltungsabgabe => .nichtInUig16Geregelt

/-- Befund (§ 16 UIG vs. § 12 IFG): Bundesstempelgebühren und Bundesverwaltungsabgaben sind in beiden Gesetzen
    befreit; Landes- und Gemeindeverwaltungsabgaben befreit § 12 Abs 2 IFG (Verfassungsbestimmung), während
    § 16 UIG sie nicht regelt. -/
theorem uig16_vs_ifg12_abgabenfreiheit :
    abgabenfreiheitUig16 .bundesstempelgebuehr = .befreit ∧
    abgabenfreiheitUig16 .bundesverwaltungsabgabe = .befreit ∧
    abgabenfreiheitUig16 .landesOderGemeindeverwaltungsabgabe = .nichtInUig16Geregelt ∧
    IFG.Verfahren.befreit .informationsbegehren .verwaltungsabgabeLand = true := by
  decide

/-- Nicht-Leerheit der Vertiefungsfunktionen in `Zugang.lean`: alle Ausgänge von `pruefeBereitstellungsKosten`,
    `entscheideMitAussonderung` und `abgabenfreiheitUig16` werden erreicht. -/
example :
    let g : Gegenstand := { kategorie := some .z1Umweltbestandteile }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    pruefeBereitstellungsKosten { betragCent := 0, angemesseneObergrenzeCent := 1000 } = .kostenlos ∧
    pruefeBereitstellungsKosten { betragCent := 500, angemesseneObergrenzeCent := 1000 }
      = .offenOhneVerordnung ∧
    pruefeBereitstellungsKosten
      { betragCent := 500, angemesseneObergrenzeCent := 1000, privateStelleZ4 := true }
      = .offenOhneVerordnungPrivat ∧
    entscheideMitAussonderung s { gegenstand := g } {} = .vollMitteilung ∧
    entscheideMitAussonderung s { gegenstand := { g with bundeskompetenz := false } } {}
      = .nichtInformationspflichtig ∧
    entscheideMitAussonderung s { gegenstand := { g with materielleForm := false } } {}
      = .keineUmweltinformation ∧
    entscheideMitAussonderung s { gegenstand := g, formZulaessig := false } {} = .formmangel ∧
    entscheideMitAussonderung s { gegenstand := g, unklarOhnePraezisierung := true } {}
      = .praezisierungAuftragen ∧
    entscheideMitAussonderung s { gegenstand := g, verfuegbarkeit := .nichtVorhanden,
                                  andereStelleBekannt := true } {} = .weiterleitenOderHinweisen ∧
    entscheideMitAussonderung s { gegenstand := g, verfuegbarkeit := .nichtVorhanden } {}
      = .nichtVorhandenKeineAndereBekannt ∧
    entscheideMitAussonderung s { gegenstand := g, schranken := { abs1 := { interneMitteilung := true } } } {}
      = .ablehnungAbs1 := by
  decide

end AustrianLawLean.UIG.Zugang
