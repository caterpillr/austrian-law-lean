import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Prüfungsbericht, Bestätigungs- und Zusicherungsvermerk und Verantwortlichkeit des Abschlussprüfers (§§ 272, 273, 274, 274a, 275, 276 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 272 (`NOR40181536`), § 273 (`NOR40275577`), § 274 (`NOR40275578`), § 274a (`NOR40275589`), § 275 (`NOR40275579`), § 276 (`NOR12021996`).

Vierter Abschnitt, Erster Titel, dritter Teil. Modelliert sind die Rechte des Prüfers gegenüber Vertretern, Mutter- und Tochterunternehmen und deren Prüfern (§ 272), der Inhalt des Prüfungsberichts (§ 273), der Bestandteile und die Form des
Bestätigungs- und Zusicherungsvermerks (§§ 274, 274a), die Haftungsgrenzen nach Größenklasse, Verjährung, Dritthaftung und Aufteilung bei Überschreiten des Höchstbetrags (§ 275 mit den Rechtssätzen) und die Zuständigkeit bei Meinungsverschiedenheiten
(§ 276). Wiederverwendet sind `Rechnungslegung.klasse` und `Merkmale`, `RechnungslegungFristen.rechtzeitigBis` und der Baustein `RechnungslegungBausteine.befugnis`.

Zitate:
* **§ 272 UGB:**
  * § 272 Abs 1 Satz 1: „Die gesetzlichen Vertreter der Gesellschaft haben dem Abschlußprüfer den Jahresabschluß und den Lagebericht unverzüglich nach der Aufstellung vorzulegen.“
  * § 272 Abs 1 Satz 2: „Sie haben ihm zu gestatten, die Bücher und Schriften der Gesellschaft sowie die Vermögensgegenstände und Schulden zu prüfen.“
  * § 272 Abs 2 Satz 1: „Der Abschlußprüfer kann von den gesetzlichen Vertretern alle Aufklärungen und Nachweise verlangen, die er für eine sorgfältige Prüfung als notwendig ansieht.“
  * § 272 Abs 2 Satz 2: „Er hat diese Rechte sowie die gemäß Abs. 1 auch schon vor Aufstellung des Jahresabschlusses.“
  * § 272 Abs 2 Satz 3: „Soweit er es für eine sorgfältige Prüfung als notwendig ansieht, hat der Abschlußprüfer diese Rechte auch gegenüber Mutter- und Tochterunternehmen.“
  * § 272 Abs 3 Satz 1: „Die gesetzlichen Vertreter einer Gesellschaft, die einen Konzernabschluß aufzustellen hat, haben dem Abschlußprüfer des Konzernabschlusses den Konzernabschluß, den Konzernlagebericht, die Jahresabschlüsse, Lageberichte und, wenn eine Prüfung stattgefunden hat, die Prüfungsberichte des Mutterunternehmens und der Tochterunternehmen vorzulegen.“
  * § 272 Abs 3 Satz 2: „Der Abschlußprüfer hat die Rechte gemäß Abs. 1 und Abs. 2 bei dem Mutterunternehmen und den Tochterunternehmen, die Rechte gemäß Abs. 2 auch gegenüber den Abschlußprüfern des Mutterunternehmens und der Tochterunternehmen.“
  * § 272 Abs 4: „Ist die Kapitalgesellschaft als Tochterunternehmen in den Konzernabschluss eines Mutterunternehmens einbezogen, das seinen Sitz nicht in einem Mitgliedstaat der Europäischen Union oder in einem anderen Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum hat, so kann der Prüfer nach Abs. 2 zur Verfügung gestellte Unterlagen an den Abschlussprüfer des Konzernabschlusses weitergeben, soweit diese für die Prüfung des Konzernabschlusses des Mutterunternehmens erforderlich sind.“
* **§ 273 UGB:**
  * § 273 Abs 1 Satz 1: „Der Abschlussprüfer hat über das Ergebnis der Prüfung schriftlich zu berichten.“
  * § 273 Abs 1 Satz 2: „Im Bericht ist insbesondere festzustellen, ob die Buchführung, der Jahresabschluss, der Lagebericht, der Konzernabschluss und der Konzernlagebericht den gesetzlichen Vorschriften entsprechen und der Corporate Governance-Bericht (§ 243c) und der konsolidierte Corporate Governance-Bericht (§ 267b) aufgestellt worden sind sowie ob die gesetzlichen Vertreter die verlangten Aufklärungen und Nachweise erbracht haben.“
  * § 273 Abs 1 Satz 3: „Im Prüfungsbericht zum Konzernabschluss ist auch festzustellen, ob die für die Übernahme in den Konzernabschluss maßgeblichen Vorschriften beachtet worden sind.“
  * § 273 Abs 1 Satz 4: „Die Posten des Jahresabschlusses sind aufzugliedern und zu erläutern.“
  * § 273 Abs 1 Satz 5: „Nachteilige Veränderungen der Vermögens-, Finanz- und Ertragslage gegenüber dem Vorjahr und Verluste, die das Jahresergebnis nicht unwesentlich beeinflusst haben, sind anzuführen und zu erläutern.“
  * § 273 Abs 1 Satz 6: „Werden Tatsachen nach Abs. 2 und 3 nicht festgestellt, so ist dies im Bericht ausdrücklich festzuhalten.“
  * § 273 Abs 2 Satz 1: „Stellt der Abschlussprüfer bei Wahrnehmung seiner Aufgaben Tatsachen fest, die den Bestand des geprüften Unternehmens oder Konzerns gefährden oder seine Entwicklung wesentlich beeinträchtigen können oder die schwerwiegende Verstöße der gesetzlichen Vertreter oder von Arbeitnehmern gegen Gesetz, Gesellschaftsvertrag oder Satzung erkennen lassen, so hat er darüber unverzüglich zu berichten.“
  * § 273 Abs 2 Satz 2: „Darüber hinaus hat er unverzüglich über wesentliche Schwächen bei der internen Kontrolle des Rechnungslegungsprozesses zu berichten.“
  * § 273 Abs 3: „Der Abschlussprüfer hat auch unverzüglich zu berichten, wenn bei der Prüfung des Jahresabschlusses das Vorliegen der Voraussetzungen für die Vermutung eines Reorganisationsbedarfs (§ 22 Abs. 1 Z 1 URG) festgestellt wird; im Bericht sind in diesem Fall die Eigenmittelquote (§ 23 URG) und die fiktive Schuldentilgungsdauer (§ 24 URG) anzugeben.“
  * § 273 Abs 4 Satz 1: „Der Abschlussprüfer hat diese Berichte zu unterzeichnen und den gesetzlichen Vertretern sowie den Mitgliedern des Aufsichtsrats vorzulegen.“
  * § 273 Abs 4 Satz 2: „Ist bei einem unbeschränkt haftenden Gesellschafter einer unternehmerisch tätigen eingetragenen Personengesellschaft im Sinn des § 221 Abs. 5 ein Aufsichtsrat eingerichtet, so hat der Abschlussprüfer den Bericht hinsichtlich der Personengesellschaft auch den Mitgliedern dieses Aufsichtsrats vorzulegen.“
  * § 273 Abs 5: „Ein Abschlussprüfer, der sowohl den Jahresabschluss als auch den Konzernabschluss eines Unternehmens prüft, kann die Prüfungsberichte zum Jahresabschluss und zum Konzernabschluss zusammenfassen.“
* **§ 274 UGB:**
  * § 274 Abs 1 Satz 1: „Der Abschlussprüfer hat das Ergebnis seiner Prüfung in einem Bestätigungsvermerk zusammenzufassen.“
  * § 274 Abs 1 Satz 2: „Der Bestätigungsvermerk umfasst“
  * § 274 Abs 1 Z 1: „eine Einleitung, die zumindest das Unternehmen angibt, dessen Jahresabschluss beziehungsweise Konzernabschluss Gegenstand der Abschlussprüfung ist, weiters den Abschlussstichtag und den Abschlusszeitraum sowie die Rechnungslegungsgrundsätze, nach denen der Abschluss aufgestellt wurde,“
  * § 274 Abs 1 Z 2: „eine Beschreibung der Art und des Umfanges der Abschlussprüfung, die zumindest Angaben über die Prüfungsgrundsätze enthält, nach denen die Abschlussprüfung durchgeführt wurde, sowie“
  * § 274 Abs 1 Z 3: „ein Prüfungsurteil, das entweder ein uneingeschränktes, ein eingeschränktes oder ein negatives ist und zweifelsfrei Auskunft darüber gibt, ob nach Auffassung des Abschlussprüfers der Jahresabschluss oder Konzernabschluss den gesetzlichen Vorschriften entspricht und unter Beachtung der maßgeblichen Rechnungslegungsgrundsätzen ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Unternehmens oder des Konzerns vermittelt.“
  * § 274 Abs 2: „Ist der Abschlussprüfer nicht in der Lage, ein Prüfungsurteil abzugeben, so hat er dies im Bestätigungsvermerk anzugeben.“
  * § 274 Abs 3: „Im Bestätigungsvermerk ist auf alle anderen Umstände zu verweisen, auf die der Abschlussprüfer in besonderer Weise aufmerksam gemacht hat, ohne das Prüfungsurteil einzuschränken.“
  * § 274 Abs 4: „Der Bestätigungsvermerk muss eine Erklärung zu etwaigen wesentlichen Unsicherheiten in Verbindung mit den Ereignissen oder Gegebenheiten enthalten, die erhebliche Zweifel an der Fähigkeit des Unternehmens zur Fortführung der Unternehmenstätigkeit aufwerfen können.“
  * § 274 Abs 5: „Der Bestätigungsvermerk umfasst ferner ein Urteil und eine Erklärung gemäß § 268 Abs. 1 Z 1 und 3, die auf den im Lauf der Prüfung durchgeführten Arbeiten basieren.“
  * § 274 Abs 5a: „Ein Abschlussprüfer, der sowohl den Jahresabschluss als auch den Konzernabschluss eines Unternehmens prüft, kann die Bestätigungsvermerke zum Jahresabschluss und zum Konzernabschluss zusammenfassen.“
  * § 274 Abs 6 Satz 1: „Wurde die Abschlussprüfung von mehr als einem Abschlussprüfer durchgeführt, so haben sie sich auf die Ergebnisse der Abschlussprüfung zu einigen und einen gemeinsamen Bestätigungsvermerk und ein gemeinsames Prüfungsurteil zu erteilen.“
  * § 274 Abs 6 Satz 2: „Bei Uneinigkeit hat jeder Abschlussprüfer ein eigenes Urteil in einem gesonderten Absatz des Bestätigungsvermerks abzugeben und die Gründe für die Uneinigkeit darzulegen.“
  * § 274 Abs 7 Satz 1: „Der Bestätigungsvermerk ist vom Abschlussprüfer unter Angabe des Datums und des Ortes der Niederlassung zu unterzeichnen.“
  * § 274 Abs 7 Satz 2: „Wird eine Abschlussprüfung von einer Prüfungsgesellschaft durchgeführt, so ist der Bestätigungsvermerk zumindest vom verantwortlichen Abschlussprüfer zu unterzeichnen.“
  * § 274 Abs 7 Satz 3: „Sind mehr als ein Abschlussprüfer gleichzeitig beauftragt worden, so ist der Bestätigungsvermerk von allen verantwortlichen Abschlussprüfern zu unterzeichnen, welche die Abschlussprüfung durchgeführt haben.“
  * § 274 Abs 8 Satz 1: „Der Bestätigungsvermerk ist schriftlich zu verfassen und hat die Ergebnisse der Prüfung deutlich und in übersichtlicher Form darzustellen.“
  * § 274 Abs 8 Satz 2: „Der Bestätigungsvermerk ist auch in den Prüfungsbericht (§ 273) aufzunehmen.“
* **§ 274a UGB:**
  * § 274a Abs 1 Satz 1: „Der Abschlussprüfer hat das Ergebnis der Prüfung der Nachhaltigkeitsberichterstattung in einem Zusicherungsvermerk zusammenzufassen.“
  * § 274a Abs 1 Satz 2: „Der Zusicherungsvermerk umfasst“
  * § 274a Abs 1 Z 1: „eine Einleitung, die zumindest das Unternehmen angibt, dessen Nachhaltigkeitsberichterstattung auf Einzel- oder konsolidierter Ebene Gegenstand der Prüfung der Nachhaltigkeitsberichterstattung ist, weiters den Zeitraum, auf den sich der Vermerk bezieht, und den Rahmen für die Nachhaltigkeitsberichterstattung, der verwendet wurde,“
  * § 274a Abs 1 Z 2: „eine Beschreibung der Art und des Umfanges der Prüfung der Nachhaltigkeitsberichterstattung, die zumindest Angaben über die Standards enthält, nach denen die Prüfung durchgeführt wurde, sowie“
  * § 274a Abs 1 Z 3: „das Prüfungsurteil nach § 268 Abs. 1 Z 2, das entweder ein uneingeschränktes, ein eingeschränktes oder ein negatives ist und zweifelsfrei Auskunft darüber gibt, ob nach Auffassung des Abschlussprüfers die Nachhaltigkeitsberichterstattung den gesetzlichen Vorgaben entspricht.“
  * § 274a Abs 2: „§ 274 Abs. 2, 3 und 6 bis 8 sind sinngemäß anzuwenden.“
  * § 274a Abs 3 Satz 1: „Wenn der Abschlussprüfer des Jahresabschlusses auch die Prüfung der Nachhaltigkeitsberichterstattung durchführt, kann der Zusicherungsvermerk als gesonderter Abschnitt in den Bestätigungsvermerk aufgenommen werden.“
  * § 274a Abs 3 Satz 2: „Dasselbe gilt, wenn der Abschlussprüfer des Konzernabschlusses auch die konsolidierte Nachhaltigkeitsberichterstattung prüft.“
* **§ 275 UGB:**
  * § 275 Abs 1 Satz 1: „Der Abschlussprüfer, seine Gehilfen und die bei der Prüfung mitwirkenden gesetzlichen Vertreter einer Prüfungsgesellschaft sind zur Verschwiegenheit verpflichtet.“
  * § 275 Abs 1 Satz 2: „Sie dürfen nicht unbefugt Geschäfts- und Betriebsgeheimnisse verwerten, die sie bei ihrer Tätigkeit erfahren haben.“
  * § 275 Abs 1 Satz 3: „Wer vorsätzlich oder fahrlässig seine Pflichten verletzt, ist der Gesellschaft und, wenn ein verbundenes Unternehmen geschädigt worden ist, auch diesem zum Ersatz des daraus entstehenden Schadens verpflichtet.“
  * § 275 Abs 1 Satz 4: „Mehrere Personen haften als Gesamtschuldner.“
  * § 275 Abs 1 Satz 5: „Der Abschlussprüfer hat dem nachfolgenden Abschlussprüfer auf schriftliches Verlangen Zugang zu den relevanten Informationen über das geprüfte Unternehmen und über die zuletzt durchgeführte Abschlussprüfung zu gewähren.“
  * § 275 Abs 1 Satz 6: „Dasselbe gilt im Verhältnis zwischen dem Abschlussprüfer und dem Prüfer der Nachhaltigkeitsberichterstattung.“
  * § 275 Abs 2 Satz 1: „Der Abschlussprüfer ist zur gewissenhaften und unparteiischen Prüfung verpflichtet.“
  * § 275 Abs 2 Satz 2: „Verletzt er vorsätzlich oder fahrlässig diese Pflicht, so ist er der Gesellschaft und, wenn ein verbundenes Unternehmen geschädigt worden ist, auch diesem zum Ersatz des daraus entstehenden Schadens verpflichtet.“
  * § 275 Abs 2 Satz 3: „Mehrere Abschlussprüfer haften als Gesamtschuldner.“
  * § 275 Abs 2 Satz 4: „Die Ersatzpflicht ist bei Fahrlässigkeit bei der Prüfung einer kleinen oder mittelgroßen Gesellschaft (§ 221 Abs. 2) mit zwei Millionen Euro, bei Prüfung einer großen Gesellschaft (§ 221 Abs. 3) mit vier Millionen Euro, bei Prüfung einer großen Gesellschaft, bei der das Fünffache eines der in Euro ausgedrückten Größenmerkmale einer großen Gesellschaft überschritten wird, mit acht Millionen Euro und bei Prüfung einer großen Gesellschaft, bei der das Zehnfache eines der in Euro ausgedrückten Größenmerkmale einer großen Gesellschaft überschritten wird, mit zwölf Millionen Euro beschränkt; § 221 Abs. 4 bis 6 gilt sinngemäß.“
  * § 275 Abs 2 Satz 5: „Für die Ersatzpflicht wegen Pflichtverletzungen anlässlich der Prüfung der Nachhaltigkeitsberichterstattung gelten noch einmal die im vierten Satz genannten Haftungsgrenzen.“
  * § 275 Abs 2 Satz 6: „Diese Beschränkungen für eine Prüfung gelten auch, wenn an ihr mehrere Abschlussprüfer beteiligt gewesen oder mehrere zum Ersatz verpflichtende Handlungen begangen worden sind, und ohne Rücksicht darauf, ob andere Beteiligte vorsätzlich gehandelt haben.“
  * § 275 Abs 2 Satz 7: „Sie gelten jedoch nicht für den Abschlussprüfer, der in Kenntnis oder in grob fahrlässiger Unkenntnis seiner Befangenheit oder Ausgeschlossenheit gehandelt hat.“
  * § 275 Abs 3: „Die Verpflichtung zur Verschwiegenheit besteht, wenn eine Prüfungsgesellschaft Abschlußprüfer ist, auch gegenüber dem Aufsichtsrat der Prüfungsgesellschaft und dessen Mitgliedern.“
  * § 275 Abs 4: „Die Ersatzpflicht nach diesen Vorschriften kann durch Vertrag weder ausgeschlossen noch beschränkt werden.“
  * § 275 Abs 5: „Die Ansprüche aus diesen Vorschriften verjähren in fünf Jahren.“
* **§ 276 UGB:**
  * § 276: „Bei Meinungsverschiedenheiten zwischen dem Abschlußprüfer und der Gesellschaft über die Auslegung und Anwendung von gesetzlichen Vorschriften sowie von Bestimmungen des Gesellschaftsvertrags oder der Satzung über den Jahresabschluß, Lagebericht, Konzernabschluß oder Konzernlagebericht entscheidet auf Antrag des Abschlußprüfers oder der gesetzlichen Vertreter der Gesellschaft ausschließlich der für den Sitz des Unternehmens zuständige, zur Ausübung der Gerichtsbarkeit in Handelssachen berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 272 (0 Treffer), § 273 (3 Treffer), § 274 (5 Treffer), § 274a (0 Treffer), § 275 (16 Treffer, 10 gelesen), § 276 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 273, OGH **RS0114297** (`ECLI:AT:OGH0002:2000:RS0114297`, 8Ob141/99i; 4Ob89/04y; 1Ob144/03p; 8Ob76/15g; 6Ob207/20i; 6Ob135/22d; 5Ob62/24i; 2024-09-03): »Bei den §§ 273 bis 275 HGB handelt es sich um Schutzgesetze im Sinne des § 1311 ABGB, die den Zweck haben, die geprüfte Gesellschaft vor Vermögensschäden zu schützen.« Einordnung: Die §§ 273 bis 275 sind Schutzgesetze im Sinn des § 1311 ABGB zum Schutz der geprüften Gesellschaft vor Vermögensschäden. Die Schutzgesetzhaftung nach § 1311 ABGB ist nicht Gegenstand dieses Moduls; nicht modelliert.
* § 273, OGH **RS0114296** (`ECLI:AT:OGH0002:2000:RS0114296`, 8Ob141/99i; 8Ob76/15g; 6Ob207/20i; 5Ob62/24i; 2024-09-03): »Vom Schutzzweck der Vorschriften über die Abschlussprüfung ist auch die Aufdeckung einer vorsätzlich unrichtigen Rechnungslegung durch den Vorstand und damit die Verhinderung einer weiteren Schädigung der Gesellschaft durch weiteres rechtswidriges Verhalten des Vorstands umfasst; wäre eine sorgfältige Prüfung geeignet gewesen, Maßnahmen auszulösen, die eine weitere Schädigung der Gesellschaft allenfalls verhindert hätten, ist es Sache des Prüfers, zu behaupten und zu beweisen, dass der Schaden auch bei rechtmäßigen Alternativverhalten des Prüfers eingetreten wäre.« Einordnung: Beweislast des Prüfers für rechtmäßiges Alternativverhalten; eine Beweislastverteilung lässt sich in einem Ja/Nein-Modell der Tatbestände nicht abbilden. Nicht modelliert.
* § 273, OGH **RS0130743** (`ECLI:AT:OGH0002:2016:RS0130743`, 8Ob76/15g; 6Ob207/20i; 5Ob62/24i; 2024-09-03): »Ein haftpflichtiger Abschlussprüfer kann sich zu seiner Entlastung gegenüber der Gesellschaft nicht auf vom Vorstand oder Geschäftsführer verschuldete Fehler berufen. Die Tätigkeit des Prüfers für die Gesellschaft besteht gerade in der Kontrolle ihrer Organe. Es entspricht gerade dem Schutzzweck der Abschlussprüfung, die Gesellschaft vor Schäden aus einer unrichtigen Rechnungslegung ihrer Organe zu bewahren. Der Abschlussprüfer kann sich lediglich intern an den schuldhaft handelnden Organmitgliedern regressieren.« Einordnung: Der haftpflichtige Prüfer kann sich gegenüber der Gesellschaft nicht auf Fehler der Organe berufen, nur intern regressieren. Im Modell hängt `haftetFuerSchaden` nur von Pflichtverletzung, Verschulden und Schaden ab; ein Organverschulden ist kein Parameter und kein Entlastungsgrund.
* § 274, OGH **RS0130434** (`ECLI:AT:OGH0002:2015:RS0130434`, 8Ob93/14f; 6Ob207/20i; 8Ob111/24t; 2025-03-28): »Die Beurteilung, ob eine Abschlussprüfung lege artis durchgeführt wurde, ist eine quaestio mixta, die sowohl Tatsachen- als auch Rechtselemente enthält. Was konkret von einem gewissenhaften Abschlussprüfer zu fordern ist, hängt von den Umständen des Einzelfalls ab und ist aus Sinn und Zweck der gesetzlichen Abschlussprüfung abzuleiten. Die einzufordernde Sorgfalt bemisst sich nach der aus objektiver Sicht zu beurteilenden Verkehrsauffassung. Maßgeblich ist, welcher Prüfungsstandard normativ geboten ist, um dem gesetzlichen Zweck der Abschlussprüfung gerecht zu werden.« Einordnung: Die Sorgfalt der Prüfung (lege artis) ist eine quaestio mixta, abhängig vom Einzelfall und der Verkehrsauffassung; sie lässt sich nicht berechnen. Im Modell ist das Verschulden (`vorsatzOderFahrlaessigkeit`) eine Eingabe.
* § 274, OGH **RS0130435** (`ECLI:AT:OGH0002:2015:RS0130435`, 8Ob93/14f; 8Ob144/24w; 2025-02-27): »Ohne einen konkreten Anfangsverdacht ist ein Abschlussprüfer nicht verpflichtet, der bloßen Möglichkeit von kriminellen Vorgängen nachzuspüren. Eine sorgfältige Abschlussprüfung führt aber sehr wohl zur Aufdeckung von Fehlern oder Unregelmäßigkeiten des Rechnungswesens und Schwächen einer Unternehmensstruktur, also Umständen, die Malversationen erst ermöglichen oder zumindest erleichtern. Zwar kann nicht schlechthin jeder bei der Bilanzprüfung unterlaufene Fehler eine Haftung des Prüfers für Drittschäden begründen, wohl aber Fehler, die schon ex ante beurteilt geeignet waren, das verwirklichte Anleger- oder Kreditgeberrisiko zu erhöhen. Ist die mit dem Bestätigungsvermerk des Prüfers versehene Unternehmensinformation objektiv unrichtig, weil das Rechnungswesen in Wahrheit nur mangelhaft geprüft wurde und der Jahresabschluss ein verzerrtes Bild der Lage der Gesellschaft vermittelt, liegt eine Steigerung des Risikos für potentielle Anleger oder Kreditgeber auf der Hand. Es besteht dann nicht nur die allgemeine Gefahr, dass negative wirtschaftliche Entwicklungen nicht rechtzeitig erkannt werden, sondern es steigt - gerade wenn es um Finanzanlagen geht - wesentlich auch das Risiko unentdeckter krimineller Machenschaften.« Einordnung: Ohne konkreten Anfangsverdacht keine Pflicht, der bloßen Möglichkeit krimineller Vorgänge nachzuspüren; im Modul `AbschlusspruefungPflichtBestellung` als Gegenstand der Prüfung modelliert (`Gegenstand.nachforschungOhneAnfangsverdacht`). Der Teil zur Drittschadenshaftung bei Fehlern, die das Anlegerrisiko erhöhen, ist hier nur über die Eingabe `schuldhaftUnrichtigerVermerk` in `dritthaftung` berührt.
* § 274, OGH **RS0114297** (`ECLI:AT:OGH0002:2000:RS0114297`, 8Ob141/99i; 4Ob89/04y; 1Ob144/03p; 8Ob76/15g; 6Ob207/20i; 6Ob135/22d; 5Ob62/24i; 2024-09-03): »Bei den §§ 273 bis 275 HGB handelt es sich um Schutzgesetze im Sinne des § 1311 ABGB, die den Zweck haben, die geprüfte Gesellschaft vor Vermögensschäden zu schützen.« Einordnung: Die §§ 273 bis 275 sind Schutzgesetze im Sinn des § 1311 ABGB zum Schutz der geprüften Gesellschaft vor Vermögensschäden. Die Schutzgesetzhaftung nach § 1311 ABGB ist nicht Gegenstand dieses Moduls; nicht modelliert.
* § 274, OGH **RS0114296** (`ECLI:AT:OGH0002:2000:RS0114296`, 8Ob141/99i; 8Ob76/15g; 6Ob207/20i; 5Ob62/24i; 2024-09-03): »Vom Schutzzweck der Vorschriften über die Abschlussprüfung ist auch die Aufdeckung einer vorsätzlich unrichtigen Rechnungslegung durch den Vorstand und damit die Verhinderung einer weiteren Schädigung der Gesellschaft durch weiteres rechtswidriges Verhalten des Vorstands umfasst; wäre eine sorgfältige Prüfung geeignet gewesen, Maßnahmen auszulösen, die eine weitere Schädigung der Gesellschaft allenfalls verhindert hätten, ist es Sache des Prüfers, zu behaupten und zu beweisen, dass der Schaden auch bei rechtmäßigen Alternativverhalten des Prüfers eingetreten wäre.« Einordnung: Beweislast des Prüfers für rechtmäßiges Alternativverhalten; eine Beweislastverteilung lässt sich in einem Ja/Nein-Modell der Tatbestände nicht abbilden. Nicht modelliert.
* § 274, OGH **RS0130743** (`ECLI:AT:OGH0002:2016:RS0130743`, 8Ob76/15g; 6Ob207/20i; 5Ob62/24i; 2024-09-03): »Ein haftpflichtiger Abschlussprüfer kann sich zu seiner Entlastung gegenüber der Gesellschaft nicht auf vom Vorstand oder Geschäftsführer verschuldete Fehler berufen. Die Tätigkeit des Prüfers für die Gesellschaft besteht gerade in der Kontrolle ihrer Organe. Es entspricht gerade dem Schutzzweck der Abschlussprüfung, die Gesellschaft vor Schäden aus einer unrichtigen Rechnungslegung ihrer Organe zu bewahren. Der Abschlussprüfer kann sich lediglich intern an den schuldhaft handelnden Organmitgliedern regressieren.« Einordnung: Der haftpflichtige Prüfer kann sich gegenüber der Gesellschaft nicht auf Fehler der Organe berufen, nur intern regressieren. Im Modell hängt `haftetFuerSchaden` nur von Pflichtverletzung, Verschulden und Schaden ab; ein Organverschulden ist kein Parameter und kein Entlastungsgrund.
* § 275, OGH **RS0128185** (`ECLI:AT:OGH0002:2012:RS0128185`, 10Ob88/11f; 6Ob16/13s; 8Ob14/19w; 9Ob15/19z; 8Ob99/25d; 2026-04-22): »In gleicher Weise wie die (objektiven, von der Kenntnis des Schadens und Schädigers unabhängigen) Fristen gemäß § 275 Abs 5 UGB und § 44 AktG (die nicht nur die kurze, sondern auch die lange Frist des § 1489 ABGB verdrängen) analog auf die Dritthaftung eines Abschluss- oder Gründungs-(Sacheinlagen‑)prüfers anzuwenden sind, ist auch die Präklusivfrist des § 11 Abs 7 KMG (hier: in der Fassung vor der KMG-Novelle 2005, BGBl I 2005/78) für die Verfristung der besonderen Haftung des Prospektkontrollors nach allgemeinen Grundsätzen des Zivilrechts maßgebend. Diese Frist ist somit auch auf jene Ansprüche anzuwenden, mit denen der Prospektkontrollor aus der Haftung für einen durch seine drittgerichtete Erklärung geschaffenen besonderen ‑ zusätzlichen ‑ Vertrauenstatbestand in Anspruch genommen wird.« Einordnung: Die objektive Frist des § 275 Abs 5 UGB (unabhängig von der Kenntnis) ist auf die Dritthaftung des Abschluss- oder Gründungsprüfers analog anzuwenden; die Entscheidung betrifft im Kern die Prospektkontrolle und deren Präklusivfrist. Soweit sie die Frist des § 275 Abs 5 betrifft, in `anknuepfung` berücksichtigt; die Prospektkontrolle ist nicht einschlägig.
* § 275, OGH **RS0128616** (`ECLI:AT:OGH0002:2013:RS0128616`, 3Ob230/12p; 10Ob58/12w; 10Ob56/12a; 3Ob231/12k; 2Ob241/12y; 2Ob248/12b; 2Ob250/12x; 2Ob233/12x; 7Ob225/12g; 1Ob238/12z; 6Ob175/12x; 4Ob165/12m; 7Ob33/13y; 9Ob13/13x; 2Ob169/12k; 6Ob242/12z; 9Ob60/12g; 4Ob234/12h; 6Ob243/12x; 6Ob252/12w; 9Ob24/13i; 6Ob16/13s; 4Ob145/21h; 8Ob99/25d; 2026-04-22): »Für Schadenersatzansprüche gegen den Abschlussprüfer ist die Verjährungsfrist bei bloß fahrlässigem Verschulden eine objektive, von der Kenntnis des Schadens und Schädigers unabhängige Frist (so schon 1 Ob 35/12x), bei vorsätzlichem Fehlverhalten aber eine subjektive Frist.« Einordnung: Bei bloß fahrlässigem Verschulden ist die Verjährungsfrist eine objektive, von der Kenntnis des Schadens und Schädigers unabhängige Frist, bei Vorsatz eine subjektive. Modelliert in `anknuepfung` (objektiv oder subjektiv) und `verjaehrt` (fünf Jahre als 60 Monate).
* § 275, OGH **RS0133856** (`ECLI:AT:OGH0002:2021:RS0133856`, 4Ob145/21h; 8Ob105/24k; 6Ob196/24b; 6Ob23/25p; 1Ob170/25v; 8Ob99/25d; 2026-04-22): »Auf die Schutzwirkungen des zwischen der Gesellschaft und dem Abschlussprüfer geschlossenen Vertrags können sich Dritte, deren Anlegerentscheidung nicht im Zusammenhang mit dem vom Abschlussprüfer einer Gesellschaft erteilten Bestätigungsvermerk steht, nicht berufen.« Einordnung: Dritte, deren Anlegerentscheidung nicht im Zusammenhang mit dem Bestätigungsvermerk steht, können sich nicht auf die Schutzwirkungen des Prüfungsvertrags berufen. Modelliert in `dritthaftung` (`some false`).
* § 275, OGH **RS0116076** (`ECLI:AT:OGH0002:2001:RS0116076`, 5Ob262/01t; 4Ob236/02p; 6Ob39/06p; 5Ob123/06h; 7Ob269/07w; 1Ob35/12x; 10Ob88/11f; 4Ob193/12d; 3Ob230/12p; 10Ob58/12w; 10Ob56/12a; 3Ob231/12k; 2Ob241/12y; 2Ob248/12b; 2Ob250/12x; 7Ob225/12g; 4Ob165/12m; 7Ob33/13y; 6Ob242/12z; 9Ob60/12g; 4Ob234/12h; 6Ob243/12x; 8Ob105/13v; 7Ob194/13z; 10Ob48/13a; 10Ob46/13g; 4Ob210/13f; 6Ob187/13p; 5Ob208/13v; 8Ob93/14f; 4Ob145/21h; 3Ob58/23k; 6Ob126/23g; 8Ob105/24k; 7Ob164/24d; 7Ob165/24a; 8Ob111/24t; 6Ob196/24b; 6Ob23/25p; 1Ob170/25v; 8Ob99/25d; 2026-04-22): »Der Vertrag zwischen dem Abschlussprüfer und der geprüften Gesellschaft ist ein Vertrag mit Schutzwirkung zugunsten Dritter, nämlich zugunsten jener (potentiellen) Gläubiger der geprüften Gesellschaft, die durch die Veröffentlichung des Bestätigungsvermerks angesprochen werden sollen und dann bei ihren wirtschaftlichen Dispositionen davon ausgehen können, dass Buchführung, Jahresabschluss und Lagebericht ihres (potentiellen) Schuldners nach fachmännischer Ansicht den gesetzlichen Vorschriften entsprechen. Der Prüfungsantrag wird zwar von der Gesellschaft erteilt, hat aber, weil es um die Erfüllung einer gesetzlichen Prüfpflicht geht, den zwingenden gesetzlichen Vorgaben zu entsprechen, sodass die Veröffentlichung des Bestätigungsvermerks des Abschlussprüfers und die damit bezweckte Information (potentieller) Gläubiger der geprüften Gesellschaft jedenfalls Vertragsinhalt wird.« Einordnung: Der Prüfungsvertrag ist ein Vertrag mit Schutzwirkung zugunsten Dritter (potenzielle Gläubiger, die durch die Veröffentlichung des Bestätigungsvermerks angesprochen werden). Modelliert in `dritthaftung`.
* § 275, OGH **RS0116077** (`ECLI:AT:OGH0002:2001:RS0116077`, 5Ob262/01t; 4Ob236/02p; 6Ob39/06p; 5Ob123/06h; 7Ob269/07w; 1Ob35/12x; 10Ob88/11f; 4Ob193/12d; 3Ob231/12k; 2Ob241/12y; 2Ob248/12b; 2Ob250/12x; 7Ob225/12g; 7Ob33/13y; 4Ob234/12h; 8Ob105/13v; 7Ob194/13z; 10Ob48/13a; 8Ob93/14f; 4Ob145/21h; 1Ob185/21v; 6Ob36/23x; 3Ob58/23k; 5Ob118/24z; 8Ob105/24k; 7Ob164/24d; 7Ob165/24a; 8Ob111/24t; 8Ob144/24w; 10Ob17/25k; 6Ob196/24b; 6Ob23/25p; 7Ob69/25k; 4Ob34/25s; 8Ob50/25y; 1Ob170/25v; 8Ob99/25d; 2026-04-22): »Obwohl der Abschlussprüfer nur zur geprüften Gesellschaft in einem Vertragsverhältnis steht, treffen ihn auch Schutzpflichten und Sorgfaltspflichten gegenüber (potentiellen) Gläubigern der Gesellschaft. Er hat seinen Prüfungsauftrag so zu erfüllen, dass die durch seinen Bestätigungsvermerk geschaffene Vertrauensbasis zwischen der geprüften Gesellschaft und deren (potentiellen) Gläubigern tragfähig ist und schuldet ihnen jene Sorgfalt, die eine dem Gesetz entsprechende, ordnungsgemäße Abschlussprüfung für die Ausstellung des zu veröffentlichenden Bestätigungsvermerks nach § 274 HGB verlangt. Vernachlässigt der Abschlussprüfer diese Sorgfalt und stellt deshalb einen unrichtigen Bestätigungsvermerk aus, wird er einem Dritten, der im Vertrauen auf die Verlässlichkeit dieses Bestätigungsvermerks disponiert und dadurch einen Schaden erleidet, ersatzpflichtig.« Einordnung: Der Prüfer schuldet auch (potenziellen) Gläubigern die Sorgfalt, die eine ordnungsgemäße Prüfung für den Bestätigungsvermerk verlangt; bei Vernachlässigung und unrichtigem Vermerk ist er einem Dritten, der im Vertrauen darauf disponiert und einen Schaden erleidet, ersatzpflichtig. Modelliert in `dritthaftung`.
* § 275, OGH **RS0129123** (`ECLI:AT:OGH0002:2013:RS0129123`, 8Ob105/13v; 8Ob93/14f; 4Ob145/21h; 3Ob58/23k; 6Ob126/23g; 5Ob118/24z; 8Ob105/24k; 7Ob164/24d; 7Ob165/24a; 8Ob111/24t; 8Ob144/24w; 10Ob17/25k; 6Ob196/24b; 6Ob23/25p; 7Ob69/25k; 4Ob34/25s; 8Ob50/25y; 1Ob170/25v; 8Ob99/25d; 2026-04-22): »Der Vertrag zwischen Abschlussprüfer und der geprüften Gesellschaft stellt einen Vertrag mit Schutzwirkungen zugunsten Dritter dar, der alle potentiellen Gläubiger der Gesellschaft erfasst. Stellt der Abschlussprüfer schuldhaft einen unrichtigen Bestätigungsvermerk aus, so wird er einem Dritten, der im Vertrauen auf die Verlässlichkeit des Bestätigungsvermerks disponiert und dadurch einen Schaden erleidet, ersatzpflichtig. Der geschädigte Anleger hat zu behaupten und zu beweisen, dass er seine Anlageentscheidung im Vertrauen auf den erteilten Bestätigungsvermerk getroffen und diesen zur Grundlage seiner schadensauslösenden Disposition gemacht hat.« Einordnung: Wie RS0116076 und RS0116077; zusätzlich hat der geschädigte Anleger zu behaupten und zu beweisen, dass er im Vertrauen auf den Vermerk disponiert hat. Die Beweislast ist nicht modelliert; die Eingabe `vertrauenUndDisposition` in `dritthaftung` ist das Tatbestandsmerkmal.
* § 275, OGH **RS0135503** (`ECLI:AT:OGH0002:2025:RS0135503`, 6Ob196/24b; 6Ob23/25p; 2025-06-04): »Der Sacheinlageprüfer, der die gebotene Sorgfalt vernachlässigt und deshalb einen unrichtigen Prüfbericht verfasst, wird einem Dritten, der im Vertrauen auf die Verlässlichkeit des Sacheinlageprüfberichts disponiert hat und dadurch einen Schaden erleidet, ersatzpflichtig.« Einordnung: Haftung des Sacheinlageprüfers (Gründungsprüfung) gegenüber Dritten; er ist nicht Abschlussprüfer im Sinn des § 275 UGB. Nicht einschlägig, nicht modelliert.
* § 275, OGH **RS0135426** (`ECLI:AT:OGH0002:2025:RS0135426`, 6Ob214/24z; 2025-04-30): »Der Sacheinlageprüfer haftet der Gesellschaft für die Differenz zwischen zu hoch bestätigtem und tatsächlichem Wert der Sacheinlage.« Einordnung: Haftung des Sacheinlageprüfers gegenüber der Gesellschaft für die Wertdifferenz; er ist nicht Abschlussprüfer im Sinn des § 275 UGB. Nicht einschlägig, nicht modelliert.
* § 275, OGH **RS0130434** (`ECLI:AT:OGH0002:2015:RS0130434`, 8Ob93/14f; 6Ob207/20i; 8Ob111/24t; 2025-03-28): »Die Beurteilung, ob eine Abschlussprüfung lege artis durchgeführt wurde, ist eine quaestio mixta, die sowohl Tatsachen- als auch Rechtselemente enthält. Was konkret von einem gewissenhaften Abschlussprüfer zu fordern ist, hängt von den Umständen des Einzelfalls ab und ist aus Sinn und Zweck der gesetzlichen Abschlussprüfung abzuleiten. Die einzufordernde Sorgfalt bemisst sich nach der aus objektiver Sicht zu beurteilenden Verkehrsauffassung. Maßgeblich ist, welcher Prüfungsstandard normativ geboten ist, um dem gesetzlichen Zweck der Abschlussprüfung gerecht zu werden.« Einordnung: Die Sorgfalt der Prüfung (lege artis) ist eine quaestio mixta, abhängig vom Einzelfall und der Verkehrsauffassung; sie lässt sich nicht berechnen. Im Modell ist das Verschulden (`vorsatzOderFahrlaessigkeit`) eine Eingabe.
* § 275, OGH **RS0131576** (`ECLI:AT:OGH0002:2017:RS0131576`, 8Ob94/16f; 9Ob70/16h; 1Ob185/21v; 3Ob58/23k; 8Ob111/24t; 2025-03-28): »Übersteigen die Ansprüche mehrerer Geschädigter zusammen den Hafungshöchstbetrag des § 275 Abs 2 UGB, hat eine Aufteilung nach dem Prioritätsprinzip zu erfolgen.« Einordnung: Übersteigen die Ansprüche mehrerer Geschädigter zusammen den Höchstbetrag des § 275 Abs 2, ist nach dem Prioritätsprinzip aufzuteilen. Modelliert in `aufteilung`, mit dem Satz `pruefung_aufteilung_summe` (die Summe der Zuteilungen überschreitet den Höchstbetrag nie).

## Spannungen

**Wortlautfragen und Rechtsprechung** (zu den §§ 272, 274a und 276 sind keine Rechtssätze unter „UGB §N“ verzeichnet; zu §§ 273 bis 275 stehen sie oben):
* § 272 Abs 2 Satz 2: „Er hat diese Rechte sowie die gemäß Abs. 1 auch schon vor Aufstellung des Jahresabschlusses.“ Das Modell liest die Rechte als vor und nach der Aufstellung gleich (`pruefung_recht_zeitpunkt`).
* § 272 Abs 2 Satz 3 und Abs 3 Satz 2: Der Wortlaut „diese Rechte“ gegenüber Mutter- und Tochterunternehmen verweist auf Abs 2; Abs 3 Satz 2 nennt für den Konzernabschlussprüfer die Rechte nach Abs 1 und 2. Das Modell gibt dem gewöhnlichen Abschlussprüfer gegenüber Mutter und Töchtern nur das Aufklärungsrecht.
* § 273 Abs 2 Satz 1: „die den Bestand des geprüften Unternehmens oder Konzerns gefährden oder seine Entwicklung wesentlich beeinträchtigen können“ ist als eine Wertung (`bestandsgefaehrdungOderVerstoss`) geführt.
* § 273 Abs 3: Die Voraussetzungen der Vermutung eines Reorganisationsbedarfs nach § 22 Abs 1 Z 1 URG sind Eingabe; sie stehen im URG, nicht in diesem Gesetz.
* § 274 Abs 1 Z 3 und Abs 2: Das Urteil ist uneingeschränkt, eingeschränkt oder negativ; kann der Prüfer kein Urteil abgeben, hat er dies anzugeben (`Urteil.nichtAbgegeben`). Ob ein eingeschränktes oder ein negatives Urteil zu wählen ist, ist eine Wertung der Prüfung und nicht berechenbar.
* § 274 Abs 7 Satz 2 und 3: „zumindest vom verantwortlichen Abschlussprüfer“ bei der Prüfungsgesellschaft; bei mehreren gleichzeitig beauftragten Prüfern „von allen verantwortlichen Abschlussprüfern“: Das Modell zählt die Mindestzahl der Unterzeichner (`mindestzahlUnterzeichner`).
* § 275 Abs 2 Satz 4: „kleinen oder mittelgroßen Gesellschaft (§ 221 Abs. 2)“ erfasst auch Kleinstgesellschaften (zwei Millionen Euro); die Grenze gilt „bei Fahrlässigkeit“, bei Vorsatz fehlt sie.
* § 275 Abs 2 Satz 4: „das Fünffache“ und „das Zehnfache eines der in Euro ausgedrückten Größenmerkmale“ sind Bilanzsumme und Umsatz; überschritten heißt über der Grenze (125 000 000 und 250 000 000 beziehungsweise 250 000 000 und 500 000 000 Euro). Die Verweisung „§ 221 Abs. 4 bis 6 gilt sinngemäß“ ist über `Rechnungslegung.klasse` abgebildet.
* § 275 Abs 5 und RS0128616: Von wann die Fünfjahresfrist läuft, hängt vom Verschulden ab; das Modell nimmt den Beginn als Eingabe und rechnet fünf Jahre als 60 Monate mit der Klemmregel des § 902 ABGB (bei freiem Fristende `offen`).

## Befunde

* **Rechte und Vorlage (`recht`, `pruefung_recht_beispiele`, `pruefung_recht_zeitpunkt`, `vorlageRechtzeitig`, `vorzulegen`, `pruefung_vorlage_beispiele`, `weitergabeErlaubt`, `pruefung_weitergabe_monoton`, `pruefung_weitergabe_beispiele`):** Prüfungsberichte sind nur vorzulegen, wenn eine Prüfung stattgefunden hat; die Weitergabe an den Konzernprüfer nur bei Mutter außerhalb von EU und EWR.
* **Prüfungsbericht (`festzustellen`, `pruefung_bericht_beispiele`, `anfuehrenPflicht`, `pruefung_bericht_monoton`, `berichtspflichtUnverzueglich`, `negativfeststellungPflicht`, `vorzulegenAn`, `berichteZusammenfassen`, `pruefung_bericht_weiteres`):** Konzernfeststellungen nur beim Konzern; Berichtspflicht, sobald eine der drei Wertungen `ja` ist.
* **Vermerke (`urteilZulaessig`, `vermerkPflicht`, `pruefung_vermerk_beispiele`, `pruefung_vermerk_monoton`, `sinngemaessAnzuwenden`, `alsAbschnittAufnehmen`, `vermerkeZusammenfassen`, `vermerkform`, `mindestzahlUnterzeichner`, `vermerkImPruefungsbericht`, `pruefung_vermerk_form`):** Das Urteil zum Lagebericht (Abs 5) und die Fortführungserklärung gibt es nur beim Bestätigungsvermerk.
* **Grenze und Verschwiegenheit (`Grenze`, `Verpflichteter`, `Gegenueber`, `verschwiegenheit`):** „Keine Grenze“ ist der Konstruktor `Grenze.unbeschraenkt` (Aussage des Gesetzes), nicht `none`. Die Verschwiegenheit nennt, wer wem gegenüber verpflichtet ist; `none` heißt, dass die Sätze nichts sagen.
* **Haftung (`mehrfachGross`, `haftungsgrenzeEuro`, `grenzeJePruefung`, `haftungsgrenzeGesamt`, `pruefung_grenze_unabhaengig_von_zahl`, `pruefung_haftung_grenzen`, `haftetFuerSchaden`, `gesamtschuldner`, `haftungsvereinbarungWirksam`, `pruefung_haftung_grund`, `verschwiegenheit`, `zugangZuInformationen`):** Beträge 2, 4, 8 und 12 Millionen Euro an den Grenzen 125, 250 und 500 Millionen Euro; keine Grenze bei Vorsatz oder bei Kenntnis der Befangenheit.
* **Verjährung, Aufteilung, Dritthaftung (`anknuepfung`, `verjaehrt`, `pruefung_verjaehrung_beispiele`, `aufteilung`, `pruefung_aufteilung_summe`, `pruefung_aufteilung_beispiel`, `dritthaftung`, `pruefung_dritthaftung_beispiele`):** Die Aufteilung nach dem Prioritätsprinzip überschreitet den Höchstbetrag nie.
* **Meinungsverschiedenheiten (`darfAntragStellen`, `gerichtAusschliesslichZustaendig`, `pruefung_276_beispiele`):** Antragsberechtigt sind Prüfer und gesetzliche Vertreter.

**Annahmen:**
* Tatsachen (Vorlagen, Berichtspflichten, Verschulden, Schaden) sind Eingaben; „unverzüglich“, „notwendig“, „erforderlich“, „wesentliche Unsicherheit“ sind `Wertung`. Beträge in Euro (wie `Rechnungslegung.Merkmale`).
* Die Größenklasse der Gesellschaft wird aus den Merkmalen mit `Rechnungslegung.klasse` berechnet; die Fortschreibung über mehrere Geschäftsjahre (§ 221 Abs 4 bis 6) steht dort.
* Eine Befugnis („kann“) ist nach dem Baustein `befugnis` gelesen: Die Voraussetzungen sind notwendig; das Ermessen ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (nach der Überarbeitung: 188 Mutanten, 179 gültig, 9 ungültig, 178 getötet; im ersten Lauf überlebten 19, mit `pruefung_mutationstest` 1). Der Überlebende vertauscht in `berichtspflichtUnverzueglich` die Argumente einer Kleeneschen Verknüpfung; `Wertung.oder` ist kommutativ und assoziativ, der Mutant ist gleichwertig.
Sätze ohne brechenden Mutanten: `pruefung_recht_zeitpunkt` (Gleichheit der Rechte vor und nach der Aufstellung; `recht` benutzt den Zeitparameter absichtlich nicht; Hand-Mutant (ausgeführt, getötet): `recht` mit `if _vorAufstellung then some .nein else some .ja` bei den gesetzlichen Vertretern (Einsicht) bricht den Satz) `pruefung_vermerk_monoton` (Monotoniesatz) und `pruefung_grenze_unabhaengig_von_zahl` (Gleichheit, weil `haftungsgrenzeGesamt` die Zahlen absichtlich nicht benutzt; ein Mutant, der sie benutzt, bricht den Satz, kein Mutator erzeugt ihn).

## Nicht modelliert

* @nicht-modelliert p274/abs8/satz1: Formvorschrift („schriftlich zu verfassen“, Ergebnisse „deutlich und in übersichtlicher Form“ darzustellen) ohne Zahl, Frist oder prüfbares Merkmal; die Deutlichkeit ist ein unbestimmter Maßstab der Darstellung.
* Die Haftung im Einzelnen (Kausalität, Schadensbemessung, Mitverschulden, Beweislast nach RS0114296 und RS0129123) und die Schutzgesetzhaftung nach § 1311 ABGB (RS0114297).
* Der Inhalt der Berichte und Vermerke im Einzelnen (Aufgliederung der Posten, Erläuterungen) und die Anforderungen an die Verschwiegenheit über die genannten Personenkreise hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 272, 273, 274, 274a, 275, 276 UGB (Rechte des Prüfers, Prüfungsbericht, Vermerke, Haftungsgrenzen, Verjährung, Dritthaftung, Aufteilung; RS0128616, RS0131576, RS0129123, RS0133856) | `pruefung_recht_beispiele`, `pruefung_bericht_beispiele`, `pruefung_vermerk_beispiele`, `pruefung_haftung_grenzen`, `pruefung_verjaehrung_beispiele`, `pruefung_aufteilung_summe`, `pruefung_dritthaftung_beispiele`

namespace AustrianLawLean.UGB.PruefungsberichtBestaetigungsvermerkHaftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis befugnis_monoton)
open AustrianLawLean.UGB.Rechnungslegung (Klasse Merkmale klasse)
open AustrianLawLean.UGB.RechnungslegungFristen (rechtzeitigBis)

