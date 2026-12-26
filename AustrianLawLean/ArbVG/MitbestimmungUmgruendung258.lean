import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244
import AustrianLawLean.ArbVG.SeSitze215

/-!
# Mitbestimmung bei grenzüberschreitender Verschmelzung, Umwandlung und Spaltung (§§ 258 bis 271 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 258 (`NOR40253115`), § 259 (`NOR40253116`), § 260 (`NOR40091861`), § 261 (`NOR40253117`), § 262 (`NOR40253118`), § 263 (`NOR40253121`), § 264 (`NOR40253122`), § 265 (`NOR40253123`), § 266 (`NOR40253124`), § 267 (`NOR40253125`), § 268 (`NOR40253126`), § 269 (`NOR40253127`), § 270 (`NOR40253128`), § 271 (`NOR40253119`).
Ein Schema für die drei Hauptstücke; die Unterschiede sind Eingaben (`Vorhaben`) und als Sätze festgehalten.
Unionsrecht: Art. 133, 86l und 160l der Richtlinie (EU) 2017/1132 in der Fassung der Richtlinie (EU) 2019/2121 (Art. 133 Abs. 2: Arbeitnehmerzahl, die
vier Fünfteln des Schwellenwerts „entspricht“).

Zitate:
* **§ 258 ArbVG:**
  * § 258 Abs 1 Satz 1: „Die Bestimmungen dieses Hauptstückes gelten für Unternehmen, die unter den II.“
  * § 258 Abs 1 Satz 2: „Teil fallen, aus einer grenzüberschreitenden Verschmelzung von Kapitalgesellschaften im Sinne des EU-Umgründungsgesetzes (EU-UmgrG) hervorgehen oder hervorgehen sollen und ihren Sitz im Inland haben oder haben werden, wenn“
  * § 258 Abs 1 Z 1: „in den sechs Monaten vor Veröffentlichung des Verschmelzungsplanes mindestens eine der an der Verschmelzung beteiligten Gesellschaften eine durchschnittliche Zahl von Arbeitnehmern beschäftigt, die 80% des Schwellenwerts entspricht, der nach dem Recht des Mitgliedstaates, dem diese Gesellschaft unterliegt, die Mitbestimmung der Arbeitnehmer im Sinne des § 212 Abs. 4 auslöst, oder“
  * § 258 Abs 1 Z 2: „das österreichische Recht für die aus der grenzüberschreitenden Verschmelzung hervorgehende Gesellschaft nicht mindestens den gleichen Umfang an Mitbestimmungsrechten der Arbeitnehmer vorsieht, wie er in den jeweiligen an der Verschmelzung beteiligten Gesellschaften bestanden hat, oder“
  * § 258 Abs 1 Z 3: „das österreichische Recht für die aus der grenzüberschreitenden Verschmelzung hervorgehende Gesellschaft für Arbeitnehmer in Betrieben dieser Gesellschaft, die sich in anderen Mitgliedstaaten befinden, nicht den gleichen Anspruch auf Mitbestimmung der Arbeitnehmer vorsieht, wie er den Arbeitnehmern in Österreich gewährt wird.“
  * § 258 Abs 2: „Der Umfang der Mitbestimmungsrechte der Arbeitnehmer im Sinne des Abs. 1 Z 2 bemisst sich nach dem Anteil der Arbeitnehmervertreter im Verwaltungs- oder Aufsichtsorgan oder in dessen Ausschüssen oder im Leitungsgremium, das für die Ergebniseinheiten einer Gesellschaft zuständig ist.“
  * § 258 Abs 3 Satz 1: „Im Fall einer grenzüberschreitenden Verschmelzung durch Aufnahme gelten die Bestimmungen des VI.“
  * § 258 Abs 3 Satz 2: „Teiles, sofern an der Verschmelzung eine Europäische Gesellschaft als aufnehmende Gesellschaft beteiligt ist.“
  * § 258 Abs 3 Satz 3: „In allen übrigen von Abs. 1 Z 1 bis 3 nicht erfassten Fällen einer grenzüberschreitenden Verschmelzung bleibt § 110 von den Bestimmungen dieses Hauptstückes unberührt.“
* **§ 259 ArbVG:**
  * § 259 Abs 1: „Unter beteiligten Gesellschaften im Sinne dieses Hauptstückes sind die an einer grenzüberschreitenden Verschmelzung beteiligten Kapitalgesellschaften zu verstehen.“
  * § 259 Abs 2: „Unter Tochtergesellschaft einer beteiligten Gesellschaft im Sinne dieses Hauptstückes ist ein Unternehmen zu verstehen, auf das die betreffende Gesellschaft einen beherrschenden Einfluss im Sinne des § 176 ausübt.“
  * § 259 Abs 3: „Unter betroffener Tochtergesellschaft ist eine Tochtergesellschaft einer beteiligten Gesellschaft zu verstehen, die zur Tochtergesellschaft der aus der grenzüberschreitenden Verschmelzung hervorgehenden Gesellschaft werden soll.“
  * § 259 Abs 4: „Unter betroffenem Betrieb ist ein Betrieb einer beteiligten Gesellschaft zu verstehen, der zum Betrieb der aus der grenzüberschreitenden Verschmelzung hervorgehenden Gesellschaft werden soll.“
* **§ 260 ArbVG:**
  * § 260 Abs 1 Satz 1: „Im Übrigen gelten für Unternehmen im Sinne des § 258 die Bestimmungen des VI.“
  * § 260 Abs 1 Satz 2: „Teiles über die Beteiligung der Arbeitnehmer in der Europäischen Gesellschaft, soweit sich diese auf das Recht auf Mitbestimmung beziehen, mit der Maßgabe, dass in jenen Fällen, in denen in diesen Bestimmungen nach der Art der Gründung der Europäischen Gesellschaft unterschieden wird, die für den Fall der Gründung durch Verschmelzung geltende Rechtsvorschrift anzuwenden ist.“
  * § 260 Abs 2: „Wenn innerhalb des gemäß § 226 für die Verhandlungen bestimmten Zeitraumes keine Vereinbarung über die Mitbestimmung der Arbeitnehmer zustande gekommen ist, sind die §§ 246 und 247 mit der Maßgabe anzuwenden, dass das besondere Verhandlungsgremium an die Stelle des SE-Betriebsrates tritt.“
  * § 260 Abs 3 Satz 1: „Wenn das besondere Verhandlungsgremium einen Beschluss gemäß § 227 Abs. 1 fasst, so sind auf die aus der grenzüberschreitenden Verschmelzung hervorgehende Gesellschaft die Bestimmungen des VI.“
  * § 260 Abs 3 Satz 2: „Teiles anzuwenden, sofern es sich um eine Verschmelzung durch Aufnahme handelt und an der Verschmelzung eine Europäische Gesellschaft als aufnehmende Gesellschaft beteiligt ist.“
  * § 260 Abs 3 Satz 3: „In allen übrigen Fällen ist auf die aus der grenzüberschreitenden Verschmelzung hervorgehende Gesellschaft § 110 anzuwenden.“
  * § 260 Abs 3 Satz 4: „§ 227 Abs. 3 und 4 ist nicht anzuwenden.“
  * § 260 Abs 4: „§ 244 Abs. 2 Z 2 gilt mit der Maßgabe, dass an die Stelle des in dieser Bestimmung festgelegten Anteiles von mindestens 25% der Gesamtzahl der Arbeitnehmer aller beteiligten Gesellschaften der Anteil von mindestens einem Drittel der Gesamtzahl der Arbeitnehmer aller beteiligten Gesellschaften tritt.“
  * § 260 Abs 5: „§ 251 Abs. 2 kommt für österreichische Arbeitnehmervertreter im Aufsichts- oder Verwaltungsrat der aus der grenzüberschreitenden Verschmelzung hervorgehenden Gesellschaft zur Anwendung, sofern diese Gesellschaft Betriebe in mindestens zwei Mitgliedstaaten hat und soweit die österreichischen Arbeitnehmervertreter keinen Anspruch gemäß dieser Bestimmung als Mitglieder des SE-Betriebsrates haben.“
