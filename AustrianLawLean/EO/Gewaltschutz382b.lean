import AustrianLawLean.EO.Gewaltschutz
import AustrianLawLean.EO.Sicherungsmittel382
import AustrianLawLean.EO.Uebergang502

/-!
# Einstweilige Verfügungen zum Schutz vor Gewalt und vor Eingriffen in die Privatsphäre (§§ 382b bis 382e EO)

Wann der Antragsgegner aus der Wohnung gewiesen wird (§ 382b), wann er sich nicht nähern darf (§ 382c), wie der Anspruch auf Unterlassung von Eingriffen in die Privatsphäre gesichert wird (§ 382d) und wie lange die Verfügungen dauern (§ 382e). Die Voraussetzungen der §§ 382b und 382c rechnet schon `EO.Gewaltschutz`; dieses Modul ruft dessen Funktionen auf, übersetzt das Ergebnis in eine Rechtsfolge je Norm und ergänzt, was dort fehlt (§ 382d als Anordnung, § 382e mit Verlängerung, Zusatzdauer, Hauptverfahren und Fristende).

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 382b (`NOR40233896`), § 382c (`NOR40233899`), § 382d (`NOR40233901`), § 382e (`NOR40233916`).

Zitierte Normen außerhalb der Fassung: EO § 378 Abs 1 und § 378a (in `Verfuegung378`), § 381 (`NOR40233893`, in `Verfuegung378`) und § 382 (in `Sicherungsmittel382`). Frühere Fassungen der EO, nur zur Einordnung von Rechtssätzen gelesen: § 382b in der Fassung 2007 (`NOR40041599`: ohne ein beim Antrag anhängiges Hauptverfahren höchstens drei Monate), § 382b vom 1. Jänner 2020 bis 30. Juni 2021 (`NOR40217857`: sechs Monate und zusätzlich bis zum Abschluss eines anhängigen oder binnen der angeordneten Dauer einzuleitenden Verfahrens) und § 382e aF (Fassungen `NOR40105210` und `NOR40217860`), der damals den allgemeinen Schutz vor Gewalt regelte (heute § 382c).

Zitate:
* **§ 382b EO:**
  * § 382b Satz 1: „Das Gericht hat einer Person, die einer anderen Person durch einen körperlichen Angriff, eine Drohung mit einem solchen oder ein die psychische Gesundheit erheblich beeinträchtigendes Verhalten das weitere Zusammenleben unzumutbar macht, auf deren Antrag“
  * § 382b Z 1: „das Verlassen der Wohnung und deren unmittelbarer Umgebung aufzutragen und“
  * § 382b Z 2: „die Rückkehr in die Wohnung und deren unmittelbare Umgebung zu verbieten,“
  * § 382b Schlussteil: „wenn die Wohnung der Befriedigung des dringenden Wohnbedürfnisses des Antragstellers dient.“
* **§ 382c EO:**
  * § 382c Satz 1: „Das Gericht hat einer Person, die einer anderen Person durch einen körperlichen Angriff, eine Drohung mit einem solchen oder ein die psychische Gesundheit erheblich beeinträchtigendes Verhalten das weitere Zusammentreffen unzumutbar macht, auf deren Antrag“
  * § 382c Z 1: „den Aufenthalt an bestimmt zu bezeichnenden Orten zu verbieten,“
  * § 382c Z 2: „aufzutragen, das Zusammentreffen sowie die Kontaktaufnahme mit dem Antragsteller zu vermeiden und“
  * § 382c Z 3: „zu verbieten, sich dem Antragsteller oder bestimmt zu bezeichnenden Orten in einem bestimmten Umkreis anzunähern,“
  * § 382c Schlussteil: „soweit dem nicht schwerwiegende Interessen des Antragsgegners zuwiderlaufen.“
* **§ 382d EO:**
  * § 382d Satz 1: „Der Anspruch auf Unterlassung von Eingriffen in die Privatsphäre kann insbesondere durch folgende Mittel gesichert werden:“
  * § 382d Z 1: „Verbot persönlicher Kontaktaufnahme sowie Verbot der Verfolgung der gefährdeten Partei,“
  * § 382d Z 2: „Verbot brieflicher, telefonischer oder sonstiger Kontaktaufnahme,“
  * § 382d Z 3: „Verbot des Aufenthalts an bestimmt zu bezeichnenden Orten,“
  * § 382d Z 4: „Verbot der Weitergabe und Verbreitung von personenbezogenen Daten und Lichtbildern der gefährdeten Partei,“
  * § 382d Z 5: „Verbot, Waren oder Dienstleistungen unter Verwendung personenbezogener Daten der gefährdeten Partei bei einem Dritten zu bestellen,“
  * § 382d Z 6: „Verbot, einen Dritten zur Aufnahme von Kontakten mit der gefährdeten Partei zu veranlassen,“
  * § 382d Z 7: „Verbot, insbesondere im Wege der Telekommunikation oder unter Verwendung eines Computersystems, Tatsachen oder Bildaufnahmen des höchstpersönlichen Lebensbereiches oder Verletzungen der Ehre oder Privatsphäre der gefährdeten Partei ohne ihre Zustimmung für eine größere Zahl von Menschen wahrnehmbar zu machen oder zu halten,“
  * § 382d Z 8: „Verbot, sich der gefährdeten Partei oder bestimmt zu bezeichnenden Orten in einem bestimmten Umkreis anzunähern.“
* **§ 382e EO:**
  * § 382e Abs 1: „Eine einstweilige Verfügung zum Schutz vor Gewalt in Wohnungen kann längstens für sechs Monate angeordnet werden.“
  * § 382e Abs 2 Satz 1: „Eine einstweilige Verfügung zum allgemeinen Schutz vor Gewalt oder zum Schutz vor Eingriffen in die Privatsphäre kann längstens für ein Jahr angeordnet werden.“
  * § 382e Abs 2 Satz 2: „Gleiches gilt für eine Verlängerung der einstweiligen Verfügung nach Zuwiderhandeln durch den Antragsgegner.“
  * § 382e Abs 3: „Das Gericht kann zusätzlich die Dauer der einstweiligen Verfügung mit dem rechtskräftigen Abschluss des anhängigen oder eines binnen der angeordneten Dauer einzuleitenden Verfahrens in der Hauptsache festsetzen.“
  * § 382e Abs 4: „Verfahren in der Hauptsache im Sinn des § 391 Abs. 2 sind bei einstweiligen Verfügungen nach § 382b und bei einer mit dieser gemeinsam erlassenen einstweiligen Verfügung nach § 382c Verfahren auf Scheidung, Aufhebung oder Nichtigerklärung der Ehe, Verfahren über die Aufteilung des ehelichen Gebrauchsvermögens und der ehelichen Ersparnisse und Verfahren zur Klärung der Benützungsberechtigung an der Wohnung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text: § 382b (50 Treffer), § 382c (13 Treffer), § 382d (12 Treffer), § 382e (33 Treffer). Gelesen sind nur die ersten zehn Treffer je Paragraph; es kann weitere, auch abweichende Rechtssätze geben. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den gelesenen Treffern: keine. **Umnummerierung** (BGBl. I Nr. 86/2021, seit 1. Juli 2021): Rechtssätze zitieren die alte Zählung; alt § 382b Abs 1 ist heute § 382b, alt § 382b Abs 2 und § 382e sind heute § 382c, alt § 382g ist heute § 382d, alt § 382h ist heute § 382j (nicht Teil dieses Moduls). Jede Zuordnung ist am Wortlaut geprüft. Zusätzlich gelesen: die Entscheidung 7 Ob 157/07z (nicht Rechtssatz, Volltext).

