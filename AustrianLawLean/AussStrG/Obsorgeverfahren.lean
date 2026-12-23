import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.AussStrG.Abaenderungsantrag
/-!
# Verfahren über Obsorge und persönliche Kontakte (§§ 107 bis 109 AußStrG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 107 (`NOR40254140`), § 108 (`NOR40147056`), § 109 (`NOR40147057`). Ab wann sie gilt: § 107 Abs 1 Z 1 für Anträge ab 1. Februar 2013, Z 2 bis 4 und Abs 2 bis 5 ab 1. Februar 2013, Z 2a ab 14. Juli 2023; §§ 108 und 109 ab 1. Februar 2013.

Zitate:
* **§ 107 AußStrG:**
  * § 107 Abs 1 Satz 1: „Im Verfahren über die Obsorge oder die persönlichen Kontakte“
  * § 107 Abs 1 Z 1: „können sich die Parteien nur durch einen Rechtsanwalt vertreten lassen;“
  * § 107 Abs 1 Z 2: „ist den Parteien auf Antrag eine Ausfertigung der Entscheidung ohne Begründung oder eine Urkunde, in der der Umfang der Betrauung mit der Obsorge umschrieben ist, auszustellen;“
  * § 107 Abs 1 Z 2a: „ist § 31 Abs. 6 auf die Anhörung des Kinder- und Jugendhilfeträgers und die Erstattung und Erörterung von Berichten der Familiengerichtshilfe sinngemäß anzuwenden.“
  * § 107 Abs 1 Z 3: „können angefochtene Beschlüsse auch zu Ungunsten der anfechtenden Partei abgeändert werden, wenn dies das Wohl des betroffenen Minderjährigen verlangt;“
  * § 107 Abs 1 Z 4: „findet ein Abänderungsverfahren nicht statt.“
  * § 107 Abs 2 Satz 1: „Das Gericht hat die Obsorge und die Ausübung des Rechts auf persönliche Kontakte nach Maßgabe des Kindeswohls, insbesondere zur Aufrechterhaltung der verlässlichen Kontakte und zur Schaffung von Rechtsklarheit, auch vorläufig einzuräumen oder zu entziehen.“
  * § 107 Abs 2 Satz 2: „Dies kann besonders nach Auflösung der Ehe oder der häuslichen Gemeinschaft der Eltern erforderlich sein (§ 180 Abs. 1 Z 1 ABGB).“
  * § 107 Abs 2 Satz 3: „Dieser Entscheidung kommt vorläufige Verbindlichkeit und Vollstreckbarkeit zu, sofern das Gericht diese nicht ausschließt.“
  * § 107 Abs 2 Satz 4: „Im Übrigen gilt § 44 sinngemäß.“
  * § 107 Abs 3 Satz 1: „Das Gericht hat die zur Sicherung des Kindeswohls erforderlichen Maßnahmen anzuordnen, soweit dadurch nicht Interessen einer Partei, deren Schutz das Verfahren dient, gefährdet oder Belange der übrigen Parteien unzumutbar beeinträchtigt werden.“
  * § 107 Abs 3 Satz 2: „Als derartige Maßnahmen kommen insbesondere in Betracht“
  * § 107 Abs 3 Z 1: „der verpflichtende Besuch einer Familien-, Eltern- oder Erziehungsberatung;“
  * § 107 Abs 3 Z 2: „die Teilnahme an einem Erstgespräch über Mediation oder über ein Schlichtungsverfahren;“
  * § 107 Abs 3 Z 3: „die Teilnahme an einer Beratung oder Schulung zum Umgang mit Gewalt und Aggression;“
  * § 107 Abs 3 Z 4: „das Verbot der Ausreise mit dem Kind und“
  * § 107 Abs 3 Z 5: „die Abnahme der Reisedokumente des Kindes.“
  * § 107 Abs 4 Satz 1: „Das Gericht kann zur Durchführung von Maßnahmen nach Abs. 3, die auf den Fortgang des Verfahrens Einfluss haben können, mit dem Verfahren, erforderlichenfalls auch mehrfach, innehalten.“
  * § 107 Abs 4 Satz 2: „Im Übrigen gilt § 29 entsprechend.“
  * § 107 Abs 5: „In Verfahren über die Obsorge und die persönlichen Kontakte findet ein Kostenersatz nicht statt.“
* **§ 108 AußStrG:**
  * § 108: „Lehnt ein Minderjähriger, der das vierzehnte Lebensjahr bereits vollendet hat, ausdrücklich die Ausübung der persönlichen Kontakte ab und bleiben eine Belehrung über die Rechtslage und darüber, dass die Anbahnung oder Aufrechterhaltung des Kontakts mit beiden Elternteilen grundsätzlich seinem Wohl entspricht, sowie der Versuch einer gütlichen Einigung erfolglos, so ist der Antrag auf Regelung der persönlichen Kontakte ohne weitere inhaltliche Prüfung abzuweisen und von der Fortsetzung der Durchsetzung abzusehen.“
* **§ 109 AußStrG:**
  * § 109 Abs 1 Satz 1: „Das Gericht hat über Vereinbarungen über die Obsorge oder über die persönlichen Kontakte eine Niederschrift aufzunehmen.“
  * § 109 Abs 1 Satz 2: „Soweit dadurch der Verfahrensgegenstand inhaltlich erledigt wurde, ist das Verfahren ohne weiteres beendet.“
  * § 109 Abs 2: „Das Gericht, das die Niederschrift aufgenommen hat, hat eine Ausfertigung der Niederschrift einer Vereinbarung nach Abs. 1 dem für die Entscheidung über die Obsorge oder über die persönlichen Kontakte zuständigen Gericht zu übermitteln.“
  * § 109 Abs 3: „Der Standesbeamte hat das für die Entscheidung über die Obsorge zuständige Gericht unter Anschluss der Erklärungen der Eltern schriftlich über eine Bestimmung der Obsorge (§ 177 Abs. 2 ABGB) zu informieren.“



Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz-Rechtssätze je Bestimmung (alle Treffer, höchstens 50 je Abfrage; § 107 50 (auch mit höchstens 100 keine weiteren), § 108 4, § 109 7). VfGH zu §§ 101 bis 116 (Normabfrage und Textsuche) nur KI 3/2024 (Akteneinsicht der Kinder- und Jugendhilfe, keine Aufhebung), G 217/2026 (7. Oktober 2026: Individualantrag auf Aufhebung des § 107a Abs 1 letzter Satz als unzulässig zurückgewiesen, Text unverändert) und KI 18/2019 (§ 107a gilt nicht zwischen Träger und Pflegeeltern). VwGH nicht abgefragt.

