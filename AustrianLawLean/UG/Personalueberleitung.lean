import AustrianLawLean.Grundlagen.Fristende

/-!
# Überleitung des Personals (§§ 125 bis 134 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 125 (`NOR40204840`), § 126 (`NOR40232395`), § 127 (`NOR40034021`), § 128 (`NOR40110384`), § 129 (`NOR40034023`), § 130 (`NOR40034024`), § 131 (`NOR40034025`), § 132 (`NOR40034026`), § 133 (`NOR40034027`), § 134 (`NOR40034028`).

Außerdem gelesen: Gehaltsgesetz 1956 (Gesetzesnummer `10008163`) § 22 (`NOR40274314`).

Zitate:
* **§ 125 UG:**
  * § 125 Abs 1 Satz 1: „Für den Bereich jeder Universität wird ein … Amt der Universität ... … eingerichtet, das in seiner Bezeichnung den Namen der betreffenden Universität zu führen hat.“
  * § 125 Abs 1 Satz 2: „Das … Amt der Universität ... … ist der Bundesministerin oder dem Bundesminister unmittelbar nachgeordnet und wird von der Rektorin oder dem Rektor dieser Universität geleitet.“
  * § 125 Abs 1 Satz 3: „Diese oder dieser ist in dieser Funktion an die Weisungen der Bundesministerin oder des Bundesministers gebunden.“
  * § 125 Abs 1 Satz 4: „Das … Amt der Universität ... … ist die zuständige Dienstbehörde.“
  * § 125 Abs 1 Satz 5: „In Dienstrechtsverfahren hat die Rektorin oder der Rektor als Leiterin oder Leiter des … Amts der Universität ... … das Dienstrechtsverfahrensgesetz 1984, BGBl. Nr. 29/1984, anzuwenden.“
  * § 125 Abs 1 Satz 6: „Über Beschwerden gegen Bescheide des … Amts der Universität … entscheidet das Bundesverwaltungsgericht.“
  * § 125 Abs 2: „Beamtinnen oder Beamte, die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität im Planstellenbereich Universitäten oder Universitäten der Künste ernannt sind, gehören ab dem auf diesen Zeitpunkt folgenden Tag (Stichtag) für die Dauer ihres Dienststandes dem Amt jener Universität an, deren Aufgaben sie überwiegend besorgt haben, und sind dieser Universität zur dauernden Dienstleistung zugewiesen, solange sie nicht zu einer anderen Bundesdienststelle versetzt werden.“
  * § 125 Abs 3: „Beamtinnen und Beamte, die in einem anderen Planstellenbereich ernannt und der Universität zur Dienstleistung zugewiesen sind, gelten bei entsprechendem Bedarf ab dem Stichtag weiterhin der Universität zur Dienstleistung zugewiesen.“
  * § 125 Abs 4: „Beamtinnen oder Beamte, die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität im Planstellenbereich Universitäten ernannt und einer Einrichtung einer Medizinischen Fakultät zugeordnet sind, gehören ab dem auf diesen Zeitpunkt folgenden Tag (Stichtag) für die Dauer ihres Dienststandes dem Amt jener Medizinischen Universität an, welche die Nachfolgeeinrichtung der betreffenden Medizinischen Fakultät ist, und sind dieser Medizinischen Universität zur dauernden Dienstleistung zugewiesen, solange sie nicht zu einer anderen Bundesdienststelle versetzt werden.“
  * § 125 Abs 5: „Beamtinnen oder Beamte, die zum Zeitpunkt des In-Kraft-Tretens dieses Bundesgesetzes einer Interuniversitären Einrichtung zugeordnet sind oder in der Zeit danach zugeordnet werden, gelten mit dem Tag des vollen Wirksamwerdens dieses Bundesgesetzes an der Universität, welche die Nachfolgeeinrichtung der betreffenden Interuniversitären Einrichtung ist, als dieser Universität zugeordnet, solange sie nicht zu einer anderen Bundesdienststelle versetzt werden.“
  * § 125 Abs 6: „Die in den Abs. 2 bis 5 genannten und in einem definitiven Bundesdienstverhältnis stehenden Beamtinnen und Beamten sind den Arbeitnehmerinnen und Arbeitnehmern der Universität in einem unbefristeten Arbeitsverhältnis organisationsrechtlich gleichgestellt.“
  * § 125 Abs 7: „Die Verwendung der Beamtinnen und Beamten gemäß Abs. 2 bis 5 in einer Gesellschaft, an der die Universität mehrheitlich beteiligt ist, ist unter Beachtung der Art. 17 und 17a StGG zulässig.“
  * § 125 Abs 8: „Dem … Amt der Universität ... … zugewiesene Beamtinnen und Beamte gemäß Abs. 2, 4 und 5 in einem definitiven Dienstverhältnis haben, wenn sie innerhalb von drei Jahren ab dem Stichtag ihren Austritt aus dem Bundesdienst erklären, mit Wirksamkeit von dem auf den Austritt folgenden Monatsersten Anspruch auf Aufnahme in ein Arbeitsverhältnis zur betreffenden Universität zu den zu diesem Zeitpunkt für neu eintretende Arbeitnehmerinnen und Arbeitnehmer geltenden Bestimmungen.“
  * § 125 Abs 9: „Dem … Amt der Universität ... … zugewiesene Beamtinnen und Beamte gemäß Abs. 2, 4 und 5, die sich zum Stichtag im provisorischen Dienstverhältnis (§§ 10 und 177 BDG 1979) befinden, haben, wenn sie innerhalb von drei Jahren ab ihrer Definitivstellung ihren Austritt aus dem Bundesdienst erklären, mit Wirksamkeit von dem auf den Austritt folgenden Monatsersten Anspruch auf Aufnahme in ein Arbeitsverhältnis zur betreffenden Universität zu den zu diesem Zeitpunkt für neu eintretende Arbeitnehmerinnen und Arbeitnehmer geltenden Bestimmungen.“
  * § 125 Abs 10 Satz 1: „Die beim Bund zurückgelegte Dienstzeit ist in den Fällen der Abs. 8 und 9 für alle zeitabhängigen Ansprüche anzurechnen.“
  * § 125 Abs 10 Satz 2: „Forderungen des Bundes gegenüber diesen Bediensteten aus ihrem öffentlich-rechtlichen Dienstverhältnis, die bis zum Austritt entstanden sind, gehen bei Begründung eines Arbeitsverhältnisses zur Universität auf die Universität über und sind von dieser dem Bund zu refundieren.“
  * § 125 Abs 11 Satz 1: „Eine Beamtin oder ein Beamter, die oder der in ein Arbeitsverhältnis zur Universität übertritt, hat keinen Anspruch auf Abfertigung gemäß § 26 und § 54 des Gehaltsgesetzes 1956, BGBl. Nr. 54.“
  * § 125 Abs 11 Satz 2: „Wird eine Beamtin oder ein Beamter, die oder der gemäß § 21 BDG 1979 in Verbindung mit § 26 Abs. 3 Gehaltsgesetz 1956 aus dem Dienstverhältnis ausgetreten ist, innerhalb von sechs Monaten nach Beendigung dieses Dienstverhältnisses in ein Arbeitsverhältnis zur Universität aufgenommen, hat sie oder er der Universität die anlässlich der Beendigung des bisherigen Dienstverhältnisses gemäß § 26 Abs. 3 Gehaltsgesetz 1956 erhaltene Abfertigung zu erstatten.“
  * § 125 Abs 12 Satz 1: „Für dem … Amt der Universität ... … zugewiesene Beamtinnen und Beamten hat die Universität dem Bund den gesamten Aktivitätsaufwand samt Nebenkosten zu ersetzen und einen Beitrag zur Deckung des Pensionsaufwands zu leisten.“
  * § 125 Abs 12 Satz 2: „Dieser Beitrag beträgt 31,8 vH des Aufwandes an Aktivbezügen.“
  * § 125 Abs 12 Satz 3: „Als Aktivbezüge gelten alle Geldleistungen, von denen ein Pensionsbeitrag zu entrichten ist.“
  * § 125 Abs 12 Satz 4: „Die von den Beamtinnen und Beamten einzubehaltenden Pensionsbeiträge sind anzurechnen.“
  * § 125 Abs 12 Satz 5: „Im Falle einer künftigen Änderung der Höhe des Pensionsbeitrages der Bundesbeamtinnen und Bundesbeamten gemäß § 22 Gehaltsgesetz 1956 ändert sich der Prozentsatz des Deckungsbeitrages im gleichen Ausmaß.“
  * § 125 Abs 12 Satz 6: „Ab 1. Jänner 2004 geleistete besondere Pensionsbeiträge und Überweisungsbeträge sind umgehend und in voller Höhe an den Bund zu überweisen.“
  * § 125 Abs 12 Satz 7: „Die sonstigen Zahlungen an den Bund sind jeweils am 10. des betreffenden Monats fällig.“
  * § 125 Abs 12 Satz 8: „Sozialversicherungsrechtliche Überweisungsbeträge anlässlich des Ausscheidens aus einem pensionsversicherungsfreien Dienstverhältnis sind von der Universität zu leisten.“
  * § 125 Abs 12 Satz 9: „Die dafür erforderlichen Mittel sind der Universität durch den Bund im Globalbudget zur Verfügung zu stellen.“
  * § 125 Abs 13: „Für Beamtinnen und Beamte an den Universitäten gilt das ArbeitnehmerInnenschutzgesetz, BGBl. Nr. 450/1994.“
  * § 125 Abs 14 Satz 1: „Beamtinnen und Beamte, die einer Einrichtung für Gerichtliche Medizin zugeordnet sind, haben im Rahmen ihrer Dienstpflichten an der Erstellung von Gutachten und Befunden in gerichtlichen Verfahren mitzuwirken.“
  * § 125 Abs 14 Satz 2: „Auftraggeberin ist die jeweils zuständige Ermittlungs- oder Justizbehörde.“
  * § 125 Abs 15 Satz 1: „Soll eine Universitätsdozentin oder ein Universitätsdozent an jener Universität, der sie oder er zur Dienstleistung zugewiesen ist, in ein Arbeitsverhältnis als Universitätsprofessorin oder Universitätsprofessor gemäß §§ 97 ff aufgenommen werden, ist die Anwendung des § 160 BDG 1979 zulässig.“
  * § 125 Abs 15 Satz 2: „Im Falle der Gewährung einer Freistellung unter Beibehaltung der Bezüge gelten aus dem Arbeitsverhältnis gebührende, den fortgezahlten Bezug übersteigende Leistungen als Entgelt.“
