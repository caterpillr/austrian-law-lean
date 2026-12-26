import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Gesellschafter
import AustrianLawLean.GmbHG.GesellschafterGeschaeftsfuehrer
import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.IO.InsolvenzGmbH
import AustrianLawLean.URG.Reorganisation
import AustrianLawLean.FlexKapGG.Anteile
import AustrianLawLean.Faelle.Insolvenzantrag

/-!
# Gesellschafterbeschlüsse und Generalversammlung (§§ 34 bis 39 GmbHG)

Wo und wie die Gesellschafter beschließen (§ 34), welche Gegenstände ihrer Beschlussfassung unterliegen (§ 35), Ort, Einberufung und Pflicht zur Einberufung (§ 36), die Einberufung auf Verlangen einer Minderheit (§ 37), Form, Frist und Ankündigung (§ 38) sowie Mehrheit, Stimmen und Stimmrecht (§ 39). Die Fristen rechnen über `Grundlagen.Fristende` mit offenem Rahmen. Abgeglichen wird mit `GmbHG.Gesellschafter`, `GmbHG.GesellschafterGeschaeftsfuehrer`, `IO.InsolvenzGmbH`, `FlexKapGG.Anteile` und dem Fall 5.5 (`Faelle.Insolvenzantrag`); deren Bausteine (`Gesellschafter.Mehrheit`, `Gesellschafter.angenommen`, `Haftung25.rechtzeitig28a`, `URG.Reorganisation.vermutungReorganisationsbedarf`) werden wiederverwendet.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 34 (`NOR12023033`), § 35 (`NOR12038609`), § 36 (`NOR40152069`), § 37 (`NOR12023036`), § 38 (`NOR12023037`), § 39 (`NOR12040500`).

Zitate:
* **§ 34 GmbHG:**
  * § 34 Abs 1: „Die durch das Gesetz oder den Gesellschaftsvertrag den Gesellschaftern vorbehaltenen Beschlüsse werden in der Generalversammlung gefaßt, es sei denn, daß sämtliche Gesellschafter sich im einzelnen Falle schriftlich mit der zu treffenden Bestimmung oder doch mit der Abstimmung im schriftlichen Wege einverstanden erklären.“
  * § 34 Abs 2: „Bei der Abstimmung im schriftlichen Wege wird die nach dem Gesetze oder dem Gesellschaftsvertrage zu einer Beschlußfassung der Generalversammlung erforderliche Mehrheit nicht nach der Zahl der abgegebenen, sondern nach der Gesamtzahl der allen Gesellschaftern zustehenden Stimmen berechnet.“
* **§ 35 GmbHG:**
  * § 35 Abs 1 Satz 1: „Der Beschlußfassung der Gesellschafter unterliegen nebst den in diesem Gesetze an anderen Stellen bezeichneten Gegenständen:“
  * § 35 Abs 1 Z 1: „die Prüfung und Feststellung des Jahresabschlusses, die Verteilung des Bilanzgewinns, falls letzterer im Gesellschaftsvertrag einer besonderen Beschlußfassung von Jahr zu Jahr vorbehalten ist, und die Entlastung der Geschäftsführer sowie des etwa bestehenden Aufsichtsrats; diese Beschlüsse sind in den ersten acht Monaten jedes Geschäftsjahrs für das abgelaufene Geschäftsjahr zu fassen;“
  * § 35 Abs 1 Z 2: „die Einforderung von Einzahlungen auf die Stammeinlagen;“
  * § 35 Abs 1 Z 3: „die Rückzahlung von Nachschüssen;“
  * § 35 Abs 1 Z 4: „die Entscheidung, ob Prokura oder Handelsvollmacht zum gesamten Geschäftsbetriebe erteilt werden darf;“
  * § 35 Abs 1 Z 5: „die Maßregeln zur Prüfung und Überwachung der Geschäftsführung;“
  * § 35 Abs 1 Z 6: „die Geltendmachung der Ersatzansprüche, die der Gesellschaft aus der Errichtung oder Geschäftsführung gegen die Geschäftsführer, deren Stellvertreter oder den Aufsichtsrat zustehen, sowie die Bestellung eines Vertreters zur Prozeßführung, wenn die Gesellschaft weder durch die Geschäftsführer noch durch den Aufsichtsrat vertreten werden kann;“
  * § 35 Abs 1 Z 7 Satz 1: „der Abschluß von Verträgen, durch welche die Gesellschaft vorhandene oder herzustellende, dauernd zu ihrem Geschäftsbetriebe bestimmte Anlagen oder unbewegliche Gegenstände für eine den Betrag des fünften Teiles des Stammkapitals übersteigende Vergütung erwerben soll, sowie die Abänderung solcher Verträge zu Lasten der Gesellschaft, sofern es sich nicht um den Erwerb von Liegenschaften im Wege der Zwangsversteigerung handelt.“
  * § 35 Abs 1 Z 7 Satz 2: „Dieser Beschluß kann nur mit einer Mehrheit von drei Vierteilen der abgegebenen Stimmen gefaßt werden.“
  * § 35 Abs 2 Satz 1: „Die Gegenstände, die der Beschlußfassung durch die Gesellschafter unterliegen sollen, können im Gesellschaftsvertrag vermehrt oder verringert werden.“
  * § 35 Abs 2 Satz 2: „Jedoch muß über die in Abs. 1 Z 1, 3 und 6 bezeichneten Gegenstände immer, über den in Abs. 1 Z 7 bezeichneten Gegenstand jedenfalls in den ersten zwei Jahren nach der Eintragung der Gesellschaft ein Beschluß der Gesellschafter eingeholt werden.“
* **§ 36 GmbHG:**
  * § 36 Abs 1 Satz 1: „Die Versammlung hat am Sitz der Gesellschaft stattzufinden, wenn im Gesellschaftsvertrag nichts anderes bestimmt ist.“
  * § 36 Abs 1 Satz 2: „Sie wird durch die Geschäftsführer einberufen, soweit nicht nach dem Gesetz oder dem Gesellschaftsvertrag auch andere Personen dazu befugt sind.“
  * § 36 Abs 2 Satz 1: „Die Versammlung ist, soweit nicht eine Beschlussfassung außerhalb derselben zulässig ist, mindestens jährlich einmal und außer den im Gesetz oder im Gesellschaftsvertrag ausdrücklich bestimmten Fällen immer dann einzuberufen, wenn es das Interesse der Gesellschaft erfordert.“
  * § 36 Abs 2 Satz 2: „Dies hat insbesondere ohne Verzug dann zu geschehen wenn sich ergibt, dass die Hälfte des Stammkapitals verloren gegangen ist oder die Eigenmittelquote (§ 23 URG) weniger als acht vom Hundert und die fiktive Schuldentilgungsdauer (§ 24 URG) mehr als 15 Jahre beträgt.“
  * § 36 Abs 2 Satz 3: „In diesen Fällen haben die Geschäftsführer die von der Versammlung gefassten Beschlüsse dem Firmenbuchgericht mitzuteilen.“
* **§ 37 GmbHG:**
  * § 37 Abs 1: „Die Versammlung muß auch dann ohne Verzug berufen werden, wenn Gesellschafter, deren Stammeinlagen den zehnten Teil oder den im Gesellschaftsvertrage hiefür bestimmten geringeren Teil des Stammkapitals erreichen, die Berufung schriftlich unter Angabe des Zweckes verlangen.“
  * § 37 Abs 2 Satz 1: „Wird dem Verlangen von den zur Berufung der Versammlung befugten Organen nicht innerhalb vierzehn Tagen nach der Aufforderung entsprochen oder sind solche Organe nicht vorhanden, so können die Berechtigten unter Mitteilung des Sachverhaltes die Berufung selbst bewirken.“
  * § 37 Abs 2 Satz 2: „Die Versammlung beschließt in diesem Falle darüber, ob die mit der Einberufung verbundenen Kosten von der Gesellschaft zu tragen sind.“
* **§ 38 GmbHG:**
  * § 38 Abs 1 Satz 1: „Die Berufung der Versammlung ist in der durch den Gesellschaftsvertrag bestimmten Form zu veröffentlichen, in Ermanglung einer solchen Festsetzung den einzelnen Gesellschaftern mittels rekommandierten Schreibens bekanntzugeben.“
  * § 38 Abs 1 Satz 2: „Zwischen dem Tage der letzten Verlautbarung oder der Aufgabe der Sendung zur Post und dem Tage der Versammlung muß mindestens der Zeitraum von sieben Tagen liegen.“
  * § 38 Abs 2 Satz 1: „Der Zweck der Versammlung (Tagesordnung) ist bei der Berufung möglichst bestimmt zu bezeichnen.“
  * § 38 Abs 2 Satz 2: „Bei beabsichtigten Änderungen des Gesellschaftsvertrages ist deren wesentlicher Inhalt anzugeben.“
  * § 38 Abs 3: „Gesellschafter, deren Stammeinlagen den zehnten Teil oder den im Gesellschaftsvertrage hiefür bestimmten geringeren Teil des Stammkapitals erreichen, haben das Recht, in einer von ihnen unterzeichneten Eingabe unter Anführung der Gründe zu verlangen, daß Gegenstände in die kundzumachende Tagesordnung der nächsten Generalversammlung aufgenommen werden, wenn sie dieses Begehren spätestens am dritten Tage nach dem im Absatze 1 bezeichneten Zeitpunkte geltend machen.“
  * § 38 Abs 4 Satz 1: „Ist die Versammlung nicht ordnungsgemäß berufen oder ein Gegenstand zur Beschlußfassung gestellt, dessen Verhandlung nicht wenigstens drei Tage vor der Versammlung in der für die Berufung vorgeschriebenen Weise angekündigt wurde, so können Beschlüsse nur gefaßt werden, wenn sämtliche Gesellschafter anwesend oder vertreten sind.“
  * § 38 Abs 4 Satz 2: „Diese Voraussetzungen sind jedoch nicht erforderlich für den in einer Versammlung beantragten Beschluß auf Berufung einer neuerlichen Versammlung.“
  * § 38 Abs 5: „Zur Stellung von Anträgen und zu Verhandlungen ohne Beschlußfassung bedarf es der Ankündigung nicht.“
  * § 38 Abs 6: „Zur Beschlußfähigkeit der Versammlung ist, insofern das Gesetz oder der Gesellschaftsvertrag nichts anderes bestimmt, erforderlich, daß wenigstens der zehnte Teil des Stammkapitals vertreten ist.“
  * § 38 Abs 7: „Im Falle der Beschlußunfähigkeit einer Versammlung ist unter Hinweis auf deren Beschlußunfähigkeit eine zweite Versammlung zu berufen, die auf die Verhandlung der Gegenstände der früheren Versammlung beschränkt und, wenn der Gesellschaftsvertrag nichts anderes bestimmt, ohne Rücksicht auf die Höhe des vertretenen Stammkapitals beschlußfähig ist.“
* **§ 39 GmbHG:**
  * § 39 Abs 1: „Die Beschlußfassung der Gesellschafter erfolgt, soweit das Gesetz oder der Gesellschaftsvertrag nichts anderes bestimmt, durch einfache Mehrheit der abgegebenen Stimmen.“
  * § 39 Abs 2 Satz 1: „Je zehn Euro einer übernommenen Stammeinlage gewähren eine Stimme, wobei Bruchteile unter zehn Euro nicht gezählt werden.“
  * § 39 Abs 2 Satz 2: „Im Gesellschaftsvertrage können andere Bestimmungen getroffen werden; jedem Gesellschafter muß aber mindestens eine Stimme zustehen.“
  * § 39 Abs 3 Satz 1: „Die Ausübung des Stimmrechtes durch einen Bevollmächtigten ist zulässig.“
  * § 39 Abs 3 Satz 2: „Doch bedarf es hiezu einer schriftlichen, auf die Ausübung dieses Rechtes lautenden Vollmacht.“
  * § 39 Abs 3 Satz 3: „Die gesetzlichen und statutarischen Vertreter nicht handlungsfähiger und juristischer Personen müssen zur Ausübung des Stimmrechtes zugelassen werden und bedürfen hiezu keiner Vollmacht.“
  * § 39 Abs 4 Satz 1: „Wer durch die Beschlußfassung von einer Verpflichtung befreit, oder wem ein Vorteil zugewendet werden soll, hat hiebei weder im eigenen noch im fremden Namen das Stimmrecht.“
  * § 39 Abs 4 Satz 2: „Das Gleiche gilt von der Beschlußfassung, welche die Vornahme eines Rechtsgeschäftes mit einem Gesellschafter oder die Einleitung oder Erledigung eines Rechtsstreites zwischen ihm und der Gesellschaft betrifft.“
  * § 39 Abs 5: „Wenn ein Gesellschafter selbst zum Geschäftsführer oder Aufsichtsrat oder Liquidator bestellt oder als solcher abberufen werden soll, so ist er bei der Beschlußfassung in der Ausübung seines Stimmrechtes nicht beschränkt.“


## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 34 (17 Treffer), § 35 (45 Treffer), § 36 (8 Treffer), § 37 (2 Treffer), § 38 (25 Treffer), § 39 (62 Treffer). Bei §§ 34, 35, 38 und 39 sind nur die ersten zehn Treffer gelesen, bei §§ 36 und 37 alle. RS0059949 (§§ 34 und 35), RS0106227 und RS0113250 (§§ 34 und 39) sowie RS0059692 (§§ 36 und 38) erscheinen mehrfach und stehen nur einmal. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 34, OGH **RS0059949** (`ECLI:AT:OGH0002:1976:RS0059949`, 1Ob797/76 (1Ob802/76); 8Ob505/80; 1Ob581/80; 5Ob553/87; 7Ob633/95 (7Ob634/95); 9ObA36/98d; 9ObA358/98g; 9ObA101/99i; 2Ob328/01a; 2Ob170/03v; 3Ob287/02f; 9ObA5/10s; 7Ob143/10w; 8ObA49/11f; 9ObA106/17d; 6Ob111/24b; 6Ob13/25t; 2026-04-22): »Besondere Förmlichkeit bei der Beschlussfassung der GmbH werden nicht gefordert, wenn alle Gesellschafter zustimmen (SZ 26/58; HS 5570).« Einordnung: Für die Zustimmung aller zur Bestimmung genügt nach der Rechtsprechung das formlose Einverständnis; `wegZulaessig34` rechnet beide Sichten (`Sicht34`), `foermlichkeit34_wortlaut_und_rechtsprechung`. Steht auch bei § 35 und nur einmal hier; siehe Spannungen.
* § 34, OGH **RS0106227** (`ECLI:AT:OGH0002:1996:RS0106227`, 2Ob2146/96v; 6Ob290/98k; 8Ob233/99v; 6Ob37/08x; 6Ob49/09p; 6Ob99/11v; 6Ob202/10i; 6Ob100/12t; 6Ob59/13i; 6Ob90/19g; 6Ob155/20t; 6Ob192/21k; 6Ob64/24s; 6Ob65/24p; 6Ob146/24z; 6Ob13/25t; 2026-04-22): »Ein Stimmrechtsmissbrauch führt nicht zur Nichtigkeit eines Generalversammlungsbeschlusses, sondern bewirkt dessen Anfechtbarkeit.« Einordnung: Stimmrechtsmissbrauch macht den Beschluss anfechtbar, nicht nichtig; die Anfechtung (§ 41) ist nicht Gegenstand dieses Moduls (nicht modelliert). Steht auch bei § 39 und nur einmal hier.
* § 34, OGH **RS0059962** (`ECLI:AT:OGH0002:1990:RS0059962`, 4Ob544/90; 6Ob291/03t; 6Ob77/25d; 2026-04-22): »Die Gesellschafterversammlung ist insofern allzuständig, als sie - wenn die Satzung nichts anderes bestimmt - jede Angelegenheit an sich ziehen und für die Geschäftsführer im Innenverhältnis bindend entscheiden kann; ihre wichtigste Kompetenz besteht in der Befugnis zur Erteilung bindender Weisungen in Geschäftsführungsangelegenheiten.« Einordnung: Allzuständigkeit der Versammlung; `ansichziehen35`, `allzustaendigkeit35`; siehe Spannungen.
* § 34, OGH **RS0135459** (`ECLI:AT:OGH0002:2025:RS0135459`, 6Ob111/24b; 2025-06-04): »Hat die GmbH nur einen Gesellschafter, erfolgt die Beschlussfassung durch Entschließung des alleinigen Gesellschafters.« Einordnung: Beschluss des Alleingesellschafters durch Entschließung; `wegZulaessig34`, `foermlichkeit34_wortlaut_und_rechtsprechung`; siehe Spannungen.
* § 34, OGH **RS0113250** (`ECLI:AT:OGH0002:2000:RS0113250`, 6Ob188/99m; 6Ob20/17k; 6Ob62/23w; 2024-01-17): »Ein Geschäftsführer einer Gesellschaft mbH, über dessen Vermögen der Konkurs eröffnet wurde, bleibt für die Gesellschaft weiter vertretungsbefugt. Nichts Anderes kann für die Organtätigkeit eines Gesellschafters gelten. Die Bestellung eines Geschäftsführers gehört nicht zu den die Konkursmasse im Konkurs des Gesellschafters betreffenden Rechtshandlungen. Anders verhält es sich höchstens bei Verfügungen über den Geschäftsanteil.« Einordnung: Organtätigkeit eines Gesellschafters im Konkurs; Insolvenzrecht, nicht modelliert. Steht auch bei § 39 und nur einmal hier.
* § 34, OGH **RS0059817** (`ECLI:AT:OGH0002:1992:RS0059817`, 9ObA238/91; 9ObA246/98m; 8ObA10/00d; 8ObA44/01f; 9ObA71/09w; 8ObA49/11f; 9ObA89/15a; 8ObA80/19a; 2020-12-18): »Da die Beendigung des Angestelltenverhältnisses jedenfalls keinen strengeren Anforderungen unterliegen kann als die Abberufung des Gesellschafter - Geschäftsführers, kann mit der Stimme des Mehrheitsgesellschafters (= Prokurist) die Entlassung des Geschäftsführers (= Minderheitsgesellschafter) wirksam beschlossen werden; sind diese beiden die einzigen Gesellschafter, kann der Mehrheitsgesellschafter in einer durch das Zusammenkommen der Gesellschafter gebildeten Generalversammlung den Geschäftsführer entlassen. (§ 48 ASGG).« Einordnung: Einzelfall zur Entlassung eines Gesellschafter-Geschäftsführers mit der Stimme des Mehrheitsgesellschafters; Arbeitsverhältnis, nicht modelliert.
* § 34, OGH **RS0127005** (`ECLI:AT:OGH0002:2011:RS0127005`, 6Ob99/11v; 6Ob23/13w; 6Ob38/18h; 6Ob149/19h; 2019-08-29): »Die Aufgabe des Vorsitzenden der Generalversammlung ist es ‑ mangels anderer Regelung in der Satzung - den Ablauf der Generalversammlung festzulegen, die Abstimmungen durchzuführen sowie gegebenenfalls die Verhandlungs‑ und Abstimmungsergebnisse festzustellen; ihm steht auch die Sitzungspolizei zu.« Einordnung: Aufgaben des Vorsitzenden; der Text regelt den Vorsitz nicht, nicht modelliert.
* § 34, OGH **RS0059942** (`ECLI:AT:OGH0002:1977:RS0059942`, 6Ob575/77; 6Ob576/78; 6Ob7/82; 6Ob38/18h; 2018-04-26): »Der einzelne Gesellschafter kann auf die Geschäftsführung nur dadurch Einfluß nehmen, daß er sein Stimmrecht in der zur Willensbildung der Gesellschaft erforderlichen und im Gesetz bzw im Gesellschaftsvertrag vorgesehenen Weise ausübt; das Gesetz räumt ihm nicht das Recht ein, selbständig auf andere Weise, etwa durch Klagsführung, die Einhaltung der gesetzlichen und statutarischen Pflichten von der Gesellschaft zu erzwingen (SZ 6/120).« Einordnung: Einfluss des einzelnen Gesellschafters nur über das Stimmrecht; ohne eigene Stelle in §§ 34 bis 39, nicht modelliert.
* § 34, OGH **RS0059467** (`ECLI:AT:OGH0002:1975:RS0059467`, 3Ob182/75; 6Ob575/77; 5Ob309/79; 2Ob596/79; 3Ob553/81; 6Ob36/85; 1Ob695/89; 3Ob519/89; 7Ob655/90; 9ObA238/91; 8Ob13/92; 6Ob2378/96s; 6Ob342/97f; 6Ob290/98k; 7Ob355/98a; 8Ob233/99v; 8Ob84/03s; 6Ob14/07p; 2007-02-15): »Die Abberufung von Organmitgliedern ist sofort wirksam.« Einordnung: Sofortige Wirksamkeit der Abberufung (§ 16); nicht Gegenstand dieses Moduls.
* § 34, OGH **RS0059958** (`ECLI:AT:OGH0002:1990:RS0059958`, 4Ob544/90; 9ObA238/91; 9ObA36/98d; 9ObA358/98g; 1999-02-24): »Die Gesellschaftsversammlung kann ihre Beschlüsse, wenn alle Gesellschafter gleichzeitig anwesend sind und keiner der Fassung von Beschlüssen widerspricht, auch im Rahmen formloser Zusammenkünfte fassen.« Einordnung: Beschlüsse in formloser Zusammenkunft aller ohne Widerspruch; `folgeDesMangels38`, `mangel38_wortlaut_und_rechtsprechung`; siehe Spannungen.
* § 35, OGH **RS0142784** (`ECLI:AT:OGH0002:2026:RS0142784`, 6Ob206/25z; 2026-02-24): »Die Verweigerung der Einsicht nach § 22 Abs 2 GmbHG rechtfertigt die erfolgreiche Anfechtung des Beschlusses über die Feststellung des Jahresabschlusses (vgl § 35 Abs 1 Z 1 GmbHG).« Einordnung: Anfechtung der Feststellung des Jahresabschlusses bei verweigerter Einsicht (§§ 22, 41); nicht modelliert.
* § 35, OGH **RS0125863** (`ECLI:AT:OGH0002:2010:RS0125863`, 9ObA5/10s; 6Ob72/16f; 6Ob190/18m; 6Ob219/18a; 6Ob98/24s; 2024-11-06): »Vom Beschlusserfordernis des § 35 Abs 1 Z 6 GmbHG sind nur Ersatzansprüche der Gesellschaft gegen ihren Geschäftsführer erfasst, nicht aber Ansprüche, die von einem Dritten der Gesellschaft abgetreten werden und materiell-rechtlich das Rechtsverhältnis des Geschäftsführers zum Dritten betreffen.« Einordnung: Begrenzt Z 6 auf eigene Ersatzansprüche der Gesellschaft gegen den Geschäftsführer; das steckt in der Wahl des Gegenstands (`Gegenstand35`), nicht eigens gerechnet.
* § 35, OLG Wien (zweite Instanz) **RW0001050** (`ECLI:AT:OLG0009:2023:RW0001050`, 33R77/23w; 2023-09-22): »§ 35 Abs 1 Z 6 zweiter Fall GmbHG bildet keine Grundlage für Streitigkeiten zwischen (Minderheits- und Mehrheits-)Gesellschaftern, wenn die Möglichkeiten des § 48 GmbHG offenstehen.« Einordnung: Zweite Instanz. Z 6 zweiter Fall gibt keine Grundlage, wenn § 48 offensteht; § 48 ist nicht Gegenstand dieses Moduls, nicht modelliert.
* § 35, OGH **RS0132064** (`ECLI:AT:OGH0002:2018:RS0132064`, 6Ob38/18h; 6Ob159/22h; 2022-08-29): »§ 237 AktG ist bei der GmbH analog anzuwenden. Dies gilt sowohl für die Übertragung des Gesellschaftsvermögens auf den Hauptgesellschafter bzw eine Konzerngesellschaft als auch für die Übertragung an einen unabhängigen Dritten.« Einordnung: Analoge Anwendung des § 237 AktG (Vermögensübertragung); nicht modelliert.
* § 35, OGH **RS0059438** (`ECLI:AT:OGH0002:1990:RS0059438`, 6Ob747/89; 4Ob2154/96k; 9ObA86/98g; 3Ob34/97i; 1Ob214/99y; 10Ob104/00t; 2Ob328/01a; 2Ob170/03v; 9ObA81/03g; 9ObA5/10s; 6Ob71/21s; 2021-09-14): »Die Geltendmachung von Ersatzansprüchen durch die Gesellschaft gegen ihre ehemaligen Geschäftsführer unterliegen auch im Fall einer Auflösung der Gesellschaft zufolge Konkurseröffnung und nach Abwicklung des Konkurses dem materiell-rechtlichen Erfordernis eines entsprechenden Gesellschafterbeschlusses.« Einordnung: Bestätigt, dass Z 6 auch nach Auflösung durch Konkurs einen Beschluss verlangt; `unterliegtAbs1_35` fragt nicht nach der Auflösung.
* § 35, OGH **RS0060019** (`ECLI:AT:OGH0002:1959:RS0060019`, 1Ob482/58; 1Ob654/76; 1Ob775/81; 9ObA145/90; 5Ob523/91 (5Ob524/91); 7Ob2006/96t; 3Ob323/97i; 9ObA149/08i; 6Ob22/13y; 6Ob88/13d; 6Ob183/13z; 9ObA58/15t; 1Ob170/17g; 8ObA58/18i; 11Os46/20d; 9ObA136/19v; 2020-08-26): »Durch die Entlastungserklärung der Gesellschaft wird der Geschäftsführer von allen Ansprüchen frei, die der Gesellschaft bei sorgfältiger Prüfung aller Unterlagen, als aus Verstößen des Geschäftsführers erwachsend erkennbar waren. Ersatzansprüche gegen den Geschäftsführer können aber nach der Entlastung noch geltend gemacht werden, wenn sie aus den vorgelegten Unterlagen nicht erkennbar waren oder wenn die Unterlagen unvollständig waren. Der Geschäftsführer hat einen klagbaren Anspruch auf Entlastung in diesem Umfange. Ein Anspruch auf "vollständige" Entlastung besteht nicht. Ein Urteil, das die Entlastung eines Geschäftsführers ausspricht, stellt fest, dass der Gesellschaft auf Grund des Materials, das ihr vorgelegt wurde, keine Ansprüche gegen den Geschäftsführer zustehen. Wegen nicht erkennbarer Verstöße bleibt auch im Falle der Entlastung durch Urteilsspruch die Möglichkeit von Schadenersatz offen.« Einordnung: Wirkung der Entlastung; nicht modelliert (das Modul rechnet nur die Zuständigkeit, Z 1).
* § 35, OGH **RS0060000** (`ECLI:AT:OGH0002:1992:RS0060000`, 9ObA105/92; 9ObA302/92; 9ObA101/99i; 9ObA149/08i; 6Ob22/13y; 6Ob88/13d; 9ObA58/15t; 8ObA58/18i; 11Os46/20d; 2020-07-01): »Unter Entlastung ist die einseitige Erklärung der GmbH zu verstehen, mit der sie ihre Geschäftsführer von Schadenersatzansprüchen befreit, die aus Verstößen der Geschäftsführer erwachsen könnten. Die Befreiung bezieht sich nur auf solche Schadenersatzansprüche, die die Gesellschaft bei sorgfältiger Prüfung aller vorgelegten und vollständigen Unterlagen erkennen konnte. (§ 48 ASGG).« Einordnung: Begriff und Umfang der Entlastung; nicht modelliert.
* § 35, OGH **RS0060007** (`ECLI:AT:OGH0002:1992:RS0060007`, 9ObA105/92; 9ObA302/92; 8ObA2025/96v; 6Ob22/13y; 6Ob88/13d; 9ObA58/15t; 8ObA58/18i; 11Os46/20d; 2020-07-01): »Die Entlastung hat in der Regel eine ähnliche Wirkung wie ein Verzicht auf Ersatzansprüche oder ein Anerkenntnis des Nichtbestehens solcher Ansprüche. Von der Entlastung ist die Generalbereinigung aller wechselseitigen Ansprüche der GmbH und ihrer ausgeschiedenen Organmitglieder zu unterscheiden. Dies bedeutet einen Verzicht auch auf nicht erkennbare Ersatzansprüche (§ 48 ASGG).« Einordnung: Entlastung und Generalbereinigung; nicht modelliert.
* § 35, OGH **RS0060047** (`ECLI:AT:OGH0002:1951:RS0060047`, 2Ob425/50; 6Ob216/18k; 2019-03-21): »Kommt bei der Generalversammlung einer GmbH ein Beschluß über die Verteilung des Reingewinnes mangels einer absoluten Stimmenmehrheit nicht zustande und ist im Gesellschaftsvertrag die Gewinnverteilung nicht der Beschlußfassung der Gesellschafter vorbehalten, so kann jeder Gesellschafter den auf ihn entfallenden Anteil am Reingewinn auch dann zur Gänze einklagen, wenn er sich in der Generalversammlung für die Bildung einer Rücklage ausgesprochen hat.« Einordnung: Ohne Vorbehalt der Gewinnverteilung ist kein Beschluss nötig; bestätigt `unterliegtAbs1_35` (Verteilung ohne Vorbehalt `nein`, `abs1_35_grenze`).
* § 36, OGH **RS0111765** (`ECLI:AT:OGH0002:1999:RS0111765`, 6Ob290/98k; 1Ob165/03a; 6Ob130/05v; 6Ob139/06v; 1Ob32/10b; 6Ob100/12t; 6Ob65/15z; 6Ob19/19s; 6Ob210/19d; 6Ob168/20d; 6Ob167/20g; 6Ob166/20k; 6Ob13/25t; 2026-04-22): »Der weite Wortlaut des § 41 GmbHG spricht für die Ansicht, dass sowohl Einberufungsmängel und Ankündigungsmängel als auch Inhaltsmängel den Gesellschafterbeschluss nur anfechtbar, nicht aber von Anfang an unwirksam und damit nicht sanierbar machen.« Einordnung: Einberufungs- und Ankündigungsmängel machen nur anfechtbar; `folgeDesMangels38`, `mangel38_wortlaut_und_rechtsprechung`; siehe Spannungen.
* § 36, OGH **RS0059692** (`ECLI:AT:OGH0002:1982:RS0059692`, 2Ob531/82; 6Ob60/12k; 6Ob47/24s; 2025-03-26): »Die Einberufung der Generalversammlung ist eine Mitteilung mit dem Zweck, den Gesellschaftern Kenntnis von der Abhaltung der Generalversammlung zu verschaffen. Diese soll nicht zu einem Zeitpunkt angesetzt werden, an dem bekanntermaßen Gesellschafter nicht anwesend sein werden.« Einordnung: Zweck der Einberufung und Wahl des Termins; eine Wertung ohne Zahl, nicht modelliert. Steht auch bei § 38 und nur einmal hier.
* § 36, OGH **RS0129021** (`ECLI:AT:OGH0002:2013:RS0129021`, 6Ob88/13d; 2013-08-28): »Nach § 36 Abs 2 GmbHG hat mindestens einmal jährlich eine Generalversammlung stattzufinden. Beschlüsse über die Entlastung der Geschäftsführer sind in den ersten acht Monaten jedes Geschäftsjahres für das abgelaufene Geschäftsjahr zu fassen (§ 35 Abs 1 Z 1 GmbHG). Die zitierten Bestimmungen sind aber ‑ ungeachtet der Haftung der Geschäftsführer für den der Gesellschaft daraus entstandenen Schaden (§ 25 GmbHG) ‑ nicht als „zwingende Vorschriften“ iSd § 41 Abs 1 Z 2 GmbHG zu qualifizieren. Auch nach Ablauf der Frist des § 35 Abs 1 Z 1 GmbHG ist es noch möglich, wirksame Beschlüsse zu fassen. Eine spätere Beschlussfassung macht den Gesellschafterbeschluss weder nichtig noch anfechtbar.« Einordnung: Die Fristen der §§ 35 Abs 1 Z 1 und 36 Abs 2 sind nicht zwingend im Sinn des § 41; `fristgerechtZ1_35` rechnet nur die Frist, nicht die Folge einer Verspätung.
* § 36, OGH **RS0059697** (`ECLI:AT:OGH0002:1986:RS0059697`, 1Ob571/86; 1986-07-14): »Wenn die Hälfte des Stammkapitals verloren gegangen ist, hat die Generalversammlung über die wegen drohender Insolvenz zu treffenden Maßnahmen zu beschließen.« Einordnung: Beim Verlust der Hälfte ist über Maßnahmen zu beschließen; `massnahmenbeschluss36`, `massnahmen36_wortlaut_und_rechtsprechung`; siehe Spannungen.
* § 36, OGH **RS0060045** (`ECLI:AT:OGH0002:1982:RS0060045`, 3Ob604/82; 1982-12-01): »Bei Gefahr im Verzug kann auch nur einer von mehreren Geschäftsführern handeln; dies gilt ganz besonders, wenn es um die Enthebung eines von zwei kollektiv vertretungsbefugten Geschäftsführern geht. Hier steht im Zweifel auch dem sonst nur kollektiv vertretungsbefugten Geschäftsführer das Einberufungsrecht zu.« Einordnung: Bei Gefahr im Verzug beruft auch ein einzelner von mehreren Geschäftsführern ein; `einberufungDurchGeschaeftsfuehrer36`, `einberufung36_wortlaut_und_rechtsprechung`; siehe Spannungen.
* § 36, OGH **RS0059695** (`ECLI:AT:OGH0002:1953:RS0059695`, 3Ob256/53; 1953-06-10): »Kann ein GmbH - Vertrag auch einen im Ausland gelegenen Generalversammlungsort bestimmen? (im Rahmen eines § 16 AußStrG - Revisionsrekurses).« Einordnung: Nur eine Frage (Versammlungsort im Ausland), keine Antwort; nicht modelliert.
* § 36, OGH **RS0059769** (`ECLI:AT:OGH0002:1932:RS0059769`, 2Ob1237/31; 1932-02-18): »1.) Das Recht zur Einberufung der Generalversammlung einer Gesellschaft mit beschränkter Haftung kann den Geschäftsführern durch den Gesellschaftsvertrag nicht entzogen werden (§ 25 GmbHG). 2.) Die Beschlußfassung der Generalversammlung kann durch den Gesellschaftsvertrag dahin eingeschränkt werden, daß gewisse Beschlüsse an die vorher erteilte Zustimmung des Aufsichtsrates gebunden sind.« Einordnung: Das Einberufungsrecht der Geschäftsführer ist nicht entziehbar; `einberufungsbefugt36` gibt ihnen stets `besteht`. Der zweite Teil (Zustimmung des Aufsichtsrats) ist nicht modelliert.
* § 36, OGH **RS0059725** (`ECLI:AT:OGH0002:1928:RS0059725`, 2Ob468/28; 1928-07-11): »Der vom Sitz der Gesellschaft abweichende Ort der Abhaltung der Generalversammlung muß im Gesellschaftsvertrage bestimmt sein.« Einordnung: Bestätigt den Wortlaut: ein anderer Ort muss im Vertrag bestimmt sein (`ortEntspricht36`, `ort36_beispiele`).
* § 37, OGH **RS0087577** (`ECLI:AT:OGH0002:1988:RS0087577`, 6Ob14/88; 1988-06-16): »Eine Regelung, daß die Einberufung der Generalversammlung durch die Minderheit nach § 37 Abs 2 GmbHG ihre Wirksamkeit verliert, wenn nachträglich die Geschäftsführer eine Generalversammlung einberufen, enthält das Gesetz nicht.« Einordnung: Eine spätere Berufung durch die Geschäftsführer nimmt der Berufung durch die Minderheit nicht die Wirkung; `selbstberufung37` zählt eine verspätete Entsprechung wie keine (`selbstberufung37_frist`).
* § 37, OGH **RS0059699** (`ECLI:AT:OGH0002:1976:RS0059699`, 8Ob564/76; 1976-12-22): »Das im § 37 Abs 1 GmbHG statuierte Recht darf nicht via facti frustriert werden.« Einordnung: Das Recht des § 37 Abs 1 darf nicht faktisch vereitelt werden; allgemein, nicht eigens gerechnet.
* § 38, OGH **RS0017963** (`ECLI:AT:OGH0002:1987:RS0017963`, 6Ob544/86; 5Ob566/87; 9ObA160/89; 5Ob528/90; 6Ob548/93; 7Ob2314/96m; 7Ob151/97z; 6Ob178/99s; 2Ob196/01i; 8ObA274/01d; 7Ob269/03i; 10Ob36/07b; 1Ob32/10b; 4Ob71/12p; 2Ob25/23z; 3Ob34/23f; 7Ob39/26z; 2026-05-27): »Für die Beschlussfassung einer Personenmehrheit gilt ganz allgemein der Grundsatz, dass bei sonstiger Unwirksamkeit der Beschlussfassung allen an der Mitwirkung bei der Willensbildung berufenen Personen die Tatsache der beabsichtigten Beschlussfassung rechtzeitig mitgeteilt und ihnen auch Gelegenheit zur sachlichen Stellungnahme gegeben werden muss.« Einordnung: Allgemeiner Grundsatz rechtzeitiger Mitteilung an alle Mitwirkenden; Quelle für den Zweck des § 38 Abs 1, kein eigener Satz.
* § 38, OGH **RS0059771** (`ECLI:AT:OGH0002:1974:RS0059771`, 6Ob8/74; 2Ob600/82; 4Ob375/97v; 1Ob165/03a; 6Ob91/08p; 6Ob31/11v; 6Ob210/12v; 6Ob65/15z; 6Ob209/18f; 6Ob119/19x; 6Ob69/24a; 6Ob13/25t; 2026-04-22): »Auch der nicht sanierte Formverstoß ist kein Anfechtungsgrund, wenn es am Kausalzusammenhang zwischen diesem und einem Rechtsnachteil fehlt (zum Beispiel wenn auch eine fehlerfrei einberufene spätere Generalversammlung zweifellos gleich entschieden hätte).« Einordnung: Kausalität eines Formverstoßes als Anfechtungsgrund (§ 41); nicht modelliert.
* § 38, OGH **RS0112377** (`ECLI:AT:OGH0002:1999:RS0112377`, 2Ob46/97x; 1Ob8/00h; 8ObA44/01f; 6Ob205/04x; 10Ob132/05t; 6Ob1/10f; 3Ob165/13f; 6Ob167/17b; 8Ob18/21m; 15Os58/21z; 2021-10-20): »Der Erwerber eines Geschäftsanteiles erhält diesen und damit alle Rechte des Vormannes aus dem Gesellschaftsverhältnis bereits durch formgerechte Verpflichtung und Verfügung, wobei jedoch die in Anbot und Annahme zerlegte Geschäftsanteilsübertragung nicht bereits mit der Errichtung der notariellen Annahmeerklärung, sondern erst mit dem Zugehen des Notariatsaktes über die Annahme beim Anbotsteller zustandekommt. Es steht mit dem Sinn des § 78 Abs 1 GmbHG durchaus im Einklang, wenn die Gesellschaft, noch bevor der neue Gesellschafter ins Firmenbuch eingetragen ist, nach der tatsächlichen Rechtslage handelt und dem neuen Gesellschafter sein Stimmrecht in der Generalversammlung gewährt.« Einordnung: Erwerb des Geschäftsanteils (§ 76); nicht modelliert.
* § 38, OGH **RS0059970** (`ECLI:AT:OGH0002:1977:RS0059970`, 3Ob533/77; 6Ob532/81; 8Ob130/17a; 2018-05-29): »Bei kollektiver Vertretungsbefugnis und tatsächlicher kollektiver Vertretung genügt die Kenntnis eines der beiden kollektiv handelnden Vertreter, um dessen Kenntnis der vertretenen Gesellschaft zuzurechnen.« Einordnung: Wissenszurechnung bei Kollektivvertretung; nicht modelliert.
* § 38, OGH **RS0059753** (`ECLI:AT:OGH0002:1991:RS0059753`, 8Ob595/90 (8Ob596/90); 1Ob165/03a; 2003-08-01): »Der Sinn der Ankündigung der Beschlußgegenstände ist es, daß der eingeladene Gesellschafter sich ein ausreichendes Bild machen kann, worum es geht, damit er auch einen sachgerechten Entschluß zu fassen in der Lage ist, ob die Wichtigkeit des Verhandlungsgegenstandes und Beschlußgegenstandes überhaupt den Besuch der Generalversammlung lohnt und bejahendenfalls, welche eigene Vorbereitung dazu notwendig ist. Diese Schutzeinrichtung für den Gesellschafter ist besonders wichtig, wenn es um Änderungen des Gesellschaftsvertrages geht, weil damit nachhaltige und ihren Seitenwirkungen unter Umständen nicht gleich überschaubare Auswirkungen auf die Rechte und schutzwürdigen Interessen der Gesellschafter verbunden sein können.« Einordnung: Maßstab für ‚möglichst bestimmt‘; Wertung in `ankuendigungGenuegt38`.
* § 38, OGH **RS0059758** (`ECLI:AT:OGH0002:1991:RS0059758`, 8Ob595/90 (8Ob596/90); 1Ob190/01z; 3Ob183/01k; 1Ob165/03a; 2003-08-01): »Entscheidend ist für die Zulässigkeit gesellschaftsvertraglicher Änderungen nur, daß die den Gegenstand der Veränderung bildenden Vertragsbestimmungen den Gesellschaftern gehörig angekündigt worden waren, der über den Gegenstand gefaßte Beschluß kann aber auch über einen im Zuge der Verhandlung und Beratung modifizierten Antrag wirksam zustandekommen.« Einordnung: Ein in der Versammlung abgeänderter Antrag bleibt angekündigt, wenn der Gegenstand gehörig angekündigt war; in der Wertung von `ankuendigungGenuegt38`.
* § 38, OGH **RS0059719** (`ECLI:AT:OGH0002:1991:RS0059719`, 8Ob595/90 (8Ob596/90); 1991-12-19): »Die Ankündigungsvorschrift kann freilich nicht dazu führen, daß nur die angekündigten beabsichtigten Änderungen beschlossen werden dürfen.« Einordnung: Wie RS0059758; in der Wertung von `ankuendigungGenuegt38`.
* § 38, OGH **RS0059780** (`ECLI:AT:OGH0002:1991:RS0059780`, 8Ob595/90 (8Ob596/90); 1991-12-19): »Es kommt nach § 38 Abs 6 GmbHG nicht darauf an, daß das in der Generalversammlung vertretene Mindestkapital auch zur Ausübung des Stimmrechts zum jeweiligen Tagsordnungspunkt berechtigt ist, sondern nur darauf, daß dieses Mindestkapital vertreten ist, dh an den der Beschlußfassung vorangehenden Beratungen und Diskussionen teilnehmen und damit auch in seinem Sinne darauf einwirken kann.« Einordnung: Zur Beschlussfähigkeit zählt auch vertretenes Kapital ohne Stimmrecht; `beschlussfaehig38`, `ohne_stimmrecht_unerheblich38`.
* § 38, OGH **RS0059704** (`ECLI:AT:OGH0002:1991:RS0059704`, 4Ob524/91; 1991-11-19): »Die gemäß § 88 Abs 1 GmbHG erforderliche Eintragung eines mit der durch eine Satzungsänderung festgelegten Mehrheit gefaßten Auflösungsbeschlusses setzt voraus, daß die vorangegangenen, die Beschlußmehrheit betreffende Satzungsänderung bereits ins Firmenbuch eingetragen wurde, weil das Firmenbuchgericht einen Auflösungsbeschluß nicht eintragen darf, wenn er nicht mit der in dem - ihm allein bekannten - ursprünglichen Gesellschaftsvertrag vorgesehenen Mehrheit gefaßt worden ist. Eine bloß im Innenverhältnis wirksame Auflösung ist somit nicht denkbar.« Einordnung: Eintragung eines Auflösungsbeschlusses (§ 88); nicht modelliert.
* § 39, OGH **RS0059938** (`ECLI:AT:OGH0002:1992:RS0059938`, 5Ob523/91 (5Ob524/91); 5Ob12/03f; 8ObA40/25b; 2026-06-24): »Der das GmbH - Recht prägende Trennungsgrundsatz muß ungeachtet des beherrschenden Einflusses einzelner Gesellschafter, hier des Geschäftsführers, um dessen Entlastung es geht, auf die beklagten Gesellschafter - Gesellschaften so weit als möglich und notwendig gewahrt bleiben. Selbst wenn alle Voraussetzungen für die Annahme eines Zurechnungsdurchgriffstatbestandes vorlägen, darf in Wahrung des Grundsatzes der Verhältnismäßigkeit der Mittel zum Zweck der Funktionsfähigkeit der Gesellschaftsorgane den beherrschten Gesellschafter - Gesellschaften nicht das Stimmrecht entzogen werden. Es genügt, daß den unter einem beherrschenden Einfluß stehenden Vertretungsorganen (Geschäftsführern der Gesellschafter - GmbH) die Vertretungshandlung entzogen und für Vertretungen vorzusorgen ist, die das Stimmrecht ohne den beherrschenden Einfluß des von der Abstimmung über seine Entlastung betroffenen Geschäftsführers ausüben können.« Einordnung: Trennungsgrundsatz beim Stimmverbot von Gesellschafter-Gesellschaften; die Zurechnung ist nicht modelliert (Wertung in `stimmrecht39`).
* § 39, OGH **RS0025363** (`ECLI:AT:OGH0002:1978:RS0025363`, 6Ob812/77 (6Ob813/77); 7Ob507/81; 6Ob77/25d; 2026-04-22): »Zur Ausübung des Stimmrechtes durch einen Bevollmächtigten bedarf es einer schriftlichen, auf die Ausübung dieses Rechtes lautenden Spezialvollmacht. Daß aus ihr auch hervorgehen müßte, in welcher bestimmten Generalversammlung das Stimmrecht des Vollmachtgebers durch den Bevollmächtigten ausgeübt werden dürfte, ist der Vorschrift des § 39 Abs 3 GmbHG aber nicht zu entnehmen.« Einordnung: Die Spezialvollmacht muss die Versammlung nicht nennen; `zulassung39` verlangt nur die schriftliche, auf die Ausübung lautende Vollmacht.
* § 39, OGH **RS0127332** (`ECLI:AT:OGH0002:2011:RS0127332`, 6Ob202/10i; 6Ob154/18t; 6Ob109/23g; 2024-04-26): »Das Stimmrecht für einen Geschäftsanteil kann grundsätzlich nur einheitlich ausgeübt werden. Ein ungeteilter Geschäftsanteil gewährt ein ungeteiltes und unteilbares Stimmrecht. Dies gilt auch für einen Geschäftsanteil, der iSd § 39 Abs 2 GmbHG mehrere Stimmen vermittelt. Eine uneinheitliche Stimmabgabe ist als Stimmenthaltung zu werten.« Einordnung: Einheitliche Stimmabgabe je Anteil, geteilte Abgabe gilt als Enthaltung; `stimmeDesAnteils39`, `anteil39_beispiele`.
* § 39, OGH **RS0123708** (`ECLI:AT:OGH0002:2008:RS0123708`, 6Ob28/08y; 6Ob145/09f; 6Ob49/09p; 6Ob196/14p; 6Ob79/15h; 6Ob221/16t; 6Ob104/19s; 6Ob183/22p; 2022-10-17): »Der Stimmrechtsausschluss eines einzelnen Mitglieds einer Rechtsgemeinschaft (vgl § 62 AktG) führt nicht unbedingt, sondern nur dann zum Ruhen des der Rechtsgemeinschaft zustehenden Stimmrechts, wenn eine von der Interessenkollision ungetrübte Stimmabgabe nicht zu erwarten ist.« Einordnung: Ruhen des Stimmrechts einer Rechtsgemeinschaft; `stimmrechtDerGemeinschaft39`, `gemeinschaft39_beispiele`.
* § 39, OGH **RS0079236** (`ECLI:AT:OGH0002:1995:RS0079236`, 4Ob588/95; 7Ob2350/96f; 2Ob46/97x; 9Ob13/01d; 7Ob59/03g; 3Ob72/09y; 7Ob103/10p; 6Ob80/11z; 6Ob202/10i; 3Ob73/14b; 6Ob35/14m; 6Ob90/19g; 6Ob140/20m; 6Ob192/21k; 2022-04-06): »Vertragsgegenstand von Syndikatsverträgen ist die Ausübung des Stimmrechtes in der Gesellschaft. Sie sind eine sinnvolle Ergänzung des Gesellschaftsvertrages, ohne jedoch unmittelbar in die gesellschaftliche Organisation einzugreifen. Die bindungswidrig abgegebene Stimme ist daher wirksam. Auch eine Anfechtung des Beschlusses wegen Verletzung des Stimmbindungsvertrages scheidet aus, sofern sich die Stimmbindung nicht darauf beschränkt, die - auch ohne Syndikatsvertrag gegebene - Treuepflicht zu konkretisieren.« Einordnung: Syndikatsverträge; nicht modelliert.
* § 39, OGH **RS0117682** (`ECLI:AT:OGH0002:2003:RS0117682`, 7Ob59/03g; 6Ob194/18z; 6Ob44/19t; 6Ob90/19g; 6Ob211/21d; 6Ob213/21y; 2022-02-25): »Einer konkret drohenden Verletzung der Stimmrechtsbindung (Syndikatsvereinbarung) kann mit vorbeugender Unterlassungsklage begegnet werden. Ausführlich zur Frage, ob dieser vorbeugende Unterlassungsanspruch durch einstweilige Verfügung absicherbar ist: Die Provisorialentscheidung ist letztlich nach einer Abwägung vorzunehmen, ob eine vorläufige Sicherung oder deren Unterbleiben eher einen unwiederbringlichen Schaden nach sich ziehen könnte.« Einordnung: Unterlassungsklage bei drohender Verletzung einer Stimmbindung; nicht modelliert.
* § 39, OGH **RS0059834** (`ECLI:AT:OGH0002:1985:RS0059834`, 1Ob573/85; 6Ob290/98k; 6Ob88/13d; 6Ob213/16s; 6Ob219/18a; 6Ob148/20p; 2021-02-18): »Hat ein vom Stimmrecht ausgeschlossener Gesellschafter an einer Beschlussfassung in der Generalversammlung der Gesellschaft mitgewirkt, ist die Stimmgabe nicht ungültig, sondern ein unter Mitberücksichtigung der Stimme gefasster Beschluss zustandegekommen, der anfechtbar ist. Die Anfechtung eines solchen Beschlusses ist nur dann entbehrlich, wenn die an der Abstimmung beteiligten Gesellschafter bis zum Zeitpunkt des Schlusses der Generalversammlung sich darüber einig werden, daß der Beschluss als nicht zustandegekommen anzusehen ist.« Einordnung: Die Stimme eines Ausgeschlossenen zählt, der Beschluss ist anfechtbar; `beschlussMitAusgeschlossenen39`, `ausgeschlossene39_wortlaut_und_rechtsprechung`; siehe Spannungen.
* § 39, OGH **RS0049389** (`ECLI:AT:OGH0002:1983:RS0049389`, 5Ob708/83; 6Ob9/93; 4Ob588/95; 7Ob59/03g; 1Ob180/07p; 3Ob72/09y; 6Ob202/10i; 3Ob73/14b; 6Ob35/14m; 6Ob90/19g; 6Ob140/20m; 2021-02-18): »Ein Stimmrechtsbindungsvertrag kann nur die Gesellschafter, nicht aber die GmbH (oder die Aktiengesellschaft) selbst binden.« Einordnung: Stimmbindung bindet nur die Gesellschafter; nicht modelliert.

