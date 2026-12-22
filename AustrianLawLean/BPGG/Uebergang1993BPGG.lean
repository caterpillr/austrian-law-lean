import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsrecht zum Inkrafttreten des BPGG am 1. Juli 1993 (§§ 38 bis 43 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 38 (`NOR12107033`), § 39 (`NOR12107034`), § 40 (`NOR12107035`), § 41 (`NOR12107036`), § 42 (`NOR12107037`), § 43 (`NOR12110290`).

Das Modul erfasst den 9. Abschnitt (Übergangsrecht) des BPGG: die Überleitung der bisherigen pflegebezogenen Leistungen in die Stufe 2 (§ 38), die Einstellung und Anrechnung (§ 39), Erhöhungsanträge bis Ende 1993 (§ 40), den Ersatz zu Unrecht bezogener Leistungen (§ 41), den Anspruchsübergang auf Kostenträger (§ 42) und die am 1. Juli 1993 laufenden Verfahren (§ 43). Die Stichtage sind der 30. Juni 1993 (letzter Tag des bisherigen Rechts) und der 1. Juli 1993 (Beginn des BPGG, Art 3 Z 1; siehe `AustrianLawLean.BPGG.InkrafttretenBPGG`). Das Modul liefert zugleich die Bausteine, die die späteren Übergangsbestimmungen (§§ 46 bis 48g) wiederverwenden: `Anordnung` (die Norm ordnet an, ordnet nicht an, offen), `Beginn`, `verfahrensstand` und `bisherigeBestimmungen` (‚am Stichtag noch nicht rechtskräftig abgeschlossen‘, ‚für die Zeit bis zum Tag vor dem Stichtag die bis dahin geltenden Bestimmungen‘). Der Ausgleich nach § 44 steht in `AustrianLawLean.BPGG.AusgleichBPGG`.

Das Modul formalisiert nur die Anordnungen der Übergangsnormen. Was für Zeitpunkte ab dem Stichtag gilt, bestimmen die allgemeinen Regeln (Inkrafttreten, Fassung des BPGG), nicht diese Normen; dafür gibt es den Ausgang ‚nicht angeordnet‘, der nie ‚verneint‘ heißt. Die Normen des § 3, auf die § 38 und § 43 verweisen, sind Gegenstand von Modulen anderer Pakete und werden hier nur im Text genannt (Paket 1: Anspruchsberechtigung, Anrechnung und Ruhen, Anspruchsübergang). § 7 (Anrechnung), § 13 (Anspruchsübergang) und § 25 (Verfahren) sind dort modelliert.

Zitate:
* **§ 38 BPGG:**
  * § 38 Abs 1 Satz 1: „Personen, denen zum 30. Juni 1993 ein Hilflosenzuschuß, eine Hilflosenzulage oder ein Pflegegeld nach den im § 3 angeführten Normen rechtskräftig zuerkannt ist ( … bisherige pflegebezogene Leistung … ) und die zum anspruchsberechtigten Personenkreis gemäß § 3 zählen, ist von Amts wegen mit Wirkung vom 1. Juli 1993 nach den Vorschriften dieses Bundesgesetzes ein Pflegegeld in Höhe der Stufe 2 zu gewähren.“
  * § 38 Abs 1 Satz 2: „Diesen Personen gilt ein Pflegegeld in Höhe der Stufe 2 als rechtskräftig zuerkannt.“
  * § 38 Abs 1 Satz 3: „Werden bis 30. Juni 1994 Anträge auf Erhöhung dieses Pflegegeldes eingebracht, ist § 25 Abs. 2 nicht anzuwenden.“
  * § 38 Abs 2 Satz 1: „Bei Zusammentreffen mehrerer Ansprüche auf Pflegegeld gemäß Abs. 1 gelten die Bestimmungen des § 6.“
  * § 38 Abs 2 Satz 2: „Bei Zusammentreffen von mehreren Ansprüchen auf pflegebezogene Leistungen, für deren Auszahlung bisher nur ein Entscheidungsträger zuständig war, obliegt diesem auch die Gewährung des Pflegegeldes.“
* **§ 39 BPGG:**
  * § 39 Abs 1: „Die bisherigen pflegebezogenen Geldleistungen gelten mit 30. Juni 1993 als rechtskräftig eingestellt.“
  * § 39 Abs 2: „Wenn solche Geldleistungen noch für Zeiträume nach dem 30. Juni 1993 ausbezahlt werden, sind diese auf das Pflegegeld anzurechnen.“
* **§ 40 BPGG:**
  * § 40 Abs 1: „Bringen Bezieher bisheriger pflegebezogener Leistungen bis 31. Dezember 1993 einen Antrag auf Erhöhung des Pflegegeldes ein, kann das höhere Pflegegeld ab Vorliegen der Voraussetzungen – frühestens ab 1. Juli 1993 – geleistet werden.“
  * § 40 Abs 2: „Die Entscheidung in Verfahren nach Abs. 1 hat ohne neuerliche ärztliche Untersuchung zu erfolgen, wenn durch die aktenkundigen Tatsachen und die in früheren Verfahren eingeholten Gutachten der Sachverhalt ausreichend geklärt ist.“
* **§ 41 BPGG:**
  * § 41: „Für den Ersatz zu Unrecht bezogener bisheriger pflegebezogener Geldleistungen, die sich auf Zeiträume vor dem 1. Juli 1993 beziehen, gelten die jeweiligen Bestimmungen der im § 3 genannten Normen in der bis zum 30. Juni 1993 geltenden Fassung.“
* **§ 42 BPGG:**
  * § 42: „§ 13 Abs. 2 ist nicht anwendbar, wenn zum 30. Juni 1993 der Anspruch auf die bisherige pflegebezogene Leistung auf einen Kostenträger übergegangen ist; in diesen Fällen bezieht sich dieser Anspruchsübergang ab 1. Juli 1993 auf das Pflegegeld.“
* **§ 43 BPGG:**
  * § 43 Abs 1 Satz 1: „Die am 1. Juli 1993 noch nicht rechtskräftig abgeschlossenen Verfahren betreffend bisherige pflegebezogene Leistungen sind nach den bisherigen Verfahrensvorschriften zu Ende zu führen, wenn das Datum der ersten erstinstanzlichen Entscheidung einer Verwaltungsbehörde vor dem 1. Juli 1993 liegt.“
  * § 43 Abs 1 Satz 2: „Wird die erste derartige Entscheidung nach dem 30. Juni 1993 gefällt, gelten die Verfahrensvorschriften dieses Bundesgesetzes.“
  * § 43 Abs 2 Satz 1: „Allen am 1. Juli 1993 noch nicht rechtskräftig abgeschlossenen Verfahren sind für die Zeit bis zum 30. Juni 1993 die bis zu diesem Zeitpunkt jeweils für die Beurteilung des Anspruches geltenden Bestimmungen der im § 3 genannten Normen zugrunde zu legen; § 38 Abs. 1 erster Satz und Abs. 2 gelten sinngemäß.“
  * § 43 Abs 2 Satz 2: „Dies gilt auch für gerichtliche Verfahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 38 (11 Treffer, davon 10 gespeichert und hier gelesen; der elfte wurde nicht abgerufen), § 39 (6 Treffer), § 40 (0 Treffer), § 41 (0 Treffer), § 42 (0 Treffer), § 43 (1 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter der Norm ‚BPGG §40‘ usw. nichts verzeichnet ist. Rechtssätze im Wortlaut:
* § 38, OGH **RS0123144** (`ECLI:AT:OGH0002:2007:RS0123144`, 10ObS150/07t; 10ObS32/10v; 10ObS81/10z; 10ObS152/10s; 10ObS124/12a; 10ObS107/13b; 10ObS146/13p; 10ObS184/13a; 10ObS81/14f; 10ObS32/15a; 10ObS59/15x; 10ObS165/16m; 10ObS78/17v; 10ObS53/19w; 10ObS145/25h; 10ObS79/26d; 2026-08-25): »Eine Entziehung oder eine Neubemessung (Erhöhung oder Herabsetzung) des Pflegegeldanspruches setzt im Regelfall eine wesentliche Veränderung des Zustandsbildes des Pflegebedürftigen und in dessen Folge eine Änderung im Umfang des Pflegebedarfs voraus, die die Gewährung einer anderen Pflegegeldstufe erforderlich macht. Es sind auch die Änderungen im Pflegebedarf, der für das Ausmaß der Pflegegeldstufe maßgeblich ist, zueinander in Beziehung zu setzen, um daraus ableiten zu können, ob eine wesentliche Änderung eingetreten ist. Es bedarf daher im sozialgerichtlichen Verfahren neuerlich - unabhängig von den im Zuerkennungsverfahren allenfalls getroffenen Feststellungen - der Feststellung der im Zukerkennungszeitpunkt wesentlichen Tatsachen.«
  * Einordnung: Allgemeiner Satz zur Neubemessung nach der Zuerkennung; betrifft spätere Veränderungen (§ 9 Abs 2) und nicht die Überleitung nach § 38. Nicht modelliert; bei der Neubemessung des übergeleiteten Pflegegeldes gilt er.
* § 38, OGH **RS0106704** (`ECLI:AT:OGH0002:1996:RS0106704`, 10ObS2351/96z; 10ObS95/02x; 10ObS103/03z; 10ObS195/03d; 10ObS43/04b; 10ObS188/04a; 10ObS50/15y; 10ObS59/15x; 10ObS62/15p; 10ObS41/15z; 10ObS111/15v; 10ObS60/15v; 10ObS131/16m; 10ObS149/16h; 10ObS165/16m; 10ObS31/18h; 10ObS42/18a; 10ObS65/18h; 10ObS40/20k; 10ObS144/21f; 10ObS76/21f; 10ObS27/23b; 10ObS119/23g; 10Obs82/24t; 10ObS112/24d; 10ObS115/24w; 10ObS7/25i; 10ObS30/25x; 10ObS102/25k; 10ObS79/26d; 2026-08-25): »Haben die objektiven Grundlagen für eine Leistungszuerkennung keine wesentliche Änderung erfahren, so steht die Rechtskraft der Gewährungsentscheidung der Entziehung entgegen; an einer solchen Änderung fehlt es regelmäßig dann, wenn bestimmte Leistungsvoraussetzungen (hier: im Zusammenhang mit der die Pflegegeldgewährung auslösenden Blindheit des Anspruchswerbers) gar nie vorhanden waren. Hier ist Rechtssicherheit vor Rechtmäßigkeit zu reihen (so schon 10 ObS 20/92 = SSV-NF 6/17 mit zahlreichen weiteren Hinweisen aus Judikatur und Literatur).«
  * Einordnung: Rechtskraft steht der Entziehung entgegen, wenn die objektiven Grundlagen keine wesentliche Änderung erfahren haben. Betrifft die Entziehung nach § 9, nicht § 38; hier nicht modelliert.
* § 38, OGH **RS0061709** (`ECLI:AT:OGH0002:1995:RS0061709`, 10ObS93/95; 10ObS2418/96b; 10ObS2351/96z; 10ObS453/97h; 10ObS278/98z; 10ObS341/98i; 10ObS381/98x; 10ObS333/98p; 10ObS387/98d; 10ObS218/99b; 10ObS326/99k; 10ObS280/00z; 10ObS213/01y; 10ObS95/02x; 10ObS103/03z; 10ObS43/04b; 10ObS28/05y; 10ObS173/06y; 10ObS32/10v; 10ObS81/10z; 10ObS59/15x; 10ObS45/16i; 10ObS165/16m; 10ObS78/17v; 10ObS43/22d; 10ObS119/23g; 10ObS79/26d; 2026-08-25): »Ob ein (rechtskräftig zuerkanntes) Pflegegeld zu entziehen oder neu zu bemessen ist, richtet sich ausschließlich nach § 9 Abs 2 BPGG.«
  * Einordnung: Verweist für die Entziehung und Neubemessung ausschließlich auf § 9 Abs 2; kein Inhalt zu § 38 selbst, hier nicht modelliert.
* § 38, OGH **RS0061689** (`ECLI:AT:OGH0002:1995:RS0061689`, 10ObS93/95; 10ObS2418/96b; 10ObS2351/96z; 10ObS2207/96y; 10ObS278/98z; 10ObS333/98p; 10ObS103/01x; 10ObS166/01m; 10ObS165/16m; 10ObS137/22b; 2023-07-24): »Die Entziehung setzt den Wegfall einer Voraussetzungen für die Gewährung von Pflegegeld voraus. Eine Voraussetzung für die Gewährung von Pflegegeld fällt insbesondere dann weg, wenn die bisher berechtigte Person ihren gewöhnlichen Aufenthalt nicht mehr im Inland hat, wenn ihr keine Grundleistung mehr gebührt (§ 3 Abs 1 BPGG) oder ihr Pflegebedarf infolge einer Änderung der tatsächlichen Verhältnisse durchschnittlich nicht mehr als fünfzig Stunden monatlich beträgt (§ 4 Abs 1 und Abs 2 leg cit).«
  * Einordnung: Wegfall einer Voraussetzung als Entziehungsgrund (§ 9 Abs 2, § 3 Abs 1, § 4 Abs 1 und 2); nicht modelliert.
* § 38, OGH **RS0061678** (`ECLI:AT:OGH0002:1995:RS0061678`, 10ObS93/95; 10ObS2418/96b; 10ObS2351/96z; 10ObS453/97h; 10ObS278/98z; 10ObS165/16m; 2017-01-24): »Im Hinblick auf die gesetzliche Vermutung des § 38 Abs 1 Satz 2 BPGG, nach denen den im ersten Satz dieses Absatzes genannten Personen ein Pflegegeld in Höhe der Stufe 2 als rechtskräftig zuerkannt gilt, und den Umstand, dass das Pflegegeld in dieser Höhe von Amts wegen mit Wirkung vom 1.7.1993 grundsätzlich ohne Prüfung des Einzelfalles zu gewähren ist, ist davon auszugehen, dass damals auf Grund einer körperlichen, geistigen oder psychischen Behinderung oder einer Sinnesbehinderung ein ständiger Betreuungsbedarf und Hilfsbedarf (Pflegebedarf) im Sinne des § 4 Abs 1 BPGG von durchschnittlich mehr als fünfundsiebzig Stunden monatlich bestand. Eine solche Person ist so zu behandeln, als wenn ihr auf dieser Entscheidungsgrundlage mit Bescheid oder Urteil ab 1.7.1993 Pflegegeld in Höhe der Stufe 2 zuerkannt worden wäre. Liegt der ständige Pflegebedarf in der Folge durchschnittlich nicht mehr über fünfzig Stunden monatlich, dann ist eine der zum 1.7.1993 fingierten Voraussetzungen für die Gewährung des Pflegegeldes nachträglich weggefallen und das Pflegegeld nach § 9 Abs 2 leg cit zu entziehen.«
  * Einordnung: Bestätigt die gesetzliche Vermutung des § 38 Abs 1 Satz 2 (Stufe 2 gilt als rechtskräftig zuerkannt, grundsätzlich ohne Prüfung des Einzelfalls) und folgert daraus eine Annahme über den Pflegebedarf zur Zeit der Überleitung; das Modell bildet nur die Fiktion ab (`giltAlsZuerkannt`), nicht die Folgerung über den damaligen Pflegebedarf.
* § 38, OGH **RS0061704** (`ECLI:AT:OGH0002:1995:RS0061704`, 10ObS93/95; 10ObS2418/96b; 10ObS453/97h; 10ObS165/16m; 2017-01-24): »Aus den Übergangsbestimmungen der §§ 38 Abs 1 und 39 Abs 1 BPGG ergibt sich, dass den davon betroffenen Personen ab 1.7.1993 anstelle des als rechtskräftig eingestellt geltenden Hilflosenzuschusses ein Pflegegeld in Höhe der Stufe 2 als rechtskräftig zuerkannt gilt.«
  * Einordnung: Aus § 38 Abs 1 und § 39 Abs 1 folgt: Ab 1. Juli 1993 gilt anstelle des als eingestellt geltenden Hilflosenzuschusses die Stufe 2 als zuerkannt. Das Modell folgt dem (`bisherigeLeistungEingestellt` ab 1. Juli 1993, `ueberleitung`).
* § 38, OGH **RS0061577** (`ECLI:AT:OGH0002:1995:RS0061577`, 10ObS93/95; 10ObS2418/96b; 1996-11-26): »Bei Gewährung eines Pflegegeldes nach § 38 Abs 1 BPGG bedarf es aus Gründen der Verwaltungsentlastung und Raschheit grundsätzlich keiner Prüfung des konkreten Einzelfalles.«
  * Einordnung: Keine Prüfung des konkreten Einzelfalls bei der Gewährung nach § 38 Abs 1. Das Modell hat dafür keinen Parameter zum Pflegebedarf (`ueberleitung` fragt nur Rechtsgrundlage, Rechtskraft, Personenkreis und Anhängigkeit am 1. Juli 1993).
* § 38, OGH **RS0061700** (`ECLI:AT:OGH0002:1995:RS0061700`, 10ObS93/95; 10ObS2418/96b; 1996-11-26): »Für die Überleitung rechtskräftiger Leistungstitel gemäß § 38 Abs 1 BPGG ist kein Bescheid erforderlich.«
  * Einordnung: Für die Überleitung ist kein Bescheid erforderlich. `ueberleitung` hat deshalb keinen Bescheid-Parameter.
* § 38, OGH **RS0106706** (`ECLI:AT:OGH0002:1996:RS0106706`, 10ObS2351/96z; 1996-10-22): »Es besteht keine Norm, die pflegebezogene Leistungen nach Landesrecht auf Bundespflegegeld überleitet. (Hier: Der Kläger bezog zum maßgeblichen Stichtag 30.6.1993 eine Erwerbsunfähigkeitspension nach dem BSVG und eine Blindenbeihilfe nach dem Salzburger BlindenbeihilfenG 1966).«
  * Einordnung: Landesrechtliche Leistungen werden nicht übergeleitet; als `Rechtsgrundlage.ausschliesslichLandesrecht` modelliert, Ergebnis `nichtErfasst`. Der Rechtssatz sagt nur, dass es keine Norm der Überleitung gibt; ob die Person nach den allgemeinen Regeln einen Anspruch hat, sagt er nicht (deshalb `nichtErfasst`, nicht ‚kein Anspruch‘).
* § 38, OGH **RS0106367** (`ECLI:AT:OGH0002:1996:RS0106367`, 10ObS2197/96b; 1996-07-30): »Wurde einer Person Hilflosenzulage zum Stichtag 30.6.1993 nicht nach einer der im § 3 BPGG angeführten Normen, sondern ausschließlich nach den in Art VI Abs 1 oö PGG angeführten landesgesetzlichen Bestimmungen rechtskräftig zuerkannt, so ist für sie nicht die Übergangsregelung der Bundesbestimmung des § 38 BPGG, sondern der Landesbestimmung des Art VI Abs 1 oö PGG maßgeblich.«
  * Einordnung: Maßgeblich ist bei ausschließlich landesgesetzlicher Zuerkennung die Landesbestimmung (Oberösterreich), nicht § 38; wie RS0106706 modelliert.
* § 39, OGH **RS0123144** (`ECLI:AT:OGH0002:2007:RS0123144`, 10ObS150/07t; 10ObS32/10v; 10ObS81/10z; 10ObS152/10s; 10ObS124/12a; 10ObS107/13b; 10ObS146/13p; 10ObS184/13a; 10ObS81/14f; 10ObS32/15a; 10ObS59/15x; 10ObS165/16m; 10ObS78/17v; 10ObS53/19w; 10ObS145/25h; 10ObS79/26d; 2026-08-25): »Eine Entziehung oder eine Neubemessung (Erhöhung oder Herabsetzung) des Pflegegeldanspruches setzt im Regelfall eine wesentliche Veränderung des Zustandsbildes des Pflegebedürftigen und in dessen Folge eine Änderung im Umfang des Pflegebedarfs voraus, die die Gewährung einer anderen Pflegegeldstufe erforderlich macht. Es sind auch die Änderungen im Pflegebedarf, der für das Ausmaß der Pflegegeldstufe maßgeblich ist, zueinander in Beziehung zu setzen, um daraus ableiten zu können, ob eine wesentliche Änderung eingetreten ist. Es bedarf daher im sozialgerichtlichen Verfahren neuerlich - unabhängig von den im Zuerkennungsverfahren allenfalls getroffenen Feststellungen - der Feststellung der im Zukerkennungszeitpunkt wesentlichen Tatsachen.«
  * Einordnung: Wie bei § 38: allgemein zur Neubemessung, hier nicht modelliert.
* § 39, OGH **RS0106704** (`ECLI:AT:OGH0002:1996:RS0106704`, 10ObS2351/96z; 10ObS95/02x; 10ObS103/03z; 10ObS195/03d; 10ObS43/04b; 10ObS188/04a; 10ObS50/15y; 10ObS59/15x; 10ObS62/15p; 10ObS41/15z; 10ObS111/15v; 10ObS60/15v; 10ObS131/16m; 10ObS149/16h; 10ObS165/16m; 10ObS31/18h; 10ObS42/18a; 10ObS65/18h; 10ObS40/20k; 10ObS144/21f; 10ObS76/21f; 10ObS27/23b; 10ObS119/23g; 10Obs82/24t; 10ObS112/24d; 10ObS115/24w; 10ObS7/25i; 10ObS30/25x; 10ObS102/25k; 10ObS79/26d; 2026-08-25): »Haben die objektiven Grundlagen für eine Leistungszuerkennung keine wesentliche Änderung erfahren, so steht die Rechtskraft der Gewährungsentscheidung der Entziehung entgegen; an einer solchen Änderung fehlt es regelmäßig dann, wenn bestimmte Leistungsvoraussetzungen (hier: im Zusammenhang mit der die Pflegegeldgewährung auslösenden Blindheit des Anspruchswerbers) gar nie vorhanden waren. Hier ist Rechtssicherheit vor Rechtmäßigkeit zu reihen (so schon 10 ObS 20/92 = SSV-NF 6/17 mit zahlreichen weiteren Hinweisen aus Judikatur und Literatur).«
  * Einordnung: Wie bei § 38: Rechtskraft und Entziehung, hier nicht modelliert.
* § 39, OGH **RS0061709** (`ECLI:AT:OGH0002:1995:RS0061709`, 10ObS93/95; 10ObS2418/96b; 10ObS2351/96z; 10ObS453/97h; 10ObS278/98z; 10ObS341/98i; 10ObS381/98x; 10ObS333/98p; 10ObS387/98d; 10ObS218/99b; 10ObS326/99k; 10ObS280/00z; 10ObS213/01y; 10ObS95/02x; 10ObS103/03z; 10ObS43/04b; 10ObS28/05y; 10ObS173/06y; 10ObS32/10v; 10ObS81/10z; 10ObS59/15x; 10ObS45/16i; 10ObS165/16m; 10ObS78/17v; 10ObS43/22d; 10ObS119/23g; 10ObS79/26d; 2026-08-25): »Ob ein (rechtskräftig zuerkanntes) Pflegegeld zu entziehen oder neu zu bemessen ist, richtet sich ausschließlich nach § 9 Abs 2 BPGG.«
  * Einordnung: Wie bei § 38: § 9 Abs 2, hier nicht modelliert.
* § 39, OGH **RS0061689** (`ECLI:AT:OGH0002:1995:RS0061689`, 10ObS93/95; 10ObS2418/96b; 10ObS2351/96z; 10ObS2207/96y; 10ObS278/98z; 10ObS333/98p; 10ObS103/01x; 10ObS166/01m; 10ObS165/16m; 10ObS137/22b; 2023-07-24): »Die Entziehung setzt den Wegfall einer Voraussetzungen für die Gewährung von Pflegegeld voraus. Eine Voraussetzung für die Gewährung von Pflegegeld fällt insbesondere dann weg, wenn die bisher berechtigte Person ihren gewöhnlichen Aufenthalt nicht mehr im Inland hat, wenn ihr keine Grundleistung mehr gebührt (§ 3 Abs 1 BPGG) oder ihr Pflegebedarf infolge einer Änderung der tatsächlichen Verhältnisse durchschnittlich nicht mehr als fünfzig Stunden monatlich beträgt (§ 4 Abs 1 und Abs 2 leg cit).«
  * Einordnung: Wie bei § 38: Entziehungsgründe, hier nicht modelliert.
* § 39, OGH **RS0061678** (`ECLI:AT:OGH0002:1995:RS0061678`, 10ObS93/95; 10ObS2418/96b; 10ObS2351/96z; 10ObS453/97h; 10ObS278/98z; 10ObS165/16m; 2017-01-24): »Im Hinblick auf die gesetzliche Vermutung des § 38 Abs 1 Satz 2 BPGG, nach denen den im ersten Satz dieses Absatzes genannten Personen ein Pflegegeld in Höhe der Stufe 2 als rechtskräftig zuerkannt gilt, und den Umstand, dass das Pflegegeld in dieser Höhe von Amts wegen mit Wirkung vom 1.7.1993 grundsätzlich ohne Prüfung des Einzelfalles zu gewähren ist, ist davon auszugehen, dass damals auf Grund einer körperlichen, geistigen oder psychischen Behinderung oder einer Sinnesbehinderung ein ständiger Betreuungsbedarf und Hilfsbedarf (Pflegebedarf) im Sinne des § 4 Abs 1 BPGG von durchschnittlich mehr als fünfundsiebzig Stunden monatlich bestand. Eine solche Person ist so zu behandeln, als wenn ihr auf dieser Entscheidungsgrundlage mit Bescheid oder Urteil ab 1.7.1993 Pflegegeld in Höhe der Stufe 2 zuerkannt worden wäre. Liegt der ständige Pflegebedarf in der Folge durchschnittlich nicht mehr über fünfzig Stunden monatlich, dann ist eine der zum 1.7.1993 fingierten Voraussetzungen für die Gewährung des Pflegegeldes nachträglich weggefallen und das Pflegegeld nach § 9 Abs 2 leg cit zu entziehen.«
  * Einordnung: Wie bei § 38 (Fiktion der Stufe 2).
* § 39, OGH **RS0061704** (`ECLI:AT:OGH0002:1995:RS0061704`, 10ObS93/95; 10ObS2418/96b; 10ObS453/97h; 10ObS165/16m; 2017-01-24): »Aus den Übergangsbestimmungen der §§ 38 Abs 1 und 39 Abs 1 BPGG ergibt sich, dass den davon betroffenen Personen ab 1.7.1993 anstelle des als rechtskräftig eingestellt geltenden Hilflosenzuschusses ein Pflegegeld in Höhe der Stufe 2 als rechtskräftig zuerkannt gilt.«
  * Einordnung: Wie bei § 38; zu § 39 Abs 1: Die bisherige Leistung gilt ab 1. Juli 1993 als eingestellt (`bisherigeLeistungEingestellt`).
* § 43, OGH **RS0053092** (`ECLI:AT:OGH0002:1994:RS0053092`, 10ObS201/94; 10ObS32/95; 1995-03-28): »Das Inkrafttreten des BPGG ist in allen anhängigen Verfahren nach § 105 a ASVG bis zur Rechtskraft der Entscheidung zu beachten. Soweit die Sonderbestimmung des § 43 Abs 2 BPGG anzuwenden ist, sind daher auch noch im Rechtsmittelverfahren die Bestimmungen des BPGG heranzuziehen.«
  * Einordnung: Das Inkrafttreten des BPGG ist in allen anhängigen Verfahren nach § 105a ASVG bis zur Rechtskraft zu beachten; soweit § 43 Abs 2 anzuwenden ist, auch noch im Rechtsmittelverfahren. Das Modell bildet das ab: `materiellesRecht1993` kennt keine Instanzgrenze, nur den Verfahrensstand am 1. Juli 1993.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung festgestellt (für §§ 40 bis 42 ist keine Rechtsprechung abgefragt worden, die ein Auseinandergehen zeigen könnte; die gelesenen Rechtssätze zu §§ 38, 39 und 43 bestätigen den Wortlaut oder betreffen die Neubemessung nach § 9). Vier Wortlautfragen bleiben offen und stehen unter den Annahmen.

## Befunde

* **Überleitung zur Stufe 2 mit beidseitigen Grenzen (`ueberleitung_stufe2`, `ueberleitung_grenzen`):** Für § 38 Abs 1 Satz 1 muss die Zuerkennung am 30. Juni 1993 rechtskräftig gewesen sein. Über § 43 Abs 2 Satz 1 („gelten sinngemäß“, **Lesart**) erfasst das Modell auch eine später rechtskräftige Zuerkennung in einem am 1. Juli 1993 anhängigen Verfahren; bei Rechtskraft am 1. Juli 1993 oder unbekannter Anhängigkeit bleibt es offen, ein erst danach eingeleitetes Verfahren ist nicht erfasst. Ausschließlich landesgesetzliche Leistungen sind nicht erfasst (RS0106706, RS0106367).
* **Fiktion nur bei erfolgter Überleitung (`gilt_als_zuerkannt`):** Stufe 2 gilt nur dann als zuerkannt, wenn die Überleitung erfolgt ist; bei ‚nicht erfasst‘ und bei offenem Personenkreis folgt daraus nichts.
* **Anrechnung nach § 39 Abs 2 nie über dem Pflegegeld (`anrechnung_summe`):** Der angerechnete Betrag ist höchstens das Pflegegeld, und Rest plus angerechneter Betrag ergibt das Pflegegeld. Für Zeiträume bis 30. Juni 1993 wird nichts angerechnet (`anrechnung_beispiele`). Was bei einer höheren Auszahlung als dem Pflegegeld mit dem Überschuss geschieht, sagt § 39 Abs 2 nicht.
* **Erhöhungsantrag (`erhoehung_grenzen`):** Der 31. Dezember 1993 ist noch erfasst, der 1. Jänner 1994 nicht; der Beginn liegt nie vor dem 1. Juli 1993.
* **Laufende Verfahren am Stichtag (`materielles_recht_grenzen`, `rechtskraft_am_stichtag_offen`, `verfahrensrecht_grenzen`):** Ein Verfahren ohne Abschluss hat für den 30. Juni 1993 das bisherige Recht, für den 1. Juli 1993 nichts angeordnet. Fällt die Rechtskraft auf den 1. Juli selbst, hängt das Ergebnis von der Lesart ab (offen).

## Annahmen

**Annahmen:**

* **Gerichtliche Verfahren (§ 43 Abs 2 Satz 2 und die Übergangsnormen):** Die Funktionen unterscheiden nicht nach der Verfahrensart, weil die Regel für Verwaltungs- und gerichtliche Verfahren gleich lautet; `gerichtlicheVerfahren` zählt nur auf, welche Absätze das Gesetz ausdrücklich auch für gerichtliche Verfahren erstreckt (`none`: nicht geregelt). Die Sätze dazu prüfen die Aufzählung, nicht die Anwendung in den Funktionen.
* **Antragsfristen (`antragRechtzeitig`):** Die Stichtage der §§ 38 bis 43 (30. Juni 1994, 31. Dezember 1993) fallen auf Werktage; der Baustein für Anträge mit Fristverschiebung (§ 33 Abs 2 AVG, ASVG-Zweig offen, § 24 BPGG) wird von den Modulen zu §§ 48c und 48g verwendet.

* **Rechtskraft am Stichtag (§ 43 Abs 1 und 2):** ‚Am 1. Juli 1993 noch nicht rechtskräftig abgeschlossen‘ lässt offen, ob ein Verfahren, das am 1. Juli selbst rechtskräftig wird, noch erfasst ist. Das Modell entscheidet nicht und liefert `offen` (`rechtskraft_am_stichtag_offen`).
* **‚Sinngemäß‘ (§ 43 Abs 2 Satz 1):** Das Modell liest, dass in einem am 1. Juli 1993 anhängigen Verfahren eine danach rechtskräftige Zuerkennung bei bejahtem Personenkreis mit Wirkung vom 1. Juli 1993 in die Stufe 2 übergeleitet wird. Der Wortlaut sagt nicht, wie § 38 Abs 1 Satz 1 sinngemäß anzuwenden ist; § 38 Abs 2 ist nicht modelliert. Die Anhängigkeit am 1. Juli 1993 ist Eingabe.
* **‚Mit 30. Juni 1993 eingestellt‘ (§ 39 Abs 1):** Das Modell liest, dass die Leistung am 30. Juni noch besteht und ab 1. Juli als eingestellt gilt. Der Wortlaut sagt ‚mit 30. Juni‘, § 38 Abs 1 sagt ‚zum 30. Juni 1993 rechtskräftig zuerkannt‘, und RS0061704 spricht von einem Pflegegeld ‚ab 1.7.1993‘ anstelle der eingestellten Leistung.
* **‚kann ... geleistet werden‘ (§ 40 Abs 1):** Das Modell bestimmt nur den frühestmöglichen Beginn und lässt offen, ob damit ein Ermessen eingeräumt ist; das Ergebnis `Beginn.ab` ist kein Anspruch.
* **Überschuss bei der Anrechnung (§ 39 Abs 2):** Der Satz nennt keine Obergrenze; das Modell deckelt die Anrechnung mit dem Pflegegeld (kein negatives Pflegegeld) und sagt nichts zum Überschuss.
* **Tatsachen:** Rechtsgrundlage, Tag der Rechtskraft, Personenkreis (Wertung), Tag der ersten erstinstanzlichen Entscheidung und Tag der Antragstellung bringt der Aufrufer mit. Die Normen des § 3 sind hier nicht modelliert.

## Nicht modelliert

* @nicht-modelliert p38/abs2/satz1: Verweis auf § 6 (Zusammentreffen mehrerer Ansprüche auf Pflegegeld); die Rechenregel des § 6 steht in einem Modul eines anderen Pakets (Paket 1) und wird hier nicht wiederholt.
* @nicht-modelliert p38/abs2/satz2: Zuständigkeitsregel (bei Zusammentreffen mehrerer bisheriger Leistungen mit nur einem bisher zuständigen Entscheidungsträger bleibt dieser auch für das Pflegegeld zuständig); Organisationsnorm ohne Rechenregel, die Entscheidungsträger selbst stehen in einem Modul eines anderen Pakets.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul, ein gemeinsamer Lauf nach der Überarbeitung): 129 Mutanten, 114 gültig, 112 getötet, 2 überlebt, 15 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine (0 von 21). Definitionen ohne Killer: keine. Definition ohne gültigen Mutanten: `ohneNeueUntersuchung` (Umweg über eine Wertung, jeder Mutant ist ein Typfehler). Nicht mutiert (`--ohne`): `beispielKalender` (Kalender für die Beispiele).
* Überlebende (beide gleichwertig): `spaeter` mit `≤` statt `<` liefert bei gleichen Tagen denselben Tag; die Vertauschung der Argumente von `spaeter` in `hoeheresPflegegeldAb` ändert nichts, weil `spaeter` symmetrisch ist.
* Nachlauf am 22. Dezember 2026 nur für die geänderten Definitionen `ueberleitung`, `stufe2Nach`, `offenWenn` (gegen die Sätze dieses Moduls): 16 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 4 ungültig. Die Zahlen oben gelten für den Stand davor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38 bis 43 BPGG (Überleitung 1993) | `beginn_ist_folgetag`, `stichtag_grenzen`, `verfahrensstand_grenzen`, `materielles_recht_grenzen`, `rechtskraft_am_stichtag_offen`, `verfahrensrecht_grenzen`

namespace AustrianLawLean.BPGG.Uebergang1993BPGG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPGG.Pflegegeld (Stufe)
open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren nachVerfahren)

