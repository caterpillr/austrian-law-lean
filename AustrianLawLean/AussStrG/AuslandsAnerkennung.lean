import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Rekurs
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Anerkennung ausländischer Entscheidungen über Adoption und Ehe (§§ 91a bis 91d, 97 bis 100 AußStrG)

Ob eine ausländische Entscheidung anerkannt wird, wer den Antrag stellen kann, welche Beilagen nötig sind, wer einbezogen wird, und die längere Rekursfrist. **Ab wann:**
§§ 91a bis 91d seit 1. Jänner 2010 (§ 207e), §§ 97 bis 100 seit 1. Jänner 2005 (§ 199). Die Fristen rechnet `AussStrG.Fristen` (§ 23), die Rechtzeitigkeit `AussStrG.Rekurs.rekursRechtzeitig46` mit der Sonderfrist.

**Eingetragene Partner:** Nach § 43 Abs 1 Z 2 EPG sind „§§ 93 bis 98 und 99 Außerstreitgesetz“ auf eingetragene Partner, Partnersachen oder Partnerangelegenheiten sinngemäß anzuwenden, also die
§§ 97, 98 und 99; § 100 ist in der Aufzählung nicht genannt.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 91a (`NOR40108860`), § 91b (`NOR40108862`), § 91c (`NOR40108863`),
§ 91d (`NOR40108864`), § 97 (`NOR40046725`), § 98 (`NOR40046726`), § 99 (`NOR40046727`), § 100 (`NOR40046728`). §§ 91a bis 91d gibt es vor 2010 nicht; die §§ 97 bis 100 sind seit 2005 unverändert.

EPG: Fassung RIS 23. Dezember 2026, Gesetzesnummer `20006586`: § 43 (`NOR40233249`).

Zitate:
* **§ 91a AußStrG:**
  * § 91a Abs 1 Satz 1: „Eine ausländische Entscheidung über die Annahme an Kindes statt wird in Österreich anerkannt, wenn sie rechtskräftig ist und kein Grund zur Verweigerung der Anerkennung vorliegt.“
  * § 91a Abs 1 Satz 2: „Die Anerkennung kann als Vorfrage selbständig beurteilt werden, ohne dass es eines besonderen Verfahrens bedarf.“
  * § 91a Abs 2 Satz 1: „Die Anerkennung der Entscheidung ist zu verweigern, wenn“
  * § 91a Abs 2 Z 1: „sie dem Kindeswohl oder anderen Grundwertungen der österreichischen Rechtsordnung (ordre public) offensichtlich widerspricht;“
  * § 91a Abs 2 Z 2: „das rechtliche Gehör einer der Parteien nicht gewahrt wurde, es sei denn, sie ist mit der Entscheidung offenkundig einverstanden;“
  * § 91a Abs 2 Z 3: „die Entscheidung mit einer österreichischen oder einer früheren, die Voraussetzungen für eine Anerkennung in Österreich erfüllenden Entscheidung unvereinbar ist;“
  * § 91a Abs 2 Z 4: „die erkennende Behörde bei Anwendung österreichischen Rechts international nicht zuständig gewesen wäre.“
  * § 91a Abs 3: „Die Anerkennung ist weiters jederzeit auf Antrag jeder Person zu verweigern, deren Zustimmungsrechte nach dem anzuwendenden Recht nicht gewahrt wurden, insbesondere weil sie keine Möglichkeit hatte, sich am Verfahren des Ursprungsstaats zu beteiligen.“
* **§ 91b AußStrG:**
  * § 91b Abs 1: „Die Anerkennung der Entscheidung in einem selbständigen Verfahren kann beantragen, wer ein rechtliches Interesse daran hat.“
  * § 91b Abs 2 Satz 1: „Dem Antrag sind eine Ausfertigung der Entscheidung und ein Nachweis ihrer Rechtskraft nach dem Recht des Ursprungsstaats anzuschließen.“
  * § 91b Abs 2 Satz 2: „Wenn sich eine Partei, die die Anerkennung nicht beantragt hat, in das Verfahren des Ursprungsstaats nicht eingelassen hat, ist überdies der Nachweis der Zustellung des Schriftstücks, das ihrer Einbeziehung in das Verfahren diente, oder eine Urkunde vorzulegen, aus der sich ergibt, dass diese Partei mit der ausländischen Entscheidung offenkundig einverstanden ist.“
  * § 91b Abs 3: „Das Gericht hat die Wahleltern und das Wahlkind, nicht aber sonstige am ausländischen Verfahren über die Annahme an Kindes statt beteiligte Personen in das Verfahren einzubeziehen.“
  * § 91b Abs 4 Satz 1: „Richtet sich ein Rekurs gegen eine Entscheidung erster Instanz, so beträgt die Frist für Rekurs und Rekursbeantwortung einen Monat.“
  * § 91b Abs 4 Satz 2: „Befindet sich der gewöhnliche Aufenthalt einer Partei, die die Anerkennung nicht beantragt hat, im Ausland, und stellt ein Rekurs oder eine Rekursbeantwortung ihre erste Möglichkeit dar, sich am Verfahren zu beteiligen, so beträgt die Frist für den Rekurs oder die Rekursbeantwortung für sie zwei Monate.“
* **§ 91c AußStrG:**
  * § 91c: „Die §§ 91a und 91b sind auf Anträge, mit denen die Nichtanerkennung ausländischer Entscheidungen über eine Annahme an Kindes statt geltend gemacht wird, entsprechend anzuwenden.“
* **§ 91d AußStrG:**
  * § 91d: „Die §§ 91a bis 91c sind nicht anzuwenden, soweit nach Völkerrecht Anderes bestimmt ist.“
* **§ 43 EPG:**
  * § 43 Abs 1 Z 2: „§§ 93 bis 98 und 99 Außerstreitgesetz, BGBl. I Nr. 111/2003;“
* **§ 97 AußStrG:**
  * § 97 Abs 1 Satz 1: „Eine ausländische Entscheidung über die Trennung ohne Auflösung des Ehebandes, die Ehescheidung oder die Ungültigerklärung einer Ehe sowie über die Feststellung des Bestehens oder Nichtbestehens einer Ehe wird in Österreich anerkannt, wenn sie rechtskräftig ist und kein Grund zur Verweigerung der Anerkennung vorliegt.“
  * § 97 Abs 1 Satz 2: „Die Anerkennung kann als Vorfrage selbständig beurteilt werden, ohne dass es eines besonderen Verfahrens bedarf.“
  * § 97 Abs 2 Satz 1: „Die Anerkennung der Entscheidung ist zu verweigern, wenn“
  * § 97 Abs 2 Z 1: „sie den Grundwertungen der österreichischen Rechtsordnung (ordre public) offensichtlich widerspricht;“
  * § 97 Abs 2 Z 2: „das rechtliche Gehör eines der Ehegatten nicht gewahrt wurde, es sei denn, er ist mit der Entscheidung offenkundig einverstanden;“
  * § 97 Abs 2 Z 3: „die Entscheidung mit einer österreichischen oder einer früheren die Voraussetzungen für eine Anerkennung in Österreich erfüllenden Entscheidung unvereinbar ist, mit der die betreffende Ehe getrennt, geschieden, für ungültig erklärt oder das Bestehen oder Nichtbestehen der Ehe festgestellt worden ist;“
  * § 97 Abs 2 Z 4: „die erkennende Behörde bei Anwendung österreichischen Rechts international nicht zuständig gewesen wäre.“
