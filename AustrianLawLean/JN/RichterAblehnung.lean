import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Geltung
import AustrianLawLean.JN.Instanzenzug
import AustrianLawLean.ZPO.Revisionsrekurs526

/-!
# Ausschließung und Ablehnung (§§ 19 bis 27 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 19 (`NOR12020795`), § 20 (`NOR40192656`), § 21 (`NOR12020797`), § 22 (`NOR12020798`), § 23 (`NOR12020799`), § 24 (`NOR12020800`), § 25 (`NOR12020801`), § 26 (`NOR12020802`), § 27 (`NOR12020803`). § 20 bis 30. Juni 2018 in den Fassungen
`NOR40112803` (ab 1. Jänner 2010), `NOR40105032` (ab 1. April 2009) und `NOR12020796`.

Zitate:
* **§ 19 JN:**
  * § 19 Satz 1: „Ein Richter kann in bürgerlichen Rechtssachen abgelehnt werden:“
  * § 19 Z 1: „weil er im gegebenen Falle nach dem Gesetze von der Ausübung richterlicher Geschäfte ausgeschlossen ist;“
  * § 19 Z 2: „weil ein zureichender Grund vorliegt, seine Unbefangenheit in Zweifel zu ziehen.“
* **§ 20 JN:**
  * § 20 Abs 1 Satz 1: „Richter sind von der Ausübung des Richteramtes in bürgerlichen Rechtssachen ausgeschlossen:“
  * § 20 Abs 1 Z 1: „in Sachen, in welchen sie selbst Partei sind, oder in Ansehung deren sie zu einer der Parteien in dem Verhältnisse eines Mitberechtigten, Mitverpflichteten oder Regresspflichtigen stehen;“
  * § 20 Abs 1 Z 2: „in Sachen ihrer Ehegatten, ihrer eingetragenen Partner oder solcher Personen, welche mit ihnen in gerader Linie verwandt oder verschwägert sind, oder mit welchen sie in der Seitenlinie bis zum vierten Grade verwandt oder im zweiten Grade verschwägert sind sowie in Sachen ihrer Lebensgefährten oder solcher Personen, die mit diesen in gerader Linie oder in der Seitenlinie bis zum zweiten Grad verwandt sind;“
  * § 20 Abs 1 Z 3: „in Sachen ihrer Wahl- oder Pflegeeltern, Wahl- oder Pflegekinder und in Sachen der von ihnen vertretenen schutzberechtigten Personen;“
  * § 20 Abs 1 Z 4: „in Sachen, in welchen sie als Bevollmächtigte einer der Parteien bestellt waren oder noch bestellt sind;“
  * § 20 Abs 1 Z 5: „in Sachen, in welchen sie bei einem untergeordneten Gerichte an der Erlassung des angefochtenen Urtheiles oder Beschlusses theilgenommen haben.“
  * § 20 Abs 2: „Der Richter ist in den unter Abs. 1 Z 2 und 3 angegebenen Fällen mit Rücksicht auf die dort bezeichneten Personen auch dann ausgeschlossen, wenn das Naheverhältnis zu diesen Personen nicht mehr besteht.“
* **§ 21 JN:**
  * § 21 Abs 1: „Das Ablehnungsrecht kann von jeder Partei ausgeübt werden, gleichviel ob nach Beschaffenheit der Verhältnisse die ablehnende Partei oder deren Gegner gefährdet erscheint.“
  * § 21 Abs 2: „Eine Partei kann einen Richter wegen Besorgnis der Befangenheit nicht mehr ablehnen, wenn sie sich bei demselben, ohne den ihr bekannten Ablehnungsgrund geltend zu machen, in eine Verhandlung eingelassen oder Anträge gestellt hat.“
* **§ 22 JN:**
  * § 22 Abs 1 Satz 1: „Die Ablehnung ist bei dem Gerichte, welchem der abzulehnende Richter angehört, mittels Schriftsatzes oder mündlich zu Protokoll zu erklären.“
  * § 22 Abs 1 Satz 2: „Dabei sind zugleich die Umstände genau anzugeben, welche die Ablehnung begründen.“
  * § 22 Abs 2: „Über eine solche Erklärung hat sich der abgelehnte Richter zu äußern.“
  * § 22 Abs 3 Satz 1: „Die wegen Besorgnis der Befangenheit ablehnende Partei hat die vom Richter bestrittenen Ablehnungsgründe glaubhaft zu machen.“
  * § 22 Abs 3 Satz 2: „Wird ein Richter wegen Besorgnis der Befangenheit abgelehnt, bei welchem die Partei vor der Ablehnung sich bereits in eine Verhandlung eingelassen oder Anträge gestellt hat, so ist von der Partei auch glaubhaft zu machen, dass der Ablehnungsgrund erst später entstanden oder ihr erst später bekannt geworden ist.“
  * § 22 Abs 4: „Von der Partei behauptete Ausschließungsgründe sind stets von amtswegen festzustellen.“
* **§ 23 JN:**
  * § 23: „Über die Ablehnung entscheidet, falls der abgelehnte Richter einem Bezirksgerichte angehört, der Vorsteher des Bezirksgerichtes und, wenn dieser selbst, allein oder mit andern Richtern des Bezirksgerichtes, abgelehnt wird, das vorgesetzte Landes- oder Handelsgericht, falls der abgelehnte Richter einem Gerichtshofe angehört, dieser Gerichtshof und, wenn dieser durch das Ausscheiden des abgelehnten Richters beschlußunfähig werden sollte, der zunächst übergeordnete Gerichtshof.“
* **§ 24 JN:**
  * § 24 Abs 1: „Über die Ablehnung wird ohne mündliche Verhandlung durch Beschluß entschieden, doch können vor der Beschlußfassung alle zur Aufklärung nötig erscheinenden Erhebungen und Einvernehmungen angeordnet werden.“
  * § 24 Abs 2: „Gegen die Stattgebung der Ablehnung findet kein Rechtsmittel, gegen die Zurückweisung der Rekurs an das zunächst übergeordnete Gericht statt.“
* **§ 25 JN:**
  * § 25 Satz 1: „Ein abgelehnter Richter hat bis zur rechtskräftigen Erledigung des Ablehnungsantrages alle Handlungen vorzunehmen, die keinen Aufschub gestatten; er hat ferner, wenn die Ablehnung offenbar unbegründet ist und die Absicht vermuten läßt, den Prozeß zu verschleppen, auch eine begonnene Verhandlung fortzusetzen, darf jedoch die Endentscheidung vor rechtskräftiger Zurückweisung der Ablehnung nicht fällen (§ 415 Z P. O.).“
  * § 25 Satz 2: „Wird der Ablehnung stattgegeben, so sind die vom abgelehnten Richter vorgenommenen Prozeßhandlungen nichtig und, soweit erforderlich, aufzuheben.“