* **§ 126 UG:**
  * § 126 Abs 1: „Bedienstete des Bundes, die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität zu Lasten einer Planstelle der Planstellenbereiche Universitäten oder Universitäten der Künste in einem vertraglichen Dienstverhältnis stehen, werden mit dem folgenden Tag (Stichtag) Arbeitnehmerinnen oder Arbeitnehmer jener Universität, deren Aufgaben sie überwiegend besorgt haben.“
  * § 126 Abs 2: „Vertragsbedienstete, die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an einer Universität zu Lasten einer Planstelle der Planstellenbereiche Universitäten in einem vertraglichen Dienstverhältnis stehen und einer Einrichtung einer Medizinischen Fakultät zugeordnet sind, werden mit dem folgenden Tag (Stichtag) Arbeitnehmerinnen oder Arbeitnehmer jener Medizinischen Universität, welche die Nachfolgeeinrichtung der Medizinischen Fakultät ist.“
  * § 126 Abs 3: „Vertragsbedienstete, die zum Zeitpunkt des In-Kraft-Tretens dieses Bundesgesetzes einer Interuniversitären Einrichtung zugeordnet sind oder in der Zeit danach zugeordnet werden, werden mit dem Tag des vollen Wirksamwerdens dieses Bundesgesetzes an der Universität, welche die Nachfolgeeinrichtung der betreffenden Interuniversitären Einrichtung ist, Arbeitnehmerinnen oder Arbeitnehmer dieser Universität.“
  * § 126 Abs 4 Satz 1: „Hinsichtlich einer allfälligen zeitlichen Befristung des Arbeitsverhältnisses tritt keine Änderung ein.“
  * § 126 Abs 4 Satz 2: „Die Universität setzt die Rechte und Pflichten des Bundes gegenüber diesen Arbeitnehmerinnen und Arbeitnehmern fort.“
  * § 126 Abs 4 Satz 3: „Das Vertragsbedienstetengesetz 1948, BGBl. Nr. 86, gilt hinsichtlich der ihm zum Stichtag unterliegenden Arbeitnehmerinnen und Arbeitnehmer als Inhalt des Arbeitsvertrags mit der Universität.“
  * § 126 Abs 4 Satz 4: „Der Abschluss von Sonderverträgen gemäß § 36 Vertragsbedienstetengesetz 1948 ist nicht mehr zulässig.“
  * § 126 Abs 4 Satz 5: „Innerhalb von zwei Jahren ab dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität ist eine Kündigung aus einem der im § 32 Abs. 4 des Vertragsbedienstetengesetzes 1948 angeführten Gründe nicht zulässig.“
  * § 126 Abs 5 Satz 1: „Die Arbeitnehmerinnen und Arbeitnehmer gemäß Abs. 1 bis 3 können innerhalb von drei Jahren nach dem Wirksamwerden des für neu eintretende Arbeitnehmerinnen und Arbeitnehmer abgeschlossenen Kollektivvertrags ihre Bereitschaft zum Übertritt in diesen Kollektivvertrag erklären.“
  * § 126 Abs 5 Satz 2: „Ihre Arbeitsverträge sind mit Wirksamkeit des auf die Erklärung folgenden Monatsersten entsprechend anzupassen.“
  * § 126 Abs 6: „Auf Vertragsassistentinnen und Vertragsassistenten in einem Dienstverhältnis gemäß § 52a des Vertragsbedienstetengesetzes 1948 ist § 52b des Vertragsbedienstetengesetzes 1948 mit der Maßgabe anzuwenden, dass an die Stelle der Bundesministerin oder des Bundesministers (§ 52b Abs. 1 Z 2) das Rektorat tritt.“
  * § 126 Abs 7 Satz 1: „Arbeitnehmerinnen und Arbeitnehmer gemäß Abs. 6 können innerhalb von drei Jahren nach dem Wirksamwerden des für neu eintretende Arbeitnehmerinnen und Arbeitnehmer abgeschlossenen Kollektivvertrags, frühestens jedoch nach der Verlängerung des Arbeitsverhältnisses auf unbestimmte Zeit gemäß § 52b des Vertragsbedienstetengesetzes 1948, ihre Bereitschaft zum Übertritt in diesen Kollektivvertrag erklären.“
  * § 126 Abs 7 Satz 2: „Ihre Arbeitsverträge sind mit Wirksamkeit des auf die Erklärung folgenden Monatsersten entsprechend anzupassen.“
  * § 126 Abs 8: „Aus Anlass des Ausscheidens aus dem Bundesdienstverhältnis gemäß Abs. 1 bis 3 und des Übertritts gemäß Abs. 5 oder 7 gebührt keine Abfertigung gemäß § 35 des Vertragsbedienstetengesetzes 1948. Die im vorangegangenen Dienstverhältnis zurückgelegte Dienstzeit ist für alle zeitabhängigen Rechte zu berücksichtigen.“