* **§ 261 ArbVG:**
  * § 261 Abs 1 Satz 1: „Sofern in mindestens einer der an der Verschmelzung beteiligten Gesellschaften ein System der Mitbestimmung der Arbeitnehmer im Sinne des § 212 Abs. 4 besteht, können die zuständigen Leitungs- und Verwaltungsorgane der beteiligten Gesellschaften beschließen, keine Verhandlungen gemäß § 261 in Verbindung mit den Bestimmungen des 2. Hauptstückes des VI.“
  * § 261 Abs 1 Satz 2: „Teiles zu führen.“
  * § 261 Abs 1 Satz 3: „Wird ein solcher Beschluss gefasst, so gelten in der aus der grenzüberschreitenden Verschmelzung hervorgehenden Gesellschaft die Bestimmungen über die Mitbestimmung kraft Gesetzes gemäß dem 3. Abschnitt des 3. Hauptstückes des VI.“
  * § 261 Abs 1 Satz 4: „Teiles mit Ausnahme des § 244.“
  * § 261 Abs 2 Satz 1: „Die zuständigen Leitungs- und Verwaltungsorgane haben die Arbeitnehmervertreter oder die Arbeitnehmer – nach Maßgabe des anzuwendenden Rechtes – der beteiligten Gesellschaften von einem Beschluss nach Abs. 1 erster Satz unverzüglich zu informieren und auf das Erfordernis der Errichtung eines besonderen Entsendungsgremiums hinzuweisen.“
  * § 261 Abs 2 Satz 2: „Im Übrigen gilt § 215 Abs. 3 Z 2 bis 5 sowie Abs. 4 und 5 sinngemäß mit der Maßgabe, dass an die Stelle des besonderen Verhandlungsgremiums das besondere Entsendungsgremium tritt.“
  * § 261 Abs 3 Satz 1: „Das besondere Entsendungsgremium ist unter sinngemäßer Anwendung der Bestimmungen über das besondere Verhandlungsgremium (§ 216) zu errichten.“
  * § 261 Abs 3 Satz 2: „Die Entsendung der österreichischen Mitglieder in das besondere Entsendungsgremium erfolgt gemäß § 217.“
  * § 261 Abs 4 Satz 1: „Die Einladung zur konstituierenden Sitzung des besonderen Entsendungsgremiums kann durch jedes seiner Mitglieder erfolgen.“
  * § 261 Abs 4 Satz 2: „Im Fall mehrerer Einberufungen ist die Einberufung jenes Mitgliedes maßgeblich, das die größere Zahl an Arbeitnehmern vertritt.“
  * § 261 Abs 5 Satz 1: „Das besondere Entsendungsgremium hat die Aufgabe, über die Verteilung der Sitze im Aufsichts- oder Verwaltungsrat der aus der grenzüberschreitenden Verschmelzung hervorgehenden Gesellschaft auf die Arbeitnehmervertreter aus verschiedenen Mitgliedstaaten der in den einzelnen Mitgliedstaaten beschäftigten Arbeitnehmer dieser Gesellschaft, ihrer Tochtergesellschaften und Betriebe gemäß § 246 zu entscheiden.“
  * § 261 Abs 5 Satz 2: „Die Entsendung der österreichischen Arbeitnehmervertreter erfolgt gemäß § 247.“
  * § 261 Abs 5 Satz 3: „Soweit über die Besetzung der anderen Mitgliedstaaten gemäß dem ersten Satz zugewiesenen Sitze in diesen Mitgliedstaaten keine Regelung getroffen ist, bestimmt das besondere Entsendungsgremium die Entsendung der Arbeitnehmervertreter.“
  * § 261 Abs 6: „Tritt in der Struktur oder der Arbeitnehmerzahl der aus der grenzüberschreitenden Verschmelzung hervorgehenden Gesellschaft eine solche Änderung ein, dass diese gegenüber der ersten Beschlussfassung gemäß Abs. 4 eine andere Verteilung der Sitze im Aufsichts- oder Verwaltungsrat oder gegebenenfalls eine andere Entsendung der österreichischen Arbeitnehmervertreter bedingt hätte, so hat das besondere Entsendungsgremium über die Verteilung der Sitze im Aufsichts- oder Verwaltungsrat gemäß § 246 und gegebenenfalls über die Entsendung der österreichischen Arbeitnehmervertreter gemäß § 247 unter Berücksichtigung der eingetretenen Änderung neu zu entscheiden.“
  * § 261 Abs 7: „Für das besondere Entsendungsgremium gelten im Übrigen die Bestimmungen der §§ 219 Abs. 2, 220 Abs. 2, 221 Abs. 1, 224, 250 und 251 Abs. 1.“
* **§ 262 ArbVG:**
  * § 262 Abs 1 Satz 1: „Sofern es sich nicht um einen Fall des § 258 Abs. 3 erster Satz handelt, gilt beziehungsweise gelten“
  * § 262 Abs 1 Z 1: „im Fall einer nachfolgenden innerstaatlichen Verschmelzung, Umwandlung oder Spaltung einer aus einer grenzüberschreitenden Verschmelzung hervorgegangenen Gesellschaft für die daraus hervorgehende Gesellschaft § 110,“
  * § 262 Abs 1 Z 2: „im Fall einer nachfolgenden grenzüberschreitenden Verschmelzung, Umwandlung oder Spaltung einer aus einer grenzüberschreitenden Verschmelzung hervorgegangenen Gesellschaft für die daraus hervorgehende Gesellschaft die Bestimmungen dieses Teiles.“
  * § 262 Abs 2: „Wenn die Anwendung der Bestimmungen gemäß Abs. 1 Z 1 oder 2 zu einer Minderung der Mitbestimmungsrechte gemäß § 221 Abs. 4 führen würde, gelten für die Dauer von vier Jahren nach Wirksamwerden der grenzüberschreitenden Verschmelzung die für die verschmolzene Gesellschaft maßgeblichen Mitbestimmungsregelungen für die aus der nachfolgenden Verschmelzung, Umwandlung oder Spaltung hervorgehende Gesellschaft weiter.“
* **§ 263 ArbVG:**
  * § 263 Abs 1 Satz 1: „Die Bestimmungen dieses Hauptstückes gelten für Unternehmen, die unter den II.“
  * § 263 Abs 1 Satz 2: „Teil fallen, aus einer grenzüberschreitenden Umwandlung von Kapitalgesellschaften im Sinne des EU-Umgründungsgesetzes hervorgehen oder hervorgehen sollen und ihren Sitz im Inland haben oder haben werden, wenn“
  * § 263 Abs 1 Z 1: „die umzuwandelnde Gesellschaft in den sechs Monaten vor Veröffentlichung des Umwandlungsplanes eine durchschnittliche Zahl von Arbeitnehmern beschäftigt, die 80% des Schwellenwerts entspricht, der nach dem Recht des Mitgliedstaates, dem diese Gesellschaft unterliegt, die Mitbestimmung der Arbeitnehmer im Sinne des § 212 Abs. 4 auslöst, oder“
  * § 263 Abs 1 Z 2: „das österreichische Recht für die Arbeitnehmer der umgewandelten Gesellschaft nicht mindestens den gleichen Umfang an Mitbestimmungsrechten vorsieht, wie er in der Gesellschaft vor der grenzüberschreitenden Umwandlung bestanden hat, oder“
  * § 263 Abs 1 Z 3: „das österreichische Recht für die Arbeitnehmer in Betrieben der umgewandelten Gesellschaft, die sich in anderen Mitgliedstaaten befinden, nicht den gleichen Anspruch auf Mitbestimmung vorsieht, wie er den Arbeitnehmern in Österreich gewährt wird.“
  * § 263 Abs 2: „Der Umfang der Mitbestimmungsrechte der Arbeitnehmer im Sinne des Abs. 1 Z 2 bemisst sich nach dem Anteil der Arbeitnehmervertreter im Verwaltungs- oder Aufsichtsorgan oder in dessen Ausschüssen oder im Leitungsgremium, das für die Ergebniseinheiten einer Gesellschaft zuständig ist.“
  * § 263 Abs 3 Satz 1: „Im Fall einer grenzüberschreitenden Umwandlung gelten die Bestimmungen des VI.“
  * § 263 Abs 3 Satz 2: „Teiles, sofern es sich bei der umzuwandelnden Gesellschaft um eine Europäische Gesellschaft handelt.“
  * § 263 Abs 3 Satz 3: „In allen übrigen von Abs. 1 Z 1 bis 3 nicht erfassten Fällen einer grenzüberschreitenden Umwandlung bleibt § 110 von den Bestimmungen dieses Hauptstückes unberührt.“
* **§ 264 ArbVG:**
  * § 264 Abs 1: „Unter umzuwandelnder Gesellschaft im Sinne dieses Hauptstückes ist die Gesellschaft zu verstehen, die eine grenzüberschreitende Umwandlung einer Kapitalgesellschaft vornimmt.“
  * § 264 Abs 2: „Unter Tochtergesellschaft einer umzuwandelnden Gesellschaft im Sinne dieses Hauptstückes ist ein Unternehmen zu verstehen, auf das die umzuwandelnde Gesellschaft einen beherrschenden Einfluss im Sinne des § 176 ausübt.“
  * § 264 Abs 3: „Unter betroffener Tochtergesellschaft ist eine Tochtergesellschaft einer umzuwandelnden Gesellschaft zu verstehen, die zur Tochtergesellschaft der aus der grenzüberschreitenden Umwandlung hervorgehenden Gesellschaft werden soll.“
  * § 264 Abs 4: „Unter betroffenem Betrieb ist ein Betrieb einer umzuwandelnden Gesellschaft zu verstehen, der zum Betrieb der aus der grenzüberschreitenden Umwandlung hervorgehenden Gesellschaft werden soll.“
* **§ 265 ArbVG:**
  * § 265 Abs 1 Satz 1: „Im Übrigen gelten für Unternehmen im Sinne des § 263 die Bestimmungen des VI.“
  * § 265 Abs 1 Satz 2: „Teiles über die Beteiligung der Arbeitnehmer in der Europäischen Gesellschaft, soweit sie sich auf das Recht auf Mitbestimmung beziehen, mit der Maßgabe, dass in jenen Fällen, in denen in diesen Bestimmungen nach der Art der Gründung der Europäischen Gesellschaft unterschieden wird, die für den Fall der Gründung durch Umwandlung geltende Rechtsvorschrift anzuwenden ist.“
  * § 265 Abs 2: „Wenn innerhalb des gemäß § 226 für die Verhandlungen bestimmten Zeitraumes keine Vereinbarung über die Mitbestimmung der Arbeitnehmer zustande gekommen ist, sind die §§ 246 und 247 mit der Maßgabe anzuwenden, dass das besondere Verhandlungsgremium an die Stelle des SE-Betriebsrates tritt.“
  * § 265 Abs 3 Satz 1: „Wenn das besondere Verhandlungsgremium einen Beschluss gemäß § 227 Abs. 1 fasst, so sind auf die umgewandelte Gesellschaft die Bestimmungen des VI.“
  * § 265 Abs 3 Satz 2: „Teiles anzuwenden, sofern es sich bei der umzuwandelnden Gesellschaft um eine Europäische Gesellschaft gehandelt hat.“
  * § 265 Abs 3 Satz 3: „In allen übrigen Fällen ist auf die umgewandelte Gesellschaft § 110 anzuwenden.“
  * § 265 Abs 3 Satz 4: „§ 227 Abs. 3 und 4 ist nicht anzuwenden.“
  * § 265 Abs 4: „§ 251 Abs. 2 kommt für österreichische Arbeitnehmervertreter im Aufsichts- oder Verwaltungsrat der umgewandelten Gesellschaft zur Anwendung, sofern diese Gesellschaft Betriebe in mindestens zwei Mitgliedstaaten hat und soweit die österreichischen Arbeitnehmervertreter keinen Anspruch gemäß dieser Bestimmung als Mitglieder des SE-Betriebsrates haben.“
