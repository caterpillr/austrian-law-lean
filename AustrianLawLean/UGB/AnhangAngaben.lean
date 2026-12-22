import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.JahresabschlussGliederung

/-!
# Anhang: Gruppen der Angaben, Aufgliederungen und Entlastungen (§§ 236 bis 242 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 236 (`NOR40167663`), § 237 (`NOR40167664`), § 238 (`NOR40258760`), § 239 (`NOR40167666`), § 240 (`NOR40167667`), § 241 (`NOR40167668`), § 242 (`NOR40216777`).

Zitate:
* **§ 236 UGB:**
  * § 236 Satz 1: „Im Anhang sind die Bilanz und die Gewinn- und Verlustrechnung sowie die darauf angewandten Bilanzierungs- und Bewertungsmethoden so zu erläutern, dass ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Unternehmens vermittelt wird.“
  * § 236 Satz 2: „Eine kleine Gesellschaft braucht keine über die Anforderungen in diesem Bundesgesetz hinausgehenden Anhangangaben zu machen, soweit auf sie keine Rechnungslegungsvorschriften für Unternehmen bestimmter Rechtsformen anwendbar sind, die auf Rechtsakten der Europäischen Union beruhen.“
  * § 236 Satz 3: „Die Anhangangaben sind in der Reihenfolge der Darstellung der Posten in der Bilanz und in der Gewinn- und Verlustrechnung zu machen.“
* **§ 237 UGB:**
  * § 237 Abs 1 Satz 1: „Jede Gesellschaft hat im Anhang zusätzlich zu den aufgrund anderer Bestimmungen in diesem Bundesgesetz vorgesehenen Angaben folgende Angaben zu machen:“
  * § 237 Abs 1 Z 1: „die Bilanzierungs- und Bewertungsmethoden; diese umfassen insbesondere die Bewertungsgrundlagen für die verschiedenen Posten, eine Angabe zur Übereinstimmung dieser Bilanzierungs- und Bewertungsmethoden mit dem Konzept der Unternehmensfortführung und wesentliche Änderungen der Bilanzierungs- und Bewertungsmethoden; diese Angaben enthalten auch die Grundlagen für die Umrechnung in Euro, soweit den Posten Beträge zugrunde liegen, die auf eine andere Währung lauten oder ursprünglich gelautet haben;“
  * § 237 Abs 1 Z 2: „an Stelle des Vermerks unter der Bilanz der Gesamtbetrag der Haftungsverhältnisse (§ 199) sowie sonstiger wesentlicher finanzieller Verpflichtungen, die nicht auf der Passivseite auszuweisen sind, auch wenn ihnen gleichwertige Rückgriffsforderungen gegenüberstehen, sowie Art und Form jeder gewährten dinglichen Sicherheit; etwaige Pensionsverpflichtungen und Verpflichtungen gegenüber verbundenen oder assoziierten Unternehmen sind gesondert zu vermerken;“
  * § 237 Abs 1 Z 3 Satz 1: „die Beträge der den Mitgliedern des Vorstands und des Aufsichtsrats gewährten Vorschüsse und Kredite unter Angabe der Zinsen, der wesentlichen Bedingungen und der gegebenenfalls zurückgezahlten oder erlassenen Beträge sowie die zugunsten dieser Personen eingegangenen Haftungsverhältnisse.“
  * § 237 Abs 1 Z 3 Satz 2: „Diese Angaben sind zusammengefasst für jede dieser Personengruppen zu machen;“
  * § 237 Abs 1 Z 4: „der Betrag und die Wesensart der einzelnen Ertrags- oder Aufwandsposten von außerordentlicher Größenordnung oder von außerordentlicher Bedeutung;“
  * § 237 Abs 1 Z 5: „der Gesamtbetrag der Verbindlichkeiten mit einer Restlaufzeit von mehr als fünf Jahren sowie der Gesamtbetrag der Verbindlichkeiten, für die dingliche Sicherheiten bestellt sind, unter Angabe von Art und Form der Sicherheit;“
  * § 237 Abs 1 Z 6: „die durchschnittliche Zahl der Arbeitnehmer während des Geschäftsjahrs;“
  * § 237 Abs 1 Z 7: „Name und Sitz des Mutterunternehmens der Gesellschaft, das den Konzernabschluss für den kleinsten Kreis von Unternehmen aufstellt.“
  * § 237 Abs 2: „Kleine Aktiengesellschaften haben zusätzlich die Angabe nach § 238 Abs. 1 Z 11 im Anhang zu machen.“