* § 382b, OGH **RS0112179** (`ECLI:AT:OGH0002:1999:RS0112179`, 6Ob77/99p; 1Ob124/00t; 7Ob231/15v; 7Ob232/16t; 7Ob134/17g; 7Ob185/17g; 7Ob38/21w; 6Ob126/26m; 2026-10-20): »Bei Verfügungen nach § 382b Abs 2 EO ist eine Interessenabwägung zwingend vorzunehmen, weil ein "Aufenthaltsverbot" im Einzelfall zu einer Beeinträchtigung der maßgeblichen - materiellen - Interessen des Antragsgegners an der Durchführung seiner Berufs- oder Arbeitstätigkeit bzw der Gestaltung seiner persönlichen Verhältnisse führen kann. Ist dies der Fall, so hat die einstweilige Verfügung zu unterbleiben. Der Sicherungsantrag nach § 382b Abs 2 EO ist abzuweisen, wenn die Interessenabwägung zu Gunsten des Antragsgegners ausgeht, das heißt, wenn schwerwiegende Interessen des Antragsgegners entgegenstehen.« Einordnung: Zu alt § 382b Abs 2, heute § 382c: Die Interessenabwägung ist eine Voraussetzung; `anordnung382c` schließt das Mittel aus, dem schwerwiegende Interessen entgegenstehen.
* § 382b, OGH **RS0110446** (`ECLI:AT:OGH0002:1998:RS0110446`, 1Ob90/98m; 3Ob21/99f; 6Ob77/99p; 9Ob37/01h; 1Ob244/01s; 9Ob286/01a; 6Ob311/02g; 9Ob33/03y; 1Ob285/03y; 8Ob6/04x; 1Ob65/04x; 6Ob229/06d; 6Ob16/07g; 10Ob7/07p; 7Ob237/07i; 3Ob198/08a; 5Ob180/09w; 3Ob235/09v; 1Ob156/10p (1Ob157/10k); 7Ob102/11t; 7Ob14/12b; 7Ob195/12w; 7Ob127/13x; 7Ob150/15g; 7Ob231/15v; 7Ob233/15p; 7Ob82/16h; 7Ob157/16p; 7Ob232/16t; 7Ob7/17f; 7Ob34/17a; 7Ob104/17w; 7Ob134/17g; 7Ob151/17g; 7Ob178/17b; 7Ob185/17g; 7Ob128/18a; 7Ob87/20z; 7Ob38/21w; 7Ob211/21m; 7Ob219/22i; 7Ob38/23y; 7Ob161/23m; 7Ob22/24x; 7Ob27/24g; 7Ob177/24s; 4Ob177/24v; 7Ob93/25i; 7Ob187/25p; 7Ob161/26s; 2026-10-19): »Maßgeblich für die Beurteilung der Unzumutbarkeit eines weiteren Zusammenlebens nach § 382b EO sind Ausmaß, Häufigkeit und Intensität der bereits - auch schon länger zurückliegenden - angedrohten oder gar verwirklichten Angriffe sowie bei - ernst gemeinten und als solche verstandenen - Drohungen die Wahrscheinlichkeit deren Ausführung. Je massiver das dem Antragsgegner zur Last fallende Verhalten auf die körperliche und seelische Integrität des Opfers eingewirkt hat, je schwerer die unmittelbaren Auswirkungen und die weiteren Beeinträchtigungen des Antragsgegners sind und je häufiger es zu solchen Vorfällen gekommen ist, desto eher wird unter den maßgeblichen Umständen des Einzelfalls von einer Unzumutbarkeit des weiteren Zusammenlebens auszugehen sein. Je leichtere Folgen das Verhalten des Antragsgegners gezeitigt hat, je länger es - ohne weitere "einschlägige" Vorkommnisse - zurückliegt und je mehr sich der Antragsgegner in der Folge bewährt hat, desto eher wird man dem betroffenen Ehegatten das weitere Zusammenleben zumuten können.« Einordnung: Die Unzumutbarkeit ist Wertung und Eingabe.
* § 382b, OGH **RS0110444** (`ECLI:AT:OGH0002:1998:RS0110444`, 1Ob90/98m; 3Ob21/99f; 6Ob77/99p; 9Ob37/01h; 9Ob112/01p; 1Ob244/01s; 9Ob26/02t; 8Ob6/04x; 10Ob7/07p; 7Ob237/07i; 5Ob180/09w; 1Ob156/10p (1Ob157/10k); 7Ob231/15v; 7Ob185/16f; 7Ob232/16t; 7Ob104/17w; 7Ob134/17g; 7Ob185/17g; 7Ob38/21w; 4Ob177/24v; 7Ob173/25d; 2025-10-22): »Die von der Rechtsprechung entwickelten Grundsätze, unter welchen Voraussetzungen ein Ehegatte das Recht zur gesonderten Wohnungsnahme nach § 92 Abs 2 ABGB wegen Unzumutbarkeit des weiteren Zusammenlebens wegen Gewalttätigkeiten des anderen Teils in Anspruch nehmen kann, sind im allgemeinen auch die maßgeblichen Kriterien für die Beurteilung der Voraussetzungen von Verfügungen nach § 382b EO zumindest insoweit, als es sich um Ehegatten handelt. Die Gründe für die Unzumutbarkeit eines weiteren Zusammenlebens nach § 382b EO sind verschuldensunabhängig. Die gerichtliche Provisorialentscheidung hat auf die künftig zu gewärtigende Situation abzustellen. Objektiver Beurteilungsmaßstab sind die Umstände des Einzelfalls.« Einordnung: Wie zuvor; kein Verschulden nötig: keine Eingabe dazu.
* § 382b, OGH **RS0121302** (`ECLI:AT:OGH0002:2006:RS0121302`, 6Ob229/06d; 6Ob16/07g; 10Ob7/07p; 7Ob237/07i; 1Ob156/10p (1Ob157/10k); 7Ob102/11t; 7Ob34/17a; 7Ob134/17g; 7Ob151/17g; 8Ob111/18h; 7Ob38/21w; 7Ob38/23y; 7Ob161/23m; 7Ob27/24g; 7Ob93/25i; 7Ob152/25s; 7Ob187/25p; 7Ob161/26s; 2026-10-19): »Die mit einem Scheidungsverfahren üblicherweise verbundene nervliche Belastung ist noch keine erhebliche Beeinträchtigung der psychischen Gesundheit. Die Wegweisung darf in keinem Fall eine unangemessene Reaktion auf das Verhalten des Antragsgegners sein.« Einordnung: Die Erheblichkeit der Beeinträchtigung ist Wertung (`Verhalten` in `EO.Gewaltschutz`); dass die Wegweisung keine unangemessene Reaktion sein darf, ist nicht gesondert gerechnet.
* § 382b, OGH **RS0124434** (`ECLI:AT:OGH0002:2008:RS0124434`, 3Ob198/08a; 7Ob132/14h; 7Ob138/18x; 7Ob186/24i; 7Ob143/26v; 2026-09-17): »Die Erlassung einer einstweiligen Verfügung setzt die Bescheinigung eines konkreten Verhaltens des Antragsgegners voraus, das Gewaltanwendung im weiteren Sinn beinhaltet. Die Bescheinigung des bloßen Verdachts, der Antragsgegner verhalte sich gewalttätig - die Ausübung sexueller Gewalt ist von diesem Begriff selbstverständlich umfasst - reicht für die Annahme, das Verhalten des Antragsgegners mache das weitere Zusammenleben/Zusammentreffen unzumutbar, nicht.« Einordnung: Das Verhalten muss konkret bescheinigt sein: die Eingaben zum Verhalten sind bescheinigte Tatsachen, ein bloßer Verdacht wird nicht als Angriff oder Drohung eingegeben (Bescheinigung § 389, `Verfuegungsantrag389`).
* § 382b, OGH **RS0118055** (`ECLI:AT:OGH0002:2003:RS0118055`, 9Ob33/03y; 8Ob24/08z; 3Ob235/09v; 2Ob192/10i; 7Ob233/15p; 7Ob157/16p; 7Ob7/17f; 5Ob110/25z; 2026-07-14): »Seit dem Eherechts-Änderungsgesetz (EheRÄG) 1999, BGBl I 1999/125, ist im neu eingefügten Satz 2 des § 49 EheG ausdrücklich die Zufügung körperlicher Gewalt als schwere Eheverfehlung angeführt. Bei ihr kommt es (anders als beim ebenfalls genannten "schweren" seelischen Leid) auf die Schwere der Beeinträchtigung grundsätzlich nicht an. Die besondere Hervorhebung körperlicher Gewaltakte im Gesetzeswortlaut bedeutet, dass der Gesetzgeber in dieser Hinsicht einen objektiven, also insbesondere einen von der persönlichen Lebenssituation der Ehegatten unabhängigen Maßstab an das Verhalten der Ehegatten anlegen wollte. Jegliche Gewalt soll in Ehe und Familie prinzipiell verpönt sein.« Einordnung: Körperliche Gewalt ohne Schwellenwert: schon in `EO.Gewaltschutz.Verhalten.genuegt`.
* § 382b, OGH **RS0116471** (`ECLI:AT:OGH0002:2002:RS0116471`, 10Ob426/01x; 6Ob180/02t; 9Ob41/06d; 7Ob157/07z; 7Ob95/13s; 7Ob166/13g; 7Ob233/15p; 7Ob133/17k; 7Ob190/18v; 7Ob140/25a; 2025-09-25): »Eine einstweilige Verfügung gemäß § 382b Abs 1 und Abs 2 EO kann nicht bis zum Abschluss eines im Zeitpunkt der Entscheidung über den Sicherungsantrag noch nicht anhängigen Hauptverfahrens im Sinne des § 382b Abs 4 EO erlassen werden. Es ist auch keine Klagefrist oder Antragsfrist für die Einleitung eines solchen Verfahrens festzusetzen.« Einordnung: **Rechtssatz zu früherer Fassung** (entschieden 2002 zur damaligen Fassung des § 382b): Seit der Fassung `NOR40217857` (1. Jänner 2020) erlaubt der Wortlaut ausdrücklich auch ein binnen der angeordneten Dauer einzuleitendes Verfahren (heute § 382e Abs 3). Vom Wortlaut überholt, keine Sicht (dass spätere Entscheidungen ihn noch anführen, zuletzt 7Ob140/25a, ist nicht im Volltext geprüft); das Modell folgt dem Wortlaut (`gilt382eNach`).
* § 382b, OGH **RS0123193** (`ECLI:AT:OGH0002:2008:RS0123193`, 3Ob1/08f; 7Ob15/14b; 7Ob179/17z; 7Ob224/18v; 7Ob133/25x; 7Ob140/25a; 2025-09-25): »Eine zunächst auf drei Monate befristete einstweilige Verfügung, womit einem Lebensgefährten das Betreten der Wohnung und die Rückkehr in die Wohnung verboten wurde (§ 382b Abs 4 EO), kann nach Einbringung einer Räumungsklage durch den Gegner der gefährdeten Partei bis zur Rechtskraft des Räumungsstreits verlängert werden. Die Verlängerung setzt nicht voraus, dass die Sicherungswerberin selbst das Verfahren zur Klärung der Benützungsberechtigung an der Wohnung mit Klage eingeleitet hat.« Einordnung: Verlängerung bis zur Rechtskraft eines Räumungsstreits, den der Gegner eingeleitet hat: Wer das Verfahren einleitet, ist keine Eingabe von `gilt382eNach`.
* § 382b, OGH **RS0123926** (`ECLI:AT:OGH0002:2008:RS0123926`, 2Ob101/08d; 1Ob238/08v; 7Ob85/09i; 5Ob180/09w; 7Ob102/11t; 7Ob14/12b; 7Ob195/12w; 7Ob95/13s; 7Ob127/13x; 7Ob150/15g; 7Ob231/15v; 7Ob7/17f; 7Ob104/17w; 7Ob178/17b; 7Ob128/18a; 7Ob152/25s; 2025-09-25): »Die Frage, ob ein bestimmtes Verhalten einer Person den an sie gerichteten Auftrag zum Verlassen der Wohnung gemäß § 382b EO rechtfertigt, stellt grundsätzlich keine Rechtsfrage im Sinn des § 528 Abs 1 ZPO dar.« Einordnung: Revision, nicht modelliert.
* § 382b, OGH **RS0118857** (`ECLI:AT:OGH0002:2004:RS0118857`, 5Ob34/04t; 6Ob229/06d; 10Ob7/07p; 7Ob237/07i; 3Ob191/08x; 1Ob238/08v; 7Ob85/09i; 5Ob180/09w; 1Ob156/10p (1Ob157/10k); 7Ob102/11t; 7Ob14/12b; 7Ob150/15g; 7Ob231/15v; 7Ob7/17f; 7Ob178/17b; 7Ob128/18a; 7Ob152/25s; 2025-09-25): »Die Frage, ob ein bestimmtes Verhalten einer Person den an sie gerichteten Auftrag zum Verlassen der Wohnung gemäß § 382b EO rechtfertigt, stellt, weil dabei immer die Umstände des Einzelfalls entscheidend sind, grundsätzlich keine Rechtsfrage im Sinn des § 528 Abs 1 ZPO dar.« Einordnung: Revision, nicht modelliert.
* § 382c, OGH **RS0008990** (`ECLI:AT:OGH0002:1983:RS0008990`, 1Ob658/83; 7Ob602/85; 1Ob36/86; 1Ob536/88; 4Ob48/88; 9ObA151/89; 7Ob674/90; 4Ob98/92; 6Ob2401/96y; 7Ob329/97a; 6Ob291/00p; 6Ob2/04v; 6Ob318/03p; 6Ob274/05w; 6Ob81/06i; 6Ob266/06w; 6Ob103/07a; 6Ob57/06k; 4Ob193/08y; 6Ob256/08b; 6Ob248/08a; 4Ob186/09w; 6Ob244/09i; 6Ob187/11k; 6Ob53/12f; 6Ob162/12k; 4Ob166/12h; 6Ob256/12h; 6Ob166/14a; 7Ob130/15s; 2Ob1/16k; 6Ob50/18y; 4Ob69/18b; 6Ob98/18g; 6Ob110/18x; 6Ob112/18s; 6Ob124/18f; 6Ob198/18p; 6Ob181/18p; 7Ob8/19f; 6Ob83/19b; 6Ob6/19d; 6Ob236/19b; 6Ob206/19s; 6Ob100/20d; 6Ob52/20w; 6Ob212/20z; 8Ob121/21h; 7Ob197/21b; 6Ob129/21w; 6Ob198/21t; 6Ob216/22s; 7Ob38/23y; 6Ob46/23t; 7Ob101/23p; 6Ob212/23d; 6Ob118/24g; 6Ob53/25z; 6Ob178/24f; 6Ob54/26y; 1Ob155/25p; 6Ob168/26p; 6Ob174/26w; 2026-11-25): »Eine Überspannung des Schutzes der Persönlichkeitsrechte würde zu einer unerträglichen Einschränkung der Interessen anderer und jener der Allgemeinheit führen (so schon SZ 51/146); es bedarf vielmehr einer Wertung, bei welcher dem Interesse am gefährdeten Gut stets auch die Interessen der Handelnden und die der Allgemeinheit gegenübergestellt werden müssen.« Einordnung: Allgemeine Interessenabwägung beim Persönlichkeitsschutz: Teil der Wertung zur Rechtswidrigkeit in `anspruch382d`.
* § 382c, OGH **RS0022917** (`ECLI:AT:OGH0002:1975:RS0022917`, 8Ob219/75; 2Ob163/75; 7Ob650/78; 4Ob91/78; 6Ob813/80 (6Ob814/80); 1Ob658/83; 7Ob602/85; 1Ob36/89; 1Ob25/91; 7Ob34/91; 3Ob534/93; 3Ob87/93; 3Ob501/94; 6Ob2018/96z; 7Ob2132/96x; 6Ob2071/96v; 6Ob2300/96w; 6Ob2228/96g; 6Ob225/97z; 6Ob245/97s; 9Ob69/98g; 2Ob153/98h; 6Ob21/99b; 6Ob322/98s; 6Ob289/98p; 6Ob201/98x; 7Ob49/98a; 6Ob171/99m; 6Ob78/00i; 6Ob149/01g; 6Ob168/01a; 6Ob191/01h; 6Ob250/03p; 6Ob245/04d; 6Ob321/04f; 4Ob52/06k; 5Ob168/08d; 4Ob113/10m; 4Ob192/10d; 8Ob52/11x; 3Ob27/14p; 1Ob97/15v; 3Ob111/16v; 1Ob153/16f; 1Ob186/16h; 3Ob236/17b; 7Ob78/18y; 6Ob206/19s; 1Ob158/21y; 7Ob197/21b; 7Ob38/23y; 10Ob39/23t; 6Ob53/25z; 6Ob178/24f; 2Ob163/25x; 6Ob54/26y; 6Ob192/25s; 6Ob109/26m; 6Ob3/26y; 6Ob174/26w; 2026-11-25): »Bei Verletzung fremder absolut geschützter Rechte ist das Rechtswidrigkeitsurteil nur auf Grund umfassender Interessenabwägung zu finden.« Einordnung: Wie zuvor.
* § 382c, OGH **RS0109194** (`ECLI:AT:OGH0002:1998:RS0109194`, 6Ob11/98f; 1Ob210/01s; 10Ob426/01x; 7Ob157/07z; 3Ob199/07x; 3Ob1/08f; 7Ob15/14b; 7Ob117/17g; 7Ob179/17z; 7Ob224/18v; 7Ob133/25x; 7Ob140/25a; 2025-09-25): »1. Eine vor Einleitung eines Scheidungsverfahrens mit einer Geltungsdauer von drei Monaten erwirkte einstweilige Verfügung, womit dem Antragsgegner das Verlassen der Ehewohnung geboten und die Rückkehr verboten wurde, kann vor Ablauf der Frist und nach Einbringung einer Scheidungsklage verlängert werden. 2. Ein Beschluss über die Verlängerung einer einstweiligen Verfügung kommt der Erlassung einer neuen einstweiligen Verfügung gleich und rechtfertigt die analoge Anwendung des § 402 Abs 1 EO. Der Rechtsmittelausschluss nach § 528 Abs 1 Z 2 ZPO findet daher nicht statt.« Einordnung: Verlängerung vor Ablauf nach Einbringung einer Klage (`verlaengerung382e`); dass der Verlängerungsbeschluss einer Erlassung gleichkommt (Rechtsmittel), ist nicht modelliert.
* § 382c, OGH **RS0112710** (`ECLI:AT:OGH0002:1999:RS0112710`, 4Ob247/99y; 3Ob131/00m; 6Ob190/01m; 9ObA77/05x; 1Ob172/07m; 4Ob139/17w; 1Ob1/20h; 7Ob121/22b; 6Ob191/23s; 2023-10-23): »Jedenfalls dann, wenn nach dem bisherigen Gang des Verfahrens nicht mit Sicherheit ausgeschlossen werden kann, dass möglicherweise ein Prozessbetrugsversuch vorliegt, befindet sich der Gegner in einer Notwehrsituation, in der ihm durch Verwehrung der Einbringung des Tonbands in den Prozess das - mangels (glaubwürdiger) Zeugenaussagen - möglicherweise einzige wirksame Verteidigungsmittel genommen würde; dies hätte seinen Beweisnotstand zur Folge.« Einordnung: Tonbandaufnahmen als Beweismittel, nicht modelliert.
* § 382c, OGH **RS0093532** (`ECLI:AT:OGH0002:1992:RS0093532`, 15Os3/92; 11Os62/92 (11Os63/92); 12Os187/93 (12Os188/93, 12Os189/93); 15Os140/04; 15Os143/05a; 4Ob139/17w; 7Ob121/22b; 2022-08-24): »Beweisverwertungsverbote sind von einem Beweisgewinnungsverbot streng zu trennen. Beweisverwertungsverbote können indes nur dort zum Tragen kommen, wo das Gesetz ein derartiges Verbot ausdrücklich statuiert; ein solches Verbot ist in Ansehung der Verwertung von - wenn auch strafgesetzwidrig gewonnenen - Tonbandaufzeichnungen (§ 120 StGB) der derzeitigen Gesetzeslage nicht zu entnehmen.« Einordnung: Beweisverwertung, nicht modelliert.
* § 382c, OGH **RS0123178** (`ECLI:AT:OGH0002:2008:RS0123178`, 1Ob172/07m; 3Ob16/10i; 7Ob92/10w; 7Ob105/10g; 4Ob160/11z; 4Ob139/17w; 7Ob121/22b; 2022-08-24): »Beim Transkript einer (verbotenen) Tonbandaufnahme handelt es sich um eine schriftliche Aufzeichnung, die im Zivilprozess nach den Regeln des Urkundenbeweises zu behandeln ist. Für seine prozessuale Verwertbarkeit ist eine Interessenabwägung nicht erforderlich.« Einordnung: Beweisverwertung, nicht modelliert.
* § 382d, OGH **RS0131748** (`ECLI:AT:OGH0002:2017:RS0131748`, 7Ob134/17g; 6Ob126/26m; 2026-10-20): »Der durch die Einholung einer pflegschaftsbehördlichen Genehmigung bedingten Verfahrensverzögerung würde das Gebot der besonders dringlichen Behandlung von derartigen Sicherungsanträgen geradezu widersprechen. Anträge nach § 382e EO bedürfen daher nicht der pflegschaftsbehördlichen Genehmigung.« Einordnung: Zu alt § 382e, heute § 382c (Fassung bis 30. Juni 2021): Keine pflegschaftsgerichtliche Genehmigung des Antrags (`genehmigung382cNach`, Spannung).
* § 382d, OGH **RS0121888** (`ECLI:AT:OGH0002:2007:RS0121888`, 8Ob155/06m; 2Ob82/08k; 7Ob130/15s; 7Ob26/16y; 6Ob109/26m; 6Ob126/26m; 6Ob168/26p; 2026-10-20): »Für die Berechtigung des Unterlassungsbegehrens reicht schon ein drohender Eingriff aus. Es muss daher nicht jeweils eine konkrete Verletzungshandlung abgewartet werden, um gerichtlichen Schutz im Wege einer Unterlassungsklage bzw einer einstweiligen Verfügung nach § 382g EO zu erlangen. Das ist insbesondere dann bedeutsam, wenn der Täter auf eine bestimmte Weise in die Privatsphäre des Opfers eingreift, aber aufgrund seines Verhaltens bei einer Gesamtbetrachtung andere Begehungsweisen konkret zu befürchten sind. Wird etwa ein Opfer mit Briefen und Anrufen auf eine Weise belästigt, die einen unzulässigen Eingriff in die Privatsphäre darstellen, wird nicht nur die unmittelbare Kontaktaufnahme untersagt werden können, sondern - wenn solche Eingriffe zu befürchten sind - auch die Kontaktaufnahme im Wege Dritter.« Einordnung: Zu alt § 382g, heute § 382d: Ein drohender Eingriff genügt (`anspruch382d`, Spannung).
* § 382d, OGH **RS0121887** (`ECLI:AT:OGH0002:2007:RS0121887`, 8Ob155/06m; 2Ob82/08k; 7Ob248/09k; 6Ob88/15g; 7Ob130/15s; 7Ob81/16m; 7Ob197/21b; 7Ob38/23y; 7Ob101/23p; 6Ob54/26y; 6Ob168/26p; 2026-10-20): »Voraussetzung für die Erlassung einer einstweiligen Verfügung nach § 382g EO ist nur die Bescheinigung des Anspruchs auf Unterlassung weiterer „Stalking“-Handlungen. Mit der Anspruchsbescheinigung sind gleichzeitig auch die Anforderungen des § 381 Z 2 EO erfüllt, weil bei Beeinträchtigung von Persönlichkeitsrechten, die einen Unterlassungsanspruch begründen, eine einstweilige Verfügung durchwegs zur Abwehr eines drohenden Schadens iSd § 381 Z 2 EO notwendig sein wird.« Einordnung: Zu alt § 382g, heute § 382d: § 381 Z 2 ist mit dem Anspruch erfüllt (`anordnung382dNach`, Spannung; `Verfuegung378.anderer381Nach`).
* § 382d, OGH **RS0120423** (`ECLI:AT:OGH0002:2005:RS0120423`, 8Ob108/05y; 4Ob70/07h; 3Ob187/10m; 6Ob38/13a; 5Ob69/13b; 6Ob231/16p; 3Ob195/17y; 6Ob16/18y; 6Ob6/19d; 6Ob236/19b; 6Ob206/19s; 7Ob197/21b; 7Ob38/23y; 6Ob191/23s; 6Ob184/24p; 2024-11-06): »Steht ein Eingriff in die Privatsphäre fest (hier: durch systematische, identifizierende Videoüberwachung), trifft den Verletzer die Behauptungs- und Beweislast dafür, dass er in Verfolgung eines berechtigten Interesses handelte und dass die gesetzte Maßnahme ihrer Art nach zur Zweckerreichung geeignet war. Entspricht er dieser Behauptungs- und Beweislast, kann der Beeinträchtigte behaupten, dass die Maßnahme nicht das schonendste Mittel zur Zweckerreichung darstellt. Stellt sich dabei heraus, dass die Maßnahme nicht das schonendste Mittel war, erübrigt sich die Vornahme einer Interessenabwägung.« Einordnung: Behauptungs- und Beweislast beim berechtigten Interesse, nicht modelliert.
* § 382d, OGH **RS0113699** (`ECLI:AT:OGH0002:2000:RS0113699`, 1Ob124/00t; 10Ob426/01x; 5Ob131/06k; 1Ob238/08v; 7Ob232/16t; 7Ob134/17g; 7Ob185/17g; 7Ob38/21w; 2021-04-28): »Die Abs 1 und 2 des § 382b unterscheiden sich dadurch, dass das Verfahren und der Vollzug, die durch die §§ 382c, 382d EO geregelt werden, nur auf einstweilige Verfügungen nach § 382b Abs 1 EO anzuwenden sind, während einstweilige Verfügungen nach § 382b Abs 2 EO weiter nach den §§ 354 ff EO anzuordnen und zu vollziehen sind und bei Verfügungen nach § 382b Abs 2 EO eine Abwägung der Interessen der Streitparteien zwingend vorzunehmen ist, während in § 382b Abs 1 EO eine solche Interessenabwägung nicht vorgesehen ist.« Einordnung: Alte Gliederung (§ 382b Abs 1 und 2): betrifft den Vollzug, siehe `Gewaltschutzvollzug382i`; hier nur: Die Interessenabwägung gehört zum Kontaktverbot (§ 382c), nicht zur Wegweisung (§ 382b): `anordnung382b` nimmt keine Interessen.
* § 382d, OGH **RS0115851** (`ECLI:AT:OGH0002:2001:RS0115851`, 7Ob180/01y; 2Ob269/02a; 2002-11-07): »Das Vollstreckungsorgan (allenfalls die mit dem Vollzug betrauten Sicherheitsbehörden) hat dem Gegner der gefährdeten Partei Gelegenheit zur Mitnahme beziehungsweise Abholung seiner persönlichen Wertsachen und Dokumente sowie jener Sachen zu gewähren, die seinem alleinigen persönlichen Gebrauch oder der Ausübung seines Berufes dienen. Einer Beschlussfassung durch das Gericht bedarf es nicht, weil sich die diesbezügliche Verpflichtung schon aus dem Gesetz ergibt.« Einordnung: Mitnahme und Abholung der Sachen: § 382i, siehe `Gewaltschutzvollzug382i`.
* § 382g, OGH **RS0121886** (`ECLI:AT:OGH0002:2007:RS0121886`, 8Ob155/06m; 2Ob82/08k; 5Ob162/09y; 7Ob248/09k; 3Ob187/10m; 7Ob54/11h; 4Ob51/12x; 7Ob130/15s; 7Ob8/19f; 6Ob76/19y; 2019-12-19): »Der zivilrechtliche Schutz vor Eingriffen in die Privatsphäre war bereits vor Inkrafttreten des § 382g EO durch § 16 ABGB beziehungsweise durch § 1328a ABGB gewährleistet. Die mit 1. 7. 2006 in Kraft getretenen neuen Regelungen über einstweilige Verfügungen zum Schutz vor Eingriffen in die Privatsphäre (§ 382g EO-BGBl I Nr 56/2006) schaffen keine neue Anspruchsgrundlage, sondern setzen diese vielmehr voraus. Nur ein Verhalten, das auch nach der Rechtslage vor 1. 7. 2006 rechtswidrig war, kann somit die Erlassung einer einstweiligen Verfügung nach § 382g EO rechtfertigen. Daraus folgt, dass § 382g EO zwar gemäß der ausdrücklichen Übergangsbestimmung in § 409 Abs 2 EO erst anzuwenden ist, wenn der Antrag auf Erlassung der einstweiligen Verfügung nach dem 30. Juni 2006 bei Gericht einlangt, dass aber ein vor diesem Zeitpunkt gesetztes materiellrechtlich rechtswidriges Verhalten beachtlich ist, somit eine einstweilige Verfügung nach § 382g EO auch dann erlassen werden kann, wenn das rechtswidrige Verhalten vor 1. Juli 2006 gesetzt wurde, solange nur der Antrag auf Erlassung der einstweiligen Verfügung nach 30. Juni 2006 eingebracht wird.« Einordnung: Zu alt § 382g, heute § 382d: Die Verfügung schafft keine neue Anspruchsgrundlage; ein Anspruch auf Unterlassung nach bürgerlichem Recht ist Voraussetzung (`anordnung382dNach`, Spannung).
* § 382g, OGH **RS0125721** (`ECLI:AT:OGH0002:2010:RS0125721`, 7Ob248/09k; 6Ob48/16a; 6Ob209/16b; 9ObA120/19s; 7Ob197/21b; 6Ob53/25z; 6Ob178/24f; 2025-07-03): »Zur Privatsphäre gehören auch private Lebensumstände, die nur einem eingeschränkten Kreis von Personen bekannt und nicht für eine weite Öffentlichkeit bestimmt sind. Entscheidend für den jeweiligen Schutz ist eine Güter- und Interessenabwägung. Diese hat sich an den Umständen des Einzelfalls zu orientieren.« Einordnung: Begriff der Privatsphäre und Interessenabwägung: Teil der Wertung zur Rechtswidrigkeit.
* § 382g, OGH **RS0005534** (`ECLI:AT:OGH0002:1964:RS0005534`, 7Ob168/64; 1Ob586/76; 4Ob303/78; 7Ob568/80; 5Ob624/81; 1Ob509/84; 5Ob553/85; 3Ob505/87; 6Ob596/94 (6Ob597/94); 5Ob129/95; 1Ob2089/96d (1Ob2090/96a); 4Ob2241/96d; 7Ob99/99f; 1Ob210/01s; 2Ob247/01i; 9Ob32/09k; 7Ob95/13s; 7Ob151/14b; 7Ob207/14b; 3Ob87/15p; 7Ob117/17g; 7Ob133/17k; 7Ob179/17z; 7Ob190/18v; 7Ob20/19w; 7Ob224/18v; 7Ob14/23v; 7Ob101/23p; 7Ob133/25x; 7Ob140/25a; 2025-09-25): »Die Frist, für welche die EV bewilligt worden ist, kann auf Antrag verlängert werden, wenn der angestrebte Zweck innerhalb des betreffenden Zeitraumes nicht erreicht werden konnte. Dies trifft nicht zu, wenn die Klage verspätet oder bei einem unzuständigen Gericht eingebracht worden ist und von diesem zurückgewiesen wurde.« Einordnung: Verlängerung auf Antrag, wenn der Zweck nicht erreicht wurde; nicht, wenn die Klage verspätet oder beim unzuständigen Gericht eingebracht und zurückgewiesen wurde (`verlaengerung382e`, Spannung).
* § 382g, OGH **RS0005613** (`ECLI:AT:OGH0002:1957:RS0005613`, 2Ob191/57; 5Ob129/95; 1Ob2089/96d (1Ob2090/96a); 4Ob2241/96d; 9Ob26/02t; 7Ob95/13s; 7Ob15/14b; 7Ob207/14b; 7Ob117/17g; 7Ob133/17k; 7Ob179/17z; 7Ob190/18v; 7Ob20/19w; 7Ob224/18v; 7Ob101/23p; 7Ob133/25x; 7Ob140/25a; 2025-09-25): »Es ist bei einer Verlängerung einer EV von der antragstellenden Partei nur zu behaupten und zu bescheinigen, dass sie innerhalb der ihr gesetzten Frist den durch die einstweilige Verfügung intendierten Zweck nicht erreichen konnte. Nur wenn aus der Aktenlage sich ergäbe, dass die Voraussetzung der Anspruchsbescheinigung und der Gefährdungsbescheinigung nicht mehr vorliegen, wäre der Antrag auf Verlängerung abzuweisen.« Einordnung: Zu behaupten ist nur, dass der Zweck nicht erreicht wurde; abzuweisen ist nur bei Wegfall der Voraussetzungen (`verlaengerung382e`).
* § 382e, OGH **RS0115099** (`ECLI:AT:OGH0002:2001:RS0115099`, 8Ob55/01y; 8Ob39/04z; 2Ob164/04p; 6Ob278/07m; 7Ob122/08d; 3Ob170/09k; 7Ob93/10t; 3Ob228/10s; 1Ob213/12y; 1Ob160/13f; 1Ob39/14p; 3Ob25/14v; 1Ob132/14i; 1Ob189/14x; 9Ob1/17p; 1Ob182/17x; 1Ob13/18w; 1Ob233/18y; 8Ob39/19x; 1Ob111/18g; 1Ob135/19p; 1Ob152/22t; 1Ob86/24i; 1Ob75/26z; 2026-06-24): »Die einstweilige Sicherung ehelichen Gebrauchsvermögens und ehelicher Ersparnisse im Zusammenhang mit einem Verfahren auf Aufteilung dieses Vermögens ist nicht nach § 382e Abs 2 EO sondern nur nach § 382 Abs 1 Z 8 lit c EO möglich und setzt damit eine entsprechende Gefahrenbescheinigung voraus.« Einordnung: Zu alt § 382e Abs 2 (Ehewohnung, heute § 382j, `Ehewohnung382j`).

