import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Abaenderungsantrag

/-!
# Verfahren zur Annahme an Kindes statt (§§ 86 bis 91 AußStrG)

Zustimmungserklärungen und Vollmachten, Widerruf, Inkognitoadoption, Bewilligungsbeschluss, Anhörung, Ausschluss von Abänderungsantrag und Kostenersatz, Aufhebung.
**Ab wann:** seit 1. Jänner 2005 (§ 199); vor 2005 erklärte Zustimmungen: altes Recht (§ 204 Abs 1). § 88 Abs 1 und § 90 Abs 1 im heutigen Wortlaut seit 26. April 2017
(§ 207m Abs 2), § 89 Abs 2 seit 12. Jänner 2013 (§ 207i Abs 1), § 90 Abs 3 seit 1. Jänner 2010 (§ 207e). Die materiellen Voraussetzungen der Adoption rechnen
`ABGB.Adoption` (§§ 191 bis 196 ABGB) und `ABGB.AdoptionEnde` (§§ 200 bis 203).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 86 (`NOR40046714`), § 87 (`NOR40046715`), § 88 (`NOR40192593`),
§ 89 (`NOR40146999`), § 90 (`NOR40192594`), § 91 (`NOR40046719`). Vorfassungen, Absatz für Absatz verglichen: § 88 (`NOR40046716`, ‚Jugendwohlfahrtsträger‘), § 89
(`NOR40046717`, ohne Abs 2), § 90 (`NOR40046718` ohne Abs 3; `NOR40108859`, ‚Jugendwohlfahrtsträger‘).

Zitate:
* **§ 86 AußStrG:**
  * § 86 Abs 1 Satz 1: „Erklärungen über die Zustimmung zur Annahme an Kindes statt sind persönlich vor Gericht abzugeben.“
  * § 86 Abs 1 Satz 2: „Wäre dies mit unverhältnismäßigen Schwierigkeiten oder Kosten verbunden oder ist ein gerichtliches Verfahren noch nicht eingeleitet, so kann die Zustimmung in öffentlicher oder öffentlich beglaubigter Urkunde erklärt werden.“
  * § 86 Abs 2: „Eine Bevollmächtigung zur Abgabe der Erklärung über die Zustimmung ist in öffentlicher oder öffentlich beglaubigter Urkunde zulässig.“
  * § 86 Abs 3 Satz 1: „Die Zustimmungserklärung nach Abs. 1 und die Vollmacht nach Abs. 2 haben das Wahlkind und den Annehmenden bestimmt zu bezeichnen.“
  * § 86 Abs 3 Satz 2: „Wird auf die Mitteilung des Namens und des Wohnorts des Annehmenden und auf die Zustellung des Bewilligungsbeschlusses verzichtet (§ 88 Abs. 1), entfällt die Bezeichnung des Annehmenden.“
  * § 86 Abs 4 Satz 1: „Wird ein solcher Verzicht in einer schriftlichen Erklärung nach Abs. 1 oder in einer Vollmacht nach Abs. 2 abgegeben, so bedarf es dazu einer öffentlichen Urkunde.“
  * § 86 Abs 4 Satz 2: „Eine Zustimmungserklärung, die einen solchen Verzicht enthält, kann überdies persönlich vor Gericht abgegeben werden.“
  * § 86 Abs 4 Satz 3: „Dabei ist der Verzichtende über die Folgen seiner Erklärung zu belehren.“
* **§ 87 AußStrG:**
  * § 87 Abs 1: „Eine Zustimmung kann bis zur Entscheidung erster Instanz (§ 40) schriftlich oder vor Gericht widerrufen werden.“
  * § 87 Abs 2 Satz 1: „Ist ein Verfahren über die Bewilligung der Annahme bereits anhängig, so ist der Widerruf einer Zustimmungserklärung bei Gericht anzubringen.“
  * § 87 Abs 2 Satz 2: „Wurde die Zustimmung vor einer die Adoption vermittelnden Stelle abgegeben oder dieser übergeben, so kann der Widerruf auch dieser gegenüber erklärt werden.“
  * § 87 Abs 2 Satz 3: „Diese Stelle ist zur unverzüglichen Weiterleitung des Widerrufs an das Gericht verpflichtet.“
  * § 87 Abs 3: „Zustimmungserklärungen bleiben wirksam, solange sie nicht widerrufen wurden, und können auch einem weiteren Verfahren zugrundegelegt werden.“
* **§ 88 AußStrG:**
  * § 88 Abs 1: „Die Vertragsteile können durch übereinstimmenden Antrag die Bewilligung der Annahme eines Minderjährigen von der Bedingung abhängig machen, dass alle oder einzelne der Zustimmungs- und Anhörungsberechtigten, ausgenommen der Kinder- und Jugendhilfeträger, auf die Mitteilung des Namens und des Wohnorts des Annehmenden und auf die Zustellung des Bewilligungsbeschlusses verzichten.“
  * § 88 Abs 2: „Auf Verlangen des Verzichtenden sind ihm die persönlichen und wirtschaftlichen Verhältnisse des Annehmenden allgemein zu beschreiben.“
  * § 88 Abs 3: „Die Beschlussausfertigung, die den Verzichtenden zugestellt wird, darf keinen Hinweis auf den Namen oder den Wohnort des Annehmenden enthalten.“
  * § 88 Abs 4: „Tritt die Bedingung nach Abs. 1 nicht ein, so ist der Antrag abzuweisen.“