* **§ 238 UGB:**
  * § 238 Abs 1 Satz 1: „Mittelgroße und große Gesellschaften haben im Anhang zusätzlich anzugeben:“
  * § 238 Abs 1 Z 1 Satz 1: „für jede Kategorie derivativer Finanzinstrumente:“
  * § 238 Abs 1 Z 1 lit a: „Art und Umfang der Finanzinstrumente,“
  * § 238 Abs 1 Z 1 lit b: „den beizulegenden Zeitwert der betreffenden Finanzinstrumente, soweit sich dieser gemäß § 189a Z 4 verlässlich ermitteln lässt, unter Angabe der angewandten Bewertungsmethode sowie eines gegebenenfalls vorhandenen Buchwertes und des Bilanzpostens, in welchem der Buchwert erfasst ist;“
  * § 238 Abs 1 Z 2 Satz 1: „für zum Finanzanlagevermögen gehörende Finanzinstrumente, die über ihrem beizulegenden Zeitwert ausgewiesen werden, wenn eine außerplanmäßige Abschreibung gemäß § 204 Abs. 2 zweiter Satz unterblieben ist:“
  * § 238 Abs 1 Z 2 lit a: „den Buchwert und den beizulegenden Zeitwert der einzelnen Vermögensgegenstände oder angemessener Gruppierungen sowie“
  * § 238 Abs 1 Z 2 lit b: „die Gründe für das Unterlassen einer Abschreibung gemäß § 204 Abs. 2 und jene Anhaltspunkte, die darauf hindeuten, dass die Wertminderung voraussichtlich nicht von Dauer ist;“
  * § 238 Abs 1 Z 3: „auf welchen Differenzen oder steuerlichen Verlustvorträgen die latenten Steuern beruhen und mit welchen Steuersätzen die Bewertung erfolgt ist; weiters sind die im Laufe des Geschäftsjahrs erfolgten Bewegungen der latenten Steuersalden anzugeben;“
  * § 238 Abs 1 Z 3a: „der Steueraufwand oder Steuerertrag, der sich nach dem Mindestbesteuerungsgesetz und ausländischen Steuergesetzen nach § 198 Abs. 10 Satz 3 Z 4 für das Geschäftsjahr ergibt, sowie eine Erläuterung etwaiger Auswirkungen der Anwendung des Mindestbesteuerungsgesetzes und ausländischer Steuergesetze nach § 198 Abs. 10 Satz 3 Z 4 auf die Gesellschaft;“
  * § 238 Abs 1 Z 4: „Name und Sitz anderer Unternehmen, an denen die Gesellschaft oder für deren Rechnung eine andere Person eine Beteiligung (§ 189a Z 2) hält; außerdem sind die Höhe des Anteils am Kapital, das Eigenkapital und das Ergebnis des letzten Geschäftsjahrs dieser Unternehmen anzugeben, für das ein Jahresabschluss vorliegt;“
  * § 238 Abs 1 Z 5: „das Bestehen von Genussscheinen, Genussrechten, Wandelschuldverschreibungen, Optionsscheinen, Optionen, Besserungsscheinen oder vergleichbaren Wertpapieren oder Rechten, unter Angabe der Zahl und der Rechte, die sie verbriefen;“
  * § 238 Abs 1 Z 6: „Name, Sitz und Rechtsform der Unternehmen, deren unbeschränkt haftender Gesellschafter die Gesellschaft ist;“
  * § 238 Abs 1 Z 7: „Name und Sitz des Mutterunternehmens der Gesellschaft, das den Konzernabschluss für den größten Kreis von Unternehmen aufstellt;“
  * § 238 Abs 1 Z 8: „im Fall der Offenlegung der von den Mutterunternehmen nach Z 7 und § 237 Abs. 1 Z 7 aufgestellten Konzernabschlüsse die Orte, wo diese erhältlich sind;“
  * § 238 Abs 1 Z 9: „den Vorschlag zur Verwendung des Ergebnisses oder gegebenenfalls die Verwendung des Ergebnisses;“
  * § 238 Abs 1 Z 10: „Art, Zweck und finanzielle Auswirkungen der nicht in der Bilanz enthaltenen und auch nicht gemäß § 237 Abs. 1 Z 2 anzugebenden Geschäfte, sofern die Risiken und Vorteile, die aus solchen Geschäften entstehen, wesentlich sind und die Offenlegung derartiger Risiken und Vorteile für die Beurteilung der Finanzlage der Gesellschaft notwendig ist;“
  * § 238 Abs 1 Z 11: „Art und finanzielle Auswirkungen wesentlicher Ereignisse nach dem Abschlussstichtag, die weder in der Gewinn- und Verlustrechnung noch in der Bilanz berücksichtigt sind;“
  * § 238 Abs 1 Z 12 Satz 1: „Geschäfte der Gesellschaft mit nahe stehenden Unternehmen und Personen im Sinn der gemäß der Verordnung (EG) Nr. 1606/2002 des Europäischen Parlaments und des Rates vom 19. Juli 2002 betreffend die Anwendung internationaler Rechnungslegungsstandards, ABl. Nr. L 2002/243, S. 1, übernommenen internationalen Rechnungslegungsstandards, einschließlich Angaben zu deren Wertumfang, zu der Art der Beziehung mit den nahe stehenden Unternehmen und Personen sowie weiterer Angaben zu den Geschäften, die für die Beurteilung der Finanzlage der Gesellschaft notwendig sind, sofern diese Geschäfte wesentlich und unter marktunüblichen Bedingungen abgeschlossen worden sind.“
  * § 238 Abs 1 Z 12 Satz 2: „Angaben über Einzelgeschäfte können nach Geschäftsarten zusammengefasst werden, sofern für die Beurteilung der Auswirkungen dieser Geschäfte auf die Finanzlage der Gesellschaft keine getrennten Angaben benötigt werden.“
  * § 238 Abs 1 Z 12 Satz 3: „Geschäfte zwischen verbundenen Unternehmen sind ausgenommen, wenn die an den Geschäften beteiligten Tochterunternehmen unmittelbar oder mittelbar in hundertprozentigem Anteilsbesitz ihres Mutterunternehmens stehen;“
  * § 238 Abs 1 Z 13: „bei Anwendung des Umsatzkostenverfahrens (§ 231 Abs. 3) die Aufwendungen des Geschäftsjahrs für Material und sonstige bezogene Herstellungsleistungen, gegliedert gemäß § 231 Abs. 2 Z 5, und den Personalaufwand des Geschäftsjahrs, gegliedert gemäß § 231 Abs. 2 Z 6;“
  * § 238 Abs 1 Z 14: „die Aufgliederung der nach § 237 Abs. 1 Z 2 anzugebenden Haftungsverhältnisse und Erläuterungen dazu; überdies sind wesentliche Verpflichtungen aus der Nutzung von in der Bilanz nicht ausgewiesenen Sachanlagen (§ 224 Abs. 2 A II) gesondert anzugeben, wobei der Betrag der Verpflichtungen des folgenden Geschäftsjahrs und der Gesamtbetrag der folgenden fünf Jahre anzugeben ist;“
  * § 238 Abs 1 Z 15: „Rückstellungen, die in der Bilanz nicht gesondert ausgewiesen werden, wenn sie einen erheblichen Umfang haben; diese Rückstellungen sind zu erläutern;“
  * § 238 Abs 1 Z 16: „den in der Bilanz nicht gesondert ausgewiesenen Betrag der Einlagen von stillen Gesellschaftern;“
  * § 238 Abs 1 Z 17: „bei der Anwendung einer Bewertungsmethode gemäß § 209 Abs. 2 die Unterschiedsbeträge für die jeweilige Gruppe, wenn die Bewertung im Vergleich zu einer Bewertung auf der Grundlage des letzten vor dem Abschlussstichtag bekannten Börsenkurses oder Marktpreises einen wesentlichen Unterschied aufweist;“
  * § 238 Abs 1 Z 18 Satz 1: „die auf das Geschäftsjahr entfallenden Aufwendungen für den Abschlussprüfer, aufgeschlüsselt nach den Aufwendungen für die Prüfung des Jahresabschlusses, für andere Bestätigungsleistungen, für Steuerberatungsleistungen und für sonstige Leistungen.“
  * § 238 Abs 1 Z 18 Satz 2: „Diese Angabe kann unterbleiben, wenn das Unternehmen in einen Konzernabschluss einbezogen und eine derartige Information darin enthalten ist;“
  * § 238 Abs 1 Z 19: „in der Bilanz ausgewiesene immaterielle Vermögensgegenstände, die von einem verbundenen Unternehmen oder von einem Gesellschafter mit einer Beteiligung (§ 189a Z 2) erworben wurden;“
  * § 238 Abs 1 Z 20: „die Beziehungen zu verbundenen Unternehmen; hiebei ist auch über Verträge zu berichten, die die Gesellschaft verpflichten, ihren Gewinn oder Verlust ganz oder teilweise an andere Personen zu überrechnen oder einen solchen von anderen Personen zu übernehmen;“
  * § 238 Abs 1 Z 21: „die im § 231 Abs. 2 Z 10 und Abs. 3 Z 9 enthaltenen Erträge sowie die im § 231 Abs. 2 Z 14 und Abs. 3 Z 13 enthaltenen Aufwendungen aus Gewinngemeinschaften.“
  * § 238 Abs 2 Satz 1: „Als derivative Finanzinstrumente im Sinn des Abs. 1 Z 1 gelten auch Verträge über den Erwerb oder die Veräußerung von Waren, bei denen jede der Vertragsparteien zur Abgeltung in bar oder durch ein anderes Finanzinstrument berechtigt ist, es sei denn, der Vertrag wurde geschlossen, um einen für den Erwerb, die Veräußerung oder den eigenen Gebrauch erwarteten Bedarf abzusichern, sofern diese Zweckwidmung von Anfang an bestand und nach wie vor besteht und der Vertrag mit der Lieferung der Ware als erfüllt gilt.“
  * § 238 Abs 2 Satz 2: „Bei der Anwendung allgemein anerkannter Bewertungsmodelle und -methoden (§ 189a Z 4) sind die zentralen Annahmen anzugeben, die jeweils der Bestimmung des beizulegenden Zeitwertes zugrunde gelegt wurden.“
  * § 238 Abs 3: „Mittelgroße Gesellschaften dürfen die Angaben gemäß Abs. 1 Z 12 auf diejenigen Geschäfte beschränken, die mit ihren Gesellschaftern, die eine Beteiligung (§ 189a Z 2) halten, mit Unternehmen, an denen die Gesellschaft selbst beteiligt ist, oder mit den Mitgliedern des Vorstands oder des Aufsichtsrats geschlossen werden.“