/-! ## Bausteine für alle Übergangsbestimmungen des BPGG -/

/-- Ob eine Übergangsnorm eine Rechtsfolge **anordnet**. `angeordnet`: die Norm ordnet die Folge an (etwa ‚ist nicht anzuwenden‘, ‚sind die bisherigen
Bestimmungen zugrunde zu legen‘). `nichtAngeordnet`: die Norm ordnet sie für diesen Fall nicht an; was dann gilt, bestimmen die allgemeinen Regeln (Inkrafttreten,
neue Fassung), nicht diese Norm. `offen`: Das hängt von einer noch nicht entschiedenen Wertung oder Lesart ab. `nichtAngeordnet` heißt nie ‚verneint‘. -/
inductive Anordnung where
  /-- Die Norm ordnet die Rechtsfolge an. -/
  | angeordnet
  /-- Die Norm ordnet die Rechtsfolge nicht an; die allgemeinen Regeln entscheiden. -/
  | nichtAngeordnet
  /-- Nicht entschieden (Wertung oder Lesart offen). -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Wertung als Anordnung: bejaht heißt angeordnet, verneint nicht angeordnet, offen bleibt offen. -/
def ausWertung : Wertung → Anordnung
  | .ja => .angeordnet
  | .nein => .nichtAngeordnet
  | .offen => .offen

