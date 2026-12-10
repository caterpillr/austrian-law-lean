import AustrianLawLean.Grundlagen.Wertung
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
am Endtag dieser Frist abgebildet. (3) Ob das Begehren unklar ist, ob ein Übermittlungsanspruch beim Dritten besteht, ob ein mündliches Begehren
der Natur der Sache nach tunlich ist (§ 5 Abs 1 Satz 1), ob Umfang oder Komplexität die Erstreckung tragen und
ob Kosten angemessen sind (einschließlich der Obergrenze `BereitstellungsKosten.angemesseneObergrenzeCent` als
`Option Nat` mit Voreinstellung `none`), sind Wertungen (`Grundlagen.Wertung.Wertung` bzw. `Option Nat`, siehe
Abschnitt „Wertungen“). (4) **Kostenersatz ohne Verordnung
(§ 5 Abs 5 Satz 3 bis 4 UIG, Art 18 Abs 1 B-VG, VwGH 2013/07/0081):** Für staatliche Stellen (§ 3 Abs 1 Z 1 bis 3 UIG)
verlangt das Legalitätsprinzip (Art 18 Abs 1 B-VG) eine gesetzliche Grundlage für Kostenersätze; weil
VwGH 2013/07/0081 X01 die faktische Phase des § 5 UIG vom Bescheidverfahren nach § 8 UIG trennt, nimmt das Modell
als **Lesart** an (X01 sagt das nicht ausdrücklich), dass § 76 AVG in der faktischen Phase keine unmittelbare
Gebührengrundlage bietet, und eine Verordnung der Bundesregierung
nach § 5 Abs 5 Satz 3 („kann … mit Verordnung Kostenersätze festlegen“) wurde im RIS nicht gefunden. Weil
Satz 3 eine Kann-Bestimmung ist, Satz 4 „Kostenersätze“ allgemein mit einer angemessenen Höhe begrenzt und
keine VwGH-Rechtsprechung vorliegt (Abfragen `UIG §5 Abs5`, `UIG Kostenersatz`), folgt das Modell einheitlich
in `kostenPruefung` und `pruefeBereitstellungsKosten` der ehrlichen Lesart, positive Kostenforderungen ohne
Verordnung innerhalb der angemessenen Obergrenze nicht als zulässig zu entscheiden, sondern als
`KostenBeurteilung.offenOhneVerordnung` bzw. `KostenErgebnis.offenOhneVerordnung` auszuweisen (und ohne
festgelegte Obergrenze als `KostenBeurteilung.offenAngemessenheit`). Für **private Stellen nach § 3 Abs 1 Z 4 UIG** gilt Art 18 Abs 1 B-VG nicht
unmittelbar wie für Verwaltungsbehörden; `pruefeBereitstellungsKosten` trennt diese Konstellation daher
gesondert als `offenOhneVerordnungPrivat` (weiterhin gebunden an die Angemessenheitsgrenze des § 5 Abs 5
Satz 4, parametrisiert als `angemesseneObergrenzeCent : Option Nat := none`).

## Wertungen (AP 177)

Sämtliche Wertungs- und Beurteilungsfragen dieses Moduls sind als `Grundlagen.Wertung.Wertung` (`ja`, `nein`,
`offen`) bzw. `Option Nat` mit Voreinstellung `none` ohne stille Vorentscheidung modelliert:
`Verfuegbarkeit.bereitgehalten` (`uebermittlungsanspruch` ohne Voreinstellung), `BegehrenForm.muendlich`
(`tunlich` ohne Voreinstellung für „der Natur der Sache nach tunlich“ in § 5 Abs 1 Satz 1; die Voreinstellung
`Begehren.form := BegehrenForm.schriftlich` ist analog zu `Begehren.verfuegbarkeit := Verfuegbarkeit.vorhanden`
eine reine Sachverhaltsannahme für schriftliche Begehren), `Begehren.unklarOhnePraezisierung` (Voreinstellung
`Wertung.offen`), `umfangOderKomplexitaet` in `verlaengerungWirksam` und `geltendeFristEnde` (ohne
Voreinstellung), `angemessen` in `Zugangsart.publikation` und `Zugangsart.bereitstellung` (ohne Voreinstellung)
sowie `BereitstellungsKosten.angemesseneObergrenzeCent` (`Option Nat`, Voreinstellung `none`). Die Ergebnistypen
tragen eigene Offen-Ausgänge (`Ausgang.offenZugang`, `AusgangMitAussonderung.offenAussonderung`,
`FristEndeErgebnis.offenUmfangOderKomplexitaet`, `KostenErgebnis.offenAngemessenheit`,
`KostenBeurteilung.offenAngemessenheit`) und kollabieren bei offenen Wertungen nie still zu einer Mitteilung,
Ablehnung, Frist- oder Kostenentscheidung. Monotonie und Bestimmtheit sind bewiesen (`entscheide_mono`,
`entscheide_bestimmt_bleibt`, `entscheideMitAussonderung_mono`, `entscheideMitAussonderung_bestimmt_bleibt`,
`verlaengerungWirksam_mono`, `geltendeFristEnde_bestimmt_bleibt`, `kostenPruefung_bestimmt_bleibt`).

Bewusst als `Bool` verbleiben reine Verfahrens- und Sachverhaltsfragen: `Begehren.andereStelleBekannt`
(Tatsachenfrage nach § 5 Abs 2), `Begehren.rechtlichesInteresseNachgewiesen` (Testfeld ohne Wirkung nach
§ 4 Abs 1 Satz 1), `verordnungVorhanden` in `Zugangsart.bereitstellung` (Bestehen einer Kostenersatzverordnung
nach § 5 Abs 5 Satz 3) sowie `BereitstellungsKosten.privateStelleZ4` (Abgrenzung zwischen Behörde und privater
Stelle).

## Nicht modelliert

* Konkrete Sätze einer etwaigen Kostenersatz-Verordnung nach § 5 Abs 5 Satz 3 UIG (im RIS Bundesrecht nicht
  gefunden) sowie landesrechtliche Kostenverordnungen nach den Landes-UIG.
* Unterjährige Teilverlängerungen zwischen einem und zwei Monaten („bis zu zwei Monate“) und die
  Stundenzählung innerhalb des letzten Tags.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UIG.Zugang

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.UIG.Begriff
open AustrianLawLean.UIG.Schranken

