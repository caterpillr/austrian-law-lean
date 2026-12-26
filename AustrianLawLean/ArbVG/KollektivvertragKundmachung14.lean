import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ArbVG.Betriebsvereinbarung

/-!
# Kollektivvertrag: Hinterlegung, Auflage, Kündigung und Erlöschen (§§ 14 bis 17 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 14 (`NOR12096982`), § 15 (`NOR12096983`), § 16 (`NOR12096984`), § 17 (`NOR12096985`).

Fristen nach § 169 ArbVG (`NOR12112274`) mit §§ 32, 33 AVG.

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 14 ArbVG:**
  * § 14 Abs 1: „Jeder Kollektivvertrag ist nach seinem Abschluß unverzüglich von den daran beteiligten kollektivvertragsfähigen Körperschaften der Arbeitnehmer in zwei, bei Kollektivverträgen für Arbeitnehmer in der Land- und Forstwirtschaft, soweit auf sie dieses Bundesgesetz Anwendung findet, in drei gleichlautenden Ausfertigungen, die von den vertragschließenden Parteien ordnungsgemäß gezeichnet sein müssen, beim Bundesministerium für soziale Verwaltung mit gleichzeitiger Angabe der Anschriften der vertragschließenden Parteien zu hinterlegen.“
  * § 14 Abs 2: „Auch die im § 4 bezeichneten kollektivvertragsfähigen Körperschaften der Arbeitgeber sowie die juristischen Personen öffentlichen Rechts (§ 7) sind berechtigt, die von ihnen abgeschlossenen Kollektivverträge beim Bundesministerium für soziale Verwaltung zu hinterlegen.“
  * § 14 Abs 3 Satz 1: „Das Bundesministerium für soziale Verwaltung hat innerhalb einer Woche nach der Hinterlegung die Kundmachung des Abschlusses des Kollektivvertrages durch Einschaltung im … Amtsblatt zur Wiener Zeitung … zu veranlassen.“
  * § 14 Abs 3 Satz 2: „Die Kosten der Kundmachung sind von den vertragschließenden Parteien zu gleichen Teilen zu tragen.“
  * § 14 Abs 4 Satz 1: „Nach erfolgter Kundmachung im … Amtsblatt zur Wiener Zeitung … (Abs. 3) hat das Bundesministerium für soziale Verwaltung dem Hinterleger eine Ausfertigung des Kollektivvertrages mit der Bestätigung der durchgeführten Hinterlegung und Bekanntgabe der Zahl, unter der der Kollektivvertrag im Register für Kollektivverträge eingetragen und im Kataster eingereiht wurde sowie des Tages der Kundmachung im … Amtsblatt zur Wiener Zeitung … zurückzustellen.“
  * § 14 Abs 4 Satz 2: „Bei Kollektivverträgen für Arbeitnehmer in der Land- und Forstwirtschaft, auf die dieses Bundesgesetz Anwendung findet, ist eine Ausfertigung mit Bekanntgabe des Datums der Kundmachung im … Amtsblatt zur Wiener Zeitung … dem Bundesministerium für Land- und Forstwirtschaft vorzulegen.“
  * § 14 Abs 4 Satz 3: „Eine Ausfertigung ist dem Kataster der Kollektivverträge einzuverleiben.“
  * § 14 Abs 4 Satz 4: „Das Bundesministerium für soziale Verwaltung hat jedem für Arbeits- und Sozialrechtssachen zuständigen Gerichtshof eine Ausfertigung des Kollektivvertrages, mit Angabe des Datums seiner Kundmachung im … Amtsblatt zur Wiener Zeitung … und der Zahl, unter der der Kollektivvertrag im Register eingetragen und im Kataster des Bundesministeriums für soziale Verwaltung eingereiht wurde, unverzüglich zu übermitteln.“
  * § 14 Abs 5 Satz 1: „Der Hinterleger eines Kollektivvertrages hat innerhalb von zwei Wochen nach Einlangen der Bestätigung des Bundesministeriums für soziale Verwaltung über die Hinterlegung des Kollektivvertrages je eine Ausfertigung desselben dem Österreichischen Statistischen Zentralamt in Wien, den nach dem Geltungsbereich des Kollektivvertrages in Betracht kommenden gesetzlichen Interessenvertretungen der Arbeitgeber und der Arbeitnehmer, sofern diese nicht selbst vertragschließende Parteien sind, zu übermitteln.“
  * § 14 Abs 5 Satz 2: „Diese Ausfertigungen sind mit der Zahl, unter der der Kollektivvertrag vom Bundesministerium für soziale Verwaltung im Register für Kollektivverträge eingetragen und im Kataster eingereiht wurde und mit dem Datum der Kundmachung im … Amtsblatt zur Wiener Zeitung … zu versehen.“
  * § 14 Abs 5 Satz 3: „Auf diesen Exemplaren kann die Zeichnung der vertragschließenden Parteien auf mechanischem Wege wiedergegeben werden.“
