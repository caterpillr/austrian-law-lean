import AustrianLawLean.ZPO.Rekurs514
import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Rekursverfahren: Frist, Beantwortung, Vorlage, Zurückweisung, aufschiebende Wirkung (§§ 521 bis 525 ZPO)

Das Modul erfasst die Rekursfrist von 14 Tagen oder vier Wochen mit Beginn und Verfahrenshilfe (§ 521), die Zustellung der Rekursschrift und die Rekursbeantwortung (§ 521a), die Rekursvorentscheidung und die Vorlage an das Rekursgericht (§ 522), die Zurückweisung unzulässiger und verspäteter Rekurse von Amts wegen (§ 523), die fehlende aufschiebende Wirkung und die einstweilige Hemmung (§ 524) und die einstweiligen Vorkehrungen im Besitzstörungsverfahren (§ 525). Die Fristrechnung folgt `Revisionserhebung505` (`Bevollmaechtigte34.tagesfristEnde`, Verfahrenshilfe nach § 464 Abs 3 sinngemäß), die Zulässigkeit des Rekurses steht in `Rekurs514`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 521 (`NOR40105052`), § 521a (`NOR40124575`), § 522 (`NOR40030272`), § 523 (`NOR12020668`), § 524 (`NOR12020669`), § 525 (`NOR12020670`).

Zitate:
* **§ 521 ZPO:**
  * § 521 Abs 1 Satz 1: „Die Rekursfrist beträgt 14 Tage.“
  * § 521 Abs 1 Satz 2: „Richtet sich der Rekurs gegen einen Endbeschluss oder einen Aufhebungsbeschluss nach § 519 Abs. 1 Z 2, so beträgt die Rekursfrist jedoch vier Wochen.“
  * § 521 Abs 1 Satz 3: „Die Rekursfrist kann nicht verlängert werden.“
  * § 521 Abs 2: „Die Frist beginnt mit der Zustellung der schriftlichen Ausfertigung des anzufechtenden Beschlusses oder der Rekursentscheidung.“
  * § 521 Abs 3: „Der § 464 Abs. 3 ist sinngemäß anzuwenden.“
* **§ 521a ZPO:**
  * § 521a Abs 1 Satz 1: „Richtet sich nach Streitanhängigkeit ein Rekurs gegen einen Beschluss, der nicht bloß verfahrensleitend ist, so hat das Prozessgericht erster Instanz, wenn es den Rekurs nicht zurückweist, die Rekursschrift dem Gegner des Rekurswerbers zuzustellen.“
  * § 521a Abs 1 Satz 2: „Der Rekursgegner kann binnen der Notfrist von 14 Tagen, in den Fällen des § 521 Abs. 1 zweiter Satz binnen der Notfrist von vier Wochen, ab der Zustellung der Rekursschrift bei dem Prozessgericht erster Instanz eine Rekursbeantwortung anbringen.“
  * § 521a Abs 1 Satz 3: „§ 520 Abs. 1 letzter Satz und § 464 Abs. 3 gelten sinngemäß.“
  * § 521a Abs 2: „Für Revisionsrekurse nach § 528 Abs. 2a und für außerordentliche Revisionsrekurse gilt Abs. 1 mit den Maßgaben, die sich aus der sinngemäßen Anwendung der §§ 507, 507a, 507b, 508 und 508a ergeben.“
* **§ 522 ZPO:**
  * § 522 Abs 1: „Richtet sich das Rechtsmittel gegen eine Strafverfügung, gegen einen Beschluß prozeßleitender Natur, gegen die Zurückweisung eines Rechtsmittels, eines Einspruchs gegen einen Zahlungsbefehl oder eines Widerspruchs gegen ein Versäumungsurteil als verspätet oder unzulässig oder gegen einen Beschluß, mit dem ein Antrag ohne Anhörung der Gegenpartei abgewiesen worden ist, so kann das Gericht oder der Richter, dessen Entscheidung oder Verfügung angefochten wird, dem Rekursbegehren selbst stattgeben.“
  * § 522 Abs 2: „Finden sie sich hiezu nicht bestimmt oder werden andere als die im Abs. 1 bezeichneten Beschlüsse durch Rekurs angefochten, so ist der Rekurs dem Rekursgericht ohne Aufschub, im Fall des § 521a nach rechtzeitigem Einlangen der Rekursbeantwortung oder nach fruchtlosem Ablauf der hiefür offenstehenden Frist, mit allen für die Beurteilung des Rekurses erforderlichen Akten, gegebenenfalls mit einem aufklärenden Bericht, vorzulegen.“
* **§ 523 ZPO:**
  * § 523 Satz 1: „Recurse gegen Beschlüsse, wider welche nach den Vorschriften dieses Gesetzes ein Recurs überhaupt nicht stattfindet oder doch ein abgesondertes Rechtsmittel versagt ist, sowie Recurse, die nach Ablauf der Recursfrist erhoben werden, sind von dem Gerichte, bei welchem sie überreicht werden, von amtswegen zurückzuweisen.“
  * § 523 Satz 2: „Dies gilt nicht für Rekurse gegen Entscheidungen eines Gerichtes zweiter Instanz, die nur wegen des Fehlens einer erheblichen Rechtsfrage unzulässig sind (§ 519 Abs. 2, § 527 Abs. 2 letzter Satz, § 528 Abs. 1).“
* **§ 524 ZPO:**
  * § 524 Abs 1 Satz 1: „Der Recurs hat in Bezug auf die Ausführung des angefochtenen Beschlusses und den Eintritt der Vollstreckbarkeit desselben keine aufschiebende Wirkung.“
  * § 524 Abs 1 Satz 2: „Eine Ausnahme tritt, soferne nicht das Gesetz etwas anderes bestimmt, bei Strafverfügungen ein, welche im Instanzenzuge anfechtbar sind.“
  * § 524 Abs 2 Satz 1: „Wenn jedoch aus der Hemmung des Verfahrens, der Ausführung des angefochtenen Beschlusses oder der auf Grund desselben einzuleitenden Execution der Gegenpartei kein unverhältnismäßiger Nachtheil erwächst, und ohne solche Hemmung der Zweck des Recurses vereitelt würde, so hat das Gericht erster Instanz auf Antrag die einstweilige Hemmung unter gleichzeitiger Anordnung der etwa nothwendigen Sicherungsmaßregeln zu verfügen.“
  * § 524 Abs 2 Satz 2: „Gegen diesen Beschluss findet ein abgesondertes Rechtsmittel nicht statt.“
  * § 524 Abs 3: „Gleiche Befugnis steht dem Vorsteher des Gerichtes, dem Vorsitzenden des Senates oder dem beauftragten oder ersuchten Richter zu, wenn der Recurs gegen deren Beschlüsse ergriffen wird.“