* § 107, OGH **RS0131142** (`ECLI:AT:OGH0002:2016:RS0131142`, 4Ob225/16s; 5Ob53/18g; 4Ob83/18m; 4Ob201/19s; 8Ob107/22a; 5Ob145/24w; 3Ob127/26m; 2026-09-29): »Maßnahmen nach § 107 Abs 3 AußStrG müssen im Zusammenhang mit einem Obsorge- oder Kontaktrechtsverfahren stehen.« Einordnung: berücksichtigt: Maßnahmen nur im Zusammenhang mit einem Verfahren (Gegenstand).
* § 107, OGH **RS0129538** (`ECLI:AT:OGH0002:2014:RS0129538`, 7Ob63/14m; 5Ob144/14h; 7Ob227/14d; 5Ob244/15s; 6Ob170/16t; 9Ob61/16k; 3Ob59/17y; 10Ob28/17s; 3Ob9/18x; 7Ob198/18w; 1Ob57/19t; 5Ob122/19f; 1Ob118/20i; 4Ob110/20k; 2Ob24/22a; 4Ob215/22d; 1Ob107/23a (1Ob108/23y); 6Ob7/24h; 9Ob4/24i; 9Ob58/24f; 5Ob145/24w; 5Ob63/25p; 9Ob45/25w; 10Ob6/25t; 5Ob98/25k; 1Ob125/25a; 8Ob155/25i; 2Ob62/26w; 1Ob131/26k; 2026-09-25): »Bei § 107 Abs 2 AußStrG idF des KindNamRÄG 2013, BGBl I 2013/15, kommt es auf eine akute Gefährdung des Kindeswohls nicht mehr an (Kindeswohlförderung statt bisheriger Gefahrenabwehr).« Einordnung: berücksichtigt: keine akute Gefährdung nötig (`vorlaeufigeRegelung107`).
* § 107, OGH **RS0129701** (`ECLI:AT:OGH0002:2014:RS0129701`, 6Ob160/14v; 10Ob34/18z; 5Ob54/19f; 9Ob19/22t; 5Ob145/24w; 5Ob52/26x; 2026-06-16): »Das Gericht darf das Ausreiseverbot nur bei objektiven Anhaltspunkten für eine geplante Mitnahme des Kindes ins Ausland durch einen Elternteil und nach Prüfung der Verhältnismäßigkeit dieser Maßnahme anordnen. Der Eingriff in das Privatleben der betreffenden Person darf – insbesondere im Hinblick auf Art 8 Abs 1 EMRK – nicht unverhältnismäßig zu der damit beabsichtigten Förderung der Kindesinteressen sein. Es kommt nicht darauf an, dass diese Maßnahme die ultima ratio darstellt, die erst nach Ausschöpfung anderer Maßnahmen zulässig wäre.« Einordnung: berücksichtigt: Ausreiseverbot nur mit objektiven Anhaltspunkten.
* § 107, OGH **RS0129700** (`ECLI:AT:OGH0002:2014:RS0129700`, 6Ob160/14v; 9Ob17/16i; 7Ob46/17s; 1Ob147/17z; 5Ob53/18g; 10Ob34/18z; 4Ob201/19s; 2Ob194/22a; 9Ob53/24w; 5Ob145/24w; 8Ob155/25i; 5Ob52/26x; 2026-06-16): »Maßnahmen nach § 107 Abs 3 AußStrG setzen (nur) die Erforderlichkeit, aber keine Kindeswohlgefährdung im Sinne des § 181 Abs 1 ABGB voraus.« Einordnung: berücksichtigt: Erforderlichkeit, keine Gefährdung (`Massnahmenlage107.erforderlich`).
* § 107, OGH **RS0130780** (`ECLI:AT:OGH0002:2016:RS0130780`, 9Ob17/16i; 4Ob225/16s; 3Ob137/17v; 1Ob147/17z; 8Ob66/17i; 3Ob9/18x; 10Ob34/18z; 5Ob54/19f; 5Ob122/19f; 8Ob2/20g; 8Ob62/22h; 4Ob136/23p; 9Ob4/24i; 9Ob53/24w; 9Ob58/24f; 5Ob145/24w; 9Ob45/25w; 5Ob98/25k; 3Ob91/25s; 1Ob125/25a; 1Ob176/25a; 5Ob52/26x; 2026-06-16): »Maßnahmen nach § 107 Abs 3 AußStrG sind als besondere Verfahrensregelungen zur Sicherung des Rechts auf persönlichen Kontakt anzusehen. Die Entscheidung, ob und welche Maßnahme zur Sicherung des Kindeswohls erforderlich ist und dem Verhältnismäßigkeitsgrundsatz entspricht, ist grundsätzlich von den Umständen des Einzelfalls abhängig. Daher kommt ihr im Regelfall keine Bedeutung im Sinne des § 62 Abs 1 AußStrG zu, sofern nicht leitende Grundsätze der Rechtsprechung verletzt wurden.« Einordnung: nicht modelliert: Einzelfallbeurteilung in der Revision.
* § 107, OGH **RS0133261** (`ECLI:AT:OGH0002:2020:RS0133261`, 4Ob110/20k; 5Ob98/25k; 2025-08-05): »Auch bei einer nur vorläufigen Entziehung der Obsorge ist äußerste Zurückhaltung geboten. Die Provisorialmaßnahme darf nicht aufgrund ungenügender Tatsachengrundlagen einschneidende Folgen auf die Lebenssituation des Kindes haben, die nur mehr schwer rückgängig zu machen sind.« Einordnung: berücksichtigt nur als Anmerkung (Wertung).
* § 107, OGH **RS0134493** (`ECLI:AT:OGH0002:2023:RS0134493`, 6Ob45/23w; 2023-06-28): »Die Provisiorialentscheidung nach § 107 Abs 2 AußStrG bleibt, sofern diese Wirkungen vom Gericht nicht (ausdrücklich) ausgeschlossen wurden, bis zum Eintritt der Rechtskraft der Entscheidung über die Sache, auch wenn der Beschluss inzwischen aufgehoben oder durch einen anderen Beschluss ersetzt wurde, vorläufig verbindlich und vollstreckbar. Wurden vorläufige Verbindlichkeit und Vollstreckbarkeit nicht ausgeschlossen, kann die „Abänderung“ dieser Wirkungen durch das Rechtsmittelgericht nur dadurch erreicht werden, dass diese (nun) mit der Rechtsmittelentscheidung ausgeschlossen werden.« Einordnung: berücksichtigt nur als Anmerkung (Dauer der vorläufigen Wirkung).
* § 107, OGH **RS0134376** (`ECLI:AT:OGH0002:2023:RS0134376`, 4Ob53/23g; 2023-04-25): »Bei der Prüfung, ob die einseitige Erlassung einer vorläufigen Maßnahme nach § 107 AußStrG geboten ist, ist ein strenger Maßstab geboten, weil dem Antragsgegner im Obsorge- und Kontaktrechtsverfahren bei unterbliebener Anhörung kein Rechtsbehelf zur nachträglichen Gewährung des rechtlichen Gehörs vor dem Erstgericht zur Verfügung steht, wie es der Widerspruch nach § 397 EO im Verfahren wegen einstweiliger Verfügungen erlaubt.« Einordnung: berücksichtigt nur als Anmerkung (strenger Maßstab ohne Anhörung).
* § 107, OGH **RS0134079** (`ECLI:AT:OGH0002:2022:RS0134079`, 5Ob230/21s; 2022-01-13): »Ungeachtet des Umstands, dass der Verweis nunmehr in § 79 Abs 2 AußStrG nicht mehr ausdrücklich als Zwangsmittel genannt wird, kann dieser – auch zur Durchsetzung von nach § 107 Abs 3 AußStrG ergangenen Aufträgen im Kontaktrechts- und Obsorgeverfahren – als Beugemittel eingesetzt werden. Im Hinblick auf den Charakter des Verweises als Beugemittel zur Erzwingung eines dem rechtskräftigen gerichtlichen Auftrag entsprechenden Verhaltens und die aus der Missachtung eines solchen Auftrags ableitbaren Zweifel an der Erziehungsfähigkeit ist die Anfechtbarkeit eines solchen Verweises sowie die materielle Beschwer und das Rechtsschutzinteresse des Adressaten dieses Verweises zu bejahen.« Einordnung: nicht modelliert: Verweis als Beugemittel (§ 79 Abs 2).
* § 107, OGH **RS0129658** (`ECLI:AT:OGH0002:2014:RS0129658`, 4Ob139/14s; 10Ob96/15p; 7Ob46/17s; 5Ob53/18g; 4Ob83/18m; 4Ob201/19s; 2020-01-28): »Nach § 107 Abs 3 AußStrG kann die Verpflichtung zur Inanspruchnahme einer Beratung oder Schulung (vgl. Beratung oder Schulung zum Umgang mit Gewalt und Aggression, Z 3) oder zur Information über alternative Formen der Streitbeilegung (Mediation oder Schlichtungsverfahren, Z 2) ausgesprochen werden, nicht aber die Verpflichtung zur Teilnahme an der Behandlung von psychosozial oder psychosomatisch bedingten Verhaltensstörungen und Leidenszuständen mit wissenschaftlich-psychotherapeutischen Methoden in einer Interaktion zwischen einem oder mehreren Behandelten und einem oder mehreren Psychotherapeuten mit dem Ziel, bestehende Symptome zu mildern oder zu beseitigen, gestörte Verhaltensweisen und Einstellungen zu ändern und die Reifung, Entwicklung und Gesundheit des Behandelten zu fördern (§ 1 Abs 1 PsychotherapieG).« Einordnung: berücksichtigt: keine Psychotherapie (`Massnahme107.psychotherapie`). OGH 17. 9. 2014, 4 Ob 139/14s und OGH 17. 7. 2018, 4 Ob 83/18m verlangen für andere Maßnahmen die Gleichwertigkeit mit den genannten (Entscheidungstexte gelesen; `Massnahmenlage107.gleichwertig`).
* § 107, OGH **RS0133520** (`ECLI:AT:OGH0002:2021:RS0133520`, 6Ob52/21x; 2021-03-25): »Die Anordnung anderer als in § 107 Abs 3 Z 1 bis 5 AußStrG genannten Maßnahmen ist angesichts ihrer demonstrativen Aufzählung grundsätzlich zulässig.« Einordnung: berücksichtigt: andere Maßnahmen zulässig (`massnahmeAnzuordnen107`).
* § 107, OGH **RS0132885** (`ECLI:AT:OGH0002:2019:RS0132885`, 6Ob211/19a; 2019-11-05): »Gemäß § 107 Abs 1 Z 4 iVm § 111d Abs 1 AußStrG findet im Verfahren nach dem HKÜ ein Abänderungsverfahren nicht statt (so schon 6 Ob 86/13k; 6 Ob 100/18a).« Einordnung: berücksichtigt in `Kindesrueckfuehrung`.
* § 107, OGH **RS0131389** (`ECLI:AT:OGH0002:2017:RS0131389`, 7Ob46/17s; 2017-04-26): »Angesichts der Klarheit des Gesetzes und der Materialien ist davon auszugehen, dass bloß ein Erstgespräch über Mediation im Sinn des § 107 Abs 3 AußStrG vom Gericht angeordnet werden darf und nicht die Teilnahme an Mediationssitzungen selbst.« Einordnung: berücksichtigt: keine Mediationssitzungen (‚ausgeschlossen‘).
* § 107, OGH **RS0124578** (`ECLI:AT:OGH0002:2009:RS0124578`, 10Ob99/08v; 8Ob124/15s; 2016-02-19): »Im Verfahren über die Obsorge und die Ausübung des Rechts auf persönlichen Verkehr findet gemäß § 107 Abs3 AußStrG ein Kostenersatz nicht statt. Schadenersatzansprüche sind unter den Voraussetzungen des § 1295 Abs 2 ABGB denkbar, aber jedenfalls nur mit eigener Klage in einem Zivilprozess durchsetzbar, nicht im Rahmen des Pflegschaftsverfahrens.« Einordnung: berücksichtigt (früher Abs 3): kein Kostenersatz.
* § 107, OGH **RS0127155** (`ECLI:AT:OGH0002:2011:RS0127155`, 2Ob19/11z; 2011-05-30): »Im Besuchsrechtsverfahren sind Provisorialmaßnahmen bereits dann zulässig, wenn eine Entfremdungsgefahr droht.« Einordnung: nicht modelliert: Entfremdungsgefahr als Fallgruppe (Wertung).
* § 107, OGH **RS0123603** (`ECLI:AT:OGH0002:2008:RS0123603`, 6Ob30/08t; 4Ob82/10b; 2010-07-13): »§ 107 Abs 1 Z 1 1. Fall AußStrG soll die Vorlage von (Obsorge-)Entscheidungen mittels begründungsloser Entscheidungsausfertigung bei Dritten erleichtern. Das Pflegschaftsgericht trifft keine eigene Entscheidung. Es wird lediglich eine von der Urschrift - durch Weglassen der Begründung - abweichende Beschlussausfertigung hergestellt. Mit § 107 Abs 1 Z 1 2. Fall AußStrG hat der Gesetzgeber zunächst auf jene Fälle Bedacht genommen, in denen es zwar eine gerichtliche Obsorgeentscheidung gibt, diese jedoch lediglich in der Genehmigung einer zwischen den Parteien geschlossenen Vereinbarung besteht. Eine begründungslose Ausfertigung eines solchen Beschlusses wäre dann aber nicht ausreichend, um die Vertretungsverhältnisse klarzulegen. Diese Variante des „Obsorgedekrets" entspricht einer Amtsbestätigung nach § 186 AußStrG und ist damit im Hinblick auf § 149 Abs3Geo ein Beschluss, vorausgesetzt die Obsorgeverteilung zwischen den Eltern ist unstrittig.« Einordnung: berücksichtigt nur als Anmerkung zur Ausfertigung.
* § 107, OGH **RS0125369** (`ECLI:AT:OGH0002:2009:RS0125369`, 1Ob163/09s; 5Ob260/09k; 2010-02-11): »In Verfahren nach dem HKÜ ist ein Kostenersatz ausgeschlossen, was sich aus der analogen Anwendung der Bestimmungen des § 107 Abs 3 bzw § 114 Abs 6 AußStrG ergibt.« Einordnung: berücksichtigt in `Kindesrueckfuehrung`.
* § 107, OGH **RS0121416** (`ECLI:AT:OGH0002:2006:RS0121416`, 3Ob111/06d; 7Ob163/08h; 2008-08-27): »In § 107 Abs 2 AußStrG ist nur von der vorläufigen „Einräumung" der Obsorge die Rede, gemeint ist aber nach den Materialien, damit auch die gleichzeitige Entziehung der Obsorge (Mitobsorge) eines Elternteils.« Einordnung: berücksichtigt: Einräumung umfasst die Entziehung.
* § 107, OGH **RS0120058** (`ECLI:AT:OGH0002:2005:RS0120058`, 7Ob147/04z; 2005-05-25): »Nach § 107 Abs 1 Z 3 AußStrG 2005 ist ein Abänderungsantrag (§§ 72 ff AußStrG 2005 - der funktionell weitestgehend der Nichtigkeits- und Wiederaufnahmsklage des streitigen Verfahrens nachgebildet ist) im außerstreitigen Verfahren über die Obsorge und den persönlichen Verkehr ausdrücklich ausgeschlossen.« Einordnung: berücksichtigt: kein Abänderungsverfahren (früher Z 3).
* § 108, OGH **RS0047981** (`ECLI:AT:OGH0002:1988:RS0047981`, 5Ob574/88; 7Ob1547/94; 6Ob2398/96g; 6Ob173/00k; 3Ob273/00v; 6Ob194/02a; 9Ob201/02b; 3Ob264/03z; 8Ob17/06t; 5Ob59/08z; 2Ob21/09s; 5Ob167/09h; 6Ob148/10y; 7Ob68/14x; 1Ob46/15v; 10Ob96/15p; 5Ob94/16h; 1Ob136/17g; 5Ob219/17t; 5Ob94/19p; 5Ob134/21y; 8Ob25/23v; 4Ob4/25d; 1Ob125/25a; 4Ob104/26m; 2026-09-15): »Es ist nicht sinnvoll, einen mündigen Minderjährigen zur Aufnahme des persönlichen Verkehrs zu zwingen, weil dadurch seine ablehnende Haltung noch vertieft und verstärkt würde (so schon 7 Ob 617/87).« Einordnung: Fallgruppe zum alten Recht; § 108 jetzt ausdrücklich.
* § 108, OGH **RS0124677** (`ECLI:AT:OGH0002:2009:RS0124677`, 7Ob8/09s; 5Ob244/18w; 3Ob105/20t; 2020-09-23): »Liegen die Voraussetzungen des § 108 AußStrG vor, so hat keine inhaltliche Auseinandersetzung mit dem Antrag und damit auch keine Prüfung des Kindeswohls im konkreten Fall zu erfolgen. Die eindeutige Gesetzeslage bietet keinen Anhaltspunkt für Ausnahmen, und zwar weder für die Festsetzung eines einmaligen Besuchskontakts noch für die Möglichkeit der zwangsweisen Durchsetzung eines Initialkontakts.« Einordnung: berücksichtigt: keine Kindeswohlprüfung bei § 108.
* § 108, OGH **RS0124679** (`ECLI:AT:OGH0002:2009:RS0124679`, 7Ob8/09s; 1Ob234/12m; 2012-12-13): »Das Gesetz sieht nicht vor, dass Elternteil und Kind obligatorisch zu einer Tagsatzung beim erkennenden Gericht persönlich erscheinen müssen, um mit ihnen persönlich die Erzielung einer gütlichen Einigung zum Besuchsrecht zu versuchen.« Einordnung: nicht modelliert: kein zwingendes persönliches Erscheinen.
* § 108, OGH **RS0124678** (`ECLI:AT:OGH0002:2009:RS0124678`, 7Ob8/09s; 2009-03-30): »Die Belehrung des Vaters iSd § 108 AußStrG und seine Erklärung, den persönlichen Verkehr mit seinem Kind abzulehnen, können auch vor dem Rechtshilfegericht erfolgen.« Einordnung: nicht modelliert: Belehrung im Rechtshilfeweg.
* § 109, OGH **RS0143765** (`ECLI:AT:OGH0002:2026:RS0143765`, 1Ob49/26a; 2026-05-27): »Eine rückwirkende Änderung der Obsorge, insbesondere der gesetzlichen Vertretung des Kindes, liefe dem auf die Schaffung von Rechtsklarheit und Rechtssicherheit hinauslaufenden Zweck der in § 177 Abs 2 und Abs 3 ABGB statuierten Formalakte (Obsorgebestimmung vor dem Standesbeamten oder Obsorgevereinbarung vor Gericht) zuwider und ist daher abzulehnen.« Einordnung: anderes Recht (§ 177 ABGB: keine rückwirkende Änderung).
* § 109, OGH **RS0122262** (`ECLI:AT:OGH0002:2007:RS0122262`, 2Ob133/07h; 2007-07-12): »Mit der Protokollierung einer Vereinbarung wird noch nicht über die gerichtliche Genehmigung entschieden. Hiezu bedarf es vielmehr eines eigenen (anfechtbaren) Beschlusses.« Einordnung: berücksichtigt: die Niederschrift entscheidet nicht über die Genehmigung.

