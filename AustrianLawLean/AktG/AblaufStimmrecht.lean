import AustrianLawLean.AktG.EinberufungFristen
import AustrianLawLean.GmbHG.Generalversammlung34

/-!
# Aktiengesellschaft: Ablauf der Hauptversammlung, Auskunft, Abstimmung und Stimmrecht (§§ 116 bis 127 AktG)

Wer leitet die **Hauptversammlung**, wer wird verzeichnet, was muss der Vorstand auf Fragen antworten, worüber darf beschlossen werden und wie wird gezählt? Die
**Niederschrift** ist das vom Notar aufgenommene Protokoll. **Fernabstimmung** ist die Stimmabgabe auf elektronischem Weg, **Briefwahl** die schriftliche auf dem
Stimmzettel der Gesellschaft. **Entlastung** ist die pauschale Billigung der Geschäftsführung und Kontrolle.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 116 (`NOR40109253`), § 117 (`NOR40109254`), § 118 (`NOR40167755`), § 119 (`NOR40130149`), § 120 (`NOR40109257`), § 122 (`NOR40109259`), § 123 (`NOR40109260`), § 124 (`NOR40109261`), § 125 (`NOR40109262`), § 126 (`NOR40130150`), § 127 (`NOR40130151`). §§ 116, 117, 120, 122 bis 125 antworten ab dem 1. August 2009, § 118 ab dem 20. Juli 2015, §§ 119, 126 und 127 ab dem 1. August 2011; davor `none`.

Zitate:
* **§ 116 AktG:**
  * § 116 Abs 1: „Den Vorsitz in der Hauptversammlung führt der Vorsitzende des Aufsichtsrats oder sein Stellvertreter; fehlen diese, so hat zunächst der Notar (§ 120 Abs. 1) die Versammlung bis zur Wahl eines Vorsitzenden zu leiten.“
  * § 116 Abs 2 Satz 1: „Die Mitglieder des Vorstands und des Aufsichtsrats haben in der Hauptversammlung tunlichst anwesend zu sein.“
  * § 116 Abs 2 Satz 2: „Die Satzung kann auch eine Zuschaltung von Mitgliedern des Vorstands oder des Aufsichtsrats über eine optische und akustische Zweiweg-Verbindung gestatten.“
* **§ 117 AktG:**
  * § 117 Satz 1: „In der Hauptversammlung einschließlich einer allfälligen Satellitenversammlung ist ein Verzeichnis der anwesenden oder vertretenen Aktionäre und der Vertreter der Aktionäre, jeweils unter Angabe von Name (Firma) und Wohnort (Sitz), sowie bei Nennbetragsaktien des Betrags, bei Stückaktien der Zahl der von jedem vertretenen Aktien unter Angabe ihrer Gattung aufzustellen.“
  * § 117 Satz 2: „Das Verzeichnis ist vor der ersten Abstimmung in der Hauptversammlung und einer allfälligen Satellitenversammlung aufzulegen.“
* **§ 118 AktG:**
  * § 118 Abs 1 Satz 1: „Jedem Aktionär ist auf Verlangen in der Hauptversammlung Auskunft über Angelegenheiten der Gesellschaft zu geben, soweit sie zur sachgemäßen Beurteilung eines Tagesordnungspunkts erforderlich ist.“
  * § 118 Abs 1 Satz 2: „Die Auskunftspflicht erstreckt sich auch auf die rechtlichen und geschäftlichen Beziehungen der Gesellschaft zu einem verbundenen Unternehmen.“
  * § 118 Abs 1 Satz 3: „Werden in der Hauptversammlung eines Mutterunternehmens (§ 189a Z 6 UGB) der Konzernabschluss und der Konzernlagebericht vorgelegt, so erstreckt sich die Auskunftspflicht auch auf die Lage des Konzerns sowie der in den Konzernabschluss einbezogenen Unternehmen.“
  * § 118 Abs 2: „Die Auskunft hat den Grundsätzen einer gewissenhaften und getreuen Rechenschaft zu entsprechen.“
  * § 118 Abs 3 Satz 1: „Die Auskunft darf verweigert werden, soweit“
  * § 118 Abs 3 Z 1: „sie nach vernünftiger unternehmerischer Beurteilung geeignet ist, dem Unternehmen oder einem verbundenen Unternehmen einen erheblichen Nachteil zuzufügen, oder“
  * § 118 Abs 3 Z 2: „ihre Erteilung strafbar wäre.“
  * § 118 Abs 4 Satz 1: „Die Auskunft darf auch verweigert werden, soweit sie auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft in Form von Frage und Antwort über mindestens sieben Tage vor Beginn der Hauptversammlung durchgehend zugänglich war; § 108 Abs. 4 letzter Satz gilt sinngemäß.“
  * § 118 Abs 4 Satz 2: „Auf den Grund der Auskunftsverweigerung ist hinzuweisen.“
* **§ 119 AktG:**
  * § 119 Abs 1 Satz 1: „Jeder Aktionär, der Vorstand und der Aufsichtsrat sind berechtigt, in der Hauptversammlung zu jedem Punkt der Tagesordnung Anträge zu stellen.“
  * § 119 Abs 1 Satz 2: „Über einen Gegenstand der Verhandlung, der nicht ordnungsgemäß als Tagesordnungspunkt bekannt gemacht wurde, darf kein Beschluss gefasst werden.“
  * § 119 Abs 1 Satz 3: „Zur Beschlussfassung über den in der Versammlung gestellten Antrag auf Einberufung einer Hauptversammlung und zu Verhandlungen ohne Beschlussfassung bedarf es keiner Bekanntmachung.“
  * § 119 Abs 2: „Soweit die Satzung nicht anderes bestimmt, ist über einen Beschlussvorschlag, der gemäß § 110 Abs. 1 bekannt gemacht wurde, nur dann abzustimmen, wenn er in der Versammlung als Antrag wiederholt wird.“
  * § 119 Abs 3 Satz 1: „Liegen zu einem Punkt der Tagesordnung mehrere Anträge vor, so ist zunächst über Anträge abzustimmen, zu denen bereits vor Beginn der Hauptversammlung Stimmen im Weg der Fernabstimmung oder per Brief abgegeben wurden.“
  * § 119 Abs 3 Satz 2: „Im Übrigen bestimmt mangels einer Regelung in der Satzung der Vorsitzende die Reihenfolge der Abstimmung.“
* **§ 120 AktG:**
  * § 120 Abs 1: „Jeder Beschluss der Hauptversammlung bedarf zu seiner Gültigkeit der Beurkundung durch eine über die Verhandlung von einem Notar aufgenommene Niederschrift (§ 87 NO).“
  * § 120 Abs 2: „Die Niederschrift ist gemäß der Notariatsordnung abzufassen; es sind insbesondere der Ort und der Tag der Verhandlung, der Name des Notars sowie die Art und das Ergebnis der Abstimmung und die Feststellung des Vorsitzenden über die Beschlussfassung anzugeben.“
  * § 120 Abs 3 Satz 1: „Der Niederschrift sind anzuschließen:“
  * § 120 Abs 3 Z 1: „das Verzeichnis der Teilnehmer (§ 117);“
  * § 120 Abs 3 Z 2: „ein Verzeichnis derjenigen Personen, die im Weg der Fernabstimmung (§ 126) oder der Abstimmung per Brief (§ 127) an der Willensbildung mitgewirkt haben;“
  * § 120 Abs 3 Z 3: „die Belege über die ordnungsgemäße Einberufung; diese können auch unter Angabe ihres Inhalts in der Niederschrift angeführt werden.“
  * § 120 Abs 4: „Unverzüglich nach der Versammlung hat der Vorstand eine öffentlich beglaubigte Abschrift der Niederschrift zum Firmenbuch einzureichen.“