* **§ 127 UG:**
  * § 127 Satz 1: „Hinsichtlich der Rechtsstellung der Lehrlinge des Bundes, die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität in einem Ausbildungsverhältnis gemäß Berufsausbildungsgesetz, BGBl. Nr. 142/1969, stehen, tritt nach dem Stichtag keine Änderung ein.“
  * § 127 Satz 2: „Die Universität tritt in die Ausbildungsverpflichtung des Bundes ein.“
* **§ 128 UG:**
  * § 128 Satz 1: „Für ab dem Zeitpunkt des vollen Wirksamwerdens dieses Bundesgesetzes an der Universität neu aufgenommene Arbeitnehmerinnen und Arbeitnehmer gilt bis zum In-Kraft-Treten eines Kollektivvertrags gemäß § 108 Abs. 3 das Vertragsbedienstetengesetz 1948 mit Ausnahme der §§ 4, 32 und 34 als Inhalt des Arbeitsvertrags mit der Universität.“
  * § 128 Satz 2: „§ 108a ist anzuwenden.“
* **§ 129 UG:**
  * § 129 Abs 1 Satz 1: „Zur Sicherung der bezugsrechtlichen Ansprüche der Beamtinnen und Beamten, die nach dem Stichtag in ein Arbeitsverhältnis zur Universität überwechseln, und der Vertragsbediensteten sowie der Lehrlinge, die in ein Arbeits- oder Ausbildungsverhältnis zur Universität übergeführt werden, haftet der Bund wie ein Ausfallsbürge (§ 1356 des Allgemeinen Bürgerlichen Gesetzbuches).“
  * § 129 Abs 1 Satz 2: „Die Höhe der Haftung ist mit jenem Betrag begrenzt, der sich am Tag vor dem Ausscheiden der Bediensteten aus dem Bundesdienst aus der für die genannten Bediensteten maßgeblich gewesenen besoldungsrechtlichen Stellung unter Berücksichtigung ihrer Verwendung zu diesem Zeitpunkt ergibt, zuzüglich der nach diesem Zeitpunkt zurückgelegten Dienstzeit, der vorgesehenen regelmäßigen Vorrückungen und der allgemeinen Gehaltserhöhungen.“
  * § 129 Abs 2: „Anwartschaften auf Abfertigungen und Jubiläumszuwendungen von Arbeitnehmerinnen und Arbeitnehmern gemäß Abs. 1 werden von der Universität übernommen.“
* **§ 130 UG:**
  * § 130: „Die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität bestehenden Forderungen des Bundes aus dem Titel gewährter Vorschüsse sowie allfällige Rückersatzansprüche nach dem Amtshaftungsgesetz, BGBl. Nr. 20/1949, Organhaftpflichtgesetz, BGBl. Nr. 181/1967, oder Dienstnehmerhaftpflichtgesetz, BGBl. Nr. 80/1965, gegenüber Arbeitnehmerinnen und Arbeitnehmern der Universität, die aus einem Beamtendienstverhältnis in ein Arbeitsverhältnis zur Universität überwechseln oder aus einem Dienstverhältnis als Vertragsbedienstete oder Vertragsbediensteter in ein Arbeitsverhältnis zur Universität übergeführt werden, gehen mit dem Entstehen dieser Arbeitnehmerschaft auf die Universität über und sind von dieser dem Bund zu refundieren.“
* **§ 131 UG:**
  * § 131 Satz 1: „Beamtinnen oder Beamte, die in ein Arbeitsverhältnis zur Universität überwechseln, und Vertragsbedienstete, die in ein Arbeitsverhältnis zur Universität überführt werden, sind hinsichtlich der Nutzung von Dienst- oder Naturalwohnungen so zu behandeln, als ob sie Bundesbedienstete wären.“
  * § 131 Satz 2: „Dadurch wird kein Bestandsverhältnis an der Wohnung begründet, die Bestimmungen des § 80 des Beamten-Dienstrechtsgesetzes 1979, BGBl. Nr. 333, und der §§ 24a bis 24c des Gehaltsgesetzes 1956, BGBl. Nr. 54, finden weiterhin sinngemäß Anwendung.“
  * § 131 Satz 3: „Die Rechte des Dienstgebers im Sinne des § 80 des Beamten-Dienstrechtsgesetzes 1979 nimmt die Bundesministerin oder der Bundesminister wahr.“
* **§ 132 UG:**
  * § 132 Abs 1 Satz 1: „Hinsichtlich der Rechtsstellung der Wissenschaftlichen (Künstlerischen) Mitarbeiterinnen und Mitarbeiter (in Ausbildung) (§ 6 des Bundesgesetzes über die Abgeltung von wissenschaftlichen und künstlerischen Tätigkeiten an Universitäten und Universitäten der Künste, BGBl. Nr. 463/1974), die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität in einem Ausbildungsverhältnis zum Bund stehen, tritt nach dem Stichtag keine Änderung ein.“
  * § 132 Abs 1 Satz 2: „Sie gelten ab dem Stichtag als der Universität oder der Medizinischen Universität zugeordnet, welche die Nachfolgeeinrichtung der Universität oder der Medizinischen Fakultät ist, deren Aufgaben sie überwiegend besorgt haben.“
  * § 132 Abs 1 Satz 3: „Die Universität tritt in die Ausbildungsverpflichtung des Bundes ein.“
  * § 132 Abs 1 Satz 4: „Das Rechtsverhältnis endet aus den im § 6e des Bundesgesetzes über die Abgeltung von wissenschaftlichen und künstlerischen Tätigkeiten an Universitäten und Universitäten der Künste genannten Gründen oder durch Aufnahme in ein Arbeitsverhältnis zu einer Universität oder einer Medizinischen Universität.“
  * § 132 Abs 2: „Die §§ 6 bis 6g und 7 des Bundesgesetzes über die Abgeltung von wissenschaftlichen und künstlerischen Tätigkeiten an Universitäten und Universitäten der Künste, BGBl. Nr. 463/1974, sind auf die im Abs. 1 genannten Mitarbeiterinnen und Mitarbeiter bis zum Ablauf ihres Ausbildungsverhältnisses weiter anzuwenden.“
* **§ 133 UG:**
  * § 133 Abs 1 Satz 1: „Hinsichtlich des Rechtsverhältnisses von Personen, die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität in einem besonderen Rechtsverhältnis zum Bund (Tutoren gemäß § 1a, Studienassistenten und Demonstratoren gemäß § 1b, Lehrbeauftragte gemäß § 1 Abs. 2 und § 2 sowie Gastprofessorinnen und Gastprofessoren gemäß § 3 des Bundesgesetzes über die Abgeltung von wissenschaftlichen und künstlerischen Tätigkeiten an Universitäten und Universitäten der Künste) stehen, tritt nach dem Stichtag keine Änderung ein.“
  * § 133 Abs 1 Satz 2: „Sie gelten ab dem Stichtag als der Universität oder der Medizinischen Universität zugeordnet, welche die Nachfolgeeinrichtung der Universität oder Medizinischen Fakultät ist, deren Aufgaben sie überwiegend besorgt haben.“
  * § 133 Abs 1 Satz 3: „Das Rechtsverhältnis endet mit Zeitablauf.“
  * § 133 Abs 2: „Der Abschluss oder die Verlängerung eines solchen besonderen Rechtsverhältnisses zum Bund durch die Universität ist mit Wirksamkeit ab dem Stichtag unzulässig.“
  * § 133 Abs 3: „Die §§ 1, 1a, 1b, 2, 2a, 3 und 7 des Bundesgesetzes über die Abgeltung von wissenschaftlichen und künstlerischen Tätigkeiten an Universitäten und Universitäten der Künste sind auf die im Abs. 1 genannten Personen bis zum Ablauf ihres besonderen Rechtsverhältnisses weiter anzuwenden.“