* **§ 525 ZPO:**
  * § 525: „Insofern im Verfahren über eine Klage wegen Störung des Besitzstandes die während der Verhandlung getroffenen einstweiligen Vorkehrungen durch die Vollstreckung des Endbeschlusses nicht berührt werden, hat der Richter erster Instanz nach seinem Ermessen zu bestimmen, ob dieselben während der Anhängigkeit des Recurses fortdauern sollen oder schon vor Erledigung des Recurses aufzuheben seien.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 521 (54 Treffer), § 521a (121 Treffer), § 522 (15 Treffer), § 523 (26 Treffer), § 524 (23 Treffer), § 525 (0 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (bei §§ 521 bis 524 sind die zehn gelesenen nur ein Ausschnitt). Zu § 525 liegt im RIS (Justiz) unter „ZPO §525“ nichts verzeichnet; das heißt nur, dass unter dieser Norm nichts verzeichnet ist, nicht, dass es keine Rechtsprechung gibt, die sie anders zitiert. Nicht abgefragt: VwGH und VfGH. Gelesen und gestrichen, weil ohne Bezug zur Vorschrift: RS0107697 (Bankgarantie als Sicherheitsleistung, aus der Abfrage zu § 524) und RW0000493 (Bemessungsgrundlage der Rekurskosten, aus der Abfrage zu § 524). Mehrere Rechtssätze sind sehr alt (letzte Entscheidung vor 2000) oder beziehen sich auf die Rechtslage vor der ZVN 2009; sie sind bei den Lesarten und in den Einordnungen gekennzeichnet. Rechtssätze im Wortlaut:
* § 521, OGH **RS0041679** (`ECLI:AT:OGH0002:1964:RS0041679`, 6Ob195/64; 8Ob261/66; 8Ob114/70; 2026-09-29): »Nach ständiger Rechtsprechung ist das Rechtsmittel nicht erst nach Zustellung der Entscheidung, sondern schon von dem Zeitpunkt an zulässig, in dem die Bindung des Gerichtes an seine Entscheidung eingetreten ist (vgl SZ XXI/2).« Einordnung: Das Rechtsmittel ist schon ab der Bindung des Gerichts an seine Entscheidung zulässig, nicht erst ab der Zustellung; modelliert in `Rekurs514.rekursSchonNachBindung514`.
* § 521, OGH **RS0006979** (`ECLI:AT:OGH0002:1971:RS0006979`, 6Ob160/71; 1Ob190/71; 1Ob220/72; 2026-09-24): »Wird der Rekurs gegen eine Entscheidung der zweiten Instanz bei dieser selbst eingebracht, ist er von Amts wegen dem Erstgericht zu überweisen. Die Rechtzeitigkeit des Rekurses ist nach dem Zeitpunkt seines Einlangens beim Gericht erster Instanz zu beurteilen (ZBl 1928/106 ua).« Einordnung: Rekurs gegen zweitinstanzliche Entscheidung bei dieser selbst eingebracht: Überweisung an das Erstgericht, Rechtzeitigkeit nach dem Einlangen dort; modelliert in `Rekurs514.einbringungsgericht520`.
* § 521, OGH **RS0122036** (`ECLI:AT:OGH0002:2007:RS0122036`, 7Ob71/07b; 10Ob108/08t; 4Ob134/17k; 2026-09-17): »Mangels Vorliegens eines Ausnahmefalles nach § 521a ZPO beträgt die Rechtsmittelfrist bei einem Beschluss nach § 538 Abs 1 ZPO auf Zurückweisung einer Wiederaufnahmsklage im Vorprüfungsverfahren 14 Tage (so schon 7 Ob 278/02m).« Einordnung: Bei der Zurückweisung einer Wiederaufnahmsklage im Vorprüfungsverfahren beträgt die Rekursfrist 14 Tage, mangels Ausnahmefalls nach § 521a; Beispiel für `rekursfristTage` (anderer Beschluss), in `rekursfrist521_beispiele`.
* § 521, OGH **RS0098745** (`ECLI:AT:OGH0002:1996:RS0098745`, 4Ob2063/96b; 8ObA1/97y; 2Ob245/97m; 2025-10-28): »Ein Beschluss des Berufungsgerichtes, mit welchem es die Berufung ohne Sachentscheidung aus formellen Gründen zurückgewiesen hat, ist immer mit Rekurs (Vollrekurs) anfechtbar. Der Rekurs ist - anders als jener gegen die Zurückweisung der Klage - einseitig und daher innerhalb von 14 Tagen zu erheben.« Einordnung: Der Beschluss des Berufungsgerichts, die Berufung aus formellen Gründen zurückzuweisen, ist immer mit Rekurs anfechtbar; die Frist beträgt 14 Tage; Beispiel für `rekursfristTage`, in `rekursfrist521_beispiele`.
* § 521, OGH **RS0002105** (`ECLI:AT:OGH0002:1954:RS0002105`, 3Ob781/54; 2Ob45/57; 5Ob297/65; 2025-07-31): »Enthält eine Entscheidung mehrere Beschlüsse, für die an sich verschiedene Rechtsmittelfristen gelten, dann kommt für die Anfechtung einer solchen Entscheidung, gleichviel welcher ihrer Teile angegriffen wird, immer die längere Rechtsmittelfrist in Betracht.« Einordnung: Enthält eine Entscheidung mehrere Beschlüsse mit verschiedenen Rechtsmittelfristen, gilt die längere; modelliert in `rekursfristTageBeiMehrerenEntscheidungen` (Spannung „Ergänzung“).
* § 521, OGH **RS0127522** (`ECLI:AT:OGH0002:2011:RS0127522`, 5Ob219/11h; 2Ob138/12a; 4Ob136/13y (4Ob145/13x); 2025-07-31): »Die Rechtsmittelfrist für die Bekämpfung eines Beschlusses, mit dem die zweite Instanz einen Rekurs gegen einen Beschluss des Erstgerichts zurückgewiesen hat, beträgt 14 Tage (§ 521 ZPO). Das gilt seit der Änderung des § 521a Abs 1 ZPO durch die ZVN 2009 BGBl 2009/30, wenn das Datum der Entscheidung erster Instanz nach dem 30. 3. 2009 liegt (Art XIV Abs 2 ZVN 2009), auch für die Fälle zweiseitiger Rechtsmittel, sofern nicht ein Endbeschluss im Besitzstörungsverfahren oder ein Aufhebungsbeschluss nach § 519 Abs 1 Z 2 ZPO angefochten wird.« Einordnung: Die Frist gegen den Beschluss der zweiten Instanz über einen Rekurs beträgt 14 Tage, seit der ZVN 2009 auch bei zweiseitigen Rechtsmitteln, außer beim Endbeschluss im Besitzstörungsverfahren und beim Aufhebungsbeschluss nach § 519 Abs 1 Z 2; Beispiel für `rekursfristTage`, in `rekursfrist521_beispiele`.
* § 521, OGH **RS0041670** (`ECLI:AT:OGH0002:1988:RS0041670`, 9ObA39/88; 9ObA128/94; 4Ob1063/95; 2025-07-31): »Sämtliche in einem einheitlichen Erkenntnis zusammengefassten Entscheidungen können innerhalb der jeweils zur Verfügung stehenden längeren Rechtsmittelfrist angefochten werden (Beschluss über Richtigstellung der Parteienbezeichnung und Aufhebungsbeschluss gemäß § 519 Abs 1 Z 3 ZPO).« Einordnung: Alle in einem einheitlichen Erkenntnis zusammengefassten Entscheidungen können innerhalb der längeren Frist angefochten werden; modelliert in `rekursfristTageBeiMehrerenEntscheidungen` (Spannung „Ergänzung“).
* § 521, OGH **RS0130322** (`ECLI:AT:OGH0002:2015:RS0130322`, 6Ob26/15i; 6Ob242/24t; 6Ob241/24w; 2025-01-17): »Wird der Antrag auf Beigebung eines Verfahrenshilfeanwalts abgewiesen, so wird die 14-tägige Rekursfrist durch einen neuerlichen Antrag auf Beigebung eines Rechtsanwalts zur Einbringung eines Rekurses gegen diesen abweislichen Beschluss nicht unterbrochen.« Einordnung: Ein neuerlicher Antrag auf Beigebung eines Rechtsanwalts unterbricht die 14-tägige Rekursfrist nicht; modelliert in `neuerlicherAntragUnterbricht521`.
* § 521, OGH **RS0041696** (`ECLI:AT:OGH0002:1958:RS0041696`, 3Ob31/58; 3Ob781/54; 2Ob45/57; 2024-11-19): »Der Grundsatz, dass in jenen Fällen, in denen ein Beschluss oder ein Urteil mehrere Entscheidungen enthält, für die bei selbständiger Anfechtung verschiedene Rechtsmittelfristen gelten würden, für die Anfechtung dieses Urteiles oder Beschlusses eine einheitliche, nämlich die längere, Frist gilt, gilt selbst in jenen Fällen, in denen eine unzulässige Häufung vorgenommen wurde. Die besondere Bezeichnung des Rechtsmittels und der Umstand, dass allenfalls ein Rechtsmittel in nicht öffentlicher Sitzung, während das andere in öffentlicher Verhandlung erledigt werden muss, ist nicht ausschlaggebend.« Einordnung: Die einheitliche längere Frist gilt auch bei unzulässiger Häufung; modelliert in `rekursfristTageBeiMehrerenEntscheidungen` (Spannung „Ergänzung“).
* § 521, OGH **RS0102058** (`ECLI:AT:OGH0002:1996:RS0102058`, 1Ob1739/95; 1Ob2226/96a; 2Ob48/98t; 2024-10-22): »Die Prüfung der Zulässigkeit einer vom Erstgericht ohne formellen Beschluss zugelassenen Klagsänderung erfolgt nicht im Rahmen des Berufungsverfahrens, die zweite Instanz wird insoweit vielmehr als Rekursgericht tätig. Die Anfechtung einschließlich der dafür vorgesehenen Frist richtet sich daher nicht nach § 519 ZPO, sondern nach § 521 ZPO.« Einordnung: Die Anfechtung der zugelassenen Klagsänderung richtet sich nach § 521, nicht nach § 519; Verfahrensart, nicht modelliert.
* § 521a, OGH **RS0100170** (`ECLI:AT:OGH0002:1989:RS0100170`, 13Os106/89; 13Os101/91; 14Os19/04; 2026-09-24): »Es gibt nur eine Rechtsmittelausführung. Beachtlich ist die früher bei Gericht (Erstgericht) eingelangte.« Einordnung: Es gibt nur eine Rechtsmittelausführung, beachtlich ist die früher eingelangte (Strafsache); nicht auf das Zivilverfahren übertragen, nicht modelliert.
* § 521a, OGH **RS0122036** (`ECLI:AT:OGH0002:2007:RS0122036`, 7Ob71/07b; 10Ob108/08t; 4Ob134/17k; 2026-09-17): »Mangels Vorliegens eines Ausnahmefalles nach § 521a ZPO beträgt die Rechtsmittelfrist bei einem Beschluss nach § 538 Abs 1 ZPO auf Zurückweisung einer Wiederaufnahmsklage im Vorprüfungsverfahren 14 Tage (so schon 7 Ob 278/02m).« Einordnung: Mangels Ausnahmefalls nach § 521a beträgt die Rechtsmittelfrist 14 Tage; siehe zu § 521.
* § 521a, OGH **RS0118686** (`ECLI:AT:OGH0002:2004:RS0118686`, 3Ob162/03z (3Ob163/03x); 3Ob52/04z; 3Ob39/04p; 2026-06-24): »Unter Bedachtnahme auf die E des EGMR vom 6. Februar 2001 Beer gegen Österreich und die darauf gestützte Rechtsfortbildung durch Analogie im österreichischen Verfahrensrecht bleibt das Exekutionsbewilligungsverfahren - so auch bei der Exekution nach § 355 EO - in erster Instanz jedenfalls einseitig. In zweiter Instanz bleibt es gleichfalls weiterhin einseitig, soweit die Herstellung der Waffengleichheit im Rekursverfahren durch Anhörung des Rekursgegners nicht aus besonderen - nur von der zweiten Instanz im Einzelfall im Rahmen ihres pflichtgemäßen rechtlichen Ermessens beurteilbaren - Gründen geboten erscheint; letzterer Gesichtspunkt kann - in manchen Fällen (vgl 3 Ob 92/03f) - dann zum Tragen kommen, wenn eine Anrufung des Obersten Gerichtshofs jedenfalls unzulässig ist und das Rekursgericht deshalb als letzte Instanz entscheidet. In dritter Instanz ist das Rechtsmittelverfahren an sich gleichfalls einseitig, sofern nicht der Oberste Gerichtshof im Einzelfall (vgl 3 Ob 92/03f) eine Rechtsmittelbeantwortung für geboten hält.« Einordnung: Das Exekutionsbewilligungsverfahren bleibt in erster und, soweit nicht anders geboten, in zweiter Instanz einseitig; betrifft die Exekution, nicht modelliert.
* § 521a, OGH **RS0116129** (`ECLI:AT:OGH0002:2002:RS0116129`, 8Ob282/01f; 8Ob232/01b; 8Ob38/02z; 2026-06-24): »Im Konkurseröffnungsverfahren ist der Rekurs zweiseitig. Hat das Rekursgericht zwar die Rekursbeantwortung zurückgewiesen, das Vorbringen jedoch berücksichtigt, ist eine Verletzung des rechtlichen Gehörs zu verneinen.« Einordnung: Im Konkurseröffnungsverfahren ist der Rekurs zweiseitig; betrifft die Insolvenz, nicht modelliert.
* § 521a, OGH **RS0035976** (`ECLI:AT:OGH0002:1984:RS0035976`, 2Ob18/84; 8Ob2042/96v; 8Ob8/04s; 2026-06-23): »Kostenvorbehalt (nicht: Zuspruch von Kosten der Rekursbeantwortung) bei Erfolglosigkeit eines Rekurses nach § 519 Abs 1 Z 2, Abs 2 ZPO.« Einordnung: Kostenvorbehalt bei Erfolglosigkeit eines Rekurses nach § 519 Abs 1 Z 2, Abs 2; Kostenfolge, nicht modelliert.
* § 521a, OGH **RS0116198** (`ECLI:AT:OGH0002:2002:RS0116198`, 3Ob216/01p; 3Ob149/02m; 3Ob20/03t; 2026-06-23): »Der Rekurs (und auch der Revisionsrekurs) ist im Verfahren nach der EO - sieht man von den Ausnahmen nach § 84 Abs 1 und § 402 Abs 1 EO ab - stets einseitig.« Einordnung: Im Verfahren nach der EO ist der Rekurs stets einseitig (außer § 84 Abs 1 und § 402 Abs 1 EO); betrifft die Exekution, nicht modelliert.
* § 521a, OGH **RS0044016** (`ECLI:AT:OGH0002:1994:RS0044016`, 5Ob67/94; 6Ob613/95; 3Ob380/97x; 2026-06-23): »Das Revisionsrekursverfahren ist einseitig, wenn der Zurückweisungsbeschluss vor Zustellung des Sachantrags an die Antragsgegner erfolgte.« Einordnung: Das Revisionsrekursverfahren ist einseitig, wenn der Zurückweisungsbeschluss vor Zustellung des Sachantrags erfolgte; betrifft das Außerstreitverfahren, nicht modelliert.
* § 521a, OGH **RS0074920** (`ECLI:AT:OGH0002:1985:RS0074920`, 1Ob14/85; 3Ob96/90; 7Ob667/90; 2026-06-09): »Zur Chancengleichheit und damit zu den Garantien des Art 6 Abs 1 MRK gehört die Gewährleistung des rechtlichen Gehörs. Das rechtliche Gehör im Sinn dieser Bestimmung wird nicht nur dann verletzt, wenn einer Partei die Möglichkeit, sich im Verfahren zu äußern, überhaupt genommen wird, sondern auch dann, wenn einer gerichtlichen Entscheidung Tatsachen und Beweisergebnisse zugrunde gelegt werden, zu denen sich die Beteiligten nicht äußern konnten. Das Gericht hat daher den Parteien Verfahrensvorgänge, die erkennbar für sie wesentliche Tatsachen betreffen, bekanntzugeben und ihnen die Möglichkeit zu eröffnen, dazu Stellung zu nehmen. Eine Beweisaufnahme ohne Zuziehung der Parteien führt noch nicht zur Verletzung des rechtlichen Gehörs. Es genügt, dass sich eine Partei zu den Tatsachen und Beweisergebnissen vor der Entscheidung äußern kann.« Einordnung: Das rechtliche Gehör verlangt, den Parteien wesentliche Verfahrensvorgänge bekanntzugeben; Verfahrensgrundsatz, nicht modelliert.
* § 521a, OGH **RS0124565** (`ECLI:AT:OGH0002:2009:RS0124565`, 3Ob5/09w; 3Ob4/09y; 6Ob61/10d; 2026-04-28): »Da das Gesetz nicht ausspricht, dass eine Rekursbeantwortung im Fall der absoluten Unzulässigkeit des Rekurses unstatthaft wäre, ist die Rekursbeantwortung nicht wie der Rekurs selbst zurückzuweisen. Kostenersatz gebührt für die Rekursbeantwortung nur, wenn auf die Unzulässigkeit des gegnerischen Rekurses hingewiesen und zu den für die Zulässigkeit ins Treffen geführten Argumenten des Rekurswerbers Stellung genommen wird.« Einordnung: Die Rekursbeantwortung ist bei absoluter Unzulässigkeit des Rekurses nicht zurückzuweisen; Kostenersatz nur bei Hinweis auf die Unzulässigkeit; modelliert in `zurueckweisungDerRekursbeantwortung521a` und `kostenersatzRekursbeantwortung521a` (Spannung „Höchstgericht“).
* § 521a, OGH **RS0123268** (`ECLI:AT:OGH0002:2008:RS0123268`, 2Ob127/07a; 5Ob103/09x; 2Ob11/12z; 2025-11-20): »Die Beantwortung eines jedenfalls unzulässigen Rechtsmittels ist dem Verfahrensgesetz fremd (so schon 6 Ob 24/05f, 1 Ob 362/97k).« Einordnung: Die Beantwortung eines jedenfalls unzulässigen Rechtsmittels ist dem Verfahrensgesetz fremd; modelliert in `zurueckweisungDerRekursbeantwortung521a` (Spannung „Höchstgericht“).
* § 522, OGH **RS0041446** (`ECLI:AT:OGH0002:1953:RS0041446`, 3Ob618/53; 2Ob364/70; 1Ob126/70; 2021-11-16): »Stellt sich ein Postaufgabevermerk (§ 108 Abs 3 Geo), auf Grund dessen eine Revision vom OGH als verspätet zurückgewiesen wurde, nachträglich als unrichtig heraus, dann hat der OGH in analoger Anwendung des § 522 ZPO dem "Berichtigungsantrag" des Revisionswerbers Folge zu geben, seinen Zurückweisungsbeschluss aufzuheben und über die Revision sachlich zu entscheiden.« Einordnung: Ein auf unrichtigen Postaufgabevermerk gestützter Zurückweisungsbeschluss des Obersten Gerichtshofs ist in analoger Anwendung des § 522 aufzuheben; modelliert in `berichtigungDerVerspaetungsannahme522` (Analogie, Spannung „Höchstgericht“).
* § 522, OGH **RS0062267** (`ECLI:AT:OGH0002:1995:RS0062267`, 5Ob508/95; 2Ob194/00v; 6Ob310/01h; 2021-11-16): »Stellt sich die Annahme der Verspätung eines Rechtsmittels nachträglich als offenbar unrichtig heraus, dann ist dieser Fehler - auch vom Obersten Gerichtshof - in analoger Anwendung von §§ 419 Abs 1, 522 Abs 1 ZPO zu korrigieren.« Einordnung: Die offenbar unrichtige Annahme der Verspätung ist in analoger Anwendung von §§ 419 Abs 1, 522 Abs 1 zu korrigieren; modelliert in `berichtigungDerVerspaetungsannahme522` (Analogie, Spannung „Höchstgericht“).
* § 522, OGH **RS0040948** (`ECLI:AT:OGH0002:1980:RS0040948`, 1Ob653/80; 3Ob628/83; 1Ob630/84 (1Ob631/84); 2009-11-12): »Der Rechtsmittelausschluss des letzten Satzes bezieht sich nach dem Wortlaut dieser Gesetzesstelle nur auf die Bekämpfung des Beschlusses, mit dem das Versäumungsurteil aufgehoben wird.« Einordnung: Der Rechtsmittelausschluss des letzten Satzes bezieht sich nur auf den Beschluss, mit dem das Versäumungsurteil aufgehoben wird (letzte Entscheidung 2009); betrifft § 397a, nicht modelliert.
* § 522, OGH **RS0041391** (`ECLI:AT:OGH0002:1972:RS0041391`, 5Ob65/72; 5Ob38/75; 4Ob597/75; 2008-09-03): »Berufungsgericht weist, wie sich im Rekursverfahren dann auf Grund von Erhebungen über Auftrag des OGH zeigt, unter der unrichtigen Annahme der Verspätung die Berufung zurück. OGH trägt Sachentscheidung auf.« Einordnung: Das Berufungsgericht weist bei unrichtiger Annahme der Verspätung die Berufung zurück, der Oberste Gerichtshof trägt Sachentscheidung auf (letzte Entscheidung 2008); Einzelfall, nicht modelliert.
* § 522, OGH **RS0040885** (`ECLI:AT:OGH0002:1980:RS0040885`, 1Ob653/80; 1Ob576/91; 9ObA203/00v; 2003-03-20): »Der Beschluß des Prozeßgerichtes, mit dem der vor der Tagsatzung zur mündlichen Streitverhandlung gestellte Antrag des Klägers, den Widerspruch des Beklagten gegen ein wegen nicht rechtzeitiger Überreichung der Klagebeantwortung gefälltes Versäumungsurteil (§ 398 ZPO) als unzulässig zurückzuweisen, abgewiesen wird, ist mit Rekurs anfechtbar; die Rechtsmittelbeschränkung de § 397 a Abs 3 letzter Satz ZPO steht dem nicht entgegen.« Einordnung: Der Beschluss über den Widerspruch gegen ein Versäumungsurteil ist mit Rekurs anfechtbar (letzte Entscheidung 2003); betrifft § 397a, nicht modelliert.
* § 522, OGH **RS0043976** (`ECLI:AT:OGH0002:1994:RS0043976`, 9ObA100/94; 1994-07-13): »Durch diese Bestimmung soll eine offenkundige Fehlentscheidung möglichst einfach im Interesse einer rascheren Durchführung des Prozesses (Schwalb in JBl 1901, 520) behoben werden (Fasching, Kommentar IV 425) und ohne umständliches Verfahren der Weg zu einer Sachentscheidung freigemacht werden (NZ 1991, 205).« Einordnung: Zweck: Eine offenkundige Fehlentscheidung soll einfach behoben werden (letzte Entscheidung 1994); Zweckangabe, nicht modelliert.
* § 522, OGH **RS0043975** (`ECLI:AT:OGH0002:1991:RS0043975`, 5Ob100/90; 1991-03-12): »Amtswegige Behebung des Beschlusses des OGH, der einen Revisionsrekurs in Grundbuchssachen irrtümlich als verspätet zurückweist, durch den OGH.« Einordnung: Amtswegige Behebung einer irrtümlichen Zurückweisung als verspätet in Grundbuchssachen (letzte Entscheidung 1991); Grundbuch, nicht modelliert.
* § 522, OGH **RS0036563** (`ECLI:AT:OGH0002:1970:RS0036563`, 1Ob126/70; 3Ob618/53; 2Ob364/70; 1986-09-04): »Die Zurückweisung eines Rekurses durch den OGH als verspätet auf Grund des sich erst nachträglich als unrichtig erweisenden Eingangsvermerkes nach § 108 Abs 3 Geo kann weder durch Berichtigung im Sinne des § 419 Abs 1 ZPO noch durch Wiedereinsetzung in den vorigen Stand nach § 146 Abs 1 ZPO korrigiert werden.« Einordnung: Die Zurückweisung als verspätet auf Grund eines sich nachträglich als unrichtig erweisenden Eingangsvermerks kann weder durch Berichtigung noch durch Wiedereinsetzung korrigiert werden (letzte Entscheidung 1986); modelliert in `berichtigungDerVerspaetungsannahme522` (Lesart `keineKorrektur`, Spannung „Höchstgericht“).
* § 522, OGH **RS0043972** (`ECLI:AT:OGH0002:1984:RS0043972`, 6Ob1533/84; 1984-11-08): »Der OGH leitet, nachdem er in der ihm vorbehaltenen Prüfung erkannt hat, daß der Anfechtung ein Hindernis nach § 528 Abs 2 in Verbindung mit § 502 Abs 4 Z 1 ZPO nicht entgegensteht, zur Wahrung der dem Rekursgericht zukommenden und im Fall des außerordentlichen Rekurses nicht ausgeschlossenen Entscheidungsbefugnis nach § 522 Abs 1 ZPO das Rechtsmittel zunächst an das Rekursgericht weiter. Von der getroffenen Verfügung werden in analoger Anwendung des § 508 a Abs 3 ZPO beide Parteien und das Prozeßgericht durch Übersendung einer Ausfertigung in Kenntnis gesetzt.« Einordnung: Beim außerordentlichen Rekurs leitet der Oberste Gerichtshof das Rechtsmittel zunächst an das Rekursgericht weiter (letzte Entscheidung 1984); betrifft den Revisionsrekurs, im Modul `Revisionsrekurs526` behandelt.
* § 522, OGH **RS0043990** (`ECLI:AT:OGH0002:1984:RS0043990`, 6Ob1533/84; 1984-11-08): »§ 522 Abs 1 ZPO räumt dem Gericht, dessen Entscheidung angefochten ist, aus Anlaß des Rechtsmittels eine Nachprüfung seiner eigenen Entscheidung ein und vor dieser sachlichen Prüfung des Rekurses ist die funktionelle Zuständigkeit des angerufenen Rechtsmittelgerichtes zur Sachprüfung nicht gegeben.« Einordnung: § 522 Abs 1 räumt dem Gericht die Nachprüfung der eigenen Entscheidung ein, vorher fehlt die funktionelle Zuständigkeit des Rechtsmittelgerichts (letzte Entscheidung 1984); durch `vorlageAnRekursgericht522` abgedeckt, nicht eigens modelliert.
* § 523, OGH **RS0006957** (`ECLI:AT:OGH0002:1976:RS0006957`, 7Ob609/76; 6Ob726/76; 6Ob711/78; 2026-06-25): »Der Rechtssatz, dass ein Rechtsmittel bis zur sicheren Widerlegung von Zweifeln die Vermutung der Rechtzeitigkeit für sich habe (EvBl 1974/30 ua), kann nicht auf Fälle angewendet werden, in denen bereits eine öffentliche Urkunde vorliegt (hier: RS; vgl hiezu Fasching III 364), die zunächst vollen Beweis macht. In solchen Fällen muss der Rechtsmittelwerber den Gegenbeweis führen.« Einordnung: Die Vermutung der Rechtzeitigkeit gilt nicht, wenn bereits eine öffentliche Urkunde vorliegt; modelliert für die Berufung in `Berufungsbeantwortung468.vermutungDerRechtzeitigkeit`, hier derselbe Maßstab, nicht eigens abgebildet.
* § 523, OGH **RS0123439** (`ECLI:AT:OGH0002:2008:RS0123439`, 3Ob47/08w; 3Ob46/08y; 4Ob217/12h; 2026-06-23): »Ein unzulässiger, nicht an den OGH gerichteter Rekurs gegen eine Entscheidung des Obersten Gerichtshofs ist von diesem selbst sofort zurückzuweisen (analog § 523 erster Satz ZPO) und nicht dem angerufenen Gericht vorzulegen.« Einordnung: Ein unzulässiger, nicht an den Obersten Gerichtshof gerichteter Rekurs gegen dessen Entscheidung ist von diesem selbst zurückzuweisen (analog § 523 Satz 1); betrifft den Revisionsrekurs, im Modul `Revisionsrekurs526` behandelt.
* § 523, OGH **RS0044025** (`ECLI:AT:OGH0002:1954:RS0044025`, 3Ob430/54; 2Ob81/55; 1Ob640/51; 2026-02-20): »Wenn das Erstgericht seiner Obliegenheit, unzulässige oder verspätete Rekurse zurückweisen, nicht nachgekommen ist, kann diese Befugnis der zweiten Instanz nicht entzogen werden.« Einordnung: Hat das Erstgericht unzulässige oder verspätete Rekurse nicht zurückgewiesen, kann diese Befugnis der zweiten Instanz nicht entzogen werden; modelliert in `zurueckweisungDurchRekursgericht523`. Alter: nur Entscheidungen von 1951 bis 1955; ob der Rechtssatz heute gilt, ist die Eingabe `rechtssatzGiltHeute` (ohne Voreinstellung; `rekursgericht523_beispiele` zeigt die Lesarten).
* § 523, OGH **RS0007061** (`ECLI:AT:OGH0002:1969:RS0007061`, 6Ob64/69; 1Ob517/81; 7Ob655/84 (7Ob661/84; 2026-02-20): »Die Zurückweisung eines unzulässigen oder verspäteten Rechtsmittels durch das Erstgericht dient im allgemeinen der Vereinfachung der Sache und auch dazu, den höheren Instanzen Arbeit zu ersparen. Bei vollkommen uneinsichtigen Personen, die gegen jede ihnen nicht genehme Entscheidung Rechtsmittel ergreifen, führt die Zurückweisung durch das Erstgericht aber nur zu einer Verzögerung und nutzlosem Leerlauf, weshalb es zweckmäßig ist, in einem solchen Fall auch ein unzulässiges oder verspätetes Rechtsmittel der höheren Instanz vorzulegen.« Einordnung: Bei völlig uneinsichtigen Rechtsmittelwerbern ist es zweckmäßig, auch ein unzulässiges oder verspätetes Rechtsmittel der höheren Instanz vorzulegen; modelliert in `zurueckweisungVonAmtsWegen523` (Lesart Rechtsprechung, Spannung „Einschränkung“).
* § 523, OGH **RS0044054** (`ECLI:AT:OGH0002:1987:RS0044054`, 8Ob515/87; 5Ob593/88; 2Ob264/98g; 2026-02-20): »Der Sinn der im § 528 Abs 2 ZPO angeordneten Rechtsmittelbeschränkung liegt darin, Anfechtungsmöglichkeiten und Anfechtungsgründe dann zu beschränken, wenn das Rekursgericht über ein an dieses gerichtetes Rechtsmittel abgesprochen hat, nicht aber dann, wenn es die Zulässigkeit eines an die dritte Instanz gerichteten Rechtsmitteln als Durchlaufgericht verneinte.« Einordnung: Der Sinn des § 528 Abs 2 liegt in der Beschränkung bei Entscheidungen des Rekursgerichts über ein an dieses gerichtetes Rechtsmittel; betrifft § 528, im Modul `Revisionsrekurs526` behandelt.
* § 523, OGH **RS0044005** (`ECLI:AT:OGH0002:1985:RS0044005`, 8Ob70/85; 8Ob515/87; 5Ob8/87; 2026-02-20): »Die Rechtsmittelbeschränkung des § 528 Abs 2 ZPO bezieht sich ihrem Wortlaut und ihrem Sinn nach nur auf Entscheidungen des Rekursgerichtes, mit denen über ein an das Rekursgericht gerichtetes Rechtsmittel abgesprochen wurde, nicht aber auf solche, mit denen das Rekursgericht als Durchlaufgericht ein an den OGH gerichtetes Rechtsmittel zurückwies. Die Anwendung der im § 528 Abs 2 ZPO normierten Rechtsmittelbeschränkungen im letztgenannten Fall würde nämlich den Rechtsmittelwerber insofern benachteiligen, als er, wenn die Zurückweisung bereits richtigerweise (§ 523 ZPO) vom Erstgericht erfolgt wäre, nicht auf die Voraussetzungen des § 502 Abs 4 ZPO beschränkt wäre.« Einordnung: Die Beschränkung des § 528 Abs 2 bezieht sich nur auf Entscheidungen über ein an das Rekursgericht gerichtetes Rechtsmittel; betrifft § 528, im Modul `Revisionsrekurs526` behandelt.
* § 523, OGH **RS0006793** (`ECLI:AT:OGH0002:1973:RS0006793`, 6Ob189/73; 3Ob128/74; 1Ob146/74; 2025-08-12): »Wer mit seinem Antrag zurückgewiesen wurde, hat jedenfalls das Recht, die Zurückweisung mit Rekurs zu bekämpfen und eine sachliche Erledigung seiner Anträge anzustreben. Die Entscheidung über diesen Rekurs hat die Richtigkeit oder Unrichtigkeit der in erster Instanz ausgesprochenen Zurückweisung der Anträge zu prüfen und auszusprechen, ob der Rekurs berechtigt ist oder nicht.« Einordnung: Wer mit seinem Antrag zurückgewiesen wurde, kann die Zurückweisung mit Rekurs bekämpfen; Zulässigkeit des Rekurses, durch `Rekurs514` abgedeckt, nicht eigens modelliert.
* § 523, OGH **RS0126264** (`ECLI:AT:OGH0002:2010:RS0126264`, 9Ob56/10s; 1Ob27/11v; 1Ob18/15a; 2025-08-05): »Nach einer Bestätigung der erstgerichtlichen Zurückweisung eines jedenfalls unzulässigen Revisionsrekurses in zweiter Instanz ist die Anrufung des Obersten Gerichtshofs genauso nach § 528 Abs 2 Z 2 ZPO ausgeschlossen wie nach einer Bestätigung der Zurückweisung eines absolut unzulässigen Rekurses an den Obersten Gerichtshof.« Einordnung: Nach Bestätigung der Zurückweisung eines jedenfalls unzulässigen Revisionsrekurses ist die Anrufung des Obersten Gerichtshofs nach § 528 Abs 2 Z 2 ausgeschlossen; betrifft § 528, im Modul `Revisionsrekurs526` behandelt.
* § 523, OGH **RS0102028** (`ECLI:AT:OGH0002:1996:RS0102028`, 10ObS25/96; 9ObA122/97z; 9ObA311/98w; 2025-06-24): »Da gegen einen vom Berufungsgericht gefassten Aufhebungsbeschluss ohne Zulässigkeitsausspruch seiner weiteren Bekämpfungsmöglichkeit jeglicher Rekurs versagt ist, obliegt die Zurückweisungskompetenz gegen einen dennoch erhobenen Rekurs nach § 523 erster Satz ZPO bereits dem Erstgericht. Damit ist aber ein Fall des § 11a Abs 3 Z 1 ASGG für die Entscheidung des Obersten Gerichtshofes bloß durch einen Dreiersenat ohne Laienrichterbeteiligung gegeben.« Einordnung: Gegen einen Aufhebungsbeschluss ohne Zulässigkeitsausspruch ist jeder Rekurs versagt; die Zurückweisung obliegt nach § 523 Satz 1 bereits dem Erstgericht (Besetzung des Senats nach dem ASGG); modelliert in `zurueckweisungVonAmtsWegen523`, die Senatsbesetzung nicht.
* § 523, OGH **RS0006965** (`ECLI:AT:OGH0002:1973:RS0006965`, 6Ob155/73; 6Ob259/74; 1Ob123/75; 2023-10-25): »Ein Rechtsmittel hat in dem Sinn die Vermutung der Rechtzeitigkeit für sich, als es jedenfalls entgegenzunehmen und sachlich zu erledigen ist, solange nicht seine Verspätung durch die Aktenlage eindeutig ausgewiesen ist. Die Ergebnislosigkeit von Erhebungen über die Rechtzeitigkeit wirkt zum Vorteil des Rechtsmittelwerbers.« Einordnung: Ein Rechtsmittel hat die Vermutung der Rechtzeitigkeit für sich; die Ergebnislosigkeit von Erhebungen wirkt zum Vorteil des Rechtsmittelwerbers; für die Berufung in `Berufungsbeantwortung468.vermutungDerRechtzeitigkeit` modelliert, hier derselbe Maßstab, nicht eigens abgebildet.
* § 524, OGH **RS0002375** (`ECLI:AT:OGH0002:1962:RS0002375`, 3Ob144/62; 3Ob15/75 (3Ob16/75); 3Ob97/80; 2026-09-29): »Eine vom Gericht verfügte einstweilige Hemmung der Vollstreckung dauert bis zum Ablauf des Tages, an dem die rekursgerichtliche Entscheidung zugestellt wird. Solange die einstweilige Hemmung dauert, kann eine Exekution nicht bewilligt werden.« Einordnung: Die einstweilige Hemmung dauert bis zum Ablauf des Tages der Zustellung der rekursgerichtlichen Entscheidung, bis dahin kann keine Exekution bewilligt werden; modelliert in `exekutionBewilligbar524`.
* § 524, OGH **RS0041838** (`ECLI:AT:OGH0002:1973:RS0041838`, 3Ob61/73; 3Ob156/74; 3Ob83/85; 2026-06-02): »Nach Lehre (Fasching 3.Bd 691, 4.Bd 7 und 348) und Rechtsprechung (SZ 25/298 ua) kann die Erhebung eines unzulässigen Rechtsmittels den Eintritt der Rechtskraft und damit auch der Rechtskraftwirkung nicht hindern.« Einordnung: Ein unzulässiges Rechtsmittel kann den Eintritt der Rechtskraft nicht hindern; modelliert in `Revisionserhebung505.hemmungNachRechtsprechung`.
* § 524, OGH **RS0005581** (`ECLI:AT:OGH0002:1981:RS0005581`, 4Ob408/80 (4Ob409/80); 4Ob323/81; 4Ob367/82; 2026-04-29): »Wird die Auferlegung einer Sicherheitsleistung rechtzeitig bekämpft, so bleibt die Wirksamkeit dieses Ausspruches für die Zeit bis zur Entscheidung über das Rechtsmittel insofern in Schwebe, als die Möglichkeit seiner Beseitigung für den Fall der Berechtigung des RM besteht. Über die Berechtigung des Auftrages zum Erlag einer Sicherheitsleistung ist unabhängig davon zu entscheiden, ob dem dagegen erhobenen Rechtsmittel aufschiebende Wirkung (§ 524 Abs2 ZPO) zuerkannt wurde oder nicht und ob die Frist des § 396 EO allenfalls abgelaufen ist. Wird der Ausspruch über die Sicherheitsleistung beseitigt, ist die einstweilige Verfügung ohne diese Bedingung und ohne Rücksicht auf die Frist des § 396 EO (wieder) wirksam.« Einordnung: Die Wirksamkeit der Auferlegung einer Sicherheitsleistung bleibt bis zur Rekursentscheidung in Schwebe, unabhängig von der aufschiebenden Wirkung; betrifft die Sicherheitsleistung nach der EO, nicht modelliert.
* § 524, OGH **RS0121085** (`ECLI:AT:OGH0002:2006:RS0121085`, 2Ob118/06a; 4Ob97/11k; 1Ob161/25w; 2025-12-16): »Die Gewährung aufschiebender Wirkung ist stets beim hiefür funktionell zuständigen Gericht erster Instanz zu beantragen.« Einordnung: Die aufschiebende Wirkung ist stets beim funktionell zuständigen Gericht erster Instanz zu beantragen; modelliert in `hemmungsbefugnis524` und `hemmungsantragBeiRichtigemGericht524`.
* § 524, OGH **RS0044058** (`ECLI:AT:OGH0002:1972:RS0044058`, 3Ob124/71; 3Ob7/76; 4Ob323/81; 2019-05-23): »Der Hemmungsbeschluss gemäß § 524 Abs 2 ZPO wirkt konstitutiv ab dem Bewilligungstag. Eine vor Eintritt der Hemmung ergangene Exekutionsbewilligung bleibt aufrecht.« Einordnung: Der Hemmungsbeschluss wirkt konstitutiv ab dem Bewilligungstag, eine frühere Exekutionsbewilligung bleibt aufrecht; modelliert in `exekutionBewilligbar524`.
* § 524, OGH **RS0106424** (`ECLI:AT:OGH0002:1996:RS0106424`, 3Ob2359/96z; 9Ob3/18h; 3Ob50/19b; 2019-05-23): »Unter "Ausführung des Beschlusses" ist auch seine allenfalls vorliegende rechtsgestaltende Wirkung zu verstehen; die Rechtsgestaltung tritt nach § 426 Abs 2 ZPO mit der Zustellung an die Parteien ein. Eine mit konstitutiver Wirkung zuerkannte aufschiebende Wirkung eines Rekurses gegen einen rechtsgestaltenden Beschluß ginge daher in Leere.« Einordnung: Eine aufschiebende Wirkung gegen einen rechtsgestaltenden Beschluss ginge ins Leere (Rechtsgestaltung mit der Zustellung); modelliert in `hemmungWirksam524`.
* § 524, OGH **RS0043849** (`ECLI:AT:OGH0002:1968:RS0043849`, 3Ob64/68; 4Ob188/10s; 2010-12-15): »Dem Verpflichteten fehlt das rechtliche Interesse an der Bekämpfung der rekursgerichtlichen Beseitigung der seitens des Exekutionsbewilligungsgerichtes erfolgten Zuerkennung der aufschiebenden Wirkung an den Rekurs des Verpflichteten gegen die Exekutionsbewilligung, sobald diesem Rekurs nicht Folge gegeben wurde.« Einordnung: Dem Verpflichteten fehlt das rechtliche Interesse an der Bekämpfung der Beseitigung der aufschiebenden Wirkung, sobald dem Rekurs nicht Folge gegeben wurde (letzte Entscheidung 2010); Rechtsschutzinteresse, nicht modelliert (siehe `Rekurs514`).
* § 524, OGH **RS0004527** (`ECLI:AT:OGH0002:1972:RS0004527`, 3Ob94/72 (3Ob95/72); 3Ob178/74; 8Ob511/80 (8Ob512/80); 2010-12-15): »Zurückweisung des Revisionsrekurses gegen den Beschluss des Rekursgerichtes, mit welchem dem Rekurs des Verpflichteten gegen den erstgerichtlichen Beschluss auf Verhängung einer Geldstrafe gemäß § 355 EO hemmende Wirkung zuerkannt wurde, mangels Rechtsschutzinteresses, wenn der OGH gleichzeitig endgültig in der Hauptsache entscheidet.« Einordnung: Der Revisionsrekurs gegen die Zuerkennung der hemmenden Wirkung ist mangels Rechtsschutzinteresses zurückzuweisen, wenn gleichzeitig in der Hauptsache endgültig entschieden wird (letzte Entscheidung 2010); Rechtsschutzinteresse, nicht modelliert.

## Spannungen

### Länge der Rekursfrist bei mehreren Entscheidungen in einem Beschluss
**Art:** Ergänzung

**Wortlaut:** § 521 Abs 1 Satz 1 und 2 ZPO (`NOR40105052`): „Die Rekursfrist beträgt 14 Tage.“ „Richtet sich der Rekurs gegen einen Endbeschluss oder einen Aufhebungsbeschluss nach § 519 Abs. 1 Z 2, so beträgt die Rekursfrist jedoch vier Wochen.“

**Rechtsprechung:** OGH RS0002105: »Enthält eine Entscheidung mehrere Beschlüsse, für die an sich verschiedene Rechtsmittelfristen gelten, dann kommt für die Anfechtung einer solchen Entscheidung, gleichviel welcher ihrer Teile angegriffen wird, immer die längere Rechtsmittelfrist in Betracht.«

**Modell:** `rekursfristTageBeiMehrerenEntscheidungen` mit `Revisionsverfahren508.Lesart.wortlaut` sagt dazu nichts (`none`, der Text kennt nur die Frist je Beschlussart); mit `Revisionsverfahren508.Lesart.rechtsprechung` gilt die längere Frist. Der Satz `mehrere521_lesarten` zeigt den Unterschied.

### Rekursbeantwortung bei absolut unzulässigem Rekurs
**Art:** Höchstgericht

**Wortlaut:** § 521a Abs 1 Satz 2 ZPO (`NOR40124575`): „Der Rekursgegner kann binnen der Notfrist von 14 Tagen, in den Fällen des § 521 Abs. 1 zweiter Satz binnen der Notfrist von vier Wochen, ab der Zustellung der Rekursschrift bei dem Prozessgericht erster Instanz eine Rekursbeantwortung anbringen.“

**Rechtsprechung:** OGH RS0124565: »Da das Gesetz nicht ausspricht, dass eine Rekursbeantwortung im Fall der absoluten Unzulässigkeit des Rekurses unstatthaft wäre, ist die Rekursbeantwortung nicht wie der Rekurs selbst zurückzuweisen.« OGH RS0123268: »Die Beantwortung eines jedenfalls unzulässigen Rechtsmittels ist dem Verfahrensgesetz fremd (so schon 6 Ob 24/05f, 1 Ob 362/97k).«

**Modell:** Die Rechtssätze führen für die Rekursbeantwortung bei jedenfalls unzulässigem Rekurs nicht zu demselben Ergebnis: RS0124565 schließt die Zurückweisung der Beantwortung aus, RS0123268 nennt sie ‚dem Verfahrensgesetz fremd‘ und sagt zur Zurückweisung nichts. Wie beide zusammenpassen, ist offen; `zurueckweisungDerRekursbeantwortung521a` nimmt die Lesart als Eingabe (`LesartUnzulaessigerRekurs521a.nichtZurueckzuweisen` oder `.verfahrensgesetzFremd`, Ergebnis `ausgeschlossen` oder `offen`); der Satz `beantwortung521a_lesarten` zeigt den Unterschied. Die Kostenfolge nach RS0124565 steht in `kostenersatzRekursbeantwortung521a`.

### Berichtigung der Verspätungsannahme durch den Obersten Gerichtshof
**Art:** Höchstgericht

**Wortlaut:** § 522 Abs 1 ZPO (`NOR40030272`): „Richtet sich das Rechtsmittel gegen eine Strafverfügung, gegen einen Beschluß prozeßleitender Natur, gegen die Zurückweisung eines Rechtsmittels, eines Einspruchs gegen einen Zahlungsbefehl oder eines Widerspruchs gegen ein Versäumungsurteil als verspätet oder unzulässig oder gegen einen Beschluß, mit dem ein Antrag ohne Anhörung der Gegenpartei abgewiesen worden ist, so kann das Gericht oder der Richter, dessen Entscheidung oder Verfügung angefochten wird, dem Rekursbegehren selbst stattgeben.“

**Rechtsprechung:** OGH RS0062267 (letzte Entscheidung 2021): »Stellt sich die Annahme der Verspätung eines Rechtsmittels nachträglich als offenbar unrichtig heraus, dann ist dieser Fehler - auch vom Obersten Gerichtshof - in analoger Anwendung von §§ 419 Abs 1, 522 Abs 1 ZPO zu korrigieren.« OGH RS0036563 (letzte Entscheidung 1986): »Die Zurückweisung eines Rekurses durch den OGH als verspätet auf Grund des sich erst nachträglich als unrichtig erweisenden Eingangsvermerkes nach § 108 Abs 3 Geo kann weder durch Berichtigung im Sinne des § 419 Abs 1 ZPO noch durch Wiedereinsetzung in den vorigen Stand nach § 146 Abs 1 ZPO korrigiert werden.«

**Modell:** Die beiden Rechtssätze widersprechen einander bei der nachträglich als unrichtig erkannten Verspätungsannahme des Obersten Gerichtshofs; der jüngere (RS0062267, ebenso RS0041446) lässt die Korrektur zu, der ältere und einzig einmal ergangene (RS0036563) schließt sie aus. Welcher gilt, ist offen. `berichtigungDerVerspaetungsannahme522` nimmt die Lesart als Eingabe (`LesartBerichtigung522.analogeKorrektur` oder `.keineKorrektur`); der Satz `berichtigung522_lesarten` zeigt den Unterschied. Beide Rechtssätze übertragen § 522 auf den Obersten Gerichtshof (Analogie).

### Zurückweisung von Amts wegen bei uneinsichtigen Rechtsmittelwerbern
**Art:** Einschränkung

**Wortlaut:** § 523 Satz 1 ZPO (`NOR12020668`): „Recurse gegen Beschlüsse, wider welche nach den Vorschriften dieses Gesetzes ein Recurs überhaupt nicht stattfindet oder doch ein abgesondertes Rechtsmittel versagt ist, sowie Recurse, die nach Ablauf der Recursfrist erhoben werden, sind von dem Gerichte, bei welchem sie überreicht werden, von amtswegen zurückzuweisen.“

**Rechtsprechung:** OGH RS0007061: »Bei vollkommen uneinsichtigen Personen, die gegen jede ihnen nicht genehme Entscheidung Rechtsmittel ergreifen, führt die Zurückweisung durch das Erstgericht aber nur zu einer Verzögerung und nutzlosem Leerlauf, weshalb es zweckmäßig ist, in einem solchen Fall auch ein unzulässiges oder verspätetes Rechtsmittel der höheren Instanz vorzulegen.«

**Modell:** `zurueckweisungVonAmtsWegen523` mit `Revisionsverfahren508.Lesart.wortlaut` ordnet die Zurückweisung zwingend an; mit `Revisionsverfahren508.Lesart.rechtsprechung` entfällt die Pflicht bei einem uneinsichtigen Rechtsmittelwerber (die Vorlage ist dann gestattet). Der Satz `zurueckweisung523_lesarten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nicht bloß verfahrensleitend‘ (§ 521a Abs 1 Satz 1):** Wann ein Beschluss ‚bloß verfahrensleitend‘ ist, sagt der Text nicht; Wertung der Eingabe.
* **‚Unverhältnismäßiger Nachteil‘ und ‚Zweck des Rekurses vereitelt‘ (§ 524 Abs 2 Satz 1):** Beides sind Wertungen der Eingabe; Voraussetzungen der Pflicht zur Hemmung sind beide zusammen.
* **‚Nach seinem Ermessen‘ (§ 525):** Das Ermessen über die Fortdauer ist nicht abgebildet; das Modell kennt nur die Befugnis (`ermessenUeberFortdauer525`).
* **‚Von amtswegen‘ (§ 523 Satz 1) und Zeitpunkt der Zurückweisung:** Der Text sagt nicht, ob die Zurückweisung erst nach Ablauf einer Frist für die Rekursbeantwortung zulässig ist (Eingabe).

## Befunde

Das Modul `Rekursverfahren521` bildet §§ 521 bis 525 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Rekursfrist (`rekursfrist521_beispiele`, `rekursfrist521_verfahrenshilfe`, `rekursfrist_hemmung222`, `rekursfrist_wie_notfristEndeImVerfahren`, `rekursfrist_verlaengerung_unerheblich`, `mehrere521_lesarten`, `antrag521_beispiele`, `fristBeginn_wie_beantwortung`):** Die Frist beträgt 14 Tage (andere Beschlüsse) oder vier Wochen (Endbeschluss und Aufhebungsbeschluss nach § 519 Abs 1 Z 2), beginnt mit der Zustellung der schriftlichen Ausfertigung, rückt bei freien Tagen und kann nicht verlängert werden (bewiesen); ein innerhalb der Frist gestellter Verfahrenshilfeantrag verschiebt den Beginn wie in § 464 Abs 3, ein neuerlicher Antrag unterbricht nicht.
* **Beantwortung (`zustellung521a_beispiele`, `beantwortungsfrist521a_beispiele`, `anwalt521a_beispiele`, `beantwortung521a_lesarten`, `kosten521a_beispiele`, `verweisung521a_beispiele`):** Das Prozessgericht stellt die Rekursschrift nach Streitanhängigkeit bei nicht bloß verfahrensleitenden Beschlüssen zu, wenn es nicht zurückweist; der Rekursgegner hat dieselbe Frist wie der Rekurswerber, ab Zustellung der Rekursschrift; die Beantwortung braucht die Unterschrift eines Rechtsanwalts.
* **Vorentscheidung und Vorlage (`rekursvorentscheidung522_beispiele`, `vorlage522_beispiele`, `berichtigung522_lesarten`):** Bei den Beschlüssen des Abs 1 kann das Gericht dem Rekurs selbst stattgeben; sonst und bei Nichtstattgabe ist der Rekurs dem Rekursgericht vorzulegen, bei zweiseitigem Rekurs erst nach der Beantwortung oder dem Ablauf der Frist.
* **Zurückweisung (`zurueckweisung523_beispiele`, `zurueckweisung523_lesarten`, `rekursgericht523_beispiele`):** Unzulässige und verspätete Rekurse sind von Amts wegen zurückzuweisen, nicht bei zweitinstanzlichen Entscheidungen, die nur wegen Fehlens einer erheblichen Rechtsfrage unzulässig sind; das Recht der zweiten Instanz bleibt, wenn das Erstgericht nicht zurückgewiesen hat.
* **Hemmung (`wirkung524_beispiele`, `hemmung524_beispiele`, `befugnis524_beispiele`, `exekution524_beispiele`, `wirksam524_beispiele`, `hemmungsbeschluss524_beispiele`):** Der Rekurs hat keine aufschiebende Wirkung, außer bei Strafverfügungen im Instanzenzug; die einstweilige Hemmung ist zu verfügen, wenn der Gegenpartei kein unverhältnismäßiger Nachteil droht und der Zweck des Rekurses sonst vereitelt würde; gegen den Beschluss gibt es kein abgesondertes Rechtsmittel.
* **Besitzstörung (`vorkehrungen525_beispiele`):** Der Richter erster Instanz bestimmt nach seinem Ermessen über die Fortdauer der einstweiligen Vorkehrungen.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Nur‘ nennt eine notwendige Bedingung: Fehlt sie, ist die Folge `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts.
* Die Rekursfrist und die Frist der Rekursbeantwortung rechnen ab dem Tag nach der Zustellung (Handlungsfrist nach § 126 Abs 2, Notfrist nach § 521a), 14 Tage und vier Wochen = 28 Tage, ein Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten anderen Tag ; die Notfristen im Rekursverfahren werden nach § 222 gehemmt (`Fristberechnung125.notfristEndeTag`), außer in den Verfahren des Abs 2 Satz 2 Z 1 bis 10 (die Lage `Notfristlage` ist Eingabe, ohne Voreinstellung; Versäumungs- und Anerkenntnisurteile betreffen den Rekurs nicht, Abs 2 Satz 1 nennt nur Berufung und Revision).
* Die Verfahrenshilfe verschiebt den Fristbeginn nur bei einem innerhalb der Frist gestellten Antrag (§ 464 Abs 3 sinngemäß); `Berufungsbeantwortung468.beantwortungsfristBeginn` rechnet mit 28 Tagen, deshalb bildet `fristBeginnNachAntrag` dieselbe Regel für beliebig lange Fristen; der Satz `fristBeginn_wie_beantwortung` beweist, dass beide bei 28 Tagen übereinstimmen.
* Wertungen (‚bloß verfahrensleitend‘, ‚unverhältnismäßiger Nachteil‘, ‚Zweck vereitelt‘, ‚offenbar unrichtig‘, ‚uneinsichtig‘) sind Eingaben; Voreinstellungen gibt es nicht.
* Die Hemmungsbefugnis nach Abs 3 kommt dem Vorsteher, dem Vorsitzenden des Senats, dem beauftragten oder ersuchten Richter bei Rekursen gegen deren Beschlüsse zu; für das Rekursgericht selbst regelt § 524 nichts (OGH RS0121085: stets das Gericht erster Instanz).

## Mutationstest

`tools/mutiere.py AustrianLawLean/ZPO/Rekursverfahren521.lean --mut … -j 2` (ohne die Musterlagen und Beispiele): 84 Mutanten, 73 gültig, 65 getötet, 8 überlebt, 11 ungültig (Fehler in einer Definition). Alle 8 Überlebenden sind gleichwertig: Sie vertauschen die Operanden kommutativer Verknüpfungen (`Wertung.und`, `Wertung.oder`, `kombiniere`, die Summanden in `Bevollmaechtigte34.tagesfristEnde`).

Im ersten Lauf überlebten sieben Grenzfälle in `fristBeginnNachAntrag` und `rechtzeitigNachFrist` (Antrag am letzten Tag der Frist, Einbringung am Zustellungstag, Fristende bei unentschiedenem Antrag; dazu die Zweige ‚nach Fristende‘). Der Satz `grenzfaelle521_beispiele` tötet sie.

Sätze ohne brechenden Mutanten (rekursfrist_verlaengerung_unerheblich, beantwortungsfrist_wie_rekursfrist, rekursvorentscheidung522_beispiele, berichtigung522_lesarten): Sie prüfen die Zweige von Definitionen, für die das Werkzeug keinen gültigen Mutanten fand (reine Wertetabellen, Weiterleitungen, konstante Werte), oder die Unerheblichkeit einer Eingabe (`rfl`). Definitionen ohne gültigen Mutanten: rekursRechtzeitig521, beantwortungsfristTage521a, rekursbeantwortungRechtzeitig521a, selbstStattgebenMoeglich522, berichtigungDerVerspaetungsannahme522, hemmungsbefugnis524. Dafür 9 Handmutanten (Ausgang-Literale; bei den drei Weiterleitungen die Fristlänge durch 14 ersetzt): alle gültig und getötet.

Definitionen ohne Killer: `rekursfristEnde`: Der einzige Mutant vertauscht die Summanden in `Bevollmaechtigte34.tagesfristEnde` (Zustellungstag und Fristlänge, `ereignis + tage`), das ist gleichwertig; die Fristlänge selbst prüfen `rekursfrist521_beispiele` und die Handmutanten bei `rekursRechtzeitig521`.
**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def zurueckweisungDurchRekursgericht523`, `-j 2`):** Die Definition wurde nach dem Review geändert (Eingabe `rechtssatzGiltHeute` bei RS0044025, Entscheidungen von 1951 bis 1955): 3 Mutanten, 3 gültig, 3 getötet, 0 überlebt. Handmutanten (alle gültig und getötet): ohne die Eingabe (`grund` allein, `rechtssatzGiltHeute` allein, `Wertung.oder` statt `Wertung.und`) und mit `.ausgeschlossen` statt ‚nicht geregelt‘ nach Zurückweisung durch das Erstgericht. Der neue Satz `fristBeginn_wie_beantwortung` (Fristbeginn nach Verfahrenshilfe bei 28 Tagen wie `Berufungsbeantwortung468.beantwortungsfristBeginn`) ist ein Beweis über alle Eingaben (`cases`, `rfl`).

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def rekursfristEnde --def fristBeginnNachAntrag --def rechtzeitigNachFrist --def rekursRechtzeitig521 --def rekursbeantwortungRechtzeitig521a`, `-j 2`):** Die Fristen rechnen seitdem mit der Hemmung nach § 222 (`Notfristlage`, Verfahren `rekurs`): 30 Mutanten, 24 gültig, 24 getötet, 0 überlebt, 6 ungültig. Im ersten Lauf überlebte ein Mutant (vertauschte Argumente von `notfristEndeTag` im Zweig ‚unentschiedener Antrag‘ von `rechtzeitigNachFrist`, ohne Hemmung gleich); der Satz `rekursfrist_hemmung222` (unentschiedener Antrag bei Zustellung am 1. Juli) tötet ihn. `rekursRechtzeitig521` und `rekursbeantwortungRechtzeitig521a` haben keinen gültigen Mutanten des Werkzeugs; von Hand mutiert (alle gültig und getötet): falsche Fristlänge (28 beziehungsweise 14 Tage) und ein anderes Verfahren (`anderes`, ohne Hemmung).

## Nicht modelliert

Nicht abgebildet sind die Rekurse im Exekutions-, Insolvenz- und Außerstreitverfahren (RS0118686, RS0116129, RS0116198, RS0044016), die Kostenfolgen (RS0035976), das rechtliche Gehör als Verfahrensgrundsatz (RS0074920), das Rechtsschutzinteresse an der Hemmung (RS0043849, RS0004527), die Sicherheitsleistung (RS0005581), die Fälle des § 397a (RS0040948, RS0040885), die Verfahrensart bei der Klagsänderung (RS0102058), die Zuständigkeit des Obersten Gerichtshofs beim außerordentlichen Rekurs und bei der Beschränkung des § 528 (RS0043972, RS0044054, RS0044005, RS0126264, RS0123439, im Modul `Revisionsrekurs526` behandelt) und das Ermessen nach § 525.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 521 bis 525 ZPO, OGH RS0002105, RS0124565, RS0123268, RS0062267, RS0036563, RS0007061, RS0121085, RS0002375 | `rekursfrist521_beispiele`, `mehrere521_lesarten`, `beantwortung521a_lesarten`, `berichtigung522_lesarten`, `zurueckweisung523_lesarten`, `exekution524_beispiele`

namespace AustrianLawLean.ZPO.Rekursverfahren521

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Fristberechnung125 (Notfristlage Rechtsmittelverfahren notfristEndeTag)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464)
open AustrianLawLean.ZPO.Revisionsverfahren508 (Lesart)

