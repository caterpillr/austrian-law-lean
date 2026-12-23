import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.AussStrG.Adoptionsverfahren
/-!
# Minderjährige im Verfahren, Kinderbeistand, Familiengerichtshilfe (§§ 104 bis 106c AußStrG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 104 (`NOR40147051`), § 104a (`NOR40147052`), § 105 (`NOR40192596`), § 106 (`NOR40192597`), § 106a (`NOR40192598`), § 106b (`NOR40147065`), § 106c (`NOR40147066`). Ab wann sie gilt: § 104 Abs 1 und § 104a Abs 1 ab 1. Februar 2013, § 104a Abs 2 bis 6 ab 1. Juli 2010, §§ 105 Abs 1 und 106 ab 26. April 2017, §§ 106a bis 106c ab 12. Jänner 2013 (§ 106a Abs 3 ab 26. April 2017).

Zitate:
* **§ 104 AußStrG:**
  * § 104 Abs 1 Satz 1: „Minderjährige, die das vierzehnte Lebensjahr vollendet haben, können in Verfahren über Pflege und Erziehung oder über die persönlichen Kontakte selbständig vor Gericht handeln.“
  * § 104 Abs 1 Satz 2: „Soweit die Verständnisfähigkeit des Minderjährigen dies erfordert, hat das Gericht - spätestens anlässlich der Befragung - dafür zu sorgen, dass dieser seine Verfahrensrechte wirksam wahrnehmen kann; auf bestehende Beratungsmöglichkeiten ist er hinzuweisen.“
  * § 104 Abs 2 Satz 1: „Die Befugnis des gesetzlichen Vertreters des Minderjährigen, auch in dessen Namen Verfahrenshandlungen zu setzen, bleibt unberührt.“
  * § 104 Abs 2 Satz 2: „Stimmen Anträge, die der Minderjährige und der gesetzliche Vertreter gestellt haben, nicht überein, so sind bei der Entscheidung alle Anträge inhaltlich zu berücksichtigen.“
  * § 104 Abs 3 Satz 1: „Entbehrt ein Minderjähriger, der das vierzehnte Lebensjahr vollendet hat, im Revisionsrekursverfahren vor dem Obersten Gerichtshof einer Vertretung nach § 6, so ist ihm auf Antrag die Verfahrenshilfe durch Beigebung eines Rechtsanwalts ohne vorherige Prüfung der vermögensrechtlichen Voraussetzungen zu bewilligen.“
  * § 104 Abs 3 Satz 2: „Nach Abschluss des Revisionsrekursverfahrens sind die Voraussetzungen für die Verfahrenshilfe zu prüfen und über eine allfällige Nachzahlung endgültig zu entscheiden.“
* **§ 104a AußStrG:**
  * § 104a Abs 1 Satz 1: „In Verfahren über die Obsorge oder über die persönlichen Kontakte ist Minderjährigen unter 14 Jahren, bei besonderem Bedarf mit deren Zustimmung auch Minderjährigen unter 16 Jahren, ein Kinderbeistand zu bestellen, wenn es im Hinblick auf die Intensität der Auseinandersetzung zwischen den übrigen Parteien zur Unterstützung des Minderjährigen geboten ist und dem Gericht geeignete Personen zur Verfügung stehen.“
  * § 104a Abs 1 Satz 2: „Das Gericht kann zum Kinderbeistand nur vom Bundesministerium für Justiz oder in dessen Auftrag von der Justizbetreuungsagentur namhaft gemachte Personen bestellen.“
  * § 104a Abs 1 Satz 3: „Namhaft gemacht werden können nur Personen, die insbesondere nach ihrem Beruf, ihrer beruflichen Erfahrung im Umgang mit Kindern und Jugendlichen und ihrer Ausbildung für diese Tätigkeit geeignet sind.“
  * § 104a Abs 2 Satz 1: „Der Kinderbeistand hat mit dem Minderjährigen den erforderlichen Kontakt zu pflegen und ihn über den Gang des Verfahrens zu informieren.“
  * § 104a Abs 2 Satz 2: „Er ist zur Verschwiegenheit über die ihm in Ausübung seiner Funktion anvertrauten oder bekannt gewordenen Tatsachen verpflichtet.“
  * § 104a Abs 2 Satz 3: „Im Einvernehmen mit dem Minderjährigen hat er dessen Meinung dem Gericht gegenüber zu äußern.“
  * § 104a Abs 3 Satz 1: „Der Kinderbeistand hat das Recht auf Akteneinsicht.“
  * § 104a Abs 3 Satz 2: „Er ist von allen Terminen zu verständigen.“
  * § 104a Abs 3 Satz 3: „Er darf an allen mündlichen Verhandlungen teilnehmen und den Minderjährigen zu Beweisaufnahmen außerhalb der mündlichen Verhandlung auf dessen Wunsch begleiten.“
  * § 104a Abs 3 Satz 4: „Alle Anträge der Parteien sind ihm zu übersenden; von weiteren Personensorgeverfahren ist er durch Übersendung des verfahrenseinleitenden Antrags zu informieren.“
  * § 104a Abs 4: „Für die Ablehnung des Kinderbeistands gelten die Bestimmungen über die Ablehnung eines Sachverständigen sinngemäß.“
  * § 104a Abs 5 Satz 1: „Die Bestellung endet mit der rechtskräftigen Erledigung der Sache.“
  * § 104a Abs 5 Satz 2: „Das Gericht kann den Kinderbeistand vorher entheben, wenn dies das Wohl des Minderjährigen erfordert.“
  * § 104a Abs 5 Satz 3: „Im zeitlichen Zusammenhang mit der rechtskräftigen Erledigung der Sache hat der Kinderbeistand mit dem Minderjährigen das Verfahren und dessen Ergebnisse abschließend zu besprechen.“
  * § 104a Abs 5 Satz 4: „Wird während der Bestellung eines Kinderbeistands ein weiteres in Abs. 1 erster Satz genanntes Verfahren dieselben Minderjährigen betreffend anhängig, so verlängert sich die Bestellung des Kinderbeistands längstens bis zum Abschluss dieses weiteren Verfahrens.“
  * § 104a Abs 6 Satz 1: „Das Bundesministerium für Justiz und die Stelle, die den Kinderbeistand namhaft gemacht hat, können die Namhaftmachung eines Kinderbeistands aus wichtigen Gründen widerrufen.“
  * § 104a Abs 6 Satz 2: „Liegt ein solcher Grund vor, hat ihn das Gericht zu entheben und unter den Voraussetzungen des Abs. 1 einen anderen zu bestellen.“
* **§ 105 AußStrG:**
  * § 105 Abs 1 Satz 1: „Das Gericht hat Minderjährige in Verfahren über Pflege und Erziehung oder die persönlichen Kontakte persönlich zu hören.“
  * § 105 Abs 1 Satz 2: „Der Minderjährige kann auch durch den Kinder- und Jugendhilfeträger, die Familiengerichtshilfe, durch Einrichtungen der Jugendgerichtshilfe oder in anderer geeigneter Weise, etwa durch Sachverständige, gehört werden, wenn er das zehnte Lebensjahr noch nicht vollendet hat, wenn dies seine Entwicklung oder sein Gesundheitszustand erfordert oder wenn sonst eine Äußerung der ernsthaften und unbeeinflussten Meinung des Minderjährigen nicht zu erwarten ist.“
  * § 105 Abs 2: „Die Befragung hat zu unterbleiben, soweit durch sie oder durch einen damit verbundenen Aufschub der Verfügung das Wohl des Minderjährigen gefährdet wäre oder im Hinblick auf die Verständnisfähigkeit des Minderjährigen offenbar eine überlegte Äußerung zum Verfahrensgegenstand nicht zu erwarten ist.“
* **§ 106 AußStrG:**
  * § 106: „Der Kinder- und Jugendhilfeträger kann vor Verfügungen über Pflege und Erziehung oder über die persönlichen Kontakte gehört werden.“