* **§ 134 UG:**
  * § 134 Abs 1 Satz 1: „Angestellte, die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an der Universität in einem Arbeitsverhältnis zu einer teilrechtsfähigen Einrichtung der Universität stehen, werden mit dem folgenden Tag (Stichtag) Arbeitnehmerinnen oder Arbeitnehmer dieser Universität.“
  * § 134 Abs 1 Satz 2: „Ab diesem Zeitpunkt setzt die Universität als Arbeitgeberin die Rechte und Pflichten der teilrechtsfähigen Einrichtung der Universität fort.“
  * § 134 Abs 1 Satz 3: „Ein im Rahmen der Teilrechtsfähigkeit befristet abgeschlossenes Arbeitsverhältnis endet mit Zeitablauf.“
  * § 134 Abs 2 Satz 1: „Angestellte, die am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an einer Medizinischen Fakultät in einem Arbeitsverhältnis zu einer teilrechtsfähigen Einrichtung dieser Medizinischen Fakultät stehen, werden mit dem folgenden Tag (Stichtag) Arbeitnehmerinnen oder Arbeitnehmer der Medizinischen Universität, welche die Nachfolgeeinrichtung der Medizinischen Fakultät ist.“
  * § 134 Abs 2 Satz 2: „Ab diesem Zeitpunkt setzt die Medizinische Universität als Arbeitgeberin die Rechte und Pflichten der teilrechtsfähigen Einrichtung der Medizinischen Fakultät fort.“
  * § 134 Abs 2 Satz 3: „Ein im Rahmen der Teilrechtsfähigkeit befristet abgeschlossenes Arbeitsverhältnis endet mit Zeitablauf.“
  * § 134 Abs 3 Satz 1: „Angestellte, die in einem Arbeitsverhältnis zu einer teilrechtsfähigen Interuniversitären Einrichtung stehen, werden mit dem Tag des vollen Wirksamwerdens dieses Bundesgesetzes an jener Universität, welche die Nachfolgeeinrichtung dieser Interuniversitären Einrichtung ist, zu deren Arbeitnehmerinnen oder Arbeitnehmern.“
  * § 134 Abs 3 Satz 2: „Ab diesem Zeitpunkt setzt diese Universität als Arbeitgeberin die Rechte und Pflichten der teilrechtsfähigen Interuniversitären Einrichtung fort.“
  * § 134 Abs 3 Satz 3: „Ein im Rahmen der Teilrechtsfähigkeit befristet abgeschlossenes Arbeitsverhältnis endet mit Zeitablauf.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** Der Stichtag der Überleitung ist der 1. Jänner 2004. Die Zuweisung der Beamtinnen und Beamten (§ 125), die Stellung übergeleiteter Vertragsbediensteter (§ 126) und die Haftung des Bundes (§ 129) wirken für die Betroffenen bis heute, solange das Dienst- oder Arbeitsverhältnis besteht. Die Fristen nach § 125 Abs 8 und § 126 Abs 4 Satz 5, die Übertrittserklärung nach § 126 Abs 5 und 7 und § 128 sind zeitlich abgelaufen oder an alte Verträge gebunden; die Funktionen mit Tag rechnen sie dennoch für diese Tage.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz, VwGH und VfGH, zu §§ 125 bis 134 (Justiz mit den Abfragen ‚UG §‘ und ‚UG 2002 §‘, VwGH und VfGH mit ‚UniversitätsG 2002 §‘). Nur die Rechtssätze wurden gelesen. Treffer nur zu §§ 125, 126, 128, 132; zu §§ 127, 129, 130, 131, 133, 134 keine.

* § 125, VwGH 2012/12/0115 (`ECLI:AT:VWGH:2013:2012120115.X03`): »§ 125 Abs. 2 UniversitätsG 2002 regelt für die in einem aktiven Dienstverhältnis zum Bund stehenden Beamten, die am Tag vor dem vollen Wirksamwerden des UniversitätsG 2002 an der Universität im Planstellenbereich Universitäten oder Universitäten der Künste ernannt waren, die Zugehörigkeit zu einer Dienststelle« (Auszug; für Beamte im Ruhestand begründet die Bestimmung danach keine weitere Aktiv-Dienstbehörde).
* § 125, OGH **RS0085508** (`ECLI:AT:OGH0002:1988:RS0085508`): Besoldungsstreitigkeiten aus öffentlich-rechtlichen Dienstverhältnissen gehören in den Verwaltungsweg, nicht vor die Arbeitsgerichte; alte Rechtslage, nicht zu § 125 ergangen.
* § 126 Abs 4, OGH **RS0131987** (`ECLI:AT:OGH0002:2018:RS0131987`, 9ObA147/17h): »§ 126 Abs 4 UG 2002 ist dahin zu verstehen, dass nur jene Bestimmungen des VBG in der jeweils geltenden Fassung zum „Inhalt des Arbeitsvertrags“ erklärt werden, die auch Inhalt eines Individualvertrags sein können.«
* § 126 Abs 4, OGH **RS0127184** (`ECLI:AT:OGH0002:2011:RS0127184`, 8ObA68/10y): »Ein gemäß § 175a Abs 1 BDG iVm § 491 VBG auf die Universität übergeleitetes befristetes Arbeitsverhältnis wird gemäß § 126 Abs 4 UG unverändert von der Universität fortgesetzt und endet mit dem ursprünglich vereinbarten Endtermin.«
* § 128, OGH **RS0122698** (`ECLI:AT:OGH0002:2007:RS0122698`, 8ObA3/07k): »§ 128 UG 2002 ist teleologisch zu reduzieren und nur auf jene Arbeitnehmer anzuwenden, deren Rechtsverhältnisse auch vor dem 1.1.2004 dem VBG zu unterstellen gewesen wären.«
* § 125 Abs 12, VfGH 14. 6. 2017, G279/2016 (`ECLI:AT:VFGH:2017:G279.2016`): Antrag einer Universität auf Aufhebung zurückgewiesen. Die Entscheidung erging vor BGBl. I Nr. 52/2018, mit dem § 125 Abs 12 neu gefasst wurde (§ 143 Abs 57); heute sagt Satz 8, dass die Universität bestimmte Überweisungsbeträge leistet. Die Entscheidung beschreibt darum nicht die heutige Lage. § 125 Abs 14, VfGH 29. 6. 2011, G70/10 (`ECLI:AT:VFGH:2011:G70.2010`): Individualantrag zurückgewiesen. In beiden Fällen keine Sachentscheidung.

## Spannungen

## Befunde