/-! ## § 272: Vorlagepflicht und Auskunftsrecht -/

/-- Wem gegenüber der Abschlussprüfer ein Recht ausübt. -/
inductive Adressat where
  /-- die gesetzlichen Vertreter der Gesellschaft. -/
  | gesetzlicheVertreter
  /-- das Mutterunternehmen und die Tochterunternehmen. -/
  | mutterTochterunternehmen
  /-- die Abschlussprüfer des Mutterunternehmens und der Tochterunternehmen. -/
  | prueferVonMutterTochter
  deriving DecidableEq, Repr

/-- Das Recht. -/
inductive Recht where
  /-- Abs 1 Satz 2: Prüfung der Bücher, Schriften, Vermögensgegenstände und Schulden. -/
  | einsicht
  /-- Abs 2 Satz 1: Aufklärungen und Nachweise verlangen. -/
  | aufklaerung
  deriving DecidableEq, Repr

/-- § 272 Abs 1 Satz 2, Abs 2 Satz 1 bis 3, Abs 3 Satz 2: Welche Rechte der Prüfer gegenüber wem hat. Gegenüber den gesetzlichen Vertretern: Einsicht unbedingt (Abs 1 Satz 2), Aufklärung, soweit er sie für eine sorgfältige Prüfung
    als notwendig ansieht (Wertung; Abs 2 Satz 1), beides schon vor Aufstellung (Satz 2). Gegenüber Mutter- und Tochterunternehmen: Aufklärung, soweit notwendig (Abs 2 Satz 3); beides auch Einsicht nur für den Konzernabschlussprüfer
    (Abs 3 Satz 2). Gegenüber den Prüfern von Mutter und Töchtern: nur die Aufklärung und nur für den Konzernabschlussprüfer (Abs 3 Satz 2). Was darüber hinaus gilt, sagt § 272 nicht (`none`). Der Zeitpunkt (vor oder nach
    Aufstellung) ändert das Recht nicht.
    @key 10001702/p272/abs1/satz2, 10001702/p272/abs2/satz1, 10001702/p272/abs2/satz2, 10001702/p272/abs2/satz3, 10001702/p272/abs3/satz2 -/