## Spannungen

### Formlose Zustimmung aller genügt
**Art:** Einschränkung

**Wortlaut:** § 34 Abs 1 GmbHG: „Die durch das Gesetz oder den Gesellschaftsvertrag den Gesellschaftern vorbehaltenen Beschlüsse werden in der Generalversammlung gefaßt, es sei denn, daß sämtliche Gesellschafter sich im einzelnen Falle schriftlich mit der zu treffenden Bestimmung oder doch mit der Abstimmung im schriftlichen Wege einverstanden erklären.“ (`NOR12023033`)

**Rechtsprechung:** OGH RS0059949, Entscheidungen von 1976 bis 2026: »Besondere Förmlichkeit bei der Beschlussfassung der GmbH werden nicht gefordert, wenn alle Gesellschafter zustimmen (SZ 26/58; HS 5570).«

**Modell:** `wegZulaessig34` rechnet beide Sichten (`Sicht34`): Nach dem Wortlaut ist die Zustimmung aller zur Bestimmung ohne Schriftform `ausgeschlossen`, nach der Rechtsprechung `besteht` sie (`foermlichkeit34_wortlaut_und_rechtsprechung`). Für die schriftliche Abstimmung bleibt es in beiden Sichten beim schriftlichen Einverständnis aller.

### Der alleinige Gesellschafter beschließt durch Entschließung
**Art:** Ergänzung

**Wortlaut:** § 34 Abs 1 GmbHG: „Die durch das Gesetz oder den Gesellschaftsvertrag den Gesellschaftern vorbehaltenen Beschlüsse werden in der Generalversammlung gefaßt, es sei denn, daß sämtliche Gesellschafter sich im einzelnen Falle schriftlich mit der zu treffenden Bestimmung oder doch mit der Abstimmung im schriftlichen Wege einverstanden erklären.“ (`NOR12023033`)

**Rechtsprechung:** OGH RS0135459, Entscheidung von 2025: »Hat die GmbH nur einen Gesellschafter, erfolgt die Beschlussfassung durch Entschließung des alleinigen Gesellschafters.«

**Modell:** Der Wortlaut nennt diesen Weg nicht: `wegZulaessig34` gibt ‚nicht geregelt‘; nach der Rechtsprechung `besteht` er bei genau einem Gesellschafter (`foermlichkeit34_wortlaut_und_rechtsprechung`, `weg34_beispiele`).

### Allzuständigkeit der Versammlung
**Art:** Ergänzung

**Wortlaut:** § 35 Abs 1 Satz 1 GmbHG: „Der Beschlußfassung der Gesellschafter unterliegen nebst den in diesem Gesetze an anderen Stellen bezeichneten Gegenständen:“ und § 35 Abs 2 Satz 1 GmbHG: „Die Gegenstände, die der Beschlußfassung durch die Gesellschafter unterliegen sollen, können im Gesellschaftsvertrag vermehrt oder verringert werden.“ (`NOR12038609`)

**Rechtsprechung:** OGH RS0059962, Entscheidungen von 1990 bis 2026: »Die Gesellschafterversammlung ist insofern allzuständig, als sie - wenn die Satzung nichts anderes bestimmt - jede Angelegenheit an sich ziehen und für die Geschäftsführer im Innenverhältnis bindend entscheiden kann; ihre wichtigste Kompetenz besteht in der Befugnis zur Erteilung bindender Weisungen in Geschäftsführungsangelegenheiten.«

**Modell:** Für einen Gegenstand, den weder Abs 1 noch der Vertrag nennt, gibt `beschlusserfordernis35` ‚nicht geregelt‘; `ansichziehen35` gibt nach dem Wortlaut ‚nicht geregelt‘ und nach der Rechtsprechung `besteht`, wenn die Satzung nichts anderes bestimmt (`allzustaendigkeit35`).

### Einberufung durch einen von mehreren Geschäftsführern
**Art:** Ergänzung

**Wortlaut:** § 36 Abs 1 Satz 2 GmbHG: „Sie wird durch die Geschäftsführer einberufen, soweit nicht nach dem Gesetz oder dem Gesellschaftsvertrag auch andere Personen dazu befugt sind.“ (`NOR40152069`)

**Rechtsprechung:** OGH RS0060045, Entscheidung von 1982: »Bei Gefahr im Verzug kann auch nur einer von mehreren Geschäftsführern handeln; dies gilt ganz besonders, wenn es um die Enthebung eines von zwei kollektiv vertretungsbefugten Geschäftsführern geht. Hier steht im Zweifel auch dem sonst nur kollektiv vertretungsbefugten Geschäftsführer das Einberufungsrecht zu.«

**Modell:** Wirkt nur ein Teil der Geschäftsführer mit, gibt `einberufungDurchGeschaeftsfuehrer36` nach dem Wortlaut `offen`, nach der Rechtsprechung `besteht` bei Gefahr im Verzug (Wertung) und sonst `offen` (`einberufung36_wortlaut_und_rechtsprechung`).

### Beim Verlust der Hälfte ist zu beschließen, nicht nur einzuberufen
**Art:** Ergänzung

**Wortlaut:** § 36 Abs 2 Satz 2 GmbHG: „Dies hat insbesondere ohne Verzug dann zu geschehen wenn sich ergibt, dass die Hälfte des Stammkapitals verloren gegangen ist oder die Eigenmittelquote (§ 23 URG) weniger als acht vom Hundert und die fiktive Schuldentilgungsdauer (§ 24 URG) mehr als 15 Jahre beträgt.“ (`NOR40152069`)

**Rechtsprechung:** OGH RS0059697, Entscheidung von 1986: »Wenn die Hälfte des Stammkapitals verloren gegangen ist, hat die Generalversammlung über die wegen drohender Insolvenz zu treffenden Maßnahmen zu beschließen.«

**Modell:** `ohneVerzug36` rechnet die Pflicht zur Einberufung, `massnahmenbeschluss36` die Pflicht zum Beschluss: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht` beim Verlust der Hälfte (`massnahmen36_wortlaut_und_rechtsprechung`).

### Einberufungs- und Ankündigungsmängel machen nur anfechtbar
**Art:** Einschränkung

**Wortlaut:** § 38 Abs 4 Satz 1 GmbHG: „Ist die Versammlung nicht ordnungsgemäß berufen oder ein Gegenstand zur Beschlußfassung gestellt, dessen Verhandlung nicht wenigstens drei Tage vor der Versammlung in der für die Berufung vorgeschriebenen Weise angekündigt wurde, so können Beschlüsse nur gefaßt werden, wenn sämtliche Gesellschafter anwesend oder vertreten sind.“ (`NOR12023037`)

**Rechtsprechung:** OGH RS0111765, Entscheidungen von 1999 bis 2026: »Der weite Wortlaut des § 41 GmbHG spricht für die Ansicht, dass sowohl Einberufungsmängel und Ankündigungsmängel als auch Inhaltsmängel den Gesellschafterbeschluss nur anfechtbar, nicht aber von Anfang an unwirksam und damit nicht sanierbar machen.«

**Modell:** `beschlussMoeglich38` rechnet den Wortlaut als notwendige Bedingung. `folgeDesMangels38` gibt bei einem Mangel und nicht allen Anwesenden nach dem Wortlaut `Folge38.keinBeschluss`, nach der Rechtsprechung `Folge38.anfechtbar` (`mangel38_wortlaut_und_rechtsprechung`).

### Die formlose Vollversammlung verlangt Anwesenheit aller und keinen Widerspruch
**Art:** Einschränkung

**Wortlaut:** § 38 Abs 4 Satz 1 GmbHG: „Ist die Versammlung nicht ordnungsgemäß berufen oder ein Gegenstand zur Beschlußfassung gestellt, dessen Verhandlung nicht wenigstens drei Tage vor der Versammlung in der für die Berufung vorgeschriebenen Weise angekündigt wurde, so können Beschlüsse nur gefaßt werden, wenn sämtliche Gesellschafter anwesend oder vertreten sind.“ (`NOR12023037`)

**Rechtsprechung:** OGH RS0059958, Entscheidungen von 1990 bis 1999: »Die Gesellschaftsversammlung kann ihre Beschlüsse, wenn alle Gesellschafter gleichzeitig anwesend sind und keiner der Fassung von Beschlüssen widerspricht, auch im Rahmen formloser Zusammenkünfte fassen.«

**Modell:** Nach dem Wortlaut genügt, dass alle anwesend oder vertreten sind (`Folge38.keineSchranke`); `folgeDesMangels38` verlangt in der Sicht der Rechtsprechung, dass alle gleichzeitig anwesend sind und keiner widerspricht, sonst bleibt der Beschluss anfechtbar (`mangel38_wortlaut_und_rechtsprechung`).

### Die Stimme eines Ausgeschlossenen zählt, der Beschluss ist anfechtbar
**Art:** Einschränkung

**Wortlaut:** § 39 Abs 4 Satz 1 GmbHG: „Wer durch die Beschlußfassung von einer Verpflichtung befreit, oder wem ein Vorteil zugewendet werden soll, hat hiebei weder im eigenen noch im fremden Namen das Stimmrecht.“ (`NOR12040500`)

**Rechtsprechung:** OGH RS0059834, Entscheidungen von 1985 bis 2021: »Hat ein vom Stimmrecht ausgeschlossener Gesellschafter an einer Beschlussfassung in der Generalversammlung der Gesellschaft mitgewirkt, ist die Stimmgabe nicht ungültig, sondern ein unter Mitberücksichtigung der Stimme gefasster Beschluss zustandegekommen, der anfechtbar ist.«

**Modell:** `beschlussMitAusgeschlossenen39` zählt die Stimmen Ausgeschlossener nach dem Wortlaut nicht mit, nach der Rechtsprechung schon (angenommen und anfechtbar); zu einem so abgelehnten Antrag sagt der Rechtssatz nichts (‚nicht geregelt‘, `ausgeschlossene39_wortlaut_und_rechtsprechung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Nenner bei schriftlicher Abstimmung (§ 34 Abs 2):** Ob ‚die Gesamtzahl der allen Gesellschaftern zustehenden Stimmen‘ die Stimmen eines nach § 39 Abs 4 Ausgeschlossenen enthält, sagt der Text nicht; `schriftlichAngenommen34` rechnet beide Lesarten (`Nenner34`) und gibt bei Abweichung `offen` (`schriftlich34_beispiele`).
* **Enthaltungen (§ 39 Abs 1):** Ob Enthaltungen ‚abgegebene Stimmen‘ sind, ist Lesart (`Enthaltung39`); `angenommen39` gibt bei Abweichung `offen` (`mehrheit39_beispiele`).
* **Bezug von ‚Dies‘ (§ 36 Abs 2 Satz 2):** Ob der Vorbehalt des Satzes 1 (Beschlussfassung außerhalb zulässig) auch für die Einberufung ohne Verzug gilt, sagt der Text nicht; `ohneVerzug36` gibt dann `offen` (`ohneVerzug36_abweichung_io`).
* **‚mindestens jährlich einmal‘ (§ 36 Abs 2 Satz 1):** je Kalenderjahr oder mit Höchstabstand von zwölf Monaten; `jaehrlich36` rechnet beide Zählungen wie § 28a (`jaehrlich36_beispiele`).
* **Rahmen der Fristen (§ 35 Abs 1 Z 1, § 37 Abs 2, § 38 Abs 1, 3 und 4):** Ob ein Ende auf einem Samstag, Sonntag oder Feiertag verschoben wird, sagt der Text nicht; die Fristen rechnen zwei Rahmen und geben dazwischen `offen` (`frist35_feiertag`, `selbstberufung37_frist`, `berufung38_feiertag`, `ergaenzung38_feiertag`, `ankuendigung38_grenze`).
* **Sitz neben einem vertraglichen Ort (§ 36 Abs 1 Satz 1):** Ob die Versammlung am Sitz zulässig bleibt, wenn der Vertrag einen anderen Ort bestimmt, sagt der Text nicht (`offen`, `ort36_beispiele`).
* **Vertraglicher Teil (§ 37 Abs 1, § 38 Abs 3):** Der Text lässt nur einen geringeren Teil als ein Zehntel zu; ein höherer ändert in `minderheit37` nichts (`minderheit37_grenze`).
* **Hinweis bei der zweiten Berufung (§ 38 Abs 7):** Ob die zweite Versammlung ohne den Hinweis auf die Beschlussunfähigkeit ohne Rücksicht auf das Kapital beschlussfähig ist, sagt der Text nicht (`offen`, `zweite38_beispiele`).
* **Null Stimmen durch Vertrag (§ 39 Abs 2 Satz 2):** Welche Stimmen gelten, wenn der Vertrag einem Gesellschafter keine Stimme gibt, sagt der Text nicht; `stimmen39` gibt `none` (`stimmen39_grenze`).

## Befunde

Das Modul `Generalversammlung34` bildet §§ 34 bis 39 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Schriftliche Abstimmung (`schriftlich34_strenger`, `schriftlich34_wie_gesellschafter`, `weg34_wie_gesellschafter`):** Für alle Mehrheiten und Eingaben ist, was schriftlich nach allen Stimmen angenommen ist, auch in der Versammlung mit denselben Ja-Stimmen angenommen. Mit `Gesellschafter.schriftlichEinfach` und `Gesellschafter.schriftlichZulaessig` stimmt das Modul für alle Eingaben überein; das alte Modul kennt weder die Schriftform des Einverständnisses noch die Sicht der Rechtsprechung.
* **Abgleich mit `FlexKapGG.Anteile` (`weg34_wie_flex`):** Ohne die Lockerung des § 7 FlexKapGG rechnen beide gleich; mit ihr lässt das FlexKapGG die schriftliche Abstimmung ohne Einverständnis aller zu, was § 34 Abs 1 GmbHG ausschließt (Unterschied der Gesetze, kein Fehler).
* **Gegenstände (`abs1_35_grenze`, `abs2_35_grenze`, `immer35`, `z7_mehrheit35_grenze`):** Die Vergütung muss den fünften Teil des Stammkapitals übersteigen (7 000,01 Euro bei 35 000 Euro, genau 7 000 Euro nicht); den Anlagenvertrag kann der Vertrag erst nach zwei Jahren ab der Eintragung entziehen; für Z 1, 3 und 6 ändert ein Entzug für alle Eingaben nichts.
* **Frist des § 35 Abs 1 Z 1 (`frist35_grenze`, `frist35_feiertag`, `frist35_abweichung_gesellschafter`):** Letzter Tag ist der Tag vor dem gleichen Tag acht Monate nach dem Beginn; `Gesellschafter.jahresabschlussFristOk` zählt ganze Monate und lässt einen Beschluss am 15. 9. noch zu, hier ist er verspätet.
* **Einberufung ohne Verzug (`ohneVerzug36_wie_io`, `ohneVerzug36_abweichung_io`, `ohneVerzug36_und_gesellschafter`, `fall_insolvenzantrag36`):** Für alle Eingaben rechnet `ohneVerzug36` wie `IO.InsolvenzGmbH.einberufungOhneVerzug`, wenn die Beschlussfassung außerhalb nicht zulässig ist; sonst ist sie hier `offen`, dort besteht sie. `Gesellschafter.versammlungOhneVerzug` stimmt beim Verlust der Hälfte für alle Eingaben überein, rundet aber die Kennzahlen auf ganze Prozent und Jahre: 15,5 Jahre Schuldentilgungsdauer geben dort keine Pflicht, hier schon. Der Fall 5.5 (`Faelle.Insolvenzantrag`) gibt auch hier die Pflicht.
* **Minderheit (`minderheit37_grenze`, `berufung37_beispiele`, `selbstberufung37_frist`):** Ein Zehntel heißt mindestens ein Zehntel (3 500 Euro bei 35 000 Euro); die vierzehn Tage enden bei einer Aufforderung am 24. 11. 2026 am Feiertag 8. 12. und rücken auf den 9. 12.
* **Berufung und Ankündigung (`berufung38_grenze`, `berufung38_feiertag`, `ordnungsgemaess38_beispiele`, `ergaenzung38_feiertag`, `ankuendigung38_grenze`, `beschluss38_beispiele`):** Für eine Versammlung am 18. 12. 2026 ist der 10. 12. der späteste Tag der Aufgabe; fällt der rechnerische Tag auf den 8. 12., ist der 8. 12. `offen` und der 7. 12. sicher.
* **Beschlussfähigkeit (`beschlussfaehig38_grenze`, `ohne_stimmrecht_unerheblich38`, `zweite38_beispiele`):** Für alle Eingaben ist das vertretene Kapital ohne Stimmrecht unerheblich (RS0059780).
* **Stimmen und Stimmrecht (`stimmen39_wie_gesellschafter`, `stimmen39_abweichung`, `stimmrecht39_wie_gesellschafter`, `abs5_vorrang39`, `keine_vollmacht39`, `sperre39_stimmverbot_abweichung`):** `Gesellschafter.stimmen` stimmt ab der Mindeststammeinlage für alle Eingaben überein; unter zehn Euro gibt es dort null Stimmen, hier `none`. `Gesellschafter.stimmverbot` stimmt bei feststehender Befreiung für alle Eingaben überein, kennt aber kein `offen`. `GesellschafterGeschaeftsfuehrer.sperrt` übersieht das Stimmverbot des Abs 4: Eine Gesellschafterin mit 50 % sperrt dort auch ihre eigene Entlastung.

**Annahmen:**

* Kodierung: Pflicht, Erfordernis oder Befugnis gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist notwendige Bedingung (`notwendigeBedingung`). Ob ein Merkmal vorliegt (Interesse der Gesellschaft, Verlust der Hälfte, Gefahr im Verzug, Bestimmtheit der Ankündigung, Befreiung oder Vorteil), ist je Merkmal eine Wertung ohne Voreinstellung.
* Beträge in Cent, Tage als Tagnummer (`AVG.Fristen.tagNr`); Stimmen als natürliche Zahlen; Bruchteile von zehn Euro geben keine Stimme.
* Zählweise der Fristen: § 38 Abs 1 Satz 2 ‚Zwischen dem Tage … und dem Tage der Versammlung‘ zählt beide Tage nicht mit (späteste Aufgabe acht Tage vor der Versammlung); § 38 Abs 4 ‚wenigstens drei Tage vor‘ heißt spätestens am dritten Tag vor der Versammlung; beide werden zurückberechnet (`Fristfunktion.rueckwaerts`, Rahmen offen bis zum vorangehenden Werktag). § 37 Abs 2 (vierzehn Tage) und § 38 Abs 3 (dritter Tag) zählen den Ausgangstag nicht mit, Rahmen offen zwischen `Regel.abgb903` und `Regel.art5`. § 35 Abs 1 Z 1 endet am Tag vor dem gleichen Tag acht Monate nach dem Beginn des Geschäftsjahrs (`Datum.plusMonate`), Rahmen offen zwischen `Regel.keine` und `Regel.art5`. § 35 Abs 2 Satz 2 (zwei Jahre) endet am gleichen Tag zwei Jahre nach der Eintragung (`Datum.plusJahre`), nur Zeitablauf. Eine Handlung vor dem Beginn einer Frist ist eine unmögliche Eingabe (`none`), am Tag des Beginns rechtzeitig.
* Die Feiertagsbeispiele rechnen mit `Fristende.kalender2026` (8. Dezember 2026 Dienstag, Feiertag), die Grenzbeispiele des § 35 Abs 2 mit offenem Kalender.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterFall35` und `abschluss15komma5_36`, Verzeichnis `~/scratch/mut/gmbhg/Generalversammlung34`): 365 Mutanten, 269 gültig, 254 getötet, 15 überlebt, 96 ungültig (Fehler in einer Definition). Sieben der Überlebenden waren nicht gleichwertig (`zwingend35` mit `offen` statt `nein` bei einem nicht genannten Gegenstand, `minderheit37` mit `≤` bei Einlagen gleich dem Stammkapital und mit 11 statt 10 beim vertraglichen Teil, `ergaenzungsfrist38` mit vier statt drei Tagen im Rahmen nach Art 5, `mangelfrei38` bei einer Ankündigung am Tag der Versammlung, `beschlussfaehig38` bei vertretenem ganzem Stammkapital, `beschlussMitAusgeschlossenen39` bei Ja-Stimmen nur von Ausgeschlossenen); sie werden jetzt von ergänzten Zeilen in `abs2_35_grenze`, `minderheit37_grenze`, `ergaenzung38_feiertag`, `ankuendigung38_grenze`, `beschlussfaehig38_grenze` und `ausgeschlossene39_wortlaut_und_rechtsprechung` getötet. Nachlauf mit `--def` für diese sechs Definitionen: 91 Mutanten, 74 gültig, 71 getötet, 3 überlebt, 17 ungültig.

* **Nachlauf nach dem Review (`-j 2`, `~/scratch/mut/gmbhg-p3/review`):** `--def minderheit37`: 22 Mutanten, alle gültig, 19 getötet, 3 überlebt, alle gleichwertig. Sie ändern die Bedingung ‚vertraglicher Teil geringer als ein Zehntel‘ (`10 * z < n` zu `9 * z < n`, `10 * z ≤ n`, `10 / z < n`). Diese Bedingung ist für das Ergebnis überflüssig: Ist der Teil nicht geringer, folgt aus `z * stammkapital ≤ n * einlagen` schon der gesetzliche Zehntel. Sie steht nur, um die Lesart sichtbar zu machen.

* **Überlebende (8), alle gleichwertig:** In `selbstberufung37`, `ordnungsgemaessBerufen38`, `ankuendigungGenuegt38` und `beschlussMoeglich38` sind die Argumente von `Wertung.und` bzw. `Wertung.oder` vertauscht (beide kommutativ); in `angenommen39` sind Nein-Stimmen und Enthaltungen vertauscht, die in `angenommenNach39` nur addiert werden. In `minderheit37` überleben `9 * z`, `≤` und `10 / z` in der Bedingung, dass der vertragliche Teil geringer als ein Zehntel ist: Ist er es nicht, folgt aus dem Erreichen des vertraglichen Teils schon das Erreichen des Zehntels, die Bedingung ändert das Ergebnis also nie; sie steht nur für den Wortlaut ‚geringeren Teil‘.
* **Sätze ohne brechenden Werkzeug-Mutanten (3 von 56):** `jaehrlich36_beispiele`, `massnahmen36_wortlaut_und_rechtsprechung` und `keine_vollmacht39`; sie töten die Handmutanten unten.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** zehn Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-gv34/hand`), alle getötet: `einberufungsbefugt36` (andere Personen `besteht`; Geschäftsführer ‚nicht geregelt‘), `jaehrlichNach36` und `jaehrlich36` (Zählung des Quartalsberichts), `massnahmenbeschluss36` (Wortlaut `besteht`; Rechtsprechung `ausschlussWenn`), `ankuendigungErforderlich38` (Antrag braucht Ankündigung; Beschluss nicht), `erforderlicheMehrheit39` (drei Viertel als Regel) und `zulassung39` (gesetzlicher Vertreter nur mit Vollmacht).
* **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind die Anfechtung und Nichtigkeit von Beschlüssen nach § 41 (RS0106227, RS0142784, RS0059771), die Wirkung der Entlastung (RS0060019, RS0060000, RS0060007), Vorsitz und Ablauf der Versammlung (RS0127005), Syndikatsverträge und Stimmbindung (RS0079236, RS0117682, RS0049389), die Zurechnung beim Stimmverbot von Gesellschafter-Gesellschaften (RS0059938), die Wahl des Termins (RS0059692), die Folge einer verspäteten Versammlung (RS0129021), § 48 (RW0001050), die analoge Anwendung des § 237 AktG (RS0132064), der Erwerb von Geschäftsanteilen (RS0112377), Wissenszurechnung (RS0059970), Insolvenz eines Gesellschafters (RS0113250), Entlassung und Abberufung (RS0059817, RS0059467), Eintragung nach § 88 (RS0059704), der Versammlungsort im Ausland (RS0059695), die Zustimmung des Aufsichtsrats zu Beschlüssen (RS0059769 zweiter Teil), die faktische Vereitelung des Minderheitsrechts (RS0059699) und die Einflussnahme ohne Stimmrecht (RS0059942). Wer die Kosten der Einberufung nach § 37 Abs 2 Satz 2 trägt, ist nicht gerechnet, nur die Zuständigkeit der Versammlung.