Die übrigen Treffer betreffen andere Fragen oder das AußStrG 1854 (Verlassenschaft, Schätzung, Besuchsrecht vor 2005) und sind nach Gegenstand gelesen, nicht einschlägig: RS0074799, RS0048736, RS0028350, RS0132340, RS0041398, RS0132054, RS0127236, RS0007009, RS0134107, RS0134883, RS0127207, RS0134108, RS0134109, RS0133036, RS0132599, RS0131472, RS0131610, RS0130781, RS0131349, RS0130948, RS0129684, RS0125760, RS0007035, RS0008644, RS0127634, RS0104363, RS0127158, RS0127156, RS0002141, RS0007873, RS0007874, RS0007781, RS0007750, RS0007739.

## Spannungen

* RS0131389 (nur Erstgespräch) und RS0133520 (Aufzählung demonstrativ) stehen nebeneinander: die Sitzungen selbst sind ausgeschlossen, andere Maßnahmen zulässig.
* RS0047981 (mündige Minderjährige nicht zwingen) stammt aus der Zeit vor § 108; heute entscheidet § 108 bei seinen Voraussetzungen ohne Kindeswohlprüfung (RS0124677).

## Befunde

* **Ab 14 Jahren und nach erfolglosem Gespräch keine Kontaktregelung gegen den Willen** (`ausstr_obsorge_ablehnung108`), nicht für die Obsorge.
* **Die Vereinbarung beendet das Verfahren nur im erledigten Umfang** (`ausstr_obsorge_vereinbarung109`).