def recht (adressat : Adressat) (r : Recht) (konzernabschlusspruefer : Bool) (_vorAufstellung : Bool) (notwendig : Wertung) : Option Wertung :=
  match adressat, r with
  | .gesetzlicheVertreter, .einsicht => some .ja
  | .gesetzlicheVertreter, .aufklaerung => some notwendig
  | .mutterTochterunternehmen, .aufklaerung => some notwendig
  | .mutterTochterunternehmen, .einsicht => if konzernabschlusspruefer then some .ja else none
  | .prueferVonMutterTochter, .aufklaerung => if konzernabschlusspruefer then some notwendig else none
  | .prueferVonMutterTochter, .einsicht => none

theorem pruefung_recht_beispiele :
    recht .gesetzlicheVertreter .einsicht false false .nein = some .ja ∧ recht .gesetzlicheVertreter .aufklaerung false false .ja = some .ja ∧
    recht .gesetzlicheVertreter .aufklaerung false false .nein = some .nein ∧ recht .gesetzlicheVertreter .aufklaerung false true .offen = some .offen ∧
    recht .mutterTochterunternehmen .aufklaerung false false .ja = some .ja ∧ recht .mutterTochterunternehmen .einsicht false false .ja = none ∧
    recht .mutterTochterunternehmen .einsicht true false .nein = some .ja ∧ recht .prueferVonMutterTochter .aufklaerung true false .ja = some .ja ∧
    recht .prueferVonMutterTochter .aufklaerung false false .ja = none ∧ recht .prueferVonMutterTochter .einsicht true false .ja = none := by decide