Weitere Treffer unter § 382e und § 382d sind oben schon geführt (§ 382b). RS0008993 (§ 16 ABGB, unter § 382g gefunden) betrifft nur das materielle Recht.

**Entscheidung 7 Ob 157/07z** (26. September 2007, zur alten Befristung nach § 382b Abs 4 EO, `JJT_20070926_OGH0002_0070OB00157_07Z0000_000`): Fiel der letzte Tag der auf drei Monate festgesetzten Befristung auf einen Sonntag, so wurde die Frist auf den Montag verlängert; der am Montag eingelangte Verlängerungsantrag war rechtzeitig. Weiter: eine einstweilige Verfügung erlischt nicht von selbst, das Verbot endet aber mit dem bestimmten Zeitpunkt, und die Verlängerung muss innerhalb der Verfügungsfrist beantragt werden. 7 Ob 157/07z, `JJT_20070926_OGH0002_0070OB00157_07Z0000_000`: »Die Vorinstanzen haben nämlich übersehen, dass (ebenso wie nach § 126 Abs 2 ZPO im Bereich der verfahrensrechtlichen Fristen) auch für alle materiell-rechtlichen Fristen des Privatrechts nach § 903 Satz 3 ABGB und Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen«. Einordnung: Die Aussage zur Verlängerung ist tragend (entschieden zu § 382b Abs 4 aF); sie gilt der Handlung (dem Antrag), nicht dem Verbot, das mit dem bestimmten Zeitpunkt endet (`gilt382eNach`, Spannung).