**Annahmen:** Geld in Cent. ‚Innerhalb von‘ Jahren und Monaten: offen, ob ein Ende am freien Tag nach § 33 Abs 2 AVG weiterrückt. Der Kollektivvertrag für die neu eintretenden Arbeitnehmerinnen und Arbeitnehmer ist kein Gesetz und steht nicht im RIS; der Tag seines Wirksamwerdens ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 20002128/p125/abs1/satz1: Errichtung der Dienststelle (Organisation).
* @nicht-modelliert 20002128/p125/abs1/satz2: Unterstellung und Leitung der Dienststelle (Organisation).
* @nicht-modelliert 20002128/p125/abs1/satz3: Weisungsbindung ohne Voraussetzung.
* @nicht-modelliert 20002128/p125/abs1/satz4: Zuständigkeitssatz ohne Voraussetzung; das Verfahren richtet sich nach dem Dienstrechtsverfahrensgesetz.
* @nicht-modelliert 20002128/p125/abs1/satz5: Verweis auf das Dienstrechtsverfahrensgesetz 1984.
* @nicht-modelliert 20002128/p125/abs1/satz6: Zuständigkeit des Bundesverwaltungsgerichts ohne Voraussetzung; die Beschwerdefrist steht im VwGVG.
* @nicht-modelliert 20002128/p125/abs3: Fortdauer einer Dienstzuteilung bei Bedarf, ohne Maß.
* @nicht-modelliert 20002128/p125/abs4: Zuordnung an die Medizinischen Universitäten, mit dem Stichtag vollzogen; die Zuweisung selbst rechnet `zugewiesen`.
* @nicht-modelliert 20002128/p125/abs5: Zuordnung aus Interuniversitären Einrichtungen, vollzogen.
* @nicht-modelliert 20002128/p125/abs10/satz1: Beim Übertritt nach Abs 8 oder 9 zählt die Bundesdienstzeit für die zeitabhängigen
  Ansprüche; keine weitere Voraussetzung, eine Funktion gäbe nur die Eingabe zurück.
* @nicht-modelliert 20002128/p125/abs10/satz2: Übergang der bis zum Austritt entstandenen Forderungen des Bundes beim Begründen
  des Arbeitsverhältnisses nach Abs 8 oder 9, ohne weitere Voraussetzung.
* @nicht-modelliert 20002128/p125/abs11/satz1: Beim Übertritt gebührt keine Abfertigung nach § 26 oder § 54 Gehaltsgesetz 1956;
  ohne weitere Voraussetzung.
* @nicht-modelliert 20002128/p125/abs12/satz1: Ersatzpflicht der Universität gegenüber dem Bund, ohne Voraussetzung.
* @nicht-modelliert 20002128/p125/abs12/satz2: Ausgangswert von 31,8 vH; er hat sich mit § 22 Gehaltsgesetz 1956 geändert
  (Satz 5), darum ist der Prozentsatz in `deckungsbeitragCent` Eingabe.
* @nicht-modelliert 20002128/p125/abs12/satz3: Begriffsbestimmung der Aktivbezüge.
* @nicht-modelliert 20002128/p125/abs12/satz6: Überweisungspflicht zwischen Universität und Bund.
* @nicht-modelliert 20002128/p125/abs12/satz7: Fälligkeit am 10. des Monats zwischen Universität und Bund.
* @nicht-modelliert 20002128/p125/abs12/satz8: Überweisungsbeträge zwischen Universität und Bund.
* @nicht-modelliert 20002128/p125/abs12/satz9: Budgetmittel des Bundes.
* @nicht-modelliert 20002128/p125/abs13: Anwendungsbefehl für das ArbeitnehmerInnenschutzgesetz, dort gerechnet.
* @nicht-modelliert 20002128/p125/abs14/satz1: Dienstpflicht an gerichtsmedizinischen Einrichtungen ohne Maß.
* @nicht-modelliert 20002128/p125/abs14/satz2: Benennung der Auftraggeberin.
* @nicht-modelliert 20002128/p125/abs15/satz1: Erlaubnis (‚zulässig‘), § 160 BDG 1979 anzuwenden; dessen Inhalt ist nicht gerechnet.
* @nicht-modelliert 20002128/p126/abs2: Überleitung zur Medizinischen Universität, mit dem Stichtag vollzogen.
* @nicht-modelliert 20002128/p126/abs3: Überleitung aus Interuniversitären Einrichtungen, vollzogen.
* @nicht-modelliert 20002128/p126/abs6: Anwendung des § 52b VBG für übergeleitete Vertragsassistentinnen und Vertragsassistenten; diese Dienstverhältnisse sind längst verlängert oder beendet.
* @nicht-modelliert 20002128/p127/t1/satz1: Lehrlinge des Bundes am 31. Dezember 2003; die Lehrverhältnisse sind beendet.
* @nicht-modelliert 20002128/p127/t1/satz2: Eintritt in die Ausbildungsverpflichtung, mit den Lehrverhältnissen beendet.
* @nicht-modelliert 20002128/p128/t1/satz1: Vertragsbedienstetengesetz als Vertragsinhalt für Neuaufnahmen nur bis zum Kollektivvertrag, der längst gilt (zur Auslegung RS0122698).
* @nicht-modelliert 20002128/p128/t1/satz2: Verweis auf § 108a, dort gerechnet.
* @nicht-modelliert 20002128/p129/abs2: Die Universität übernimmt die Anwartschaften auf Abfertigungen und
  Jubiläumszuwendungen; das wirkt bis heute und hat keine weitere Voraussetzung.
* @nicht-modelliert 20002128/p130/t1: Übergang von Forderungen des Bundes mit dem Stichtag, vollzogen.
* @nicht-modelliert 20002128/p131/t1/satz3: Wahrnehmung der Dienstgeberrechte durch die Bundesministerin oder den Bundesminister (Zuständigkeit).
* @nicht-modelliert 20002128/p132/abs1/satz1: Unveränderte Rechtsstellung der Mitarbeiter in Ausbildung; diese Ausbildungsverhältnisse sind beendet.
* @nicht-modelliert 20002128/p132/abs1/satz2: Zuordnung zur Universität, vollzogen.
* @nicht-modelliert 20002128/p132/abs1/satz3: Eintritt in die Ausbildungsverpflichtung, mit den Verhältnissen beendet.
* @nicht-modelliert 20002128/p132/abs1/satz4: Ende der Ausbildungsverhältnisse; eingetreten.
* @nicht-modelliert 20002128/p132/abs2: Weiteranwendung bis zum Ende der Ausbildung; abgelaufen.
* @nicht-modelliert 20002128/p133/abs1/satz1: Besondere Rechtsverhältnisse zum Bund am 31. Dezember 2003; sie sind durch Zeitablauf beendet.
* @nicht-modelliert 20002128/p133/abs1/satz2: Zuordnung, vollzogen.
* @nicht-modelliert 20002128/p133/abs1/satz3: Ende durch Zeitablauf, eingetreten.
* @nicht-modelliert 20002128/p133/abs2: Verbot seit 2004, solche Rechtsverhältnisse abzuschließen; eine Funktion gäbe nur den Tag zurück.
* @nicht-modelliert 20002128/p133/abs3: Weiteranwendung bis zum Ablauf; abgelaufen.
* @nicht-modelliert 20002128/p134/abs1/satz1: Überleitung der Angestellten der Teilrechtsfähigkeit, vollzogen.
* @nicht-modelliert 20002128/p134/abs1/satz2: Die Universität setzt die Rechte und Pflichten seit 2004 fort, für fortbestehende
  Verhältnisse bis heute; keine weitere Voraussetzung.
