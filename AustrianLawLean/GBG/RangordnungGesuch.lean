import AustrianLawLean.GBG.Grundbuchsfristen
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Anmerkung der Rangordnung: Gesuch, Ausfertigung, bestimmte Person (GBG §§ 53, 54, 57a)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 53 (`NOR40138274`), § 54 (`NOR40138275`), § 57a (`NOR40225236`). Frühere Fassungen als Normgeschichte: § 53 (`NOR12025568`), § 54 (`NOR12025569`), § 57a (`NOR40138285`).

Zitate:
* **§ 53 GBG:**
  * § 53 Abs 1 Satz 1: „Der Eigentümer ist berechtigt, die bücherliche Anmerkung für eine beabsichtigte Veräußerung oder Verpfändung zu verlangen, um die bücherliche Rangordnung vom Zeitpunkte dieses Ansuchens für die infolge dieser Veräußerung oder Verpfändung einzutragenden Rechte zu begründen.“
  * § 53 Abs 1 Satz 2: „Hiebei macht es keinen Unterschied, ob die Verpfändung für eine Schuld, deren Betrag anzugeben ist, oder für einen Höchstbetrag (§ 14 Abs. 2) erfolgt und ob die Urkunde, auf Grund deren die aus der Veräußerung oder Verpfändung sich ergebenden Rechte eingetragen werden sollen, vor oder nach dem Ansuchen um die Anmerkung errichtet worden ist.“
  * § 53 Abs 1 Satz 3: „Auf Antrag ist in die Anmerkung der beabsichtigten Verpfändung die Bedingung aufzunehmen, daß die Eintragung eines Pfandrechtes im Range der Anmerkung nur für dieselbe Forderung zulässig ist, für die entweder im Zeitpunkt des Einlangens des Ansuchens um Eintragung des Pfandrechts bereits im Range einer anderen Anmerkung der beabsichtigten Verpfändung, der eine Bedingung nicht beigesetzt ist, die Eintragung eines anderen Pfandrechtes bewilligt worden ist oder gleichzeitig mit der Bewilligung der Eintragung des Pfandrechtes im Range einer anderen Anmerkung der beabsichtigten Verpfändung, der eine Bedingung nicht beigesetzt ist, die Eintragung eines anderen Pfandrechtes bewilligt wird.“
  * § 53 Abs 2: „Mit gleicher Rechtsfolge kann ein Hypothekargläubiger die Anmerkung der beabsichtigten Abtretung oder Löschung seiner Forderung verlangen.“
  * § 53 Abs 3 Satz 1: „Die Anmerkungen solcher Gesuche können jedoch nur dann bewilligt werden, wenn nach dem Grundbuchsstand die Einverleibung des einzutragenden Rechtes oder die Löschung des bestehenden Rechtes zulässig wäre und wenn die Unterschrift der Gesuche gerichtlich oder notariell beglaubigt ist.“
  * § 53 Abs 3 Satz 2: „Die Bestimmungen des § 31 Abs. 3 bis 5 sind anzuwenden.“
  * § 53 Abs 4 Satz 1: „Das Einverständnis des Eigentümers zur Anmerkung einer beabsichtigten Veräußerung oder Verpfändung kann auch in einer besonderen Urkunde erklärt werden (Rangordnungserklärung).“
  * § 53 Abs 4 Satz 2: „In diesem Fall muss die Unterschrift auf der Rangordnungserklärung gerichtlich oder notariell beglaubigt sein; das Gesuch selbst bedarf keiner beglaubigten Unterschrift.“
  * § 53 Abs 4 Satz 3: „Aufgrund einer Rangordnungserklärung kann in jedem der darin angeführten Grundsbuchskörper nur einmal eine Anmerkung der Rangordnung vorgenommen werden.“
  * § 53 Abs 4 Satz 4: „Die Rangordnungserklärung ist nicht in die Urkundensammlung zu nehmen.“
* **§ 54 GBG:**
  * § 54 Satz 1: „Von dem Beschluss, mit dem das Gesuch bewilligt wird, darf nur eine Ausfertigung erteilt werden; § 79 Abs. 1 letzter Satz GOG ist nicht anzuwenden.“
  * § 54 Satz 2: „Die Ausfertigung ist mit der Bestätigung der vollzogenen Anmerkung zu versehen.“
