import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abgabenexekutionsordnung: Pfändung von Geldforderungen, Rang, Drittschuldner und Überweisung (§§ 2, 65, 68, 69, 70, 71 AbgEO)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Abgabenexekutionsordnung (AbgEO, Gesetzesnummer `10003825`) § 2 (`NOR40218044`), § 65
(`NOR40218089`), § 68 (`NOR40072316`), § 90a Abs 5 (Übergang, `NOR40218107`), § 69 (`NOR40218091`), § 70 (`NOR40218092`), § 71 (`NOR40218093`). Eine Abfrage mit
`--datum 2027-06-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Die Abgabenbehörde pfändet Lohn, Kontoguthaben und andere Geldforderungen, indem sie dem Drittschuldner (zum Beispiel dem
Arbeitgeber oder der Bank) verbietet, an den Abgabenschuldner zu zahlen. Das Modul rechnet vier Fragen nach: Wann ist die Pfändung
bewirkt (§ 65), wer kommt bei mehreren Pfändungen zuerst zum Zug (§ 69), wie weit reicht das Pfandrecht, wenn ein Arbeitsverhältnis
unterbrochen wird (§ 68), und welche Fristen und Haftungsgrenzen gelten für den Drittschuldner (§§ 70, 71).

Zitate:
* **§ 65 Abs 1 Sätze 1 bis 4 AbgEO:** „Die Vollstreckung auf Geldforderungen des Abgabenschuldners erfolgt mittels Pfändung derselben.
  Im Pfändungsbescheid sind die Höhe der Abgabenschuld und der Gebühren und Auslagenersätze (§ 26) anzugeben. Sofern nicht die
  Bestimmung des § 67 zur Anwendung kommt, geschieht die Pfändung dadurch, daß die Abgabenbehörde dem Drittschuldner verbietet, an den
  Abgabenschuldner zu bezahlen. Zugleich ist dem Abgabenschuldner selbst jede Verfügung über seine Forderung sowie über das für dieselbe
  etwa bestellte Pfand und insbesondere die Einziehung der Forderung zu untersagen.“
* **§ 65 Abs 3 AbgEO:** „Die Pfändung ist mit Zustellung des Zahlungsverbotes an den Drittschuldner als bewirkt anzusehen.“
* **§ 68 Abs 1 AbgEO:** „Das Pfandrecht, welches durch die Pfändung einer Gehaltsforderung oder einer anderen in fortlaufenden Bezügen
  bestehenden Forderung erworben wird, erstreckt sich auch auf die nach der Pfändung fällig werdenden Bezüge, das an einer
  verzinslichen Forderung erwirkte Pfandrecht auf die nach der Pfändung fällig werdenden Zinsen. Wird ein Arbeitsverhältnis oder ein
  anderes Rechtsverhältnis, das einer in fortlaufenden Bezügen bestehenden Forderung zugrunde liegt, nicht mehr als ein Jahr
  unterbrochen, so erstreckt sich die Wirksamkeit des Pfandrechtes auch auf die gegen denselben Drittschuldner nach der Unterbrechung
  entstehenden und fällig werdenden Forderungen. Es gilt auch als Unterbrechung, wenn der Anspruch neuerlich geltend zu machen ist,
  nicht jedoch, wenn das Arbeitsverhältnis oder sonstige Rechtsverhältnis aufrecht bleibt. Eine Karenzierung ist jedoch keine
  Unterbrechung.“
* **§ 69 Abs 2 AbgEO:** „In allen übrigen Fällen richtet sich die Rangordnung der Pfandrechte nach dem Zeitpunkte, in welchem die
  zugunsten der einzelnen Forderungen erlassenen Zahlungsverbote an den Drittschuldner oder bei Forderungen an die Republik Österreich
  oder gegen eine andere juristische Person des öffentlichen Rechts an die Stelle gelangt sind, welche zur Anweisung der betreffenden
  Zahlung berufen ist.“
* **§ 69 Abs 3 AbgEO** (Satz 1 und 2): „Erfolgt die Besitznahme der im Abs. 1 bezeichneten Papiere gleichzeitig zugunsten mehrerer
  Forderungen oder kommen mehrere Zahlungsverbote dem Drittschuldner oder bei Forderungen gegen eine juristische Person des öffentlichen
  Rechts der anweisenden Stelle am nämlichen Tage zu, so stehen die hiedurch begründeten Pfandrechte im Range einander gleich. Bei
  Unzulänglichkeit des gepfändeten Anspruchs sind sodann die zu vollstreckenden Forderungen samt Nebengebühren nach Verhältnis ihrer
  Gesamtbeträge zu berichtigen.“
* **§ 2 Abs 2 lit e AbgEO:** „Die zugunsten mehrerer Abgabengläubiger (Abs. 1) bei derselben Vollstreckungshandlung begründeten
  Pfandrechte stehen im Rang gleich.“
* **§ 70 Abs 1 AbgEO** (Einleitung): „Die Abgabenbehörde kann dem Drittschuldner auftragen, sich binnen vier Wochen darüber zu erklären“
* **§ 70 Abs 3 AbgEO:** „Wurde eine wiederkehrende Forderung gepfändet, so hat der Drittschuldner die Abgabenbehörde von der nach wie vor
  bestehenden Beendigung des der Forderung zugrunde liegenden Rechtsverhältnisses innerhalb einer Woche nach Ende des Monats, der dem
  Monat folgt, in dem das Rechtsverhältnis beendet wurde, zu verständigen. Abs. 2 ist anzuwenden, wobei die Haftung auf 1 000 Euro je
  Bezugsende beschränkt ist.“
* **§ 71 Abs 1 AbgEO:** „Die gepfändete Geldforderung ist der Republik Österreich nach Maßgabe des für sie begründeten Pfandrechtes unter
  Bedachtnahme auf § 73 zur Einziehung zu überweisen. Wenn an den Drittschuldner ein Auftrag im Sinne des § 70 erging, ist mit der
  Überweisung bis zum Ablaufe der Äußerungsfrist zu warten.“
* **§ 90a Abs 5 AbgEO:** „§ 68 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 161/2005 ist anzuwenden, wenn das Arbeitsverhältnis
  oder sonstige Rechtsverhältnis, das einer in fortlaufenden Bezügen bestehenden Forderung zugrunde liegt, nach dem In-Kraft-Treten des
  Bundesgesetzes BGBl. I Nr. 161/2005 beendet wird oder die Karenz nach diesem Zeitpunkt beginnt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AbgEO §65" --gericht Vwgh --text` (die ersten zehn von 38 Rechtssätzen).