* **§ 122 AktG:**
  * § 122 Satz 1: „Die Form der Ausübung des Stimmrechts und das Verfahren zur Stimmenauszählung richten sich nach der Satzung.“
  * § 122 Satz 2: „Mangels einer solchen Regelung bestimmt sie der Vorsitzende.“
* **§ 123 AktG:**
  * § 123 Abs 1: „Das Stimmrecht beginnt mit der vollständigen Leistung der Einlage.“
  * § 123 Abs 2 Satz 1: „Die Satzung kann bestimmen, dass das Stimmrecht beginnt, wenn auf die Aktie die gesetzliche oder höhere satzungsmäßige Mindesteinlage geleistet ist.“
  * § 123 Abs 2 Satz 2: „In diesem Fall gewährt die Leistung der Mindesteinlage eine Stimme, bei höheren Einlagen richtet sich das Stimmenverhältnis nach der Höhe der geleisteten Einlagen.“
  * § 123 Abs 3: „Bestimmt die Satzung nicht, dass das Stimmrecht vor der vollständigen Leistung der Einlage beginnt, und ist noch auf keine Aktie die volle Einlage geleistet, so richtet sich das Stimmenverhältnis nach der Höhe der geleisteten Einlagen; wenn die Satzung nichts anderes bestimmt, gewährt die Leistung der gesetzlichen Mindesteinlage eine Stimme.“
  * § 123 Abs 4: „Bruchteile von Stimmen werden in den Fällen der Abs. 2 und 3 nur berücksichtigt, soweit ihre Zusammenzählung für den stimmberechtigten Aktionär volle Stimmen ergibt.“
  * § 123 Abs 5: „Die Satzung kann Bestimmungen gemäß Abs. 2 und 3 nicht für einzelne Aktiengattungen treffen.“
* **§ 124 AktG:**
  * § 124: „Die Satzung kann vorsehen, dass das Stimmrecht eines Aktionärs ganz oder teilweise ruht, wenn er gegen gesetzliche oder in Börseregeln vorgesehene Meldepflichten über das Ausmaß seines Anteilsbesitzes verstoßen hat.“
* **§ 125 AktG:**
  * § 125 Satz 1: „Niemand kann für sich oder für einen anderen das Stimmrecht ausüben, wenn darüber Beschluss gefasst wird, ob er zu entlasten oder von einer Verbindlichkeit zu befreien ist oder ob die Gesellschaft gegen ihn einen Anspruch geltend machen soll.“
  * § 125 Satz 2: „Für Aktien, aus denen ein Aktionär gemäß dem ersten Satz das Stimmrecht nicht ausüben kann, kann das Stimmrecht auch nicht durch einen anderen ausgeübt werden.“
* **§ 126 AktG:**
  * § 126 Abs 1 Satz 1: „Bei der Fernabstimmung übermitteln die Aktionäre ihre Stimmen von jedem beliebigen Ort aus auf elektronischem Weg an die Gesellschaft.“
  * § 126 Abs 1 Satz 2: „Je nach dem von der Gesellschaft angebotenen Verfahren können die Aktionäre ihre Stimmen vor der Hauptversammlung bis zu einem festgesetzten Zeitpunkt, vor und während der Hauptversammlung oder auch nur während der Hauptversammlung bis zu jenem Zeitpunkt abgeben, an dem die persönlich anwesenden Teilnehmer abstimmen.“
  * § 126 Abs 1 Satz 3: „Falls das Verfahren dies zulässt, können Aktionäre unter denselben Voraussetzungen ihre Stimmabgabe widerrufen und allenfalls erneut abstimmen.“
  * § 126 Abs 1 Satz 4: „Die Satzung oder der dazu ermächtigte Vorstand hat auch zu regeln, auf welche Weise Aktionäre Widerspruch erheben können.“
  * § 126 Abs 2 Satz 1: „Für jeden Aktionär sind der Zeitpunkt, zu dem seine Stimmabgabe oder deren Widerruf bei der Gesellschaft einlangt, und die in § 117 erster Satz angeführten Angaben zu registrieren.“
  * § 126 Abs 2 Satz 2: „Dem Aktionär ist eine Empfangsbestätigung zu erteilen.“
  * § 126 Abs 3: „Vor der Abstimmung in der Hauptversammlung ist sicherzustellen, dass das Stimmverhalten bei der Fernabstimmung dem Vorstand und dem Aufsichtsrat sowie den übrigen Aktionären nicht bekannt wird.“
  * § 126 Abs 4 Satz 1: „Wenn der Aktionär nach dem Verfahren zur Stimmabgabe ein Formular oder eine Eingabemaske zu verwenden hat, ist vorzusorgen, dass die Aktionäre zu jedem angekündigten Beschlussvorschlag abstimmen können.“
  * § 126 Abs 4 Satz 2: „Abgegebene Stimmen sind nichtig, wenn der Beschluss in der Hauptversammlung mit einem anderen Inhalt gefasst wird als im Formular oder in der Eingabemaske vorgesehen.“
* **§ 127 AktG:**
  * § 127 Abs 1 Satz 1: „Bei der Abstimmung per Brief übermitteln die Aktionäre ihre Stimmen schriftlich (§ 886 ABGB) an die Gesellschaft.“
  * § 127 Abs 1 Satz 2: „Die Aktionäre haben sich dafür eines von der Gesellschaft zur Verfügung zu stellenden Formulars (Stimmzettel) zu bedienen.“
  * § 127 Abs 1 Satz 3: „Die Satzung hat die Einzelheiten des Verfahrens zu regeln.“
  * § 127 Abs 1 Satz 4: „Sie muss in jedem Fall eine Bestimmung darüber treffen, bis zu welchem Zeitpunkt vor der Hauptversammlung die Stimmen bei der Gesellschaft einlangen müssen, ob eine bereits abgegebene Stimme bis zu einem angegebenen Zeitpunkt widerrufen oder geändert werden kann und auf welche Weise Aktionäre Widerspruch erheben können.“
  * § 127 Abs 2 Satz 1: „Zusammen mit dem Stimmzettel haben die Aktionäre der Gesellschaft die Angaben nach § 117 erster Satz zu übersenden.“
  * § 127 Abs 2 Satz 2: „Der Zeitpunkt des Einlangens ist auf dem Stimmzettel oder dem Umschlag zu vermerken.“
  * § 127 Abs 3: „Vor der Abstimmung in der Hauptversammlung ist sicherzustellen, dass das Stimmverhalten bei der Abstimmung per Brief dem Vorstand und dem Aufsichtsrat sowie den übrigen Aktionären nicht bekannt wird.“
  * § 127 Abs 4 Satz 1: „Das Formular muss so gestaltet sein, dass die Aktionäre zu jedem angekündigten Beschlussvorschlag abstimmen können.“
  * § 127 Abs 4 Satz 2: „Abgegebene Stimmen sind nichtig, wenn der Beschluss in der Hauptversammlung mit einem anderen Inhalt gefasst wird als im Formular vorgesehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, nur Rechtssätze: ‚AktG §116‘ keine Treffer, ‚AktG §117‘ einer, ‚AktG §118‘ achtzehn, ‚AktG §119‘ einer,