/-! ## Rekursfrist (§ 521) -/

/-- Die Beschlussarten, für die § 521 Abs 1 verschiedene Fristen vorsieht. -/
inductive Beschlussart521 where
  /-- Ein Endbeschluss (vier Wochen). -/
  | endbeschluss
  /-- Ein Aufhebungsbeschluss nach § 519 Abs 1 Z 2 (vier Wochen). -/
  | aufhebungsbeschlussNach519Abs1Z2
  /-- Jeder andere Beschluss (14 Tage). -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 521 Abs 1 Satz 1 und 2:** Die Rekursfrist beträgt 14 Tage; richtet sich der Rekurs gegen einen Endbeschluss oder einen Aufhebungsbeschluss nach § 519 Abs 1 Z 2, beträgt sie vier Wochen (28 Tage).
    * @key p521/abs1/satz1
    * @key p521/abs1/satz2 -/
def rekursfristTage : Beschlussart521 → Nat
  | .endbeschluss => 28
  | .aufhebungsbeschlussNach519Abs1Z2 => 28
  | .anderer => 14

/-- **§ 521 Abs 2 (Fristende):** Die Frist beginnt mit der Zustellung der schriftlichen Ausfertigung des anzufechtenden Beschlusses oder der Rekursentscheidung (der Zustellungstag zählt nicht mit); fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet sie am nächsten anderen Tag; sie wird nach § 222 gehemmt, soweit die Lage `l` keine Ausnahme des Abs 2 Satz 2 begründet (`Fristberechnung125.notfristEndeTag`).
    * @key p521/abs2 -/