Alle Stellen der §§ 34 bis 39 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34 bis 39 GmbHG, OGH RS0059949, RS0135459, RS0059962, RS0060045, RS0059697, RS0111765, RS0059958, RS0059834 | `schriftlich34_strenger`, `weg34_wie_flex`, `frist35_feiertag`, `ohneVerzug36_wie_io`, `selbstberufung37_frist`, `berufung38_feiertag`, `mangel38_wortlaut_und_rechtsprechung`, `stimmrecht39_wie_gesellschafter`, `ausgeschlossene39_wortlaut_und_rechtsprechung`

namespace AustrianLawLean.GmbHG.Generalversammlung34

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel Fristfunktion argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.GmbHG.Gesellschafter (Mehrheit)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht34 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-! ## Wo und wie die Gesellschafter beschließen (§ 34) -/

/-- Der Weg, auf dem ein Beschluss der Gesellschafter gefasst wird. -/
inductive Weg34 where
  /-- In der Generalversammlung. -/
  | generalversammlung
  /-- Außerhalb, durch Einverständnis aller mit der zu treffenden Bestimmung (§ 34 Abs 1 erster Fall der Ausnahme). -/
  | zustimmungZurBestimmung
  /-- Außerhalb, durch Abstimmung im schriftlichen Wege (§ 34 Abs 1 zweiter Fall der Ausnahme, Abs 2). -/
  | schriftlicheAbstimmung
  /-- Entschließung des alleinigen Gesellschafters (OGH RS0135459). -/
  | entschliessungDesAlleinigen
  deriving DecidableEq, Repr

/-- **§ 34 Abs 1:** Ist der Weg der Beschlussfassung zulässig? Die den Gesellschaftern vorbehaltenen Beschlüsse werden in der Generalversammlung gefasst (`besteht`), ‚es sei denn‘, sämtliche Gesellschafter erklären sich im einzelnen Falle schriftlich mit der Bestimmung oder mit der schriftlichen Abstimmung einverstanden: außerhalb der Versammlung `besteht` mit diesem Einverständnis, sonst `ausgeschlossen` (die Regel ist die Versammlung). Nach OGH RS0059949: »Besondere Förmlichkeit bei der Beschlussfassung der GmbH werden nicht gefordert, wenn alle Gesellschafter zustimmen«. In der Sicht der Rechtsprechung genügt für die Zustimmung zur Bestimmung das Einverständnis aller ohne Schriftform. Nach OGH RS0135459 erfolgt bei nur einem Gesellschafter »die Beschlussfassung durch Entschließung des alleinigen Gesellschafters«; der Wortlaut nennt diesen Weg nicht (‚nicht geregelt‘). Kein Gesellschafter ist eine unmögliche Eingabe (`none`).
    * @key p34/abs1 -/
def wegZulaessig34 (s : Sicht34) (w : Weg34) (gesellschafter : Nat) (alleEinverstanden schriftlich : Bool) : Option Ausgang :=
  if gesellschafter = 0 then none
  else match w with
    | .generalversammlung => some .besteht
    | .schriftlicheAbstimmung => some (if alleEinverstanden && schriftlich then .besteht else .ausgeschlossen)
    | .zustimmungZurBestimmung =>
        match s with
        | .wortlaut => some (if alleEinverstanden && schriftlich then .besteht else .ausgeschlossen)
        | .rechtsprechung => some (if alleEinverstanden then .besteht else .ausgeschlossen)
    | .entschliessungDesAlleinigen =>
        match s with
        | .wortlaut => some .nichtGeregelt
        | .rechtsprechung => some (if gesellschafter = 1 then .besteht else .nichtGeregelt)

/-- Wie ‚die Gesamtzahl der allen Gesellschaftern zustehenden Stimmen‘ bei einem Stimmverbot nach § 39 Abs 4 gelesen wird (Lesart, keine Voreinstellung). -/
inductive Nenner34 where
  /-- Alle Stimmen, auch die eines vom Stimmrecht Ausgeschlossenen. -/
  | alleStimmen
  /-- Ohne die Stimmen, die nach § 39 Abs 4 für diesen Beschluss nicht zustehen. -/
  | ohneAusgeschlossene
  deriving DecidableEq, Repr

/-- **§ 34 Abs 2 (eine Lesart):** Ist ein Beschluss bei schriftlicher Abstimmung angenommen? Die erforderliche Mehrheit (`Gesellschafter.Mehrheit`, gerechnet mit `Gesellschafter.angenommen`) wird nicht nach den abgegebenen, sondern nach der Gesamtzahl der Stimmen berechnet: Jede Stimme, die nicht `ja` ist, zählt wie ein `nein`. Mehr Ja-Stimmen und ausgeschlossene Stimmen als Stimmen insgesamt sind eine unmögliche Eingabe (`none`).
    * @key p34/abs2 -/
def schriftlichAngenommenNach34 (l : Nenner34) (m : Mehrheit) (gesamt ausgeschlossen ja : Nat) : Option Bool :=
  if gesamt < ausgeschlossen + ja then none
  else
    let n := match l with
      | .alleStimmen => gesamt
      | .ohneAusgeschlossene => gesamt - ausgeschlossen
    some (Gesellschafter.angenommen m ja (n - ja))

/-- **§ 34 Abs 2 (offene Lesart):** Angenommen nach beiden Lesarten des Nenners: `ja`; nach keiner: `nein`; sonst `offen`. Ohne ausgeschlossene Stimmen stimmen beide überein.
    * @key p34/abs2 -/
def schriftlichAngenommen34 (m : Mehrheit) (gesamt ausgeschlossen ja : Nat) : Option Wertung :=
  match schriftlichAngenommenNach34 .alleStimmen m gesamt ausgeschlossen ja,
      schriftlichAngenommenNach34 .ohneAusgeschlossene m gesamt ausgeschlossen ja with
  | some x, some y => some (if x = y then Wertung.ofBool x else .offen)
  | _, _ => none

/-! ## Gegenstände der Beschlussfassung (§ 35) -/

/-- Die Gegenstände des § 35 Abs 1 und ein anderer Gegenstand. -/
inductive Gegenstand35 where
  /-- Z 1: Prüfung und Feststellung des Jahresabschlusses. -/
  | feststellungJahresabschluss
  /-- Z 1: Verteilung des Bilanzgewinns. -/
  | verteilungBilanzgewinn
  /-- Z 1: Entlastung der Geschäftsführer und des Aufsichtsrats. -/
  | entlastung
  /-- Z 2: Einforderung von Einzahlungen auf die Stammeinlagen. -/
  | einforderungVonEinzahlungen
  /-- Z 3: Rückzahlung von Nachschüssen. -/
  | rueckzahlungVonNachschuessen
  /-- Z 4: ob Prokura oder Handelsvollmacht zum gesamten Geschäftsbetrieb erteilt werden darf. -/
  | prokuraOderHandelsvollmacht
  /-- Z 5: Maßregeln zur Prüfung und Überwachung der Geschäftsführung. -/
  | pruefungUndUeberwachung
  /-- Z 6 erster Fall: Geltendmachung der Ersatzansprüche aus Errichtung oder Geschäftsführung. -/
  | ersatzansprueche
  /-- Z 6 zweiter Fall: Bestellung eines Vertreters zur Prozessführung. -/
  | prozessvertreter
  /-- Z 7: Abschluss (oder Abänderung zu Lasten der Gesellschaft) eines Vertrags über Anlagen oder unbewegliche Gegenstände. -/
  | anlagenvertrag
  /-- Ein Gegenstand, den Abs 1 nicht nennt. -/
  | anderer
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen zu einem Gegenstand des § 35 Abs 1 (Pflichtfelder, keine Voreinstellung). -/
structure Fall35 where
  gegenstand : Gegenstand35
  /-- Z 1: Der Bilanzgewinn ist im Gesellschaftsvertrag einer besonderen Beschlussfassung von Jahr zu Jahr vorbehalten. -/
  gewinnverteilungVorbehalten : Bool
  /-- Z 6 zweiter Fall: Die Gesellschaft kann durch die Geschäftsführer oder den Aufsichtsrat vertreten werden. -/
  vertretungDurchGeschaeftsfuehrerOderAufsichtsrat : Bool
  /-- Z 7: Die Anlagen oder unbeweglichen Gegenstände sind dauernd zum Geschäftsbetrieb bestimmt (Wertung). -/
  dauerndZumGeschaeftsbetrieb : Wertung
  /-- Z 7: Stammkapital in Cent. -/
  stammkapital : Nat
  /-- Z 7: Vergütung in Cent. -/
  verguetung : Nat
  /-- Z 7: Erwerb von Liegenschaften im Wege der Zwangsversteigerung. -/
  liegenschaftInZwangsversteigerung : Bool
  deriving DecidableEq, Repr

/-- **§ 35 Abs 1 Satz 1 und Z 1 bis 7 Satz 1:** Fällt der Gegenstand unter die Aufzählung des Abs 1? Z 1 bis 6 erster Fall: `ja`; die Verteilung des Bilanzgewinns nur, ‚falls‘ er im Vertrag einer besonderen Beschlussfassung von Jahr zu Jahr vorbehalten ist; der Prozessvertreter (Z 6 zweiter Fall) nur, wenn die Gesellschaft weder durch die Geschäftsführer noch durch den Aufsichtsrat vertreten werden kann; der Anlagenvertrag (Z 7), wenn die Vergütung den fünften Teil des Stammkapitals übersteigt, die Gegenstände dauernd zum Geschäftsbetrieb bestimmt sind (Wertung) und es kein Erwerb von Liegenschaften in der Zwangsversteigerung ist. Ein anderer Gegenstand: `nein` (Abs 1 nennt ihn nicht; die ‚an anderen Stellen bezeichneten Gegenstände‘ stehen dort).
    * @key p35/abs1/satz1
    * @key p35/abs1/z1
    * @key p35/abs1/z2
    * @key p35/abs1/z3
    * @key p35/abs1/z4
    * @key p35/abs1/z5
    * @key p35/abs1/z6
    * @key p35/abs1/z7/satz1 -/
def unterliegtAbs1_35 (f : Fall35) : Wertung :=
  match f.gegenstand with
  | .feststellungJahresabschluss | .entlastung | .einforderungVonEinzahlungen | .rueckzahlungVonNachschuessen
  | .prokuraOderHandelsvollmacht | .pruefungUndUeberwachung | .ersatzansprueche => .ja
  | .verteilungBilanzgewinn => Wertung.ofBool f.gewinnverteilungVorbehalten
  | .prozessvertreter => Wertung.ofBool (!f.vertretungDurchGeschaeftsfuehrerOderAufsichtsrat)
  | .anlagenvertrag =>
      Wertung.und (Wertung.ofBool (decide (f.stammkapital < 5 * f.verguetung) && !f.liegenschaftInZwangsversteigerung))
        f.dauerndZumGeschaeftsbetrieb
  | .anderer => .nein

/-- **§ 35 Abs 2 Satz 2:** Muss über den Gegenstand trotz einer abweichenden Bestimmung des Vertrags ein Beschluss eingeholt werden? Über Z 1, 3 und 6 ‚immer‘ (`ja`); über Z 7 ‚jedenfalls in den ersten zwei Jahren nach der Eintragung‘: bis zum gleichen Tag zwei Jahre nach der Eintragung (`Datum.plusJahre`, Klemmregel; der Tag der Eintragung zählt nicht mit, Annahme), nur der Zeitablauf wirkt (`Fristfunktion.zeitablauf`, keine Verschiebung). Über die übrigen sagt der Satz nichts (`nein`: nicht zwingend). Ein Vertragsabschluss vor der Eintragung liegt nicht in der Zeit ‚nach der Eintragung‘ (`none`).
    * @key p35/abs2/satz2 -/
def zwingend35 (k : Fristkalender) (g : Gegenstand35) (eintragung abschluss : Datum) : Option Wertung :=
  match g with
  | .feststellungJahresabschluss | .verteilungBilanzgewinn | .entlastung | .rueckzahlungVonNachschuessen
  | .ersatzansprueche | .prozessvertreter => some .ja
  | .anlagenvertrag =>
      if abschluss.toTag < eintragung.toTag then none
      else some ((Fristfunktion.zeitablauf.ende k (Datum.plusJahre eintragung 2).toTag).rechtzeitig abschluss.toTag)
  | _ => some .nein

/-- Was der Gesellschaftsvertrag zu einem Gegenstand bestimmt (§ 35 Abs 2 Satz 1). -/
inductive Vertrag35 where
  | schweigt
  /-- Der Vertrag weist den Gegenstand der Beschlussfassung zu (vermehrt). -/
  | weistZu
  /-- Der Vertrag entzieht den Gegenstand der Beschlussfassung (verringert). -/
  | entzieht
  deriving DecidableEq, Repr

/-- **§ 35 Abs 1 und Abs 2:** Unterliegt der Gegenstand der Beschlussfassung der Gesellschafter? Fällt er unter Abs 1: `besteht`. Der Vertrag kann die Gegenstände vermehren (ein anderer Gegenstand: `besteht`) oder verringern (Abs 2 Satz 1): Entzieht er einen Gegenstand des Abs 1, ist das Erfordernis `ausgeschlossen`, außer der Beschluss ist nach Satz 2 zwingend (dann bleibt es bei `besteht`). Ein anderer Gegenstand ohne Zuweisung: ‚nicht geregelt‘ (zur Allzuständigkeit siehe `ansichziehen35`). `none` wie bei `zwingend35`.
    * @key p35/abs1/satz1
    * @key p35/abs2/satz1
    * @key p35/abs2/satz2 -/
def beschlusserfordernis35 (k : Fristkalender) (f : Fall35) (v : Vertrag35) (eintragung abschluss : Datum) : Option Ausgang :=
  match zwingend35 k f.gegenstand eintragung abschluss with
  | none => none
  | some z =>
    match f.gegenstand with
    | .anderer => some (if v = .weistZu then .besteht else .nichtGeregelt)
    | _ =>
      let u := unterliegtAbs1_35 f
      if v = .entzieht then
        some (match z with
          | .ja => folgeWenn u
          | _ => ausschlussWenn u)
      else some (folgeWenn u)

/-- **§ 35 Abs 1 Z 7 Satz 2:** Der Beschluss über den Anlagenvertrag kann ‚nur‘ mit einer Mehrheit von drei Vierteilen der abgegebenen Stimmen gefasst werden (`Gesellschafter.Mehrheit.dreiViertel`). Notwendige Bedingung: ohne diese Mehrheit `ausgeschlossen`, mit ihr ‚nicht geregelt‘ (ob der Beschluss sonst gefasst ist, regeln §§ 34 und 39).
    * @key p35/abs1/z7/satz2 -/
def mehrheitZ7_35 (ja nein : Nat) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool (Gesellschafter.angenommen .dreiViertel ja nein))

/-- **OGH RS0059962 (Allzuständigkeit, zu § 35):** Die Gesellschafterversammlung kann, »wenn die Satzung nichts anderes bestimmt - jede Angelegenheit an sich ziehen und für die Geschäftsführer im Innenverhältnis bindend entscheiden«. Nach dem Wortlaut des § 35 regelt das Gesetz einen anderen Gegenstand nicht (‚nicht geregelt‘); nach der Rechtsprechung `besteht` die Befugnis, wenn die Satzung nichts anderes bestimmt.
    * @key p35/abs1/satz1 -/
def ansichziehen35 (s : Sicht34) (satzungBestimmtAnderes : Bool) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if satzungBestimmtAnderes then .nichtGeregelt else .besteht

/-- **§ 35 Abs 1 Z 1 (Frist, ein Rahmen):** Die Beschlüsse sind ‚in den ersten acht Monaten jedes Geschäftsjahrs‘ zu fassen: rechnerisch der Tag vor dem gleichen Tag acht Monate nach dem Beginn des Geschäftsjahrs (`Datum.plusMonate`, Klemmregel; Annahme), verschoben nach dem Rahmen `r`.
    * @key p35/abs1/z1 -/
def achtMonateEndeNach35 (r : Regel) (k : Fristkalender) (beginnGeschaeftsjahr : Datum) : Ende :=
  r.ende k ((Datum.plusMonate beginnGeschaeftsjahr 8).toTag - 1)

/-- **§ 35 Abs 1 Z 1 (Frist, offener Rahmen):** Ob ein letzter Tag auf einem Samstag, Sonntag oder Feiertag verschoben wird, sagt der Text nicht: `Regel.keine` und `Regel.art5`, `offen` dazwischen.
    * @key p35/abs1/z1 -/
def achtMonateEnde35 (k : Fristkalender) (beginnGeschaeftsjahr : Datum) : Ende :=
  let a := achtMonateEndeNach35 .keine k beginnGeschaeftsjahr
  let z := achtMonateEndeNach35 .art5 k beginnGeschaeftsjahr
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 35 Abs 1 Z 1:** Ist der Beschluss am Tag `beschluss` in den ersten acht Monaten des Geschäftsjahrs gefasst? Ein Beschluss vor dem Beginn des Geschäftsjahrs betrifft nicht das abgelaufene Geschäftsjahr (`none`). Die Folge eines späteren Beschlusses nennt der Text nicht; nach OGH RS0129021 macht sie ihn »weder nichtig noch anfechtbar« (nicht gerechnet). Ohne die längere Frist der Pandemie (§ 2 Abs 3 COVID-19-GesG), die `UGB.JahresabschlussPandemie.versammlungRechtzeitig` rechnet.
    * @key p35/abs1/z1 -/
def fristgerechtZ1_35 (k : Fristkalender) (beginnGeschaeftsjahr beschluss : Datum) : Option Wertung :=
  if beschluss.toTag < beginnGeschaeftsjahr.toTag then none
  else some ((achtMonateEnde35 k beginnGeschaeftsjahr).rechtzeitig beschluss.toTag)

/-! ## Ort, Einberufung und Pflicht zur Einberufung (§ 36) -/

/-- Wo die Versammlung stattfindet. -/
inductive Ort36 where
  | sitz
  | imVertragBestimmterOrt
  | andererOrt
  deriving DecidableEq, Repr

/-- **§ 36 Abs 1 Satz 1:** Entspricht der Ort dem Text? Am Sitz der Gesellschaft, wenn im Vertrag nichts anderes bestimmt ist (`ja`); am im Vertrag bestimmten Ort `ja`; an einem anderen Ort `nein` (so auch OGH RS0059725: »Der vom Sitz der Gesellschaft abweichende Ort der Abhaltung der Generalversammlung muß im Gesellschaftsvertrage bestimmt sein«). Ob bei einem vertraglich bestimmten Ort der Sitz daneben zulässig bleibt, sagt der Text nicht (`offen`). Ein im Vertrag bestimmter Ort ohne solche Bestimmung ist eine unmögliche Eingabe (`none`).
    * @key p36/abs1/satz1 -/
def ortEntspricht36 (vertragBestimmtOrt : Bool) : Ort36 → Option Wertung
  | .sitz => some (if vertragBestimmtOrt then .offen else .ja)
  | .imVertragBestimmterOrt => if vertragBestimmtOrt then some .ja else none
  | .andererOrt => some .nein

/-- Wer einberuft. -/
inductive Einberufer36 where
  | geschaeftsfuehrer
  /-- Eine Person, die nach dem Gesetz (etwa die Minderheit nach § 37 Abs 2) oder dem Vertrag dazu befugt ist. -/
  | andereNachGesetzOderVertragBefugte
  | andere
  deriving DecidableEq, Repr

/-- **§ 36 Abs 1 Satz 2:** Ist die Person zur Einberufung befugt? Die Geschäftsführer `besteht` (nach OGH RS0059769 kann ihnen das Recht durch den Vertrag nicht entzogen werden; der Text sagt ‚auch andere‘), andere nach Gesetz oder Vertrag Befugte `besteht`; sonst ‚nicht geregelt‘.
    * @key p36/abs1/satz2 -/
def einberufungsbefugt36 : Einberufer36 → Ausgang
  | .geschaeftsfuehrer => .besteht
  | .andereNachGesetzOderVertragBefugte => .besteht
  | .andere => .nichtGeregelt

/-- **§ 36 Abs 1 Satz 2 (mehrere Geschäftsführer):** Beruft die Versammlung ‚durch die Geschäftsführer‘ ein, wenn nur ein Teil mitwirkt? Alle: `besteht`; keiner: ‚nicht geregelt‘. Wirkt nur ein Teil mit, sagt der Text nicht, ob jeder allein befugt ist (`offen`). Nach OGH RS0060045: »Bei Gefahr im Verzug kann auch nur einer von mehreren Geschäftsführern handeln«. In der Sicht der Rechtsprechung `besteht`, wenn Gefahr im Verzug ist (Wertung), sonst bleibt es `offen`. Kein Geschäftsführer oder mehr Mitwirkende als Geschäftsführer: `none`.
    * @key p36/abs1/satz2 -/