## Annahmen

* Kindeswohl, Erforderlichkeit, Gefährdung und Zumutbarkeit sind Wertungen.
* Alter: vollendet mit Beginn des Geburtstags; § 108 nur vor dem 18. Geburtstag (§ 21 Abs 2 ABGB), maßgebend ist der Tag der Entscheidung.
* Psychotherapie ist eine eigene Maßnahmenart; für andere nicht genannte Maßnahmen ist die Gleichwertigkeit eine Wertung (`gleichwertig`, Voreinstellung offen).

## Nicht modelliert

* **§ 107 Abs 2 Satz 4, Abs 4 Satz 2:** §§ 44 und 29 sinngemäß nicht neu gerechnet (`Rechtskraft`, `Stillstand`).
* **Vereinbarungen:** pflegschaftsgerichtliche Genehmigung und Inhalt der Niederschrift.
* **Anwaltspflicht:** die Folgen eines Fehlers und die Verfahrenshilfe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 107 bis 109 AußStrG, § 207i Abs 3, OGH RS0129538, RS0129700, RS0133520, RS0131389, RS0124677 (Obsorge- und Kontaktverfahren) | `ausstr_obsorge_massnahmen`, `ausstr_obsorge_ablehnung108`, `ausstr_obsorge_abs1_grenzen`