* **§ 15 ArbVG:**
  * § 15: „Jeder kollektivvertragsangehörige Arbeitgeber hat den Kollektivvertrag binnen drei Tagen nach dem Tage der Kundmachung (§ 14 Abs. 3) im Betrieb in einem für alle Arbeitnehmer zugänglichen Raume aufzulegen und darauf in einer Betriebskundmachung hinzuweisen.“
* **§ 16 ArbVG:**
  * § 16: „Die Bestimmungen der §§ 14 und 15 sind auf die Verlängerung und Abänderung von Kollektivverträgen sinngemäß anzuwenden.“
* **§ 17 ArbVG:**
  * § 17 Abs 1 Satz 1: „Enthält der Kollektivvertrag keine Vorschrift über seine Geltungsdauer, so kann er nach Ablauf eines Jahres von jeder vertragschließenden Partei unter Einhaltung einer Frist von mindestens drei Monaten zum Letzten eines Kalendermonats gekündigt werden.“
  * § 17 Abs 1 Satz 2: „Die Kündigung bedarf zu ihrer Rechtswirksamkeit der schriftlichen Form und hat durch eingeschriebenen Brief zu erfolgen.“
  * § 17 Abs 2 Satz 1: „Eine Kündigung gemäß Abs. 1 ist von der Partei, die die Kündigung vorgenommen hat, dem Bundesministerium für soziale Verwaltung innerhalb von drei Tagen nach Ablauf der Kündigungsfrist anzuzeigen.“
  * § 17 Abs 2 Satz 2: „Auch die andere Kollektivvertragspartei ist berechtigt, diese Anzeige zu erstatten.“
  * § 17 Abs 2 Satz 3: „Führen andere nicht aus dem Text des Kollektivvertrages ersichtliche Gründe zu seinem Erlöschen, so sind der Zeitpunkt und der Grund des Erlöschens von den Kollektivvertragsparteien dem Bundesministerium für soziale Verwaltung unverzüglich anzuzeigen.“
  * § 17 Abs 3 Satz 1: „Wird einer freiwillige Berufsvereinigung gemäß § 5 Abs. 3 die Kollektivvertragsfähigkeit aberkannt, so erlöschen die von dieser Berufsvereinigung abgeschlossenen Kollektivverträge mit dem Tage, an dem die gemäß § 5 Abs. 3 ergangene Entscheidung des Bundeseinigungsamtes im … Amtsblatt zur Wiener Zeitung … kundgemacht wird.“
  * § 17 Abs 3 Satz 2: „Im Falle des § 6 erlischt ein von der gesetzlichen Interessenvertretung abgeschlossener Kollektivvertrag für die Mitglieder der freiwilligen Berufsvereinigung mit dem Tage, an dem ein von dieser Berufsvereinigung abgeschlossener Kollektivvertrag in Wirksamkeit tritt.“
  * § 17 Abs 3 Satz 3: „Dieser Umstand ist von der freiwilligen Berufsvereinigung dem Bundesministerium für soziale Verwaltung unverzüglich anzuzeigen.“
  * § 17 Abs 4 Satz 1: „Das Bundesministerium für soziale Verwaltung hat innerhalb einer Woche nach dem Einlagen der Anzeige nach Abs. 2 eine Kundmachung darüber im … Amtsblatt zur Wiener Zeitung … zu veranlassen.“
  * § 17 Abs 4 Satz 2: „Die Kosten der Kundmachung sind von den Kollektivvertragsparteien zu gleichen Teilen zu tragen.“
  * § 17 Abs 4 Satz 3: „Im Falle des Abs. 3 erster Satz ist diese Kundmachung innerhalb einer Woche nach dem Erlöschen des Kollektivvertrages, im Falle des Abs. 3 zweiter Satz innerhalb einer Woche nach der Anzeige, vom Bundesministerium für soziale Verwaltung zu veranlassen.“
  * § 17 Abs 5 Satz 1: „Das Bundesministerium für soziale Verwaltung hat auf der im Kataster hinterlegten Ausfertigung des Kollektivvertrages den Inhalt der Kundmachung nach Abs. 4 mit Angabe des Datums der Kundmachung im … Amtsblatt zur Wiener Zeitung … zu vermerken.“
  * § 17 Abs 5 Satz 2: „Wurde dem Bundesministerium für Land- und Forstwirtschaft gemäß § 14 Abs. 4 eine Ausfertigung des Kollektivvertrages übermittelt, so ist diesem der Inhalt der Kundmachung nach Abs. 4 mit Angabe des Datums der Kundmachung im … Amtsblatt zur Wiener Zeitung … mitzuteilen.“
  * § 17 Abs 5 Satz 3: „Die gleiche Mitteilung ist an jeden für Arbeits- und Sozialrechtssachen zuständigen Gerichtshof zu richten.“
  * § 17 Abs 6: „In den in Abs. 2 angeführten Fällen hat der Hinterleger den Inhalt und das Datum der Kundmachung im … Amtsblatt zur Wiener Zeitung … den in § 14 Abs. 5 bezeichneten Stellen innerhalb von zwei Wochen nach der Kundmachung mitzuteilen; in den in Abs. 3 angeführten Fällen obliegt diese Mitteilung dem Bundesministerium für soziale Verwaltung.“