theorem pruefung_recht_zeitpunkt (a : Adressat) (r : Recht) (k : Bool) (n : Wertung) : recht a r k true n = recht a r k false n := by
  cases a <;> cases r <;> rfl

/-- § 272 Abs 1 Satz 1: Die gesetzlichen Vertreter haben dem Abschlussprüfer den Jahresabschluss und den Lagebericht unverzüglich nach der Aufstellung vorzulegen (unverzüglich als Wertung).
    @key 10001702/p272/abs1/satz1 -/
def vorlageRechtzeitig (aufgestellt : Bool) (unverzueglich : Wertung) : Wertung :=
  if aufgestellt then unverzueglich else .nein

/-- Eine Unterlage nach § 272 Abs 3 Satz 1. -/
inductive Unterlage where
  | konzernabschluss
  | konzernlagebericht
  | jahresabschluesse
  | lageberichte
  | pruefungsberichte
  deriving DecidableEq, Repr

/-- § 272 Abs 3 Satz 1: Dem Konzernabschlussprüfer sind Konzernabschluss, Konzernlagebericht, die Jahresabschlüsse und Lageberichte von Mutter- und Tochterunternehmen und, wenn eine Prüfung stattgefunden hat, deren Prüfungsberichte
    vorzulegen. Prüfungsberichte gibt es nur nach einer Prüfung.
    @key 10001702/p272/abs3/satz1 -/