* **§ 57a GBG:**
  * § 57a Abs 1 Satz 1: „Der Eigentümer kann auch die Anmerkung der beabsichtigten Veräußerung oder Verpfändung an eine bestimmte Person verlangen.“
  * § 57a Abs 1 Satz 2: „In diesem Fall sind die §§ 53, 55, 56 und 57 mit der Maßgabe anzuwenden, dass die Ausfertigung des die Anmerkung bewilligenden Beschlusses für die Eintragung des Rechtes oder der Löschung, für die die Rangordnung angemerkt worden ist, nicht vorgelegt werden muss.“
  * § 57a Abs 2 Satz 1: „Ein Antrag nach Abs. 1 kann mit Einverständnis des Eigentümers (§ 53 Abs. 4) auch von der Person gestellt werden, zu deren Gunsten die Rangordnung angemerkt werden soll.“
  * § 57a Abs 2 Satz 2: „Ein solcher Antrag muss innerhalb eines Jahres nach Ausstellung der Rangordnungserklärung gestellt werden.“
  * § 57a Abs 2a Satz 1: „Vor Ablauf der gesetzlichen Frist (§ 55) kann die Löschung der Anmerkung vom Eigentümer oder von dem zur Ausnutzung der Rangordnung Berechtigten beantragt werden.“
  * § 57a Abs 2a Satz 2: „Die Löschung der Anmerkung bedarf der schriftlichen Zustimmung des Eigentümers und des zur Ausnutzung der Rangordnung Berechtigten, wobei deren Unterschriften gerichtlich oder notariell beglaubigt sein müssen.“
  * § 57a Abs 3 Satz 1: „Eine Anmerkung nach Abs. 1 kann mit rangwahrender Wirkung auf eine andere Person übertragen werden (Anmerkung der Übertragung der Rangordnung).“
  * § 57a Abs 3 Satz 2: „Die Anmerkung der Übertragung der Rangordnung setzt die Zustimmung des bisherigen zur Ausnutzung der Rangordnung Berechtigten voraus, wobei die Unterschrift auf der Zustimmungserklärung der gerichtlichen oder notariellen Beglaubigung bedarf.“
  * § 57a Abs 3 Satz 3: „Der Antrag auf Anmerkung der Übertragung der Rangordnung kann vom bisherigen oder vom neuen Berechtigten gestellt werden.“
  * § 57a Abs 4 Satz 1: „Eine Rangordnung nach Abs. 1 kann auch zugunsten eines Rechtsanwalts oder Notars als Treuhänder ausgestellt werden.“
  * § 57a Abs 4 Satz 2: „In diesem Fall kann der Treuhänder die Ausnutzung der Rangordnung zugunsten einer von ihm vertretenen Person ohne Nachweis einer Zustimmung der Übertragung nach Abs. 3 beantragen.“
  * § 57a Abs 5 Satz 1: „Wenn ein als Treuhänder bestellter Notar oder Rechtsanwalt stirbt, seine Berufsberechtigung verliert oder diese ruht, kann der für ihn bestellte Notariatssubstitut (§ 119 Notariatsordnung) bzw. Kammerkommissär (§ 34a Abs. 2 Rechtsanwaltsordnung) unter Vorlage seines Bestellungsdekrets (§ 122 Abs. 2 Notariatsordnung) bzw. der Amtsbestätigung über seine Bestellung (§ 34a Abs. 3 Rechtsanwaltsordnung) die Rangordnung ausnutzen.“
  * § 57a Abs 5 Satz 2: „Entsprechendes gilt für den Amtsnachfolger eines als Treuhänder bestellten Notars, wenn dieser seine Ernennung auf die Notarstelle des Treuhänders nachweist.“
  * § 57a Abs 6: „Die Beglaubigung der Unterschrift auf einem Rangordnungsgesuch, auf einer Rangordnungserklärung oder auf einer Zustimmungserklärung (Abs. 3 2. Satz) durch einen Notar hindert weder dessen Bestellung als Treuhänder noch dessen Übernahme der Treuhandschaft oder die Antragstellung auf Ausnutzung der Rangordnung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Übergangsrecht (§ 137 Abs 5 und 8 GBG):** § 53 Abs 4, § 54 und § 57a in der Fassung BGBl. I Nr. 30/2012 gelten ab 1. Mai 2012, § 57a Abs 2a, 5 und 6 in der
Fassung BGBl. I Nr. 81/2020 ab 1. Oktober 2020. Gerechnet wird nach dem Tag des Einlangens des Gesuches (Lesart, siehe `GBG.Grundbuchsfristen`). Vorher ist das
Ergebnis offen oder ausgeschlossen, nie das heutige Recht. Frühere Fassungen: § 53 (`NOR12025568`), § 54 (`NOR12025569`), § 57a (`NOR40138285`).

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, höchstens zehn Treffer je Paragraph; bei § 53 sind es 59 Treffer). Zum Teil zu früheren Fassungen.