def rekursfristEnde (k : Fristkalender) (l : Notfristlage) (art : Beschlussart521) (zustellungDerAusfertigung : Tag) : Tag :=
  notfristEndeTag k .rekurs l zustellungDerAusfertigung (rekursfristTage art)

/-- Der Beginn einer Frist von `tage` Tagen nach einem Antrag auf Beigebung eines Rechtsanwalts (§ 464 Abs 3 sinngemäß, wie `Berufungsbeantwortung468.beantwortungsfristBeginn`, aber für beliebig lange Fristen): Ein innerhalb der Frist gestellter Antrag verschiebt den Beginn bei Beigebung auf die Zustellung des Bescheids und der Ausfertigung an den Anwalt, bei Abweisung auf die Rechtskraft des Beschlusses; ein unentschiedener rechtzeitiger Antrag lässt den Beginn offen (`none`).
    * @key p521/abs3 -/
def fristBeginnNachAntrag (k : Fristkalender) (v : Rechtsmittelverfahren) (l : Notfristlage) (tage : Nat) (zustellung : Tag) : Antrag464 → Option Tag
  | .keiner => some zustellung
  | .gestelltUnentschieden t => if t ≤ notfristEndeTag k v l zustellung tage then none else some zustellung
  | .gestelltBeigegeben t bescheid anwalt =>
      if t ≤ notfristEndeTag k v l zustellung tage then some (max bescheid anwalt) else some zustellung
  | .gestelltAbgewiesen t rechtskraft => if t ≤ notfristEndeTag k v l zustellung tage then some rechtskraft else some zustellung

