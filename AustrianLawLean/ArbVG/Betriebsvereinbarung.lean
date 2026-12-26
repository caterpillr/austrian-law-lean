import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Betriebsvereinbarung: Abschluss, Wirkung, Kündigung, zustimmungspflichtige Maßnahmen (§§ 29 bis 32, 96, 96a, 97 ArbVG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 29 (`NOR12096997`),
§ 30 (`NOR12096998`), § 31 (`NOR40062841`), § 32 (`NOR12097000`), § 96 (`NOR40123095`), § 96a (`NOR12097069`), § 97 (`NOR40264545`), § 169 (`NOR12112274`).

Zitate:
* **§ 29 ArbVG:** „Betriebsvereinbarungen sind schriftliche Vereinbarungen, die vom Betriebsinhaber einerseits und dem Betriebsrat
  (Betriebsausschuß, Zentralbetriebsrat, Konzernvertretung) andererseits in Angelegenheiten abgeschlossen werden, deren Regelung durch
  Gesetz oder Kollektivvertrag der Betriebsvereinbarung vorbehalten ist.“
* **§ 30 Abs 1 und 2 ArbVG:** „Betriebsvereinbarungen sind vom Betriebsinhaber oder vom Betriebsrat im Betrieb aufzulegen oder an sichtbarer
  für alle Arbeitnehmer zugänglicher Stelle anzuschlagen.“ und „Enthält die Betriebsvereinbarung keine Bestimmung über ihren
  Wirksamkeitsbeginn, so tritt ihre Wirkung mit dem auf den Tag der Unterzeichnung folgenden Tag ein.“
* **§ 31 Abs 1 und 3 ArbVG:** „Die Bestimmungen der Betriebsvereinbarung sind, soweit sie nicht die Rechtsbeziehungen zwischen den
  Vertragsparteien regeln, innerhalb ihres Geltungsbereiches unmittelbar rechtsverbindlich.“ und „Die Bestimmungen in Betriebsvereinbarungen
  können durch Einzelvereinbarung weder aufgehoben noch beschränkt werden. Einzelvereinbarungen sind nur gültig, soweit sie für den
  Arbeitnehmer günstiger sind oder Angelegenheiten betreffen, die durch Betriebsvereinbarungen nicht geregelt sind.“
* **§ 32 Abs 1 und 2 ArbVG:** „Betriebsvereinbarungen können, soweit sie keine Vorschriften über ihre Geltungsdauer enthalten und Abs. 2
  nicht anderes bestimmt, von jedem der Vertragspartner unter Einhaltung einer Frist von drei Monaten zum Letzten eines Kalendermonats
  schriftlich gekündigt werden.“ und „In Angelegenheiten, in denen das Gesetz bei Nichtzustandekommen einer Einigung über den Abschluß, die
  Abänderung und Aufhebung einer Betriebsvereinbarung die Anrufung der Schlichtungsstelle zuläßt, können Betriebsvereinbarungen nicht
  gekündigt werden.“
* **§ 32 Abs 3 ArbVG** (Auszug): „Die Rechtswirkungen der Betriebsvereinbarung enden mit ihrem Erlöschen. Ist eine Betriebsvereinbarung
  durch Kündigung erloschen, so bleiben ihre Rechtswirkungen für Arbeitsverhältnisse, die unmittelbar vor ihrem Erlöschen durch sie erfaßt
  waren, so lange aufrecht, als für diese Arbeitsverhältnisse nicht eine neue Betriebsvereinbarung wirksam oder mit den betroffenen
  Arbeitnehmern nicht eine neue Einzelvereinbarung abgeschlossen wird.“
* **§ 96 Abs 1 ArbVG** (gekürzt): „Folgende Maßnahmen des Betriebsinhabers bedürfen zu ihrer Rechtswirksamkeit der Zustimmung des
  Betriebsrates: 1. Die Einführung einer betrieblichen Disziplinarordnung; 2. die Einführung von Personalfragebögen, sofern in diesen nicht
  bloß die allgemeinen Angaben zur Person und Angaben über die fachlichen Voraussetzungen für die beabsichtigte Verwendung des
  Arbeitnehmers enthalten sind; 3. die Einführung von Kontrollmaßnahmen und technischen Systemen zur Kontrolle der Arbeitnehmer, sofern
  diese Maßnahmen (Systeme) die Menschenwürde berühren; 4. insoweit eine Regelung durch Kollektivvertrag oder Satzung nicht besteht, die
  Einführung und die Regelung von Akkord-, Stück- und Gedinglöhnen sowie akkordähnlichen Prämien und Entgelten […], die auf statistischen
  Verfahren, Datenerfassungsverfahren, Kleinstzeitverfahren oder ähnlichen Entgeltfindungsmethoden beruhen […]“
* **§ 96 Abs 2 ArbVG:** „Betriebsvereinbarungen in den Angelegenheiten des Abs. 1 können, soweit sie keine Vorschriften über ihre
  Geltungsdauer enthalten, von jedem der Vertragspartner jederzeit ohne Einhaltung einer Frist schriftlich gekündigt werden. § 32 Abs. 3
  zweiter Satz ist nicht anzuwenden.“
* **§ 96a Abs 1 bis 3 ArbVG** (gekürzt): „Folgende Maßnahmen des Betriebsinhabers bedürfen zu ihrer Rechtswirksamkeit der Zustimmung des
  Betriebsrates: 1. Die Einführung von Systemen zur automationsunterstützten Ermittlung, Verarbeitung und Übermittlung von
  personenbezogenen Daten des Arbeitnehmers, die über die Ermittlung von allgemeinen Angaben zur Person und fachlichen Voraussetzungen
  hinausgehen. Eine Zustimmung ist nicht erforderlich, soweit die tatsächliche oder vorgesehene Verwendung dieser Daten über die Erfüllung
  von Verpflichtungen nicht hinausgeht, die sich aus Gesetz, Normen der kollektiven Rechtsgestaltung oder Arbeitsvertrag ergeben; 2. die
  Einführung von Systemen zur Beurteilung von Arbeitnehmern des Betriebes, sofern mit diesen Daten erhoben werden, die nicht durch die
  betriebliche Verwendung gerechtfertigt sind.“ – „Die Zustimmung des Betriebsrates gemäß Abs. 1 kann durch Entscheidung der
  Schlichtungsstelle ersetzt werden. Im übrigen gelten §§ 32 Abs. 2 und 97 Abs. 2 sinngemäß.“ – „Durch die Abs. 1 und 2 werden die sich aus
  § 96 ergebenden Zustimmungsrechte des Betriebsrates nicht berührt.“
* **§ 169 ArbVG:** „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen
  Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51.“ (Wortlaut der AVG-Bestimmungen: siehe `AVG.Fristen`.)
* **§ 97 Abs 3 ArbVG:** „In Betrieben, in denen dauernd nicht mehr als 50 Arbeitnehmer beschäftigt werden, ist die Bestimmung des Abs. 1
  Z 7, in Betrieben, in denen dauernd weniger als 20 Arbeitnehmer beschäftigt werden, auch die Bestimmung des Abs. 1 Z 4 nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): OGH-Rechtssätze zu §§ 29 bis 32, 96 und 96a ArbVG (Justiz).