* **§ 169 ArbVG:** „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen Verwaltungsverfahrensgesetzes 1991, BGBl. Nr. 51.“

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz (OGH und andere ordentliche Gerichte), erste 10 Treffer je Paragraph; VwGH und VfGH nicht abgefragt. Entscheidungen des Bundeseinigungsamts nicht abgefragt. § 14: 7 Treffer, § 15: 2, § 16: 0, § 17: 1.
* **OGH RS0050926** (ECLI:AT:OGH0002:1982:RS0050926): »§ 15 ArbVG ist eine die Kundmachungsvorschriften des § 14 ArbVG ergänzende Norm, die der Steigerung der Publizitätswirkung dient. Die Verletzung der den Arbeitgeber nach § 15 ArbVG treffenden Pflichten hat auf die Wirksamkeit des KollV keinen Einfluß. Wirksamkeitsvoraussetzung ist nur die Kundmachung des Abschlusses des KollV im Amtsblatt zur Wiener Zeitung.« Die Auflage im Betrieb ist nicht Wirksamkeitsvoraussetzung.
* **OGH RS0075311** (ECLI:AT:OGH0002:1995:RS0075311): »1) Für die Normwirkung eines KollV ist gemäß § 11 Abs 2 ArbVG allein der auf die Kundmachung im "Amtsblatt der Wiener Zeitung" folgende Tag entscheidend. 2) Daraus folgt, daß ein später kundgemachter KollV einem später "abgeschlossenen", aber früher kundgemachten KollV materiell derogiert. (Posterioritätsprinzip bei KollV)« Die Wirkung richtet sich nach der Kundmachung (siehe `ArbVG.Kollektivvertragsangehoerigkeit8`).
* **OGH RS0053033** (ECLI:AT:OGH0002:1995:RS0053033): »Wurde der die bisherige kollektivvertragliche Regelung ablösende Kollektivvertrag mangels Hinterlegung und Kundmachung nicht wirksam, gilt der bisherige Kollektivvertrag, auch wenn er gemäß § 17 ArbVG beendet worden sein sollte, jedenfalls gemäß § 13 ArbVG für die von ihm vor seinem Erlöschen erfaßten Arbeitsverhältnisse weiter.« Ohne Kundmachung kein Nachfolgevertrag.
* **OGH RS0050921** (ECLI:AT:OGH0002:1988:RS0050921): »Ebenso wie die authentische Interpretation eines Gesetzes nur durch ein gehörig kundgemachtes Gesetz erfolgen kann, bedarf die authentische Interpretation eines KollV durch die Kollektivvertragsparteien zur Entfaltung der Normwirkung gemäß § 11 Abs 2 und § 14 Abs 3 ArbVG der Kundmachung ihres Abschlusses.« Auch die authentische Auslegung braucht Kundmachung; nicht modelliert.
* **OGH RS0050859** (ECLI:AT:OGH0002:1988:RS0050859): »Zur dynamischen Verweisung in KollV: Die Delegation der den Kollektivvertragsparteien durch das ArbVG - bezüglich des normativen Teiles des KollV - übertragenen Rechtssetzungsbefugnis an von ihnen verschiedene Rechtssubjekte - hier die Verfasser einer Vertragsschablone - im Wege der dynamischen Verweisung ist unzulässig.« Dynamische Verweisung unzulässig; nicht modelliert.
* **OGH RS0132822** (ECLI:AT:OGH0002:2019:RS0132822): »Durch die Vereinbarung einer konsolidierten Fassung des Kollektivvertrags und der damit verbundenen Kundmachung des Gesamttextes des Kollektivvertrags inklusive Anhängen setzt diese Gesamtregelung sämtliche früheren Vereinbarungen der Kollektivvertragsparteien außer Kraft.« Konsolidierte Fassung setzt frühere Vereinbarungen außer Kraft; nicht modelliert.
* **OGH RS0050927** (ECLI:AT:OGH0002:1978:RS0050927): »Fehlt einer der Parteien die Kollektivvertragsfähigkeit, so sind deren KollV keine solchen im Sinne der ArbVG und insoweit (rückwirkend) nichtig.« Ohne Fähigkeit einer Partei sind es keine Kollektivverträge (`ArbVG.KollektivvertragBegriff1.istKollektivvertrag`).

## Spannungen

### Kündigungsfrist vor einem Kündigungstermin: rückt ihr Ende vom Wochenende weg?
**Art:** Höchstgericht