def einberufungDurchGeschaeftsfuehrer36 (s : Sicht34) (geschaeftsfuehrer mitwirkende : Nat) (gefahrImVerzug : Wertung) : Option Ausgang :=
  if geschaeftsfuehrer = 0 ∨ geschaeftsfuehrer < mitwirkende then none
  else if mitwirkende = 0 then some .nichtGeregelt
  else if mitwirkende = geschaeftsfuehrer then some .besteht
  else match s with
    | .wortlaut => some .offen
    | .rechtsprechung => some (if gefahrImVerzug = .ja then .besteht else .offen)

/-- Der Anlass einer Einberufung nach § 36 Abs 2 Satz 1. -/
inductive Anlass36 where
  /-- Mindestens jährlich einmal. -/
  | jaehrlich
  /-- Ein im Gesetz oder im Vertrag ausdrücklich bestimmter Fall. -/
  | gesetzOderVertrag
  /-- Das Interesse der Gesellschaft erfordert es. -/
  | interesse
  deriving DecidableEq, Repr

/-- **§ 36 Abs 2 Satz 1:** Besteht die Pflicht zur Einberufung? ‚soweit nicht eine Beschlussfassung außerhalb derselben zulässig ist‘ (§ 34 Abs 1): dann `ausgeschlossen`. Sonst jährlich und in den ausdrücklich bestimmten Fällen `besteht`, im Übrigen, wenn das Interesse der Gesellschaft es erfordert (Wertung).
    * @key p36/abs2/satz1 -/
def einberufungspflicht36 (a : Anlass36) (ausserhalbZulaessig : Bool) (interesseErfordert : Wertung) : Ausgang :=
  if ausserhalbZulaessig then .ausgeschlossen
  else match a with
    | .jaehrlich | .gesetzOderVertrag => .besteht
    | .interesse => folgeWenn interesseErfordert

/-- **§ 36 Abs 2 Satz 1 (‚mindestens jährlich einmal‘, eine Lesart):** Ist die Versammlung am Tag `naechste` nach der am Tag `vorherige` rechtzeitig? Dieselbe Zählung wie der Jahresbericht des § 28a Abs 1 Satz 1 (`Haftung25.rechtzeitigNach28a`): je Kalenderjahr oder mit einem Höchstabstand von zwölf Monaten (`Haftung25.hoechstabstandEnde28a`, Rahmen offen); eine frühere nächste Versammlung ist unmöglich (`none`).
    * @key p36/abs2/satz1 -/
def jaehrlichNach36 (z : Haftung25.Zaehlung28a) (k : Fristkalender) (vorherige naechste : Datum) : Option Wertung :=
  Haftung25.rechtzeitigNach28a z k .jahresbericht vorherige naechste

/-- **§ 36 Abs 2 Satz 1 (offene Lesart):** Rechtzeitig nach beiden Zählungen `ja`, nach keiner `nein`, sonst `offen` (`Haftung25.rechtzeitig28a`).
    * @key p36/abs2/satz1 -/
def jaehrlich36 (k : Fristkalender) (vorherige naechste : Datum) : Option Wertung :=
  Haftung25.rechtzeitig28a k .jahresbericht vorherige naechste

/-- **§ 36 Abs 2 Satz 2 (Anlass):** Die Hälfte des Stammkapitals ist verloren gegangen (Wertung; eine Lesart dazu rechnet `IO.InsolvenzGmbH.haelfteVerloren`) oder die Eigenmittelquote (§ 23 URG) liegt unter acht vom Hundert und die fiktive Schuldentilgungsdauer (§ 24 URG) über 15 Jahren (`URG.Reorganisation.vermutungReorganisationsbedarf`).
    * @key p36/abs2/satz2 -/
def anlassSatz2_36 (haelfteVerloren : Wertung) (k : URG.Reorganisation.Kennzahlen) : Wertung :=
  Wertung.oder haelfteVerloren (Wertung.ofBool (URG.Reorganisation.vermutungReorganisationsbedarf k))

/-- **§ 36 Abs 2 Satz 2:** Ist die Versammlung ‚insbesondere ohne Verzug‘ einzuberufen? Bei einem Anlass nach `anlassSatz2_36`: `besteht`. Ob der Vorbehalt des Satzes 1 (‚soweit nicht eine Beschlussfassung außerhalb derselben zulässig ist‘) auch hier gilt (‚Dies‘), sagt der Text nicht: Ist die Beschlussfassung außerhalb zulässig, ist die Pflicht bei einem Anlass `offen`. Ohne Anlass ‚nicht geregelt‘ (Satz 1 bleibt).
    * @key p36/abs2/satz2 -/
def ohneVerzug36 (ausserhalbZulaessig : Bool) (haelfteVerloren : Wertung) (k : URG.Reorganisation.Kennzahlen) : Ausgang :=
  let t := anlassSatz2_36 haelfteVerloren k
  if ausserhalbZulaessig then (if t = .nein then .nichtGeregelt else .offen)
  else folgeWenn t

/-- **§ 36 Abs 2 Satz 3:** ‚In diesen Fällen‘ (Satz 2) haben die Geschäftsführer die gefassten Beschlüsse dem Firmenbuchgericht mitzuteilen: `besteht` bei einem Anlass nach Satz 2 und gefassten Beschlüssen; sonst ‚nicht geregelt‘.
    * @key p36/abs2/satz3 -/
def mitteilungspflicht36 (beschluesseGefasst : Bool) (haelfteVerloren : Wertung) (k : URG.Reorganisation.Kennzahlen) : Ausgang :=
  if beschluesseGefasst then folgeWenn (anlassSatz2_36 haelfteVerloren k) else .nichtGeregelt

/-- **OGH RS0059697 (zu § 36 Abs 2 Satz 2):** »Wenn die Hälfte des Stammkapitals verloren gegangen ist, hat die Generalversammlung über die wegen drohender Insolvenz zu treffenden Maßnahmen zu beschließen.« Der Wortlaut verlangt nur die Einberufung (‚nicht geregelt‘), die Rechtsprechung den Beschluss (`besteht` beim Verlust der Hälfte).
    * @key p36/abs2/satz2 -/
def massnahmenbeschluss36 (s : Sicht34) (haelfteVerloren : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => folgeWenn haelfteVerloren

/-! ## Einberufung auf Verlangen einer Minderheit (§ 37) -/

/-- **§ 37 Abs 1 und § 38 Abs 3 (Minderheit):** Erreichen die Stammeinlagen der Verlangenden den zehnten Teil des Stammkapitals oder den im Vertrag bestimmten geringeren Teil (Zähler, Nenner)? ‚erreichen‘ heißt mindestens. Ein vertraglicher Teil, der nicht geringer als ein Zehntel ist, ändert nichts (Lesart: der Text lässt nur einen geringeren zu; Satz `minderheit37_grenze` mit einem vertraglichen Fünftel). Kein Stammkapital, mehr Einlagen als Stammkapital, ein Nenner 0 oder ein vertraglicher Teil mit Zähler 0 (kein ‚Teil‘; sonst erreichten auch Einlagen von null Euro die Minderheit) sind unmögliche Eingaben (`none`).
    * @key p37/abs1
    * @key p38/abs3 -/
def minderheit37 (stammkapital einlagen : Nat) (vertraglicherTeil : Option (Nat × Nat)) : Option Bool :=
  if stammkapital = 0 ∨ stammkapital < einlagen then none
  else
    let gesetz := decide (stammkapital ≤ 10 * einlagen)
    match vertraglicherTeil with
    | none => some gesetz
    | some (z, n) =>
        if n = 0 ∨ z = 0 then none
        else some (gesetz || (decide (10 * z < n) && decide (z * stammkapital ≤ n * einlagen)))

/-- **§ 37 Abs 1:** Muss die Versammlung ‚ohne Verzug‘ berufen werden? `besteht`, wenn die Minderheit erreicht ist und die Berufung schriftlich unter Angabe des Zweckes verlangt; sonst ‚nicht geregelt‘. `none` wie bei `minderheit37`. ‚ohne Verzug‘ ist keine Zahl.
    * @key p37/abs1 -/
def berufungspflicht37 (stammkapital einlagen : Nat) (vertraglicherTeil : Option (Nat × Nat)) (schriftlich zweckAngegeben : Bool) : Option Ausgang :=
  (minderheit37 stammkapital einlagen vertraglicherTeil).map
    (fun m => if m && schriftlich && zweckAngegeben then .besteht else .nichtGeregelt)

/-- **§ 37 Abs 2 Satz 1 (Frist, ein Rahmen):** ‚innerhalb vierzehn Tagen nach der Aufforderung‘: rechnerisch der vierzehnte Tag nach dem Tag der Aufforderung (der Tag selbst zählt nicht, Annahme), verschoben nach dem Rahmen `r`.
    * @key p37/abs2/satz1 -/
def entsprechungsfristNach37 (r : Regel) (k : Fristkalender) (aufforderung : Datum) : Ende :=
  r.ende k (aufforderung.toTag + 14)

/-- **§ 37 Abs 2 Satz 1 (Frist, offener Rahmen):** Ein Ende am Sonntag oder Feiertag rückt nach § 903 Satz 3 ABGB (`Regel.abgb903`); ob auch ein Samstag verschiebt (Art 5 EuFrÜb, `Regel.art5`), sagt der Text nicht: `offen` dazwischen.
    * @key p37/abs2/satz1 -/
def entsprechungsfrist37 (k : Fristkalender) (aufforderung : Datum) : Ende :=
  let a := entsprechungsfristNach37 .abgb903 k aufforderung
  let z := entsprechungsfristNach37 .art5 k aufforderung
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 37 Abs 2 Satz 1:** Können die Berechtigten am Tag `tag` die Berufung selbst bewirken? Sind keine zur Berufung befugten Organe vorhanden: `besteht`. Sonst, wenn dem Verlangen nicht innerhalb der vierzehn Tage entsprochen wurde (keine Berufung durch das Organ, oder eine nach dem Ende der Frist) und die Frist am Tag `tag` abgelaufen ist: `besteht`; ‚nicht geregelt‘, solange die Frist läuft oder wenn rechtzeitig entsprochen wurde; `offen` zwischen den Enden der beiden Rahmen. Die Befugnis gilt für die Berechtigten des Abs 1 ‚unter Mitteilung des Sachverhaltes‘: ohne Berechtigung oder Mitteilung ‚nicht geregelt‘. Eine spätere Berufung durch die Geschäftsführer nimmt der Berufung durch die Minderheit nach OGH RS0087577 nicht die Wirkung (eine Entsprechung nach der Frist zählt hier wie keine). Ein Tag oder eine Entsprechung vor der Aufforderung ist unmöglich (`none`).
    * @key p37/abs2/satz1 -/
def selbstberufung37 (k : Fristkalender) (verlangenBerechtigt organeVorhanden mitteilungDesSachverhalts : Bool)
    (aufforderung : Datum) (entsprochenAm : Option Datum) (tag : Datum) : Option Ausgang :=
  if tag.toTag < aufforderung.toTag then none
  else if (entsprochenAm.map (fun e => decide (e.toTag < aufforderung.toTag))).getD false then none
  else if !(verlangenBerechtigt && mitteilungDesSachverhalts) then some .nichtGeregelt
  else if !organeVorhanden then some .besteht
  else
    let f := entsprechungsfrist37 k aufforderung
    let abgelaufen := Wertung.nicht (f.rechtzeitig tag.toTag)
    let nichtEntsprochen : Wertung := match entsprochenAm with
      | none => .ja
      | some e => Wertung.nicht (f.rechtzeitig e.toTag)
    some (folgeWenn (Wertung.und abgelaufen nichtEntsprochen))

/-- **§ 37 Abs 2 Satz 2:** ‚In diesem Falle‘ (die Berechtigten haben die Berufung selbst bewirkt) beschließt die Versammlung darüber, ob die Kosten der Einberufung von der Gesellschaft zu tragen sind: Zuständigkeit `besteht`; sonst ‚nicht geregelt‘.
    * @key p37/abs2/satz2 -/
def kostenbeschluss37 (selbstBerufen : Bool) : Ausgang :=
  if selbstBerufen then .besteht else .nichtGeregelt

/-! ## Form, Frist und Ankündigung (§ 38) -/

/-- Wie die Berufung bekanntgemacht wird. -/
inductive Bekanntgabe38 where
  /-- In der durch den Gesellschaftsvertrag bestimmten Form veröffentlicht. -/
  | vertraglicheForm
  /-- Den einzelnen Gesellschaftern mittels rekommandierten Schreibens. -/
  | rekommandiertesSchreiben
  | andere
  deriving DecidableEq, Repr

/-- **§ 38 Abs 1 Satz 1:** Entspricht die Bekanntgabe dem Text? Bestimmt der Vertrag eine Form, ist in ihr zu veröffentlichen (anders: `false`); sonst mittels rekommandierten Schreibens an die einzelnen Gesellschafter. Eine vertragliche Form ohne solche Bestimmung ist unmöglich (`none`).
    * @key p38/abs1/satz1 -/
def formGemaess38 (vertragBestimmtForm : Bool) : Bekanntgabe38 → Option Bool
  | .vertraglicheForm => if vertragBestimmtForm then some true else none
  | .rekommandiertesSchreiben => some (!vertragBestimmtForm)
  | .andere => some false

/-- **§ 38 Abs 1 Satz 2 (Frist):** Der späteste Tag der letzten Verlautbarung oder der Aufgabe der Sendung zur Post: Zwischen ihm und dem Tag der Versammlung müssen mindestens sieben Tage liegen; beide Tage zählen nicht mit (Annahme), rechnerisch also acht Tage vor der Versammlung. Zurückberechnete Frist (`Fristfunktion.rueckwaerts`): Fällt der Tag auf einen Sonntag oder Feiertag, ist offen, ob schon am vorangehenden Werktag aufzugeben ist (`offen` dazwischen).
    * @key p38/abs1/satz2 -/
def spaetesteBerufung38 (k : Fristkalender) (versammlung : Datum) : Ende :=
  Fristfunktion.rueckwaerts.ende k (versammlung.toTag - 8)

/-- **§ 38 Abs 1 Satz 2:** Ist die Berufung mit dem Tag `ausgangstag` (letzte Verlautbarung oder Aufgabe zur Post) rechtzeitig für die Versammlung am Tag `versammlung`? Ein Ausgangstag nach der Versammlung ist unmöglich (`none`).
    * @key p38/abs1/satz2 -/
def berufungRechtzeitig38 (k : Fristkalender) (ausgangstag versammlung : Datum) : Option Wertung :=
  if versammlung.toTag < ausgangstag.toTag then none
  else some ((spaetesteBerufung38 k versammlung).rechtzeitig ausgangstag.toTag)

/-- **§ 38 Abs 1 (ordnungsgemäß berufen, Form und Frist):** `ja`, wenn die Form entspricht und die Frist eingehalten ist; eine Form, die nicht entspricht, macht `nein`. Wer berufen hat (§ 36 Abs 1 Satz 2), prüft `einberufungsbefugt36`. `none` aus `formGemaess38` und `berufungRechtzeitig38`.
    * @key p38/abs1/satz1
    * @key p38/abs1/satz2 -/
def ordnungsgemaessBerufen38 (k : Fristkalender) (vertragBestimmtForm : Bool) (b : Bekanntgabe38) (ausgangstag versammlung : Datum) : Option Wertung :=
  match formGemaess38 vertragBestimmtForm b, berufungRechtzeitig38 k ausgangstag versammlung with
  | some f, some r => some (Wertung.und (Wertung.ofBool f) r)
  | _, _ => none

/-- **§ 38 Abs 2 Satz 1 und 2:** Genügt die Ankündigung eines Gegenstands? Der Zweck (Tagesordnung) ist ‚möglichst bestimmt‘ zu bezeichnen (Wertung; Maßstab nach OGH RS0059753: der Gesellschafter soll sich »ein ausreichendes Bild machen« können); bei beabsichtigten Änderungen des Gesellschaftsvertrags ist zusätzlich deren wesentlicher Inhalt anzugeben (Wertung). Ein im Lauf der Versammlung abgeänderter Antrag bleibt angekündigt, wenn der Gegenstand gehörig angekündigt war (OGH RS0059758, RS0059719); das steckt in der Wertung zum Zweck. Eine eigene Rechtsfolge hat Abs 2 nicht; sie kommt aus Abs 4 (`beschlussMoeglich38`).
    * @key p38/abs2/satz1
    * @key p38/abs2/satz2 -/
def ankuendigungGenuegt38 (zweckBestimmtBezeichnet : Wertung) (aenderungDesVertrags : Bool) (wesentlicherInhaltAngegeben : Wertung) : Wertung :=
  if aenderungDesVertrags then Wertung.und zweckBestimmtBezeichnet wesentlicherInhaltAngegeben
  else zweckBestimmtBezeichnet

/-- **§ 38 Abs 3 (Frist, offener Rahmen):** ‚spätestens am dritten Tage nach dem im Absatze 1 bezeichneten Zeitpunkte‘ (letzte Verlautbarung oder Aufgabe zur Post): rechnerisch drei Tage danach; Rahmen offen zwischen `Regel.abgb903` und `Regel.art5`.
    * @key p38/abs3 -/
def ergaenzungsfrist38 (k : Fristkalender) (ausgangstag : Datum) : Ende :=
  let a := Regel.abgb903.ende k (ausgangstag.toTag + 3)
  let z := Regel.art5.ende k (ausgangstag.toTag + 3)
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 38 Abs 3:** Haben die Gesellschafter das Recht, die Aufnahme von Gegenständen in die Tagesordnung der nächsten Versammlung zu verlangen? Die Minderheit (`minderheit37`) in einer von ihnen unterzeichneten Eingabe unter Anführung der Gründe, wenn das Begehren am Tag `geltendgemacht` spätestens am dritten Tag nach dem Ausgangstag geltend gemacht wird: `besteht` bis zum frühesten Ende, ‚nicht geregelt‘ nach dem spätesten, `offen` dazwischen. Fehlt Minderheit, Unterschrift oder Begründung: ‚nicht geregelt‘. `none` wie bei `minderheit37`.
    * @key p38/abs3 -/
def ergaenzungsverlangen38 (k : Fristkalender) (stammkapital einlagen : Nat) (vertraglicherTeil : Option (Nat × Nat))
    (unterzeichnet gruendeAngefuehrt : Bool) (ausgangstag geltendgemacht : Datum) : Option Ausgang :=
  (minderheit37 stammkapital einlagen vertraglicherTeil).map
    (fun m => if m && unterzeichnet && gruendeAngefuehrt
      then folgeWenn ((ergaenzungsfrist38 k ausgangstag).rechtzeitig geltendgemacht.toTag)
      else .nichtGeregelt)

/-- **§ 38 Abs 4 Satz 1 (Frist der Ankündigung):** Ein Gegenstand muss ‚wenigstens drei Tage vor der Versammlung‘ angekündigt sein: spätestens am dritten Tag vor der Versammlung (Annahme zur Zählweise), zurückberechnet (`Fristfunktion.rueckwaerts`).
    * @key p38/abs4/satz1 -/
def spaetesteAnkuendigung38 (k : Fristkalender) (versammlung : Datum) : Ende :=
  Fristfunktion.rueckwaerts.ende k (versammlung.toTag - 3)

/-- **§ 38 Abs 4 Satz 1 (Mangel):** Ist die Versammlung ordnungsgemäß berufen und der Gegenstand rechtzeitig, in der für die Berufung vorgeschriebenen Weise und genügend angekündigt? Ohne Ankündigung (`none` als Tag): `nein`. Eine Ankündigung nach der Versammlung ist unmöglich (`none`).
    * @key p38/abs4/satz1 -/
def mangelfrei38 (k : Fristkalender) (ordnungsgemaessBerufen : Wertung) (ankuendigung : Option Datum) (inVorgeschriebenerWeise : Bool)
    (ankuendigungGenuegt : Wertung) (versammlung : Datum) : Option Wertung :=
  match ankuendigung with
  | none => some .nein
  | some a =>
      if versammlung.toTag < a.toTag then none
      else some (Wertung.und ordnungsgemaessBerufen
        (Wertung.und (Wertung.ofBool inVorgeschriebenerWeise)
          (Wertung.und ((spaetesteAnkuendigung38 k versammlung).rechtzeitig a.toTag) ankuendigungGenuegt)))

/-- Was in der Versammlung geschieht (§ 38 Abs 4 und 5). -/
inductive Handlung38 where
  /-- Ein Beschluss über einen Gegenstand. -/
  | beschluss
  /-- Der in der Versammlung beantragte Beschluss auf Berufung einer neuerlichen Versammlung (Abs 4 Satz 2). -/
  | beschlussNeueVersammlung
  /-- Die Stellung eines Antrags (Abs 5). -/
  | antrag
  /-- Eine Verhandlung ohne Beschlussfassung (Abs 5). -/
  | verhandlungOhneBeschluss
  deriving DecidableEq, Repr

/-- **§ 38 Abs 4 Satz 2 und Abs 5:** Bedarf es der Ankündigung? Für einen Beschluss `besteht` das Erfordernis (Abs 4 Satz 1); für den Beschluss auf Berufung einer neuerlichen Versammlung sind ‚diese Voraussetzungen … nicht erforderlich‘, für Anträge und Verhandlungen ohne Beschlussfassung ‚bedarf es der Ankündigung nicht‘: `ausgeschlossen`.
    * @key p38/abs4/satz2
    * @key p38/abs5 -/
def ankuendigungErforderlich38 : Handlung38 → Ausgang
  | .beschluss => .besteht
  | .beschlussNeueVersammlung => .ausgeschlossen
  | .antrag => .ausgeschlossen
  | .verhandlungOhneBeschluss => .ausgeschlossen

/-- **§ 38 Abs 4 Satz 1 und 2 (Wortlaut):** Ist die Versammlung nicht ordnungsgemäß berufen oder der Gegenstand nicht gehörig angekündigt, ‚so können Beschlüsse nur gefasst werden, wenn sämtliche Gesellschafter anwesend oder vertreten sind‘. Notwendige Bedingung (`notwendigeBedingung`): mangelfrei oder alle anwesend oder vertreten; fehlt beides, `ausgeschlossen`, sonst ‚nicht geregelt‘ (ob der Beschluss zustande kommt, regeln §§ 34 und 39). Für den Beschluss auf neuerliche Berufung, Anträge und Verhandlungen schränkt Abs 4 nichts ein (‚nicht geregelt‘).
    * @key p38/abs4/satz1
    * @key p38/abs4/satz2 -/
def beschlussMoeglich38 (h : Handlung38) (mangelfrei : Wertung) (alleAnwesendOderVertreten : Bool) : Ausgang :=
  match h with
  | .beschluss => notwendigeBedingung (Wertung.oder mangelfrei (Wertung.ofBool alleAnwesendOderVertreten))
  | _ => .nichtGeregelt

/-- Die Folge eines feststehenden Einberufungs- oder Ankündigungsmangels für einen Beschluss. -/
inductive Folge38 where
  /-- Abs 4 steht dem Beschluss nicht entgegen. -/
  | keineSchranke
  /-- Der Beschluss kann nicht gefasst werden (Wortlaut). -/
  | keinBeschluss
  /-- Der Beschluss kommt zustande, ist aber anfechtbar (Rechtsprechung). -/
  | anfechtbar
  deriving DecidableEq, Repr

/-- **§ 38 Abs 4 Satz 1, Wortlaut und Rechtsprechung:** Folge eines feststehenden Mangels (`mangel`). Nach dem Wortlaut: alle anwesend oder vertreten `keineSchranke`, sonst `keinBeschluss`. Nach der Rechtsprechung: OGH RS0059958, die Versammlung kann ihre Beschlüsse, »wenn alle Gesellschafter gleichzeitig anwesend sind und keiner der Fassung von Beschlüssen widerspricht, auch im Rahmen formloser Zusammenkünfte fassen« (`keineSchranke`); sonst machen Einberufungs- und Ankündigungsmängel den Beschluss nach OGH RS0111765 »nur anfechtbar, nicht aber von Anfang an unwirksam« (`anfechtbar`). Ohne Mangel `keineSchranke`. Alle gleichzeitig anwesend, aber nicht alle anwesend oder vertreten, ist unmöglich (`none`).
    * @key p38/abs4/satz1 -/
def folgeDesMangels38 (s : Sicht34) (mangel alleAnwesendOderVertreten alleGleichzeitigAnwesend widerspruch : Bool) : Option Folge38 :=
  if alleGleichzeitigAnwesend && !alleAnwesendOderVertreten then none
  else if !mangel then some .keineSchranke
  else match s with
    | .wortlaut => some (if alleAnwesendOderVertreten then .keineSchranke else .keinBeschluss)
    | .rechtsprechung => some (if alleGleichzeitigAnwesend && !widerspruch then .keineSchranke else .anfechtbar)

/-- **§ 38 Abs 6:** Zur Beschlussfähigkeit ist ‚erforderlich‘, dass wenigstens der zehnte Teil des Stammkapitals vertreten ist, soweit Gesetz oder Vertrag nichts anderes bestimmen: notwendige Bedingung (fehlt sie, `ausgeschlossen`; erfüllt ‚nicht geregelt‘); bei abweichender Bestimmung ‚nicht geregelt‘. Nach OGH RS0059780 kommt es nur darauf an, dass das Mindestkapital vertreten ist, nicht darauf, dass es zur Ausübung des Stimmrechts zum Tagesordnungspunkt berechtigt ist: Der Teil ohne Stimmrecht zählt mit (Satz `ohne_stimmrecht_unerheblich38`). Kein Stammkapital, mehr vertretenes als Stammkapital oder mehr Kapital ohne Stimmrecht als vertreten ist unmöglich (`none`).
    * @key p38/abs6 -/
def beschlussfaehig38 (gesetzOderVertragBestimmtAnderes : Bool) (stammkapital vertreten vertretenOhneStimmrecht : Nat) : Option Ausgang :=
  if stammkapital = 0 ∨ stammkapital < vertreten ∨ vertreten < vertretenOhneStimmrecht then none
  else if gesetzOderVertragBestimmtAnderes then some .nichtGeregelt
  else some (notwendigeBedingung (Wertung.ofBool (decide (stammkapital ≤ 10 * vertreten))))

/-- **§ 38 Abs 7 (Pflicht):** Im Fall der Beschlussunfähigkeit ist eine zweite Versammlung zu berufen: `besteht`; sonst ‚nicht geregelt‘.
    * @key p38/abs7 -/
def zweiteBerufung38 (beschlussunfaehig : Bool) : Ausgang :=
  if beschlussunfaehig then .besteht else .nichtGeregelt

/-- **§ 38 Abs 7 (Beschlussfähigkeit der zweiten Versammlung):** Sie ist auf die Gegenstände der früheren Versammlung ‚beschränkt‘ (ein anderer Gegenstand: `ausgeschlossen`) und, wenn der Vertrag nichts anderes bestimmt, ohne Rücksicht auf das vertretene Stammkapital beschlussfähig (`besteht`). Ob das auch gilt, wenn bei der Berufung der Hinweis auf die Beschlussunfähigkeit fehlt, sagt der Text nicht (`offen`). Bestimmt der Vertrag anderes: ‚nicht geregelt‘.
    * @key p38/abs7 -/
def zweiteVersammlung38 (vertragBestimmtAnderes gegenstandDerFrueheren hinweisAufBeschlussunfaehigkeit : Bool) : Ausgang :=
  if !gegenstandDerFrueheren then .ausgeschlossen
  else if vertragBestimmtAnderes then .nichtGeregelt
  else if hinweisAufBeschlussunfaehigkeit then .besteht
  else .offen

/-! ## Beschlussfassung und Stimmrecht (§ 39) -/

/-- **§ 39 Abs 1:** Die erforderliche Mehrheit: die einfache Mehrheit, ‚soweit das Gesetz oder der Gesellschaftsvertrag nichts anderes bestimmt‘ (`none`: es bestimmt nichts).
    * @key p39/abs1 -/
def erforderlicheMehrheit39 (abweichend : Option Mehrheit) : Mehrheit :=
  abweichend.getD .einfach

/-- Ob Enthaltungen ‚abgegebene Stimmen‘ sind (Lesart, keine Voreinstellung). -/
inductive Enthaltung39 where
  | nichtAbgegeben
  | abgegeben
  deriving DecidableEq, Repr

/-- **§ 39 Abs 1 (eine Lesart):** Ist der Beschluss mit der Mehrheit `m` der abgegebenen Stimmen angenommen (`Gesellschafter.angenommen`)? Zählen Enthaltungen als abgegeben, wirken sie wie Nein-Stimmen.
    * @key p39/abs1 -/
def angenommenNach39 (l : Enthaltung39) (m : Mehrheit) (ja nein enthaltungen : Nat) : Bool :=
  match l with
  | .nichtAbgegeben => Gesellschafter.angenommen m ja nein
  | .abgegeben => Gesellschafter.angenommen m ja (nein + enthaltungen)

/-- **§ 39 Abs 1 (offene Lesart):** Angenommen nach beiden Lesarten `ja`, nach keiner `nein`, sonst `offen`.
    * @key p39/abs1 -/
def angenommen39 (m : Mehrheit) (ja nein enthaltungen : Nat) : Wertung :=
  let x := angenommenNach39 .nichtAbgegeben m ja nein enthaltungen
  let y := angenommenNach39 .abgegeben m ja nein enthaltungen
  if x = y then Wertung.ofBool x else .offen

/-- **§ 39 Abs 2 Satz 1 und 2:** Die Stimmen eines Gesellschafters. Ohne Bestimmung des Vertrags gewähren je zehn Euro der übernommenen Stammeinlage eine Stimme, Bruchteile zählen nicht (`Gesellschafter.stimmen`, Cent); eine Stammeinlage unter 70 Euro (§ 6 Abs 1 Satz 2, `Gruendung.mindestStammeinlage`) ist unmöglich (`none`). Bestimmt der Vertrag eine andere Zahl, gilt sie; ‚jedem Gesellschafter muß aber mindestens eine Stimme zustehen‘: null Stimmen verletzen den Satz (`none`; welche Stimmen dann gelten, sagt der Text nicht).
    * @key p39/abs2/satz1
    * @key p39/abs2/satz2 -/
def stimmen39 (vertraglicheStimmen : Option Nat) (stammeinlage : Nat) : Option Nat :=
  match vertraglicheStimmen with
  | none => if stammeinlage < Gruendung.mindestStammeinlage then none else some (Gesellschafter.stimmen stammeinlage)
  | some v => if v = 0 then none else some v

/-- Wer das Stimmrecht für einen Gesellschafter ausübt (§ 39 Abs 3). -/
inductive Vertreter39 where
  | bevollmaechtigter
  /-- Gesetzlicher Vertreter einer nicht handlungsfähigen Person. -/
  | gesetzlicherVertreter
  /-- Statutarischer Vertreter einer juristischen Person. -/
  | statutarischerVertreter
  deriving DecidableEq, Repr

/-- **§ 39 Abs 3 Satz 1 bis 3:** Ist der Vertreter zur Ausübung des Stimmrechts zuzulassen? Ein Bevollmächtigter ist zulässig (Satz 1), ‚doch bedarf es hiezu‘ einer schriftlichen, auf die Ausübung dieses Rechts lautenden Vollmacht (Satz 2, notwendige Bedingung): mit ihr `besteht`, ohne sie `ausgeschlossen`. Nach OGH RS0025363 muss die Spezialvollmacht nicht die bestimmte Versammlung nennen. Gesetzliche und statutarische Vertreter ‚müssen … zugelassen werden und bedürfen hiezu keiner Vollmacht‘ (Satz 3): `besteht`.
    * @key p39/abs3/satz1
    * @key p39/abs3/satz2
    * @key p39/abs3/satz3 -/
def zulassung39 (v : Vertreter39) (vollmachtSchriftlich aufAusuebungLautend : Bool) : Ausgang :=
  match v with
  | .bevollmaechtigter => if vollmachtSchriftlich && aufAusuebungLautend then .besteht else .ausgeschlossen
  | .gesetzlicherVertreter => .besteht
  | .statutarischerVertreter => .besteht

/-- **§ 39 Abs 4 Satz 1 und 2, Abs 5:** Hat der Gesellschafter bei der Beschlussfassung das Stimmrecht? Wer durch den Beschluss von einer Verpflichtung befreit oder wem ein Vorteil zugewendet werden soll (Wertung), hat ‚weder im eigenen noch im fremden Namen das Stimmrecht‘ (`ausgeschlossen`, für jede Stimme, die er abgibt); ebenso beim Beschluss über ein Rechtsgeschäft mit ihm oder die Einleitung oder Erledigung eines Rechtsstreits zwischen ihm und der Gesellschaft. Soll er selbst zum Geschäftsführer, Aufsichtsrat oder Liquidator bestellt oder als solcher abberufen werden, ist er ‚nicht beschränkt‘ (Abs 5: `besteht`, auch wenn zugleich ein Fall des Abs 4 vorliegt). Sonst regeln Abs 4 und 5 nichts.
    * @key p39/abs4/satz1
    * @key p39/abs4/satz2
    * @key p39/abs5 -/
def stimmrecht39 (befreiungOderVorteil : Wertung) (rechtsgeschaeftOderRechtsstreit bestellungOderAbberufungAlsOrgan : Bool) : Ausgang :=
  if bestellungOderAbberufungAlsOrgan then .besteht
  else if rechtsgeschaeftOderRechtsstreit then .ausgeschlossen
  else ausschlussWenn befreiungOderVorteil

/-- Die Stimme eines Geschäftsanteils. -/
inductive Stimme39 where
  | ja
  | nein
  | enthaltung
  deriving DecidableEq, Repr

/-- **OGH RS0127332 (zu § 39 Abs 2):** »Das Stimmrecht für einen Geschäftsanteil kann grundsätzlich nur einheitlich ausgeübt werden.« und »Eine uneinheitliche Stimmabgabe ist als Stimmenthaltung zu werten.« Alle Stimmen des Anteils mit Ja: `ja`; alle mit Nein: `nein`; sonst (geteilt oder nicht alle abgegeben) `enthaltung`. Ein Anteil ohne Stimmen oder mehr abgegebene als vorhandene Stimmen ist unmöglich (`none`).
    * @key p39/abs2/satz1 -/
def stimmeDesAnteils39 (stimmen jaStimmen neinStimmen : Nat) : Option Stimme39 :=
  if stimmen = 0 ∨ stimmen < jaStimmen + neinStimmen then none
  else if jaStimmen = stimmen then some .ja
  else if neinStimmen = stimmen then some .nein
  else some .enthaltung

/-- Das Ergebnis einer Abstimmung, an der vom Stimmrecht Ausgeschlossene mitgewirkt haben. -/
inductive Beschluss39 where
  | angenommen
  | abgelehnt
  /-- Angenommen unter Mitzählen der Stimmen Ausgeschlossener, anfechtbar. -/
  | angenommenAnfechtbar
  /-- Die Rechtsprechung sagt zu diesem Fall nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 39 Abs 4, Wortlaut und Rechtsprechung:** Haben vom Stimmrecht Ausgeschlossene mit Ja oder Nein gestimmt, zählen ihre Stimmen nach dem Wortlaut (‚hat … das Stimmrecht‘ nicht) nicht mit. Nach OGH RS0059834 ist ihre Stimmabgabe »nicht ungültig, sondern ein unter Mitberücksichtigung der Stimme gefasster Beschluss zustandegekommen, der anfechtbar ist«: mit den Stimmen angenommen `angenommenAnfechtbar`; zu einem so abgelehnten Antrag sagt der Rechtssatz nichts (‚nicht geregelt‘). Ohne Stimmen Ausgeschlossener rechnen beide gleich. Mehr Stimmen Ausgeschlossener als Ja- bzw. Nein-Stimmen ist unmöglich (`none`).
    * @key p39/abs4/satz1
    * @key p39/abs4/satz2 -/
def beschlussMitAusgeschlossenen39 (s : Sicht34) (m : Mehrheit) (ja nein ausgeschlosseneJa ausgeschlosseneNein : Nat) : Option Beschluss39 :=
  if ja < ausgeschlosseneJa ∨ nein < ausgeschlosseneNein then none
  else match s with
    | .wortlaut =>
        some (if Gesellschafter.angenommen m (ja - ausgeschlosseneJa) (nein - ausgeschlosseneNein) then .angenommen else .abgelehnt)
    | .rechtsprechung =>
        if ausgeschlosseneJa + ausgeschlosseneNein = 0 then
          some (if Gesellschafter.angenommen m ja nein then .angenommen else .abgelehnt)
        else some (if Gesellschafter.angenommen m ja nein then .angenommenAnfechtbar else .nichtGeregelt)

/-- **OGH RS0123708 (zu § 39 Abs 4):** »führt nicht unbedingt, sondern nur dann zum Ruhen des der Rechtsgemeinschaft zustehenden Stimmrechts, wenn eine von der Interessenkollision ungetrübte Stimmabgabe nicht zu erwarten ist.« (Stimmrechtsausschluss eines einzelnen Mitglieds) Ruhen (`ausgeschlossen`), wenn ein Mitglied ausgeschlossen und eine ungetrübte Stimmabgabe nicht zu erwarten ist (Wertung); sonst ‚nicht geregelt‘.
    * @key p39/abs4/satz1 -/
def stimmrechtDerGemeinschaft39 (mitgliedAusgeschlossen : Bool) (ungetruebteStimmabgabeZuErwarten : Wertung) : Ausgang :=
  if mitgliedAusgeschlossen then ausschlussWenn (Wertung.nicht ungetruebteStimmabgabeZuErwarten) else .nichtGeregelt

/-! ## Sätze zu § 34 -/

/-- § 34 Abs 1: In der Versammlung immer; schriftlich nur mit dem schriftlichen Einverständnis aller; kein Gesellschafter unmöglich. -/
theorem weg34_beispiele :
    wegZulaessig34 .wortlaut .generalversammlung 3 false false = some .besteht ∧
    wegZulaessig34 .wortlaut .schriftlicheAbstimmung 3 true true = some .besteht ∧
    wegZulaessig34 .wortlaut .schriftlicheAbstimmung 3 false true = some .ausgeschlossen ∧
    wegZulaessig34 .wortlaut .schriftlicheAbstimmung 3 true false = some .ausgeschlossen ∧
    wegZulaessig34 .rechtsprechung .schriftlicheAbstimmung 3 true false = some .ausgeschlossen ∧
    wegZulaessig34 .wortlaut .zustimmungZurBestimmung 3 true true = some .besteht ∧
    wegZulaessig34 .rechtsprechung .zustimmungZurBestimmung 3 false false = some .ausgeschlossen ∧
    wegZulaessig34 .rechtsprechung .entschliessungDesAlleinigen 2 true true = some .nichtGeregelt ∧
    wegZulaessig34 .wortlaut .generalversammlung 0 true true = none := by decide

/-- **Wortlaut und Rechtsprechung (§ 34 Abs 1, RS0059949, RS0135459):** Stimmen alle der Bestimmung formlos zu, ist das nach dem Wortlaut ausgeschlossen (es fehlt die Schriftform), nach der Rechtsprechung zulässig. Die Entschließung des alleinigen Gesellschafters regelt der Wortlaut nicht, die Rechtsprechung lässt sie zu. -/
theorem foermlichkeit34_wortlaut_und_rechtsprechung :
    wegZulaessig34 .wortlaut .zustimmungZurBestimmung 3 true false = some .ausgeschlossen ∧
    wegZulaessig34 .rechtsprechung .zustimmungZurBestimmung 3 true false = some .besteht ∧
    wegZulaessig34 .wortlaut .entschliessungDesAlleinigen 1 false false = some .nichtGeregelt ∧
    wegZulaessig34 .rechtsprechung .entschliessungDesAlleinigen 1 false false = some .besteht := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 34 Abs 1, für alle Eingaben):** Mit schriftlichem Einverständnis ist die schriftliche Abstimmung hier genau dann zulässig, wenn `Gesellschafter.schriftlichZulaessig` sie zulässt. Abweichung: Das alte Modul kennt die Schriftform des Einverständnisses, die Zustimmung zur Bestimmung und die Sicht der Rechtsprechung nicht. -/
