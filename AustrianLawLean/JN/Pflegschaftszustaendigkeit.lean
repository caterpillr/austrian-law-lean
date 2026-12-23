import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.InlaendischeGerichtsbarkeit
import AustrianLawLean.JN.Zustaendigkeitsdauer
import AustrianLawLean.JN.WahlgerichtsstandNetzUndReise

/-!
# Abstammung, Pflegschaft, Erwachsenenschutz und Kuratel (§§ 108 bis 112 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 108 (`NOR40046894`), § 109 (`NOR40192657`), § 109a (`NOR40194101`), § 109b (`NOR40243725`), § 110 (`NOR40192659`), § 111 (`NOR40192660`), § 112 (`NOR12020904`).

Zitate:
* **§ 108 JN:**
  * § 108 Abs 1 Satz 1: „Für Abstammungsverfahren nach dem Ersten Abschnitt des II.“
  * § 108 Abs 1 Satz 2: „Hauptstücks des Außerstreitgesetzes einschließlich allfälliger damit verbundener gesetzlicher Ansprüche ist das Gericht zuständig, das zur Führung der Pflegschaft für das minderjährige Kind berufen ist, sonst das Gericht, in dessen Sprengel das Kind seinen gewöhnlichen Aufenthalt hat; mangels eines solchen im Inland das Gericht, in dessen Sprengel die Mutter ihren gewöhnlichen Aufenthalt hat, sonst das Gericht, in dessen Sprengel ein Mann, zu dem die Abstammung oder Nichtabstammung des Kindes festzustellen ist, seinen gewöhnlichen Aufenthalt hat; fehlt auch ein solcher im Inland, das Bezirksgericht Innere Stadt Wien.“
  * § 108 Abs 2: „Solange ein Abstammungsverfahren von einem Gericht geführt wird, ist dieses auch für weitere, das gleiche Kind betreffende Abstammungsverfahren zuständig.“
  * § 108 Abs 3: „Die inländische Gerichtsbarkeit für die im Abs. 1 genannten Angelegenheiten ist gegeben, wenn das Kind, der festgestellte oder festzustellende Vater oder die Mutter des Kindes österreichischer Staatsbürger ist oder das Kind oder der festgestellte oder festzustellende Vater seinen gewöhnlichen Aufenthalt im Inland hat.“
* **§ 109 JN:**
  * § 109 Abs 1: „Zur Besorgung der Geschäfte, die nach den Bestimmungen über die Rechte zwischen Eltern und minderjährigen Kindern, die Obsorge einer anderen Person, die Erwachsenenvertretung sowie die Vorsorgevollmacht und die Kuratel dem Gericht (Pflegschaftsgericht) obliegen, ist das Gericht zuständig, in dessen Sprengel der Minderjährige seinen oder die sonstige schutzberechtigte Person ihren gewöhnlichen Aufenthalt, mangels eines solchen im Inland den Aufenthalt hat; handelt es sich um eine juristische Person oder ein sonstiges parteifähiges Gebilde, so ist der Sitz maßgebend.“
  * § 109 Abs 2: „Fehlt ein Aufenthalt im Inland, so ist das Gericht zuständig, in dessen Sprengel der gesetzliche Vertreter seinen gewöhnlichen Aufenthalt hat; mangels eines solchen im Inland, sofern es sich um einen Minderjährigen handelt, das Gericht, in dessen Sprengel ein Elternteil den gewöhnlichen Aufenthalt hat, sofern es sich um eine sonstige schutzberechtigte Person handelt, das Gericht ihres letzten gewöhnlichen Aufenthalts im Inland; sonst das Bezirksgericht Innere Stadt Wien.“
* **§ 109a JN:**
  * § 109a Satz 1: „Zur Behandlung eines aus dem Ausland einlangenden Antrags auf Rückführung eines Kindes im Sinn des Übereinkommens vom 25. Oktober 1980, BGBl. Nr. 512/1988, über die zivilrechtlichen Aspekte internationaler Kindesentführung (im Folgenden: HKÜ) ist das Bezirksgericht am Sitz des Gerichtshofs erster Instanz, in dessen Sprengel sich das Kind aufhält, zuständig; für den Sprengel des Landesgerichts für Zivilrechtssachen Wien das Bezirksgericht Innere Stadt Wien, für den Sprengel des Landesgerichts für Zivilrechtssachen Graz das Bezirksgericht Graz-Ost.“
  * § 109a Satz 2: „Zur Entscheidung über Anträge auf persönlichen Verkehr mit dem Kind (Art. 21 HKÜ) ist das in § 109 genannte Bezirksgericht zuständig.“
* **§ 109b JN:**
  * § 109b: „Für die Anerkennung und Vollstreckbarerklärung ausländischer Entscheidungen über die Obsorge und die persönlichen Kontakte, zum Schutz eines Erwachsenen (§ 131a Z 1 AußStrG) sowie für die Anerkennung, Vollstreckbarerklärung und Vollstreckung ausländischer Maßnahmen zum Schutz eines Erwachsenen (§ 131a Z 2 AußStrG) ist das in § 109 bezeichnete Bezirksgericht zuständig, soweit nicht nach Völkerrecht oder in Rechtsakten der Europäischen Union anderes bestimmt ist.“