**Wortlaut:** § 17 Abs 1 ArbVG: „unter Einhaltung einer Frist von mindestens drei Monaten zum Letzten eines Kalendermonats“ (`NOR12096985`); § 169 ArbVG verweist auf §§ 32 und 33 AVG.

**Rechtsprechung:** OGH, RS0028862, zum Angestelltengesetz (nicht zum ArbVG): »Da die (Mindest) Dauer der im § 20 AngG genannten Kündigungsfristen gemäß § 20 Abs 3 und § 40 AngG zugunsten des Angestellten zwingendes Recht ist, ist die Frage, bis zu welchem Zeitpunkt die Kündigung für einen bestimmten Termin wirksam erklärt werden kann, so geregelt, daß dem Angestellten die angeführten Mindestfristen auf jeden Fall und ungekürzt gewahrt bleiben.«

**Modell:** wie bei der Betriebsvereinbarung werden beide Lesarten gerechnet (`ArbVG.Betriebsvereinbarung.fruehesterKuendigungstermin`); weichen die Termine ab, ist das Ergebnis offen (`ArbVG.KollektivvertragKundmachung14.arbvg_kuendigungstermine`).

## Befunde

* **Fristen (`arbvg_wochenfristen`, `arbvg_auflagefrist`):** Kundmachungsveranlassung in einer Woche, Auflage binnen drei Tagen, mit Feiertagen.
* **Auflage ändert nichts (`arbvg_auflage_ohne_einfluss`):** Wird nicht aufgelegt, wirkt der Vertrag trotzdem.
* **Kündigung (`arbvg_kuendigungstermine`, `arbvg_kuendigung_jahresgrenze`):** Frühestens nach einem Jahr, drei Monate zum Monatsletzten, schriftlich; gerechnet wie die Kündigung der Betriebsvereinbarung. Fällt das Fristende auf ein Wochenende und hängt der Monat davon ab, ist er offen.
* **Verlautbarung jetzt auf EVI:** Was der Text im Amtsblatt zur Wiener Zeitung kundzumachen verlangt, ist seit 1. Juli 2023 auf der Plattform EVI zu verlautbaren (§§ 6 Abs 1, 12 Abs 2 WZEVI-Gesetz).

**Annahmen:** Fristen nach §§ 32, 33 AVG mit einem Kalender des Aufrufers. Zum Fristende der Kündigung werden zwei Lesarten gerechnet wie in `ArbVG.Betriebsvereinbarung` (mit und ohne Verschiebung). Die Jahresfrist zählt ab einem vom Aufrufer genannten Beginn. **Lesart zum Einschreiben:** Die Schriftform knüpft § 17 Abs 1 ausdrücklich an die Rechtswirksamkeit; für „hat durch eingeschriebenen Brief zu erfolgen“ nennt er keine Folge. Fehlt nur das Einschreiben, ist die Kündigung deshalb offen (Rechtsprechung nicht gefunden). Kundmachungsort: Der Text nennt das „Amtsblatt zur Wiener Zeitung“; nach § 6 Abs 1 WZEVI-Gesetz (`NOR40252952`, BGBl. I Nr. 46/2023) haben „die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung … anstelle dieses Mediums auf EVI zu erfolgen“, nach § 12 Abs 2 (`NOR40269681`) seit 1. Juli 2023; für das Modell zählt nur der Tag der Kundmachung. Für die COVID-19-Zeit nennt § 170 ArbVG nur §§ 105 Abs 4, 107 und die Tätigkeitsdauer; andere Gesetze zur Fristenhemmung wurden nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p14/abs3/satz2: Kostenteilung zu gleichen Teilen; kein Verfahren zu rechnen.
* @nicht-modelliert p14/abs4/satz1: Rückstellung einer Ausfertigung mit Vermerk durch das Ministerium; Verwaltungshandlung.
* @nicht-modelliert p14/abs4/satz2: Vorlage an das Landwirtschaftsministerium; Verwaltungshandlung.
* @nicht-modelliert p14/abs4/satz3: Aufnahme in den Kataster; Verwaltungshandlung.
* @nicht-modelliert p14/abs4/satz4: Übermittlung an die Gerichtshöfe; Verwaltungshandlung.
* @nicht-modelliert p14/abs5/satz2: Vermerke auf den Ausfertigungen; Verwaltungshandlung.
* @nicht-modelliert p14/abs5/satz3: Mechanische Wiedergabe der Zeichnung; reine Formerleichterung.
* @nicht-modelliert p17/abs4/satz2: Kostenteilung zu gleichen Teilen.
* @nicht-modelliert p17/abs5/satz1: Vermerk im Kataster; Verwaltungshandlung.
* @nicht-modelliert p17/abs5/satz2: Mitteilung an das Landwirtschaftsministerium; Verwaltungshandlung.
* @nicht-modelliert p17/abs5/satz3: Mitteilung an die Gerichtshöfe; Verwaltungshandlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 bis 17 ArbVG, OGH RS0050926 | `arbvg_wochenfristen`, `arbvg_auflagefrist`, `arbvg_kuendigungstermine`, `arbvg_kuendigung_jahresgrenze`

