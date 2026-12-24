import AustrianLawLean.StVG.ArbeitsverguetungAnspruch
import AustrianLawLean.StVG.Briefverkehr

/-!
# Pakete, Geldsendungen und Besuche (§§ 91, 93, 94 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 91 (`NOR40114284`), § 94 (`NOR12037124`) und § 93 (`NOR12037123`).
§ 91 in der gelesenen Fassung gilt seit 1. Jänner 2010 (BGBl I 142/2009, § 181 Abs 19).
**Ab wann:** Die Regeln ohne Stichtag folgen dem gelesenen heutigen Wortlaut: §§ 93 und 94 Abs 1, 3 und 4 in der Fassung seit 1. Jänner 1994 (§ 181 Abs 4), § 91 Abs 1 und 5 seit 1. Jänner 2010; ältere Fassungen sind nicht modelliert.

Zitate:
* **§ 91 StVG:**
  * § 91 Abs 1 Satz 1: „Pakete, die für einen Strafgefangenen einlangen, sind in seiner Gegenwart zu öffnen.“
  * § 91 Abs 1 Satz 2: „Die darin enthaltenen Gegenstände sind dem Strafgefangenen auszufolgen, wenn ihm nach den Bestimmungen dieses Bundesgesetzes ihr Besitz gestattet wird.“
  * § 91 Abs 1 Satz 3: „Andernfalls ist damit nach der Vorschrift des § 41 zu verfahren.“
  * § 91 Abs 2 Satz 1: „Die Sendung von Nahrungs- und Genussmitteln im Paketweg ist nicht zulässig.“
  * § 91 Abs 2 Satz 2: „Strafgefangene sind jedoch berechtigt, einmal im Vierteljahr Eigengeld bis zum Ausmaß von 50 vH des Höchstmaßes einer außerordentlichen Arbeitsvergütung (§ 53 Abs. 1 erster Satz) für den Bezug von Nahrungs- und Genussmitteln zu verwenden.“
  * § 91 Abs 5: „Mit Geldsendungen und Erlägen ist nach der Vorschrift des § 41 zu verfahren.“
* **§ 94 StVG:**
  * § 94 Abs 1 Satz 1: „Außer in den Fällen des § 93 Abs. 2 sind Besuche nur während der Besuchszeiten zu gestatten.“
  * § 94 Abs 1 Satz 2: „Diese sind vom Anstaltsleiter an mindestens vier Wochentagen, davon wenigstens einmal am Abend oder am Wochenende, festzusetzen; auf Besucher, die berufstätig sind oder eine weite Anreise haben, ist hiebei Rücksicht zu nehmen.“
  * § 94 Abs 1 Satz 3: „Die Besuche haben in den dafür vorgesehenen Besuchsräumen oder, wenn es die Witterung gestattet, innerhalb dafür vorgesehener Teile des Anstaltsbereiches im Freien stattzufinden.“
  * § 94 Abs 1 Satz 4: „Soweit ein Mißbrauch nicht zu besorgen ist, kann der Anstaltsleiter, insbesondere bei Besuchen von Angehörigen, ein Unterbleiben der Überwachung des Gespräches oder andere Lockerungen der Besuchsgestaltung bewilligen.“
  * § 94 Abs 1 Satz 5: „Bei bettlägerigen oder ihrer Krankheit wegen abgesonderten Strafgefangenen hat der Anstaltsleiter nach Anhörung des Anstaltsarztes Besuche im Krankenraum zu gestatten, es sei denn, daß davon eine Gefährdung der Sicherheit und Ordnung in der Anstalt oder der Gesundheit des Strafgefangenen, des Besuchers oder dritter Personen zu besorgen wäre.“
  * § 94 Abs 2 Satz 1: „Die Besucher haben sich, wenn sie nicht bekannt sind, über ihre Person auszuweisen.“
  * § 94 Abs 2 Satz 2: „Sie sind in kurzen und einfachen Worten darüber zu belehren, wie sie sich beim Besuche zu verhalten haben.“
  * § 94 Abs 3 Satz 1: „Die Besucher haben sich so zu verhalten, daß die Zwecke des Strafvollzuges nicht gefährdet werden und der Anstand nicht verletzt wird.“
  * § 94 Abs 3 Satz 2: „Die Besucher und die Strafgefangenen dürfen einander keine Gegenstände übergeben.“
  * § 94 Abs 4 Satz 1: „Soweit nicht nach den Bestimmungen dieses Bundesgesetzes eine Überwachung des Inhalts des Gespräches zwischen dem Strafgefangenen und dem Besucher zu unterbleiben hat, ist das Gespräch verständlich, in deutscher Sprache und auch sonst so zu führen, daß es leicht überwacht werden kann.“
  * § 94 Abs 4 Satz 2: „Angehörige einer inländischen sprachlichen Minderheit sind zum Gebrauch ihrer Sprache berechtigt.“
  * § 94 Abs 4 Satz 3: „Ist ein Strafgefangener der deutschen Sprache nicht hinreichend mächtig, so ist der Gebrauch einer Fremdsprache zulässig; dies gilt, soweit keine Bedenken bestehen, auch dann, wenn der Besucher der deutschen Sprache nicht hinreichend mächtig ist.“