* **§ 89 AußStrG:**
  * § 89 Abs 1 Satz 1: „Der Bewilligungsbeschluss hat über § 39 hinaus zu enthalten:“
  * § 89 Abs 1 Z 1: „den Ausspruch über die Bewilligung der Annahme an Kindes statt;“
  * § 89 Abs 1 Z 2: „den Ausspruch über das Erlöschen der Rechtsbeziehungen des Wahlkindes zu einem leiblichen Elternteil und über den Zeitpunkt, mit dem dieses Erlöschen wirksam wird, sofern eine Einwilligung in dieses Erlöschen vorliegt;“
  * § 89 Abs 1 Z 3: „Vor- und Familiennamen der Wahleltern und des Wahlkindes, Tag und Ort deren Geburt, Staatsangehörigkeit, Zugehörigkeit zu einer gesetzlich anerkannten Kirche oder Religionsgesellschaft sowie einen Hinweis auf die entsprechenden Eintragungen in den Personenstandsbüchern;“
  * § 89 Abs 1 Z 4: „den Tag des Wirksamwerdens der Annahme;“
  * § 89 Abs 1 Z 5: „auf Antrag sonstige Angaben, die zur vollständigen Erfassung der Annahme an Kindes statt durch ausländische Personenstandsbehörden erforderlich sind.“
  * § 89 Abs 2: „Im Anwendungsbereich des Haager Übereinkommens über den Schutz von Kindern und die Zusammenarbeit auf dem Gebiet der internationalen Adoption, BGBl. III Nr. 145/1999, ist in den Beschluss auch die Bescheinigung aufzunehmen, dass die Adoption gemäß den Bestimmungen dieses Übereinkommens zustande gekommen ist, insbesondere wann und vom wem die Zustimmungen der Zentralen Behörden zur Fortsetzung des Adoptionsverfahrens erteilt worden sind; das Gericht hat zu diesem Zweck eine Äußerung des zuständigen Amts der Landesregierung einzuholen.“
* **§ 90 AußStrG:**
  * § 90 Abs 1 Satz 1: „Vor der Bewilligung der Annahme eines minderjährigen Kindes sind zu hören“
  * § 90 Abs 1 Z 1: „das minderjährige Kind unter sinngemäßer Anwendung des § 105 und“
  * § 90 Abs 1 Z 2: „der Kinder- und Jugendhilfeträger.“
  * § 90 Abs 2 Satz 1: „Im Verfahren über die Annahme an Kindes statt ist ein Abänderungsantrag nicht zulässig und werden Kosten nicht ersetzt.“
  * § 90 Abs 2 Satz 2: „§ 104 ist sinngemäß anzuwenden.“
  * § 90 Abs 3 Satz 1: „Das Gericht hat auf geeignete Weise zu ermitteln, ob die Annahme dem Wohl des minderjährigen Wahlkindes entspricht.“
  * § 90 Abs 3 Satz 2: „Zu diesem Zweck hat es auch eine Auskunft aus dem Strafregister über die Wahleltern und gegebenenfalls über Personen in deren engem familiären Umfeld einzuholen.“
* **§ 91 AußStrG:**
  * § 91: „Bei der Aufhebung der Annahme an Kindes statt sind die §§ 88 und 90 Abs. 2 entsprechend anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