* **§ 98 AußStrG:**
  * § 98 Abs 1 Satz 1: „Die Anerkennung der Entscheidung in einem selbständigen Verfahren kann beantragen, wer ein rechtliches Interesse daran hat.“
  * § 98 Abs 1 Satz 2: „Der Staatsanwalt ist zur Antragstellung befugt, wenn die Entscheidung auf einen den §§ 21 bis 25 des Ehegesetzes vergleichbaren Nichtigkeitsgrund gegründet ist.“
  * § 98 Abs 2 Satz 1: „Dem Antrag sind eine Ausfertigung der Entscheidung und ein Nachweis ihrer Rechtskraft nach dem Recht des Ursprungsstaats anzuschließen.“
  * § 98 Abs 2 Satz 2: „Im Fall der Nichteinlassung des Antragsgegners in das Verfahren des Ursprungsstaats ist überdies der Nachweis der Zustellung des verfahrenseinleitenden Schriftstücks oder eine Urkunde vorzulegen, aus der sich ergibt, dass die säumige Partei mit der ausländischen Entscheidung offenkundig einverstanden ist.“
  * § 98 Abs 3: „Das Gericht kann den Antragsgegner auch erst durch die Zustellung der Entscheidung in das Verfahren einbeziehen.“
  * § 98 Abs 4 Satz 1: „Richtet sich ein Rekurs gegen eine Entscheidung erster Instanz, so beträgt die Frist für Rekurs und Rekursbeantwortung einen Monat.“
  * § 98 Abs 4 Satz 2: „Befindet sich der gewöhnliche Aufenthalt des Antragsgegners im Ausland und stellt ein Rekurs oder eine Rekursbeantwortung seine erste Möglichkeit dar, sich am Verfahren zu beteiligen, so beträgt die Frist für den Rekurs oder die Rekursbeantwortung für ihn zwei Monate.“
* **§ 99 AußStrG:**
  * § 99: „Die §§ 97 und 98 sind auf Anträge, mit denen die Nichtanerkennung ausländischer Entscheidungen über den Bestand einer Ehe geltend gemacht wird, entsprechend anzuwenden.“
* **§ 100 AußStrG:**
  * § 100: „Die §§ 97 bis 99 sind nicht anzuwenden, soweit nach Völkerrecht oder in Rechtsakten der Europäischen Gemeinschaften Anderes bestimmt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz je Paragraf, mit Text: § 91a: 1, § 91b bis § 91d: 0, § 98: 27, § 99: 2, § 100: 2 Treffer (alle geholt); § 97: 112 Treffer, davon 100
