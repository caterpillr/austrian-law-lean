import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Notare: Vermittlung, Exekutionstitel, Liste für Vorsorgevollmachten, Auflösung der Kammer (§§ 134, 134a, 139, 140, 140a NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 134 (`NOR40203013`) seit 25. Mai 2018, § 134a (`NOR40192902`) seit 1. Jänner 2018, § 139 (`NOR40015799`), § 140 (`NOR40114727`) seit 1. Jänner 2010, § 140a (`NOR40280250`) seit 1. August 2026.
Die Funktionen zu §§ 134, 134a und 139 antworten ab 25. Mai 2018, die zu § 140a ab 1. August 2026; davor `none`. Von den Aufgabenkatalogen ist nur gerechnet, was an Voraussetzungen hängt; die übrigen Aufgaben
sind als Rahmen benannt.

Zitate:
* **§ 134 NO:**
  * § 134 Abs 1 Satz 1: „Der Notariatskammer obliegt die Wahrung der Ehre und Würde des Standes und die Vertretung der Standesinteressen.“
  * § 134 Abs 1 Satz 2: „Die Notariatskammer hat die ihr nach diesem Bundesgesetz zukommenden Aufgaben im eigenen Wirkungsbereich zu besorgen.“
  * § 134 Abs 1 Satz 3: „Dem Bundesminister für Justiz kommt ein Aufsichtsrecht (§ 153 NO) zu, in dessen Rahmen ihm die Notariatskammer die zur Wahrnehmung der Aufsicht erforderlichen Auskünfte zu erteilen hat.“
  * § 134 Abs 2 Satz 1: „Zu ihrem Wirkungskreis gehören:“
  * § 134 Abs 2 Z 1: „die Ausstellung der Ausweiskarten für die elektronische Beurkundungssignatur und die elektronische Notarsignatur (amtliche Lichtbildausweise), die Überwachung der Rückstellungspflichten in Ansehung der Ausweiskarten, die Aufsicht über das Benehmen und die Geschäftsführung der Notare und der Notariatskandidaten ihres Sprengels sowie die Mitwirkung bei der Führung der Verzeichnisse der Notare und Notariatskandidaten ihres Sprengels; diese Verzeichnisse enthalten Namen, Amtsstellen, Adressen und Informationen zur Erreichbarkeit; die Einrichtung und Führung dieser Verzeichnisse kann in gebundenen Büchern oder mittels automationsunterstützter Datenverarbeitung erfolgen; Näheres, insbesondere zur Gestaltung der Verzeichnisse, wird durch Verordnung geregelt;“
  * § 134 Abs 2 Z 2: „die Handhabung der Disziplin über Notare und Notariatskandidaten;“
  * § 134 Abs 2 Z 3: „die Vermittlung bei Meinungsverschiedenheiten und Streitigkeiten zwischen Notaren oder zwischen Notariatskandidaten oder zwischen Notaren und Kandidaten ihres Sprengels in Beziehung auf die Ausübung ihres Berufes oder auf das Dienstverhältnis;“
  * § 134 Abs 2 Z 4: „das vermittelnde Einschreiten, wenn zwischen Notaren ihres Sprengels und Parteien Meinungsverschiedenheiten oder Streitigkeiten in Ansehung oder Amtsführung oder der vom Notar angesprochenen Gebühren sich ergeben; von der Kammer beurkundete Vergleiche über Gebührenansprüche des Notars sind Exekutionstitel im Sinne des § 1 der Exekutionsordnung;“
  * § 134 Abs 2 Z 5: „die Entscheidung über Beschwerden in den im Gesetze bezeichneten Fällen;“
  * § 134 Abs 2 Z 6: „die Entscheidung über die Eintragung in das Verzeichnis der Notariatskandidaten und die Bestätigung (Ausstellung) der Zeugnisse über die Praxis der Notariatskandidaten;“
  * § 134 Abs 2 Z 7: „die Erstattung von Anträgen und Gutachten in Gesetzgebungsfragen, über Änderungen in der Organisation des Notariates sowie über Verminderung oder Vermehrung von Notarstellen, über die Verlegung der Amtssitze der Notare, über Änderungen im Gebührentarif u. dgl.;“
  * § 134 Abs 2 Z 7a: „die Befugnis, Ansprüche auf Unterlassung wettbewerbswidrigen Verhaltens (insbesondere nach § 14 UWG) im Interesse der Notare ihres Sprengels vor den Gerichten geltend zu machen;“
  * § 134 Abs 2 Z 8: „die Mitwirkung bei der Besetzung von Notarstellen, die Abgabe von Gutachten über Fähigkeit und Verwendung von Notaren und Notariatskandidaten;“
  * § 134 Abs 2 Z 9: „die Besorgung der wirtschaftlichen Angelegenheiten, die Vorschreibung, Einhebung und Eintreibung der Kammerbeiträge (§ 125 Abs. 4 Z 2) und der Beiträge nach § 125 Abs. 4 Z 7 sowie die Einbringung der Geldbußen und Kostenersätze (§ 184), nötigenfalls durch Zwangsvollstreckung; Rückstandsausweise (§ 125a Abs. 2 Z 6) und rechtskräftige Beschlüsse der Kammer über die an die Kammer zu leistenden Beiträge, Geldbußen und Ersätze sind Exekutionstitel im Sinn des § 1 der Exekutionsordnung;“
  * § 134 Abs 2 Z 10: „die Einberufung des Notariatskollegiums und seiner Gruppen (§ 126, Absatz 1 und 2);“
  * § 134 Abs 2 Z 11: „die Wahl der Richter aus dem Notarenstand für die Disziplinargerichte sowie der Prüfungskommissäre;“
  * § 134 Abs 2 Z 12: „die Wahl der Vertreter zum Delegiertentag (§ 141a);“
  * § 134 Abs 2 Z 13: „die Entscheidung über die Teilnahme der Kandidaten am Notariatskollegium (§ 124) und über ihre Wählbarkeit (§ 130, Absatz 1);“
  * § 134 Abs 2 Z 14: „die Vorbereitung von Kollektivverträgen;“
  * § 134 Abs 2 Z 15: „die Durchführung und die Anerkennung der für Notariatskandidaten verbindlichen Ausbildungsveranstaltungen gemäß den von der Österreichischen Notariatskammer erlassenen Richtlinien (§ 140a Abs. 2 Z 8);“
  * § 134 Abs 2 Z 15a: „die Förderung der wirtschaftlichen Interessen des Notariats, seiner Standesmitglieder und ehemaligen Standesmitglieder,“
  * § 134 Abs 2 Z 16: „die Führung einer Liste von zur Übernahme von Vorsorgevollmachten und gerichtlichen Erwachsenenvertretungen besonders geeigneten Notaren.“
  * § 134 Abs 3 Satz 1: „Die von der Notariatskammer gegen Kostenersatz auszustellenden Ausweiskarten müssen amtliche Lichtbildausweise im Sinn des § 36b Abs. 2 sein und sind mit qualifizierten Zertifikaten für die elektronische Beurkundungssignatur beziehungsweise über Antrag auch für die elektronische Notarsignatur zu versehen.“
  * § 134 Abs 3 Satz 2: „Ob für die Signaturerstellungsdaten und die qualifizierten Zertifikate für die elektronische Beurkundungssignatur und die elektronische Notarsignatur eine oder zwei Ausweiskarten auszustellen sind, ist in den Richtlinien nach § 140a Z 12 festzulegen.“
  * § 134 Abs 4: „Die Notariatskammer ist ermächtigt, personenbezogene Daten der Mitglieder des jeweiligen Notariatskollegiums sowie sonstiger Dritter zu verarbeiten (Art. 4 Z 2 DSGVO), soweit dies zur Erfüllung der gesetzlichen Aufgaben der Notariatskammer notwendig ist.“
* **§ 134a NO:**
  * § 134a Abs 1 Satz 1: „Erachtet sich ein Notar als zur Übernahme von Vorsorgevollmachten und gerichtlichen Erwachsenenvertretungen besonders geeignet, kann er sich in die Liste nach § 134 Abs. 2 Z 16 eintragen lassen.“
  * § 134a Abs 1 Satz 2: „Voraussetzung dafür ist, dass er“
  * § 134a Abs 1 Z 1: „oder zumindest ein Mitarbeiter über langjährige Erfahrung im Umgang mit Personen, die aufgrund einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung in ihrer Entscheidungsfähigkeit eingeschränkt sind, verfügt,“
  * § 134a Abs 1 Z 2: „über eine professionelle, an den Erfordernissen eines zeitgemäßen Qualitätsmanagements ausgerichtete Organisation, eine ausreichende Anzahl von Mitarbeitern und eine entsprechende Infrastruktur für diesen Aufgabenbereich verfügt,“
  * § 134a Abs 1 Z 3: „dafür Sorge trägt, dass die ihm übertragenen Aufgaben entsprechend den gesetzlichen Vorschriften und den allgemein anerkannten fachlichen Standards zum Wohl der vertretenen Person wahrgenommen werden,“
  * § 134a Abs 1 Z 4: „zur vertretenen Person ausreichend Kontakt halten kann, um über deren Wünsche, Bedürfnisse und Lebensverhältnisse informiert zu sein,“
  * § 134a Abs 1 Z 5: „eine Schulung über den Umgang mit Personen, die aufgrund einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung in ihrer Entscheidungsfähigkeit eingeschränkt sind, besucht hat und“
  * § 134a Abs 1 Z 6: „gewährleistet, dass seine Mitarbeiter spezifisch fachlich aus- und fortgebildet sowie bei der Erfüllung der Aufgaben entsprechend angeleitet und beaufsichtigt werden.“
  * § 134a Abs 2: „Die von den Notariatskammern nach § 134 Abs. 2 Z 16 zu führenden Listen sind auf der Website der Österreichischen Notariatskammer allgemein zugänglich bereitzustellen.“
  * § 134a Abs 3: „Der Notar hat der Notariatskammer jährlich – jeweils am Stichtag seiner erstmaligen Eintragung in der Liste – die Anzahl der von ihm ausgeübten Vorsorgevollmachten und Erwachsenenvertretungen bekanntzugeben.“
* **§ 139 NO:**
  * § 139 Abs 1: „Kammermitglieder, die ihre Pflichten vernachlässigen, können durch Erkenntnis des Disziplinargerichts, das in sinngemäßer Anwendung der Bestimmungen über das Disziplinarverfahren zu fällen ist, aus der Kammer ausgeschlossen werden.“
  * § 139 Abs 2 Satz 1: „Das Bundesministerium für Justiz kann eine Kammer aus einem wichtigen Grund auflösen; ein solcher Grund liegt insbesondere dann vor, wenn die Besetzung der Stellen der Kammermitglieder aus dem Notarenstand sich als undurchführbar erweist.“
  * § 139 Abs 2 Satz 2: „Durch die Auflösung der Kammer erlöschen die Mandate.“
  * § 139 Abs 3 Satz 1: „Die Geschäfte werden bis zum Amtsantritt der neuen Kammer durch einen vom Bundesministerium für Justiz zugleich mit der Auflösung der Kammer zu bestellenden Notar besorgt.“
  * § 139 Abs 3 Satz 2: „Dieser hat binnen zwei Monaten nach seiner Bestellung die Neuwahl der Kammer anzuordnen, die unter seinem Vorsitz stattfindet.“
* **§ 140 NO:**
  * § 140 Abs 1 Satz 1: „Die Österreichische Notariatskammer setzt sich aus den Notariatskammern Österreichs zusammen (Art. 120a Abs. 1 B-VG).“
  * § 140 Abs 1 Satz 2: „Sie ist eine Körperschaft öffentlichen Rechtes und hat ihren Sitz in Wien.“
  * § 140 Abs 1 Satz 3: „Ihr Wirkungsbereich erstreckt sich auf das gesamte Bundesgebiet.“
  * § 140 Abs 2: „Die Österreichische Notariatskammer ist berechtigt, das Staatswappen zu führen; ihr Amtssiegel hat das Staatswappen und die Umschrift … Österreichische Notariatskammer … zu enthalten.“
* **§ 140a NO:**
  * § 140a Abs 1 Satz 1: „Die Österreichische Notariatskammer ist, soweit es das österreichische Notariat in seiner Gesamtheit oder über den Bereich einer einzelnen Notariatskammer hinaus betrifft, zur Wahrung seiner Rechte und Angelegenheiten sowie zu seiner Vertretung auch auf europäischer und internationaler Ebene berufen.“
  * § 140a Abs 1 Satz 2: „Die Österreichische Notariatskammer hat die ihr nach diesem Bundesgesetz zukommenden Aufgaben im eigenen Wirkungsbereich zu besorgen.“
  * § 140a Abs 1 Satz 3: „Die oberste Aufsicht über das Notariatswesen kommt dem Bundesminister für Justiz zu (§ 153).“
  * § 140a Abs 1 Satz 4: „Diesem sind von der Österreichischen Notariatskammer die zur Wahrnehmung der Aufsicht erforderlichen Auskünfte zu erteilen.“
  * § 140a Abs 1 Satz 5: „Im Rahmen der Aufsicht hat der Bundesminister für Justiz in den Angelegenheiten des Abs. 2 Z 8 gemäß § 142 auch das Recht, die Beschlüsse des Delegiertentags aufzuheben, wenn sie Gesetzen oder Verordnungen widersprechen.“
  * § 140a Abs 2 Satz 1: „Zu ihrem Wirkungsbereich gehören besonders“
  * § 140a Abs 2 Z 1: „die Erstattung von Gesetzesvorschlägen und Gutachten zu Gesetzentwürfen, die Anzeige von Mängeln der Rechtspflege und Verwaltung bei der zuständigen Stelle und die Erstattung von Vorschlägen zur Verbesserung von Rechtspflege und Verwaltung sowie von Vorschlägen auf Änderungen in der Organisation des Notariats und auf Änderungen in den Tarifen, ferner die Erstellung von Gutachten über Verminderung oder Vermehrung von Notarstellen und über die Verlegung von Amtssitzen der Notare;“
  * § 140a Abs 2 Z 2: „die Besorgung der wirtschaftlichen Angelegenheiten sowie die Festsetzung der Beiträge der Notariatskammern zur Deckung ihres Aufwands (§ 141h Abs. 2);“
  * § 140a Abs 2 Z 3: „die Pflege der Beziehungen zu anderen Berufsorganisationen des In- und Auslandes mit gleichem oder ähnlichem Aufgabenbereich;“
  * § 140a Abs 2 Z 3a: „die Förderung der wirtschaftlichen Interessen des Notariats, seiner Standesmitglieder und ehemaligen Standesmitglieder,“
  * § 140a Abs 2 Z 4: „die Schaffung von und die Beteiligung an Instituten, Einrichtungen, Fonds, Stiftungen, Unternehmen oder Pensionskassen, die geeignet sind, die sozialen, wirtschaftlichen, organisatorischen, ausbildungsmäßigen oder standespolitischen Interessen des Notariats, seiner Standesmitglieder und ehemaligen Standesmitglieder sowie deren Angehörigen und Hinterbliebenen zu fördern, und die Festsetzung, Vorschreibung, Einhebung und Eintreibung der zur Erfüllung dieser Aufgaben erforderlichen Beiträge entsprechend der von ihr zu erlassenden Beitragsordnung (§ 141e Abs. 2a);“
  * § 140a Abs 2 Z 5: „die Schaffung von Einrichtungen der Personenversicherung zur Versorgung ihrer Mitglieder und deren Angehörigen sowie sonstiger Personen, die Leistungen von der Versorgungsanstalt des österreichischen Notariates beziehen, insbesondere solcher Einrichtungen, die den Leistungen nach dem Gewerblichen Sozialversicherungsgesetz gleichartige oder zumindest annähernd gleichwertige Leistungen gewähren; diese Einrichtungen können auch in Form einer von der Österreichischen Notariatskammer abgeschlossenen vertraglichen Gruppenversicherung bestehen;“
  * § 140a Abs 2 Z 6: „auf Ansuchen die Vermittlung bei Meinungsverschiedenheiten und Streitigkeiten im Sinn des § 134 Abs. 2 Z 3, wenn es sich um Standesangehörige verschiedener Kammersprengel handelt;“
  * § 140a Abs 2 Z 7: „auf Ansuchen einer Notariatskammer die Erstattung von Gutachten und Äußerungen in Angelegenheiten des Notariats an diese Kammer;“
  * § 140a Abs 2 Z 8: „die Erlassung von Richtlinien über die Anrechenbarkeit von Zeiten der im § 6 Abs. 3 Z 1 genannten Art, über die Berücksichtigung eines weiteren Studiums und einer Dolmetscherbefähigung nach § 11 Abs. 3, über die Anwendung von Tarifbestimmungen, über die Buchführung und Kassagebarung, über die Vorgangsweise bei notariellen Treuhandschaften, über die näheren technischen Voraussetzungen für die Verfahren nach § 69b Abs. 2 Z 1 und 2, insbesondere über die dabei zu verwendenden Schnittstellen und einzuhaltenden technischen Sicherungsverfahren, über die Vorgangsweise bei Beglaubigungen nach § 79 Abs. 2b und die Anforderungen an ihre praktische Durchführung, über die Beurkundungen nach § 76 Abs. 1 lit. l, über Form und Inhalt des Beurkundungsregisters, des Unterschriftenregisters und des Geschäftsregisters, über die Tätigkeit der Notare bei Abfragen aus den mittels automationsunterstützter Datenverarbeitung geführten öffentlichen Registern sowie aus den in den §§ 140b ff geregelten Registern und Archiven und über deren Führung durch die Österreichische Notariatskammer, über das Verhalten und die Berufsausübung der Standesmitglieder, auch in ihrer Eigenschaft als vom Gericht bestellte Vertreter, über die bei der Aufsicht im Bereich der Verhinderung von Geldwäscherei (§ 165 StGB) und Terrorismusfinanzierung (§ 278d StGB) sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung entsprechend § 154 zu beachtenden Grundsätze und einzuhaltenden Vorgehensweisen, über die Vertragsbedingungen der Haftpflichtversicherung nach § 30, insbesondere auch hinsichtlich des Deckungsumfangs und eines Selbstbehalts, über die Erstattung statistischer Ausweise durch die Notare über die von ihnen im Lauf eines jeden Jahres vorgenommenen notariellen Amtshandlungen und über ihre Amtshandlungen als Gerichtskommissäre, über die Ausstellung von Ausweisen für Notare und Notariatskandidaten durch die Notariatskammer, über die Ausbildung von Notariatskandidaten, im besonderen über Art, Umfang und Gegenstand der Ausbildungsveranstaltungen, an denen ein Notariatskandidat als Voraussetzung für die Zulassung zur Notariatsprüfung teilzunehmen hat, über sonstige verpflichtende Aus- und Fortbildungsveranstaltungen für Notariatskandidaten, über verpflichtende Fortbildungsveranstaltungen für Notare, über die Vorgehensweise bei der Beurteilung des Eintragungsverweigerungsgrunds der mangelhaften persönlichen Eignung in Bezug auf die erforderlichen sozialen Fähigkeiten für die mit der Ausübung des Berufs des Notars verbundenen Aufgaben (§ 117a Abs. 3) sowie über die Schaffung von Einrichtungen der Personenversicherung nach Z 5;“
  * § 140a Abs 2 Z 9: „die Übermittlung einer nach Kammersprengeln geordneten Gesamtübersicht der statistischen Ausweise an den Bundesminister für Justiz;“
  * § 140a Abs 2 Z 10: „die Befugnis, Ansprüche auf Unterlassung wettbewerbswidrigen Verhaltens (insbesondere nach § 14 UWG) im Interesse des österreichischen Notariats vor den Gerichten geltend zu machen;“
  * § 140a Abs 2 Z 11: „die Führung der Verzeichnisse der Notare und Notariatskandidaten (§ 134 Abs. 2 Z 1) mittels automationsunterstützter Datenverarbeitung, jedoch mit der Befugnis, die Notariatskammern oder Dritte als Auftragsverarbeiter (Art. 4 Z 8 DSGVO) zur Mitwirkung heranzuziehen, sofern die Einhaltung der Verschwiegenheit und der erforderlichen Datensicherheit gewährleistet ist;“
  * § 140a Abs 2 Z 12: „die Erlassung von Richtlinien für die Ausstellung und die Ausgabe der Ausweiskarten mit elektronischer Beurkundungssignatur und elektronischer Notarsignatur einschließlich der Höhe und der Art der notwendigen Gebühren sowie die Überwachung der Rückstellungspflichten in Ansehung der Ausweiskarten;“
  * § 140a Abs 2 Z 13: „die Zusammenarbeit und Koordinierung mit allen mit Aufgaben der Verhinderung und Bekämpfung von Geldwäscherei oder Terrorismusfinanzierung oder der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung befassten Stellen und Einrichtungen;“
  * § 140a Abs 2 Z 14 Satz 1: „die Wahrnehmung der Aufgaben als Zentralbehörde nach Art. 16 der Verordnung (EU) 2016/1191 zur Förderung der Freizügigkeit von Bürgern durch die Vereinfachung der Anforderungen an die Vorlage bestimmter öffentlicher Urkunden innerhalb der Europäischen Union und zur Änderung der Verordnung (EU) Nr. 1024/2012, ABl. Nr. L 200 vom 26.7.2016, S. 1, im Fall von Auskunftsersuchen, die“
  * § 140a Abs 2 Z 14 lit a: „von einem österreichischen Notar gestellt werden oder“
  * § 140a Abs 2 Z 14 lit b: „sich auf von einem österreichischen Notar errichtete oder beglaubigte Urkunden oder Abschriften beziehen.“
  * § 140a Abs 3: „Die Österreichische Notariatskammer ist ermächtigt, personenbezogene Daten der Notare und Notariatskandidaten sowie sonstiger Dritter zu verarbeiten (Art. 4 Z 2 DSGVO), soweit dies zur Erfüllung der gesetzlichen Aufgaben der Österreichischen Notariatskammer notwendig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §134` (Justiz, 5 Rechtssätze), `§134a`, `§139`, `§140`, `§140a` (je 0 beim OGH, nur Rechtssätze); VfGH § 134: 4 Treffer (B290/75, B81/73, B225/71, WI-3/78; nur Trefferliste, frühere Fassungen).
* **RS0133167** (OGH): das Gericht prüft die Eignung eines in der Liste nach § 134 Abs 2 Z 16 geführten Notars nicht neu; nicht gerechnet, betrifft die Gerichtsbestellung.

## Befunde

* Vergleiche über Gebührenansprüche, die die Kammer beurkundet, sowie Rückstandsausweise und rechtskräftige Beitragsbeschlüsse sind Exekutionstitel (§ 1 EO) (`exekutionstitel_134`).
* Für die Liste nach § 134a müssen alle sechs Voraussetzungen vorliegen (`liste_134a`).

## Annahmen

* Ob eine Voraussetzung des § 134a oder ein wichtiger Grund nach § 139 vorliegt, ist Wertung.

## Nicht modelliert

* @nicht-modelliert 10001677/p134/abs1/satz1: Aufgabe der Kammer (Ehre, Würde, Interessen).
* @nicht-modelliert 10001677/p134/abs1/satz2: eigener Wirkungsbereich.
* @nicht-modelliert 10001677/p134/abs1/satz3: Aufsichtsrecht und Auskünfte.
* @nicht-modelliert 10001677/p134/abs2/satz1: Einleitung des Aufgabenkatalogs.
* @nicht-modelliert 10001677/p134/abs2/z1: Ausweiskarten, Aufsicht, Verzeichnisse (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z2: Handhabung der Disziplin (`NO.Disziplinar`) (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z5: Beschwerden in den Gesetzesfällen (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z6: Verzeichnis und Praxiszeugnisse (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z7: Gutachten in Gesetzgebungsfragen (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z7a: Unterlassungsklagen nach dem UWG (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z8: Mitwirkung bei Stellenbesetzung (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z10: Einberufung des Kollegiums (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z11: Wahl der Richter und Prüfungskommissäre (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z12: Wahl der Delegierten (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z13: Entscheidung über Teilnahme und Wählbarkeit (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z14: Vorbereitung von Kollektivverträgen (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z15: Ausbildungsveranstaltungen (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z15a: Förderung wirtschaftlicher Interessen (Katalog).
* @nicht-modelliert 10001677/p134/abs2/z16: Liste nach § 134a (Voraussetzungen dort gerechnet) (Katalog).
* @nicht-modelliert 10001677/p134/abs3/satz1: Ausweiskarten als Lichtbildausweise.
* @nicht-modelliert 10001677/p134/abs3/satz2: Richtlinienvorbehalt (‚§ 140a Z 12‘ meint wohl Abs 2 Z 12).
* @nicht-modelliert 10001677/p134/abs4: Ermächtigung zur Datenverarbeitung.
* @nicht-modelliert 10001677/p134a/abs2: Veröffentlichung der Listen.
* @nicht-modelliert 10001677/p139/abs3/satz1: Geschäftsbesorgung durch den bestellten Notar ist eine Zuständigkeit ohne Frist oder eigene Folge.
* @nicht-modelliert 10001677/p140/abs1/satz1: Zusammensetzung der Österreichischen Notariatskammer.
* @nicht-modelliert 10001677/p140/abs1/satz2: Status und Sitz.
* @nicht-modelliert 10001677/p140/abs1/satz3: Wirkungsbereich Bundesgebiet.
* @nicht-modelliert 10001677/p140/abs2: Staatswappen und Amtssiegel.
* @nicht-modelliert 10001677/p140a/abs1/satz1: Berufung zur Vertretung (Aufgabe).
* @nicht-modelliert 10001677/p140a/abs1/satz2: eigener Wirkungsbereich.
* @nicht-modelliert 10001677/p140a/abs1/satz3: oberste Aufsicht des Justizministers.
* @nicht-modelliert 10001677/p140a/abs1/satz4: Auskünfte an die Aufsicht.
* @nicht-modelliert 10001677/p140a/abs2/satz1: Einleitung des Aufgabenkatalogs.
* @nicht-modelliert 10001677/p140a/abs2/z1: Gesetzesvorschläge und Gutachten (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z2: Wirtschaftliche Angelegenheiten, Beiträge der Kammern (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z3: Beziehungen zu anderen Organisationen (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z3a: Förderung wirtschaftlicher Interessen (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z4: Institute und Einrichtungen (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z5: Personenversicherung (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z7: Gutachten an eine Kammer (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z8: Richtlinien (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z9: Statistik an den Justizminister (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z10: UWG-Klagen (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z11: Verzeichnisse (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z12: Richtlinien für Ausweiskarten (Katalog).
* @nicht-modelliert 10001677/p140a/abs2/z13: Zusammenarbeit gegen Geldwäscherei (Katalog).
* @nicht-modelliert 10001677/p140a/abs3: Ermächtigung zur Datenverarbeitung.
* § 134 Abs 2 Z 16 regelt nur die Führung der Liste; die Bestellung durch das Gericht (ABGB) ist nicht Gegenstand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 134, 134a, 139, 140, 140a NO (Vermittlung, Exekutionstitel, Liste für Vorsorgevollmachten, Auflösung der Kammer, Aufsicht) | `exekutionstitel_134`, `liste_134a`, `aufloesung_139`

namespace AustrianLawLean.NO.Kammeraufgaben

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab wann die Funktionen zu §§ 134, 134a und 139 antworten. -/
def abAufgaben (stichtag : Datum) : Bool := Datum.le ⟨2018, 5, 25⟩ stichtag

/-- Die Beteiligten einer Meinungsverschiedenheit. -/
inductive Streit134 where
  /-- Standesangehörige desselben Kammersprengels (Notare, Kandidaten), in Bezug auf Berufsausübung oder Dienstverhältnis. -/
  | standesangehoerigeGleicherSprengel
  | standesangehoerigeVerschiedeneSprengel
  /-- Notar des Sprengels und Partei über Amtsführung oder die vom Notar angesprochenen Gebühren. -/
  | notarUndPartei
  | anderer
  deriving DecidableEq, Repr

/-- Die Stelle der Vermittlung. -/
inductive Vermittlung where
  | notariatskammer
  /-- Österreichische Notariatskammer, auf Ansuchen. -/
  | oesterreichischeKammerAufAnsuchen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 134 Abs 2 Z 3 und 4 und § 140a Abs 2 Z 6 NO: Wer vermittelt?
    @key 10001677/p134/abs2/z3
    @key 10001677/p134/abs2/z4
    @key 10001677/p140a/abs2/z6 -/
def vermittelt134 (stichtag : Datum) (s : Streit134) : Option Vermittlung :=
  if !abAufgaben stichtag then none
  else match s with
    | .standesangehoerigeGleicherSprengel | .notarUndPartei => some .notariatskammer
    | .standesangehoerigeVerschiedeneSprengel => if Datum.lt stichtag ⟨2026, 8, 1⟩ then none else some .oesterreichischeKammerAufAnsuchen
    | .anderer => some .nichtGeregelt

/-- Die Urkunde, für die der Titel gefragt ist. -/
inductive Urkunde134 where
  | vergleichGebuehrenBeurkundetVonKammer
  | rueckstandsausweis
  | rechtskraeftigerBeschlussBeitraegeOderBussen
  | anderer
  deriving DecidableEq, Repr

/-- § 134 Abs 2 Z 4 und 9 NO: Exekutionstitel im Sinn des § 1 EO? Zu anderen Urkunden sagt § 134 nichts.
    @key 10001677/p134/abs2/z9 -/
def exekutionstitel134 (stichtag : Datum) (u : Urkunde134) : Option Wertung :=
  if !abAufgaben stichtag then none else some (match u with | .anderer => .offen | _ => .ja)

/-- Die sechs Voraussetzungen des § 134a Abs 1. -/
structure Liste134a where
  erfahrung : Wertung := .offen
  organisation : Wertung := .offen
  wahrnehmung : Wertung := .offen
  kontakt : Wertung := .offen
  schulung : Wertung := .offen
  mitarbeiterschulung : Wertung := .offen

/-- § 134a Abs 1 NO: Sind die Voraussetzungen der Eintragung erfüllt?
    @key 10001677/p134a/abs1/satz1
    @key 10001677/p134a/abs1/satz2
    @key 10001677/p134a/abs1/z1
    @key 10001677/p134a/abs1/z2
    @key 10001677/p134a/abs1/z3
    @key 10001677/p134a/abs1/z4
    @key 10001677/p134a/abs1/z5
    @key 10001677/p134a/abs1/z6 -/
def eintragbar134a (stichtag : Datum) (l : Liste134a) : Option Wertung :=
  if !abAufgaben stichtag then none
  else some (Wertung.und l.erfahrung (Wertung.und l.organisation (Wertung.und l.wahrnehmung (Wertung.und l.kontakt (Wertung.und l.schulung l.mitarbeiterschulung)))))

/-- § 134a Abs 3 NO: Muss der Notar die Zahlen an diesem Tag melden? Jährlich am Stichtag der ersten Eintragung (gleicher Tag und Monat, ab dem Folgejahr).
    War die erste Eintragung am 29. Februar, ist in Nichtschaltjahren offen, ob der 28. Februar oder der 1. März gilt.
    @key 10001677/p134a/abs3 -/
def meldetag134a (stichtag ersteEintragung tag : Datum) : Option Wertung :=
  if !abAufgaben stichtag then none
  else some (
    if tag.jahr ≤ ersteEintragung.jahr then .nein
    else if tag.monat = ersteEintragung.monat && tag.tag = ersteEintragung.tag then .ja
    else if ersteEintragung.monat = 2 && ersteEintragung.tag = 29 && !Datum.schaltjahr tag.jahr
        && ((tag.monat = 2 && tag.tag = 28) || (tag.monat = 3 && tag.tag = 1)) then .offen
    else .nein)

/-- § 139 Abs 1 NO: Ist ein Ausschluss durch Erkenntnis des Disziplinargerichts wirksam möglich? Ohne Erkenntnis `nein`; mit Erkenntnis hängt er an der
    Pflichtvernachlässigung. Ob ein solches Erkenntnis erst gefällt werden *kann*, ist damit nicht gesagt.
    @key 10001677/p139/abs1 -/
def ausschlussMitErkenntnis139 (stichtag : Datum) (pflichtenVernachlaessigt : Wertung) (erkenntnisDisziplinargericht : Bool) : Option Wertung :=
  if !abAufgaben stichtag then none else some (if erkenntnisDisziplinargericht then pflichtenVernachlaessigt else .nein)

/-- § 139 Abs 2 NO: Kann das Ministerium die Kammer auflösen? Aus wichtigem Grund, insbesondere wenn die Besetzung der Notarenstellen undurchführbar ist;
    mit der Auflösung erlöschen die Mandate. Ergebnis: (kann auflösen, Mandate erloschen; ohne Auflösung sagt Satz 2 nichts).
    @key 10001677/p139/abs2/satz1
    @key 10001677/p139/abs2/satz2 -/
def aufloesung139 (stichtag : Datum) (besetzungUndurchfuehrbar : Bool) (andererWichtigerGrund : Wertung) (aufgeloest : Bool) : Option (Wertung × Wertung) :=
  if !abAufgaben stichtag then none
  else some (if besetzungUndurchfuehrbar then .ja else andererWichtigerGrund, if aufgeloest then .ja else .offen)

/-- § 139 Abs 3 NO: Bis wann ordnet der vom Ministerium bestellte Notar die Neuwahl an? Binnen zwei Monaten nach der Bestellung; ob sie an diesem Tag
    rechtzeitig angeordnet ist (Verschiebung bei freiem Tag offen).
    @key 10001677/p139/abs3/satz2 -/
def neuwahlRechtzeitig139 (k : Fristende.Fristkalender) (stichtag bestellung anordnung : Datum) : Option Wertung :=
  if !abAufgaben stichtag then none else some (MaterielleFrist.inFristVerschiebungOffen k (bestellung.plusMonate 2) anordnung)

/-- § 140a Abs 1 Satz 5 NO: Darf der Justizminister den Beschluss des Delegiertentags aufheben? In Angelegenheiten des Abs 2 Z 8, wenn er Gesetzen oder
    Verordnungen widerspricht; sonst sagt der Satz nichts.
    @key 10001677/p140a/abs1/satz5 -/
def aufhebbar140a (stichtag : Datum) (angelegenheitZ8 : Bool) (rechtswidrig : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 8, 1⟩ then none else some (if angelegenheitZ8 then rechtswidrig else .offen)

/-- § 140a Abs 2 Z 14 NO: Ist die Österreichische Notariatskammer Zentralbehörde für dieses Auskunftsersuchen (VO (EU) 2016/1191)? Bei Ersuchen eines
    österreichischen Notars oder zu von einem solchen errichteten oder beglaubigten Urkunden; zu anderen sagt Z 14 nichts.
    @key 10001677/p140a/abs2/z14/satz1
    @key 10001677/p140a/abs2/z14/lita
    @key 10001677/p140a/abs2/z14/litb -/
def zentralbehoerde140a (stichtag : Datum) (vonOesterreichischemNotar urkundeEinesNotars : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 8, 1⟩ then none else some (if vonOesterreichischemNotar || urkundeEinesNotars then .ja else .offen)

/-- Wer vermittelt, hängt von den Beteiligten ab. -/
theorem vermittlung_134 :
    vermittelt134 ⟨2026, 9, 1⟩ .standesangehoerigeGleicherSprengel = some .notariatskammer ∧ vermittelt134 ⟨2026, 9, 1⟩ .notarUndPartei = some .notariatskammer ∧
    vermittelt134 ⟨2026, 9, 1⟩ .standesangehoerigeVerschiedeneSprengel = some .oesterreichischeKammerAufAnsuchen ∧
    vermittelt134 ⟨2026, 7, 31⟩ .standesangehoerigeVerschiedeneSprengel = none ∧ vermittelt134 ⟨2026, 9, 1⟩ .anderer = some .nichtGeregelt ∧
    vermittelt134 ⟨2018, 5, 24⟩ .notarUndPartei = none := by
  decide

/-- Die Titel des § 134. -/
theorem exekutionstitel_134 :
    exekutionstitel134 ⟨2026, 1, 1⟩ .vergleichGebuehrenBeurkundetVonKammer = some .ja ∧ exekutionstitel134 ⟨2026, 1, 1⟩ .rueckstandsausweis = some .ja ∧
    exekutionstitel134 ⟨2026, 1, 1⟩ .rechtskraeftigerBeschlussBeitraegeOderBussen = some .ja ∧ exekutionstitel134 ⟨2026, 1, 1⟩ .anderer = some .offen := by
  decide

/-- Alle sechs Voraussetzungen nötig; ein Nein genügt zum Nein, sonst bleibt Offenes offen. -/
theorem liste_134a :
    eintragbar134a ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ = some .ja ∧ eintragbar134a ⟨2026, 1, 1⟩ ⟨.nein, .ja, .ja, .ja, .ja, .ja⟩ = some .nein ∧
    eintragbar134a ⟨2026, 1, 1⟩ ⟨.ja, .nein, .ja, .ja, .ja, .ja⟩ = some .nein ∧ eintragbar134a ⟨2026, 1, 1⟩ ⟨.ja, .ja, .nein, .ja, .ja, .ja⟩ = some .nein ∧
    eintragbar134a ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .nein, .ja, .ja⟩ = some .nein ∧ eintragbar134a ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .ja, .nein, .ja⟩ = some .nein ∧
    eintragbar134a ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .ja, .ja, .nein⟩ = some .nein ∧ eintragbar134a ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .ja, .ja, .offen⟩ = some .offen ∧
    meldetag134a ⟨2026, 1, 1⟩ ⟨2020, 3, 5⟩ ⟨2026, 3, 5⟩ = some .ja ∧ meldetag134a ⟨2026, 1, 1⟩ ⟨2020, 3, 5⟩ ⟨2026, 3, 6⟩ = some .nein ∧
    meldetag134a ⟨2026, 1, 1⟩ ⟨2020, 3, 5⟩ ⟨2026, 4, 5⟩ = some .nein ∧ meldetag134a ⟨2026, 1, 1⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ = some .nein ∧
    meldetag134a ⟨2026, 1, 1⟩ ⟨2024, 2, 29⟩ ⟨2028, 2, 29⟩ = some .ja ∧ meldetag134a ⟨2026, 1, 1⟩ ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = some .offen ∧
    meldetag134a ⟨2026, 1, 1⟩ ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ = some .offen ∧ meldetag134a ⟨2026, 1, 1⟩ ⟨2024, 2, 29⟩ ⟨2028, 2, 28⟩ = some .nein ∧
    meldetag134a ⟨2026, 1, 1⟩ ⟨2024, 2, 29⟩ ⟨2027, 2, 27⟩ = some .nein ∧ meldetag134a ⟨2026, 1, 1⟩ ⟨2024, 2, 29⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    meldetag134a ⟨2026, 1, 1⟩ ⟨2024, 2, 28⟩ ⟨2027, 3, 1⟩ = some .nein := by
  decide

/-- Ausschluss nur durch Erkenntnis; Auflösung aus wichtigem Grund; Neuwahl in zwei Monaten. -/
theorem aufloesung_139 :
    ausschlussMitErkenntnis139 ⟨2026, 1, 1⟩ .ja true = some .ja ∧ ausschlussMitErkenntnis139 ⟨2026, 1, 1⟩ .ja false = some .nein ∧ ausschlussMitErkenntnis139 ⟨2026, 1, 1⟩ .offen true = some .offen ∧
    aufloesung139 ⟨2026, 1, 1⟩ true .nein true = some (.ja, .ja) ∧ aufloesung139 ⟨2026, 1, 1⟩ false .nein false = some (.nein, .offen) ∧
    aufloesung139 ⟨2026, 1, 1⟩ false .ja false = some (.ja, .offen) ∧
    neuwahlRechtzeitig139 Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    neuwahlRechtzeitig139 Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    neuwahlRechtzeitig139 Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = some .ja := by
  decide

/-- Aufsicht über Delegiertentag-Beschlüsse und Zentralbehörde. -/
theorem oesterreichische_kammer_140a :
    aufhebbar140a ⟨2026, 9, 1⟩ true .ja = some .ja ∧ aufhebbar140a ⟨2026, 9, 1⟩ true .nein = some .nein ∧ aufhebbar140a ⟨2026, 9, 1⟩ false .ja = some .offen ∧
    aufhebbar140a ⟨2026, 7, 31⟩ true .ja = none ∧ zentralbehoerde140a ⟨2026, 9, 1⟩ true false = some .ja ∧ zentralbehoerde140a ⟨2026, 9, 1⟩ false true = some .ja ∧
    zentralbehoerde140a ⟨2026, 9, 1⟩ false false = some .offen ∧ zentralbehoerde140a ⟨2026, 7, 31⟩ true true = none := by
  decide

/-- Die ersten Tage der gelesenen Fassungen. -/
theorem stichtage_aufgaben :
    abAufgaben ⟨2018, 5, 25⟩ = true ∧ abAufgaben ⟨2018, 5, 24⟩ = false ∧ meldetag134a ⟨2018, 5, 24⟩ ⟨2010, 1, 1⟩ ⟨2018, 1, 1⟩ = none ∧
    vermittelt134 ⟨2026, 8, 1⟩ .standesangehoerigeVerschiedeneSprengel = some .oesterreichischeKammerAufAnsuchen ∧
    aufhebbar140a ⟨2026, 8, 1⟩ true .ja = some .ja ∧ zentralbehoerde140a ⟨2026, 8, 1⟩ true false = some .ja := by
  decide

end AustrianLawLean.NO.Kammeraufgaben