* **§ 93 StVG:**
  * § 93 Abs 1 Satz 1: „Strafgefangene dürfen Besuche innerhalb der festgesetzten Besuchszeiten so oft und in dem zeitlichen Ausmaß empfangen, als deren Abwicklung mit vertretbarem Aufwand gewährleistet werden kann.“
  * § 93 Abs 1 Satz 2: „Es darf ihnen nicht verwehrt werden, jede Woche wenigstens einen Besuch in der Dauer von mindestens einer halben Stunde zu empfangen; wenigstens einmal innerhalb von sechs Wochen ist die Besuchsdauer auf mindestens eine Stunde zu verlängern.“
  * § 93 Abs 1 Satz 3: „Erhält ein Strafgefangener selten Besuch oder hat ein Besucher einen langen Anreiseweg, so ist die Besuchsdauer jedenfalls angemessen zu verlängern.“
  * § 93 Abs 2 Satz 1: „Zur Regelung wichtiger persönlicher, wirtschaftlicher oder rechtlicher Angelegenheiten, die weder schriftlich erledigt noch bis zur Entlassung aufgeschoben werden können, sowie zur Aufrechterhaltung familiärer und sonstiger persönlicher Bindungen ist den Strafgefangenen in geeigneten Räumlichkeiten Gelegenheit zum Empfang von Besuchen in hiefür angemessener Häufigkeit und Dauer, erforderlichenfalls auch außerhalb der Besuchszeiten, zu geben.“
  * § 93 Abs 2 Satz 2: „Auf eine Überwachung solcher Besuche kann, soweit keine Bedenken bestehen, verzichtet werden.“
  * § 93 Abs 3 Satz 1: „Besucher, die das 14. Lebensjahr noch nicht vollendet haben, sind nur in Begleitung Erwachsener zum Besuch zuzulassen.“
  * § 93 Abs 3 Satz 2: „Mehr als drei Besucher sollen nicht gleichzeitig zum Besuch eines Strafgefangenen zugelassen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (höchstens 30 je Bestimmung: 0), VwGH (nur Rechtssätze: § 91 9, § 93 13, § 94 12) und VfGH (§ 91 5, § 93 0, § 94 1).