/-- Der Beginn einer Leistung nach einer Übergangsnorm. `ab`: frühestmöglicher Beginn; `nichtAngeordnet`: die Norm bestimmt keinen Beginn; `offen`: hängt von einer
offenen Wertung ab. -/
inductive Beginn where
  /-- Die Leistung gebührt ab diesem Tag. -/
  | ab (tag : Datum)
  /-- Die Norm bestimmt keinen Beginn. -/
  | nichtAngeordnet
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Stand eines Verfahrens an einem Stichtag (‚am Stichtag noch nicht rechtskräftig abgeschlossen‘). -/
inductive Verfahrensstand where
  /-- Der Abschluss liegt vor dem Stichtag: das Verfahren war am Stichtag abgeschlossen. -/
  | abgeschlossenVorStichtag
  /-- Der Abschluss fällt auf den Stichtag selbst: ob das Verfahren ‚am‘ Stichtag noch nicht abgeschlossen war, sagt der Wortlaut nicht (Lesart offen). -/
  | amStichtagOffen
  /-- Das Verfahren war am Stichtag nicht abgeschlossen (kein Abschluss oder Abschluss nach dem Stichtag). -/
  | nichtAbgeschlossen
  deriving DecidableEq, Repr

/-- **Verfahrensstand am Stichtag**, wie ihn die Übergangsbestimmungen verwenden (‚am 1. Juli 1993 noch nicht rechtskräftig abgeschlossen‘ in § 43 Abs 1 Satz 1
und Abs 2 Satz 1; ebenso § 46 Abs 2, § 47 Abs 1, § 48 Abs 1, § 48a Abs 3, § 48b Abs 1, § 48f Abs 1, § 48g Abs 3). `abschluss` ist der Tag der Rechtskraft (oder
des Bescheids, wo das Gesetz darauf abstellt); `none`: noch nicht abgeschlossen.
@key p43/abs1/satz1
@key p43/abs2/satz1 -/
def verfahrensstand (stichtag : Datum) (abschluss : Option Datum) : Verfahrensstand :=
  match abschluss with
  | none => .nichtAbgeschlossen
  | some a =>
    if Datum.lt a stichtag then .abgeschlossenVorStichtag
    else if a = stichtag then .amStichtagOffen
    else .nichtAbgeschlossen