* **§ 106a AußStrG:**
  * § 106a Abs 1: „Die Familiengerichtshilfe unterstützt das Gericht auf dessen Auftrag bei der Sammlung der Entscheidungsgrundlagen, der Anbahnung einer gütlichen Einigung und der Information der Parteien in Verfahren über die Obsorge oder die persönlichen Kontakte.“
  * § 106a Abs 2 Satz 1: „Die Familiengerichtshilfe ist berechtigt, Personen, die über die Lebensumstände eines minderjährigen Kindes Auskünfte erteilen könnten, zu laden und zu befragen, sowie unmittelbaren Kontakt mit dem Kind herzustellen.“
  * § 106a Abs 2 Satz 2: „Personen, in deren Obhut das Kind steht, sind verpflichtet, einen solchen Kontakt zu dulden.“
  * § 106a Abs 2 Satz 3: „Gegen Personen, die ihre Pflicht zur Mitwirkung an Erhebungen der Familiengerichtshilfe verletzen, kann das Gericht angemessene Zwangsmittel nach § 79 Abs. 2 anordnen.“
  * § 106a Abs 2 Satz 4: „§ 20 Abs. 1 erster Satz ist bei Erhebungen der Familiengerichtshilfe nicht anzuwenden.“
  * § 106a Abs 3 Satz 1: „Die Sicherheitsbehörden, Staatsanwaltschaften, Gerichte sowie Einrichtungen zur Unterrichtung, Betreuung und Behandlung minderjähriger Personen haben den bei der Familiengerichtshilfe tätigen Personen die erforderlichen Auskünfte zu erteilen und Einsicht in die Akten und Aufzeichnungen zu gewähren; den Kinder- und Jugendhilfeträger trifft nur die Pflicht zur Auskunftserteilung.“
  * § 106a Abs 3 Satz 2: „Die bei der Familiengerichtshilfe tätigen Personen sind, außer wenn sie eine amtliche Mitteilung zu machen haben, jedermann gegenüber zur Verschwiegenheit über die in Ausübung ihrer Tätigkeit gemachten, im Interesse eines Beteiligten geheim zu haltenden Wahrnehmungen verpflichtet.“
  * § 106a Abs 4 Satz 1: „Die bei der Familiengerichtshilfe tätigen Personen erstatten dem Gericht schriftlich oder in der mündlichen Verhandlung Bericht.“
  * § 106a Abs 4 Satz 2: „Für die Ablehnung einer bei der Familiengerichtshilfe tätigen Person gelten die Bestimmungen über die Ablehnung eines Sachverständigen sinngemäß.“
* **§ 106b AußStrG:**
  * § 106b Satz 1: „In Verfahren zur Regelung oder zwangsweisen Durchsetzung des Rechts auf persönliche Kontakte kann das Gericht die Familiengerichtshilfe als Besuchsmittler einsetzen.“
  * § 106b Satz 2: „Als solcher hat sie sich mit den Eltern über die konkrete Ausübung der persönlichen Kontakte zu verständigen und bei Konflikten zwischen diesen zu vermitteln.“
  * § 106b Satz 3: „Sie hat das Recht, bei der Vorbereitung der persönlichen Kontakte zu dem Elternteil, der mit dem Kind nicht im gemeinsamen Haushalt lebt, bei der Übergabe des Kindes an diesen und bei der Rückgabe des Kindes durch diesen anwesend zu sein.“
  * § 106b Satz 4: „Sie hat dem Gericht auf dessen Ersuchen über ihre Wahrnehmungen bei der Durchführung der persönlichen Kontakte schriftlich oder in der mündlichen Verhandlung zu berichten.“



Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz-Rechtssätze je Bestimmung (alle Treffer, höchstens 50 je Abfrage; § 104 30, § 104a 10, § 105 31, § 106 20, § 106a 3, § 106b 3, § 106c 0). VfGH zu §§ 101 bis 116 (Normabfrage und Textsuche) nur KI 3/2024 (Akteneinsicht der Kinder- und Jugendhilfe, keine Aufhebung), G 217/2026 (7. Oktober 2026: Individualantrag auf Aufhebung des § 107a Abs 1 letzter Satz als unzulässig zurückgewiesen, Text unverändert) und KI 18/2019 (§ 107a gilt nicht zwischen Träger und Pflegeeltern). VwGH nicht abgefragt.