ABGB (Gesetzesnummer `10001622`, `NOR40192994`), zum Tag des Wirksamwerdens und zum Tod:
* § 192 Abs 1 Satz 2 ABGB: „Sie wird im Fall ihrer Bewilligung mit dem Zeitpunkt der vertraglichen Willenseinigung wirksam.“
* § 192 Abs 1 Satz 3 ABGB: „Stirbt der Annehmende nach diesem Zeitpunkt, so hindert dies die Bewilligung nicht.“

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz je Paragraf bis 50 Treffer, mit Text: § 86: 0, § 87: 4, § 88: 1, § 89: 0, § 90: 2, § 91: 1 Treffer; VfGH: keine Aufhebung gefunden.
Die Rechtsprechung zu § 87 vor 2005 erging zum alten Recht (§§ 258, 259 AußStrG 1854); der Wortlaut des § 87 geht ihr vor.
* § 87, OGH **RS0120375** (`ECLI:AT:OGH0002:2005:RS0120375`, 6Ob179/05z; 2005-12-15): »Der am Vertragsabschluss unmittelbar als Vertreter des Kindes beteiligte Elternteil gibt seine darin sinngemäß enthaltene Zustimmung nicht in Form einer einseitigen Willenserklärung ab, sondern begründet damit ein Vertragsverhältnis. Es ist daher konsequent, dass ein Widerruf der Zustimmung durch den am Vertrag beteiligten Vertreter des Kindes weder nach alter Rechtslage vorgesehen war noch nach neuer Rechtslage vorgesehen ist.« Einordnung: im Modell berücksichtigt in `widerrufZulaessig87`: der am Vertrag beteiligte Vertreter des Kindes kann nicht widerrufen (nur dieser Fall).
* § 87, OGH **RS0008598** (`ECLI:AT:OGH0002:1966:RS0008598`, 8Ob154/66; 5Ob316/69; 1Ob513/88; 2011-10-19): »Solange der Adoptionsvertrag vom Gericht nicht bewilligt ist, können die Zustimmungsberechtigten ihre Zustimmung widerrufen, wenn einer der Gründe des § 184a Abs 1 Z 1 ABGB vorliegt, der die Aufhebung der Adoption rechtfertigen würde. Ist der Adoptionsvertrag noch nicht bewilligt, dann ist die Bewilligung zu versagen, wenn ein Zustimmungberechtigter durch List oder gegründete Furcht zu seiner Zustimmung veranlaßt worden ist und die nunmehr verweigerte Zustimmung nicht gemäß § 181 Abs 3 ABGB ersetzt werden kann.« Einordnung: altes Recht (§ 184a ABGB aF, Widerruf nur aus Gründen der Aufhebung): nicht übertragen, § 87 Abs 1 lässt den Widerruf bis zur Entscheidung erster Instanz ohne Grund zu.
* § 87, OGH **RS0048812** (`ECLI:AT:OGH0002:1988:RS0048812`, 1Ob513/88; 6Ob179/05z; 2005-12-15): »Die Rechtsansicht, die Mutter, die die Zustimmungserklärung zur Adoption kurze Zeit nach der Geburt ihres Kindes und möglicherweise ohne reifliche Überlegung aller Umstände abgegeben hatte, sei vor der gerichtlichen Bewilligung des Adoptionsvertrages berechtigt, diese Zustimmung zu widerrufen, ist jedenfalls nicht offenbar gesetzwidrig.« Einordnung: altes Recht (nicht offenbar gesetzwidrig): nicht übertragen.
* § 87, OGH **RS0048899** (`ECLI:AT:OGH0002:1928:RS0048899`, 1Ob297/28; 7Ob510/94; 3Ob521/95; 2005-12-15): »(Vor AdoptionsG 1960) Der einseitige Rücktritt des Wahlvaters vom Adoptionsvertrage ist von dem zu dessen Bestätigung berufenen Gericht nicht zu beachten.« Einordnung: vor dem Adoptionsgesetz 1960: nicht übertragen.
* § 88, OGH **RS0121084** (`ECLI:AT:OGH0002:2006:RS0121084`, 2Ob129/06v; 2006-08-10): »Die Inkognitoadoption als solche gefährdet nicht das Kindeswohl. Durch das selbständige, von der Zustimmung der leiblichen Mutter unabhängige Recht des Kindes auf Einsicht in die Personenstandsbücher und die Abhängigkeit der selbständigen Ausübung eines Grundrechtes von der Erreichung einer bestimmten Altersgrenze wird ein Gleichgewicht zwischen den widerstreitenden Interessen hergestellt. Auf der einen Seite steht das Interesse der Adoptiveltern an der Geheimhaltung eben mit dem Zweck, unerwünschte Einmischungen der leiblichen Eltern zu verhindern. Wird die Tatsache der Adoption von den Adoptiveltern (bei Einzeladoption von dem Annehmenden) nicht verheimlicht, stehen dem Wahlkind ab 14 Jahren Informationsmöglichkeiten offen. Andererseits kann durch eine Inkognitoadoption den Wünschen einer leiblichen Mutter, die bereits nach der Geburt des Kindes ausdrücklich ihre negative Einstellung zu einem Kontakt deponiert hat, für eine gewisse Zeitspanne Rechnung getragen werden.« Einordnung: gelesen: Würdigung der Inkognitoadoption, ohne eigene Rechtsfolge; im Modell nicht als Voraussetzung.
* § 90 Abs 2, OGH **RS0121983** (`ECLI:AT:OGH0002:2007:RS0121983`, 1Ob51/07t; 2007-03-27): »Das Abänderungsverfahren nach den §§ 73 ff AußStrG ist auf Grund der besonderen Verfahrensvorschriften über das Adoptionsverfahren (§ 90 Abs 2 AußStrG) ausgeschlossen.« Einordnung: im Modell berücksichtigt in `abaenderungZulaessig90`.
* § 90, OGH **RS0007724** (`ECLI:AT:OGH0002:1923:RS0007724`, 3Ob812/23; 1923-11-20): »§ 90 AußStrG wurde durch das Gestz von 3.4.1919, StGBl. Nr. 211, nicht gändert.« Einordnung: altes Recht (1919): nicht einschlägig.
* § 91, OGH **RS0124370** (`ECLI:AT:OGH0002:2008:RS0124370`, 6Ob244/08p; 2008-11-06): »Gemäß § 91 AußStrG richten sich Verfahren über die Aufhebung der Annahme an Kindes statt nach den Bestimmungen des Außerstreitgesetzes, welches im Hinblick auf § 199 AußStrG in seiner Fassung BGBl I Nr 111/2003 auch auf die Aufhebung von Adoptionsverträgen anzuwenden ist, die bereits vor dem 1. 1. 2005 abgeschlossen wurden.« Einordnung: im Modell berücksichtigt: die Aufhebung richtet sich auch bei Verträgen vor 2005 nach dem AußStrG (§ 199); `bestimmungBeiAufhebung91` nennt die übernommenen Bestimmungen.

## Spannungen

**Wortlautfragen.**
* § 86 Abs 2 sagt, die Bevollmächtigung sei in öffentlicher oder beglaubigter Urkunde ‚zulässig‘. Lesart: Sie ist eine Ausnahme von der persönlichen Erklärung (Abs 1), in
  anderer Form also nicht möglich.
* § 87 Abs 1 nennt ‚schriftlich oder vor Gericht‘; andere Formen sind nicht geregelt.
* § 87 Abs 1 lässt den Widerruf ‚bis zur Entscheidung erster Instanz (§ 40)‘ zu: am Tag der Entscheidung selbst ist offen, ob der Widerruf vorher war.

## Befunde

* **Die Zustimmung ist bis zur Entscheidung erster Instanz widerruflich, ohne Grund (`ausstr_adoption_widerruf`).**
* **Im Adoptionsverfahren gibt es keinen Abänderungsantrag und keinen Kostenersatz (`ausstr_adoption_abaenderung`).**
* **Auf die Inkognitobedingung kann der Kinder- und Jugendhilfeträger nicht verzichten müssen (`ausstr_adoption_inkognito`).**

## Annahmen

* Ob die persönliche Erklärung unverhältnismäßige Schwierigkeiten oder Kosten brächte, ist eine Wertung.
* Der Tag der Entscheidung erster Instanz nach § 40 (Bindung des Gerichts) ist Eingabe.

## Nicht modelliert

* Die Beschreibung der Verhältnisse des Annehmenden (§ 88 Abs 2) nur ob, nicht wie.
* § 90 Abs 2 Satz 2 (§ 104 sinngemäß, Verfahrensfähigkeit Minderjähriger) folgt im späteren Paket.