* **OGH RS0050981** (ECLI:AT:OGH0002:1988:RS0050981, zuletzt 2023-10-18): »Zulässiger Inhalt einer Betriebsvereinbarung kann nur sein, was
  durch Gesetz oder KollV der Regelung durch Betriebsvereinbarung überantwortet wurde.« **RS0050956** (ECLI:AT:OGH0002:1987:RS0050956, zuletzt 2006-07-13): Mündliche Vereinbarungen zwischen Belegschaft und Betriebsinhaber »sind … keine Betriebsvereinbarungen«; auch Vereinbarungen über unzulässige Regelungsgegenstände seien »als Betriebsvereinbarung nichtig«. **RS0101814** (ECLI:AT:OGH0002:1996:RS0101814, zuletzt 2025-01-17; im RIS zu § 50 ArbVG und § 54 Abs 1 ASGG): Der Betriebsrat sei keine juristische Person; »mangels gesetzlich verliehener Regelungsbefugnis« könnten von ihm abgeschlossene »betriebliche Vereinbarungen« »weder eine normative noch eine schuldrechtliche Wirkung« entfalten. Das Modell liest das als Stütze für das Merkmal `vorbehalten` (**Lesart**; der Rechtssatz nennt weder
  § 29 noch § 30); die schuldrechtliche Wirkung ist nicht modelliert. **RS0017221** (ECLI:AT:OGH0002:1993:RS0017221): Das Gebot der Schriftlichkeit bedeute im allgemeinen »Unterschriftlichkeit«.
  Im Modell: `bvWirkung`.
* **OGH RS0114617** (ECLI:AT:OGH0002:2000:RS0114617, zuletzt 2016-11-29): »Die Kundmachung der Betriebsvereinbarung ist Voraussetzung für deren normative Wirkung für die Arbeitnehmer.« Die Anforderungen an Form und Nachweis dürften »nicht überspannt werden« (siehe Spannungen).
* **OGH RS0051094** (ECLI:AT:OGH0002:1988:RS0051094): »Betriebsvereinbarungen können bestehende Einzelvereinbarungen nur insoweit verdrängen,
  als sie für den Arbeitnehmer günstiger sind.« (so im Rechtssatz; der Wortlaut des § 31 Abs 3 spricht umgekehrt von der Einzelvereinbarung, die
  nur gültig ist, soweit sie günstiger ist). Im Modell: `einzelvereinbarungGilt`.
* **OGH RS0130915** (ECLI:AT:OGH0002:2016:RS0130915): »Die Bestimmung des § 32 ArbVG räumt den Vertragsparteien fakultativer Betriebsvereinbarungen jede Möglichkeit ein, eine solche Vereinbarung für eine bestimmte Zeit zu befristen oder jederzeit einvernehmlich zu beenden. Auch eine (schriftliche) Kündigung ist jederzeit (mangels besonderer Regelung durch die Vertragsparteien mit einer dreimonatigen Frist) möglich«. Nachwirkung nach § 32 Abs 3 zweiter Satz nur für die Fälle, »in denen die Vertragsparteien … sich über ihre Geltungsdauer
  (und damit auch über eine spätere Nachwirkung nach einer Kündigung) nicht ausdrücklich geeinigt haben und sie durch eine einseitige Erklärung
  einer der beiden Parteien endet«. **RS0114616** (ECLI:AT:OGH0002:2000:RS0114616, zuletzt 2008-05-07): Bei Wegfall des gesetzlichen oder
  kollektivvertraglichen Vorbehalts erlösche die Betriebsvereinbarung „ohne Nachwirkung“. Im Modell: `bvNachwirkung`.
* **§ 96:** **RS0119612** (ECLI:AT:OGH0002:2004:RS0119612): Unter Z 2 fielen nur Maßnahmen, die dem Arbeitgeber »Informationen über persönliche
  Umstände oder Meinungen eines einzelnen Arbeitnehmers« verschaffen können, an deren Geheimhaltung der Arbeitnehmer ein Interesse haben
  könnte. **RS0134091** (ECLI:AT:OGH0002:2022:RS0134091): Z 3 verlange, dass »mit Einführung des Systems die Menschenwürde der Arbeitnehmer
  berührt wird«. **RS0121602** (ECLI:AT:OGH0002:2006:RS0121602, zuletzt 2020-01-22): Die Zugangskontrolle des Personals eines Krankenhauses mittels personenbezogener biometrischer Daten (Fingerscanning) »berührt die
  Menschenwürde und bedarf daher gemäß § 96 Abs 1 Z 3 ArbVG der Zustimmung des Betriebsrates oder Betriebsausschusses«; der Rechtssatz betrifft diese Fallgruppe, nicht jede Zugangskontrolle. Das sind die Wertungen in `Massnahme96`.

Zur Kündigungsfrist am Wochenende (abgefragt 26. 12. 2026): Rechtsprechung zu §§ 17 oder 32 ArbVG nicht gefunden. Zum Angestelltengesetz (**Analogie**): **OGH 4 Ob 18/75**, RS0028167
(ECLI:AT:OGH0002:1975:RS0028167): »Nicht nur gegenteilige Vereinbarung, sondern auch das Gesetz - so die klare Absicht des Gesetzgebers der §§ 20, 40 AngG - kann etwas von der Bestimmung des § 903 Satz 3 ABGB Abweichendes bestimmen.« und RS0028862 (ECLI:AT:OGH0002:1975:RS0028862): »Da die (Mindest) Dauer der im § 20 AngG genannten Kündigungsfristen gemäß § 20 Abs 3 und § 40 AngG zugunsten des Angestellten zwingendes Recht ist, ist die Frage, bis zu welchem Zeitpunkt die Kündigung für einen bestimmten Termin wirksam erklärt werden kann, so geregelt, daß dem Angestellten die angeführten Mindestfristen auf jeden Fall und ungekürzt gewahrt bleiben.«