* @nicht-modelliert 20002128/p134/abs1/satz3: Befristetes Verhältnis endet mit Zeitablauf; keine Voraussetzung.
* @nicht-modelliert 20002128/p134/abs2/satz1: Überleitung zur Medizinischen Universität, vollzogen.
* @nicht-modelliert 20002128/p134/abs2/satz2: Wie Abs 1 Satz 2, für die Medizinische Universität.
* @nicht-modelliert 20002128/p134/abs2/satz3: Ende mit Zeitablauf, keine Voraussetzung.
* @nicht-modelliert 20002128/p134/abs3/satz1: Überleitung aus Interuniversitären Einrichtungen, vollzogen.
* @nicht-modelliert 20002128/p134/abs3/satz2: Wie Abs 1 Satz 2, für die Nachfolgeuniversität der Interuniversitären Einrichtung.
* @nicht-modelliert 20002128/p134/abs3/satz3: Ende mit Zeitablauf, keine Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 125 bis 131 UG: Beamte beim Amt der Universität, Übertritt und Abfertigung, übergeleitete Vertragsbedienstete, Haftung des Bundes, Dienstwohnungen, RS0131987 | `uni_ueberleitung_beamte`, `uni_ueberleitung_vertragsbedienstete`

set_option autoImplicit false

namespace AustrianLawLean.UG.Personalueberleitung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Der Stichtag der Überleitung (Tag nach dem vollen Wirksamwerden, § 143 Abs 2). -/
def stichtag : Datum := ⟨2004, 1, 1⟩

/-! ## Beamtinnen und Beamte -/

/-- § 125 Abs 2: Gehört die Beamtin oder der Beamte dem Amt der Universität an und ist ihr zur dauernden Dienstleistung
    zugewiesen? Ja für die am 31. Dezember 2003 an der Universität im Planstellenbereich Universitäten oder Universitäten der
    Künste Ernannten, für die Dauer des Dienststands und solange sie nicht zu einer anderen Bundesdienststelle versetzt sind.
    Für andere sagt der Satz nichts.
    * @key 20002128/p125/abs2 -/
def zugewiesen (amVortagErnannt imDienststand versetzt : Bool) : Wertung :=
  if amVortagErnannt && imDienststand && !versetzt then .ja else .offen

/-- § 125 Abs 6: Ist die zugewiesene Beamtin oder der Beamte den Arbeitnehmerinnen und Arbeitnehmern mit unbefristetem
    Arbeitsverhältnis organisationsrechtlich gleichgestellt? Ja, wenn das Bundesdienstverhältnis definitiv ist.
    * @key 20002128/p125/abs6 -/
def unbefristetGleichgestellt (zugewiesenNachAbs2bis5 definitiv : Bool) : Wertung :=
  if zugewiesenNachAbs2bis5 && definitiv then .ja else .offen

/-- § 125 Abs 7: Darf die Beamtin oder der Beamte in einer Gesellschaft verwendet werden, an der die Universität mehrheitlich
    beteiligt ist? Ja, wenn dabei Art 17 und 17a StGG (Freiheit von Wissenschaft und Kunst) beachtet sind.
    * @key 20002128/p125/abs7 -/
def verwendungInGesellschaft (nachAbs2bis5 universitaetMehrheitlich : Bool) (art17Beachtet : Wertung) : Wertung :=
  if nachAbs2bis5 && universitaetMehrheitlich && art17Beachtet == .ja then .ja else .offen

/-- § 125 Abs 8 und 9: Ausgangstag der Dreijahresfrist. -/
inductive Uebertrittsfall where
  /-- Am Stichtag definitiv (Abs 8): ab dem Stichtag. -/
  | definitivAmStichtag
  /-- Am Stichtag provisorisch (Abs 9): ab der Definitivstellung. -/
  | provisorisch (definitivstellung : Datum)
  /-- Keine zugewiesene Beamtin, kein zugewiesener Beamter nach Abs 2, 4 oder 5. -/
  | andere

/-- § 125 Abs 8 und 9: Besteht Anspruch auf Aufnahme in ein Arbeitsverhältnis zur Universität, wenn der Austritt aus dem
    Bundesdienst am Tag `austritt` erklärt wird? Ja, wenn er innerhalb von drei Jahren ab dem Stichtag (Abs 8) oder ab der
    Definitivstellung (Abs 9) erklärt wird; nach der Frist nein. Wer am Stichtag provisorisch war, wird erst danach definitiv;
    eine Definitivstellung bis zum Stichtag ergibt `offen`. Für Abs 8 war die Frist Anfang 2007 vorbei.
    * @key 20002128/p125/abs8
    * @key 20002128/p125/abs9 -/
def uebernahmeanspruch (fall : Uebertrittsfall) (austritt : Datum) : Wertung :=
  match fall with
  | .definitivAmStichtag =>
      if austritt.lt stichtag then .offen else rechtzeitigMitOderOhneVerschiebung (stichtag.plusJahre 3) austritt
  | .provisorisch d =>
      if d.le stichtag || austritt.lt d then .offen else rechtzeitigMitOderOhneVerschiebung (d.plusJahre 3) austritt
  | .andere => .offen

/-- § 125 Abs 11 Satz 2: Muss eine Abfertigung nach § 26 Abs 3 Gehaltsgesetz 1956 an die Universität erstattet werden? Ja,
    wenn die Beamtin oder der Beamte nach § 21 BDG 1979 in Verbindung mit § 26 Abs 3 ausgetreten ist, die Abfertigung erhalten
    hat und innerhalb von sechs Monaten nach Ende des Dienstverhältnisses in ein Arbeitsverhältnis zur Universität aufgenommen
    wird.
    * @key 20002128/p125/abs11/satz2 -/
def abfertigungErstatten (ausgetretenNach26Abs3 erhalten : Bool) (ende aufnahme : Datum) : Wertung :=
  if !(ausgetretenNach26Abs3 && erhalten) then .offen
  else if aufnahme.lt ende then .offen else rechtzeitigMitOderOhneVerschiebung (ende.plusMonate 6) aufnahme

/-- § 125 Abs 12 Satz 4 und 5: Was schuldet die Universität als Deckungsbeitrag zum Pensionsaufwand? Der Prozentsatz der
    Aktivbezüge, abzüglich der einbehaltenen Pensionsbeiträge. Ausgangswert ist 31,8 vH (Satz 2); Änderungen des
    Pensionsbeitrags nach § 22 Gehaltsgesetz 1956 ändern ihn im gleichen Ausmaß (Satz 5). Der Beitrag hat sich seit 2004
    geändert (§ 22 Abs 1a, je nach Geburtsjahr); um wie viel sich der Prozentsatz damit geändert hat, ist nicht bestimmt, er
    ist darum Eingabe in Hundertstel Prozent (3180 = 31,8 vH). Ergebnis in Cent, auf ganze Cent abgerundet (Lesart).
    * @key 20002128/p125/abs12/satz4
    * @key 20002128/p125/abs12/satz5 -/
def deckungsbeitragCent (prozentsatzHundertstel aktivbezuegeCent einbehaltenCent : Nat) : Nat :=
  aktivbezuegeCent * prozentsatzHundertstel / 10000 - einbehaltenCent

/-- § 125 Abs 15 Satz 2: Wird eine Freistellung unter Beibehaltung der Bezüge gewährt, gelten nur die den fortgezahlten Bezug
    übersteigenden Leistungen aus dem Arbeitsverhältnis als Entgelt. Ergebnis in Cent.
    * @key 20002128/p125/abs15/satz2 -/
def entgeltBeiFreistellungCent (gebuehrendCent fortgezahlterBezugCent : Nat) : Nat := gebuehrendCent - fortgezahlterBezugCent

/-! ## Vertragsbedienstete -/