/-- Die Rechtzeitigkeit nach einer Frist von `tage` Tagen mit Verfahrenshilfe (`fristBeginnNachAntrag`): `besteht`, wenn die Einbringung vom Zustellungstag an bis einschließlich zum Fristende erfolgt; später `ausgeschlossen`; vor der Zustellung ‚nicht geregelt‘; hängt der Beginn an einem unentschiedenen Antrag, `offen` (innerhalb der Frist ohne Antrag `besteht`).
    * Keine eigene Stelle; Hilfsfunktion für `rekursRechtzeitig521` und `rekursbeantwortungRechtzeitig521a`. -/
def rechtzeitigNachFrist (k : Fristkalender) (v : Rechtsmittelverfahren) (l : Notfristlage) (tage : Nat) (zustellung einbringung : Tag) (a : Antrag464) : Ausgang :=
  if einbringung < zustellung then .nichtGeregelt
  else match fristBeginnNachAntrag k v l tage zustellung a with
    | none => if einbringung ≤ notfristEndeTag k v l zustellung tage then .besteht else .offen
    | some beginn => if einbringung ≤ notfristEndeTag k v l beginn tage then .besteht else .ausgeschlossen

/-- **§ 521 Abs 1 Satz 3 und Abs 2, 3:** Die Rekursfrist kann nicht verlängert werden (eine gewährte Verlängerung `_verlaengerungGewaehrt` ist unerheblich, Satz `rekursfrist_verlaengerung_unerheblich`); § 464 Abs 3 gilt sinngemäß: Der Rekurs ist rechtzeitig, wenn er vom Zustellungstag der Ausfertigung an bis einschließlich zum Fristende (nach Verfahrenshilfe) eingebracht wird.
    * @key p521/abs1/satz3
    * @key p521/abs2
    * @key p521/abs3 -/