## Spannungen

### Ende der Befristung an einem freien Tag
**Art:** Höchstgericht

**Wortlaut:** § 382e Abs 1 EO (`NOR40233916`): „Eine einstweilige Verfügung zum Schutz vor Gewalt in Wohnungen kann längstens für sechs Monate angeordnet werden.“

**Rechtsprechung:** OGH 7 Ob 157/07z, `JJT_20070926_OGH0002_0070OB00157_07Z0000_000`: »auf den 4. 12. 2007 und damit auf einen Sonntag, weshalb die Frist jedenfalls auf den Montag als nächstfolgenden Werktag verlängert wurde.« (So der Text; nach dem Zusammenhang ist der 4. März 2007 gemeint, ein Sonntag.)

**Modell:** Eine Dauer verschiebt sich dem Wortlaut nach nicht; nach der Rechtsprechung kann eine Handlung, die innerhalb der Befristung vorzunehmen ist (Verlängerungsantrag), noch am nächsten Werktag gesetzt werden (`laeuft382eNach`, `laeuft382e_7ob157`). Das Verbot selbst endet in beiden Sichten mit dem rechnerischen Ende (`gilt382eNach`, `gilt382e_nach_ende`): § 382e nennt eine Dauer, und nach derselben Entscheidung endet das Verbot mit dem in der einstweiligen Verfügung bestimmten Zeitpunkt. In Spannung dazu steht der zitierte Satz, die Frist selbst sei auf den Montag ‚verlängert‘ worden; er steht dort bei der Rechtzeitigkeit des Verlängerungsantrags und ist hier nur darauf bezogen. Ob am Karfreitag § 903 ABGB und Art 5 oder § 126 Abs 2 ZPO gilt, ist im Modell nicht entschieden: `ende7ob157` rechnet beide, dazwischen offen.

### Drohender Eingriff und Rechtswidrigkeit bei § 382d
**Art:** Ergänzung

**Wortlaut:** § 382d Satz 1 EO (`NOR40233901`): „Der Anspruch auf Unterlassung von Eingriffen in die Privatsphäre kann insbesondere durch folgende Mittel gesichert werden:“

**Rechtsprechung:** OGH RS0121888, 6Ob168/26p, 2026-10-20: »Für die Berechtigung des Unterlassungsbegehrens reicht schon ein drohender Eingriff aus.«

**Modell:** Der Wortlaut sagt nicht, wann der Anspruch besteht. `anspruch382d` lässt einen konkret drohenden Eingriff genügen und verlangt die Rechtswidrigkeit nach bürgerlichem Recht (RS0121886); ohne Anspruch schließt `anordnung382dNach` in beiden Sichten aus (`anordnung382d_ohne_anspruch`).

### Gefährdung mit der Bescheinigung des Anspruchs erfüllt
**Art:** Ergänzung

**Wortlaut:** § 381 Z 2 EO (`NOR40233893`): „wenn derartige Verfügungen zur Verhütung drohender Gewalt oder zur Abwendung eines drohenden unwiederbringlichen Schadens nötig erscheinen.“

**Rechtsprechung:** OGH RS0121887, 6Ob168/26p, 2026-10-20: »Mit der Anspruchsbescheinigung sind gleichzeitig auch die Anforderungen des § 381 Z 2 EO erfüllt«

**Modell:** `anordnung382dNach` liest die Gefahr über `Verfuegung378.anderer381Nach`: in der Sicht der Rechtsprechung kommt es auf die vorgebrachte Gefahr nicht an (`anordnung382d_gefahr_unerheblich`), nach dem Wortlaut schon.

### Verlängerung der Befristung
**Art:** Ergänzung

**Wortlaut:** § 382e Abs 2 Satz 2 EO (`NOR40233916`): „Gleiches gilt für eine Verlängerung der einstweiligen Verfügung nach Zuwiderhandeln durch den Antragsgegner.“

**Rechtsprechung:** OGH RS0005534, 7Ob140/25a, 2025-09-25: »Die Frist, für welche die EV bewilligt worden ist, kann auf Antrag verlängert werden, wenn der angestrebte Zweck innerhalb des betreffenden Zeitraumes nicht erreicht werden konnte.«

**Modell:** Der Wortlaut regelt nur die Höchstdauer einer Verlängerung nach Zuwiderhandeln, nicht ob verlängert wird. `verlaengerung382e` gibt in der Wortlautsicht ‚nicht geregelt‘ und rechnet nach der Rechtsprechung (`verlaengerung382e_beispiele`).

### Pflegschaftsgerichtliche Genehmigung
**Art:** Ergänzung

**Wortlaut:** § 382c Satz 1 EO (`NOR40233899`): „Das Gericht hat einer Person, die einer anderen Person durch einen körperlichen Angriff, eine Drohung mit einem solchen oder ein die psychische Gesundheit erheblich beeinträchtigendes Verhalten das weitere Zusammentreffen unzumutbar macht, auf deren Antrag“

**Rechtsprechung:** OGH RS0131748, 6Ob126/26m, 2026-10-20: »Anträge nach § 382e EO bedürfen daher nicht der pflegschaftsbehördlichen Genehmigung.«

**Modell:** Der Wortlaut sagt dazu nichts (`genehmigung382cNach`: in der Wortlautsicht ‚nicht geregelt‘, nach der Rechtsprechung ‚ausgeschlossen‘, als Erfordernis).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚zusätzlich … mit dem rechtskräftigen Abschluss … festsetzen‘ (§ 382e Abs 3):** Das Gericht setzt den Abschluss neben der Dauer fest; die Verfügung gilt darum bis zum späteren der beiden Zeitpunkte. Endet das Verfahren vor Ablauf der angeordneten Dauer, sagt der Text nicht, welcher Zeitpunkt gilt: `gilt382eNach` gibt offen, ebenso am Tag des Abschlusses selbst.
* **‚Gleiches gilt für eine Verlängerung … nach Zuwiderhandeln‘ (§ 382e Abs 2 Satz 2):** Das ‚Gleiche‘ ist Satz 1, der die §§ 382c und 382d betrifft; für § 382b sagt der Text zur Verlängerung nach Zuwiderhandeln nichts (`dauer382e` über `EO.Gewaltschutz.verlaengerungNachZuwiderhandeln`).
* **‚Verfahren in der Hauptsache‘ (§ 382e Abs 4):** definiert ist es nur für § 382b und die mit ihm gemeinsam erlassene Verfügung nach § 382c; für den allein erlassenen § 382c und für § 382d sagt Abs 4 nichts (`hauptsache382e`, dann offen nach Ablauf der Dauer).

## Befunde

* **§§ 382b und 382c mit `EO.Gewaltschutz` (`anordnung382b_wie_kann`, `anordnung382c_wie_kann`):** Die Anordnung besteht genau dann, wenn die Funktion des älteren Moduls ‚ja‘ sagt, und ist offen genau dann, wenn sie offen ist. Wo jene ‚nein‘ sagt, unterscheidet dieses Modul: ohne Antrag oder bei entgegenstehenden Interessen ‚ausgeschlossen‘, sonst ‚nicht geregelt‘.
* **§ 382c (`anordnung382c_interessen`):** Schwerwiegende Interessen schließen nur das betroffene Mittel aus (`anordnung382c_je_mittel_beispiel`).
* **§ 382e mit 7 Ob 157/07z (`laeuft382e_rs_verlaengert_nur`):** Die Rechtsprechung verlängert ein Fristende, verkürzt nie: Ist eine Handlung nach dem Wortlaut rechtzeitig, ist sie es auch nach der Rechtsprechung.
* **§ 382e Abs 1 und 2 (`dauer382e_wie_alt`):** Ohne Verlängerung rechnet die Höchstdauer für alle Monate ungleich null wie `EO.Gewaltschutz.dauerZulaessig`.
* **§ 382e, Ende des Verbots (`gilt382e_nach_ende`):** Ohne Verfahren in der Hauptsache endet das Verbot in beiden Sichten mit dem rechnerischen letzten Tag, auch an einem freien Tag. Nur eine Handlung, etwa der Verlängerungsantrag, ist nach der Rechtsprechung noch am nächsten Werktag möglich.
* **§ 382e, Monatsende (`laeuft382e_monatsende`):** Sechs Monate ab 31. August 2026 enden am 28. Februar 2027, einem Sonntag; nach der Rechtsprechung ist ein Verlängerungsantrag am 1. März noch rechtzeitig.

**Annahmen:**