* **§ 266 ArbVG:**
  * § 266 Abs 1 Satz 1: „Sofern es sich nicht um einen Fall des § 263 Abs. 3 erster Satz handelt, gilt beziehungsweise gelten“
  * § 266 Abs 1 Z 1: „im Fall einer nachfolgenden innerstaatlichen Verschmelzung, Umwandlung oder Spaltung einer umgewandelten Gesellschaft für die daraus hervorgehende Gesellschaft § 110,“
  * § 266 Abs 1 Z 2: „im Fall einer nachfolgenden grenzüberschreitenden Verschmelzung, Umwandlung oder Spaltung einer umgewandelten Gesellschaft für die daraus hervorgehende Gesellschaft die Bestimmungen dieses Teiles.“
  * § 266 Abs 2: „Wenn die Anwendung der Bestimmungen gemäß Abs. 1 Z 1 oder 2 zu einer Minderung der Mitbestimmungsrechte gemäß § 221 Abs. 4 führen würde, gelten für die Dauer von vier Jahren nach Wirksamwerden der grenzüberschreitenden Umwandlung die für die umgewandelte Gesellschaft maßgeblichen Mitbestimmungsregelungen für die aus der nachfolgenden Verschmelzung, Umwandlung oder Spaltung hervorgehende Gesellschaft weiter.“
* **§ 267 ArbVG:**
  * § 267 Abs 1 Satz 1: „Die Bestimmungen dieses Hauptstückes gelten für Unternehmen, die unter den II.“
  * § 267 Abs 1 Satz 2: „Teil fallen, denen im Zuge der grenzüberschreitenden Spaltung einer Kapitalgesellschaft im Sinne des EU-Umgründungsgesetzes das gesamte oder ein Teil des Vermögens dieser Gesellschaft übertragen wird (begünstigte Gesellschaft) und die ihren Sitz im Inland haben, wenn“
  * § 267 Abs 1 Z 1: „die Gesellschaft, die die Spaltung vornimmt in den sechs Monaten vor Veröffentlichung des Spaltungsplanes eine durchschnittliche Zahl von Arbeitnehmern beschäftigt, die 80% des Schwellenwerts entspricht, der nach dem Recht des Mitgliedstaates, dem diese Gesellschaft unterliegt, die Mitbestimmung der Arbeitnehmer im Sinne des § 212 Abs. 4 auslöst, oder“
  * § 267 Abs 1 Z 2: „das österreichische Recht für die begünstigte Gesellschaft nicht mindestens den gleichen Umfang an Mitbestimmungsrechten der Arbeitnehmer vorsieht, wie er in der Gesellschaft, die die Spaltung vornimmt, vor der grenzüberschreitenden Spaltung bestanden hat, oder“
  * § 267 Abs 1 Z 3: „das österreichische Recht für die Arbeitnehmer in Betrieben der begünstigten Gesellschaft, die sich in anderen Mitgliedstaaten befinden, nicht den gleichen Anspruch auf Mitbestimmung der Arbeitnehmer vorsieht, wie er den Arbeitnehmern in Österreich gewährt wird.“
  * § 267 Abs 2: „Der Umfang der Mitbestimmungsrechte der Arbeitnehmer im Sinne des Abs. 1 Z 2 bemisst sich nach dem Anteil der Arbeitnehmervertreter im Verwaltungs- oder Aufsichtsorgan oder in dessen Ausschüssen oder im Leitungsgremium, das für die Ergebniseinheiten einer Gesellschaft zuständig ist.“
  * § 267 Abs 3 Satz 1: „Im Fall einer grenzüberschreitenden Spaltung gelten die Bestimmungen des VI.“
  * § 267 Abs 3 Satz 2: „Teiles, sofern es sich bei der begünstigten Gesellschaft um eine Europäische Gesellschaft handelt.“
  * § 267 Abs 3 Satz 3: „In allen übrigen von Abs. 1 Z 1 bis 3 nicht erfassten Fällen einer grenzüberschreitenden Spaltung bleibt § 110 von den Bestimmungen dieses Hauptstückes unberührt.“
* **§ 268 ArbVG:**
  * § 268 Abs 1: „Unter begünstigter Gesellschaft im Sinne dieses Hauptstückes ist eine Gesellschaft zu verstehen, der im Zuge der grenzüberschreitenden Spaltung von Kapitalgesellschaften das gesamte oder ein Teil des Aktiv- und Passivermögens dieser Gesellschaften übertragen wird.“
  * § 268 Abs 2: „Unter Tochtergesellschaft einer begünstigten Gesellschaft im Sinne dieses Hauptstückes ist ein Unternehmen zu verstehen, auf das die begünstigte Gesellschaft einen beherrschenden Einfluss im Sinne des § 176 ausübt.“
  * § 268 Abs 3: „Unter betroffener Tochtergesellschaft ist die Tochtergesellschaft einer begünstigten Gesellschaft sowie die Tochtergesellschaft einer eine grenzüberschreitende Spaltung vornehmenden Gesellschaft zu verstehen, die zur Tochtergesellschaft der begünstigten Gesellschaft werden soll.“
  * § 268 Abs 4: „Unter betroffenem Betrieb ist der Betrieb einer begünstigten Gesellschaft sowie der Betrieb einer eine grenzüberschreitende Spaltung vornehmenden Gesellschaft zu verstehen, der zum Betrieb der begünstigten Gesellschaft werden soll.“
* **§ 269 ArbVG:**
  * § 269 Abs 1 Satz 1: „Im Übrigen gelten für Unternehmen im Sinne des § 267 die Bestimmungen des VI.“
  * § 269 Abs 1 Satz 2: „Teiles über die Beteiligung der Arbeitnehmer in der Europäischen Gesellschaft, soweit sich diese auf das Recht auf Mitbestimmung beziehen, mit der Maßgabe, dass in jenen Fällen, in denen in diesen Bestimmungen nach der Art der Gründung der Europäischen Gesellschaft unterschieden wird, die für den Fall der Gründung durch Umwandlung geltende Rechtsvorschrift anzuwenden ist.“
  * § 269 Abs 2: „Wenn innerhalb des gemäß § 226 für die Verhandlungen bestimmten Zeitraumes keine Vereinbarung über die Mitbestimmung der Arbeitnehmer zustande gekommen ist, sind die §§ 246 und 247 mit der Maßgabe anzuwenden, dass das besondere Verhandlungsgremium an die Stelle des SE-Betriebsrates tritt.“
  * § 269 Abs 3 Satz 1: „Wenn das besondere Verhandlungsgremium einen Beschluss gemäß § 227 Abs. 1 fasst, so sind auf die begünstigte Gesellschaft die Bestimmungen des VI.“
  * § 269 Abs 3 Satz 2: „Teiles anzuwenden, sofern es sich bei dieser um eine Europäische Gesellschaft handelt.“
  * § 269 Abs 3 Satz 3: „In allen übrigen Fällen ist auf die begünstigte Gesellschaft § 110 anzuwenden.“
  * § 269 Abs 3 Satz 4: „§ 227 Abs. 3 und 4 ist nicht anzuwenden.“
  * § 269 Abs 4: „§ 251 Abs. 2 kommt für österreichische Arbeitnehmervertreter im Aufsichts- oder Verwaltungsrat der begünstigten Gesellschaft zur Anwendung, sofern diese Gesellschaft Betriebe in mindestens zwei Mitgliedstaaten hat und soweit die österreichischen Arbeitnehmervertreter keinen Anspruch gemäß dieser Bestimmung als Mitglieder des SE-Betriebsrates haben.“
* **§ 270 ArbVG:**
  * § 270 Abs 1 Satz 1: „Sofern es sich nicht um einen Fall des § 267 Abs. 3 erster Satz handelt, gilt beziehungsweise gelten“
  * § 270 Abs 1 Z 1: „im Fall einer nachfolgenden innerstaatlichen Verschmelzung, Umwandlung oder Spaltung einer begünstigten Gesellschaft für die daraus hervorgehende Gesellschaft § 110,“
  * § 270 Abs 1 Z 2: „im Fall einer nachfolgenden grenzüberschreitenden Verschmelzung, Umwandlung oder Spaltung einer begünstigten Gesellschaft für die daraus hervorgehende Gesellschaft die Bestimmungen dieses Teiles.“
  * § 270 Abs 2: „Wenn die Anwendung der Bestimmungen gemäß Abs. 1 Z 1 oder 2 zu einer Minderung der Mitbestimmungsrechte gemäß § 221 Abs. 4 führen würde, gelten für die Dauer von vier Jahren nach Wirksamwerden der grenzüberschreitenden Spaltung die für die begünstigte Gesellschaft maßgeblichen Mitbestimmungsregelungen für die aus der nachfolgenden Verschmelzung, Umwandlung oder Spaltung hervorgehende Gesellschaft weiter.“
