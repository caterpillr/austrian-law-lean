import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Entscheidungsträger, Kostenersatz und Antragstellung (§§ 22 bis 25 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 22 (`NOR40277595`), § 23 (`NOR40215216`), § 24 (`NOR40149430`), § 25 (`NOR40205190`).

Das Modul erfasst, welcher Entscheidungsträger für welchen Personenkreis des § 3 zuständig ist (§ 22 Abs 1), wer den Antrag stellen darf und wo er eingebracht werden kann (§ 25 Abs 1 bis 3) und wann ein Wiederholungsantrag ohne Ermittlungsverfahren zurückgewiesen wird (§ 25 Abs 4). Der Kostenersatz des Bundes an die Träger (§ 23) und der Verweis auf das Verfahrensrecht (§ 24) sind nur zitiert. Die Rangordnung bei mehreren Ansprüchen (§ 6) und die Personenkreise selbst stehen in `AustrianLawLean.BPGG.Anspruchsberechtigung`, die Fristberechnung der Entscheidung in `AustrianLawLean.BPGG.BegutachtungBescheid`.

Zitate:
* **§ 22 BPGG:**
  * § 22 Abs 1 Satz 1: „Zur Entscheidung in Angelegenheiten nach diesem Bundesgesetz sind zuständig: Für Personen nach“
  * § 22 Abs 1 Z 1: „§ 3 Abs. 1 Z 1 lit. a bis d, f und h sowie Z 7 der für die Gewährung der Vollrente, Pension oder des Sonderruhegeldes zuständige Sozialversicherungsträger; in jenem Bereich, in dem die Allgemeine Unfallversicherungsanstalt für die Gewährung der Vollrente zuständig ist, die Pensionsversicherungsanstalt;“
  * § 22 Abs 1 Z 2: „§ 3 Abs. 1 Z 2 und 3 der zuständige Unfallversicherungsträger; in jenem Bereich, in dem die Allgemeine Unfallversicherungsanstalt zuständig ist, die Pensionsversicherungsanstalt;“
  * § 22 Abs 1 Z 3: „§ 3 Abs. 1 Z 4 lit. a bis i und k sowie Z 9 die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau;“
  * § 22 Abs 1 Z 4: „§ 3 Abs. 1 Z 4 lit. j und l die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau und“
  * § 22 Abs 1 Z 5: „§ 3 Abs. 1 Z 1 lit. e und g, Z 5, Z 6, Z 8 und Z 10 sowie § 3a die Pensionsversicherungsanstalt.“
  * § 22 Abs 2: „Bezüglich der örtlichen Zuständigkeit gelten die beim jeweiligen Entscheidungsträger in Vollziehung der im § 3 genannten Normen anzuwendenden Bestimmungen.“
  * § 22 Abs 3: „Der Bundesminister für Arbeit und Soziales ist ermächtigt, durch Verordnung die Durchführung des Bundespflegegeldgesetzes einem Entscheidungsträger zu entziehen und einem anderen Entscheidungsträger zu übertragen, wenn dies im Interesse der Zweckmäßigkeit, Raschheit, Einfachheit und Kostenersparnis gelegen ist.“
* **§ 23 BPGG:**
  * § 23 Abs 1 Satz 1: „Der Bund hat den Trägern der gesetzlichen Pensionsversicherung die in der nach den Rechnungsvorschriften für die Sozialversicherungsträger zu erstellenden gesonderten Erfolgsrechnung nach diesem Bundesgesetz nachgewiesenen Aufwendungen für das Pflegegeld, die Sachleistungen, die Reisekosten, den vertrauensärztlichen Dienst und die sonstige Betreuung, die Zustellgebühren, den entsprechenden Anteil an den Verwaltungsaufwendungen sowie die sonstigen Aufwendungen zu ersetzen.“
  * § 23 Abs 1 Satz 2: „Dabei sind Ersätze für Leistungsaufwendungen sowie sonstige Erträge in Abzug zu bringen.“
  * § 23 Abs 1 Satz 3: „Die anteiligen Verwaltungsaufwendungen können pauschal ermittelt und vom Bund in der Höhe des festgesetzten Pauschalbetrages ersetzt werden.“
  * § 23 Abs 1 Satz 4: „Der Bundesminister für Arbeit und Soziales hat die Pauschalbeträge nach Anhörung des Dachverbandes der Sozialversicherungsträger im Einvernehmen mit dem Bundesminister für Finanzen festzusetzen.“
  * § 23 Abs 2 Satz 1: „Der Bund hat den Trägern der gesetzlichen Unfallversicherung den Aufwand für das auf Grund akausaler Behinderungen geleistete Pflegegeld und den entsprechenden Anteil an den Verwaltungsaufwendungen hiefür zu ersetzen, wobei Ersätze für das auf Grund akausaler Behinderungen geleistete Pflegegeld in Abzug zu bringen sind.“
  * § 23 Abs 2 Satz 2: „Der Aufwand für das auf Grund akausaler Behinderungen geleistete Pflegegeld kann pauschal ermittelt und vom Bund in der Höhe des festgesetzten Pauschalbetrages ersetzt werden.“
  * § 23 Abs 2 Satz 3: „Der Bundesminister für Arbeit, Soziales und Konsumentenschutz hat den Pauschalbetrag im Einvernehmen mit dem Bundesminister für Finanzen festzusetzen.“
  * § 23 Abs 2 Satz 4: „Im Übrigen ist Abs. 1 dritter und vierter Satz anzuwenden.“
  * § 23 Abs 2 Satz 5: „Für die finanzielle Vollziehung der Aufgaben gemäß § 22 Abs. 1 Z 1 und Z 2 hat die Pensionsversicherungsanstalt als Entscheidungsträger nach diesem Bundesgesetz im Bereich der Allgemeinen Unfallversicherungsanstalt einen eigenen Rechenkreis als Teil ihres Rechnungsabschlusses einzurichten, der eine Zuordnung der für die Erfüllung dieser Aufgaben erforderlichen Aufwände sowie der damit verbundenen Erträge eindeutig ermöglicht, und im Zuge des jährlichen Rechnungsabschlusses eine eigene Erfolgsrechnung für diesen Aufgabenbereich zu erstellen.“
  * § 23 Abs 3: „Der Bund hat ab 1. Jänner 2011 bis 31. Dezember 2011 der von der ÖBB-Holding AG gemäß § 52a des Bundesbahngesetzes, BGBl. Nr. 825/1992, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 95/2009, mit Angelegenheiten nach dem Bundespflegegeldgesetz beauftragten Gesellschaft und ab 1. Jänner 2012 der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau, als Entscheidungsträger gemäß § 22 Abs. 1 Z 4, die in der Erfolgsrechnung nachgewiesenen Aufwendungen für das Pflegegeld sowie die den in Abs. 1 erster Satz angeführten weiteren Aufwendungen entsprechenden Aufwendungen analog Abs. 1 zu ersetzen, soweit diese den Anteil des Beitragsaufkommens für die gemäß § 472a des Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955, versicherten aktiven Bediensteten, der einem Beitragssatz von 0,8 vH entspricht, übersteigen.“
  * § 23 Abs 3a: „Die von der ÖBB-Holding AG gemäß § 52a des Bundesbahngesetzes in der Fassung des Bundesgesetzes BGBl. I Nr.95/2009 beauftragte Gesellschaft oder deren Rechtsnachfolger hat, so lange dies von der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau benötigt wird, ihre IT-Systeme und Unterstützungseinrichtungen entsprechend den Anforderungen der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau gegen Entgelt zur Erfüllung der Aufgaben gemäß § 22 Abs. 1 Z 4 weiterhin einzusetzen und für die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau entsprechend deren Bedarf nutzbar zu machen.“
  * § 23 Abs 3b: „Für die finanzielle Vollziehung der Aufgaben gemäß § 22 Abs. 1 Z 4 hat die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau einen eigenen Rechenkreis als Teil ihres Rechnungsabschlusses einzurichten, der eine Zuordnung der für die Erfüllung dieser Aufgaben erforderlichen Aufwände sowie der damit verbundenen Erträge und der Ausgleichszahlungen gemäß Abs. 3c der ÖBB-Holding AG oder deren Rechtsnachfolger eindeutig ermöglicht und im Zuge des jährlichen Rechnungsabschlusses eine eigene Erfolgsrechnung für diesen Aufgabenbereich zu erstellen.“
  * § 23 Abs 3c Satz 1: „Der vom Bund gemäß Abs. 3 der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau nicht abgegoltene Teil ihrer Aufwände ist durch die ÖBB-Holding AG oder deren Rechtsnachfolger auszugleichen, wobei die ÖBB-Holding AG diesen Aufwand von den betroffenen Gesellschaften ersetzt erhält.“
  * § 23 Abs 3c Satz 2: „Dazu hat die ÖBB-Holding AG oder deren Rechtsnachfolger der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau den Anteil am Beitragsaufkommen gemäß Abs. 3, der einem Beitragssatz von 0,8 vH entspricht, zum ersten Tag jeden Monats, beginnend mit 1. Jänner 2012, anzuweisen.“
  * § 23 Abs 3c Satz 3: „Die ÖBB-Holding AG oder deren Rechtsnachfolger hat diese Ausgleichzahlung, nach Abstimmung mit der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau, entsprechend der Fälligkeit der Pflegegeldzahlungen zeitgerecht vorzufinanzieren und bereits die Auszahlung der am 1. Jänner 2012 fälligen Pflegegeldzahlungen zu gewährleisten.“
  * § 23 Abs 3c Satz 4: „Diese Vorfinanzierung wird jeweils mit dem zum ersten Tag jeden Monats fälligen Anteil am Beitragsaufkommen gegenverrechnet.“
  * § 23 Abs 3d: „Die ÖBB-Holding AG oder deren Rechtsnachfolger haben für den von ihnen an die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau zu leistenden Aufwandsersatz keinen Anspruch gegenüber dem Bund.“
  * § 23 Abs 4: „Der Bund hat den Trägern der gesetzlichen Pensions- und Unfallversicherung und der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau den nach Abs. 1 bis 3 gebührenden Kostenersatz monatlich im erforderlichen Ausmaß unter Bedachtnahme auf seine Kassenlage zu bevorschussen.“
  * § 23 Abs 5 Satz 1: „Der Bund hat der Pensionsversicherungsanstalt als Entscheidungsträger gemäß § 22 Abs. 1 Z 5 und der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau als Entscheidungsträger gemäß § 22 Abs. 1 Z 3 für Bezieher einer Leistung nach § 3 Abs. 1 Z 4 lit. b, c und e sowie § 3 Abs. 1 Z 9 die in der Erfolgsrechnung nachgewiesenen Aufwendungen für das Pflegegeld sowie die in Abs. 1 erster Satz angeführten weiteren Aufwendungen analog Abs. 1 zu ersetzen.“
  * § 23 Abs 5 Satz 2: „Der Bund hat diesen Entscheidungsträgern den gebührenden Kostenersatz monatlich im erforderlichen Ausmaß unter Bedachtnahme auf seine Kassenlage zu bevorschussen.“
  * § 23 Abs 5 Satz 3: „Dies gilt für die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau insoweit nicht, als die Leistungen unter entsprechender Anwendung der §§ 4 und 5 Abs. 2 Bundespensionsamtübertragungs-Gesetz, BGBl. I Nr. 89/2006, aus Mitteln des Bundes erbracht werden.“
* **§ 24 BPGG:**
  * § 24: „Auf das Verfahren finden, soweit dieses Bundesgesetz nichts anderes bestimmt, vor den Sozialversicherungsträgern die Bestimmungen der §§ 354, 358 bis 361, 362a bis 367 ASVG und vor den übrigen Entscheidungsträgern die Vorschriften des AVG mit Ausnahme der §§ 45 Abs. 3 und 68 Abs. 2 AVG Anwendung.“
* **§ 25 BPGG:**
  * § 25 Abs 1 Satz 1: „Die Leistungen nach diesem Bundesgesetz sind, ausgenommen bei Einleitung eines amtswegigen Verfahrens zur Feststellung der Anspruchsvoraussetzungen gemäß §§ 4 und 4a durch einen Unfallversicherungsträger durch Antrag beim zuständigen Entscheidungsträger geltend zu machen.“
  * § 25 Abs 1 Satz 2: „Wird der Antrag bei einer anderen Behörde, einem anderen Sozialversicherungsträger, einem Gericht oder einem Gemeindeamt eingebracht, so ist der Antrag unverzüglich an den zuständigen Entscheidungsträger weiterzuleiten und gilt als ursprünglich richtig eingebracht.“
  * § 25 Abs 2 Satz 1: „Antragsberechtigt gemäß Abs. 1 sind der Anspruchswerber selbst oder sein gesetzlicher Vertreter (§ 1034 ABGB), wenn er mit der Besorgung dieser Angelegenheit betraut worden ist.“
  * § 25 Abs 2 Satz 2: „Überdies kann ein Antrag auf Zuerkennung oder Erhöhung des Pflegegeldes auch durch Familienmitglieder oder Haushaltsangehörige ohne Nachweis der Bevollmächtigung gestellt werden, wenn kein Zweifel über Bestand und Umfang der Vertretungsbefugnis besteht.“
  * § 25 Abs 3 Satz 1: „Bei Vorliegen der Voraussetzungen für den Anspruchsübergang gemäß § 13 ist auch der Kostenträger antragsberechtigt; die Antragstellung begründet keine Parteistellung des Kostenträgers, die über den Ersatzanspruch gemäß § 13 hinausgeht.“
  * § 25 Abs 3 Satz 2: „Die Antragstellung gilt als Verständigung gemäß § 13 Abs. 2.“
  * § 25 Abs 4: „Anträge auf Zuerkennung oder Erhöhung des Pflegegeldes sind ohne Durchführung eines Ermittlungsverfahrens zurückzuweisen, wenn seit Rechtskraft der letzten Entscheidung noch kein Jahr verstrichen ist und keine wesentliche Änderung der Anspruchsvoraussetzungen glaubhaft bescheinigt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraf: § 22 (10 Treffer), § 23 (0), § 24 (0), § 25 (2). Nicht abgefragt: VwGH und VfGH. Übernommen sind die Rechtssätze, die die Zuständigkeit und die Wiederholungsanträge betreffen. Gesichtet und nicht übernommen: sechs Rechtssätze zur Einstufung (Rollstuhl, Paragraf 8 der Einstufungsverordnung; RS0106390, RS0107432, RS0106389), zum Kostenersatz im Gerichtsverfahren (RW0000383), zur Eintrittslegitimation der Sonderrechtsnachfolger (RS0112043, RS0112042) und zur Übergangsregelung der Novelle 1995 (RS0106701); sie betreffen andere Fragen als die modellierten Vorschriften. Rechtssätze im Wortlaut:
* § 22, OGH **RS0110818** (`ECLI:AT:OGH0002:1998:RS0110818`, 10ObS343/98h; 10ObS321/99z; 10ObS368/99m; 10ObS173/06y; 2006-12-19): »Bezog der Pflegebedürftige zunächst Pflegegeld nach dem Landespflegegeldgesetz (hier: Kläger gehörte dem Personenkreis des § 3 Abs 1 Z 3 lit a WPGG an) und erhielt er danach eine Pension nach dem ASVG (hier: Invaliditätspension), so ist er seither dem anspruchsberechtigten Personenkreis nach § 3 Abs 1 Z 1 lit a BPGG zugehörig, sodaß sich die Anspruchsvoraussetzungen für die Gewährung von Pflegegeld nicht mehr nach dem Landespflegegeldgesetz, sondern ausschließlich nach dem BPGG richten. Der Pflegegeldansprecher hat den Anspruch auf diese Landesleistung - mangels Zugehörigkeit zum anspruchsberechtigten Personenkreis nach dem bisher maßgeblichen Landespflegegeldgesetz und Übertritt zum BPGG - verloren. Beim Anspruch nach dem BPGG handelt es sich um einen durch die Gewährung einer bundesgesetzlichen Grundleistung nach dem ASVG neu entstandenen, selbständigen Anspruch, der vom Sozialversicherungsträger und damit neuen Entscheidungsträger nach § 22 Abs 1 Z 1 BPGG aufgrund des von ihm erhobenen Sachverhaltes und der für ihn maßgeblichen Rechtslage neu zu prüfen und zu beurteilen ist.« Einordnung: Wer nach einer Landesleistung eine Pension nach dem ASVG erhält, gehört zum Personenkreis der Z 1 des § 3 Abs 1; der Anspruch nach dem BPGG ist neu zu prüfen. Das Modell führt den Personenkreis nur als Zuordnung (`Kreis22`, `traeger`) und prüft keinen Übergang von Landes- zu Bundespflegegeld.
* § 22, OGH **RS0106708** (`ECLI:AT:OGH0002:1996:RS0106708`, 10ObS2207/96y; 1996-08-20): »§ 66 Abs 1 ASGG stellt klar, daß jene Bestimmungen dieses Gesetzes, die sich auf Versicherungsträger beziehen, auch auf alle Entscheidungsträger anzuwenden sind. Für Pflegegelder, die als Annex zu dienstrechtlichen Ruhegenüssen oder Versorgungsgenüssen gebühren, ist nach § 22 Abs 1 Z 3 BPGG in erster Linie das Bundesrechenamt zuständig. Damit wird diesem Entscheidungsträger gleichsam die Parteifähigkeit für das gerichtliche Pflegegeld-Verfahren zuerkannt.« Einordnung: Der Rechtssatz nennt noch das Bundesrechenamt für Ruhe- und Versorgungsgenüsse; § 22 Abs 1 Z 3 nennt heute die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau (`Traeger.bvaeb`). Die Aussage über die Parteifähigkeit aller Entscheidungsträger im gerichtlichen Verfahren ist verfahrensrechtlich und nicht modelliert.
* § 25, OGH **RS0112454** (`ECLI:AT:OGH0002:1999:RS0112454`, 10ObS181/99m; 1999-09-14): »Eine Zurückweisung von Anträgen nach § 25 Abs 2 BPGG hängt von zwei Voraussetzungen ab. Zum einen darf seit der Rechtskraft der letzten Entscheidung noch kein Jahr verstrichen sein. Weiters ist Voraussetzung, daß im Antrag keine wesentliche Änderung der Anspruchsvoraussetzungen glaubhaft bescheinigt wird. Als wesentliche Änderung sind vor allem auch solche Umstände anzusehen, die - bejahendenfalls - die Gewährung einer höheren Pflegegeldstufe erforderlich machten. Es bedarf keiner allmonatlichen (oder gar in noch kürzeren Abständen vorzunehmenden) Neubemessung. Ob eine Änderung des körperlichen und geistigen Zustandes und welche Änderung eingetreten ist, stellt eine von den Tatsacheninstanzen zu beantwortende Tatfrage dar.« Einordnung: Der Rechtssatz nennt noch § 25 Abs 2; die Regel steht heute in Abs 4. Das Modell folgt ihr: zwei Voraussetzungen (weniger als ein Jahr seit Rechtskraft; keine glaubhaft bescheinigte wesentliche Änderung), wobei eine höhere Pflegegeldstufe als wesentliche Änderung zählt (`zurueckzuweisen`).

## Spannungen


**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Wiederholungsantrag: Beginn der Jahresfrist und Bescheinigung.** **Wortlaut:** § 25 Abs 4: „Anträge auf Zuerkennung oder Erhöhung des Pflegegeldes sind ohne Durchführung eines Ermittlungsverfahrens zurückzuweisen, wenn seit Rechtskraft der letzten Entscheidung noch kein Jahr verstrichen ist und keine wesentliche Änderung der Anspruchsvoraussetzungen glaubhaft bescheinigt ist.“ (`NOR40205190`)
  **Modell:** Der Wortlaut sagt nicht, an welchem Tag ein Jahr verstrichen ist. Das Modell rechnet nach Jahren wie im allgemeinen Fristenrecht: Das Jahr endet mit Ablauf des Tages, der nach seiner Zahl dem Tag der Rechtskraft entspricht; am Jahrestag ist es noch nicht verstrichen, am Tag danach schon (`jahrVerstrichen`). Das Gesetz sagt nichts zu einem Rechtskrafttag am 29. Februar; das Modell folgt der Rechenregel von `Datum.plusJahre`.

## Befunde

* **Zuständigkeit je Personenkreis (`traeger_beispiele`):** Die Allgemeine Unfallversicherungsanstalt entscheidet nach § 22 nicht selbst: Wo sie für die Vollrente zuständig wäre (Z 1 Vollrente, Z 2), entscheidet die Pensionsversicherungsanstalt; der Personenkreis des § 3a gehört wie Z 5, 6, 8 und 10 zur Pensionsversicherungsanstalt.
* **Z 4 lit j und l (`traeger_beispiele`):** Dieselbe Anstalt wie bei den übrigen Bezügern nach Z 4 und Z 9; § 22 Abs 1 nennt Z 3 und Z 4 getrennt, weil der Kostenersatz anders läuft (§ 23 Abs 3 bis 3d). Das Modell führt sie als einen Entscheidungsträger (`Traeger.bvaeb`) und trennt nur die Personenkreise (`Kreis22.z4aik`, `Kreis22.z4jl`).
* **Wiederholungsantrag am Jahrestag (`zurueckzuweisen_beispiele`):** Am Tag, der dem Rechtskrafttag nach einem Jahr entspricht, ist das Jahr noch nicht verstrichen; erst am folgenden Tag ist ein neuer Antrag zulässig.
* **Stille des Gesetzes (`antragsberechtigt_beispiele`):** Familienmitglieder ohne Vollmacht dürfen nur Anträge auf Zuerkennung oder Erhöhung stellen; für andere Anträge sagt § 25 nichts, das Modell liefert `offen`.

**Annahmen:**

* **Alle Entscheidungsträger sind Sozialversicherungsträger:** Das gilt nur für die in § 22 Abs 1 Z 1 bis 5 genannten Träger (`istSozialversicherungstraeger`). § 22 Abs 3 ermächtigt den Bundesminister, die Durchführung durch Verordnung einem anderen Entscheidungsträger zu übertragen; ein solcher kann kein Sozialversicherungsträger sein, dann gilt vor ihm das AVG (`Verfahren.avg`). Eine solche Verordnung ist nicht erfasst, das Modell kennt `Traeger` nur für Abs 1.
* **Jahresfrist des Abs 4:** Das Jahr ist verstrichen, sobald der Tag nach dem Jahrestag der Rechtskraft erreicht ist (siehe Spannungen).
* **Rechtskrafttag und Antragstag** sind Kalendertage; eine Verzögerung durch Postlauf ist nicht berücksichtigt.
* **Zuständigkeit je Personenkreis:** `Kreis22` fasst die Ziffern und Buchstaben des § 3 Abs 1 so zusammen, wie § 22 Abs 1 sie nennt; ob eine Person zu einem Personenkreis gehört, prüft `AustrianLawLean.BPGG.Anspruchsberechtigung`.
* **Weiterleitung nach Abs 1 Satz 2:** Eingebracht bei den dort genannten Stellen gilt der Antrag als richtig eingebracht; für andere Stellen (etwa Privatpersonen oder Gemeinden außerhalb des Gemeindeamts) sagt das Gesetz nichts, das Modell liefert `offen`. Die Pflicht zur unverzüglichen Weiterleitung hat keine Rechenregel.
* **Abs 3 Satz 1:** Der Kostenträger ist antragsberechtigt, wenn die Voraussetzungen des Anspruchsübergangs nach § 13 vorliegen; diese Wertung liefert der Aufrufer (Voreinstellung offen).

## Nicht modelliert

* @nicht-modelliert p22/abs2: Verweis auf die örtliche Zuständigkeit nach den Vorschriften des jeweiligen Entscheidungsträgers; keine eigene Regel des BPGG.
* @nicht-modelliert p22/abs3: Verordnungsermächtigung des Bundesministers zur Übertragung der Durchführung auf einen anderen Entscheidungsträger; Ermächtigung ohne Rechenregel.
* @nicht-modelliert p23/abs1/satz1: Kostenersatz des Bundes an die Pensionsversicherungsträger; Finanzierungsvorschrift zwischen Bund und Trägern ohne Folgen für den Anspruch.
* @nicht-modelliert p23/abs1/satz2: Abzug der Ersätze und sonstigen Erträge bei der Erfolgsrechnung; Rechnungslegung zwischen Bund und Trägern.
* @nicht-modelliert p23/abs1/satz3: Pauschale Ermittlung der Verwaltungsaufwendungen; Rechnungslegung.
* @nicht-modelliert p23/abs1/satz4: Festsetzung der Pauschalbeträge durch den Minister; Zuständigkeitsvorschrift ohne Rechenregel.
* @nicht-modelliert p23/abs2: Kostenersatz an die Unfallversicherungsträger und eigener Rechenkreis der Pensionsversicherungsanstalt; Finanzierungs- und Rechnungsvorschrift zwischen Bund und Trägern.
* @nicht-modelliert p23/abs3: Kostenersatz an die ÖBB-Gesellschaft und ab 2012 an die Versicherungsanstalt; zeitlich überholte Finanzierungsvorschrift.
* @nicht-modelliert p23/abs3a: Pflicht der ÖBB-Gesellschaft zur Bereitstellung ihrer IT-Systeme; Verpflichtung zwischen Unternehmen und Träger.
* @nicht-modelliert p23/abs3b: Eigener Rechenkreis der Versicherungsanstalt; Rechnungslegung.
* @nicht-modelliert p23/abs3c: Ausgleichszahlungen der ÖBB-Holding an die Versicherungsanstalt (0,8 vH des Beitragsaufkommens, Vorfinanzierung); Finanzierung zwischen Unternehmen und Träger ohne Folgen für den Anspruch.
* @nicht-modelliert p23/abs3d: Kein Anspruch der ÖBB-Holding gegen den Bund; Finanzierung.
* @nicht-modelliert p23/abs4: Monatliche Bevorschussung des Kostenersatzes durch den Bund nach Kassenlage; Finanzierung.
* @nicht-modelliert p23/abs5: Kostenersatz an die Pensionsversicherungsanstalt und die Versicherungsanstalt für bestimmte Bezieher und Bevorschussung; Finanzierung.

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 38 Mutanten, 36 gültig, 36 getötet, 0 überlebt, 2 ungültig.

* **Überlebende:** Keine.
* **Sätze ohne brechenden Mutanten:** Keine.
* **Definitionen ohne gültigen Mutanten:** Keine.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 25 BPGG, OGH RS0110818, RS0106708, RS0112454 | `traeger_beispiele`, `antragNoetig_beispiele`, `richtigEingebracht_beispiele`, `antragsberechtigt_beispiele`

namespace AustrianLawLean.BPGG.Entscheidungstraeger

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zuständigkeit nach Personenkreisen (§ 22 Abs 1) -/

/-- Die Personenkreise des § 3 Abs 1, wie § 22 Abs 1 sie zusammenfasst. `z1ab` steht für Z 1 lit a bis d, f und h sowie Z 7 (Bezieher von Vollrente, Pension oder Sonderruhegeld),
`z1eg` für Z 1 lit e und g; `z4aik` für Z 4 lit a bis i und k, `z4jl` für lit j und l. Bei Z 1 und Z 2 ist anzugeben, ob die Allgemeine Unfallversicherungsanstalt die Leistung gewähren würde.
@key p22/abs1/satz1 -/
inductive Kreis22 where
  /-- Z 1 lit a bis d, f, h und Z 7; `auva`: Die Allgemeine Unfallversicherungsanstalt ist für die Vollrente zuständig. -/
  | z1ab (auva : Bool)
  /-- Z 1 lit e und g. -/
  | z1eg
  /-- Z 2 und 3: `auva` wie oben. -/
  | z2z3 (auva : Bool)
  /-- Z 4 lit a bis i und k sowie Z 9. -/
  | z4aik
  /-- Z 4 lit j und l. -/
  | z4jl
  /-- Z 5, 6, 8 und 10. -/
  | z5z6z8z10
  /-- Der Personenkreis des § 3a. -/
  | p3a
  deriving DecidableEq, Repr

/-- Die zuständigen Entscheidungsträger nach § 22 Abs 1. -/
inductive Traeger where
  /-- Der für die Vollrente, Pension oder das Sonderruhegeld zuständige Sozialversicherungsträger (Z 1). -/
  | leistungstraeger
  /-- Der zuständige Unfallversicherungsträger (Z 2). -/
  | unfallversicherung
  /-- Die Pensionsversicherungsanstalt (Z 1 und Z 2 im Bereich der Allgemeinen Unfallversicherungsanstalt sowie Z 5). -/
  | pensionsversicherungsanstalt
  /-- Die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau (Z 3 und Z 4; beide Ziffern nennen dieselbe Anstalt, sie unterscheiden sich nur im Kostenersatz nach § 23 Abs 3 bis 3d,
  der nicht modelliert ist). -/
  | bvaeb
  deriving DecidableEq, Repr

/-- **§ 22 Abs 1:** Der zuständige Entscheidungsträger je Personenkreis.
@key p22/abs1/satz1
@key p22/abs1/z1
@key p22/abs1/z2
@key p22/abs1/z3
@key p22/abs1/z4
@key p22/abs1/z5 -/
def traeger : Kreis22 → Traeger
  | .z1ab false => .leistungstraeger
  | .z1ab true => .pensionsversicherungsanstalt
  | .z1eg => .pensionsversicherungsanstalt
  | .z2z3 false => .unfallversicherung
  | .z2z3 true => .pensionsversicherungsanstalt
  | .z4aik => .bvaeb
  | .z4jl => .bvaeb
  | .z5z6z8z10 => .pensionsversicherungsanstalt
  | .p3a => .pensionsversicherungsanstalt

/-! ## Verfahrensrecht (§ 24) -/

/-- Das anzuwendende Verfahrensrecht nach § 24: vor den Sozialversicherungsträgern die genannten Bestimmungen des ASVG, vor den übrigen Entscheidungsträgern das AVG
(ohne § 45 Abs 3 und § 68 Abs 2 AVG).
@key p24/t1 -/
inductive Verfahren where
  /-- §§ 354, 358 bis 361, 362a bis 367 ASVG. -/
  | asvg
  /-- AVG mit Ausnahme von § 45 Abs 3 und § 68 Abs 2. -/
  | avg
  deriving DecidableEq, Repr

/-- Die Entscheidungsträger des § 22 Abs 1 sind Sozialversicherungsträger (Leistungsträger, Unfallversicherungsträger, Pensionsversicherungsanstalt, Versicherungsanstalt öffentlich Bediensteter,
Eisenbahnen und Bergbau); das AVG gilt damit nur vor den übrigen Entscheidungsträgern (Übertragung nach § 22 Abs 3 und das Bundesamt für Soziales und Behindertenwesen in §§ 21d, 21e). -/
def istSozialversicherungstraeger : Traeger → Bool
  | .leistungstraeger => true
  | .unfallversicherung => true
  | .pensionsversicherungsanstalt => true
  | .bvaeb => true

/-- **§ 24:** Das Verfahrensrecht je Art des Entscheidungsträgers.
@key p24/t1 -/
def verfahrenFuer (sozialversicherungstraeger : Bool) : Verfahren := if sozialversicherungstraeger then .asvg else .avg

/-- Das Ergebnis einer Fristrechnung nach dem Verfahrensrecht: Im AVG-Zweig der Tag nach den Bausteinen von `AustrianLawLean.AVG.Fristen` (§ 32, § 33 Abs 2 AVG); im ASVG-Zweig `none` (offen),
solange die Fristregeln der §§ 354, 358 bis 361, 362a bis 367 ASVG nicht gelesen sind. -/
def nachVerfahren {α : Type} (v : Verfahren) (avgErgebnis : α) : Option α :=
  match v with
  | .avg => some avgErgebnis
  | .asvg => none

/-! ## Antragstellung (§ 25 Abs 1 bis 3) -/

/-- **§ 25 Abs 1 Satz 1:** Leistungen sind auf Antrag geltend zu machen, außer bei einem amtswegigen Verfahren eines Unfallversicherungsträgers zur Feststellung der Voraussetzungen nach §§ 4 und 4a.
@key p25/abs1/satz1 -/
inductive Einleitung where
  /-- Ein amtswegiges Verfahren eines Unfallversicherungsträgers nach §§ 4 und 4a. -/
  | amtswegigUnfallversicherung
  /-- Jede andere Einleitung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ob ein Antrag nötig ist: außer bei amtswegiger Einleitung durch den Unfallversicherungsträger.
@key p25/abs1/satz1 -/
def antragNoetig : Einleitung → Bool
  | .amtswegigUnfallversicherung => false
  | .sonstige => true

/-- Die Stelle, bei der der Antrag eingebracht wird.
@key p25/abs1/satz2 -/
inductive Stelle where
  /-- Der zuständige Entscheidungsträger. -/
  | zustaendig
  /-- Eine andere Behörde, ein anderer Sozialversicherungsträger, ein Gericht oder ein Gemeindeamt. -/
  | genannteStelle
  /-- Eine andere Stelle; das Gesetz sagt dazu nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 25 Abs 1 Satz 2:** Ein bei der zuständigen oder bei einer der genannten Stellen eingebrachter Antrag gilt als ursprünglich richtig eingebracht (die genannte Stelle muss ihn unverzüglich weiterleiten);
für andere Stellen sagt das Gesetz nichts.
@key p25/abs1/satz2 -/
def richtigEingebracht : Stelle → Wertung
  | .zustaendig => .ja
  | .genannteStelle => .ja
  | .andere => .offen

/-- Wer den Antrag stellt.
@key p25/abs2/satz1
@key p25/abs2/satz2
@key p25/abs3/satz1 -/
inductive Person where
  /-- Der Anspruchswerber selbst. -/
  | selbst
  /-- Der gesetzliche Vertreter nach § 1034 ABGB; `betraut`: mit der Besorgung dieser Angelegenheit betraut. -/
  | gesetzlicherVertreter (betraut : Bool)
  /-- Ein Familienmitglied oder Haushaltsangehöriger ohne Vollmacht; `zuerkennungOderErhoehung`: Der Antrag ist auf Zuerkennung oder Erhöhung gerichtet;
  `zweifel`: Besteht Zweifel über Bestand und Umfang der Vertretungsbefugnis? (Wertung.) -/
  | familienmitglied (zuerkennungOderErhoehung : Bool) (zweifel : Wertung)
  /-- Der Kostenträger bei Anspruchsübergang nach § 13; `uebergangNach13`: Liegen die Voraussetzungen des Anspruchsübergangs vor? (Wertung.) -/
  | kostentraeger (uebergangNach13 : Wertung)
  /-- Jede andere Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 25 Abs 2 und 3 Satz 1:** Antragsberechtigt sind der Anspruchswerber, der betraute gesetzliche Vertreter, Familienmitglieder und Haushaltsangehörige für Zuerkennung oder Erhöhung,
wenn kein Zweifel an der Vertretungsbefugnis besteht, und der Kostenträger bei Vorliegen der Voraussetzungen des § 13. Für andere Personen und für andere Anträge von Familienmitgliedern
sagt § 25 nichts (`offen`); ein nicht betrauter gesetzlicher Vertreter erfüllt die Bedingung des Abs 2 Satz 1 nicht.
@key p25/abs2/satz1
@key p25/abs2/satz2
@key p25/abs3/satz1 -/
def antragsberechtigt : Person → Wertung
  | .selbst => .ja
  | .gesetzlicherVertreter true => .ja
  | .gesetzlicherVertreter false => .nein
  | .familienmitglied true zweifel => Wertung.nicht zweifel
  | .familienmitglied false _ => .offen
  | .kostentraeger w => w
  | .sonstige => .offen

/-- **§ 25 Abs 3 Satz 2:** Die Antragstellung durch den Kostenträger gilt als Verständigung nach § 13 Abs 2.
@key p25/abs3/satz2 -/
def gilt13Abs2 : Person → Bool
  | .kostentraeger _ => true
  | _ => false

/-! ## Zurückweisung von Wiederholungsanträgen (§ 25 Abs 4) -/

/-- Ob seit der Rechtskraft der letzten Entscheidung ein Jahr verstrichen ist: erst nach dem Jahrestag (Annahme, siehe Spannungen). -/
def jahrVerstrichen (rechtskraft antragstag : Datum) : Bool :=
  Datum.lt (Datum.plusJahre rechtskraft 1) antragstag

/-- **§ 25 Abs 4 und RS0112454:** Ein Antrag auf Zuerkennung oder Erhöhung ist ohne Ermittlungsverfahren zurückzuweisen, wenn noch kein Jahr seit der Rechtskraft verstrichen ist und
keine wesentliche Änderung der Anspruchsvoraussetzungen glaubhaft bescheinigt ist. Die Wertung `aenderungBescheinigt` liefert der Aufrufer; ein feststehendes „nein“ der
Zeitbedingung schlägt die offene Wertung.
@key p25/abs4 -/
def zurueckzuweisen (rechtskraft antragstag : Datum) (aenderungBescheinigt : Wertung) : Wertung :=
  if jahrVerstrichen rechtskraft antragstag then .nein
  else Wertung.nicht aenderungBescheinigt

/-! ## Sätze -/

/-- Zuständigkeit je Personenkreis: Leistungsträger; im Bereich der Allgemeinen Unfallversicherungsanstalt die Pensionsversicherungsanstalt; Z 2 und 3 der Unfallversicherungsträger;
Z 4 und 9 die Versicherungsanstalt öffentlich Bediensteter (getrennt nach lit j und l); Z 5, 6, 8, 10, Z 1 lit e und g und § 3a die Pensionsversicherungsanstalt. -/
theorem traeger_beispiele :
    traeger (.z1ab false) = .leistungstraeger ∧ traeger (.z1ab true) = .pensionsversicherungsanstalt ∧ traeger .z1eg = .pensionsversicherungsanstalt ∧
    traeger (.z2z3 false) = .unfallversicherung ∧ traeger (.z2z3 true) = .pensionsversicherungsanstalt ∧
    traeger .z4aik = .bvaeb ∧ traeger .z4jl = .bvaeb ∧ traeger .z5z6z8z10 = .pensionsversicherungsanstalt ∧ traeger .p3a = .pensionsversicherungsanstalt := by
  decide

/-- Das Verfahrensrecht: vor den Sozialversicherungsträgern ASVG, sonst AVG; jeder Entscheidungsträger des § 22 Abs 1 ist ein Sozialversicherungsträger; AVG-Fristergebnisse gibt es nur im AVG-Zweig. -/
theorem verfahren_beispiele :
    verfahrenFuer true = .asvg ∧ verfahrenFuer false = .avg ∧
    (∀ k, verfahrenFuer (istSozialversicherungstraeger (traeger k)) = .asvg) ∧
    nachVerfahren .avg 5 = some 5 ∧ nachVerfahren .asvg 5 = none := by
  refine ⟨rfl, rfl, ?_, rfl, rfl⟩
  intro k
  have h : ∀ t, istSozialversicherungstraeger t = true := by intro t; cases t <;> rfl
  simp [h, verfahrenFuer]

/-- Ohne Antrag nur bei amtswegiger Einleitung durch den Unfallversicherungsträger. -/
theorem antragNoetig_beispiele : antragNoetig .amtswegigUnfallversicherung = false ∧ antragNoetig .sonstige = true := by
  decide

/-- Richtig eingebracht: beim zuständigen Träger und bei den genannten Stellen; sonst offen (nie `nein`). -/
theorem richtigEingebracht_beispiele :
    richtigEingebracht .zustaendig = .ja ∧ richtigEingebracht .genannteStelle = .ja ∧ richtigEingebracht .andere = .offen := by
  decide

/-- Antragsberechtigung: Anspruchswerber, betrauter Vertreter, Familienmitglied ohne Zweifel für Zuerkennung oder Erhöhung; Zweifel schließt aus; offene Zweifel bleiben offen;
andere Anträge von Familienmitgliedern und andere Personen offen; nicht betrauter Vertreter nein; Kostenträger je nach Voraussetzung des § 13. -/
theorem antragsberechtigt_beispiele :
    antragsberechtigt .selbst = .ja ∧ antragsberechtigt (.gesetzlicherVertreter true) = .ja ∧ antragsberechtigt (.gesetzlicherVertreter false) = .nein ∧
    antragsberechtigt (.familienmitglied true .nein) = .ja ∧ antragsberechtigt (.familienmitglied true .ja) = .nein ∧
    antragsberechtigt (.familienmitglied true .offen) = .offen ∧ antragsberechtigt (.familienmitglied false .nein) = .offen ∧
    antragsberechtigt (.kostentraeger .ja) = .ja ∧ antragsberechtigt (.kostentraeger .nein) = .nein ∧ antragsberechtigt (.kostentraeger .offen) = .offen ∧
    antragsberechtigt .sonstige = .offen := by
  decide

/-- Nur der Kostenträger löst die Verständigung nach § 13 Abs 2 aus. -/
theorem gilt13Abs2_beispiele :
    gilt13Abs2 (.kostentraeger .ja) = true ∧ gilt13Abs2 .selbst = false ∧ gilt13Abs2 (.familienmitglied true .nein) = false ∧
    gilt13Abs2 (.gesetzlicherVertreter true) = false ∧ gilt13Abs2 .sonstige = false := by
  decide

/-- Das Jahr: Rechtskraft 10. 3. 2025; am Jahrestag 10. 3. 2026 noch nicht verstrichen, am 11. 3. 2026 verstrichen; Rechtskraft am 29. 2. 2024 hat am 28. 2. 2025 oder 1. 3. 2025 nach der Rechenregel von
`Datum.plusJahre` die gezeigte Lage. -/
theorem jahrVerstrichen_beispiele :
    jahrVerstrichen ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = false ∧ jahrVerstrichen ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = true ∧
    jahrVerstrichen ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ = false ∧ jahrVerstrichen ⟨2025, 3, 10⟩ ⟨2026, 3, 9⟩ = false := by
  decide

/-- Zurückweisung: innerhalb des Jahres ohne bescheinigte Änderung ja; mit bescheinigter Änderung nein; offene Bescheinigung offen; nach dem Jahr nie. -/
theorem zurueckzuweisen_beispiele :
    zurueckzuweisen ⟨2025, 3, 10⟩ ⟨2025, 9, 1⟩ .nein = .ja ∧ zurueckzuweisen ⟨2025, 3, 10⟩ ⟨2025, 9, 1⟩ .ja = .nein ∧
    zurueckzuweisen ⟨2025, 3, 10⟩ ⟨2025, 9, 1⟩ .offen = .offen ∧
    zurueckzuweisen ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ .nein = .ja ∧ zurueckzuweisen ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ .nein = .nein ∧
    zurueckzuweisen ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ .offen = .nein := by
  decide

end AustrianLawLean.BPGG.Entscheidungstraeger