/-- **Bisheriges Recht für die Zeit vor dem Stichtag** (‚sind für die Zeit bis zum [Tag vor dem Stichtag] die bis zu diesem Zeitpunkt geltenden Bestimmungen zugrunde
zu legen‘): angeordnet, wenn das Verfahren am Stichtag nicht abgeschlossen war und der betrachtete Zeitpunkt vor dem Stichtag liegt. Für Zeitpunkte ab dem Stichtag
sagt die Norm nichts (`nichtAngeordnet`); dort gilt das neue Recht nach den allgemeinen Regeln.
@key p43/abs2/satz1 -/
def bisherigeBestimmungen (stichtag : Datum) (abschluss : Option Datum) (zeitpunkt : Datum) : Anordnung :=
  if Datum.lt zeitpunkt stichtag then
    match verfahrensstand stichtag abschluss with
    | .nichtAbgeschlossen => .angeordnet
    | .abgeschlossenVorStichtag => .nichtAngeordnet
    | .amStichtagOffen => .offen
  else .nichtAngeordnet

/-- ‚Auch für gerichtliche Verfahren‘: Die Übergangsnormen, die das sagen, erfassen die genannten Absätze; für andere Absätze sagt der Satz nichts. Das Ergebnis `none`
heißt ‚nicht geregelt‘, nicht ‚gilt nicht‘. -/
def gerichtlicheVerfahren (erfassteAbsaetze : List Nat) (absatz : Nat) : Option Bool :=
  if absatz ∈ erfassteAbsaetze then some true else none