## Spannungen

### Kündigungsfrist vor einem Kündigungstermin: rückt ihr Ende vom Wochenende weg?
**Art:** Höchstgericht

**Wortlaut:** § 32 Abs 1 ArbVG: „unter Einhaltung einer Frist von drei Monaten zum Letzten eines Kalendermonats“ (`NOR12097000`); § 169 ArbVG verweist für die „festgesetzten Fristen“ auf §§ 32 und 33 AVG (`NOR12112274`), § 33 Abs 2 AVG schiebt ein Fristende auf einem freien Tag hinaus.

**Rechtsprechung:** OGH, RS0028862, zum Angestelltengesetz (nicht zum ArbVG): »Da die (Mindest) Dauer der im § 20 AngG genannten Kündigungsfristen gemäß § 20 Abs 3 und § 40 AngG zugunsten des Angestellten zwingendes Recht ist, ist die Frage, bis zu welchem Zeitpunkt die Kündigung für einen bestimmten Termin wirksam erklärt werden kann, so geregelt, daß dem Angestellten die angeführten Mindestfristen auf jeden Fall und ungekürzt gewahrt bleiben.«

**Modell:** beide Lesarten werden gerechnet (`ArbVG.Betriebsvereinbarung.terminMitVerschiebung`, `ArbVG.Betriebsvereinbarung.terminOhneVerschiebung`); führen sie zum selben Termin, ist er das Ergebnis, sonst ist es offen (`ArbVG.Betriebsvereinbarung.kuendigung_drei_monate_grenzen`). Ob die Rechtsprechung zum Angestelltengesetz auf das ArbVG übertragbar ist, sagt keine der beiden Quellen.

### Nachwirkung nach Kündigung: Wortlaut ohne Einschränkung, Rechtssatz nur bei nicht ausdrücklich geregelter Geltungsdauer
**Art:** Höchstgericht

**Wortlaut:** § 32 Abs 3 zweiter Satz ArbVG: „Ist eine Betriebsvereinbarung durch Kündigung erloschen, so bleiben ihre Rechtswirkungen … so lange
aufrecht, als … nicht eine neue Betriebsvereinbarung wirksam oder mit den betroffenen Arbeitnehmern nicht eine neue Einzelvereinbarung
abgeschlossen wird.“ (`NOR12097000`) Eine Ausnahme für ausdrücklich geregelte Geltungsdauer steht nicht im Wortlaut.

**Rechtsprechung:** OGH, RS0130915: Die Nachwirkung sieht der Rechtssatz „nur für die Fälle“ vor, in denen sich die Parteien über die Geltungsdauer
(und damit über eine spätere Nachwirkung) „nicht ausdrücklich geeinigt haben“ und die Vereinbarung durch einseitige Erklärung endet.

**Modell:** `bvNachwirkung` gibt bei Kündigung und ausdrücklich geregelter Geltungsdauer keine Nachwirkung (Lesart des Rechtssatzes,
Umkehrschluss: er sagt „nur für die Fälle“), bei nicht geregelter `bisNeueRegelung`, bei offener Frage `offen`. Der Unterschied steht in
`nachwirkung_geltungsdauer_geregelt`. Ob der Rechtssatz die Nachwirkung auch bei erzwingbaren Betriebsvereinbarungen beschränkt, ist offen: sie sind nicht
kündbar (`kuendigung_erzwingbar_nicht_moeglich`).

### Kundmachung als Voraussetzung normativer Wirkung, obwohl § 30 Abs 1 sie nur als Pflicht formuliert
**Art:** Höchstgericht

**Wortlaut:** § 30 Abs 1 ArbVG sagt „sind … aufzulegen oder an sichtbarer für alle Arbeitnehmer zugänglicher Stelle anzuschlagen“; § 30 Abs 2
lässt die Wirkung „mit dem auf den Tag der Unterzeichnung folgenden Tag“ eintreten (`NOR12096998`).

**Rechtsprechung:** OGH, RS0114617: „Die Kundmachung der Betriebsvereinbarung ist Voraussetzung für deren normative Wirkung für die Arbeitnehmer.“

**Modell:** `bvWirkung` gibt ohne Kundmachung keine normative Wirkung (`keineNormativeWirkung`), bei offener Kundmachung `offen`. Ob die Wirkung dann mit der
Kundmachung oder rückwirkend ab dem Folgetag eintritt, sagt der Rechtssatz nicht ausdrücklich; das Modell nimmt an, dass die Kundmachung zum
Wirkungsbeginn vorliegt (Parameter `kundgemacht`).

## Befunde

* **Abschluss (`bvWirkung_grenzen`):** Normative Wirkung haben nur schriftliche (unterschriebene) Vereinbarungen zwischen Betriebsinhaber und
  Betriebsrat, in einer Angelegenheit, die Gesetz oder Kollektivvertrag der Betriebsvereinbarung überlassen, und kundgemacht. Fehlt eines,
  bleibt es bei `keineNormativeWirkung`; ist eines offen und keines verneint, bleibt es `offen`.
* **Wirkungsbeginn (`bvWirkung_beginn`):** Ohne Bestimmung wirkt sie ab dem Tag nach der Unterzeichnung, auch über den Jahreswechsel.
* **Günstigkeit (`einzelvereinbarungGilt_tabelle`):** Nach § 31 Abs 3 Satz 2 ist eine Einzelvereinbarung „nur gültig, soweit“ sie günstiger ist oder eine Angelegenheit betrifft, die
  die Betriebsvereinbarung nicht regelt. Das Ergebnis `ja` heißt daher nur ‚durch § 31 Abs 3 nicht ausgeschlossen‘ (andere Unwirksamkeitsgründe bleiben offen), `nein` „insoweit ungültig“; ob sie günstiger ist,
  ist ein Parameter ohne Voreinstellung.