namespace AustrianLawLean.ArbVG.KollektivvertragKundmachung14

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsvereinbarung (fruehesterKuendigungstermin terminMitVerschiebung terminOhneVerschiebung)

/-! ## Hinterlegung, Kundmachung, Auflage (§§ 14 bis 16) -/

/-- **Ausfertigungen (§ 14 Abs 1):** zwei, für Kollektivverträge land- und forstwirtschaftlicher Arbeitnehmer drei, ordnungsgemäß gezeichnet.
@key p14/abs1 -/
def ausfertigungen (landForst : Bool) : Nat := if landForst then 3 else 2

/-- Wer hinterlegt. -/
inductive Hinterleger where
  | arbeitnehmerKoerperschaft
  | arbeitgeberKoerperschaft
  | juristischePersonOeffentlichenRechts
  deriving DecidableEq, Repr

/-- **Pflicht oder Recht (§ 14 Abs 1 und 2):** Die Arbeitnehmer-Körperschaften **müssen** hinterlegen, die Arbeitgeberseite und juristische Personen öffentlichen Rechts **dürfen**.
@key p14/abs2 -/
def mussHinterlegen : Hinterleger → Bool
  | .arbeitnehmerKoerperschaft => true
  | _ => false

/-- **Veranlassung der Kundmachung (§ 14 Abs 3 Satz 1):** innerhalb einer Woche nach der Hinterlegung (§§ 32, 33 AVG, § 169 ArbVG).
@key p14/abs3/satz1 -/
def kundmachungVeranlassenBis (k : Fristen.Kalender) (hinterlegt : Datum) : Datum := Datum.ofTag (Fristen.fristEndeWochen k hinterlegt.toTag 1)

/-- **Verteilung durch den Hinterleger (§ 14 Abs 5 Satz 1):** innerhalb von zwei Wochen nach Einlangen der Bestätigung des Ministeriums.
@key p169/t1
@key p14/abs5/satz1 -/
def uebermittlungBis (k : Fristen.Kalender) (bestaetigungEingelangt : Datum) : Datum := Datum.ofTag (Fristen.fristEndeWochen k bestaetigungEingelangt.toTag 2)

/-- **Auflage im Betrieb (§ 15):** binnen drei Tagen nach dem Tag der Kundmachung; für Verlängerung und Abänderung sinngemäß (§ 16). Der Verstoß berührt die
Wirksamkeit nicht (RS0050926).
@key p15/t1
@key p16/t1 -/
def auflageBis (k : Fristen.Kalender) (kundgemacht : Datum) : Datum := Datum.ofTag (Fristen.fristEndeTage k kundgemacht.toTag 3)

/-- **Wirksamkeit (§ 11 Abs 2, § 15):** hängt an der Kundmachung, nicht an der Auflage im Betrieb (RS0050926). -/
def kvWirksam (kundgemacht : Bool) (_aufgelegt : Bool) : Bool := kundgemacht

/-! ## Geltungsdauer und Ende (§ 17) -/

/-- Ergebnis einer Kündigung nach § 17 Abs 1. -/
inductive Kuendigung where
  /-- Der Kollektivvertrag regelt die Dauer selbst; § 17 Abs 1 gilt nicht. -/
  | nachVertrag
  /-- Form nicht eingehalten (nicht schriftlich oder nicht eingeschrieben). -/
  | unwirksamForm
  /-- Vor Ablauf eines Jahres. -/
  | zuFrueh
  /-- Wirkt zum angegebenen Monatsletzten. -/
  | wirktZum (termin : Datum)
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **Kündigung (§ 17 Abs 1):** Ohne Regel über die Geltungsdauer nach Ablauf eines Jahres (ab `beginn`), mit mindestens drei Monaten zum Monatsletzten,
schriftlich (sonst unwirksam) und durch eingeschriebenen Brief (fehlt nur das, ist offen, **Lesart**). Der früheste Termin wird wie bei der Betriebsvereinbarung in zwei
Lesarten gerechnet (`ArbVG.Betriebsvereinbarung.fruehesterKuendigungstermin`, § 169 ArbVG); gehen sie auseinander, ist der Termin offen. Kommt die Erklärung am Jahrestag
an, oder früher mit einem Termin nach dem Jahrestag, ist offen, ob sie wirkt (**Lesart**: „nach Ablauf eines Jahres ... gekündigt werden“ meint die Erklärung; die andere
Lesart meint den Termin).
@key p17/abs1/satz1
@key p17/abs1/satz2 -/
def kuendigung (k : Fristen.Kalender) (dauerGeregelt : Wertung) (beginn : Datum) (schriftlich eingeschrieben : Bool) (zugang : Datum) : Kuendigung :=
  match dauerGeregelt with
  | ja => .nachVertrag
  | offen => .offen
  | nein =>
    if !schriftlich then .unwirksamForm
    else
      let jahrestag := beginn.plusJahre 1
      let ergebnis : Kuendigung :=
        if Datum.lt jahrestag zugang then
          (fruehesterKuendigungstermin k zugang).elim .offen .wirktZum
        else if Datum.lt jahrestag (terminMitVerschiebung k zugang) then .offen
        else .zuFrueh
      match ergebnis with
      | .wirktZum t => if eingeschrieben then .wirktZum t else .offen
      | e => e