@nicht-modelliert 20003047/p90/abs2/satz2: Verweis auf § 104 (Verfahrensfähigkeit Minderjähriger), der in einem späteren Paket modelliert wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86 bis 91 AußStrG, § 204 Abs 1, § 192 ABGB, OGH RS0120375, RS0121983, RS0124370 (Adoptionsverfahren: Form, Widerruf, Inkognito, Bewilligung, Abänderung) | `ausstr_adoption_widerruf`, `ausstr_adoption_form`, `ausstr_adoption_abaenderung`

namespace AustrianLawLean.AussStrG.Adoptionsverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (nurGeltend nurAb inkrafttreten)

/-- Die Form, in der eine Erklärung abgegeben wird (§ 86). -/
inductive Form86 where
  /-- Persönlich vor Gericht. -/
  | persoenlichVorGericht
  /-- Öffentliche Urkunde. -/
  | oeffentlicheUrkunde
  /-- Öffentlich beglaubigte Urkunde. -/
  | beglaubigteUrkunde
  /-- Privatschrift. -/
  | privatschrift
  deriving DecidableEq, Repr

/-- **§ 86 Abs 1 (§ 204 Abs 1):** Ist die Zustimmungserklärung in dieser Form wirksam? Persönlich vor Gericht; in öffentlicher oder beglaubigter Urkunde nur, wenn der Weg zu Gericht
    unverhältnismäßig wäre oder noch kein Verfahren läuft. Für Erklärungen vor 2005 kein Ergebnis (altes Recht).
    * @key 20003047/p86/abs1/satz1
    * @key 20003047/p86/abs1/satz2
    * @key 20003047/p204/abs1 -/
def zustimmungsform86 (erklaertAm : Datum) (schwierigOderTeuer : Wertung) (verfahrenEingeleitet : Bool) (f : Form86) : Option Ausgang :=
  nurAb inkrafttreten erklaertAm
    (match f with
     | .persoenlichVorGericht => .besteht
     | .oeffentlicheUrkunde | .beglaubigteUrkunde =>
       match Wertung.oder schwierigOderTeuer (Wertung.ofBool (!verfahrenEingeleitet)) with
       | .ja => .besteht
       | .nein => .ausgeschlossen
       | .offen => .offen
     | .privatschrift => .ausgeschlossen)

/-- **§ 86 Abs 2:** Ist die Vollmacht zur Zustimmung in dieser Form zulässig? In öffentlicher oder öffentlich beglaubigter Urkunde.
    * @key 20003047/p86/abs2 -/
def vollmachtsform86 : Form86 → Ausgang
  | .oeffentlicheUrkunde | .beglaubigteUrkunde => .besteht
  | .persoenlichVorGericht | .privatschrift => .ausgeschlossen

/-- **§ 86 Abs 3:** Ist die Zustimmung oder Vollmacht bestimmt genug? Das Wahlkind muss bezeichnet sein, der Annehmende auch, außer es wird auf die Mitteilung seines Namens verzichtet (§ 88 Abs 1).
    * @key 20003047/p86/abs3/satz1
    * @key 20003047/p86/abs3/satz2 -/
def bezeichnungAusreichend86 (wahlkindBezeichnet annehmenderBezeichnet verzichtAufMitteilung : Bool) : Bool :=
  wahlkindBezeichnet && (annehmenderBezeichnet || verzichtAufMitteilung)

/-- Worin der Verzicht steht (§ 86 Abs 4). -/
inductive Erklaerungsart86 where
  | zustimmungserklaerung
  | vollmacht
  deriving DecidableEq, Repr

/-- **§ 86 Abs 4 Satz 1 und 2:** Ist der Verzicht auf Mitteilung und Zustellung in dieser Form wirksam? Schriftlich nur in öffentlicher Urkunde (nicht bloß beglaubigt); die Zustimmungserklärung mit Verzicht auch
    persönlich vor Gericht. Für eine Vollmacht vor Gericht sagt Satz 2 nichts.
    * @key 20003047/p86/abs4/satz1
    * @key 20003047/p86/abs4/satz2 -/
def verzichtsform86 (a : Erklaerungsart86) : Form86 → Ausgang
  | .oeffentlicheUrkunde => .besteht
  | .beglaubigteUrkunde | .privatschrift => .ausgeschlossen
  | .persoenlichVorGericht => match a with | .zustimmungserklaerung => .besteht | .vollmacht => .nichtGeregelt

/-- **§ 86 Abs 4 Satz 3:** Ist der Verzichtende über die Folgen zu belehren? Wenn er den Verzicht persönlich vor Gericht erklärt.
    * @key 20003047/p86/abs4/satz3 -/
def belehrung86 (verzichtErklaert vorGericht : Bool) : Ausgang := if verzichtErklaert && vorGericht then .besteht else .nichtGeregelt

/-- **§ 87 Abs 1 mit § 40:** Kann die Zustimmung am Tag `tag` noch widerrufen werden? Bis zur Entscheidung erster Instanz (‚none‘: noch nicht entschieden), am Tag selbst offen. Der am Vertrag
    beteiligte Vertreter des Kindes kann nach RS0120375 nicht widerrufen.
    * @key 20003047/p87/abs1 -/
def widerrufZulaessig87 (entscheidungErsterInstanz : Option Tag) (alsVertreterAmVertragBeteiligt : Bool) (tag : Tag) : Ausgang :=
  if alsVertreterAmVertragBeteiligt then .ausgeschlossen
  else match entscheidungErsterInstanz with
    | none => .besteht
    | some e => if tag < e then .besteht else if tag = e then .offen else .ausgeschlossen

/-- Die Form des Widerrufs. -/
inductive Widerrufsform87 where
  | schriftlich
  | vorGericht
  | muendlichSonst
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1:** In welcher Form kann widerrufen werden? Schriftlich oder vor Gericht; andere Formen nennt der Absatz nicht.
    * @key 20003047/p87/abs1 -/