* **§ 239 UGB:**
  * § 239 Abs 1 Satz 1: „Der Anhang von mittelgroßen und großen Gesellschaften hat über Organe und Arbeitnehmer insbesondere anzuführen:“
  * § 239 Abs 1 Z 1: „die Aufgliederung der durchschnittlichen Zahl der Arbeitnehmer während des Geschäftsjahrs nach Arbeitern und Angestellten;“
  * § 239 Abs 1 Z 2: „die im Posten § 231 Abs. 2 Z 6 lit. b sublit. aa oder in der entsprechenden Angabe gemäß § 238 Abs. 1 Z 13 enthaltenen Aufwendungen für Abfertigungen oder einen Hinweis, dass der Betrag nur mehr aus Leistungen an betriebliche Mitarbeitervorsorgekassen besteht;“
  * § 239 Abs 1 Z 3: „die Aufwendungen für Abfertigungen und Pensionen, getrennt nach solchen für Vorstandsmitglieder und leitende Angestellte gemäß § 80 Abs. 1 AktG 1965 und für andere Arbeitnehmer;“
  * § 239 Abs 1 Z 4 Satz 1: „die Bezüge der Mitglieder des Vorstands, des Aufsichtsrats oder ähnlicher Einrichtungen gesondert für jede Personengruppe, und zwar:“
  * § 239 Abs 1 Z 4 lit a Satz 1: „die für die Tätigkeit im Geschäftsjahr gewährten Gesamtbezüge (Gehälter, Gewinnbeteiligungen, Aufwandsentschädigungen, Versicherungsentgelte, Provisionen und Nebenleistungen jeder Art).“
  * § 239 Abs 1 Z 4 lit a Satz 2: „In die Gesamtbezüge sind auch Bezüge einzurechnen, die nicht ausgezahlt, sondern in Ansprüche anderer Art umgewandelt oder zur Erhöhung anderer Ansprüche verwendet werden.“
  * § 239 Abs 1 Z 4 lit a Satz 3: „Erhalten Mitglieder des Vorstands von verbundenen Unternehmen für ihre Tätigkeit für das Unternehmen oder für ihre Tätigkeit als gesetzliche Vertreter oder Angestellte des verbundenen Unternehmens Bezüge, so sind diese Bezüge gesondert anzugeben;“
  * § 239 Abs 1 Z 4 lit b: „die Gesamtbezüge (Abfindungen, Ruhegehälter, Hinterbliebenenbezüge und Leistungen verwandter Art) der früheren Mitglieder der bezeichneten Organe und ihrer Hinterbliebenen; lit. a ist entsprechend anzuwenden.“
  * § 239 Abs 1 Z 5 lit a: „Anzahl und Aufteilung der insgesamt und der im Geschäftsjahr eingeräumten Optionen auf Arbeitnehmer und leitende Angestellte sowie auf die namentlich anzuführenden Organmitglieder; anzugeben sind die jeweils beziehbare Anzahl an Aktien sowie der Ausübungspreis oder die Grundlagen oder die Formel seiner Berechnung, die Laufzeit sowie zeitliche Ausübungsfenster, die Übertragbarkeit der Optionen, eine allfällige Behaltefrist für bezogene Aktien und die Art der Bedienung der Optionen;“
  * § 239 Abs 1 Z 5 lit b: „Anzahl, Aufteilung und Ausübungspreis der im Geschäftsjahr ausgeübten Optionen auf Arbeitnehmer und leitende Angestellte sowie auf die namentlich anzuführenden Organmitglieder;“
  * § 239 Abs 1 Z 5 lit c: „bei Gesellschaften nach § 189a Z 1 lit. a überdies den jeweiligen Schätzwert (allenfalls Bandbreite des Schätzwerts) der eingeräumten Optionen zum Bilanzstichtag sowie den Wert der im Geschäftsjahr ausgeübten Optionen zum Zeitpunkt der Ausübung.“
  * § 239 Abs 2 Satz 1: „Im Anhang einer großen oder mittelgroßen Gesellschaft sind alle im Geschäftsjahr tätigen Mitglieder des Vorstands und des Aufsichtsrats, auch wenn sie im Geschäftsjahr oder später ausgeschieden sind, mit dem Familiennamen und mindestens einem ausgeschriebenen Vornamen anzugeben.“
  * § 239 Abs 2 Satz 2: „Der Vorsitzende des Aufsichtsrats, seine Stellvertreter und ein etwaiger Vorsitzender des Vorstands sind als solche zu bezeichnen.“
* **§ 240 UGB:**
  * § 240 Satz 1: „Große Gesellschaften haben im Anhang zusätzlich die Aufgliederung der Umsatzerlöse nach Tätigkeitsbereichen sowie nach geographisch bestimmten Märkten anzugeben, soweit sich, unter Berücksichtigung der Organisation des Verkaufs von Erzeugnissen und der Erbringung von Dienstleistungen, die Tätigkeitsbereiche und geographisch bestimmten Märkte untereinander erheblich unterscheiden.“
  * § 240 Satz 2: „Die Umsatzerlöse brauchen jedoch nicht aufgegliedert zu werden, soweit die Aufgliederung nach vernünftiger unternehmerischer Beurteilung geeignet ist, dem Unternehmen einen erheblichen Nachteil zuzufügen; die Anwendung dieser Ausnahmeregelung ist im Anhang zu erwähnen.“
* **§ 241 UGB:**
  * § 241 Satz 1: „Im Anhang von großen oder mittelgroßen Aktiengesellschaften sind auch Angaben zu machen über“
  * § 241 Z 1: „den auf jede Aktiengattung entfallenden Betrag des Grundkapitals, bei Nennbetragsaktien die Nennbeträge und die Zahl der Aktien jedes Nennbetrags, bei Stückaktien deren Zahl sowie, wenn mehrere Gattungen bestehen, die Zahl der Aktien jeder Gattung;“
  * § 241 Z 2: „den Bestand und den Zugang an Aktien, die ein Aktionär für Rechnung der Gesellschaft oder eines verbundenen Unternehmens oder ein verbundenes Unternehmen als Gründer oder Zeichner oder in Ausübung eines bei einer bedingten Kapitalerhöhung eingeräumten Umtausch- oder Bezugsrechts übernommen hat; sind solche Aktien im Geschäftsjahr verwertet worden, so ist auch über die Verwertung unter Angabe des Erlöses und der Verwendung des Erlöses zu berichten;“
  * § 241 Z 3: „Aktien, die aus einer bedingten Kapitalerhöhung oder einem genehmigten Kapital im Geschäftsjahr gezeichnet wurden;“
  * § 241 Z 4: „das genehmigte Kapital;“
  * § 241 Z 5: „den Betrag des unter den Verbindlichkeiten ausgewiesenen nachrangigen Kapitals;“
  * § 241 Z 6: „das Bestehen einer wechselseitigen Beteiligung (§ 189a Z 2) unter Angabe des beteiligten Unternehmens.“