/-- Das Ende einer Frist zur Antragstellung nach dem Verfahrensrecht: im AVG-Zweig verschoben nach § 33 Abs 2 AVG (Samstag, Sonntag, Feiertag; der Kalender ist Parameter), im ASVG-Zweig `none`
(offen), solange die Fristregeln der §§ 354, 358 bis 361, 362a bis 367 ASVG nicht gelesen sind (§ 24 BPGG).
@key p24/t1 -/
def antragsfristEnde (v : Verfahren) (k : AustrianLawLean.AVG.Fristen.Kalender) (ende : Datum) : Option Datum :=
  nachVerfahren v (Datum.ofTag (AustrianLawLean.AVG.Fristen.verschiebe k AustrianLawLean.AVG.Fristen.maxVerschiebung (Datum.toTag ende)))

/-- Ob ein Antrag bis zum Stichtag der Norm gestellt ist: am Stichtag selbst oder davor in jedem Verfahrensrecht rechtzeitig (die Verschiebung verlängert nur); danach nur, wenn das Verfahrensrecht die Frist
verschiebt und der Antrag bis zum verschobenen Ende gestellt ist; sonst `some false`; im ASVG-Zweig ohne gelesene Fristregeln `none` (offen). Ein Antrag nach dem verschobenen Ende ist verspätet.
@key p24/t1 -/
def antragRechtzeitig (v : Verfahren) (k : AustrianLawLean.AVG.Fristen.Kalender) (ende antrag : Datum) : Option Bool :=
  if Datum.le antrag ende then some true else (antragsfristEnde v k ende).map (fun e => Datum.le antrag e)

/-! ## Die Stichtage 1993 -/

/-- Der letzte Tag des bisherigen Rechts: 30. Juni 1993 (§ 38 Abs 1, § 39 Abs 1, § 41, § 42, § 43). -/
def letzterTagAltesRecht : Datum := ⟨1993, 6, 30⟩

/-- Der Beginn des Bundespflegegeldgesetzes: 1. Juli 1993 (Art 3 Z 1, siehe `AustrianLawLean.BPGG.InkrafttretenBPGG`). -/
def beginnNeuesRecht : Datum := ⟨1993, 7, 1⟩

/-- Der Stichtag ist der Tag nach dem letzten Tag des bisherigen Rechts (beweist: die beiden Datumsliterale sind lückenlos). -/
theorem beginn_ist_folgetag : Datum.folgetag letzterTagAltesRecht = beginnNeuesRecht := by decide

/-! ## § 38: Überleitung in die Stufe 2 -/

/-- Die Rechtsgrundlage der bisherigen pflegebezogenen Leistung: eine der im § 3 BPGG genannten Normen (Bundesrecht der Sozialversicherung und Versorgung) oder
ausschließlich Landesrecht (RS0106706, RS0106367). -/
inductive Rechtsgrundlage where
  /-- Eine der im § 3 BPGG angeführten Normen. -/
  | normenDesParagraph3
  /-- Ausschließlich eine landesgesetzliche Leistung. -/
  | ausschliesslichLandesrecht
  deriving DecidableEq, Repr

/-- Eine bisherige pflegebezogene Leistung (Hilflosenzuschuß, Hilflosenzulage oder Pflegegeld) zum Stichtag. -/
structure Altleistung where
  /-- Worauf die Leistung beruht. -/
  grundlage : Rechtsgrundlage
  /-- Der Tag, an dem die Zuerkennung rechtskräftig wurde. -/
  rechtskraeftigAm : Datum
  /-- Ob die Person zum anspruchsberechtigten Personenkreis des § 3 zählt (Wertung). -/
  zaehltZumPersonenkreis : Wertung
  /-- Ob das Verfahren über die Zuerkennung am 1. Juli 1993 schon anhängig war; `none`: unbekannt. Nur bei Rechtskraft nach dem 1. Juli 1993 von Bedeutung (§ 43 Abs 2 Satz 1). -/
  anhaengigAm1Juli : Option Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Überleitung. -/