* § 53, OGH **RS0060716** (`ECLI:AT:OGH0002:1990:RS0060716`): Lesart zu `eigentuemerstellung53`: der eingeantwortete, noch nicht eingetragene Erbe. »Es wäre eine sachlich nicht zu rechtfertigende Ungleichbehandlung, könnte der Eigentümer, dessen Eigentumsrecht einverleibt ist, und nach seinem Ableben seine Verlassenschaft die Anmerkung der Rangordnung für die beabsichtigte Veräußerung mit dem Wirkungen der §§ 53 ff GBG erlangen, nicht aber sein Erbe, der durch die wirksame Einantwortung schon vor Verbücherung Eigentum erlangte, die Liegenschaft aber unter Inanspruchnahme des § 23 GBG ohne seine Eintragung einem Erwerber veräußern will.«
* § 53, OGH **RS0060724** (`ECLI:AT:OGH0002:1990:RS0060724`): Ebenso. »Der eingeantwortete Erbe kann als "Eigentümer" im Sinne des § 53 Abs 1 GBG auch dann einschreiten, wenn sein Eigentumsrecht noch nicht intabuliert ist. Er kann daher die in den Nachlass fallende Liegenschaft unter Inanspruchnahme des § 23 GBG ohne seine Eintragung einem Erwerber veräußern.«
* § 53, OGH **RS0115745** (`ECLI:AT:OGH0002:2001:RS0115745`): Der vorgemerkte Eigentümer (`eigentuemerstellung53`). »§ 53 Abs 1 GBG eröffnet dem Eigentümer der Liegenschaft die Möglichkeit einer Anmerkung der Rangordnung für die beabsichtigte Veräußerung, ohne zwischen dem einverleibten und bloß vorgemerkten Eigentümer zu unterscheiden. Letzterer erwirbt das Eigentumsrecht unter der Bedingung der späteren Rechtfertigung seiner Eintragung (§ 40 GBG), wobei die Rechtfertigung ex tunc wirkt. § 49 Abs 1 GBG ermöglicht alle Arten von Eintragungen gegen den vorgemerkten Eigentümer, auch die in § 53 Abs 1 GBG vorgesehene Anmerkung der Rangordnung. Dass der die Anmerkung bewilligende Beschluss gemäß § 54 GBG nur in einer einzigen Ausfertigung erteilt werden darf, verfolgt einen anderen, damit keineswegs in Widerspruch stehenden Sicherungszweck, nämlich die Sicherung dessen, der vom (einverleibten oder vorgemerkten) Eigentümer bücherliche Rechte im dafür angemerkten Rang erwirbt. § 54 GBG verbietet auch nur die mehrfache Ausfertigung eines Rangordnungsbeschlusses, nicht aber, dass mehrere verschiedene Rangordnungsbeschlüsse in Umlauf gebracht werden.«
* § 53, OGH **RS0131542** (`ECLI:AT:OGH0002:2017:RS0131542`): Außerbücherliche Gesamtrechtsnachfolge (Gemeindevereinigung). »Die die Antragslegitimation verschiedener außerbücherlicher Eigentümer rechtfertigende Erwägung, dass deren Rechtsposition mit jener des verbücherten Eigentümers vergleichbar ist, gilt auch für die Gesamtrechtsnachfolge infolge Vereinigung von Gemeinden nach § 6 Abs 2, § 8 Abs 1 stmk GemO. Auch die durch eine Gemeindevereinigung nach § 8 Abs 1 stmk GemO entstandene neue Gemeinde ist daher als außerbücherliche Gesamtrechtsnachfolgerin der beteiligten Gemeinden zur Antragstellung nach § 53 Abs 1 GBG legitimiert.«
* § 53, OGH **RS0134099** (`ECLI:AT:OGH0002:2022:RS0134099`): Lesart zu `anmerkung53`: eine Rangordnungserklärung je Grundbuchskörper nur einmal. »Die Bewilligung des Gesuchs auf Eintragung einer Anmerkung der Rangordnung für die beabsichtigte Veräußerung auf der Grundlage einer bereits einmal für eine solche Anmerkung der Rangordnung auf dem darin angeführten Grundbuchskörper verwendeten Rangordnungserklärung widerspricht § 53 Abs 4 GBG.«
* § 53, OGH **RS0060837** (`ECLI:AT:OGH0002:1979:RS0060837`): Weitere Rangordnung trotz wirksamer, nur zitiert. »Um die Anmerkung der Rangordnung kann auch dann angesucht werden, wenn noch wirksame Rangordnungen im Grundbuche eingetragen sind. Zur Erwirkung eines weiteren Rangordnungsbescheides solcher Art ist es nicht erforderlich, das rechtliche Interesse gesondert und ausdrücklich darzulegen. Es ist auch irrelevant, dass zwischen den Rangordnungsanmerkungsgesuchen keine Veränderung im Grundbuchsstand erfolgte.«
* § 53, OGH **RS0060522** (`ECLI:AT:OGH0002:1995:RS0060522`): Zusatz des Begünstigten in der Anmerkung zulässig, nur zitiert. »Der Wortlaut dieser Gesetzesbestimmung schließt die Anführung des Namens des Begünstigten und des Rechtsgrundes der Schuld nicht aus. Da er die Begründung der Rangordnung für jede beliebige Verpfändung zuläßt, ist nicht einzusehen, warum die Anmerkung der Rangordnung nicht für eine durch die Person des Gläubigers oder durch den Rechtsgrund der zu sichernden Forderung präzisierte beabsichtigte Verpfändung möglich sein sollte. Die Bestimmung des § 54 GBG, wonach von dem Rangordnungsbeschluß nur eine einzige Ausfertigung erteilt werden darf, steht der Anführung des Namens des Berechtigten im Rangordnungsbescheid nicht entgegen, weil in dieser Gesetzesbestimmung über den zulässigen Inhalt des Rangordnungsbeschlusses und der entsprechenden Anmerkung nichts ausgesagt wird. (Mit Besprechung der gegenteiligen Meinungen von Feil und Bartsch).«
* § 54, OGH **RS0060874** (`ECLI:AT:OGH0002:1992:RS0060874`): Lesart zu `weitereAusfertigung54`. »Die abhanden gekommene Ausfertigung kann nicht durch eine Zweitausfertigung ersetzt werden, sobald das Original der Ausfertigung nicht mehr der Verfügung des Grundbuchsgerichtes unterworfen ist. Dabei macht es keinen Unterschied, ob die erteilte Ausfertigung noch bei der Zustellabteilung, auf dem Postwege oder etwa infolge bei der Zustellung unterlaufener Fehler nicht in die richtigen Hände gelangt ist, weil sonst ein Mißbrauch nicht ausgeschlossen werden könnte.«
* § 54, OGH **RS0113246** (`ECLI:AT:OGH0002:2000:RS0113246`): Zum Zweck der einzigen Ausfertigung, nur zitiert. »Gemäß § 54 GBG darf von einem solchen Beschluss nur eine einzige Ausfertigung erteilt werden; diese ist, was § 56 Abs 1 GBG nochmals wiederholt und deshalb ausdrücklich die Vorlage der (einzigen) Beschlussausfertigung verlangt, mit der Bestätigung der vollzogenen Anmerkung zu versehen. Damit sollte sichergestellt werden, dass nur derjenige den angemerkten Rang ausnützen kann, der sich im körperlichen Besitz der Beschlussausfertigung befindet, sich also damit dem Grundbuchsgericht gegenüber ausweisen kann. Dieser Legitimationseffekt ginge verloren, ließe man die Verwendung von Kopien zu. Die Ausnützung der Rangordnung könnte nicht auf dem Original vermerkt werden, sodass der vom Gesetzgeber mit der Regelung des § 45 GBG verfolgte Zweck, jede mißbräuchliche Mehrfachverwendung eines Rangordnungsbeschlusses auszuschließen, vereitelt wäre.«
* § 54, OGH **RS0060866** (`ECLI:AT:OGH0002:1991:RS0060866`): Zustellung an eine andere Person, nur zitiert. »Die einzige Ausfertigung eines Rangordnungsbescheides kann über Antrag des ansuchenden Eigentümers auch einer anderen Person als ihm zugestellt werden.«
* § 54, OGH **RS0060845** (`ECLI:AT:OGH0002:1995:RS0060845`): Abgewiesene Anmerkung: das Rechtsmittelgericht entscheidet nicht selbst, nur zitiert. »Wird ein Antrag auf Anmerkung der Rangordnung zu Unrecht abgewiesen, so kann das Rechtsmittelgericht dem Antrag nicht selbst stattgeben, weil nur eine Ausfertigung des Rangordnungsbeschlusses erlassen werden darf. Das Rechtsmittelgericht hat in einem solchen Fall unter Aufhebung des angefochtenen Beschlusses einen Auftrag zur Beschlussfassung im Sinne der Stattgebung des Antrages zu erteilen.«
* § 57a, OGH **RFE0100021** (`ECLI:AT:LG00929:2013:RFE0100021`): LG (zweite Instanz): Zur Namensrangordnung gilt das Vorige nicht; nicht modelliert. »Der Begriff „besondere Urkunde“ im § 53 Abs 4 GBG ist nicht so zu verstehen, dass für die Rangordnungserklärung eine eigenständige Urkunde erstellt werden muss. Die Textierung „besondere“ Urkunde bedeutet lediglich, dass die Urkunde nicht nur den Anforderungen der §§ 26 und 27 GBG entsprechen, sondern auch jene nach § 32 Abs 1 GBG erfüllen muss. Die Rangordnungserklärung kann daher auch gemeinsam mit anderen Bestimmungen in eine einheitliche Urkunde aufgenommen werden. Die Rechtsprechung, wonach dann, wenn ein Antrag auf Anmerkung der Rangordnung zu Unrecht abgewiesen wurde, das Rechtsmittelgericht dem Antrag nicht selbst stattgeben darf, weil nur eine Ausfertigung des Rangordnungsbeschlusses erlassen werden darf, kommt bei der Namensrangordnung iSd § 57a GBG nicht zum Tragen Dies gilt auch im speziellen Fall der in § 57a Abs 4 GBG geregelten „Treuhänder-Namensrangordnung“.«
* § 57a, OGH **RS0130919** (`ECLI:AT:OGH0002:2016:RS0130919`): Namensrangordnung für Eigentümerpartner, nur zitiert. »Die Verwendung des Singulars in Bezug auf die Namensrangordnung nach § 57a GBG ist nicht als Einschränkung auf eine einzelne Person zu verstehen, sondern als Betonung der Individualisierung durch namentliche Anführung des Berechtigten an einem bestimmten bücherlichen Rang; die Namensrangordnung steht daher auch zur Verfügung, wenn der bücherliche Rang von Eigentümerpartnern (§ 13 WEG) gesichert werden soll.«
* § 57a, OGH **RS0130594** (`ECLI:AT:OGH0002:2016:RS0130594`): Lesart zu `loeschungsantrag57a`: beide Unterschriften beglaubigt. »Antrag oder schriftliche Zustimmung zur vorzeitigen Löschung einer Rangordnungsanmerkung bedürfen auch im Fall des § 57a Abs 4 GBG einer notariell oder gerichtlich beglaubigten Unterschrift sowohl des Eigentümers als auch des namentlich Berechtigten.«