theorem weg34_wie_gesellschafter (a : Bool) (n : Nat) (hn : 1 ≤ n) :
    (wegZulaessig34 .wortlaut .schriftlicheAbstimmung n a true = some .besteht ↔ Gesellschafter.schriftlichZulaessig a = true) := by
  have h : n ≠ 0 := by omega
  cases a <;> simp [wegZulaessig34, h, Gesellschafter.schriftlichZulaessig]

/-- **Abgleich mit `FlexKapGG.Anteile` (§ 34 Abs 1, für alle Eingaben):** Ohne die Lockerung des § 7 FlexKapGG ist die schriftliche Abstimmung dort genau dann zulässig, wenn sie hier mit schriftlichem Einverständnis zulässig ist; mit der Lockerung lässt § 7 FlexKapGG sie auch ohne Einverständnis zu, was § 34 Abs 1 GmbHG ausschließt. -/
theorem weg34_wie_flex (a t : Bool) :
    (FlexKapGG.Anteile.schriftlichZulaessigFlex false a t = true ↔
      wegZulaessig34 .wortlaut .schriftlicheAbstimmung 1 a true = some .besteht) ∧
    FlexKapGG.Anteile.schriftlichZulaessigFlex true false true = true ∧
    wegZulaessig34 .wortlaut .schriftlicheAbstimmung 1 false true = some .ausgeschlossen := by
  cases a <;> cases t <;> decide

/-- § 34 Abs 2: 100 Stimmen, 51 Ja: einfache Mehrheit; 50 Ja nicht; drei Viertel: 75 Ja ja, 74 nicht; mehr Ja als Stimmen unmöglich. Sind 20 Stimmen ausgeschlossen, hat ein Beschluss mit 45 Ja nach dem Nenner ohne die Ausgeschlossenen (80) die Mehrheit, nach allen Stimmen (100) nicht: `offen`. -/
theorem schriftlich34_beispiele :
    schriftlichAngenommen34 .einfach 100 0 51 = some .ja ∧ schriftlichAngenommen34 .einfach 100 0 50 = some .nein ∧
    schriftlichAngenommen34 .dreiViertel 100 0 75 = some .ja ∧ schriftlichAngenommen34 .dreiViertel 100 0 74 = some .nein ∧
    schriftlichAngenommen34 .einfach 100 0 101 = none ∧ schriftlichAngenommen34 .einfach 100 20 81 = none ∧
    schriftlichAngenommenNach34 .alleStimmen .einfach 100 20 45 = some false ∧
    schriftlichAngenommenNach34 .ohneAusgeschlossene .einfach 100 20 45 = some true ∧
    schriftlichAngenommen34 .einfach 100 20 45 = some .offen ∧
    schriftlichAngenommen34 .einfach 100 20 51 = some .ja ∧ schriftlichAngenommen34 .einfach 100 20 40 = some .nein ∧
    schriftlichAngenommen34 .einstimmig 10 0 10 = some .ja ∧ schriftlichAngenommen34 .einstimmig 10 0 9 = some .nein := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 34 Abs 2, für alle Eingaben):** Ohne ausgeschlossene Stimmen rechnet die einfache Mehrheit bei schriftlicher Abstimmung wie `Gesellschafter.schriftlichEinfach`. -/
theorem schriftlich34_wie_gesellschafter (g j : Nat) (h : j ≤ g) :
    schriftlichAngenommenNach34 .alleStimmen .einfach g 0 j = some (Gesellschafter.schriftlichEinfach g j) := by
  have h1 : ¬ g < 0 + j := by omega
  simp only [schriftlichAngenommenNach34, h1, ite_false, Gesellschafter.angenommen, Gesellschafter.schriftlichEinfach]
  congr 1
  apply decide_eq_decide.mpr
  omega

/-- **Satz (§ 34 Abs 2 ist strenger, für alle Mehrheiten und Eingaben):** Was schriftlich nach der Gesamtzahl aller Stimmen angenommen ist, wäre in der Versammlung bei denselben Ja-Stimmen und höchstens den übrigen Stimmen als Nein ebenfalls angenommen (`Gesellschafter.angenommen`). -/
theorem schriftlich34_strenger (m : Mehrheit) (g j nein : Nat) (h : j + nein ≤ g)
    (hs : schriftlichAngenommenNach34 .alleStimmen m g 0 j = some true) : Gesellschafter.angenommen m j nein = true := by
  have h1 : ¬ g < 0 + j := by omega
  simp only [schriftlichAngenommenNach34, h1, ite_false, Option.some.injEq] at hs
  cases m <;> simp only [Gesellschafter.angenommen, Bool.and_eq_true, decide_eq_true_eq] at hs ⊢ <;> omega

/-! ## Sätze zu § 35 -/

/-- Muster eines Falls nach § 35 Abs 1 (Stammkapital 35 000 Euro, Vergütung 7 000,01 Euro, dauernd zum Geschäftsbetrieb, keine Zwangsversteigerung, Gewinnverteilung vorbehalten, Vertretung möglich). -/
def musterFall35 : Fall35 :=
  { gegenstand := .anlagenvertrag, gewinnverteilungVorbehalten := true, vertretungDurchGeschaeftsfuehrerOderAufsichtsrat := true,
    dauerndZumGeschaeftsbetrieb := .ja, stammkapital := 3500000, verguetung := 700001, liegenschaftInZwangsversteigerung := false }

/-- **Grenze (§ 35 Abs 1 Z 7):** Stammkapital 35 000 Euro: eine Vergütung von 7 000,01 Euro übersteigt den fünften Teil, genau 7 000 Euro nicht; Zwangsversteigerung ausgenommen; offene Wertung bleibt offen. Gewinnverteilung nur bei Vorbehalt; Prozessvertreter nur ohne Vertretung durch Geschäftsführer und Aufsichtsrat. -/
theorem abs1_35_grenze :
    unterliegtAbs1_35 musterFall35 = .ja ∧ unterliegtAbs1_35 { musterFall35 with verguetung := 700000 } = .nein ∧
    unterliegtAbs1_35 { musterFall35 with liegenschaftInZwangsversteigerung := true } = .nein ∧
    unterliegtAbs1_35 { musterFall35 with dauerndZumGeschaeftsbetrieb := .offen } = .offen ∧
    unterliegtAbs1_35 { musterFall35 with gegenstand := .verteilungBilanzgewinn } = .ja ∧
    unterliegtAbs1_35 { musterFall35 with gegenstand := .verteilungBilanzgewinn, gewinnverteilungVorbehalten := false } = .nein ∧
    unterliegtAbs1_35 { musterFall35 with gegenstand := .prozessvertreter } = .nein ∧
    unterliegtAbs1_35 { musterFall35 with gegenstand := .prozessvertreter, vertretungDurchGeschaeftsfuehrerOderAufsichtsrat := false } = .ja ∧
    unterliegtAbs1_35 { musterFall35 with gegenstand := .prokuraOderHandelsvollmacht } = .ja ∧
    unterliegtAbs1_35 { musterFall35 with gegenstand := .anderer } = .nein := by decide