inductive Ueberleitung where
  /-- Pflegegeld in Höhe der Stufe 2, von Amts wegen, ab diesem Tag. -/
  | stufe2Ab (tag : Datum)
  /-- Von § 38 Abs 1 nicht erfasst, auch nicht sinngemäß (Landesrecht, Personenkreis verneint, Verfahren am 1. Juli 1993 nicht anhängig); was dann gilt, regeln diese Normen nicht. -/
  | nichtErfasst
  /-- Hängt vom Personenkreis, von der Anhängigkeit am 1. Juli 1993 oder von der Lesart zur Rechtskraft am 1. Juli 1993 ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Rechtsfolge des § 38 Abs 1 Satz 1 nach dem Personenkreis: bejaht Stufe 2 mit Wirkung vom 1. Juli 1993, verneint nicht erfasst, offen offen.
@key p38/abs1/satz1 -/
def stufe2Nach (personenkreis : Wertung) : Ueberleitung :=
  match personenkreis with
  | .ja => .stufe2Ab beginnNeuesRecht
  | .nein => .nichtErfasst
  | .offen => .offen

/-- Die Lesart ist offen, außer der Personenkreis ist schon verneint. -/
def offenWenn (personenkreis : Wertung) : Ueberleitung :=
  match personenkreis with
  | .nein => .nichtErfasst
  | .ja => .offen
  | .offen => .offen

/-- **§ 38 Abs 1 Satz 1 und § 43 Abs 2 Satz 1:** Wem zum 30. Juni 1993 eine bisherige pflegebezogene Leistung nach den Normen des § 3 rechtskräftig zuerkannt ist und wer zum
Personenkreis des § 3 zählt, dem ist von Amts wegen mit Wirkung vom 1. Juli 1993 Pflegegeld in Höhe der Stufe 2 zu gewähren. In am 1. Juli 1993 noch nicht rechtskräftig
abgeschlossenen Verfahren gilt § 38 Abs 1 erster Satz „sinngemäß“ (§ 43 Abs 2 Satz 1). **Lesart:** Wird die Zuerkennung in einem am 1. Juli 1993 anhängigen Verfahren erst
danach rechtskräftig, folgt bei bejahtem Personenkreis ebenfalls die Stufe 2 mit Wirkung vom 1. Juli 1993; war das Verfahren an diesem Tag nicht anhängig (erst danach
eingeleitet), ist die Leistung nicht erfasst. Fällt die Rechtskraft auf den 1. Juli 1993 selbst oder ist die Anhängigkeit unbekannt, bleibt es ‚offen‘ (sofern der Personenkreis
nicht verneint ist). Ausschließlich landesgesetzliche Leistungen sind nicht erfasst (RS0106706, RS0106367). § 38 Abs 2 (Zusammentreffen) ist nicht modelliert. Ein Bescheid
ist nicht erforderlich (RS0061700), die Überleitung hat darum keinen Bescheid-Parameter.
@key p38/abs1/satz1
@key p43/abs2/satz1 -/
def ueberleitung (l : Altleistung) : Ueberleitung :=
  if l.grundlage = .ausschliesslichLandesrecht then .nichtErfasst
  else
    match verfahrensstand beginnNeuesRecht (some l.rechtskraeftigAm), l.anhaengigAm1Juli with
    | .abgeschlossenVorStichtag, _ => stufe2Nach l.zaehltZumPersonenkreis
    | .amStichtagOffen, _ => offenWenn l.zaehltZumPersonenkreis
    | .nichtAbgeschlossen, some true => stufe2Nach l.zaehltZumPersonenkreis
    | .nichtAbgeschlossen, some false => .nichtErfasst
    | .nichtAbgeschlossen, none => offenWenn l.zaehltZumPersonenkreis

/-- **§ 38 Abs 1 Satz 2:** Den Personen gilt ein Pflegegeld der Stufe 2 als rechtskräftig zuerkannt (Fiktion; RS0061678, RS0061704: an die Stelle des als eingestellt
geltenden Hilflosenzuschusses tritt ab 1. Juli 1993 die Stufe 2).
@key p38/abs1/satz2 -/
def giltAlsZuerkannt (u : Ueberleitung) : Option Stufe :=
  match u with
  | .stufe2Ab _ => some .s2
  | .nichtErfasst => none
  | .offen => none

/-- **§ 38 Abs 1 Satz 3:** Werden bis 30. Juni 1994 Anträge auf Erhöhung dieses Pflegegeldes eingebracht, ist § 25 Abs 2 nicht anzuwenden. Für spätere Anträge sagt der
Satz nichts (`nichtAngeordnet`; § 25 Abs 2 gilt dann nach seinem eigenen Inhalt).
@key p38/abs1/satz3 -/
def abs25Abs2Ausgeschlossen (erhoehungsantragZumUeberleitetenPflegegeld : Bool) (antrag : Datum) : Anordnung :=
  if erhoehungsantragZumUeberleitetenPflegegeld = true && Datum.le antrag ⟨1994, 6, 30⟩ then .angeordnet else .nichtAngeordnet

/-! ## § 39: Einstellung der bisherigen Leistungen und Anrechnung -/

/-- **§ 39 Abs 1:** Die bisherigen pflegebezogenen Geldleistungen gelten mit 30. Juni 1993 als rechtskräftig eingestellt. Das Modell liest ‚mit 30. Juni‘ so, dass die
Leistung am 30. Juni noch besteht (§ 38 Abs 1 nennt sie ‚zum 30. Juni 1993 rechtskräftig zuerkannt‘) und ab 1. Juli 1993 als eingestellt gilt (RS0061704).
@key p39/abs1 -/
def bisherigeLeistungEingestellt (tag : Datum) : Anordnung :=
  if Datum.lt letzterTagAltesRecht tag then .angeordnet else .nichtAngeordnet

/-- **§ 39 Abs 2:** Werden solche Geldleistungen noch für Zeiträume nach dem 30. Juni 1993 ausbezahlt, sind sie auf das Pflegegeld anzurechnen (höchstens in Höhe des
Pflegegeldes; was darüber hinausgeht, regelt der Satz nicht). Für Zeiträume bis einschließlich 30. Juni 1993 rechnet die Norm nichts an (0).
@key p39/abs2 -/
def angerechneterBetrag (zeitraumTag : Datum) (ausbezahlt pflegegeld : Nat) : Nat :=
  if Datum.lt letzterTagAltesRecht zeitraumTag then min ausbezahlt pflegegeld else 0

/-- Das Pflegegeld nach der Anrechnung des § 39 Abs 2.
@key p39/abs2 -/
def pflegegeldNachAnrechnung (zeitraumTag : Datum) (ausbezahlt pflegegeld : Nat) : Nat :=
  pflegegeld - angerechneterBetrag zeitraumTag ausbezahlt pflegegeld

/-! ## § 40: Erhöhungsanträge bis Ende 1993 -/

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- **§ 40 Abs 1:** Bringen Bezieher bisheriger pflegebezogener Leistungen bis 31. Dezember 1993 einen Antrag auf Erhöhung ein, kann das höhere Pflegegeld ab Vorliegen
der Voraussetzungen, frühestens ab 1. Juli 1993, geleistet werden. Das Ergebnis ist der frühestmögliche Beginn; ob ‚kann‘ ein Ermessen meint, entscheidet das Modell
nicht. Spätere Anträge: die Norm bestimmt keinen Beginn.
@key p40/abs1 -/
def hoeheresPflegegeldAb (bezieherBisherigerLeistung : Bool) (antrag voraussetzungenAb : Datum) : Beginn :=
  if bezieherBisherigerLeistung = true && Datum.le antrag ⟨1993, 12, 31⟩ then .ab (spaeter voraussetzungenAb beginnNeuesRecht)
  else .nichtAngeordnet

/-- **§ 40 Abs 2** (ebenso § 48 Abs 3, § 48a Abs 2): Die Entscheidung hat ohne neuerliche ärztliche Untersuchung zu erfolgen, wenn Tatsachen und frühere Gutachten den
Sachverhalt ausreichend klären (Wertung). Ist er nicht ausreichend geklärt, sagt die Norm nichts (`nichtAngeordnet`).
@key p40/abs2 -/
def ohneNeueUntersuchung (sachverhaltAusreichendGeklaert : Wertung) : Anordnung := ausWertung sachverhaltAusreichendGeklaert

/-! ## § 41 und § 42 -/

/-- **§ 41:** Für den Ersatz zu Unrecht bezogener bisheriger Geldleistungen für Zeiträume vor dem 1. Juli 1993 gelten die Normen des § 3 in der bis 30. Juni 1993
geltenden Fassung. `bezugstag` ist der Tag, auf den sich der Bezug bezieht.
@key p41/t1 -/
def bisherigesRueckersatzrecht (bezugstag : Datum) : Anordnung :=
  if Datum.lt bezugstag beginnNeuesRecht then .angeordnet else .nichtAngeordnet

/-- **§ 42 erster Halbsatz:** § 13 Abs 2 ist nicht anwendbar, wenn zum 30. Juni 1993 der Anspruch auf die bisherige Leistung auf einen Kostenträger übergegangen ist.
@key p42/t1 -/
def abs13Abs2Ausgeschlossen (uebergegangenAm30Juni : Bool) : Anordnung :=
  if uebergegangenAm30Juni = true then .angeordnet else .nichtAngeordnet