‚AktG §120‘ keine, ‚AktG §122‘ fünf, ‚AktG §123‘ einer, ‚AktG §124‘ keine, ‚AktG §125‘ zehn, ‚AktG §126‘ zwei, ‚AktG §127‘ keine; Themensuchen
‚Auskunftsrecht des Aktionärs‘ (drei Rechtssätze, dreizehn Entscheidungstexte) und ‚Entlastung UND Stimmverbot UND Hauptversammlung‘ (keine Rechtssätze, elf
Entscheidungstexte). Viele Treffer betreffen die frühere Zählung (vor dem 1. August 2009); was dort § 112, § 114 oder § 125 hieß, ist heute § 118, § 125 oder hat
andere Inhalte.

* **OGH 6Ob221/16t** (Entscheidungstext, 2017, zum heutigen § 125): ein Stimmverbot tritt nicht erst bei Wesensgleichheit ein, »sondern schon dann, wenn eine von der Interessenkollision ungetrübte Stimmabgabe nicht zu erwarten ist«. Deshalb ist die Betroffenheit in `stimmverbot125` eine Wertung.
* **OGH RS0123708** (6Ob28/08y): »Der Stimmrechtsausschluss eines einzelnen Mitglieds einer Rechtsgemeinschaft (vgl § 62 AktG) führt nicht unbedingt, sondern nur dann zum Ruhen des der Rechtsgemeinschaft zustehenden Stimmrechts, wenn eine von der Interessenkollision ungetrübte Stimmabgabe nicht zu erwarten ist.«
  Der Fall der Rechtsgemeinschaft ist nicht gerechnet.
* **OGH RS0127549** (6Ob155/11d, `ECLI:AT:OGH0002:2012:RS0127549`), zu § 118: »Das Auskunftsbegehren eines Aktionärs gemäß § 118 AktG ist nicht mittels Leistungsklage, sondern im außerstreitigen Verfahren durchzusetzen.« Nicht gerechnet.
* **OGH 6Ob65/24p** (Entscheidungstext, 2025, zu einem GmbH-Fall, nebenbei zum Aktienrecht): »Das Auskunftsrecht der Aktionäre gehört zu den in der Hauptversammlung wahrzunehmenden Mitgliedschaftsrechten«, sachlich beschränkt auf den Verhandlungsstoff; eine Bucheinsicht sieht § 118 nicht vor. Entspricht `auskunft118` (Erforderlichkeit).
* **OGH RS0049372** (1Ob573/85), zur beurkundeten Feststellung des Vorsitzenden (frühere Zählung): »Die beurkundete Feststellung des Vorsitzenden über die Beschlußfassung bildet für diese eine Gültigkeitsvoraussetzung und hat konstitutive Wirkung.« Zu § 120 passend, Wirkung der Feststellung nicht gerechnet.
* **OGH RS0121481** (4Ob101/06s, Verletzung des Auskunftsrechts, Anfechtung): Folge für §§ 195 ff (Paket 6), nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* `stimmen123`: Abs 3 gilt nur, ‚wenn noch auf keine Aktie die volle Einlage geleistet‘ ist. Ist auf irgendeine Aktie voll eingezahlt und bestimmt die Satzung keinen
  früheren Beginn, bleibt nach Abs 1 nur die vollständige Einlage: Teileingezahlte Aktien haben dann kein Stimmrecht. Nennbetragsaktien sind nicht gerechnet.
* `fernstimmeWirksam126`: Wann der Beschluss einen anderen Inhalt hat, ist eine Eingabe; nach dem Wortlaut genügt jede Abweichung.
* `niederschrift120`: Gerechnet ist nur das Fehlen der notariellen Niederschrift; Anfechtung und Nichtigkeit (§§ 195 ff) folgen in einem späteren Paket.

## Befunde

* **Fragen nur zur Tagesordnung (`auskunft_beispiele118`):** Verweigert werden darf bei erheblichem Nachteil, Strafbarkeit oder wenn die Antwort sieben Tage im Netz stand (`nachteil_schliesst_aus118`).
* **Nichts beschließen, was nicht angekündigt war (`antraege_beispiele119`).**
* **Ohne notarielle Niederschrift kein gültiger Beschluss (`niederschrift_beispiele120`).**
* **Teileingezahlte Aktien (`teileinzahlung_beispiele123`):** Solange keine Aktie voll bezahlt ist, zählt das Verhältnis der Einzahlungen; danach nur die voll bezahlten, außer die Satzung sieht den früheren Beginn vor.
* **Selbst betroffen darf man nicht mitstimmen (`stimmverbot_beispiele125`),** auch nicht durch einen anderen. Anders als bei der GmbH gilt das nicht schon bei Verträgen mit der Gesellschaft (`unterschied_gmbh125`).
* **Briefwahl und Fernabstimmung verlieren die Gültigkeit, wenn der Beschluss geändert wird (`fernstimme_beispiele126`).**
* **Ruhen und Stimmverbot (`stimmverbot_beispiele125`):** Ein Ruhen nach der Satzung gilt für jeden Beschluss.

**Annahmen:** (1) Stückaktien; Einzahlungen je Aktie in Cent. (2) Betroffenheit, Erforderlichkeit und Nachteil sind Wertungen als Eingaben.

## Nicht modelliert

* Die Anfechtung und Nichtigkeit von Beschlüssen (§§ 195 ff), die Durchsetzung des Auskunftsrechts und frühere Fassungen.
* @nicht-modelliert p116/abs2/satz1: Anwesenheit ‚tunlichst‘; keine durchsetzbare Schwelle.
* @nicht-modelliert p116/abs2/satz2: Die Satzung kann die Zuschaltung gestatten; das Ergebnis wäre nur diese Eingabe selbst.
* @nicht-modelliert p118/abs2: Grundsatz der gewissenhaften und getreuen Rechenschaft; unbestimmter Maßstab ohne eigenes Ergebnis.
* @nicht-modelliert p120/abs4: Pflicht des Vorstands zur unverzüglichen Einreichung beim Firmenbuch.
* @nicht-modelliert p126/abs1/satz4: Pflicht, das Widerspruchsverfahren zu regeln.
* @nicht-modelliert p126/abs2/satz2: Empfangsbestätigung.
* @nicht-modelliert p126/abs3: Geheimhaltung des Stimmverhaltens.
* @nicht-modelliert p127/abs2/satz2: Vermerk des Einlangens.
* @nicht-modelliert p127/abs3: Geheimhaltung des Stimmverhaltens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 116–127 AktG, OGH 6Ob221/16t | `auskunft_beispiele118`, `antraege_beispiele119`, `teileinzahlung_beispiele123`, `stimmverbot_beispiele125`, `unterschied_gmbh125`

namespace AustrianLawLean.AktG.AblaufStimmrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.EinberufungFristen (seitTag fassungHV2009)

/-- Beginn der gelesenen Fassung des § 118. -/
def fassung118 : Datum := ⟨2015, 7, 20⟩
/-- Beginn der gelesenen Fassungen der §§ 119, 126 und 127. -/
def fassung119 : Datum := ⟨2011, 8, 1⟩

/-! ## Vorsitz, Verzeichnis (§§ 116, 117) -/

/-- Wer die Versammlung leitet. -/
inductive Leitung116 where
  | vorsitzenderDesAufsichtsrats
  | stellvertreter
  | notarBisZurWahlEinesVorsitzenden
  deriving DecidableEq, Repr

/-- **§ 116 Abs 1:** Wer führt den Vorsitz? Der Vorsitzende des Aufsichtsrats, sonst sein Stellvertreter, fehlen beide, zunächst der Notar.
    * @key p116/abs1 -/
def leitung116 (tag : Datum) (vorsitzenderAnwesend stellvertreterAnwesend : Bool) : Option Leitung116 :=
  seitTag fassungHV2009 tag (
    if vorsitzenderAnwesend then .vorsitzenderDesAufsichtsrats else if stellvertreterAnwesend then .stellvertreter
    else .notarBisZurWahlEinesVorsitzenden)