* § 104, OGH **RS0048820** (`ECLI:AT:OGH0002:1994:RS0048820`, 4Ob1572/94; 5Ob229/98g; 9Ob43/99k; 1Ob172/01b; 5Ob36/06i; 1Ob248/06m; 6Ob78/07z; 8Ob85/07v; 6Ob181/09z; 6Ob7/10p; 7Ob182/10f; 6Ob2/11d; 3Ob66/11v; 6Ob103/11g; 5Ob175/12i; 7Ob206/12p; 3Ob38/13d; 7Ob53/13i; 7Ob63/14m; 3Ob195/14v; 8Ob7/15k; 8Ob40/15p; 8Ob81/15t; 10Ob22/16g; 1Ob46/16w; 9Ob39/16z; 10Ob53/16s; 5Ob208/17z; 5Ob10/18h; 7Ob115/18i; 1Ob238/18h; 4Ob79/20a; 5Ob106/20d; 4Ob110/20k; 1Ob15/20t; 5Ob97/21g; 1Ob60/22p; 7Ob46/23z; 6Ob132/23i; 7Ob144/24p; 3Ob186/24k; 9Ob58/24f; 9Ob13/25i; 4Ob68/25s; 5Ob98/25k; 1Ob176/25a; 4Ob194/25w; 4Ob114/26g; 3Ob163/26f; 2026-10-28): »Als wichtiger Grund kommt auch der ernstliche Wille eines mündigen Kindes in Betracht, dem anderen Elternteil zugewiesen zu werden, soll doch einem solchen Minderjährigen die Obsorge durch einen Elternteil möglichst nicht gegen seinen Willen aufgezwungen werden, wenn nicht schwerwiegende Gründe dagegen sprechen und der Wunsch nicht gegen die offenbar erkennbaren Interessen des Kindes gerichtet ist.« Einordnung: nicht modelliert: Gewicht des ernstlichen Willens bei der Obsorgezuteilung (materielles Recht).
* § 104, OGH **RS0133201** (`ECLI:AT:OGH0002:2020:RS0133201`, 1Ob112/20g; 2020-06-24): »Im Verfahren über Informationsansprüche des nicht obsorgeberechtigten Elternteils nach § 189 ABGB ist die besondere Verfahrensfähigkeit des mündigen Minderjährigen im Sinn des § 104 Abs 1 AußStrG gegeben.« Einordnung: berücksichtigt: Verfahrensfähigkeit auch im Informationsverfahren nach § 189 ABGB (`selbststaendigHandeln104`).
* § 104a, OGH **RS0135496** (`ECLI:AT:OGH0002:2025:RS0135496`, 4Ob105/25g; 2025-07-22): »Bei der Bestellung eines Kinderbeistands in einem Obsorge- oder Kontaktrechtsverfahren handelt es sich weder um einen verfahrensleitenden Beschluss iSd § 45 2. Satz AußStrG, noch um einen rein vermögensrechtlichen Anspruch iSd § 62 Abs 3 AußStrG, sodass der Beschluss selbständig und streitwertunabhängig anfechtbar ist.« Einordnung: berücksichtigt nur als Anmerkung: die Bestellung ist selbständig anfechtbar (Rechtsmittelrecht).
* § 104a, OGH **RS0134494** (`ECLI:AT:OGH0002:2023:RS0134494`, 6Ob45/23w; 4Ob105/25g; 2025-07-22): »Der Kinderbeistand kann weder Verfahrenshandlungen noch rechtsgeschäftliche Vertretungen für das Kind vornehmen.« Einordnung: berücksichtigt: Verfahrenshandlungen ausgeschlossen (`rechtKinderbeistand104a`).
* § 104a, OGH **RS0126752** (`ECLI:AT:OGH0002:2011:RS0126752`, 8Ob19/11v; 5Ob106/20d; 4Ob105/25g; 2025-07-22): »Ob in einem Obsorge- und Besuchsrechtsverfahren eine Auseinandersetzung von der in § 104a AußStrG geforderten Intensität stattfindet, kann immer nur nach den Umständen des Einzelfalls beurteilt werden. Es obliegt dem gebundenen Ermessen des Gerichts, ob es diese Voraussetzung für erfüllt erachtet.« Einordnung: berücksichtigt: die Intensität ist Einzelfallwertung (`Kinderbeistandslage.geboten`).
* § 104a, OGH **RS0130158** (`ECLI:AT:OGH0002:2015:RS0130158`, 1Ob72/15t; 5Ob106/20d; 2020-08-25): »Ein Antragsrecht der Verfahrensbeteiligten oder dritter Personen für die Bestellung eines Kinderbeistands gemäß § 104a Abs 1 Satz 1 AußStrG sieht das Gesetz nicht vor. Der entsprechende Wille des Gesetzgebers (ErläutRV 486 BlgNR XXIV. GP 4), dass die Bestellung nur von Amts wegen erfolgt, kommt in § 104a Abs 1 Satz 1 AußStrG hinreichend klar zum Ausdruck (arg.: „In Verfahren ... ist ... zu bestellen, wenn ...“). „Anträge“ auf Bestellung eines Kinderbeistands ‑ egal ob von Verfahrensparteien oder Dritten eingebracht ‑ sind vom Pflegschaftsgericht als Anregungen zu behandeln. Findet das Gericht aufgrund einer solchen Anregung keinen Grund für die Einleitung eines Verfahrens, so bedarf dies keines Beschlusses und auch keiner Zurückweisung des „Antrags“. Das Gericht hat der Anregung pflichtgemäß nachzugehen; bietet sie jedoch keinen weiteren Anlass zur beschlussmäßigen Erledigung, so muss eine solche nicht deshalb durchgeführt werden, weil der Anreger seine Anregung formwidrig als „Antrag“ bezeichnet hat.« Einordnung: berücksichtigt: Bestellung von Amts wegen, Anträge sind Anregungen.
* § 104a, OGH **RS0130157** (`ECLI:AT:OGH0002:2015:RS0130157`, 1Ob72/15t; 2Ob237/16s; 2017-01-26): »Voraussetzung für die Bestellung eines Kinderbeistands ist gemäß § 104a Abs 1 Satz 1 AußStrG ein gerichtsanhängiges Obsorge‑ oder Kontaktrechtsverfahren. Im Vorfeld und ohne ein solches Verfahren kommt die Bestellung eines Kinderbeistands auch „als vorläufige Maßnahme“ von vornherein nicht in Betracht.« Einordnung: berücksichtigt: ohne anhängiges Verfahren keine Bestellung (`kinderbeistandZuBestellen104a`).
* § 104a, OGH **RS0128195** (`ECLI:AT:OGH0002:2012:RS0128195`, 1Ob78/12w; 10Ob47/14f; 2014-09-30): »Die Entscheidungen darüber, ob der bestellte Kinderbeistand zu Recht abgelehnt wird, ist nicht bloß verfahrensleitender Natur und unterliegt damit nicht der Anfechtungsbeschränkung des § 45 Satz 2 AußStrG.« Einordnung: nicht modelliert: Anfechtung der Entscheidung über die Ablehnung (Abs 4).
* § 105, OGH **RS0127159** (`ECLI:AT:OGH0002:2011:RS0127159`, 2Ob19/11z; 7Ob117/16f; 9Ob90/16z; 4Ob131/17v; 10Ob82/18h; 9Ob4/25s; 8Ob47/26h; 1Ob67/26y; 2026-05-27): »Die Befragung soll vor allem auch dazu dienen, dem Richter oder der Richterin einen persönlichen Eindruck von dem Kind zu verschaffen. Der Anhörung vor dem erkennenden Gericht ist daher grundsätzlich der Vorzug zu geben.« Einordnung: berücksichtigt: Vorrang der Anhörung vor dem erkennenden Gericht (Docstring).
* § 105, OGH **RS0127157** (`ECLI:AT:OGH0002:2011:RS0127157`, 2Ob19/11z; 8Ob47/26h; 2026-05-20): »Das Gebot zur Befragung des Kindes dient dazu, dessen grundsätzliche Einstellung zu den zu beurteilenden Fragen ‑ insbesondere zu seinem Verhältnis zum besuchsberechtigten Elternteil ‑ in Erfahrung zu bringen. Eine Befragung des Kindes zu den „Modalitäten eines allfälligen Kontakts“ sieht das Gesetz nicht vor.« Einordnung: nicht modelliert: Inhalt der Befragung (keine Modalitäten).
* § 105, OGH **RS0129913** (`ECLI:AT:OGH0002:2014:RS0129913`, 3Ob195/14v; 2014-11-19): »Der Nichtanerkennungsgrund nach Art 23 Brüssel IIa-VO liegt auch dann vor, wenn vor der ausländischen Obsorgeentscheidung das 12-jährige verständnisfähige Kind nicht gehört wurde. Das Anhörungsrecht des Kindes hat die Bedeutung eines wesentlichen verfahrensrechtlichen Grundsatzes.« Einordnung: anderes Gesetz (Brüssel IIa-Verordnung, Nichtanerkennung).
* § 105, OGH **RS0127156** (`ECLI:AT:OGH0002:2011:RS0127156`, 2Ob19/11z; 2011-05-30): »Die Verfahrensbestimmung des § 105 AußStrG ist in allen Verfahren über Pflege und Erziehung oder das Recht auf persönlichen Verkehr und daher auch in einem das Besuchsrecht betreffenden Provisorialverfahren nach § 107 Abs 2 AußStrG, beachtlich.« Einordnung: berücksichtigt: § 105 gilt auch im Provisorialverfahren.
* § 106a, OGH **RS0131463** (`ECLI:AT:OGH0002:2017:RS0131463`, 9Ob20/17g; 5Ob10/18h; 8Ob17/18k; 8Ob47/26h; 2026-05-20): »Eine fachliche Stellungnahme der Familien‑ und Jugendgerichtshilfe iSd § 106a Abs 4 AußStrG mag zwar in Einzelfällen im Zusammenhalt mit den anderen Beweismitteln eine ausreichende Grundlage auch für eine Obsorgeentscheidung darstellen, sie ist aber nicht mit einem Sachverständigengutachten iSd §§ 351 ff ZPO gleichzusetzen.« Einordnung: nicht modelliert: Beweiswert der Stellungnahme der Familiengerichtshilfe.
* § 106a, OGH **RS0133936** (`ECLI:AT:OGH0002:2022:RS0133936`, 6Ob162/21y; 2022-02-02): »Den Parteien steht es frei, die Berichterstattung der Familiengerichtshilfe im Rahmen einer mündlichen Verhandlung zum Zwecke der Erörterung des Berichtssubstrats zu beantragen. Den Beteiligten darf nicht das Recht genommen werden, Widersprüche oder Fehler auch in einer mündlichen Verhandlung aufzuzeigen und das Berichtssubstrat zu hinterfragen, um die Beweiskraft des Berichts in Zweifel zu stellen.« Einordnung: nicht modelliert: Erörterung des Berichts auf Antrag.
* § 106a, OGH **RS0130373** (`ECLI:AT:OGH0002:2015:RS0130373`, 7Ob129/15v; 2015-10-16): »Gerichtliche Aufträge an die Familiengerichtshilfe sind verfahrensleitende Beschlüsse und daher erst mit dem Rekurs gegen die Entscheidung über die Hauptsache anfechtbar.« Einordnung: berücksichtigt: Aufträge sind verfahrensleitende Beschlüsse.
* § 106b, OGH **RS0129692** (`ECLI:AT:OGH0002:2014:RS0129692`, 8Ob61/14z; 10Ob47/14f; 8Ob119/14d; 2Ob55/15z; 5Ob65/22b; 2Ob157/22k; 16Ok5/25h; 8Ob142/24a; 4Ob105/25g; 7Ob169/25s; 2026-01-21): »Verfahrensleitende Beschlüsse sind nach § 45 Satz 2 AußStrG deshalb nicht selbständig anfechtbar, weil sie nicht in die Rechtsstellung der Parteien eingreifen. Die Bestellung eines Besuchsmittlers nach § 106b AußStrG greift in die freie Gestaltung des Kontaktrechts durch die Eltern ein. Ein Besuchsmittler wird daher nicht ausschließlich im Rahmen der Stoffsammlung für das Pflegschaftsgericht tätig. Die Bestellung eines Besuchsmittlers ist daher, so wie die Bestellung eines Besuchsbegleiters oder eines Kinderbeistands, selbständig anfechtbar.« Einordnung: berücksichtigt: die Bestellung des Besuchsmittlers ist selbständig anfechtbar (Docstring).

Die übrigen Treffer betreffen andere Fragen oder das AußStrG 1854 (Verlassenschaft, Schätzung, Besuchsrecht vor 2005) und sind nach Gegenstand gelesen, nicht einschlägig: RS0107375, RS0007809, RS0007816, RS0107374, RS0123749, RS0005898, RS0006305, RS0099190, RS0007741, RS0007918, RS0006300, RS0044097, RS0007817, RS0007907, RS0007825, RS0099294, RS0007808, RS0007497, RS0007840, RS0099271, RS0085832, RS0007886, RS0007838, RS0007811, RS0007836, RS0006574, RS0007795, RS0007835, RS0006147, RS0128449, RS0126753, RS0126751, RS0119594, RS0114540, RS0007848, RS0007800, RS0102976, RS0117969, RS0109533, RS0109532, RS0007846, RS0007853, RS0007854, RS0007892, RS0007821, RS0007844, RS0007788, RS0007794, RS0099296, RS0099230, RS0007802, RS0007813, RS0007740, RS0006515, RS0007847, RS0007852, RS0007851, RS0007850, RS0115651, RS0115652, RS0007769, RS0007855, RS0007859, RS0099243, RS0087503, RS0007863, RS0005990, RS0007504, RS0007779, RS0007861, RS0007866, RS0099168, RS0007868, RS0007871, RS0007856, RS0007865, RS0007857, RS0007870.