* **§ 91 (frühere Fassung):** VwGH 2005/06/0043, 97/20/0597, 98/20/0209 (zweiter Rechtssatz) und VfGH B374/99, V72/98, V43/98, V144/97 betreffen den aufgehobenen Abs 3 (Paketausschluss und Ausnahmen).
* **§ 94 Abs 1 Satz 4, VwGH 98/20/0209 (erster Rechtssatz):** betrifft den so genannten ‚Tischbesuch‘; er gibt kein subjektives Recht.
* **§ 93 Abs 2, VwGH 2005/06/0034:** Weder § 93 noch § 94 geben einen Anspruch auf Räume für Intimkontakte; das Besuchsrecht ist durch die genannten Voraussetzungen begrenzt.
* **§ 93, VwGH 96/20/0726 und 98/20/0176:** Das Besuchsrecht ist durch die Voraussetzungen begrenzt; die Art des Besuchsraums allein ist keine Verweigerung.
* **§ 93 Abs 2, VwGH 2009/06/0132:** Kein Anspruch auf Überstellung in eine andere Anstalt für einen Familienbesuch.
* **§ 93 Abs 2, VwGH 95/20/0538:** Familienbesuche in der Anstalt genügen dem Recht auf Achtung des Familienlebens; kein Besuch in einer Wohnung außerhalb.
* **§ 94 Abs 3, VfGH B867/96:** Das Verbot der Übergabe von Gegenständen ist verfassungsrechtlich unbedenklich.
* **§ 94, VwGH 85/01/0028:** Gespräche dürfen auch aufgezeichnet werden.
* **§ 94, VwGH 92/01/0344 (älter):** Intimkontakte schließe § 94 Abs 3 aus; VwGH 2005/06/0034 sagt, sie seien nicht gesetzlich ausgeschlossen.

## Spannungen

**Wortlautfragen:**
* § 91 Abs 2 Satz 2: ‚bis zum Ausmaß von 50 vH des Höchstmaßes‘: das Höchstmaß hat eine Rundungsspanne, die hier weitergegeben wird.
* § 96 Abs 1 lässt Besuche öffentlicher Stellen, Betreuungsstellen und Rechtsbeistände ‚auch außerhalb der im § 93 Abs. 1 genannten Zeitabstände während der Amtsstunden‘ zu; ob sie auch außerhalb der Besuchszeiten des § 94 stattfinden, sagt § 94 Abs 1 Satz 1 nicht; `besuchAusserhalbDerZeiten` rechnet § 96 nicht; das Modul `StVG.BesuchsueberwachungTelefonie` rechnet dazu beide Lesarten (`besuchGeschuetzterStelleZurZeit`, außerhalb der Besuchszeiten ‚offen‘).
* § 93 Abs 1 Satz 2: ‚wenigstens einmal innerhalb von sechs Wochen‘ wird als laufender Zeitraum gelesen: nach fünf Wochen ohne einstündigen Besuch ist die sechste eine Stunde.

## Befunde

* **Kein Essen per Paket (`stvgPaketGrenzen`):** Nahrungs- und Genussmittel dürfen nicht im Paket geschickt werden; dafür darf einmal im Vierteljahr Eigengeld verwendet werden.
* **Mindestbesuch (`stvgBesuchsdauerGrenzen`):** Eine halbe Stunde jede Woche, und innerhalb von sechs Wochen einmal eine Stunde.

**Annahmen:** ‚Vertretbarer Aufwand‘, die Bedenken und ‚angemessen‘ sind Wertungen.

## Nicht modelliert

* @nicht-modelliert p91/abs2/satz3: aufgehobene Absätze
* @nicht-modelliert p91/abs1/satz1: Öffnen in Gegenwart des Gefangenen; einzige Voraussetzung ist das Einlangen, nichts zu berechnen
* @nicht-modelliert p91/abs5: Verweis auf § 41 für Geldsendungen und Erläge, nichts zu berechnen
* @nicht-modelliert p94/abs2/satz2: Belehrung trifft jeden Besucher ohne Voraussetzung
* @nicht-modelliert p93/abs1/satz1: Besuche so oft, wie mit vertretbarem Aufwand möglich; kein bestimmtes Maß

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 93, 94 StVG (Pakete, Geld, Besuche), VwGH 2005/06/0034, VfGH B867/96 | `stvgPaketGrenzen`, `stvgBesuchsdauerGrenzen`, `stvgBesuchsregelnGrenzen`

namespace AustrianLawLean.StVG.PaketeUndBesuche

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.ArbeitsverguetungAnspruch (hoechstmass bisZurSpanne)

/-! ## § 91: Pakete und Geld -/

/-- Was mit dem Inhalt geschieht. -/
inductive Paketinhalt where
  | ausfolgen
  /-- Nach der Vorschrift des § 41. -/
  | nachParagraph41
  | offen
  deriving DecidableEq, Repr