* **Kündigung der fakultativen Betriebsvereinbarung (`kuendigung_drei_monate_grenzen`):** Drei Monate zum Letzten eines Kalendermonats: Zugang am Donnerstag, 26. 11. 2026
  wirkt zum 28. 2. 2027. Bei Zugang am Freitag, 27. 11. oder Montag, 30. 11. fällt das rechnerische Fristende auf ein Wochenende; ob es dann hinausrückt, ist offen, und damit auch, ob die Kündigung zum 28. 2. oder zum 31. 3. 2027 wirkt. Im Zweifel einen Monat früher kündigen. Erzwingbare Betriebsvereinbarungen sind nicht kündbar
  (`kuendigung_erzwingbar_nicht_moeglich`), die des § 96 jederzeit ohne Frist (`kuendigung_nach96_jederzeit`), jeweils sofern sie nichts anderes regeln.
* **Nachwirkung (`nachwirkung_fakultativ_kuendigung`, `nachwirkung_nach96_keine`):** Nach einer Kündigung bleibt eine fakultative Betriebsvereinbarung ohne
  Regelung der Geltungsdauer nachwirkend; für § 96 ist § 32 Abs 3 zweiter Satz ausgeschlossen; bei Wegfall des Vorbehalts gibt es keine Nachwirkung.
* **Zustimmungspflichtige Maßnahmen (`zustimmungsbedarf_beispiele`):** Disziplinarordnung nur mit Zustimmung (nicht ersetzbar); Kontrollmaßnahme nur, wenn sie
  die Menschenwürde berührt; Datensysteme und Beurteilungssysteme (§ 96a) mit ersetzbarer Zustimmung. `offen` heißt „Bedarf ungeklärt“, nicht „keine
  Zustimmung nötig“ (`zustimmungsbedarf_offen_nie_nein`).
* **Schwellen des § 97 Abs 3 (`schwellen_97_abs3`):** Z 7 (Werkwohnungen) erst ab 51, Z 4 (Folgen einer Betriebsänderung) ab 20 dauernd beschäftigten Arbeitnehmern.

**Annahmen:** Zeitpunkte sind Kalendertage (`Grundlagen.Datum`). Fristen werden nach § 169 ArbVG mit §§ 32 und 33 AVG berechnet (`AVG.Fristen`); welche Tage frei sind, gibt der Aufrufer als
`Kalender` an. Die Frist von drei Monaten zum Letzten eines Kalendermonats endet rechnerisch mit Ablauf des benennungsgleichen Tages (Klemmregel nach § 32 Abs 2 AVG); der früheste Termin ist der Letzte des Monats, in den das Fristende fällt. **Zwei Lesarten** zum freien Tag: § 33 Abs 2 AVG (über § 169 ArbVG) schiebt das Fristende hinaus, oder die Mindestfrist wird nicht verschoben (vom Zweck her, Rechtsprechung zum Angestelltengesetz, siehe Spannungen). Ergeben sie verschiedene Termine, ist das Ergebnis offen. Ob eine Angelegenheit der Betriebsvereinbarung vorbehalten ist und welche Art von Betriebsvereinbarung vorliegt
(fakultativ, erzwingbar, nach § 96), ist ein Sachverhalt des Aufrufers. „Dauernd beschäftigt“ in § 97 Abs 3 ist die vom Aufrufer gezählte Zahl.

## Nicht modelliert

* Schlichtungsstellenverfahren und Zusammensetzung (§§ 144 ff.), Auflegen und Anschlag als Form im Einzelnen (RS0114617), Verhältnis zu DSGVO und DSG.
* Katalog des § 97 Abs 1, Betriebsübergang (§ 31 Abs 4 bis 7), Heimarbeiter (§ 31 Abs 2), Kündigung gleicher Art (§ 97 Abs 4) und § 96a Abs 3 stehen in
  `ArbVG.Betriebsvereinbarung97`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29 bis 32, 96, 96a, 97, 169 ArbVG | `kuendigung_drei_monate_grenzen`, `kuendigung_erzwingbar_nicht_moeglich`, `nachwirkung_fakultativ_kuendigung`, `zustimmungsbedarf_offen_nie_nein`, `schwellen_97_abs3`

namespace AustrianLawLean.ArbVG.Betriebsvereinbarung

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Abschluss einer Betriebsvereinbarung. -/
structure BvAbschluss where
  /-- Tag der Unterzeichnung. -/
  unterzeichnet : Datum
  /-- Vereinbarter Wirksamkeitsbeginn; `none`, wenn die Vereinbarung keine Bestimmung darüber enthält (§ 30 Abs 2). -/
  vereinbarterBeginn : Option Datum
  /-- Schriftlich, von beiden Seiten unterschrieben (§ 29, RS0017221). -/
  schriftlich : Bool
  /-- Vom Betriebsinhaber einerseits und dem Betriebsrat (Betriebsausschuss, Zentralbetriebsrat, Konzernvertretung) andererseits abgeschlossen. -/
  mitBetriebsrat : Bool
  /-- Die Regelung der Angelegenheit ist durch Gesetz oder Kollektivvertrag der Betriebsvereinbarung vorbehalten (§ 29, RS0050981). -/
  vorbehalten : Wertung
  /-- Im Betrieb aufgelegt oder angeschlagen (§ 30 Abs 1, RS0114617). -/
  kundgemacht : Wertung

/-- Wirkung der Vereinbarung. -/
inductive BvWirkung where
  /-- Normative Wirkung ab diesem Tag. -/
  | ab (beginn : Datum)
  /-- Keine normative Wirkung als Betriebsvereinbarung (Form, Parteien, Vorbehalt oder Kundmachung fehlt). -/
  | keineNormativeWirkung
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Wirksamkeitsbeginn: der vereinbarte, sonst der Tag nach der Unterzeichnung (§ 30 Abs 2 ArbVG).
@key p30/abs2 -/
def wirksamkeitsbeginn (a : BvAbschluss) : Datum := a.vereinbarterBeginn.getD a.unterzeichnet.folgetag

/-- **Wirkung der Betriebsvereinbarung (§§ 29, 30, 31 Abs 1 ArbVG):** unmittelbar rechtsverbindlich nur bei Schriftform, Abschluss mit dem Betriebsrat,
Vorbehalt durch Gesetz oder Kollektivvertrag und Kundmachung.
@key p29/t1
@key p30/abs1 -/
def bvWirkung (a : BvAbschluss) : BvWirkung :=
  match und (ofBool (a.schriftlich && a.mitBetriebsrat)) (und a.vorbehalten a.kundgemacht) with
  | ja => .ab (wirksamkeitsbeginn a)
  | nein => .keineNormativeWirkung
  | offen => .offen