/-- **Anzeige der Kündigung (§ 17 Abs 2 Satz 1):** innerhalb von drei Tagen nach Ablauf der Kündigungsfrist, durch die kündigende Partei.
@key p17/abs2/satz1 -/
def anzeigeBis (k : Fristen.Kalender) (fristAblauf : Datum) : Datum := Datum.ofTag (Fristen.fristEndeTage k fristAblauf.toTag 3)

/-- Wer die Kündigung anzeigt. -/
inductive Anzeigender where
  | kuendigendePartei
  | andereVertragspartei
  | dritter
  deriving DecidableEq, Repr

/-- Stellung zur Anzeige. -/
inductive Anzeigerolle where
  | verpflichtet
  | berechtigt
  /-- § 17 Abs 2 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **Wer anzeigt (§ 17 Abs 2 Satz 1 und 2):** die kündigende Partei muss, die andere Kollektivvertragspartei ist berechtigt.
@key p17/abs2/satz2 -/
def anzeigeRolle : Anzeigender → Anzeigerolle
  | .kuendigendePartei => .verpflichtet
  | .andereVertragspartei => .berechtigt
  | .dritter => .nichtGeregelt

/-- Gründe, aus denen ein Kollektivvertrag ohne Kündigung erlischt. -/
inductive Erloeschen where
  /-- § 17 Abs 3 Satz 1: Aberkennung der Fähigkeit der Berufsvereinigung; Tag der Kundmachung der Entscheidung. -/
  | aberkennung (entscheidungKundgemacht : Datum)
  /-- § 17 Abs 3 Satz 2: Vorrang (§ 6); Tag, an dem der Vertrag der Berufsvereinigung in Wirksamkeit tritt. -/
  | vorrang (neuerKvWirksam : Datum)

/-- **Tag des Erlöschens (§ 17 Abs 3 Satz 1 und 2)** für eine Person (`mitglied`: Mitglied der freiwilligen Berufsvereinigung). Bei Aberkennung erlöschen die Verträge
dieser Vereinigung mit der Kundmachung; beim Vorrang (§ 6) erlischt der Vertrag der gesetzlichen Vertretung nur „für die Mitglieder“. Für andere nennt Satz 2 kein
Erlöschen: `none` (nicht geregelt).
@key p17/abs3/satz1
@key p17/abs3/satz2 -/
def erlischtAm (e : Erloeschen) (mitglied : Bool) : Option Datum :=
  match e with
  | .aberkennung d => some d
  | .vorrang d => if mitglied then some d else none

/-- Anlass einer unverzüglichen Anzeige. -/
inductive Anzeigeanlass where
  /-- Gründe, die nicht aus dem Text des Kollektivvertrags ersichtlich sind (Abs 2 Satz 3). -/
  | nichtAusDemTextErsichtlich
  /-- Vorrang des Vertrags der freiwilligen Berufsvereinigung (Abs 3 Satz 3). -/
  | vorrang
  deriving DecidableEq, Repr

/-- Wer unverzüglich anzeigt und was. -/
structure Anzeigepflicht where
  durchParteien : Bool
  /-- Anzugeben sind Zeitpunkt und Grund (sonst: der Umstand des Vorrangs). -/
  zeitpunktUndGrund : Bool
  deriving DecidableEq, Repr

/-- **Anzeige unverzüglich (§ 17 Abs 2 Satz 3 und Abs 3 Satz 3):** bei Gründen, die nicht aus dem Text ersichtlich sind, die Kollektivvertragsparteien mit Zeitpunkt
und Grund; beim Vorrang die freiwillige Berufsvereinigung mit dem Umstand. Eine Frist in Tagen nennt das Gesetz nicht.
@key p17/abs2/satz3
@key p17/abs3/satz3 -/
def unverzueglichAnzuzeigen : Anzeigeanlass → Anzeigepflicht
  | .nichtAusDemTextErsichtlich => ⟨true, true⟩
  | .vorrang => ⟨false, false⟩

/-- **Kundmachung des Erlöschens (§ 17 Abs 4 Satz 1 und 3):** innerhalb einer Woche nach Anzeige nach Abs 2, bei Aberkennung nach dem Erlöschen, bei Vorrang
nach der Anzeige; in jedem Fall ab dem jeweils angegebenen Tag.
@key p17/abs4/satz1
@key p17/abs4/satz3 -/
def erloeschenKundmachenBis (k : Fristen.Kalender) (ereignis : Datum) : Datum := Datum.ofTag (Fristen.fristEndeWochen k ereignis.toTag 1)