## Spannungen

* § 105 Abs 1 Satz 2 erlaubt die Anhörung durch andere („kann“); RS0127159 gibt der persönlichen Anhörung den Vorzug. Kein Widerspruch.

## Befunde

* **Ab 14 und vor dem 18. Geburtstag selbst vor Gericht**, auch in Annahme- und Informationsverfahren (`ausstr_kind_verfahrensfaehigkeit_grenze`, `ausstr_kind_minderjaehrigkeit_grenzen`).
* **Kinderbeistand ab 14 nur mit Bedarf und Zustimmung, ab 16 keine Regel** (`ausstr_kind_beistand_alter`).
* **§ 105 gibt für Annahme und Pflege dieselbe Antwort** (eine Funktion `befragung105`).

## Annahmen

* Alter nach § 902 Abs 2 mit § 903 ABGB: vollendet mit Beginn des Geburtstags. Minderjährig ist, wer das 18. Lebensjahr noch nicht vollendet hat (§ 21 Abs 2 ABGB); maßgebend ist der Tag der Verfahrenshandlung, bei § 104 Abs 3 der Tag des Antrags.
* Wird das Kind während eines anhängigen Verfahrens 18, rechnet das Modell nur mit dem eingegebenen Tag. Wie das Verfahren sonst fortzuführen ist, ist nicht geregelt; in den abgefragten Rechtssätzen fand sich dazu nichts.
* Bei §§ 104 Abs 1 Satz 2, 106, 106a und 106b wird die Minderjährigkeit vorausgesetzt; diese Funktionen haben kein Geburtsdatum.
* „soweit“ in § 105 Abs 2 als Ganzes; ein teilweises Unterbleiben ist nicht erfasst.

## Nicht modelliert

* **Ablehnung** des Kinderbeistands und der Familiengerichtshilfe (@nicht-modelliert 20003047/p104a/abs4: Verweis auf die Regeln über Sachverständige).
* **§ 104a Abs 2 Satz 1 und 2:** Kontaktpflege, Verschwiegenheit (@nicht-modelliert 20003047/p104a/abs2/satz1: Verhaltenspflicht ohne prüfbare Folge) (@nicht-modelliert 20003047/p104a/abs2/satz2: Verschwiegenheit ohne Folge im Gesetz).
* **§ 104a Abs 5 Satz 3:** Abschlussgespräch (@nicht-modelliert 20003047/p104a/abs5/satz3: Verhaltenspflicht ohne prüfbare Folge).
* **§ 106a Abs 2 Satz 4, Abs 3 Satz 2, Abs 4:** (@nicht-modelliert 20003047/p106a/abs2/satz4: Ausnahme vom § 20 Abs 1) (@nicht-modelliert 20003047/p106a/abs3/satz2: Verschwiegenheit) (@nicht-modelliert 20003047/p106a/abs4/satz1: Form des Berichts) (@nicht-modelliert 20003047/p106a/abs4/satz2: Ablehnung wie Sachverständige).
* **§ 106c Abs 1 und 3:** (@nicht-modelliert 20003047/p106c/abs1/satz1: Verordnungsermächtigung) (@nicht-modelliert 20003047/p106c/abs1/satz2: Ausstattung der Räume) (@nicht-modelliert 20003047/p106c/abs3/satz1: Beamtenbegriff des StGB) (@nicht-modelliert 20003047/p106c/abs3/satz2: Dienstausweis).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 104 bis 106c AußStrG, §§ 105 Abs 2 und 90 Abs 2 Satz 2, OGH RS0130157, RS0134494, RS0133201, RS0127159 (Verfahrensfähigkeit, Kinderbeistand, Befragung, Familiengerichtshilfe) | `ausstr_kind_verfahrensfaehigkeit_grenze`, `ausstr_kind_beistand_alter`, `ausstr_kind_befragung`

namespace AustrianLawLean.AussStrG.MinderjaehrigeImVerfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang)
open AustrianLawLean.AussStrG.Geltung (nurGeltend nurAb anwendbar104Abs3 fassungAb104a1 fassungAb104a fassungAb106a fassungAb106a3)
open AustrianLawLean.AussStrG.Adoptionsverfahren (Befragung105 befragung105 anhoerungDurchAndere105)

/-- Der Gegenstand, in dem § 104 gilt. -/
inductive Gegenstand104 where
  /-- Pflege und Erziehung. -/
  | pflegeErziehung
  /-- Persönliche Kontakte. -/
  | persoenlicheKontakte
  /-- Annahme an Kindes statt (§ 90 Abs 2 Satz 2: § 104 sinngemäß). -/
  | annahmeAnKindesStatt
  /-- Informationsansprüche nach § 189 ABGB (OGH RS0133201). -/
  | information189
  /-- Ein anderes Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ist die Person am Tag `tag` minderjährig, also noch nicht 18 (§ 21 Abs 2 ABGB)? Am 18. Geburtstag nicht mehr (`vollendetAmAnfang`, Geburt am 29. Februar: im Nicht-Schaltjahr am 28. Februar). -/
def minderjaehrigAm (tag geburtstag : Datum) : Bool := !vollendetAmAnfang geburtstag tag 18

/-- **§ 104 Abs 1 Satz 1 (mit § 90 Abs 2 Satz 2):** Kann die oder der Minderjährige selbst vor Gericht handeln? Ja, ab dem vollendeten 14. Lebensjahr in Verfahren über Pflege und Erziehung oder die persönlichen Kontakte, sinngemäß in Annahmeverfahren und nach RS0133201 im Informationsverfahren. Sonst, auch für Volljährige, sagt § 104 nichts. Maßgebend ist der Tag der Verfahrenshandlung (`tag`): § 104 spricht vom Minderjährigen, der handelt (§ 21 Abs 2 ABGB: noch nicht 18); mit der Volljährigkeit erlischt die Obsorge (§ 183 Abs 1 ABGB). Wie ein beim 18. Geburtstag anhängiges Verfahren fortzuführen ist, ist nicht modelliert.
    * @key 20003047/p104/abs1/satz1
    * @key 20003047/p90/abs2/satz2 -/
def selbststaendigHandeln104 (tag geburtstag : Datum) (g : Gegenstand104) : Option Ausgang :=
  nurGeltend 104 1 tag
    (if g != .anderes && vollendetAmAnfang geburtstag tag 14 && minderjaehrigAm tag geburtstag then .besteht else .nichtGeregelt)

/-- **§ 104 Abs 1 Satz 2:** Muss das Gericht dafür sorgen, dass das Kind seine Verfahrensrechte wirksam wahrnehmen kann? Soweit die Verständnisfähigkeit es erfordert.
    * @key 20003047/p104/abs1/satz2 -/
def gerichtSorgtFuerRechte104 (tag : Datum) (verstaendnisfaehigkeitErfordertEs : Wertung) : Option Ausgang :=
  nurGeltend 104 1 tag (Ausgang.ausWertung verstaendnisfaehigkeitErfordertEs)

/-- Wer für das Kind einen Antrag gestellt hat. -/
inductive Antragslage104 where
  /-- Kind und gesetzlicher Vertreter haben übereinstimmende Anträge gestellt. -/
  | uebereinstimmend
  /-- Die Anträge stimmen nicht überein. -/
  | abweichend
  deriving DecidableEq, Repr

/-- **§ 104 Abs 2:** Sind alle Anträge inhaltlich zu berücksichtigen? Ja, wenn die Anträge des Kindes und des gesetzlichen Vertreters abweichen (die Befugnis des Vertreters bleibt unberührt, Satz 1).
    * @key 20003047/p104/abs2/satz1
    * @key 20003047/p104/abs2/satz2 -/
def alleAntraegeZuBeruecksichtigen104 (tag : Datum) (l : Antragslage104) : Option Ausgang :=
  nurGeltend 104 2 tag (match l with | .abweichend => .besteht | .uebereinstimmend => .nichtGeregelt)