/-- Art des Vorliegens bei der Stelle nach § 4 Abs 1 Sätze 2 und 3 UIG. -/
inductive Verfuegbarkeit where
  /-- § 4 Abs 1 Satz 2: Im Besitz der Stelle (erstellt oder eingegangen). -/
  | vorhanden
  /-- § 4 Abs 1 Satz 3: Von einem Dritten für die Stelle aufbewahrt; ob die Stelle darauf einen
      Übermittlungsanspruch hat, ist eine rechtliche Beurteilungsfrage (`Wertung` ohne Voreinstellung). -/
  | bereitgehalten (uebermittlungsanspruch : Wertung)
  /-- Information liegt weder bei der Stelle noch bereitgehalten vor. -/
  | nichtVorhanden
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Verfuegbarkeit`: verfeinert den Übermittlungsanspruch im Fall `bereitgehalten`. -/
def Verfuegbarkeit.Verfeinert : Verfuegbarkeit → Verfuegbarkeit → Prop
  | .vorhanden, .vorhanden => True
  | .nichtVorhanden, .nichtVorhanden => True
  | .bereitgehalten a, .bereitgehalten a' => Wertung.Verfeinert a a'
  | _, _ => False

/-- Liegt die Information im Sinn des § 4 Abs 1 Sätze 2 bis 3 UIG vor (`Wertung`)? -/
def verfuegbar (v : Verfuegbarkeit) : Wertung :=
  match v with
  | .vorhanden => .ja
  | .bereitgehalten anspruch => anspruch
  | .nichtVorhanden => .nein

/-- **Satz (Monotonie von `verfuegbar`).** -/
theorem verfuegbar_mono {v v' : Verfuegbarkeit} (h : v.Verfeinert v') :
    Wertung.Verfeinert (verfuegbar v) (verfuegbar v') := by
  cases v <;> cases v' <;> simp [Verfuegbarkeit.Verfeinert] at h
  · exact Wertung.verfeinert_refl _
  · exact h
  · exact Wertung.verfeinert_refl _

/-- Form des Informationsbegehrens nach § 5 Abs 1 Satz 1 und 2 UIG: schriftlich oder — soweit es der Natur der
    Sache nach tunlich erscheint (`tunlich : Wertung` ohne Voreinstellung) — mündlich, jeweils in einer für die
    Stelle empfangbaren technischen Form. -/
inductive BegehrenForm where
  /-- Schriftlich in einer für die Stelle empfangbaren technischen Form (§ 5 Abs 1 Satz 1 und 2 UIG). -/
  | schriftlich
  /-- Mündlich in einer empfangbaren Form; ob die mündliche Form „der Natur der Sache nach tunlich erscheint“
      (§ 5 Abs 1 Satz 1 UIG), ist eine Wertung ohne Voreinstellung (`Wertung`). -/
  | muendlich (tunlich : Wertung)
  /-- Nicht in einer für die Stelle empfangbaren technischen Form eingebracht (§ 5 Abs 1 Satz 2 UIG). -/
  | formmangel
  deriving DecidableEq, Repr

/-- Informationsordnung auf `BegehrenForm`: verfeinert die Wertung `tunlich` bei mündlichen Begehren. -/
def BegehrenForm.Verfeinert : BegehrenForm → BegehrenForm → Prop
  | .schriftlich, .schriftlich => True
  | .formmangel, .formmangel => True
  | .muendlich t, .muendlich t' => Wertung.Verfeinert t t'
  | _, _ => False

/-- § 5 Abs 1 Satz 1 und 2 UIG: Ist die Form des Begehrens zulässig (`Wertung`)?
    Schriftliche Begehren in empfangbarer Form sind zulässig (`Wertung.ja`), technische Formmängel unzulässig
    (`Wertung.nein`); bei mündlichen Begehren entscheidet die Wertung `tunlich` (bei `Wertung.offen` bleibt die
    Formprüfung ehrlich `Wertung.offen`). -/
def BegehrenForm.zulaessig : BegehrenForm → Wertung
  | .schriftlich => .ja
  | .muendlich t => t
  | .formmangel => .nein

/-- **Satz (Monotonie von `BegehrenForm.zulaessig`).** -/
theorem begehrenForm_zulaessig_mono {f f' : BegehrenForm} (h : f.Verfeinert f') :
    Wertung.Verfeinert f.zulaessig f'.zulaessig := by
  cases f <;> cases f' <;> simp [BegehrenForm.Verfeinert] at h
  · exact Wertung.verfeinert_refl _
  · exact h
  · exact Wertung.verfeinert_refl _

/-- Merkmal des Antrags auf Mitteilung von Umweltinformationen (§§ 4, 5 UIG).
    Sachverhaltsfragen (`verfuegbarkeit`, `form`, `andereStelleBekannt`, `rechtlichesInteresseNachgewiesen`)
    tragen ihre jeweiligen Typen (bei `Verfuegbarkeit.bereitgehalten` und `BegehrenForm.muendlich` jeweils mit
    eigener Wertung ohne Voreinstellung); `unklarOhnePraezisierung` ist eine Wertungsfrage (`Wertung`,
    Voreinstellung `Wertung.offen`). -/
structure Begehren where
  /-- Gegenstand nach § 2 UIG samt Bundeskompetenz. -/
  gegenstand : Gegenstand
  /-- Verfügbarkeit bei der angefragten Stelle (§ 4 Abs 1; Sachverhaltsannahme `.vorhanden` für den
      Regelfall vorhandener Unterlagen). -/
  verfuegbarkeit : Verfuegbarkeit := .vorhanden
  /-- Schrankenlage (§§ 4 Abs 2, 6 UIG; Voreinstellung: alle Wertungen `Wertung.offen` bzw.
      `KernDatenLage.offen`). -/
  schranken : SchrankenLage := {}
  /-- § 5 Abs 1 Satz 1 und 2: Form des Begehrens (Sachverhaltsannahme `.schriftlich` für schriftliche Begehren;
      für mündliche Begehren verlangt `BegehrenForm.muendlich` die Wertung `tunlich` ohne Voreinstellung). -/
  form : BegehrenForm := .schriftlich
  /-- § 5 Abs 1 Satz 3: Inhalt oder Umfang ohne Präzisierung noch nicht ausreichend klar
      (Beurteilungsfrage als `Wertung`, Voreinstellung `Wertung.offen`). -/
  unklarOhnePraezisierung : Wertung := .offen
  /-- § 5 Abs 2: Bekanntsein einer anderen zuständigen informationspflichtigen Stelle (falls
      `nichtVorhanden`; Tatsachenfrage, daher bewusst `Bool`). -/
  andereStelleBekannt : Bool := false
  /-- § 4 Abs 1: Ob der Antragsteller ein rechtliches Interesse nachweist (Sachverhaltsfrage ohne Bedeutung
      für das Zugangsrecht, daher bewusst `Bool`). -/
  rechtlichesInteresseNachgewiesen : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Begehren`: gleiche Sachverhaltsfelder sowie Verfeinerung aller enthaltenen
    Wertungen (`gegenstand`, `verfuegbarkeit`, `schranken`, `form`, `unklarOhnePraezisierung`). -/