/-- Angaben je Teilnehmer im Verzeichnis (§ 117 Satz 1). -/
inductive Angabe117 where
  | nameOderFirma
  | wohnortOderSitz
  | betragDerAktien
  | zahlDerAktien
  | gattung
  deriving DecidableEq, Repr

/-- **§ 117 Satz 1:** Was fehlt zu einem Aktionär oder Vertreter? Bei Nennbetragsaktien der Betrag, bei Stückaktien die Zahl.
    * @key p117/t1/satz1 -/
def fehlendeAngaben117 (tag : Datum) (nennbetragsaktien : Bool) (enthalten : List Angabe117) : Option (List Angabe117) :=
  seitTag fassungHV2009 tag ((([.nameOderFirma, .wohnortOderSitz] ++ (if nennbetragsaktien then [.betragDerAktien] else [.zahlDerAktien])
    ++ [.gattung]) : List Angabe117).filter (fun a => !enthalten.contains a))

/-- **§ 117 Satz 2:** Liegt das Verzeichnis rechtzeitig auf? Vor der ersten Abstimmung (Zeitpunkte als laufende Zahlen; gleichzeitig ist nicht davor).
    * @key p117/t1/satz2 -/
def verzeichnisRechtzeitig117 (tag : Datum) (aufgelegt ersteAbstimmung : Nat) : Option Bool :=
  seitTag fassungHV2009 tag (decide (aufgelegt < ersteAbstimmung))

/-! ## Auskunftsrecht (§ 118) -/

/-- Gegenstand einer Frage. -/
inductive Thema118 where
  | angelegenheitDerGesellschaft
  | beziehungZuVerbundenemUnternehmen
  | lageDesKonzerns
  deriving DecidableEq, Repr

/-- **§ 118 Abs 4 Satz 1:** War die Frage mit Antwort lange genug im Netz? Mindestens sieben Tage vor Beginn durchgehend.
    * @key p118/abs4/satz1 -/
def imNetzGenuegt118 (imNetzSeit : Option Nat) (durchgehendBisZurVersammlung : Bool) (hv : Nat) : Bool :=
  match imNetzSeit with
  | some s => decide (s + 7 ≤ hv) && durchgehendBisZurVersammlung
  | none => false

/-- **§ 118 Abs 1 bis 4:** Muss die Auskunft erteilt werden? Nur, soweit sie zur Beurteilung eines Tagesordnungspunkts erforderlich ist; Fragen zur Lage des
    Konzerns nur in der Hauptversammlung eines Mutterunternehmens, in der Konzernabschluss und Konzernlagebericht vorgelegt werden (sonst sagt Abs 1 Satz 3 nichts);
    verweigert werden darf bei erheblichem Nachteil nach vernünftiger unternehmerischer Beurteilung, bei Strafbarkeit oder wenn Frage und Antwort im Netz waren.
    * @key p118/abs1/satz1
    * @key p118/abs1/satz2
    * @key p118/abs1/satz3
    * @key p118/abs3/satz1
    * @key p118/abs3/z1
    * @key p118/abs3/z2
    * @key p118/abs4/satz1 -/
def auskunft118 (tag : Datum) (thema : Thema118) (mutterMitVorgelegtemKonzernabschluss : Bool) (erforderlich erheblicherNachteil strafbar : Wertung)
    (imNetzSeit : Option Nat) (durchgehend : Bool) (hv : Nat) : Option Ausgang :=
  seitTag fassung118 tag (
    if thema = .lageDesKonzerns && !mutterMitVorgelegtemKonzernabschluss then .nichtGeregelt
    else match erforderlich, Wertung.oder erheblicherNachteil (Wertung.oder strafbar (if imNetzGenuegt118 imNetzSeit durchgehend hv then .ja else .nein)) with
      | .nein, _ => .ausgeschlossen
      | _, .ja => .ausgeschlossen
      | .ja, .nein => .besteht
      | _, _ => .offen)

/-- **§ 118 Abs 4 Satz 1 mit § 108 Abs 4 letzter Satz:** Bis wann müssen Frage und Antwort durchgehend im Netz bleiben? Bis zum Ablauf eines Monats nach der
    Hauptversammlung (`versammlung`, § 902 ABGB: Tag mit derselben Zahl).
    * @key p118/abs4/satz1 -/
def fragenImNetzBis118 (tag : Datum) (versammlung : Datum) : Option Datum := seitTag fassung118 tag (Datum.plusMonate versammlung 1)

/-- **§ 118 Abs 4 Satz 2:** Muss auf den Grund der Verweigerung hingewiesen werden? Ja, wenn verweigert wird.
    * @key p118/abs4/satz2 -/
def grundHinweis118 (tag : Datum) (auskunftVerweigert : Bool) : Option Ausgang :=
  seitTag fassung118 tag (if auskunftVerweigert then .besteht else .nichtGeregelt)

/-! ## Anträge und Abstimmung (§ 119) -/

/-- Wer einen Antrag stellt. -/
inductive Antragsteller119 where
  | aktionaer
  | vorstand
  | aufsichtsrat
  | anderer
  deriving DecidableEq, Repr

/-- **§ 119 Abs 1 Satz 1:** Wer darf zu einem Punkt der Tagesordnung Anträge stellen?
    * @key p119/abs1/satz1 -/
def antragsberechtigt119 (tag : Datum) (a : Antragsteller119) : Option Ausgang :=
  seitTag fassung119 tag (match a with | .anderer => .nichtGeregelt | _ => .besteht)

/-- **§ 119 Abs 1 Satz 2 und 3 mit § 105 Abs 5:** Darf über den Gegenstand beschlossen werden? Ordnungsgemäß bekannt gemacht; oder Antrag auf Einberufung einer
    Versammlung; oder Vollversammlung: nicht börsennotiert, alle Aktionäre nehmen teil, keiner widerspricht. Sonst nein.
    * @key p119/abs1/satz2
    * @key p119/abs1/satz3 -/
def beschlussZulaessig119 (tag : Datum) (bekanntGemacht antragAufEinberufung boersenotiert alleAktionaereNehmenTeil widerspruch : Bool) : Option Ausgang :=
  seitTag fassung119 tag (
    if bekanntGemacht || antragAufEinberufung || (!boersenotiert && alleAktionaereNehmenTeil && !widerspruch) then .besteht else .ausgeschlossen)

/-- **§ 119 Abs 2:** Ist über den nach § 110 Abs 1 bekannt gemachten Vorschlag abzustimmen? Ohne Satzungsregel nur, wenn er in der Versammlung als Antrag
    wiederholt wird; bestimmt die Satzung etwas anderes, entscheidet sie (offen).
    * @key p119/abs2 -/
def abstimmungUeberVorschlag119 (tag : Datum) (satzungBestimmtAnderes wiederholt : Bool) : Option Ausgang :=
  seitTag fassung119 tag (if satzungBestimmtAnderes then .offen else if wiederholt then .besteht else .ausgeschlossen)

/-- **§ 119 Abs 3 Satz 1:** Die Anträge, über die schon vor der Versammlung per Fernabstimmung oder Brief gestimmt wurde, zuerst; die übrige Reihenfolge bleibt.
    Die Anträge sind Paare aus Nummer und ‚Stimmen vorab abgegeben‘.
    * @key p119/abs3/satz1 -/
def zuerstAbzustimmen119 (tag : Datum) (antraege : List (Nat × Bool)) : Option (List (Nat × Bool)) :=
  seitTag fassung119 tag (antraege.filter (fun a => a.2) ++ antraege.filter (fun a => !a.2))