/-- **§ 104 Abs 3 (mit § 204 Abs 5):** Verfahrenshilfe durch Beigebung eines Rechtsanwalts ohne vorherige Prüfung der vermögensrechtlichen Voraussetzungen? Ja, auf Antrag, wenn das Kind am Tag des Antrags (`tag`) 14 und noch minderjährig ist, sich im Revisionsrekursverfahren vor dem OGH befindet und keine Vertretung nach § 6 hat. Kein Ergebnis, wenn die anzufechtende Entscheidung bis 31. Dezember 2004 erging.
    * @key 20003047/p104/abs3/satz1 -/
def verfahrenshilfeRevisionsrekurs104 (tag anzufechtendeEntscheidung geburtstag : Datum) (revisionsrekursVorOgh ohneVertretung antrag : Bool) : Option Ausgang :=
  if !anwendbar104Abs3 anzufechtendeEntscheidung then none
  else nurGeltend 104 3 tag
    (if revisionsrekursVorOgh && ohneVertretung && antrag && vollendetAmAnfang geburtstag tag 14 && minderjaehrigAm tag geburtstag then .besteht else .nichtGeregelt)

/-- **§ 104 Abs 3 Satz 2:** Sind die Voraussetzungen der Verfahrenshilfe nachträglich zu prüfen und über eine Nachzahlung zu entscheiden? Nach Abschluss des Revisionsrekursverfahrens.
    * @key 20003047/p104/abs3/satz2 -/
def nachpruefung104 (tag : Datum) (revisionsrekursverfahrenAbgeschlossen : Bool) : Option Ausgang :=
  nurGeltend 104 3 tag (if revisionsrekursverfahrenAbgeschlossen then .besteht else .nichtGeregelt)

/-- Die Umstände der Bestellung eines Kinderbeistands. -/
structure Kinderbeistandslage where
  /-- Ein Obsorge- oder Kontaktrechtsverfahren ist gerichtsanhängig (OGH RS0130157). -/
  verfahrenAnhaengig : Bool
  /-- Bei besonderem Bedarf. -/
  besondererBedarf : Wertung
  /-- Zustimmung des Minderjährigen. -/
  zustimmung : Bool
  /-- Im Hinblick auf die Intensität der Auseinandersetzung geboten (Einzelfallermessen, OGH RS0126752). -/
  geboten : Wertung
  /-- Dem Gericht stehen geeignete Personen zur Verfügung. -/
  geeignetePersonVorhanden : Bool

/-- **§ 104a Abs 1 Satz 1:** Ist ein Kinderbeistand zu bestellen? Unter 14 Jahren, wenn geboten und eine geeignete Person verfügbar ist; ab 14 und unter 16 zusätzlich nur bei besonderem Bedarf und mit Zustimmung. Ohne anhängiges Verfahren nicht (RS0130157). Ab 16 sagt die Bestimmung nichts. Die Bestellung erfolgt von Amts wegen; Anträge sind Anregungen (RS0130158).
    * @key 20003047/p104a/abs1/satz1 -/
def kinderbeistandZuBestellen104a (tag geburtstag : Datum) (l : Kinderbeistandslage) : Option Ausgang :=
  nurAb fassungAb104a1 tag
    (if !l.verfahrenAnhaengig then .ausgeschlossen
     else if vollendetAmAnfang geburtstag tag 16 then .nichtGeregelt
     else
       let grund := Wertung.und l.geboten (Wertung.ofBool l.geeignetePersonVorhanden)
       let w := if vollendetAmAnfang geburtstag tag 14
         then Wertung.und grund (Wertung.und l.besondererBedarf (Wertung.ofBool l.zustimmung))
         else grund
       Ausgang.ausWertung w)

/-- **§ 104a Abs 1 Satz 2:** Darf diese Person bestellt werden? Nur vom Bundesministerium für Justiz oder in dessen Auftrag von der Justizbetreuungsagentur Namhaftgemachte.
    * @key 20003047/p104a/abs1/satz2
    * @key 20003047/p104a/abs1/satz3 -/
def bestellbar104a (tag : Datum) (namhaftGemacht : Bool) : Option Ausgang :=
  nurAb fassungAb104a1 tag (if namhaftGemacht then .nichtGeregelt else .ausgeschlossen)

/-- Die Rechte des Kinderbeistands. -/
inductive Recht104a where
  /-- Akteneinsicht. -/
  | akteneinsicht
  /-- Verständigung von allen Terminen. -/
  | terminverstaendigung
  /-- Teilnahme an allen mündlichen Verhandlungen. -/
  | verhandlungsteilnahme
  /-- Begleitung zu Beweisaufnahmen außerhalb der Verhandlung auf Wunsch des Kindes. -/
  | begleitungBeweisaufnahme (wunschDesKindes : Bool)
  /-- Übersendung aller Anträge der Parteien. -/
  | antraegeUebersendung
  /-- Äußerung der Meinung des Kindes vor Gericht. -/
  | meinungAeussern (einvernehmenMitKind : Bool)
  /-- Verfahrenshandlungen oder rechtsgeschäftliche Vertretung für das Kind. -/
  | verfahrenshandlungFuerKind
  deriving DecidableEq, Repr

/-- **§ 104a Abs 2 Satz 3 und Abs 3:** Hat der Kinderbeistand dieses Recht? Verfahrenshandlungen und Vertretung nie (OGH RS0134494).
    * @key 20003047/p104a/abs2/satz3
    * @key 20003047/p104a/abs3/satz1
    * @key 20003047/p104a/abs3/satz2
    * @key 20003047/p104a/abs3/satz3
    * @key 20003047/p104a/abs3/satz4 -/
def rechtKinderbeistand104a (tag : Datum) (r : Recht104a) : Option Ausgang :=
  nurAb fassungAb104a tag
    (match r with
     | .akteneinsicht | .terminverstaendigung | .verhandlungsteilnahme | .antraegeUebersendung => .besteht
     | .begleitungBeweisaufnahme wunsch => if wunsch then .besteht else .nichtGeregelt
     | .meinungAeussern einvernehmen => if einvernehmen then .besteht else .nichtGeregelt
     | .verfahrenshandlungFuerKind => .ausgeschlossen)

/-- Wie weit die Bestellung reicht. -/
inductive Dauer104a where
  /-- Die Bestellung besteht noch. -/
  | dauert
  /-- Sie ist mit der rechtskräftigen Erledigung der Sache beendet. -/
  | beendet
  /-- Sie ist wegen eines weiteren Verfahrens verlängert, längstens bis zu dessen Abschluss. -/
  | verlaengert
  deriving DecidableEq, Repr

/-- **§ 104a Abs 5 Satz 1 und 4:** Dauert die Bestellung? Sie endet mit der rechtskräftigen Erledigung der Sache; wird während der Bestellung ein weiteres Obsorge- oder Kontaktverfahren über dieselben Kinder anhängig, verlängert sie sich bis längstens zu dessen Abschluss.
    * @key 20003047/p104a/abs5/satz1
    * @key 20003047/p104a/abs5/satz4 -/
def dauerKinderbeistand104a (tag : Datum) (sacheRechtskraeftigErledigt weiteresVerfahrenWaehrendBestellung weiteresVerfahrenAbgeschlossen : Bool) : Option Dauer104a :=
  nurAb fassungAb104a tag
    (if !sacheRechtskraeftigErledigt then .dauert
     else if weiteresVerfahrenWaehrendBestellung && !weiteresVerfahrenAbgeschlossen then .verlaengert
     else .beendet)

/-- **§ 104a Abs 5 Satz 2 und Abs 6 Satz 2:** Enthebung. Vorher kann das Gericht entheben, wenn es das Wohl erfordert (‚kann‘); liegt ein wichtiger Grund zum Widerruf der Namhaftmachung vor, hat es zu entheben.
    * @key 20003047/p104a/abs5/satz2
    * @key 20003047/p104a/abs6/satz1
    * @key 20003047/p104a/abs6/satz2 -/
def enthebung104a (tag : Datum) (wohlErfordert wichtigerGrundLiegtVor : Wertung) : Option Ausgang :=
  nurAb fassungAb104a tag (Ausgang.ausWertung (Wertung.oder wohlErfordert wichtigerGrundLiegtVor))

/-- **§ 105 Abs 1 Satz 1 und Abs 2:** Hat das Gericht das Kind persönlich zu befragen? Dieselbe Funktion wie beim Annahmeverfahren (`befragung105`): unterbleibt, wenn das Wohl gefährdet wäre oder eine überlegte Äußerung offenbar nicht zu erwarten ist. Gilt auch im Provisorialverfahren (OGH RS0127156). Für Volljährige am Tag der Befragung (`tag`) sagt § 105 nichts.
    * @key 20003047/p105/abs1/satz1
    * @key 20003047/p105/abs2 -/