def rekursRechtzeitig521 (k : Fristkalender) (l : Notfristlage) (art : Beschlussart521) (zustellungDerAusfertigung einbringung : Tag) (a : Antrag464)
    (_verlaengerungGewaehrt : Bool) : Ausgang :=
  rechtzeitigNachFrist k .rekurs l (rekursfristTage art) zustellungDerAusfertigung einbringung a

/-- Die Frist bei mehreren Entscheidungen in einem Beschluss: Nach dem Wortlaut sagt § 521 dazu nichts (`none`); nach der Rechtsprechung (OGH RS0002105, RS0041696, RS0041670) gilt die längere Frist (`some`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 521 Abs 1. -/
def rekursfristTageBeiMehrerenEntscheidungen (l : Lesart) (a b : Beschlussart521) : Option Nat :=
  match l with
  | .wortlaut => none
  | .rechtsprechung => some (max (rekursfristTage a) (rekursfristTage b))

/-- Ein neuerlicher Antrag auf Beigebung eines Rechtsanwalts zur Einbringung des Rekurses gegen den abweisenden Beschluss unterbricht die 14-tägige Rekursfrist nicht (OGH RS0130322): Die Unterbrechung ist `ausgeschlossen`, wenn es sich um einen neuerlichen Antrag handelt; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 521 Abs 3. -/
def neuerlicherAntragUnterbricht521 (neuerlicherAntrag : Bool) : Ausgang :=
  if neuerlicherAntrag then .ausgeschlossen else .nichtGeregelt

/-! ## Zustellung und Rekursbeantwortung (§ 521a) -/

/-- **§ 521a Abs 1 Satz 1:** Richtet sich nach Streitanhängigkeit ein Rekurs gegen einen Beschluss, der nicht bloß verfahrensleitend ist, hat das Prozessgericht erster Instanz, wenn es den Rekurs nicht zurückweist, die Rekursschrift dem Gegner zuzustellen: `besteht` (Pflicht), wenn der Beschluss nicht bloß verfahrensleitend ist (`nein`); ist er es (`ja`), ist nichts geregelt; `offen`, wenn es offen ist; vor Streitanhängigkeit oder bei Zurückweisung regelt Satz 1 nichts.
    * @key p521a/abs1/satz1 -/
def zustellungDerRekursschrift521a (nachStreitanhaengigkeit zurueckgewiesen : Bool) (bloszVerfahrensleitend : Wertung) : Ausgang :=
  if nachStreitanhaengigkeit && !zurueckgewiesen then Ausgang.ausWertung (Wertung.nicht bloszVerfahrensleitend) else .nichtGeregelt

/-- **§ 521a Abs 1 Satz 2:** Die Frist der Rekursbeantwortung beträgt 14 Tage, in den Fällen des § 521 Abs 1 zweiter Satz vier Wochen (28 Tage): wie die Rekursfrist (`rekursfristTage`).
    * @key p521a/abs1/satz2 -/
def beantwortungsfristTage521a (art : Beschlussart521) : Nat := rekursfristTage art

/-- **§ 521a Abs 1 Satz 2 und 3 (mit § 464 Abs 3):** Der Rekursgegner kann binnen der Notfrist ab der Zustellung der Rekursschrift bei dem Prozessgericht erster Instanz eine Rekursbeantwortung anbringen, mit Verfahrenshilfe sinngemäß: `besteht`, wenn sie vom Zustellungstag an bis einschließlich zum Fristende eingebracht wird; später `ausgeschlossen`; vor der Zustellung ‚nicht geregelt‘; bei unentschiedenem Antrag `offen`.
    * @key p521a/abs1/satz2
    * @key p521a/abs1/satz3 -/
def rekursbeantwortungRechtzeitig521a (k : Fristkalender) (l : Notfristlage) (art : Beschlussart521) (zustellungDerRekursschrift einbringung : Tag) (a : Antrag464) : Ausgang :=
  rechtzeitigNachFrist k .rekurs l (beantwortungsfristTage521a art) zustellungDerRekursschrift einbringung a

/-- **§ 521a Abs 1 Satz 3 (mit § 520 Abs 1 letzter Satz):** Die Rekursbeantwortung muss mit der Unterschrift eines Rechtsanwalts versehen sein (‚müssen‘: notwendige Bedingung): Fehlt sie, ist die Beantwortung mangelhaft (`ausgeschlossen`); sonst folgt daraus allein nichts (‚nicht geregelt‘).
    * @key p521a/abs1/satz3 -/
def rekursbeantwortungMitAnwalt521a (unterschriftEinesRechtsanwalts : Bool) : Ausgang :=
  if unterschriftEinesRechtsanwalts then .nichtGeregelt else .ausgeschlossen

/-- **§ 521a Abs 2:** Für Revisionsrekurse nach § 528 Abs 2a und für außerordentliche Revisionsrekurse gilt Abs 1 mit den Maßgaben, die sich aus der sinngemäßen Anwendung der §§ 507, 507a, 507b, 508 und 508a ergeben: `besteht`, wenn es sich um einen solchen Revisionsrekurs handelt; sonst regelt Abs 2 nichts.
    * @key p521a/abs2 -/
def verweisungAufRevisionsregeln521a (revisionsrekursNach528Abs2aOderAusserordentlich : Bool) : Ausgang :=
  if revisionsrekursNach528Abs2aOderAusserordentlich then .besteht else .nichtGeregelt

/-- Die Lesart zur Rekursbeantwortung bei absolut unzulässigem Rekurs: OGH RS0124565 (`nichtZurueckzuweisen`) oder RS0123268 (`verfahrensgesetzFremd`). -/
inductive LesartUnzulaessigerRekurs521a where
  | nichtZurueckzuweisen
  | verfahrensgesetzFremd
  deriving DecidableEq, Repr

/-- Die Zurückweisung der Rekursbeantwortung bei jedenfalls unzulässigem Rekurs: Nach RS0124565 ist sie nicht zurückzuweisen (`ausgeschlossen`); nach RS0123268 ist die Beantwortung ‚dem Verfahrensgesetz fremd‘, der Rechtssatz sagt zur Zurückweisung nichts (`offen`); bei zulässigem Rekurs regelt keiner der Rechtssätze etwas (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 521a Abs 1 (Spannung „Höchstgericht“). -/
def zurueckweisungDerRekursbeantwortung521a (l : LesartUnzulaessigerRekurs521a) (rekursJedenfallsUnzulaessig : Bool) : Ausgang :=
  if rekursJedenfallsUnzulaessig then
    match l with
    | .nichtZurueckzuweisen => .ausgeschlossen
    | .verfahrensgesetzFremd => .offen
  else .nichtGeregelt

/-- Kostenersatz für die Rekursbeantwortung bei absolut unzulässigem Rekurs gebührt nur, wenn auf die Unzulässigkeit hingewiesen und zu den Argumenten des Rekurswerbers für die Zulässigkeit Stellung genommen wird (OGH RS0124565, ‚nur‘: notwendige Bedingung): ohne das ist er `ausgeschlossen`, mit beidem folgt daraus allein nichts (‚nicht geregelt‘); bei zulässigem Rekurs regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 521a Abs 1. -/
def kostenersatzRekursbeantwortung521a (rekursJedenfallsUnzulaessig hinweisAufUnzulaessigkeitMitStellungnahme : Bool) : Ausgang :=
  if rekursJedenfallsUnzulaessig && !hinweisAufUnzulaessigkeitMitStellungnahme then .ausgeschlossen else .nichtGeregelt

/-! ## Vorentscheidung und Vorlage (§ 522) -/

/-- Die Beschlussarten des § 522 Abs 1 und die übrigen. -/
inductive Beschlussart522 where
  /-- Eine Strafverfügung. -/
  | strafverfuegung
  /-- Ein Beschluss prozessleitender Natur. -/
  | prozessleitend
  /-- Die Zurückweisung eines Rechtsmittels, Einspruchs gegen einen Zahlungsbefehl oder Widerspruchs gegen ein Versäumungsurteil als verspätet oder unzulässig. -/
  | zurueckweisungAlsVerspaetetOderUnzulaessig
  /-- Ein Beschluss, mit dem ein Antrag ohne Anhörung der Gegenpartei abgewiesen wurde. -/
  | abweisungOhneAnhoerung
  /-- Ein anderer Beschluss. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 522 Abs 1:** Richtet sich das Rechtsmittel gegen eine Strafverfügung, einen prozessleitenden Beschluss, die Zurückweisung eines Rechtsmittels, Einspruchs oder Widerspruchs als verspätet oder unzulässig oder gegen die Abweisung eines Antrags ohne Anhörung der Gegenpartei, kann das Gericht oder der Richter, dessen Entscheidung angefochten wird, dem Rekursbegehren selbst stattgeben: `besteht` (Befugnis) für diese Beschlüsse; für andere regelt Abs 1 nichts.
    * @key p522/abs1 -/
def selbstStattgebenMoeglich522 : Beschlussart522 → Ausgang
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-- **§ 522 Abs 2:** Findet sich das Gericht nicht bestimmt, selbst stattzugeben, oder werden andere Beschlüsse als die des Abs 1 angefochten, ist der Rekurs dem Rekursgericht ohne Aufschub, im Fall des § 521a nach rechtzeitigem Einlangen der Rekursbeantwortung oder nach fruchtlosem Ablauf der Frist, mit allen erforderlichen Akten vorzulegen: `besteht` (Pflicht), wenn ein Vorlagefall vorliegt und (bei zweiseitigem Rekurs) die Beantwortung eingelangt oder die Frist fruchtlos abgelaufen ist; vorher ist die Vorlage `ausgeschlossen`; liegt kein Vorlagefall vor (das Gericht gibt selbst statt), regelt Abs 2 nichts.
    * @key p522/abs2 -/
def vorlageAnRekursgericht522 (b : Beschlussart522) (gerichtGibtSelbstStatt zweiseitigNach521a beantwortungEingelangtOderFristAbgelaufen : Bool) : Ausgang :=
  if b = .anderer || !gerichtGibtSelbstStatt then
    (if zweiseitigNach521a && !beantwortungEingelangtOderFristAbgelaufen then .ausgeschlossen else .besteht)
  else .nichtGeregelt

/-- Die Lesart zur Berichtigung einer nachträglich als unrichtig erkannten Verspätungsannahme durch den Obersten Gerichtshof: OGH RS0062267 und RS0041446 (`analogeKorrektur`) oder RS0036563 (`keineKorrektur`). -/
inductive LesartBerichtigung522 where
  | analogeKorrektur
  | keineKorrektur
  deriving DecidableEq, Repr

/-- Die Berichtigung der Verspätungsannahme: Nach RS0062267 und RS0041446 ist die offenbar unrichtige Annahme in analoger Anwendung von § 522 (und § 419 Abs 1) zu korrigieren (`ja` ⇒ `besteht`, `nein` ⇒ ‚nicht geregelt‘, `offen` ⇒ `offen`); nach RS0036563 ist sie weder durch Berichtigung noch durch Wiedereinsetzung zu korrigieren (`ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 522 Abs 1 (Analogie, Spannung „Höchstgericht“). -/
def berichtigungDerVerspaetungsannahme522 (l : LesartBerichtigung522) (offenbarUnrichtig : Wertung) : Ausgang :=
  match l with
  | .analogeKorrektur => Ausgang.ausWertung offenbarUnrichtig
  | .keineKorrektur => .ausgeschlossen

/-! ## Zurückweisung von Amts wegen (§ 523) -/

/-- **§ 523 Satz 1 und 2:** Rekurse gegen Beschlüsse, gegen die ein Rekurs überhaupt nicht stattfindet oder ein abgesondertes Rechtsmittel versagt ist, sowie verspätete Rekurse sind von dem Gericht, bei dem sie überreicht werden, von Amts wegen zurückzuweisen: `besteht` (Pflicht), wenn einer der beiden Gründe vorliegt (`ja`); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist. Satz 2: Die Pflicht gilt nicht für Rekurse gegen Entscheidungen der zweiten Instanz, die nur wegen Fehlens einer erheblichen Rechtsfrage unzulässig sind (`ausgeschlossen`). Nach der Rechtsprechung (OGH RS0007061) entfällt die Pflicht bei vollkommen uneinsichtigen Rechtsmittelwerbern, bei denen die Vorlage zweckmäßig ist.
    * @key p523/t1/satz1
    * @key p523/t1/satz2 -/
def zurueckweisungVonAmtsWegen523 (l : Lesart) (nichtAnfechtbarOderAbgesondertVersagt verspaetet uneinsichtigerRechtsmittelwerber : Wertung)
    (nurWegenFehlensErheblicherRechtsfrageUnzulaessigBeiZweiterInstanz : Bool) : Ausgang :=
  if nurWegenFehlensErheblicherRechtsfrageUnzulaessigBeiZweiterInstanz then .ausgeschlossen
  else
    let grund := Ausgang.ausWertung (Wertung.oder nichtAnfechtbarOderAbgesondertVersagt verspaetet)
    match l, uneinsichtigerRechtsmittelwerber, grund with
    | .rechtsprechung, .ja, .besteht => .nichtGeregelt
    | .rechtsprechung, .offen, .besteht => .offen
    | _, _, g => g

/-- Hat das Erstgericht unzulässige oder verspätete Rekurse nicht zurückgewiesen, kann diese Befugnis der zweiten Instanz nicht entzogen werden (OGH RS0044025). Alter: Der Rechtssatz beruht nur auf Entscheidungen aus den Jahren 1951 bis 1955 (1Ob640/51, 3Ob430/54, 2Ob81/55); ob er in der heutigen Fassung des § 523 gilt, ist nicht geprüft. Die Eingabe `rechtssatzGiltHeute` führt diese Lesart ohne Voreinstellung: `besteht` (Befugnis), wenn das Erstgericht nicht zurückgewiesen hat, der Grund feststeht (`ja`) und der Rechtssatz gilt (`ja`); sonst ‚nicht geregelt‘ (fehlt eines von beiden, `nein`); `offen`, wenn das Ergebnis an einer offenen Wertung hängt und keine der beiden feststehend fehlt. Hat das Erstgericht zurückgewiesen, regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 523 Satz 1. -/
def zurueckweisungDurchRekursgericht523 (grund : Wertung) (erstgerichtHatNichtZurueckgewiesen : Bool) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  if erstgerichtHatNichtZurueckgewiesen then Ausgang.ausWertung (Wertung.und grund rechtssatzGiltHeute) else .nichtGeregelt

/-! ## Aufschiebende Wirkung und Hemmung (§ 524) -/

/-- **§ 524 Abs 1 Satz 1 und 2:** Der Rekurs hat in Bezug auf die Ausführung des angefochtenen Beschlusses und den Eintritt der Vollstreckbarkeit keine aufschiebende Wirkung (`ausgeschlossen`); eine Ausnahme tritt, sofern nicht das Gesetz etwas anderes bestimmt, bei Strafverfügungen ein, die im Instanzenzug anfechtbar sind (`besteht`).
    * @key p524/abs1/satz1
    * @key p524/abs1/satz2 -/
def aufschiebendeWirkung524 (strafverfuegungImInstanzenzugAnfechtbar gesetzBestimmtAnderes : Bool) : Ausgang :=
  if strafverfuegungImInstanzenzugAnfechtbar then (if gesetzBestimmtAnderes then .nichtGeregelt else .besteht) else .ausgeschlossen

/-- **§ 524 Abs 2 Satz 1:** Wenn jedoch aus der Hemmung der Gegenpartei kein unverhältnismäßiger Nachteil erwächst und ohne Hemmung der Zweck des Rekurses vereitelt würde, hat das Gericht erster Instanz auf Antrag die einstweilige Hemmung unter gleichzeitiger Anordnung der notwendigen Sicherungsmaßregeln zu verfügen: `besteht` (Pflicht), wenn der Antrag gestellt ist und beide Voraussetzungen vorliegen (kein unverhältnismäßiger Nachteil: `nein`; Zweck vereitelt: `ja`); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * @key p524/abs2/satz1 -/
def einstweiligeHemmung524 (antragGestellt : Bool) (unverhaeltnismaessigerNachteil zweckVereitelt : Wertung) : Ausgang :=
  if antragGestellt then Ausgang.ausWertung (Wertung.und (Wertung.nicht unverhaeltnismaessigerNachteil) zweckVereitelt) else .nichtGeregelt

/-- **§ 524 Abs 2 Satz 2:** Gegen diesen Beschluss findet ein abgesondertes Rechtsmittel nicht statt: `ausgeschlossen`, wenn es der Hemmungsbeschluss ist; sonst regelt Satz 2 nichts.
    * @key p524/abs2/satz2 -/
def rechtsmittelGegenHemmungsbeschluss524 (hemmungsbeschluss : Bool) : Ausgang :=
  if hemmungsbeschluss then .ausgeschlossen else .nichtGeregelt

/-- Wer die einstweilige Hemmung verfügen kann. -/
inductive Entscheidender524 where
  /-- Das Gericht erster Instanz (Abs 2). -/
  | gerichtErsterInstanz
  /-- Der Vorsteher des Gerichts, der Vorsitzende des Senats oder der beauftragte oder ersuchte Richter, wenn der Rekurs gegen deren Beschlüsse ergriffen wird (Abs 3). -/
  | vorsteherVorsitzenderBeauftragterOderErsuchterRichter
  /-- Das Rekursgericht. -/
  | rekursgericht
  deriving DecidableEq, Repr

/-- **§ 524 Abs 2 Satz 1 und Abs 3:** Die einstweilige Hemmung verfügt das Gericht erster Instanz; die gleiche Befugnis steht dem Vorsteher des Gerichts, dem Vorsitzenden des Senats oder dem beauftragten oder ersuchten Richter zu, wenn der Rekurs gegen deren Beschlüsse ergriffen wird (`besteht`); für das Rekursgericht regelt § 524 nichts.
    * @key p524/abs3 -/
def hemmungsbefugnis524 : Entscheidender524 → Ausgang
  | .gerichtErsterInstanz => .besteht
  | .vorsteherVorsitzenderBeauftragterOderErsuchterRichter => .besteht
  | .rekursgericht => .nichtGeregelt

/-- Die aufschiebende Wirkung ist stets beim funktionell zuständigen Gericht erster Instanz zu beantragen (OGH RS0121085, ‚stets‘: notwendige Bedingung): Ein Antrag bei einem anderen Gericht ist `ausgeschlossen`, beim Gericht erster Instanz folgt daraus allein nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 524 Abs 2. -/
def hemmungsantragBeiRichtigemGericht524 (beimGerichtErsterInstanz : Bool) : Ausgang :=
  if beimGerichtErsterInstanz then .nichtGeregelt else .ausgeschlossen

/-- Die einstweilige Hemmung wirkt konstitutiv ab dem Bewilligungstag und dauert bis zum Ablauf des Tages, an dem die rekursgerichtliche Entscheidung zugestellt wird; solange kann eine Exekution nicht bewilligt werden (OGH RS0044058, RS0002375): Die Bewilligung ist am Tag `tag` `ausgeschlossen`, wenn sie vom Bewilligungstag der Hemmung bis einschließlich zum Zustellungstag fällt; eine frühere Exekutionsbewilligung bleibt aufrecht (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 524 Abs 2. -/
def exekutionBewilligbar524 (hemmungBewilligtAm zustellungDerRekursentscheidung tag : Tag) : Ausgang :=
  if hemmungBewilligtAm ≤ tag ∧ tag ≤ zustellungDerRekursentscheidung then .ausgeschlossen else .nichtGeregelt

/-- Gegen einen rechtsgestaltenden Beschluss geht eine aufschiebende Wirkung ins Leere, weil die Rechtsgestaltung mit der Zustellung an die Parteien eintritt (OGH RS0106424): Die Wirkung der Hemmung ist `ausgeschlossen`, wenn der Beschluss rechtsgestaltend ist; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 524 Abs 2. -/
def hemmungWirksam524 (rechtsgestaltenderBeschluss : Bool) : Ausgang :=
  if rechtsgestaltenderBeschluss then .ausgeschlossen else .nichtGeregelt

/-! ## Einstweilige Vorkehrungen im Besitzstörungsverfahren (§ 525) -/

/-- **§ 525:** Insofern im Verfahren über eine Klage wegen Störung des Besitzstandes die während der Verhandlung getroffenen einstweiligen Vorkehrungen durch die Vollstreckung des Endbeschlusses nicht berührt werden, hat der Richter erster Instanz nach seinem Ermessen zu bestimmen, ob sie während der Anhängigkeit des Rekurses fortdauern oder schon vorher aufzuheben sind: `besteht` (Befugnis und Pflicht zur Bestimmung), wenn sie von der Vollstreckung nicht berührt werden; sonst regelt § 525 nichts. Der Inhalt der Entscheidung ist dem Ermessen überlassen und nicht abgebildet.
    * @key p525/t1 -/
def ermessenUeberFortdauer525 (vonVollstreckungDesEndbeschlussesNichtBeruehrt : Bool) : Ausgang :=
  if vonVollstreckungDesEndbeschlussesNichtBeruehrt then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- Zustellung der Ausfertigung am 27. 11. 2026: Die Frist von 14 Tagen endet am Freitag, 11. 12. 2026, die von vier Wochen (Endbeschluss) am Montag, 28. 12. 2026 (25., 26. 12. Feiertage, 27. 12. Sonntag); bei Zustellung am 3. 12. enden sie am 17. 12. und am 31. 12. -/
theorem rekursfrist521_beispiele :
    rekursfristTage .anderer = 14 ∧ rekursfristTage .endbeschluss = 28 ∧ rekursfristTage .aufhebungsbeschlussNach519Abs1Z2 = 28 ∧
    rekursfristEnde kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) = tagNr 2026 12 11 ∧
    rekursfristEnde kalender2026 .ohneHemmung .endbeschluss (tagNr 2026 11 27) = tagNr 2026 12 28 ∧
    rekursfristEnde kalender2026 .ohneHemmung .anderer (tagNr 2026 12 3) = tagNr 2026 12 17 ∧
    rekursfristEnde kalender2026 .ohneHemmung .aufhebungsbeschlussNach519Abs1Z2 (tagNr 2026 12 3) = tagNr 2026 12 31 ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 11) .keiner false = .besteht ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 12) .keiner false = .ausgeschlossen ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .endbeschluss (tagNr 2026 11 27) (tagNr 2026 12 28) .keiner false = .besteht ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .endbeschluss (tagNr 2026 11 27) (tagNr 2026 12 29) .keiner false = .ausgeschlossen ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 11 26) .keiner false = .nichtGeregelt := by decide

/-- Verfahrenshilfe: Ein am 1. 12. gestellter, am 2. 12. rechtskräftig abgewiesener Antrag verschiebt den Beginn der 14-tägigen Frist auf den 2. 12. (Ende 16. 12.); ein erst nach Fristende gestellter Antrag ändert nichts; ein unentschiedener rechtzeitiger Antrag lässt es offen. -/
theorem rekursfrist521_verfahrenshilfe :
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 16) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) false = .besteht ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 17) (.gestelltAbgewiesen (tagNr 2026 12 1) (tagNr 2026 12 2)) false = .ausgeschlossen ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 16) (.gestelltAbgewiesen (tagNr 2026 12 14) (tagNr 2026 12 15)) false = .ausgeschlossen ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 20) (.gestelltUnentschieden (tagNr 2026 12 1)) false = .offen ∧
    fristBeginnNachAntrag kalender2026 .rekurs .ohneHemmung 14 (tagNr 2026 11 27) (.gestelltBeigegeben (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 14)) = some (tagNr 2026 12 14) := by decide

/-- Die Frist kann nicht verlängert werden: Eine gewährte Verlängerung ändert das Ergebnis nicht. -/
theorem rekursfrist_verlaengerung_unerheblich (k : Fristkalender) (l : Notfristlage) (art : Beschlussart521) (z e : Tag) (a : Antrag464) :
    rekursRechtzeitig521 k l art z e a true = rekursRechtzeitig521 k l art z e a false := rfl

/-- Wortlaut und Rechtsprechung: Bei mehreren Entscheidungen in einem Beschluss sagt der Wortlaut nichts, die Rechtsprechung nimmt die längere Frist. -/
theorem mehrere521_lesarten :
    rekursfristTageBeiMehrerenEntscheidungen .wortlaut .anderer .endbeschluss = none ∧
    rekursfristTageBeiMehrerenEntscheidungen .rechtsprechung .anderer .endbeschluss = some 28 ∧
    rekursfristTageBeiMehrerenEntscheidungen .rechtsprechung .anderer .anderer = some 14 ∧
    rekursfristTageBeiMehrerenEntscheidungen .rechtsprechung .aufhebungsbeschlussNach519Abs1Z2 .anderer = some 28 := by decide

theorem antrag521_beispiele :
    neuerlicherAntragUnterbricht521 true = .ausgeschlossen ∧ neuerlicherAntragUnterbricht521 false = .nichtGeregelt := by decide

theorem zustellung521a_beispiele :
    zustellungDerRekursschrift521a true false .nein = .besteht ∧
    zustellungDerRekursschrift521a true false .ja = .nichtGeregelt ∧
    zustellungDerRekursschrift521a true false .offen = .offen ∧
    zustellungDerRekursschrift521a true true .nein = .nichtGeregelt ∧
    zustellungDerRekursschrift521a false false .nein = .nichtGeregelt := by decide

/-- Die Frist der Beantwortung ist die des Rekurses; Zustellung der Rekursschrift am 27. 11. 2026: 14 Tage bis 11. 12., vier Wochen bis 28. 12. -/
theorem beantwortungsfrist521a_beispiele :
    beantwortungsfristTage521a .anderer = 14 ∧ beantwortungsfristTage521a .endbeschluss = 28 ∧
    rekursbeantwortungRechtzeitig521a kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 11) .keiner = .besteht ∧
    rekursbeantwortungRechtzeitig521a kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 12) .keiner = .ausgeschlossen ∧
    rekursbeantwortungRechtzeitig521a kalender2026 .ohneHemmung .aufhebungsbeschlussNach519Abs1Z2 (tagNr 2026 11 27) (tagNr 2026 12 28) .keiner = .besteht ∧
    rekursbeantwortungRechtzeitig521a kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 11 20) .keiner = .nichtGeregelt := by decide

theorem beantwortungsfrist_wie_rekursfrist (art : Beschlussart521) : beantwortungsfristTage521a art = rekursfristTage art := rfl

theorem anwalt521a_beispiele :
    rekursbeantwortungMitAnwalt521a false = .ausgeschlossen ∧ rekursbeantwortungMitAnwalt521a true = .nichtGeregelt := by decide

theorem verweisung521a_beispiele :
    verweisungAufRevisionsregeln521a true = .besteht ∧ verweisungAufRevisionsregeln521a false = .nichtGeregelt := by decide

/-- Die zwei Rechtssätze führen bei jedenfalls unzulässigem Rekurs zu verschiedenen Ergebnissen; bei zulässigem Rekurs sagt keiner etwas. -/
theorem beantwortung521a_lesarten :
    zurueckweisungDerRekursbeantwortung521a .nichtZurueckzuweisen true = .ausgeschlossen ∧
    zurueckweisungDerRekursbeantwortung521a .verfahrensgesetzFremd true = .offen ∧
    zurueckweisungDerRekursbeantwortung521a .nichtZurueckzuweisen false = .nichtGeregelt ∧
    zurueckweisungDerRekursbeantwortung521a .verfahrensgesetzFremd false = .nichtGeregelt := by decide

theorem kosten521a_beispiele :
    kostenersatzRekursbeantwortung521a true false = .ausgeschlossen ∧ kostenersatzRekursbeantwortung521a true true = .nichtGeregelt ∧
    kostenersatzRekursbeantwortung521a false false = .nichtGeregelt := by decide

theorem rekursvorentscheidung522_beispiele :
    selbstStattgebenMoeglich522 .strafverfuegung = .besteht ∧ selbstStattgebenMoeglich522 .prozessleitend = .besteht ∧
    selbstStattgebenMoeglich522 .zurueckweisungAlsVerspaetetOderUnzulaessig = .besteht ∧ selbstStattgebenMoeglich522 .abweisungOhneAnhoerung = .besteht ∧
    selbstStattgebenMoeglich522 .anderer = .nichtGeregelt := by decide

theorem vorlage522_beispiele :
    vorlageAnRekursgericht522 .anderer false false false = .besteht ∧
    vorlageAnRekursgericht522 .prozessleitend false false false = .besteht ∧
    vorlageAnRekursgericht522 .prozessleitend true false false = .nichtGeregelt ∧
    vorlageAnRekursgericht522 .anderer true false false = .besteht ∧
    vorlageAnRekursgericht522 .anderer false true false = .ausgeschlossen ∧
    vorlageAnRekursgericht522 .anderer false true true = .besteht := by decide

/-- Wortlaut und Rechtsprechung: Bei der Berichtigung der Verspätungsannahme führt der jüngere Rechtssatz zur Korrektur (bei offenbarer Unrichtigkeit), der ältere schließt sie aus. -/
theorem berichtigung522_lesarten :
    berichtigungDerVerspaetungsannahme522 .analogeKorrektur .ja = .besteht ∧
    berichtigungDerVerspaetungsannahme522 .analogeKorrektur .nein = .nichtGeregelt ∧
    berichtigungDerVerspaetungsannahme522 .analogeKorrektur .offen = .offen ∧
    berichtigungDerVerspaetungsannahme522 .keineKorrektur .ja = .ausgeschlossen ∧
    berichtigungDerVerspaetungsannahme522 .analogeKorrektur .ja ≠ berichtigungDerVerspaetungsannahme522 .keineKorrektur .ja := by decide

theorem zurueckweisung523_beispiele :
    zurueckweisungVonAmtsWegen523 .wortlaut .ja .nein .nein false = .besteht ∧
    zurueckweisungVonAmtsWegen523 .wortlaut .nein .ja .nein false = .besteht ∧
    zurueckweisungVonAmtsWegen523 .wortlaut .nein .nein .nein false = .nichtGeregelt ∧
    zurueckweisungVonAmtsWegen523 .wortlaut .nein .offen .nein false = .offen ∧
    zurueckweisungVonAmtsWegen523 .wortlaut .ja .ja .nein true = .ausgeschlossen := by decide

/-- Wortlaut und Rechtsprechung: Bei einem uneinsichtigen Rechtsmittelwerber entfällt die Pflicht zur Zurückweisung nur nach der Rechtsprechung; sonst stimmen beide überein. -/
theorem zurueckweisung523_lesarten :
    zurueckweisungVonAmtsWegen523 .wortlaut .ja .nein .ja false = .besteht ∧
    zurueckweisungVonAmtsWegen523 .rechtsprechung .ja .nein .ja false = .nichtGeregelt ∧
    zurueckweisungVonAmtsWegen523 .rechtsprechung .ja .nein .offen false = .offen ∧
    zurueckweisungVonAmtsWegen523 .rechtsprechung .ja .nein .nein false = .besteht ∧
    zurueckweisungVonAmtsWegen523 .rechtsprechung .nein .nein .ja false = .nichtGeregelt ∧
    zurueckweisungVonAmtsWegen523 .rechtsprechung .ja .nein .ja true = .ausgeschlossen := by decide

/-- Die Lesarten zu RS0044025 (Entscheidungen von 1951 bis 1955) unterscheiden sich: Gilt der Rechtssatz noch (`ja`), besteht die Befugnis bei feststehendem Grund; gilt er nicht (`nein`), ist nichts geregelt; ist das offen, bleibt es offen, es sei denn, der Grund fehlt feststehend (dann ‚nicht geregelt‘). -/
theorem rekursgericht523_beispiele :
    zurueckweisungDurchRekursgericht523 .ja true .ja = .besteht ∧ zurueckweisungDurchRekursgericht523 .ja false .ja = .nichtGeregelt ∧
    zurueckweisungDurchRekursgericht523 .nein true .ja = .nichtGeregelt ∧ zurueckweisungDurchRekursgericht523 .offen true .ja = .offen ∧
    zurueckweisungDurchRekursgericht523 .ja true .nein = .nichtGeregelt ∧ zurueckweisungDurchRekursgericht523 .ja true .offen = .offen ∧
    zurueckweisungDurchRekursgericht523 .nein true .offen = .nichtGeregelt ∧ zurueckweisungDurchRekursgericht523 .offen true .nein = .nichtGeregelt := by decide

/-- Die Frist von 28 Tagen nach § 521 Abs 1 Satz 2 rechnet wie die Frist der Berufungsbeantwortung: Der Fristbeginn nach Verfahrenshilfe stimmt für 28 Tage überein. -/
theorem fristBeginn_wie_beantwortung (k : Fristkalender) (l : Notfristlage) (z : Tag) (a : Antrag464) :
    fristBeginnNachAntrag k .berufung l 28 z a = Berufungsbeantwortung468.beantwortungsfristBeginn k l z a := by
  cases a <;> rfl

/-- Hemmung nach § 222 (Rekursverfahren): Zustellung am Mittwoch, 1. Juli 2026: Die Frist für einen Rekurs gegen einen anderen Beschluss (14 Tage, rechnerisch
    15. Juli) wird gehemmt, weil der Anfang des Zeitraums (15. Juli) in ihren Lauf fällt: Sie verlängert sich um 34 Tage auf den 18. August 2026; der Rekurs gegen einen Endbeschluss (28 Tage, 29. Juli) endet am 1. September 2026. In einer
    einstweiligen Verfügung (Abs 2 Satz 2 Z 6) bleibt es beim rechnerischen Ende. Gegen ein Versäumungsurteil gibt es den Rekurs nicht, die Ausnahme des
    Abs 2 Satz 1 trifft ihn nicht (Eingabe `gegenVersaeumnisOderAnerkenntnisurteil` ohne Wirkung). -/
theorem rekursfrist_hemmung222 :
    rekursfristEnde kalender2026 .gewoehnlich .anderer (tagNr 2026 7 1) = tagNr 2026 8 18 ∧
    rekursfristEnde kalender2026 .gewoehnlich .endbeschluss (tagNr 2026 7 1) = tagNr 2026 9 1 ∧
    rekursfristEnde kalender2026 .ohneHemmung .anderer (tagNr 2026 7 1) = tagNr 2026 7 15 ∧
    rekursfristEnde kalender2026 ⟨.sonstige, true⟩ .anderer (tagNr 2026 7 1) = tagNr 2026 8 18 ∧
    rekursRechtzeitig521 kalender2026 .gewoehnlich .anderer (tagNr 2026 7 1) (tagNr 2026 8 18) .keiner false = .besteht ∧
    rekursRechtzeitig521 kalender2026 .gewoehnlich .anderer (tagNr 2026 7 1) (tagNr 2026 8 19) .keiner false = .ausgeschlossen ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 7 1) (tagNr 2026 7 16) .keiner false = .ausgeschlossen ∧
    rekursbeantwortungRechtzeitig521a kalender2026 .gewoehnlich .anderer (tagNr 2026 7 1) (tagNr 2026 8 18) .keiner = .besteht ∧
    -- unentschiedener Antrag am 10. Juli: bis zum unverschobenen Ende (mit Hemmung 18. August) `besteht`, danach `offen`
    rekursRechtzeitig521 kalender2026 .gewoehnlich .anderer (tagNr 2026 7 1) (tagNr 2026 8 18) (.gestelltUnentschieden (tagNr 2026 7 10)) false = .besteht ∧
    rekursRechtzeitig521 kalender2026 .gewoehnlich .anderer (tagNr 2026 7 1) (tagNr 2026 8 19) (.gestelltUnentschieden (tagNr 2026 7 10)) false = .offen := by
  decide

/-- Brücke zu `Fristberechnung125`: Die Rekursfrist ist das Ende, das `notfristEndeImVerfahren` für das Rekursverfahren liefert. -/
theorem rekursfrist_wie_notfristEndeImVerfahren (k : Fristkalender) (l : Notfristlage) (art : Beschlussart521) (z : Tag) :
    Fristberechnung125.notfristEndeImVerfahren k .rekurs l.art l.gegenVersaeumnisOderAnerkenntnisurteil z (rekursfristTage art) =
      .am (rekursfristEnde k l art z) :=
  Fristberechnung125.notfristEndeTag_wie_im_verfahren k .rekurs l z (rekursfristTage art)

theorem wirkung524_beispiele :
    aufschiebendeWirkung524 false false = .ausgeschlossen ∧ aufschiebendeWirkung524 true false = .besteht ∧
    aufschiebendeWirkung524 true true = .nichtGeregelt := by decide

theorem hemmung524_beispiele :
    einstweiligeHemmung524 true .nein .ja = .besteht ∧ einstweiligeHemmung524 true .ja .ja = .nichtGeregelt ∧
    einstweiligeHemmung524 true .nein .nein = .nichtGeregelt ∧ einstweiligeHemmung524 true .nein .offen = .offen ∧
    einstweiligeHemmung524 true .offen .ja = .offen ∧ einstweiligeHemmung524 false .nein .ja = .nichtGeregelt := by decide

theorem hemmungsbeschluss524_beispiele :
    rechtsmittelGegenHemmungsbeschluss524 true = .ausgeschlossen ∧ rechtsmittelGegenHemmungsbeschluss524 false = .nichtGeregelt := by decide

theorem befugnis524_beispiele :
    hemmungsbefugnis524 .gerichtErsterInstanz = .besteht ∧ hemmungsbefugnis524 .vorsteherVorsitzenderBeauftragterOderErsuchterRichter = .besteht ∧
    hemmungsbefugnis524 .rekursgericht = .nichtGeregelt ∧
    hemmungsantragBeiRichtigemGericht524 true = .nichtGeregelt ∧ hemmungsantragBeiRichtigemGericht524 false = .ausgeschlossen := by decide

/-- Hemmung bewilligt am 10. 12. 2026, Entscheidung des Rekursgerichts zugestellt am 20. 12.: Bis einschließlich 20. 12. kann keine Exekution bewilligt werden; vorher und nachher ist nichts geregelt. -/
theorem exekution524_beispiele :
    exekutionBewilligbar524 (tagNr 2026 12 10) (tagNr 2026 12 20) (tagNr 2026 12 10) = .ausgeschlossen ∧
    exekutionBewilligbar524 (tagNr 2026 12 10) (tagNr 2026 12 20) (tagNr 2026 12 20) = .ausgeschlossen ∧
    exekutionBewilligbar524 (tagNr 2026 12 10) (tagNr 2026 12 20) (tagNr 2026 12 21) = .nichtGeregelt ∧
    exekutionBewilligbar524 (tagNr 2026 12 10) (tagNr 2026 12 20) (tagNr 2026 12 9) = .nichtGeregelt := by decide

theorem wirksam524_beispiele :
    hemmungWirksam524 true = .ausgeschlossen ∧ hemmungWirksam524 false = .nichtGeregelt := by decide

theorem vorkehrungen525_beispiele :
    ermessenUeberFortdauer525 true = .besteht ∧ ermessenUeberFortdauer525 false = .nichtGeregelt := by decide

/-- Grenzfälle der Verfahrenshilfe: Ein Antrag am letzten Tag der Frist (11. 12.) zählt noch, am 14. 12. nicht mehr; die Einbringung am Zustellungstag ist rechtzeitig; bei unentschiedenem Antrag ist das Fristende rechtzeitig, der Tag danach offen. -/
theorem grenzfaelle521_beispiele :
    fristBeginnNachAntrag kalender2026 .rekurs .ohneHemmung 14 (tagNr 2026 11 27) (.gestelltUnentschieden (tagNr 2026 12 11)) = none ∧
    fristBeginnNachAntrag kalender2026 .rekurs .ohneHemmung 14 (tagNr 2026 11 27) (.gestelltUnentschieden (tagNr 2026 12 14)) = some (tagNr 2026 11 27) ∧
    fristBeginnNachAntrag kalender2026 .rekurs .ohneHemmung 14 (tagNr 2026 11 27) (.gestelltBeigegeben (tagNr 2026 12 11) (tagNr 2026 12 15) (tagNr 2026 12 16)) = some (tagNr 2026 12 16) ∧
    fristBeginnNachAntrag kalender2026 .rekurs .ohneHemmung 14 (tagNr 2026 11 27) (.gestelltBeigegeben (tagNr 2026 12 14) (tagNr 2026 12 15) (tagNr 2026 12 16)) = some (tagNr 2026 11 27) ∧
    fristBeginnNachAntrag kalender2026 .rekurs .ohneHemmung 14 (tagNr 2026 11 27) (.gestelltAbgewiesen (tagNr 2026 12 11) (tagNr 2026 12 15)) = some (tagNr 2026 12 15) ∧
    fristBeginnNachAntrag kalender2026 .rekurs .ohneHemmung 14 (tagNr 2026 11 27) (.gestelltAbgewiesen (tagNr 2026 12 14) (tagNr 2026 12 15)) = some (tagNr 2026 11 27) ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 11 27) .keiner false = .besteht ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 11) (.gestelltUnentschieden (tagNr 2026 12 1)) false = .besteht ∧
    rekursRechtzeitig521 kalender2026 .ohneHemmung .anderer (tagNr 2026 11 27) (tagNr 2026 12 12) (.gestelltUnentschieden (tagNr 2026 12 1)) false = .offen := by decide

/-- **Frühjahr 2020 mit Antrag auf Verfahrenshilfe:** Zustellung am 9. 3., 14 Tage (Ende 15. 5.). Antrag am 2. 4., abgewiesen und am 20. 5. rechtskräftig: neuer Lauf ab 20. 5. bis 3. 6.; schon am 10. 4. rechtskräftig: die Frist ab 10. 4. ist selbst unterbrochen, Ende 15. 5. Unentschieden: danach offen. -/
theorem rechtzeitigNachFrist_fruehjahr2020 :
    rechtzeitigNachFrist (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) (AustrianLawLean.AVG.Fristen.tagNr 2020 6 3) (.gestelltAbgewiesen (AustrianLawLean.AVG.Fristen.tagNr 2020 4 2) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 20)) = .besteht ∧
    rechtzeitigNachFrist (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) (AustrianLawLean.AVG.Fristen.tagNr 2020 6 4) (.gestelltAbgewiesen (AustrianLawLean.AVG.Fristen.tagNr 2020 4 2) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 20)) = .ausgeschlossen ∧
    rechtzeitigNachFrist (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) (.gestelltAbgewiesen (AustrianLawLean.AVG.Fristen.tagNr 2020 4 2) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 10)) = .besteht ∧
    rechtzeitigNachFrist (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 16) (.gestelltAbgewiesen (AustrianLawLean.AVG.Fristen.tagNr 2020 4 2) (AustrianLawLean.AVG.Fristen.tagNr 2020 4 10)) = .ausgeschlossen ∧
    rechtzeitigNachFrist (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .rekurs .ohneHemmung 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 16) (.gestelltUnentschieden (AustrianLawLean.AVG.Fristen.tagNr 2020 4 2)) = .offen := by decide +kernel

/-- Ohne Antrag auf Verfahrenshilfe und ab der Zustellung ist die Einbringung genau dann rechtzeitig, wenn sie nicht nach dem Fristende liegt. -/
theorem rechtzeitigNachFrist_keiner_iff (k : Fristkalender) (v : Rechtsmittelverfahren) (l : Notfristlage) (n : Nat) (z t : Tag) (h : z ≤ t) :
    rechtzeitigNachFrist k v l n z t .keiner = .besteht ↔ t ≤ notfristEndeTag k v l z n := by
  unfold rechtzeitigNachFrist
  simp only [Nat.not_lt.mpr h, ↓reduceIte]
  by_cases h' : t ≤ notfristEndeTag k v l z n <;> simp [fristBeginnNachAntrag, h']

end AustrianLawLean.ZPO.Rekursverfahren521