namespace AustrianLawLean.AussStrG.Obsorgeverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang)
open AustrianLawLean.AussStrG.Geltung (nurGeltend nurAb antragNach2013 fassungAb107z fassungAb107z2a)
open AustrianLawLean.AussStrG.Abaenderungsantrag (abaenderungAusgeschlossen)

/-- Worum es im Verfahren geht. -/
inductive Gegenstand107 where
  /-- Obsorge. -/
  | obsorge
  /-- Persönliche Kontakte. -/
  | persoenlicheKontakte
  /-- Ein anderes Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ist es ein Verfahren des § 107 Abs 1? -/
def istPersonensorge107 : Gegenstand107 → Bool
  | .anderes => false
  | _ => true

/-- **§ 107 Abs 1 Z 1 mit § 207i Abs 3 Satz 2:** Dürfen sich die Parteien im Obsorge- oder Kontaktverfahren nur durch einen Rechtsanwalt vertreten lassen (relative Anwaltspflicht)? Ja; anderswo sagt Z 1 nichts. Bei Antrag bis 31. Jänner 2013 ohne Ergebnis.
    * @key 20003047/p107/abs1/satz1
    * @key 20003047/p107/abs1/z1 -/
def nurRechtsanwalt107 (verfahrenseinleitenderAntrag : Datum) (g : Gegenstand107) : Option Ausgang :=
  if !antragNach2013 verfahrenseinleitenderAntrag then none
  else some (if istPersonensorge107 g then .besteht else .nichtGeregelt)

/-- **§ 107 Abs 1 Z 2:** Ist auf Antrag eine Ausfertigung der Entscheidung ohne Begründung oder eine Urkunde über den Umfang der Obsorge auszustellen (RS0123603)? Ja im Obsorge- oder Kontaktverfahren auf Antrag.
    * @key 20003047/p107/abs1/z2 -/
def ausfertigungOhneBegruendung107 (tag : Datum) (g : Gegenstand107) (antrag : Bool) : Option Ausgang :=
  nurAb fassungAb107z tag (if istPersonensorge107 g && antrag then .besteht else .nichtGeregelt)

/-- Was nach Z 2a unter § 31 Abs 6 fällt. -/
inductive Anhoerung107 where
  /-- Anhörung des Kinder- und Jugendhilfeträgers. -/
  | kjht
  /-- Erstattung und Erörterung von Berichten der Familiengerichtshilfe. -/
  | familiengerichtshilfeBericht
  /-- Anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 107 Abs 1 Z 2a:** Ist § 31 Abs 6 (Bild- und Tonübertragung bei der Vernehmung) sinngemäß anzuwenden? Auf die Anhörung des Trägers und die Berichte der Familiengerichtshilfe (seit 14. Juli 2023).
    * @key 20003047/p107/abs1/z2a -/
def sinngemaess31Abs6 (tag : Datum) (g : Gegenstand107) (a : Anhoerung107) : Option Ausgang :=
  nurAb fassungAb107z2a tag
    (if istPersonensorge107 g && a != .anderes then .besteht else .nichtGeregelt)

/-- **§ 107 Abs 1 Z 3:** Darf der angefochtene Beschluss auch zu Ungunsten der anfechtenden Partei abgeändert werden? Ja, wenn das Wohl des Minderjährigen es verlangt; sonst sagt Z 3 nichts.
    * @key 20003047/p107/abs1/z3 -/
def abaenderungZuUngunsten107 (tag : Datum) (g : Gegenstand107) (wohlVerlangt : Wertung) : Option Ausgang :=
  nurAb fassungAb107z tag
    (if istPersonensorge107 g then Ausgang.ausWertung wohlVerlangt else .nichtGeregelt)

/-- **§ 107 Abs 1 Z 4:** Findet ein Abänderungsverfahren statt? Nein (auch RS0120058). Dieselbe Regel wie im Abänderungsmodul (`abaenderungAusgeschlossen`).
    * @key 20003047/p107/abs1/z4 -/
def abaenderungsverfahren107 (tag : Datum) : Option Ausgang :=
  nurAb fassungAb107z tag (if abaenderungAusgeschlossen .obsorgeOderKontakte then .ausgeschlossen else .nichtGeregelt)

/-- **§ 107 Abs 2 Satz 1 und 2:** Hat das Gericht Obsorge oder Kontakte vorläufig einzuräumen oder zu entziehen (auch die gleichzeitige Entziehung beim anderen, RS0121416)? Ja, wenn das Kindeswohl es gebietet. Eine akute Gefährdung ist nicht nötig (RS0129538). Ohne Anhörung des Gegners gilt ein strenger Maßstab (RS0134376); bei Entziehung äußerste Zurückhaltung (RS0133261).
    * @key 20003047/p107/abs2/satz1
    * @key 20003047/p107/abs2/satz2 -/
def vorlaeufigeRegelung107 (tag : Datum) (g : Gegenstand107) (kindeswohlGebietet : Wertung) : Option Ausgang :=
  nurGeltend 107 2 tag (if istPersonensorge107 g then Ausgang.ausWertung kindeswohlGebietet else .nichtGeregelt)

/-- **§ 107 Abs 2 Satz 3 und 4:** Hat die vorläufige Entscheidung vorläufige Verbindlichkeit und Vollstreckbarkeit? Ja, sofern das Gericht diese nicht ausschließt (im Übrigen § 44 sinngemäß). Sie wirkt bis zur Rechtskraft der Entscheidung in der Sache (RS0134493).
    * @key 20003047/p107/abs2/satz3
    * @key 20003047/p107/abs2/satz4 -/