* **§ 271 ArbVG:**
  * § 271: „Soweit in diesem Bundesgesetz auf andere Bundesgesetze verwiesen wird, sind diese in der jeweils geltenden Fassung anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz, Rechtssätze mit der Suche ‚ArbVG §…‘: § 258, § 259, § 260, § 261, § 262, § 263, § 264, § 265, § 266, § 267, § 268, § 269, § 270, § 271 (je 0 Treffer; das Suchformat findet nicht jede Entscheidung). Zusätzlich ‚grenzüberschreitende Verschmelzung Mitbestimmung‘ und ‚EU-Verschmelzungsgesetz Mitbestimmung Arbeitnehmer‘ (Justiz, Entscheidungstexte, je 0 Treffer), ‚Mitbestimmung Aufsichtsrat Verschmelzung‘ (VwGH, Entscheidungstexte 0 Treffer). VfGH nicht abgefragt.

## Spannungen

### Mehr als vier Fünftel des Schwellenwerts
**Art:** Unionsrecht

**Wortlaut:** § 258 Abs 1 Z 1: „die 80% des Schwellenwerts entspricht“ (§ 263 Abs 1 Z 1 und § 267 Abs 1 Z 1 ebenso).

**Richtlinie:** Die Richtlinie (EU) 2019/2121 verwendet in ihren Vorschriften (Art. 86l, 133 und 160l der Richtlinie (EU) 2017/1132) ebenfalls
‚entspricht‘; Erwägungsgrund 36 spricht dagegen davon, dass ‚diese Verhandlungen durch das Erreichen von vier Fünfteln des anwendbaren
nationalen Schwellenwerts ausgelöst wurden‘.

**Modell:** ab 80 % `ja` (gekennzeichnete Lesart ‚mindestens‘, sonst stünde eine Firma mit 401 Beschäftigten schlechter als eine mit
400); die wörtliche Gegenlesart ist `ArbVG.MitbestimmungUmgruendung258.arbvgMbSchwelleGenau`.

### Ein Drittel nach § 260 Abs 4, Beschluss nach § 244 Abs 2 Z 2 lit b
**Art:** Unionsrecht

**Wortlaut:** § 260 Abs 4: „an die Stelle des in dieser Bestimmung festgelegten Anteiles von mindestens 25% der Gesamtzahl der Arbeitnehmer
aller beteiligten Gesellschaften der Anteil von mindestens einem Drittel“. § 244 Abs 2 Z 2 lit b verlangt für den Beschluss des
Verhandlungsgremiums weiter einen Anteil von „weniger als 25%“; wörtlich wäre bei 30 % auch ein Beschluss wirkungslos.

**Richtlinie:** Art. 133 Abs. 3 Buchstabe e der Richtlinie (EU) 2017/1132: ‚Für die Zwecke dieses Kapitels wird jedoch der prozentuale Anteil,
der nach Artikel 7 Absatz 2 Unterabsatz 1 Buchstabe b der Richtlinie 2001/86/EG für die Anwendung der Auffangregelung des Anhangs Teil 3
jener Richtlinie erforderlich ist, von 25 % auf 33 1/3 % angehoben‘. Art. 7 Abs. 2 Buchstabe b nennt 25 % in beiden Unterfällen.

**Modell:** der Beschluss greift auch bei einem Anteil zwischen 25 % und einem Drittel (`ArbVG.MitbestimmungUmgruendung258.arbvgMbKraftGesetzes`).

### Abbruchbeschluss trotz Mitbestimmung bei Umwandlung und Spaltung
**Art:** Unionsrecht

**Wortlaut:** § 265 Abs 1: „dass in jenen Fällen, in denen in diesen Bestimmungen nach der Art der Gründung der Europäischen Gesellschaft
unterschieden wird, die für den Fall der Gründung durch Umwandlung geltende Rechtsvorschrift anzuwenden ist“ (§ 269 Abs 1 ebenso). Danach
wäre § 227 Abs 2 anzuwenden, der bei der Umwandlung mit Mitbestimmung den Beschluss verbietet; ausgeschlossen sind im VIII. Teil
ausdrücklich nur § 227 Abs 3 und 4.

**Richtlinie:** Art. 86l Abs. 4 Buchstabe a der Richtlinie (EU) 2017/1132 in der Fassung der Richtlinie (EU) 2019/2121 lässt das besondere
Verhandlungsgremium mit zwei Dritteln beschließen, ‚dass keine Verhandlungen eröffnet oder bereits eröffnete Verhandlungen beendet werden
und die Mitbestimmungsregelung angewendet wird, die im Zuzugsmitgliedstaat gilt‘ (Art. 160l Abs. 4 Buchstabe a entsprechend).

**Modell:** ein Beschluss zählt auch bei bestehender Mitbestimmung und führt zu § 110 (`ArbVG.MitbestimmungUmgruendung258.arbvgMbKraftGesetzes`);
in der Europäischen Gesellschaft gilt dagegen § 227 Abs 2 (`ArbVG.MitbestimmungKraftGesetzes244.arbvgMbAnwendung244`).

### Nachlauf bei Verschmelzungen vor dem 1. August 2023
**Art:** Novelle

**Wortlaut:** § 262 Abs 2: „gelten für die Dauer von vier Jahren nach Wirksamwerden der grenzüberschreitenden Verschmelzung“. Die Fassung bis
zum 31. Juli 2023 (`NOR40091863`) gab nur für die nachfolgende innerstaatliche Verschmelzung einen Schutz und nannte „eine Dauer von fünf
Jahren nach Wirksamwerden der grenzüberschreitenden Verschmelzung“. § 272 Abs 38 setzt die neue Fassung mit 1. August 2023 in Kraft, ohne
eine Übergangsregel für Verschmelzungen, die vorher wirksam wurden.

**Modell:** bis zum 31. Juli 2023 die alte Fassung; danach gilt die neue, nur im fünften Jahr nach einer alten Verschmelzung bei nachfolgender
innerstaatlicher Verschmelzung ist es `offen`, weil fünf und vier Jahre dort verschieden ausgehen
(`ArbVG.MitbestimmungUmgruendung258.arbvgMbNachfolge`).

## Befunde

* **§ 261 Abs 1 verweist auf sich selbst.** Nach dem Verzicht gelten die Bestimmungen „gemäß § 261 in Verbindung mit“; bis zur Novelle
  BGBl. I Nr. 60/2023 stand an dieser Stelle ‚gemäß § 260 in Verbindung mit‘ (BGBl. I Nr. 77/2007; beide Kundmachungen geprüft am
  26. Dezember 2026). Das Modell liest wie vorher § 260.
* **§ 261 Abs 6: falscher Absatz.** Die Änderung wird an der „ersten Beschlussfassung gemäß Abs. 4“ gemessen; Abs 4 regelt die Einberufung zur
  konstituierenden Sitzung, die Verteilung beschließt das Entsendungsgremium nach Abs 5 (so schon BGBl. I Nr. 77/2007). Das Modell vergleicht mit
  der Verteilung nach Abs 5.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Die Spaltung nennt nur Gesellschaften, die ihren Sitz im Inland „haben“; bei Verschmelzung und Umwandlung genügt „haben werden“.

**Annahmen:**

* Arbeitnehmerzahlen als Summe über die Messpunkte der letzten sechs Monate vor Offenlegung des Plans, geteilt durch die Zahl der Messpunkte.
* Ob das österreichische Recht geringere Mitbestimmung vorsieht und ob Arbeitnehmer anderer Staaten denselben Anspruch haben, sind Eingaben.
* `arbvgMbRegime` und `arbvgMbNachfolge` nehmen einen Tag entgegen. Die übrigen Funktionen ohne Datum gelten für Vorhaben unter dem
  VIII. Teil in der Fassung seit 1. August 2023; für frühere Vorhaben geben sie keine Aussage (so hatte § 261 Abs 1 alt keine Bedingung
  der bestehenden Mitbestimmung für den Verzicht).

## Nicht modelliert

* @nicht-modelliert p271/t1: Verweisungsregel („in der jeweils geltenden Fassung“), ohne eigene Rechtsfolge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 258 bis 271 ArbVG; RL (EU) 2017/1132 | `arbvg_mb_schwelle_80`, `arbvg_mb_umgruendung_geltung`, `arbvg_mb_eine_gesellschaft_genuegt`, `arbvg_mb_umgruendung_sitz_und_zeit`, `arbvg_mb_umgruendung_drittel`, `arbvg_mb_umgruendung_beschluss227`, `arbvg_mb_umgruendung_verzicht`, `arbvg_mb_umgruendung_umfang`, `arbvg_mb_261_entsendungsgremium`, `arbvg_mb_vier_jahre`, `arbvg_mb_nachlauf_alt`, `arbvg_mb_umgruendung_raender`

namespace AustrianLawLean.ArbVG.MitbestimmungUmgruendung258

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244
  (Gruendungsform Weg Anwendung Wahl arbvgMbHoechste arbvgMbAnwendungMit)

/-! ## Ein Schema für Verschmelzung, Umwandlung und Spaltung -/

/-- Die drei Hauptstücke des VIII. Teiles. -/
inductive Vorhaben where
  | verschmelzung
  | umwandlung
  | spaltung
  deriving DecidableEq, Repr

/-- Sitz der hervorgehenden (begünstigten) Gesellschaft. -/
inductive Sitz where
  | inlandHeute
  | inlandKuenftig
  | ausland
  deriving DecidableEq, Repr