/-- Wer die übrige Reihenfolge oder das Verfahren bestimmt. -/
inductive Bestimmer where
  | satzung
  | vorsitzender
  deriving DecidableEq, Repr

/-- **§ 119 Abs 3 Satz 2:** Wer bestimmt die Reihenfolge im Übrigen? Die Satzung, mangels Regelung der Vorsitzende.
    * @key p119/abs3/satz2 -/
def reihenfolge119 (tag : Datum) (satzungRegelt : Bool) : Option Bestimmer :=
  seitTag fassung119 tag (if satzungRegelt then .satzung else .vorsitzender)

/-- **§ 122:** Wer bestimmt Form der Stimmabgabe und Auszählung? Die Satzung, sonst der Vorsitzende.
    * @key p122/t1/satz1
    * @key p122/t1/satz2 -/
def stimmverfahren122 (tag : Datum) (satzungRegelt : Bool) : Option Bestimmer :=
  seitTag fassungHV2009 tag (if satzungRegelt then .satzung else .vorsitzender)

/-! ## Niederschrift (§ 120) -/

/-- Angaben der Niederschrift (§ 120 Abs 2). -/
inductive Angabe120 where
  | ort
  | tag
  | nameDesNotars
  | artDerAbstimmung
  | ergebnisDerAbstimmung
  | feststellungDesVorsitzenden
  deriving DecidableEq, Repr

/-- Befund zur Niederschrift. -/
inductive Niederschrift120 where
  /-- Ohne notarielle Niederschrift ist der Beschluss nicht gültig (Abs 1). -/
  | beschlussUngueltig
  /-- Mit Niederschrift: diese Angaben fehlen (Abs 2); über die Gültigkeit sagt der Paragraph sonst nichts. -/
  | fehlendeAngaben (angaben : List Angabe120)
  deriving DecidableEq, Repr

/-- **§ 120 Abs 1 und 2:** Fehlt die notarielle Niederschrift, ist der Beschluss ungültig; sonst: Welche Angaben fehlen in ihr?
    * @key p120/abs1
    * @key p120/abs2 -/
def niederschrift120 (tag : Datum) (vomNotarAufgenommen : Bool) (enthalten : List Angabe120) : Option Niederschrift120 :=
  seitTag fassungHV2009 tag (
    if !vomNotarAufgenommen then .beschlussUngueltig
    else .fehlendeAngaben (([.ort, .tag, .nameDesNotars, .artDerAbstimmung, .ergebnisDerAbstimmung, .feststellungDesVorsitzenden]
      : List Angabe120).filter (fun a => !enthalten.contains a)))

/-- Anlagen der Niederschrift (§ 120 Abs 3). -/
inductive Anlage120 where
  | teilnehmerverzeichnis
  | verzeichnisFernabstimmungUndBrief
  | belegeEinberufung
  deriving DecidableEq, Repr

/-- **§ 120 Abs 3:** Welche Anlagen fehlen? Das zweite Verzeichnis, wenn jemand per Fernabstimmung oder Brief mitgewirkt hat; die Einberufungsbelege
    entfallen als Anlage, wenn ihr Inhalt in der Niederschrift angeführt ist.
    * @key p120/abs3/satz1
    * @key p120/abs3/z1
    * @key p120/abs3/z2
    * @key p120/abs3/z3 -/
def fehlendeAnlagen120 (tag : Datum) (mitwirkungPerFernabstimmungOderBrief belegeInNiederschriftAngefuehrt : Bool) (angeschlossen : List Anlage120) :
    Option (List Anlage120) :=
  seitTag fassungHV2009 tag ((([.teilnehmerverzeichnis] ++ (if mitwirkungPerFernabstimmungOderBrief then [.verzeichnisFernabstimmungUndBrief] else [])
    ++ (if belegeInNiederschriftAngefuehrt then [] else [.belegeEinberufung])) : List Anlage120).filter (fun a => !angeschlossen.contains a))

/-! ## Stimmrecht bei teileingezahlten Aktien (§ 123) -/

/-- Ergebnis der Stimmenzählung. -/
inductive Stimmen123 where
  | anzahl (n : Nat)
  /-- Es gilt, was die Satzung abweichend von Abs 3 bestimmt. -/
  | nachSatzung
  deriving DecidableEq, Repr

/-- **§ 123 Abs 1 bis 4:** Wie viele Stimmen hat ein Aktionär aus teileingezahlten Stückaktien? Eingezahlt je Aktie in Cent.
    Sieht die Satzung den Beginn ab der Mindesteinlage vor (Abs 2): Aktien ab der (gesetzlichen oder höheren satzungsmäßigen) Mindesteinlage, je
    Mindesteinlage eine Stimme. Sonst, solange noch auf keine Aktie voll eingezahlt ist (Abs 3): je gesetzlicher Mindesteinlage eine Stimme, außer die Satzung
    bestimmt anderes. Ist auf eine Aktie voll eingezahlt: nur die voll eingezahlten Aktien (Abs 1), je eine. Bruchteile zählen erst zusammengezählt (Abs 4).
    * @key p123/abs1
    * @key p123/abs2/satz1
    * @key p123/abs2/satz2
    * @key p123/abs3
    * @key p123/abs4 -/
def stimmen123 (tag : Datum) (satzungBeginnAbMindesteinlage vollEingezahlteAktieInDerGesellschaft satzungAbweichendVonAbs3 : Bool)
    (ausgabebetrag mindesteinlageFuerAbs2 gesetzlicheMindesteinlage : Nat) (eingezahltJeAktie : List Nat) : Option Stimmen123 :=
  seitTag fassungHV2009 tag (
    if satzungBeginnAbMindesteinlage then
      .anzahl ((eingezahltJeAktie.filter (fun e => mindesteinlageFuerAbs2 ≤ e)).sum / mindesteinlageFuerAbs2)
    else if !vollEingezahlteAktieInDerGesellschaft then
      (if satzungAbweichendVonAbs3 then .nachSatzung else .anzahl (eingezahltJeAktie.sum / gesetzlicheMindesteinlage))
    else .anzahl (eingezahltJeAktie.filter (fun e => ausgabebetrag ≤ e)).length)

/-- **§ 123 Abs 5:** Darf die Satzung die Regeln der Abs 2 und 3 nur für einzelne Aktiengattungen treffen? Nein.
    * @key p123/abs5 -/