def vorzulegen (u : Unterlage) (pruefungHatStattgefunden : Bool) : Bool :=
  match u with
  | .pruefungsberichte => pruefungHatStattgefunden
  | _ => true

/-- § 272 Abs 4: Ist die Kapitalgesellschaft als Tochterunternehmen in den Konzernabschluss eines Mutterunternehmens einbezogen, das seinen Sitz nicht in der EU oder im EWR hat, kann der Prüfer die nach Abs 2 zur
    Verfügung gestellten Unterlagen an den Konzernabschlussprüfer weitergeben, soweit sie für dessen Prüfung erforderlich sind (Befugnis; erforderlich ist eine Wertung).
    @key 10001702/p272/abs4 -/
def weitergabeErlaubt (einbezogenAlsTochter muttersitzInEuOderEwr : Bool) (erforderlich : Wertung) : Befugnis :=
  befugnis (Wertung.und (Wertung.ofBool (einbezogenAlsTochter && !muttersitzInEuOderEwr)) erforderlich)

theorem pruefung_weitergabe_monoton (a b : Bool) : Monoton (weitergabeErlaubt a b) := by
  intro w w' h
  exact befugnis_monoton _ _ (Wertung.und_mono (Wertung.verfeinert_refl _) h)

theorem pruefung_weitergabe_beispiele :
    weitergabeErlaubt true false .ja = .besteht ∧ weitergabeErlaubt true true .ja = .ausgeschlossen ∧ weitergabeErlaubt false false .ja = .ausgeschlossen ∧
    weitergabeErlaubt true false .nein = .ausgeschlossen ∧ weitergabeErlaubt true false .offen = .offen ∧ weitergabeErlaubt true true .offen = .ausgeschlossen := by decide

theorem pruefung_vorlage_beispiele :
    vorlageRechtzeitig true .ja = .ja ∧ vorlageRechtzeitig true .nein = .nein ∧ vorlageRechtzeitig false .ja = .nein ∧
    vorzulegen .pruefungsberichte true = true ∧ vorzulegen .pruefungsberichte false = false ∧ vorzulegen .konzernabschluss false = true ∧
    vorzulegen .jahresabschluesse false = true := by decide

/-! ## § 273: Prüfungsbericht -/

/-- Eine Feststellung im Prüfungsbericht (Abs 1 Satz 2 und 3). -/
inductive Feststellung where
  | buchfuehrung
  | jahresabschluss
  | lagebericht
  | konzernabschluss
  | konzernlagebericht
  | corporateGovernanceBericht
  | konsolidierterCorporateGovernanceBericht
  | aufklaerungenErbracht
  /-- Satz 3: Übernahme in den Konzernabschluss maßgebliche Vorschriften beachtet (nur im Prüfungsbericht zum Konzernabschluss). -/
  | uebernahmeVorschriften
  deriving DecidableEq, Repr

/-- § 273 Abs 1 Satz 2 und 3: Im Prüfungsbericht ist insbesondere festzustellen, ob Buchführung, Jahresabschluss, Lagebericht, Konzernabschluss und Konzernlagebericht den Vorschriften entsprechen, ob der (konsolidierte)
    Corporate Governance-Bericht aufgestellt wurde und ob die Vertreter die Aufklärungen erbracht haben; im Bericht zum Konzernabschluss auch die Übernahmevorschriften. Die Feststellung betrifft nur, was es gibt:
    Konzernabschluss und -lagebericht nur beim Konzern, die Corporate Governance-Berichte nur, wenn sie erforderlich sind.
    @key 10001702/p273/abs1/satz1, 10001702/p273/abs1/satz2, 10001702/p273/abs1/satz3 -/
def festzustellen (konzern cgBerichtErforderlich konsolidierterCgBerichtErforderlich : Bool) : Feststellung → Bool
  | .buchfuehrung => true
  | .jahresabschluss => true
  | .lagebericht => true
  | .konzernabschluss => konzern
  | .konzernlagebericht => konzern
  | .corporateGovernanceBericht => cgBerichtErforderlich
  | .konsolidierterCorporateGovernanceBericht => konsolidierterCgBerichtErforderlich
  | .aufklaerungenErbracht => true
  | .uebernahmeVorschriften => konzern