/-- § 91 Abs 1 Satz 2 und 3: Gestattete Gegenstände werden ausgefolgt, andere nach § 41 behandelt.
@key p91/abs1/satz2
@key p91/abs1/satz3 -/
def paketinhalt (besitzGestattet : Wertung) : Paketinhalt :=
  match besitzGestattet with
  | .ja => .ausfolgen
  | .nein => .nachParagraph41
  | .offen => .offen

/-- § 91 Abs 2 Satz 1: Nahrungs- und Genussmittel im Paketweg sind nicht zulässig; vor 2010 nicht beantwortet.
@key p91/abs2/satz1 -/
def nahrungPerPaketZulaessig (tag : Datum) (nahrungsOderGenussmittel : Bool) : Folge :=
  if !seit ⟨2010, 1, 1⟩ tag then .offen else if nahrungsOderGenussmittel then .ausgeschlossen else .nichtGeregelt

/-- § 91 Abs 2 Satz 2: Einmal im Vierteljahr Eigengeld bis 50 vH des Höchstmaßes der außerordentlichen Arbeitsvergütung für Nahrungs- und Genussmittel. Arbeitsstunden und Versicherungsanteil gehen in das Höchstmaß ein (§ 53).
Das Höchstmaß gibt es erst ab 1. Juli 2026, davor keine Antwort.
@key p91/abs2/satz2 -/
def eigengeldFuerNahrung (tag : Datum) (arbeitsstundenImMonat alvAnteilCent betragCent : Nat) (imVierteljahrSchonBenuetzt : Bool) : Folge :=
  match hoechstmass tag arbeitsstundenImMonat alvAnteilCent with
  | none => .offen
  | some s => Folge.wenn (Wertung.und (Wertung.ofBool (!imVierteljahrSchonBenuetzt)) (bisZurSpanne (betragCent * 2) s))

/-! ## § 93: Besuchsrecht -/

/-- § 93 Abs 1 Satz 2: Mindestdauer in Minuten des Besuchs, den man in dieser Woche nicht verwehren darf: eine halbe Stunde, nach fünf Wochen ohne einstündigen Besuch eine Stunde.
@key p93/abs1/satz2 -/
def mindestbesuchsdauerMinuten (wochenOhneEinstuendigenBesuch : Nat) : Nat := if 5 ≤ wochenOhneEinstuendigenBesuch then 60 else 30

/-- § 93 Abs 1 Satz 2: Ein Besuch von höchstens dieser Dauer in der Woche darf nicht verwehrt werden. -/
def verwehrenZulaessig (schonBesuchInDieserWoche : Bool) (wochenOhneEinstuendigenBesuch verlangteMinuten : Nat) : Folge :=
  if !schonBesuchInDieserWoche && verlangteMinuten ≤ mindestbesuchsdauerMinuten wochenOhneEinstuendigenBesuch then .ausgeschlossen
  else .nichtGeregelt

/-- § 93 Abs 1 Satz 3: Bei seltenem Besuch oder langem Anreiseweg ist die Besuchsdauer jedenfalls angemessen zu verlängern.
@key p93/abs1/satz3 -/
def angemessenVerlaengern (seltenBesuch langerAnreiseweg : Wertung) : Folge := Folge.wenn (Wertung.oder seltenBesuch langerAnreiseweg)

/-- § 93 Abs 2 Satz 1: Gelegenheit zu Besuchen in geeigneten Räumen, erforderlichenfalls außerhalb der Besuchszeiten, zur Regelung wichtiger Angelegenheiten, die weder schriftlich erledigt noch aufgeschoben werden können, oder zur Pflege der Bindungen.
@key p93/abs2/satz1 -/
def besuchNachAbs2 (wichtigeAngelegenheit nichtSchriftlichUndNichtAufschiebbar pflegeDerBindungen : Wertung) : Folge :=
  Folge.wenn (Wertung.oder (Wertung.und wichtigeAngelegenheit nichtSchriftlichUndNichtAufschiebbar) pflegeDerBindungen)

/-- § 93 Abs 2 Satz 2: Auf die Überwachung solcher Besuche kann verzichtet werden, soweit keine Bedenken bestehen.
@key p93/abs2/satz2 -/
def ueberwachungsverzicht (besuchNachAbs2Satz1 : Bool) (keineBedenken : Wertung) : Folge :=
  Folge.nurWenn (Wertung.und (Wertung.ofBool besuchNachAbs2Satz1) keineBedenken)