* **VwGH 2000/15/0138** (ECLI:AT:VWGH:2003:2000150138.X02), im Wortlaut: »Die Zustellung des Zahlungsverbotes ist der konstitutive Akt,
  mit dem das Pfandrecht zu Gunsten der Republik Österreich (des betreibenden Gläubigers) begründet wird, der Zustellung des
  Verfügungsverbotes an den Abgabenschuldner (den Verpflichteten) kommt nur deklarative Wirkung zu«.
* **VwGH 2009/16/0102** (ECLI:AT:VWGH:2010:2009160102.X01), im Wortlaut: »Gegen die Forderungspfändung im finanzbehördlichen
  Vollstreckungsverfahren steht dem Abgabenschuldner ein Rechtsmittel zu«.
* **VwGH Ro 2015/16/0012** (ECLI:AT:VWGH:2017:RO2015160012.J02), im Wortlaut: »Nicht erwähnt ist in diesem Zusammenhang der unpfändbare
  Freibetrag, der dem Verpflichteten zur Gänze zu verbleiben hat.«
* **VwGH 2011/16/0155** (ECLI:AT:VWGH:2013:2011160155.X01), im Wortlaut: »Ob die gepfändete Forderung besteht oder nicht, ist nicht Gegenstand
  der Prüfung im Pfändungsverfahren.«

* **VwGH Ro 2015/16/0012** (ECLI:AT:VWGH:2017:RO2015160012.J03), im Wortlaut: »Dass die gepfändete Forderung das Existenzminimum nicht erreicht,
  ist bei deren Pfändung insofern kein Hindernis, als gemäß § 68 Abs. 3 AbgEO ein Pfandrecht auch dann begründet wird«. § 68 Abs 3 ist nicht modelliert.

Zu § 68 Abs 1 und § 69 Abs 3 (Jahresfrist, Rundung) wurde keine Entscheidung gefunden. Abgefragt am 23. Dezember 2026: Norm ‚AbgEO §68‘ (VwGH ein
Rechtssatz, Ro 2015/16/0012; Justiz keiner), ‚AbgEO §69‘ (VwGH keiner; Justiz nur RS0003989, unten), ‚EO §299‘ (Justiz), sowie in den
Entscheidungstexten der Justiz ‚ein Jahr unterbrochen‘ (vier Treffer) und ‚Jahr unterbrochen‘ mit ‚Pfandrecht‘ (zwei Treffer). Zur Zählweise
steht in den gelesenen Stellen nichts; 9 ObA 66/04b und 4 Ob 658/75 betreffen andere Gegenstände. BVwG und BFG sind nicht abgefragt.

Zu § 299 Abs 1 EO, dessen Satz 2 gleich lautet (**Analogie**):
* **OGH 9 ObA 107/01b** (19. September 2001; ECLI:AT:OGH0002:2001:009OBA00107.01B.0919.000), zur Rechtslage mit Sechsmonatsfrist: Die Erstreckung
  gilt auch, wenn das Arbeitsverhältnis beendet und mit demselben Arbeitgeber neu begründet wird, sofern nicht hervorkommt, dass sich beide
  im Wesenskern unterscheiden. Zum Drittschuldner: »§ 299 Abs 1 EO beschränkt die Wirksamkeit des Pfandrechts nach Unterbrechung ausdrücklich auf "denselben Drittschuldner"«.
  Einleitend heißt es dort allgemein und in der Möglichkeitsform, das Pfandrecht an den laufenden Bezügen müsste grundsätzlich mit deren Ende
  erlöschen; über eine Unterbrechung, die länger dauert als die Frist, entscheidet der Senat nicht.
* **OGH 9 Ob 9/18s** (28. Juni 2018; ECLI:AT:OGH0002:2018:0090OB00009.18S.0628.000; zu einer vertraglichen Verpfändung): Die Unterbrechung setze die
  Identität des Drittschuldners voraus (dort eine Hilfsbegründung, mit Verweis auf 9 ObA 107/01b).
* **OGH RS0003941** (9 ObA 89/88, 13. April 1988; ECLI:AT:OGH0002:1988:RS0003941): »Ein durch Lohnpfändung erworbenes Pfandrecht erlischt, wenn der Verpflichtete das
  Arbeitsverhältnis auflöst, selbst wenn er später mit demselben AG einen neuen Arbeitsvertrag schließt.« Zur Rechtslage vor der EO-Novelle 1991
  ergangen und durch 9 ObA 107/01b überholt; das Modell stützt nichts darauf.
* **OGH RS0003989** (9 ObA 22/87, 2. September 1987; ECLI:AT:OGH0002:1987:RS0003989; zu § 69 Abs 2): Der Drittschuldner hat trotz eines außergerichtlichen Pfandrangtausches an den
  vorgehenden Gläubiger zu leisten, solange dessen Überweisung nicht aufgehoben ist. Nicht modelliert.

## Befunde

* **Nur das Zahlungsverbot begründet das Pfandrecht (`verfuegungsverbot_allein_genuegt_nicht`):** Wird dem Schuldner die Verfügung verboten, dem
  Drittschuldner aber noch nicht zugestellt, ist noch nichts gepfändet; der Tag der Zustellung an den Drittschuldner ist der Tag der
  Pfändung (§ 65 Abs 3, VwGH 2000/15/0138).
* **Wer früher zustellt, wird zuerst befriedigt (`vorrang_beispiele`):** Der Rang richtet sich nach dem Tag, an dem das Zahlungsverbot dem
  Drittschuldner zukommt (§ 69 Abs 2). Reicht die gepfändete Forderung nicht, geht der spätere Gläubiger leer aus, bis der frühere voll
  gedeckt ist (`spaeter_nichts_vor_voller_deckung`).
* **Am selben Tag gleicher Rang, Verteilung nach Verhältnis (`gleicher_tag_verhaeltnis`):** Kommen mehrere Zahlungsverbote am selben Tag, wird
  nach dem Verhältnis der Gesamtbeträge verteilt; kein Gläubiger bekommt mehr als seine Forderung (`zuteilung_le_betrag`). Dasselbe gilt für
  mehrere Abgabengläubiger bei derselben Vollstreckungshandlung (§ 2 Abs 2 lit e).
* **Das Gesetz nennt keine Rundung (`zuteilung_rundungsfenster`, `zuteilungW_beispiele`):** Ab- und aufgerundet liegen höchstens einen Cent auseinander;
  wo sie sich unterscheiden, sagt `zuteilungW` nichts. Alle aufzurunden kann mehr verteilen, als vorhanden ist (`aufrunden_uebersteigt`).