def befragungInPflegeUndKontakt105 (tag geburtstag : Datum) (b : Befragung105) : Option Ausgang :=
  nurGeltend 105 1 tag (if minderjaehrigAm tag geburtstag then befragung105 b else .nichtGeregelt)

/-- **§ 105 Abs 1 Satz 2:** Kann das Kind auch durch andere gehört werden? Unter zehn Jahren, oder wenn Entwicklung oder Gesundheitszustand es erfordern oder sonst keine ernsthafte, unbeeinflusste Meinung zu erwarten ist. Dem Gericht ist die persönliche Anhörung grundsätzlich vorzuziehen (RS0127159).
    * @key 20003047/p105/abs1/satz2 -/
def anhoerungDurchAndereInPflege105 (tag geburtstag : Datum) (entwicklungOderGesundheitErfordert ernsthafteMeinungNichtZuErwarten : Wertung) : Option Ausgang :=
  nurGeltend 105 1 tag
    (if minderjaehrigAm tag geburtstag
     then anhoerungDurchAndere105 (vollendetAmAnfang geburtstag tag 10) entwicklungOderGesundheitErfordert ernsthafteMeinungNichtZuErwarten
     else .nichtGeregelt)

/-- **§ 106:** Kann der Kinder- und Jugendhilfeträger vor Verfügungen über Pflege und Erziehung oder über die persönlichen Kontakte gehört werden? Ja (‚kann‘, nicht ‚muss‘).
    * @key 20003047/p106/t1 -/
def kjhtKannGehoertWerden106 (tag : Datum) (verfuegungUeberPflegeOderKontakte : Bool) : Option Ausgang :=
  nurGeltend 106 1 tag (if verfuegungUeberPflegeOderKontakte then .besteht else .nichtGeregelt)

/-- **§ 106a Abs 1:** Unterstützt die Familiengerichtshilfe auf Auftrag des Gerichts? In Verfahren über Obsorge oder persönliche Kontakte bei der Sammlung der Entscheidungsgrundlagen, der Anbahnung einer Einigung und der Information der Parteien. Aufträge sind verfahrensleitende Beschlüsse (RS0130373).
    * @key 20003047/p106a/abs1 -/
def familiengerichtshilfeAuftrag106a (tag : Datum) (obsorgeOderKontaktverfahren : Bool) : Option Ausgang :=
  nurAb fassungAb106a tag (if obsorgeOderKontaktverfahren then .besteht else .nichtGeregelt)

/-- **§ 106a Abs 2 Satz 1 bis 3:** Zwangsmittel nach § 79 Abs 2 gegen Personen, die ihre Mitwirkungspflicht verletzen (das Gericht kann, wenn angemessen). Wer das Kind in Obhut hat, muss den unmittelbaren Kontakt dulden.
    * @key 20003047/p106a/abs2/satz1
    * @key 20003047/p106a/abs2/satz2
    * @key 20003047/p106a/abs2/satz3 -/
def zwangsmittelBeiMitwirkungsverletzung106a (tag : Datum) (pflichtVerletzt angemessen : Wertung) : Option Ausgang :=
  nurAb fassungAb106a tag (Ausgang.ausWertung (Wertung.und pflichtVerletzt angemessen))

/-- Wen § 106a Abs 3 zur Auskunft verpflichtet. -/
inductive Stelle106a where
  /-- Sicherheitsbehörden, Staatsanwaltschaften, Gerichte. -/
  | behoerde
  /-- Einrichtungen zur Unterrichtung, Betreuung und Behandlung Minderjähriger. -/
  | einrichtung
  /-- Der Kinder- und Jugendhilfeträger. -/
  | kjht
  /-- Eine andere Person oder Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Umfang der Pflicht nach § 106a Abs 3. -/
inductive Auskunft106a where
  /-- Auskunft und Einsicht in Akten und Aufzeichnungen. -/
  | auskunftUndEinsicht
  /-- Nur Auskunft. -/
  | nurAuskunft
  /-- Abs 3 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 106a Abs 3 Satz 1:** Was schulden diese Stellen der Familiengerichtshilfe? Behörden und Einrichtungen Auskunft und Akteneinsicht, der Kinder- und Jugendhilfeträger nur Auskunft.
    * @key 20003047/p106a/abs3/satz1 -/
def auskunftAnFamiliengerichtshilfe106a (tag : Datum) (s : Stelle106a) : Option Auskunft106a :=
  nurAb fassungAb106a3 tag
    (match s with
     | .behoerde | .einrichtung => .auskunftUndEinsicht
     | .kjht => .nurAuskunft
     | .andere => .nichtGeregelt)

/-- Die Anlässe des § 106b Satz 3. -/
inductive Anlass106b where
  /-- Vorbereitung der persönlichen Kontakte zum getrennt lebenden Elternteil. -/
  | vorbereitung
  /-- Übergabe des Kindes an diesen. -/
  | uebergabe
  /-- Rückgabe durch diesen. -/
  | rueckgabe
  /-- Ein anderer Anlass. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 106b Satz 1:** Kann das Gericht die Familiengerichtshilfe als Besuchsmittler einsetzen? Im Verfahren zur Regelung oder zwangsweisen Durchsetzung des Kontaktrechts. Die Bestellung ist selbständig anfechtbar (RS0129692).
    * @key 20003047/p106b/t1/satz1
    * @key 20003047/p106b/t1/satz2 -/
def besuchsmittler106b (tag : Datum) (kontaktregelungOderDurchsetzung : Bool) : Option Ausgang :=
  nurAb fassungAb106a tag (if kontaktregelungOderDurchsetzung then .besteht else .nichtGeregelt)

/-- **§ 106b Satz 3 und 4:** Darf der Besuchsmittler bei diesem Anlass anwesend sein? Bei Vorbereitung, Übergabe und Rückgabe; dem Gericht berichtet er auf dessen Ersuchen (Satz 4).
    * @key 20003047/p106b/t1/satz3 -/
def besuchsmittlerAnwesenheit106b (tag : Datum) (a : Anlass106b) : Option Ausgang :=
  nurAb fassungAb106a tag (match a with | .anderer => .nichtGeregelt | _ => .besteht)

/-- **§ 106b Satz 4:** Hat der Besuchsmittler dem Gericht zu berichten? Auf dessen Ersuchen, schriftlich oder in der mündlichen Verhandlung.
    * @key 20003047/p106b/t1/satz4 -/
def besuchsmittlerBericht106b (tag : Datum) (gerichtErsucht : Bool) : Option Ausgang :=
  nurAb fassungAb106a tag (if gerichtErsucht then .besteht else .nichtGeregelt)

/-- Welche Stelle für ein Bezirksgericht als Familiengerichtshilfe arbeitet. -/
inductive Stelle106c where
  /-- Die eingerichtete Familiengerichtshilfe. -/
  | familiengerichtshilfe
  /-- In Wien ohne eigene Einrichtung die Wiener Jugendgerichtshilfe. -/
  | wienerJugendgerichtshilfe
  /-- § 106c sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 106c Abs 1 und 2:** Wer arbeitet für das Bezirksgericht? Ist eine Familiengerichtshilfe durch Verordnung eingerichtet, diese; in Wien sonst die Jugendgerichtshilfe.
    * @key 20003047/p106c/abs2 -/
def familiengerichtshilfeStelle106c (tag : Datum) (bezirksgerichtInWien fuerGerichtEingerichtet : Bool) : Option Stelle106c :=
  nurAb fassungAb106a tag
    (if fuerGerichtEingerichtet then .familiengerichtshilfe else if bezirksgerichtInWien then .wienerJugendgerichtshilfe else .nichtGeregelt)

/-- § 104 Abs 1: 13 Jahre und 364 Tage reichen nicht, der 14. Geburtstag schon; in anderen Verfahren nichts; in Annahme und Information gilt dasselbe. -/
theorem ausstr_kind_verfahrensfaehigkeit_grenze :
    selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨2012, 3, 2⟩ .pflegeErziehung = some .nichtGeregelt ∧ selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨2012, 3, 1⟩ .pflegeErziehung = some .besteht ∧
    selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ .persoenlicheKontakte = some .besteht ∧ selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ .annahmeAnKindesStatt = some .besteht ∧
    selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ .information189 = some .besteht ∧ selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ .anderes = some .nichtGeregelt ∧
    selbststaendigHandeln104 ⟨2013, 1, 31⟩ ⟨1998, 1, 1⟩ .pflegeErziehung = none := by decide