* **Übergangsrecht:** §§ 378 bis 402 gelten in der geltenden Fassung nur, wenn der Antrag auf die einstweilige Verfügung nach dem 30. Juni 2021 bei Gericht eingelangt ist (§ 502 Abs 7 EO, `Uebergang502`). `anordnung382b`, `anordnung382c` und `anordnung382dNach` prüfen das am Tag des Antrags. `gilt382eNach`, `gilt382e` und `verlaengerung382e` kennen nur den Beginn der Verfügung: Liegt er vor dem 1. Juli 2021, war auch der Antrag alt (‚nicht geregelt‘); liegt er danach, setzen sie einen neuen Antrag voraus. Ob ein neuer Verlängerungsantrag zu einer alten Verfügung schon dem geltenden Recht folgt, sagt § 502 Abs 7 nicht: `offen`, soweit das geltende Recht etwas ergibt (`verlaengerung382e_stichtag`). `laeuft382eNach` rechnet nur die Frist, die übrigen Funktionen setzen einen neuen Antrag voraus. Für ältere Anträge gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: ‚hat … aufzutragen‘ = Pflicht (‚besteht‘); ‚auf Antrag‘ = notwendig (ohne Antrag ‚ausgeschlossen‘); ‚wenn‘ ohne ‚nur‘ = hinreichend; ‚soweit dem nicht … zuwiderlaufen‘ = feste Ausnahme (‚ausgeschlossen‘ je Mittel); ‚kann … längstens‘ = Befugnis innerhalb der Höchstdauer, darüber ‚ausgeschlossen‘.
* Die Dauer wird in ganzen Monaten angeordnet; der letzte Tag ist der Tag gleicher Zahl nach den Monaten (`Grundlagen.Datum.plusMonate`, so auch 7 Ob 157/07z: verkündet am 4. Dezember, drei Monate, letzter Tag 4. März). Andere Dauern (Wochen, Tage) sind nicht gerechnet.
* Antrag, Tage, Eingriffsstand, Art des Hauptverfahrens und gemeinsame Erlassung sind Tatsachen; Verhalten (außer Angriff und Drohung), Unzumutbarkeit, Wohnbedürfnis, Interessen, Rechtswidrigkeit, Zweckgerechtheit, Zweck der Verlängerung und Wegfall der Voraussetzungen sind Wertungen.
* Eine Verlängerung nach Zuwiderhandeln hat keine eigene Fristrechnung; die Höchstdauer je Verlängerung steht in `dauer382e`.

## Mutationstest

`tools/mutiere.py`: 74 Mutanten, 50 gültig, 49 getötet, 1 überlebt, 24 ungültig (Fehler in einer Definition). Überlebend und gleichwertig: in `gilt382eNach` die Vertauschung von `beide5b bis nurDauer`, denn `beide5b` ist in seinen Argumenten symmetrisch. Handmutanten (7 von 7 getötet) für die Definitionen ohne gültigen Mutanten (`genehmigung382cNach`, `mittel382d`, `ablauf382e`, `letzterTag382eNach`) und für Anspruch und Gefahr in `anordnung382dNach`. Zwei weitere an `gilt382eNach` (Verbot bis zum verschobenen Ende, Einleitung nur bis zum rechnerischen) brechen `gilt382e_nach_ende` und `gilt382e_sichten`. `le_verschiebeP382e` und `le_ende_frueh382e` brechen unter keinem Mutanten dieses Moduls: sie sind Hilfssätze über Funktionen aus `Grundlagen.Fristende`.

Übergangsrecht ergänzt (22. Dezember 2026), nur `anordnung382b`, `anordnung382c`, `anordnung382dNach`: 5 Mutanten, 5 gültig, 5 getötet, 0 überlebt, 0 ungültig. Drei Handmutanten am Stichtag: getötet. Nach dem Review `gilt382eNach`, `gilt382e`, `verlaengerung382e`: 41 Mutanten, 28 gültig, 27 getötet, 1 überlebt (`beide5b` vertauscht, gleichwertig), 13 ungültig. Vier Handmutanten am Stichtag brechen `verlaengerung382e_stichtag`.

## Nicht modelliert

* Die Bescheinigung (§ 389), die Gefahr außerhalb des § 381, die Klagefrist (§ 391 Abs 2), Widerspruch und Aufhebung (§§ 398, 399) und die Rechtsmittel.
* Die Wohnungsansprüche (§ 382j) und der einstweilige Mietzins (§ 382k).
* Die Unzumutbarkeit des Zusammenlebens oder Zusammentreffens und die Interessenabwägung selbst (Wertungen, Eingaben).
* Verfahren, Zustellung und Vollzug: `Gewaltschutzverfahren382f` und `Gewaltschutzvollzug382i`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 382b bis 382e EO, OGH 7 Ob 157/07z, RS0112179, RS0121886, RS0121887, RS0121888, RS0005534, RS0005613, RS0131748 | `anordnung382b_wie_kann`, `anordnung382c_wie_kann`, `laeuft382e_7ob157`, `laeuft382e_rs_verlaengert_nur`, `gilt382e_nach_ende`, `dauer382e_wie_alt`, `anordnung382d_gefahr_unerheblich`

namespace AustrianLawLean.EO.Gewaltschutz382b

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender verschiebeP)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Aufschiebung42 (ausschlussUeber44)
open AustrianLawLean.EO.Verfuegung378 (Zeitpunkt378 Verfahren378a Gefahr381 anderer381Nach verfuegung378Nach zusammen378 musterOhneGefahr381)
open AustrianLawLean.EO.Sicherungsmittel382 (sonstigesMittel382)
open AustrianLawLean.EO.Gewaltschutz (Verhalten Lage kann382b kann382c Art Mittel382d Hauptsache hoechstdauerMonate dauerZulaessig verlaengerungNachZuwiderhandeln istHauptsache382b)
open AustrianLawLean.EO.Uebergang502 (nach502 verfuegung502 alterAntrag502 nachStichtag502 anwendbar502)

/-! ## Schutz vor Gewalt in Wohnungen (§ 382b) -/

/-- **§ 382b (Pflicht, je Antrag):** Hat das Gericht den Antragsgegner aus Wohnung und unmittelbarer Umgebung zu weisen (Z 1) und die Rückkehr zu verbieten (Z 2)? Beides hat dieselben Voraussetzungen: ‚auf deren Antrag‘, das Verhalten, die Unzumutbarkeit des Zusammenlebens und das dringende Wohnbedürfnis (`EO.Gewaltschutz.kann382b`). Ohne Antrag ‚ausgeschlossen‘; bei ‚nein‘ einer anderen Voraussetzung sagt § 382b nichts. `eingelangt` ist der Tag, an dem der Antrag eingelangt ist (zählt nur, wenn einer gestellt ist); bis 30. Juni 2021 gilt altes Recht, ‚nicht geregelt‘ (§ 502 Abs 7).
    * @key p382b/t1/satz1
    * @key p382b/z1
    * @key p382b/z2
    * @key p382b/s1 -/
def anordnung382b (eingelangt : KalenderTag) (l : Lage) : Ausgang :=
  if l.antrag then nach502 (.verfuegungsantrag eingelangt) (folgeWenn (kann382b l)) else .ausgeschlossen

/-! ## Allgemeiner Schutz vor Gewalt (§ 382c) -/

/-- Die drei Mittel des § 382c. -/
inductive Ziffer382c where
  /-- Z 1: Aufenthaltsverbot an bestimmt zu bezeichnenden Orten. -/
  | aufenthalt
  /-- Z 2: Zusammentreffen und Kontaktaufnahme vermeiden. -/
  | kontakt
  /-- Z 3: Annäherungsverbot im bestimmten Umkreis. -/
  | annaeherung
  deriving DecidableEq, Repr

/-- **§ 382c (Pflicht, je Mittel):** Hat das Gericht dieses Mittel anzuordnen? ‚auf deren Antrag‘: ohne Antrag ‚ausgeschlossen‘. ‚soweit dem nicht schwerwiegende Interessen des Antragsgegners zuwiderlaufen‘: gelten sie für dieses Mittel, ist es ‚ausgeschlossen‘ (OGH RS0112179). Sonst nach `EO.Gewaltschutz.kann382c` (Verhalten, Unzumutbarkeit des Zusammentreffens); ein Wohnbedürfnis verlangt § 382c nicht. `antrag` ist der Tag, an dem der Antrag eingelangt ist (`none`: kein Antrag); bis 30. Juni 2021 gilt altes Recht, ‚nicht geregelt‘ (§ 502 Abs 7).
    * @key p382c/t1/satz1
    * @key p382c/z1
    * @key p382c/z2
    * @key p382c/z3
    * @key p382c/s1 -/
def anordnung382c (v : Verhalten) (unzumutbar : Wertung) (antrag : Option KalenderTag) (interessen : Ziffer382c → Wertung) (z : Ziffer382c) : Ausgang :=
  verfuegung502 antrag <|
    if antrag.isNone || interessen z = .ja then .ausgeschlossen
    else folgeWenn (kann382c ⟨v, .offen, unzumutbar, .offen, antrag.isSome, interessen z⟩)

/-- **§ 382c (OGH RS0131748, je Sicht):** Bedarf der Antrag einer pflegschaftsgerichtlichen Genehmigung? Der **Wortlaut** sagt nichts; nach der **Rechtsprechung** ‚ausgeschlossen‘ (das Erfordernis; der Rechtssatz zitiert die alte Zählung, § 382e, heute § 382c).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 382c. -/
def genehmigung382cNach : Sicht5b → Ausgang
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => .ausgeschlossen

/-! ## Privatsphäre (§ 382d) -/

/-- Der Stand des Eingriffs in die Privatsphäre (je Begehungsweise). -/
inductive Eingriff382d where
  /-- Der Eingriff ist erfolgt. -/
  | erfolgt
  /-- Er ist konkret zu befürchten. -/
  | drohend
  /-- Weder noch. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 382d (OGH RS0121888, RS0121886):** Besteht ein Anspruch auf Unterlassung? Ein erfolgter oder konkret drohender Eingriff, der nach bürgerlichem Recht rechtswidrig ist (Wertung; § 382d schafft keine neue Anspruchsgrundlage).
    * Keine Stelle des Gesetzes; Anspruch, den § 382d voraussetzt. -/
def anspruch382d (e : Eingriff382d) (rechtswidrig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (e ≠ .keiner))) rechtswidrig

/-- Ein Mittel zur Sicherung des Anspruchs (§ 382d): eines der acht genannten oder ein anderes. -/
inductive Wahl382d where
  /-- Eines der Mittel Z 1 bis Z 8. -/
  | benannt (m : Mittel382d)
  /-- Ein anderes; ob es dem Zweck dient (Wertung). -/
  | anderes (zweckgerecht : Wertung)
  deriving DecidableEq, Repr

/-- **§ 382d (Befugnis, ‚insbesondere‘):** Ist dieses Mittel ein zulässiges Sicherungsmittel? Die genannten acht: ja (`Mittel382d` in `EO.Gewaltschutz`). Ein anderes, wenn es zweckgerecht ist, wie bei § 382 (`Sicherungsmittel382.sonstigesMittel382`); die Liste ist nicht abschließend.
    * @key p382d/t1/satz1
    * @key p382d/z1
    * @key p382d/z2
    * @key p382d/z3
    * @key p382d/z4
    * @key p382d/z5
    * @key p382d/z6
    * @key p382d/z7
    * @key p382d/z8 -/
def mittel382d (w : Wahl382d) : Ausgang :=
  match w with
  | .benannt _ => .besteht
  | .anderes z => sonstigesMittel382 z

/-- **§ 382d mit §§ 378 und 381 (Befugnis, je Sicht):** Kann das Gericht dieses Mittel anordnen? Zeitpunkt, Antrag und Gefährdung laufen über `Verfuegung378.verfuegung378Nach` und `Verfuegung378.anderer381Nach` (Persönlichkeitsschutz), das Mittel über `mittel382d`; ohne Anspruch auf Unterlassung (`anspruch382d`) ‚ausgeschlossen‘. `antrag` ist der Tag, an dem der Antrag eingelangt ist (`none`: kein Antrag); bis 30. Juni 2021 gilt altes Recht, ‚nicht geregelt‘ (§ 502 Abs 7).
    * @key p382d/t1/satz1 -/
def anordnung382dNach (s : Sicht5b) (z : Zeitpunkt378) (verf : Verfahren378a) (antrag : Option KalenderTag) (gefahr : Gefahr381) (vorgriff anspruch : Wertung) (w : Wahl382d) : Ausgang :=
  verfuegung502 antrag (ausschlussUeber44 (Wertung.nicht anspruch)
    (zusammen378 (verfuegung378Nach s z verf antrag .sicherung (anderer381Nach s .privatsphaere gefahr vorgriff)) (mittel382d w)))

/-! ## Dauer (§ 382e) -/

/-- **§ 382e Abs 1 und 2 (Befugnis):** Darf eine Dauer von so vielen Monaten angeordnet werden? Höchstens sechs Monate (§ 382b) bzw. ein Jahr (§§ 382c, 382d): darüber ‚ausgeschlossen‘. Bei einer Verlängerung nach Zuwiderhandeln gilt das ‚Gleiche‘ nur für §§ 382c und 382d (`EO.Gewaltschutz.verlaengerungNachZuwiderhandeln`); für § 382b sagt der Text nichts. Dauer null: none.
    * @key p382e/abs1
    * @key p382e/abs2/satz1
    * @key p382e/abs2/satz2 -/
def dauer382e (a : Art) (nachZuwiderhandeln : Bool) (monate : Nat) : Option Ausgang :=
  if monate = 0 then none
  else match (if nachZuwiderhandeln then verlaengerungNachZuwiderhandeln a else some (hoechstdauerMonate a)) with
    | none => some .nichtGeregelt
    | some h => some (if monate ≤ h then .besteht else .ausgeschlossen)

/-- Der rechnerische letzte Tag einer Befristung von so vielen Monaten ab diesem Tag: der Tag gleicher Zahl, sonst der Monatsletzte (`Grundlagen.Datum.plusMonate`).
    * Keine Stelle des Gesetzes; Baustein. -/
def ablauf382e (beginn : KalenderTag) (monate : Nat) : Nat := (Datum.plusMonate beginn.val monate).toTag

