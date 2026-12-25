import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Verfahrenshilfe
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Ergänzung der Sicherheit, Verfahrenshilfe-Verlauf und Entziehung (§§ 62, 64a, 64b, 65, 67, 68 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 62 (`NOR12020195`), § 64a (`NOR40057874`), § 64b (`NOR40057875`), § 65 (`NOR40030165`), § 67 (`NOR12020200`), § 68 (`NOR40243639`).

Das Modul erfasst die Fortsetzung des Verfahrens und die Ergänzung der Sicherheit (§ 62), zwei Sonderformen der Verfahrenshilfe (§§ 64a, 64b), Antrag und Zuständigkeit (§ 65), die Bestellung des Rechtsanwalts (§ 67) sowie Erlöschen und Entziehung der Verfahrenshilfe mit der Fristunterbrechung des § 68 Abs 4. Es baut auf `ZPO.Verfahrenshilfe` (§§ 63, 64, 66, 71) und den Fristbausteinen von `ZPO.Bevollmaechtigte34` auf. Die Frist nach § 68 Abs 4 rechnet nach § 125 Abs 1 und § 126 Abs 2.

Zitate:
* **§ 62 ZPO:**
  * § 62 Abs 1: „Nach rechtzeitigem Erlage der Sicherheitssumme oder Ableistung des Eides ist das Verfahren in der Hauptsache auf Antrag einer Partei fortzusetzen.“
  * § 62 Abs 2 Satz 1: „Ergibt sich im Laufe des Rechtsstreites, dass die geleistete Sicherheit nicht hinreicht, so kann der Beklagte die Ergänzung derselben beantragen, sofern nicht ein zur Deckung ausreichender Theil des erhobenen Anspruches unbestritten ist.“
  * § 62 Abs 2 Satz 2: „Einem solchen Antrage kommt aufschiebende Wirkung nicht zu; der Beschluss, wodurch die Ergänzung der Sicherheit angeordnet wird, ist nach eingetretener Rechtskraft vollstreckbar.“
* **§ 64a ZPO:**
  * § 64a Satz 1: „Eine Partei, der in einem anderen Mitgliedstaat der Europäischen Union für einen bestimmten Rechtsstreit Verfahrenshilfe gewährt worden ist, hat für das Verfahren zur Anerkennung und Vollstreckung der in diesem Rechtsstreit ergangenen Entscheidung Anspruch auf Verfahrenshilfe gemäß diesem Titel.“
  * § 64a Satz 2: „Die Partei hat in ihrem Antrag zu bescheinigen, dass ihr im Erkenntnisverfahren Verfahrenshilfe gewährt wurde, dem Antrag ein Vermögensbekenntnis (§ 66) anzuschließen und anzugeben, welche der in § 64 Abs. 1 aufgezählten Begünstigungen sie begehrt.“
  * § 64a Satz 3: „Das Gericht hat auszusprechen, in welchem Ausmaß der Partei die Begünstigungen des § 64 Abs. 1 gewährt werden.“
* **§ 64b ZPO:**
  * § 64b Satz 1: „Zur außergerichtlichen Streitbeilegung in nachbarrechtlichen Streitigkeiten nach § 364 Abs. 3 ABGB wird Verfahrenshilfe für den Antrag nach § 433 Abs. 1 gewährt.“
  * § 64b Satz 2: „Diese umfasst die Begünstigungen nach § 64 Abs. 1 Z 1 und 5.“
* **§ 65 ZPO:**
  * § 65 Abs 1 Satz 1: „Die Verfahrenshilfe ist beim Prozeßgericht erster Instanz schriftlich oder zu Protokoll zu beantragen.“
  * § 65 Abs 1 Satz 2: „Hat das Prozessgericht seinen Sitz außerhalb des Bezirksgerichtssprengels, in dem die Partei ihren Aufenthalt hat, so kann sie den Antrag beim Bezirksgericht ihres Aufenthalts zu Protokoll erklären; im Fall des § 64 Abs. 1 Z 4 kann sie gemeinsam mit diesem Antrag die Klage, den Widerspruch gegen ein Versäumungsurteil oder den Einspruch gegen einen Zahlungsbefehl zu Protokoll erklären.“
  * § 65 Abs 2 Satz 1: „Über den Antrag auf Bewilligung der Verfahrenshilfe hat stets das Prozeßgericht erster Instanz zu entscheiden, auch wenn sich die Notwendigkeit hierzu erst im Verfahren vor einer höheren Instanz ergibt.“
  * § 65 Abs 2 Satz 2: „Der Beschluß über den Antrag darf dem Gegner frühestens mit der Klage zugestellt werden.“
* **§ 67 ZPO:**
  * § 67 Satz 1: „Hat das Gericht die Beigebung eines Rechtsanwalts beschlossen, so hat es den Ausschuß der nach dem Sitz des Prozeßgerichts zuständigen Rechtsanwaltskammer zu benachrichtigen, damit der Ausschuß einen Rechtsanwalt zum Vertreter bestelle.“
  * § 67 Satz 2: „Wünschen der Partei über die Auswahl dieses Rechtsanwalts ist im Einvernehmen mit dem namhaft gemachten Rechtsanwalt nach Möglichkeit zu entsprechen.“
* **§ 68 ZPO:**
  * § 68 Abs 1 Satz 1: „Die Verfahrenshilfe erlischt mit dem Tod der Partei.“
  * § 68 Abs 1 Satz 2: „Das Prozeßgericht erster Instanz hat von Amts wegen oder auf Antrag – auch des bestellten Rechtsanwalts – die Verfahrenshilfe so weit zur Gänze oder zum Teil erloschen zu erklären als Änderungen in den Vermögensverhältnissen der Partei dies erfordern, oder die weitere Rechtsverfolgung oder Rechtsverteidigung als offenbar mutwillig oder aussichtslos erscheint.“
  * § 68 Abs 1a: „Wird nicht innerhalb eines Jahres nach Abschluss des Rechtsstreits ein Vollstreckungsverfahren eingeleitet, so ist bei dessen Einleitung von Amts wegen zu überprüfen, ob die Voraussetzungen für die Gewährung von Verfahrenshilfe weiterhin vorliegen.“
  * § 68 Abs 2 Satz 1: „Das Prozeßgericht erster Instanz hat von Amts wegen oder auf Antrag – auch des bestellten Rechtsanwalts – die Verfahrenshilfe so weit zur Gänze oder zum Teil zu entziehen als sich herausstellt, daß die seinerzeit angenommenen Voraussetzungen nicht gegeben gewesen sind.“
  * § 68 Abs 2 Satz 2: „In diesem Fall hat die Partei die im § 64 Abs. 1 Z 1 genannten Beträge, von deren Bestreitung sie einstweilen befreit gewesen ist, insoweit zu entrichten bzw. zu ersetzen und den ihr beigegebenen Rechtsanwalt nach dem Tarif zu entlohnen.“
  * § 68 Abs 2 Satz 3: „Über den Entlohnungsanspruch hat das Gericht mit Beschluß zu entscheiden.“
  * § 68 Abs 2 Satz 4: „Das Gericht hat den Ersatz von Gerichtsgebühren auch der Höhe nach festzulegen; über Einwendungen gegen die Höhe der Gerichtsgebühren ist im Rekursverfahren zu entscheiden.“
  * § 68 Abs 3 Satz 1: „Im Zug eines in den Abs. 1, 1a und 2 vorgesehenen Verfahrens kann das Gericht die Parteien unter Setzung einer angemessenen Frist zur Beibringung eines neuen Vermögensbekenntnisses und, soweit zumutbar, von Belegen auffordern.“
  * § 68 Abs 3 Satz 2: „Der § 381 ist sinngemäß anzuwenden.“
  * § 68 Abs 4 Satz 1: „Erklärt das Gericht die Verfahrenshilfe für erloschen oder entzieht es sie, so bleibt der bestellte Rechtsanwalt noch bis zum Eintritt der Rechtskraft des Beschlusses berechtigt und verpflichtet, für die Partei zu handeln, soweit dies nötig ist, um sie vor Rechtsnachteilen zu schützen.“
  * § 68 Abs 4 Satz 2: „Die Zustellung des Beschlusses, womit das Gericht die Verfahrenshilfe für erloschen erklärt oder entzieht, an den Rechtsanwalt unterbricht den Lauf der Frist zur Beantwortung der Klage bzw. Erhebung von Rechtsmitteln gegen andere Entscheidungen des Gerichtes bis zum Eintritt der Rechtskraft des genannten Beschlusses.“
  * § 68 Abs 4 Satz 3: „Mit dem Eintritt der Rechtskraft beginnt die volle Frist von neuem zu laufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 62 (11 Treffer), § 64a (0 Treffer), § 64b (0 Treffer), § 65 (21 Treffer), § 67 (6 Treffer), § 68 (34 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 62, OGH **RS0036147** (`ECLI:AT:OGH0002:1980:RS0036147`, 1Ob643/80; 4Ob183/25b; 2026-01-28): »Die Vorschrift des § 62 Abs 2 ZPO ist nur für den Fall anwendbar, daß eine bereits auferlegte und geleistete Prozeßkostensicherheit durch die ursprünglich nicht vorhergesehene Dauer und den dadurch verursachten Aufwand nicht hinreicht, also keine genügende Deckung mehr bietet.« Einordnung: zu § 62 Abs 2: gilt nur, wenn eine auferlegte und geleistete Sicherheit durch unvorhergesehene Dauer und Aufwand nicht mehr hinreicht; die Wertung `sicherheitHinreichend` bleibt Eingabe.
* § 62, OGH **RS0036150** (`ECLI:AT:OGH0002:1980:RS0036150`, 1Ob643/80; 4Ob183/25b; 2026-01-28): »§ 62 Abs 2 ZPO betrifft nicht den Fall, daß der Prozeßkostenaufwand selbst bei gleicher Dauer des Rechtsstreites schon dadurch steigt, daß der Kläger der ursprünglich nur einen Teil des von ihm behaupteten Anspruches geltend machte, nach rechtzeitigem Erlag der ursprünglich festgesetzten Sicherheitssumme das Begehren auf den ganzen Betrag der von ihm behaupteten Forderung erweitert. Das Gesetz will einem solchen Kläger auch gewiß nicht die Möglichkeit bieten, auf diese Weise einen Teil des Prozeßkostenrisikos endgültig auf den Beklagten überwälzen zu können; bei Anwendung des § 62 Abs 2 ZPO ist jedoch selbst bei erfolgloser Exekution in das Vermögen des Klägers auf die erhöhte Sicherheitsleistung das Verfahren in der Hauptsache fortzuführen.« Einordnung: zu § 62 Abs 2: keine Ergänzung allein wegen gestiegenen Kostenaufwands bei gleicher Dauer; nicht modelliert.
* § 62, OGH **RS0143697** (`ECLI:AT:OGH0002:2026:RS0143697`, 4Ob183/25b; 2026-01-28): »Die Sanktion der Verfahrensbeendigung zugunsten des Klägers gilt bei Anträgen auf Ergänzung der aktorischen Kaution nicht, stattdessen sieht § 62 Abs 2 letzter Satz ZPO vor, dass der Ergänzungsbeschluss vollstreckt werden kann.« Einordnung: die Verfahrensbeendigung gilt nicht für Ergänzungsanträge, stattdessen ist der Beschluss vollstreckbar (`ergaenzungsbeschlussVollstreckbar`).
* § 62, OGH **RS0143698** (`ECLI:AT:OGH0002:2026:RS0143698`, 4Ob183/25b; 2026-01-28): »Der Antrag der Beklagten auf Ergänzung einer aktorischen Kaution ist an keine Frist gebunden.« Einordnung: der Ergänzungsantrag ist an keine Frist gebunden; das Modell kennt keine Antragsfrist.
* § 62, OGH **RS0143696** (`ECLI:AT:OGH0002:2026:RS0143696`, 4Ob183/25b; 2026-01-28): »Der Beklagte kann Sicherheit für Prozesskosten aller Instanzen begehren, wobei ohne nähere Anhaltspunkte nur ein durchschnittlicher Verfahrensverlauf zu veranschlagen ist.« Einordnung: Sicherheit für Prozesskosten aller Instanzen, durchschnittlicher Verlauf; Höhenberechnung nicht modelliert.
* § 62, OGH **RS0143699** (`ECLI:AT:OGH0002:2026:RS0143699`, 4Ob183/25b; 2026-01-28): »Anders als der erstmalige Antrag auf Kautionserlag nach § 57 ZPO oder § 58 ZPO führt der Ergänzungsantrag nach § 62 ZPO nicht zu einer Unterbrechung des laufenden Verfahrens, weil der Gesetzgeber dem Antrag keine aufschiebende Wirkung für den Fortgang des Verfahrens zuerkannt hat.« Einordnung: der Ergänzungsantrag unterbricht das Verfahren nicht, da ihm keine aufschiebende Wirkung zukommt (`aufschiebendeWirkungErgaenzungsantrag`).
* § 62, OGH **RS0036294** (`ECLI:AT:OGH0002:1980:RS0036294`, 1Ob643/80; 1980-09-10): »Wird nicht wegen eines unvorhergesehenen Verfahrensaufwandes, sondern wegen einer Klagserweiterung eine Erhöhung der Sicherheitsleistung für Prozeßkosten angeordnet, so ist auszusprechen, daß bei Nichterlag des Ergänzungsbetrages über Antrag der beklagten Partei die Klagsänderung für zurückgenommen erklärt werden wird.« Einordnung: Folge bei Nichterlag eines Ergänzungsbetrags wegen Klagserweiterung; nicht modelliert.
* § 62, OGH **RS0036157** (`ECLI:AT:OGH0002:1932:RS0036157`, 3Ob207/32; 1Ob43/71; 1Ob643/80; 1980-09-10): »Gegen die Entscheidung der zweiten Instanz über die Frage, ob die gemäß § 60 ZPO vom Kläger geleistete Sicherheit noch hinreicht, ist der Rekurs unzulässig.« Einordnung: gegen die Entscheidung der zweiten Instanz über das Hinreichen der Sicherheit ist der Rekurs unzulässig; Rechtsmittelrecht, nicht modelliert.
* § 62, OGH **RS0034783** (`ECLI:AT:OGH0002:1972:RS0034783`, 5Ob130/72; 1972-09-26): »Von einer gehörigen Fortsetzung der Klage kann nicht gesprochen werden, wenn der Kläger die ihm auferlegte Prozeßkostenkaution (§ 57 ZPO) nicht erlegt, wohl aber im Fall der Unterlassung der dem Kläger aufgetragenen Ergänzung der Prozeßkostenkaution (§ 62 Abs 2 ZPO).« Einordnung: zur gehörigen Fortsetzung der Klage bei Nichterlag der Kaution oder der Ergänzung; nicht modelliert.
* § 65, OGH **RS0123516** (`ECLI:AT:OGH0002:2008:RS0123516`, 1Ob82/08b; 1Ob9/16d; 9Ob42/24b; 5Ob95/26w; 7Ob133/26y; 2026-09-17): »Ein Verfahrenshilfeantrag, der nach Abweisung eines früheren derartigen Antrags gestellt wird, ist dann nicht zulässig, wenn der Antragsteller lediglich eine von der Vorentscheidung abweichende Neubeurteilung eines unveränderten Sachverhalts anstrebt. Ein neuerlicher Verfahrenshilfeantrag ist nur zulässig, wenn zumindest die maßgebliche Veränderung entscheidender Umstände dargelegt wird, wozu insbesondere die finanziellen Verhältnisse oder die Grundlagen für eine Prognose über die noch zu erwartenden Verfahrenskosten gehören.« Einordnung: neuerlicher Verfahrenshilfeantrag nur bei maßgeblicher Veränderung; nicht modelliert.
* § 65, OGH **RS0125478** (`ECLI:AT:OGH0002:2009:RS0125478`, 1Ob211/09z; 1Ob129/10t; 1Ob140/10k; 3Ob9/12p; 1Ob46/12i; 5Ob93/12f (5Ob94/12b); 4Ob144/14a; 1Fsc3/19k; 1Nc4/23p; 1Nc24/23d; 1Nc2/23v; 1Nc42/25d; 2025-10-15): »Wiederholte unzulässige Verfahrenshilfeanträge einer Partei müssen - ebenso wie derartige Ablehnungsanträge - nicht zum Gegenstand einer formellen gerichtlichen Entscheidung gemacht werden.« Einordnung: wiederholte unzulässige Anträge brauchen keine formelle Entscheidung; nicht modelliert.
* § 65, OGH **RS0131152** (`ECLI:AT:OGH0002:2016:RS0131152`, 1Nc55/16b (1Ob218/16i); 1Nc2/19p; 1Nc30/23m; 5Ob204/23w; 1Ob17/24t; 1Nc37/24t; 1Nc8/25d; 4Nc5/25k; 18ONc2/25a; 2025-09-19): »Ein an ein unzuständiges Gericht gerichteter Verfahrenshilfeantrag ist in sinngemäßer Anwendung des § 44 JN dem zuständigen Gericht zu übermitteln.« Einordnung: ein an ein unzuständiges Gericht gerichteter Antrag ist dem zuständigen zu übermitteln (§ 44 JN); `antragZulaessig` bildet nur die Zulässigkeit des Antragsorts ab.
* § 65, OGH **RS0110717** (`ECLI:AT:OGH0002:1998:RS0110717`, 10ObS276/98f; 3Ob130/05x; 6Ob142/22h; 3Ob73/25v; 2025-05-28): »Im Hinblick auf die Ausnahmen von der Anwaltspflicht auch im Rechtsmittelverfahren in Verfahrenshilfeangelegenheiten (§ 72 Abs 3 ZPO) ist davon auszugehen, dass die Zustellung des den Antrag auf Verfahrenshilfe abweisenden Beschlusses an den Kläger selbst, der zuvor durch einen Rechtsanwalt vertreten war, erfolgen kann.« Einordnung: Zustellung des abweisenden Beschlusses an den früher anwaltlich vertretenen Kläger; nicht modelliert.
* § 65, OGH **RS0110058** (`ECLI:AT:OGH0002:1998:RS0110058`, 3Ob131/98f; 1Ob125/08a; 8Ob109/09a; 4Ob158/16p; 1Ob224/21d; 2022-01-25): »Die Rücknahme des Antrags auf Verfahrenshilfe wirkt ex tunc.« Einordnung: die Rücknahme des Antrags wirkt ex tunc; nicht modelliert.
* § 65, OGH **RS0115506** (`ECLI:AT:OGH0002:2001:RS0115506`, 1Ob121/01b; 4Ob132/11g; 2011-09-20): »Begehrt eine Partei die Bewilligung der Verfahrenshilfe, insbesondere die Beigebung eines Rechtsanwalts nach § 64 Abs 1 Z 3 ZPO zum Zwecke der Verfassung des von ihr beabsichtigten Rechtsmittels, so hat über den Verfahrenshilfeantrag das Prozessgericht erster Instanz (hier: Oberlandesgericht Wien) zu entscheiden. Ein vor dieser Entscheidung vorgelegter Akt ist zurückzustellen.« Einordnung: über den Antrag auf Beigebung für ein Rechtsmittel entscheidet das Prozessgericht erster Instanz (`entscheidendeInstanz`).
* § 67, OGH **RS0072351** (`ECLI:AT:OGH0002:1987:RS0072351`, 1Ob582/87; 4Ob197/12t; 2012-11-28): »Der Bescheid, mit dem der Ausschuß der zuständigen Rechtsanwaltskammer den bestellten Rechtsanwalt zur Verfahrenshilfe enthebt und an seiner Stelle einen anderen bestellt, wird mit der Verständigung des im § 45 Abs 5 RAO genannten Gerichtes wirksam.« Einordnung: Wirksamkeit des Kammerbescheids über die Enthebung (Verständigung des Gerichts); nicht modelliert.
* § 67, OGH **RS0127194** (`ECLI:AT:OGH0002:2011:RS0127194`, 10Ob78/11k; 2011-10-04): »Nach § 67 ZPO hat das Gericht, wenn es die Beigebung eines Rechtsanwalts beschlossen hat, den Ausschuss der nach dem Sitz des Prozessgerichts zuständigen Rechtsanwaltskammer zu benachrichtigen, damit der Ausschuss einen Rechtsanwalt zum Vertreter bestellt. Diese Regelung grenzt die Aufgaben von Gericht und Rechtsanwaltskammer bei der Bestellung von Rechtsanwälten zur Verfahrenshilfe eindeutig unter Bedachtnahme auf die Autonomie der Rechtsanwaltskammern ab. Dem Gericht obliegt nur der (grundsätzliche) Beschluss auf Beigabe eines Rechtsanwalts. Auswahl und Bestellung obliegen ausschließlich dem Ausschuss der nach dem Sitz des Prozessgerichts zuständigen Rechtsanwaltskammer. Gegen diese Aufgabenverteilung, dass über die Beigebung eines Rechtsanwalts als Verfahrenshelfer das Gericht, über die Person des Anwalts ein Ausschuss der Rechtsanwaltskammer entscheidet, bestehen keine verfassungsrechtlichen Bedenken.« Einordnung: zur Aufgabenteilung zwischen Gericht und Rechtsanwaltskammer bei der Bestellung (§ 67 Satz 1); `zustaendigeKammer` bildet nur die Benachrichtigung ab.
* § 67, OGH **RS0116216** (`ECLI:AT:OGH0002:2001:RS0116216`, 1Ob154/01f; 2001-06-26): »Das Vertretungsverhältnis zwischen Partei und Verfahrenshilfeanwalt bzw Armenrechtsvertreter wird durch den Ausspruch der Entziehung oder des Erlöschens der Verfahrenshilfe (des Armenrechts) durch das Gericht wegen Fehlens oder Fortfalls der Voraussetzungen für die Verfahrenshilfe oder wegen offenbarer Mutwilligkeit oder Aussichtslosigkeit der Prozessführung aufgelöst, selbst wenn der Bestellungsbescheid der Rechtsanwaltskammer formell noch aufrecht ist.« Einordnung: das Vertretungsverhältnis endet mit dem Ausspruch der Entziehung oder des Erlöschens, auch bei formell aufrechtem Bestellungsbescheid; steht neben § 68 Abs 4 Satz 1 (`anwaltBleibtBefugt`).
* § 67, OGH **RS0021742** (`ECLI:AT:OGH0002:1994:RS0021742`, 1Ob587/94; 1994-07-14): »Eine falsche Belehrung einer Partei über die Verfahrenshilfe im Rahmen einer Äußerung des Rechtsanwaltes gemäß § 67 zweiter Satz ZPO bedeutet nur die Verletzung der selbständigen vertraglichen Nebenpflicht des beauftragten Rechtsanwalts, dessen Mandanten richtig zu belehren, hat aber keinesfalls zur Folge, daß die mit der Honorarforderung in Rechnung gestellte Erfüllung seiner Hauptleistungspflicht - die Vertretung der Partei in verschiedenen Verfahren - unbrauchbar und für sie wertlos wäre, sodaß ihm auch das dafür verrechnete Honorar nicht gebührte.« Einordnung: falsche Belehrung durch den Anwalt nach § 67 Satz 2 betrifft nur eine vertragliche Nebenpflicht; nicht modelliert.
* § 67, OGH **RS0036114** (`ECLI:AT:OGH0002:1968:RS0036114`, 1Ob295/67; 1968-04-04): »Auch der nach § 67 ZPO vom Kammerausschuß bestellte weitere Anwalt einer armen Partei bedarf weder einer Vollmacht noch einer Substitutionsvollmacht. Seine (mit dem Vollmachtserfordernis begründete) Nichtzulassung zur Berufungsverhandlung, für die er vom Kammerausschuß bestellt worden war, begründet Nichtigkeit.« Einordnung: der von der Kammer bestellte weitere Anwalt bedarf keiner Vollmacht; nicht modelliert.
* § 68, OGH **RS0036229** (`ECLI:AT:OGH0002:1972:RS0036229`, 4Ob557/72; 3Ob126/77; 6Ob707/80; 2Ob504/80; 3Ob136/90; 6Ob106/01h; 9Ob6/12s; 8Ob81/14s; 5Ob263/15k; 2016-03-22): »Mit dem Tod der armen Partei, die dem bestellten Armenanwalt keine Prozessvollmacht erteilt hatte, erlischt dessen Vertretungsbefugnis. In einem solchen Fall bewirkt der Tod die Unterbrechung des Rechtsstreites (ausdrückliche Ablehnung von SZ 19/328!).« Einordnung: Tod der armen Partei ohne Prozessvollmacht beendet die Vertretungsbefugnis; Folge zu § 68 Abs 1 Satz 1 (`erlischtMitTod`), nicht weiter modelliert.
* § 68, OGH **RS0116897** (`ECLI:AT:OGH0002:2002:RS0116897`, 6Ob230/02w; 7Ob45/04z; 10Ob104/05z; 10Ob54/06y; 4Ob117/15g; 2015-08-11): »Die Berufungsfrist wird durch einen bei der Rechtsanwaltskammer gestellten Antrag des zur Verfahrenshilfe bestellten Rechtsanwalts gemäß § 45 Abs 4 RAO auf Enthebung und Bestellung eines anderen Rechtsanwalts (sogenannte Umbestellung) nicht unterbrochen.« Einordnung: zu § 68 Abs 4: Der Antrag des bestellten Anwalts bei der Rechtsanwaltskammer auf Umbestellung unterbricht die Berufungsfrist nicht; `fristEnde68` führt diesen Antrag als `Antrag68.umbestellungBeiKammer` (keine Unterbrechung); ein anderer Antrag als der Enthebungsantrag bei Gericht (RS0034825).
* § 68, OGH **RS0129329** (`ECLI:AT:OGH0002:2014:RS0129329`, 6Ob34/14i; 2014-03-13): »Die Bewilligung der Verfahrenshilfe hindert die Partei nicht, einem anderen Rechtsanwalt Prozessvollmacht zu erteilen. Dies gilt auch dann, wenn der Partei auch im Rahmen der Verfahrenshilfe ein Rechtsanwalt beigegeben wurde. Durch die (zusätzliche) Bevollmächtigung eines frei gewählten Vertreters tritt an der wirksamen Beigebung eines Rechtsanwalts mit der ursprünglichen Bewilligung der Verfahrenshilfe keine Änderung ein.« Einordnung: die Bewilligung hindert nicht die Bevollmächtigung eines weiteren, frei gewählten Anwalts; nicht modelliert.
* § 68, OGH **RS0034825** (`ECLI:AT:OGH0002:1958:RS0034825`, 2Ob683/57; 6Ob191/60 (6Ob233/60); 7Ob683/90; 2Ob529/92; 6Ob230/02w; 5Bkd1/04; 2004-11-15): »Wenn der für das Berufungsverfahren bestellte Armenvertreter innerhalb der Berufungsfrist einen Antrag auf Enthebung stellt, wird die Rechtsmittelfrist bis zur Entscheidung hierüber unterbrochen.« Einordnung: zu § 68 Abs 4: ein Enthebungsantrag des Armenvertreters innerhalb der Berufungsfrist unterbricht die Frist bis zur Entscheidung; `Antrag68.enthebungBeimGericht`, siehe Spannungen.
* § 68, OGH **RS0036170** (`ECLI:AT:OGH0002:1990:RS0036170`, 7Ob683/90; 2Ob529/92; 6Ob230/02w; 5Bkd1/04; 2004-11-15): »Dem Antrag des Verfahrenshelfers auf Entziehung der Verfahrenshilfe kommt keine aufschiebende Wirkung im Sinne des §§ 68 Abs 4, 73 Abs 2 ZPO zu (hier: Antrag auf Entziehung der Verfahrenshilfe wegen Aussichtslosigkeit während laufender Rechtsmittelfrist gegen Berufungsurteil).« Einordnung: der Antrag des Verfahrenshelfers auf Entziehung hat keine aufschiebende Wirkung nach § 68 Abs 4; `fristEnde68` führt ihn als `Antrag68.entziehung` (keine Unterbrechung).

## Spannungen

### Enthebungsantrag des Armenvertreters und Fristunterbrechung: Wortlaut gegen RS0034825
**Art:** Höchstgericht

**Wortlaut:** § 68 Abs 4 Satz 2 ZPO: „Die Zustellung des Beschlusses, womit das Gericht die Verfahrenshilfe für erloschen erklärt oder entzieht, an den Rechtsanwalt unterbricht den Lauf der Frist zur Beantwortung der Klage bzw. Erhebung von Rechtsmitteln gegen andere Entscheidungen des Gerichtes bis zum Eintritt der Rechtskraft des genannten Beschlusses.“ (`NOR40243639`)

**Rechtsprechung:** OGH RS0034825: »Wenn der für das Berufungsverfahren bestellte Armenvertreter innerhalb der Berufungsfrist einen Antrag auf Enthebung stellt, wird die Rechtsmittelfrist bis zur Entscheidung hierüber unterbrochen.« Der Rechtssatz betrifft nur die Rechtsmittelfrist (Berufung), nicht die Frist zur Klagebeantwortung. RS0116897 und RS0036170 betreffen andere Anträge: die Umbestellung bei der Rechtsanwaltskammer (§ 45 Abs 4 RAO; unterbricht die Berufungsfrist nicht) und den Entziehungsantrag des Verfahrenshelfers (keine aufschiebende Wirkung). Ein Widerspruch zu RS0034825 ist daraus nicht belegt; es sind drei verschiedene Anträge.

**Modell:** `Antrag68` trennt die drei Anträge. Nur der Enthebungsantrag bei Gericht innerhalb der Frist gegen andere Entscheidungen (`Antrag68.enthebungBeimGericht`) lässt nach RS0034825 eine Unterbrechung bis zur Entscheidung zu, die der Wortlaut des Satzes 2 nicht anordnet: `fristEnde68` gibt dafür `Ende68.offenUnterbrechungDurchEnthebungsantrag` (Wortlaut gegen Rechtsprechung). Umbestellung bei der Kammer (`Antrag68.umbestellungBeiKammer`) und Entziehungsantrag (`Antrag68.entziehung`) unterbrechen nach RS0116897 und RS0036170 nicht (`Ende68.am`); für die Klagebeantwortung ist RS0034825 nicht einschlägig.

**Wortlautfragen, nicht entschieden:**

* **Beschluss kommt nach Fristablauf (§ 68 Abs 4 Satz 2):** Der Text sagt, die Zustellung „unterbricht den Lauf“ der Frist; ob eine schon abgelaufene Frist wieder anläuft, sagt er nicht. Das Modell unterbricht nur eine noch laufende Frist (`fristEnde68`).
* **Hemmung der Notfristen (§ 222 ZPO):** § 222 Abs 1 hemmt zwischen dem 15. Juli und dem 17. August sowie dem 24. Dezember und dem 6. Jänner die Notfristen im Berufungs- und Revisionsverfahren sowie im Rekurs- und Revisionsrekursverfahren (Satz 2: die Notfrist wird um die Dauer oder den noch übrigen Teil verlängert); Abs 2 nimmt Berufung und Revision gegen Versäumungs- und Anerkenntnisurteile und bestimmte Verfahren (Satz 2 Z 1 bis 10, darunter Z 7 Verfahrenshilfesachen) aus. Nur die Frist zur Erhebung von Rechtsmitteln gegen andere Entscheidungen nach § 68 Abs 4 Satz 2 kann eine gehemmte Notfrist sein; die Frist zur Beantwortung der Klage liegt nicht im Rechtsmittelverfahren und wird nicht gehemmt. `fristEnde68` rechnet ohne Hemmung; fällt die Rechtsmittelfrist in einen dieser Zeiträume und ist § 222 anwendbar, endet sie in der Wirklichkeit später als gerechnet. Ob § 222 Abs 2 Satz 2 Z 7 hier greift, ist eine Frage der Auslegung und nicht entschieden.
* **Jahr in § 68 Abs 1a:** Ob die Jahresfrist nach § 126 Abs 2 verschoben wird, sagt der Text nicht; zwischen dem rechnerischen und dem verschobenen Tag ist das Ergebnis `offen` (`ueberpruefung_wochenende`).
* **Voraussetzungen des § 63 bei § 64b:** Der Satz sagt, die Verfahrenshilfe „wird gewährt“, und nennt die Bedürftigkeit nicht; das Modell sagt `some true` ohne Prüfung des § 63 und lässt die Frage offen (`verfahrenshilfeNachbarrecht`).

## Befunde

* **Ergänzung der Sicherheit (`abs62_beispiele`, `ergaenzung_beispiele`):** Der Antrag hat keine aufschiebende Wirkung; der Beschluss ist nach der Rechtskraft vollstreckbar; unbestrittener deckender Teil schließt die Ergänzung aus.
* **Sonderformen (`abs64_beispiele`, `umfasst64b_ohne_rechtsanwalt`):** § 64a verlangt Bescheinigung, Bekenntnis und Angabe der Begünstigungen; § 64b umfasst nur Gebühren und Reisekosten.
* **Antrag und Zuständigkeit (`antrag65_beispiele`, `abs65_2_beispiele`):** Antrag beim Prozessgericht, beim Bezirksgericht des Aufenthalts nur zu Protokoll bei auswärtigem Sitz; das Prozessgericht erster Instanz entscheidet immer; der Beschluss geht dem Gegner nicht vor der Klage zu.
* **Entziehung und Fristen (`abs68_1_beispiele`, `ueberpruefung_beispiele`, `frist68_beispiele`, `frist68_verschoben`):** Die Frist ruht von der Zustellung bis zur Rechtskraft und beginnt dann voll von neuem; ein Fristende auf einem Sonntag rückt auf den Montag.

**Annahmen:**

* Kodierung „Norm schweigt“ (einheitlich in diesem Paket): `Option.none` bei `Option`-Ergebnissen, `Ausgang.nichtGeregelt` bei `Ausgang`-Ergebnissen; „nur“-Bedingungen sind notwendig (fehlt die Bedingung: `some false` bzw. `ausgeschlossen`, ist sie erfüllt: `none` bzw. `nichtGeregelt`, kein Umkehrschluss). `Wertung.offen` bedeutet nur eine ungeklärte Wertung oder streitige Lesart, nie Schweigen.
* Beträge in Cent; Tage als `Tag`; Orte, Kammern und Zeitpunkte der Zustellung als Nummern.
* Die Frist nach § 68 Abs 4 beginnt am Tag der Rechtskraft zu zählen (`tagesfristEnde` mit dem Ereignis Rechtskraft), die Länge ist Eingabe (vier Wochen, 14 Tage oder anderes).
* Das Jahr in § 68 Abs 1a endet an der gleichen Monat-und-Tag-Stelle des Folgejahres; ein 29. Februar ist nicht gesondert behandelt.

## Mutationstest

`tools/mutiere.py` (Lauf nach der Zweitlesung): 112 Mutanten, 109 gültig, 105 getötet, 4 überlebt, 3 ungültig. Die Überlebenden sind gleichwertig: vertauschte Argumente des Kleene-`oder` in `erloschenZuErklaeren`; der Karfreitag-Schalter von `Regel.zpo126.verschiebe` in `ueberpruefungGeboten`; die Länge des Februar im falschen Jahr (`jahr + 2`, `jahr - 1`): ein 29. 2. als Abschlusstag gibt es nur im Schaltjahr `jahr`, im Jahr davor, danach und zwei Jahre danach hat der Februar nur 28 Tage. `umfasst64b_ohne_rechtsanwalt` und `frist68_verschoben` haben in diesem Modul keinen brechenden Mutanten (die Verschiebung liegt in `Bevollmaechtigte34`); Handmutant mit zusätzlichem `.rechtsanwalt` getötet. `ueberpruefung_schaltjahr` tötet die Mutanten der Schalttagsrechnung; `frist68_beispiele` bindet die drei Anträge von `Antrag68`.

## Nicht modelliert

* @nicht-modelliert p68/abs3/satz2: Verweis auf § 381 ZPO (liegt nicht in diesem Paket).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62, 64a, 64b, 65, 67, 68 ZPO, OGH RS0034825 (Ergänzung der Sicherheit, Verfahrenshilfe-Verlauf, Entziehung, Fristunterbrechung) | `frist68_beispiele`, `abs68_1_beispiele`, `ueberpruefung_wochenende`

namespace AustrianLawLean.ZPO.Verfahrenshilfeverlauf62

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr tageImMonat)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Verfahrenshilfe (Beguenstigung klageZuProtokollMoeglich)

/-! ## § 62: Fortsetzung und Ergänzung der Sicherheit -/

/-- **§ 62 Abs 1:** Nach rechtzeitigem Erlag der Sicherheitssumme oder Ableistung des Eides ist das Verfahren in der Hauptsache auf Antrag
einer Partei fortzusetzen (`some true`). Ohne rechtzeitigen Erlag oder Eid oder ohne Antrag trifft der Absatz keine Aussage (`none`).
@key p62/abs1 -/
def fortzusetzen (erlagOderEidRechtzeitig antragEinerPartei : Bool) : Option Bool :=
  if erlagOderEidRechtzeitig && antragEinerPartei then some true else none

/-- **§ 62 Abs 2 Satz 1:** Reicht die geleistete Sicherheit im Lauf des Rechtsstreits nicht hin, kann der Beklagte die Ergänzung beantragen,
sofern nicht ein zur Deckung ausreichender Teil des erhobenen Anspruchs unbestritten ist. Ob die Sicherheit „nicht hinreicht“, ist eine
Wertung. Ein unbestrittener deckender Teil schließt den Antrag aus (`ausgeschlossen`); reicht die Sicherheit hin, sagt der Satz nichts
(`nichtGeregelt`).
@key p62/abs2/satz1 -/
def ergaenzungBeantragbar (sicherheitHinreichend : Wertung) (deckenderTeilUnbestritten : Bool) : Ausgang :=
  if deckenderTeilUnbestritten then .ausgeschlossen else Ausgang.ausWertung (Wertung.nicht sicherheitHinreichend)

/-- **§ 62 Abs 2 Satz 2 erster Halbsatz:** Dem Antrag kommt aufschiebende Wirkung nicht zu.
@key p62/abs2/satz2 -/
def aufschiebendeWirkungErgaenzungsantrag : Bool := false

/-- **§ 62 Abs 2 Satz 2 zweiter Halbsatz:** Der Beschluss, der die Ergänzung anordnet, ist nach eingetretener Rechtskraft vollstreckbar
(`some true`); vor der Rechtskraft sagt der Satz nichts (`none`).
@key p62/abs2/satz2 -/
def ergaenzungsbeschlussVollstreckbar (rechtskraft : Bool) : Option Bool := if rechtskraft then some true else none

/-! ## § 64a: Verfahrenshilfe für die Anerkennung und Vollstreckung aus anderen Mitgliedstaaten -/

/-- Der Antrag auf Verfahrenshilfe für die Anerkennung (alle Felder Pflichtfelder). -/
structure Antrag64a where
  /-- In einem anderen Mitgliedstaat der Europäischen Union wurde für den Rechtsstreit Verfahrenshilfe gewährt. -/
  gewaehrtImAnderenMitgliedstaat : Bool
  /-- Die Gewährung ist im Antrag bescheinigt. -/
  gewaehrungBescheinigt : Bool
  /-- Ein Vermögensbekenntnis (§ 66) ist angeschlossen. -/
  bekenntnisAngeschlossen : Bool
  /-- Die begehrten Begünstigungen des § 64 Abs 1 sind angegeben. -/
  begehrteBeguenstigungen : List Beguenstigung
  deriving DecidableEq, Repr

/-- **§ 64a Satz 1:** Wer in einem anderen Mitgliedstaat für den Rechtsstreit Verfahrenshilfe erhalten hat, hat für die Anerkennung und
Vollstreckung Anspruch auf Verfahrenshilfe nach diesem Titel (`some true`); sonst sagt der Satz nichts (`none`).
@key p64a/t1/satz1 -/
def anspruchAnerkennung (a : Antrag64a) : Option Bool := if a.gewaehrtImAnderenMitgliedstaat then some true else none

/-- **§ 64a Satz 2:** Der Antrag muss die Gewährung bescheinigen, ein Vermögensbekenntnis anschließen und die begehrten Begünstigungen
angeben. Sind es keine Begünstigungen, ist nichts angegeben.
@key p64a/t1/satz2 -/
def antragVollstaendig (a : Antrag64a) : Bool :=
  a.gewaehrungBescheinigt && a.bekenntnisAngeschlossen && !a.begehrteBeguenstigungen.isEmpty

/-- **§ 64a Satz 3:** Das Gericht hat auszusprechen, in welchem Ausmaß die Begünstigungen des § 64 Abs 1 gewährt werden: Der Ausspruch ist
bei bestehendem Anspruch geboten (`some true`); ohne Anspruch trifft der Satz keine Aussage (`none`).
@key p64a/t1/satz3 -/
def ausmassAuszusprechen (a : Antrag64a) : Option Bool := if a.gewaehrtImAnderenMitgliedstaat then some true else none

/-! ## § 64b: Nachbarrechtsstreitigkeiten -/

/-- **§ 64b Satz 1:** Zur außergerichtlichen Streitbeilegung in nachbarrechtlichen Streitigkeiten nach § 364 Abs 3 ABGB wird Verfahrenshilfe
für den Antrag nach § 433 Abs 1 gewährt (`some true`). Ob die Voraussetzungen des § 63 zusätzlich verlangt sind, sagt der Satz nicht;
außerhalb dieses Falls trifft er keine Aussage (`none`).
@key p64b/t1/satz1 -/
def verfahrenshilfeNachbarrecht (nachbarrechtlicheStreitigkeit antragNach433 : Bool) : Option Bool :=
  if nachbarrechtlicheStreitigkeit && antragNach433 then some true else none

/-- **§ 64b Satz 2:** Die Verfahrenshilfe umfasst die Begünstigungen nach § 64 Abs 1 Z 1 (Gebühren) und Z 5 (Reisekosten).
@key p64b/t1/satz2 -/
def umfasst64b : List Beguenstigung := [.gebuehrenbefreiung, .reisekosten]

/-! ## § 65: Antrag und Zuständigkeit -/

/-- Wo der Antrag gestellt wird. -/
inductive Antragsort where
  | prozessgerichtErsterInstanz
  | bezirksgerichtAufenthalt
  deriving DecidableEq, Repr

/-- Wie der Antrag gestellt wird. -/
inductive Antragsform where
  | schriftlich
  | zuProtokoll
  deriving DecidableEq, Repr

/-- **§ 65 Abs 1 Satz 1 und 2:** Die Verfahrenshilfe ist beim Prozessgericht erster Instanz schriftlich oder zu Protokoll zu beantragen. Liegt
der Sitz des Prozessgerichts außerhalb des Bezirksgerichtssprengels, in dem die Partei ihren Aufenthalt hat, kann sie den Antrag beim
Bezirksgericht ihres Aufenthalts zu Protokoll erklären. Außerhalb dieser Ausnahme sagt § 65 zum Antrag beim Bezirksgericht des Aufenthalts nichts (`nichtGeregelt`; Satz 1 nennt nur das Prozessgericht, ein Verbot steht
nicht im Text).
@key p65/abs1/satz1
@key p65/abs1/satz2 -/
def antragZulaessig (ort : Antragsort) (form : Antragsform) (sitzAusserhalbSprengel : Bool) : Ausgang :=
  match ort with
  | .prozessgerichtErsterInstanz => .besteht
  | .bezirksgerichtAufenthalt => if sitzAusserhalbSprengel && decide (form = .zuProtokoll) then .besteht else .nichtGeregelt

/-- **§ 65 Abs 1 Satz 2 zweiter Teil:** Im Fall des § 64 Abs 1 Z 4 kann die Partei gemeinsam mit dem Antrag die Klage, den Widerspruch gegen
ein Versäumungsurteil oder den Einspruch gegen einen Zahlungsbefehl zu Protokoll erklären; die Voraussetzungen der Z 4 sind die des
Moduls `Verfahrenshilfe`.
@key p65/abs1/satz2 -/
def klageGemeinsamMitAntrag (geboten anwaltBeigegeben anderesGerichtssprengel : Bool) : Bool :=
  klageZuProtokollMoeglich geboten anwaltBeigegeben anderesGerichtssprengel

/-- Die Instanz. -/
inductive Instanz where
  | erste
  | hoehere
  deriving DecidableEq, Repr

/-- **§ 65 Abs 2 Satz 1:** Über den Antrag hat stets das Prozessgericht erster Instanz zu entscheiden, auch wenn sich die Notwendigkeit erst
im Verfahren vor einer höheren Instanz ergibt (die Instanz, in der die Notwendigkeit entsteht, ist deshalb keine Eingabe).
@key p65/abs2/satz1 -/
def entscheidendeInstanz : Instanz := .erste

/-- **§ 65 Abs 2 Satz 2:** Der Beschluss darf dem Gegner frühestens mit der Klage zugestellt werden: nicht vor der Zustellung der Klage; ist
die Klage noch nicht zugestellt, ist die Zustellung unzulässig (`some false`). „Frühestens“ ist eine Untergrenze: Ab der Zustellung der Klage
sagt § 65 nur, dass ihm die Zustellung nicht entgegensteht (`none`), nicht, dass sie zulässig ist. Die Zeitpunkte sind laufende Nummern.
@key p65/abs2/satz2 -/
def zustellungAnGegnerNach65 (zustellungBeschluss : Nat) (zustellungKlage : Option Nat) : Option Bool :=
  match zustellungKlage with
  | some k => if k ≤ zustellungBeschluss then none else some false
  | none => some false

/-! ## § 67: Bestellung des Rechtsanwalts -/

/-- **§ 67 Satz 1:** Hat das Gericht die Beigebung eines Rechtsanwalts beschlossen, benachrichtigt es den Ausschuss der nach dem Sitz des
Prozessgerichts zuständigen Rechtsanwaltskammer (`some Kammer`); die Kammer wird aus dem Sitz des Prozessgerichts abgeleitet, nicht aus
dem Aufenthalt der Partei. Ohne Beigebungsbeschluss: keine Aussage (`none`). Orte und Kammern sind Nummern.
@key p67/t1/satz1 -/
def zustaendigeKammer (beigebungBeschlossen : Bool) (sitzProzessgericht : Nat) (kammerFuerSitz : Nat → Nat) : Option Nat :=
  if beigebungBeschlossen then some (kammerFuerSitz sitzProzessgericht) else none

/-- **§ 67 Satz 2:** Wünschen der Partei über die Auswahl des Rechtsanwalts ist im Einvernehmen mit dem namhaft gemachten Rechtsanwalt nach
Möglichkeit zu entsprechen: Ohne Einvernehmen sagt der Satz nichts (`nichtGeregelt`, kein Umkehrschluss); im Einvernehmen entscheidet die
Möglichkeit (Wertung): möglich ist Entsprechen geboten (`besteht`), nicht möglich entfällt die Pflicht (`ausgeschlossen`).
@key p67/t1/satz2 -/
def wunschZuEntsprechen (einvernehmenMitNamhaftGemachtem : Bool) (moeglich : Wertung) : Ausgang :=
  if einvernehmenMitNamhaftGemachtem then
    match moeglich with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  else .nichtGeregelt

/-! ## § 68: Erlöschen und Entziehung der Verfahrenshilfe -/

/-- **§ 68 Abs 1 Satz 1:** Die Verfahrenshilfe erlischt mit dem Tod der Partei (`some true`); sonst sagt der Satz nichts (`none`).
@key p68/abs1/satz1 -/
def erlischtMitTod (parteiGestorben : Bool) : Option Bool := if parteiGestorben then some true else none

/-- **§ 68 Abs 1 Satz 2:** Das Prozessgericht erster Instanz hat die Verfahrenshilfe so weit für erloschen zu erklären, als Änderungen in
den Vermögensverhältnissen dies erfordern oder die weitere Rechtsverfolgung oder Rechtsverteidigung als offenbar mutwillig oder aussichtslos
erscheint. Beide Gründe sind Wertungen; ein feststehender Grund entscheidet.
@key p68/abs1/satz2 -/
def erloschenZuErklaeren (vermoegensaenderungErfordertEs offenbarMutwilligOderAussichtslos : Wertung) : Wertung :=
  Wertung.oder vermoegensaenderungErfordertEs offenbarMutwilligOderAussichtslos

/-- **§ 68 Abs 1a:** Wird nicht innerhalb eines Jahres nach Abschluss des Rechtsstreits ein Vollstreckungsverfahren eingeleitet, ist bei dessen
Einleitung von Amts wegen zu überprüfen, ob die Voraussetzungen weiterhin vorliegen. Das Jahr endet nach § 125 Abs 2 Satz 1 an dem Tag, der dem Abschlusstag nach
Monat und Tag entspricht; fehlt dieser Tag im letzten Monat (29. Februar eines Schaltjahres), endet es nach Satz 2 mit dem letzten Tag dieses Monats
(28. Februar). Ob die Fristverschiebung des § 126 Abs 2 auf dieses Jahr anzuwenden ist, sagt der Text nicht: Zwischen dem rechnerischen
und dem verschobenen Tag ist das Ergebnis `offen`; bis zum rechnerischen Tag ist die Überprüfung nicht geboten (`nein`), danach geboten (`ja`).
@key p68/abs1a -/
def ueberpruefungGeboten (k : Fristkalender) (jahr monat tag : Nat) (einleitung : Tag) : Wertung :=
  let rechnerisch := tagNr (jahr + 1) monat (min tag (tageImMonat (jahr + 1) monat))
  let e := Ende.aus rechnerisch (Regel.zpo126.verschiebe k false rechnerisch)
  Wertung.nicht (e.rechtzeitig einleitung)

/-- **§ 68 Abs 2 Satz 1:** Das Prozessgericht erster Instanz hat die Verfahrenshilfe so weit zu entziehen, als sich herausstellt, dass die
seinerzeit angenommenen Voraussetzungen nicht gegeben gewesen sind (`some true`); sonst trifft der Satz keine Aussage (`none`).
@key p68/abs2/satz1 -/
def zuEntziehen (herausgestelltNichtGegeben : Bool) : Option Bool := if herausgestelltNichtGegeben then some true else none

/-- **§ 68 Abs 2 Satz 2:** Bei Entziehung hat die Partei die einstweilen befreiten Beträge (§ 64 Abs 1 Z 1) zu entrichten oder zu ersetzen und
den beigegebenen Rechtsanwalt nach dem Tarif zu entlohnen: die Summe aus befreiten Beträgen und Entlohnung (Cent).
@key p68/abs2/satz2 -/
def folgeDerEntziehung (befreiteBetraege anwaltstarif : Nat) : Nat := befreiteBetraege + anwaltstarif

/-- Der Weg der Entscheidung. -/
inductive Entscheidungsweg where
  | beschluss
  | rekursverfahren
  deriving DecidableEq, Repr

/-- **§ 68 Abs 2 Satz 3:** Über den Entlohnungsanspruch hat das Gericht mit Beschluss zu entscheiden.
@key p68/abs2/satz3 -/
def entlohnungEntschieden : Entscheidungsweg := .beschluss

/-- **§ 68 Abs 2 Satz 4:** Das Gericht hat den Ersatz von Gerichtsgebühren auch der Höhe nach festzulegen (`true`); über Einwendungen gegen die
Höhe ist im Rekursverfahren zu entscheiden.
@key p68/abs2/satz4 -/
def gebuehrenHoeheFestzulegen : Bool := true

/-- Der Weg für Einwendungen gegen die Höhe der Gerichtsgebühren (§ 68 Abs 2 Satz 4). -/
def einwendungenGegenHoehe : Entscheidungsweg := .rekursverfahren

/-- **§ 68 Abs 3 Satz 1:** Im Zug eines Verfahrens nach Abs 1, 1a und 2 kann das Gericht die Parteien unter Setzung einer angemessenen Frist
zur Beibringung eines neuen Vermögensbekenntnisses und, soweit zumutbar, von Belegen auffordern (Ermächtigung): in einem solchen
Verfahren ist die Aufforderung zulässig (`besteht`), sonst sagt der Satz nichts (`nichtGeregelt`).
@key p68/abs3/satz1 -/
def aufforderungZulaessig (imVerfahrenNachAbs1Abs1aAbs2 : Bool) : Ausgang := if imVerfahrenNachAbs1Abs1aAbs2 then .besteht else .nichtGeregelt

/-- **§ 68 Abs 4 Satz 1:** Erklärt das Gericht die Verfahrenshilfe für erloschen oder entzieht es sie, bleibt der bestellte Rechtsanwalt noch bis
zum Eintritt der Rechtskraft des Beschlusses berechtigt und verpflichtet, für die Partei zu handeln, soweit dies nötig ist, um sie vor
Rechtsnachteilen zu schützen (`some true`). Nach der Rechtskraft oder ohne Beschluss: keine Aussage (`none`).
@key p68/abs4/satz1 -/
def anwaltBleibtBefugt (beschlussErloschenOderEntzogen rechtskraftEingetreten : Bool) : Option Bool :=
  if beschlussErloschenOderEntzogen && !rechtskraftEingetreten then some true else none

/-- Die Fristen, für die § 68 Abs 4 Satz 2 die Unterbrechung anordnet. -/
inductive Frist68 where
  /-- Frist zur Beantwortung der Klage. -/
  | klagebeantwortung
  /-- Frist zur Erhebung von Rechtsmitteln gegen andere Entscheidungen des Gerichts. -/
  | rechtsmittelGegenAndereEntscheidung
  /-- Jede andere Frist: Satz 2 erfasst sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Anträge des bestellten Rechtsanwalts (mit dem Tag der Antragstellung), die in der Rechtsprechung im Zusammenhang mit § 68 Abs 4 behandelt
werden. Sie sind verschieden und werden nicht zusammengeworfen. -/
inductive Antrag68 where
  /-- Antrag auf Enthebung bei Gericht (RS0034825). -/
  | enthebungBeimGericht (tag : Tag)
  /-- Antrag auf Umbestellung bei der Rechtsanwaltskammer nach § 45 Abs 4 RAO (RS0116897). -/
  | umbestellungBeiKammer (tag : Tag)
  /-- Antrag des Verfahrenshelfers auf Entziehung der Verfahrenshilfe (RS0036170). -/
  | entziehung (tag : Tag)
  deriving DecidableEq, Repr

/-- Das Ende der Frist nach § 68 Abs 4. -/
inductive Ende68 where
  /-- Die Frist endet an diesem Tag. -/
  | am (tag : Tag)
  /-- Die Frist ist unterbrochen, ein Ende steht noch nicht fest. -/
  | unterbrochen
  /-- Der Wortlaut ordnet keine Unterbrechung an, RS0034825 nimmt sie für den Enthebungsantrag bei Gericht innerhalb der Rechtsmittelfrist bis
  zur Entscheidung darüber an: Wortlaut und Rechtsprechung gehen verschieden aus. -/
  | offenUnterbrechungDurchEnthebungsantrag
  /-- Die Frist gehört nicht zu den von Satz 2 erfassten. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 68 Abs 4 Satz 2 und 3:** Die Zustellung des Beschlusses an den Rechtsanwalt unterbricht den Lauf der Frist zur Beantwortung der Klage
oder zur Erhebung von Rechtsmitteln gegen andere Entscheidungen des Gerichts bis zum Eintritt der Rechtskraft; mit der Rechtskraft beginnt die
volle Frist von neuem. Für andere Fristen sagt der Satz nichts (`nichtErfasst`). `unterbrochen`: ein Ende steht noch nicht fest. Eine schon
abgelaufene Frist wird nicht unterbrochen (es läuft nichts, das unterbrochen werden könnte). Hat der bestellte Rechtsanwalt innerhalb der Frist
bei Gericht einen Enthebungsantrag gegen die Rechtsmittelfrist gestellt und liegt noch kein Beschluss zugestellt vor, gehen Wortlaut und
RS0034825 verschieden aus (`offenUnterbrechungDurchEnthebungsantrag`, siehe Spannungen); Umbestellung bei der Kammer und Entziehungsantrag
unterbrechen nach RS0116897 und RS0036170 nicht, und für die Klagebeantwortung gilt RS0034825 nicht. Das Ende rechnet nach § 125 Abs 1, § 126 Abs 2; die Hemmung der Notfristen im
Rechtsmittelverfahren nach § 222 ZPO ist nicht eingerechnet (siehe Wortlautfragen).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
@key p68/abs4/satz2
@key p68/abs4/satz3 -/
def fristEnde68 (k : Fristkalender) (art : Frist68) (beginn : Tag) (tage : Nat) (zustellungBeschluss rechtskraft : Option Tag) (antrag : Option Antrag68) :
    Ende68 :=
  match art with
  | .andere => .nichtErfasst
  | _ =>
    let urspruenglich := letzterTag (fun a => tagesfristEnde k a tage) beginn
    match zustellungBeschluss with
    | none =>
      match art, antrag with
      | .rechtsmittelGegenAndereEntscheidung, some (.enthebungBeimGericht a) =>
        if a ≤ urspruenglich then .offenUnterbrechungDurchEnthebungsantrag else .am urspruenglich
      | _, _ => .am urspruenglich
    | some z =>
      if urspruenglich < z then .am urspruenglich
      else match rechtskraft with
        | none => .unterbrochen
        | some r => .am (letzterTag (fun a => tagesfristEnde k a tage) r)

/-! ## Sätze -/

/-- § 62 Abs 1 und 2 Satz 2: Alle Ausgänge. -/
theorem abs62_beispiele :
    fortzusetzen true true = some true ∧ fortzusetzen true false = none ∧ fortzusetzen false true = none ∧
    ergaenzungsbeschlussVollstreckbar true = some true ∧ ergaenzungsbeschlussVollstreckbar false = none ∧
    aufschiebendeWirkungErgaenzungsantrag = false := by decide

/-- § 62 Abs 2 Satz 1: Ergänzung nur bei nicht hinreichender Sicherheit und ohne unbestrittenen deckenden Teil. -/
theorem ergaenzung_beispiele :
    ergaenzungBeantragbar .nein false = .besteht ∧ ergaenzungBeantragbar .ja false = .nichtGeregelt ∧
    ergaenzungBeantragbar .nein true = .ausgeschlossen ∧ ergaenzungBeantragbar .offen false = .offen ∧
    ergaenzungBeantragbar .offen true = .ausgeschlossen := by decide

/-- Ein Antrag nach § 64a. -/
def antrag : Antrag64a := ⟨true, true, true, [.gebuehrenbefreiung]⟩

/-- § 64a und § 64b: Alle Ausgänge. -/
theorem abs64_beispiele :
    anspruchAnerkennung antrag = some true ∧ anspruchAnerkennung { antrag with gewaehrtImAnderenMitgliedstaat := false } = none ∧
    antragVollstaendig antrag = true ∧ antragVollstaendig { antrag with gewaehrungBescheinigt := false } = false ∧
    antragVollstaendig { antrag with bekenntnisAngeschlossen := false } = false ∧
    antragVollstaendig { antrag with begehrteBeguenstigungen := [] } = false ∧
    ausmassAuszusprechen antrag = some true ∧ ausmassAuszusprechen { antrag with gewaehrtImAnderenMitgliedstaat := false } = none ∧
    verfahrenshilfeNachbarrecht true true = some true ∧ verfahrenshilfeNachbarrecht true false = none ∧
    verfahrenshilfeNachbarrecht false true = none ∧ umfasst64b = [.gebuehrenbefreiung, .reisekosten] := by decide

/-- § 64b: Rechtsanwalt, Protokoll und Sicherheitsleistung gehören nicht zum Umfang. -/
theorem umfasst64b_ohne_rechtsanwalt :
    Beguenstigung.rechtsanwalt ∉ umfasst64b ∧ Beguenstigung.sicherheitsleistung ∉ umfasst64b ∧
    Beguenstigung.klageZuProtokoll ∉ umfasst64b := by decide

/-- § 65 Abs 1: Alle Ausgänge der Antragstellung. -/
theorem antrag65_beispiele :
    antragZulaessig .prozessgerichtErsterInstanz .schriftlich false = .besteht ∧
    antragZulaessig .prozessgerichtErsterInstanz .zuProtokoll false = .besteht ∧
    antragZulaessig .bezirksgerichtAufenthalt .zuProtokoll true = .besteht ∧
    antragZulaessig .bezirksgerichtAufenthalt .schriftlich true = .nichtGeregelt ∧
    antragZulaessig .bezirksgerichtAufenthalt .zuProtokoll false = .nichtGeregelt ∧
    klageGemeinsamMitAntrag false false true = true ∧ klageGemeinsamMitAntrag true false true = false ∧
    klageGemeinsamMitAntrag false true true = false ∧ klageGemeinsamMitAntrag false false false = false := by decide

/-- § 65 Abs 2: Das Prozessgericht erster Instanz entscheidet immer; der Beschluss geht dem Gegner nicht vor der Klage zu. -/
theorem abs65_2_beispiele :
    entscheidendeInstanz = .erste ∧
    zustellungAnGegnerNach65 5 (some 5) = none ∧ zustellungAnGegnerNach65 6 (some 5) = none ∧
    zustellungAnGegnerNach65 4 (some 5) = some false ∧ zustellungAnGegnerNach65 4 none = some false := by decide

/-- § 67 Satz 1: Die Kammer folgt dem Sitz des Prozessgerichts. -/
theorem kammer_folgt_sitz (f : Nat → Nat) (sitz : Nat) : zustaendigeKammer true sitz f = some (f sitz) := rfl

theorem abs67_beispiele :
    zustaendigeKammer false 3 (fun s => s + 100) = none ∧ zustaendigeKammer true 3 (fun s => s + 100) = some 103 ∧
    wunschZuEntsprechen true .ja = .besteht ∧ wunschZuEntsprechen false .ja = .nichtGeregelt ∧
    wunschZuEntsprechen true .nein = .ausgeschlossen ∧ wunschZuEntsprechen true .offen = .offen ∧
    wunschZuEntsprechen false .offen = .nichtGeregelt := by decide

/-- § 68 Abs 1: Alle Ausgänge; ein feststehender Grund entscheidet gegen ein offenes Ergebnis. -/
theorem abs68_1_beispiele :
    erlischtMitTod true = some true ∧ erlischtMitTod false = none ∧
    erloschenZuErklaeren .ja .nein = .ja ∧ erloschenZuErklaeren .nein .ja = .ja ∧ erloschenZuErklaeren .nein .nein = .nein ∧
    erloschenZuErklaeren .offen .ja = .ja ∧ erloschenZuErklaeren .offen .nein = .offen ∧ erloschenZuErklaeren .offen .offen = .offen := by
  decide

/-- § 68 Abs 1a: Abschluss am 15. 12. 2025: Jahr endet Dienstag, 15. 12. 2026 (kein Wochenende). Einleitung davor oder am Jahrestag:
Überprüfung nicht geboten; danach geboten. -/
theorem ueberpruefung_beispiele :
    ueberpruefungGeboten kalender2026 2025 12 15 (tagNr 2026 12 14) = .nein ∧
    ueberpruefungGeboten kalender2026 2025 12 15 (tagNr 2026 12 15) = .nein ∧
    ueberpruefungGeboten kalender2026 2025 12 15 (tagNr 2026 12 16) = .ja := by decide

/-- § 68 Abs 1a, § 125 Abs 2 Satz 2: Abschluss am 29. 2. 2024 (Schaltjahr): Das Jahr endet am letzten Tag des Februar 2025, am Freitag, 28. 2. (nicht am
1. 3.). Einleitung am 28. 2. 2025: nicht geboten; am 1. 3. und 3. 3. 2025: geboten. Abschluss am 29. 2. 2024 wäre sonst am 1. 3. 2025 noch innerhalb
des Jahres. -/
theorem ueberpruefung_schaltjahr :
    ueberpruefungGeboten kalender2026 2024 2 29 (tagNr 2025 2 28) = .nein ∧
    ueberpruefungGeboten kalender2026 2024 2 29 (tagNr 2025 3 1) = .ja ∧
    ueberpruefungGeboten kalender2026 2024 2 29 (tagNr 2025 3 3) = .ja ∧
    ueberpruefungGeboten kalender2026 2023 2 28 (tagNr 2024 2 28) = .nein := by decide

/-- § 68 Abs 1a: Fällt das Jahresende auf einen Samstag (Abschluss 19. 12. 2025; Jahrestag Samstag, 19. 12. 2026), ist am Samstag und
am Montag nicht klar, ob verschoben wird: Einleitung am Montag, 21. 12.: offen; am Dienstag, 22. 12.: geboten; am Samstag: nicht geboten. -/
theorem ueberpruefung_wochenende :
    ueberpruefungGeboten kalender2026 2025 12 19 (tagNr 2026 12 19) = .nein ∧
    ueberpruefungGeboten kalender2026 2025 12 19 (tagNr 2026 12 21) = .offen ∧
    ueberpruefungGeboten kalender2026 2025 12 19 (tagNr 2026 12 22) = .ja := by decide

/-- § 68 Abs 2: Alle Ausgänge. -/
theorem abs68_2_beispiele :
    zuEntziehen true = some true ∧ zuEntziehen false = none ∧ folgeDerEntziehung 12000 50000 = 62000 ∧
    entlohnungEntschieden = .beschluss ∧ gebuehrenHoeheFestzulegen = true ∧ einwendungenGegenHoehe = .rekursverfahren ∧
    entlohnungEntschieden ≠ einwendungenGegenHoehe := by decide

/-- § 68 Abs 3 und 4 Satz 1: Alle Ausgänge. -/
theorem abs68_3_4_beispiele :
    aufforderungZulaessig true = .besteht ∧ aufforderungZulaessig false = .nichtGeregelt ∧
    anwaltBleibtBefugt true false = some true ∧ anwaltBleibtBefugt true true = none ∧ anwaltBleibtBefugt false false = none := by decide

/-- § 68 Abs 4 Satz 2 und 3: Berufungsfrist 4 Wochen (28 Tage) ab Montag, 2. 11. 2026: Ende Montag, 30. 11. Zustellung des Beschlusses am
10. 11.: Frist unterbrochen, kein Ende; Rechtskraft am 20. 11. (Freitag): neue Frist bis Freitag, 18. 12. (20. 11. + 28). Andere Fristen sind
nicht erfasst; ein Enthebungsantrag bei Gericht innerhalb der Rechtsmittelfrist ohne Beschluss lässt die Unterbrechung offen, Umbestellung bei
der Kammer, Entziehungsantrag und Klagebeantwortung unterbrechen nicht. -/
theorem frist68_beispiele :
    fristEnde68 kalender2026 .rechtsmittelGegenAndereEntscheidung (tagNr 2026 11 2) 28 none none none = .am (tagNr 2026 11 30) ∧
    fristEnde68 kalender2026 .rechtsmittelGegenAndereEntscheidung (tagNr 2026 11 2) 28 (some (tagNr 2026 11 10)) none none = .unterbrochen ∧
    fristEnde68 kalender2026 .klagebeantwortung (tagNr 2026 11 2) 28 (some (tagNr 2026 11 10)) (some (tagNr 2026 11 20)) none =
      .am (tagNr 2026 12 18) ∧
    fristEnde68 kalender2026 .klagebeantwortung (tagNr 2026 11 2) 28 (some (tagNr 2026 11 30)) none none = .unterbrochen ∧
    fristEnde68 kalender2026 .klagebeantwortung (tagNr 2026 11 2) 28 (some (tagNr 2026 12 1)) none none = .am (tagNr 2026 11 30) ∧
    fristEnde68 kalender2026 .andere (tagNr 2026 11 2) 28 (some (tagNr 2026 11 10)) none none = .nichtErfasst ∧
    fristEnde68 kalender2026 .rechtsmittelGegenAndereEntscheidung (tagNr 2026 11 2) 28 none none (some (.enthebungBeimGericht (tagNr 2026 11 20))) =
      .offenUnterbrechungDurchEnthebungsantrag ∧
    fristEnde68 kalender2026 .rechtsmittelGegenAndereEntscheidung (tagNr 2026 11 2) 28 none none (some (.enthebungBeimGericht (tagNr 2026 11 30))) =
      .offenUnterbrechungDurchEnthebungsantrag ∧
    fristEnde68 kalender2026 .rechtsmittelGegenAndereEntscheidung (tagNr 2026 11 2) 28 none none (some (.enthebungBeimGericht (tagNr 2026 12 1))) =
      .am (tagNr 2026 11 30) ∧
    fristEnde68 kalender2026 .rechtsmittelGegenAndereEntscheidung (tagNr 2026 11 2) 28 none none (some (.umbestellungBeiKammer (tagNr 2026 11 20))) =
      .am (tagNr 2026 11 30) ∧
    fristEnde68 kalender2026 .rechtsmittelGegenAndereEntscheidung (tagNr 2026 11 2) 28 none none (some (.entziehung (tagNr 2026 11 20))) =
      .am (tagNr 2026 11 30) ∧
    fristEnde68 kalender2026 .klagebeantwortung (tagNr 2026 11 2) 28 none none (some (.enthebungBeimGericht (tagNr 2026 11 20))) =
      .am (tagNr 2026 11 30) := by decide

/-- § 68 Abs 4 Satz 3: Die volle Frist beginnt neu; ein Ende auf einem Sonntag rückt auf den Montag (Rechtskraft am 22. 11. 2026, 28 Tage
später Sonntag, 20. 12.: Ende Montag, 21. 12.). -/
theorem frist68_verschoben :
    fristEnde68 kalender2026 .klagebeantwortung (tagNr 2026 11 2) 28 (some (tagNr 2026 11 10)) (some (tagNr 2026 11 22)) none =
      .am (tagNr 2026 12 21) := by decide

/-- § 68 Abs 4 Satz 3: Läuft die Frist bei der Zustellung noch, beginnt sie mit der Rechtskraft von neuem, unabhängig vom ursprünglichen
Beginn. -/
theorem frist68_neubeginn_ab_rechtskraft (k : Fristkalender) (a : Frist68) (ha : a ≠ .andere) (b : Tag) (n : Nat) (z r : Tag)
    (h : letzterTag (fun t => tagesfristEnde k t n) b ≥ z) (e : Option Antrag68) :
    fristEnde68 k a b n (some z) (some r) e = .am (letzterTag (fun t => tagesfristEnde k t n) r) := by
  have h' : ¬ letzterTag (fun t => tagesfristEnde k t n) b < z := Nat.not_lt.mpr h
  cases a
  · simp [fristEnde68, h']
  · simp [fristEnde68, h']
  · exact absurd rfl ha

/-- **Frühjahr 2020:** 14 Tage ab 9. 3. enden am 15. 5.; ab 6. 3. am 20. 3. (abgelaufen). -/
theorem fristEnde68_fruehjahr2020 :
    fristEnde68 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .klagebeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) 14 none none none = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    fristEnde68 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .klagebeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2020 3 6) 14 none none none = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) := by decide +kernel

end AustrianLawLean.ZPO.Verfahrenshilfeverlauf62