/-- **§ 30 Abs 3:** Hat der Betriebsinhaber am Tag `tag` noch Ausfertigungen zu übermitteln? Nach dem Wirksamwerden je eine an die zuständige gesetzliche
Interessenvertretung der Arbeitgeber und der Arbeitnehmer. Auf die Rechtswirkung hat das keinen Einfluss.
@key p30/abs3 -/
def bvAusfertigungOffen (w : BvWirkung) (tag : Datum) (anArbeitgeberVertretung anArbeitnehmerVertretung : Bool) : Wertung :=
  match w with
  | .keineNormativeWirkung => nein
  | .ab d => ofBool (d.le tag && !(anArbeitgeberVertretung && anArbeitnehmerVertretung))
  | .offen => if anArbeitgeberVertretung && anArbeitnehmerVertretung then nein else offen

/-- **Günstigkeitsprinzip (§ 31 Abs 3 Satz 2 ArbVG):** Die Einzelvereinbarung ist „nur gültig, soweit“ sie für den Arbeitnehmer günstiger ist oder eine Angelegenheit betrifft, die die
Betriebsvereinbarung nicht regelt. Das Ergebnis `ja` heißt: nach § 31 Abs 3 nicht ausgeschlossen (die Bedingung des Wortlauts ist erfüllt; andere Unwirksamkeitsgründe bleiben offen); `nein`: insoweit
ungültig. Damit ist auch Satz 1 gerechnet: Aufheben oder beschränken kann die Einzelvereinbarung nicht, günstiger regeln schon. `guenstiger` ist der Günstigkeitsvergleich, `geregeltDurchBv` die Frage, ob die Betriebsvereinbarung die Angelegenheit regelt.
@key p31/abs3/satz1
@key p31/abs3/satz2
@nicht-modelliert p31/abs3/satz3: Verweis auf § 3 Abs 2 ArbVG; die Zusammenfassung zusammenhängender Bestimmungen rechnet `KollektivvertragBegriff1.gemeinsamZuVergleichen`, ihr Ergebnis geht als Wertung `guenstiger` ein. -/
def einzelvereinbarungGilt (guenstiger geregeltDurchBv : Wertung) : Wertung := oder guenstiger (nicht geregeltDurchBv)

/-- Art der Betriebsvereinbarung für Kündigung und Nachwirkung. -/
inductive BvSorte where
  /-- Fakultativ: das Gesetz lässt bei Nichteinigung keine Schlichtungsstelle zu (§ 32 Abs 1). -/
  | fakultativ
  /-- Erzwingbar: das Gesetz lässt bei Nichteinigung die Schlichtungsstelle zu (§ 32 Abs 2, etwa § 97 Abs 1 Z 1 bis 6a, § 96a). -/
  | erzwingbar
  /-- Betriebsvereinbarung in den Angelegenheiten des § 96 Abs 1 (§ 96 Abs 2). -/
  | zustimmungspflichtigNach96
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis einer Kündigung. -/
inductive BvKuendigung where
  /-- Eine Kündigung ist nicht möglich (§ 32 Abs 2) oder nicht schriftlich. -/
  | nichtMoeglich
  /-- Die Kündigung wirkt frühestens ab diesem Tag. -/
  | wirktAb (tag : Datum)
  /-- Die Betriebsvereinbarung regelt ihre Geltungsdauer; deren Regelung ist maßgeblich. -/
  | richtetSichNachRegelung
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der letzte Tag des Monats von `d`. -/
def bvMonatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Termin bei drei Monaten zum Letzten eines Kalendermonats (§ 32 Abs 1), wenn das Fristende nach §§ 32, 33 AVG (§ 169 ArbVG, Kalender `k`) von einem freien Tag hinausrückt:
der Letzte des Monats, in den es fällt. -/
def terminMitVerschiebung (k : AVG.Fristen.Kalender) (zugang : Datum) : Datum := bvMonatsletzter (Datum.ofTag (AVG.Fristen.fristEndeMonate k zugang 3))

/-- Termin in der Gegenlesart: Die Mindestfrist endet am benennungsgleichen Tag (§ 32 Abs 2 AVG), auch wenn er frei ist. -/
def terminOhneVerschiebung (zugang : Datum) : Datum := bvMonatsletzter (Datum.plusMonate zugang 3)

/-- Frühester Wirkungstermin einer Kündigung mit drei Monaten zum Letzten eines Kalendermonats (§ 32 Abs 1): beide Lesarten gerechnet; `some`, wenn sie denselben
Termin ergeben, sonst `none` (nicht entschieden). -/
def fruehesterKuendigungstermin (k : AVG.Fristen.Kalender) (zugang : Datum) : Option Datum :=
  if terminMitVerschiebung k zugang = terminOhneVerschiebung zugang then some (terminOhneVerschiebung zugang) else none

/-- **Kündigung der Betriebsvereinbarung (§§ 32 Abs 1 und 2, 96 Abs 2 ArbVG):** erzwingbare nicht; die des § 96 jederzeit ohne Frist; fakultative mit drei Monaten
zum Letzten eines Kalendermonats; jeweils nur schriftlich (`schriftlich`: die Kündigung ist schriftlich) und nur, soweit die Betriebsvereinbarung ihre Geltungsdauer nicht selbst regelt
(`geltungsdauerGeregelt`: `ja` → `richtetSichNachRegelung`, `nein` → die Kündigung wirkt, `offen` → `offen`).
@key p32/abs1
@key p32/abs2
@key p96/abs2/satz1 -/
def bvKuendigung (k : AVG.Fristen.Kalender) (sorte : BvSorte) (geltungsdauerGeregelt : Wertung) (schriftlich : Bool) (zugang : Datum) : BvKuendigung :=
  match sorte with
  | .erzwingbar => .nichtMoeglich
  | .offen => .offen
  | .zustimmungspflichtigNach96 =>
      if !schriftlich then .nichtMoeglich
      else match geltungsdauerGeregelt with
        | ja => .richtetSichNachRegelung
        | nein => .wirktAb zugang
        | offen => .offen
  | .fakultativ =>
      if !schriftlich then .nichtMoeglich
      else match geltungsdauerGeregelt with
        | ja => .richtetSichNachRegelung
        | nein => (fruehesterKuendigungstermin k zugang).elim .offen .wirktAb
        | offen => .offen