/-- **OGH 7 Ob 157/07z:** Das Fristende, verschoben auf den nächsten Werktag. Der OGH stützt das auf § 903 Satz 3 ABGB mit Art 5 EuFrÜb und, für Verfahrensfristen, auf § 126 Abs 2 ZPO; beides wird gerechnet, wo sie abweichen (Karfreitag), ist das Ende offen.
    * Keine Stelle des Gesetzes; Rechtsprechung zur Befristung. -/
def ende7ob157 (k : Fristkalender) (t : Nat) : Ende :=
  Ende.aus (min (Regel.zpo126.ende k t).frueh (Regel.art5.ende k t).frueh) (max (Regel.zpo126.ende k t).spaet (Regel.art5.ende k t).spaet)

/-- **§ 382e (je Sicht):** Der letzte Tag der Befristung: nach dem **Wortlaut** der rechnerische, nach der **Rechtsprechung** auf den nächsten Werktag verschoben (`ende7ob157`).
    * @key p382e/abs1 -/
def letzterTag382eNach (s : Sicht5b) (k : Fristkalender) (beginn : KalenderTag) (monate : Nat) : Ende :=
  match s with
  | .wortlaut => .am (ablauf382e beginn monate)
  | .rechtsprechung => ende7ob157 k (ablauf382e beginn monate)

/-- **§ 382e (je Sicht):** Ist eine Handlung an diesem Tag, etwa ein Verlängerungsantrag, noch innerhalb der Befristung? Ob das Verbot selbst an diesem Tag gilt, rechnet `gilt382eNach`. Ein Tag vor dem Beginn oder Dauer null: none.
    * @key p382e/abs1
    * @key p382e/abs2/satz1 -/
def laeuft382eNach (s : Sicht5b) (k : Fristkalender) (beginn : KalenderTag) (monate : Nat) (tag : KalenderTag) : Option Wertung :=
  if tag.val.toTag < beginn.val.toTag || monate = 0 then none
  else some ((letzterTag382eNach s k beginn monate).rechtzeitig tag.val.toTag)

/-- Ein Verfahren in der Hauptsache: was, wann eingeleitet, wann rechtskräftig abgeschlossen (none: noch nicht). -/
structure Hauptverfahren382e where
  /-- Die Art des Verfahrens. -/
  art : Hauptsache
  /-- Tag der Einleitung. -/
  eingeleitet : KalenderTag
  /-- Tag des rechtskräftigen Abschlusses. -/
  abschluss : Option KalenderTag
  deriving DecidableEq, Repr

/-- **§ 382e Abs 4 (je Verfügung):** Ist das Verfahren eines in der Hauptsache? Bei § 382b: Scheidung, Aufhebung oder Nichtigerklärung der Ehe, Aufteilung und Benützungsberechtigung an der Wohnung (`EO.Gewaltschutz.istHauptsache382b`, ‚sind‘: andere ‚ausgeschlossen‘). Bei § 382c gemeinsam mit § 382b erlassen dasselbe; sonst und bei § 382d sagt Abs 4 nichts.
    * @key p382e/abs4 -/
def hauptsache382e (a : Art) (gemeinsamMit382b : Bool) (h : Hauptsache) : Ausgang :=
  match a with
  | .wohnung => if istHauptsache382b h then .besteht else .ausgeschlossen
  | .allgemein => if gemeinsamMit382b then (if istHauptsache382b h then .besteht else .ausgeschlossen) else .nichtGeregelt
  | .privatsphaere => .nichtGeregelt

/-- **§ 382e Abs 1 bis 4 (je Sicht):** Gilt die Verfügung an diesem Tag? Bis zum letzten Tag der Dauer ja; danach nein, auch wenn das Ende auf einen freien Tag fällt (das Verbot endet mit dem bestimmten Zeitpunkt, 7 Ob 157/07z). Hat das Gericht **zusätzlich** den rechtskräftigen Abschluss des Hauptverfahrens festgesetzt (Abs 3) und ist dieses anhängig oder binnen der angeordneten Dauer eingeleitet, gilt sie bis dahin; endet das Verfahren vor der Dauer oder ist der Tag der des Abschlusses, ist es offen. Ein vor dem Beginn der Verfügung abgeschlossenes Verfahren ist nicht ‚anhängig‘ und zählt nicht. Die Verschiebung auf den nächsten Werktag nach der **Rechtsprechung** gilt nur für die Einleitung des Verfahrens (`letzterTag382eNach`), eine Handlung. Ein Verfahren, für das Abs 4 nichts sagt, lässt nach Ablauf offen. Tag vor dem Beginn, Dauer null oder Abschluss vor der Einleitung: none. Beginn vor dem 1. Juli 2021: der Antrag war alt, ‚nicht geregelt‘ (§ 502 Abs 7).
    * @key p382e/abs3
    * @key p382e/abs4 -/
def gilt382eNach (s : Sicht5b) (k : Fristkalender) (a : Art) (gemeinsamMit382b : Bool) (beginn : KalenderTag) (monate : Nat)
    (abschlussFestgesetzt : Bool) (verfahren : Option Hauptverfahren382e) (tag : KalenderTag) : Option Ausgang :=
  if verfahren.any (fun v => v.abschluss.any (fun ab => ab.val.toTag < v.eingeleitet.val.toTag)) then none else
  if tag.val.toTag < beginn.val.toTag || monate = 0 then none else
    let inDauer : Bool := tag.val.toTag ≤ ablauf382e beginn monate
    let nurDauer : Ausgang := if inDauer then .besteht else .ausgeschlossen
    some <| nach502 (.verfuegungsantrag beginn) <|
    match abschlussFestgesetzt, verfahren.filter (fun v => !v.abschluss.any (fun ab => ab.val.toTag < beginn.val.toTag)) with
    | true, some v =>
      let bis : Ausgang := match v.abschluss with
        | none => .besteht
        | some ab =>
          if tag.val.toTag < ab.val.toTag then .besteht
          else if tag.val.toTag = ab.val.toTag then .offen
          else if inDauer then .offen else .ausgeschlossen
      let hs : Wertung := match hauptsache382e a gemeinsamMit382b v.art with
        | .besteht => .ja
        | .ausgeschlossen => .nein
        | _ => .offen
      match Wertung.und ((letzterTag382eNach s k beginn monate).rechtzeitig v.eingeleitet.val.toTag) hs with
      | .ja => bis
      | .nein => nurDauer
      | .offen => beide5b bis nurDauer
    | _, _ => nurDauer