* **§ 242 UGB:**
  * § 242 Abs 1 Satz 1: „Kleinstkapitalgesellschaften brauchen keinen Anhang aufzustellen, wenn sie die nach § 237 Abs. 1 Z 2 und 3 geforderten Angaben unter der Bilanz machen.“
  * § 242 Abs 1 Satz 2: „Bei Kleinstkapitalgesellschaften wird davon ausgegangen, dass der nach den Bestimmungen dieses Bundesgesetzes erstellte Jahresabschluss ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage gemäß § 222 Abs. 2 vermittelt, weshalb § 222 Abs. 2 zweiter Satz und § 222 Abs. 3 keine Anwendung finden.“
  * § 242 Abs 2 Satz 1: „Bei allen anderen Kapitalgesellschaften können die Angaben gemäß § 238 Abs. 1 Z 4 unterbleiben, soweit sie“
  * § 242 Abs 2 Z 1: „nicht wesentlich (§ 189a Z 10) sind oder“
  * § 242 Abs 2 Z 2: „nach vernünftiger unternehmerischer Beurteilung geeignet sind, dem Unternehmen oder dem anderen Unternehmen einen erheblichen Nachteil zuzufügen, wobei in diesem Fall die Anwendung dieser Ausnahmeregelung im Anhang erwähnt werden muss.“
  * § 242 Abs 2 Satz 1: „Die Angabe des Eigenkapitals und des Jahresergebnisses kann unterbleiben, wenn das Unternehmen, über das gemäß § 238 Abs. 1 Z 4 zu berichten ist, seinen Jahresabschluss nicht offenzulegen hat und es von der berichtenden Gesellschaft nicht beherrscht wird.“
  * § 242 Abs 3 Satz 1: „Bei der Berichterstattung gemäß § 238 Abs. 1 Z 20 brauchen Einzelheiten nicht angegeben zu werden, soweit die Angaben nach vernünftiger unternehmerischer Beurteilung geeignet sind, dem Unternehmen oder einem verbundenen Unternehmen einen erheblichen Nachteil zuzufügen.“
  * § 242 Abs 3 Satz 2: „Die Anwendung der Ausnahmeregelung ist im Anhang anzugeben.“
  * § 242 Abs 4: „Betreffen die Aufschlüsselungen gemäß § 239 Abs. 1 Z 3 und 4 weniger als drei Personen, so dürfen sie bei Gesellschaften, die nicht zur Aufstellung eines Coporate Governance-Berichts nach § 243c verpflichtet sind, unterbleiben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 236 bis 242 (je 0 Treffer; 0 Treffer heißt nur, dass unter „UGB §…“ nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine: Es gibt keine Rechtsprechung zu diesen Paragraphen.

## Befunde

* **Gruppen statt einzelner Angaben (`gruppe`, `pflicht`):** Die §§ 237 bis 241 sind eine lange Liste von Angaben; was jeweils verlangt wird, hängt allein an der Gruppe, für die der Satz 1 des Absatzes gilt (alle, mittelgroße und große, nur große, Aktiengesellschaften mittelgroß und groß). Das Modell sagt deshalb nur, ob eine Angabe zu machen ist, nicht, was sie enthält (siehe Nicht modelliert). Wo die Gruppe nicht zutrifft, ist das Ergebnis `Regelungslage.nichtGeregelt`, nie „verboten“.
* **§ 237 Abs 2 und § 238 Abs 1 Z 11:** Kleine Aktiengesellschaften haben zusätzlich die Angabe nach § 238 Abs 1 Z 11 zu machen; `pflicht` setzt das für `Angabe.ereignisseNachStichtag` und `Rechtsform.ag` ein (auch für Kleinstgesellschaften, weil sie als klein gelten).
* **Zwei Lesarten der „folgenden fünf Jahre“ (§ 238 Abs 1 Z 14, `fuenfJahresSummen`):** Der Wortlaut „der Betrag der Verpflichtungen des folgenden Geschäftsjahrs und der Gesamtbetrag der folgenden fünf Jahre“ lässt offen, ob das folgende Geschäftsjahr zu den fünf Jahren zählt (Jahre 1 bis 5) oder die fünf Jahre danach gemeint sind (Jahre 2 bis 6). Das Modell führt beide (`anhang_fuenf_jahressumme`).
* **Zusammenspiel mit § 242:** `beteiligungsangabenUnterbleiben` und `eigenkapitalErgebnisUnterbleiben` bilden die beiden Sätze des Abs 2; das Modell sagt nur, ob die Angabe unterbleiben kann, und nicht, ob der Hinweis im Anhang erwähnt wurde (`@nicht-modelliert`, siehe unten).
* **Duplizierter Schlüssel in § 242 Abs 2:** Der Absatz hat zwei Sätze mit dem Schlüssel `10001702/p242/abs2/satz1` (der zweite Satz beginnt „Die Angabe des Eigenkapitals …“). Beide stehen unter dem Schlüssel des Absatzes (`10001702/p242/abs2`).

**Annahmen:** Die Größenklasse (`Rechnungslegung.Klasse`) liefert der Aufrufer; „Kleinstkapitalgesellschaft“ ist `Klasse.kleinst`, die als klein gilt. „Wesentlich“ (§ 189a Z 10), „erheblicher Nachteil“, „erheblich unterscheiden“, „möglichst getreues Bild“ und „beherrscht“ sind Wertungen des Aufrufers (`Wertung`). Die Rechtsform ist `Rechtsform.ag`, `Rechtsform.gmbh` oder `Rechtsform.andere`; Anhangpflichten treffen im Modell alle drei (die Vorschrift gilt für Kapitalgesellschaften).

## Nicht modelliert

* Der Inhalt der einzelnen Angaben der §§ 237 bis 241 (zum Beispiel was zu den derivativen Finanzinstrumenten, den Beteiligungen oder den Organbezügen im Einzelnen anzugeben ist): Das Modell sagt nur, ob die Angabe zu machen ist.
* Dass die Erwähnung der Ausnahme im Anhang erfolgt (§ 240 Satz 2 Halbsatz 2, § 242 Abs 2 Z 2 und Abs 3 Satz 2): als Eingabe `ausnahmeErwaehnen` nur für § 240.

## Mutationstest

Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen (`umsatzAufgliederungErforderlich`, `beteiligungsangabenUnterbleiben`), sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. Das Werkzeug bricht `anhang_erlaeuterung` und `anhang_durchreichen` mit keinem Mutanten, weil die geprüften Definitionen (`zusatzangabenEntfallen`, `reihenfolgeBilanzposten`, `erlaeuterungGenuegt`, `gesondertAnzugeben`) keinen gültigen Werkzeugmutanten haben; die Handmutanten unten brechen beide Sätze (`anhang_erlaeuterung`: `zusatzangabenEntfallen`, `reihenfolgeBilanzposten`; `anhang_durchreichen`: `erlaeuterungGenuegt`, `gesondertAnzugeben`); `anhang_monoton` ist eine Aussage für alle Eingaben.

Nachtrag 22. Dezember 2026 (geändert: `umsatzAufgliederungErforderlich`): nur diese erneut mutiert, 3 Mutanten, 3 gültig, 2 getötet, 1 überlebt (vertauschte Argumente von `Wertung.und`, gleichwertig).

Für Definitionen ohne gültigen Werkzeugmutanten wurde je ein Mutant von Hand gebildet und geprüft, dass ein Satz bricht: `zusatzangabenEntfallen` (ohne die Prüfung der Größenklasse), `erlaeuterungGenuegt` (immer `Wertung.ja`; dafür `anhang_durchreichen`), `reihenfolgeBilanzposten` (immer `true`), `gesondertAnzugeben` (um die umgewandelten Bezüge erhöht), `anzugebendeMitglieder` (Filter nach „ausgeschieden“ statt „tätig“), `beziehungenEinzelheitenUnterbleiben` (Wertung verneint).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 236 bis 242 UGB (Anhang: Gruppen der Angaben, Entlastungen) | `anhang_gruppen`, `anhang_erlaeuterung`, `anhang_fuenf_jahre`, `anhang_fuenf_jahressumme`, `anhang_nahestehende`, `anhang_organe`, `anhang_umsatz`, `anhang_unterlassen`


namespace AustrianLawLean.UGB.AnhangAngaben

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage Rechtsform Posten aufsteigend aufteilung wennDann nurWenn nichtKlein pflichtNichtKlein restlaufzeitUeber)