def Begehren.Verfeinert (b b' : Begehren) : Prop :=
  b.gegenstand.Verfeinert b'.gegenstand ∧
  b.verfuegbarkeit.Verfeinert b'.verfuegbarkeit ∧
  b.schranken.Verfeinert b'.schranken ∧
  b.form.Verfeinert b'.form ∧
  Wertung.Verfeinert b.unklarOhnePraezisierung b'.unklarOhnePraezisierung ∧
  b.andereStelleBekannt = b'.andereStelleBekannt

/-- Ausgang des Mitteilungsbegehrens nach §§ 3, 4, 5, 6 UIG. -/
inductive Ausgang where
  /-- § 3 Abs 1: Angefragte Stelle ist nach dem Bundes-UIG nicht informationspflichtig (oder es fehlt
      die Bundesgesetzgebungskompetenz). -/
  | nichtInformationspflichtig
  /-- § 2 UIG: Keine Umweltinformation im Sinn des Gesetzes. -/
  | keineUmweltinformation
  /-- § 5 Abs 1 Satz 1 und 2: Nicht in einer empfangbaren oder (bei mündlichem Begehren) tunlichen Form
      beantragt. -/
  | formmangel
  /-- § 5 Abs 1 Satz 3: Schriftliche Präzisierung binnen höchstens 14 Tagen aufzutragen. -/
  | praezisierungAuftragen
  /-- § 5 Abs 2: Weiterleitung an bekannte andere Stelle oder Hinweis darauf (samt Verständigung). -/
  | weiterleitenOderHinweisen
  /-- Information ist weder bei der Stelle vorhanden noch ist eine andere Stelle bekannt. -/
  | nichtVorhandenKeineAndereBekannt
  /-- §§ 4 Abs 1, 5 Abs 3, 6 Abs 4: Umweltinformation ist nach dem UIG mitzuteilen. Hinweis: Der ungelöste
      verfassungs- und unionsrechtliche Datenschutzvorbehalt bei Kerndaten (§ 4 Abs 2) mit Personenbezug wird
      nicht von `entscheide`, sondern gesondert von `pruefeDatenschutzNebenUIG` ausgewiesen. -/
  | mitteilung
  /-- § 6 Abs 1: Mitteilung darf unterbleiben. -/
  | ablehnungAbs1
  /-- § 6 Abs 2: Mitteilung darf unterbleiben (nur bei Nicht-Kerndaten). -/
  | ablehnungAbs2
  /-- Mindestens eine für den Ausgang maßgebliche Wertung (Stellenpflichtigkeit, Umweltinformationsbegriff,
      Tunlichkeit eines mündlichen Begehrens, Präzisierungsbedarf, Übermittlungsanspruch beim Dritten oder
      Schrankenlage) ist offen (`Wertung.offen`). -/
  | offenZugang
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Ausgang`: `offenZugang` wird durch jeden entschiedenen Ausgang verfeinert. -/
def Ausgang.Verfeinert (a b : Ausgang) : Prop :=
  a = .offenZugang ∨ a = b

/-- §§ 2 bis 6 UIG: Entscheidung über ein Umweltinformationsbegehren. Offene Wertungen auf jeder Prüfstufe
    (einschließlich `BegehrenForm.muendlich Wertung.offen`) führen ehrlich zu `Ausgang.offenZugang` statt still
    zu `mitteilung` oder einer Ablehnung zu kollabieren. Hinweis: Der ungelöste Datenschutzvorbehalt bei
    Kerndaten (§ 4 Abs 2) mit Personenbezug (Spannung zwischen Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG und
    § 1 Abs 2 DSG / DSGVO) wird nicht von `entscheide`, sondern gesondert von `pruefeDatenschutzNebenUIG`
    ausgewiesen. -/
def entscheide (s : Stelle) (b : Begehren) : Ausgang :=
  match Begriff.informationspflichtig s b.gegenstand.bundeskompetenz with
  | .nein => .nichtInformationspflichtig
  | .offen => .offenZugang
  | .ja =>
      match Begriff.istUmweltinformation b.gegenstand with
      | .nein => .keineUmweltinformation
      | .offen => .offenZugang
      | .ja =>
          match b.form.zulaessig with
          | .nein => .formmangel
          | .offen => .offenZugang
          | .ja =>
              match b.unklarOhnePraezisierung with
              | .ja => .praezisierungAuftragen
              | .offen => .offenZugang
              | .nein =>
                  match verfuegbar b.verfuegbarkeit with
                  | .offen => .offenZugang
                  | .nein =>
                      if b.andereStelleBekannt then .weiterleitenOderHinweisen
                      else .nichtVorhandenKeineAndereBekannt
                  | .ja =>
                      match pruefeSchranken b.schranken with
                      | .frei => .mitteilung
                      | .ablehnbarAbs1 => .ablehnungAbs1
                      | .ablehnbarAbs2 => .ablehnungAbs2
                      | .offenSchranken => .offenZugang

/-- **Satz (Monotonie von `entscheide`):** Verfeinern `s'` und `b'` die Eingaben `s` und `b`, verfeinert sich
    der Ausgang von `entscheide`. -/
theorem entscheide_mono {s s' : Stelle} {b b' : Begehren}
    (hs : s.Verfeinert s') (hb : b.Verfeinert b') :
    Ausgang.Verfeinert (entscheide s b) (entscheide s' b') := by
  rcases hb with ⟨hg, hv, hsch, hf, hu, hand⟩
  have hbk : b.gegenstand.bundeskompetenz = b'.gegenstand.bundeskompetenz := hg.2.2.1
  have hinfo := informationspflichtig_mono b.gegenstand.bundeskompetenz hs
  have humw := istUmweltinformation_mono hg
  have hfm := begehrenForm_zulaessig_mono hf
  have hverf := verfuegbar_mono hv
  have hps := pruefeSchranken_mono hsch
  unfold entscheide
  rw [← hbk]
  cases hi : informationspflichtig s b.gegenstand.bundeskompetenz with
  | offen => exact Or.inl rfl
  | nein =>
      have hi' : informationspflichtig s' b.gegenstand.bundeskompetenz = .nein :=
        (Wertung.gleich_wenn_bestimmt hinfo (by simp [hi])).symm.trans hi
      simp [hi']
      exact Or.inr rfl
  | ja =>
      have hi' : informationspflichtig s' b.gegenstand.bundeskompetenz = .ja :=
        (Wertung.gleich_wenn_bestimmt hinfo (by simp [hi])).symm.trans hi
      simp only [hi']
      cases hw : istUmweltinformation b.gegenstand with
      | offen => exact Or.inl rfl
      | nein =>
          have hw' : istUmweltinformation b'.gegenstand = .nein :=
            (Wertung.gleich_wenn_bestimmt humw (by simp [hw])).symm.trans hw
          simp [hw']
          exact Or.inr rfl
      | ja =>
          have hw' : istUmweltinformation b'.gegenstand = .ja :=
            (Wertung.gleich_wenn_bestimmt humw (by simp [hw])).symm.trans hw
          simp only [hw']
          cases hfz : b.form.zulaessig with
          | offen => exact Or.inl rfl
          | nein =>
              have hfz' : b'.form.zulaessig = .nein :=
                (Wertung.gleich_wenn_bestimmt hfm (by simp [hfz])).symm.trans hfz
              simp [hfz']
              exact Or.inr rfl
          | ja =>
              have hfz' : b'.form.zulaessig = .ja :=
                (Wertung.gleich_wenn_bestimmt hfm (by simp [hfz])).symm.trans hfz
              simp only [hfz']
              cases hunk : b.unklarOhnePraezisierung with
              | offen => exact Or.inl rfl
              | ja =>
                  have hunk' : b'.unklarOhnePraezisierung = .ja :=
                    (Wertung.gleich_wenn_bestimmt hu (by simp [hunk])).symm.trans hunk
                  simp [hunk']
                  exact Or.inr rfl
              | nein =>
                  have hunk' : b'.unklarOhnePraezisierung = .nein :=
                    (Wertung.gleich_wenn_bestimmt hu (by simp [hunk])).symm.trans hunk
                  simp only [hunk']
                  cases hvf : verfuegbar b.verfuegbarkeit with
                  | offen => exact Or.inl rfl
                  | nein =>
                      have hvf' : verfuegbar b'.verfuegbarkeit = .nein :=
                        (Wertung.gleich_wenn_bestimmt hverf (by simp [hvf])).symm.trans hvf
                      simp [hvf', ← hand]
                      exact Or.inr rfl
                  | ja =>
                      have hvf' : verfuegbar b'.verfuegbarkeit = .ja :=
                        (Wertung.gleich_wenn_bestimmt hverf (by simp [hvf])).symm.trans hvf
                      simp only [hvf']
                      cases hsc : pruefeSchranken b.schranken with
                      | offenSchranken => exact Or.inl rfl
                      | frei =>
                          have hsc' : pruefeSchranken b'.schranken = .frei := by
                            cases hps with
                            | inl h => simp [hsc] at h
                            | inr h => rw [← h, hsc]
                          simp [hsc']
                          exact Or.inr rfl
                      | ablehnbarAbs1 =>
                          have hsc' : pruefeSchranken b'.schranken = .ablehnbarAbs1 := by
                            cases hps with
                            | inl h => simp [hsc] at h
                            | inr h => rw [← h, hsc]
                          simp [hsc']
                          exact Or.inr rfl
                      | ablehnbarAbs2 =>
                          have hsc' : pruefeSchranken b'.schranken = .ablehnbarAbs2 := by
                            cases hps with
                            | inl h => simp [hsc] at h
                            | inr h => rw [← h, hsc]
                          simp [hsc']
                          exact Or.inr rfl

/-- **Satz (bestimmt bleibt bestimmt, `entscheide`):** Steht `entscheide s b` bereits fest (nicht
    `Ausgang.offenZugang`), ändert keine Verfeinerung offener Wertungen den Ausgang. -/
theorem entscheide_bestimmt_bleibt {s s' : Stelle} {b b' : Begehren}
    (hs : s.Verfeinert s') (hb : b.Verfeinert b') (hbest : entscheide s b ≠ .offenZugang) :
    entscheide s' b' = entscheide s b := by
  cases entscheide_mono hs hb with
  | inl ho => exact absurd ho hbest
  | inr heq => exact heq.symm

/-- Nicht-Leerheit der Annahmen von `entscheide_bestimmt_bleibt`: Fehlt eine Umweltkategorie (`kategorie := none`),
    steht `keineUmweltinformation` fest, auch wenn `blossAbstrakteRechtsfrage` und `unklarOhnePraezisierung`
    später entschieden werden. -/
example :
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    let bOffen : Begehren := { gegenstand := { kategorie := none } }
    let bEntschieden : Begehren :=
      { gegenstand := { kategorie := none, blossAbstrakteRechtsfrage := .nein },
        unklarOhnePraezisierung := .nein }
    entscheide s bEntschieden = entscheide s bOffen :=
  entscheide_bestimmt_bleibt rfl
    ⟨⟨rfl, rfl, rfl, Wertung.offen_verfeinert _⟩, trivial,
      ⟨Or.inl rfl,
        ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
          Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩,
        ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Or.inl rfl,
          ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
            Wertung.verfeinert_refl _⟩,
          Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
          Wertung.verfeinert_refl _⟩,
        Wertung.verfeinert_refl _⟩,
      trivial, Wertung.offen_verfeinert _, rfl⟩ (by decide)

/-- Befund (§ 4 Abs 1 Satz 1 UIG), Definitionssatz: Das Ergebnis hängt niemals davon ab, ob der Antragsteller
    ein rechtliches Interesse oder einen Rechtsanspruch nachweist. `entscheide` liest das Feld
    `rechtlichesInteresseNachgewiesen` nicht; der Satz zeigt das, er beweist nichts darüber hinaus. -/
theorem ohne_rechtsinteresse_gleicher_ausgang (s : Stelle) (b : Begehren) (r : Bool) :
    entscheide s { b with rechtlichesInteresseNachgewiesen := r } = entscheide s b := by
  rfl

/-- Befund (§ 4 Abs 1 Satz 3): Die Information, die ein Dritter aufbewahrt, ist nur dann „bereitgehalten“
    (`Wertung.ja`), wenn die Stelle darauf einen Übermittlungsanspruch hat; ohne ihn (`Wertung.nein`) liegt
    sie nicht vor, bei offenem Anspruch bleibt `verfuegbar` ehrlich `Wertung.offen`. -/
theorem bereitgehalten_ohne_uebermittlungsanspruch_fehlt :
    verfuegbar (.bereitgehalten .nein) = .nein ∧
    verfuegbar (.bereitgehalten .ja) = .ja ∧
    verfuegbar (.bereitgehalten .offen) = .offen := by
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

/-- § 5 Abs 6 Satz 2 und 3 UIG: Die Erstreckung ist wirksam (`Wertung`), wenn Umfang oder Komplexität sie
    erfordern (`umfangOderKomplexitaet : Wertung` ohne Voreinstellung) und der Antragsteller unter Angabe von
    Gründen „vor Ablauf der einmonatigen Frist“ verständigt wird. Kleene-„und“: Eine verspätete oder fehlende
    Verständigung ergibt `Wertung.nein` auch bei `umfangOderKomplexitaet = Wertung.offen`. Parametrisiert nach
    `FristLesart` (Lesart: spätestens am letzten Tag der einmonatigen Frist). -/
def verlaengerungWirksam (l : FristLesart) (k : Kalender) (einlangen : Datum)
    (umfangOderKomplexitaet : Wertung) (verstaendigtAm : Option Tag) : Wertung :=
  Wertung.und umfangOderKomplexitaet
    (Wertung.ofBool (match verstaendigtAm with
      | none => false
      | some t => decide (t ≤ fristEndeNachLesart l k einlangen 1)))

/-- **Satz (Monotonie von `verlaengerungWirksam`).** -/
theorem verlaengerungWirksam_mono (l : FristLesart) (k : Kalender) (e : Datum)
    {u u' : Wertung} (hu : Wertung.Verfeinert u u') (v : Option Tag) :
    Wertung.Verfeinert (verlaengerungWirksam l k e u v) (verlaengerungWirksam l k e u' v) :=
  Wertung.und_mono hu (Wertung.verfeinert_refl _)

/-- Ergebnis der Bestimmung des geltenden Fristendes nach § 5 Abs 6 UIG. -/
inductive FristEndeErgebnis where
  /-- Das Fristende steht fest (ein Monat ohne wirksame Verlängerung, zwei Monate bei wirksamer Verlängerung). -/
  | fristEnde (tag : Tag)
  /-- Die Verständigung erfolgte rechtzeitig, aber ob Umfang oder Komplexität die Erstreckung tragen, ist
      nicht entschieden (`Wertung.offen`): weder Ein- noch Zweimonatsfrist steht fest. -/
  | offenUmfangOderKomplexitaet
  deriving DecidableEq, Repr

/-- Geltendes Ende der Antwortfrist nach § 5 Abs 6 UIG unter der gewählten `FristLesart`. Bei rechtzeitiger
    Verständigung und `umfangOderKomplexitaet = Wertung.offen` liefert die Funktion ehrlich
    `FristEndeErgebnis.offenUmfangOderKomplexitaet` statt still auf die Einmonatsfrist zurückzufallen. -/
def geltendeFristEnde (l : FristLesart) (k : Kalender) (einlangen : Datum)
    (umfangOderKomplexitaet : Wertung) (verstaendigtAm : Option Tag) : FristEndeErgebnis :=
  match verlaengerungWirksam l k einlangen umfangOderKomplexitaet verstaendigtAm with
  | .ja => .fristEnde (fristEndeNachLesart l k einlangen 2)
  | .nein => .fristEnde (fristEndeNachLesart l k einlangen 1)
  | .offen => .offenUmfangOderKomplexitaet

/-- **Satz (bestimmt bleibt bestimmt, `geltendeFristEnde`):** Steht `geltendeFristEnde` bei offenem
    `umfangOderKomplexitaet` bereits fest (also verspätete oder fehlende Verständigung), bleibt es bei jeder
    Entscheidung von `umfangOderKomplexitaet` unverändert. -/
theorem geltendeFristEnde_bestimmt_bleibt (l : FristLesart) (k : Kalender) (e : Datum)
    {u u' : Wertung} (hu : Wertung.Verfeinert u u') (v : Option Tag)
    (hb : geltendeFristEnde l k e u v ≠ .offenUmfangOderKomplexitaet) :
    geltendeFristEnde l k e u' v = geltendeFristEnde l k e u v := by
  have hm := verlaengerungWirksam_mono l k e hu v
  unfold geltendeFristEnde at hb ⊢
  cases hv : verlaengerungWirksam l k e u v with
  | offen => simp [hv] at hb
  | ja =>
      have hv' : verlaengerungWirksam l k e u' v = .ja :=
        (Wertung.gleich_wenn_bestimmt hm (by simp [hv])).symm.trans hv
      simp [hv']
  | nein =>
      have hv' : verlaengerungWirksam l k e u' v = .nein :=
        (Wertung.gleich_wenn_bestimmt hm (by simp [hv])).symm.trans hv
      simp [hv']

/-- Nicht-Leerheit der Annahmen von `geltendeFristEnde_bestimmt_bleibt`: Bei verspäteter Verständigung
    (11. April 2026 nach Einlangen am 10. März 2026) steht die Einmonatsfrist unabhängig davon fest, wie
    `umfangOderKomplexitaet` später entschieden wird. -/
example :
    geltendeFristEnde .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .ja (some (tagNr 2026 4 11)) =
    geltendeFristEnde .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .offen (some (tagNr 2026 4 11)) :=
  geltendeFristEnde_bestimmt_bleibt .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩
    (Wertung.offen_verfeinert .ja) (some (tagNr 2026 4 11)) (by decide)

/-- Befund (§ 5 Abs 6 Satz 3, für beide Fristlesarten): Erfolgt die Verständigung erst nach Ablauf der
    Einmonatsfrist der jeweiligen `FristLesart`, bleibt es — unabhängig von `umfangOderKomplexitaet`
    (auch bei `Wertung.offen`) — bei der Einmonatsfrist. -/
theorem verspaetete_verlaengerung_unwirksam (l : FristLesart) (k : Kalender) (e : Datum) (t : Tag) (u : Wertung)
    (h : fristEndeNachLesart l k e 1 < t) :
    geltendeFristEnde l k e u (some t) = .fristEnde (fristEndeNachLesart l k e 1) := by
  have hnot : ¬ t ≤ fristEndeNachLesart l k e 1 := Nat.not_le.mpr h
  unfold geltendeFristEnde verlaengerungWirksam
  cases u <;> simp [hnot, Wertung.ofBool, Wertung.und]

/-- Befund (§ 5 Abs 6 UIG vs. § 8 Abs 1 IFG, Lesart der Fristrechnung): Bei Einlangen am 4. Mai 2026 enden vier
    Wochen nach § 8 Abs 1 IFG am 1. Juni 2026, ein Monat nach § 5 Abs 6 UIG wegen Fronleichnam (4. Juni) mit
    Verschiebung nach § 33 Abs 2 AVG erst am 5. Juni 2026 (vier Tage später). -/
theorem ein_monat_uig_vs_vier_wochen_ifg :
    IFG.Verfahren.zugangsfristEnde kalender2026 (tagNr 2026 5 4) = tagNr 2026 6 1 ∧
    standardFristEnde kalender2026 ⟨2026, 5, 4⟩ = tagNr 2026 6 5 ∧
    tagNr 2026 6 1 < tagNr 2026 6 5 := by
  decide

/-! ## Kosten (§ 5 Abs 5 UIG) -/

/-- Art des Zugangs für die Kostenprüfung nach § 5 Abs 5 UIG. `angemessen` ist als unbestimmter Rechtsbegriff
    (§ 5 Abs 5 Satz 4) eine `Wertung` ohne Voreinstellung; `verordnungVorhanden` (Bestehen einer
    Kostenersatzverordnung nach § 5 Abs 5 Satz 3) ist eine Sachverhalts- bzw. Normbestandsfrage und bleibt
    bewusst `Bool`. -/
inductive Zugangsart where
  /-- Zugang zu öffentlichen Verzeichnissen oder Listen (§ 5 Abs 5 Satz 1). -/
  | verzeichnisOderListe
  /-- Einsichtnahme an Ort und Stelle (§ 5 Abs 5 Satz 1). -/
  | einsichtVorOrt
  /-- Kaufpreis oder Schutzgebühr für Publikationen (§ 5 Abs 5 Satz 2; `angemessen` als `Wertung`). -/
  | publikation (betragCent : Nat) (angemessen : Wertung)
  /-- Verordnungsweiser Kostenersatz für Bereitstellung (§ 5 Abs 5 Satz 3 und 4; `verordnungVorhanden` als
      `Bool`, `angemessen` als `Wertung`). -/
  | bereitstellung (betragCent : Nat) (verordnungVorhanden : Bool) (angemessen : Wertung)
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
  /-- Positive Forderung, bei der nicht entschieden ist, ob sie eine „angemessene Höhe“ (§ 5 Abs 5 Satz 4)
      nicht überschreitet (`angemessen = Wertung.offen`). -/
  | offenAngemessenheit
  deriving DecidableEq, Repr

/-- § 5 Abs 5 UIG: Prüfung von Unentgeltlichkeit und Kostenersatz (einheitliche Lesart mit
    `pruefeBereitstellungsKosten`: 0 Cent sind stets `kostenlos` — bewusste Verhaltensänderung gegenüber der
    Fassung vor AP 177: bis AP 177 ergab `angemessen = false` auch bei 0 Cent `unzulaessig` —; ohne Verordnung
    wird ein positiver, als angemessen gewerteter Bereitstellungskostenersatz als
    `KostenErgebnis.offenOhneVerordnung` ausgewiesen; bleibt `angemessen` bei positiver Forderung offen, liefert
    die Funktion ehrlich `KostenErgebnis.offenAngemessenheit`). -/
def kostenPruefung : Zugangsart → KostenErgebnis
  | .verzeichnisOderListe => .kostenlos
  | .einsichtVorOrt => .kostenlos
  | .publikation c ang =>
      if c = 0 then .kostenlos
      else match ang with
        | .nein => .unzulaessig
        | .ja => .entgeltCent c
        | .offen => .offenAngemessenheit
  | .bereitstellung c vo ang =>
      if c = 0 then .kostenlos
      else match ang with
        | .nein => .unzulaessig
        | .ja => if vo then .entgeltCent c else .offenOhneVerordnung
        | .offen => .offenAngemessenheit

/-- **Satz (bestimmt bleibt bestimmt, `kostenPruefung`):** Bei 0 Cent steht `kostenlos` unabhängig von der
    Wertung `angemessen` fest; bei positiver Forderung und `angemessen = Wertung.offen` bleibt das Ergebnis
    ehrlich `KostenErgebnis.offenAngemessenheit`. -/
theorem kostenPruefung_bestimmt_bleibt (vo : Bool) (w : Wertung) (c : Nat) (hc : 0 < c) :
    kostenPruefung (.publikation 0 w) = .kostenlos ∧
    kostenPruefung (.bereitstellung 0 vo w) = .kostenlos ∧
    kostenPruefung (.publikation c .offen) = .offenAngemessenheit ∧
    kostenPruefung (.bereitstellung c vo .offen) = .offenAngemessenheit := by
  have hne : c ≠ 0 := by omega
  cases w <;> simp [kostenPruefung, hne]

/-- **Satz (bestimmt bleibt bestimmt, `kostenPruefung`, allgemein):** Verfeinert `w'` die Wertung `w` (`angemessen`)
    und steht `kostenPruefung` für `w` bereits fest (nicht `KostenErgebnis.offenAngemessenheit`), ändert sich das
    Ergebnis bei `w'` nicht, für Publikationen wie für die Bereitstellung. Das ist die Aussage der übrigen
    `…_bestimmt_bleibt`-Sätze; `kostenPruefung_bestimmt_bleibt` führt nur die beiden Randfälle (0 Cent, positive
    Forderung bei `Wertung.offen`) vor. -/
theorem kostenPruefung_verfeinert_bleibt (c : Nat) (vo : Bool) {w w' : Wertung}
    (h : Wertung.Verfeinert w w') :
    (kostenPruefung (.publikation c w) ≠ .offenAngemessenheit →
      kostenPruefung (.publikation c w') = kostenPruefung (.publikation c w)) ∧
    (kostenPruefung (.bereitstellung c vo w) ≠ .offenAngemessenheit →
      kostenPruefung (.bereitstellung c vo w') = kostenPruefung (.bereitstellung c vo w)) := by
  rcases h with rfl | rfl
  · refine ⟨fun hb => ?_, fun hb => ?_⟩
    · by_cases hc : c = 0
      · subst hc; cases w' <;> simp [kostenPruefung]
      · simp [kostenPruefung, hc] at hb
    · by_cases hc : c = 0
      · subst hc; cases w' <;> simp [kostenPruefung]
      · simp [kostenPruefung, hc] at hb
  · exact ⟨fun _ => rfl, fun _ => rfl⟩

/-- Nicht-Leerheit der Annahmen von `kostenPruefung_verfeinert_bleibt`: Bei 0 Cent ist `kostenlos` entschieden, auch
    wenn `angemessen` später mit `Wertung.nein` entschieden wird (zugleich die dokumentierte Verhaltensänderung
    gegenüber der Fassung vor AP 177, in der `angemessen = false` bei 0 Cent `unzulaessig` ergab). -/
example :
    kostenPruefung (.publikation 0 .nein) = kostenPruefung (.publikation 0 .offen) :=
  (kostenPruefung_verfeinert_bleibt 0 true (Wertung.offen_verfeinert .nein)).1 (by decide)

/-- Befund (§ 5 Abs 5 Satz 1), Definitionssatz: Zugang zu Verzeichnissen/Listen und Einsichtnahme vor Ort
    sind immer kostenlos (`kostenPruefung` entfaltet). -/
theorem register_und_einsicht_immer_kostenlos :
    kostenPruefung .verzeichnisOderListe = .kostenlos ∧
    kostenPruefung .einsichtVorOrt = .kostenlos := by
  decide

/-- Nicht-Leerheit: Jeder Ausgang von `entscheide` (einschließlich `offenZugang` bei `BegehrenForm.muendlich`
    mit `Wertung.offen` und bei `KernDatenLage.offen`) sowie alle Varianten von `kostenPruefung` und
    `geltendeFristEnde` werden erreicht. -/
example :
    let g : Gegenstand := { kategorie := some .z1Umweltbestandteile, blossAbstrakteRechtsfrage := .nein }
    let gNichtKern : Gegenstand := { kategorie := some .z3Massnahmen, blossAbstrakteRechtsfrage := .nein }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    let freiSchranken : SchrankenLage := { abs1 := Abs1.keine, abs2 := Abs2.keine }
    entscheide s { gegenstand := { g with bundeskompetenz := false } } = .nichtInformationspflichtig ∧
    entscheide s { gegenstand := { g with materielleForm := false } } = .keineUmweltinformation ∧
    entscheide s { gegenstand := g, form := .formmangel } = .formmangel ∧
    entscheide s { gegenstand := g, form := .muendlich .nein } = .formmangel ∧
    entscheide s { gegenstand := g, form := .muendlich .offen } = .offenZugang ∧
    entscheide s { gegenstand := g, form := .muendlich .ja, unklarOhnePraezisierung := .ja }
      = .praezisierungAuftragen ∧
    entscheide s { gegenstand := g, unklarOhnePraezisierung := .ja } = .praezisierungAuftragen ∧
    entscheide s { gegenstand := g, unklarOhnePraezisierung := .offen } = .offenZugang ∧
    entscheide s { gegenstand := g, unklarOhnePraezisierung := .nein, verfuegbarkeit := .nichtVorhanden,
                   andereStelleBekannt := true } = .weiterleitenOderHinweisen ∧
    entscheide s { gegenstand := g, unklarOhnePraezisierung := .nein, verfuegbarkeit := .nichtVorhanden }
      = .nichtVorhandenKeineAndereBekannt ∧
    entscheide s { gegenstand := g, unklarOhnePraezisierung := .nein, schranken := freiSchranken }
      = .mitteilung ∧
    entscheide s { gegenstand := g, unklarOhnePraezisierung := .nein,
                   schranken := { abs1 := { interneMitteilung := .ja },
                                  oeffentlichesInteresseUeberwiegt := .nein } } = .ablehnungAbs1 ∧
    entscheide s { gegenstand := gNichtKern, unklarOhnePraezisierung := .nein,
                   schranken := { abs1 := Abs1.keine, abs2 := { z5GeistigesEigentum := .ja },
                                  oeffentlichesInteresseUeberwiegt := .nein } } = .offenZugang ∧
    entscheide s { gegenstand := gNichtKern, unklarOhnePraezisierung := .nein,
                   schranken := { kern := .keine, abs1 := Abs1.keine, abs2 := { z5GeistigesEigentum := .ja },
                                  oeffentlichesInteresseUeberwiegt := .nein } } = .ablehnungAbs2 ∧
    kostenPruefung (.publikation 500 .ja) = .entgeltCent 500 ∧
    kostenPruefung (.publikation 500 .offen) = .offenAngemessenheit ∧
    kostenPruefung (.bereitstellung 500 false .ja) = .offenOhneVerordnung ∧
    kostenPruefung (.bereitstellung 5000 true .nein) = .unzulaessig ∧
    geltendeFristEnde .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .offen (some (tagNr 2026 4 10))
      = .offenUmfangOderKomplexitaet := by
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
  /-- Mindestens eine für Zugang, Schranken oder Aussonderung maßgebliche Wertung ist offen (`Wertung.offen`). -/
  | offenAussonderung
  deriving DecidableEq, Repr

/-- Informationsordnung auf `AusgangMitAussonderung`: `offenAussonderung` wird durch jeden entschiedenen
    Ausgang verfeinert. -/
def AusgangMitAussonderung.Verfeinert (a b : AusgangMitAussonderung) : Prop :=
  a = .offenAussonderung ∨ a = b

/-- §§ 2 bis 6 UIG mit Aussonderung (§ 5 Abs 3 UIG als richtlinienkonforme Anwendung / Analogie zu
    VwGH Ra 2018/07/0346 L01): Bei nur teilweise betroffenen, von vornherein trennbaren Informationen ergeht
    statt pauschaler Ablehnung eine Teilmitteilung; offene Wertungen (einschließlich
    `BegehrenForm.muendlich Wertung.offen`) liefern ehrlich `offenAussonderung`. Hinweis: Der ungelöste
    Datenschutzvorbehalt bei Kerndaten (§ 4 Abs 2) mit Personenbezug wird nicht hier, sondern gesondert von
    `pruefeDatenschutzNebenUIG` ausgewiesen. -/
def entscheideMitAussonderung (s : Stelle) (b : Begehren) (t : Teilbarkeit) : AusgangMitAussonderung :=
  match Begriff.informationspflichtig s b.gegenstand.bundeskompetenz with
  | .nein => .nichtInformationspflichtig
  | .offen => .offenAussonderung
  | .ja =>
      match Begriff.istUmweltinformation b.gegenstand with
      | .nein => .keineUmweltinformation
      | .offen => .offenAussonderung
      | .ja =>
          match b.form.zulaessig with
          | .nein => .formmangel
          | .offen => .offenAussonderung
          | .ja =>
              match b.unklarOhnePraezisierung with
              | .ja => .praezisierungAuftragen
              | .offen => .offenAussonderung
              | .nein =>
                  match verfuegbar b.verfuegbarkeit with
                  | .offen => .offenAussonderung
                  | .nein =>
                      if b.andereStelleBekannt then .weiterleitenOderHinweisen
                      else .nichtVorhandenKeineAndereBekannt
                  | .ja =>
                      match pruefeMitAussonderung b.schranken t with
                      | .vollMitteilung => .vollMitteilung
                      | .teilmitteilung => .teilmitteilung
                      | .vollAblehnungAbs1 => .ablehnungAbs1
                      | .vollAblehnungAbs2 => .ablehnungAbs2
                      | .offenTeilmitteilung => .offenAussonderung

/-- **Satz (Monotonie von `entscheideMitAussonderung`).** -/
theorem entscheideMitAussonderung_mono {s s' : Stelle} {b b' : Begehren} {t t' : Teilbarkeit}
    (hs : s.Verfeinert s') (hb : b.Verfeinert b') (ht : t.Verfeinert t') :
    AusgangMitAussonderung.Verfeinert (entscheideMitAussonderung s b t) (entscheideMitAussonderung s' b' t') := by
  rcases hb with ⟨hg, hv, hsch, hf, hu, hand⟩
  have hbk : b.gegenstand.bundeskompetenz = b'.gegenstand.bundeskompetenz := hg.2.2.1
  have hinfo := informationspflichtig_mono b.gegenstand.bundeskompetenz hs
  have humw := istUmweltinformation_mono hg
  have hfm := begehrenForm_zulaessig_mono hf
  have hverf := verfuegbar_mono hv
  have hpm := pruefeMitAussonderung_mono hsch ht
  unfold entscheideMitAussonderung
  rw [← hbk]
  cases hi : informationspflichtig s b.gegenstand.bundeskompetenz with
  | offen => exact Or.inl rfl
  | nein =>
      have hi' : informationspflichtig s' b.gegenstand.bundeskompetenz = .nein :=
        (Wertung.gleich_wenn_bestimmt hinfo (by simp [hi])).symm.trans hi
      simp [hi']
      exact Or.inr rfl
  | ja =>
      have hi' : informationspflichtig s' b.gegenstand.bundeskompetenz = .ja :=
        (Wertung.gleich_wenn_bestimmt hinfo (by simp [hi])).symm.trans hi
      simp only [hi']
      cases hw : istUmweltinformation b.gegenstand with
      | offen => exact Or.inl rfl
      | nein =>
          have hw' : istUmweltinformation b'.gegenstand = .nein :=
            (Wertung.gleich_wenn_bestimmt humw (by simp [hw])).symm.trans hw
          simp [hw']
          exact Or.inr rfl
      | ja =>
          have hw' : istUmweltinformation b'.gegenstand = .ja :=
            (Wertung.gleich_wenn_bestimmt humw (by simp [hw])).symm.trans hw
          simp only [hw']
          cases hfz : b.form.zulaessig with
          | offen => exact Or.inl rfl
          | nein =>
              have hfz' : b'.form.zulaessig = .nein :=
                (Wertung.gleich_wenn_bestimmt hfm (by simp [hfz])).symm.trans hfz
              simp [hfz']
              exact Or.inr rfl
          | ja =>
              have hfz' : b'.form.zulaessig = .ja :=
                (Wertung.gleich_wenn_bestimmt hfm (by simp [hfz])).symm.trans hfz
              simp only [hfz']
              cases hunk : b.unklarOhnePraezisierung with
              | offen => exact Or.inl rfl
              | ja =>
                  have hunk' : b'.unklarOhnePraezisierung = .ja :=
                    (Wertung.gleich_wenn_bestimmt hu (by simp [hunk])).symm.trans hunk
                  simp [hunk']
                  exact Or.inr rfl
              | nein =>
                  have hunk' : b'.unklarOhnePraezisierung = .nein :=
                    (Wertung.gleich_wenn_bestimmt hu (by simp [hunk])).symm.trans hunk
                  simp only [hunk']
                  cases hvf : verfuegbar b.verfuegbarkeit with
                  | offen => exact Or.inl rfl
                  | nein =>
                      have hvf' : verfuegbar b'.verfuegbarkeit = .nein :=
                        (Wertung.gleich_wenn_bestimmt hverf (by simp [hvf])).symm.trans hvf
                      simp [hvf', ← hand]
                      exact Or.inr rfl
                  | ja =>
                      have hvf' : verfuegbar b'.verfuegbarkeit = .ja :=
                        (Wertung.gleich_wenn_bestimmt hverf (by simp [hvf])).symm.trans hvf
                      simp only [hvf']
                      cases hma : pruefeMitAussonderung b.schranken t with
                      | offenTeilmitteilung => exact Or.inl rfl
                      | vollMitteilung =>
                          have hma' : pruefeMitAussonderung b'.schranken t' = .vollMitteilung := by
                            cases hpm with
                            | inl h => simp [hma] at h
                            | inr h => rw [← h, hma]
                          simp [hma']
                          exact Or.inr rfl
                      | teilmitteilung =>
                          have hma' : pruefeMitAussonderung b'.schranken t' = .teilmitteilung := by
                            cases hpm with
                            | inl h => simp [hma] at h
                            | inr h => rw [← h, hma]
                          simp [hma']
                          exact Or.inr rfl
                      | vollAblehnungAbs1 =>
                          have hma' : pruefeMitAussonderung b'.schranken t' = .vollAblehnungAbs1 := by
                            cases hpm with
                            | inl h => simp [hma] at h
                            | inr h => rw [← h, hma]
                          simp [hma']
                          exact Or.inr rfl
                      | vollAblehnungAbs2 =>
                          have hma' : pruefeMitAussonderung b'.schranken t' = .vollAblehnungAbs2 := by
                            cases hpm with
                            | inl h => simp [hma] at h
                            | inr h => rw [← h, hma]
                          simp [hma']
                          exact Or.inr rfl

/-- **Satz (bestimmt bleibt bestimmt, `entscheideMitAussonderung`):** Steht `entscheideMitAussonderung s b t`
    bereits fest (nicht `offenAussonderung`), ändert keine Verfeinerung offener Wertungen das Ergebnis. -/
theorem entscheideMitAussonderung_bestimmt_bleibt {s s' : Stelle} {b b' : Begehren} {t t' : Teilbarkeit}
    (hs : s.Verfeinert s') (hb : b.Verfeinert b') (ht : t.Verfeinert t')
    (hbest : entscheideMitAussonderung s b t ≠ .offenAussonderung) :
    entscheideMitAussonderung s' b' t' = entscheideMitAussonderung s b t := by
  cases entscheideMitAussonderung_mono hs hb ht with
  | inl ho => exact absurd ho hbest
  | inr heq => exact heq.symm

/-- Nicht-Leerheit der Annahmen von `entscheideMitAussonderung_bestimmt_bleibt`: Bei Kerndaten ohne Abs-1-Grund
    und geklärtem Begehren steht `vollMitteilung` fest, auch wenn `oeffentlichesInteresseUeberwiegt` und die
    Trennbarkeitswertungen später entschieden werden. -/
example :
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    let g : Gegenstand := { kategorie := some .z2Faktoren, blossAbstrakteRechtsfrage := .nein }
    let bOffen : Begehren :=
      { gegenstand := g, unklarOhnePraezisierung := .nein,
        schranken := { kern := .kern .emissionen, abs1 := Abs1.keine } }
    let bEntschieden : Begehren :=
      { bOffen with schranken := { kern := .kern .emissionen, abs1 := Abs1.keine,
                                   oeffentlichesInteresseUeberwiegt := .nein } }
    let tOffen : Teilbarkeit := {}
    let tEntschieden : Teilbarkeit := { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .nein }
    entscheideMitAussonderung s bEntschieden tEntschieden = entscheideMitAussonderung s bOffen tOffen :=
  entscheideMitAussonderung_bestimmt_bleibt rfl
    ⟨⟨rfl, rfl, rfl, Wertung.verfeinert_refl _⟩, trivial,
      ⟨Or.inr rfl,
        ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
          Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩,
        ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Or.inl rfl,
          ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
            Wertung.verfeinert_refl _⟩,
          Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
          Wertung.verfeinert_refl _⟩,
        Wertung.offen_verfeinert _⟩,
      trivial, Wertung.verfeinert_refl _, rfl⟩
    ⟨Wertung.offen_verfeinert _, Wertung.offen_verfeinert _, Wertung.verfeinert_refl _⟩
    (by decide)

/-- Befund (§ 5 Abs 3 UIG als richtlinienkonforme Anwendung / Analogie zu VwGH Ra 2018/07/0346 L01): Trifft ein
    schutzwürdiges Geschäftsgeheimnis (§ 6 Abs 2 Z 4, keine bloße Ansehensminderung) außerhalb der Kerndaten
    (`kern := KernDatenLage.keine`) bei verneinter abstrakter Rechtsfrage (`blossAbstrakteRechtsfrage := Wertung.nein`),
    verneinten Abs-1-Gründen (`Abs1.keine`), verneintem überwiegendem öffentlichem Interesse und klar bestimmtem
    Begehren (`unklarOhnePraezisierung := Wertung.nein`) nur einen von vornherein trennbaren Teil, ergeht
    Teilmitteilung statt Vollablehnung; lässt sich der geheime Teil hingegen nur durch aktive Schwärzungen
    abtrennen (`vonVornhereinTrennbar := Wertung.nein`), bleibt es bei der Vollablehnung; bleibt die Trennbarkeit
    offen, meldet das Modell ehrlich `offenAussonderung`. -/
theorem teilmitteilung_bei_trennbarer_schranke :
    let g : Gegenstand := { kategorie := some .z3Massnahmen, blossAbstrakteRechtsfrage := .nein }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    let b : Begehren :=
      { gegenstand := g,
        unklarOhnePraezisierung := .nein,
        schranken :=
          { kern := .keine,
            abs1 := Abs1.keine,
            abs2 := { z4Geschaeftsgeheimnis :=
              { geschuetzt := .ja, rueckschlussMoeglich := .ja,
                nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .nein } },
            oeffentlichesInteresseUeberwiegt := .nein } }
    entscheideMitAussonderung s b { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .ja }
      = .teilmitteilung ∧
    entscheideMitAussonderung s b
      { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .nein, nurDurchSchwaerzungTrennbar := .ja }
      = .ablehnungAbs2 ∧
    entscheideMitAussonderung s b {} = .offenAussonderung := by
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

/-- Beidseitige Grenzabsicherung der Verlängerungsverständigung (§ 5 Abs 6 Satz 3 UIG) für beide Fristlesarten
    unter der Wertungsannahme `umfangOderKomplexitaet := Wertung.ja` (sowie offener Fall bei rechtzeitiger
    Verständigung und `Wertung.offen`): Bei Einlangen am 4. Mai 2026 liegt die Grenze ohne Verschiebung
    (§ 33 Abs 2 AVG) zwischen 4. und 5. Juni 2026 (Fronleichnam), mit Verschiebung zwischen 5. und 6. Juni
    2026; am Werktag (Einlangen 10. März 2026) stimmen beide Lesarten überein (10. April wirksam, 11. April
    verspätet). -/
theorem verlaengerung_mitteilung_grenze :
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .ja (some (tagNr 2026 6 4)) = .ja ∧
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .ja (some (tagNr 2026 6 5)) = .nein ∧
    verlaengerungWirksam .mitAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .ja (some (tagNr 2026 6 5)) = .ja ∧
    verlaengerungWirksam .mitAvg33Verschiebung kalender2026 ⟨2026, 5, 4⟩ .ja (some (tagNr 2026 6 6)) = .nein ∧
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .ja (some (tagNr 2026 4 10)) = .ja ∧
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .ja (some (tagNr 2026 4 11)) = .nein ∧
    verlaengerungWirksam .mitAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .ja (some (tagNr 2026 4 10)) = .ja ∧
    verlaengerungWirksam .mitAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .ja (some (tagNr 2026 4 11)) = .nein ∧
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .offen (some (tagNr 2026 4 10)) = .offen ∧
    verlaengerungWirksam .ohneAvg33Verschiebung kalender2026 ⟨2026, 3, 10⟩ .offen (some (tagNr 2026 4 11)) = .nein := by
  decide

/-! ## Vertiefung § 5 Abs 5 Satz 3 und 4 sowie § 16 UIG: Kostenersatz-Verordnung und Abgabenfreiheit -/

/-- Parameter einer Kostenersatzforderung für die Bereitstellung von Umweltinformationen (§ 5 Abs 5 Sätze 3
    und 4 UIG). Eine Bundesverordnung nach Satz 3 wurde im RIS Bundesrecht nicht gefunden. -/
structure BereitstellungsKosten where
  /-- Geforderter Kostenersatz in Cent. -/
  betragCent : Nat
  /-- Parameter für § 5 Abs 5 Satz 4 („eine angemessene Höhe nicht überschreiten“): höchstens angemessener
      Betrag in Cent (`none` = Angemessenheitsgrenze nicht festgelegt; Wertung, Voreinstellung `none`). -/
  angemesseneObergrenzeCent : Option Nat := none
  /-- Durch eine Verordnung der Bundesregierung nach § 5 Abs 5 Satz 3 gedeckter Höchstsatz in Cent (`none`,
      wenn keine Verordnung besteht bzw. im RIS nicht gefunden wurde). -/
  verordnungTarifCent : Option Nat := none
  /-- Handelt es sich um eine private informationspflichtige Stelle nach § 3 Abs 1 Z 4 UIG (für die Art 18
      Abs 1 B-VG nicht unmittelbar wie für Verwaltungsbehörden gilt; organisatorische Sachverhaltsfrage,
      daher bewusst `Bool`)? -/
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
  /-- Positive Forderung, bei der keine angemessene Obergrenze nach § 5 Abs 5 Satz 4 festgelegt ist
      (`angemesseneObergrenzeCent = none`). -/
  | offenAngemessenheit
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
    behördliche Stellen nach § 3 Abs 1 Z 1–3 von privaten Stellen nach § 3 Abs 1 Z 4 UIG). Bei 0 Cent ist die
    Bereitstellung stets `kostenlos`; bei positiver Forderung ohne festgelegte Obergrenze
    (`angemesseneObergrenzeCent = none`) liefert die Funktion ehrlich `KostenBeurteilung.offenAngemessenheit`. -/
def pruefeBereitstellungsKosten (b : BereitstellungsKosten) : KostenBeurteilung :=
  if b.betragCent = 0 then .kostenlos
  else match b.angemesseneObergrenzeCent with
    | none => .offenAngemessenheit
    | some o =>
        if o < b.betragCent then .unzulaessigUeberObergrenze
        else match b.verordnungTarifCent with
          | none => if b.privateStelleZ4 then .offenOhneVerordnungPrivat else .offenOhneVerordnung
          | some tarif =>
              if b.betragCent ≤ tarif then .zulaessigCent b.betragCent
              else .unzulaessigUeberObergrenze

/-- Befund (§ 5 Abs 5 Satz 4 UIG): Übersteigt die Forderung die festgelegte angemessene Höhe
    (`angemesseneObergrenzeCent = some o` mit `o < betragCent`), ist sie auch bei vorhandener Verordnung und
    unabhängig vom Stellentyp stets unzulässig. -/
theorem ueber_obergrenze_immer_unzulaessig (b : BereitstellungsKosten) (o : Nat)
    (ho : b.angemesseneObergrenzeCent = some o) (h : o < b.betragCent) :
    pruefeBereitstellungsKosten b = .unzulaessigUeberObergrenze := by
  have hne : b.betragCent ≠ 0 := by omega
  simp [pruefeBereitstellungsKosten, hne, ho, h]

/-- Befund (§ 5 Abs 5 Satz 3 UIG): Ohne Verordnung (`verordnungTarifCent = none`) wird eine positive
    Kostenersatzforderung im Modell weder für behördliche noch für private Stellen als zulässig ausgewiesen. -/
theorem ohne_verordnung_nie_zulaessig_entschieden (b : BereitstellungsKosten) (c : Nat)
    (hvo : b.verordnungTarifCent = none) :
    pruefeBereitstellungsKosten b ≠ .zulaessigCent c := by
  unfold pruefeBereitstellungsKosten
  split
  · simp
  · cases b.angemesseneObergrenzeCent with
    | none => simp
    | some o =>
        simp only [hvo]
        split
        · simp
        · cases b.privateStelleZ4 <;> simp

/-- Konsistenzsatz (§ 5 Abs 5 Satz 3 und 4 UIG): Bei einer positiven, als angemessen gewerteten Forderung
    (`angemessen := Wertung.ja`, entsprechend `angemesseneObergrenzeCent := some o` mit `c ≤ o`) ohne Verordnung
    widersprechen `kostenPruefung` und `pruefeBereitstellungsKosten` einander nicht — beide weisen für behördliche
    Stellen `KostenBeurteilung.offenOhneVerordnung` bzw. `KostenErgebnis.offenOhneVerordnung` (und für private
    Stellen § 3 Abs 1 Z 4 `offenOhneVerordnungPrivat`) aus; bei offener Angemessenheit (`Wertung.offen` bzw.
    `angemesseneObergrenzeCent := none`) liefern beide `KostenErgebnis.offenAngemessenheit` bzw.
    `KostenBeurteilung.offenAngemessenheit`. -/
theorem kostenpruefung_ohne_verordnung_konsistent (c o : Nat) (hc : 0 < c) (ho : c ≤ o) :
    kostenPruefung (.bereitstellung c false .ja) = .offenOhneVerordnung ∧
    pruefeBereitstellungsKosten
      { betragCent := c, angemesseneObergrenzeCent := some o, verordnungTarifCent := none, privateStelleZ4 := false }
      = .offenOhneVerordnung ∧
    pruefeBereitstellungsKosten
      { betragCent := c, angemesseneObergrenzeCent := some o, verordnungTarifCent := none, privateStelleZ4 := true }
      = .offenOhneVerordnungPrivat ∧
    kostenPruefung (.bereitstellung c false .offen) = .offenAngemessenheit ∧
    pruefeBereitstellungsKosten
      { betragCent := c, angemesseneObergrenzeCent := none, verordnungTarifCent := none, privateStelleZ4 := false }
      = .offenAngemessenheit := by
  have hne : c ≠ 0 := by omega
  have hnot : ¬ o < c := by omega
  simp [kostenPruefung, pruefeBereitstellungsKosten, hne, hnot]

/-- Beidseitige Grenzabsicherung der Angemessenheitsgrenze (§ 5 Abs 5 Satz 4 UIG): Bei angemessener Obergrenze
    von 10,00 Euro (`some 1000` Cent) und Verordnungstarif 12,00 Euro sind 1000 Cent zulässig, 1001 Cent
    unzulässig. -/
theorem bereitstellung_angemessenheit_grenze :
    pruefeBereitstellungsKosten
      { betragCent := 1000, angemesseneObergrenzeCent := some 1000, verordnungTarifCent := some 1200 }
      = .zulaessigCent 1000 ∧
    pruefeBereitstellungsKosten
      { betragCent := 1001, angemesseneObergrenzeCent := some 1000, verordnungTarifCent := some 1200 }
      = .unzulaessigUeberObergrenze := by
  decide

/-- Beidseitige Grenzabsicherung des Verordnungstarifs (§ 5 Abs 5 Satz 3 UIG): Bei Tarif 8,00 Euro (800 Cent)
    und angemessener Obergrenze 20,00 Euro (`some 2000` Cent) sind 800 Cent zulässig, 801 Cent unzulässig. -/
theorem bereitstellung_verordnung_tarif_grenze :
    pruefeBereitstellungsKosten
      { betragCent := 800, angemesseneObergrenzeCent := some 2000, verordnungTarifCent := some 800 }
      = .zulaessigCent 800 ∧
    pruefeBereitstellungsKosten
      { betragCent := 801, angemesseneObergrenzeCent := some 2000, verordnungTarifCent := some 800 }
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

/-- Nicht-Leerheit der Vertiefungsfunktionen in `Zugang.lean`: alle Ausgänge von `pruefeBereitstellungsKosten`
    (einschließlich `KostenBeurteilung.offenAngemessenheit`), `entscheideMitAussonderung` (einschließlich
    `offenAussonderung` bei `BegehrenForm.muendlich Wertung.offen`) und `abgabenfreiheitUig16` werden
    erreicht. -/
example :
    let g : Gegenstand := { kategorie := some .z1Umweltbestandteile, blossAbstrakteRechtsfrage := .nein }
    let s : Stelle := .behoerdeOderAufsichtsorgan false
    let freiSchranken : SchrankenLage := { abs1 := Abs1.keine, abs2 := Abs2.keine }
    pruefeBereitstellungsKosten { betragCent := 0 } = .kostenlos ∧
    pruefeBereitstellungsKosten { betragCent := 500 } = .offenAngemessenheit ∧
    pruefeBereitstellungsKosten { betragCent := 500, angemesseneObergrenzeCent := some 1000 }
      = .offenOhneVerordnung ∧
    pruefeBereitstellungsKosten
      { betragCent := 500, angemesseneObergrenzeCent := some 1000, privateStelleZ4 := true }
      = .offenOhneVerordnungPrivat ∧
    entscheideMitAussonderung s { gegenstand := g, unklarOhnePraezisierung := .nein,
                                  schranken := freiSchranken } {} = .vollMitteilung ∧
    entscheideMitAussonderung s { gegenstand := g } {} = .offenAussonderung ∧
    entscheideMitAussonderung s { gegenstand := g, form := .muendlich .offen } {} = .offenAussonderung ∧
    entscheideMitAussonderung s { gegenstand := { g with bundeskompetenz := false } } {}
      = .nichtInformationspflichtig ∧
    entscheideMitAussonderung s { gegenstand := { g with materielleForm := false } } {}
      = .keineUmweltinformation ∧
    entscheideMitAussonderung s { gegenstand := g, form := .formmangel } {} = .formmangel ∧
    entscheideMitAussonderung s { gegenstand := g, unklarOhnePraezisierung := .ja } {}
      = .praezisierungAuftragen ∧
    entscheideMitAussonderung s { gegenstand := g, unklarOhnePraezisierung := .nein,
                                  verfuegbarkeit := .nichtVorhanden,
                                  andereStelleBekannt := true } {} = .weiterleitenOderHinweisen ∧
    entscheideMitAussonderung s { gegenstand := g, unklarOhnePraezisierung := .nein,
                                  verfuegbarkeit := .nichtVorhanden } {}
      = .nichtVorhandenKeineAndereBekannt ∧
    entscheideMitAussonderung s { gegenstand := g, unklarOhnePraezisierung := .nein,
                                  schranken := { abs1 := { interneMitteilung := .ja },
                                                 oeffentlichesInteresseUeberwiegt := .nein } }
      { nurTeilBetroffen := .nein } = .ablehnungAbs1 := by
  decide

end AustrianLawLean.UIG.Zugang