/-- Das Ziel eines Anspruchsübergangs. -/
inductive Uebergangsziel where
  /-- Das Pflegegeld nach dem BPGG. -/
  | pflegegeld
  deriving DecidableEq, Repr

/-- **§ 42 zweiter Halbsatz:** In diesen Fällen bezieht sich der Anspruchsübergang ab 1. Juli 1993 auf das Pflegegeld. Vor dem 1. Juli und ohne Übergang zum 30. Juni
sagt die Norm nichts (`none`).
@key p42/t1 -/
def anspruchsuebergangBezieht (uebergegangenAm30Juni : Bool) (tag : Datum) : Option Uebergangsziel :=
  if uebergegangenAm30Juni = true && !Datum.lt tag beginnNeuesRecht then some .pflegegeld else none

/-! ## § 43: laufende Verfahren -/

/-- Welche Verfahrensvorschriften gelten. -/
inductive Verfahrensrecht where
  /-- Die bisherigen Verfahrensvorschriften. -/
  | bisherige
  /-- Die Verfahrensvorschriften des BPGG. -/
  | bpgg
  /-- Vom Übergang nicht erfasst (Verfahren war am 1. Juli 1993 abgeschlossen). -/
  | nichtErfasst
  /-- Hängt von der Lesart zum Tag der Rechtskraft ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 43 Abs 1:** Am 1. Juli 1993 noch nicht rechtskräftig abgeschlossene Verfahren werden nach den bisherigen Verfahrensvorschriften zu Ende geführt, wenn das Datum der
ersten erstinstanzlichen Entscheidung einer Verwaltungsbehörde vor dem 1. Juli 1993 liegt (Satz 1); wird sie nach dem 30. Juni 1993 gefällt, gelten die Verfahrensvorschriften
des BPGG (Satz 2).
@key p43/abs1/satz1
@key p43/abs1/satz2 -/
def verfahrensrecht (abschluss : Option Datum) (ersteEntscheidung : Option Datum) : Verfahrensrecht :=
  match verfahrensstand beginnNeuesRecht abschluss with
  | .abgeschlossenVorStichtag => .nichtErfasst
  | .amStichtagOffen => .offen
  | .nichtAbgeschlossen =>
    match ersteEntscheidung with
    | none => .bpgg
    | some e => if Datum.lt e beginnNeuesRecht then .bisherige else .bpgg

/-- **§ 43 Abs 2 Satz 1:** Das für den Anspruch maßgebliche materielle Recht für die Zeit bis 30. Juni 1993 bei einem am 1. Juli 1993 noch nicht rechtskräftig
abgeschlossenen Verfahren (die Normen des § 3 in der bis dahin geltenden Fassung; Satz 2: auch für gerichtliche Verfahren; RS0053092: bis zum Rechtsmittelverfahren).
@key p43/abs2/satz1
@key p43/abs2/satz2 -/
def materiellesRecht1993 (abschluss : Option Datum) (zeitpunkt : Datum) : Anordnung :=
  bisherigeBestimmungen beginnNeuesRecht abschluss zeitpunkt

/-! ## Sätze -/

/-- Tag davor, am Tag und Tag danach beim Stichtag 1. Juli 1993. -/
theorem stichtag_grenzen :
    Datum.lt ⟨1993, 6, 30⟩ beginnNeuesRecht = true ∧ Datum.lt beginnNeuesRecht beginnNeuesRecht = false ∧
    Datum.lt ⟨1993, 7, 2⟩ beginnNeuesRecht = false := by decide

/-- Der Verfahrensstand an drei Tagen um den Stichtag. -/
theorem verfahrensstand_grenzen :
    verfahrensstand beginnNeuesRecht (some ⟨1993, 6, 30⟩) = .abgeschlossenVorStichtag ∧
    verfahrensstand beginnNeuesRecht (some ⟨1993, 7, 1⟩) = .amStichtagOffen ∧
    verfahrensstand beginnNeuesRecht (some ⟨1993, 7, 2⟩) = .nichtAbgeschlossen ∧
    verfahrensstand beginnNeuesRecht none = .nichtAbgeschlossen := by decide

/-- § 43 Abs 2 Satz 1 beidseitig: Ein am Stichtag laufendes Verfahren (kein Abschluss) hat für den 30. Juni 1993 das bisherige Recht, für den 1. Juli 1993 nichts
angeordnet; ein vor dem Stichtag abgeschlossenes nichts; fällt die Rechtskraft auf den Stichtag, ist es offen. -/
theorem materielles_recht_grenzen :
    materiellesRecht1993 none ⟨1993, 6, 30⟩ = .angeordnet ∧
    materiellesRecht1993 none ⟨1993, 7, 1⟩ = .nichtAngeordnet ∧
    materiellesRecht1993 (some ⟨1993, 6, 30⟩) ⟨1993, 6, 30⟩ = .nichtAngeordnet ∧
    materiellesRecht1993 (some ⟨1993, 7, 1⟩) ⟨1993, 6, 30⟩ = .offen ∧
    materiellesRecht1993 (some ⟨1993, 7, 2⟩) ⟨1993, 6, 30⟩ = .angeordnet := by decide

/-- Lesart, wenn die Rechtskraft auf den Stichtag fällt: ‚am Stichtag noch nicht abgeschlossen‘ (Lesart A) oder ‚abgeschlossen‘ (Lesart B) führt zu verschiedenen
Ergebnissen; das Modell entscheidet nicht (`offen`). -/
theorem rechtskraft_am_stichtag_offen :
    materiellesRecht1993 (some beginnNeuesRecht) ⟨1993, 6, 1⟩ = .offen ∧
    materiellesRecht1993 (some ⟨1993, 7, 2⟩) ⟨1993, 6, 1⟩ ≠ materiellesRecht1993 (some ⟨1993, 6, 30⟩) ⟨1993, 6, 1⟩ := by decide

/-- § 43 Abs 1: Erste Entscheidung am 30. Juni 1993 (bisherige), am 1. Juli 1993 und danach (BPGG); abgeschlossene Verfahren sind nicht erfasst, bei Rechtskraft am 1. Juli
offen. -/
theorem verfahrensrecht_grenzen :
    verfahrensrecht none (some ⟨1993, 6, 30⟩) = .bisherige ∧
    verfahrensrecht none (some ⟨1993, 7, 1⟩) = .bpgg ∧
    verfahrensrecht none (some ⟨1993, 7, 2⟩) = .bpgg ∧
    verfahrensrecht (some ⟨1993, 6, 30⟩) (some ⟨1993, 6, 1⟩) = .nichtErfasst ∧
    verfahrensrecht (some ⟨1993, 7, 1⟩) (some ⟨1993, 6, 1⟩) = .offen ∧
    verfahrensrecht none none = .bpgg ∧ verfahrensrecht (some ⟨1993, 7, 1⟩) none = .offen := by decide

/-- § 38 Abs 1: Überleitung zur Stufe 2 mit Wirkung vom 1. Juli 1993 bei Rechtskraft bis 30. Juni 1993; die Anhängigkeit ist dann ohne Bedeutung. -/
theorem ueberleitung_stufe2 :
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 6, 30⟩, .ja, some false⟩ = .stufe2Ab beginnNeuesRecht ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1990, 1, 1⟩, .ja, none⟩ = .stufe2Ab beginnNeuesRecht := by decide

/-- § 38 Abs 1 Satz 1, Grenzfälle: ausschließlich Landesrecht (RS0106706, RS0106367), Personenkreis verneint oder offen. -/
theorem ueberleitung_grenzen :
    ueberleitung ⟨.ausschliesslichLandesrecht, ⟨1993, 6, 30⟩, .ja, some true⟩ = .nichtErfasst ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 6, 30⟩, .nein, some true⟩ = .nichtErfasst ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 6, 30⟩, .offen, some false⟩ = .offen := by decide

/-- § 43 Abs 2 Satz 1 (Lesart): Rechtskraft am 1. Juli 1993 selbst ist offen; danach entscheidet die Anhängigkeit am 1. Juli 1993 (anhängig: Stufe 2, nicht anhängig: nicht erfasst,
unbekannt: offen); ein verneinter Personenkreis und Landesrecht bleiben nicht erfasst. -/
theorem ueberleitung_spaet_grenzen :
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 1⟩, .ja, some true⟩ = .offen ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 1⟩, .ja, some false⟩ = .offen ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 1⟩, .nein, some true⟩ = .nichtErfasst ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 2⟩, .ja, some true⟩ = .stufe2Ab beginnNeuesRecht ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 2⟩, .ja, some false⟩ = .nichtErfasst ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 2⟩, .ja, none⟩ = .offen ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 2⟩, .nein, none⟩ = .nichtErfasst ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 2⟩, .offen, some true⟩ = .offen ∧
    ueberleitung ⟨.ausschliesslichLandesrecht, ⟨1993, 7, 2⟩, .ja, some true⟩ = .nichtErfasst := by decide