/-- Wer nach der Kundmachung mitteilt. -/
inductive Mitteilende where
  | hinterleger
  | bundesministerium
  deriving DecidableEq, Repr

/-- **Mitteilung nach der Kundmachung (§ 17 Abs 6):** in den Fällen des Abs 2 der Hinterleger, in den Fällen des Abs 3 das Ministerium.
@key p17/abs6 -/
def mitteiltWer (fallDesAbs2 : Bool) : Mitteilende := if fallDesAbs2 then .hinterleger else .bundesministerium

/-- Frist für die Mitteilung nach § 17 Abs 6. -/
inductive Mitteilungsfrist where
  | bis (tag : Datum)
  /-- Keine Frist. -/
  | keine
  /-- Offen, ob die Frist bis zum Tag gilt. -/
  | offen (tag : Datum)
  deriving DecidableEq, Repr

/-- **Frist der Mitteilung (§ 17 Abs 6):** zwei Wochen nach der Kundmachung; der Hinterleger hat sie. Ob sie auch für das Ministerium gilt („diese Mitteilung“ im
zweiten Halbsatz), ist eine Lesartfrage (`auchMinisterium`).
@key p17/abs6 -/
def mitteilungBis (k : Fristen.Kalender) (kundgemacht : Datum) (wer : Mitteilende) (auchMinisterium : Wertung) : Mitteilungsfrist :=
  let tag := Datum.ofTag (Fristen.fristEndeWochen k kundgemacht.toTag 2)
  match wer with
  | .hinterleger => .bis tag
  | .bundesministerium =>
    match auchMinisterium with
    | ja => .bis tag
    | nein => .keine
    | offen => .offen tag

/-! ## Sätze -/

/-- **Satz (Zahl und Pflicht):** Zwei Ausfertigungen, in der Land- und Forstwirtschaft drei; nur die Arbeitnehmerseite muss hinterlegen. -/
theorem arbvg_hinterlegung :
    ausfertigungen false = 2 ∧ ausfertigungen true = 3 ∧ mussHinterlegen .arbeitnehmerKoerperschaft = true ∧
    mussHinterlegen .arbeitgeberKoerperschaft = false ∧ mussHinterlegen .juristischePersonOeffentlichenRechts = false := by decide

/-- **Satz (Fristen mit freien Tagen):** Hinterlegt am Donnerstag, 17. 12. 2026: eine Woche später ist der 24. 12. ein freier Tag, die Frist endet am Montag, 28. 12.;
Bestätigung am Dienstag, 22. 12.: zwei Wochen enden am 5. 1. 2027. -/
theorem arbvg_wochenfristen :
    kundmachungVeranlassenBis kalender2026 ⟨2026, 12, 17⟩ = ⟨2026, 12, 28⟩ ∧ uebermittlungBis kalender2026 ⟨2026, 12, 22⟩ = ⟨2027, 1, 5⟩ := by
  decide +kernel

/-- **Satz (Auflage, drei Tage):** Kundgemacht Montag, 2. 3. 2026: bis Donnerstag, 5. 3.; kundgemacht Donnerstag, 5. 3.: der dritte Tag ist Sonntag, also Montag, 9. 3. -/
theorem arbvg_auflagefrist :
    auflageBis kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 5⟩ ∧ auflageBis kalender2026 ⟨2026, 3, 5⟩ = ⟨2026, 3, 9⟩ := by decide +kernel

/-- **Satz (Auflage ohne Einfluss):** Ob aufgelegt wurde, ändert nichts an der Wirksamkeit. -/
theorem arbvg_auflage_ohne_einfluss :
    kvWirksam true false = true ∧ kvWirksam true true = true ∧ kvWirksam false true = false := by decide

/-- **Satz (Kündigungstermine):** Vertrag ab 1. 1. 2025: Zugang am Donnerstag, 26. 11. 2026 wirkt zum 28. 2. 2027 (beide Lesarten); am Montag, 30. 11. 2026 gehen sie
auseinander: offen. -/
theorem arbvg_kuendigungstermine :
    kuendigung kalender2026 nein ⟨2025, 1, 1⟩ true true ⟨2026, 11, 26⟩ = .wirktZum ⟨2027, 2, 28⟩ ∧
    kuendigung kalender2026 nein ⟨2025, 1, 1⟩ true true ⟨2026, 11, 30⟩ = .offen ∧
    terminOhneVerschiebung ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧ terminMitVerschiebung kalender2026 ⟨2026, 11, 30⟩ = ⟨2027, 3, 31⟩ := by decide +kernel