/-- **§ 382e (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p382e/abs3 -/
def gilt382e (k : Fristkalender) (a : Art) (gemeinsamMit382b : Bool) (beginn : KalenderTag) (monate : Nat)
    (abschlussFestgesetzt : Bool) (verfahren : Option Hauptverfahren382e) (tag : KalenderTag) : Option Ausgang :=
  (gilt382eNach .wortlaut k a gemeinsamMit382b beginn monate abschlussFestgesetzt verfahren tag).bind fun x =>
    (gilt382eNach .rechtsprechung k a gemeinsamMit382b beginn monate abschlussFestgesetzt verfahren tag).map (beide5b x)

/-- **§ 382e mit §§ 382b bis 382d (Verlängerung, je Sicht):** Ist die Befristung zu verlängern? Der **Wortlaut** sagt nichts. Nach der **Rechtsprechung**: auf Antrag, der innerhalb der Verfügungsfrist gestellt ist (7 Ob 157/07z), wenn der Zweck nicht erreicht wurde (OGH RS0005534, RS0005613); nicht, wenn die Klage verspätet oder beim unzuständigen Gericht eingebracht und zurückgewiesen wurde (RS0005534) oder die Voraussetzungen offenkundig weggefallen sind (RS0005613, Wertung). Beginn vor dem 1. Juli 2021 (§ 502 Abs 7): ohne oder mit altem Verlängerungsantrag ‚nicht geregelt‘; mit neuem `offen`, wo das geltende Recht etwas ergibt. Antrag vor dem Beginn oder Dauer null: none.
    * @key p382e/abs2/satz2 -/
def verlaengerung382e (s : Sicht5b) (k : Fristkalender) (beginn : KalenderTag) (monate : Nat) (antrag : Option KalenderTag)
    (zweckNichtErreicht voraussetzungenEntfallen : Wertung) (klageZurueckgewiesen : Bool) : Option Ausgang :=
  if monate = 0 || antrag.any (fun t => t.val.toTag < beginn.val.toTag) then none
  else
    let geltend : Ausgang := match s with
      | .wortlaut => .nichtGeregelt
      | .rechtsprechung => match antrag with
        | none => .ausgeschlossen
        | some t =>
          ausschlussUeber44
            (Wertung.oder (Wertung.ofBool klageZurueckgewiesen)
              (Wertung.oder voraussetzungenEntfallen
                (Wertung.nicht ((letzterTag382eNach .rechtsprechung k beginn monate).rechtzeitig t.val.toTag))))
            (folgeWenn zweckNichtErreicht)
    some (if nachStichtag502 beginn then geltend
      else if antrag.any nachStichtag502 && geltend ≠ .nichtGeregelt then .offen else .nichtGeregelt)

/-! ## Sätze -/

/-- **Grenze des § 502 Abs 7:** Dieselbe Lage mit Antrag vom 30. Juni 2021 ‚nicht geregelt‘ und vom 1. Juli 2021 Pflicht, bei § 382b, § 382c und (Befugnis) § 382d. Ohne Antrag bleibt § 382b ausgeschlossen, an welchem Tag auch gefragt wird. -/
theorem anordnung382bcd_stichtag :
    anordnung382b (kt 2021 6 30) ⟨⟨true, false, .nein⟩, .ja, .nein, .ja, true, .nein⟩ = .nichtGeregelt ∧
    anordnung382b (kt 2021 7 1) ⟨⟨true, false, .nein⟩, .ja, .nein, .ja, true, .nein⟩ = .besteht ∧
    anordnung382b (kt 2021 6 30) ⟨⟨true, false, .nein⟩, .ja, .nein, .ja, false, .nein⟩ = .ausgeschlossen ∧
    anordnung382c ⟨true, false, .nein⟩ .ja (some (kt 2021 6 30)) (fun _ => .nein) .kontakt = .nichtGeregelt ∧
    anordnung382c ⟨true, false, .nein⟩ .ja (some (kt 2021 7 1)) (fun _ => .nein) .kontakt = .besteht ∧
    anordnung382c ⟨true, false, .nein⟩ .ja (some (kt 2021 6 30)) (fun _ => .ja) .kontakt = .nichtGeregelt ∧
    anordnung382dNach .rechtsprechung .imRechtsstreit .streitig (some (kt 2021 6 30)) musterOhneGefahr381 .nein .ja (.benannt .annaeherung) = .nichtGeregelt ∧
    anordnung382dNach .rechtsprechung .imRechtsstreit .streitig (some (kt 2021 7 1)) musterOhneGefahr381 .nein .ja (.benannt .annaeherung) = .besteht ∧
    anordnung382dNach .rechtsprechung .imRechtsstreit .streitig (some (kt 2021 6 30)) musterOhneGefahr381 .nein .nein (.benannt .annaeherung) = .nichtGeregelt := by decide

/-- **§ 382b gegen `EO.Gewaltschutz.kann382b` (für alle Lagen, Antrag nach dem 30. Juni 2021):** Die Anordnung besteht genau bei ‚ja‘, ist offen genau bei ‚offen‘ und ausgeschlossen genau ohne Antrag. -/
theorem anordnung382b_wie_kann (t : KalenderTag) (l : Lage) (ht : nachStichtag502 t = true) :
    (anordnung382b t l = .besteht ↔ kann382b l = .ja) ∧ (anordnung382b t l = .offen ↔ kann382b l = .offen) ∧
    (anordnung382b t l = .ausgeschlossen ↔ l.antrag = false) := by
  unfold anordnung382b
  cases h : l.antrag
  · have e : kann382b l = .nein := by simp [kann382b, h, Wertung.und, Wertung.ofBool]
    simp [e]
  · simp only [ite_true, nach502, anwendbar502, ht]
    cases kann382b l <;> simp [folgeWenn]

/-- **§ 382c gegen `EO.Gewaltschutz.kann382c` (für alle Lagen und Mittel, Antrag nach dem 30. Juni 2021):** Gelten die Interessen der Lage für das Mittel, besteht die Anordnung genau bei ‚ja‘ und ist offen genau bei ‚offen‘. -/
theorem anordnung382c_wie_kann (t : KalenderTag) (l : Lage) (z : Ziffer382c) (ht : nachStichtag502 t = true) :
    (anordnung382c l.verhalten l.zusammentreffenUnzumutbar (if l.antrag then some t else none) (fun _ => l.schwerwiegendeInteressenGegenMittel) z = .besteht
      ↔ kann382c l = .ja) ∧
    (anordnung382c l.verhalten l.zusammentreffenUnzumutbar (if l.antrag then some t else none) (fun _ => l.schwerwiegendeInteressenGegenMittel) z = .offen
      ↔ kann382c l = .offen) := by
  have e : kann382c ⟨l.verhalten, .offen, l.zusammentreffenUnzumutbar, .offen, l.antrag, l.schwerwiegendeInteressenGegenMittel⟩ = kann382c l := rfl
  have hs : alterAntrag502 (some t) = false := by simp [alterAntrag502, anwendbar502, ht]
  have hn : alterAntrag502 none = false := rfl
  unfold anordnung382c verfuegung502
  cases ha : l.antrag
  · have n : kann382c l = .nein := by simp [kann382c, ha, Wertung.und, Wertung.ofBool]
    simp [n, hn]
  · have e' : kann382c ⟨l.verhalten, .offen, l.zusammentreffenUnzumutbar, .offen, true, l.schwerwiegendeInteressenGegenMittel⟩ = kann382c l := by
      rw [← ha]; rfl
    cases hi : l.schwerwiegendeInteressenGegenMittel
    · have n : kann382c l = .nein := by
        simp only [kann382c, ha, hi]
        cases l.verhalten.genuegt <;> cases l.zusammentreffenUnzumutbar <;> rfl
      simp [n, hs]
    · rw [hi] at e'
      simp only [ite_true, hs, Option.isNone_some, Option.isSome_some, Bool.false_eq_true, Bool.false_or, decide_eq_true_eq, reduceCtorEq, ite_false, e']
      cases kann382c l <;> simp [folgeWenn]
    · rw [hi] at e'
      simp only [ite_true, hs, Option.isNone_some, Option.isSome_some, Bool.false_eq_true, Bool.false_or, decide_eq_true_eq, reduceCtorEq, ite_false, e']
      cases kann382c l <;> simp [folgeWenn]

/-- **§ 382c Schlussteil (für alle Verhalten und Anträge):** Stehen dem Mittel schwerwiegende Interessen entgegen, ist es ausgeschlossen (außer bei einem Antrag bis 30. Juni 2021, § 502 Abs 7). -/
theorem anordnung382c_interessen (v : Verhalten) (u : Wertung) (a : Option KalenderTag) (i : Ziffer382c → Wertung) (z : Ziffer382c)
    (h : i z = .ja) (ha : alterAntrag502 a = false) : anordnung382c v u a i z = .ausgeschlossen := by
  simp [anordnung382c, verfuegung502, ha, h]

/-- Interessen, die nur dem Annäherungsverbot entgegenstehen (Muster für Beispiele). -/
def musterInteressen382c : Ziffer382c → Wertung
  | .annaeherung => .ja
  | _ => .nein

/-- **§ 382c (je Mittel, Beispiel):** Stehen nur dem Annäherungsverbot Interessen entgegen, sind Aufenthaltsverbot und Kontaktverbot anzuordnen. Ohne Antrag keines; ohne Verhalten sagt § 382c nichts; bei offener Unzumutbarkeit offen. -/
theorem anordnung382c_je_mittel_beispiel :
    anordnung382c ⟨false, true, .offen⟩ .ja (some (kt 2026 3 2)) musterInteressen382c .aufenthalt = .besteht ∧
    anordnung382c ⟨false, true, .offen⟩ .ja (some (kt 2026 3 2)) musterInteressen382c .kontakt = .besteht ∧
    anordnung382c ⟨false, true, .offen⟩ .ja (some (kt 2026 3 2)) musterInteressen382c .annaeherung = .ausgeschlossen ∧
    anordnung382c ⟨false, true, .offen⟩ .ja none musterInteressen382c .kontakt = .ausgeschlossen ∧
    anordnung382c ⟨false, false, .nein⟩ .ja (some (kt 2026 3 2)) musterInteressen382c .kontakt = .nichtGeregelt ∧
    anordnung382c ⟨false, true, .offen⟩ .offen (some (kt 2026 3 2)) musterInteressen382c .kontakt = .offen ∧
    anordnung382c ⟨false, true, .offen⟩ .nein (some (kt 2026 3 2)) musterInteressen382c .kontakt = .nichtGeregelt := by decide

/-- **§ 382b (Beispiele):** Angriff, Unzumutbarkeit und Wohnbedürfnis: anzuordnen; ohne Antrag nicht; ohne Wohnbedürfnis oder ohne Unzumutbarkeit sagt § 382b nichts; offene Erheblichkeit der psychischen Beeinträchtigung: offen. -/
theorem anordnung382b_beispiele :
    anordnung382b (kt 2026 3 2) ⟨⟨true, false, .nein⟩, .ja, .nein, .ja, true, .nein⟩ = .besteht ∧
    anordnung382b (kt 2026 3 2) ⟨⟨true, false, .nein⟩, .ja, .nein, .ja, false, .nein⟩ = .ausgeschlossen ∧
    anordnung382b (kt 2026 3 2) ⟨⟨true, false, .nein⟩, .ja, .nein, .nein, true, .nein⟩ = .nichtGeregelt ∧
    anordnung382b (kt 2026 3 2) ⟨⟨true, false, .nein⟩, .nein, .nein, .ja, true, .nein⟩ = .nichtGeregelt ∧
    anordnung382b (kt 2026 3 2) ⟨⟨false, false, .offen⟩, .ja, .nein, .ja, true, .nein⟩ = .offen := by decide

/-- **§ 382c (Genehmigung, Sichten):** Der Wortlaut schweigt; nach der Rechtsprechung ist keine nötig. -/
theorem genehmigung382c_sichten :
    genehmigung382cNach .wortlaut = .nichtGeregelt ∧ genehmigung382cNach .rechtsprechung = .ausgeschlossen := by decide

/-- **§ 382d (Anspruch, Beispiele):** Erfolgt oder drohend und rechtswidrig: ja; ohne Eingriff nein; rechtmäßig nein; Rechtswidrigkeit offen: offen. -/
theorem anspruch382d_beispiele :
    anspruch382d .erfolgt .ja = .ja ∧ anspruch382d .drohend .ja = .ja ∧ anspruch382d .keiner .ja = .nein ∧
    anspruch382d .drohend .nein = .nein ∧ anspruch382d .erfolgt .offen = .offen := by decide

/-- **§ 382d (Mittel, für alle acht):** Jedes genannte Mittel ist zulässig. -/
theorem mittel382d_benannt (m : Mittel382d) : mittel382d (.benannt m) = .besteht := rfl

/-- **§ 382d (andere Mittel, Beispiele):** Ein anderes Mittel ist zulässig, wenn es zweckgerecht ist; sonst sagt § 382d nichts. -/
theorem mittel382d_andere_beispiel :
    mittel382d (.anderes .ja) = .besteht ∧ mittel382d (.anderes .nein) = .nichtGeregelt ∧ mittel382d (.anderes .offen) = .offen := by decide

/-- **§ 382d mit RS0121886 (für alle Sichten, Anträge, Gefahren und Mittel):** Ohne Anspruch auf Unterlassung ist jedes Mittel ausgeschlossen (außer bei einem Antrag bis 30. Juni 2021, § 502 Abs 7). -/
theorem anordnung382d_ohne_anspruch (s : Sicht5b) (z : Zeitpunkt378) (v : Verfahren378a) (antrag : Option KalenderTag) (g : Gefahr381)
    (vg : Wertung) (w : Wahl382d) (ha : alterAntrag502 antrag = false) :
    anordnung382dNach s z v antrag g vg .nein w = .ausgeschlossen := by
  simp [anordnung382dNach, verfuegung502, ha, Wertung.nicht, ausschlussUeber44]

/-- **§ 382d mit § 381 Z 2 (OGH RS0121887, für alle Gefahren und Vorgriffe):** Nach der Rechtsprechung kommt es für die Privatsphäre auf die vorgebrachte Gefahr und auf einen Vorgriff nicht an. -/
theorem anordnung382d_gefahr_unerheblich (z : Zeitpunkt378) (v : Verfahren378a) (antrag : Option KalenderTag) (g g' : Gefahr381)
    (vg vg' a : Wertung) (w : Wahl382d) :
    anordnung382dNach .rechtsprechung z v antrag g vg a w = anordnung382dNach .rechtsprechung z v antrag g' vg' a w := by
  have f (x : Wertung) : Wertung.oder .ja x = .ja := by cases x <;> rfl
  have e (g : Gefahr381) (vg : Wertung) : anderer381Nach .rechtsprechung .privatsphaere g vg = .besteht := by
    simp [anderer381Nach, f]
  simp only [anordnung382dNach, e]

/-- **§ 382d (Beispiele):** Auf Antrag während des Rechtsstreits mit Anspruch: ein genanntes Mittel besteht, sobald die Rechtsprechung die Gefahr als erfüllt ansieht; nach dem Wortlaut ohne vorgebrachte Gefahr ‚nicht geregelt‘. Ohne Antrag nicht, außer im Außerstreitverfahren von Amts wegen. Ein nicht zweckgerechtes anderes Mittel: nicht geregelt. -/
theorem anordnung382d_beispiele :
    anordnung382dNach .rechtsprechung .imRechtsstreit .streitig (some (kt 2026 3 2)) musterOhneGefahr381 .nein .ja (.benannt .annaeherung) = .besteht ∧
    anordnung382dNach .wortlaut .imRechtsstreit .streitig (some (kt 2026 3 2)) musterOhneGefahr381 .nein .ja (.benannt .annaeherung) = .nichtGeregelt ∧
    anordnung382dNach .rechtsprechung .imRechtsstreit .streitig none musterOhneGefahr381 .nein .ja (.benannt .annaeherung) = .ausgeschlossen ∧
    anordnung382dNach .rechtsprechung .imRechtsstreit .ausserStreitAmtswegig none musterOhneGefahr381 .nein .ja (.benannt .annaeherung) = .besteht ∧
    anordnung382dNach .rechtsprechung .imRechtsstreit .streitig (some (kt 2026 3 2)) musterOhneGefahr381 .nein .ja (.anderes .nein) = .nichtGeregelt ∧
    anordnung382dNach .rechtsprechung .imRechtsstreit .streitig (some (kt 2026 3 2)) musterOhneGefahr381 .nein .offen (.benannt .annaeherung) = .offen := by decide

/-- **§ 382e Abs 1 und 2 gegen `EO.Gewaltschutz.dauerZulaessig` (für alle Arten und Monate):** Ohne Verlängerung besteht die Befugnis genau dann, wenn das ältere Modul die Dauer zulässt. -/
theorem dauer382e_wie_alt (a : Art) (m : Nat) (h : m ≠ 0) :
    dauer382e a false m = some .besteht ↔ dauerZulaessig a m = true := by
  simp [dauer382e, h, dauerZulaessig]

/-- **§ 382e Abs 1 und 2 (Grenzen):** Sechs Monate bei § 382b, nicht sieben; ein Jahr bei §§ 382c und 382d, nicht dreizehn Monate; nach Zuwiderhandeln bei § 382c ein Jahr, bei § 382b nichts geregelt; Dauer null unmöglich. -/
theorem dauer382e_grenzen :
    dauer382e .wohnung false 6 = some .besteht ∧ dauer382e .wohnung false 7 = some .ausgeschlossen ∧
    dauer382e .allgemein false 12 = some .besteht ∧ dauer382e .allgemein false 13 = some .ausgeschlossen ∧
    dauer382e .privatsphaere false 12 = some .besteht ∧ dauer382e .privatsphaere false 13 = some .ausgeschlossen ∧
    dauer382e .allgemein true 12 = some .besteht ∧ dauer382e .allgemein true 13 = some .ausgeschlossen ∧
    dauer382e .privatsphaere true 13 = some .ausgeschlossen ∧
    dauer382e .wohnung true 6 = some .nichtGeregelt ∧ dauer382e .wohnung false 0 = none := by decide

/-- **§ 382e Abs 4 (Beispiele):** Scheidung ist bei § 382b Hauptsache, ein anderes Verfahren nicht; bei § 382c nur gemeinsam mit § 382b. -/
theorem hauptsache382e_beispiele :
    hauptsache382e .wohnung false .scheidung = .besteht ∧ hauptsache382e .wohnung false .sonstiges = .ausgeschlossen ∧
    hauptsache382e .allgemein true .aufteilung = .besteht ∧ hauptsache382e .allgemein true .sonstiges = .ausgeschlossen ∧
    hauptsache382e .allgemein false .scheidung = .nichtGeregelt ∧ hauptsache382e .privatsphaere true .scheidung = .nichtGeregelt := by decide

/-- **7 Ob 157/07z (Fristrechnung):** Die Verfügung aus 2006 und der Verlängerungsantrag aus 2007 fielen unter die frühere Fassung (heute § 382e; § 502 Abs 7), nicht unter § 382e geltender Fassung. Übertragen ist nur die Rechnung mit denselben Tagen: Drei Monate ab 4. 12. 2006 enden am Sonntag, 4. 3. 2007. Der Verlängerungsantrag am Montag, 5. 3., ist nach dem Wortlaut verspätet, nach der Rechtsprechung rechtzeitig; am 6. 3. nach beiden verspätet. -/
theorem laeuft382e_7ob157 :
    laeuft382eNach .wortlaut argKalender (kt 2006 12 4) 3 (kt 2007 3 4) = some .ja ∧
    laeuft382eNach .wortlaut argKalender (kt 2006 12 4) 3 (kt 2007 3 5) = some .nein ∧
    laeuft382eNach .rechtsprechung argKalender (kt 2006 12 4) 3 (kt 2007 3 5) = some .ja ∧
    laeuft382eNach .rechtsprechung argKalender (kt 2006 12 4) 3 (kt 2007 3 6) = some .nein := by decide +kernel

/-- **§ 382e (Monatsende):** Sechs Monate ab 31. 8. 2026 enden am Sonntag, 28. 2. 2027; nach dem Wortlaut ist der 1. 3. nicht mehr erfasst, nach der Rechtsprechung schon; der Tag vor dem Beginn und die Dauer null sind unmöglich. -/
theorem laeuft382e_monatsende :
    laeuft382eNach .wortlaut argKalender (kt 2026 8 31) 6 (kt 2027 2 28) = some .ja ∧
    laeuft382eNach .wortlaut argKalender (kt 2026 8 31) 6 (kt 2027 3 1) = some .nein ∧
    laeuft382eNach .rechtsprechung argKalender (kt 2026 8 31) 6 (kt 2027 3 1) = some .ja ∧
    laeuft382eNach .rechtsprechung argKalender (kt 2026 8 31) 6 (kt 2027 3 2) = some .nein ∧
    laeuft382eNach .wortlaut argKalender (kt 2026 8 31) 6 (kt 2026 8 31) = some .ja ∧
    laeuft382eNach .wortlaut argKalender (kt 2026 8 31) 6 (kt 2026 8 30) = none ∧
    laeuft382eNach .wortlaut argKalender (kt 2026 8 31) 0 (kt 2026 8 31) = none := by decide +kernel

/-- **§ 382e (Karfreitag):** Sechs Monate ab 26. 9. 2026 enden am Karfreitag, 26. 3. 2027. Nach der Rechtsprechung ist offen, ob § 903 ABGB mit Art 5 (Karfreitag offen) oder § 126 Abs 2 ZPO verschiebt: am 26. 3. noch erfasst, am Dienstag, 30. 3., offen, am 31. 3. nicht mehr. -/
theorem laeuft382e_karfreitag :
    laeuft382eNach .rechtsprechung argKalender (kt 2026 9 26) 6 (kt 2027 3 26) = some .ja ∧
    laeuft382eNach .rechtsprechung argKalender (kt 2026 9 26) 6 (kt 2027 3 29) = some .offen ∧
    laeuft382eNach .rechtsprechung argKalender (kt 2026 9 26) 6 (kt 2027 3 30) = some .offen ∧
    laeuft382eNach .rechtsprechung argKalender (kt 2026 9 26) 6 (kt 2027 3 31) = some .nein ∧
    laeuft382eNach .rechtsprechung (argKalender .nein) (kt 2026 9 26) 6 (kt 2027 3 29) = some .offen := by decide +kernel

/-- Die Verschiebung geht nie zurück.
    * Keine Stelle des Gesetzes; Baustein. -/
theorem le_verschiebeP382e (fr : Nat → Bool) (n t : Nat) : t ≤ verschiebeP fr n t := by
  induction n generalizing t with
  | zero => simp [verschiebeP]
  | succ n ih =>
    simp only [verschiebeP]
    split
    · exact Nat.le_trans (Nat.le_succ t) (ih (t + 1))
    · exact Nat.le_refl t

/-- Kein Fristende einer Regel liegt vor dem rechnerischen Ende.
    * Keine Stelle des Gesetzes; Baustein. -/
theorem le_ende_frueh382e (r : Regel) (k : Fristkalender) (t : Nat) : t ≤ (r.ende k t).frueh := by
  unfold Regel.ende
  have h (b : Bool) : t ≤ r.verschiebe k b t := le_verschiebeP382e _ _ _
  split
  · exact h true
  · exact h false
  · unfold Ende.aus
    split
    · exact h false
    · exact h false

/-- **§ 382e mit 7 Ob 157/07z (für alle Kalender, Beginne, Dauern und Tage):** Ist eine Handlung nach dem Wortlaut noch innerhalb der Befristung, ist sie es nach der Rechtsprechung auch: Die Verschiebung verlängert nur. -/
theorem laeuft382e_rs_verlaengert_nur (k : Fristkalender) (b t : KalenderTag) (m : Nat)
    (h : laeuft382eNach .wortlaut k b m t = some .ja) : laeuft382eNach .rechtsprechung k b m t = some .ja := by
  unfold laeuft382eNach at h ⊢
  split
  · next g => simp [g] at h
  · next g =>
    simp only [g, Bool.false_eq_true, ite_false, letzterTag382eNach, Ende.rechtzeitig, Option.some.injEq] at h
    have hz : t.val.toTag ≤ ablauf382e b m := by
      unfold Wertung.ofBool at h
      split at h
      · next hd => exact of_decide_eq_true hd
      · cases h
    have hf : ablauf382e b m ≤ min (Regel.zpo126.ende k (ablauf382e b m)).frueh (Regel.art5.ende k (ablauf382e b m)).frueh :=
      Nat.le_min.2 ⟨le_ende_frueh382e _ _ _, le_ende_frueh382e _ _ _⟩
    have hx := Nat.le_trans hz hf
    simp only [letzterTag382eNach, ende7ob157, Ende.aus, Option.some.injEq]
    split <;> simp [Ende.rechtzeitig, Wertung.ofBool, hx]

/-- Ein Scheidungsverfahren, eingeleitet am 1. 3. 2026, offen (Muster für Beispiele). -/
def musterScheidung382e : Hauptverfahren382e := ⟨.scheidung, kt 2026 3 1, none⟩

/-- **§ 382e Abs 3 (Beispiele):** Sechs Monate ab 1. 2. 2026 enden am Samstag, 1. 8. 2026. Ohne Festsetzung endet die Verfügung dort. Mit Festsetzung und rechtzeitig eingeleiteter Scheidung gilt sie nach Ablauf weiter; nach dem Abschluss nicht mehr; am Tag des Abschlusses offen. Ein nach Ablauf eingeleitetes Verfahren zählt nicht. Endet das Verfahren vor der Dauer, ist es offen; war es schon vor dem Beginn der Verfügung abgeschlossen, zählt nur die Dauer. -/
theorem gilt382eNach_beispiele :
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 false (some musterScheidung382e) (kt 2026 9 1) = some .ausgeschlossen ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some musterScheidung382e) (kt 2026 9 1) = some .besteht ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true none (kt 2026 9 1) = some .ausgeschlossen ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with eingeleitet := kt 2026 8 2 }) (kt 2026 9 1) = some .ausgeschlossen ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with art := .sonstiges }) (kt 2026 9 1) = some .ausgeschlossen ∧
    gilt382eNach .wortlaut argKalender .allgemein false (kt 2026 2 1) 6 true (some musterScheidung382e) (kt 2026 9 1) = some .offen ∧
    gilt382eNach .wortlaut argKalender .allgemein true (kt 2026 2 1) 6 true (some musterScheidung382e) (kt 2026 9 1) = some .besteht ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with abschluss := some (kt 2026 9 1) }) (kt 2026 8 31) = some .besteht ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with abschluss := some (kt 2026 9 1) }) (kt 2026 9 1) = some .offen ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with abschluss := some (kt 2026 9 1) }) (kt 2026 9 2) = some .ausgeschlossen ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with abschluss := some (kt 2026 5 1) }) (kt 2026 6 1) = some .offen ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with abschluss := some (kt 2026 2 28) }) (kt 2026 6 1) = none ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with abschluss := some (kt 2026 3 1) }) (kt 2026 9 1) = some .ausgeschlossen ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some ⟨.scheidung, kt 2025 5 1, some (kt 2026 1 31)⟩) (kt 2026 6 1) = some .besteht ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some ⟨.scheidung, kt 2025 5 1, some (kt 2026 2 1)⟩) (kt 2026 6 1) = some .offen := by decide +kernel