* **§ 110 JN:**
  * § 110 Abs 1 Satz 1: „Für die im § 109 genannten Angelegenheiten ist die inländische Gerichtsbarkeit gegeben, wenn der Minderjährige oder die sonstige schutzberechtigte Person“
  * § 110 Abs 1 Z 1: „österreichischer Staatsbürger ist oder“
  * § 110 Abs 1 Z 2: „den gewöhnlichen Aufenthalt oder, soweit es um dringende Maßnahmen geht, zumindest seinen Aufenthalt im Inland hat oder“
  * § 110 Abs 1 Z 3: „Vermögen im Inland hat, soweit es um dieses Vermögen betreffende Maßnahmen geht.“
  * § 110 Abs 2 Satz 1: „Hat der österreichische Minderjährige oder die sonstige schutzberechtigte Person den gewöhnlichen Aufenthalt oder Vermögen im Ausland oder handelt es sich um einen ausländischen Minderjährigen oder eine ausländische sonstige schutzberechtigte Person, so kann das Gericht von der Einleitung oder Fortsetzung des Verfahrens absehen, soweit und solange durch die im Ausland getroffenen oder zu erwartenden Maßnahmen die Rechte und Interessen des Minderjährigen oder der sonstigen schutzberechtigten Person ausreichend gewahrt werden.“
  * § 110 Abs 2 Satz 2: „Im Falle eines österreichischen Minderjährigen ist vor der Entscheidung die Bezirksverwaltungsbehörde zu hören, in deren Sprengel das Gericht seinen Sitz hat.“
* **§ 111 JN:**
  * § 111 Abs 1: „Wenn dies im Interesse eines Minderjährigen oder einer sonst schutzberechtigten Person gelegen erscheint, insbesondere wenn dadurch die wirksame Handhabung des pflegschaftsgerichtlichen Schutzes voraussichtlich gefördert wird, kann das zur Besorgung der pflegschaftsgerichtlichen Geschäfte zuständige Gericht von Amts wegen oder auf Antrag seine Zuständigkeit ganz oder zum Teil einem anderen Gericht übertragen.“
  * § 111 Abs 2 Satz 1: „Die Übertragung wird wirksam, wenn das andere Gericht die Zuständigkeit oder die ihm übertragenen Geschäfte übernimmt.“
  * § 111 Abs 2 Satz 2: „Im Falle der Weigerung des anderen Gerichtes bedarf die Übertragung zu ihrer Wirksamkeit der Genehmigung des den beiden Gerichten zunächst übergeordneten gemeinsamen höheren Gerichtes.“
* **§ 112 JN:**
  * § 112 Abs 1: „Welche Gerichte zur Bestellung eines Curators für einzelne Streitsachen oder Geschäfte berufen sind, ist nach den für einzelne Fälle von Curatelen erlassenen besonderen Vorschriften, nach den Bestimmungen des bürgerlichen Rechtes und endlich nach den für das gerichtliche Verfahren geltenden Bestimmungen zu beurtheilen.“
  * § 112 Abs 2: „In Ermanglung einer anderweitigen Vorschrift ist für die Bestellung eines Curators das Bezirksgericht zuständig, bei welchem die um die Bestellung eines Curators ansuchende Partei zur Zeit des Ansuchens ihren allgemeinen Gerichtsstand in Streitsachen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** § 108 für Anträge nach dem 31. Dezember 2004 (Art. 32 § 3 Abs 1 AußStr-BegleitG, BGBl. I Nr. 112/2003). § 109 rechnet
nach der geltenden Fassung (Art. 17 § 1 BGBl. I Nr. 59/2017: Verfahren, die nach dem 30. Juni 2018 anhängig werden); die Kette stimmt nach
dem RIS-Text mit den Fassungen seit 1. Mai 1983 (`NOR12020900`, `NOR40013439`) überein. §§ 109a und 109b in dieser Gestalt seit
1. September 2017 (Art. 7 BGBl. I Nr. 130/2017; § 109a war bis dahin eine Anerkennungsregel, die nun § 109b ist). Die Anerkennungsregel
zur Obsorge gibt es seit 1. März 2001 (`NOR40013440`); den Erwachsenenschutz nennen die Fassungen seit 1. November 2013
(`NOR40154195`, `NOR40194100`). § 110 entspricht seit 1983 dem Text der früheren
Fassung (`NOR12020902`), § 111 sachlich seit 1983. § 112 seit 1898.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: § 108 (1 Treffer), § 109 (72), § 109a (5), § 109b (0), § 110 (23), § 111 (84), § 112 (10).
Nicht abgefragt: VwGH und VfGH.