geholt, die restlichen 12 nicht gelesen. Entscheidungen vor 2005 und zu §§ 97 bis 100 des AußStrG 1854 (Inventar, Bankauskunft) sind nicht einschlägig. VfGH: keine Aufhebung
gefunden. Entscheidungstext: 2 Ob 238/13h (zu §§ 91a ff).
* § 91a, OGH **RS0129863** (`ECLI:AT:OGH0002:2014:RS0129863`, 2Ob238/13h; 8Ob28/15y; 6Ob142/18b; 2018-12-20): »Die Frage, ob eine mit Bindungswirkung ausgestattete anerkennungsfähige Entscheidung eines ausländischen Gerichts über die Vaterschaft vorliegt, ist in analoger Anwendung der §§ 91a ff AußStrG zu prüfen.« Einordnung: Analogie: die Vaterschaftsanerkennung ist nicht geregelt; im Modell nicht als Art erfasst.
* § 98, § 99, OGH **RS0143813** (`ECLI:AT:OGH0002:2026:RS0143813`, 3Ob71/26a; 2026-06-23): »Über die Anerkennung (§ 98 AußStrG) oder Nichtanerkennung (§ 99 AußStrG) der ausländischen Entscheidung kann ein selbständiges Verfahren durchgeführt werden. Mit einem Anerkennungsbeschluss im Verfahren nach § 97 Abs 1 Satz 1 iVm § 98 Abs 1 AußStrG wird – anders als bei bloßer Inzidentanerkennung – jedenfalls für die Parteien des Verfahrens sowie die Gerichte und Behörden im Anerkennungsstaat bindend über die Anerkennung oder Nichtanerkennung abgesprochen und insoweit in jedem anderen Verfahren zwischen den Parteien eine inzidente Anerkennungsentscheidung verhindert.« Einordnung: im Modell berücksichtigt in `vorfrageBeurteilbar`.
* § 97, OGH **RS0143815** (`ECLI:AT:OGH0002:2026:RS0143815`, 3Ob71/26a; 2026-06-23): »Nach § 97 Abs 1 AußStrG wird eine ausländische Entscheidung über die Ehescheidung, Trennung oder Ungültigerklärung sowie über die Feststellung des Bestehens oder Nichtbestehens einer Ehe in Österreich grundsätzlich ipso iure anerkannt, wenn sie rechtskräftig ist und kein Grund zur Verweigerung der Anerkennung vorliegt.« Einordnung: im Modell berücksichtigt in `ergebnis`: rechtskräftig und ohne Versagungsgrund gilt die Anerkennung kraft Gesetzes.
* § 97, OGH **RS0143812** (`ECLI:AT:OGH0002:2026:RS0143812`, 3Ob71/26a; 2026-06-23): »Die prozessualen Wirkungen einer Anerkennung treten mit der Rechtskraft der anzuerkennenden Entscheidung selbst ein, sofern die Voraussetzungen für die Anerkennung bereits zu diesem Zeitpunkt vorliegen, also Versagungsgründe iSd § 97 Abs 2 AußStrG nicht gegeben sind.« Einordnung: im Modell berücksichtigt in `wirkungAb`.
* § 100, OGH **RS0131452** (`ECLI:AT:OGH0002:2017:RS0131452`, 1Ob21/17w; 3Ob71/26a; 2026-06-23): »Die Brüssel IIa-VO gilt nur zwischen Mitgliedstaaten, sodass die Anerkennung von Entscheidungen, die in einem Drittstaat ergangen sind, nicht unter das Unionsrecht fällt.« Einordnung: im Modell als Eingabe ‚anderes bestimmt‘ mit Belegstelle (die EU-Verordnung wird nicht nachgebaut).
* § 97 Abs 2 Z 4, OGH **RS0131453** (`ECLI:AT:OGH0002:2017:RS0131453`, 1Ob21/17w; 2017-04-26): »Da die Brüssel IIa-VO nur im Verhältnis zu anderen Mitgliedstaaten gilt, kommt im Verfahren über die Anerkennung einer in einem Drittstaat ergangenen Entscheidung deren unmittelbare Anwendung auch bei der Prüfung, ob der Versagungsgrund nach § 97 Abs 2 Z 4 AußStrG vorliegt, nicht in Betracht.« Einordnung: gelesen: Brüssel IIa-VO nicht auf Drittstaaten anzuwenden, auch nicht für die Zuständigkeitsprüfung; Eingabe.
* § 97 Abs 2 Z 4, OGH **RS0002369** (`ECLI:AT:OGH0002:1986:RS0002369`, 3Ob107/86; 1Ob21/04a; 7Ob199/06z; 3Ob229/06g; 8Ob18/08t; 2Ob238/13h; 7Ob142/15f; 1Ob21/17w; 6Ob7/20b; 6Ob11/22v; 8Ob112/22m; 3Ob71/26a; 2026-06-23): »Ist die "österreichische Jurisdiktionsformel" anzuwenden, wird die Zuständigkeit der Behörden des Erststaates unter Anwendung des österreichischen Rechts geprüft; wird von Österreich nicht die ausschließliche inländische Gerichtsbarkeit beansprucht, ist zu prüfen, ob irgendeine Gerichtsbehörde des anderen Staates, also nicht unbedingt das erkennende Gericht, nach irgendeinem österreichischen Zuständigkeitstatbestand abstrakt zuständig geworden wäre. Es kommt nicht darauf an, ob die Klage bei einer Gerichtsbehörde des anderen Staates nach dessen Recht anhängig gemacht werden konnte.« Einordnung: im Modell als Wertung ‚unzuständig bei Anwendung österreichischen Rechts‘: die Prüfung fragt nach irgendeinem Zuständigkeitstatbestand.
* § 97 Abs 2 Z 2, OGH **RS0131454** (`ECLI:AT:OGH0002:2017:RS0131454`, 1Ob21/17w; 8Ob7/22w; 2Ob122/25t; 2025-07-29): »Bei dem Versagungsgrund des § 97 Abs 2 Z 2 AußStrG handelt es sich um eine besondere Ausprägung des verfahrensrechtlichen ordre public. Es geht um die Wahrung des rechtlichen Gehörs, also um Entscheidungen, die in einem Verfahren ohne Beteiligung des Gegners ergangen sind. Anders als Art 15 Abs 1 lit b Brüssel II-VO bzw nunmehr Art 22 lit b Brüssel IIa-VO stellt § 97 Abs 2 Z 2 AußStrG seinem Wortlaut nach aber nicht auf die Zustellung des verfahrenseinleitenden Schriftsatzes oder eines gleichwertigen Schriftstücks ab, sondern knüpft die Versagung ganz allgemein daran, dass das rechtliche Gehör eines der Ehegatten nicht gewahrt wurde. Liegt ein Zustellmangel vor, kann das rechtliche Gehör der Partei auch durch tatsächliches Zukommen des maßgeblichen Schriftstücks gewahrt sein, sofern sichergestellt ist, dass sie zumindest die Möglichkeit gehabt hatte, ihre Rechte im Verfahren vor dem Gericht des Erststaats effektiv wahrzunehmen.« Einordnung: im Modell als Wertung ‚rechtliches Gehör gewahrt‘: ein Zustellmangel allein verneint sie nicht.
* § 97 Abs 2 Z 2, OGH **RS0120123** (`ECLI:AT:OGH0002:2005:RS0120123`, 7Ob61/05d; 10Ob91/08t; 3Ob121/13k; 2017-04-26): »Verletzung des rechtlichen Gehörs einer Partei iSd § 97 Abs 2 AußStrG 2005 bei Bestellung eines Kurators ohne Vorliegen der gesetzlichen Voraussetzungen.« Einordnung: Anwendungsfall (Kurator ohne Voraussetzungen): in der Wertung ‚Gehör gewahrt‘ enthalten.
* § 97, OGH **RS0121413** (`ECLI:AT:OGH0002:2006:RS0121413`, 7Ob199/06z; 1Ob75/25y; 2025-05-27): »Wird in der ausländischen Entscheidung neben dem Scheidungsausspruch noch über andere (vermögensrechtliche Angelegenheiten) entschieden, so kann der Scheidungsausspruch allein nach § 97 AußStrG anerkannt werden, wenn keine Versagungsgründe vorliegen.« Einordnung: gelesen: der Scheidungsausspruch kann allein anerkannt werden; die Nebenansprüche entscheidet das Modell nicht.
* § 97, OGH **RS0121191** (`ECLI:AT:OGH0002:2006:RS0121191`, 6Ob189/06x; 1Ob138/09i; 6Ob69/11g; 1Ob75/25y; 3Ob60/26h; 2026-04-29): »Der Begriff der „Entscheidung" im Sinne des § 97 AußStrG ist weit auszulegen und nicht auf konstitutive Entscheidungen einer ausländischen Behörde über die Auflösung beziehungsweise den Bestand einer Ehe einzuschränken. Vielmehr reicht aus, dass das Gericht an der Ehescheidung - wenngleich nur durch Abhaltung eines Schlichtungsverfahrens oder durch Registrierung der Scheidung - mitgewirkt hat.« Einordnung: gelesen: ‚Entscheidung‘ ist weit auszulegen (Mitwirkung des Gerichts durch Schlichtung oder Registrierung genügt); ob eine Entscheidung vorliegt, ist Eingabe (`ergebnis`, `Lage.entscheidung`).
* § 97 Abs 2 Z 1, OGH **RS0121192** (`ECLI:AT:OGH0002:2006:RS0121192`, 6Ob189/06x; 3Ob130/07z; 7Ob10/08h; 2019-11-27): »Wenn nach § 18 Abs 1 Z 1 iVm § 20 Abs 1 IPRG österreichisches Sachrecht anzuwenden ist, kann eine Ehe nur durch Entscheidung eines Gerichtes geschieden werden, sodass ausländische Privatscheidungen nicht wirksam sind. Anderes würde nur dann gelten, wenn nach dem von § 20 IPRG berufenen Recht eine derartige Privatscheidung vorgesehen ist und diese überdies nicht dem inländischen ordre public widerspricht. Da das österreichische Recht eine Scheidung durch Rechtsgeschäft nicht kennt, ist die in Pakistan in Form des talaq ausgesprochene Ehescheidung unwirksam. Außerdem widerspricht die einseitige Verstoßung der Ehefrau durch den Ehemann nach islamischem Recht (talaq) dem inländischen ordre public.« Einordnung: gelesen (Privatscheidung bei anwendbarem österreichischem Recht); das anzuwendende Recht prüft das Modell nicht.
* § 98, OGH **RS0009195** (`ECLI:AT:OGH0002:1971:RS0009195`, 1Ob311/71; 5Ob36/72; 6Ob219/74; 8Ob47/75; 2Ob92/75; 1Ob337/75; 8Ob40/76; 2Ob202/76 (2Ob203/76); 7Ob689/77; 1Ob712/77; 7Ob512/78; 7Ob530/78; 7Ob610/78; 8Ob132/79 (8Ob133/79); 1Ob547/80; 4Ob353/80 (4Ob354/80); 1Ob583/81; 1Ob601/82; 5Ob527/83 (5Ob528/83); 6Ob585/84; 2Ob56/85; 3Ob587/86; 5Ob2008/96x; 1Ob2095/96m; 2Ob80/99z; 7Ob112/00x; 3Ob92/00a; 1Ob16/01m; 9Ob106/01f; 6Ob7/02a; 6Ob30/03k; 6Ob171/02v; 8Ob54/03d; 6Ob17/04z; 3Ob229/07h; 8Ob18/08t; 5Ob41/09d; 6Ob96/11b; 6Ob199/12a; 3Ob189/12h; 4Ob85/13y; 3Ob25/14v; 3Ob79/15m; 1Ob226/15i; 7Ob143/16d; 4Ob47/18t; 6Ob234/23i; 9Ob40/24h; 3Ob71/26a; 2Ob46/26t; 8Ob64/26h; 2026-11-24): »Die österr Verfahrensvorschriften enthalten keine Bestimmungen, die die Anwendung ausländischen Verfahrensrechtes ermöglichen; es sind daher von österr Gerichten nur inländische Verfahrensvorschriften anzuwenden.« Einordnung: nicht einschlägig für die Anerkennung: österreichische Verfahrensvorschriften.