/-- Eine beteiligte, umzuwandelnde oder spaltende Gesellschaft: Summe der Arbeitnehmerzahlen über `monate` Messpunkte (Durchschnitt
    = Summe durch Monate) und der Schwellenwert ihres Staates. -/
structure Gesellschaft where
  summe : Nat
  monate : Nat
  schwelle : Nat
  deriving Repr

/-- Merkmale eines Vorhabens. `geringererUmfang`: das österreichische Recht sieht weniger Mitbestimmung vor als bisher (Z 2);
    `keinGleicherAnspruchAusland`: Arbeitnehmer in anderen Staaten erhalten nicht den gleichen Anspruch (Z 3). -/
structure Merkmale where
  zweiterTeil : Bool
  grenzueberschreitend : Bool
  sitz : Sitz
  gesellschaften : List Gesellschaft
  geringererUmfang : Wertung := offen
  keinGleicherAnspruchAusland : Wertung := offen

/-- Lesart ‚entspricht‘: genau 80 %. -/
def arbvgMbSchwelleGenau (g : Gesellschaft) : Bool := decide (g.monate ≠ 0 ∧ 5 * g.summe = 4 * g.schwelle * g.monate)

/-- Lesart ‚mindestens‘: 80 % oder mehr. -/
def arbvgMbSchwelleMindestens (g : Gesellschaft) : Bool := decide (g.monate ≠ 0 ∧ 4 * g.schwelle * g.monate ≤ 5 * g.summe)

/-- **Z 1 der §§ 258, 263 und 267:** Ein Durchschnitt, der 80 % des Schwellenwerts entspricht. Ab 80 % ja (gekennzeichnete Lesart
    ‚mindestens‘, siehe Spannungen: die wörtliche Gegenlesart ist `arbvgMbSchwelleGenau`), darunter nein. Ohne Messpunkte oder
    Schwelle: offen. -/
def arbvgMbSchwelle80 (g : Gesellschaft) : Wertung :=
  if g.monate = 0 ∨ g.schwelle = 0 then offen
  else if arbvgMbSchwelleMindestens g then ja
  else nein

/-- **§§ 258 Abs 2, 263 Abs 2, 267 Abs 2:** Weniger Mitbestimmung, gemessen am Anteil der Arbeitnehmervertreter (Zähler, Nenner)
    im Verwaltungs- oder Aufsichtsorgan, in dessen Ausschüssen oder im Leitungsgremium (je ein Vergleich), ohne Rundung.
    @key 10008329/p258/abs2
    @key 10008329/p263/abs2
    @key 10008329/p267/abs2 -/
def arbvgMbUmfangGeringer (neuZ neuN altZ altN : Nat) : Option Bool :=
  if neuN = 0 ∨ altN = 0 ∨ neuN < neuZ ∨ altN < altZ then none else some (decide (neuZ * altN < altZ * neuN))

/-- Tag des Inkrafttretens der Fassung BGBl. I Nr. 60/2023. -/
def arbvgMbFassung2023 : Datum := ⟨2023, 8, 1⟩

/-- Tag des Inkrafttretens des VIII. Teiles (BGBl. I Nr. 77/2007, Verschmelzung). -/
def arbvgMbTeil8Beginn : Datum := ⟨2007, 12, 15⟩

/-- Welche Regeln für die hervorgehende Gesellschaft gelten. -/
inductive Regime where
  /-- Der VI. Teil (Europäische Gesellschaft). -/
  | teil6
  /-- Das Hauptstück des VIII. Teiles zum Vorhaben. -/
  | hauptstueck
  /-- § 110 bleibt unberührt. -/
  | p110
  | offen
  /-- Kein Fall des VIII. Teiles (nicht unter den II. Teil, nicht grenzüberschreitend, Sitz nicht im Inland). -/
  | nichtErfasst
  /-- Vor dem 1. August 2023: frühere Fassung, hier nicht gerechnet. -/
  | vorfassung
  /-- Die Regeln gab es an diesem Tag nicht. -/
  | nichtInKraft
  deriving DecidableEq, Repr

/-- Fällt der Sitz unter das Hauptstück? Verschmelzung und Umwandlung: ‚haben oder haben werden‘; die Spaltung nennt nur ‚haben‘. -/
def arbvgMbSitzErfasst (art : Vorhaben) : Sitz → Wertung
  | .inlandHeute => ja
  | .inlandKuenftig => if art = .spaltung then offen else ja
  | .ausland => nein

/-- **§§ 258 Abs 1 und 3, 263 Abs 1 und 3, 267 Abs 1 und 3:** Welches Regime gilt? `seFall`: bei der Verschmelzung durch Aufnahme
    durch eine SE, bei der Umwandlung einer SE, bei der Spaltung, deren begünstigte Gesellschaft eine SE ist (dann VI. Teil).
    Sonst gilt das Hauptstück, wenn eine der Z 1 bis 3 erfüllt ist; steht fest, dass keine erfüllt ist, bleibt § 110. `tag`: der Tag,
    für den die Rechtslage gefragt ist. Ohne Angabe einer Gesellschaft ist Z 1 offen.
    @key 10008329/p258/abs1/satz1
    @key 10008329/p258/abs1/satz2
    @key 10008329/p258/abs1/z1
    @key 10008329/p258/abs1/z2
    @key 10008329/p258/abs1/z3
    @key 10008329/p258/abs3/satz1
    @key 10008329/p258/abs3/satz2
    @key 10008329/p258/abs3/satz3
    @key 10008329/p263/abs1/satz1
    @key 10008329/p263/abs1/satz2
    @key 10008329/p263/abs1/z1
    @key 10008329/p263/abs1/z2
    @key 10008329/p263/abs1/z3
    @key 10008329/p263/abs3/satz1
    @key 10008329/p263/abs3/satz2
    @key 10008329/p263/abs3/satz3
    @key 10008329/p267/abs1/satz1
    @key 10008329/p267/abs1/satz2
    @key 10008329/p267/abs1/z1
    @key 10008329/p267/abs1/z2
    @key 10008329/p267/abs1/z3
    @key 10008329/p267/abs3/satz1
    @key 10008329/p267/abs3/satz2
    @key 10008329/p267/abs3/satz3 -/
def arbvgMbRegime (art : Vorhaben) (seFall : Bool) (m : Merkmale) (tag : Datum) : Regime :=
  if Datum.lt tag arbvgMbFassung2023 then
    (if art = .verschmelzung && !Datum.lt tag arbvgMbTeil8Beginn then .vorfassung else .nichtInKraft)
  else if !(m.zweiterTeil && m.grenzueberschreitend) then .nichtErfasst
  else match arbvgMbSitzErfasst art m.sitz with
    | .nein => .nichtErfasst
    | .offen => .offen
    | .ja =>
      if seFall then .teil6
      else
        let z1 := if m.gesellschaften.isEmpty then offen
          else m.gesellschaften.foldl (fun w g => oder w (arbvgMbSchwelle80 g)) nein
        match oder z1 (oder m.geringererUmfang m.keinGleicherAnspruchAusland) with
        | .ja => .hauptstueck
        | .nein => .p110
        | .offen => .offen

/-! ## Begriffe (§§ 259, 264, 268) -/

/-- Rolle eines Unternehmens beim Vorhaben. -/
inductive Rolle where
  /-- An der Verschmelzung beteiligte Kapitalgesellschaft. -/
  | beteiligte
  | umzuwandelnde
  | beguenstigte
  | spaltende
  deriving DecidableEq, Repr

/-- **§§ 259, 264, 268:** Ist eine Tochter oder ein Betrieb dieser Gesellschaft ‚betroffen‘, wenn sie oder er zur hervorgehenden
    (begünstigten) Gesellschaft gehören soll? Bei der Spaltung zählen begünstigte und spaltende Gesellschaft; Tochter ist, worauf
    beherrschender Einfluss (§ 176) besteht.
    @nicht-modelliert 10008329/p259/abs1: Begriffsbestimmung; die Rolle ist Eingabe
    @nicht-modelliert 10008329/p259/abs2: Begriff der Tochtergesellschaft nach § 176 (dort)
    @key 10008329/p259/abs3
    @key 10008329/p259/abs4
    @nicht-modelliert 10008329/p264/abs1: Begriffsbestimmung; die Rolle ist Eingabe
    @nicht-modelliert 10008329/p264/abs2: Begriff der Tochtergesellschaft nach § 176 (dort)
    @key 10008329/p264/abs3
    @key 10008329/p264/abs4
    @nicht-modelliert 10008329/p268/abs1: Begriffsbestimmung; die Rolle ist Eingabe
    @nicht-modelliert 10008329/p268/abs2: Begriff der Tochtergesellschaft nach § 176 (dort)
    @key 10008329/p268/abs3
    @key 10008329/p268/abs4 -/
def arbvgMbBetroffen (art : Vorhaben) (von : Rolle) (wirdTeil : Bool) : Bool :=
  wirdTeil && match art, von with
    | .verschmelzung, .beteiligte => true
    | .umwandlung, .umzuwandelnde => true
    | .spaltung, .beguenstigte => true
    | .spaltung, .spaltende => true
    | _, _ => false

/-! ## Verweisung auf den VI. Teil (§§ 260, 265, 269) -/

/-- Wer die Sitze auf die Mitgliedstaaten verteilt. -/
inductive Verteiler where
  | verhandlungsgremium
  | entsendungsgremium
  /-- Keine dieser Bestimmungen: es gilt die Vereinbarung. -/
  | vereinbarung
  deriving DecidableEq, Repr