/-! ## Die Angaben und ihre Gruppen -/

/-- Die Gruppe von Gesellschaften, für die der Anhang eine Angabe verlangt. -/
inductive Gruppe where
  /-- § 237 Abs 1: jede Gesellschaft. -/
  | alle
  /-- § 238 Abs 1 und § 239 Abs 1, 2: mittelgroße und große Gesellschaften. -/
  | mittelUndGross
  /-- § 240: große Gesellschaften. -/
  | nurGross
  /-- § 241: große oder mittelgroße Aktiengesellschaften. -/
  | aktiengesellschaftenMittelUndGross
  /-- § 237 Abs 2: kleine Aktiengesellschaften (nur die Angabe nach § 238 Abs 1 Z 11). -/
  | kleineAktiengesellschaften
  deriving DecidableEq, Repr

/-- Die einzelnen Angaben des Anhangs nach §§ 237 bis 241 (ohne die Angaben, die andere Bestimmungen des Gesetzes vorsehen). -/
inductive Angabe where
  -- § 237 Abs 1
  | bilanzierungsmethoden | haftungsverhaeltnisse | vorschuesseOrgane | ausserordentlichePosten | verbindlichkeitenUeberFuenfJahre | arbeitnehmerZahl | mutterKleinsterKreis
  -- § 238 Abs 1
  | derivate | finanzanlagenUeberZeitwert | latenteSteuern | mindeststeuer | beteiligungen | genussrechte | unbeschraenktHaftender | mutterGroessterKreis
  | konzernabschlussOrte | ergebnisverwendung | nichtBilanzierteGeschaefte | ereignisseNachStichtag | nahestehende | umsatzkostenAufgliederung | haftungsAufgliederung
  | rueckstellungen | stilleEinlagen | bewertungsunterschiede | abschlusspruefer | erworbeneImmaterielle | verbundeneBeziehungen | gewinngemeinschaften
  -- § 239 Abs 1
  | arbeiterAngestellte | abfertigungen | abfertigungenPensionen | organbezuege | optionen
  -- § 239 Abs 2
  | organmitglieder
  -- § 240
  | umsatzAufgliederung
  -- § 241
  | aktienGattungen | aktienUebernahme | bedingtesKapital | genehmigtesKapital | nachrangigesKapital | wechselseitigeBeteiligung
  deriving DecidableEq, Repr

/-- Die Gruppe der Angabe. Die Gruppierung folgt dem Satz 1 des jeweiligen Absatzes; § 237 Abs 2 kennt für kleine Aktiengesellschaften eine einzige Angabe (`Angabe.ereignisseNachStichtag`, § 238 Abs 1 Z 11).
    @key 10001702/p237/abs1, 10001702/p238/abs1, 10001702/p238/abs2, 10001702/p239/abs1, 10001702/p239/abs2, 10001702/p240/t1/satz1, 10001702/p241 -/
def gruppe : Angabe → Gruppe
  | .bilanzierungsmethoden | .haftungsverhaeltnisse | .vorschuesseOrgane | .ausserordentlichePosten | .verbindlichkeitenUeberFuenfJahre | .arbeitnehmerZahl | .mutterKleinsterKreis => .alle
  | .umsatzAufgliederung => .nurGross
  | .aktienGattungen | .aktienUebernahme | .bedingtesKapital | .genehmigtesKapital | .nachrangigesKapital | .wechselseitigeBeteiligung => .aktiengesellschaftenMittelUndGross
  | _ => .mittelUndGross

/-- Ob die Angabe nach den Sätzen 1 der §§ 237 bis 241 zu machen ist, ohne die Erleichterungen des § 242: Kleine Aktiengesellschaften müssen nach § 237 Abs 2 zusätzlich die Angabe nach § 238 Abs 1 Z 11 machen. Wo die Gruppe nicht
    zutrifft, sagt das Gesetz nichts (`Regelungslage.nichtGeregelt`), nicht, dass die Angabe verboten ist.
    @key 10001702/p237/abs2 -/
def pflicht (k : Klasse) (r : Rechtsform) (a : Angabe) : Regelungslage :=
  match gruppe a with
  | .alle => .besteht
  | .mittelUndGross => if nichtKlein k then .besteht else if r = .ag ∧ a = .ereignisseNachStichtag then .besteht else .nichtGeregelt
  | .nurGross => if k = .gross then .besteht else .nichtGeregelt
  | .aktiengesellschaftenMittelUndGross => if nichtKlein k ∧ r = .ag then .besteht else .nichtGeregelt
  | .kleineAktiengesellschaften => .nichtGeregelt

/-! ## § 236 -/

/-- Satz 2: Eine kleine Gesellschaft braucht keine über das Gesetz hinausgehenden Anhangangaben zu machen, soweit auf sie keine Rechnungslegungsvorschriften anwendbar sind, die auf Rechtsakten der Europäischen Union beruhen; für andere Klassen und bei
    anwendbaren Vorschriften sagt der Satz nichts. (Kleinstgesellschaften gelten als klein.)
    @key 10001702/p236/t1/satz2 -/
def zusatzangabenEntfallen (k : Klasse) (euVorschriftenAnwendbar : Wertung) : Regelungslage :=
  if nichtKlein k then .nichtGeregelt else wennDann (Wertung.nicht euVorschriftenAnwendbar)

/-- Satz 1: Der Anhang erläutert Bilanz und Gewinn- und Verlustrechnung so, dass ein möglichst getreues Bild vermittelt wird: eine Wertung des Aufrufers.
    @key 10001702/p236/t1/satz1 -/
def erlaeuterungGenuegt (getreuesBild : Wertung) : Wertung := getreuesBild

/-- Satz 3: Die Anhangangaben stehen in der Reihenfolge der Posten der Bilanz.
    @key 10001702/p236/t1/satz3 -/
def reihenfolgeBilanzposten (angegebenePosten : List Posten) : Bool := aufsteigend angegebenePosten

/-! ## § 237 und § 238: einzelne Rechnungen -/

/-- § 237 Abs 1 Z 5: Der Gesamtbetrag der Verbindlichkeiten mit einer Restlaufzeit von mehr als fünf Jahren (zweite Komponente von `aufteilung`); jede Verbindlichkeit ist mit Fälligkeit und Betrag angegeben.
    @key 10001702/p237/abs1/z5 -/
def verbindlichkeitenMehrAlsFuenfJahre (stichtag : Datum) (verbindlichkeiten : List (Datum × Nat)) : Nat := (aufteilung 5 stichtag verbindlichkeiten).2