def nurFuerGattungZulaessig123 (tag : Datum) (nurFuerEinzelneGattungen : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (if nurFuerEinzelneGattungen then .ausgeschlossen else .nichtGeregelt)

/-! ## Ruhen und Ausschluss des Stimmrechts (§§ 124, 125) -/

/-- Worüber beschlossen wird (§ 125 Satz 1). -/
inductive Beschlussart125 where
  | entlastung
  | befreiungVonVerbindlichkeit
  | geltendmachungEinesAnspruchs
  | anderer
  deriving DecidableEq, Repr

/-- **§§ 124 und 125:** Ruht oder fehlt das Stimmrecht? Ruht es, weil die Satzung dies bei einem Verstoß gegen Meldepflichten über den Anteilsbesitz vorsieht und
    verstoßen wurde, besteht das Verbot für jeden Beschluss (§ 124). Sonst bei Entlastung, Befreiung oder Geltendmachung eines Anspruchs, wenn der Abstimmende selbst
    oder der Aktionär, dessen Aktien er vertritt, betroffen ist (auch kein anderer darf aus diesen Aktien stimmen). Wann jemand betroffen ist, ist eine Wertung. Für
    andere Beschlüsse enthält § 125 kein Verbot.
    * @key p124/t1
    * @key p125/t1/satz1
    * @key p125/t1/satz2 -/
def stimmverbot125 (tag : Datum) (art : Beschlussart125) (abstimmenderBetroffen aktionaerDerAktienBetroffen : Wertung)
    (satzungSiehtRuhenVor meldepflichtVerletzt : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if satzungSiehtRuhenVor && meldepflichtVerletzt then .besteht
    else if art = .anderer then .nichtGeregelt
    else match Wertung.oder abstimmenderBetroffen aktionaerDerAktienBetroffen with
      | .ja => .besteht
      | .nein => .nichtGeregelt
      | .offen => .offen)

/-! ## Fernabstimmung und Briefwahl (§§ 126, 127) -/

/-- Welches Verfahren die Gesellschaft anbietet (§ 126 Abs 1 Satz 2). -/
inductive Verfahren126 where
  | nurVorDerVersammlung
  | vorUndWaehrend
  | nurWaehrend
  deriving DecidableEq, Repr

/-- Wann eine Stimme einlangt. -/
inductive Zeitpunkt126 where
  | vorDerVersammlung (bisZumFestgesetztenZeitpunkt : Bool)
  | waehrendBisZurAbstimmungDerAnwesenden
  | danach
  deriving DecidableEq, Repr

/-- **§ 126 Abs 1 Satz 1 und 2:** Ist die elektronische Stimmabgabe zum Zeitpunkt möglich?
    * @key p126/abs1/satz1
    * @key p126/abs1/satz2 -/
def fernstimmeRechtzeitig126 (tag : Datum) (v : Verfahren126) (z : Zeitpunkt126) : Option Bool :=
  seitTag fassung119 tag (match v, z with
    | .nurVorDerVersammlung, .vorDerVersammlung b => b
    | .vorUndWaehrend, .vorDerVersammlung _ => true
    | .vorUndWaehrend, .waehrendBisZurAbstimmungDerAnwesenden => true
    | .nurWaehrend, .waehrendBisZurAbstimmungDerAnwesenden => true
    | _, _ => false)

/-- **§ 126 Abs 1 und Abs 4 Satz 2:** Zählt die elektronische Stimme? Sie muss zum zulässigen Zeitpunkt eingelangt sein; wurde sie auf einem Formular oder in
    einer Eingabemaske abgegeben und der Beschluss mit anderem Inhalt gefasst, ist sie nichtig.
    * @key p126/abs1/satz2
    * @key p126/abs4/satz2 -/
def fernstimmeWirksam126 (tag : Datum) (v : Verfahren126) (z : Zeitpunkt126) (perFormular beschlussMitAnderemInhalt : Bool) : Option Bool :=
  (fernstimmeRechtzeitig126 tag v z).map (fun r => r && !(perFormular && beschlussMitAnderemInhalt))

/-- **§ 126 Abs 1 Satz 3:** Widerruf und neue Abstimmung? Wenn das Verfahren es zulässt.
    * @key p126/abs1/satz3 -/
def widerrufFernstimme126 (tag : Datum) (verfahrenLaesstZu : Bool) : Option Ausgang :=
  seitTag fassung119 tag (if verfahrenLaesstZu then .besteht else .nichtGeregelt)

/-- **§ 126 Abs 4 Satz 1, § 127 Abs 4 Satz 1:** Kann zu jedem angekündigten Beschlussvorschlag abgestimmt werden? Vorschläge als laufende Nummern.
    * @key p126/abs4/satz1
    * @key p127/abs4/satz1 -/
def formularVollstaendig126 (tag : Datum) (angekuendigt abstimmbar : List Nat) : Option Bool :=
  seitTag fassung119 tag (angekuendigt.all (fun a => abstimmbar.contains a))

/-- **§ 127 Abs 1 Satz 1 und 2:** Ist die Briefstimme ordnungsgemäß? Schriftlich (§ 886 ABGB: Unterschrift) und auf dem Formular der Gesellschaft.
    * @key p127/abs1/satz1
    * @key p127/abs1/satz2 -/
def briefstimmeFormGewahrt127 (tag : Datum) (schriftlichNach886 aufFormularDerGesellschaft : Bool) : Option Bool :=
  seitTag fassung119 tag (schriftlichNach886 && aufFormularDerGesellschaft)

/-- Was die Satzung für die Briefwahl regeln muss (§ 127 Abs 1 Satz 3 und 4). -/
inductive Satzungsregel127 where
  | einlangenBis
  | widerrufOderAenderung
  | widerspruch
  deriving DecidableEq, Repr

/-- **§ 127 Abs 1 Satz 3 und 4:** Welche zwingenden Bestimmungen fehlen in der Satzung?
    * @key p127/abs1/satz3
    * @key p127/abs1/satz4 -/
def fehlendeSatzungsregeln127 (tag : Datum) (geregelt : List Satzungsregel127) : Option (List Satzungsregel127) :=
  seitTag fassung119 tag (([.einlangenBis, .widerrufOderAenderung, .widerspruch] : List Satzungsregel127).filter (fun r => !geregelt.contains r))

/-- **§ 127 Abs 1 Satz 4:** Ist die Briefstimme rechtzeitig eingelangt? Bis zum Zeitpunkt der Satzung; ohne ihn offen.
    * @key p127/abs1/satz4 -/
def briefstimmeRechtzeitig127 (tag : Datum) (eingelangt : Nat) (satzungsZeitpunkt : Option Nat) : Option Wertung :=
  seitTag fassung119 tag (match satzungsZeitpunkt with | some s => (if eingelangt ≤ s then .ja else .nein) | none => .offen)

/-- **§ 127 Abs 1 und Abs 4 Satz 2:** Zählt die Briefstimme? Schriftlich auf dem Formular der Gesellschaft, rechtzeitig nach der Satzung und der Beschluss nicht
    mit anderem Inhalt als im Formular (sonst nichtig). Ohne Satzungszeitpunkt ist die Rechtzeitigkeit offen.
    * @key p127/abs1/satz2
    * @key p127/abs4/satz2 -/
def briefstimmeWirksam127 (tag : Datum) (schriftlichNach886 aufFormularDerGesellschaft : Bool) (eingelangt : Nat) (satzungsZeitpunkt : Option Nat)
    (beschlussMitAnderemInhalt : Bool) : Option Wertung :=
  (briefstimmeFormGewahrt127 tag schriftlichNach886 aufFormularDerGesellschaft).bind (fun form =>
    (briefstimmeRechtzeitig127 tag eingelangt satzungsZeitpunkt).map (fun r =>
      if form && !beschlussMitAnderemInhalt then r else .nein))

/-- Was die Gesellschaft bei der Fernabstimmung registrieren muss (§ 126 Abs 2). -/
inductive Registrierung126 where
  | zeitpunktDesEinlangens
  | angabe (a : Angabe117)
  deriving DecidableEq, Repr

/-- **§ 126 Abs 2 Satz 1:** Was fehlt in der Registrierung einer Stimmabgabe oder ihres Widerrufs? Der Zeitpunkt des Einlangens und die Angaben nach § 117 Satz 1.
    * @key p126/abs2/satz1 -/
def fehlendeRegistrierung126 (tag : Datum) (nennbetragsaktien zeitpunktRegistriert : Bool) (angaben : List Angabe117) : Option (List Registrierung126) :=
  (fehlendeAngaben117 tag nennbetragsaktien angaben).bind (fun f => seitTag fassung119 tag (
    (if zeitpunktRegistriert then [] else [Registrierung126.zeitpunktDesEinlangens]) ++ f.map Registrierung126.angabe))

/-- **§ 127 Abs 2 Satz 1:** Sind die Angaben nach § 117 zusammen mit dem Stimmzettel übersandt?
    * @key p127/abs2/satz1 -/
def angabenZumStimmzettel127 (tag : Datum) (nennbetragsaktien : Bool) (uebersandt : List Angabe117) : Option (List Angabe117) :=
  (fehlendeAngaben117 tag nennbetragsaktien uebersandt).bind (fun f => seitTag fassung119 tag f)

/-! ## Sätze -/

/-- **Vorsitz, Zuschaltung, Verzeichnis** (§§ 116 und 117). -/
theorem ablauf_beispiele116 :
    leitung116 fassungHV2009 true true = some .vorsitzenderDesAufsichtsrats ∧ leitung116 fassungHV2009 false true = some .stellvertreter ∧
    leitung116 fassungHV2009 false false = some .notarBisZurWahlEinesVorsitzenden ∧ leitung116 ⟨2009, 7, 31⟩ true true = none ∧
    fehlendeAngaben117 fassungHV2009 true [.nameOderFirma, .gattung] = some [.wohnortOderSitz, .betragDerAktien] ∧
    fehlendeAngaben117 fassungHV2009 false [.nameOderFirma, .wohnortOderSitz, .zahlDerAktien, .gattung] = some [] ∧
    verzeichnisRechtzeitig117 fassungHV2009 1 2 = some true ∧ verzeichnisRechtzeitig117 fassungHV2009 2 2 = some false := by decide

/-- **Auskunft** (§ 118): erforderlich und kein Grund: zu erteilen; erheblicher Nachteil, Strafbarkeit oder sieben Tage im Netz: verweigerbar; nicht
    erforderlich: kein Anspruch; Lage des Konzerns nur beim Mutterunternehmen mit Vorlage. -/
theorem auskunft_beispiele118 :
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .nein .nein none false 100 = some .besteht ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .nein .nein .nein none false 100 = some .ausgeschlossen ∧
    auskunft118 fassung118 .beziehungZuVerbundenemUnternehmen false .ja .nein .nein none false 100 = some .besteht ∧
    auskunft118 fassung118 .lageDesKonzerns false .ja .nein .nein none false 100 = some .nichtGeregelt ∧
    auskunft118 fassung118 .lageDesKonzerns true .ja .nein .nein none false 100 = some .besteht ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .ja .nein none false 100 = some .ausgeschlossen ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .nein .ja none false 100 = some .ausgeschlossen ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .nein .nein (some 93) true 100 = some .ausgeschlossen ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .nein .nein (some 94) true 100 = some .besteht ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .nein .nein (some 93) false 100 = some .besteht ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .offen .nein .nein none false 100 = some .offen ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .offen .nein none false 100 = some .offen ∧
    auskunft118 ⟨2015, 7, 19⟩ .angelegenheitDerGesellschaft false .ja .nein .nein none false 100 = none ∧
    fragenImNetzBis118 fassung118 ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ ∧ fragenImNetzBis118 ⟨2015, 7, 19⟩ ⟨2027, 1, 31⟩ = none ∧
    grundHinweis118 fassung118 true = some .besteht ∧ grundHinweis118 fassung118 false = some .nichtGeregelt := by decide

/-- **Anträge** (§ 119): ohne Bekanntmachung kein Beschluss, außer Einberufungsantrag oder Vollversammlung einer nicht börsennotierten Gesellschaft. -/
theorem antraege_beispiele119 :
    antragsberechtigt119 fassung119 .aktionaer = some .besteht ∧ antragsberechtigt119 fassung119 .vorstand = some .besteht ∧
    antragsberechtigt119 fassung119 .aufsichtsrat = some .besteht ∧ antragsberechtigt119 fassung119 .anderer = some .nichtGeregelt ∧
    beschlussZulaessig119 fassung119 true false true false true = some .besteht ∧
    beschlussZulaessig119 fassung119 false true true false true = some .besteht ∧
    beschlussZulaessig119 fassung119 false false false true false = some .besteht ∧
    beschlussZulaessig119 fassung119 false false false true true = some .ausgeschlossen ∧
    beschlussZulaessig119 fassung119 false false false false false = some .ausgeschlossen ∧
    beschlussZulaessig119 fassung119 false false true true false = some .ausgeschlossen ∧
    abstimmungUeberVorschlag119 fassung119 false true = some .besteht ∧ abstimmungUeberVorschlag119 fassung119 false false = some .ausgeschlossen ∧
    abstimmungUeberVorschlag119 fassung119 true false = some .offen ∧
    zuerstAbzustimmen119 fassung119 [(1, false), (2, true), (3, false), (4, true)] = some [(2, true), (4, true), (1, false), (3, false)] ∧
    reihenfolge119 fassung119 false = some .vorsitzender ∧ reihenfolge119 fassung119 true = some .satzung ∧
    stimmverfahren122 fassungHV2009 false = some .vorsitzender ∧ stimmverfahren122 fassungHV2009 true = some .satzung := by decide

/-- **Niederschrift** (§ 120). -/
theorem niederschrift_beispiele120 :
    niederschrift120 fassungHV2009 false [] = some .beschlussUngueltig ∧
    niederschrift120 fassungHV2009 true [.ort, .tag, .nameDesNotars, .artDerAbstimmung, .ergebnisDerAbstimmung]
      = some (.fehlendeAngaben [.feststellungDesVorsitzenden]) ∧
    niederschrift120 ⟨2009, 7, 31⟩ false [] = none ∧
    fehlendeAnlagen120 fassungHV2009 false true [.teilnehmerverzeichnis] = some [] ∧
    fehlendeAnlagen120 fassungHV2009 true false [.teilnehmerverzeichnis]
      = some [.verzeichnisFernabstimmungUndBrief, .belegeEinberufung] := by decide

/-- **Teileingezahlte Aktien** (§ 123): Ausgabebetrag 100 €, gesetzliche Mindesteinlage 25 €. Drei Aktien mit 25, 25 und 40 € eingezahlt: ohne volle Einzahlung
    in der Gesellschaft 3 Stimmen (90 / 25); ist irgendeine Aktie voll eingezahlt und nichts anderes bestimmt, keine; mit Satzungsbeginn wieder 3. Eine voll
    eingezahlte und zwei mit 25 €: 1 Stimme ohne Satzungsbeginn, 6 mit (150 / 25). -/
theorem teileinzahlung_beispiele123 :
    stimmen123 fassungHV2009 false false false 10000 2500 2500 [2500, 2500, 4000] = some (.anzahl 3) ∧
    stimmen123 fassungHV2009 false true false 10000 2500 2500 [2500, 2500, 4000] = some (.anzahl 0) ∧
    stimmen123 fassungHV2009 true false false 10000 2500 2500 [2500, 2500, 4000] = some (.anzahl 3) ∧
    stimmen123 fassungHV2009 false true false 10000 2500 2500 [10000, 2500, 2500] = some (.anzahl 1) ∧
    stimmen123 fassungHV2009 true true false 10000 2500 2500 [10000, 2500, 2500] = some (.anzahl 6) ∧
    stimmen123 fassungHV2009 true false false 10000 3000 2500 [2500, 2500, 4000] = some (.anzahl 1) ∧
    stimmen123 fassungHV2009 false false true 10000 2500 2500 [2500] = some .nachSatzung ∧
    stimmen123 fassungHV2009 false false false 10000 2500 2500 [1000, 1000] = some (.anzahl 0) ∧
    stimmen123 ⟨2009, 7, 31⟩ false false false 10000 2500 2500 [] = none ∧
    nurFuerGattungZulaessig123 fassungHV2009 true = some .ausgeschlossen ∧
    nurFuerGattungZulaessig123 fassungHV2009 false = some .nichtGeregelt := by decide

/-- **Ruhen und Stimmverbot** (§§ 124, 125). -/
theorem stimmverbot_beispiele125 :
    stimmverbot125 fassungHV2009 .anderer .nein .nein true true = some .besteht ∧
    stimmverbot125 fassungHV2009 .anderer .nein .nein false true = some .nichtGeregelt ∧
    stimmverbot125 fassungHV2009 .anderer .nein .nein true false = some .nichtGeregelt ∧
    stimmverbot125 fassungHV2009 .entlastung .ja .nein false false = some .besteht ∧
    stimmverbot125 fassungHV2009 .entlastung .nein .ja false false = some .besteht ∧
    stimmverbot125 fassungHV2009 .befreiungVonVerbindlichkeit .ja .ja false false = some .besteht ∧
    stimmverbot125 fassungHV2009 .geltendmachungEinesAnspruchs .nein .nein false false = some .nichtGeregelt ∧
    stimmverbot125 fassungHV2009 .entlastung .offen .nein false false = some .offen ∧
    stimmverbot125 fassungHV2009 .anderer .ja .ja false false = some .nichtGeregelt ∧
    stimmverbot125 ⟨2009, 7, 31⟩ .entlastung .ja .ja false false = none := by decide

/-- **Unterschied zur GmbH:** Bei einem Rechtsgeschäft mit einem Gesellschafter schließt § 39 Abs 4 GmbHG (`GmbHG.Generalversammlung34.stimmrecht39`) sein
    Stimmrecht aus, § 125 AktG enthält dafür kein Verbot. -/
theorem unterschied_gmbh125 (v : Wertung) :
    stimmverbot125 fassungHV2009 .anderer .ja v false false = some .nichtGeregelt ∧
    AustrianLawLean.GmbHG.Generalversammlung34.stimmrecht39 v true false = .ausgeschlossen := by
  cases v <;> decide

/-- **Fernabstimmung und Brief** (§§ 126, 127). -/
theorem fernstimme_beispiele126 :
    fernstimmeRechtzeitig126 fassung119 .nurVorDerVersammlung (.vorDerVersammlung true) = some true ∧
    fernstimmeRechtzeitig126 fassung119 .nurVorDerVersammlung (.vorDerVersammlung false) = some false ∧
    fernstimmeRechtzeitig126 fassung119 .nurVorDerVersammlung .waehrendBisZurAbstimmungDerAnwesenden = some false ∧
    fernstimmeRechtzeitig126 fassung119 .vorUndWaehrend .waehrendBisZurAbstimmungDerAnwesenden = some true ∧
    fernstimmeRechtzeitig126 fassung119 .nurWaehrend (.vorDerVersammlung true) = some false ∧
    fernstimmeRechtzeitig126 fassung119 .vorUndWaehrend .danach = some false ∧
    widerrufFernstimme126 fassung119 true = some .besteht ∧ widerrufFernstimme126 fassung119 false = some .nichtGeregelt ∧
    formularVollstaendig126 fassung119 [1, 2] [2, 1] = some true ∧ formularVollstaendig126 fassung119 [1, 2] [1] = some false ∧
    fernstimmeWirksam126 fassung119 .vorUndWaehrend (.vorDerVersammlung true) true false = some true ∧
    fernstimmeWirksam126 fassung119 .vorUndWaehrend (.vorDerVersammlung true) true true = some false ∧
    fernstimmeWirksam126 fassung119 .vorUndWaehrend .waehrendBisZurAbstimmungDerAnwesenden false true = some true ∧
    fernstimmeWirksam126 fassung119 .vorUndWaehrend .danach false false = some false ∧
    briefstimmeWirksam127 fassung119 true true 5 (some 5) false = some .ja ∧ briefstimmeWirksam127 fassung119 true true 5 (some 5) true = some .nein ∧
    briefstimmeWirksam127 fassung119 false true 5 (some 5) false = some .nein ∧ briefstimmeWirksam127 fassung119 true true 6 (some 5) false = some .nein ∧
    briefstimmeWirksam127 fassung119 true true 6 none false = some .offen ∧ briefstimmeWirksam127 ⟨2011, 7, 31⟩ true true 6 none false = none ∧
    fehlendeRegistrierung126 fassung119 false false [.nameOderFirma, .wohnortOderSitz, .zahlDerAktien]
      = some [.zeitpunktDesEinlangens, .angabe .gattung] ∧
    fehlendeRegistrierung126 fassung119 true true [.nameOderFirma, .wohnortOderSitz, .betragDerAktien, .gattung] = some [] ∧
    fehlendeRegistrierung126 ⟨2011, 7, 31⟩ false true [] = none ∧
    briefstimmeFormGewahrt127 fassung119 true true = some true ∧ briefstimmeFormGewahrt127 fassung119 false true = some false ∧
    fehlendeSatzungsregeln127 fassung119 [.einlangenBis] = some [.widerrufOderAenderung, .widerspruch] ∧
    briefstimmeRechtzeitig127 fassung119 5 (some 5) = some .ja ∧ briefstimmeRechtzeitig127 fassung119 6 (some 5) = some .nein ∧
    briefstimmeRechtzeitig127 fassung119 6 none = some .offen ∧
    angabenZumStimmzettel127 fassung119 false [.nameOderFirma, .wohnortOderSitz, .zahlDerAktien] = some [.gattung] ∧
    angabenZumStimmzettel127 ⟨2011, 7, 31⟩ false [] = none ∧
    fernstimmeRechtzeitig126 ⟨2011, 7, 31⟩ .vorUndWaehrend .danach = none := by decide

/-- **Ein Grund zum Verweigern genügt:** Bei erheblichem Nachteil gibt es nie `besteht` (§ 118 Abs 3 Z 1). -/
theorem nachteil_schliesst_aus118 (e s : Wertung) (seit : Option Nat) (d : Bool) (hv : Nat) :
    auskunft118 fassung118 .angelegenheitDerGesellschaft false e .ja s seit d hv = some .ausgeschlossen := by
  have h : Datum.lt fassung118 fassung118 = false := by decide
  cases e <;> simp [auskunft118, seitTag, h, Wertung.oder]

/-- **Erste Tage der Fassungen und Vortage.** -/
theorem fassungen118 :
    fragenImNetzBis118 ⟨2015, 7, 20⟩ ⟨2027, 5, 3⟩ = some ⟨2027, 6, 3⟩ ∧
    grundHinweis118 ⟨2015, 7, 19⟩ true = none ∧ reihenfolge119 ⟨2011, 8, 1⟩ false = some .vorsitzender := by decide

/-- **Leere Listen nennen alles; beide Verfahren mit Abgabe zur passenden Zeit.** -/
theorem vollstaendig_beispiele117 :
    fehlendeAngaben117 fassungHV2009 true [] = some [.nameOderFirma, .wohnortOderSitz, .betragDerAktien, .gattung] ∧
    niederschrift120 fassungHV2009 true []
      = some (.fehlendeAngaben [.ort, .tag, .nameDesNotars, .artDerAbstimmung, .ergebnisDerAbstimmung, .feststellungDesVorsitzenden]) ∧
    fehlendeSatzungsregeln127 fassung119 [] = some [.einlangenBis, .widerrufOderAenderung, .widerspruch] ∧
    fernstimmeRechtzeitig126 fassung119 .vorUndWaehrend (.vorDerVersammlung false) = some true ∧
    fernstimmeRechtzeitig126 fassung119 .nurWaehrend .waehrendBisZurAbstimmungDerAnwesenden = some true := by decide

end AustrianLawLean.AktG.AblaufStimmrecht