/-- § 38 Abs 1 Satz 2: Nur bei erfolgter Überleitung gilt Stufe 2 als zuerkannt; bei ‚nicht erfasst‘ und ‚offen‘ gilt nichts als zuerkannt. -/
theorem gilt_als_zuerkannt :
    giltAlsZuerkannt (.stufe2Ab beginnNeuesRecht) = some .s2 ∧ giltAlsZuerkannt .nichtErfasst = none ∧ giltAlsZuerkannt .offen = none := by decide

/-- § 38 Abs 1 Satz 3: Anträge am 30. Juni 1994 sind noch erfasst, am 1. Juli 1994 nicht mehr. -/
theorem abs25_grenzen :
    abs25Abs2Ausgeschlossen true ⟨1994, 6, 30⟩ = .angeordnet ∧ abs25Abs2Ausgeschlossen true ⟨1994, 7, 1⟩ = .nichtAngeordnet ∧
    abs25Abs2Ausgeschlossen true ⟨1993, 7, 1⟩ = .angeordnet ∧ abs25Abs2Ausgeschlossen false ⟨1994, 6, 30⟩ = .nichtAngeordnet := by decide

/-- § 39 Abs 1: Am 30. Juni 1993 besteht die Leistung noch, ab 1. Juli 1993 gilt sie als eingestellt. -/
theorem einstellung_grenzen :
    bisherigeLeistungEingestellt ⟨1993, 6, 30⟩ = .nichtAngeordnet ∧ bisherigeLeistungEingestellt ⟨1993, 7, 1⟩ = .angeordnet := by decide

/-- § 39 Abs 2: Anrechnung nur für Zeiträume nach dem 30. Juni 1993, höchstens in Höhe des Pflegegeldes. -/
theorem anrechnung_beispiele :
    angerechneterBetrag ⟨1993, 7, 1⟩ 5000 20000 = 5000 ∧ angerechneterBetrag ⟨1993, 6, 30⟩ 5000 20000 = 0 ∧
    angerechneterBetrag ⟨1993, 7, 1⟩ 25000 20000 = 20000 ∧ angerechneterBetrag ⟨1993, 7, 1⟩ 20000 20000 = 20000 ∧
    pflegegeldNachAnrechnung ⟨1993, 7, 1⟩ 5000 20000 = 15000 ∧ pflegegeldNachAnrechnung ⟨1993, 6, 30⟩ 5000 20000 = 20000 ∧
    pflegegeldNachAnrechnung ⟨1993, 7, 1⟩ 25000 20000 = 0 := by decide

/-- Die Anrechnung übersteigt das Pflegegeld nie, und der Rest plus Anrechnung ergibt das Pflegegeld. -/
theorem anrechnung_summe (t : Datum) (a p : Nat) :
    angerechneterBetrag t a p ≤ p ∧ pflegegeldNachAnrechnung t a p + angerechneterBetrag t a p = p := by
  unfold pflegegeldNachAnrechnung
  have h : angerechneterBetrag t a p ≤ p := by
    unfold angerechneterBetrag
    split
    · exact Nat.min_le_right a p
    · exact Nat.zero_le p
  exact ⟨h, Nat.sub_add_cancel h⟩

/-- § 40 Abs 1: Antrag am 31. Dezember 1993 (noch), am 1. Jänner 1994 (nicht mehr); Beginn nie vor dem 1. Juli 1993; Nicht-Bezieher: nichts bestimmt. -/
theorem erhoehung_grenzen :
    hoeheresPflegegeldAb true ⟨1993, 12, 31⟩ ⟨1993, 8, 15⟩ = .ab ⟨1993, 8, 15⟩ ∧
    hoeheresPflegegeldAb true ⟨1993, 12, 31⟩ ⟨1993, 5, 1⟩ = .ab ⟨1993, 7, 1⟩ ∧
    hoeheresPflegegeldAb true ⟨1993, 12, 31⟩ ⟨1993, 7, 1⟩ = .ab ⟨1993, 7, 1⟩ ∧
    hoeheresPflegegeldAb true ⟨1994, 1, 1⟩ ⟨1993, 8, 15⟩ = .nichtAngeordnet ∧
    hoeheresPflegegeldAb false ⟨1993, 12, 31⟩ ⟨1993, 8, 15⟩ = .nichtAngeordnet := by decide

/-- § 40 Abs 2: ausreichend geklärt, nicht geklärt, offen. -/
theorem untersuchung_beispiele :
    ohneNeueUntersuchung .ja = .angeordnet ∧ ohneNeueUntersuchung .nein = .nichtAngeordnet ∧ ohneNeueUntersuchung .offen = .offen := by decide

/-- § 41: Bezug am 30. Juni 1993 bisheriges Recht, am 1. Juli 1993 nichts angeordnet. -/
theorem rueckersatz_grenzen :
    bisherigesRueckersatzrecht ⟨1993, 6, 30⟩ = .angeordnet ∧ bisherigesRueckersatzrecht ⟨1993, 7, 1⟩ = .nichtAngeordnet := by decide

/-- § 42: Ist der Anspruch zum 30. Juni 1993 übergegangen, bezieht sich der Übergang ab 1. Juli 1993 auf das Pflegegeld, nicht am 30. Juni, nicht ohne Übergang. -/
theorem uebergang_grenzen :
    abs13Abs2Ausgeschlossen true = .angeordnet ∧ abs13Abs2Ausgeschlossen false = .nichtAngeordnet ∧
    anspruchsuebergangBezieht true ⟨1993, 7, 1⟩ = some .pflegegeld ∧ anspruchsuebergangBezieht true ⟨1993, 6, 30⟩ = none ∧
    anspruchsuebergangBezieht false ⟨1993, 7, 1⟩ = none := by decide

/-- ‚Auch für gerichtliche Verfahren‘ gilt für die genannten Absätze, für andere ist es nicht geregelt (nicht `false`). -/
theorem gerichtlich_beispiele :
    gerichtlicheVerfahren [1, 3] 1 = some true ∧ gerichtlicheVerfahren [1, 3] 2 = none := by decide

/-- Der spätere von zwei Tagen (gleiche Tage, früherer zuerst, späterer zuerst). -/
theorem spaeter_beispiele :
    spaeter ⟨1993, 7, 1⟩ ⟨1993, 7, 1⟩ = ⟨1993, 7, 1⟩ ∧ spaeter ⟨1993, 7, 1⟩ ⟨1993, 8, 1⟩ = ⟨1993, 8, 1⟩ ∧
    spaeter ⟨1993, 8, 1⟩ ⟨1993, 7, 1⟩ = ⟨1993, 8, 1⟩ := by decide

/-- Eine Wertung wird nicht verkürzt: `offen` bleibt `offen`. -/
theorem ausWertung_offen_bleibt : ausWertung .offen = .offen ∧ ausWertung .ja ≠ ausWertung .nein := by decide

/-- Ein Kalender für die Beispiele: Neujahr 2024 und 1. Mai 2011 frei (zusätzlich zu Samstag und Sonntag). -/
def beispielKalender : AustrianLawLean.AVG.Fristen.Kalender where
  freieTage := [AustrianLawLean.AVG.Fristen.tagNr 2024 1 1]

set_option maxRecDepth 100000 in
/-- Antragsfrist mit Verschiebung (§ 33 Abs 2 AVG): Der 31. Dezember 2023 war ein Sonntag, der 1. Jänner 2024 ein Feiertag; im AVG-Zweig endet die Frist am Dienstag, dem 2. Jänner 2024. Ein Antrag am 31. Dezember, 1. und 2. Jänner ist
rechtzeitig, am 3. Jänner nicht. Im ASVG-Zweig ist nur der Antrag bis zum Stichtag sicher rechtzeitig; danach `none`. -/
theorem bpgg_antragsfrist_beispiele :
    antragsfristEnde .avg beispielKalender ⟨2023, 12, 31⟩ = some ⟨2024, 1, 2⟩ ∧ antragsfristEnde .asvg beispielKalender ⟨2023, 12, 31⟩ = none ∧
    antragRechtzeitig .avg beispielKalender ⟨2023, 12, 31⟩ ⟨2023, 12, 31⟩ = some true ∧ antragRechtzeitig .avg beispielKalender ⟨2023, 12, 31⟩ ⟨2024, 1, 1⟩ = some true ∧
    antragRechtzeitig .avg beispielKalender ⟨2023, 12, 31⟩ ⟨2024, 1, 2⟩ = some true ∧ antragRechtzeitig .avg beispielKalender ⟨2023, 12, 31⟩ ⟨2024, 1, 3⟩ = some false ∧
    antragRechtzeitig .asvg beispielKalender ⟨2023, 12, 31⟩ ⟨2023, 12, 31⟩ = some true ∧ antragRechtzeitig .asvg beispielKalender ⟨2023, 12, 31⟩ ⟨2024, 1, 1⟩ = none ∧
    antragRechtzeitig .avg beispielKalender ⟨2023, 12, 29⟩ ⟨2023, 12, 29⟩ = some true ∧ antragRechtzeitig .avg beispielKalender ⟨2023, 12, 29⟩ ⟨2023, 12, 30⟩ = some false := by decide

end AustrianLawLean.BPGG.Uebergang1993BPGG