## Spannungen

**Wortlautfragen.**
* § 91d nennt nur ‚Völkerrecht‘, § 100 auch Rechtsakte der Europäischen Gemeinschaften. Lesart: Bestimmt Unionsrecht in Adoptionssachen etwas anderes, geht es wegen seines Anwendungsvorrangs vor;
  das folgt nicht aus § 91d und gilt unabhängig von ihm. Ob es eine solche Bestimmung gibt, ist Eingabe.
* § 91b Abs 1 und § 98 Abs 1 geben das Antragsrecht dem, ‚der ein rechtliches Interesse daran hat‘. Lesart: ohne Interesse kein Antragsrecht.

## Befunde

* **Ausländische Entscheidungen gelten ohne Verfahren, wenn kein Versagungsgrund besteht (`ausstr_anerkennung_grundfall`).**
* **Die Rekursfrist ist ein Monat, für die im Ausland lebende Gegnerin mit erster Beteiligungsmöglichkeit zwei (`ausstr_anerkennung_rekursfrist`).**
* **Nur bei Adoptionen kann jeder wegen verletzter Zustimmungsrechte jederzeit die Versagung verlangen (`ausstr_anerkennung_zustimmungsrechte`).**

## Annahmen

* ‚offensichtlich‘, ‚offenkundig‘, der ordre public, das Kindeswohl und die Zuständigkeit nach österreichischem Recht sind Wertungen.
* Ob Völkerrecht oder EU-Recht etwas anderes bestimmen, ist Eingabe mit Belegstelle. Ist das offen, ist auch das Ergebnis offen: Die andere Regel könnte andere Voraussetzungen haben.

## Nicht modelliert