def vorlaeufigeWirkung107 (tag : Datum) (gerichtSchliesstAus : Bool) : Option Ausgang :=
  nurGeltend 107 2 tag (if gerichtSchliesstAus then .ausgeschlossen else .besteht)

/-- Die Art der Maßnahme nach § 107 Abs 3. -/
inductive Massnahme107 where
  /-- Z 1: Familien-, Eltern- oder Erziehungsberatung. -/
  | beratung
  /-- Z 2: Erstgespräch über Mediation oder Schlichtung. -/
  | erstgespraechMediation
  /-- Z 3: Beratung oder Schulung zum Umgang mit Gewalt und Aggression. -/
  | gewaltschulung
  /-- Z 4: Verbot der Ausreise mit dem Kind. -/
  | ausreiseverbot
  /-- Z 5: Abnahme der Reisedokumente des Kindes. -/
  | reisedokumentAbnahme
  /-- Die Teilnahme an Mediationssitzungen selbst. -/
  | mediationsSitzungen
  /-- Psychotherapeutische Behandlung, auch Familientherapie (nicht genannt und nicht gleichwertig, RS0129658). -/
  | psychotherapie
  /-- Eine andere nicht genannte Maßnahme. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Voraussetzungen einer Maßnahme (Wertungen). -/
structure Massnahmenlage107 where
  /-- Zur Sicherung des Kindeswohls erforderlich (keine Gefährdung nach § 181 ABGB nötig, RS0129700). -/
  erforderlich : Wertung
  /-- Interessen einer Partei, deren Schutz das Verfahren dient, würden gefährdet. -/
  geschuetzteInteressenGefaehrdet : Wertung
  /-- Belange der übrigen Parteien würden unzumutbar beeinträchtigt. -/
  belangeUnzumutbarBeeintraechtigt : Wertung
  /-- Für das Ausreiseverbot: objektive Anhaltspunkte für eine geplante Mitnahme des Kindes ins Ausland (RS0129701). -/
  anhaltspunkteMitnahmeInsAusland : Wertung
  /-- Für eine nicht genannte Maßnahme: nach Art, Umfang und Qualität den genannten gleichwertig (OGH 4 Ob 139/14s, 4 Ob 83/18m). -/
  gleichwertig : Wertung := .offen

/-- **§ 107 Abs 3:** Hat das Gericht die Maßnahme anzuordnen? Ja, wenn sie erforderlich ist, soweit dadurch geschützte Interessen nicht gefährdet und die übrigen Parteien nicht unzumutbar beeinträchtigt werden. Steht fest, dass eine Voraussetzung fehlt, ausgeschlossen: Abs 3 ist die Grundlage des Eingriffs, die Erforderlichkeit (RS0129700) und beim Ausreiseverbot die Anhaltspunkte (RS0129701) sind Voraussetzungen, und die Grenze ‚soweit … nicht‘ begrenzt die Anordnung. Die Aufzählung ist demonstrativ (RS0133520). Eine nicht genannte Maßnahme muss aber den genannten gleichwertig sein (Näheres im Modulkopf); Psychotherapie (RS0129658) und Mediationssitzungen (RS0131389) sind ausgeschlossen. Die Maßnahme muss im Zusammenhang mit einem Obsorge- oder Kontaktverfahren stehen (RS0131142).
    * @key 20003047/p107/abs3/satz1
    * @key 20003047/p107/abs3/satz2
    * @key 20003047/p107/abs3/z1
    * @key 20003047/p107/abs3/z2
    * @key 20003047/p107/abs3/z3
    * @key 20003047/p107/abs3/z4
    * @key 20003047/p107/abs3/z5 -/
def massnahmeAnzuordnen107 (tag : Datum) (g : Gegenstand107) (m : Massnahme107) (l : Massnahmenlage107) : Option Ausgang :=
  nurGeltend 107 3 tag
    (if !istPersonensorge107 g then .nichtGeregelt
     else if m == .mediationsSitzungen || m == .psychotherapie then .ausgeschlossen
     else
       let w := Wertung.und l.erforderlich
         (Wertung.und (Wertung.nicht l.geschuetzteInteressenGefaehrdet) (Wertung.nicht l.belangeUnzumutbarBeeintraechtigt))
       let w := if m == .ausreiseverbot then Wertung.und w l.anhaltspunkteMitnahmeInsAusland else w
       let w := if m == .sonstige then Wertung.und w l.gleichwertig else w
       match w with
       | .ja => .besteht
       | .nein => .ausgeschlossen
       | .offen => .offen)

/-- **§ 107 Abs 4:** Kann das Gericht zur Durchführung einer Maßnahme, die den Fortgang beeinflussen kann, auch mehrfach innehalten? Ja; im Übrigen § 29 entsprechend (`Stillstand.innehaltenDauer`).
    * @key 20003047/p107/abs4/satz1
    * @key 20003047/p107/abs4/satz2 -/
def innehalten107 (tag : Datum) (massnahmeKannFortgangBeeinflussen : Wertung) : Option Ausgang :=
  nurGeltend 107 4 tag (Ausgang.ausWertung massnahmeKannFortgangBeeinflussen)

/-- **§ 107 Abs 5:** Kostenersatz im Obsorge- oder Kontaktverfahren? Nein (auch nicht im Pflegschaftsverfahren als Schadenersatz, RS0124578).
    * @key 20003047/p107/abs5 -/
def kostenersatz107 (tag : Datum) (g : Gegenstand107) : Option Ausgang :=
  nurGeltend 107 5 tag (if istPersonensorge107 g then .ausgeschlossen else .nichtGeregelt)

/-- Die Folge des § 108. -/
structure Folge108 where
  /-- Ist der Antrag auf Regelung der Kontakte ohne weitere inhaltliche Prüfung abzuweisen? -/
  antragAbweisen : Ausgang
  /-- Ist von der Fortsetzung der Durchsetzung abzusehen? -/
  durchsetzungAbsehen : Ausgang
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 108. -/
structure Ablehnung108 where
  /-- Das Kind lehnt die Kontakte ausdrücklich ab. -/
  ausdruecklichAbgelehnt : Bool
  /-- Die Belehrung über die Rechtslage und darüber, dass der Kontakt mit beiden grundsätzlich dem Wohl entspricht, blieb erfolglos. -/
  belehrungErfolglos : Bool
  /-- Der Versuch einer gütlichen Einigung blieb erfolglos. -/
  einigungsversuchErfolglos : Bool

/-- **§ 108 (mit § 21 Abs 2 ABGB):** Lehnt ein mindestens 14-jähriges, noch nicht 18-jähriges Kind die persönlichen Kontakte ausdrücklich ab und bleiben Belehrung und Einigungsversuch erfolglos, ist der Antrag ohne inhaltliche Prüfung abzuweisen und von der Durchsetzung abzusehen; eine Kindeswohlprüfung findet nicht statt (RS0124677). Sonst sagt § 108 nichts. Die Obsorge erfasst § 108 nicht. `tag` ist der Tag der Entscheidung; ist das Kind dann volljährig, sagt § 108 nichts. Was für ein beim 18. Geburtstag anhängiges Verfahren sonst gilt, ist nicht modelliert.
    * @key 20003047/p108/t1 -/