/-- § 104 Abs 1 Satz 2, Abs 2: Sorgfaltspflicht nach der Wertung; abweichende Anträge sind alle zu berücksichtigen. -/
theorem ausstr_kind_rechte_und_antraege :
    gerichtSorgtFuerRechte104 ⟨2026, 1, 1⟩ .ja = some .besteht ∧ gerichtSorgtFuerRechte104 ⟨2026, 1, 1⟩ .offen = some .offen ∧
    alleAntraegeZuBeruecksichtigen104 ⟨2026, 1, 1⟩ .abweichend = some .besteht ∧ alleAntraegeZuBeruecksichtigen104 ⟨2026, 1, 1⟩ .uebereinstimmend = some .nichtGeregelt := by decide

/-- § 104 Abs 3: jede der vier Voraussetzungen ist nötig; Entscheidungen bis Ende 2004 sind nicht erfasst. -/
theorem ausstr_kind_verfahrenshilfe_grenze :
    verfahrenshilfeRevisionsrekurs104 ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ ⟨2012, 3, 1⟩ true true true = some .besteht ∧
    verfahrenshilfeRevisionsrekurs104 ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ ⟨2012, 3, 2⟩ true true true = some .nichtGeregelt ∧
    verfahrenshilfeRevisionsrekurs104 ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ ⟨2010, 3, 1⟩ false true true = some .nichtGeregelt ∧
    verfahrenshilfeRevisionsrekurs104 ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ ⟨2010, 3, 1⟩ true false true = some .nichtGeregelt ∧
    verfahrenshilfeRevisionsrekurs104 ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ ⟨2010, 3, 1⟩ true true false = some .nichtGeregelt ∧
    verfahrenshilfeRevisionsrekurs104 ⟨2026, 3, 1⟩ ⟨2004, 12, 31⟩ ⟨1990, 3, 1⟩ true true true = none ∧
    nachpruefung104 ⟨2026, 1, 1⟩ true = some .besteht ∧ nachpruefung104 ⟨2026, 1, 1⟩ false = some .nichtGeregelt := by decide

/-- § 104a Abs 1: unter 14 ohne Bedarf und Zustimmung, mit 14 und 15 nur mit beidem, ab 16 keine Regel, ohne Verfahren nie. -/
theorem ausstr_kind_beistand_alter :
    let l : Kinderbeistandslage := { verfahrenAnhaengig := true, besondererBedarf := .nein, zustimmung := false, geboten := .ja, geeignetePersonVorhanden := true }
    kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2012, 3, 2⟩ l = some .besteht ∧ kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2012, 3, 1⟩ l = some .nichtGeregelt ∧
    kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2012, 3, 1⟩ { l with besondererBedarf := .ja, zustimmung := true } = some .besteht ∧
    kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2012, 3, 1⟩ { l with besondererBedarf := .ja } = some .nichtGeregelt ∧
    kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2010, 3, 2⟩ { l with besondererBedarf := .ja, zustimmung := true } = some .besteht ∧
    kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2010, 3, 1⟩ { l with besondererBedarf := .ja, zustimmung := true } = some .nichtGeregelt ∧
    kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2020, 3, 1⟩ { l with verfahrenAnhaengig := false } = some .ausgeschlossen ∧
    kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2020, 3, 1⟩ { l with geeignetePersonVorhanden := false } = some .nichtGeregelt ∧
    kinderbeistandZuBestellen104a ⟨2026, 3, 1⟩ ⟨2020, 3, 1⟩ { l with geboten := .offen } = some .offen ∧
    bestellbar104a ⟨2026, 1, 1⟩ false = some .ausgeschlossen ∧ bestellbar104a ⟨2026, 1, 1⟩ true = some .nichtGeregelt := by decide

/-- § 104a Abs 3, 5 und 6: Rechte ja, Vertretung nie; Ende mit Rechtskraft oder Verlängerung; Enthebung bei Wohl oder wichtigem Grund. -/
theorem ausstr_kind_beistand_rechte_und_ende :
    rechtKinderbeistand104a ⟨2026, 1, 1⟩ .akteneinsicht = some .besteht ∧ rechtKinderbeistand104a ⟨2026, 1, 1⟩ .verfahrenshandlungFuerKind = some .ausgeschlossen ∧
    rechtKinderbeistand104a ⟨2026, 1, 1⟩ (.meinungAeussern true) = some .besteht ∧ rechtKinderbeistand104a ⟨2026, 1, 1⟩ (.meinungAeussern false) = some .nichtGeregelt ∧
    rechtKinderbeistand104a ⟨2026, 1, 1⟩ (.begleitungBeweisaufnahme false) = some .nichtGeregelt ∧ rechtKinderbeistand104a ⟨2010, 6, 30⟩ .akteneinsicht = none ∧
    dauerKinderbeistand104a ⟨2026, 1, 1⟩ false false false = some .dauert ∧ dauerKinderbeistand104a ⟨2026, 1, 1⟩ true false false = some .beendet ∧
    dauerKinderbeistand104a ⟨2026, 1, 1⟩ true true false = some .verlaengert ∧ dauerKinderbeistand104a ⟨2026, 1, 1⟩ true true true = some .beendet ∧
    enthebung104a ⟨2026, 1, 1⟩ .nein .ja = some .besteht ∧ enthebung104a ⟨2026, 1, 1⟩ .nein .nein = some .nichtGeregelt ∧ enthebung104a ⟨2026, 1, 1⟩ .ja .nein = some .besteht := by decide

/-- § 105: die Ausnahmen lassen die Befragung entfallen, offen bleibt offen; unter zehn kann durch andere gehört werden. -/
theorem ausstr_kind_befragung :
    befragungInPflegeUndKontakt105 ⟨2026, 1, 1⟩ ⟨2016, 1, 1⟩ ⟨.nein, .nein⟩ = some .besteht ∧ befragungInPflegeUndKontakt105 ⟨2026, 1, 1⟩ ⟨2016, 1, 1⟩ ⟨.ja, .nein⟩ = some .ausgeschlossen ∧
    befragungInPflegeUndKontakt105 ⟨2026, 1, 1⟩ ⟨2016, 1, 1⟩ ⟨.nein, .ja⟩ = some .ausgeschlossen ∧ befragungInPflegeUndKontakt105 ⟨2026, 1, 1⟩ ⟨2016, 1, 1⟩ ⟨.offen, .nein⟩ = some .offen ∧
    anhoerungDurchAndereInPflege105 ⟨2026, 3, 1⟩ ⟨2016, 3, 2⟩ .nein .nein = some .besteht ∧ anhoerungDurchAndereInPflege105 ⟨2026, 3, 1⟩ ⟨2016, 3, 1⟩ .nein .nein = some .nichtGeregelt ∧
    anhoerungDurchAndereInPflege105 ⟨2017, 4, 25⟩ ⟨2016, 3, 2⟩ .nein .nein = none := by decide

/-- §§ 106 und 106a: der KJHT kann gehört werden; Familiengerichtshilfe und Zwangsmittel; der KJHT schuldet nur Auskunft. -/
theorem ausstr_kind_familiengerichtshilfe :
    kjhtKannGehoertWerden106 ⟨2026, 1, 1⟩ true = some .besteht ∧ kjhtKannGehoertWerden106 ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧
    familiengerichtshilfeAuftrag106a ⟨2026, 1, 1⟩ true = some .besteht ∧ familiengerichtshilfeAuftrag106a ⟨2013, 1, 11⟩ true = none ∧
    familiengerichtshilfeAuftrag106a ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧
    zwangsmittelBeiMitwirkungsverletzung106a ⟨2026, 1, 1⟩ .ja .ja = some .besteht ∧ zwangsmittelBeiMitwirkungsverletzung106a ⟨2026, 1, 1⟩ .ja .nein = some .nichtGeregelt ∧
    auskunftAnFamiliengerichtshilfe106a ⟨2026, 1, 1⟩ .behoerde = some .auskunftUndEinsicht ∧ auskunftAnFamiliengerichtshilfe106a ⟨2026, 1, 1⟩ .kjht = some .nurAuskunft ∧
    auskunftAnFamiliengerichtshilfe106a ⟨2026, 1, 1⟩ .andere = some .nichtGeregelt ∧ auskunftAnFamiliengerichtshilfe106a ⟨2017, 4, 25⟩ .kjht = none := by decide