/-- **Satz (Jahresgrenze):** Beginn 1. 3. 2026: Zugang am 2. 3. 2027 ist nach dem Jahr; am 1. 3. 2027 offen; am 16. 11. 2026 liegt auch der spätere Termin vor dem
Jahrestag: zu früh; am 1. 12. 2026 läge der Termin am 31. 3. 2027, nach dem Jahrestag: offen. Beginn 1. 3. 2026, Zugang am 30. 11. 2026: Die Lesarten rechnen 28. 2. und
31. 3. 2027 und der spätere liegt nach dem Jahrestag: offen. -/
theorem arbvg_kuendigung_jahresgrenze :
    kuendigung kalender2026 nein ⟨2026, 3, 1⟩ true true ⟨2027, 3, 2⟩ = .wirktZum ⟨2027, 6, 30⟩ ∧
    kuendigung kalender2026 nein ⟨2026, 3, 1⟩ true true ⟨2027, 3, 1⟩ = .offen ∧
    kuendigung kalender2026 nein ⟨2026, 3, 1⟩ true true ⟨2026, 11, 16⟩ = .zuFrueh ∧
    kuendigung kalender2026 nein ⟨2026, 3, 1⟩ true true ⟨2026, 12, 1⟩ = .offen ∧
    kuendigung kalender2026 nein ⟨2026, 3, 1⟩ true true ⟨2026, 11, 30⟩ = .offen ∧
    kuendigung kalender2026 nein ⟨2026, 3, 31⟩ true true ⟨2026, 12, 10⟩ = .zuFrueh := by decide +kernel

/-- **Satz (Form):** Ohne Schriftform unwirksam, auch mit Einschreiben. Fehlt nur das Einschreiben, ist die Kündigung offen; ist sie schon zu früh, bleibt sie zu früh. -/
theorem arbvg_kuendigung_form (z : Datum) (k : Fristen.Kalender) (b : Datum) :
    kuendigung k nein b false true z = .unwirksamForm ∧ kuendigung k ja b false false z = .nachVertrag ∧
    kuendigung k offen b true true z = .offen ∧
    kuendigung kalender2026 nein ⟨2025, 1, 1⟩ true false ⟨2026, 11, 26⟩ = .offen ∧
    kuendigung kalender2026 nein ⟨2026, 3, 1⟩ true false ⟨2026, 11, 16⟩ = .zuFrueh := by
  refine ⟨rfl, rfl, rfl, ?_, ?_⟩ <;> decide +kernel

/-- **Satz (Anzeige):** Ablauf der Kündigungsfrist am 28. 2. 2027: Anzeige bis Mittwoch, 3. 3. 2027; die kündigende Partei muss, die andere darf, für Dritte sagt Abs 2
nichts. Unverzüglich: Parteien mit Zeitpunkt und Grund, beim Vorrang die Berufsvereinigung mit dem Umstand. -/
theorem arbvg_anzeige :
    anzeigeBis kalender2026 ⟨2027, 2, 28⟩ = ⟨2027, 3, 3⟩ ∧ anzeigeRolle .kuendigendePartei = .verpflichtet ∧
    anzeigeRolle .andereVertragspartei = .berechtigt ∧ anzeigeRolle .dritter = .nichtGeregelt ∧
    unverzueglichAnzuzeigen .nichtAusDemTextErsichtlich = ⟨true, true⟩ ∧ unverzueglichAnzuzeigen .vorrang = ⟨false, false⟩ := by decide +kernel

/-- **Satz (Erlöschen und Kundmachung):** Bei Aberkennung für alle mit der Kundmachung, beim Vorrang nur für Mitglieder; die Kundmachung folgt binnen einer Woche,
die Mitteilung des Hinterlegers binnen zwei Wochen; ob die Frist auch für das Ministerium gilt, bleibt ohne Festlegung offen. -/
theorem arbvg_erloeschen :
    erlischtAm (.aberkennung ⟨2026, 3, 2⟩) false = some ⟨2026, 3, 2⟩ ∧ erlischtAm (.vorrang ⟨2026, 5, 1⟩) true = some ⟨2026, 5, 1⟩ ∧
    erlischtAm (.vorrang ⟨2026, 5, 1⟩) false = none ∧
    erloeschenKundmachenBis kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 9⟩ ∧
    mitteilungBis kalender2026 ⟨2026, 3, 9⟩ .hinterleger nein = .bis ⟨2026, 3, 23⟩ ∧
    mitteilungBis kalender2026 ⟨2026, 3, 9⟩ .bundesministerium ja = .bis ⟨2026, 3, 23⟩ ∧
    mitteilungBis kalender2026 ⟨2026, 3, 9⟩ .bundesministerium nein = .keine ∧
    mitteilungBis kalender2026 ⟨2026, 3, 9⟩ .bundesministerium offen = .offen ⟨2026, 3, 23⟩ ∧
    mitteiltWer true = .hinterleger ∧ mitteiltWer false = .bundesministerium := by decide +kernel

end AustrianLawLean.ArbVG.KollektivvertragKundmachung14