/-- Art des Erlöschens. -/
inductive BvErloschen where
  /-- Durch einseitige Kündigung. -/
  | kuendigung
  /-- Einvernehmlich oder durch Zeitablauf einer befristeten Geltungsdauer. -/
  | einvernehmlichOderAblauf
  /-- Der gesetzliche oder kollektivvertragliche Vorbehalt ist weggefallen (RS0114616). -/
  | wegfallDesVorbehalts
  deriving DecidableEq, Repr

/-- Nachwirkung nach dem Erlöschen. -/
inductive BvNachwirkung where
  /-- Keine Nachwirkung: die Rechtswirkungen enden mit dem Erlöschen. -/
  | keine
  /-- Nachwirkung bis eine neue Betriebsvereinbarung oder Einzelvereinbarung wirksam wird (§ 32 Abs 3 zweiter Satz). -/
  | bisNeueRegelung
  /-- Die Betriebsvereinbarung ist nicht kündbar; ein Erlöschen durch Kündigung gibt es nicht. -/
  | keinErloeschenDurchKuendigung
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Nachwirkung (§ 32 Abs 3, § 96 Abs 2 ArbVG mit OGH RS0130915 und RS0114616):** nach Kündigung `bisNeueRegelung`, wenn die Geltungsdauer nicht ausdrücklich
geregelt ist; bei ausdrücklicher Regelung, bei einvernehmlichem Ende, bei Wegfall des Vorbehalts und bei Betriebsvereinbarungen nach § 96 keine.
@key p32/abs3/satz1
@key p96/abs2/satz2 -/
def bvNachwirkung (sorte : BvSorte) (erloschen : BvErloschen) (geltungsdauerGeregelt : Wertung) : BvNachwirkung :=
  match erloschen with
  | .wegfallDesVorbehalts => .keine
  | .einvernehmlichOderAblauf => .keine
  | .kuendigung =>
      match sorte with
      | .erzwingbar => .keinErloeschenDurchKuendigung
      | .zustimmungspflichtigNach96 => .keine
      | .offen => .offen
      | .fakultativ =>
          match geltungsdauerGeregelt with
          | ja => .keine
          | nein => .bisNeueRegelung
          | offen => .offen

/-- Zustimmungsbedarf einer Maßnahme (§§ 96, 96a ArbVG). -/
inductive Zustimmungsbedarf where
  /-- Zustimmung des Betriebsrats zur Rechtswirksamkeit nötig; sie kann nicht durch die Schlichtungsstelle ersetzt werden (§ 96). -/
  | nichtErsetzbar
  /-- Zustimmung nötig; sie kann durch die Schlichtungsstelle ersetzt werden (§ 96a Abs 2). -/
  | ersetzbarDurchSchlichtungsstelle
  /-- Nach diesen Bestimmungen nicht zustimmungspflichtig (andere Rechtsgrundlagen bleiben unberührt). -/
  | nichtNachDiesenParagraphen
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Maßnahmen nach §§ 96 und 96a mit den unbestimmten Begriffen als Wertung (ohne Voreinstellung). -/
inductive Massnahme96 where
  /-- Einführung einer betrieblichen Disziplinarordnung (§ 96 Abs 1 Z 1). -/
  | disziplinarordnung
  /-- Personalfragebogen; `ueberAllgemeineAngaben`: enthält mehr als allgemeine Angaben zur Person und fachliche Voraussetzungen (Z 2, RS0119612). -/
  | personalfragebogen (ueberAllgemeineAngaben : Wertung)
  /-- Kontrollmaßnahme oder technisches System; `beruehrtMenschenwuerde` (Z 3, RS0134091, RS0121602). -/
  | kontrollsystem (beruehrtMenschenwuerde : Wertung)
  /-- Akkord- und ähnliche Entgelte (Z 4); `kvOderSatzungRegelt`: eine Regelung durch Kollektivvertrag oder Satzung besteht; `entgeltfindungsmethode`:
  das Entgelt beruht auf einer Entgeltfindungsmethode im Sinn der Z 4; `heimarbeitsentgelt`: es handelt sich um Heimarbeitsentgelte (von Z 4 ausgenommen). -/
  | akkordentgelt (kvOderSatzungRegelt entgeltfindungsmethode heimarbeitsentgelt : Wertung)
  /-- Datensystem (§ 96a Abs 1 Z 1); `ueberAllgemeineAngaben`: geht über allgemeine Angaben hinaus; `nurErfuellungVonVerpflichtungen`: die Verwendung geht
  über Verpflichtungen aus Gesetz, kollektiver Rechtsgestaltung oder Arbeitsvertrag nicht hinaus. -/
  | datensystem (ueberAllgemeineAngaben nurErfuellungVonVerpflichtungen : Wertung)
  /-- Beurteilungssystem (§ 96a Abs 1 Z 2); `datenNichtGerechtfertigt`: es werden Daten erhoben, die nicht durch die betriebliche Verwendung gerechtfertigt sind. -/
  | beurteilungssystem (datenNichtGerechtfertigt : Wertung)

/-- Übersetzt eine Wertung in einen Bedarf: `ja` → `wennJa`, `nein` → `nichtNachDiesenParagraphen`, `offen` → `offen`. -/
def bedarfAusWertung (w : Wertung) (wennJa : Zustimmungsbedarf) : Zustimmungsbedarf :=
  match w with
  | ja => wennJa
  | nein => .nichtNachDiesenParagraphen
  | offen => .offen

/-- **Zustimmungsbedarf (§ 96 Abs 1 und § 96a Abs 1 ArbVG).** § 96 Abs 1 Z 4 nimmt die Heimarbeitsentgelte aus.
@key p96/abs1
@key p96a/abs1
@key p96a/abs2/satz1 -/
def zustimmungsbedarf : Massnahme96 → Zustimmungsbedarf
  | .disziplinarordnung => .nichtErsetzbar
  | .personalfragebogen w => bedarfAusWertung w .nichtErsetzbar
  | .kontrollsystem w => bedarfAusWertung w .nichtErsetzbar
  | .akkordentgelt kv m h => bedarfAusWertung (und (nicht kv) (und m (nicht h))) .nichtErsetzbar
  | .datensystem u n => bedarfAusWertung (und u (nicht n)) .ersetzbarDurchSchlichtungsstelle
  | .beurteilungssystem d => bedarfAusWertung d .ersetzbarDurchSchlichtungsstelle