/-- §§ 106b und 106c: Besuchsmittler nur im Kontaktverfahren, anwesend bei Vorbereitung, Übergabe, Rückgabe; in Wien ersetzt die Jugendgerichtshilfe die fehlende Einrichtung. -/
theorem ausstr_kind_besuchsmittler_und_stelle :
    besuchsmittler106b ⟨2026, 1, 1⟩ true = some .besteht ∧ besuchsmittler106b ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧
    besuchsmittlerAnwesenheit106b ⟨2026, 1, 1⟩ .uebergabe = some .besteht ∧ besuchsmittlerAnwesenheit106b ⟨2026, 1, 1⟩ .anderer = some .nichtGeregelt ∧
    besuchsmittlerBericht106b ⟨2026, 1, 1⟩ true = some .besteht ∧ besuchsmittlerBericht106b ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧
    familiengerichtshilfeStelle106c ⟨2026, 1, 1⟩ true false = some .wienerJugendgerichtshilfe ∧ familiengerichtshilfeStelle106c ⟨2026, 1, 1⟩ false false = some .nichtGeregelt ∧
    familiengerichtshilfeStelle106c ⟨2026, 1, 1⟩ true true = some .familiengerichtshilfe := by decide

/-- Jede Antwort beginnt an ihrem Tag, nicht einen Tag davor (§§ 104 bis 106c). -/
theorem ausstr_kind_geltungsbeginn :
    let b : Befragung105 := ⟨.nein, .nein⟩
    let l : Kinderbeistandslage := ⟨true, .ja, true, .ja, true⟩
    (selbststaendigHandeln104 ⟨2013, 1, 31⟩ ⟨2000, 1, 1⟩ .pflegeErziehung).isNone ∧ (selbststaendigHandeln104 ⟨2013, 2, 1⟩ ⟨2000, 1, 1⟩ .pflegeErziehung).isSome ∧
    (gerichtSorgtFuerRechte104 ⟨2013, 1, 31⟩ .ja).isNone ∧ (gerichtSorgtFuerRechte104 ⟨2013, 2, 1⟩ .ja).isSome ∧
    (alleAntraegeZuBeruecksichtigen104 ⟨2004, 12, 31⟩ .abweichend).isNone ∧ (alleAntraegeZuBeruecksichtigen104 ⟨2005, 1, 1⟩ .abweichend).isSome ∧
    (nachpruefung104 ⟨2004, 12, 31⟩ true).isNone ∧ (nachpruefung104 ⟨2005, 1, 1⟩ true).isSome ∧
    (kinderbeistandZuBestellen104a ⟨2013, 1, 31⟩ ⟨2015, 1, 1⟩ l).isNone ∧ (kinderbeistandZuBestellen104a ⟨2013, 2, 1⟩ ⟨2015, 1, 1⟩ l).isSome ∧
    (bestellbar104a ⟨2013, 1, 31⟩ true).isNone ∧ (bestellbar104a ⟨2013, 2, 1⟩ true).isSome ∧
    (rechtKinderbeistand104a ⟨2010, 6, 30⟩ .akteneinsicht).isNone ∧ (rechtKinderbeistand104a ⟨2010, 7, 1⟩ .akteneinsicht).isSome ∧
    (dauerKinderbeistand104a ⟨2010, 6, 30⟩ false false false).isNone ∧ (dauerKinderbeistand104a ⟨2010, 7, 1⟩ false false false).isSome ∧
    (enthebung104a ⟨2010, 6, 30⟩ .ja .ja).isNone ∧ (enthebung104a ⟨2010, 7, 1⟩ .ja .ja).isSome ∧
    (befragungInPflegeUndKontakt105 ⟨2017, 4, 25⟩ ⟨2010, 1, 1⟩ b).isNone ∧ (befragungInPflegeUndKontakt105 ⟨2017, 4, 26⟩ ⟨2010, 1, 1⟩ b).isSome ∧
    (anhoerungDurchAndereInPflege105 ⟨2017, 4, 25⟩ ⟨2015, 1, 1⟩ .nein .nein).isNone ∧ (anhoerungDurchAndereInPflege105 ⟨2017, 4, 26⟩ ⟨2015, 1, 1⟩ .nein .nein).isSome ∧
    (kjhtKannGehoertWerden106 ⟨2017, 4, 25⟩ true).isNone ∧ (kjhtKannGehoertWerden106 ⟨2017, 4, 26⟩ true).isSome ∧
    (familiengerichtshilfeAuftrag106a ⟨2013, 1, 11⟩ true).isNone ∧ (familiengerichtshilfeAuftrag106a ⟨2013, 1, 12⟩ true).isSome ∧
    (zwangsmittelBeiMitwirkungsverletzung106a ⟨2013, 1, 11⟩ .ja .ja).isNone ∧ (zwangsmittelBeiMitwirkungsverletzung106a ⟨2013, 1, 12⟩ .ja .ja).isSome ∧
    (auskunftAnFamiliengerichtshilfe106a ⟨2017, 4, 25⟩ .kjht).isNone ∧ (auskunftAnFamiliengerichtshilfe106a ⟨2017, 4, 26⟩ .kjht).isSome ∧
    (besuchsmittler106b ⟨2013, 1, 11⟩ true).isNone ∧ (besuchsmittler106b ⟨2013, 1, 12⟩ true).isSome ∧
    (besuchsmittlerAnwesenheit106b ⟨2013, 1, 11⟩ .uebergabe).isNone ∧ (besuchsmittlerAnwesenheit106b ⟨2013, 1, 12⟩ .uebergabe).isSome ∧
    (besuchsmittlerBericht106b ⟨2013, 1, 11⟩ true).isNone ∧ (besuchsmittlerBericht106b ⟨2013, 1, 12⟩ true).isSome ∧
    (familiengerichtshilfeStelle106c ⟨2013, 1, 11⟩ true false).isNone ∧ (familiengerichtshilfeStelle106c ⟨2013, 1, 12⟩ true false).isSome := by decide

/-- § 104 Abs 3: die Verfahrenshilfe beim Revisionsrekurs ab dem 1. Jänner 2005. -/
theorem ausstr_kind_verfahrenshilfe_beginn :
    (verfahrenshilfeRevisionsrekurs104 ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ ⟨1990, 1, 1⟩ true true true).isNone ∧
    (verfahrenshilfeRevisionsrekurs104 ⟨2005, 1, 1⟩ ⟨2005, 1, 1⟩ ⟨1990, 1, 1⟩ true true true).isSome := by decide

/-- §§ 104 und 105 mit § 21 Abs 2 ABGB: am Tag vor dem 14. bzw. 18. Geburtstag und am Geburtstag selbst, auch bei Geburt am 29. Februar. -/
theorem ausstr_kind_minderjaehrigkeit_grenzen :
    selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨2008, 3, 2⟩ .pflegeErziehung = some .besteht ∧ selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨2008, 3, 1⟩ .pflegeErziehung = some .nichtGeregelt ∧
    selbststaendigHandeln104 ⟨2026, 3, 1⟩ ⟨1990, 1, 1⟩ .annahmeAnKindesStatt = some .nichtGeregelt ∧
    selbststaendigHandeln104 ⟨2026, 2, 27⟩ ⟨2008, 2, 29⟩ .pflegeErziehung = some .besteht ∧ selbststaendigHandeln104 ⟨2026, 2, 28⟩ ⟨2008, 2, 29⟩ .pflegeErziehung = some .nichtGeregelt ∧
    selbststaendigHandeln104 ⟨2026, 2, 27⟩ ⟨2012, 2, 29⟩ .pflegeErziehung = some .nichtGeregelt ∧ selbststaendigHandeln104 ⟨2026, 2, 28⟩ ⟨2012, 2, 29⟩ .pflegeErziehung = some .besteht ∧
    verfahrenshilfeRevisionsrekurs104 ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ ⟨2008, 3, 2⟩ true true true = some .besteht ∧
    verfahrenshilfeRevisionsrekurs104 ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ ⟨2008, 3, 1⟩ true true true = some .nichtGeregelt ∧
    befragungInPflegeUndKontakt105 ⟨2026, 3, 1⟩ ⟨2008, 3, 2⟩ ⟨.nein, .nein⟩ = some .besteht ∧ befragungInPflegeUndKontakt105 ⟨2026, 3, 1⟩ ⟨2008, 3, 1⟩ ⟨.nein, .nein⟩ = some .nichtGeregelt ∧
    anhoerungDurchAndereInPflege105 ⟨2026, 3, 1⟩ ⟨2008, 3, 2⟩ .ja .nein = some .besteht ∧ anhoerungDurchAndereInPflege105 ⟨2026, 3, 1⟩ ⟨2008, 3, 1⟩ .ja .nein = some .nichtGeregelt := by decide

end AustrianLawLean.AussStrG.MinderjaehrigeImVerfahren