theorem pruefung_bericht_beispiele :
    festzustellen false false false .buchfuehrung = true ∧ festzustellen false false false .konzernabschluss = false ∧ festzustellen true false false .konzernabschluss = true ∧
    festzustellen true false false .uebernahmeVorschriften = true ∧ festzustellen false false false .uebernahmeVorschriften = false ∧
    festzustellen false true false .corporateGovernanceBericht = true ∧ festzustellen false false false .corporateGovernanceBericht = false ∧
    festzustellen true false true .konsolidierterCorporateGovernanceBericht = true ∧ festzustellen false false false .aufklaerungenErbracht = true := by decide

/-- § 273 Abs 1 Satz 4: Die Posten des Jahresabschlusses sind aufzugliedern und zu erläutern (immer). Satz 5: Nachteilige Veränderungen der Vermögens-, Finanz- und Ertragslage gegenüber dem Vorjahr und Verluste, die das
    Jahresergebnis nicht unwesentlich beeinflusst haben, sind anzuführen und zu erläutern (Verlustbeeinflussung als Wertung).
    @key 10001702/p273/abs1/satz4, 10001702/p273/abs1/satz5 -/
def anfuehrenPflicht (nachteiligeVeraenderung : Bool) (verlustNichtUnwesentlich : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool nachteiligeVeraenderung) verlustNichtUnwesentlich

/-- § 273 Abs 2 Satz 1 und 2 und Abs 3: Unverzüglich zu berichten ist über bestandsgefährdende oder die Entwicklung wesentlich beeinträchtigende Tatsachen und schwerwiegende Verstöße (Satz 1), über wesentliche Schwächen
    der internen Kontrolle des Rechnungslegungsprozesses (Satz 2) und bei festgestelltem Reorganisationsbedarf nach § 22 Abs 1 Z 1 URG (Abs 3, mit Eigenmittelquote und fiktiver Schuldentilgungsdauer). Alle drei Fälle sind eigene
    Wertungen; ist eine davon `ja`, besteht die Berichtspflicht.
    @key 10001702/p273/abs2/satz1, 10001702/p273/abs2/satz2, 10001702/p273/abs3 -/
def berichtspflichtUnverzueglich (bestandsgefaehrdungOderVerstoss wesentlicheSchwaeche reorganisationsbedarfVermutet : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder bestandsgefaehrdungOderVerstoss wesentlicheSchwaeche) reorganisationsbedarfVermutet

/-- § 273 Abs 1 Satz 6: Werden Tatsachen nach Abs 2 und 3 nicht festgestellt, ist dies im Bericht ausdrücklich festzuhalten (Negativfeststellung).
    @key 10001702/p273/abs1/satz6 -/
def negativfeststellungPflicht (tatsacheFestgestellt : Bool) : Bool := !tatsacheFestgestellt

/-- Wem der Bericht vorzulegen ist (Abs 4). -/
inductive Empfaenger where
  | gesetzlicheVertreter
  | aufsichtsratsmitglieder
  /-- Satz 2: der Aufsichtsrat bei einem unbeschränkt haftenden Gesellschafter der Personengesellschaft. -/
  | aufsichtsratDesGesellschafters
  deriving DecidableEq, Repr

/-- § 273 Abs 4: Der Bericht ist zu unterzeichnen und den gesetzlichen Vertretern sowie den Mitgliedern des Aufsichtsrats vorzulegen (Satz 1); besteht bei einem unbeschränkt haftenden Gesellschafter einer unternehmerisch
    tätigen eingetragenen Personengesellschaft (§ 221 Abs 5) ein Aufsichtsrat, auch dessen Mitgliedern, hinsichtlich der Personengesellschaft (Satz 2).
    @key 10001702/p273/abs4/satz1, 10001702/p273/abs4/satz2 -/
def vorzulegenAn (aufsichtsratBesteht aufsichtsratBeimGesellschafter : Bool) : Empfaenger → Bool
  | .gesetzlicheVertreter => true
  | .aufsichtsratsmitglieder => aufsichtsratBesteht
  | .aufsichtsratDesGesellschafters => aufsichtsratBeimGesellschafter

/-- § 273 Abs 5: Ein Prüfer, der Jahresabschluss und Konzernabschluss prüft, kann die Prüfungsberichte zusammenfassen (Befugnis).
    @key 10001702/p273/abs5 -/
def berichteZusammenfassen (prueftBeides : Bool) : Befugnis := befugnis (Wertung.ofBool prueftBeides)

theorem pruefung_bericht_weiteres :
    anfuehrenPflicht true .nein = .ja ∧ anfuehrenPflicht false .nein = .nein ∧ anfuehrenPflicht false .ja = .ja ∧ anfuehrenPflicht false .offen = .offen ∧
    berichtspflichtUnverzueglich .ja .nein .nein = .ja ∧ berichtspflichtUnverzueglich .nein .ja .nein = .ja ∧ berichtspflichtUnverzueglich .nein .nein .ja = .ja ∧
    berichtspflichtUnverzueglich .nein .nein .nein = .nein ∧ berichtspflichtUnverzueglich .nein .offen .nein = .offen ∧
    negativfeststellungPflicht false = true ∧ negativfeststellungPflicht true = false ∧
    vorzulegenAn true false .gesetzlicheVertreter = true ∧ vorzulegenAn false false .aufsichtsratsmitglieder = false ∧ vorzulegenAn true false .aufsichtsratsmitglieder = true ∧
    vorzulegenAn true false .aufsichtsratDesGesellschafters = false ∧ vorzulegenAn true true .aufsichtsratDesGesellschafters = true ∧
    berichteZusammenfassen true = .besteht ∧ berichteZusammenfassen false = .ausgeschlossen := by decide

theorem pruefung_bericht_monoton (n : Bool) : Monoton (anfuehrenPflicht n) := by
  intro w w' h
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) h

/-! ## § 274 und § 274a: Bestätigungsvermerk und Zusicherungsvermerk -/

/-- Das Prüfungsurteil (§ 274 Abs 1 Z 3, § 274a Abs 1 Z 3 und § 274 Abs 2). -/
inductive Urteil where
  | uneingeschraenkt
  | eingeschraenkt
  | negativ
  /-- Abs 2: Der Prüfer ist nicht in der Lage, ein Prüfungsurteil abzugeben, und gibt dies an. -/
  | nichtAbgegeben
  deriving DecidableEq, Repr

/-- § 274 Abs 1 Z 3, Abs 2 und § 274a Abs 1 Z 3: Das Urteil ist uneingeschränkt, eingeschränkt oder negativ; ist der Prüfer nicht in der Lage, ein Urteil abzugeben, hat er dies anzugeben. `kannAbgeben` ist, ob er ein Urteil
    abgeben kann.
    @key 10001702/p274/abs1/z3, 10001702/p274/abs2, 10001702/p274a/abs1/z3 -/
def urteilZulaessig (kannAbgeben : Bool) : Urteil → Bool
  | .nichtAbgegeben => !kannAbgeben
  | _ => kannAbgeben

/-- Ein Bestandteil des Bestätigungs- oder Zusicherungsvermerks. -/
inductive Bestandteil where
  /-- Abs 1 Z 1: die Einleitung. -/
  | einleitung
  /-- Abs 1 Z 2: Art und Umfang der Prüfung. -/
  | artUndUmfang
  /-- Abs 1 Z 3: das Prüfungsurteil (oder nach Abs 2 die Angabe der Nichtabgabe). -/
  | urteil
  /-- Abs 3: der Verweis auf andere Umstände, auf die in besonderer Weise aufmerksam gemacht wird. -/
  | verweisAufUmstaende
  /-- Abs 4: die Erklärung zu wesentlichen Unsicherheiten bei der Fortführung. -/
  | erklaerungFortfuehrung
  /-- Abs 5: Urteil und Erklärung nach § 268 Abs 1 Z 1 und 3 (nur beim Bestätigungsvermerk, nicht beim Zusicherungsvermerk). -/
  | urteilLagebericht
  deriving DecidableEq, Repr

/-- § 274 Abs 1 Z 1 und 2, Abs 3, 4 und 5 sowie § 274a Abs 1 Z 1 und 2: Welche Bestandteile der Vermerk enthalten muss. Einleitung, Beschreibung und Urteil immer; der Verweis nach Abs 3 nur, wenn der Prüfer in besonderer Weise
    aufmerksam gemacht hat; die Erklärung nach Abs 4 bei wesentlichen Unsicherheiten (Wertung); das Urteil zum Lagebericht (Abs 5) nur beim Bestätigungsvermerk (`zusicherung = false`).
    @key 10001702/p274/abs1/satz1, 10001702/p274/abs1/satz2, 10001702/p274/abs1/z1, 10001702/p274/abs1/z2, 10001702/p274/abs3, 10001702/p274/abs4, 10001702/p274/abs5,
    @key 10001702/p274a/abs1/satz1, 10001702/p274a/abs1/satz2, 10001702/p274a/abs1/z1, 10001702/p274a/abs1/z2 -/
def vermerkPflicht (zusicherung aufmerksamGemacht : Bool) (wesentlicheUnsicherheit : Wertung) : Bestandteil → Wertung
  | .einleitung => .ja
  | .artUndUmfang => .ja
  | .urteil => .ja
  | .verweisAufUmstaende => Wertung.ofBool aufmerksamGemacht
  | .erklaerungFortfuehrung => if zusicherung then .nein else wesentlicheUnsicherheit
  | .urteilLagebericht => Wertung.ofBool (!zusicherung)

theorem pruefung_vermerk_beispiele :
    urteilZulaessig true .uneingeschraenkt = true ∧ urteilZulaessig true .eingeschraenkt = true ∧ urteilZulaessig true .negativ = true ∧
    urteilZulaessig true .nichtAbgegeben = false ∧ urteilZulaessig false .nichtAbgegeben = true ∧ urteilZulaessig false .negativ = false ∧
    vermerkPflicht false false .nein .einleitung = .ja ∧ vermerkPflicht false false .nein .urteil = .ja ∧ vermerkPflicht false false .nein .verweisAufUmstaende = .nein ∧
    vermerkPflicht false true .nein .verweisAufUmstaende = .ja ∧ vermerkPflicht false false .ja .erklaerungFortfuehrung = .ja ∧
    vermerkPflicht false false .offen .erklaerungFortfuehrung = .offen ∧ vermerkPflicht true false .ja .erklaerungFortfuehrung = .nein ∧
    vermerkPflicht false false .nein .urteilLagebericht = .ja ∧ vermerkPflicht true false .nein .urteilLagebericht = .nein := by decide

theorem pruefung_vermerk_monoton (z a : Bool) (b : Bestandteil) : Monoton (fun w => vermerkPflicht z a w b) := by
  intro w w' h
  cases b <;> first | exact Wertung.verfeinert_refl _ | (cases z <;> first | exact Wertung.verfeinert_refl _ | exact h)

/-- § 274a Abs 2: § 274 Abs 2, 3 und 6 bis 8 sind sinngemäß anzuwenden: für die genannten Absätze ja, für alle anderen sagt § 274a nichts (`none`).
    @key 10001702/p274a/abs2 -/
def sinngemaessAnzuwenden (absatzVon274 : Nat) : Option Bool :=
  if absatzVon274 == 2 || absatzVon274 == 3 || (6 ≤ absatzVon274 && absatzVon274 ≤ 8) then some true else none

/-- § 274a Abs 3 Satz 1 und 2: Prüft der Abschlussprüfer des Jahresabschlusses (Satz 1) beziehungsweise des Konzernabschlusses (Satz 2) auch die Nachhaltigkeitsberichterstattung, kann der Zusicherungsvermerk als gesonderter
    Abschnitt in den Bestätigungsvermerk aufgenommen werden (Befugnis).
    @key 10001702/p274a/abs3/satz1, 10001702/p274a/abs3/satz2 -/
def alsAbschnittAufnehmen (derselbePruefer : Bool) : Befugnis := befugnis (Wertung.ofBool derselbePruefer)

/-- § 274 Abs 5a: Ein Abschlussprüfer, der Jahresabschluss und Konzernabschluss prüft, kann die Bestätigungsvermerke zusammenfassen (Befugnis).
    @key 10001702/p274/abs5a -/