* **Unterbrechung des Arbeitsverhältnisses (`erstreckung_beispiele`):** Das Pfandrecht erfasst die nach einer Unterbrechung entstehenden Bezüge
  beim selben Drittschuldner, wenn sie nicht länger als ein Jahr dauerte; Karenz und aufrechtes Arbeitsverhältnis sind keine Unterbrechung
  (§ 68 Abs 1 Sätze 2 bis 4). Bis zum Jahrestag gilt das nach dem Wortlaut (`bis_jahrestag_besteht`), sofern die Leistung im Wesenskern dieselbe
  ist (OGH RS0121035 zu § 299 EO; nicht geprüft). Danach hängt es eine kurze Spanne lang an der Zählweise (`unterbrechung_grenze`), an
  Schalttagen auch noch zwei Tage nach dem Jahrestag (`unterbrechung_schalttag`). Darüber hinaus und bei einem anderen Drittschuldner sagt der
  Wortlaut nichts. `erstreckungNachRsp` nimmt nur beim anderen Drittschuldner Erlöschen an (OGH 9 ObA 107/01b und 9 Ob 9/18s zu § 299 EO,
  **Analogie**); bei mehr als einem Jahr beim selben Drittschuldner bleibt es bei ‚nicht geregelt‘.
* **Drittschuldner:** Die Erklärung ist binnen vier Wochen abzugeben (`erklaerung_grenze`); die Anzeige der Beendigung eines Dienstverhältnisses
  binnen einer Woche nach Ende des Folgemonats (`beendigung_meldefrist_beispiele`); die Haftung dafür ist auf 1 000 Euro je Bezugsende
  begrenzt (`haftung_grenze`). Die Überweisung wartet, wenn ein Auftrag nach § 70 erging, den Ablauf der Äußerungsfrist ab
  (`ueberweisung_wartet`).

## Annahmen und Lesarten

* **Rang:** Das Modell vergleicht den Tag der Zustellung (ganze Tage; mehrere Zahlungsverbote am selben Tag gelten nach § 69 Abs 3 als
  gleichzeitig, auch wenn sie zu verschiedenen Uhrzeiten eintrafen). Beträge in Cent. `zuteilung` rundet bei der Verhältnisrechnung ab (eine Lesart), `zuteilungOben` auf; `zuteilungW` wählt keine.
* **Ein Jahr:** Wie die Jahresfrist gerechnet wird, sagt das Gesetz nicht. Zählt man den Abstand vom Ende zum Neubeginn, reicht sie bis zum Jahrestag
  des Endes; zählt man die Tage dazwischen, bis zum Jahrestag des ersten Tages der Unterbrechung oder zum Tag nach dem Jahrestag des Endes (das Modell
  nimmt den späteren). Wo die Zählweisen auseinandergehen, `offen` (Lesart, keine Rechtsprechung gefunden).
* **§ 902 ABGB, § 108 BAO:** Sie regeln, wann eine nach Jahren bestimmte Frist beginnt und endet (hier: am Jahrestag). Sie sagen nicht, ob der
  Neubeginn selbst noch in diese Frist fallen muss oder ob nur die unterbrochenen Tage hineinpassen müssen (dann genügt auch der Neubeginn am
  Tag danach). Daran hängt der offene Tag, deshalb entscheiden sie ihn nicht.
* **Keine Verschiebung an freien Tagen:** Gegenlesart: Endet das Jahr an einem Samstag, Sonntag oder Feiertag, endet es erst am nächsten Werktag
  (§ 903 Satz 3 ABGB, § 108 Abs 3 BAO). Bei einem Ende am 26. März 2027 ist der Jahrestag ein Sonntag; nach der Gegenlesart wäre bei Zählung der
  Tage dazwischen auch ein Neubeginn am 28. März 2028 noch innerhalb. Das Modell folgt ihr nicht: § 68 Abs 1 Satz 2 stellt eine Bedingung über die
  Dauer der Unterbrechung auf, am letzten Tag ist keine Handlung oder Erklärung vorzunehmen. Eine Entscheidung dazu wurde nicht gefunden
  (`unterbrechung_freier_tag`).
* **Übergangsrecht:** § 68 Abs 1 in der Fassung BGBl. I Nr. 161/2005 gilt für Rechtsverhältnisse, die nach deren Inkrafttreten (31. Dezember
  2005) beendet werden oder deren Karenz danach beginnt (§ 90a Abs 5 AbgEO). Das Modell rechnet ab dem 1. Jänner 2006 und antwortet für ein früheres
  Ende nicht. Ob ein Ende gerade am 31. Dezember 2005 schon ‚nach‘ dem Inkrafttreten liegt, lässt es offen. Den Beginn einer Karenz prüft es nicht:
  `.karenz` und `.neuerlichGeltendAufrecht` setzen die geltende Fassung voraus.
* **Eingaben:** Aufrechtes Verhältnis und Karenz setzen denselben Drittschuldner voraus (§ 65 Abs 3: gepfändet ist beim Drittschuldner, dem
  zugestellt wurde), deshalb gibt es dort keine Angabe dazu. Ein Datum, das es nicht gibt, und ein Neubeginn vor dem Ende ergeben keine Antwort.
* **Fristen:** Die Frist von vier Wochen (§ 70 Abs 1) und die Frist der Anzeige (Abs 3) rechnet das Modell nach § 108 BAO (§ 1 AbgEO: Beginn
  nicht mitgerechnet, Verschiebung bei freiem Tag). § 109 BAO knüpft den Beginn einer durch eine behördliche Erledigung ausgelösten Frist an den Tag, an dem die Erledigung
  bekanntgegeben worden ist (§ 97 Abs 1 BAO); das Modell nimmt als Beginn der Vier-Wochen-Frist den Tag der Zustellung des Auftrags (Lesart:
  Zustellung gleich Bekanntgabe, § 109 BAO auf diese Frist anzuwenden).
* **Haftung:** Die Haftung nach Abs 3 gilt nur bei schuldhafter Verletzung der Pflicht (Verweis auf Abs 2, nicht zitiert); das Modell rechnet nur die
  Obergrenze.

## Nicht modelliert

* Der Pfändungsbescheid im Einzelnen (Inhalt § 65 Abs 1 Sätze 2, 4 und 5, Ersatzzustellung Abs 2), Papiere (§ 67, § 69 Abs 1), die Äußerungsgegenstände
  des Abs 1 Z 1 bis 7, die Haftung des Drittschuldners nach Abs 2 (Kosten, Schaden), die Wirkung der Überweisung (§§ 72 bis 74), die Verpfändung
  (§ 69 Abs 4), die Vollstreckung beim Konto (siehe `AbgEO.Freibetrag`, § 54), das Zusammentreffen mit gerichtlichen Pfändungen (siehe
  `AbgEO.Zusammentreffen`).