/-- § 238 Abs 1 Z 14: Die Verpflichtungen aus nicht bilanzierten Sachanlagen: der Betrag des folgenden Geschäftsjahrs und der Gesamtbetrag „der folgenden fünf Jahre“. Der Wortlaut lässt zwei Lesarten zu: die fünf Jahre
    einschließlich des folgenden Geschäftsjahrs (Jahre 1 bis 5) oder die fünf Jahre danach (Jahre 2 bis 6). Das Ergebnis ist das Paar der beiden Summen (erste Lesart, zweite Lesart); welche gilt, entscheidet der Aufrufer.
    @key 10001702/p238/abs1/z14 -/
def fuenfJahresSummen (jahresbetraege : List Nat) : Nat × Nat :=
  ((jahresbetraege.take 5).foldl (· + ·) 0, ((jahresbetraege.drop 1).take 5).foldl (· + ·) 0)

/-- § 238 Abs 1 Z 12 mit Satz 3 und Abs 3: Die Angabe über Geschäfte mit nahe stehenden Unternehmen und Personen ist zu machen, wenn die Geschäfte wesentlich und marktunüblich sind; Geschäfte zwischen verbundenen Unternehmen sind
    ausgenommen, wenn die beteiligten Tochterunternehmen in hundertprozentigem Anteilsbesitz stehen. Mittelgroße Gesellschaften dürfen sich auf Geschäfte mit Gesellschaftern, Beteiligungsunternehmen und Organmitgliedern beschränken (`mittelgrosseBeschraenkung`).
    @key 10001702/p238/abs1/z12/satz1, 10001702/p238/abs1/z12/satz2, 10001702/p238/abs1/z12/satz3, 10001702/p238/abs3 -/
def nahestehendeAngabe (k : Klasse) (wesentlich marktunueblich : Wertung) (hundertProzentTochter : Bool) : Regelungslage :=
  if nichtKlein k = false then .nichtGeregelt
  else if hundertProzentTochter then .ausgeschlossen else pflichtNichtKlein k (Wertung.und wesentlich marktunueblich)

/-- § 238 Abs 3: Ob die Beschränkung der Angaben nach Abs 1 Z 12 zulässig ist: bei mittelgroßen Gesellschaften ja; für andere Klassen sagt die Stelle nichts.
    @key 10001702/p238/abs3 -/
def mittelgrosseBeschraenkung (k : Klasse) : Regelungslage := if k = .mittel then .besteht else .nichtGeregelt

/-- § 238 Abs 1 Z 18 Satz 2: Die Angabe der Aufwendungen für den Abschlussprüfer kann unterbleiben, wenn das Unternehmen in einen Konzernabschluss einbezogen und eine derartige Information darin enthalten ist.
    @key 10001702/p238/abs1/z18/satz2 -/
def abschlusspruefungUnterbleibt (inKonzernabschlussEinbezogen informationEnthalten : Bool) : Regelungslage :=
  if inKonzernabschlussEinbezogen && informationEnthalten then .besteht else .nichtGeregelt

/-- § 238 Abs 2 Satz 1: Verträge über den Erwerb oder die Veräußerung von Waren gelten als derivative Finanzinstrumente, wenn jede Vertragspartei zur Abgeltung in bar oder durch ein anderes Finanzinstrument berechtigt ist, es sei denn, die
    Absicherung eigenen Bedarfs besteht von Anfang an und nach wie vor und der Vertrag gilt mit der Lieferung als erfüllt. `false` heißt nur: Der Vertrag gilt nicht kraft dieser Fiktion als Derivat; ob er es aus
    anderem Grund ist, sagt die Bestimmung nicht.
    @key 10001702/p238/abs2/satz1 -/
def giltAlsDerivatKraftAbs2 (beideBarAbgeltungBerechtigt eigenbedarfVonAnfangUndNochImmer vertragMitLieferungErfuellt : Bool) : Bool :=
  beideBarAbgeltungBerechtigt && !(eigenbedarfVonAnfangUndNochImmer && vertragMitLieferungErfuellt)

/-! ## § 239 -/

/-- Die Bezüge einer Personengruppe, in Cent. -/
structure Bezuege where
  gehaelterUndEntgelte : Nat
  /-- Bezüge, die in Ansprüche anderer Art umgewandelt oder zur Erhöhung anderer Ansprüche verwendet werden. -/
  umgewandelt : Nat
  /-- Bezüge von verbundenen Unternehmen (Satz 3, gesondert anzugeben, nicht in den Gesamtbezügen). -/
  vonVerbundenen : Nat
  deriving DecidableEq, Repr

/-- Abs 1 Z 4 lit a Satz 1 und 2: Die Gesamtbezüge für die Tätigkeit im Geschäftsjahr umfassen auch die umgewandelten Bezüge.
    @key 10001702/p239/abs1/z4/lita/satz1, 10001702/p239/abs1/z4/lita/satz2 -/
def gesamtbezuege (b : Bezuege) : Nat := b.gehaelterUndEntgelte + b.umgewandelt

/-- Abs 1 Z 4 lit a Satz 3: Bezüge von verbundenen Unternehmen sind gesondert anzugeben.
    @key 10001702/p239/abs1/z4/lita/satz3 -/
def gesondertAnzugeben (b : Bezuege) : Nat := b.vonVerbundenen

/-- Abs 1 Z 5 lit c: Den Schätzwert der eingeräumten Optionen verlangt das Gesetz nur von Gesellschaften nach § 189a Z 1 lit a (Kapitalmarktgesellschaften); für andere sagt die Stelle nichts.
    @key 10001702/p239/abs1/z5/litc -/
def optionsSchaetzwert (kapitalmarktgesellschaft : Bool) : Regelungslage := if kapitalmarktgesellschaft then .besteht else .nichtGeregelt

/-- Abs 2 Satz 1: Alle im Geschäftsjahr tätigen Mitglieder sind anzugeben, auch wenn sie im Geschäftsjahr oder später ausgeschieden sind: Jedes Mitglied, das im Geschäftsjahr tätig war, steht in der Angabe; ob es ausgeschieden ist, ist ohne Belang.
    @key 10001702/p239/abs2/satz1, 10001702/p239/abs2/satz2 -/
def anzugebendeMitglieder (mitglieder : List (Nat × Bool × Bool)) : List Nat := (mitglieder.filter (fun m => m.2.1)).map (·.1)

/-! ## § 240 -/

/-- Satz 1 und 2: Große Gesellschaften geben die Umsatzerlöse nach Tätigkeitsbereichen und Märkten gegliedert an, soweit sich diese erheblich unterscheiden. Die Aufgliederung entfällt, soweit sie geeignet ist, dem Unternehmen einen erheblichen Nachteil
    zuzufügen (bei feststehendem Nachteil `ausgeschlossen`: das Gesetz befreit ausdrücklich); dann ist die Anwendung der Ausnahme im Anhang zu erwähnen (`ausnahmeErwaehnen`).
    @key 10001702/p240/t1/satz1, 10001702/p240/t1/satz2 -/
def umsatzAufgliederungErforderlich (k : Klasse) (erheblichVerschieden erheblicherNachteil : Wertung) : Regelungslage :=
  if k ≠ .gross then .nichtGeregelt
  else if erheblicherNachteil = .ja then .ausgeschlossen
  else wennDann (Wertung.und erheblichVerschieden (Wertung.nicht erheblicherNachteil))

/-- Satz 2 Halbsatz 2: Wird die Ausnahme angewandt, ist das im Anhang zu erwähnen.
    @key 10001702/p240/t1/satz2 -/
def ausnahmeErwaehnen (ausnahmeAngewandt : Bool) : Regelungslage := if ausnahmeAngewandt then .besteht else .nichtGeregelt

/-! ## § 242: Unterlassen von Angaben -/