def widerrufsform87 : Widerrufsform87 → Ausgang
  | .schriftlich | .vorGericht => .besteht
  | .muendlichSonst => .nichtGeregelt

/-- Wem gegenüber widerrufen wird. -/
inductive Stelle87 where
  | gericht
  | vermittelndeStelle
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 87 Abs 2 Satz 1 und 2:** Bei anhängigem Verfahren ist der Widerruf bei Gericht anzubringen; bei Zustimmung vor oder durch eine vermittelnde Stelle auch dieser gegenüber. Ohne anhängiges Verfahren regelt Abs 2 nichts.
    * @key 20003047/p87/abs2/satz1
    * @key 20003047/p87/abs2/satz2 -/
def widerrufAdressat87 (verfahrenAnhaengig zustimmungBeiVermittlungsstelle : Bool) (s : Stelle87) : Ausgang :=
  if !verfahrenAnhaengig then .nichtGeregelt
  else match s with
    | .gericht => .besteht
    | .vermittelndeStelle => if zustimmungBeiVermittlungsstelle then .besteht else .ausgeschlossen
    | .sonstige => .ausgeschlossen

/-- **§ 87 Abs 2 Satz 3:** Hat die Stelle den Widerruf unverzüglich an das Gericht weiterzuleiten?
    * @key 20003047/p87/abs2/satz3 -/
def weiterleitungspflicht87 (widerrufBeiStelleEingegangen : Bool) : Ausgang := if widerrufBeiStelleEingegangen then .besteht else .nichtGeregelt

/-- **§ 87 Abs 3:** Bleibt die Zustimmung für ein (weiteres) Verfahren wirksam? Solange sie nicht rechtzeitig widerrufen wurde. `widerrufAm`: ‚none‘ ohne Widerruf; `entscheidung`: die erster Instanz, nach der ein Widerruf zu spät ist.
    * @key 20003047/p87/abs3 -/
def zustimmungVerwendbar87 (widerrufAm entscheidung : Option Tag) (heute : Tag) : Ausgang :=
  match widerrufAm with
  | none => .besteht
  | some w =>
    if heute < w then .besteht
    else match widerrufZulaessig87 entscheidung false w with
      | .besteht => .ausgeschlossen
      | .ausgeschlossen => .besteht
      | _ => .offen

/-- Wer auf Mitteilung und Zustellung verzichten soll (§ 88 Abs 1). -/
inductive Berechtigter88 where
  | zustimmungsberechtigt
  | anhoerungsberechtigt
  | kinderUndJugendhilfetraeger
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 88 Abs 1:** Kann die Bewilligung vom Verzicht dieser Person abhängig gemacht werden? Durch übereinstimmenden Antrag der Vertragsteile bei einem Minderjährigen, nicht vom Verzicht des Kinder- und Jugendhilfeträgers.
    Vor dem 26. April 2017 ohne Ergebnis.
    * @key 20003047/p88/abs1 -/
def inkognitoBedingung88 (tag : Datum) (minderjaehrig uebereinstimmenderAntrag : Bool) (p : Berechtigter88) : Option Ausgang :=
  nurGeltend 88 1 tag
    (if !minderjaehrig then .nichtGeregelt
     else if !uebereinstimmenderAntrag then .ausgeschlossen
     else match p with
       | .zustimmungsberechtigt | .anhoerungsberechtigt => .besteht
       | .kinderUndJugendhilfetraeger => .ausgeschlossen
       | .sonstige => .nichtGeregelt)

/-- **§ 88 Abs 2:** Sind dem Verzichtenden die Verhältnisse des Annehmenden allgemein zu beschreiben? Auf sein Verlangen.
    * @key 20003047/p88/abs2 -/
def beschreibungPflicht88 (hatVerzichtet verlangt : Bool) : Ausgang := if hatVerzichtet && verlangt then .besteht else .nichtGeregelt

/-- **§ 88 Abs 3:** Darf diese Ausfertigung dem Verzichtenden zugestellt werden? Sie darf weder Namen noch Wohnort des Annehmenden erkennen lassen.
    * @key 20003047/p88/abs3 -/
def ausfertigungOhneHinweis88 (hinweisAufName hinweisAufWohnort : Bool) : Bool := !hinweisAufName && !hinweisAufWohnort

/-- Die Folge der Bedingung (§ 88 Abs 4). -/
inductive Folge88 where
  /-- Der Antrag ist abzuweisen. -/
  | abweisen
  /-- Die übrigen Voraussetzungen sind zu prüfen. -/
  | weitereVoraussetzungen
  deriving DecidableEq, Repr

/-- **§ 88 Abs 4:** Tritt die Bedingung (der Verzicht) nicht ein, ist der Antrag abzuweisen.
    * @key 20003047/p88/abs4 -/
def folge88 (bedingungEingetreten : Bool) : Folge88 := if bedingungEingetreten then .weitereVoraussetzungen else .abweisen

/-- Der Inhalt des Bewilligungsbeschlusses (§ 89 Abs 1), über § 39 hinaus. -/
structure Bewilligung89 where
  ausspruchBewilligung : Bool
  /-- Eine Einwilligung in das Erlöschen der Rechtsbeziehungen zu einem leiblichen Elternteil liegt vor. -/
  einwilligungInErloeschen : Bool
  ausspruchErloeschenMitZeitpunkt : Bool
  personenangaben : Bool
  tagDesWirksamwerdens : Bool
  /-- Ein Antrag auf sonstige Angaben für ausländische Personenstandsbehörden liegt vor. -/
  antragSonstigeAngaben : Bool
  sonstigeAngaben : Bool

/-- **§ 89 Abs 1:** Enthält der Beschluss, was er zu enthalten hat? Das Erlöschen nur bei Einwilligung, sonstige Angaben nur auf Antrag.
    * @key 20003047/p89/abs1 -/