/-- Anwendbare Gründungsform in den Bestimmungen über die SE: bei der Verschmelzung die für die Verschmelzung, bei Umwandlung und
    Spaltung die für die Umwandlung.
    @key 10008329/p260/abs1/satz1
    @key 10008329/p260/abs1/satz2
    @key 10008329/p265/abs1/satz1
    @key 10008329/p265/abs1/satz2
    @key 10008329/p269/abs1/satz1
    @key 10008329/p269/abs1/satz2 -/
def arbvgMbForm : Vorhaben → Gruendungsform
  | .verschmelzung => .verschmelzung
  | .umwandlung => .umwandlung
  | .spaltung => .umwandlung

/-- **§§ 260 Abs 2 und 4, 261 Abs 1:** Mitbestimmung kraft Gesetzes nach dem VIII. Teil. Verzicht auf Verhandlungen (nur bei der
    Verschmelzung, § 261) führt ohne § 244 dorthin, wenn in einer beteiligten Gesellschaft Mitbestimmung besteht; sonst gilt § 244
    mit einem Drittel statt einem Viertel. § 227 Abs 3 und 4 sind nicht anzuwenden: `wiederaufgenommen` wird hier nicht beachtet.
    § 227 Abs 2 wird hier nicht angewendet (Art. 86l Abs. 4 Buchstabe a der Richtlinie (EU) 2017/1132, siehe Spannungen): Ein
    Beschluss zählt auch bei bestehender Mitbestimmung.
    @key 10008329/p260/abs4
    @key 10008329/p261/abs1/satz3
    @key 10008329/p261/abs1/satz4
    @key 10008329/p260/abs3/satz4
    @key 10008329/p265/abs3/satz4
    @key 10008329/p269/abs3/satz4 -/
def arbvgMbKraftGesetzes (art : Vorhaben) (verzicht : Bool) (weg : Weg) (besteht : Bool) (erfasst gesamt : Nat) (beschluss : Bool) :
    Anwendung :=
  let ohneZweitenAnlauf : Weg := match weg with
    | .vereinbart => .vereinbart
    | .ohne abgelaufen vereinbarung beschluss227 _ => .ohne abgelaufen vereinbarung beschluss227 false
  if gesamt = 0 ∨ gesamt < erfasst then .unmoeglich
  else if art = .verschmelzung && verzicht && besteht then .angewendet
  else arbvgMbAnwendungMit 3 (arbvgMbForm art) ohneZweitenAnlauf besteht erfasst gesamt beschluss

/-- **§ 261 Abs 1 Satz 1:** Nur bei der Verschmelzung und nur bei bestehender Mitbestimmung in einer beteiligten Gesellschaft
    ‚können‘ die Leitungsorgane auf Verhandlungen verzichten.
    @key 10008329/p261/abs1/satz1
    @key 10008329/p261/abs1/satz2 -/
def arbvgMbVerzichtZulaessig (art : Vorhaben) (mitbestimmungBesteht : Bool) : Bool := art == .verschmelzung && mitbestimmungBesteht

/-- **§§ 260 Abs 2, 261 Abs 5, 265 Abs 2, 269 Abs 2:** Wer über die Verteilung der Sitze entscheidet: nach Verzicht das
    Entsendungsgremium, ohne Vereinbarung im Zeitraum das Verhandlungsgremium (statt des SE-Betriebsrats).
    @key 10008329/p260/abs2
    @key 10008329/p261/abs5/satz1
    @nicht-modelliert 10008329/p261/abs5/satz2: Entsendung der österreichischen Vertreter nach § 247 (dort)
    @key 10008329/p265/abs2
    @key 10008329/p269/abs2 -/
def arbvgMbVerteiler (art : Vorhaben) (verzicht keineVereinbarung : Bool) : Verteiler :=
  if art = .verschmelzung && verzicht then .entsendungsgremium
  else if keineVereinbarung then .verhandlungsgremium
  else .vereinbarung

/-- **§§ 260 Abs 3, 265 Abs 3, 269 Abs 3:** Nach einem Beschluss des Verhandlungsgremiums, nicht zu verhandeln oder abzubrechen
    (§ 227 Abs 1): VI. Teil in den SE-Fällen, sonst § 110.
    @key 10008329/p260/abs3/satz1
    @key 10008329/p260/abs3/satz2
    @key 10008329/p260/abs3/satz3
    @key 10008329/p265/abs3/satz1
    @key 10008329/p265/abs3/satz2
    @key 10008329/p265/abs3/satz3
    @key 10008329/p269/abs3/satz1
    @key 10008329/p269/abs3/satz2
    @key 10008329/p269/abs3/satz3 -/
def arbvgMbNachAbbruch (seFall : Bool) : Regime := if seFall then .teil6 else .p110

/-- **§§ 260 Abs 5, 265 Abs 4, 269 Abs 4:** Zusätzliche Wochen Bildungsfreistellung (§ 251 Abs 2) für österreichische
    Arbeitnehmervertreter im Aufsichts- oder Verwaltungsrat, wenn die Gesellschaft Betriebe in mindestens zwei Staaten hat, soweit
    kein Anspruch als Mitglied eines SE-Betriebsrats besteht (`wochenAlsSeBr`).
    @key 10008329/p260/abs5
    @key 10008329/p265/abs4
    @key 10008329/p269/abs4 -/
def arbvgMbFreistellung (oesterreichisch : Bool) (betriebsstaaten wochenAlsSeBr : Nat) : Nat :=
  if oesterreichisch && decide (2 ≤ betriebsstaaten) then 1 - wochenAlsSeBr else 0

/-! ## Besonderes Entsendungsgremium (§ 261) -/

/-- **§ 261 Abs 2 Satz 1:** Information der Arbeitnehmer über den Verzicht und Hinweis auf das Erfordernis des
    Entsendungsgremiums (‚unverzüglich‘).
    @key 10008329/p261/abs2/satz1
    @nicht-modelliert 10008329/p261/abs2/satz2: sinngemäße Anwendung des § 215 Abs 3 Z 2 bis 5 und Abs 4 und 5 (dort)
    @nicht-modelliert 10008329/p261/abs3/satz1: Errichtung sinngemäß nach den Regeln für das Verhandlungsgremium (§ 216)
    @nicht-modelliert 10008329/p261/abs3/satz2: österreichische Mitglieder nach § 217
    @nicht-modelliert 10008329/p261/abs7: sinngemäße Anwendung der §§ 219 Abs 2, 220 Abs 2, 221 Abs 1, 224, 250 und 251 Abs 1 (dort) -/
def arbvgMbVerzichtsinfoVollstaendig (informiert hingewiesen : Bool) : Bool := informiert && hingewiesen

/-- **§ 261 Abs 4:** Einberufen kann jedes Mitglied; bei mehreren Einberufungen gilt die des Mitglieds, das die meisten
    Arbeitnehmer vertritt. `einberufungen`: (Mitglied, vertretene Arbeitnehmer).
    @nicht-modelliert 10008329/p261/abs4/satz1: Einladungsrecht jedes Mitglieds, keine Bedingung
    @key 10008329/p261/abs4/satz2 -/
def arbvgMbMassgeblicheEinberufung (einberufungen : List (String × Nat)) : Wahl := arbvgMbHoechste einberufungen

/-- Wer die Entsendung für Sitze anderer Staaten bestimmt. -/
inductive Besetzung where
  | nachRechtDesStaates
  | entsendungsgremium
  deriving DecidableEq, Repr

/-- **§ 261 Abs 5 Satz 3:** Hat der Staat keine Regelung, bestimmt das Entsendungsgremium.
    @key 10008329/p261/abs5/satz3 -/
def arbvgMbBesetzungAusland (staatRegelt : Bool) : Besetzung := if staatRegelt then .nachRechtDesStaates else .entsendungsgremium

/-- Steht jeder Staat nur einmal in der Verteilung? -/
def arbvgMbStaatenEindeutig (l : List (String × Nat)) : Bool := decide (l.map (·.1)).Nodup

/-- **§ 261 Abs 6:** Neu zu entscheiden ist, wenn die Änderung der Struktur oder der Arbeitnehmerzahl eine andere Verteilung
    bedingt hätte als die erste (`nun` ist die Verteilung, die die neue Lage ergäbe) oder gegebenenfalls eine andere Entsendung
    der österreichischen Arbeitnehmervertreter (`andereEntsendung`). Verglichen werden Paare (Staat, Sitze) ohne Rücksicht auf die
    Reihenfolge; ein fehlender Staat hat null Sitze. `none`: ein Staat steht zweimal in einer Verteilung.
    @key 10008329/p261/abs6 -/
def arbvgMbNeuEntscheiden261 (erste nun : List (String × Nat)) (andereEntsendung : Bool) : Option Bool :=
  if !(arbvgMbStaatenEindeutig erste && arbvgMbStaatenEindeutig nun) then none
  else some (!AustrianLawLean.ArbVG.SeSitze215.seGleicheElemente (erste.filter (fun p => p.2 != 0)) (nun.filter (fun p => p.2 != 0))
    || andereEntsendung)

/-! ## Nachfolgende Umgründungen (§§ 262, 266, 270) -/

/-- Was für die aus einer nachfolgenden Umgründung hervorgehende Gesellschaft gilt. -/
inductive Nachregime where
  | p110
  /-- Die Bestimmungen des VIII. Teiles. -/
  | teil8
  /-- Die bisherigen Regeln gelten vier Jahre weiter. -/
  | bisherige
  | offen
  /-- Die Regel greift nicht (SE-Fall, Ereignis vor Wirksamwerden, kein Fall der früheren Fassung). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Frist von `jahre` Jahren ab Wirksamwerden läuft noch (Zeitablauf ohne Verschiebung, der letzte Tag zählt mit). -/