/-- **Grenze (§ 35 Abs 2 Satz 2):** Eintragung am 8. 12. 2026: Ein Anlagenvertrag bis 8. 12. 2028 braucht den Beschluss trotz Entzug durch den Vertrag (`besteht`), ab 9. 12. 2028 nicht mehr (`ausgeschlossen`); vor der Eintragung `none`. Die Entlastung (Z 1) bleibt immer, die Einforderung von Einzahlungen (Z 2) kann der Vertrag entziehen. Ein anderer Gegenstand nur mit Zuweisung. -/
theorem abs2_35_grenze :
    beschlusserfordernis35 (argKalender .offen) musterFall35 .entzieht ⟨2026, 12, 8⟩ ⟨2028, 12, 8⟩ = some .besteht ∧
    beschlusserfordernis35 (argKalender .offen) musterFall35 .entzieht ⟨2026, 12, 8⟩ ⟨2028, 12, 9⟩ = some .ausgeschlossen ∧
    beschlusserfordernis35 (argKalender .offen) musterFall35 .entzieht ⟨2026, 12, 8⟩ ⟨2026, 12, 8⟩ = some .besteht ∧
    beschlusserfordernis35 (argKalender .offen) musterFall35 .entzieht ⟨2026, 12, 8⟩ ⟨2026, 12, 7⟩ = none ∧
    beschlusserfordernis35 (argKalender .offen) musterFall35 .schweigt ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .besteht ∧
    beschlusserfordernis35 (argKalender .offen) { musterFall35 with gegenstand := .entlastung } .entzieht ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .besteht ∧
    beschlusserfordernis35 (argKalender .offen) { musterFall35 with gegenstand := .einforderungVonEinzahlungen } .entzieht ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .ausgeschlossen ∧
    beschlusserfordernis35 (argKalender .offen) { musterFall35 with gegenstand := .einforderungVonEinzahlungen } .weistZu ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .besteht ∧
    beschlusserfordernis35 (argKalender .offen) { musterFall35 with gegenstand := .anderer } .weistZu ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .besteht ∧
    beschlusserfordernis35 (argKalender .offen) { musterFall35 with gegenstand := .anderer } .entzieht ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .nichtGeregelt ∧
    beschlusserfordernis35 (argKalender .offen) { musterFall35 with verguetung := 700000 } .entzieht ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .nichtGeregelt ∧
    beschlusserfordernis35 (argKalender .offen) { musterFall35 with dauerndZumGeschaeftsbetrieb := .offen } .entzieht ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .offen ∧
    beschlusserfordernis35 (argKalender .offen) { musterFall35 with gegenstand := .verteilungBilanzgewinn, gewinnverteilungVorbehalten := false } .schweigt ⟨2026, 12, 8⟩ ⟨2030, 1, 1⟩ = some .nichtGeregelt ∧
    zwingend35 (argKalender .offen) .einforderungVonEinzahlungen ⟨2026, 12, 8⟩ ⟨2027, 1, 1⟩ = some .nein := by
  decide +kernel

/-- **Satz (§ 35 Abs 2 Satz 2, ‚immer‘, für alle Eingaben):** Für Feststellung des Jahresabschlusses, Entlastung, Rückzahlung von Nachschüssen und Ersatzansprüche ändert ein Entzug durch den Vertrag nichts. -/
theorem immer35 (k : Fristkalender) (f : Fall35) (e a : Datum)
    (hg : f.gegenstand = .feststellungJahresabschluss ∨ f.gegenstand = .entlastung ∨
      f.gegenstand = .rueckzahlungVonNachschuessen ∨ f.gegenstand = .ersatzansprueche) :
    beschlusserfordernis35 k f .entzieht e a = beschlusserfordernis35 k f .schweigt e a := by
  rcases hg with h | h | h | h <;> simp [beschlusserfordernis35, zwingend35, h]

/-- **Wortlaut und Rechtsprechung (§ 35, RS0059962):** Einen nicht genannten Gegenstand an sich zu ziehen regelt der Wortlaut nicht; nach der Rechtsprechung besteht die Befugnis, wenn die Satzung nichts anderes bestimmt. -/
theorem allzustaendigkeit35 :
    ansichziehen35 .wortlaut false = .nichtGeregelt ∧ ansichziehen35 .rechtsprechung false = .besteht ∧
    ansichziehen35 .rechtsprechung true = .nichtGeregelt ∧ ansichziehen35 .wortlaut true = .nichtGeregelt := by decide

/-- **Grenze (§ 35 Abs 1 Z 7 Satz 2):** 75 Ja gegen 25 Nein sind drei Viertel (‚nicht geregelt‘: die Bedingung ist erfüllt), 74 gegen 26 nicht (`ausgeschlossen`); ohne Stimmen `ausgeschlossen`. -/
theorem z7_mehrheit35_grenze :
    mehrheitZ7_35 75 25 = .nichtGeregelt ∧ mehrheitZ7_35 74 26 = .ausgeschlossen ∧ mehrheitZ7_35 3 1 = .nichtGeregelt ∧
    mehrheitZ7_35 0 0 = .ausgeschlossen := by decide

/-- **§ 35 Abs 1 Z 1, Frist auf den Tag:** Geschäftsjahr ab 1. 1. 2026: letzter Tag Montag, 31. 8. 2026; ein Beschluss am 31. 8. ist fristgerecht, am 1. 9. nicht; am ersten Tag des Geschäftsjahrs fristgerecht; vor dem Beginn `none`. -/
theorem frist35_grenze :
    achtMonateEnde35 kalender2026 ⟨2026, 1, 1⟩ = .am (tagNr 2026 8 31) ∧
    fristgerechtZ1_35 kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 8, 31⟩ = some .ja ∧
    fristgerechtZ1_35 kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    fristgerechtZ1_35 kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    fristgerechtZ1_35 kalender2026 ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = none := by decide

/-- **§ 35 Abs 1 Z 1, Fristende auf einem Feiertag (Rahmen offen):** Geschäftsjahr ab 9. 4. 2026: rechnerisch letzter Tag Dienstag, 8. 12. 2026 (Feiertag). Ohne Verschiebung bleibt es der 8. 12., nach Art 5 EuFrÜb Mittwoch, 9. 12.; ein Beschluss am 9. 12. ist `offen`, am 10. 12. nicht fristgerecht. -/
theorem frist35_feiertag :
    achtMonateEndeNach35 .keine kalender2026 ⟨2026, 4, 9⟩ = .am (tagNr 2026 12 8) ∧
    achtMonateEndeNach35 .art5 kalender2026 ⟨2026, 4, 9⟩ = .am (tagNr 2026 12 9) ∧
    achtMonateEnde35 kalender2026 ⟨2026, 4, 9⟩ = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    fristgerechtZ1_35 kalender2026 ⟨2026, 4, 9⟩ ⟨2026, 12, 8⟩ = some .ja ∧
    fristgerechtZ1_35 kalender2026 ⟨2026, 4, 9⟩ ⟨2026, 12, 9⟩ = some .offen ∧
    fristgerechtZ1_35 kalender2026 ⟨2026, 4, 9⟩ ⟨2026, 12, 10⟩ = some .nein := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 35 Abs 1 Z 1, Abweichung):** `Gesellschafter.jahresabschlussFristOk` zählt ganze Monate seit Beginn des Geschäftsjahrs. Ein Beschluss am 15. 9. 2026 (Geschäftsjahr ab 1. 1. 2026) liegt acht volle Monate nach dem Beginn und ist dort fristgerecht, hier nicht; am 31. 8. stimmen beide überein. -/
theorem frist35_abweichung_gesellschafter :
    Gesellschafter.jahresabschlussFristOk 8 = true ∧ fristgerechtZ1_35 kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 9, 15⟩ = some .nein ∧
    Gesellschafter.jahresabschlussFristOk 7 = true ∧ fristgerechtZ1_35 kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 8, 31⟩ = some .ja ∧
    Gesellschafter.jahresabschlussFristOk 9 = false ∧ fristgerechtZ1_35 kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 10, 1⟩ = some .nein := by decide

/-! ## Sätze zu § 36 -/

/-- § 36 Abs 1: Ort und Einberufer. -/
theorem ort36_beispiele :
    ortEntspricht36 false .sitz = some .ja ∧ ortEntspricht36 true .sitz = some .offen ∧
    ortEntspricht36 true .imVertragBestimmterOrt = some .ja ∧ ortEntspricht36 false .imVertragBestimmterOrt = none ∧
    ortEntspricht36 false .andererOrt = some .nein ∧ ortEntspricht36 true .andererOrt = some .nein ∧
    einberufungsbefugt36 .geschaeftsfuehrer = .besteht ∧ einberufungsbefugt36 .andereNachGesetzOderVertragBefugte = .besteht ∧
    einberufungsbefugt36 .andere = .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung (§ 36 Abs 1 Satz 2, RS0060045):** Zwei Geschäftsführer, einer beruft ein: nach dem Wortlaut `offen`, nach der Rechtsprechung bei Gefahr im Verzug `besteht`; beide zusammen `besteht`; keiner ‚nicht geregelt‘; drei Mitwirkende bei zwei Geschäftsführern unmöglich. -/
theorem einberufung36_wortlaut_und_rechtsprechung :
    einberufungDurchGeschaeftsfuehrer36 .wortlaut 2 1 .ja = some .offen ∧
    einberufungDurchGeschaeftsfuehrer36 .rechtsprechung 2 1 .ja = some .besteht ∧
    einberufungDurchGeschaeftsfuehrer36 .rechtsprechung 2 1 .nein = some .offen ∧
    einberufungDurchGeschaeftsfuehrer36 .rechtsprechung 2 1 .offen = some .offen ∧
    einberufungDurchGeschaeftsfuehrer36 .wortlaut 2 2 .nein = some .besteht ∧
    einberufungDurchGeschaeftsfuehrer36 .rechtsprechung 2 0 .ja = some .nichtGeregelt ∧
    einberufungDurchGeschaeftsfuehrer36 .wortlaut 1 1 .nein = some .besteht ∧
    einberufungDurchGeschaeftsfuehrer36 .wortlaut 2 3 .ja = none ∧
    einberufungDurchGeschaeftsfuehrer36 .wortlaut 0 0 .ja = none := by decide

/-- § 36 Abs 2 Satz 1: Pflicht jährlich und in den bestimmten Fällen; im Interesse nach der Wertung; entfällt, soweit die Beschlussfassung außerhalb zulässig ist. -/
theorem pflicht36_beispiele :
    einberufungspflicht36 .jaehrlich false .nein = .besteht ∧ einberufungspflicht36 .gesetzOderVertrag false .nein = .besteht ∧
    einberufungspflicht36 .interesse false .ja = .besteht ∧ einberufungspflicht36 .interesse false .offen = .offen ∧
    einberufungspflicht36 .interesse false .nein = .nichtGeregelt ∧ einberufungspflicht36 .jaehrlich true .ja = .ausgeschlossen := by decide

/-- **§ 36 Abs 2 Satz 1, ‚mindestens jährlich einmal‘:** Versammlung am 30. 6. 2026, die nächste am 30. 6. 2027 nach beiden Zählungen rechtzeitig; am 15. 12. 2027 nach Kalenderjahren rechtzeitig, nach dem Höchstabstand nicht (`offen`); am 2. 1. 2028 nach keiner. Eine frühere nächste Versammlung ist unmöglich. -/
theorem jaehrlich36_beispiele :
    jaehrlich36 kalender2026 ⟨2026, 6, 30⟩ ⟨2027, 6, 30⟩ = some .ja ∧
    jaehrlichNach36 .kalenderzeitraum kalender2026 ⟨2026, 6, 30⟩ ⟨2027, 12, 15⟩ = some .ja ∧
    jaehrlichNach36 .hoechstabstand kalender2026 ⟨2026, 6, 30⟩ ⟨2027, 12, 15⟩ = some .nein ∧
    jaehrlich36 kalender2026 ⟨2026, 6, 30⟩ ⟨2027, 12, 15⟩ = some .offen ∧
    jaehrlich36 kalender2026 ⟨2026, 6, 30⟩ ⟨2028, 1, 2⟩ = some .nein ∧
    jaehrlich36 kalender2026 ⟨2026, 6, 30⟩ ⟨2026, 6, 29⟩ = none := by decide

/-- § 36 Abs 2 Satz 2 und 3: beim Verlust der Hälfte oder den URG-Kennzahlen ohne Verzug; ist die Beschlussfassung außerhalb zulässig, ist der Bezug offen; Mitteilung an das Firmenbuch nur in diesen Fällen und für gefasste Beschlüsse. -/
theorem ohneVerzug36_beispiele :
    ohneVerzug36 false .ja URG.Reorganisation.gesund = .besteht ∧ ohneVerzug36 false .nein URG.Reorganisation.gesund = .nichtGeregelt ∧
    ohneVerzug36 false .nein URG.Reorganisation.krise = .besteht ∧ ohneVerzug36 false .offen URG.Reorganisation.gesund = .offen ∧
    ohneVerzug36 true .ja URG.Reorganisation.gesund = .offen ∧ ohneVerzug36 true .nein URG.Reorganisation.gesund = .nichtGeregelt ∧
    mitteilungspflicht36 true .ja URG.Reorganisation.gesund = .besteht ∧ mitteilungspflicht36 false .ja URG.Reorganisation.gesund = .nichtGeregelt ∧
    mitteilungspflicht36 true .nein URG.Reorganisation.gesund = .nichtGeregelt ∧ mitteilungspflicht36 true .nein URG.Reorganisation.krise = .besteht := by decide

/-- **Abgleich mit `IO.InsolvenzGmbH` (§ 36 Abs 2 Satz 2, für alle Eingaben):** Nimmt man den Verlust der Hälfte nach der Lesart von `IO.InsolvenzGmbH.haelfteVerloren` und ist die Beschlussfassung außerhalb nicht zulässig, rechnet `ohneVerzug36` genau wie `IO.InsolvenzGmbH.einberufungOhneVerzug`. -/
theorem ohneVerzug36_wie_io (s : Nat) (k : URG.Reorganisation.Kennzahlen) :
    ohneVerzug36 false (Wertung.ofBool (IO.InsolvenzGmbH.haelfteVerloren k.eigenkapital s)) k =
      folgeWenn (Wertung.ofBool (IO.InsolvenzGmbH.einberufungOhneVerzug s k)) := by
  unfold ohneVerzug36 anlassSatz2_36 IO.InsolvenzGmbH.einberufungOhneVerzug
  cases IO.InsolvenzGmbH.haelfteVerloren k.eigenkapital s <;>
    cases URG.Reorganisation.vermutungReorganisationsbedarf k <;> rfl

/-- **Abgleich mit `IO.InsolvenzGmbH` (Abweichung):** Ist die Beschlussfassung außerhalb der Versammlung zulässig, gibt `IO.InsolvenzGmbH.einberufungOhneVerzug` beim Krisenabschluss trotzdem die Pflicht, hier ist sie `offen` (Bezug von ‚Dies‘ auf den Vorbehalt des Satzes 1). -/
theorem ohneVerzug36_abweichung_io :
    IO.InsolvenzGmbH.einberufungOhneVerzug 1000000 URG.Reorganisation.krise = true ∧
    ohneVerzug36 true (Wertung.ofBool (IO.InsolvenzGmbH.haelfteVerloren URG.Reorganisation.krise.eigenkapital 1000000))
      URG.Reorganisation.krise = .offen := by decide

/-- Ein Abschluss mit Eigenmittelquote 7 % und fiktiver Schuldentilgungsdauer 15,5 Jahre: Eigenkapital 70 000 Euro, Gesamtkapital 1 000 000 Euro, Rückstellungen und Verbindlichkeiten 155 000 Euro, Jahresüberschuss 10 000 Euro. -/
def abschluss15komma5_36 : URG.Reorganisation.Kennzahlen :=
  ⟨7000000, 100000000, 0, 15500000, 0, 1000000, 0, 0, 0⟩

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 36 Abs 2 Satz 2):** Übereinstimmend gibt der Verlust der Hälfte (Eigenkapital höchstens die Hälfte des Stammkapitals) in beiden Modulen die Pflicht, für alle Eingaben. Abweichung: `Gesellschafter.versammlungOhneVerzug` nimmt die Kennzahlen in ganzen Prozent und Jahren; eine Schuldentilgungsdauer von 15,5 Jahren wird dort zu 15 und gibt keine Pflicht, mit den URG-Kennzahlen hier schon (Stammkapital 35 000 Euro, die Hälfte ist nicht verloren). -/
theorem ohneVerzug36_und_gesellschafter (e : Int) (s q j : Nat) (k : URG.Reorganisation.Kennzahlen) (h : 2 * e ≤ (s : Int)) :
    (Gesellschafter.versammlungOhneVerzug e s q j = true ∧
      ohneVerzug36 false (Wertung.ofBool (IO.InsolvenzGmbH.haelfteVerloren e s)) k = .besteht) ∧
    (Gesellschafter.versammlungOhneVerzug 7000000 3500000 7 15 = false ∧
      ohneVerzug36 false (Wertung.ofBool (IO.InsolvenzGmbH.haelfteVerloren 7000000 3500000)) abschluss15komma5_36 = .besteht) := by
  have h1 : IO.InsolvenzGmbH.haelfteVerloren e s = true := by simp [IO.InsolvenzGmbH.haelfteVerloren, h]
  refine ⟨⟨?_, ?_⟩, by decide⟩
  · simp [Gesellschafter.versammlungOhneVerzug, h]
  · simp only [ohneVerzug36, anlassSatz2_36, h1]
    cases URG.Reorganisation.vermutungReorganisationsbedarf k <;> rfl

/-- **Abgleich mit Fall 5.5 (`Faelle.Insolvenzantrag`, § 36 Abs 2 Satz 2 und 3):** Beim Jahresabschluss des Falls ist die Versammlung auch nach diesem Modul ohne Verzug einzuberufen, und gefasste Beschlüsse sind dem Firmenbuchgericht mitzuteilen. -/
theorem fall_insolvenzantrag36 :
    ohneVerzug36 false (Wertung.ofBool (IO.InsolvenzGmbH.haelfteVerloren Faelle.Insolvenzantrag.abschluss.eigenkapital 1000000))
      Faelle.Insolvenzantrag.abschluss = .besteht ∧
    mitteilungspflicht36 true .nein Faelle.Insolvenzantrag.abschluss = .besteht := by decide

/-- **Wortlaut und Rechtsprechung (§ 36 Abs 2 Satz 2, RS0059697):** Beim Verlust der Hälfte verlangt der Wortlaut nur die Einberufung, die Rechtsprechung den Beschluss über die Maßnahmen. -/
theorem massnahmen36_wortlaut_und_rechtsprechung :
    massnahmenbeschluss36 .wortlaut .ja = .nichtGeregelt ∧ massnahmenbeschluss36 .rechtsprechung .ja = .besteht ∧
    massnahmenbeschluss36 .rechtsprechung .offen = .offen ∧ massnahmenbeschluss36 .rechtsprechung .nein = .nichtGeregelt := by decide

/-! ## Sätze zu § 37 -/

/-- **Grenze (§ 37 Abs 1, ein Zehntel):** Stammkapital 35 000 Euro: Einlagen von 3 500 Euro erreichen den zehnten Teil, 3 499,99 Euro nicht; mit einem vertraglichen Zwanzigstel genügen 1 750 Euro, 1 749,99 nicht; ein vertragliches Fünftel ändert nichts; ein vertraglicher Teil von zwei Einundzwanzigsteln lässt 3 333,34 Euro genügen, 3 333,33 nicht; das ganze Stammkapital genügt; unmögliche Eingaben `none`. -/
theorem minderheit37_grenze :
    minderheit37 3500000 350000 none = some true ∧ minderheit37 3500000 349999 none = some false ∧
    minderheit37 3500000 175000 (some (1, 20)) = some true ∧ minderheit37 3500000 174999 (some (1, 20)) = some false ∧
    minderheit37 3500000 350000 (some (1, 5)) = some true ∧ minderheit37 3500000 349999 (some (1, 5)) = some false ∧
    minderheit37 3500000 349999 (some (1, 10)) = some false ∧
    minderheit37 3500000 333334 (some (2, 21)) = some true ∧ minderheit37 3500000 333333 (some (2, 21)) = some false ∧
    minderheit37 3500000 3500000 none = some true ∧
    minderheit37 0 0 none = none ∧ minderheit37 3500000 3500001 none = none ∧ minderheit37 3500000 1 (some (1, 0)) = none := by decide

/-- § 37 Abs 1: Pflicht zur Berufung bei schriftlichem Verlangen mit Zweck. -/
theorem berufung37_beispiele :
    berufungspflicht37 3500000 350000 none true true = some .besteht ∧
    berufungspflicht37 3500000 350000 none false true = some .nichtGeregelt ∧
    berufungspflicht37 3500000 350000 none true false = some .nichtGeregelt ∧
    berufungspflicht37 3500000 349999 none true true = some .nichtGeregelt ∧
    berufungspflicht37 0 0 none true true = none := by decide

/-- **§ 37 Abs 2 Satz 1, Fristende auf einem Feiertag und einem Samstag:** Aufforderung am 24. 11. 2026: rechnerisches Ende Dienstag, 8. 12. 2026 (Feiertag), beide Rahmen verschieben auf Mittwoch, 9. 12.; die Minderheit kann am 9. 12. noch nicht, am 10. 12. selbst berufen. Aufforderung am 21. 11. 2026: Ende Samstag, 5. 12. (§ 903 ABGB) oder Montag, 7. 12. (Art 5 EuFrÜb); am 7. 12. `offen`, am 8. 12. `besteht`. Rechtzeitige Entsprechung am 9. 12.: ‚nicht geregelt‘; Entsprechung erst am 10. 12. zählt wie keine. Ohne Organe sofort; ohne Mitteilung des Sachverhalts ‚nicht geregelt‘; ein Tag vor der Aufforderung unmöglich. -/
theorem selbstberufung37_frist :
    entsprechungsfrist37 kalender2026 ⟨2026, 11, 24⟩ = .am (tagNr 2026 12 9) ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 24⟩ none ⟨2026, 12, 9⟩ = some .nichtGeregelt ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 24⟩ none ⟨2026, 12, 10⟩ = some .besteht ∧
    entsprechungsfrist37 kalender2026 ⟨2026, 11, 21⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 21⟩ none ⟨2026, 12, 5⟩ = some .nichtGeregelt ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 21⟩ none ⟨2026, 12, 7⟩ = some .offen ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 21⟩ none ⟨2026, 12, 8⟩ = some .besteht ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 24⟩ (some ⟨2026, 12, 9⟩) ⟨2026, 12, 20⟩ = some .nichtGeregelt ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 24⟩ (some ⟨2026, 12, 10⟩) ⟨2026, 12, 20⟩ = some .besteht ∧
    selbstberufung37 kalender2026 true false true ⟨2026, 11, 24⟩ none ⟨2026, 11, 24⟩ = some .besteht ∧
    selbstberufung37 kalender2026 true true false ⟨2026, 11, 24⟩ none ⟨2026, 12, 20⟩ = some .nichtGeregelt ∧
    selbstberufung37 kalender2026 false true true ⟨2026, 11, 24⟩ none ⟨2026, 12, 20⟩ = some .nichtGeregelt ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 24⟩ none ⟨2026, 11, 23⟩ = none ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 24⟩ (some ⟨2026, 11, 23⟩) ⟨2026, 12, 20⟩ = none ∧
    selbstberufung37 kalender2026 true true true ⟨2026, 11, 24⟩ (some ⟨2026, 11, 24⟩) ⟨2026, 12, 20⟩ = some .nichtGeregelt := by decide

/-- § 37 Abs 2 Satz 2: Über die Kosten beschließt die Versammlung, wenn die Minderheit selbst berufen hat. -/
theorem kosten37_beispiele : kostenbeschluss37 true = .besteht ∧ kostenbeschluss37 false = .nichtGeregelt := by decide

/-! ## Sätze zu § 38 -/

/-- § 38 Abs 1 Satz 1: vertragliche Form oder rekommandiertes Schreiben. -/
theorem form38_beispiele :
    formGemaess38 true .vertraglicheForm = some true ∧ formGemaess38 false .vertraglicheForm = none ∧
    formGemaess38 false .rekommandiertesSchreiben = some true ∧ formGemaess38 true .rekommandiertesSchreiben = some false ∧
    formGemaess38 false .andere = some false := by decide

/-- **Grenze (§ 38 Abs 1 Satz 2):** Versammlung am Freitag, 18. 12. 2026: rechnerisch spätester Tag Donnerstag, 10. 12. (sieben volle Tage dazwischen); Aufgabe am 10. 12. rechtzeitig, am 11. 12. nicht; am Tag der Versammlung nicht; nach ihr unmöglich. -/
theorem berufung38_grenze :
    spaetesteBerufung38 kalender2026 ⟨2026, 12, 18⟩ = .am (tagNr 2026 12 10) ∧
    berufungRechtzeitig38 kalender2026 ⟨2026, 12, 10⟩ ⟨2026, 12, 18⟩ = some .ja ∧
    berufungRechtzeitig38 kalender2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 18⟩ = some .nein ∧
    berufungRechtzeitig38 kalender2026 ⟨2026, 12, 18⟩ ⟨2026, 12, 18⟩ = some .nein ∧
    berufungRechtzeitig38 kalender2026 ⟨2026, 12, 19⟩ ⟨2026, 12, 18⟩ = none := by decide