/-- § 97 Abs 3: Gilt Abs 1 Z 7 (Werkwohnungen) bei dieser Zahl dauernd beschäftigter Arbeitnehmer? Nicht in Betrieben mit nicht mehr als 50. -/
def z7Anwendbar (dauernd : Nat) : Bool := 50 < dauernd

/-- § 97 Abs 3: Gilt Abs 1 Z 4 (Folgen einer Betriebsänderung) bei dieser Zahl? Nicht in Betrieben mit weniger als 20. -/
def z4Anwendbar (dauernd : Nat) : Bool := 20 ≤ dauernd

/-- Beispiel: unterzeichnet am 10. März 2026, ohne Bestimmung über den Beginn. -/
def beispielBv : BvAbschluss :=
  { unterzeichnet := ⟨2026, 3, 10⟩, vereinbarterBeginn := none, schriftlich := true, mitBetriebsrat := true, vorbehalten := ja, kundgemacht := ja }

/-- **Satz (Abschluss, Grenzen, §§ 29, 30):** Das Beispiel wirkt ab dem 11. März 2026. Fehlt Schriftform, der Betriebsrat als Partner, der Vorbehalt oder die
Kundmachung, gibt es keine normative Wirkung; ist die Kundmachung offen, ist es auch die Wirkung; ein Nein entscheidet trotz offener anderer Voraussetzung. -/
theorem bvWirkung_grenzen :
    bvWirkung beispielBv = .ab ⟨2026, 3, 11⟩ ∧
    bvWirkung { beispielBv with schriftlich := false } = .keineNormativeWirkung ∧
    bvWirkung { beispielBv with mitBetriebsrat := false } = .keineNormativeWirkung ∧
    bvWirkung { beispielBv with vorbehalten := nein } = .keineNormativeWirkung ∧
    bvWirkung { beispielBv with kundgemacht := nein } = .keineNormativeWirkung ∧
    bvWirkung { beispielBv with kundgemacht := offen } = .offen ∧
    bvWirkung { beispielBv with kundgemacht := offen, vorbehalten := nein } = .keineNormativeWirkung := by
  decide

/-- **Satz (Wirkungsbeginn, § 30 Abs 2):** Unterzeichnung am 31. Dezember 2026: Wirkung ab 1. Jänner 2027; ein vereinbarter Beginn geht vor. -/
theorem bvWirkung_beginn :
    bvWirkung { beispielBv with unterzeichnet := ⟨2026, 12, 31⟩ } = .ab ⟨2027, 1, 1⟩ ∧
    bvWirkung { beispielBv with vereinbarterBeginn := some ⟨2026, 5, 1⟩ } = .ab ⟨2026, 5, 1⟩ := by
  decide

/-- **Satz (Günstigkeit, § 31 Abs 3):** Günstiger oder von der Betriebsvereinbarung nicht geregelt: nicht ausgeschlossen (`ja`). Ungünstiger und geregelt: insoweit ungültig (`nein`). Offen bleibt offen,
solange nichts entscheidet. -/
theorem einzelvereinbarungGilt_tabelle :
    einzelvereinbarungGilt ja ja = ja ∧ einzelvereinbarungGilt nein nein = ja ∧ einzelvereinbarungGilt nein ja = nein ∧
    einzelvereinbarungGilt offen ja = offen ∧ einzelvereinbarungGilt offen nein = ja ∧ einzelvereinbarungGilt nein offen = offen := by
  decide

/-- **Satz (Kündigung fakultativ, Grenzen beidseitig, § 32 Abs 1, §§ 32, 33 AVG):** Zugang am Donnerstag, 26. 11. 2026: Fristende Freitag, 26. 2. 2027, Wirkung zum 28. 2. 2027 in beiden Lesarten; am Freitag, 27. 11. (rechnerisch Samstag, 27. 2.) und am
Montag, 30. 11. (rechnerisch Sonntag, 28. 2.) gehen die Lesarten auseinander: offen; am 1. 12.: 31. 3. 2027; am 31. 12. 2026: 31. 3. 2027; am 31. 8. 2026: 30. 11. 2026. -/
theorem kuendigung_drei_monate_grenzen :
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 11, 26⟩ = .wirktAb ⟨2027, 2, 28⟩ ∧
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 11, 27⟩ = .offen ∧
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 11, 30⟩ = .offen ∧
    terminMitVerschiebung kalender2026 ⟨2026, 11, 30⟩ = ⟨2027, 3, 31⟩ ∧ terminOhneVerschiebung ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 12, 1⟩ = .wirktAb ⟨2027, 3, 31⟩ ∧
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 12, 31⟩ = .wirktAb ⟨2027, 3, 31⟩ ∧
    bvKuendigung kalender2026 .fakultativ nein true ⟨2026, 8, 31⟩ = .wirktAb ⟨2026, 11, 30⟩ := by
  decide +kernel

/-- **Satz (Schriftform, § 32 Abs 1):** Eine nicht schriftliche Kündigung ist nicht möglich. -/
theorem kuendigung_schriftform :
    bvKuendigung kalender2026 .fakultativ nein false ⟨2026, 11, 30⟩ = .nichtMoeglich ∧
    bvKuendigung kalender2026 .zustimmungspflichtigNach96 nein false ⟨2026, 11, 30⟩ = .nichtMoeglich ∧
    bvKuendigung kalender2026 .fakultativ ja true ⟨2026, 11, 30⟩ = .richtetSichNachRegelung := by decide +kernel

/-- **Satz (Geltungsdauer offen, § 32 Abs 1):** Ist offen, ob die Betriebsvereinbarung ihre Geltungsdauer regelt, ist auch das Ergebnis der Kündigung `offen`. -/
theorem kuendigung_geltungsdauer_offen :
    bvKuendigung kalender2026 .fakultativ offen true ⟨2026, 11, 30⟩ = .offen ∧
    bvKuendigung kalender2026 .zustimmungspflichtigNach96 offen true ⟨2026, 11, 30⟩ = .offen := by decide +kernel

/-- **Ausgewiesen (Definition, kein Befund):** **Satz (erzwingbar, § 32 Abs 2):** Erzwingbare Betriebsvereinbarungen sind nicht kündbar; die Aussage steckt in `bvKuendigung`, die bei `.erzwingbar`
die übrigen Parameter nicht liest. -/
theorem kuendigung_erzwingbar_nicht_moeglich (k : AVG.Fristen.Kalender) (g : Wertung) (s : Bool) (d : Datum) : bvKuendigung k .erzwingbar g s d = .nichtMoeglich := rfl