def arbvgMbNachlauf (jahre : Nat) (minderung : Wertung) (grund : Nachregime) (wirksam tag : Datum) : Nachregime :=
  if Datum.le tag (wirksam.plusJahre jahre) then
    match minderung with
    | .ja => .bisherige
    | .offen => .offen
    | .nein => grund
  else grund

/-- **§§ 262, 266 und 270:** nach Wirksamwerden der grenzüberschreitenden Umgründung (`wirksam`, Art `ursprung`): bei einer
    nachfolgenden innerstaatlichen Umgründung (`nachfolge` am Tag `tag`) § 110, bei einer grenzüberschreitenden der VIII. Teil; führt
    das zu einer Minderung im Sinne des § 221 Abs 4, gelten die bisherigen Regeln vier Jahre ab Wirksamwerden weiter.
    Bis zum 31. Juli 2023 galt die frühere Fassung des § 262: nur für Verschmelzungen (VIII. Teil seit 15. Dezember 2007), nur die
    nachfolgende innerstaatliche Verschmelzung, fünf Jahre. Der Text enthält keine Übergangsregel: Nach dem 31. Juli 2023 gilt für
    eine ältere Verschmelzung die neue Fassung; wo fünf und vier Jahre verschieden ausgingen, ist es `offen`. `seFall`: §§ 258 Abs 3,
    263 Abs 3 oder 267 Abs 3 erster Satz (dann nicht diese Regel).
    @key 10008329/p262/abs1/satz1
    @key 10008329/p262/abs1/z1
    @key 10008329/p262/abs1/z2
    @key 10008329/p262/abs2
    @key 10008329/p266/abs1/satz1
    @key 10008329/p266/abs1/z1
    @key 10008329/p266/abs1/z2
    @key 10008329/p266/abs2
    @key 10008329/p270/abs1/satz1
    @key 10008329/p270/abs1/z1
    @key 10008329/p270/abs1/z2
    @key 10008329/p270/abs2 -/
def arbvgMbNachfolge (ursprung nachfolge : Vorhaben) (seFall grenzueberschreitend : Bool) (minderung : Wertung)
    (wirksam tag : Datum) : Nachregime :=
  let grund : Nachregime := if grenzueberschreitend then .teil8 else .p110
  let alteRegelTrifft : Bool := !grenzueberschreitend && nachfolge = .verschmelzung
  if seFall || Datum.lt tag wirksam then .nichtGeregelt
  else if Datum.lt wirksam arbvgMbFassung2023 then
    if ursprung != .verschmelzung || Datum.lt wirksam arbvgMbTeil8Beginn then .nichtGeregelt
    else if Datum.lt tag arbvgMbFassung2023 then
      if alteRegelTrifft then arbvgMbNachlauf 5 minderung grund wirksam tag else .nichtGeregelt
    else if Datum.le tag (wirksam.plusJahre 4) then arbvgMbNachlauf 4 minderung grund wirksam tag
    else if alteRegelTrifft && Datum.le tag (wirksam.plusJahre 5) && minderung != .nein then .offen
    else grund
  else arbvgMbNachlauf 4 minderung grund wirksam tag

/-! ## Sätze -/

private def beispielGesellschaft (n : Nat) : Gesellschaft := ⟨6 * n, 6, 500⟩

private def beispielMerkmale (n : Nat) : Merkmale :=
  { zweiterTeil := true, grenzueberschreitend := true, sitz := .inlandHeute, gesellschaften := [beispielGesellschaft n],
    geringererUmfang := nein, keinGleicherAnspruchAusland := nein }

/-- **Satz (80 Prozent):** 400 von 500 (genau 80 %): ja; 399: nein; 401: ebenfalls ja, obwohl die wörtliche Lesart dort nein sagte. -/
theorem arbvg_mb_schwelle_80 :
    arbvgMbSchwelle80 (beispielGesellschaft 400) = ja ∧ arbvgMbSchwelle80 (beispielGesellschaft 399) = nein ∧
    arbvgMbSchwelle80 (beispielGesellschaft 401) = ja ∧ arbvgMbSchwelleGenau (beispielGesellschaft 400) = true ∧ arbvgMbSchwelleGenau (beispielGesellschaft 401) = false ∧
    arbvgMbSchwelleMindestens (beispielGesellschaft 401) = true ∧ arbvgMbSchwelle80 ⟨0, 0, 500⟩ = offen := by decide

/-- **Satz (Geltung, alle drei Vorhaben):** 80 % genügt; unter 80 % und ohne Z 2 und Z 3 bleibt § 110; schon Z 2 oder Z 3
    genügt. -/
theorem arbvg_mb_umgruendung_geltung :
    (∀ art ∈ [Vorhaben.verschmelzung, .umwandlung, .spaltung],
      arbvgMbRegime art false (beispielMerkmale 400) ⟨2026, 1, 1⟩ = .hauptstueck ∧
      arbvgMbRegime art false (beispielMerkmale 399) ⟨2026, 1, 1⟩ = .p110 ∧
      arbvgMbRegime art false { beispielMerkmale 399 with geringererUmfang := ja } ⟨2026, 1, 1⟩ = .hauptstueck ∧
      arbvgMbRegime art false { beispielMerkmale 399 with keinGleicherAnspruchAusland := ja } ⟨2026, 1, 1⟩ = .hauptstueck ∧
      arbvgMbRegime art false (beispielMerkmale 401) ⟨2026, 1, 1⟩ = .hauptstueck ∧
      arbvgMbRegime art false { beispielMerkmale 400 with gesellschaften := [] } ⟨2026, 1, 1⟩ = .offen ∧
      arbvgMbRegime art true (beispielMerkmale 1) ⟨2026, 1, 1⟩ = .teil6) := by decide +kernel

/-- **Satz (mindestens eine Gesellschaft):** Bei der Verschmelzung genügt eine beteiligte Gesellschaft mit genau 80 %. -/
theorem arbvg_mb_eine_gesellschaft_genuegt :
    arbvgMbRegime .verschmelzung false { beispielMerkmale 399 with gesellschaften := [beispielGesellschaft 399, beispielGesellschaft 400] }
      ⟨2026, 1, 1⟩ = .hauptstueck := by decide +kernel

/-- **Satz (Sitz und Grenze der Zeit):** Die Spaltung nennt nur ‚haben‘: ein künftiger Inlandssitz bleibt dort offen, bei den
    beiden anderen genügt er. Vor dem 1. August 2023: Verschmelzung frühere Fassung, Umwandlung und Spaltung nicht in Kraft. -/
theorem arbvg_mb_umgruendung_sitz_und_zeit :
    arbvgMbRegime .spaltung false { beispielMerkmale 400 with sitz := .inlandKuenftig } ⟨2026, 1, 1⟩ = .offen ∧
    arbvgMbRegime .umwandlung false { beispielMerkmale 400 with sitz := .inlandKuenftig } ⟨2026, 1, 1⟩ = .hauptstueck ∧
    arbvgMbRegime .verschmelzung false { beispielMerkmale 400 with sitz := .ausland } ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    arbvgMbRegime .verschmelzung false { beispielMerkmale 400 with grenzueberschreitend := false } ⟨2026, 1, 1⟩ = .nichtErfasst ∧
    arbvgMbRegime .verschmelzung false (beispielMerkmale 400) ⟨2023, 8, 1⟩ = .hauptstueck ∧
    arbvgMbRegime .verschmelzung false (beispielMerkmale 400) ⟨2023, 7, 31⟩ = .vorfassung ∧
    arbvgMbRegime .verschmelzung false (beispielMerkmale 400) ⟨2007, 12, 14⟩ = .nichtInKraft ∧
    arbvgMbRegime .umwandlung false (beispielMerkmale 400) ⟨2023, 7, 31⟩ = .nichtInKraft ∧
    arbvgMbRegime .spaltung false (beispielMerkmale 400) ⟨2023, 7, 31⟩ = .nichtInKraft := by decide +kernel

/-- **Satz (ein Drittel nur bei der Verschmelzung):** 30 % genügen nach § 260 Abs 4 nicht, obwohl sie bei der SE-Verschmelzung
    (§ 244 Abs 2 Z 2) genügen; 200 von 600 genügen; bei Umwandlung und Spaltung zählt schon die bestehende Mitbestimmung. -/
theorem arbvg_mb_umgruendung_drittel :
    arbvgMbKraftGesetzes .verschmelzung false .vereinbart true 30 100 false = .nichtAngewendet ∧
    AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244.arbvgMbAnwendung244 .verschmelzung .vereinbart true 30 100 false = .angewendet ∧
    arbvgMbKraftGesetzes .verschmelzung false .vereinbart true 200 600 false = .angewendet ∧
    arbvgMbKraftGesetzes .verschmelzung false .vereinbart true 199 600 false = .nichtAngewendet ∧
    arbvgMbKraftGesetzes .umwandlung false .vereinbart true 1 600 false = .angewendet ∧
    arbvgMbKraftGesetzes .spaltung false .vereinbart true 1 600 false = .angewendet := by decide

/-- **Satz (Beschluss in der Umwandlung):** Im VIII. Teil zählt der Abbruchbeschluss auch bei bestehender Mitbestimmung; in der
    Europäischen Gesellschaft ist er nach § 227 Abs 2 unwirksam. -/