Nicht übernommen: RS0060756, RS0082946, RS0060803 (bei §§ 56, 57), RS0004937, RS0121903, RS0116024, RWZ0000190.

**VwGH und VfGH:** abgefragt am 22. Dezember 2026: nur VwGH 90/16/0168 (`ECLI:AT:VWGH:1993:1990160168.X01`), 90/16/0204 (`ECLI:AT:VWGH:1993:1990160204.X03`) und 87/16/0055 (`ECLI:AT:VWGH:1988:1987160055.X02`) zu § 53, alle zur Gerichtsgebühr; nicht übernommen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 53 Abs 3 nennt die ‚Unterschrift der Gesuche‘; bei der Rangordnungserklärung (Abs 4 Satz 2) braucht das Gesuch keine beglaubigte Unterschrift.
* § 57a Abs 2 Satz 2 setzt für den Antrag des Begünstigten ein Jahr ab Ausstellung der Erklärung; ein Antrag des Eigentümers unterliegt dieser Frist nicht.

## Befunde

* **Wer darf (`eigentuemer_auch_vorgemerkt_und_erbe`).**
* **Nur eine Ausfertigung (`eine_ausfertigung`).**
* **Die Namensrangordnung braucht keine Vorlage (`namensrangordnung_ohne_vorlage`).**

## Annahmen

* Ob die Einverleibung oder Löschung nach dem Grundbuchsstand zulässig wäre (§ 53 Abs 3), ist eine `Wertung`.
* ‚Besondere Urkunde‘ (§ 53 Abs 4) wird nicht geprüft.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`beglaubigungHindert57a`): 5 Mutanten, 5 gültig,
5 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