/-- § 93 Abs 3 Satz 1: Wer jünger als 14 ist, nur in Begleitung Erwachsener.
@key p93/abs3/satz1 -/
def besucherZulassen (alter : Nat) (inBegleitungErwachsener : Bool) : Folge :=
  if alter < 14 && !inBegleitungErwachsener then .ausgeschlossen else .nichtGeregelt

/-- § 93 Abs 3 Satz 2: Mehr als drei Besucher sollen nicht gleichzeitig zugelassen werden; die Soll-Regel schließt nichts zwingend aus.
@key p93/abs3/satz2 -/
def mehrBesucherAlsDerSollwert (anzahl : Nat) : Bool := decide (3 < anzahl)

/-! ## § 94: Besuchszeiten, Räume, Verhalten -/

/-- § 94 Abs 1 Satz 1: Außerhalb der Besuchszeiten nur in den Fällen des § 93 Abs 2 (und des § 85 Abs 4 für den Seelsorger).
@key p94/abs1/satz1 -/
def besuchAusserhalbDerZeiten (fallDesParagraph93Abs2 seelsorgerNachParagraph85Abs4 : Bool) : Folge :=
  Folge.nurWenn (Wertung.ofBool (fallDesParagraph93Abs2 || seelsorgerNachParagraph85Abs4))

/-- § 94 Abs 1 Satz 2: Mindestens vier Wochentage, wenigstens einmal am Abend oder am Wochenende. Die Rücksicht auf Berufstätige und weite Anreise ist nicht gerechnet.
@key p94/abs1/satz2 -/
def besuchszeitenAusreichend (wochentageMitBesuchszeit abendOderWochenendTermine : Nat) : Bool :=
  decide (4 ≤ wochentageMitBesuchszeit) && decide (1 ≤ abendOderWochenendTermine)

/-- § 94 Abs 1 Satz 3: Besuchsräume oder, bei passender Witterung, dafür vorgesehene Teile im Freien.
@key p94/abs1/satz3 -/
def besuchsortZulaessig (besuchsraum vorgesehenerFreiraum : Bool) (witterungGestattet : Wertung) : Folge :=
  if besuchsraum then .nichtAusgeschlossen
  else Folge.nurWenn (Wertung.und (Wertung.ofBool vorgesehenerFreiraum) witterungGestattet)

/-- § 94 Abs 1 Satz 4: Lockerungen, soweit ein Mißbrauch nicht zu besorgen ist; das Ermessen bleibt.
@key p94/abs1/satz4 -/
def lockerungBewilligbar (missbrauchZuBesorgen : Wertung) : Folge := Folge.nurWenn (Wertung.nicht missbrauchZuBesorgen)

/-- § 94 Abs 1 Satz 5: Verfahrensschritt vor der Gestattung: Bei bettlägerigen oder abgesonderten Gefangenen ist der Anstaltsarzt zu hören. -/
def anstaltsarztVorherHoeren (bettlaegerigOderAbgesondert : Bool) : Folge := Folge.wenn (Wertung.ofBool bettlaegerigOderAbgesondert)

/-- § 94 Abs 1 Satz 5: Bei bettlägerigen oder abgesonderten Gefangenen sind Besuche im Krankenraum zu gestatten, außer eine Gefährdung ist zu besorgen. Die Anhörung des Anstaltsarztes ist ein Verfahrensschritt davor:
Fehlt sie noch, wird die Pflicht nicht verneint, sondern bleibt ‚offen‘.
@key p94/abs1/satz5 -/
def besuchImKrankenraum (bettlaegerigOderAbgesondert anstaltsarztGehoert : Bool) (gefaehrdungZuBesorgen : Wertung) : Folge :=
  match Folge.wenn (Wertung.und (Wertung.ofBool bettlaegerigOderAbgesondert) (Wertung.nicht gefaehrdungZuBesorgen)) with
  | .besteht => if anstaltsarztGehoert then .besteht else .offen
  | f => f