/-- Abs 1 Satz 1: Kleinstkapitalgesellschaften brauchen keinen Anhang aufzustellen, wenn sie die Angaben nach § 237 Abs 1 Z 2 und 3 unter der Bilanz machen; unter anderen Voraussetzungen und für andere Klassen sagt der Satz nichts.
    @key 10001702/p242/abs1/satz1 -/
def anhangEntbehrlich (k : Klasse) (z2UndZ3UnterBilanz : Bool) : Regelungslage := if k = .kleinst && z2UndZ3UnterBilanz then .besteht else .nichtGeregelt

/-- Abs 1 Satz 2: Bei Kleinstkapitalgesellschaften finden § 222 Abs 2 zweiter Satz und § 222 Abs 3 keine Anwendung; für andere Klassen sagt der Satz nichts.
    @key 10001702/p242/abs1/satz2 -/
def zusatzangabenNachParagraph222 (k : Klasse) : Regelungslage := if k = .kleinst then .ausgeschlossen else .nichtGeregelt

/-- Abs 2 Satz 1 mit Z 1 und 2: Bei allen anderen Kapitalgesellschaften (nicht Kleinstkapitalgesellschaften) können die Angaben nach § 238 Abs 1 Z 4 unterbleiben, soweit sie nicht wesentlich sind oder geeignet sind, einen erheblichen Nachteil zuzufügen
    (Z 2, dann ist die Anwendung im Anhang zu erwähnen).
    @key 10001702/p242/abs2 -/
def beteiligungsangabenUnterbleiben (k : Klasse) (wesentlich erheblicherNachteil : Wertung) : Regelungslage :=
  if k = .kleinst then .nichtGeregelt else wennDann (Wertung.oder (Wertung.nicht wesentlich) erheblicherNachteil)

/-- Abs 2 (letzter Satz): Die Angabe des Eigenkapitals und des Jahresergebnisses kann unterbleiben, wenn das Unternehmen seinen Jahresabschluss nicht offenzulegen hat und von der berichtenden Gesellschaft nicht beherrscht wird.
    @key 10001702/p242/abs2 -/
def eigenkapitalErgebnisUnterbleiben (offenlegungspflicht : Bool) (beherrscht : Wertung) : Regelungslage :=
  if offenlegungspflicht then .nichtGeregelt else wennDann (Wertung.nicht beherrscht)

/-- Abs 3: Bei der Berichterstattung über die Beziehungen zu verbundenen Unternehmen (§ 238 Abs 1 Z 20) brauchen Einzelheiten nicht angegeben zu werden, soweit sie geeignet sind, einen erheblichen Nachteil zuzufügen; die Anwendung der Ausnahme ist im Anhang anzugeben.
    @key 10001702/p242/abs3/satz1, 10001702/p242/abs3/satz2 -/
def beziehungenEinzelheitenUnterbleiben (erheblicherNachteil : Wertung) : Regelungslage := wennDann erheblicherNachteil

/-- Abs 4: Betreffen die Aufschlüsselungen nach § 239 Abs 1 Z 3 und 4 weniger als drei Personen, dürfen sie bei Gesellschaften unterbleiben, die nicht zur Aufstellung eines Corporate-Governance-Berichts (§ 243c) verpflichtet sind; sonst sagt die Stelle nichts.
    @key 10001702/p242/abs4 -/
def aufschluesselungUnterbleibt (anzahlPersonen : Nat) (corporateGovernanceBerichtPflicht : Bool) : Regelungslage :=
  if anzahlPersonen < 3 && !corporateGovernanceBerichtPflicht then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- § 237 bis 241: Die Gruppen beidseitig an Beispielen: Alle Gesellschaften machen Z 1 bis 7 des § 237; nur große die Umsatzaufgliederung; nur mittelgroße und große die Angaben nach § 238; Aktiengesellschaften mittelgroß und groß die nach § 241; kleine Aktiengesellschaften nur die
    Angabe nach § 238 Abs 1 Z 11. Für alle anderen Kombinationen: nichtGeregelt. -/
theorem anhang_gruppen :
    pflicht .kleinst .gmbh .bilanzierungsmethoden = .besteht ∧ pflicht .klein .gmbh .arbeitnehmerZahl = .besteht ∧
    pflicht .klein .gmbh .derivate = .nichtGeregelt ∧ pflicht .mittel .gmbh .derivate = .besteht ∧ pflicht .gross .gmbh .organbezuege = .besteht ∧
    pflicht .mittel .gmbh .umsatzAufgliederung = .nichtGeregelt ∧ pflicht .gross .gmbh .umsatzAufgliederung = .besteht ∧
    pflicht .mittel .ag .aktienGattungen = .besteht ∧ pflicht .mittel .gmbh .aktienGattungen = .nichtGeregelt ∧ pflicht .klein .ag .aktienGattungen = .nichtGeregelt ∧
    pflicht .klein .ag .ereignisseNachStichtag = .besteht ∧ pflicht .klein .gmbh .ereignisseNachStichtag = .nichtGeregelt ∧ pflicht .klein .ag .derivate = .nichtGeregelt ∧
    pflicht .kleinst .ag .ereignisseNachStichtag = .besteht ∧ pflicht .gross .andere .organmitglieder = .besteht := by decide

/-- § 236: Satz 2 entlastet nur kleine Gesellschaften, wenn keine Unionsvorschriften anwendbar sind; Satz 3: Die Reihenfolge der Posten. -/
theorem anhang_erlaeuterung :
    zusatzangabenEntfallen .klein .nein = .besteht ∧ zusatzangabenEntfallen .kleinst .nein = .besteht ∧ zusatzangabenEntfallen .klein .ja = .nichtGeregelt ∧
    zusatzangabenEntfallen .klein .offen = .offen ∧ zusatzangabenEntfallen .mittel .nein = .nichtGeregelt ∧ zusatzangabenEntfallen .gross .offen = .nichtGeregelt ∧
    reihenfolgeBilanzposten [.grundstuecke, .beteiligungen] = true ∧ reihenfolgeBilanzposten [.beteiligungen, .grundstuecke] = false ∧ reihenfolgeBilanzposten [] = true := by decide

/-- § 237 Abs 1 Z 5: Fällig genau fünf Jahre nach dem Stichtag zählt nicht, einen Tag später schon. -/
theorem anhang_fuenf_jahre :
    verbindlichkeitenMehrAlsFuenfJahre ⟨2026, 12, 31⟩ [(⟨2031, 12, 31⟩, 100), (⟨2032, 1, 1⟩, 20), (⟨2040, 1, 1⟩, 3), (⟨2027, 1, 1⟩, 7)] = 23 ∧
    verbindlichkeitenMehrAlsFuenfJahre ⟨2026, 12, 31⟩ [] = 0 := by decide +kernel

/-- § 238 Abs 1 Z 14: Die beiden Lesarten der „folgenden fünf Jahre“ unterscheiden sich: Jahre 1 bis 5 (110 = 1+2+3+4+100 ... hier 15) gegen Jahre 2 bis 6 (20); weniger als fünf Jahre werden nur teilweise gezählt. -/
theorem anhang_fuenf_jahressumme :
    fuenfJahresSummen [1, 2, 3, 4, 5, 6] = (15, 20) ∧ fuenfJahresSummen [1, 2, 3] = (6, 5) ∧ fuenfJahresSummen [] = (0, 0) ∧ fuenfJahresSummen [7] = (7, 0) ∧ fuenfJahresSummen [1, 2, 3, 4, 5, 6, 7, 8] = (15, 20) := by decide