def bewilligungVollstaendig89 (b : Bewilligung89) : Bool :=
  b.ausspruchBewilligung && (!b.einwilligungInErloeschen || b.ausspruchErloeschenMitZeitpunkt) && b.personenangaben && b.tagDesWirksamwerdens &&
    (!b.antragSonstigeAngaben || b.sonstigeAngaben)

/-- **§ 89 Abs 2:** Ist die Bescheinigung nach dem Haager Übereinkommen über internationale Adoption aufzunehmen (samt Äußerung des Amts der Landesregierung)? Im Anwendungsbereich des Übereinkommens (Eingabe); seit 12. Jänner 2013.
    * @key 20003047/p89/abs2
    * @key 20003047/p207i/abs1 -/
def haagerBescheinigung89 (tag : Datum) (imAnwendungsbereich : Wertung) : Option Ausgang :=
  nurGeltend 89 2 tag (match imAnwendungsbereich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 89 Abs 1 Z 4 mit § 192 Abs 1 Satz 2 ABGB:** Ist der im Beschluss genannte Tag des Wirksamwerdens richtig? Der Tag der vertraglichen Willenseinigung, nicht der der Bewilligung. -/
def wirksamkeitstagRichtig89 (angegeben vertragsTag : Datum) : Bool := angegeben == vertragsTag

/-- Wer stirbt. -/
inductive Vertragsteil where
  | annehmender
  | wahlkind
  deriving DecidableEq, Repr

/-- **§ 192 Abs 1 Satz 3 ABGB:** Hindert der Tod nach der Willenseinigung die Bewilligung? Für den Annehmenden nicht; für das Wahlkind sagt der Satz nichts, ebenso für einen Tod am selben oder an einem früheren Tag. -/
def todHindertBewilligung (wer : Vertragsteil) (todTag vertragsTag : Tag) : Ausgang :=
  if todTag ≤ vertragsTag then .nichtGeregelt
  else match wer with | .annehmender => .ausgeschlossen | .wahlkind => .nichtGeregelt

/-- Wer angehört werden soll (§ 90 Abs 1). -/
inductive Anzuhoerender where
  | minderjaehrigesKind
  | kinderUndJugendhilfetraeger
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 90 Abs 1:** Ist vor der Bewilligung zu hören? Bei einem minderjährigen Wahlkind dieses (sinngemäß § 105) und der Kinder- und Jugendhilfeträger. Vor dem 26. April 2017 ohne Ergebnis.
    * @key 20003047/p90/abs1 -/
def anhoerung90 (tag : Datum) (minderjaehrigesWahlkind : Bool) (p : Anzuhoerender) : Option Ausgang :=
  nurGeltend 90 1 tag
    (if !minderjaehrigesWahlkind then .nichtGeregelt
     else match p with
       | .minderjaehrigesKind | .kinderUndJugendhilfetraeger => .besteht
       | .sonstige => .nichtGeregelt)

/-- Das Verfahren, in dem sich die Frage stellt. -/
inductive Verfahren90 where
  /-- Bewilligung der Annahme. -/
  | bewilligung
  /-- Aufhebung der Annahme (§ 91). -/
  | aufhebung
  /-- Ein anderes Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 90 Abs 2 Satz 1 und § 91:** Ist ein Abänderungsantrag zulässig? Im Adoptions- und im Aufhebungsverfahren nicht; sonst nach § 72 (`Abaenderungsantrag.abaenderungStatthaft72`).
    * @key 20003047/p90/abs2/satz1 -/
def abaenderungZulaessig90 (v : Verfahren90) (sachbeschluss rechtskraeftig : Bool) (durchAnderesVerfahrenBeseitigbar : Wertung) : Ausgang :=
  match v with
  | .bewilligung | .aufhebung => .ausgeschlossen
  | .anderes => AustrianLawLean.AussStrG.Abaenderungsantrag.abaenderungStatthaft72 sachbeschluss rechtskraeftig durchAnderesVerfahrenBeseitigbar

/-- **§ 90 Abs 2 Satz 1 und § 91:** Werden Kosten ersetzt? Im Adoptions- und Aufhebungsverfahren nicht.
    * @key 20003047/p90/abs2/satz1 -/
def kostenersatz90 : Verfahren90 → Ausgang
  | .bewilligung | .aufhebung => .ausgeschlossen
  | .anderes => .nichtGeregelt

/-- Über wen die Strafregisterauskunft eingeholt wird. -/
inductive Person90 where
  | wahlelternteil
  | engesFamilienumfeld (gegebenenfalls : Wertung)
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 90 Abs 3 Satz 2:** Ist eine Strafregisterauskunft einzuholen? Bei einem minderjährigen Wahlkind über die Wahleltern und gegebenenfalls über Personen im engen Familienumfeld; seit 1. Jänner 2010 (§ 207e).
    * @key 20003047/p90/abs3/satz2
    * @key 20003047/p207e/t1/satz1 -/
def strafregisterauskunft90 (tag : Datum) (minderjaehrigesWahlkind : Bool) (p : Person90) : Option Ausgang :=
  nurGeltend 90 3 tag
    (if !minderjaehrigesWahlkind then .nichtGeregelt
     else match p with
       | .wahlelternteil => .besteht
       | .engesFamilienumfeld g => (match g with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)
       | .sonstige => .nichtGeregelt)

/-- **§ 90 Abs 3 Satz 1:** Hat das Gericht zu ermitteln, ob die Annahme dem Wohl entspricht? Bei minderjährigen Wahlkindern.
    * @key 20003047/p90/abs3/satz1 -/
def wohlErmitteln90 (tag : Datum) (minderjaehrigesWahlkind : Bool) : Option Ausgang :=
  nurGeltend 90 3 tag (if minderjaehrigesWahlkind then .besteht else .nichtGeregelt)

/-- Bestimmungen, die für die Aufhebung in Frage kommen. -/
inductive Bestimmung91 where
  | paragraf88
  | paragraf90Abs1
  | paragraf90Abs2
  | paragraf90Abs3
  deriving DecidableEq, Repr

/-- **§ 91:** Ist die Bestimmung bei der Aufhebung entsprechend anzuwenden? §§ 88 und 90 Abs 2.
    * @key 20003047/p91/t1 -/
def bestimmungBeiAufhebung91 : Bestimmung91 → Ausgang
  | .paragraf88 | .paragraf90Abs2 => .besteht
  | .paragraf90Abs1 | .paragraf90Abs3 => .nichtGeregelt

theorem ausstr_adoption_form :
    zustimmungsform86 ⟨2026, 3, 1⟩ .nein true .persoenlichVorGericht = some .besteht ∧
    zustimmungsform86 ⟨2026, 3, 1⟩ .nein true .oeffentlicheUrkunde = some .ausgeschlossen ∧
    zustimmungsform86 ⟨2026, 3, 1⟩ .ja true .beglaubigteUrkunde = some .besteht ∧
    zustimmungsform86 ⟨2026, 3, 1⟩ .nein false .beglaubigteUrkunde = some .besteht ∧
    zustimmungsform86 ⟨2026, 3, 1⟩ .offen true .oeffentlicheUrkunde = some .offen ∧
    zustimmungsform86 ⟨2026, 3, 1⟩ .ja false .privatschrift = some .ausgeschlossen ∧
    zustimmungsform86 ⟨2005, 1, 1⟩ .nein true .persoenlichVorGericht = some .besteht ∧
    zustimmungsform86 ⟨2004, 12, 31⟩ .nein true .persoenlichVorGericht = none ∧
    vollmachtsform86 .oeffentlicheUrkunde = .besteht ∧ vollmachtsform86 .beglaubigteUrkunde = .besteht ∧ vollmachtsform86 .privatschrift = .ausgeschlossen ∧
    vollmachtsform86 .persoenlichVorGericht = .ausgeschlossen := by decide

theorem ausstr_adoption_bezeichnung_verzicht :
    bezeichnungAusreichend86 true true false = true ∧ bezeichnungAusreichend86 true false true = true ∧ bezeichnungAusreichend86 true false false = false ∧
    bezeichnungAusreichend86 false true true = false ∧ verzichtsform86 .zustimmungserklaerung .oeffentlicheUrkunde = .besteht ∧
    verzichtsform86 .zustimmungserklaerung .beglaubigteUrkunde = .ausgeschlossen ∧ verzichtsform86 .vollmacht .privatschrift = .ausgeschlossen ∧
    verzichtsform86 .zustimmungserklaerung .persoenlichVorGericht = .besteht ∧ verzichtsform86 .vollmacht .persoenlichVorGericht = .nichtGeregelt ∧
    belehrung86 true true = .besteht ∧ belehrung86 true false = .nichtGeregelt ∧ belehrung86 false true = .nichtGeregelt := by decide

theorem ausstr_adoption_widerruf :
    widerrufZulaessig87 none false 100 = .besteht ∧ widerrufZulaessig87 (some 100) false 99 = .besteht ∧ widerrufZulaessig87 (some 100) false 100 = .offen ∧
    widerrufZulaessig87 (some 100) false 101 = .ausgeschlossen ∧ widerrufZulaessig87 none true 100 = .ausgeschlossen ∧
    widerrufsform87 .schriftlich = .besteht ∧ widerrufsform87 .vorGericht = .besteht ∧ widerrufsform87 .muendlichSonst = .nichtGeregelt := by decide

theorem ausstr_adoption_widerruf_adressat :
    widerrufAdressat87 true false .gericht = .besteht ∧ widerrufAdressat87 true true .vermittelndeStelle = .besteht ∧
    widerrufAdressat87 true false .vermittelndeStelle = .ausgeschlossen ∧ widerrufAdressat87 true true .sonstige = .ausgeschlossen ∧
    widerrufAdressat87 false true .gericht = .nichtGeregelt ∧ weiterleitungspflicht87 true = .besteht ∧ weiterleitungspflicht87 false = .nichtGeregelt := by decide

theorem ausstr_adoption_verwendbar :
    zustimmungVerwendbar87 none none 100 = .besteht ∧ zustimmungVerwendbar87 (some 50) none 100 = .ausgeschlossen ∧
    zustimmungVerwendbar87 (some 50) none 49 = .besteht ∧ zustimmungVerwendbar87 (some 50) (some 60) 100 = .ausgeschlossen ∧
    zustimmungVerwendbar87 (some 60) (some 60) 100 = .offen ∧ zustimmungVerwendbar87 (some 61) (some 60) 100 = .besteht ∧
    zustimmungVerwendbar87 (some 100) none 100 = .ausgeschlossen := by decide

theorem ausstr_adoption_inkognito :
    inkognitoBedingung88 ⟨2026, 3, 1⟩ true true .zustimmungsberechtigt = some .besteht ∧
    inkognitoBedingung88 ⟨2026, 3, 1⟩ true true .anhoerungsberechtigt = some .besteht ∧
    inkognitoBedingung88 ⟨2026, 3, 1⟩ true true .kinderUndJugendhilfetraeger = some .ausgeschlossen ∧
    inkognitoBedingung88 ⟨2026, 3, 1⟩ true true .sonstige = some .nichtGeregelt ∧
    inkognitoBedingung88 ⟨2026, 3, 1⟩ true false .zustimmungsberechtigt = some .ausgeschlossen ∧
    inkognitoBedingung88 ⟨2026, 3, 1⟩ false true .zustimmungsberechtigt = some .nichtGeregelt ∧
    inkognitoBedingung88 ⟨2017, 4, 26⟩ true true .zustimmungsberechtigt = some .besteht ∧
    inkognitoBedingung88 ⟨2017, 4, 25⟩ true true .zustimmungsberechtigt = none ∧
    beschreibungPflicht88 true true = .besteht ∧ beschreibungPflicht88 true false = .nichtGeregelt ∧ beschreibungPflicht88 false true = .nichtGeregelt ∧
    ausfertigungOhneHinweis88 false false = true ∧ ausfertigungOhneHinweis88 true false = false ∧ ausfertigungOhneHinweis88 false true = false ∧
    folge88 false = .abweisen ∧ folge88 true = .weitereVoraussetzungen := by decide

/-- Ein vollständiger Bewilligungsbeschluss. -/
def musterBewilligung89 : Bewilligung89 := ⟨true, false, false, true, true, false, false⟩

theorem ausstr_adoption_beschluss :
    bewilligungVollstaendig89 musterBewilligung89 = true ∧
    bewilligungVollstaendig89 { musterBewilligung89 with einwilligungInErloeschen := true } = false ∧
    bewilligungVollstaendig89 { musterBewilligung89 with einwilligungInErloeschen := true, ausspruchErloeschenMitZeitpunkt := true } = true ∧
    bewilligungVollstaendig89 { musterBewilligung89 with antragSonstigeAngaben := true } = false ∧
    bewilligungVollstaendig89 { musterBewilligung89 with antragSonstigeAngaben := true, sonstigeAngaben := true } = true ∧
    bewilligungVollstaendig89 { musterBewilligung89 with tagDesWirksamwerdens := false } = false ∧
    bewilligungVollstaendig89 { musterBewilligung89 with personenangaben := false } = false ∧
    bewilligungVollstaendig89 { musterBewilligung89 with ausspruchBewilligung := false } = false ∧
    haagerBescheinigung89 ⟨2026, 3, 1⟩ .ja = some .besteht ∧ haagerBescheinigung89 ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧
    haagerBescheinigung89 ⟨2026, 3, 1⟩ .offen = some .offen ∧ haagerBescheinigung89 ⟨2013, 1, 11⟩ .ja = none ∧
    haagerBescheinigung89 ⟨2013, 1, 12⟩ .ja = some .besteht := by decide

theorem ausstr_adoption_wirksamkeit_und_tod :
    wirksamkeitstagRichtig89 ⟨2026, 1, 5⟩ ⟨2026, 1, 5⟩ = true ∧ wirksamkeitstagRichtig89 ⟨2026, 3, 1⟩ ⟨2026, 1, 5⟩ = false ∧
    todHindertBewilligung .annehmender 11 10 = .ausgeschlossen ∧ todHindertBewilligung .annehmender 10 10 = .nichtGeregelt ∧
    todHindertBewilligung .annehmender 9 10 = .nichtGeregelt ∧ todHindertBewilligung .wahlkind 11 10 = .nichtGeregelt := by decide

theorem ausstr_adoption_anhoerung :
    anhoerung90 ⟨2026, 3, 1⟩ true .minderjaehrigesKind = some .besteht ∧ anhoerung90 ⟨2026, 3, 1⟩ true .kinderUndJugendhilfetraeger = some .besteht ∧
    anhoerung90 ⟨2026, 3, 1⟩ true .sonstige = some .nichtGeregelt ∧ anhoerung90 ⟨2026, 3, 1⟩ false .minderjaehrigesKind = some .nichtGeregelt ∧
    anhoerung90 ⟨2017, 4, 25⟩ true .minderjaehrigesKind = none := by decide

theorem ausstr_adoption_abaenderung (b : Wertung) :
    abaenderungZulaessig90 .bewilligung true true b = .ausgeschlossen ∧ abaenderungZulaessig90 .aufhebung true true b = .ausgeschlossen ∧
    abaenderungZulaessig90 .anderes true true .nein =
      AustrianLawLean.AussStrG.Abaenderungsantrag.abaenderungStatthaft72 true true .nein ∧
    abaenderungZulaessig90 .anderes true true .nein = .besteht ∧ kostenersatz90 .bewilligung = .ausgeschlossen ∧
    kostenersatz90 .aufhebung = .ausgeschlossen ∧ kostenersatz90 .anderes = .nichtGeregelt := by
  refine ⟨rfl, rfl, rfl, ?_, rfl, rfl, rfl⟩
  decide

theorem ausstr_adoption_strafregister :
    strafregisterauskunft90 ⟨2026, 3, 1⟩ true .wahlelternteil = some .besteht ∧
    strafregisterauskunft90 ⟨2026, 3, 1⟩ true (.engesFamilienumfeld .ja) = some .besteht ∧
    strafregisterauskunft90 ⟨2026, 3, 1⟩ true (.engesFamilienumfeld .nein) = some .ausgeschlossen ∧
    strafregisterauskunft90 ⟨2026, 3, 1⟩ true (.engesFamilienumfeld .offen) = some .offen ∧
    strafregisterauskunft90 ⟨2026, 3, 1⟩ true .sonstige = some .nichtGeregelt ∧
    strafregisterauskunft90 ⟨2026, 3, 1⟩ false .wahlelternteil = some .nichtGeregelt ∧
    strafregisterauskunft90 ⟨2009, 12, 31⟩ true .wahlelternteil = none ∧ wohlErmitteln90 ⟨2010, 1, 1⟩ true = some .besteht ∧
    wohlErmitteln90 ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧ wohlErmitteln90 ⟨2009, 12, 31⟩ true = none := by decide

theorem ausstr_adoption_aufhebung :
    bestimmungBeiAufhebung91 .paragraf88 = .besteht ∧ bestimmungBeiAufhebung91 .paragraf90Abs2 = .besteht ∧
    bestimmungBeiAufhebung91 .paragraf90Abs1 = .nichtGeregelt ∧ bestimmungBeiAufhebung91 .paragraf90Abs3 = .nichtGeregelt := by decide

end AustrianLawLean.AussStrG.Adoptionsverfahren