* Die Verfahren nach Völkerrecht und EU-Verordnungen selbst (Verordnung (EU) 2019/1111, Haager Übereinkommen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91a bis 91d, 97 bis 100 AußStrG, OGH RS0143813, RS0143815, RS0131452 (Anerkennung ausländischer Adoptions- und Eheentscheidungen, Rekursfrist) | `ausstr_anerkennung_grundfall`, `ausstr_anerkennung_rekursfrist`, `ausstr_anerkennung_vorrang`

namespace AustrianLawLean.AussStrG.AuslandsAnerkennung

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (nurAb inkrafttreten fassungAb91a)
open AustrianLawLean.AussStrG.Fristen (monatsfrist23)

/-- Worüber die ausländische Entscheidung ergangen ist. -/
inductive Art where
  /-- Annahme an Kindes statt (§§ 91a bis 91d). -/
  | adoption
  /-- Bestand einer Ehe: Trennung ohne Auflösung, Scheidung, Ungültigerklärung, Feststellung (§§ 97 bis 100). -/
  | ehe
  deriving DecidableEq, Repr

/-- Ab wann die Bestimmungen für diese Art gelten (§§ 199, 207e).
    * @key 20003047/p207e/t1/satz1 -/
def beginn : Art → Datum
  | .adoption => fassungAb91a
  | .ehe => inkrafttreten

/-- Die Eingabe zum Vorrang: ob Völkerrecht oder Unionsrecht etwas anderes bestimmt, und die Belegstelle. -/
structure Vorrang where
  andersBestimmt : Wertung
  belegstelle : String
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen zur ausländischen Entscheidung. -/
structure Lage where
  /-- Es liegt eine ‚Entscheidung‘ vor (weit auszulegen, RS0121191). -/
  entscheidung : Wertung
  rechtskraeftig : Wertung
  /-- Widerspricht offensichtlich dem ordre public. -/
  ordrePublicWiderspruch : Wertung
  /-- Widerspricht offensichtlich dem Kindeswohl (nur Adoption). -/
  kindeswohlWiderspruch : Wertung
  /-- Das rechtliche Gehör (einer Partei, eines Ehegatten) wurde gewahrt. -/
  gehoerGewahrt : Wertung
  /-- Diese Person ist mit der Entscheidung offenkundig einverstanden. -/
  offenkundigEinverstanden : Wertung
  /-- Unvereinbar mit einer österreichischen oder früheren anerkennungsfähigen Entscheidung (bei Ehen: über dieselbe Ehe). -/
  unvereinbar : Wertung
  /-- Die Behörde wäre bei Anwendung österreichischen Rechts international nicht zuständig gewesen. -/
  unzustaendigNachOesterreichischemRecht : Wertung
  /-- Eine Person, deren Zustimmungsrechte verletzt sein sollen, hat die Versagung beantragt (§ 91a Abs 3, nur Adoption). -/
  zustimmungsberechtigterBeantragtVersagung : Bool
  /-- Die Zustimmungsrechte dieser Person wurden nach dem anzuwendenden Recht nicht gewahrt. -/
  zustimmungsrechtNichtGewahrt : Wertung

/-- Die Gründe, die Anerkennung zu verweigern (§ 91a Abs 2 und 3, § 97 Abs 2). -/
inductive Grund where
  | ordrePublic
  | gehoer
  | unvereinbarkeit
  | unzustaendigkeit
  /-- § 91a Abs 3, nur Adoption und nur auf Antrag. -/
  | zustimmungsrechte
  deriving DecidableEq, Repr

/-- **§ 91a Abs 2 und 3, § 97 Abs 2:** Liegt dieser Grund vor? Adoption: Z 1 auch Widerspruch zum Kindeswohl, dazu auf Antrag verletzte Zustimmungsrechte; das Gehör nur, wenn keine offenkundige Zustimmung.
    * @key 20003047/p91a/abs2
    * @key 20003047/p91a/abs3
    * @key 20003047/p97/abs2 -/
def grundLiegtVor (a : Art) (l : Lage) : Grund → Wertung
  | .ordrePublic => match a with
    | .adoption => Wertung.oder l.kindeswohlWiderspruch l.ordrePublicWiderspruch
    | .ehe => l.ordrePublicWiderspruch
  | .gehoer => Wertung.und (Wertung.nicht l.gehoerGewahrt) (Wertung.nicht l.offenkundigEinverstanden)
  | .unvereinbarkeit => l.unvereinbar
  | .unzustaendigkeit => l.unzustaendigNachOesterreichischemRecht
  | .zustimmungsrechte => match a with
    | .adoption => Wertung.und (Wertung.ofBool l.zustimmungsberechtigterBeantragtVersagung) l.zustimmungsrechtNichtGewahrt
    | .ehe => .nein

/-- Die Gründe in der Reihenfolge des Gesetzes. -/
def alleGruende : List Grund := [.ordrePublic, .gehoer, .unvereinbarkeit, .unzustaendigkeit, .zustimmungsrechte]

/-- **§ 91a Abs 2 und 3, § 97 Abs 2:** Ist die Anerkennung zu verweigern? Sobald ein Grund vorliegt. -/
def verweigern (a : Art) (l : Lage) : Wertung :=
  alleGruende.foldl (fun w g => Wertung.oder w (grundLiegtVor a l g)) .nein

/-- Das Ergebnis der Prüfung. -/
inductive Ergebnis where
  | anerkannt
  /-- Nicht anerkannt, mit den feststehenden Gründen (leer: nicht rechtskräftig oder keine Entscheidung). -/
  | nichtAnerkannt (gruende : List Grund)
  | offen
  /-- Die Bestimmungen sind nicht anzuwenden; maßgeblich ist die genannte Regel. -/
  | andereRegel (belegstelle : String)
  deriving DecidableEq, Repr

/-- **§ 91a Abs 1, § 97 Abs 1 (mit §§ 91d, 100):** Wird die Entscheidung anerkannt? Rechtskräftig und ohne Versagungsgrund, ohne besonderes Verfahren. Bestimmt Völkerrecht (§§ 91d, 100) oder, wegen
    seines Anwendungsvorrangs, Unionsrecht etwas anderes, sind diese Bestimmungen nicht anzuwenden; ist das offen, ist es auch das Ergebnis. Vor dem Beginn der Bestimmungen ‚none‘.
    * @key 20003047/p91a/abs1/satz1
    * @key 20003047/p97/abs1/satz1
    * @key 20003047/p91d/t1
    * @key 20003047/p100/t1 -/
def ergebnis (a : Art) (tag : Datum) (l : Lage) (v : Vorrang) : Option Ergebnis :=
  nurAb (beginn a) tag
    (match v.andersBestimmt with
     | .ja => .andereRegel v.belegstelle
     | .offen => .offen
     | .nein =>
       let gruende := alleGruende.filter (fun g => decide (grundLiegtVor a l g = .ja))
       match Wertung.und (Wertung.und l.entscheidung l.rechtskraeftig) (Wertung.nicht (verweigern a l)) with
       | .nein => .nichtAnerkannt gruende
       | .ja => .anerkannt
       | .offen => .offen)

/-- Die Art des Antrags. -/
inductive Antragsart where
  | anerkennung
  /-- Antrag, die Nichtanerkennung auszusprechen (§§ 91c, 99). -/
  | nichtanerkennung
  deriving DecidableEq, Repr

/-- **§§ 91c, 99:** Hat der Antrag Erfolg? Der Antrag auf Nichtanerkennung hat Erfolg, wenn die Entscheidung nicht anerkannt wird; §§ 91a, 91b bzw. 97, 98 gelten entsprechend.
    * @key 20003047/p91c/t1
    * @key 20003047/p99/t1 -/
def antragErfolg (antrag : Antragsart) : Ergebnis → Wertung
  | .anerkannt => match antrag with | .anerkennung => .ja | .nichtanerkennung => .nein
  | .nichtAnerkannt _ => match antrag with | .anerkennung => .nein | .nichtanerkennung => .ja
  | .offen | .andereRegel _ => .offen

/-- **§ 91a Abs 1 Satz 2, § 97 Abs 1 Satz 2 (RS0143813):** Darf die Anerkennung als Vorfrage selbst beurteilt werden? Ja, außer ein selbständiges Anerkennungsverfahren zwischen den Parteien ist schon entschieden
    (für Ehen RS0143813; für Adoptionen dann offen).
    * @key 20003047/p91a/abs1/satz2
    * @key 20003047/p97/abs1/satz2 -/
def vorfrageBeurteilbar (a : Art) (schonZwischenDenParteienEntschieden : Bool) : Ausgang :=
  if !schonZwischenDenParteienEntschieden then .besteht
  else match a with | .ehe => .ausgeschlossen | .adoption => .offen

/-- **RS0143812:** Ab wann wirkt die anerkannte Entscheidung? Mit ihrer Rechtskraft im Ursprungsstaat, wenn die Voraussetzungen da schon vorlagen (Eingabe als Ergebnis für diesen Zeitpunkt). -/
def wirkungAb (e : Ergebnis) (rechtskraftImUrsprungsstaat : Datum) : Option Datum :=
  match e with
  | .anerkannt => some rechtskraftImUrsprungsstaat
  | _ => none

/-- **§ 91a Abs 3:** Ist die Anerkennung auf Antrag zu verweigern, weil Zustimmungsrechte nicht gewahrt wurden? Nur bei Adoptionen, auf Antrag jeder Person, deren Rechte verletzt sind, und jederzeit. Ohne Antrag und für Ehen
    sagt der Absatz nichts.
    * @key 20003047/p91a/abs3 -/
def verweigerungWegenZustimmung (a : Art) (antragDieserPerson : Bool) (zustimmungsrechtNichtGewahrt : Wertung) : Ausgang :=
  match a with
  | .ehe => .nichtGeregelt
  | .adoption =>
    if !antragDieserPerson then .nichtGeregelt
    else match zustimmungsrechtNichtGewahrt with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen

/-- Die Person, die den selbständigen Antrag stellt. -/
structure Antragsteller98 where
  rechtlichesInteresse : Wertung
  istStaatsanwalt : Bool
  /-- Die Entscheidung stützt sich auf einen den §§ 21 bis 25 EheG vergleichbaren Nichtigkeitsgrund. -/
  nichtigkeitsgrundVergleichbar : Wertung

/-- **§ 91b Abs 1, § 98 Abs 1:** Ist die Person antragsbefugt? Wer ein rechtliches Interesse hat; bei Ehen auch der Staatsanwalt bei vergleichbarem Nichtigkeitsgrund.
    * @key 20003047/p91b/abs1
    * @key 20003047/p98/abs1/satz1
    * @key 20003047/p98/abs1/satz2 -/
def antragsbefugt (a : Art) (s : Antragsteller98) : Ausgang :=
  let w := match a with
    | .adoption => s.rechtlichesInteresse
    | .ehe => Wertung.oder s.rechtlichesInteresse (Wertung.und (Wertung.ofBool s.istStaatsanwalt) s.nichtigkeitsgrundVergleichbar)
  match w with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen

/-- Die Beilagen des Antrags. -/
structure Beilagen where
  ausfertigung : Bool
  rechtskraftNachweis : Bool
  zustellNachweis : Bool
  urkundeUeberEinverstaendnis : Bool

/-- **§ 91b Abs 2, § 98 Abs 2:** Liegen die Beilagen vor? Ausfertigung und Rechtskraftnachweis; hat sich die Gegnerin im Ursprungsstaat nicht eingelassen, dazu Zustellnachweis oder Urkunde über das offenkundige Einverständnis.
    * @key 20003047/p91b/abs2/satz1
    * @key 20003047/p91b/abs2/satz2
    * @key 20003047/p98/abs2/satz1
    * @key 20003047/p98/abs2/satz2 -/
def beilagenVollstaendig (nichtEingelasseneGegnerin : Bool) (b : Beilagen) : Bool :=
  b.ausfertigung && b.rechtskraftNachweis && (!nichtEingelasseneGegnerin || b.zustellNachweis || b.urkundeUeberEinverstaendnis)

/-- Wer in das Verfahren einbezogen werden soll. -/
inductive Person91b where
  | wahlelternteil
  | wahlkind
  | sonstigeAmAuslandsverfahrenBeteiligte
  deriving DecidableEq, Repr

/-- **§ 91b Abs 3:** Ist die Person in das Anerkennungsverfahren über eine Adoption einzubeziehen? Wahleltern und Wahlkind ja, sonstige Beteiligte des ausländischen Verfahrens nicht.
    * @key 20003047/p91b/abs3 -/
def einbeziehen91b : Person91b → Ausgang
  | .wahlelternteil | .wahlkind => .besteht
  | .sonstigeAmAuslandsverfahrenBeteiligte => .ausgeschlossen

/-- **§ 98 Abs 3:** Darf das Gericht den Antragsgegner erst durch die Zustellung der Entscheidung einbeziehen? Ja (ein ‚kann‘); früher darf es auch.
    * @key 20003047/p98/abs3 -/
def einbeziehungErstDurchZustellung98 (a : Art) : Ausgang :=
  match a with | .ehe => .besteht | .adoption => .nichtGeregelt

/-- Die Lage der Partei für die Rekursfrist. -/
structure Rekurslage where
  /-- Sie hat den Antrag (auf Anerkennung oder Nichtanerkennung) gestellt. -/
  hatBeantragt : Bool
  gewoehnlicherAufenthaltImAusland : Bool
  /-- Der Rekurs oder die Rekursbeantwortung ist ihre erste Möglichkeit, sich am Verfahren zu beteiligen. -/
  ersteBeteiligungsmoeglichkeit : Wertung

/-- **§ 91b Abs 4 Satz 2, § 98 Abs 4 Satz 2:** Bekommt diese Partei zwei Monate? Nur, wer den Antrag nicht gestellt hat, im Ausland lebt und hier erstmals beteiligt sein kann.
    * @key 20003047/p91b/abs4/satz2
    * @key 20003047/p98/abs4/satz2 -/
def zweiMonate (l : Rekurslage) : Wertung :=
  Wertung.und (Wertung.ofBool (!l.hatBeantragt && l.gewoehnlicherAufenthaltImAusland)) l.ersteBeteiligungsmoeglichkeit

/-- **§ 91b Abs 4, § 98 Abs 4:** Die Frist für Rekurs und Rekursbeantwortung gegen die Entscheidung erster Instanz, ab der Zustellung an diese Partei: ein Monat, bei `zweiMonate` zwei (ist das offen, liegt
    das Ende dazwischen). ‚none‘: Entscheidung vor dem Beginn der Bestimmungen. Sie ersetzt die vierzehn Tage von `Rekurs.rekursfristEnde46`.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key 20003047/p91b/abs4/satz1
    * @key 20003047/p98/abs4/satz1 -/
def rekursfristAnerkennung (k : Fristkalender) (a : Art) (entscheidungAm zustellung : Datum) (l : Rekurslage) : Option Ende :=
  nurAb (beginn a) entscheidungAm
    (match zweiMonate l with
     | .nein => .am (letzterTag (fun a => monatsfrist23 k (Datum.ofTag a) 1) zustellung.toTag)
     | .ja => .am (letzterTag (fun a => monatsfrist23 k (Datum.ofTag a) 2) zustellung.toTag)
     | .offen => .offen (letzterTag (fun a => monatsfrist23 k (Datum.ofTag a) 1) zustellung.toTag) (letzterTag (fun a => monatsfrist23 k (Datum.ofTag a) 2) zustellung.toTag))

/-- **§ 91b Abs 4, § 98 Abs 4 mit § 46 Abs 1 und § 23:** Ist Rekurs oder Rekursbeantwortung rechtzeitig (Postlauf, `Rekurs.rekursRechtzeitig46` mit der Sonderfrist)? `zustellung` ist die an diese Partei
    (für die Beantwortung die der Gleichschrift). Ist das Fristende offen und hängt das Ergebnis davon ab, offen; ebenso vor dem Beginn der Bestimmungen. -/
def rechtzeitigAnerkennung (k : Fristkalender) (a : Art) (entscheidungAm zustellung : Datum) (l : Rekurslage) (aufgabe einlangen : Tag) (anZustaendigesGerichtAdressiert : Bool) : Wertung :=
  let pruefen (ende : Tag) : Wertung :=
    AustrianLawLean.AussStrG.Rekurs.rekursRechtzeitig46 k (.endet ende) zustellung.toTag aufgabe einlangen anZustaendigesGerichtAdressiert
  match rekursfristAnerkennung k a entscheidungAm zustellung l with
  | some (.am e) => pruefen e
  | some (.offen frueh spaet) => if pruefen frueh = pruefen spaet then pruefen frueh else .offen
  | none => .offen

/-- **Die eine Funktion für die Rekursfrist mit Sonderfrist:** Ohne Anerkennungsverfahren die vierzehn Tage des § 46 Abs 1, sonst die Sonderfrist des § 91b Abs 4 bzw. § 98 Abs 4. -/
def rekursfrist (k : Fristkalender) (entscheidungAm zustellung : Datum) : Option (Art × Rekurslage) → Option Ende
  | none => some (.am (AustrianLawLean.AussStrG.Rekurs.rekursfristEnde46 k zustellung.toTag))
  | some (a, l) => rekursfristAnerkennung k a entscheidungAm zustellung l

/-- Eine unbedenkliche Entscheidung. -/
def musterLage : Lage := ⟨.ja, .ja, .nein, .nein, .ja, .nein, .nein, .nein, false, .nein⟩

/-- Kein Vorrang anderer Regeln. -/
def keinVorrang : Vorrang := ⟨.nein, ""⟩

theorem ausstr_anerkennung_grundfall :
    ergebnis .ehe ⟨2026, 3, 1⟩ musterLage keinVorrang = some .anerkannt ∧ ergebnis .adoption ⟨2026, 3, 1⟩ musterLage keinVorrang = some .anerkannt ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with rechtskraeftig := .nein } keinVorrang = some (.nichtAnerkannt []) ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with entscheidung := .nein } keinVorrang = some (.nichtAnerkannt []) ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with rechtskraeftig := .offen } keinVorrang = some .offen ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with entscheidung := .offen } keinVorrang = some .offen ∧
    ergebnis .ehe ⟨2004, 12, 31⟩ musterLage keinVorrang = none ∧ ergebnis .ehe ⟨2005, 1, 1⟩ musterLage keinVorrang = some .anerkannt ∧
    ergebnis .adoption ⟨2009, 12, 31⟩ musterLage keinVorrang = none ∧ ergebnis .adoption ⟨2010, 1, 1⟩ musterLage keinVorrang = some .anerkannt := by decide