/-- § 94 Abs 2 Satz 1: Unbekannte Besucher müssen sich ausweisen.
@key p94/abs2/satz1 -/
def ausweispflicht (besucherBekannt : Bool) : Folge := Folge.wenn (Wertung.ofBool (!besucherBekannt))

/-- § 94 Abs 3 Satz 1: Besucher dürfen die Vollzugszwecke nicht gefährden und den Anstand nicht verletzen.
@key p94/abs3/satz1 -/
def verhaltenZulaessig (gefaehrdetVollzugszwecke verletztAnstand : Wertung) : Folge :=
  Folge.wenn (Wertung.nicht (Wertung.oder gefaehrdetVollzugszwecke verletztAnstand))

/-- § 94 Abs 3 Satz 2: Besucher und Gefangene dürfen einander keine Gegenstände übergeben; das Verbot gilt immer für diese Handlung, zu anderen Handlungen sagt der Satz nichts.
@key p94/abs3/satz2 -/
def uebergabeZulaessig (handlungIstGegenstandsuebergabe : Bool) : Folge :=
  if handlungIstGegenstandsuebergabe then .ausgeschlossen else .nichtGeregelt

/-- § 94 Abs 4: Soweit die Überwachung des Inhalts nicht zu unterbleiben hat, muss das Gespräch verständlich und leicht zu überwachen sein und in deutscher Sprache geführt werden, außer eine Minderheitensprache oder eine nach Satz 3 zulässige Fremdsprache (`Briefverkehr.fremdspracheZulaessig`) wird gebraucht.
@key p94/abs4/satz1
@key p94/abs4/satz2
@key p94/abs4/satz3 -/
def gespraechZulaessig (ueberwachungZuUnterbleiben : Bool) (verstaendlich leichtUeberwachbar : Wertung) (inDeutsch angehoerigerMinderheitInSeinerSprache : Bool)
    (fremdsprache : Folge) : Folge :=
  if ueberwachungZuUnterbleiben then .nichtGeregelt
  else
    let sprache : Wertung :=
      if inDeutsch || angehoerigerMinderheitInSeinerSprache then .ja
      else match fremdsprache with
        | .besteht => .ja
        | .ausgeschlossen => .nein
        | _ => .offen
    Folge.nurWenn (Wertung.und verstaendlich (Wertung.und leichtUeberwachbar sprache))

/-! ## Grenzfälle -/

/-- § 91: Pakete, Nahrung, Eigengeld auf den Cent. -/
theorem stvgPaketGrenzen :
    paketinhalt .ja = .ausfolgen ∧ paketinhalt .nein = .nachParagraph41 ∧ paketinhalt .offen = .offen
      ∧ nahrungPerPaketZulaessig ⟨2009, 12, 31⟩ true = .offen ∧ nahrungPerPaketZulaessig ⟨2010, 1, 1⟩ true = .ausgeschlossen
      ∧ nahrungPerPaketZulaessig ⟨2026, 12, 23⟩ false = .nichtGeregelt
      ∧ eigengeldFuerNahrung ⟨2026, 6, 30⟩ 160 0 100 false = .offen ∧ eigengeldFuerNahrung ⟨2026, 7, 1⟩ 160 0 1 false = .besteht
      ∧ eigengeldFuerNahrung ⟨2026, 7, 1⟩ 160 0 1 true = .ausgeschlossen ∧ eigengeldFuerNahrung ⟨2026, 7, 1⟩ 160 0 10000000 false = .ausgeschlossen
      ∧ eigengeldFuerNahrung ⟨2026, 7, 1⟩ 160 0 23360 false = .besteht ∧ eigengeldFuerNahrung ⟨2026, 7, 1⟩ 160 0 23361 false = .ausgeschlossen := by decide +kernel

/-- § 93 Abs 1: halbe Stunde, sechs Wochen, mehr. -/
theorem stvgBesuchsdauerGrenzen :
    mindestbesuchsdauerMinuten 4 = 30 ∧ mindestbesuchsdauerMinuten 5 = 60
      ∧ verwehrenZulaessig false 0 30 = .ausgeschlossen ∧ verwehrenZulaessig false 0 31 = .nichtGeregelt
      ∧ verwehrenZulaessig false 5 60 = .ausgeschlossen ∧ verwehrenZulaessig true 0 30 = .nichtGeregelt
      ∧ angemessenVerlaengern .ja .nein = .besteht ∧ angemessenVerlaengern .nein .ja = .besteht ∧ angemessenVerlaengern .nein .nein = .ausgeschlossen := by decide