* Ob ein Rechtsnachfolger des Dienstgebers (etwa beim Betriebsübergang) derselbe Drittschuldner ist, und der Ausschluss bei einer im Wesenskern anderen
  Leistung (OGH RS0121035 zu § 299 EO, siehe `EO.Umfang299`); beides ist in § 68 AbgEO nicht geregelt. Unterschied der Module: `EO.Umfang299` führt
  nach der Rechtsprechung nur den Wesenskern und gibt beim anderen Drittschuldner ‚nicht geregelt‘; `erstreckungNachRsp` wendet hier zusätzlich
  9 ObA 107/01b und 9 Ob 9/18s an (Erlöschen). Bei mehr als einem Jahr beim selben Drittschuldner geben beide ‚nicht geregelt‘.
* Dass ein Pfandrecht entsteht, auch wenn die Forderung zunächst den unpfändbaren Betrag nicht übersteigt (§ 68 Abs 3), und die Erstreckung auf
  Erhöhungen der Bezüge (§ 68 Abs 2). Dessen Satz 2 nimmt den Fall der Änderung des Dienstgebers aus; er bezieht sich auf Satz 1 (Erhöhung, neues Amt,
  Ruhestand), nicht auf die Unterbrechung nach Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 65, 68, 69, 70, 71 AbgEO (Pfändung mit Zustellung des Zahlungsverbots, Rang und Verteilung nach Verhältnis, Erstreckung bei Unterbrechung, Fristen und Haftung des Drittschuldners, Überweisung) | `verfuegungsverbot_allein_genuegt_nicht`, `vorrang_beispiele`, `gleicher_tag_verhaeltnis`, `zuteilung_le_betrag`, `spaeter_nichts_vor_voller_deckung`, `zuteilung_rundungsfenster`, `aufrunden_uebersteigt`, `erstreckung_beispiele`, `unterbrechung_grenze`, `unterbrechung_schalttag`, `bis_jahrestag_besteht`, `unterbrechung_freier_tag`

namespace AustrianLawLean.AbgEO.Forderungen

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Pfändung ist bewirkt mit Zustellung an den Drittschuldner (§ 65 Abs 3) -/

/-- Der Tag, an dem die Pfändung bewirkt ist (§ 65 Abs 3 AbgEO): der Tag der Zustellung des Zahlungsverbots an den Drittschuldner. Das
    Verfügungsverbot an den Abgabenschuldner begründet das Pfandrecht nicht (VwGH 2000/15/0138); ausgewiesen: die Definition entfaltet den
    Gesetzestext. -/
def gepfaendetAm (zahlungsverbotAnDrittschuldner _verfuegungsverbotAnSchuldner : Option Tag) : Option Tag :=
  zahlungsverbotAnDrittschuldner

/-- Beispiele: Ist nur dem Schuldner zugestellt, ist noch nichts gepfändet (`none`); ist dem Drittschuldner am Tag 700 zugestellt, ist die
    Pfändung am Tag 700 bewirkt, auch wenn das Verfügungsverbot dem Schuldner erst am Tag 705 zukommt. -/
theorem verfuegungsverbot_allein_genuegt_nicht :
    gepfaendetAm none (some 700) = none ∧ gepfaendetAm (some 700) (some 705) = some 700 ∧
    gepfaendetAm (some 700) none = some 700 := by
  decide

/-! ## Rang und Verteilung (§ 69 Abs 2 und 3, § 2 Abs 2 lit e) -/

/-- Ein Gläubiger mit seiner Forderung samt Nebengebühren (Cent) und dem Tag, an dem sein Zahlungsverbot dem Drittschuldner zugekommen ist. -/
structure Anspruch where
  /-- Kennung des Gläubigers. -/
  gl : Nat
  /-- Tag der Zustellung des Zahlungsverbots an den Drittschuldner (§ 69 Abs 2). -/
  tag : Tag
  /-- Forderung samt Nebengebühren in Cent. -/
  betrag : Nat
  deriving DecidableEq, Repr

/-- Summe der Beträge. -/
def summe (l : List Anspruch) : Nat := (l.map (·.betrag)).foldl (· + ·) 0

/-- Was der Gläubiger `c` aus dem gepfändeten Betrag `verfuegbar` (Cent) bekommt, wenn die übrigen Gläubiger `andere` heißen (§ 69 Abs 2 und 3):
    Zuerst werden alle Gläubiger mit früherem Tag befriedigt; reicht der Rest für die Gläubiger desselben Tages (samt `c`), bekommt `c` seinen vollen
    Betrag, sonst den Anteil nach dem Verhältnis der Gesamtbeträge (abgerundet). -/
def zuteilung (verfuegbar : Nat) (c : Anspruch) (andere : List Anspruch) : Nat :=
  let frueher := summe (andere.filter (fun a => decide (a.tag < c.tag)))
  let gleich := c.betrag + summe (andere.filter (fun a => decide (a.tag = c.tag)))
  let rest := verfuegbar - frueher
  if gleich ≤ rest then c.betrag else rest * c.betrag / gleich

/-- Das Verhältnis „nach Verhältnis ihrer Gesamtbeträge“ (§ 69 Abs 3 Satz 2) aufgerundet statt abgerundet; die Grenzen wie in `zuteilung`. -/
def zuteilungOben (verfuegbar : Nat) (c : Anspruch) (andere : List Anspruch) : Nat :=
  let frueher := summe (andere.filter (fun a => decide (a.tag < c.tag)))
  let gleich := c.betrag + summe (andere.filter (fun a => decide (a.tag = c.tag)))
  let rest := verfuegbar - frueher
  if gleich ≤ rest then c.betrag else (rest * c.betrag + (gleich - 1)) / gleich

/-- Der Betrag, den § 69 festlegt, ohne eine Rundung zu wählen: Das Gesetz nennt keine; ergibt das Verhältnis keinen ganzen Cent, ist die Antwort
    offen (`none`). -/
def zuteilungW (verfuegbar : Nat) (c : Anspruch) (andere : List Anspruch) : Option Nat :=
  if zuteilung verfuegbar c andere = zuteilungOben verfuegbar c andere then some (zuteilung verfuegbar c andere) else none