def vermerkeZusammenfassen (prueftBeides : Bool) : Befugnis := befugnis (Wertung.ofBool prueftBeides)

/-- Die Form des Vermerks bei mehreren Prüfern (§ 274 Abs 6). -/
inductive Form where
  /-- ein einziger Prüfer: ein Vermerk. -/
  | einVermerk
  /-- Satz 1: gemeinsamer Bestätigungsvermerk und gemeinsames Urteil. -/
  | gemeinsam
  /-- Satz 2: jeder Prüfer gibt ein eigenes Urteil in einem gesonderten Absatz ab und legt die Gründe der Uneinigkeit dar. -/
  | getrennt
  deriving DecidableEq, Repr

/-- § 274 Abs 6: Bei mehr als einem Abschlussprüfer ist ein gemeinsamer Vermerk zu erteilen, bei Uneinigkeit gibt jeder ein eigenes Urteil ab.
    @key 10001702/p274/abs6/satz1, 10001702/p274/abs6/satz2 -/
def vermerkform (anzahlPruefer : Nat) (einig : Bool) : Form :=
  if anzahlPruefer ≤ 1 then .einVermerk else if einig then .gemeinsam else .getrennt

/-- § 274 Abs 7: Der Vermerk ist unter Angabe des Datums und des Ortes der Niederlassung zu unterzeichnen (Satz 1). Bei einer Prüfungsgesellschaft zumindest vom verantwortlichen Abschlussprüfer (Satz 2). Bei mehr als einem
    gleichzeitig beauftragten Abschlussprüfer von allen verantwortlichen Abschlussprüfern, die die Prüfung durchgeführt haben (Satz 3). Die Zahl der Unterzeichner ist die Mindestzahl der Verantwortlichen.
    @key 10001702/p274/abs7/satz1, 10001702/p274/abs7/satz2, 10001702/p274/abs7/satz3 -/
def mindestzahlUnterzeichner (prueferGesellschaft : Bool) (anzahlBeauftragtePruefer anzahlVerantwortlicheBeiGesellschaft : Nat) : Nat :=
  if 1 < anzahlBeauftragtePruefer then anzahlBeauftragtePruefer
  else if prueferGesellschaft then (if anzahlVerantwortlicheBeiGesellschaft = 0 then 0 else 1)
  else 1

/-- § 274 Abs 8 Satz 2: Der Bestätigungsvermerk ist auch in den Prüfungsbericht aufzunehmen.
    @key 10001702/p274/abs8/satz2 -/
def vermerkImPruefungsbericht : Bool := true

theorem pruefung_vermerk_form :
    vermerkform 1 false = .einVermerk ∧ vermerkform 2 true = .gemeinsam ∧ vermerkform 2 false = .getrennt ∧ vermerkform 3 true = .gemeinsam ∧
    mindestzahlUnterzeichner false 1 0 = 1 ∧ mindestzahlUnterzeichner true 1 3 = 1 ∧ mindestzahlUnterzeichner false 2 0 = 2 ∧ mindestzahlUnterzeichner false 3 0 = 3 ∧
    vermerkImPruefungsbericht = true ∧
    sinngemaessAnzuwenden 2 = some true ∧ sinngemaessAnzuwenden 3 = some true ∧ sinngemaessAnzuwenden 4 = none ∧ sinngemaessAnzuwenden 5 = none ∧
    sinngemaessAnzuwenden 6 = some true ∧ sinngemaessAnzuwenden 8 = some true ∧ sinngemaessAnzuwenden 9 = none ∧ sinngemaessAnzuwenden 1 = none ∧
    alsAbschnittAufnehmen true = .besteht ∧ alsAbschnittAufnehmen false = .ausgeschlossen ∧
    vermerkeZusammenfassen true = .besteht ∧ vermerkeZusammenfassen false = .ausgeschlossen := by decide

/-! ## § 275: Verantwortlichkeit -/

/-- § 275 Abs 2 Satz 4: Die Größenmerkmale „fünffach“ und „zehnfach“ groß, in Euro (Bilanzsumme über 125 beziehungsweise 250 Millionen, Umsatzerlöse über 250 beziehungsweise 500 Millionen); sie gelten nur für große Gesellschaften.
    -/
def mehrfachGross (faktor : Nat) (m : Merkmale) : Bool :=
  klasse m == Klasse.gross && (faktor * 25000000 < m.bilanzsumme || faktor * 50000000 < m.umsatz)

/-- Die Haftungsgrenze: ein Höchstbetrag in Euro oder keine Grenze. „Keine Grenze“ ist eine Aussage des Gesetzes (Vorsatz, Satz 7), nicht das Fehlen einer Aussage; deshalb ein eigener Konstruktor statt `none`. -/
inductive Grenze where
  /-- Die Haftung ist mit diesem Betrag in Euro begrenzt. -/
  | hoechstens (euro : Nat)
  /-- Keine Grenze: Vorsatz oder Handeln in Kenntnis oder grob fahrlässiger Unkenntnis der Befangenheit oder Ausgeschlossenheit. -/
  | unbeschraenkt
  deriving DecidableEq, Repr

/-- § 275 Abs 2 Satz 4 und 7: Die Haftungsgrenze bei Fahrlässigkeit in Euro: zwei Millionen bei einer kleinen oder mittelgroßen Gesellschaft, vier bei einer großen, acht bei fünffach großen, zwölf bei zehnfach großen. Bei
    Vorsatz gilt keine Grenze (`Grenze.unbeschraenkt`); auch nicht für einen Abschlussprüfer, der in Kenntnis oder grob fahrlässiger Unkenntnis seiner Befangenheit oder Ausgeschlossenheit gehandelt hat (Satz 7).
    @key 10001702/p275/abs2/satz4, 10001702/p275/abs2/satz7 -/
def haftungsgrenzeEuro (m : Merkmale) (nurFahrlaessig : Bool) (inKenntnisOderGrobFahrlaessigerUnkenntnisDerBefangenheit : Bool) : Grenze :=
  if !nurFahrlaessig || inKenntnisOderGrobFahrlaessigerUnkenntnisDerBefangenheit then .unbeschraenkt
  else if mehrfachGross 10 m then .hoechstens 12000000
  else if mehrfachGross 5 m then .hoechstens 8000000
  else if klasse m == Klasse.gross then .hoechstens 4000000
  else .hoechstens 2000000

/-- Wofür die Grenze gilt. -/
inductive Pruefung where
  | abschlusspruefung
  | nachhaltigkeitsberichterstattung
  deriving DecidableEq, Repr

/-- § 275 Abs 2 Satz 5: Für Pflichtverletzungen anlässlich der Prüfung der Nachhaltigkeitsberichterstattung gelten die Haftungsgrenzen noch einmal, also je Prüfung gesondert und mit denselben Beträgen.
    @key 10001702/p275/abs2/satz5 -/
def grenzeJePruefung (_p : Pruefung) (m : Merkmale) (nurFahrlaessig befangen : Bool) : Grenze := haftungsgrenzeEuro m nurFahrlaessig befangen

/-- § 275 Abs 2 Satz 6: Die Beschränkungen gelten auch bei mehreren beteiligten Abschlussprüfern, mehreren ersatzpflichtigen Handlungen und ohne Rücksicht darauf, ob andere Beteiligte vorsätzlich gehandelt haben:
    Die Grenze ist eine Gesamtgrenze und hängt nicht von diesen Zahlen ab (`pruefung_grenze_unabhaengig_von_zahl`). Die Zahlen sind Parameter, damit der Satz sie ausdrücklich ausschließt.
    @key 10001702/p275/abs2/satz6 -/
def haftungsgrenzeGesamt (m : Merkmale) (nurFahrlaessig befangen : Bool) (_anzahlPruefer _anzahlHandlungen : Nat) (_andereVorsaetzlich : Bool) : Grenze :=
  haftungsgrenzeEuro m nurFahrlaessig befangen