theorem arbvg_mb_umgruendung_beschluss227 :
    arbvgMbKraftGesetzes .umwandlung false (.ohne true false true false) true 1 100 false = .nichtAngewendet ∧
    arbvgMbKraftGesetzes .spaltung false (.ohne true false true false) true 1 100 false = .nichtAngewendet ∧
    AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244.arbvgMbAnwendung244 .umwandlung (.ohne true false true false) true 1 100 false =
      .angewendet := by decide

/-- **Satz (Verzicht nur bei der Verschmelzung, § 261):** Nach Verzicht greift die Mitbestimmung auch ohne Weg des § 244 und
    ohne Schwelle, bei Umwandlung und Spaltung gibt es keinen Verzicht. -/
theorem arbvg_mb_umgruendung_verzicht :
    arbvgMbKraftGesetzes .verschmelzung true (.ohne false false false false) true 1 100 false = .angewendet ∧
    arbvgMbKraftGesetzes .umwandlung true (.ohne false false false false) true 1 100 false = .nichtAngewendet ∧
    arbvgMbVerzichtZulaessig .verschmelzung true = true ∧ arbvgMbVerzichtZulaessig .verschmelzung false = false ∧
    arbvgMbVerzichtZulaessig .spaltung true = false ∧ arbvgMbVerteiler .verschmelzung true true = .entsendungsgremium ∧
    arbvgMbVerteiler .umwandlung true true = .verhandlungsgremium ∧ arbvgMbVerteiler .spaltung false false = .vereinbarung ∧
    arbvgMbNachAbbruch true = .teil6 ∧ arbvgMbNachAbbruch false = .p110 := by decide

/-- **Satz (Umfang, Freistellung, Betroffene):** 1 von 4 ist weniger als 1 von 3; eine Woche nur bei Betrieben in zwei Staaten;
    bei der Spaltung zählen auch Betriebe der spaltenden Gesellschaft. -/
theorem arbvg_mb_umgruendung_umfang :
    arbvgMbUmfangGeringer 1 4 1 3 = some true ∧ arbvgMbUmfangGeringer 1 3 1 3 = some false ∧ arbvgMbUmfangGeringer 2 5 1 3 = some false ∧
    arbvgMbFreistellung true 2 0 = 1 ∧ arbvgMbFreistellung true 2 1 = 0 ∧ arbvgMbFreistellung true 1 0 = 0 ∧
    arbvgMbFreistellung false 3 0 = 0 ∧ arbvgMbBetroffen .spaltung .spaltende true = true ∧
    arbvgMbBetroffen .verschmelzung .beteiligte true = true ∧ arbvgMbBetroffen .umwandlung .umzuwandelnde true = true ∧
    arbvgMbBetroffen .spaltung .beguenstigte true = true ∧ arbvgMbBetroffen .umwandlung .spaltende true = false ∧
    arbvgMbBetroffen .spaltung .spaltende false = false := by decide

/-- **Satz (Entsendungsgremium):** Die Einberufung mit den meisten Arbeitnehmern gilt, Gleichstand bleibt offen; ohne Regel im
    Staat besetzt das Gremium; eine geänderte Verteilung oder österreichische Entsendung verlangt eine neue Entscheidung; Information und Hinweis beides. -/
theorem arbvg_mb_261_entsendungsgremium :
    arbvgMbMassgeblicheEinberufung [("A", 10), ("B", 20)] = .eine "B" ∧
    arbvgMbMassgeblicheEinberufung [("A", 20), ("B", 20)] = .gleichstand ∧
    arbvgMbBesetzungAusland false = .entsendungsgremium ∧ arbvgMbBesetzungAusland true = .nachRechtDesStaates ∧
    arbvgMbNeuEntscheiden261 [("AT", 2), ("DE", 1)] [("DE", 1), ("AT", 2)] false = some false ∧
    arbvgMbNeuEntscheiden261 [("AT", 2), ("DE", 1)] [("AT", 1), ("DE", 2)] false = some true ∧
    arbvgMbNeuEntscheiden261 [("AT", 2), ("DE", 1)] [("AT", 2), ("DE", 1), ("IT", 0)] false = some false ∧
    arbvgMbNeuEntscheiden261 [("AT", 2)] [("AT", 1), ("IT", 1)] false = some true ∧
    arbvgMbNeuEntscheiden261 [("AT", 2), ("DE", 1)] [("AT", 2), ("DE", 1)] true = some true ∧
    arbvgMbVerzichtsinfoVollstaendig true true = true ∧ arbvgMbVerzichtsinfoVollstaendig true false = false ∧
    arbvgMbVerzichtsinfoVollstaendig false true = false := by decide

/-- **Satz (vier Jahre):** Bei Wirksamwerden am 1. März 2026 gelten die bisherigen Regeln bis einschließlich 1. März 2030; ohne
    Minderung oder danach § 110 bzw. der VIII. Teil. -/
theorem arbvg_mb_vier_jahre :
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2026, 3, 1⟩ ⟨2030, 3, 1⟩ = .bisherige ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2026, 3, 1⟩ ⟨2030, 3, 2⟩ = .p110 ∧
    arbvgMbNachfolge .umwandlung .spaltung false true ja ⟨2026, 3, 1⟩ ⟨2030, 3, 2⟩ = .teil8 ∧
    arbvgMbNachfolge .spaltung .umwandlung false true nein ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ = .teil8 ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false offen ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ = .offen ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung true false ja ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ = .nichtGeregelt ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .nichtGeregelt ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .bisherige := by decide +kernel

/-- **Satz (Altverschmelzungen):** Vor dem 1. August 2023 galten fünf Jahre, aber nur für die innerstaatliche Verschmelzung; danach ist
    im fünften Jahr offen, ob der Schutz noch besteht. Umwandlungen und Spaltungen gab es im VIII. Teil damals nicht. -/
theorem arbvg_mb_nachlauf_alt :
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2015, 1, 1⟩ ⟨2019, 6, 1⟩ = .bisherige ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2015, 1, 1⟩ ⟨2020, 1, 1⟩ = .bisherige ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2015, 1, 1⟩ ⟨2020, 1, 2⟩ = .p110 ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false true ja ⟨2015, 1, 1⟩ ⟨2019, 6, 1⟩ = .nichtGeregelt ∧
    arbvgMbNachfolge .verschmelzung .umwandlung false false ja ⟨2015, 1, 1⟩ ⟨2019, 6, 1⟩ = .nichtGeregelt ∧
    arbvgMbNachfolge .umwandlung .verschmelzung false false ja ⟨2015, 1, 1⟩ ⟨2019, 6, 1⟩ = .nichtGeregelt ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2007, 12, 14⟩ ⟨2008, 1, 1⟩ = .nichtGeregelt ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2019, 9, 1⟩ ⟨2023, 8, 1⟩ = .bisherige ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2019, 9, 1⟩ ⟨2023, 9, 1⟩ = .bisherige ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2019, 9, 1⟩ ⟨2023, 9, 2⟩ = .offen ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false nein ⟨2019, 9, 1⟩ ⟨2023, 9, 2⟩ = .p110 ∧
    arbvgMbNachfolge .verschmelzung .spaltung false false ja ⟨2019, 9, 1⟩ ⟨2023, 9, 2⟩ = .p110 ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2019, 9, 1⟩ ⟨2024, 9, 1⟩ = .offen ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2019, 9, 1⟩ ⟨2024, 9, 2⟩ = .p110 ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2023, 8, 1⟩ ⟨2027, 8, 2⟩ = .p110 ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2007, 12, 15⟩ ⟨2008, 1, 1⟩ = .bisherige ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false true ja ⟨2019, 9, 1⟩ ⟨2023, 8, 1⟩ = .bisherige ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false true ja ⟨2019, 9, 1⟩ ⟨2023, 7, 31⟩ = .nichtGeregelt := by decide +kernel

/-- **Satz (Ränder):** Auch ein einziger Messpunkt zählt; 80 % oder mehr erfüllt die zweite Lesart. Am 15. Dezember 2007 galt
    die frühere Fassung. Unmögliche Zahlen werden nicht entschieden; ein gescheiterter zweiter Anlauf spielt hier keine Rolle. -/
theorem arbvg_mb_umgruendung_raender :
    arbvgMbSchwelle80 ⟨400, 1, 500⟩ = ja ∧ arbvgMbSchwelleMindestens ⟨400, 1, 500⟩ = true ∧
    arbvgMbSchwelleMindestens ⟨399, 1, 500⟩ = false ∧ arbvgMbSchwelle80 ⟨0, 1, 0⟩ = offen ∧
    arbvgMbRegime .verschmelzung false (beispielMerkmale 400) ⟨2007, 12, 15⟩ = .vorfassung ∧
    arbvgMbUmfangGeringer 1 1 1 1 = some false ∧
    arbvgMbKraftGesetzes .umwandlung false .vereinbart true 1 1 false = .angewendet ∧
    arbvgMbUmfangGeringer 1 0 1 3 = none ∧ arbvgMbUmfangGeringer 4 3 1 3 = none ∧
    arbvgMbNeuEntscheiden261 [("AT", 1), ("AT", 1)] [("AT", 1)] false = none ∧
    arbvgMbNeuEntscheiden261 [("AT", 1)] [("DE", 1), ("DE", 1)] false = none ∧
    arbvgMbKraftGesetzes .verschmelzung true .vereinbart true 2 1 false = .unmoeglich ∧
    arbvgMbKraftGesetzes .spaltung false (.ohne true false false true) true 1 100 false = .angewendet := by decide +kernel

end AustrianLawLean.ArbVG.MitbestimmungUmgruendung258