/-- **§ 382e (für alle Sichten, Kalender, Arten, Dauern und Beginne ab 1. Juli 2021):** Ohne ein Verfahren in der Hauptsache gilt das Verbot nach dem rechnerischen letzten Tag nicht mehr, gleich ob dieser auf einen freien Tag fällt. -/
theorem gilt382e_nach_ende (s : Sicht5b) (k : Fristkalender) (a : Art) (g f : Bool) (b t : KalenderTag) (m : Nat)
    (hs : nachStichtag502 b = true) (hm : m ≠ 0) (hb : b.val.toTag ≤ t.val.toTag) (h : ablauf382e b m < t.val.toTag) :
    gilt382eNach s k a g b m f none t = some .ausgeschlossen := by
  cases f <;> simp [gilt382eNach, nach502, anwendbar502, hs, hm, Nat.not_lt.2 hb, Nat.not_le.2 h]

/-- **§ 382e mit 7 Ob 157/07z (Sichten):** Sechs Monate ab 1. 2. 2026 enden am Samstag, 1. 8.; ab Sonntag, 2. 8., gilt das Verbot in beiden Sichten nicht mehr, obwohl ein Verlängerungsantrag am Montag, 3. 8., nach der Rechtsprechung noch rechtzeitig ist. Ein am Montag, 3. 8., eingeleitetes Verfahren zählt nach dem Wortlaut nicht, nach der Rechtsprechung schon. -/
theorem gilt382e_sichten :
    gilt382e argKalender .wohnung false (kt 2026 2 1) 6 false none (kt 2026 8 1) = some .besteht ∧
    gilt382eNach .rechtsprechung argKalender .wohnung false (kt 2026 2 1) 6 false none (kt 2026 8 3) = some .ausgeschlossen ∧
    laeuft382eNach .rechtsprechung argKalender (kt 2026 2 1) 6 (kt 2026 8 3) = some .ja ∧
    gilt382e argKalender .wohnung false (kt 2026 2 1) 6 false none (kt 2026 8 2) = some .ausgeschlossen ∧
    gilt382e argKalender .wohnung false (kt 2026 2 1) 6 false none (kt 2026 8 3) = some .ausgeschlossen ∧
    gilt382eNach .wortlaut argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with eingeleitet := kt 2026 8 3 }) (kt 2026 9 1) = some .ausgeschlossen ∧
    gilt382eNach .rechtsprechung argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with eingeleitet := kt 2026 8 3 }) (kt 2026 9 1) = some .besteht ∧
    gilt382e argKalender .wohnung false (kt 2026 2 1) 6 true (some { musterScheidung382e with eingeleitet := kt 2026 8 3 }) (kt 2026 9 1) = some .offen ∧
    gilt382e argKalender .wohnung false (kt 2026 2 1) 6 true (some musterScheidung382e) (kt 2026 1 31) = none ∧
    gilt382e argKalender .allgemein true (kt 2026 2 1) 6 true (some musterScheidung382e) (kt 2026 9 1) = some .besteht := by decide +kernel

/-- **§ 382e (Verlängerung, Beispiele):** Sechs Monate ab 1. 2. 2026 enden am Samstag, 1. 8. 2026; der Antrag ist bis Montag, 3. 8., rechtzeitig. Nach der Rechtsprechung auf rechtzeitigen Antrag, wenn der Zweck nicht erreicht ist; ohne Antrag, mit verspätetem Antrag, bei zurückgewiesener Klage oder weggefallenen Voraussetzungen nicht; bei erreichtem Zweck nichts geregelt. Der Wortlaut schweigt. -/
theorem verlaengerung382e_beispiele :
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 8 3)) .ja .nein false = some .besteht ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 8 4)) .ja .nein false = some .ausgeschlossen ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 none .ja .nein false = some .ausgeschlossen ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 7 1)) .ja .nein true = some .ausgeschlossen ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 7 1)) .ja .ja false = some .ausgeschlossen ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 7 1)) .nein .nein false = some .nichtGeregelt ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 7 1)) .offen .nein false = some .offen ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 7 1)) .ja .offen false = some .offen ∧
    verlaengerung382e .wortlaut argKalender (kt 2026 2 1) 6 (some (kt 2026 7 1)) .ja .nein false = some .nichtGeregelt ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 1 31)) .ja .nein false = none ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 0 none .ja .nein false = none ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2026 2 1) 6 (some (kt 2026 2 1)) .ja .nein false = some .besteht := by decide +kernel

/-- **Grenze des § 502 Abs 7 bei § 382e:** Verfügung mit Beginn am 30. Juni 2021, also auf alten Antrag: Dauer und Verlängerung ‚nicht geregelt‘; mit Verlängerungsantrag vom 1. Juli 2021 `offen`, im Wortlaut weiter ‚nicht geregelt‘. Beginn am 1. Juli 2021: geltendes Recht. -/
theorem verlaengerung382e_stichtag :
    gilt382eNach .rechtsprechung argKalender .wohnung false (kt 2021 6 30) 6 false none (kt 2021 7 5) = some .nichtGeregelt ∧
    gilt382eNach .rechtsprechung argKalender .wohnung false (kt 2021 7 1) 6 false none (kt 2021 7 5) = some .besteht ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2021 6 30) 6 none .ja .nein false = some .nichtGeregelt ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2021 6 30) 6 (some (kt 2021 6 30)) .ja .nein false = some .nichtGeregelt ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2021 6 30) 6 (some (kt 2021 7 1)) .ja .nein false = some .offen ∧
    verlaengerung382e .wortlaut argKalender (kt 2021 6 30) 6 (some (kt 2021 7 1)) .ja .nein false = some .nichtGeregelt ∧
    verlaengerung382e .rechtsprechung argKalender (kt 2021 7 1) 6 (some (kt 2021 7 5)) .ja .nein false = some .besteht := by decide +kernel

end AustrianLawLean.EO.Gewaltschutz382b