/-- Die Gesamtgrenze ist von Zahl der Prüfer, Zahl der Handlungen und vorsätzlichem Handeln anderer unabhängig. -/
theorem pruefung_grenze_unabhaengig_von_zahl (m : Merkmale) (f b : Bool) (p h p' h' : Nat) (v v' : Bool) :
    haftungsgrenzeGesamt m f b p h v = haftungsgrenzeGesamt m f b p' h' v' := rfl

theorem pruefung_haftung_grenzen :
    haftungsgrenzeEuro { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } true false = .hoechstens 2000000 ∧
    haftungsgrenzeEuro { bilanzsumme := 30000000, umsatz := 60000000, arbeitnehmer := 300 } true false = .hoechstens 4000000 ∧
    haftungsgrenzeEuro { bilanzsumme := 125000000, umsatz := 60000000, arbeitnehmer := 300 } true false = .hoechstens 4000000 ∧
    haftungsgrenzeEuro { bilanzsumme := 125000001, umsatz := 60000000, arbeitnehmer := 300 } true false = .hoechstens 8000000 ∧
    haftungsgrenzeEuro { bilanzsumme := 30000000, umsatz := 250000001, arbeitnehmer := 300 } true false = .hoechstens 8000000 ∧
    haftungsgrenzeEuro { bilanzsumme := 250000000, umsatz := 60000000, arbeitnehmer := 300 } true false = .hoechstens 8000000 ∧
    haftungsgrenzeEuro { bilanzsumme := 250000001, umsatz := 60000000, arbeitnehmer := 300 } true false = .hoechstens 12000000 ∧
    haftungsgrenzeEuro { bilanzsumme := 30000000, umsatz := 500000001, arbeitnehmer := 300 } true false = .hoechstens 12000000 ∧
    haftungsgrenzeEuro { bilanzsumme := 30000000, umsatz := 60000000, arbeitnehmer := 300 } false false = .unbeschraenkt ∧
    haftungsgrenzeEuro { bilanzsumme := 30000000, umsatz := 60000000, arbeitnehmer := 300 } true true = .unbeschraenkt ∧
    grenzeJePruefung .nachhaltigkeitsberichterstattung { bilanzsumme := 30000000, umsatz := 60000000, arbeitnehmer := 300 } true false = .hoechstens 4000000 ∧
    haftungsgrenzeGesamt { bilanzsumme := 30000000, umsatz := 60000000, arbeitnehmer := 300 } true false 3 2 true = .hoechstens 4000000 := by decide

/-- Die Haftung dem Grunde nach (§ 275 Abs 1 Satz 3 und Abs 2 Satz 2): Wer vorsätzlich oder fahrlässig seine Pflichten verletzt, ist der Gesellschaft und einem geschädigten verbundenen Unternehmen zum Ersatz des Schadens
    verpflichtet.
    @key 10001702/p275/abs1/satz3, 10001702/p275/abs2/satz1, 10001702/p275/abs2/satz2 -/
def haftetFuerSchaden (pflichtverletzung vorsatzOderFahrlaessigkeit schadenEntstanden : Bool) : Bool :=
  pflichtverletzung && vorsatzOderFahrlaessigkeit && schadenEntstanden

/-- § 275 Abs 1 Satz 4 und Abs 2 Satz 3: Mehrere Personen haften als Gesamtschuldner; die Gesamtschuld ist bei mehr als einer haftenden Person gegeben.
    @key 10001702/p275/abs1/satz4, 10001702/p275/abs2/satz3 -/
def gesamtschuldner (anzahlHaftende : Nat) : Bool := 1 < anzahlHaftende

/-- § 275 Abs 4: Die Ersatzpflicht kann durch Vertrag weder ausgeschlossen noch beschränkt werden: Eine solche Vereinbarung ist unwirksam.
    @key 10001702/p275/abs4 -/
def haftungsvereinbarungWirksam (schliesstAusOderBeschraenkt : Bool) : Option Bool := if schliesstAusOderBeschraenkt then some false else none

theorem pruefung_haftung_grund :
    haftetFuerSchaden true true true = true ∧ haftetFuerSchaden false true true = false ∧ haftetFuerSchaden true false true = false ∧
    haftetFuerSchaden true true false = false ∧ gesamtschuldner 1 = false ∧ gesamtschuldner 2 = true ∧
    haftungsvereinbarungWirksam true = some false ∧ haftungsvereinbarungWirksam false = none := by decide

/-- Der Beginn der Verjährungsfrist nach RS0128616: bei bloß fahrlässigem Verschulden objektiv (unabhängig von der Kenntnis des Schadens und Schädigers), bei Vorsatz subjektiv. -/
inductive Anknuepfung where
  | objektiv
  | subjektiv
  deriving DecidableEq, Repr

/-- § 275 Abs 5 und RS0128616: Die Ansprüche verjähren in fünf Jahren; bei Fahrlässigkeit gilt die Frist objektiv, bei Vorsatz subjektiv. Nach RS0128185 gilt dieselbe objektive Frist für die Dritthaftung des Prüfers.
    @key 10001702/p275/abs5 -/
def anknuepfung (vorsatz : Bool) : Anknuepfung := if vorsatz then .subjektiv else .objektiv

/-- Ob der Anspruch am Tag `tag` verjährt ist, wenn die Frist am Tag `beginn` (je nach `anknuepfung` der Tag der Handlung oder der Kenntnis) zu laufen begonnen hat: fünf Jahre als sechzig Monate, Ende bei freiem
    Tag auf den nächsten Werktag verschoben (`rechtzeitigBis`; offen nur am Karfreitag). Die Tage vom 22. März bis 30. April 2020 zählen nach § 2 1. COVID-19-JuBG
    nicht mit (`Grundlagen.HemmungFruehjahr2020`); gehen die Zählungen auseinander, `offen`. Nach dem Ende `ja`, davor `nein`.
    @key 20011087/p2/t1
    -/
def verjaehrt (beginn tag : Datum) : Wertung :=
  Wertung.nicht (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.beideEnden
    (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endenMonate (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) beginn (fun d => d.plusMonate 60))
    (fun e => rechtzeitigBis e tag))

theorem pruefung_verjaehrung_beispiele :
    anknuepfung false = .objektiv ∧ anknuepfung true = .subjektiv ∧
    verjaehrt ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = .nein ∧ verjaehrt ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = .ja ∧ verjaehrt ⟨2027, 3, 1⟩ ⟨2032, 2, 29⟩ = .nein ∧
    verjaehrt ⟨2027, 3, 6⟩ ⟨2032, 3, 6⟩ = .nein ∧ verjaehrt ⟨2027, 3, 6⟩ ⟨2032, 3, 8⟩ = .nein ∧ verjaehrt ⟨2027, 3, 6⟩ ⟨2032, 3, 9⟩ = .ja := by decide +kernel

/-- Wer zur Verschwiegenheit verpflichtet sein kann (§ 275 Abs 1 Satz 1). -/
inductive Verpflichteter where
  | abschlusspruefer
  | gehilfe
  /-- ein bei der Prüfung mitwirkender gesetzlicher Vertreter einer Prüfungsgesellschaft. -/
  | mitwirkenderGesetzlicherVertreter
  /-- jede andere Person: § 275 Abs 1 Satz 1 sagt über sie nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- Gegenüber wem geschwiegen werden soll. -/
inductive Gegenueber where
  /-- gegenüber Dritten außerhalb des Prüfungsverhältnisses. -/
  | dritte
  /-- gegenüber dem Aufsichtsrat der Prüfungsgesellschaft und dessen Mitgliedern (Abs 3). -/
  | aufsichtsratDerPruefungsgesellschaft
  deriving DecidableEq, Repr

/-- Die Verschwiegenheit (§ 275 Abs 1 Satz 1, Abs 3): Der Abschlussprüfer, seine Gehilfen und die mitwirkenden gesetzlichen Vertreter einer Prüfungsgesellschaft sind verpflichtet (Satz 1); bei einer Prüfungsgesellschaft als
    Abschlussprüfer besteht die Pflicht auch gegenüber dem Aufsichtsrat der Prüfungsgesellschaft und dessen Mitgliedern (Abs 3). Gegenüber diesem Aufsichtsrat bei einem Einzelprüfer und für andere Personen sagen die Sätze nichts
    (`none`). Das Verwertungsverbot (Satz 2) ist ein eigener Inhalt (unbefugte Verwertung) und nicht in dieser Funktion.
    @key 10001702/p275/abs1/satz1, 10001702/p275/abs1/satz2, 10001702/p275/abs3 -/
def verschwiegenheit (person : Verpflichteter) (gegenueber : Gegenueber) (pruefungsgesellschaftAlsPruefer : Bool) : Option Bool :=
  match person with
  | .andere => none
  | _ =>
    match gegenueber with
    | .dritte => some true
    | .aufsichtsratDerPruefungsgesellschaft => if pruefungsgesellschaftAlsPruefer then some true else none

/-- § 275 Abs 1 Satz 5 und 6: Der Abschlussprüfer hat dem nachfolgenden Abschlussprüfer auf schriftliches Verlangen Zugang zu den relevanten Informationen zu gewähren (Satz 5); dasselbe gilt im Verhältnis zwischen dem
    Abschlussprüfer und dem Prüfer der Nachhaltigkeitsberichterstattung (Satz 6). Ohne schriftliches Verlangen besteht die Pflicht nicht (`false`).
    @key 10001702/p275/abs1/satz5, 10001702/p275/abs1/satz6 -/
def zugangZuInformationen (schriftlichesVerlangen nachfolgenderOderNachhaltigkeitspruefer : Bool) : Bool := schriftlichesVerlangen && nachfolgenderOderNachhaltigkeitspruefer

/-- RS0131576: Übersteigen die Ansprüche mehrerer Geschädigter zusammen den Haftungshöchstbetrag, hat eine Aufteilung nach dem Prioritätsprinzip zu erfolgen: Die Ansprüche werden in der Reihenfolge ihres Rangs
    bis zur Ausschöpfung des Höchstbetrags befriedigt. -/
def aufteilung : Nat → List Nat → List Nat
  | _, [] => []
  | rest, a :: as => min a rest :: aufteilung (rest - min a rest) as

theorem pruefung_aufteilung_summe (rest : Nat) (xs : List Nat) : (aufteilung rest xs).sum ≤ rest := by
  induction xs generalizing rest with
  | nil => simp [aufteilung]
  | cons a as ih =>
    simp only [aufteilung, List.sum_cons]
    have := ih (rest - min a rest)
    omega

theorem pruefung_aufteilung_beispiel : aufteilung 4000000 [3000000, 2000000, 1000000] = [3000000, 1000000, 0] ∧ aufteilung 4000000 [1000000, 2000000] = [1000000, 2000000] ∧
    aufteilung 0 [5] = [0] := by decide

/-- Die Dritthaftung (RS0116076, RS0116077, RS0129123, RS0133856): Der Vertrag zwischen Abschlussprüfer und Gesellschaft ist ein Vertrag mit Schutzwirkung zugunsten Dritter; stellt der Prüfer schuldhaft einen unrichtigen
    Bestätigungsvermerk aus, ist er einem Dritten ersatzpflichtig, der im Vertrauen auf ihn disponiert und dadurch einen Schaden erleidet (`some true`); Dritte, deren Anlegerentscheidung nicht im Zusammenhang mit dem Vermerk
    steht, können sich nicht berufen (`some false`); in den übrigen Fällen sagen die Rechtssätze nichts (`none`).
    -/
def dritthaftung (schuldhaftUnrichtigerVermerk vertrauenUndDisposition schaden entscheidungImZusammenhangMitVermerk : Bool) : Option Bool :=
  if !entscheidungImZusammenhangMitVermerk then some false
  else if schuldhaftUnrichtigerVermerk && vertrauenUndDisposition && schaden then some true
  else none

theorem pruefung_dritthaftung_beispiele :
    dritthaftung true true true true = some true ∧ dritthaftung true true true false = some false ∧ dritthaftung false true true true = none ∧
    dritthaftung true false true true = none ∧ dritthaftung true true false true = none := by decide

/-! ## § 276: Meinungsverschiedenheiten -/

/-- Wer einen Antrag nach § 276 stellt. -/
inductive Antragsteller276 where
  | abschlusspruefer
  | gesetzlicheVertreter
  | andere
  deriving DecidableEq, Repr

/-- § 276: Bei Meinungsverschiedenheiten über die Auslegung und Anwendung der Vorschriften über Jahresabschluss, Lagebericht, Konzernabschluss oder Konzernlagebericht entscheidet auf Antrag des Abschlussprüfers oder der
    gesetzlichen Vertreter ausschließlich der Gerichtshof erster Instanz im Verfahren außer Streitsachen. Antragsberechtigt sind genau diese beiden Personengruppen (für andere sagt der Text nichts: `none`); das Gericht
    ist ausschließlich zuständig.
    @key 10001702/p276/t1 -/
def darfAntragStellen : Antragsteller276 → Option Bool
  | .abschlusspruefer => some true
  | .gesetzlicheVertreter => some true
  | .andere => none

/-- Das Gericht entscheidet ausschließlich (§ 276). -/
def gerichtAusschliesslichZustaendig : Bool := true

theorem pruefung_276_beispiele :
    darfAntragStellen .abschlusspruefer = some true ∧ darfAntragStellen .gesetzlicheVertreter = some true ∧ darfAntragStellen .andere = none ∧
    gerichtAusschliesslichZustaendig = true := by decide


/-- Ergänzende Grenzfälle, die jeweils einen Mutanten töten: Feststellungen ohne Konzern, Bestandteile des Vermerks, Mindestzahl der Unterzeichner, Grenzen „fünffach“ und „zehnfach“ groß, Wahrheitstafeln von Verschwiegenheit und Informationszugang. -/
theorem pruefung_mutationstest :
    festzustellen false false false .jahresabschluss = true ∧ festzustellen false false false .lagebericht = true ∧
    festzustellen false false false .konzernlagebericht = false ∧ festzustellen true false false .konzernlagebericht = true ∧
    vermerkPflicht false false .nein .artUndUmfang = .ja ∧ vermerkPflicht true false .nein .artUndUmfang = .ja ∧
    mindestzahlUnterzeichner true 1 0 = 0 ∧ mindestzahlUnterzeichner true 1 1 = 1 ∧ mindestzahlUnterzeichner true 1 2 = 1 ∧
    mindestzahlUnterzeichner false 0 0 = 1 ∧ mindestzahlUnterzeichner true 0 0 = 0 ∧ mindestzahlUnterzeichner true 2 0 = 2 ∧
    mehrfachGross 10 { bilanzsumme := 30000000, umsatz := 500000000, arbeitnehmer := 300 } = false ∧
    mehrfachGross 10 { bilanzsumme := 30000000, umsatz := 500000001, arbeitnehmer := 300 } = true ∧
    mehrfachGross 5 { bilanzsumme := 30000000, umsatz := 250000000, arbeitnehmer := 300 } = false ∧
    mehrfachGross 5 { bilanzsumme := 30000000, umsatz := 250000001, arbeitnehmer := 300 } = true ∧
    verschwiegenheit .abschlusspruefer .dritte false = some true ∧ verschwiegenheit .gehilfe .dritte false = some true ∧
    verschwiegenheit .mitwirkenderGesetzlicherVertreter .dritte true = some true ∧ verschwiegenheit .andere .dritte true = none ∧
    verschwiegenheit .abschlusspruefer .aufsichtsratDerPruefungsgesellschaft true = some true ∧
    verschwiegenheit .gehilfe .aufsichtsratDerPruefungsgesellschaft true = some true ∧
    verschwiegenheit .abschlusspruefer .aufsichtsratDerPruefungsgesellschaft false = none ∧
    verschwiegenheit .andere .aufsichtsratDerPruefungsgesellschaft true = none ∧
    zugangZuInformationen true true = true ∧ zugangZuInformationen true false = false ∧ zugangZuInformationen false true = false ∧
    zugangZuInformationen false false = false := by decide +kernel

/-- Frühjahr 2020: Beginn am 1. April 2015: die fünf Jahre enden rechnerisch am 1. April 2020, mit den 40 Tagen am 11. Mai. -/
theorem pruefung_verjaehrung_fruehjahr2020 : verjaehrt ⟨2015, 4, 1⟩ ⟨2020, 5, 11⟩ = .nein ∧ verjaehrt ⟨2015, 4, 1⟩ ⟨2020, 5, 12⟩ = .ja := by decide +kernel

end AustrianLawLean.UGB.PruefungsberichtBestaetigungsvermerkHaftung