/-- § 238 Abs 1 Z 12, Abs 3: Geschäfte mit nahe stehenden Unternehmen sind nur bei Wesentlichkeit und Marktunüblichkeit anzugeben; Geschäfte zwischen hundertprozentig gehaltenen Tochterunternehmen sind ausgenommen; die Beschränkung des Abs 3 gilt nur für mittelgroße. -/
theorem anhang_nahestehende :
    nahestehendeAngabe .mittel .ja .ja false = .besteht ∧ nahestehendeAngabe .gross .ja .nein false = .nichtGeregelt ∧ nahestehendeAngabe .gross .nein .ja false = .nichtGeregelt ∧
    nahestehendeAngabe .gross .ja .ja true = .ausgeschlossen ∧ nahestehendeAngabe .klein .ja .ja true = .nichtGeregelt ∧ nahestehendeAngabe .kleinst .ja .ja true = .nichtGeregelt ∧ nahestehendeAngabe .klein .ja .ja false = .nichtGeregelt ∧ nahestehendeAngabe .gross .ja .offen false = .offen ∧
    mittelgrosseBeschraenkung .mittel = .besteht ∧ mittelgrosseBeschraenkung .gross = .nichtGeregelt ∧ mittelgrosseBeschraenkung .klein = .nichtGeregelt ∧
    abschlusspruefungUnterbleibt true true = .besteht ∧ abschlusspruefungUnterbleibt true false = .nichtGeregelt ∧ abschlusspruefungUnterbleibt false true = .nichtGeregelt ∧
    giltAlsDerivatKraftAbs2 true false false = true ∧ giltAlsDerivatKraftAbs2 true true true = false ∧ giltAlsDerivatKraftAbs2 true true false = true ∧
    giltAlsDerivatKraftAbs2 true false true = true ∧ giltAlsDerivatKraftAbs2 false false false = false := by decide

/-- § 239: Gesamtbezüge enthalten die umgewandelten, nicht die von verbundenen Unternehmen (diese werden gesondert angegeben); Schätzwert der Optionen nur bei Kapitalmarktgesellschaften; ausgeschiedene Mitglieder, die im Geschäftsjahr tätig waren, stehen in der Angabe, nicht tätige nicht. -/
theorem anhang_organe :
    gesamtbezuege ⟨100, 20, 5⟩ = 120 ∧ gesondertAnzugeben ⟨100, 20, 5⟩ = 5 ∧ gesamtbezuege ⟨0, 0, 9⟩ = 0 ∧
    optionsSchaetzwert true = .besteht ∧ optionsSchaetzwert false = .nichtGeregelt ∧
    anzugebendeMitglieder [(1, true, false), (2, true, true), (3, false, true)] = [1, 2] ∧ anzugebendeMitglieder [] = [] := by decide

/-- § 240: Aufgliederung nur bei großen Gesellschaften, bei erheblichem Unterschied und ohne erheblichen Nachteil; Erwähnung der Ausnahme. -/
theorem anhang_umsatz :
    umsatzAufgliederungErforderlich .gross .ja .nein = .besteht ∧ umsatzAufgliederungErforderlich .gross .ja .ja = .ausgeschlossen ∧
    umsatzAufgliederungErforderlich .gross .nein .ja = .ausgeschlossen ∧ umsatzAufgliederungErforderlich .gross .offen .ja = .ausgeschlossen ∧
    umsatzAufgliederungErforderlich .mittel .ja .ja = .nichtGeregelt ∧
    umsatzAufgliederungErforderlich .gross .nein .nein = .nichtGeregelt ∧ umsatzAufgliederungErforderlich .mittel .ja .nein = .nichtGeregelt ∧
    umsatzAufgliederungErforderlich .gross .offen .nein = .offen ∧ umsatzAufgliederungErforderlich .gross .ja .offen = .offen ∧
    ausnahmeErwaehnen true = .besteht ∧ ausnahmeErwaehnen false = .nichtGeregelt := by decide

/-- § 242: Entlastungen beidseitig. Kleinst: Anhang entbehrlich bei Angaben unter der Bilanz; keine Anwendung von § 222 Abs 2 Satz 2 und Abs 3 (`ausgeschlossen`). Abs 2 und 3 und 4 nach Voraussetzung. -/
theorem anhang_unterlassen :
    anhangEntbehrlich .kleinst true = .besteht ∧ anhangEntbehrlich .kleinst false = .nichtGeregelt ∧ anhangEntbehrlich .klein true = .nichtGeregelt ∧
    zusatzangabenNachParagraph222 .kleinst = .ausgeschlossen ∧ zusatzangabenNachParagraph222 .klein = .nichtGeregelt ∧
    beteiligungsangabenUnterbleiben .klein .nein .nein = .besteht ∧ beteiligungsangabenUnterbleiben .gross .ja .ja = .besteht ∧ beteiligungsangabenUnterbleiben .gross .ja .nein = .nichtGeregelt ∧
    beteiligungsangabenUnterbleiben .kleinst .nein .ja = .nichtGeregelt ∧ beteiligungsangabenUnterbleiben .gross .offen .nein = .offen ∧
    eigenkapitalErgebnisUnterbleiben false .nein = .besteht ∧ eigenkapitalErgebnisUnterbleiben false .ja = .nichtGeregelt ∧ eigenkapitalErgebnisUnterbleiben true .nein = .nichtGeregelt ∧
    eigenkapitalErgebnisUnterbleiben false .offen = .offen ∧
    beziehungenEinzelheitenUnterbleiben .ja = .besteht ∧ beziehungenEinzelheitenUnterbleiben .nein = .nichtGeregelt ∧ beziehungenEinzelheitenUnterbleiben .offen = .offen ∧
    aufschluesselungUnterbleibt 2 false = .besteht ∧ aufschluesselungUnterbleibt 3 false = .nichtGeregelt ∧ aufschluesselungUnterbleibt 2 true = .nichtGeregelt ∧ aufschluesselungUnterbleibt 0 false = .besteht := by decide

/-- Die Ergebnisse, die von einer Wertung abhängen, sind monoton: Ein bereits feststehendes Ergebnis bleibt bei der Verfeinerung stehen. -/
theorem anhang_monoton :
    Monoton (zusatzangabenEntfallen .klein) ∧ Monoton beziehungenEinzelheitenUnterbleiben ∧ Monoton (eigenkapitalErgebnisUnterbleiben false) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro a a' h <;> rcases (h : Wertung.Verfeinert a a') with h | h <;> subst h <;> first | exact Or.inl rfl | exact Or.inr rfl

/-- § 236 Satz 1 und § 239 Abs 1 Z 4 lit a Satz 3: Das getreue Bild bleibt eine Wertung des Aufrufers (unverändert durchgereicht); Bezüge von verbundenen Unternehmen stehen nur in der gesonderten Angabe; Beziehungen zu verbundenen Unternehmen: Einzelheiten nur bei erheblichem Nachteil weglassbar. -/
theorem anhang_durchreichen :
    erlaeuterungGenuegt .ja = .ja ∧ erlaeuterungGenuegt .nein = .nein ∧ erlaeuterungGenuegt .offen = .offen ∧
    gesondertAnzugeben ⟨100, 20, 5⟩ = 5 ∧ gesondertAnzugeben ⟨100, 0, 0⟩ = 0 ∧ gesondertAnzugeben ⟨0, 0, 7⟩ = 7 := by decide

end AustrianLawLean.UGB.AnhangAngaben