theorem ausstr_anerkennung_gruende :
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with ordrePublicWiderspruch := .ja } keinVorrang = some (.nichtAnerkannt [.ordrePublic]) ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with gehoerGewahrt := .nein } keinVorrang = some (.nichtAnerkannt [.gehoer]) ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with gehoerGewahrt := .nein, offenkundigEinverstanden := .ja } keinVorrang = some .anerkannt ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with unvereinbar := .ja } keinVorrang = some (.nichtAnerkannt [.unvereinbarkeit]) ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with unzustaendigNachOesterreichischemRecht := .ja } keinVorrang = some (.nichtAnerkannt [.unzustaendigkeit]) ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with unvereinbar := .offen } keinVorrang = some .offen ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with unvereinbar := .offen, ordrePublicWiderspruch := .ja } keinVorrang = some (.nichtAnerkannt [.ordrePublic]) := by decide

/-- Der Widerspruch zum Kindeswohl zählt nur bei der Adoption. -/
theorem ausstr_anerkennung_kindeswohl_nur_adoption :
    ergebnis .adoption ⟨2026, 3, 1⟩ { musterLage with kindeswohlWiderspruch := .ja } keinVorrang = some (.nichtAnerkannt [.ordrePublic]) ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with kindeswohlWiderspruch := .ja } keinVorrang = some .anerkannt := by decide