/-- **Satz (§ 96 Abs 2):** Die Betriebsvereinbarung nach § 96 ist jederzeit ohne Frist kündbar (Wirkung mit dem Zugang), sofern sie nichts anderes regelt. -/
theorem kuendigung_nach96_jederzeit :
    bvKuendigung kalender2026 .zustimmungspflichtigNach96 nein true ⟨2026, 11, 30⟩ = .wirktAb ⟨2026, 11, 30⟩ ∧
    bvKuendigung kalender2026 .zustimmungspflichtigNach96 ja true ⟨2026, 11, 30⟩ = .richtetSichNachRegelung := by
  decide +kernel

/-- **Satz (Nachwirkung, § 32 Abs 3, RS0130915):** Fakultativ gekündigt ohne ausdrückliche Geltungsdauer: Nachwirkung; mit ausdrücklicher Regelung: keine
(Lesart des Rechtssatzes); offen: offen. -/
theorem nachwirkung_fakultativ_kuendigung :
    bvNachwirkung .fakultativ .kuendigung nein = .bisNeueRegelung ∧ bvNachwirkung .fakultativ .kuendigung offen = .offen := by
  decide

/-- **Satz (Lesart zur Spannung):** Ist die Geltungsdauer ausdrücklich geregelt, gibt das Modell trotz des Wortlauts des § 32 Abs 3 zweiter Satz keine Nachwirkung. -/
theorem nachwirkung_geltungsdauer_geregelt : bvNachwirkung .fakultativ .kuendigung ja = .keine := by decide

/-- **Satz (§ 96 Abs 2, RS0114616):** Bei Betriebsvereinbarungen nach § 96 gibt es nach Kündigung keine Nachwirkung; ebenso bei Wegfall des Vorbehalts oder
einvernehmlichem Ende. -/
theorem nachwirkung_nach96_keine :
    bvNachwirkung .zustimmungspflichtigNach96 .kuendigung nein = .keine ∧ bvNachwirkung .fakultativ .wegfallDesVorbehalts nein = .keine ∧
    bvNachwirkung .fakultativ .einvernehmlichOderAblauf nein = .keine := by
  decide

/-- **Satz (Zustimmungsbedarf, Beispiele, §§ 96, 96a):** Disziplinarordnung: nicht ersetzbar. Kontrollsystem, das die Menschenwürde berührt: nicht ersetzbar;
berührt sie nicht: nicht nach diesen Bestimmungen. Datensystem über allgemeine Angaben hinaus: ersetzbar; reicht es nicht über Verpflichtungen hinaus: nicht
zustimmungspflichtig. Akkordentgelt mit Regelung im Kollektivvertrag: nicht nach § 96. -/
theorem zustimmungsbedarf_beispiele :
    zustimmungsbedarf .disziplinarordnung = .nichtErsetzbar ∧
    zustimmungsbedarf (.kontrollsystem ja) = .nichtErsetzbar ∧ zustimmungsbedarf (.kontrollsystem nein) = .nichtNachDiesenParagraphen ∧
    zustimmungsbedarf (.datensystem ja nein) = .ersetzbarDurchSchlichtungsstelle ∧
    zustimmungsbedarf (.datensystem ja ja) = .nichtNachDiesenParagraphen ∧
    zustimmungsbedarf (.beurteilungssystem ja) = .ersetzbarDurchSchlichtungsstelle ∧
    zustimmungsbedarf (.akkordentgelt ja ja nein) = .nichtNachDiesenParagraphen ∧
    zustimmungsbedarf (.akkordentgelt nein ja nein) = .nichtErsetzbar ∧
    zustimmungsbedarf (.akkordentgelt nein ja ja) = .nichtNachDiesenParagraphen ∧
    zustimmungsbedarf (.personalfragebogen ja) = .nichtErsetzbar ∧
    zustimmungsbedarf (.personalfragebogen nein) = .nichtNachDiesenParagraphen := by
  decide

/-- **Satz (offen heißt nicht „keine Zustimmung nötig“):** Ist eine Wertung offen und nichts entscheidet, ist der Bedarf `offen`, nie `nichtNachDiesenParagraphen`. -/
theorem zustimmungsbedarf_offen_nie_nein :
    zustimmungsbedarf (.kontrollsystem offen) = .offen ∧ zustimmungsbedarf (.personalfragebogen offen) = .offen ∧
    zustimmungsbedarf (.beurteilungssystem offen) = .offen ∧ zustimmungsbedarf (.datensystem offen nein) = .offen ∧
    zustimmungsbedarf (.akkordentgelt offen ja nein) = .offen := by
  decide

/-- **Satz (Schwellen, Grenzen beidseitig, § 97 Abs 3):** Z 7: 50 nicht, 51 ja. Z 4: 19 nicht, 20 ja. -/
theorem schwellen_97_abs3 :
    z7Anwendbar 50 = false ∧ z7Anwendbar 51 = true ∧ z4Anwendbar 19 = false ∧ z4Anwendbar 20 = true := by
  decide

theorem arbvg_bv_ausfertigung :
    bvAusfertigungOffen (.ab ⟨2026, 3, 11⟩) ⟨2026, 3, 11⟩ false true = ja ∧ bvAusfertigungOffen (.ab ⟨2026, 3, 11⟩) ⟨2026, 3, 11⟩ true false = ja ∧
    bvAusfertigungOffen (.ab ⟨2026, 3, 11⟩) ⟨2026, 3, 11⟩ true true = nein ∧ bvAusfertigungOffen (.ab ⟨2026, 3, 11⟩) ⟨2026, 3, 10⟩ false false = nein ∧
    bvAusfertigungOffen .keineNormativeWirkung ⟨2026, 3, 11⟩ false false = nein ∧ bvAusfertigungOffen .offen ⟨2026, 3, 11⟩ false false = offen ∧
    bvAusfertigungOffen .offen ⟨2026, 3, 11⟩ true true = nein ∧ bvAusfertigungOffen .offen ⟨2026, 3, 11⟩ true false = offen ∧
    bvAusfertigungOffen .offen ⟨2026, 3, 11⟩ false true = offen := by decide

end AustrianLawLean.ArbVG.Betriebsvereinbarung