/-- Beispiele: Verfügbar 1 000,00 Euro. Gläubiger A (Tag 10, 700,00 Euro), B (Tag 11, 500,00 Euro): A bekommt 700,00 Euro, B nur 300,00 Euro. Kommen beide am
    selben Tag (Tag 10), bekommt A 7/12 und B 5/12 von 1 000,00 Euro (583,33 und 416,66 Euro, abgerundet). -/
theorem vorrang_beispiele :
    let a : Anspruch := ⟨1, 10, 70000⟩
    let b : Anspruch := ⟨2, 11, 50000⟩
    let b' : Anspruch := ⟨2, 10, 50000⟩
    zuteilung 100000 a [b] = 70000 ∧ zuteilung 100000 b [a] = 30000 ∧
    zuteilung 100000 a [b'] = 58333 ∧ zuteilung 100000 b' [a] = 41666 := by
  decide

/-- Grenze: Reicht die Forderung genau für beide Gläubiger desselben Tages (1 200,00 Euro verfügbar), bekommt jeder den vollen Betrag; ein Cent weniger
    verfügbar, und der erste bekommt weniger als seine Forderung. -/
theorem gleicher_tag_verhaeltnis :
    let a : Anspruch := ⟨1, 10, 70000⟩
    let b : Anspruch := ⟨2, 10, 50000⟩
    zuteilung 120000 a [b] = 70000 ∧ zuteilung 120000 b [a] = 50000 ∧
    zuteilung 119999 a [b] = 69999 ∧ zuteilung 119999 b [a] = 49999 := by
  decide

/-- Befund: Ein Gläubiger bekommt nie mehr als seine Forderung. -/
theorem zuteilung_le_betrag (v : Nat) (c : Anspruch) (andere : List Anspruch) :
    zuteilung v c andere ≤ c.betrag := by
  unfold zuteilung
  dsimp only
  split
  · exact Nat.le_refl _
  · rename_i h
    simp only [Nat.not_le] at h
    apply Nat.div_le_of_le_mul
    exact Nat.mul_le_mul_right c.betrag (Nat.le_of_lt h)

private theorem auf_le_ab_succ (x g : Nat) (hg : 0 < g) : (x + (g - 1)) / g ≤ x / g + 1 := by
  refine Nat.le_trans (Nat.div_le_div_right (show x + (g - 1) ≤ x + g by omega)) ?_
  rw [Nat.add_div_right x hg]
  exact Nat.le_refl _

/-- Befund: Ab- und aufgerundet unterscheiden sich um höchstens einen Cent, und auch aufgerundet übersteigt die Zuteilung nie die Forderung. -/
theorem zuteilung_rundungsfenster (v : Nat) (c : Anspruch) (andere : List Anspruch) :
    zuteilung v c andere ≤ zuteilungOben v c andere ∧
    zuteilungOben v c andere ≤ zuteilung v c andere + 1 ∧ zuteilungOben v c andere ≤ c.betrag := by
  unfold zuteilung zuteilungOben
  dsimp only
  generalize v - summe (andere.filter (fun a => decide (a.tag < c.tag))) = r
  generalize hg : c.betrag + summe (andere.filter (fun a => decide (a.tag = c.tag))) = g
  by_cases h : g ≤ r
  · simp [h]
  · have hg0 : 0 < g := by omega
    simp only [h, ite_false]
    refine ⟨Nat.div_le_div_right (Nat.le_add_right _ _), auf_le_ab_succ _ _ hg0, ?_⟩
    apply Nat.le_of_lt_succ
    rw [Nat.div_lt_iff_lt_mul hg0]
    have h1 : r * c.betrag ≤ g * c.betrag := Nat.mul_le_mul_right _ (by omega)
    rw [Nat.succ_eq_add_one, Nat.add_mul, Nat.one_mul, Nat.mul_comm c.betrag g]
    omega

/-- Befund (Grenze des Modells): Aufgerundet lassen sich die Anteile nicht immer für alle zugleich zusprechen. Ein Cent, zwei gleich hohe Forderungen
    desselben Tages: jeder Anteil wäre aufgerundet ein Cent, zusammen mehr als vorhanden; abgerundet bleibt der Cent unverteilt. -/
theorem aufrunden_uebersteigt :
    let a : Anspruch := ⟨1, 10, 100⟩
    let b : Anspruch := ⟨2, 10, 100⟩
    zuteilung 1 a [b] + zuteilung 1 b [a] = 0 ∧ zuteilungOben 1 a [b] + zuteilungOben 1 b [a] = 2 ∧ zuteilungW 1 a [b] = none := by
  decide

/-- Beispiele (§ 69 Abs 3): 1 000,00 Euro, 700,00 und 500,00 Euro am selben Tag: offen (583,33 oder 583,34 Euro). Bei 600,00 Euro auf zwei gleich
    hohe Forderungen ergibt das Verhältnis ganze Cent: je 300,00 Euro. Am früheren Tag ist die volle Forderung sicher. -/
theorem zuteilungW_beispiele :
    zuteilungW 100000 ⟨1, 10, 70000⟩ [⟨2, 10, 50000⟩] = none ∧
    zuteilungW 60000 ⟨1, 10, 70000⟩ [⟨2, 10, 70000⟩] = some 30000 ∧
    zuteilungW 100000 ⟨1, 10, 70000⟩ [⟨2, 11, 50000⟩] = some 70000 := by
  decide

/-- Befund: Ist die Gruppe desselben Tages voll gedeckt, hängt nichts an der Rundung. -/
theorem voll_gedeckt_ohne_rundung (v : Nat) (c : Anspruch) (andere : List Anspruch)
    (h : c.betrag + summe (andere.filter (fun a => decide (a.tag = c.tag))) ≤
      v - summe (andere.filter (fun a => decide (a.tag < c.tag)))) : zuteilungW v c andere = some c.betrag := by
  simp [zuteilungW, zuteilung, zuteilungOben, h]

example : zuteilungW 120000 ⟨1, 10, 70000⟩ [⟨2, 10, 50000⟩] = some 70000 :=
  voll_gedeckt_ohne_rundung _ _ _ (by decide)

/-- Befund (§ 69 Abs 2): Ein späterer Gläubiger bekommt nichts, solange die früheren nicht voll gedeckt sind: Reicht der gepfändete Betrag nicht
    über die Summe der früher zugestellten Forderungen hinaus, ist die Zuteilung null. -/
theorem spaeter_nichts_vor_voller_deckung (v : Nat) (c : Anspruch) (andere : List Anspruch)
    (h : v ≤ summe (andere.filter (fun a => decide (a.tag < c.tag)))) : zuteilung v c andere = 0 := by
  unfold zuteilung
  dsimp only
  have h0 : v - summe (andere.filter (fun a => decide (a.tag < c.tag))) = 0 := by omega
  rw [h0]
  split
  · rename_i hle
    omega
  · simp

/-! ## Erstreckung des Pfandrechts bei Unterbrechung (§ 68 Abs 1) -/

/-- Zustand des der Forderung zugrunde liegenden Rechtsverhältnisses nach der Pfändung. -/
inductive Verlauf where
  /-- Das Arbeitsverhältnis bleibt aufrecht (§ 68 Abs 1 Satz 3); derselbe Drittschuldner. -/
  | aufrecht
  /-- Karenzierung (keine Unterbrechung, Satz 4); derselbe Drittschuldner. -/
  | karenz
  /-- Der Anspruch ist neuerlich geltend zu machen, das Rechtsverhältnis bleibt aber aufrecht (Satz 3: keine Unterbrechung). -/
  | neuerlichGeltendAufrecht
  /-- Das Rechtsverhältnis endete am `ende` (letzter Tag) und beginnt wieder am `neubeginn`. `selberDrittschuldner`: Die Forderung richtet sich
      danach gegen denselben Drittschuldner (Satz 2: „gegen denselben Drittschuldner“). -/
  | unterbrochen (selberDrittschuldner : Bool) (ende neubeginn : Datum)
  /-- Der Anspruch ist neuerlich geltend zu machen, ohne dass das Verhältnis aufrecht bleibt (Satz 3: gilt als Unterbrechung vom `ende` bis zum
      `neubeginn`). -/
  | neuerlichGeltend (selberDrittschuldner : Bool) (ende neubeginn : Datum)
  deriving DecidableEq, Repr

/-- Ergebnis für die nach der Unterbrechung entstehenden Bezüge. -/
inductive Erstreckung where
  /-- Das Pfandrecht erstreckt sich auf die Bezüge. -/
  | besteht
  /-- Die Zählweise der Jahresfrist entscheidet, der Text sagt sie nicht. -/
  | offen
  /-- § 68 Abs 1 ordnet für diesen Fall keine Erstreckung an (Satz 2 mit „wenn“, ohne „nur“). -/
  | nichtGeregelt
  /-- Das Pfandrecht erstreckt sich nicht darauf (nur nach der Rechtsprechung, `erstreckungNachRsp`). -/
  | erlischt
  deriving DecidableEq, Repr

/-- „Nicht mehr als ein Jahr unterbrochen“ (§ 68 Abs 1 Satz 2). `ja`, wenn der Neubeginn spätestens am Jahrestag des Endes liegt (dann ist die Frist
    nach jeder Zählweise eingehalten); `offen` bis zum späteren der beiden Tage ‚einen Tag nach dem Jahrestag‘ und ‚Jahrestag des ersten Tages der
    Unterbrechung‘ (Zählweisen: Abstand der beiden Tage oder Dauer der Tage dazwischen; an den Schalttagen fallen sie auseinander); danach `nein`.
    Lesart ohne Rechtsprechung. Keine Verschiebung an freien Tagen (bloßer Zeitablauf). -/
def hoechstensEinJahr (ende neubeginn : Datum) : Wertung :=
  if neubeginn.toTag ≤ (plusJahre ende 1).toTag then .ja
  else if neubeginn.toTag ≤ max ((plusJahre ende 1).toTag + 1) (plusJahre (Grundlagen.Datum.folgetag ende) 1).toTag then .offen
  else .nein

/-- Erster Tag, an dem ein Ende des Rechtsverhältnisses sicher unter § 68 Abs 1 in der geltenden Fassung fällt: nach dem Inkrafttreten der Fassung
    BGBl. I Nr. 161/2005 am 31. Dezember 2005 (§ 90a Abs 5 AbgEO). Ob das Ende am Tag des Inkrafttretens selbst genügt, bleibt offen. -/
def ersterTag161 : Datum := ⟨2006, 1, 1⟩

/-- Die Unterbrechung vom `ende` (letzter Tag) bis zum `neubeginn` beim selben oder einem anderen Drittschuldner. `none`: ein Datum, das es nicht
    gibt, Neubeginn vor dem Ende (unmöglich) oder Ende vor `ersterTag161` (frühere Fassung, nicht modelliert). -/
def nachUnterbrechung (selberDrittschuldner : Bool) (ende neubeginn : Datum) : Option Erstreckung :=
  if !(ende.gueltig && neubeginn.gueltig) then none
  else if neubeginn.toTag < ende.toTag then none
  else if ende.toTag < ersterTag161.toTag then none
  else if !selberDrittschuldner then some .nichtGeregelt
  else match hoechstensEinJahr ende neubeginn with
    | .ja => some .besteht
    | .offen => some .offen
    | .nein => some .nichtGeregelt

/-- § 68 Abs 1 AbgEO nach dem Wortlaut. -/
def erstreckung : Verlauf → Option Erstreckung
  | .aufrecht => some .besteht
  | .karenz => some .besteht
  | .neuerlichGeltendAufrecht => some .besteht
  | .unterbrochen s e n => nachUnterbrechung s e n
  | .neuerlichGeltend s e n => nachUnterbrechung s e n

/-- Wie `erstreckung`, beim anderen Drittschuldner nach einer Unterbrechung jedoch `erlischt` (Lesart, **Analogie**): OGH 9 ObA 107/01b und
    9 Ob 9/18s zu § 299 Abs 1 EO, dessen Satz 2 gleich lautet (Identität des Drittschuldners). Beim selben Drittschuldner ändert die Funktion nichts,
    auch nicht bei mehr als einem Jahr (dazu keine Entscheidung gefunden). Den Ausschluss bei einem anderen Wesenskern (OGH RS0121035) prüft sie nicht. -/
def erstreckungNachRsp : Verlauf → Option Erstreckung
  | .unterbrochen false e n => (nachUnterbrechung false e n).map fun _ => .erlischt
  | .neuerlichGeltend false e n => (nachUnterbrechung false e n).map fun _ => .erlischt
  | v => erstreckung v

/-- Beispiele: Aufrechtes Arbeitsverhältnis und Karenz: Pfandrecht besteht; Unterbrechung vom 31. Dezember 2026 bis 1. Juli 2027 beim selben
    Dienstgeber: besteht; bei anderem Dienstgeber: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung erloschen. Muss der Anspruch bei
    aufrechtem Rechtsverhältnis neuerlich geltend gemacht werden, ist das keine Unterbrechung; sonst schon. -/
theorem erstreckung_beispiele :
    erstreckung .aufrecht = some .besteht ∧ erstreckung .karenz = some .besteht ∧
    erstreckung (.unterbrochen true ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩) = some .besteht ∧
    erstreckung (.unterbrochen false ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩) = some .nichtGeregelt ∧
    erstreckungNachRsp (.unterbrochen false ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩) = some .erlischt ∧
    erstreckungNachRsp (.neuerlichGeltend false ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩) = some .erlischt ∧
    erstreckungNachRsp (.neuerlichGeltend true ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩) = some .nichtGeregelt ∧
    erstreckung .neuerlichGeltendAufrecht = some .besteht ∧
    erstreckung (.neuerlichGeltend true ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩) = some .nichtGeregelt ∧
    erstreckung (.neuerlichGeltend true ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩) = some .besteht := by
  decide

/-- Grenzen: Ende am 31. Dezember 2026: Wiederbeginn am 31. Dezember 2027 (Jahrestag) erstreckt, am 1. Jänner 2028 offen (die Tage dazwischen sind
    genau das Jahr 2027), am 2. Jänner 2028 nicht geregelt, auch nach der Rechtsprechung. -/
theorem unterbrechung_grenze :
    erstreckung (.unterbrochen true ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩) = some .besteht ∧
    erstreckung (.unterbrochen true ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩) = some .offen ∧
    erstreckung (.unterbrochen true ⟨2026, 12, 31⟩ ⟨2028, 1, 2⟩) = some .nichtGeregelt ∧
    erstreckungNachRsp (.unterbrochen true ⟨2026, 12, 31⟩ ⟨2028, 1, 2⟩) = some .nichtGeregelt := by
  decide

/-- Befund (Schaltjahr): Ende am 28. Februar 2027, Wiederbeginn am 1. März 2028: Zwischen beiden Tagen liegt genau das Jahr vom 1. März 2027 bis
    29. Februar 2028, obwohl der Wiederbeginn zwei Tage nach dem Jahrestag liegt. Das Ergebnis ist offen; ein Tag später nicht geregelt. -/
theorem unterbrechung_schalttag :
    plusJahre ⟨2027, 2, 28⟩ 1 = ⟨2028, 2, 28⟩ ∧
    erstreckung (.unterbrochen true ⟨2027, 2, 28⟩ ⟨2028, 3, 1⟩) = some .offen ∧
    erstreckung (.unterbrochen true ⟨2027, 2, 28⟩ ⟨2028, 3, 2⟩) = some .nichtGeregelt := by
  decide

/-- Befund (Lesart, keine Verschiebung): Ende am 26. März 2027, der Jahrestag, 26. März 2028, ist ein Sonntag. Am Montag, 27. März, ist das
    Ergebnis wegen der Zählweise offen, am Dienstag, 28. März, nicht geregelt; nach der Gegenlesart mit Verschiebung wäre dieser Tag noch erfasst. -/
theorem unterbrechung_freier_tag :
    Grundlagen.Datum.wochentag ⟨2028, 3, 26⟩ = 6 ∧
    erstreckung (.unterbrochen true ⟨2027, 3, 26⟩ ⟨2028, 3, 26⟩) = some .besteht ∧
    erstreckung (.unterbrochen true ⟨2027, 3, 26⟩ ⟨2028, 3, 27⟩) = some .offen ∧
    erstreckung (.unterbrochen true ⟨2027, 3, 26⟩ ⟨2028, 3, 28⟩) = some .nichtGeregelt := by
  decide

/-- Ende am 28. Februar 2028 (Vortag des Schalttags): Der Jahrestag ist der 28. Februar 2029, der Tag danach, 1. März, ist offen; am 2. März
    nicht geregelt. -/
example : erstreckung (.unterbrochen true ⟨2028, 2, 28⟩ ⟨2029, 3, 1⟩) = some .offen ∧
    erstreckung (.unterbrochen true ⟨2028, 2, 28⟩ ⟨2029, 3, 2⟩) = some .nichtGeregelt := by
  decide

/-- Ende am Schalttag, 29. Februar 2028: bis 28. Februar 2029 wie am Jahrestag, am 1. März offen, am 2. März nicht geregelt. -/
example : erstreckung (.unterbrochen true ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩) = some .besteht ∧
    erstreckung (.unterbrochen true ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩) = some .offen ∧
    erstreckung (.unterbrochen true ⟨2028, 2, 29⟩ ⟨2029, 3, 2⟩) = some .nichtGeregelt := by
  decide

/-- Befund (§ 90a Abs 5): Für ein Ende bis zum 31. Dezember 2005 antwortet das Modell nicht: davor gilt die frühere Fassung, und ob das Ende am Tag des
    Inkrafttretens selbst schon darunter fällt, ist offen. Ebenso nicht bei einem Neubeginn vor dem Ende und bei einem Datum, das es nicht gibt. -/
theorem unterbrechung_ohne_antwort :
    erstreckung (.unterbrochen true ⟨2005, 12, 31⟩ ⟨2006, 3, 1⟩) = none ∧
    erstreckung (.unterbrochen true ⟨2006, 1, 1⟩ ⟨2006, 3, 1⟩) = some .besteht ∧
    erstreckung (.unterbrochen true ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩) = none ∧
    erstreckung (.neuerlichGeltend true ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩) = none ∧
    erstreckung (.unterbrochen true ⟨2026, 13, 1⟩ ⟨2027, 3, 1⟩) = none ∧
    erstreckung (.unterbrochen false ⟨2026, 3, 1⟩ ⟨2027, 2, 29⟩) = none ∧
    erstreckungNachRsp (.unterbrochen false ⟨2005, 12, 31⟩ ⟨2006, 3, 1⟩) = none := by
  decide

/-- Befund: Bei einem anderen Drittschuldner gibt § 68 Abs 1 für die Zeit nach einer Unterbrechung nie eine Erstreckung. -/
theorem anderer_drittschuldner_nie_besteht (e n : Datum) :
    erstreckung (.unterbrochen false e n) ≠ some .besteht ∧ erstreckung (.neuerlichGeltend false e n) ≠ some .besteht := by
  have h : nachUnterbrechung false e n ≠ some .besteht := by
    unfold nachUnterbrechung
    split
    · simp
    split
    · simp
    split <;> simp
  exact ⟨h, h⟩

/-- Befund: Der Wortlaut allein ergibt nie ein Erlöschen. -/
theorem erstreckung_nie_erlischt (v : Verlauf) : erstreckung v ≠ some .erlischt := by
  have h : ∀ s e n, nachUnterbrechung s e n ≠ some .erlischt := by
    intro s e n
    unfold nachUnterbrechung
    split
    · simp
    split
    · simp
    split
    · simp
    split
    · simp
    split <;> simp
  cases v <;> simp [erstreckung, h]

/-- Befund: Beim selben Drittschuldner ist das Ergebnis für jeden Neubeginn bis zum Jahrestag des Endes `besteht` (beide Daten gültig, Ende ab dem
    1. Jänner 2006); der Wesenskern der Leistung (OGH RS0121035) ist dabei nicht geprüft. -/
theorem bis_jahrestag_besteht (e n : Datum) (he : e.gueltig = true) (hn : n.gueltig = true) (h1 : ersterTag161.toTag ≤ e.toTag)
    (h2 : e.toTag ≤ n.toTag) (h3 : n.toTag ≤ (plusJahre e 1).toTag) : erstreckung (.unterbrochen true e n) = some .besteht := by
  simp [erstreckung, nachUnterbrechung, hoechstensEinJahr, he, hn, h3, Nat.not_lt.2 h1, Nat.not_lt.2 h2]

example : erstreckung (.unterbrochen true ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩) = some .besteht :=
  bis_jahrestag_besteht _ _ (by decide) (by decide) (by decide) (by decide) (by decide)

example : erstreckung (.unterbrochen false ⟨2026, 3, 15⟩ ⟨2026, 4, 1⟩) ≠ some .besteht :=
  (anderer_drittschuldner_nie_besteht _ _).1

/-! ## Drittschuldner: Erklärung, Anzeige, Haftung (§ 70), Überweisung (§ 71) -/

/-- Letzter Tag der Frist von vier Wochen, binnen der sich der Drittschuldner auf den Auftrag erklären soll (§ 70 Abs 1), ab Zustellung des
    Auftrags. -/
def erklaerungsfristEnde (k : Kalender) (zugestellt : Datum) : Tag := fristEndeWochen k zugestellt.toTag 4

/-- Grenze (§ 70 Abs 1): Auftrag zugestellt am Montag, 4. Jänner 2027: Die Frist endet am Montag, 1. Februar 2027; an diesem Tag ist die Erklärung
    noch rechtzeitig, am 2. Februar nicht mehr. -/
theorem erklaerung_grenze :
    erklaerungsfristEnde kalender2026 ⟨2027, 1, 4⟩ = tagNr 2027 2 1 ∧
    decide (tagNr 2027 2 1 ≤ erklaerungsfristEnde kalender2026 ⟨2027, 1, 4⟩) = true ∧
    decide (tagNr 2027 2 2 ≤ erklaerungsfristEnde kalender2026 ⟨2027, 1, 4⟩) = false := by
  decide

/-- Monat nach `d` (Jahr, Monat). -/
def folgemonat (d : Datum) : Nat × Nat := if d.monat = 12 then (d.jahr + 1, 1) else (d.jahr, d.monat + 1)

/-- Letzter Tag der Frist, innerhalb der der Drittschuldner die Beendigung des Rechtsverhältnisses anzeigen muss (§ 70 Abs 3): eine Woche nach dem
    Ende des Monats, der dem Monat der Beendigung folgt (Frist nach § 108 BAO ab dem letzten Tag dieses Folgemonats). -/
def beendigungMeldefristEnde (k : Kalender) (beendet : Datum) : Tag :=
  let fm := folgemonat beendet
  fristEndeWochen k (Datum.toTag ⟨fm.1, fm.2, tageImMonat fm.1 fm.2⟩) 1

/-- Beispiele (§ 70 Abs 3): Beendigung am 15. Oktober 2026: Folgemonat November, Ende 30. November (Montag), Frist bis Montag, 7. Dezember 2026. Beendigung
    am 10. Dezember 2026: Folgemonat Jänner 2027, Ende 31. Jänner (Sonntag), plus eine Woche: Sonntag, 7. Februar, verschoben auf Montag, 8. Februar 2027. -/
theorem beendigung_meldefrist_beispiele :
    beendigungMeldefristEnde kalender2026 ⟨2026, 10, 15⟩ = tagNr 2026 12 7 ∧
    beendigungMeldefristEnde kalender2026 ⟨2026, 12, 10⟩ = tagNr 2027 2 8 := by
  decide

/-- Die Obergrenze der Haftung des Drittschuldners bei Verletzung der Anzeigepflicht (§ 70 Abs 3 Satz 2): 1 000 Euro je Bezugsende, in Cent; höchstens
    der Schaden. -/
def haftungOberGrenze (bezugsenden schaden : Nat) : Nat := min schaden (bezugsenden * 100000)

/-- Grenze (§ 70 Abs 3): Bei zwei Bezugsenden (2 000,00 Euro) und einem Schaden von 2 000,00 Euro haftet der Drittschuldner voll, bei 2 000,01 Euro Schaden nur
    mit 2 000,00 Euro; bei einem Bezugsende nur mit 1 000,00 Euro. -/
theorem haftung_grenze :
    haftungOberGrenze 2 200000 = 200000 ∧ haftungOberGrenze 2 200001 = 200000 ∧ haftungOberGrenze 1 200000 = 100000 ∧
    haftungOberGrenze 3 150000 = 150000 := by
  decide

/-- Befund: Die Haftung übersteigt nie den Schaden und nie 1 000 Euro je Bezugsende. -/
theorem haftung_beschraenkt (b s : Nat) :
    haftungOberGrenze b s ≤ s ∧ haftungOberGrenze b s ≤ b * 100000 := by
  unfold haftungOberGrenze
  omega

/-- § 71 Abs 1 Satz 2 AbgEO: Erging ein Auftrag nach § 70 an den Drittschuldner, wird mit der Überweisung bis zum Ablauf der Äußerungsfrist gewartet:
    frühester Tag der Überweisung ist der Tag nach dem Endtag der Frist; ohne Auftrag gibt es keine Wartezeit. -/
def ueberweisungFruehestens (k : Kalender) (auftragZugestellt : Option Datum) (pfaendung : Tag) : Tag :=
  match auftragZugestellt with
  | some z => max pfaendung (erklaerungsfristEnde k z + 1)
  | none => pfaendung

/-- Beispiele: Pfändung am 4. Jänner 2027, Auftrag am selben Tag zugestellt: Überweisung frühestens am 2. Februar 2027; ohne Auftrag sofort. -/
theorem ueberweisung_wartet :
    ueberweisungFruehestens kalender2026 (some ⟨2027, 1, 4⟩) (tagNr 2027 1 4) = tagNr 2027 2 2 ∧
    ueberweisungFruehestens kalender2026 none (tagNr 2027 1 4) = tagNr 2027 1 4 := by
  decide

end AustrianLawLean.AbgEO.Forderungen