/-- Wer am 31. Dezember 2003 an der Universität zu Lasten einer Planstelle der Universitäten beschäftigt war. -/
structure Vertragsbedienstete where
  /-- Stand am 31. Dezember 2003 in einem vertraglichen Dienstverhältnis zum Bund an der Universität. -/
  amVortagVertraglich : Bool
  /-- Unterlag am Stichtag dem Vertragsbedienstetengesetz 1948. -/
  unterlagVbg : Bool

/-- § 126 Abs 1 und Abs 4 Satz 1 und 2: Ist das Arbeitsverhältnis mit unveränderter Befristung auf die Universität
    übergegangen, die die Rechte und Pflichten des Bundes fortsetzt? Ja, für die am 31. Dezember 2003 vertraglich Beschäftigten.
    * @key 20002128/p126/abs1
    * @key 20002128/p126/abs4/satz1
    * @key 20002128/p126/abs4/satz2 -/
def befristungUndRechteUnveraendert (v : Vertragsbedienstete) : Wertung := if v.amVortagVertraglich then .ja else .offen

/-- § 126 Abs 4 Satz 3 und RS0131987: Gilt eine Bestimmung des Vertragsbedienstetengesetzes als Inhalt des Arbeitsvertrags?
    Bei Personen, die ihm am Stichtag unterlagen, nur Bestimmungen, die auch in einem Einzelvertrag stehen können.
    * @key 20002128/p126/abs4/satz3 -/
def vbgAlsVertragsinhalt (v : Vertragsbedienstete) (einzelvertragsfaehig : Wertung) : Wertung :=
  if v.amVortagVertraglich && v.unterlagVbg then einzelvertragsfaehig else .offen

/-- § 126 Abs 4 Satz 4: Kann mit einer übergeleiteten Person ein Sondervertrag nach § 36 VBG geschlossen werden? Nein.
    * @key 20002128/p126/abs4/satz4 -/
def sondervertragZulaessig (v : Vertragsbedienstete) : Wertung := if v.amVortagVertraglich then .nein else .offen

/-- § 126 Abs 4 Satz 5: Ist eine Kündigung aus einem Grund des § 32 Abs 4 VBG am Tag `tag` zulässig? Innerhalb von zwei
    Jahren ab dem Stichtag nein; davor und danach sagt der Satz nichts.
    * @key 20002128/p126/abs4/satz5 -/
def kuendigungNach32Abs4 (v : Vertragsbedienstete) (tag : Datum) : Wertung :=
  if v.amVortagVertraglich && stichtag.le tag && rechtzeitigMitOderOhneVerschiebung (stichtag.plusJahre 2).vortag tag == .ja
  then .nein else .offen

/-- Wer den Übertritt in den Kollektivvertrag erklärt. -/
inductive Uebertretende where
  /-- Arbeitnehmerin oder Arbeitnehmer nach § 126 Abs 1 bis 3 (übergeleitete Vertragsbedienstete; nach Abs 3 auch, wer
      erst nach dem Inkrafttreten einer Interuniversitären Einrichtung zugeordnet wurde). -/
  | abs1bis3
  /-- Vertragsassistentin oder Vertragsassistent nach Abs 6 (Dienstverhältnis nach § 52a VBG), mit dem Tag der Verlängerung
      auf unbestimmte Zeit nach § 52b VBG, wenn sie erfolgt ist. -/
  | abs6 (verlaengerung : Option Datum)
  /-- Alle anderen, etwa seit 2004 neu Eingestellte. -/
  | andere

/-- § 126 Abs 5 und 7: Kann die Bereitschaft zum Übertritt in den Kollektivvertrag am Tag `erklaert` erklärt werden?
    Innerhalb von drei Jahren ab dem Wirksamwerden des Kollektivvertrags (Eingabe), bei Vertragsassistentinnen und
    Vertragsassistenten (Abs 7) frühestens nach der Verlängerung auf unbestimmte Zeit. Ist sie nicht erfolgt, `nein`; nach
    der Frist `nein`. Für andere Personen sagen die Sätze nichts.
    * @key 20002128/p126/abs5/satz1
    * @key 20002128/p126/abs7/satz1 -/
def uebertrittErklaerbar (wer : Uebertretende) (kvWirksam erklaert : Datum) : Wertung :=
  if erklaert.lt kvWirksam then .offen
  else match wer with
    | .andere => .offen
    | .abs1bis3 => rechtzeitigMitOderOhneVerschiebung (kvWirksam.plusJahre 3) erklaert
    | .abs6 none => .nein
    | .abs6 (some v) =>
        if erklaert.lt v then .nein else rechtzeitigMitOderOhneVerschiebung (kvWirksam.plusJahre 3) erklaert

/-- § 126 Abs 5 Satz 2 und Abs 7 Satz 2: Ab wann wird der Arbeitsvertrag angepasst? Mit dem auf die Erklärung folgenden
    Monatsersten.
    * @key 20002128/p126/abs5/satz2
    * @key 20002128/p126/abs7/satz2 -/
def anpassungWirksamAb (erklaerung : Datum) : Datum :=
  if erklaerung.monat == 12 then ⟨erklaerung.jahr + 1, 1, 1⟩ else ⟨erklaerung.jahr, erklaerung.monat + 1, 1⟩

/-- § 126 Abs 8: Gebührt aus Anlass des Ausscheidens aus dem Bundesdienst oder des Übertritts eine Abfertigung nach § 35
    VBG? Nein (Satz 1).
    * @key 20002128/p126/abs8 -/
def abfertigungNach35Vbg (ueberleitungNachAbs1bis3OderUebertrittNachAbs5oder7 : Bool) : Wertung :=
  if ueberleitungNachAbs1bis3OderUebertrittNachAbs5oder7 then .nein else .offen

/-- § 126 Abs 8 Satz 2: Zählt die im Bundesdienstverhältnis zurückgelegte Dienstzeit für die zeitabhängigen Rechte? Ja, beim
    Ausscheiden nach Abs 1 bis 3 und beim Übertritt nach Abs 5 oder 7. Für andere sagt der Satz nichts.
    * @key 20002128/p126/abs8 -/
def bundesdienstzeitNachAbs8 (ausgeschiedenNachAbs1bis3 uebergetretenNachAbs5oder7 : Bool) : Wertung :=
  if ausgeschiedenNachAbs1bis3 || uebergetretenNachAbs5oder7 then .ja else .offen

/-! ## Haftung des Bundes und Dienstwohnungen -/

/-- § 129 Abs 1: Haftet der Bund wie ein Ausfallsbürge (§ 1356 ABGB) für die bezugsrechtlichen Ansprüche? Ja für
    übergetretene Beamtinnen und Beamte, übergeführte Vertragsbedienstete und Lehrlinge, wenn die Voraussetzungen der
    Ausfallsbürgschaft (Eingabe) vorliegen.
    * @key 20002128/p129/abs1/satz1 -/
def bundHaftet (uebergefuehrt : Bool) (ausfallsbuergschaftsfall : Wertung) : Wertung :=
  if uebergefuehrt then ausfallsbuergschaftsfall else .offen

/-- § 129 Abs 1 Satz 2: Höchstens wie viel Cent? Der Anspruch, begrenzt mit dem Betrag, der sich aus der Stellung am Tag vor
    dem Ausscheiden samt Dienstzeit, Vorrückungen und allgemeinen Gehaltserhöhungen ergibt (Eingabe `grenzeCent`).
    * @key 20002128/p129/abs1/satz2 -/
def haftungsbetragCent (anspruchCent grenzeCent : Nat) : Nat := min anspruchCent grenzeCent