theorem ausstr_anerkennung_vorrang :
    ergebnis .ehe ⟨2026, 3, 1⟩ musterLage ⟨.ja, "VO (EU) 2019/1111"⟩ = some (.andereRegel "VO (EU) 2019/1111") ∧
    ergebnis .adoption ⟨2026, 3, 1⟩ musterLage ⟨.ja, "Haager Übereinkommen"⟩ = some (.andereRegel "Haager Übereinkommen") ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ musterLage ⟨.offen, "x"⟩ = some .offen ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with rechtskraeftig := .nein } ⟨.offen, "x"⟩ = some .offen ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with ordrePublicWiderspruch := .ja } ⟨.offen, "x"⟩ = some .offen ∧
    ergebnis .adoption ⟨2026, 3, 1⟩ musterLage ⟨.nein, "x"⟩ = some .anerkannt := by decide

/-- § 91a Abs 3: Nur auf Antrag und nur bei Adoptionen; dann ist die Anerkennung zu verweigern. -/
theorem ausstr_anerkennung_zustimmungsgrund :
    ergebnis .adoption ⟨2026, 3, 1⟩ { musterLage with zustimmungsberechtigterBeantragtVersagung := true, zustimmungsrechtNichtGewahrt := .ja } keinVorrang
      = some (.nichtAnerkannt [.zustimmungsrechte]) ∧
    ergebnis .adoption ⟨2026, 3, 1⟩ { musterLage with zustimmungsberechtigterBeantragtVersagung := true, zustimmungsrechtNichtGewahrt := .offen } keinVorrang = some .offen ∧
    ergebnis .adoption ⟨2026, 3, 1⟩ { musterLage with zustimmungsberechtigterBeantragtVersagung := false, zustimmungsrechtNichtGewahrt := .ja } keinVorrang = some .anerkannt ∧
    ergebnis .ehe ⟨2026, 3, 1⟩ { musterLage with zustimmungsberechtigterBeantragtVersagung := true, zustimmungsrechtNichtGewahrt := .ja } keinVorrang = some .anerkannt := by decide

theorem ausstr_anerkennung_antragsart :
    antragErfolg .anerkennung .anerkannt = .ja ∧ antragErfolg .nichtanerkennung .anerkannt = .nein ∧
    antragErfolg .anerkennung (.nichtAnerkannt [.gehoer]) = .nein ∧ antragErfolg .nichtanerkennung (.nichtAnerkannt [.gehoer]) = .ja ∧
    antragErfolg .anerkennung .offen = .offen ∧ antragErfolg .nichtanerkennung (.andereRegel "x") = .offen := by decide

theorem ausstr_anerkennung_vorfrage :
    vorfrageBeurteilbar .ehe false = .besteht ∧ vorfrageBeurteilbar .adoption false = .besteht ∧ vorfrageBeurteilbar .ehe true = .ausgeschlossen ∧
    vorfrageBeurteilbar .adoption true = .offen ∧ wirkungAb .anerkannt ⟨2020, 5, 5⟩ = some ⟨2020, 5, 5⟩ ∧ wirkungAb .offen ⟨2020, 5, 5⟩ = none ∧
    wirkungAb (.nichtAnerkannt []) ⟨2020, 5, 5⟩ = none := by decide