* § 109, OGH **RS0047944** (`ECLI:AT:OGH0002:1983:RS0047944`, 3Ob621/83): »Für die Ermittlung der Zuständigkeit ist nur von Belang, wo die Kinder am Tag der Einleitung des pflegschaftsgerichtlichen Verfahrens im Inland einen gewöhnlichen Aufenthalt oder mangels eines solchen einen Aufenthalt hatten.« Einordnung: Maßgebend ist der Zeitpunkt der Einleitung; Eingaben sind die Umstände dann.
* § 109, OGH **RS0046068** (`ECLI:AT:OGH0002:1952:RS0046068`, 1Nd2/52): »§ 29 JN gilt auch für das Außerstreitverfahren. Die Zuständigkeit des Pflegschaftsgerichtes bei minderjährigen ehelichen Kindern ändert sich nicht jedesmal mit dem Wechsel des Wohnsitzes des Vaters.« Einordnung: § 29 gilt auch im Außerstreitverfahren; Satz `jnPflegschaftBleibtBeiVerlegung`.
* § 109, OGH **RS0046938** (`ECLI:AT:OGH0002:1989:RS0046938`, 3Ob552/88): »Zu den im § 109 genannten Geschäften gehört auch die Festsetzung des gesetzlichen Unterhaltes.« Einordnung: Unterhalt gehört zu den Angelegenheiten; siehe `JN.Familienzustaendigkeit`.
* § 109, OGH **RS0046352** (`ECLI:AT:OGH0002:1981:RS0046352`, 6Ob608/81): »Die gesetzliche Zuständigkeitsordnung ist im außerstreitigen Verfahren der Parteiendisposition entzogen. Ihr liegt eine vom Gesetzgeber als typisch angenommene Interessenlage zugrunde. Soweit im Einzelfall die tatsächlichen Interessen der Beteiligten davon abweichen, ermöglicht die Regelung nach § 111 JN eine entsprechende Anpassung. Zweckmäßigkeitserwägungen gestatten es aber nicht, sich über die zwingende Zuständigkeitsregelung nach § 109 JN und über die Bestimmung des § 44 JN hinwegzusetzen.« Einordnung: Keine Verfügung der Parteien über die Zuständigkeit; keine Eingabe dafür.
* § 110, OGH **RS0099363** (`ECLI:AT:OGH0002:1983:RS0099363`, 3Ob582/83): »Die Entscheidung der Frage, ob gemäß § 110 Abs 2 nF JN von der Einleitung oder Fortsetzung eines inländischen Verfahrens abgesehen wird oder nicht, wird vom Ermessen des inländischen Gerichtes abhängig gemacht, das sich nur am Wohle des Kindes, nämlich der ausreichenden Wahrung seiner Interessen durch die Behörden des ausländischen Staates zu orientieren hat. Haben die Entscheidungen der Vorinstanzen auf das Wohl des Kindes Bedacht genommen, liegen Nullität wegen mangelnder inländischer Gerichtsbarkeit und offenbare Gesetzwidrigkeit nicht vor.« Einordnung: Das Absehen steht im Ermessen nach dem Kindeswohl; nicht berechnet, nur erlaubt.
* § 110, OGH **RS0133302** (`ECLI:AT:OGH0002:2020:RS0133302`, 6Ob125/20f): »1) Art 1 Abs 2 lit e) Brüssel IIa-VO erfasst die pflegschaftsgerichtliche Genehmigung des zugrundeliegenden Rechtsgeschäfts und die Genehmigung einer Klagsführung des Kindes. 2) Die Regelung der JN ist im Anwendungsbereich der Brüssel IIa-VO lediglich subsidiär anzuwenden.« Einordnung: Neben Brüssel IIa nur subsidiär; Eingabe `vorrang`.
* § 110, OGH **RS0102769** (`ECLI:AT:OGH0002:1996:RS0102769`, 3Ob2008/96g): »Vermögen im Sinn des § 110 Abs 1 Z 3 JN ist zwar auch eine bei einem österreichischen Gericht geltend gemachte oder geltend zu machende Forderung. § 110 Abs 1 Z 3 JN ist aber teleologisch dahin zu reduzieren, daß für einen prozeßunfähigen Ausländer, für den sein Heimatstaat die erforderlichen Maßnahmen nicht getroffen hat, zwecks Einbringung einer Klage vor einem österreichischen Gericht nur dann ein Sachwalter zu bestellen ist, wenn er fürsorgebedürftig ist, das heißt, wenn es sich um dringende Maßnahmen gerade in bezug auf diese Forderung handelt.« Einordnung: Einschränkende Auslegung der Z 3; nicht modelliert.
* § 111, OGH **RS0046164** (`ECLI:AT:OGH0002:1971:RS0046164`, 5Ob71/71): »Trotz Rechtskraft des Übertragungsbeschlusses bleibt die Zuständigkeit des bisherigen Pflegschaftsgerichtes und damit seine Verpflichtung, das Verfahren weiterzuführen solange aufrecht, bis das andere Gericht die Pflegschaftssache übernimmt oder die Übertragung vom gemeinsamen Oberlandesgericht bzw dem OGH genehmigt wird.« Einordnung: Bis zur Übernahme oder Genehmigung bleibt das übertragende Gericht zuständig.
* § 111, OGH **RS0046972** (`ECLI:AT:OGH0002:1973:RS0046972`, 5Ob236/73): »Ein Antrag, über den noch nicht entschieden wurde, ist kein stichhältiger Grund, die Übernahme der Pflegschaftssache zu verweigern. Es würde dem Zweck des § 111 JN weitgehend zunichte machen, wenn die Parteien eine im Interesse der Pflegebefohlenen notwendige Übertragung der Zuständigkeit dadurch verhindern könnten, dass sie laufend unbegründete Anträge stellen.« Einordnung: Betrifft die Weigerung des übernehmenden Gerichts; keine Aussage, dass offene Anträge nie gegen die Übertragung sprechen.
* § 111, OGH **RS0047027** (`ECLI:AT:OGH0002:1994:RS0047027`, 4Nd501/94): »Ist über den Antrag eines Elternteils, ihm allein die Obsorge über das Kind zuzuweisen, noch nicht entschieden, dann ist die Übertragung der Zuständigkeit an ein anderes Gericht in aller Regel unzweckmäßig.« Einordnung: Zur Zweckmäßigkeit (Abs 1); gehört zur Eingabe `imInteresse`.
* § 111, OGH **RS0047032** (`ECLI:AT:OGH0002:1992:RS0047032`, 5Nd512/92): »Offene Anträge (hier: bezüglich Zuteilung der Obsorge beziehungsweise Änderung des Besuchsrechtes) sprechen im Allgemeinen nicht gegen eine Zuständigkeitsübertragung, es sei denn, dem übertragenden Gericht käme zur Entscheidung eine besondere Sachkenntnis zu.« Einordnung: Regel mit Ausnahme zur Zweckmäßigkeit; gehört zur Eingabe `imInteresse`, zusammen mit RS0047027.
* § 111, OGH **RS0046967** (`ECLI:AT:OGH0002:1987:RS0046967`, 5Nd506/87): »Eine Übertragung der Zuständigkeit von einem inländischen Gericht an ein anderes inländisches kommt bei einem österreichischen Minderjährigen mit gewöhnlichem Aufenthalt im Ausland erst in Betracht, wenn die Fortsetzung des Verfahrens im Sinne des § 110 Abs 2 JN geboten ist.« Einordnung: Vorrang der Frage nach § 110 Abs 2 vor der Übertragung; nicht gesondert modelliert, gehört zur Eingabe `imInteresse`.
* § 111, OGH **RS0128772** (`ECLI:AT:OGH0002:2013:RS0128772`, 2Nc5/13b): »Gibt das Gericht, dem die Zuständigkeit übertragen wurde, seine Weigerung dem übertragenden Gericht kund, so ist der Übertragungsbeschluss den Parteien zuzustellen und seine Rechtskraft abzuwarten. Danach ist der Akt dem gemeinsam übergeordneten Gericht zur Entscheidung nach § 111 Abs 2 JN vorzulegen.« Einordnung: Nach einer Weigerung zählt die Genehmigung erst nach Rechtskraft; Eingabe `beschlussRechtskraeftig`.
* § 111, OGH **RS0047067** (`ECLI:AT:OGH0002:1981:RS0047067`, 8Nd503/81): »Ohne rechtskräftigen Übertragungsbeschluss nach § 111 Abs 1 JN kommt eine Entscheidung des OGH (nach § 111 Abs 2 JN) nicht in Betracht (6 Nd 539/78, 6 Nd 542/78).« Einordnung: Ebenso; Eingabe `beschlussRechtskraeftig`.
* § 111, OGH **RS0107254** (`ECLI:AT:OGH0002:1997:RS0107254`, 7Ob2435/96f): »Die Übertragung der Zuständigkeit gemäß § 111 Abs 1 JN setzt voraus, dass das übertragende Gericht auch bisher nach dem Gesetz zur Besorgung der Sachwalterschaftssache zuständig war. Andernfalls hat es in jeder Lage des Verfahrens seine Unzuständigkeit auszusprechen und die Sache an das zuständige Gericht zu überweisen.« Einordnung: Nur das zuständige Gericht kann übertragen; Eingabe `uebertragendesGerichtZustaendig`.
* § 111, OGH **RS0047013** (`ECLI:AT:OGH0002:1979:RS0047013`, 1Nd506/79): »Wenn das andere Gericht die Übernahme der Zuständigkeit auf Grund neuer Umstände mit der Begründung verweigert, daß die Voraussetzungen des § 111 Abs 1 JN nicht gegeben sind, kann das bisherige Pflegschaftsgericht die Fortdauer seiner Zuständigkeit anerkennen, indem es den Übertragungsbeschluß widerruft. Die Rechtskraft des Übertragungsbeschlusses steht dem nicht im Wege, wenn sich der maßgebliche Sachverhalt geändert hat.« Einordnung: Die Übertragung kann widerrufen werden; nicht modelliert.
* § 111, OGH **RS0123194** (`ECLI:AT:OGH0002:2008:RS0123194`, 3Nc1/08i): »§ 111 JN ist auf Unterhaltsverfahren volljähriger Kinder weder unmittelbar noch im Wege der Analogie anwendbar. Der volljährige Antragsteller steht nicht mehr unter dem besonderen pflegschaftsbehördlichen Schutz, den das Gesetz Minderjährigen zukommen lässt.« Einordnung: Die Rechtsprechung zu § 111 betrifft bei Erwachsenen nicht den Unterhalt; nicht modelliert.
* § 112, OGH **RS0046894** (`ECLI:AT:OGH0002:1958:RS0046894`, 1Nd185/57): »Nach § 112 Abs 2 JN kommt es nicht auf den allgemeinen Gerichtsstand des Vertreters des Antragstellers, sondern auf den des Antragstellers selbst an.« Einordnung: Allgemeiner Gerichtsstand der ansuchenden Partei.
* § 112, OGH **RS0046821** (`ECLI:AT:OGH0002:1958:RS0046821`, 1Nd185/57): »Für die Bestellung eines Kurators für eine Partei, die im Inlande keinen allgemeinen Gerichtsstand, Wohnsitz oder Aufenthalt hat, besteht im Inlande keine örtliche Zuständigkeit. Ein diesbezüglicher Antrag im Zuständigkeitsstreit zweier inländischer Gerichte zu entscheiden, wird durch den Ausspruch, daß keines der Gerichte zuständig sei, erledigt.« Einordnung: Ohne allgemeinen Gerichtsstand keine örtliche Zuständigkeit nach Abs 2; das Ergebnis ist leer.