* **§ 26 JN:**
  * § 26 Abs 1: „Die Vorschriften über die Ablehnung von Richtern finden auch auf Schriftführer, Angestellte der Gerichtskanzlei und Vollstreckungsbeamte, sofern sie als Zustellungs-, Beurkundungs- oder Vollstreckungsorgane einschreiten, mit der Maßgabe Anwendung, dass zur Entscheidung der Gerichtsvorsteher berufen ist, welchem die Dienstaufsicht über diese Organe zusteht.“
  * § 26 Abs 2: „Diese Entscheidung kann durch ein Rechtsmittel nicht angefochten werden.“
* **§ 27 JN:**
  * § 27 Abs 1: „Gerichtliche Organe, auf welche sich die vorstehenden Bestimmungen nicht beziehen, haben, wenn sie sich in einem Verhältnisse befinden, welches einen Richter von der Ausübung des Amtes ausschließen würde, dieses Verhältnis dem Vorsteher des Gerichtes anzuzeigen.“
  * § 27 Abs 2: „Der Vorsteher des Gerichtes hat in Ausübung der ihm zustehenden Geschäftsleitung zu bestimmen, ob sich solche gerichtliche Organe der Ausübung ihres Amtes im einzelnen Falle zu enthalten haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, erste 30 Treffer: § 19 (110 Treffer), § 20 (46 Treffer), § 21 (24 Treffer), § 22 (17 Treffer),
§ 23 (28 Treffer), § 24 (57 Treffer), § 25 (20 Treffer), § 26 (2 Treffer), § 27 (3 Treffer). Zusätzlich: ‚§ 24‘ mit ‚Revisionsrekurs UND formell‘
(0 Treffer), ‚§ 20‘ mit ‚Lebensgefährte oder eingetragener Partner‘ (1 Treffer). Nicht gelesen: die Treffer jenseits der ersten 30. VwGH und VfGH:
nicht abgefragt.

Ausschließung (§ 20):
* OGH **RS0045963**, **RS0046076**: auch ein Verwandtschafts- oder Schwägerschaftsverhältnis zum Parteienvertreter schließt aus (Z 2).
* OGH **RS0129010**: ein Angehöriger, der angestellter Anwalt der bevollmächtigten Rechtsanwalts-Gesellschaft ist, begründet allein keinen Ausschluss.
* OGH **RS0045942**: auch eine bloße Kanzleigemeinschaft ohne Vollmacht nicht.
* OGH **RS0045947** (1N508/94): wer nicht mehr Mieter ist und am Verfahren nicht teilgenommen hat, hat keine Parteistellung nach Z 1.
* OGH **RS0108241**: Parteistellung nach Z 1 hat auch, wer als Partei vernommen werden müsste.
* OGH **RS0115758**: erfasst ist auch das Verhältnis zum Nebenintervenienten.
* OGH **RS0115757**: die Schwägerschaft überdauert die Auflösung der Ehe (vor der Einfügung des Abs 2 ergangen).
* OGH **RS0045952**: was § 20 nicht aufzählt, schließt nicht aus (dort: Dienstnehmer der Republik).
* OGH **RS0042020**, **RS0045976**, **RS0045972**: Z 5 verlangt Teilnahme an der angefochtenen Entscheidung.

Ablehnung (§§ 19, 21, 22):
* OGH **RS0046032**, **RS0045978**: nach rechtskräftiger Erledigung ist die Ablehnung ausgeschlossen.
* OGH **RS0045992**: Kennenmüssen reicht nicht.
* OGH **RS0045982**: auch verfahrensrechtliche Anträge führen zum Verlust.
* OGH **RS0045962**: keine Frist zur Nachbringung der Begründung.
* OGH **RS0111658**: wird die Befangenheit von Mitgliedern des OGH ausschließlich darauf gestützt, sie hätten als Spruchkörper in einer anderen, den
  Ablehnenden betreffenden Sache unrichtig entschieden, ist der Antrag sofort zurückzuweisen, ohne Äußerung.

Entscheidung und Rechtsmittel (§§ 23, 24):
* OGH **RS0109137**, **RS0045997**: werden alle Richter eines Gerichtshofs abgelehnt, entscheidet der übergeordnete. **RS0046036**: beschlussunfähig erst,
  wenn eine vorschriftsmäßige Besetzung unmöglich würde. **RS0119436**: die Regel für den Vorsteher gilt nur für Bezirksgerichte.
* OGH **RS0126587** (zweiseitig, außer bei offenkundig unbegründeten Anträgen); OLG Innsbruck **RL0000103** (einseitig).
* OGH **RS0122963**: nach bestätigter Zurückweisung kein weiterer Rekurs, auch wenn aus formellen Gründen zurückgewiesen wurde. **RS0046065**,
  **RS0044509**: weist erst die zweite Instanz aus formellen Gründen zurück, ist der Weg zur dritten offen.
* OGH **RS0045958**: rekursberechtigt ist nur, wer selbst abgelehnt hat.

Wirkung (§ 25):
* OGH **RS0045925**: der abgelehnte Richter kann eine begonnene Verhandlung fortsetzen, unter Umständen muss er es. **RS0036113**: die Entscheidung über
  Verfahrenshilfe ist eine Endentscheidung.
* OGH **RS0107873**, **RS0109586**: nichtig sind die Handlungen erst ab dem Zeitpunkt, ab dem die Befangenheit besteht.
* OGH **RS0041974**: der Mangel heilt mit der formellen Rechtskraft; **RS0042070**: für die Nichtigkeitsklage (§ 529 Abs 1 Z 1 ZPO) reicht nur Ausschluss.

## Spannungen

### Parteienvertreter in § 20 Z 2

Art: Ergänzung
**Wortlaut:** § 20 Abs 1 Z 2 spricht von ‚Sachen‘ der nahen Personen.

**Rechtsprechung:** **RS0045963**, **RS0046076**: auch das Verhältnis zum Bevollmächtigten schließt aus.