Die Form der Bedingung und die Verweisung auf § 31 Abs 3 bis 5 (Beglaubigung), die Verwahrung der Erklärung (§ 53 Abs 4 Satz 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53, 54, 57a GBG, OGH RS0060724, RS0134099, RS0060874, RS0130594 | `eigentuemer_auch_vorgemerkt_und_erbe`, `eine_ausfertigung`, `namensrangordnung_ohne_vorlage`

/-! @nicht-modelliert 10001941/p53/abs3/satz2: Verweis auf § 31 Abs 3 bis 5 (Anforderungen an die Beglaubigung); ohne eigene Rechtsfolge hier.
    @nicht-modelliert 10001941/p53/abs4/satz4: Verwahrung der Erklärung außerhalb der Urkundensammlung, Geschäftsgang. -/

namespace AustrianLawLean.GBG.RangordnungGesuch

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen

/-- Wie die ansuchende Person zur Liegenschaft steht (§ 53 Abs 1). -/
inductive Stellung where
  | einverleibterEigentuemer
  | vorgemerkterEigentuemer
  | eingeantworteterErbeOhneEintragung
  /-- Außerbücherliche Gesamtrechtsnachfolge (etwa Gemeindevereinigung). -/
  | gesamtrechtsnachfolgerOhneEintragung
  | andere
  deriving DecidableEq, Repr

/-- § 53 Abs 1 Satz 1 mit der Rechtsprechung: Gilt die Person als ‚Eigentümer‘, der die Anmerkung verlangen kann? Der einverleibte Eigentümer nach dem Wortlaut,
    der vorgemerkte (RS0115745), der eingeantwortete Erbe (RS0060716, RS0060724) und der außerbücherliche Gesamtrechtsnachfolger (RS0131542) nach der
    Rechtsprechung; für andere sagt § 53 nichts.
    @key 10001941/p53/abs1/satz1 -/
def eigentuemerstellung53 : Stellung → Wertung
  | .andere => .offen
  | _ => .ja

/-- § 53 Abs 2: Kann die Anmerkung der beabsichtigten Abtretung oder Löschung der Forderung verlangt werden? Der Hypothekargläubiger ja; sonst sagt Abs 2 nichts.
    @key 10001941/p53/abs2 -/
def glaeubigerVerlangt53 (hypothekarglaeubiger : Bool) : Wertung := if hypothekarglaeubiger then .ja else .offen

/-- § 53 Abs 3 Satz 1 und Abs 4 Satz 2: Genügt die Unterschrift? Entweder ist die Unterschrift des Gesuches beglaubigt, oder, für Gesuche ab 1. Mai 2012,
    liegt eine beglaubigte Rangordnungserklärung bei; dann braucht das Gesuch keine beglaubigte Unterschrift.
    @key 10001941/p53/abs4/satz1
    @key 10001941/p53/abs4/satz2 -/
def unterschriftGenuegt53 (einlangen : Datum) (gesuchBeglaubigt erklaerungBeglaubigt : Bool) : Bool :=
  gesuchBeglaubigt || (neuesRecht .mai2012 einlangen && erklaerungBeglaubigt)

/-- § 53 Abs 3 Satz 1 und Abs 4: Ist die Anmerkung zu bewilligen? Befugnis (`eigentuemerstellung53` oder `glaeubigerVerlangt53`), Zulässigkeit der
    Eintragung nach dem Grundbuchsstand und die Unterschrift müssen zusammen vorliegen; aus derselben Erklärung nur einmal je Grundbuchskörper
    (Abs 4 Satz 3, RS0134099).
    @key 10001941/p53/abs3/satz1
    @key 10001941/p53/abs4/satz3 -/
def anmerkung53 (befugt zulaessigNachGrundbuch : Wertung) (unterschrift erklaerungFuerDenKoerperVerbraucht : Bool) : Wertung :=
  if erklaerungFuerDenKoerperVerbraucht || !unterschrift then .nein else Wertung.und befugt zulaessigNachGrundbuch

/-- § 53 Abs 1 Satz 3: Ist die Eintragung des Pfandrechtes im Rang der Anmerkung nach der Bedingung zulässig? Ohne Bedingung beschränkt Satz 3 nichts; mit ihr nur
    für dieselbe Forderung, für die schon im Rang einer unbedingten Anmerkung eine Pfandrechtseintragung bewilligt ist oder gleichzeitig bewilligt wird. Auf den
    Betrag oder Höchstbetrag und darauf, ob die Urkunde vor oder nach dem Gesuch errichtet ist (Satz 2), kommt es nicht an; die Funktion hat dafür keine Eingabe.
    @key 10001941/p53/abs1/satz2
    @key 10001941/p53/abs1/satz3 -/
def bedingungErfuellt53 (bedingungAufgenommen dieselbeForderung bereitsBewilligt gleichzeitigBewilligt : Bool) : Bool :=
  !bedingungAufgenommen || (dieselbeForderung && (bereitsBewilligt || gleichzeitigBewilligt))

/-- § 54 Satz 1 und 2: Ist eine Ausfertigung dieser Zahl mit Bestätigung in Ordnung? Nur eine darf erteilt werden; sie ist mit der Bestätigung der vollzogenen
    Anmerkung zu versehen.
    @key 10001941/p54/t1/satz1
    @key 10001941/p54/t1/satz2 -/
def ausfertigungOrdnungsgemaess54 (erteilt : Nat) (bestaetigungDerAnmerkung : Bool) : Bool :=
  erteilt == 1 && bestaetigungDerAnmerkung

/-- § 54 Satz 1 mit RS0060874: Kann eine zweite Ausfertigung ausgestellt werden? Ist das Original der Verfügung des Grundbuchsgerichtes entzogen (auch auf dem
    Postweg verloren), nein; solange das Gericht darüber verfügt, sagt der Rechtssatz nichts.
    * Keine eigene Stelle. -/
def weitereAusfertigung54 (originalUnterVerfuegungDesGerichtes : Bool) : Wertung :=
  if originalUnterVerfuegungDesGerichtes then .offen else .nein

/-- § 57a Abs 1 Satz 2: Muss für die Eintragung in der Rangordnung die Ausfertigung vorgelegt werden (§ 56 Abs 1)? Bei der Anmerkung an eine bestimmte Person
    nicht; die §§ 53, 55, 56 und 57 gelten sonst. Die Namensrangordnung gibt es seit 1. Mai 2012; vorher `offen`.
    @key 10001941/p57a/abs1/satz2 -/
def vorlageErforderlich57a (einlangen : Datum) (bestimmtePerson : Bool) : Wertung :=
  if !bestimmtePerson then .ja else if neuesRecht .mai2012 einlangen then .nein else .offen

/-- Wer den Antrag nach § 57a Abs 1 stellt. -/
inductive Antragsteller57a where
  | eigentuemer
  | zuBeguenstigender
  | dritter
  deriving DecidableEq, Repr

/-- § 57a Abs 1 und 2: Ist der Antrag auf Anmerkung an eine bestimmte Person möglich? Der Eigentümer kann ihn stellen (Abs 1); der Begünstigte nur mit dem
    Einverständnis des Eigentümers (§ 53 Abs 4) und innerhalb eines Jahres nach Ausstellung der Rangordnungserklärung (Abs 2). Vor dem 1. Mai 2012 gab es die
    Bestimmung nicht; für Dritte sagt sie nichts.
    @key 10001941/p57a/abs1/satz1
    @key 10001941/p57a/abs2/satz1
    @key 10001941/p57a/abs2/satz2 -/
def antrag57a (antragsteller : Antragsteller57a) (einverstaendnisDesEigentuemers : Bool) (ausstellung einlangen : Datum) : Wertung :=
  if !neuesRecht .mai2012 einlangen then .nein
  else match antragsteller with
    | .eigentuemer => .ja
    | .dritter => .offen
    | .zuBeguenstigender =>
      if einverstaendnisDesEigentuemers then
        let e := Datum.plusJahre ausstellung 1
        let gehemmt := fun guenstig => fristGB (tageSpaeter e (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit .zivilrecht (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false guenstig ausstellung.toTag e.toTag)) einlangen
        if gehemmt false = gehemmt true then gehemmt false else .offen
      else .nein

/-- § 57a Abs 2a: Ist der Antrag auf Löschung der Anmerkung vor Fristablauf zulässig? Antragsberechtigt sind Eigentümer und Berechtigter; die Löschung bedarf der
    schriftlichen Zustimmung beider mit beglaubigten Unterschriften (auch RS0130594). Gilt ab 1. Oktober 2020; vorher `offen`.
    @key 10001941/p57a/abs2a/satz1
    @key 10001941/p57a/abs2a/satz2 -/
def loeschungsantrag57a (einlangen : Datum) (antragstellerBefugt zustimmungEigentuemerBeglaubigt zustimmungBerechtigterBeglaubigt : Bool) : Wertung :=
  if !neuesRecht .oktober2020 einlangen then .offen
  else if !antragstellerBefugt then .offen
  else .ofBool (zustimmungEigentuemerBeglaubigt && zustimmungBerechtigterBeglaubigt)

/-- § 57a Abs 3: Ist die Anmerkung der Übertragung der Rangordnung möglich? Zustimmung des bisherigen Berechtigten mit beglaubigter Unterschrift; den Antrag stellt
    der bisherige oder der neue Berechtigte (sonst sagt Satz 3 nichts).
    @key 10001941/p57a/abs3/satz1
    @key 10001941/p57a/abs3/satz2
    @key 10001941/p57a/abs3/satz3 -/
def uebertragung57a (einlangen : Datum) (zustimmungBisherigerBeglaubigt antragVonBisherigemOderNeuem : Bool) : Wertung :=
  if !neuesRecht .mai2012 einlangen then .nein
  else if !zustimmungBisherigerBeglaubigt then .nein
  else if antragVonBisherigemOderNeuem then .ja else .offen

/-- § 57a Abs 4: Kann der als Treuhänder eingesetzte Rechtsanwalt oder Notar die Rangordnung ohne Nachweis einer Zustimmung zur Übertragung für eine von ihm
    vertretene Person ausnützen? Nur als solcher und für eine vertretene Person; sonst sagt Abs 4 nichts.
    @key 10001941/p57a/abs4/satz1
    @key 10001941/p57a/abs4/satz2 -/
def treuhaenderOhneUebertragung57a (einlangen : Datum) (treuhaenderIstAnwaltOderNotar fuerVertretene : Bool) : Wertung :=
  if neuesRecht .mai2012 einlangen && treuhaenderIstAnwaltOderNotar && fuerVertretene then .ja else .offen

/-- Der Beruf des Treuhänders. -/
inductive Treuhaenderberuf where
  | notar
  | rechtsanwalt
  deriving DecidableEq, Repr

/-- Warum der Treuhänder nicht handeln kann. -/
inductive Ausfall where
  | gestorben
  | berufsberechtigungVerloren
  | berufsberechtigungRuht
  deriving DecidableEq, Repr

/-- Wer an seiner Stelle auftritt. -/
inductive Vertretung where
  /-- Notariatssubstitut mit Bestellungsdekret (§§ 119, 122 NO). -/
  | notariatssubstitut (dekretVorgelegt : Bool)
  /-- Kammerkommissär mit Amtsbestätigung (§ 34a RAO). -/
  | kammerkommissaer (bestaetigungVorgelegt : Bool)
  /-- Amtsnachfolger eines Notars mit Nachweis der Ernennung auf dessen Stelle. -/
  | amtsnachfolger (ernennungNachgewiesen : Bool)
  deriving DecidableEq, Repr

/-- § 57a Abs 5: Darf die Vertretung die Rangordnung ausnützen? Für den Notar der Notariatssubstitut mit Dekret oder der Amtsnachfolger mit Ernennung, für den
    Rechtsanwalt der Kammerkommissär mit Bestätigung. Abs 5 Satz 1 setzt einen der drei Ausfälle voraus (dessen Art entscheidet nicht über die Vertretung);
    ohne Ausfall und für andere Zuordnungen sagt Abs 5 nichts, vor dem 1. Oktober 2020 `offen`.
    @key 10001941/p57a/abs5/satz1
    @key 10001941/p57a/abs5/satz2 -/
def vertretungNutzt57a (einlangen : Datum) (beruf : Treuhaenderberuf) (ausfall : Option Ausfall) (v : Vertretung) : Wertung :=
  if !neuesRecht .oktober2020 einlangen then .offen
  else match beruf, v with
    | .notar, .notariatssubstitut d => if ausfall.isSome then .ofBool d else .offen
    | .rechtsanwalt, .kammerkommissaer b => if ausfall.isSome then .ofBool b else .offen
    | .notar, .amtsnachfolger e => .ofBool e
    | _, _ => .offen

/-- § 57a Abs 6: Hindert die Beglaubigung der Unterschrift (auf Rangordnungsgesuch, Rangordnungserklärung oder Zustimmungserklärung) durch einen Notar dessen
    Bestellung als Treuhänder, die Übernahme oder den Antrag auf Ausnutzung? Nein (ab dem 1. 10. 2020); ohne Beglaubigung durch diesen Notar und davor sagt
    Abs 6 nichts.
    @key 10001941/p57a/abs6 -/
def beglaubigungHindert57a (einlangen : Datum) (notarHatBeglaubigt : Bool) : Wertung :=
  if neuesRecht .oktober2020 einlangen && notarHatBeglaubigt then .nein else .offen

/-- § 57a Abs 6. -/
theorem beglaubigung_hindert_nicht :
    beglaubigungHindert57a ⟨2020, 10, 1⟩ true = .nein ∧ beglaubigungHindert57a ⟨2020, 9, 30⟩ true = .offen ∧
      beglaubigungHindert57a ⟨2026, 1, 1⟩ false = .offen := by decide

/-- § 53: Eigentümerstellung nach Wortlaut und Rechtsprechung; der Hypothekargläubiger verlangt für seine Forderung. -/
theorem eigentuemer_auch_vorgemerkt_und_erbe :
    eigentuemerstellung53 .einverleibterEigentuemer = .ja ∧ eigentuemerstellung53 .vorgemerkterEigentuemer = .ja ∧
      eigentuemerstellung53 .eingeantworteterErbeOhneEintragung = .ja ∧ eigentuemerstellung53 .gesamtrechtsnachfolgerOhneEintragung = .ja ∧
      eigentuemerstellung53 .andere = .offen ∧ glaeubigerVerlangt53 true = .ja ∧ glaeubigerVerlangt53 false = .offen := by decide

/-- § 53 Abs 3 und 4: Ohne beglaubigte Unterschrift oder mit schon verbrauchter Erklärung keine Anmerkung; ab 1. Mai 2012 ersetzt die beglaubigte Erklärung die
    Beglaubigung des Gesuches, am 30. April 2012 noch nicht. -/
theorem unterschrift_und_einmaligkeit :
    unterschriftGenuegt53 ⟨2012, 5, 1⟩ false true = true ∧ unterschriftGenuegt53 ⟨2012, 4, 30⟩ false true = false ∧
      unterschriftGenuegt53 ⟨2000, 1, 1⟩ true false = true ∧ unterschriftGenuegt53 ⟨2026, 1, 1⟩ false false = false ∧
      anmerkung53 .ja .ja true false = .ja ∧ anmerkung53 .ja .ja false false = .nein ∧ anmerkung53 .ja .ja true true = .nein ∧
      anmerkung53 .offen .ja true false = .offen ∧ anmerkung53 .ja .nein true false = .nein := by decide

/-- § 53 Abs 1 Satz 3: Die Bedingung bindet an dieselbe Forderung. -/
theorem bedingte_verpfaendung :
    bedingungErfuellt53 false false false false = true ∧ bedingungErfuellt53 true true true false = true ∧
      bedingungErfuellt53 true true false true = true ∧ bedingungErfuellt53 true true false false = false ∧
      bedingungErfuellt53 true false true true = false := by decide

/-- § 54: Genau eine Ausfertigung mit Bestätigung; nach Verlust keine zweite. -/
theorem eine_ausfertigung :
    ausfertigungOrdnungsgemaess54 1 true = true ∧ ausfertigungOrdnungsgemaess54 2 true = false ∧ ausfertigungOrdnungsgemaess54 0 true = false ∧
      ausfertigungOrdnungsgemaess54 1 false = false ∧ weitereAusfertigung54 false = .nein ∧ weitereAusfertigung54 true = .offen := by decide

/-- § 57a Abs 1: Die Namensrangordnung braucht keine Vorlage, die gewöhnliche schon; vor dem 1. Mai 2012 offen. -/
theorem namensrangordnung_ohne_vorlage :
    vorlageErforderlich57a ⟨2012, 5, 1⟩ true = .nein ∧ vorlageErforderlich57a ⟨2012, 4, 30⟩ true = .offen ∧
      vorlageErforderlich57a ⟨2026, 1, 1⟩ false = .ja := by decide

/-- § 57a Abs 2 Satz 2: Ausstellung am 10. 3. 2025: Antrag des Begünstigten bis 10. 3. 2026 rechtzeitig, am 11. 3. nicht; ohne Einverständnis nie; vor 2012 nicht. -/
theorem antrag_des_beguenstigten_ein_jahr :
    antrag57a .zuBeguenstigender true ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧ antrag57a .zuBeguenstigender true ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein ∧
      antrag57a .zuBeguenstigender false ⟨2025, 3, 10⟩ ⟨2025, 4, 1⟩ = .nein ∧ antrag57a .eigentuemer false ⟨2020, 1, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧
      antrag57a .dritter true ⟨2025, 3, 10⟩ ⟨2025, 4, 1⟩ = .offen ∧ antrag57a .eigentuemer true ⟨2012, 1, 1⟩ ⟨2012, 4, 30⟩ = .nein := by decide

/-- § 57a Abs 2a: Löschung nur mit beiden beglaubigten Zustimmungen, ab 1. Oktober 2020. -/
theorem loeschung_braucht_beide_zustimmungen :
    loeschungsantrag57a ⟨2020, 10, 1⟩ true true true = .ja ∧ loeschungsantrag57a ⟨2020, 10, 1⟩ true true false = .nein ∧
      loeschungsantrag57a ⟨2020, 10, 1⟩ true false true = .nein ∧ loeschungsantrag57a ⟨2020, 9, 30⟩ true true true = .offen ∧
      loeschungsantrag57a ⟨2026, 1, 1⟩ false true true = .offen := by decide

/-- § 57a Abs 3 und 4. -/
theorem uebertragung_und_treuhand :
    uebertragung57a ⟨2026, 1, 1⟩ true true = .ja ∧ uebertragung57a ⟨2026, 1, 1⟩ false true = .nein ∧ uebertragung57a ⟨2026, 1, 1⟩ true false = .offen ∧
      uebertragung57a ⟨2012, 4, 30⟩ true true = .nein ∧ treuhaenderOhneUebertragung57a ⟨2026, 1, 1⟩ true true = .ja ∧
      treuhaenderOhneUebertragung57a ⟨2026, 1, 1⟩ false true = .offen ∧ treuhaenderOhneUebertragung57a ⟨2026, 1, 1⟩ true false = .offen ∧
      treuhaenderOhneUebertragung57a ⟨2012, 4, 30⟩ true true = .offen := by decide

/-- § 57a Abs 5: Substitut nur mit Dekret, nur für den Notar; Kommissär nur für den Rechtsanwalt. -/
theorem vertretung_des_treuhaenders :
    vertretungNutzt57a ⟨2026, 1, 1⟩ .notar (some .gestorben) (.notariatssubstitut true) = .ja ∧
      vertretungNutzt57a ⟨2026, 1, 1⟩ .notar (some .gestorben) (.notariatssubstitut false) = .nein ∧
      vertretungNutzt57a ⟨2026, 1, 1⟩ .notar none (.notariatssubstitut true) = .offen ∧
      vertretungNutzt57a ⟨2026, 1, 1⟩ .rechtsanwalt (some .berufsberechtigungRuht) (.kammerkommissaer true) = .ja ∧
      vertretungNutzt57a ⟨2026, 1, 1⟩ .rechtsanwalt (some .berufsberechtigungVerloren) (.kammerkommissaer false) = .nein ∧
      vertretungNutzt57a ⟨2026, 1, 1⟩ .rechtsanwalt none (.kammerkommissaer true) = .offen ∧
      vertretungNutzt57a ⟨2026, 1, 1⟩ .rechtsanwalt (some .gestorben) (.notariatssubstitut true) = .offen ∧
      vertretungNutzt57a ⟨2026, 1, 1⟩ .notar none (.amtsnachfolger true) = .ja ∧
      vertretungNutzt57a ⟨2026, 1, 1⟩ .notar none (.amtsnachfolger false) = .nein ∧
      vertretungNutzt57a ⟨2020, 9, 30⟩ .notar (some .gestorben) (.notariatssubstitut true) = .offen := by decide

/-- Frühjahr 2020, Grenztage: Ausstellung am 21. März 2019 (Ende 21. März 2020, ein Samstag: `offen` nach dem 23. März), am 22. März 2019 (40 Tage länger, 4. Mai) und am 1. Juni 2019 (13. Juli). -/
example :
    antrag57a .zuBeguenstigender true ⟨2019, 3, 21⟩ ⟨2020, 3, 23⟩ = .ja ∧
    antrag57a .zuBeguenstigender true ⟨2019, 3, 21⟩ ⟨2020, 4, 1⟩ = .offen ∧
    antrag57a .zuBeguenstigender true ⟨2019, 3, 21⟩ ⟨2020, 5, 4⟩ = .nein ∧
    antrag57a .zuBeguenstigender true ⟨2019, 3, 22⟩ ⟨2020, 5, 4⟩ = .ja ∧
    antrag57a .zuBeguenstigender true ⟨2019, 3, 22⟩ ⟨2020, 5, 5⟩ = .nein ∧
    antrag57a .zuBeguenstigender true ⟨2019, 6, 1⟩ ⟨2020, 7, 13⟩ = .ja ∧
    antrag57a .zuBeguenstigender true ⟨2019, 6, 1⟩ ⟨2020, 7, 14⟩ = .nein := by decide +kernel

end AustrianLawLean.GBG.RangordnungGesuch