/-- §§ 93, 94: Abs 2, Kinder, Zeiten, Räume, Verhalten. -/
theorem stvgBesuchsregelnGrenzen :
    besuchNachAbs2 .ja .ja .nein = .besteht ∧ besuchNachAbs2 .ja .nein .nein = .ausgeschlossen ∧ besuchNachAbs2 .nein .nein .ja = .besteht
      ∧ ueberwachungsverzicht true .ja = .nichtAusgeschlossen ∧ ueberwachungsverzicht true .nein = .ausgeschlossen ∧ ueberwachungsverzicht false .ja = .ausgeschlossen
      ∧ besucherZulassen 13 false = .ausgeschlossen ∧ besucherZulassen 14 false = .nichtGeregelt ∧ besucherZulassen 13 true = .nichtGeregelt
      ∧ mehrBesucherAlsDerSollwert 3 = false ∧ mehrBesucherAlsDerSollwert 4 = true
      ∧ besuchAusserhalbDerZeiten true false = .nichtAusgeschlossen ∧ besuchAusserhalbDerZeiten false true = .nichtAusgeschlossen
      ∧ besuchAusserhalbDerZeiten false false = .ausgeschlossen
      ∧ besuchszeitenAusreichend 4 1 = true ∧ besuchszeitenAusreichend 3 1 = false ∧ besuchszeitenAusreichend 4 0 = false
      ∧ besuchsortZulaessig true false .nein = .nichtAusgeschlossen ∧ besuchsortZulaessig false true .ja = .nichtAusgeschlossen
      ∧ besuchsortZulaessig false true .nein = .ausgeschlossen ∧ besuchsortZulaessig false false .ja = .ausgeschlossen
      ∧ lockerungBewilligbar .nein = .nichtAusgeschlossen ∧ lockerungBewilligbar .ja = .ausgeschlossen
      ∧ besuchImKrankenraum true true .nein = .besteht ∧ besuchImKrankenraum true false .nein = .offen
      ∧ besuchImKrankenraum false true .nein = .ausgeschlossen ∧ besuchImKrankenraum true true .ja = .ausgeschlossen
      ∧ besuchImKrankenraum true false .ja = .ausgeschlossen ∧ besuchImKrankenraum true true .offen = .offen
      ∧ anstaltsarztVorherHoeren true = .besteht ∧ anstaltsarztVorherHoeren false = .ausgeschlossen
      ∧ ausweispflicht false = .besteht ∧ ausweispflicht true = .ausgeschlossen
      ∧ verhaltenZulaessig .nein .nein = .besteht ∧ verhaltenZulaessig .ja .nein = .ausgeschlossen ∧ verhaltenZulaessig .nein .ja = .ausgeschlossen
      ∧ uebergabeZulaessig true = .ausgeschlossen ∧ uebergabeZulaessig false = .nichtGeregelt
      ∧ gespraechZulaessig true .ja .ja true false .ausgeschlossen = .nichtGeregelt
      ∧ gespraechZulaessig false .ja .ja true false .ausgeschlossen = .nichtAusgeschlossen
      ∧ gespraechZulaessig false .ja .ja false true .ausgeschlossen = .nichtAusgeschlossen
      ∧ gespraechZulaessig false .ja .ja false false .besteht = .nichtAusgeschlossen
      ∧ gespraechZulaessig false .ja .ja false false .ausgeschlossen = .ausgeschlossen
      ∧ gespraechZulaessig false .nein .ja true false .ausgeschlossen = .ausgeschlossen
      ∧ gespraechZulaessig false .ja .nein true false .ausgeschlossen = .ausgeschlossen
      ∧ gespraechZulaessig false .ja .nein false true .ausgeschlossen = .ausgeschlossen
      ∧ gespraechZulaessig false .ja .ja false false .offen = .offen := by decide

end AustrianLawLean.StVG.PaketeUndBesuche