/-- § 131 Satz 1 und 2: Entsteht durch die Weiternutzung der Dienst- oder Naturalwohnung ein Bestandsverhältnis? Nein, für
    Beamtinnen und Beamte, die übergewechselt sind, und für übergeführte Vertragsbedienstete; § 80 BDG 1979 und §§ 24a bis
    24c Gehaltsgesetz 1956 gelten sinngemäß.
    * @key 20002128/p131/t1/satz1
    * @key 20002128/p131/t1/satz2 -/
def bestandverhaeltnisAnDienstwohnung (uebergewechseltOderUebergefuehrt nutztDienstOderNaturalwohnung : Bool) : Wertung :=
  if uebergewechseltOderUebergefuehrt && nutztDienstOderNaturalwohnung then .nein else .offen

/-- **Beamtinnen und Beamte.** -/
theorem uni_ueberleitung_beamte :
    zugewiesen true true false = .ja ∧ zugewiesen true true true = .offen ∧ zugewiesen true false false = .offen ∧
    zugewiesen false true false = .offen ∧ unbefristetGleichgestellt true true = .ja ∧
    unbefristetGleichgestellt true false = .offen ∧ unbefristetGleichgestellt false true = .offen ∧
    verwendungInGesellschaft true true .ja = .ja ∧ verwendungInGesellschaft true true .offen = .offen ∧
    verwendungInGesellschaft true false .ja = .offen ∧ verwendungInGesellschaft false true .ja = .offen ∧
    uebernahmeanspruch .definitivAmStichtag ⟨2004, 1, 1⟩ = .ja ∧ uebernahmeanspruch .definitivAmStichtag ⟨2003, 12, 31⟩ = .offen ∧
    uebernahmeanspruch .definitivAmStichtag ⟨2007, 1, 1⟩ = .ja ∧ uebernahmeanspruch .definitivAmStichtag ⟨2007, 1, 3⟩ = .nein ∧
    uebernahmeanspruch (.provisorisch ⟨2008, 3, 3⟩) ⟨2011, 3, 3⟩ = .ja ∧
    uebernahmeanspruch (.provisorisch ⟨2008, 3, 3⟩) ⟨2011, 3, 4⟩ = .nein ∧
    uebernahmeanspruch (.provisorisch ⟨2008, 3, 3⟩) ⟨2008, 3, 2⟩ = .offen ∧ uebernahmeanspruch .andere ⟨2004, 1, 1⟩ = .offen ∧
    uebernahmeanspruch (.provisorisch ⟨2004, 1, 1⟩) ⟨2004, 2, 1⟩ = .offen ∧
    uebernahmeanspruch (.provisorisch ⟨2003, 5, 1⟩) ⟨2004, 2, 1⟩ = .offen ∧
    uebernahmeanspruch (.provisorisch ⟨2004, 1, 2⟩) ⟨2004, 2, 1⟩ = .ja ∧ abfertigungErstatten true true ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    abfertigungErstatten true true ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧ abfertigungErstatten true true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    abfertigungErstatten true false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .offen ∧ abfertigungErstatten false true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .offen ∧
    deckungsbeitragCent 3180 1000000 0 = 318000 ∧ deckungsbeitragCent 3180 1000000 100000 = 218000 ∧
    deckungsbeitragCent 3180 1000001 0 = 318000 ∧ deckungsbeitragCent 3000 1000000 0 = 300000 ∧
    deckungsbeitragCent 3180 100 1000 = 0 ∧
    entgeltBeiFreistellungCent 500000 300000 = 200000 ∧ entgeltBeiFreistellungCent 300000 500000 = 0 := by decide +kernel

/-- **Vertragsbedienstete, Haftung, Wohnung.** -/
theorem uni_ueberleitung_vertragsbedienstete :
    befristungUndRechteUnveraendert ⟨true, true⟩ = .ja ∧ befristungUndRechteUnveraendert ⟨false, true⟩ = .offen ∧
    vbgAlsVertragsinhalt ⟨true, true⟩ .ja = .ja ∧ vbgAlsVertragsinhalt ⟨true, true⟩ .nein = .nein ∧
    vbgAlsVertragsinhalt ⟨true, false⟩ .ja = .offen ∧ vbgAlsVertragsinhalt ⟨false, true⟩ .ja = .offen ∧
    sondervertragZulaessig ⟨true, true⟩ = .nein ∧ sondervertragZulaessig ⟨false, false⟩ = .offen ∧
    kuendigungNach32Abs4 ⟨true, true⟩ ⟨2004, 1, 1⟩ = .nein ∧ kuendigungNach32Abs4 ⟨true, true⟩ ⟨2005, 12, 30⟩ = .nein ∧
    kuendigungNach32Abs4 ⟨true, true⟩ ⟨2003, 12, 31⟩ = .offen ∧ kuendigungNach32Abs4 ⟨true, true⟩ ⟨2006, 1, 10⟩ = .offen ∧
    kuendigungNach32Abs4 ⟨false, true⟩ ⟨2004, 1, 1⟩ = .offen ∧
    uebertrittErklaerbar .abs1bis3 ⟨2009, 10, 1⟩ ⟨2012, 10, 1⟩ = .ja ∧ uebertrittErklaerbar .abs1bis3 ⟨2009, 10, 1⟩ ⟨2012, 10, 3⟩ = .nein ∧
    uebertrittErklaerbar .abs1bis3 ⟨2009, 10, 1⟩ ⟨2009, 9, 30⟩ = .offen ∧
    uebertrittErklaerbar .andere ⟨2009, 10, 1⟩ ⟨2010, 1, 5⟩ = .offen ∧
    uebertrittErklaerbar (.abs6 none) ⟨2009, 10, 1⟩ ⟨2010, 1, 5⟩ = .nein ∧
    uebertrittErklaerbar (.abs6 (some ⟨2010, 1, 6⟩)) ⟨2009, 10, 1⟩ ⟨2010, 1, 5⟩ = .nein ∧
    uebertrittErklaerbar (.abs6 (some ⟨2010, 1, 6⟩)) ⟨2009, 10, 1⟩ ⟨2010, 1, 6⟩ = .ja ∧
    uebertrittErklaerbar (.abs6 (some ⟨2010, 1, 6⟩)) ⟨2009, 10, 1⟩ ⟨2012, 10, 3⟩ = .nein ∧
    uebertrittErklaerbar (.abs6 (some ⟨2010, 1, 6⟩)) ⟨2009, 10, 1⟩ ⟨2012, 10, 1⟩ = .ja ∧
    bundesdienstzeitNachAbs8 true false = .ja ∧ bundesdienstzeitNachAbs8 false true = .ja ∧
    bundesdienstzeitNachAbs8 false false = .offen ∧
    anpassungWirksamAb ⟨2027, 3, 15⟩ = ⟨2027, 4, 1⟩ ∧ anpassungWirksamAb ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ ∧
    abfertigungNach35Vbg true = .nein ∧ abfertigungNach35Vbg false = .offen ∧
    bundHaftet true .ja = .ja ∧ bundHaftet true .nein = .nein ∧ bundHaftet false .ja = .offen ∧
    haftungsbetragCent 500 300 = 300 ∧ haftungsbetragCent 200 300 = 200 ∧
    bestandverhaeltnisAnDienstwohnung true true = .nein ∧ bestandverhaeltnisAnDienstwohnung false true = .offen ∧
    bestandverhaeltnisAnDienstwohnung true false = .offen := by decide +kernel

end AustrianLawLean.UG.Personalueberleitung