/-- **§ 38 Abs 1 Satz 2, rechnerischer Tag auf einem Feiertag (Rahmen offen):** Versammlung am Mittwoch, 16. 12. 2026: rechnerisch spätester Tag Dienstag, 8. 12. (Feiertag); ob schon am Montag, 7. 12. aufzugeben ist, ist offen. Aufgabe am 7. 12. `ja`, am 8. 12. `offen`, am 9. 12. `nein`. Versammlung am 14. 12. 2026: rechnerisch Sonntag, 6. 12., offen ab Samstag, 5. 12. -/
theorem berufung38_feiertag :
    spaetesteBerufung38 kalender2026 ⟨2026, 12, 16⟩ = .offen (tagNr 2026 12 7) (tagNr 2026 12 8) ∧
    berufungRechtzeitig38 kalender2026 ⟨2026, 12, 7⟩ ⟨2026, 12, 16⟩ = some .ja ∧
    berufungRechtzeitig38 kalender2026 ⟨2026, 12, 8⟩ ⟨2026, 12, 16⟩ = some .offen ∧
    berufungRechtzeitig38 kalender2026 ⟨2026, 12, 9⟩ ⟨2026, 12, 16⟩ = some .nein ∧
    spaetesteBerufung38 kalender2026 ⟨2026, 12, 14⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 6) := by decide

/-- § 38 Abs 1: Form und Frist zusammen. -/
theorem ordnungsgemaess38_beispiele :
    ordnungsgemaessBerufen38 kalender2026 false .rekommandiertesSchreiben ⟨2026, 12, 10⟩ ⟨2026, 12, 18⟩ = some .ja ∧
    ordnungsgemaessBerufen38 kalender2026 true .rekommandiertesSchreiben ⟨2026, 12, 10⟩ ⟨2026, 12, 18⟩ = some .nein ∧
    ordnungsgemaessBerufen38 kalender2026 false .rekommandiertesSchreiben ⟨2026, 12, 11⟩ ⟨2026, 12, 18⟩ = some .nein ∧
    ordnungsgemaessBerufen38 kalender2026 false .rekommandiertesSchreiben ⟨2026, 12, 8⟩ ⟨2026, 12, 16⟩ = some .offen ∧
    ordnungsgemaessBerufen38 kalender2026 false .vertraglicheForm ⟨2026, 12, 10⟩ ⟨2026, 12, 18⟩ = none := by decide

/-- § 38 Abs 2: Zweck möglichst bestimmt; bei Änderung des Vertrags auch der wesentliche Inhalt. -/
theorem ankuendigung38_beispiele :
    ankuendigungGenuegt38 .ja false .nein = .ja ∧ ankuendigungGenuegt38 .ja true .nein = .nein ∧
    ankuendigungGenuegt38 .ja true .ja = .ja ∧ ankuendigungGenuegt38 .offen false .ja = .offen := by decide

/-- **§ 38 Abs 3, Fristende auf einem Feiertag und einem Samstag:** Aufgabe am Samstag, 5. 12. 2026: dritter Tag danach Dienstag, 8. 12. (Feiertag), beide Rahmen verschieben auf Mittwoch, 9. 12.; ein Begehren am 9. 12. `besteht`, am 10. 12. ‚nicht geregelt‘. Aufgabe am Mittwoch, 2. 12.: dritter Tag Samstag, 5. 12., offen bis Montag, 7. 12. Aufgabe am Montag, 14. 12.: dritter Tag Donnerstag, 17. 12., in beiden Rahmen. Ohne Minderheit oder Unterschrift ‚nicht geregelt‘. -/
theorem ergaenzung38_feiertag :
    ergaenzungsfrist38 kalender2026 ⟨2026, 12, 5⟩ = .am (tagNr 2026 12 9) ∧
    ergaenzungsfrist38 kalender2026 ⟨2026, 12, 14⟩ = .am (tagNr 2026 12 17) ∧
    ergaenzungsverlangen38 kalender2026 3500000 350000 none true true ⟨2026, 12, 5⟩ ⟨2026, 12, 9⟩ = some .besteht ∧
    ergaenzungsverlangen38 kalender2026 3500000 350000 none true true ⟨2026, 12, 5⟩ ⟨2026, 12, 10⟩ = some .nichtGeregelt ∧
    ergaenzungsfrist38 kalender2026 ⟨2026, 12, 2⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    ergaenzungsverlangen38 kalender2026 3500000 350000 none true true ⟨2026, 12, 2⟩ ⟨2026, 12, 5⟩ = some .besteht ∧
    ergaenzungsverlangen38 kalender2026 3500000 350000 none true true ⟨2026, 12, 2⟩ ⟨2026, 12, 7⟩ = some .offen ∧
    ergaenzungsverlangen38 kalender2026 3500000 350000 none true true ⟨2026, 12, 2⟩ ⟨2026, 12, 8⟩ = some .nichtGeregelt ∧
    ergaenzungsverlangen38 kalender2026 3500000 349999 none true true ⟨2026, 12, 2⟩ ⟨2026, 12, 3⟩ = some .nichtGeregelt ∧
    ergaenzungsverlangen38 kalender2026 3500000 350000 none false true ⟨2026, 12, 2⟩ ⟨2026, 12, 3⟩ = some .nichtGeregelt ∧
    ergaenzungsverlangen38 kalender2026 3500000 350000 none true false ⟨2026, 12, 2⟩ ⟨2026, 12, 3⟩ = some .nichtGeregelt ∧
    ergaenzungsverlangen38 kalender2026 0 0 none true true ⟨2026, 12, 2⟩ ⟨2026, 12, 3⟩ = none := by decide

/-- **Grenze (§ 38 Abs 4 Satz 1, drei Tage):** Versammlung am Freitag, 18. 12. 2026: Ankündigung bis Dienstag, 15. 12. rechtzeitig, am 16. 12. nicht. Versammlung am Freitag, 11. 12.: rechnerisch Dienstag, 8. 12. (Feiertag), offen ab Montag, 7. 12. Ohne Ankündigung, am Tag der Versammlung, in anderer Weise oder bei nicht ordnungsgemäßer Berufung `nein`; Ankündigung nach der Versammlung unmöglich. -/
theorem ankuendigung38_grenze :
    mangelfrei38 kalender2026 .ja (some ⟨2026, 12, 15⟩) true .ja ⟨2026, 12, 18⟩ = some .ja ∧
    mangelfrei38 kalender2026 .ja (some ⟨2026, 12, 16⟩) true .ja ⟨2026, 12, 18⟩ = some .nein ∧
    spaetesteAnkuendigung38 kalender2026 ⟨2026, 12, 11⟩ = .offen (tagNr 2026 12 7) (tagNr 2026 12 8) ∧
    mangelfrei38 kalender2026 .ja (some ⟨2026, 12, 8⟩) true .ja ⟨2026, 12, 11⟩ = some .offen ∧
    mangelfrei38 kalender2026 .ja none true .ja ⟨2026, 12, 18⟩ = some .nein ∧
    mangelfrei38 kalender2026 .ja (some ⟨2026, 12, 10⟩) false .ja ⟨2026, 12, 18⟩ = some .nein ∧
    mangelfrei38 kalender2026 .nein (some ⟨2026, 12, 10⟩) true .ja ⟨2026, 12, 18⟩ = some .nein ∧
    mangelfrei38 kalender2026 .ja (some ⟨2026, 12, 10⟩) true .offen ⟨2026, 12, 18⟩ = some .offen ∧
    mangelfrei38 kalender2026 .ja (some ⟨2026, 12, 18⟩) true .ja ⟨2026, 12, 18⟩ = some .nein ∧
    mangelfrei38 kalender2026 .ja (some ⟨2026, 12, 19⟩) true .ja ⟨2026, 12, 18⟩ = none := by decide

/-- § 38 Abs 4 und 5: Bei einem Mangel nur, wenn alle anwesend oder vertreten sind; die neuerliche Berufung, Anträge und Verhandlungen ohne Beschluss brauchen keine Ankündigung. -/
theorem beschluss38_beispiele :
    beschlussMoeglich38 .beschluss .nein false = .ausgeschlossen ∧ beschlussMoeglich38 .beschluss .nein true = .nichtGeregelt ∧
    beschlussMoeglich38 .beschluss .ja false = .nichtGeregelt ∧ beschlussMoeglich38 .beschluss .offen false = .offen ∧
    beschlussMoeglich38 .beschlussNeueVersammlung .nein false = .nichtGeregelt ∧
    beschlussMoeglich38 .antrag .nein false = .nichtGeregelt ∧ beschlussMoeglich38 .verhandlungOhneBeschluss .nein false = .nichtGeregelt ∧
    ankuendigungErforderlich38 .beschluss = .besteht ∧ ankuendigungErforderlich38 .beschlussNeueVersammlung = .ausgeschlossen ∧
    ankuendigungErforderlich38 .antrag = .ausgeschlossen ∧ ankuendigungErforderlich38 .verhandlungOhneBeschluss = .ausgeschlossen := by decide

/-- **Wortlaut und Rechtsprechung (§ 38 Abs 4 Satz 1, RS0111765, RS0059958):** Bei einem Mangel und nicht allen Anwesenden: nach dem Wortlaut kein Beschluss, nach der Rechtsprechung ein anfechtbarer. Sind alle vertreten, aber nicht alle gleichzeitig anwesend: nach dem Wortlaut keine Schranke, nach der Rechtsprechung anfechtbar. Alle gleichzeitig anwesend, einer widerspricht: Wortlaut keine Schranke, Rechtsprechung anfechtbar; ohne Widerspruch beide keine Schranke. -/
theorem mangel38_wortlaut_und_rechtsprechung :
    folgeDesMangels38 .wortlaut true false false false = some .keinBeschluss ∧
    folgeDesMangels38 .rechtsprechung true false false false = some .anfechtbar ∧
    folgeDesMangels38 .wortlaut true true false false = some .keineSchranke ∧
    folgeDesMangels38 .rechtsprechung true true false false = some .anfechtbar ∧
    folgeDesMangels38 .wortlaut true true true true = some .keineSchranke ∧
    folgeDesMangels38 .rechtsprechung true true true true = some .anfechtbar ∧
    folgeDesMangels38 .rechtsprechung true true true false = some .keineSchranke ∧
    folgeDesMangels38 .wortlaut false false false true = some .keineSchranke ∧
    folgeDesMangels38 .rechtsprechung false false false true = some .keineSchranke ∧
    folgeDesMangels38 .wortlaut true false true false = none := by decide

/-- **Grenze (§ 38 Abs 6):** Stammkapital 35 000 Euro: 3 500 Euro vertreten genügen (‚nicht geregelt‘: die Bedingung ist erfüllt), 3 499,99 Euro nicht (`ausgeschlossen`); das ganze Stammkapital genügt; bei abweichender Bestimmung ‚nicht geregelt‘; unmögliche Eingaben `none`. -/
theorem beschlussfaehig38_grenze :
    beschlussfaehig38 false 3500000 350000 0 = some .nichtGeregelt ∧ beschlussfaehig38 false 3500000 349999 0 = some .ausgeschlossen ∧
    beschlussfaehig38 true 3500000 1 0 = some .nichtGeregelt ∧ beschlussfaehig38 false 0 0 0 = none ∧
    beschlussfaehig38 false 3500000 3500001 0 = none ∧ beschlussfaehig38 false 3500000 3500000 0 = some .nichtGeregelt ∧ beschlussfaehig38 false 3500000 100 101 = none := by decide

/-- **Satz (§ 38 Abs 6 mit RS0059780, für alle Eingaben):** Wie viel des vertretenen Kapitals zum Tagesordnungspunkt kein Stimmrecht hat, ist für die Beschlussfähigkeit unerheblich. -/
theorem ohne_stimmrecht_unerheblich38 (a : Bool) (s v o : Nat) (h : o ≤ v) :
    beschlussfaehig38 a s v o = beschlussfaehig38 a s v 0 := by
  have h1 : ¬ v < o := by omega
  have h2 : ¬ v < 0 := by omega
  simp [beschlussfaehig38, h1, h2]

/-- § 38 Abs 7: zweite Versammlung. -/
theorem zweite38_beispiele :
    zweiteVersammlung38 false true true = .besteht ∧ zweiteVersammlung38 false false true = .ausgeschlossen ∧
    zweiteVersammlung38 true true true = .nichtGeregelt ∧ zweiteVersammlung38 false true false = .offen ∧
    zweiteBerufung38 true = .besteht ∧ zweiteBerufung38 false = .nichtGeregelt := by decide

/-! ## Sätze zu § 39 -/

/-- § 39 Abs 1: einfache Mehrheit, soweit nichts anderes bestimmt; Enthaltungen nach beiden Lesarten (60 Ja, 50 Nein, 20 Enthaltungen: `offen`). -/
theorem mehrheit39_beispiele :
    erforderlicheMehrheit39 none = .einfach ∧ erforderlicheMehrheit39 (some .dreiViertel) = .dreiViertel ∧
    angenommen39 .einfach 51 50 0 = .ja ∧ angenommen39 .einfach 50 50 0 = .nein ∧
    angenommen39 .einfach 60 50 20 = .offen ∧ angenommen39 .einfach 60 50 9 = .ja ∧ angenommen39 .einfach 60 50 10 = .offen ∧
    angenommenNach39 .nichtAbgegeben .einfach 60 50 20 = true ∧ angenommenNach39 .abgegeben .einfach 60 50 20 = false ∧
    angenommen39 .einstimmig 5 0 1 = .offen ∧ angenommen39 .dreiViertel 75 25 0 = .ja := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 39 Abs 1, für alle Eingaben; ausgewiesen):** Zählen Enthaltungen nicht als abgegeben, rechnet § 39 Abs 1 wie `Gesellschafter.angenommen`. -/
theorem mehrheit39_wie_gesellschafter (m : Mehrheit) (j n e : Nat) :
    angenommenNach39 .nichtAbgegeben m j n e = Gesellschafter.angenommen m j n := rfl

/-- **Grenze (§ 39 Abs 2):** 70 Euro Stammeinlage: 7 Stimmen; 79,99 Euro: 7; 80 Euro: 8; 69,99 Euro unmöglich; vertraglich 1 Stimme zulässig, 0 nicht. -/
theorem stimmen39_grenze :
    stimmen39 none 7000 = some 7 ∧ stimmen39 none 7999 = some 7 ∧ stimmen39 none 8000 = some 8 ∧
    stimmen39 none 6999 = none ∧ stimmen39 (some 1) 7000 = some 1 ∧ stimmen39 (some 0) 7000 = none := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 39 Abs 2, für alle Eingaben):** Ab der Mindeststammeinlage stimmt die Zahl der Stimmen mit `Gesellschafter.stimmen` überein und ist mindestens eine. Abweichung: Für eine Stammeinlage unter zehn Euro gibt `Gesellschafter.stimmen` null Stimmen, hier ist sie unmöglich (`none`). -/
theorem stimmen39_wie_gesellschafter (e : Nat) (h : Gruendung.mindestStammeinlage ≤ e) :
    stimmen39 none e = some (Gesellschafter.stimmen e) ∧ 1 ≤ Gesellschafter.stimmen e := by
  have h1 : ¬ e < Gruendung.mindestStammeinlage := by omega
  refine ⟨by simp [stimmen39, h1], ?_⟩
  simp only [Gruendung.mindestStammeinlage] at h
  simp only [Gesellschafter.stimmen]
  omega

/-- § 39 Abs 2 (Abweichung zu `Gesellschafter.stimmen`): 9,99 Euro geben dort null Stimmen, hier `none`. -/
theorem stimmen39_abweichung : Gesellschafter.stimmen 999 = 0 ∧ stimmen39 none 999 = none := by decide

/-- § 39 Abs 3: Bevollmächtigte nur mit schriftlicher, auf die Ausübung lautender Vollmacht; gesetzliche und statutarische Vertreter ohne Vollmacht. -/
theorem zulassung39_beispiele :
    zulassung39 .bevollmaechtigter true true = .besteht ∧ zulassung39 .bevollmaechtigter false true = .ausgeschlossen ∧
    zulassung39 .bevollmaechtigter true false = .ausgeschlossen ∧ zulassung39 .gesetzlicherVertreter false false = .besteht ∧
    zulassung39 .statutarischerVertreter false false = .besteht := by decide

/-- **Satz (§ 39 Abs 3 Satz 3, ‚bedürfen hiezu keiner Vollmacht‘, für alle Eingaben):** Für gesetzliche und statutarische Vertreter ist die Vollmacht unerheblich. -/
theorem keine_vollmacht39 (a b : Bool) :
    zulassung39 .gesetzlicherVertreter a b = zulassung39 .gesetzlicherVertreter false false ∧
    zulassung39 .statutarischerVertreter a b = zulassung39 .statutarischerVertreter false false := by
  cases a <;> cases b <;> decide

/-- § 39 Abs 4 und 5: Stimmverbot bei Befreiung oder Vorteil (Wertung) und bei Rechtsgeschäft oder Rechtsstreit; Bestellung und Abberufung als Organ nicht beschränkt. -/
theorem stimmrecht39_beispiele :
    stimmrecht39 .ja false false = .ausgeschlossen ∧ stimmrecht39 .nein true false = .ausgeschlossen ∧
    stimmrecht39 .nein false false = .nichtGeregelt ∧ stimmrecht39 .offen false false = .offen ∧
    stimmrecht39 .ja true true = .besteht ∧ stimmrecht39 .nein false true = .besteht := by decide

/-- **Satz (§ 39 Abs 5 geht vor, für alle Eingaben):** Bei Bestellung oder Abberufung als Geschäftsführer, Aufsichtsrat oder Liquidator ist der Gesellschafter nicht beschränkt, gleich was Abs 4 sonst ergäbe. -/
theorem abs5_vorrang39 (w : Wertung) (r : Bool) : stimmrecht39 w r true = .besteht := by
  cases w <;> cases r <;> rfl

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 39 Abs 4 und 5, für alle Eingaben):** Mit feststehender Befreiung oder feststehendem Vorteil gibt `Gesellschafter.stimmverbot` genau dann ein Stimmverbot, wenn das Stimmrecht hier `ausgeschlossen` ist. Abweichung: Ist offen, ob ein Vorteil zugewendet werden soll, ist es hier `offen`; das alte Modul kennt nur Bool. -/
theorem stimmrecht39_wie_gesellschafter (b r o : Bool) :
    (Gesellschafter.stimmverbot b r o = true ↔ stimmrecht39 (Wertung.ofBool b) r o = .ausgeschlossen) := by
  cases b <;> cases r <;> cases o <;> decide

/-- **OGH RS0127332:** Ein Anteil mit 10 Stimmen: alle Ja `ja`, alle Nein `nein`, 6 gegen 4 oder nur 6 Ja `enthaltung`; mehr abgegebene als vorhandene Stimmen und ein Anteil ohne Stimmen unmöglich. -/
theorem anteil39_beispiele :
    stimmeDesAnteils39 10 10 0 = some .ja ∧ stimmeDesAnteils39 10 0 10 = some .nein ∧
    stimmeDesAnteils39 10 6 4 = some .enthaltung ∧ stimmeDesAnteils39 10 6 0 = some .enthaltung ∧
    stimmeDesAnteils39 10 0 0 = some .enthaltung ∧ stimmeDesAnteils39 10 6 5 = none ∧ stimmeDesAnteils39 0 0 0 = none := by decide

/-- **Wortlaut und Rechtsprechung (§ 39 Abs 4, RS0059834):** 60 Ja (davon 20 eines Ausgeschlossenen), 50 Nein: nach dem Wortlaut 40 gegen 50 abgelehnt, nach der Rechtsprechung angenommen und anfechtbar. Ohne Stimmen Ausgeschlossener rechnen beide gleich; mit dem Ausgeschlossenen abgelehnt: Rechtsprechung ‚nicht geregelt‘; sind alle Ja-Stimmen die eines Ausgeschlossenen, ist das möglich (nach dem Wortlaut abgelehnt). -/
theorem ausgeschlossene39_wortlaut_und_rechtsprechung :
    beschlussMitAusgeschlossenen39 .wortlaut .einfach 60 50 20 0 = some .abgelehnt ∧
    beschlussMitAusgeschlossenen39 .rechtsprechung .einfach 60 50 20 0 = some .angenommenAnfechtbar ∧
    beschlussMitAusgeschlossenen39 .wortlaut .einfach 60 50 0 0 = some .angenommen ∧
    beschlussMitAusgeschlossenen39 .rechtsprechung .einfach 60 50 0 0 = some .angenommen ∧
    beschlussMitAusgeschlossenen39 .rechtsprechung .einfach 50 50 0 0 = some .abgelehnt ∧
    beschlussMitAusgeschlossenen39 .wortlaut .einfach 50 60 0 20 = some .angenommen ∧
    beschlussMitAusgeschlossenen39 .rechtsprechung .einfach 50 60 0 20 = some .nichtGeregelt ∧
    beschlussMitAusgeschlossenen39 .wortlaut .einfach 20 50 20 0 = some .abgelehnt ∧
    beschlussMitAusgeschlossenen39 .wortlaut .einfach 10 50 20 0 = none ∧
    beschlussMitAusgeschlossenen39 .wortlaut .einfach 10 5 0 6 = none := by decide

/-- **Abgleich mit `GmbHG.GesellschafterGeschaeftsfuehrer` (§ 39 Abs 1, für alle Eingaben):** Stimmen alle übrigen mit Ja und der Anteil `a` (Hundertstelprozent) mit Nein, sperrt er nach `GesellschafterGeschaeftsfuehrer.sperrt` genau dann, wenn der Beschluss hier (Enthaltungen nicht abgegeben) nicht angenommen ist. Ausgewiesen: Beide rechnen mit `Gesellschafter.angenommen`. -/
theorem sperre39_wie_gesellschafterGeschaeftsfuehrer (m : Mehrheit) (a : Nat) :
    GesellschafterGeschaeftsfuehrer.sperrt m a = !angenommenNach39 .nichtAbgegeben m (10000 - a) a 0 := rfl

/-- **Abgleich mit `GmbHG.GesellschafterGeschaeftsfuehrer` (Abweichung, § 39 Abs 4):** Eine Gesellschafterin mit 50 % sperrt dort jeden Beschluss mit einfacher Mehrheit. Geht es um ihre Entlastung (Befreiung von einer Verpflichtung), hat sie kein Stimmrecht; nach dem Wortlaut zählen ihre 5 000 Nein-Stimmen nicht, der Beschluss ist mit den übrigen 5 000 Ja-Stimmen angenommen. -/
theorem sperre39_stimmverbot_abweichung :
    GesellschafterGeschaeftsfuehrer.sperrt .einfach 5000 = true ∧ stimmrecht39 .ja false false = .ausgeschlossen ∧
    beschlussMitAusgeschlossenen39 .wortlaut .einfach 5000 5000 0 5000 = some .angenommen := by decide

/-- **OGH RS0123708:** Ist ein Mitglied einer Rechtsgemeinschaft ausgeschlossen, ruht deren Stimmrecht nur, wenn eine ungetrübte Stimmabgabe nicht zu erwarten ist. -/
theorem gemeinschaft39_beispiele :
    stimmrechtDerGemeinschaft39 true .nein = .ausgeschlossen ∧ stimmrechtDerGemeinschaft39 true .ja = .nichtGeregelt ∧
    stimmrechtDerGemeinschaft39 true .offen = .offen ∧ stimmrechtDerGemeinschaft39 false .nein = .nichtGeregelt := by decide

/-- **§ 37 Abs 1, unmögliche Eingabe (nach dem Review):** Ein vertraglicher Teil mit Zähler 0 gibt `none`; vorher erreichten damit Einlagen von null Euro die Minderheit. Ohne Vertragsteil erreichen null Euro sie nicht. -/
theorem minderheit37_zaehler_null :
    minderheit37 3500000 0 (some (0, 10)) = none ∧
    minderheit37 3500000 350000 (some (0, 10)) = none ∧
    minderheit37 3500000 0 none = some false ∧
    minderheit37 3500000 175000 (some (1, 20)) = some true := by decide

end AustrianLawLean.GmbHG.Generalversammlung34