def ablehnungDurchKind108 (tag geburtstag : Datum) (a : Ablehnung108) : Option Folge108 :=
  nurGeltend 108 1 tag
    (if vollendetAmAnfang geburtstag tag 14 && !vollendetAmAnfang geburtstag tag 18 && a.ausdruecklichAbgelehnt && a.belehrungErfolglos && a.einigungsversuchErfolglos
     then ⟨.besteht, .besteht⟩ else ⟨.nichtGeregelt, .nichtGeregelt⟩)

/-- Wieweit das Verfahren durch die Vereinbarung erledigt ist. -/
inductive Erledigt109 where
  /-- Der gesamte Gegenstand. -/
  | ganz
  /-- Nur ein Teil. -/
  | teilweise
  /-- Nichts. -/
  | nicht
  deriving DecidableEq, Repr

/-- Was die Vereinbarung am Verfahren ändert. -/
structure Beendigung109 where
  /-- Ist das Verfahren im erledigten Umfang beendet? -/
  erledigterTeil : Ausgang
  /-- Ist es im Ganzen beendet? -/
  ganz : Ausgang
  deriving DecidableEq, Repr

/-- **§ 109 Abs 1:** Über die Vereinbarung ist eine Niederschrift aufzunehmen; ‚soweit‘ sie den Gegenstand inhaltlich erledigt, ist das Verfahren ohne weiteres beendet. Ob eine pflegschaftsgerichtliche Genehmigung nötig ist, regelt Abs 1 nicht (RS0122262).
    * @key 20003047/p109/abs1/satz1
    * @key 20003047/p109/abs1/satz2 -/
def beendigungDurchVereinbarung109 (tag : Datum) (e : Erledigt109) : Option Beendigung109 :=
  nurGeltend 109 1 tag
    (match e with
     | .ganz => ⟨.besteht, .besteht⟩
     | .teilweise => ⟨.besteht, .nichtGeregelt⟩
     | .nicht => ⟨.nichtGeregelt, .nichtGeregelt⟩)

/-- **§ 109 Abs 2:** Muss das Gericht, das die Niederschrift aufgenommen hat, eine Ausfertigung an ein anderes Gericht übermitteln? An das für Obsorge oder Kontakte zuständige Gericht, wenn es nicht selbst dieses ist.
    * @key 20003047/p109/abs2 -/
def uebermittlungNiederschrift109 (tag : Datum) (aufnehmendesGerichtIstZustaendig : Bool) : Option Ausgang :=
  nurGeltend 109 2 tag (if aufnehmendesGerichtIstZustaendig then .nichtGeregelt else .besteht)

/-- **§ 109 Abs 3:** Muss der Standesbeamte das Obsorgegericht informieren? Über eine Bestimmung der Obsorge (§ 177 Abs 2 ABGB), unter Anschluss der Erklärungen.
    * @key 20003047/p109/abs3 -/
def standesbeamterInformiert109 (tag : Datum) (obsorgebestimmungVorStandesbeamten : Bool) : Option Ausgang :=
  nurGeltend 109 3 tag (if obsorgebestimmungVorStandesbeamten then .besteht else .nichtGeregelt)

/-- § 107 Abs 1: Anwaltspflicht nur in Personensorgesachen und erst für Anträge ab 1. Februar 2013; Ausfertigung, § 31 Abs 6 und Abänderung zu Ungunsten. -/
theorem ausstr_obsorge_abs1_grenzen :
    nurRechtsanwalt107 ⟨2013, 1, 31⟩ .obsorge = none ∧ nurRechtsanwalt107 ⟨2013, 2, 1⟩ .obsorge = some .besteht ∧
    nurRechtsanwalt107 ⟨2026, 1, 1⟩ .persoenlicheKontakte = some .besteht ∧ nurRechtsanwalt107 ⟨2026, 1, 1⟩ .anderes = some .nichtGeregelt ∧
    ausfertigungOhneBegruendung107 ⟨2026, 1, 1⟩ .obsorge true = some .besteht ∧ ausfertigungOhneBegruendung107 ⟨2026, 1, 1⟩ .obsorge false = some .nichtGeregelt ∧
    sinngemaess31Abs6 ⟨2023, 7, 14⟩ .obsorge .kjht = some .besteht ∧ sinngemaess31Abs6 ⟨2023, 7, 13⟩ .obsorge .kjht = none ∧
    sinngemaess31Abs6 ⟨2026, 1, 1⟩ .obsorge .familiengerichtshilfeBericht = some .besteht ∧ sinngemaess31Abs6 ⟨2026, 1, 1⟩ .obsorge .anderes = some .nichtGeregelt ∧
    abaenderungZuUngunsten107 ⟨2026, 1, 1⟩ .obsorge .ja = some .besteht ∧ abaenderungZuUngunsten107 ⟨2026, 1, 1⟩ .obsorge .nein = some .nichtGeregelt ∧
    abaenderungZuUngunsten107 ⟨2026, 1, 1⟩ .anderes .ja = some .nichtGeregelt ∧ abaenderungsverfahren107 ⟨2026, 1, 1⟩ = some .ausgeschlossen := by decide

/-- § 107 Abs 2 und 5: vorläufige Regelung nach der Wertung, Wirkung außer bei Ausschluss; kein Kostenersatz. -/
theorem ausstr_obsorge_vorlaeufig_und_kosten :
    vorlaeufigeRegelung107 ⟨2026, 1, 1⟩ .obsorge .ja = some .besteht ∧ vorlaeufigeRegelung107 ⟨2026, 1, 1⟩ .obsorge .nein = some .nichtGeregelt ∧
    vorlaeufigeRegelung107 ⟨2026, 1, 1⟩ .anderes .ja = some .nichtGeregelt ∧ vorlaeufigeRegelung107 ⟨2013, 1, 31⟩ .obsorge .ja = none ∧
    vorlaeufigeWirkung107 ⟨2026, 1, 1⟩ false = some .besteht ∧ vorlaeufigeWirkung107 ⟨2026, 1, 1⟩ true = some .ausgeschlossen ∧
    kostenersatz107 ⟨2026, 1, 1⟩ .persoenlicheKontakte = some .ausgeschlossen ∧ kostenersatz107 ⟨2026, 1, 1⟩ .anderes = some .nichtGeregelt ∧
    innehalten107 ⟨2026, 1, 1⟩ .offen = some .offen := by decide