theorem ausstr_anerkennung_zustimmungsrechte :
    verweigerungWegenZustimmung .adoption true .ja = .besteht ∧ verweigerungWegenZustimmung .adoption true .nein = .nichtGeregelt ∧
    verweigerungWegenZustimmung .adoption true .offen = .offen ∧ verweigerungWegenZustimmung .adoption false .ja = .nichtGeregelt ∧
    verweigerungWegenZustimmung .ehe true .ja = .nichtGeregelt := by decide

theorem ausstr_anerkennung_befugnis :
    antragsbefugt .adoption ⟨.ja, false, .nein⟩ = .besteht ∧ antragsbefugt .adoption ⟨.nein, true, .ja⟩ = .ausgeschlossen ∧
    antragsbefugt .ehe ⟨.nein, true, .ja⟩ = .besteht ∧ antragsbefugt .ehe ⟨.nein, false, .ja⟩ = .ausgeschlossen ∧
    antragsbefugt .ehe ⟨.nein, true, .nein⟩ = .ausgeschlossen ∧ antragsbefugt .ehe ⟨.offen, false, .nein⟩ = .offen := by decide

theorem ausstr_anerkennung_beilagen :
    beilagenVollstaendig false ⟨true, true, false, false⟩ = true ∧ beilagenVollstaendig true ⟨true, true, false, false⟩ = false ∧
    beilagenVollstaendig true ⟨true, true, true, false⟩ = true ∧ beilagenVollstaendig true ⟨true, true, false, true⟩ = true ∧
    beilagenVollstaendig false ⟨false, true, false, false⟩ = false ∧ beilagenVollstaendig false ⟨true, false, false, false⟩ = false := by decide

theorem ausstr_anerkennung_einbeziehung :
    einbeziehen91b .wahlelternteil = .besteht ∧ einbeziehen91b .wahlkind = .besteht ∧
    einbeziehen91b .sonstigeAmAuslandsverfahrenBeteiligte = .ausgeschlossen ∧ einbeziehungErstDurchZustellung98 .ehe = .besteht ∧
    einbeziehungErstDurchZustellung98 .adoption = .nichtGeregelt := by decide

/-- Zustellung am 10. April 2026: die im Ausland lebende Gegnerin hat bis 10. Juni, sonst läuft die Frist am 11. Mai ab (der 10. Mai 2026 ist ein Sonntag). Vierzehn Tage des allgemeinen Rekurses enden schon am 24. April. -/
theorem ausstr_anerkennung_rekursfrist :
    rekursfristAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, true, .ja⟩ = some (.am (tagNr 2026 6 10)) ∧
    rekursfristAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨true, true, .ja⟩ = some (.am (tagNr 2026 5 11)) ∧
    rekursfristAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, false, .ja⟩ = some (.am (tagNr 2026 5 11)) ∧
    rekursfristAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, true, .nein⟩ = some (.am (tagNr 2026 5 11)) ∧
    rekursfristAnerkennung kalender2026 .adoption ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, true, .offen⟩ = some (.offen (tagNr 2026 5 11) (tagNr 2026 6 10)) ∧
    rekursfristAnerkennung kalender2026 .adoption ⟨2009, 12, 31⟩ ⟨2026, 4, 10⟩ ⟨false, true, .ja⟩ = none ∧
    rekursfrist kalender2026 ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ none = some (.am (tagNr 2026 4 24)) := by decide

/-- Zustellung am 10. April 2026, Partei im Ausland, erste Beteiligung offen: Einlangen am 11. Mai ist sicher rechtzeitig, Aufgabe am 12. Mai offen, nach dem 10. Juni nicht. -/
theorem ausstr_anerkennung_rechtzeitig :
    rechtzeitigAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, true, .offen⟩ (tagNr 2026 5 8) (tagNr 2026 5 11) true = .ja ∧
    rechtzeitigAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, true, .offen⟩ (tagNr 2026 5 12) (tagNr 2026 5 13) true = .offen ∧
    rechtzeitigAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, true, .ja⟩ (tagNr 2026 6 11) (tagNr 2026 6 11) true = .nein ∧
    rechtzeitigAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, false, .ja⟩ (tagNr 2026 5 8) (tagNr 2026 5 13) false = .nein ∧
    rechtzeitigAnerkennung kalender2026 .ehe ⟨2026, 4, 1⟩ ⟨2026, 4, 10⟩ ⟨false, false, .ja⟩ (tagNr 2026 5 8) (tagNr 2026 5 13) true = .offen ∧
    rechtzeitigAnerkennung kalender2026 .ehe ⟨2004, 12, 31⟩ ⟨2026, 4, 10⟩ ⟨false, true, .ja⟩ (tagNr 2026 5 1) (tagNr 2026 5 1) true = .offen := by decide

theorem ausstr_anerkennung_rekursfrist_wie_46 (k : Fristkalender) (e z : Datum) :
    rekursfrist k e z none = some (.am (AustrianLawLean.AussStrG.Rekurs.rekursfristEnde46 k z.toTag)) ∧
    rekursfrist k e z (some (.ehe, ⟨true, false, .nein⟩)) = rekursfristAnerkennung k .ehe e z ⟨true, false, .nein⟩ := ⟨rfl, rfl⟩

/-- **Frühjahr 2020:** Zustellung am 2. 3., ein Monat: neu ab 1. 5., rechnerisches Ende am Pfingstmontag, letzter Tag 2. 6.; einen Tag später verspätet. -/
theorem anerkennung_rekursfrist_fruehjahr2020 :
    rekursfristAnerkennung (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .ehe (⟨2020, 3, 1⟩ : AustrianLawLean.Grundlagen.Datum) (⟨2020, 3, 2⟩ : AustrianLawLean.Grundlagen.Datum) ⟨false, true, .nein⟩ = some (.am (AustrianLawLean.AVG.Fristen.tagNr 2020 6 2)) ∧
    rechtzeitigAnerkennung (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .ehe (⟨2020, 3, 1⟩ : AustrianLawLean.Grundlagen.Datum) (⟨2020, 3, 2⟩ : AustrianLawLean.Grundlagen.Datum) ⟨false, true, .nein⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 6 2) (AustrianLawLean.AVG.Fristen.tagNr 2020 6 2) true = .ja ∧
    rechtzeitigAnerkennung (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .ehe (⟨2020, 3, 1⟩ : AustrianLawLean.Grundlagen.Datum) (⟨2020, 3, 2⟩ : AustrianLawLean.Grundlagen.Datum) ⟨false, true, .nein⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 6 3) (AustrianLawLean.AVG.Fristen.tagNr 2020 6 3) true = .nein := by decide +kernel

end AustrianLawLean.AussStrG.AuslandsAnerkennung