**Modell:** folgt der Rechtsprechung für das Verhältnis des § 20 Z 2 (`ausschluss`); für die anderen Ziffern, die sich auf die Partei beziehen, ist
das Verhältnis zum Vertreter oder Nebenintervenienten `offen` (die Rechtssätze betreffen nur Z 2). Z 5 und die eigene Parteistellung hängen an
keiner anderen Person. Die Lesart allein nach dem Wortlaut steht daneben (`ausschlussNachWortlaut`).

### Nichtigkeit erst ab Eintritt der Befangenheit

Art: Einschränkung
**Wortlaut:** § 25 Satz 2: ‚die vom abgelehnten Richter vorgenommenen Prozeßhandlungen‘ sind nichtig.

**Rechtsprechung:** **RS0107873**, **RS0109586**: nur ab dem Eintritt der Befangenheit.

**Modell:** folgt der Rechtsprechung (`nichtig`); nach dem Wortlaut wäre jede Handlung nichtig (`nichtigNachWortlaut`).

### Zweiseitigkeit des Ablehnungsverfahrens

Art: Gerichte
**Wortlaut:** § 24 Abs 1 regelt nur, dass ohne mündliche Verhandlung durch Beschluss entschieden wird.

**Rechtsprechung:** **RS0126587** zweiseitig; **RL0000103** einseitig.

**Modell:** das Gehör des Gegners ist nicht modelliert, keine der beiden Ansichten ist umgesetzt.

## Befunde

Das Recht geht nur wegen Befangenheit verloren; einen Ausschließungsgrund stellt das Gericht von Amts wegen fest (§ 22 Abs 4). Stattgebende Beschlüsse sind
unanfechtbar, zurückweisende nur einmal. Die Endentscheidung darf der abgelehnte Richter in keinem Fall vor rechtskräftiger Zurückweisung fällen.

## Annahmen

Der Tag, nach dem sich die Fassung des § 20 richtet, ist der Tag, an dem das Verfahren anhängig wurde (2. ErwSchG, BGBl. I Nr. 59/2017, Art 17 § 1:
auf Verfahren anzuwenden, die nach dem 30. Juni 2018 anhängig werden). Für die Änderung von 2010 (FamRÄG 2009, BGBl. I Nr. 75/2009, und
BGBl. I Nr. 135/2009) gibt es keine Übergangsregel für die JN; das Modell verwendet denselben Tag und liefert für die damals neuen Verhältnisse in
älteren Verfahren `offen`.

Verwandtschaftsgrade werden als Zahlen übergeben; die Grade selbst zählt das ABGB. Ein unmöglicher Grad liefert keine Antwort. Ob Befangenheit vorliegt,
ist eine Wertung.

## Nicht modelliert