Die Treffer zu § 109a betreffen die frühere Anerkennungsregel.

## Spannungen

**Wortlautfragen ohne belegtes Auseinandergehen:**

* § 108 Abs 2 sagt, das Gericht des laufenden Verfahrens sei ‚auch‘ zuständig. Ob es Abs 1 verdrängt, lässt das Modell offen und nennt
  beide.
* § 111 Abs 2 verlangt bei Weigerung die Genehmigung des höheren Gerichts; ob und wann eine Weigerung vorliegt, ist Eingabe. Die
  Rechtskraft des Übertragungsbeschlusses nennt der Text nicht; die Rechtsprechung verlangt sie vor der Vorlage (RS0128772, RS0047067).

## Befunde

* § 108 Abs 3 nennt beim gewöhnlichen Aufenthalt das Kind und den Vater, nicht die Mutter.
* § 110 Abs 2 erlaubt, von dem Verfahren abzusehen; er verpflichtet nicht.

## Annahmen

* Die Sprengel sind nur inländische.
* Die Übernahme macht die Übertragung nach dem Modell ohne Rücksicht auf die Rechtskraft wirksam; ob sie vor der Rechtskraft wirkt, ist
  nicht geprüft.

## Nicht modelliert

Die HKÜ- und EuErbVO-Verfahren selbst, Brüssel IIb, das HKsÜ, die Auswahl des Kurators, die besonderen Vorschriften des § 112 Abs 1
(siehe `AussStrG/Pflegschaft`, `AussStrG/Kindesrueckfuehrung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 108 bis 112 JN, OGH RS0047944, RS0046068, RS0046164 | `jnPflegschaftKette`, `jnUebertragungWirksam`

namespace AustrianLawLean.JN.Pflegschaftszustaendigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.JN.InlaendischeGerichtsbarkeit (Gerichtsbarkeit)
open AustrianLawLean.JN.Zustaendigkeitsdauer (Aenderung Dauer dauer)
open AustrianLawLean.JN.WahlgerichtsstandNetzUndReise (Angebot angebotBei)

/-- Zuständiges Gericht. -/
inductive Ziel where
  | sprengel (s : List Nat)
  | innereStadtWien
  | nichtInKraft
  deriving DecidableEq, Repr

/-- Erstes nichtleeres Glied einer Kette, sonst Innere Stadt Wien. -/
def kette : List (List Nat) → Ziel
  | [] => .innereStadtWien
  | g :: rest => if g ≠ [] then .sprengel g else kette rest

/-! ## § 108 Abstammung -/

structure Abstammung where
  pflegschaftsgericht : List Nat
  kind : List Nat
  mutter : List Nat
  mann : List Nat
  antragAm : Datum
  /-- Gericht eines laufenden Abstammungsverfahrens über das gleiche Kind. -/
  laufend : Option Nat

/-- § 108 Abs 1: Pflegschaftsgericht, gewöhnlicher Aufenthalt des Kindes, der Mutter, eines Mannes, sonst Innere Stadt Wien.
@key 10001697/p108/abs1/satz1
@key 10001697/p108/abs1/satz2 -/
def abstammungNachAbs1 (a : Abstammung) : Ziel :=
  if Datum.le a.antragAm ⟨2004, 12, 31⟩ then .nichtInKraft else kette [a.pflegschaftsgericht, a.kind, a.mutter, a.mann]

/-- § 108 Abs 1 und 2: dazu das Gericht eines laufenden Verfahrens.
@key 10001697/p108/abs2 -/
def abstammungsgerichte (a : Abstammung) : Ziel × Option Nat :=
  (abstammungNachAbs1 a, if abstammungNachAbs1 a = .nichtInKraft then none else a.laufend)

/-- § 108 Abs 3: inländische Gerichtsbarkeit, mit Vorbehalt für vorrangiges Recht.
@key 10001697/p108/abs3 -/
def abstammungGerichtsbarkeit (vorrang : Bool) (kindAT vaterAT mutterAT kindAufenthalt vaterAufenthalt : Bool) : Gerichtsbarkeit :=
  if vorrang then .nachVorrangigemRecht
  else if kindAT || vaterAT || mutterAT || kindAufenthalt || vaterAufenthalt then .besteht else .nichtNachDiesemAbsatz

theorem jnAbstammungKette :
    abstammungNachAbs1 ⟨[1], [2], [3], [4], ⟨2026, 1, 1⟩, none⟩ = .sprengel [1] ∧
      abstammungNachAbs1 ⟨[], [2], [3], [4], ⟨2026, 1, 1⟩, none⟩ = .sprengel [2] ∧
      abstammungNachAbs1 ⟨[], [], [3], [4], ⟨2026, 1, 1⟩, none⟩ = .sprengel [3] ∧
      abstammungNachAbs1 ⟨[], [], [], [4], ⟨2026, 1, 1⟩, none⟩ = .sprengel [4] ∧
      abstammungNachAbs1 ⟨[], [], [], [], ⟨2026, 1, 1⟩, none⟩ = .innereStadtWien ∧
      abstammungNachAbs1 ⟨[1], [], [], [], ⟨2004, 12, 31⟩, none⟩ = .nichtInKraft ∧
      abstammungNachAbs1 ⟨[1], [], [], [], ⟨2005, 1, 1⟩, none⟩ = .sprengel [1] ∧
      abstammungsgerichte ⟨[1], [], [], [], ⟨2026, 1, 1⟩, some 9⟩ = (.sprengel [1], some 9) ∧
      abstammungsgerichte ⟨[1], [], [], [], ⟨2004, 1, 1⟩, some 9⟩ = (.nichtInKraft, none) := by decide

theorem jnAbstammungGerichtsbarkeit :
    abstammungGerichtsbarkeit false false false true false false = .besteht ∧
      abstammungGerichtsbarkeit false false false false true false = .besteht ∧
      abstammungGerichtsbarkeit false false false false false true = .besteht ∧
      abstammungGerichtsbarkeit false false true false false false = .besteht ∧
      abstammungGerichtsbarkeit false true false false false false = .besteht ∧
      abstammungGerichtsbarkeit false false false false false false = .nichtNachDiesemAbsatz ∧
      abstammungGerichtsbarkeit true true true true true true = .nachVorrangigemRecht := by decide

/-! ## § 109 Pflegschaft -/

inductive Schutzperson where
  | minderjaehrig
  | sonstigeSchutzberechtigte
  /-- Juristische Person oder sonstiges parteifähiges Gebilde. -/
  | gebilde (sitz : List Nat)
  deriving DecidableEq, Repr

structure Lage109 where
  /-- Gewöhnlicher Aufenthalt der schutzberechtigten Person im Inland. -/
  gewoehnlich : List Nat
  aufenthalt : List Nat
  vertreterGewoehnlich : List Nat
  elternGewoehnlich : List Nat
  /-- Sprengel des letzten gewöhnlichen Aufenthalts im Inland. -/
  letzter : List Nat

/-- § 109 Abs 1 und 2.
@key 10001697/p109/abs1
@key 10001697/p109/abs2 -/
def pflegschaftsgericht (p : Schutzperson) (l : Lage109) : Ziel :=
  match p with
  | .gebilde sitz => kette [sitz]
  | .minderjaehrig => kette [l.gewoehnlich, l.aufenthalt, l.vertreterGewoehnlich, l.elternGewoehnlich]
  | .sonstigeSchutzberechtigte => kette [l.gewoehnlich, l.aufenthalt, l.vertreterGewoehnlich, l.letzter]

theorem jnPflegschaftKette :
    pflegschaftsgericht .minderjaehrig ⟨[1], [2], [3], [4], [5]⟩ = .sprengel [1] ∧
      pflegschaftsgericht .minderjaehrig ⟨[], [2], [3], [4], [5]⟩ = .sprengel [2] ∧
      pflegschaftsgericht .minderjaehrig ⟨[], [], [3], [4], [5]⟩ = .sprengel [3] ∧
      pflegschaftsgericht .minderjaehrig ⟨[], [], [], [4], [5]⟩ = .sprengel [4] ∧
      pflegschaftsgericht .minderjaehrig ⟨[], [], [], [], [5]⟩ = .innereStadtWien ∧
      pflegschaftsgericht .sonstigeSchutzberechtigte ⟨[], [], [], [4], [5]⟩ = .sprengel [5] ∧
      pflegschaftsgericht .sonstigeSchutzberechtigte ⟨[], [], [], [4], []⟩ = .innereStadtWien ∧
      pflegschaftsgericht (.gebilde [7]) ⟨[1], [], [], [], []⟩ = .sprengel [7] := by decide

/-- § 29: Zieht die schutzberechtigte Person um, bleibt das angerufene Gericht zuständig; der Umzug ist ein sonstiger Umstand. -/
theorem jnPflegschaftBleibtBeiVerlegung : dauer ⟨2026, 1, 1⟩ .ja .nein .sonstigerUmstand = .bleibtZustaendig := by decide

/-! ## §§ 109a und 109b -/

/-- Landesgericht, in dessen Sprengel sich das Kind aufhält. -/
inductive Landesgericht where
  | zrsWien
  | zrsGraz
  | sonst (sitzSprengel : Nat)
  deriving DecidableEq, Repr

inductive HkueGericht where
  | innereStadtWien
  | grazOst
  | bezirksgerichtAmSitz (sprengel : Nat)
  | nichtInKraft
  deriving DecidableEq, Repr

/-- § 109a Satz 1: Rückführungsanträge aus dem Ausland.
@key 10001697/p109a/t1/satz1 -/
def rueckfuehrungsgericht (antragAm : Datum) (lg : Landesgericht) : HkueGericht :=
  if Datum.lt antragAm ⟨2017, 9, 1⟩ then .nichtInKraft
  else match lg with
    | .zrsWien => .innereStadtWien
    | .zrsGraz => .grazOst
    | .sonst s => .bezirksgerichtAmSitz s

/-- § 109a Satz 2: Anträge auf persönlichen Verkehr (Art. 21 HKÜ) beim Gericht des § 109.
@key 10001697/p109a/t1/satz2 -/
def verkehrsgericht (antragAm : Datum) (l : Lage109) : Ziel :=
  if Datum.lt antragAm ⟨2017, 9, 1⟩ then .nichtInKraft else pflegschaftsgericht .minderjaehrig l

inductive Entscheidung109b where
  | obsorgeOderKontakte
  | erwachsenenschutz
  deriving DecidableEq, Repr

inductive Ergebnis109b where
  | gericht (z : Ziel)
  | nachVorrangigemRecht
  | offen
  deriving DecidableEq, Repr

/-- § 109b: Anerkennung und Vollstreckbarerklärung beim Gericht des § 109, soweit nicht Völkerrecht oder Unionsrecht anderes bestimmen.
Die Regel gibt es erst seit 1. März 2001, den Erwachsenenschutz erst seit 1. November 2013.
@key 10001697/p109b/t1 -/
def anerkennungsgericht (antragAm : Datum) (art : Entscheidung109b) (vorrang : Wertung) (p : Schutzperson) (l : Lage109) : Ergebnis109b :=
  if Datum.lt antragAm ⟨2001, 3, 1⟩ || (art == .erwachsenenschutz && Datum.lt antragAm ⟨2013, 11, 1⟩) then .gericht .nichtInKraft
  else match vorrang with
    | .ja => .nachVorrangigemRecht
    | .offen => .offen
    | .nein => .gericht (pflegschaftsgericht p l)

def beispielLage : Lage109 := ⟨[1], [], [], [], []⟩

theorem jnHkueGericht :
    rueckfuehrungsgericht ⟨2026, 1, 1⟩ .zrsWien = .innereStadtWien ∧ rueckfuehrungsgericht ⟨2026, 1, 1⟩ .zrsGraz = .grazOst ∧
      rueckfuehrungsgericht ⟨2026, 1, 1⟩ (.sonst 4) = .bezirksgerichtAmSitz 4 ∧
      rueckfuehrungsgericht ⟨2017, 8, 31⟩ .zrsWien = .nichtInKraft ∧ rueckfuehrungsgericht ⟨2017, 9, 1⟩ .zrsWien = .innereStadtWien ∧
      verkehrsgericht ⟨2017, 9, 1⟩ ⟨[], [], [], [4], [5]⟩ = .sprengel [4] ∧
      verkehrsgericht ⟨2017, 8, 31⟩ beispielLage = .nichtInKraft ∧ verkehrsgericht ⟨2026, 1, 1⟩ beispielLage = .sprengel [1] := by decide

theorem jnAnerkennungsgericht :
    anerkennungsgericht ⟨2026, 1, 1⟩ .obsorgeOderKontakte .nein .minderjaehrig beispielLage = .gericht (.sprengel [1]) ∧
      anerkennungsgericht ⟨2026, 1, 1⟩ .obsorgeOderKontakte .ja .minderjaehrig beispielLage = .nachVorrangigemRecht ∧
      anerkennungsgericht ⟨2026, 1, 1⟩ .obsorgeOderKontakte .offen .minderjaehrig beispielLage = .offen ∧
      anerkennungsgericht ⟨2013, 10, 31⟩ .erwachsenenschutz .nein .sonstigeSchutzberechtigte beispielLage = .gericht .nichtInKraft ∧
      anerkennungsgericht ⟨2013, 11, 1⟩ .erwachsenenschutz .nein .sonstigeSchutzberechtigte beispielLage = .gericht (.sprengel [1]) ∧
      anerkennungsgericht ⟨2000, 1, 1⟩ .obsorgeOderKontakte .nein .minderjaehrig beispielLage = .gericht .nichtInKraft ∧
      anerkennungsgericht ⟨2001, 2, 28⟩ .obsorgeOderKontakte .nein .minderjaehrig beispielLage = .gericht .nichtInKraft ∧
      anerkennungsgericht ⟨2001, 3, 1⟩ .obsorgeOderKontakte .nein .minderjaehrig beispielLage = .gericht (.sprengel [1]) := by decide

/-! ## § 110 -/

structure Bezug110 where
  oesterreicher : Bool
  gewoehnlicherAufenthaltInland : Bool
  aufenthaltInland : Bool
  /-- Geht es um dringende Maßnahmen (Wertung)? -/
  dringendeMassnahme : Wertung
  vermoegenInland : Bool
  massnahmeBetrifftDiesesVermoegen : Bool
  /-- Regelt Unionsrecht oder ein Übereinkommen die Frage? -/
  vorrang : Bool

/-- § 110 Abs 1: inländische Gerichtsbarkeit.
@key 10001697/p110/abs1/satz1
@key 10001697/p110/abs1/z1
@key 10001697/p110/abs1/z2
@key 10001697/p110/abs1/z3 -/
def pflegschaftGerichtsbarkeit (b : Bezug110) : Gerichtsbarkeit :=
  if b.vorrang then .nachVorrangigemRecht
  else
    let sicher := b.oesterreicher || b.gewoehnlicherAufenthaltInland || (b.vermoegenInland && b.massnahmeBetrifftDiesesVermoegen)
    match (Wertung.ofBool sicher).oder (b.dringendeMassnahme.und (Wertung.ofBool b.aufenthaltInland)) with
    | .ja => .besteht
    | .nein => .nichtNachDiesemAbsatz
    | .offen => .offen

inductive Absehen where
  /-- Das Gericht darf vom Verfahren absehen (Ermessen). -/
  | darfAbsehen
  | keinAbsehen
  | offen
  deriving DecidableEq, Repr

/-- § 110 Abs 2 Satz 1: Bei Auslandsbezug darf das Gericht von der Einleitung oder Fortsetzung absehen, soweit und solange die
ausländischen Maßnahmen die Rechte und Interessen ausreichend wahren.
@key 10001697/p110/abs2/satz1 -/
def absehen (auslaender aufenthaltOderVermoegenImAusland : Bool) (auslandsmassnahmenWahrenAusreichend : Wertung) : Absehen :=
  if !(auslaender || aufenthaltOderVermoegenImAusland) then .keinAbsehen
  else match auslandsmassnahmenWahrenAusreichend with
    | .ja => .darfAbsehen
    | .nein => .keinAbsehen
    | .offen => .offen

/-- § 110 Abs 2 Satz 2: Bei einem österreichischen Minderjährigen ist vor der Entscheidung über das Absehen (Satz 1) die
Bezirksverwaltungsbehörde am Gerichtssitz zu hören. Die Pflicht hängt nicht davon ab, wie diese Entscheidung ausfällt; sie besteht, sobald
Satz 1 anwendbar ist, also bei gewöhnlichem Aufenthalt oder Vermögen im Ausland.
@key 10001697/p110/abs2/satz2 -/
def bezirksverwaltungsbehoerdeZuHoeren (oesterreichischerMinderjaehriger aufenthaltOderVermoegenImAusland : Bool) : Bool :=
  oesterreichischerMinderjaehriger && aufenthaltOderVermoegenImAusland

def ohne110 : Bezug110 := ⟨false, false, false, .nein, false, false, false⟩

theorem jnPflegschaftGerichtsbarkeit :
    pflegschaftGerichtsbarkeit ohne110 = .nichtNachDiesemAbsatz ∧
      pflegschaftGerichtsbarkeit { ohne110 with oesterreicher := true } = .besteht ∧
      pflegschaftGerichtsbarkeit { ohne110 with gewoehnlicherAufenthaltInland := true } = .besteht ∧
      pflegschaftGerichtsbarkeit { ohne110 with aufenthaltInland := true } = .nichtNachDiesemAbsatz ∧
      pflegschaftGerichtsbarkeit { ohne110 with aufenthaltInland := true, dringendeMassnahme := .ja } = .besteht ∧
      pflegschaftGerichtsbarkeit { ohne110 with aufenthaltInland := true, dringendeMassnahme := .offen } = .offen ∧
      pflegschaftGerichtsbarkeit { ohne110 with oesterreicher := true, dringendeMassnahme := .offen } = .besteht ∧
      pflegschaftGerichtsbarkeit { ohne110 with vermoegenInland := true } = .nichtNachDiesemAbsatz ∧
      pflegschaftGerichtsbarkeit { ohne110 with vermoegenInland := true, massnahmeBetrifftDiesesVermoegen := true } = .besteht ∧
      pflegschaftGerichtsbarkeit { ohne110 with dringendeMassnahme := .ja } = .nichtNachDiesemAbsatz ∧
      pflegschaftGerichtsbarkeit { ohne110 with dringendeMassnahme := .offen } = .nichtNachDiesemAbsatz ∧
      pflegschaftGerichtsbarkeit { ohne110 with massnahmeBetrifftDiesesVermoegen := true } = .nichtNachDiesemAbsatz ∧
      pflegschaftGerichtsbarkeit { ohne110 with oesterreicher := true, vorrang := true } = .nachVorrangigemRecht := by decide

theorem jnAbsehen :
    absehen false false .ja = .keinAbsehen ∧ absehen true false .ja = .darfAbsehen ∧ absehen false true .ja = .darfAbsehen ∧
      absehen true true .nein = .keinAbsehen ∧ absehen true true .offen = .offen ∧
      bezirksverwaltungsbehoerdeZuHoeren true true = true ∧ bezirksverwaltungsbehoerdeZuHoeren false true = false ∧
      bezirksverwaltungsbehoerdeZuHoeren true false = false := by decide

/-! ## § 111 -/

/-- § 111 Abs 1: Darf übertragen werden? Nur das zuständige Gericht (RS0107254) und nur, wenn es im Interesse der schutzberechtigten
Person gelegen erscheint. Das betrifft den Beschluss, nicht seine Wirksamkeit (Abs 2).
@key 10001697/p111/abs1 -/
def uebertragungZulaessig (uebertragendesGerichtZustaendig : Bool) (imInteresse : Wertung) : Wertung :=
  (Wertung.ofBool uebertragendesGerichtZustaendig).und imInteresse

/-- Stand einer Übertragung nach dem Beschluss. -/
inductive Uebertragung where
  /-- Noch nicht wirksam; das übertragende Gericht bleibt zuständig (RS0046164). -/
  | nochBeimUebertragenden
  | beimAnderen
  | offen
  deriving DecidableEq, Repr

/-- Antwort des anderen Gerichts. -/
inductive Antwort where
  | ausstehend
  | uebernimmt
  | weigert (genehmigtDurchHoeheres : Option Bool)
  deriving DecidableEq, Repr

/-- § 111 Abs 2: Wirksam wird die Übertragung mit der Übernahme durch das andere Gericht oder, nach dessen Weigerung, mit der
Genehmigung des höheren Gerichts. Die Genehmigung setzt den rechtskräftigen Übertragungsbeschluss voraus (RS0128772, RS0047067).
@key 10001697/p111/abs2/satz1
@key 10001697/p111/abs2/satz2 -/
def uebertragung (beschlussRechtskraeftig : Wertung) (antwort : Antwort) : Uebertragung :=
  match antwort with
  | .ausstehend => .nochBeimUebertragenden
  | .uebernimmt => .beimAnderen
  | .weigert (some true) =>
    match beschlussRechtskraeftig with
    | .ja => .beimAnderen
    | .nein => .nochBeimUebertragenden
    | .offen => .offen
  | .weigert _ => .nochBeimUebertragenden

theorem jnUebertragungWirksam :
    uebertragung .ja .uebernimmt = .beimAnderen ∧ uebertragung .ja .ausstehend = .nochBeimUebertragenden ∧
      uebertragung .nein .uebernimmt = .beimAnderen ∧ uebertragung .ja (.weigert (some true)) = .beimAnderen ∧
      uebertragung .nein (.weigert (some true)) = .nochBeimUebertragenden ∧ uebertragung .offen (.weigert (some true)) = .offen ∧
      uebertragung .ja (.weigert (some false)) = .nochBeimUebertragenden ∧ uebertragung .ja (.weigert none) = .nochBeimUebertragenden := by
  decide

theorem jnUebertragungZulaessig :
    uebertragungZulaessig true .ja = .ja ∧ uebertragungZulaessig true .nein = .nein ∧ uebertragungZulaessig true .offen = .offen ∧
      uebertragungZulaessig false .ja = .nein := by decide

/-! ## § 112 -/

/-- § 112 Abs 1 und 2: besondere Vorschriften gehen vor; sonst das Bezirksgericht am allgemeinen Gerichtsstand der ansuchenden Partei.
Reiner Verweis: Welches Gericht besondere Vorschriften bestimmen, ist Eingabe.
@key 10001697/p112/abs1
@key 10001697/p112/abs2 -/
def kuratorGericht (besondereVorschrift : Option (List Nat)) (allgemeinAnsuchende : List Nat) : Angebot :=
  match besondereVorschrift with
  | some s => angebotBei .ja s
  | none => angebotBei .ja allgemeinAnsuchende

theorem jnKuratorGericht :
    kuratorGericht (some [2]) [3] = .gerichte [2] ∧ kuratorGericht none [3] = .gerichte [3] ∧ kuratorGericht none [] = .keiner := by decide

end AustrianLawLean.JN.Pflegschaftszustaendigkeit