/-- § 107 Abs 3: ohne Erforderlichkeit, bei Gefährdung oder unzumutbarer Beeinträchtigung ausgeschlossen; Mediationssitzungen und Psychotherapie nie; das Ausreiseverbot braucht Anhaltspunkte, eine nicht genannte Maßnahme die Gleichwertigkeit. -/
theorem ausstr_obsorge_massnahmen :
    let l : Massnahmenlage107 := { erforderlich := .ja, geschuetzteInteressenGefaehrdet := .nein, belangeUnzumutbarBeeintraechtigt := .nein, anhaltspunkteMitnahmeInsAusland := .nein }
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .beratung l = some .besteht ∧ massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .sonstige l = some .offen ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .sonstige { l with gleichwertig := .ja } = some .besteht ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .sonstige { l with gleichwertig := .nein } = some .ausgeschlossen ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .psychotherapie { l with gleichwertig := .ja } = some .ausgeschlossen ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .mediationsSitzungen l = some .ausgeschlossen ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .ausreiseverbot l = some .ausgeschlossen ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .ausreiseverbot { l with anhaltspunkteMitnahmeInsAusland := .ja } = some .besteht ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .beratung { l with erforderlich := .nein } = some .ausgeschlossen ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .beratung { l with geschuetzteInteressenGefaehrdet := .ja } = some .ausgeschlossen ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .obsorge .beratung { l with belangeUnzumutbarBeeintraechtigt := .ja } = some .ausgeschlossen ∧
    massnahmeAnzuordnen107 ⟨2026, 1, 1⟩ .anderes .beratung l = some .nichtGeregelt := by decide

/-- § 108: alle vier Voraussetzungen sind nötig, das Alter ab dem 14. und vor dem 18. Geburtstag (auch bei Geburt am 29. Februar). -/
theorem ausstr_obsorge_ablehnung108 :
    let a : Ablehnung108 := ⟨true, true, true⟩
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2012, 3, 1⟩ a = some ⟨.besteht, .besteht⟩ ∧ ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2012, 3, 2⟩ a = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ ⟨false, true, true⟩ = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ ⟨true, false, true⟩ = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2010, 1, 1⟩ ⟨true, true, false⟩ = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2008, 3, 2⟩ a = some ⟨.besteht, .besteht⟩ ∧ ablehnungDurchKind108 ⟨2026, 3, 1⟩ ⟨2008, 3, 1⟩ a = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ablehnungDurchKind108 ⟨2026, 2, 27⟩ ⟨2008, 2, 29⟩ a = some ⟨.besteht, .besteht⟩ ∧ ablehnungDurchKind108 ⟨2026, 2, 28⟩ ⟨2008, 2, 29⟩ a = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ablehnungDurchKind108 ⟨2026, 2, 27⟩ ⟨2012, 2, 29⟩ a = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧ ablehnungDurchKind108 ⟨2026, 2, 28⟩ ⟨2012, 2, 29⟩ a = some ⟨.besteht, .besteht⟩ ∧
    ablehnungDurchKind108 ⟨2013, 1, 31⟩ ⟨1998, 1, 1⟩ a = none := by decide

/-- § 109: Ende nur im erledigten Umfang; Übermittlung nur an ein anderes Gericht; Standesbeamter informiert. -/
theorem ausstr_obsorge_vereinbarung109 :
    beendigungDurchVereinbarung109 ⟨2026, 1, 1⟩ .teilweise = some ⟨.besteht, .nichtGeregelt⟩ ∧ beendigungDurchVereinbarung109 ⟨2026, 1, 1⟩ .ganz = some ⟨.besteht, .besteht⟩ ∧
    beendigungDurchVereinbarung109 ⟨2026, 1, 1⟩ .nicht = some ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧ uebermittlungNiederschrift109 ⟨2026, 1, 1⟩ false = some .besteht ∧
    uebermittlungNiederschrift109 ⟨2026, 1, 1⟩ true = some .nichtGeregelt ∧ standesbeamterInformiert109 ⟨2026, 1, 1⟩ true = some .besteht ∧
    standesbeamterInformiert109 ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧ beendigungDurchVereinbarung109 ⟨2013, 1, 31⟩ .ganz = none := by decide

/-- Jede Antwort beginnt an ihrem Tag, nicht einen Tag davor (§§ 107 bis 109). -/
theorem ausstr_obsorge_geltungsbeginn :
    let l : Massnahmenlage107 := ⟨.ja, .nein, .nein, .ja, .ja⟩
    (ausfertigungOhneBegruendung107 ⟨2013, 1, 31⟩ .obsorge true).isNone ∧ (ausfertigungOhneBegruendung107 ⟨2013, 2, 1⟩ .obsorge true).isSome ∧
    (sinngemaess31Abs6 ⟨2023, 7, 13⟩ .obsorge .kjht).isNone ∧ (sinngemaess31Abs6 ⟨2023, 7, 14⟩ .obsorge .kjht).isSome ∧
    (abaenderungZuUngunsten107 ⟨2013, 1, 31⟩ .obsorge .ja).isNone ∧ (abaenderungZuUngunsten107 ⟨2013, 2, 1⟩ .obsorge .ja).isSome ∧
    (abaenderungsverfahren107 ⟨2013, 1, 31⟩ ).isNone ∧ (abaenderungsverfahren107 ⟨2013, 2, 1⟩ ).isSome ∧
    (vorlaeufigeRegelung107 ⟨2013, 1, 31⟩ .obsorge .ja).isNone ∧ (vorlaeufigeRegelung107 ⟨2013, 2, 1⟩ .obsorge .ja).isSome ∧
    (vorlaeufigeWirkung107 ⟨2013, 1, 31⟩ false).isNone ∧ (vorlaeufigeWirkung107 ⟨2013, 2, 1⟩ false).isSome ∧
    (massnahmeAnzuordnen107 ⟨2013, 1, 31⟩ .obsorge .beratung l).isNone ∧ (massnahmeAnzuordnen107 ⟨2013, 2, 1⟩ .obsorge .beratung l).isSome ∧
    (innehalten107 ⟨2013, 1, 31⟩ .ja).isNone ∧ (innehalten107 ⟨2013, 2, 1⟩ .ja).isSome ∧
    (kostenersatz107 ⟨2013, 1, 31⟩ .obsorge).isNone ∧ (kostenersatz107 ⟨2013, 2, 1⟩ .obsorge).isSome ∧
    (ablehnungDurchKind108 ⟨2013, 1, 31⟩ ⟨1990, 1, 1⟩ ⟨true, true, true⟩).isNone ∧ (ablehnungDurchKind108 ⟨2013, 2, 1⟩ ⟨1990, 1, 1⟩ ⟨true, true, true⟩).isSome ∧
    (beendigungDurchVereinbarung109 ⟨2013, 1, 31⟩ .ganz).isNone ∧ (beendigungDurchVereinbarung109 ⟨2013, 2, 1⟩ .ganz).isSome ∧
    (uebermittlungNiederschrift109 ⟨2013, 1, 31⟩ false).isNone ∧ (uebermittlungNiederschrift109 ⟨2013, 2, 1⟩ false).isSome ∧
    (standesbeamterInformiert109 ⟨2013, 1, 31⟩ true).isNone ∧ (standesbeamterInformiert109 ⟨2013, 2, 1⟩ true).isSome := by decide

end AustrianLawLean.AussStrG.Obsorgeverfahren