Die Äußerung des Richters im Inhalt, die Erhebungen, das Gehör des Gegners, das Verfahren über Selbstablehnung (§ 22 GOG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 bis 27 JN, OGH RS0046076, RS0107873, RS0122963 | `ausschluss_grade`, `verlust_nur_bei_befangenheit`

namespace AustrianLawLean.JN.RichterAblehnung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.JN.Instanzenzug (Gericht Instanz)

/-- Das Verhältnis des Richters zur Sache. -/
inductive Beziehung where
  | selbstPartei
  | mitberechtigtVerpflichtetRegresspflichtig
  | ehegatte
  | eingetragenerPartner
  | geradeLinie (grad : Nat)
  | seitenlinieVerwandt (grad : Nat)
  | seitenlinieVerschwaegert (grad : Nat)
  | lebensgefaehrte
  | verwandtMitLebensgefaehrtenGerade (grad : Nat)
  | verwandtMitLebensgefaehrtenSeite (grad : Nat)
  | wahlOderPflegeelternKinder
  /-- Bis 30. Juni 2018 (§ 20 Abs 1 Z 3 aF). -/
  | pflegebefohlene
  | vertreteneSchutzberechtigtePerson
  | bevollmaechtigterEinerPartei
  | teilgenommenAnAngefochtenerEntscheidung
  | keineAufgezaehlte
  deriving DecidableEq, Repr

/-- Zu wem das Verhältnis besteht. -/
inductive Person where
  | partei
  | nebenintervenient
  | parteienvertreter
  | angestellterAnwaltDerGesellschaft
  | kanzleigenosseOhneVollmacht
  deriving DecidableEq, Repr

/-- Ergebnis zur Ausschließung. -/
inductive Befund where
  | ausgeschlossen (ziffer : Nat)
  | keinAusschluss
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 1: die Ziffer des Verhältnisses nach dem Wortlaut, der es nennt. Eine Seitenlinie beginnt beim zweiten Grad, ein kleinerer ist unmöglich.
@key 10001697/p20/abs1/satz1
@key 10001697/p20/abs1/z1
@key 10001697/p20/abs1/z2
@key 10001697/p20/abs1/z3
@key 10001697/p20/abs1/z4
@key 10001697/p20/abs1/z5 -/
def ziffer : Beziehung → Befund
  | .selbstPartei => .ausgeschlossen 1
  | .mitberechtigtVerpflichtetRegresspflichtig => .ausgeschlossen 1
  | .ehegatte => .ausgeschlossen 2
  | .eingetragenerPartner => .ausgeschlossen 2
  | .geradeLinie g => if g = 0 then .offen else .ausgeschlossen 2
  | .seitenlinieVerwandt g => if g < 2 then .offen else if g ≤ 4 then .ausgeschlossen 2 else .keinAusschluss
  | .seitenlinieVerschwaegert g => if g < 2 then .offen else if g ≤ 2 then .ausgeschlossen 2 else .keinAusschluss
  | .lebensgefaehrte => .ausgeschlossen 2
  | .verwandtMitLebensgefaehrtenGerade g => if g = 0 then .offen else .ausgeschlossen 2
  | .verwandtMitLebensgefaehrtenSeite g => if g < 2 then .offen else if g ≤ 2 then .ausgeschlossen 2 else .keinAusschluss
  | .wahlOderPflegeelternKinder => .ausgeschlossen 3
  | .vertreteneSchutzberechtigtePerson => .ausgeschlossen 3
  | .pflegebefohlene => .ausgeschlossen 3
  | .bevollmaechtigterEinerPartei => .ausgeschlossen 4
  | .teilgenommenAnAngefochtenerEntscheidung => .ausgeschlossen 5
  | .keineAufgezaehlte => .keinAusschluss

/-- Ob die Beziehung in der Fassung des § 20 vorkommt, die für ein an diesem Tag anhängig gewordenes Verfahren gilt. Eingetragene Partner und
Lebensgefährten erst seit 1. Jänner 2010. ‚Pflegebefohlene‘ standen bis 30. Juni 2018 in Z 3, die vertretenen schutzberechtigten Personen erst
in Verfahren, die nach dem 30. Juni 2018 anhängig wurden (nicht derselbe Kreis). Vor 1976 nicht gelesen. -/
def wortlautAm (anhaengigGeworden : Datum) (b : Beziehung) : Bool :=
  if Datum.lt anhaengigGeworden ⟨1976, 1, 1⟩ then false
  else match b with
    | .eingetragenerPartner | .lebensgefaehrte | .verwandtMitLebensgefaehrtenGerade _ | .verwandtMitLebensgefaehrtenSeite _ =>
      Datum.le ⟨2010, 1, 1⟩ anhaengigGeworden
    | .vertreteneSchutzberechtigtePerson => Datum.le ⟨2018, 7, 1⟩ anhaengigGeworden
    | .pflegebefohlene => Datum.lt anhaengigGeworden ⟨2018, 7, 1⟩
    | _ => true

/-- Ob ein nicht mehr bestehendes Verhältnis noch ausschließt: § 20 Abs 2 (Z 2 und 3, seit 2010), Z 4 und Z 5 schon nach ihrem Wortlaut. Die
Schwägerschaft überdauert auch früher (RS0115757). Für Z 1 sagt das Gesetz nichts. -/
def beendetAusgeschlossen (anhaengigGeworden : Datum) (b : Beziehung) : Befund :=
  match ziffer b with
  | .ausgeschlossen 1 => .offen
  | .ausgeschlossen 2 | .ausgeschlossen 3 =>
    if Datum.le ⟨2010, 1, 1⟩ anhaengigGeworden || (match b with | .seitenlinieVerschwaegert _ => true | _ => false) then ziffer b else .offen
  | x => x

/-- Ob der Ausschlussgrund an keiner anderen Person hängt: die eigene Parteistellung des Richters (Z 1) und die Mitwirkung an der angefochtenen
Entscheidung (Z 5). -/
def ohneBezugsperson : Beziehung → Bool
  | .selbstPartei => true
  | .teilgenommenAnAngefochtenerEntscheidung => true
  | _ => false

/-- § 20 Abs 1 und 2 nach dem Wortlaut: nur das Verhältnis zur Partei selbst, außer der Grund hängt an keiner anderen Person.
@key 10001697/p20/abs2 -/
def ausschlussNachWortlaut (anhaengigGeworden : Datum) (b : Beziehung) (person : Person) (bestehtNoch : Bool) : Befund :=
  if person != .partei && !ohneBezugsperson b then .keinAusschluss
  else if !wortlautAm anhaengigGeworden b then .offen
  else if bestehtNoch then ziffer b
  else beendetAusgeschlossen anhaengigGeworden b

/-- Nach der Rechtsprechung: ein Verhältnis des § 20 Z 2 zum Parteienvertreter oder Nebenintervenienten schließt wie zur Partei aus (RS0045963,
RS0046076, RS0115758); für die anderen Ziffern, die sich auf eine Partei beziehen, ist es `offen`. Angestellter Anwalt und Kanzleigenosse ohne
Vollmacht nicht (RS0129010, RS0045942). Z 5 und die eigene Parteistellung hängen an keiner anderen Person.
@key 10001697/p20/abs1/z2
@key 10001697/p20/abs2 -/
def ausschluss (anhaengigGeworden : Datum) (b : Beziehung) (person : Person) (bestehtNoch : Bool) : Befund :=
  let wiePartei := ausschlussNachWortlaut anhaengigGeworden b .partei bestehtNoch
  if ohneBezugsperson b then wiePartei
  else match person with
    | .partei => wiePartei
    | .nebenintervenient | .parteienvertreter =>
      match wiePartei with
      | .ausgeschlossen 2 => wiePartei
      | .keinAusschluss => .keinAusschluss
      | _ => .offen
    | .angestellterAnwaltDerGesellschaft | .kanzleigenosseOhneVollmacht => .keinAusschluss

def stichtagHeute : Datum := ⟨2026, 12, 23⟩

/-- Die Grenzen der Grade und die Reihe der Ziffern.
@key 10001697/p20/abs1/z2 -/
theorem ausschluss_grade :
    ausschluss stichtagHeute (.seitenlinieVerwandt 4) .partei true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute (.seitenlinieVerwandt 5) .partei true = .keinAusschluss ∧
      ausschluss stichtagHeute (.seitenlinieVerschwaegert 2) .partei true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute (.seitenlinieVerschwaegert 3) .partei true = .keinAusschluss ∧
      ausschluss stichtagHeute (.verwandtMitLebensgefaehrtenSeite 2) .partei true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute (.verwandtMitLebensgefaehrtenSeite 3) .partei true = .keinAusschluss ∧
      ausschluss stichtagHeute (.seitenlinieVerwandt 1) .partei true = .offen ∧
      ausschluss stichtagHeute (.geradeLinie 7) .partei true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute (.geradeLinie 0) .partei true = .offen := by decide

theorem ausschluss_ziffern :
    [Beziehung.selbstPartei, .ehegatte, .wahlOderPflegeelternKinder, .bevollmaechtigterEinerPartei, .teilgenommenAnAngefochtenerEntscheidung,
        .keineAufgezaehlte].map (fun b => ausschluss stichtagHeute b .partei true) =
      [.ausgeschlossen 1, .ausgeschlossen 2, .ausgeschlossen 3, .ausgeschlossen 4, .ausgeschlossen 5, .keinAusschluss] := by decide

/-- Beendete Verhältnisse: Ehe und Pflegekind schließen weiter aus, Z 1 ist nicht geregelt.
@key 10001697/p20/abs2 -/
theorem beendetes_verhaeltnis :
    ausschluss stichtagHeute .ehegatte .partei false = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute .wahlOderPflegeelternKinder .partei false = .ausgeschlossen 3 ∧
      ausschluss stichtagHeute .selbstPartei .partei false = .offen ∧
      ausschluss stichtagHeute .bevollmaechtigterEinerPartei .partei false = .ausgeschlossen 4 ∧
      ausschluss ⟨2009, 12, 31⟩ .ehegatte .partei false = .offen ∧
      ausschluss ⟨2009, 12, 31⟩ (.seitenlinieVerschwaegert 2) .partei false = .ausgeschlossen 2 ∧
      ausschluss ⟨2009, 12, 31⟩ .lebensgefaehrte .partei true = .offen ∧
      ausschluss ⟨2010, 1, 1⟩ .lebensgefaehrte .partei true = .ausgeschlossen 2 := by decide

theorem vertreter_und_wortlaut :
    ausschluss stichtagHeute .ehegatte .parteienvertreter true = .ausgeschlossen 2 ∧
      ausschlussNachWortlaut stichtagHeute .ehegatte .parteienvertreter true = .keinAusschluss ∧
      ausschluss stichtagHeute .ehegatte .nebenintervenient true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute .ehegatte .angestellterAnwaltDerGesellschaft true = .keinAusschluss ∧
      ausschluss stichtagHeute .ehegatte .kanzleigenosseOhneVollmacht true = .keinAusschluss := by decide

/-- Zum Vertreter oder Nebenintervenienten belegt die Rechtsprechung nur Z 2; Z 5 und die eigene Parteistellung hängen an keiner Person.
@key 10001697/p20/abs1/z3 -/
theorem vertreter_nur_z2 :
    ausschluss stichtagHeute .wahlOderPflegeelternKinder .parteienvertreter true = .offen ∧
      ausschluss stichtagHeute .mitberechtigtVerpflichtetRegresspflichtig .nebenintervenient true = .offen ∧
      ausschluss stichtagHeute .bevollmaechtigterEinerPartei .nebenintervenient true = .offen ∧
      ausschluss stichtagHeute (.seitenlinieVerwandt 4) .nebenintervenient true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute (.seitenlinieVerwandt 5) .parteienvertreter true = .keinAusschluss ∧
      ausschluss stichtagHeute .teilgenommenAnAngefochtenerEntscheidung .parteienvertreter true = .ausgeschlossen 5 ∧
      ausschluss stichtagHeute .selbstPartei .kanzleigenosseOhneVollmacht true = .ausgeschlossen 1 ∧
      ausschlussNachWortlaut stichtagHeute .teilgenommenAnAngefochtenerEntscheidung .parteienvertreter true = .ausgeschlossen 5 ∧
      ausschlussNachWortlaut stichtagHeute .wahlOderPflegeelternKinder .parteienvertreter true = .keinAusschluss := by decide

/-- Der alte Kreis der Z 3 an den Grenztagen des 2. Erwachsenenschutz-Gesetzes.
@key 10001697/p20/abs1/z3 -/
theorem pflegebefohlene_stichtag :
    ausschluss ⟨2018, 6, 30⟩ .pflegebefohlene .partei true = .ausgeschlossen 3 ∧ ausschluss ⟨2018, 7, 1⟩ .pflegebefohlene .partei true = .offen ∧
      ausschluss ⟨2018, 6, 30⟩ .vertreteneSchutzberechtigtePerson .partei true = .offen ∧
      ausschluss ⟨2018, 7, 1⟩ .vertreteneSchutzberechtigtePerson .partei true = .ausgeschlossen 3 ∧
      ausschluss ⟨2009, 12, 31⟩ .pflegebefohlene .partei false = .offen ∧ ausschluss ⟨2010, 1, 1⟩ .pflegebefohlene .partei false = .ausgeschlossen 3 := by
  decide

/-- § 19: abgelehnt werden kann ein ausgeschlossener Richter (Z 1) oder einer, gegen dessen Unbefangenheit ein zureichender Grund spricht (Z 2).
@key 10001697/p19/t1/satz1
@key 10001697/p19/z1
@key 10001697/p19/z2 -/
def ablehnbar (befund : Befund) (befangenheit : Wertung) : Wertung :=
  match befund with
  | .ausgeschlossen _ => .ja
  | .keinAusschluss => befangenheit
  | .offen => Wertung.offen.oder befangenheit

theorem ablehnung_zwei_gruende :
    ablehnbar (.ausgeschlossen 2) .nein = .ja ∧ ablehnbar .keinAusschluss .ja = .ja ∧ ablehnbar .keinAusschluss .nein = .nein ∧
      ablehnbar .offen .nein = .offen ∧ ablehnbar .offen .ja = .ja := by decide

/-- Wem eine Gefahr droht, wenn der Richter befangen ist. -/
inductive Gefaehrdet where
  | ablehnendePartei
  | gegner
  deriving DecidableEq, Repr

/-- § 21 Abs 1: jede Partei, gleichviel wem die Gefahr droht.
@key 10001697/p21/abs1 -/
def ablehnungsberechtigt (istPartei : Bool) (_gefaehrdet : Gefaehrdet) : Bool := istPartei

theorem ablehnung_unabhaengig_von_gefahr (p : Bool) :
    ablehnungsberechtigt p .ablehnendePartei = ablehnungsberechtigt p .gegner := rfl

/-- Der Grund, der geltend gemacht wird. -/
inductive Grundart where
  | ausschliessung
  | befangenheit
  deriving DecidableEq, Repr

/-- § 21 Abs 2: Wegen Befangenheit kann nicht mehr ablehnen, wer den bekannten Grund nicht geltend macht und sich einlässt oder Anträge stellt. Nach
rechtskräftiger Erledigung ist jede Ablehnung ausgeschlossen (RS0046032).
@key 10001697/p21/abs2 -/
def ablehnungVerloren (grund : Grundart) (bekannt eingelassenOderAntraege rechtskraeftigErledigt : Bool) : Bool :=
  rechtskraeftigErledigt || (grund == .befangenheit && bekannt && eingelassenOderAntraege)

theorem verlust_nur_bei_befangenheit :
    ablehnungVerloren .befangenheit true true false = true ∧ ablehnungVerloren .ausschliessung true true false = false ∧
      ablehnungVerloren .befangenheit false true false = false ∧ ablehnungVerloren .befangenheit true false false = false ∧
      ablehnungVerloren .ausschliessung false false true = true := by decide

/-- Die Form der Erklärung. -/
inductive Form where
  | schriftsatz
  | protokoll
  | andere
  deriving DecidableEq, Repr

/-- § 22 Abs 1: beim Gericht des abzulehnenden Richters, schriftlich oder zu Protokoll, mit genauen Umständen. Eine Frist zum Nachreichen gibt es nicht
(RS0045962).
@key 10001697/p22/abs1/satz1
@key 10001697/p22/abs1/satz2 -/
def erklaerungOrdnungsgemaess (beimGerichtDesRichters : Bool) (form : Form) (umstaendeGenauAngegeben : Bool) : Bool :=
  beimGerichtDesRichters && form != .andere && umstaendeGenauAngegeben

theorem erklaerung_form :
    erklaerungOrdnungsgemaess true .schriftsatz true = true ∧ erklaerungOrdnungsgemaess true .protokoll true = true ∧
      erklaerungOrdnungsgemaess true .andere true = false ∧ erklaerungOrdnungsgemaess false .schriftsatz true = false ∧
      erklaerungOrdnungsgemaess true .schriftsatz false = false := by decide

/-- § 22 Abs 2: Der Richter hat sich zu äußern. Ausnahme nach RS0111658: der Antrag stützt sich ausschließlich darauf, Mitglieder des OGH hätten als
Spruchkörper in einer anderen, den Ablehnenden betreffenden Sache unrichtig entschieden.
@key 10001697/p22/abs2 -/
def richterHatSichZuAeussern (ausschliesslichAndereOghEntscheidungGeruegt : Bool) : Bool := !ausschliesslichAndereOghEntscheidungGeruegt

theorem aeusserung : richterHatSichZuAeussern false = true ∧ richterHatSichZuAeussern true = false := by decide

/-- Was die ablehnende Partei glaubhaft machen muss. -/
structure Glaubhaftmachen where
  grund : Bool
  spaetererEintrittOderKenntnis : Bool
  deriving DecidableEq, Repr

/-- § 22 Abs 3: Bei Befangenheit die bestrittenen Gründe; hat sich die Partei schon eingelassen oder Anträge gestellt, auch, dass der Grund erst
später entstanden oder bekannt geworden ist.
@key 10001697/p22/abs3/satz1
@key 10001697/p22/abs3/satz2 -/
def glaubhaftZuMachen (grund : Grundart) (bestritten vorherEingelassen : Bool) : Glaubhaftmachen :=
  if grund == .befangenheit then ⟨bestritten, vorherEingelassen⟩ else ⟨false, false⟩

theorem glaubhaftmachung :
    glaubhaftZuMachen .befangenheit true true = ⟨true, true⟩ ∧ glaubhaftZuMachen .befangenheit false true = ⟨false, true⟩ ∧
      glaubhaftZuMachen .befangenheit true false = ⟨true, false⟩ ∧ glaubhaftZuMachen .ausschliessung true true = ⟨false, false⟩ := by decide

/-- § 22 Abs 4: behauptete Ausschließungsgründe sind von Amts wegen festzustellen.
@key 10001697/p22/abs4 -/
def vonAmtsWegenFestzustellen : Grundart → Bool
  | .ausschliessung => true
  | .befangenheit => false

theorem amtswegig_nur_ausschliessung :
    vonAmtsWegenFestzustellen .ausschliessung = true ∧ vonAmtsWegenFestzustellen .befangenheit = false := by decide

/-- Wer über die Ablehnung entscheidet. -/
inductive Entscheider where
  | vorsteherDesBezirksgerichts
  | gericht (g : Gericht)
  deriving DecidableEq, Repr

/-- Der Gerichtshof, der beim Richter eines Gerichtshofs eintritt, wenn dieser beschlussunfähig wird. -/
def naechstHoeherer : Gericht → Option Gericht
  | .landesgericht => some .oberlandesgericht
  | .handelsgericht => some .oberlandesgericht
  | .oberlandesgericht => some .obersterGerichtshof
  | _ => none

/-- § 23. `vorsteherMitAbgelehnt`: der Vorsteher ist selbst, allein oder mit anderen, abgelehnt. `beschlussunfaehig` erst, wenn keine vorschriftsmäßige
Besetzung mehr möglich ist (RS0046036). `none`: beschlussunfähiger OGH.
@key 10001697/p23/t1 -/
def entscheidet (richterGericht : Gericht) (vorsteherMitAbgelehnt imSprengelHandelsgericht beschlussunfaehig : Bool) : Option Entscheider :=
  match richterGericht with
  | .bezirksgericht =>
    if vorsteherMitAbgelehnt then some (.gericht (Instanzenzug.zweiteInstanzBezirk imSprengelHandelsgericht false .beschluss false))
    else some .vorsteherDesBezirksgerichts
  | .bezirksgerichtHandelssachen =>
    if vorsteherMitAbgelehnt then some (.gericht (Instanzenzug.zweiteInstanzBezirk imSprengelHandelsgericht true .beschluss false))
    else some .vorsteherDesBezirksgerichts
  | g => if beschlussunfaehig then (naechstHoeherer g).map .gericht else some (.gericht g)

theorem entscheider_faelle :
    entscheidet .bezirksgericht false false false = some .vorsteherDesBezirksgerichts ∧
      entscheidet .bezirksgericht true false false = some (.gericht .landesgericht) ∧
      entscheidet .bezirksgerichtHandelssachen true true false = some (.gericht .handelsgericht) ∧
      entscheidet .bezirksgericht true true false = some (.gericht .landesgericht) ∧
      entscheidet .landesgericht false false false = some (.gericht .landesgericht) ∧
      entscheidet .landesgericht false false true = some (.gericht .oberlandesgericht) ∧
      entscheidet .oberlandesgericht false false true = some (.gericht .obersterGerichtshof) ∧
      entscheidet .obersterGerichtshof false false true = none := by decide

/-- Wie über die Ablehnung zuletzt entschieden wurde. Bei der Zurückweisung des Rekurses aus formellen Gründen durch die zweite Instanz sind die
beiden Voraussetzungen des § 528 Abs 1 ZPO anzugeben (RS0044509). -/
inductive Stand where
  | stattgegeben
  | zurueckgewiesen (vomOberstenGerichtshof : Bool)
  | zurueckweisungBestaetigt
  | rekursAusFormellenGruendenZurueckgewiesen (rechtsfrageHaengtAb erheblicheBedeutung : Wertung)
  deriving DecidableEq, Repr

/-- § 24 Abs 2: Gegen die Stattgebung kein Rechtsmittel, gegen die Zurückweisung der Rekurs; nur dem, der selbst abgelehnt hat (RS0045958), und nach
der Bestätigung nicht weiter (RS0122963). Weist erst die zweite Instanz aus formellen Gründen zurück, ist die dritte offen (RS0046065); nach
RS0044509 »allerdings unter der Voraussetzung des § 528 Abs 1 ZPO«, also nur bei einer erheblichen Rechtsfrage.
@key 10001697/p24/abs2 -/
def rekurs (stand : Stand) (selbstAbgelehnt : Bool) : Wertung :=
  (Wertung.ofBool selbstAbgelehnt).und (match stand with
    | .stattgegeben => .nein
    | .zurueckgewiesen ogh => Wertung.ofBool (!ogh)
    | .zurueckweisungBestaetigt => .nein
    | .rekursAusFormellenGruendenZurueckgewiesen haengtAb erheblich => haengtAb.und erheblich)

/-- § 24 Abs 2: das Gericht, an das der Rekurs geht (‚das zunächst übergeordnete Gericht‘), nach der Entscheidung über die Ablehnung
(`entschieden`, § 23) oder, bei der formellen Zurückweisung durch die zweite Instanz, die dritte Instanz. `none`: kein Rekurs oder kein Gericht
genannt (etwa nach einer Entscheidung des OGH).
@key 10001697/p24/abs2 -/
def rekursGericht (am : Datum) (richterGericht : Gericht) (entschieden : Entscheider) (imSprengelHandelsgericht : Bool) (stand : Stand)
    (selbstAbgelehnt : Bool) : Option Gericht :=
  if rekurs stand selbstAbgelehnt == .nein then none
  else match stand with
    | .rekursAusFormellenGruendenZurueckgewiesen .. => some .obersterGerichtshof
    | _ =>
      match entschieden with
      | .vorsteherDesBezirksgerichts =>
        if richterGericht == .bezirksgericht || richterGericht == .bezirksgerichtHandelssachen then
          Instanzenzug.rechtsmittelgericht am richterGericht .zweite imSprengelHandelsgericht .beschluss false
        else none
      | .gericht .oberlandesgericht => naechstHoeherer .oberlandesgericht
      | .gericht g => Instanzenzug.rechtsmittelgericht am g .zweite imSprengelHandelsgericht .beschluss false

theorem rechtsmittel_faelle :
    rekurs .stattgegeben true = .nein ∧ rekurs (.zurueckgewiesen false) true = .ja ∧ rekurs (.zurueckgewiesen true) true = .nein ∧
      rekurs (.zurueckgewiesen false) false = .nein ∧ rekurs .zurueckweisungBestaetigt true = .nein ∧
      rekurs (.rekursAusFormellenGruendenZurueckgewiesen .ja .ja) true = .ja ∧
      rekurs (.rekursAusFormellenGruendenZurueckgewiesen .ja .nein) true = .nein ∧
      rekurs (.rekursAusFormellenGruendenZurueckgewiesen .offen .ja) true = .offen := by decide

/-- Die Bedingung bei formeller Zurückweisung ist dieselbe wie in `ZPO.Revisionsrekurs526`: nach § 528 Abs 1 ausgeschlossen heißt kein Rekurs.
@key 10001697/p24/abs2 -/
theorem rekurs_folgt_p528_abs1 (haengtAb erheblich : Wertung) :
    rekurs (.rekursAusFormellenGruendenZurueckgewiesen haengtAb erheblich) true = .nein ↔
      ZPO.Revisionsrekurs526.revisionsrekursNachAbs1_528 haengtAb erheblich = .ausgeschlossen := by
  cases haengtAb <;> cases erheblich <;> decide

/-- @key 10001697/p24/abs2 -/
theorem rekurs_ziel :
    rekursGericht ⟨2026, 1, 1⟩ .bezirksgericht .vorsteherDesBezirksgerichts false (.zurueckgewiesen false) true = some .landesgericht ∧
      rekursGericht ⟨2026, 1, 1⟩ .bezirksgerichtHandelssachen .vorsteherDesBezirksgerichts true (.zurueckgewiesen false) true
        = some .handelsgericht ∧
      rekursGericht ⟨2026, 1, 1⟩ .bezirksgericht (.gericht .landesgericht) false (.zurueckgewiesen false) true = some .oberlandesgericht ∧
      rekursGericht ⟨2026, 1, 1⟩ .oberlandesgericht (.gericht .oberlandesgericht) false (.zurueckgewiesen false) true
        = some .obersterGerichtshof ∧
      rekursGericht ⟨2026, 1, 1⟩ .obersterGerichtshof (.gericht .obersterGerichtshof) false (.zurueckgewiesen false) true = none ∧
      rekursGericht ⟨2026, 1, 1⟩ .landesgericht (.gericht .landesgericht) false .stattgegeben true = none ∧
      rekursGericht ⟨2026, 1, 1⟩ .landesgericht .vorsteherDesBezirksgerichts false (.zurueckgewiesen false) true = none ∧
      rekursGericht ⟨2026, 1, 1⟩ .bezirksgericht .vorsteherDesBezirksgerichts false
        (.rekursAusFormellenGruendenZurueckgewiesen .ja .ja) true = some .obersterGerichtshof := by decide

/-! § 24 Abs 1:
@nicht-modelliert 10001697/p24/abs1: Verfahrensform (ohne mündliche Verhandlung, Erhebungen vorab) ohne berechenbare Rechtsfolge -/

/-- Was der abgelehnte Richter vor rechtskräftiger Erledigung tun will. -/
inductive Handlung where
  | keinAufschubMoeglich
  | begonneneVerhandlungFortsetzen
  | endentscheidung
  deriving DecidableEq, Repr

/-- Was § 25 dazu sagt. -/
inductive Pflicht where
  | muss
  | darf
  | darfNicht
  | offen
  deriving DecidableEq, Repr

/-- § 25 Satz 1. Zur Fortsetzung verpflichtet bei offenbar unbegründeter Ablehnung mit Verschleppungsabsicht, sonst darf er (RS0045925).
@key 10001697/p25/t1/satz1 -/
def pflicht (h : Handlung) (offenbarUnbegruendet verschleppungsabsicht : Wertung) : Pflicht :=
  match h with
  | .keinAufschubMoeglich => .muss
  | .begonneneVerhandlungFortsetzen =>
    match offenbarUnbegruendet.und verschleppungsabsicht with
    | .ja => .muss
    | .nein => .darf
    | .offen => .offen
  | .endentscheidung => .darfNicht

theorem pflichten :
    pflicht .keinAufschubMoeglich .nein .nein = .muss ∧ pflicht .begonneneVerhandlungFortsetzen .ja .ja = .muss ∧
      pflicht .begonneneVerhandlungFortsetzen .ja .nein = .darf ∧ pflicht .begonneneVerhandlungFortsetzen .nein .ja = .darf ∧
      pflicht .begonneneVerhandlungFortsetzen .offen .ja = .offen ∧ pflicht .endentscheidung .ja .ja = .darfNicht := by decide

/-- § 25 Satz 2 nach dem Wortlaut: alle Prozesshandlungen des abgelehnten Richters. -/
def nichtigNachWortlaut (stattgegeben : Bool) : Bool := stattgegeben

/-- Nach der Rechtsprechung erst die Handlungen ab Eintritt des Grundes (RS0107873).
@key 10001697/p25/t1/satz2 -/
def nichtig (stattgegeben vorEintrittDesGrundes : Bool) : Bool := stattgegeben && !vorEintrittDesGrundes

theorem nichtigkeit_ab_eintritt :
    nichtig true false = true ∧ nichtig true true = false ∧ nichtig false false = false ∧ nichtigNachWortlaut true = true := by decide

/-- Andere gerichtliche Organe. -/
inductive Organ where
  | schriftfuehrer
  | kanzleiangestellter
  | vollstreckungsbeamter
  | fachkundigerLaienrichter
  | sonstiges
  deriving DecidableEq, Repr

/-- Welche Regeln gelten. -/
inductive Regime where
  | wieRichterMitVorsteher
  | wieRichter
  | anzeigeAnVorsteher
  deriving DecidableEq, Repr

/-- §§ 15 Abs 5, 26 Abs 1, 27 Abs 1: Schriftführer, Kanzlei und Vollstreckungsbeamte als Zustellungs-, Beurkundungs- oder Vollstreckungsorgane wie
Richter, entschieden vom Vorsteher; Laienrichter wie Richter; die anderen zeigen an.
@key 10001697/p26/abs1
@key 10001697/p15/abs5 -/
def regime (o : Organ) (alsZustellBeurkundungsOderVollstreckungsorgan : Bool) : Regime :=
  match o with
  | .fachkundigerLaienrichter => .wieRichter
  | .sonstiges => .anzeigeAnVorsteher
  | _ => if alsZustellBeurkundungsOderVollstreckungsorgan then .wieRichterMitVorsteher else .anzeigeAnVorsteher

theorem organe :
    regime .schriftfuehrer true = .wieRichterMitVorsteher ∧ regime .vollstreckungsbeamter false = .anzeigeAnVorsteher ∧
      regime .kanzleiangestellter true = .wieRichterMitVorsteher ∧ regime .fachkundigerLaienrichter false = .wieRichter ∧
      regime .sonstiges true = .anzeigeAnVorsteher := by decide

/-- § 26 Abs 2: die Entscheidung des Vorstehers ist nicht anfechtbar. `none`: die Sache fällt nicht unter § 26.
@key 10001697/p26/abs2 -/
def anfechtbarNach26 : Regime → Option Bool
  | .wieRichterMitVorsteher => some false
  | .wieRichter => none
  | .anzeigeAnVorsteher => none

theorem vorsteher_unanfechtbar :
    anfechtbarNach26 .wieRichterMitVorsteher = some false ∧ anfechtbarNach26 .wieRichter = none ∧
      anfechtbarNach26 .anzeigeAnVorsteher = none := by decide

/-- § 27 Abs 1: Ein Organ, für das die vorstehenden Bestimmungen nicht gelten (`regime`) und das in einem Verhältnis steht, das einen Richter
ausschließen würde, zeigt es dem Vorsteher an. `none`: § 27 gilt nicht (die Richterregeln gelten) oder das Verhältnis ist offen.
@key 10001697/p27/abs1
@nicht-modelliert 10001697/p27/abs2: ob sich das Organ zu enthalten hat, bestimmt der Vorsteher in Geschäftsleitung; ohne berechenbaren Tatbestand -/
def anzeigePflichtig (r : Regime) (befund : Befund) : Option Bool :=
  match r with
  | .anzeigeAnVorsteher =>
    match befund with
    | .ausgeschlossen _ => some true
    | .keinAusschluss => some false
    | .offen => none
  | .wieRichterMitVorsteher => none
  | .wieRichter => none

theorem anzeigepflicht :
    anzeigePflichtig .anzeigeAnVorsteher (.ausgeschlossen 1) = some true ∧ anzeigePflichtig .anzeigeAnVorsteher .keinAusschluss = some false ∧
      anzeigePflichtig .anzeigeAnVorsteher .offen = none ∧ anzeigePflichtig (regime .schriftfuehrer true) (.ausgeschlossen 1) = none ∧
      anzeigePflichtig (regime .fachkundigerLaienrichter false) (.ausgeschlossen 1) = none ∧
      anzeigePflichtig (regime .schriftfuehrer false) (.ausgeschlossen 1) = some true := by decide

/-- @key 10001697/p20/abs1/z1
@key 10001697/p20/abs1/z3 -/
theorem weitere_ziffern_und_grade :
    ausschluss stichtagHeute .mitberechtigtVerpflichtetRegresspflichtig .partei true = .ausgeschlossen 1 ∧
      ausschluss stichtagHeute .eingetragenerPartner .partei true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute .vertreteneSchutzberechtigtePerson .partei true = .ausgeschlossen 3 ∧
      ausschluss stichtagHeute (.seitenlinieVerwandt 2) .partei true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute (.seitenlinieVerschwaegert 1) .partei true = .offen ∧
      ausschluss stichtagHeute (.verwandtMitLebensgefaehrtenSeite 1) .partei true = .offen ∧
      ausschluss stichtagHeute (.verwandtMitLebensgefaehrtenGerade 1) .partei true = .ausgeschlossen 2 ∧
      ausschluss stichtagHeute (.verwandtMitLebensgefaehrtenGerade 0) .partei true = .offen := by decide

theorem fassungen_des_paragraph_20 :
    ausschluss ⟨1975, 12, 31⟩ .ehegatte .partei true = .offen ∧ ausschluss ⟨1976, 1, 1⟩ .ehegatte .partei true = .ausgeschlossen 2 ∧
      ausschluss ⟨2018, 6, 30⟩ .vertreteneSchutzberechtigtePerson .partei true = .offen ∧
      ausschluss ⟨2018, 7, 1⟩ .vertreteneSchutzberechtigtePerson .partei true = .ausgeschlossen 3 ∧
      ausschluss ⟨2010, 1, 1⟩ .ehegatte .partei false = .ausgeschlossen 2 := by decide

theorem partei_ist_berechtigt :
    ablehnungsberechtigt true .gegner = true ∧ ablehnungsberechtigt false .gegner = false := by decide

theorem entscheider_handelssachen :
    entscheidet .bezirksgerichtHandelssachen false true false = some .vorsteherDesBezirksgerichts ∧
      entscheidet .bezirksgerichtHandelssachen true false false = some (.gericht .landesgericht) ∧
      entscheidet .handelsgericht false false true = some (.gericht .oberlandesgericht) := by decide

end AustrianLawLean.JN.RichterAblehnung
