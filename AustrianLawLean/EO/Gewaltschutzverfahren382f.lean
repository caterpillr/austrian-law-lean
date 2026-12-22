import AustrianLawLean.EO.Fristart78
import AustrianLawLean.EO.Gewaltschutz382b
import AustrianLawLean.SPG.Betretungsverbot
import AustrianLawLean.ZustG.Sonderzustellung

/-!
# Verfahren beim Schutz vor Gewalt und vor Eingriffen in die Privatsphäre (§§ 382f bis 382h EO)

Wer die gefährdete Partei vertritt, wann der Antragsgegner nicht gehört wird und wann er zu einer Gewaltpräventionsberatung beauftragt werden kann (§ 382f), welche Abgabestelle gilt (§ 382g) und wer wovon zu verständigen ist (§ 382h). Die Voraussetzungen der Verfügungen rechnet `Gewaltschutz382b`, das Betretungsverbot `SPG.Betretungsverbot`, die Zustellung ohne Versuch `ZustG.Sonderzustellung`; dieses Modul ruft deren Funktionen auf. Der Vollzug (§ 382i) steht in `Gewaltschutzvollzug382i`.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 382f (`NOR40238965`), § 382g (`NOR40233918`), § 382h (`NOR40233919`).

Zitierte Normen außerhalb der Fassung: SPG § 25 Abs 3 und § 38a (in `SPG.Betretungsverbot`), ZustG §§ 8 und 23 (in `ZustG.Sonderzustellung`), ZPO § 126 Abs 2 (über § 78 EO, in `Grundlagen.Fristende`).

Zitate:
* **§ 382f EO:**
  * § 382f Abs 1 Satz 1: „Gefährdete Parteien können sich bei einem Antrag auf Erlassung einer einstweiligen Verfügung zum Schutz vor Gewalt (§§ 382b, 382c) oder zum Schutz vor Eingriffen in die Privatsphäre (§ 382d) sowie bei weiteren Schriftsätzen im Verfahren erster Instanz durch eine geeignete Opferschutzeinrichtung (§ 25 Abs. 3 SPG) vertreten lassen.“
  * § 382f Abs 1 Satz 2: „Die Opferschutzeinrichtung kann sich auf die erteilte Vollmacht berufen.“
  * § 382f Abs 2 Satz 1: „Von der Anhörung des Antragsgegners vor Erlassung der einstweiligen Verfügung zum Schutz vor Gewalt ist insbesondere abzusehen, wenn eine weitere Gefährdung durch den Antragsgegner unmittelbar droht.“
  * § 382f Abs 2 Satz 2: „Dies kann sich vor allem aus einem Bericht der Sicherheitsbehörde ergeben, den das Gericht von Amts wegen beizuschaffen hat; die Sicherheitsbehörden sind verpflichtet, solche Berichte den Gerichten unverzüglich zu übersenden.“
  * § 382f Abs 2 Satz 3: „Wird der Antrag bei aufrechtem Betretungs- und Annäherungsverbot gestellt (§ 38a Abs. 10 SPG), so ist dieser dem Antragsgegner unverzüglich zuzustellen.“
  * § 382f Abs 3 Satz 1: „Der Auftrag zum Verlassen der Wohnung ist, wenn der Antragsteller nichts anderes beantragt, dem Antragsgegner durch das Vollstreckungsorgan beim Vollzug zuzustellen.“
  * § 382f Abs 3 Satz 2: „Dieser Zeitpunkt ist dem Antragsteller mitzuteilen.“
  * § 382f Abs 4 Satz 1: „Das Gericht kann in Verfahren nach den §§ 382b und 382c einem Antragsgegner, der noch nicht an einer Gewaltpräventionsberatung nach § 38a Abs. 8 SPG teilgenommen hat, auf Antrag der gefährdeten Partei oder von Amts wegen auftragen, binnen fünf Tagen ab Erlassung einer einstweiligen Verfügung eine Beratungsstelle für Gewaltprävention (Abs. 6) zur Vereinbarung einer Beratung zu kontaktieren und aktiv an einer Beratung zur Gewaltprävention teilzunehmen.“
  * § 382f Abs 4 Satz 2: „Die Beratung hat längstens innerhalb von 14 Tagen ab Kontaktaufnahme erstmals stattzufinden.“
  * § 382f Abs 5 Satz 1: „Die Kosten der Teilnahme an einer Beratung nach Abs. 4 trägt der Bund.“
  * § 382f Abs 5 Satz 2: „Der Antragsgegner hat dem Gericht eine Bestätigung über die Teilnahme vorzulegen.“
  * § 382f Abs 6: „Die Bundesministerin für Justiz wird ermächtigt, für die in Abs. 4 vorgesehene Beratung bewährte geeignete Einrichtungen für opferschutzorientierte Täterarbeit im Wege von Förderverträgen vertraglich zu beauftragen.“
* **§ 382g EO:**
  * § 382g Satz 1: „Wenn eine einstweilige Verfügung zum Schutz vor Gewalt (§§ 382b, 382c) beantragt wurde und der Antragsgegner gegenüber Organen des öffentlichen Sicherheitsdienstes aus Anlass eines Betretungs- und Annäherungsverbots nach § 38a SPG eine Abgabestelle bekanntgegeben hat, so gilt diese als Abgabestelle für das gerichtliche Verfahren über eine einstweilige Verfügung zum Schutz vor Gewalt.“
  * § 382g Satz 2: „Hat der Antragsgegner eine solche Bekanntgabe trotz Hinweises auf die Rechtsfolgen unterlassen, so können die Zustellungen im Verfahren über die einstweilige Verfügung durch Hinterlegung so lange ohne vorausgehenden Zustellversuch vorgenommen werden (§§ 8 und 23 Zustellgesetz), bis dem Gericht eine Abgabestelle bekanntgegeben wird.“
* **§ 382h EO:**
  * § 382h Abs 1: „Das Gericht, bei dem der Antrag auf Erlassung einer einstweiligen Verfügung zum Schutz vor Gewalt (§§ 382b, 382c) eingebracht wurde, hat die örtlich zuständige Sicherheitsbehörde von der Einbringung des Antrags und dessen Umfang sowie von einer allfälligen Zurückziehung unverzüglich in Kenntnis zu setzen.“
  * § 382h Abs 2 Satz 1: „Vom Inhalt des Beschlusses, mit dem über einen Antrag auf Erlassung einer einstweiligen Verfügung zum Schutz vor Gewalt oder zum Schutz vor Eingriffen in die Privatsphäre entschieden wird, und von einem Beschluss, mit dem die einstweilige Verfügung aufgehoben wird, sind auch“
  * § 382h Abs 2 Z 1: „im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, die Landespolizeidirektion, sonst die örtlich zuständige Bezirksverwaltungsbehörde als Sicherheitsbehörde,“
  * § 382h Abs 2 Z 2: „der örtlich zuständige Kinder- und Jugendhilfeträger sowie das Pflegschaftsgericht, wenn eine der Parteien minderjährig oder sich aus der Aktenlage ergibt, dass eine minderjährige Person in der von der einstweiligen Verfügung erfassten Wohnung wohnt,“
  * § 382h Abs 2 Schlussteil: „unverzüglich zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text: § 382f (9 Treffer), § 382g (15 Treffer), § 382h (10 Treffer). Gelesen sind nur die ersten zehn Treffer je Paragraph; es kann weitere, auch abweichende Rechtssätze geben. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den gelesenen Treffern: LGZ Wien (RWZ0000106, RWZ0000107). **Umnummerierung** (BGBl. I Nr. 86/2021, seit 1. Juli 2021): Kein gelesener Rechtssatz betrifft die heutigen §§ 382f bis 382h. Die Treffer unter § 382f betreffen den einstweiligen Mietzins (alt § 382f, heute § 382k) oder allgemein das Sicherungsverfahren; die unter § 382g die Privatsphäre (heute § 382d, dort geführt, siehe `Gewaltschutz382b`: RS0008993, RS0008990, RS0121888, RS0121887, RS0005613, RS0123193, RS0109194, RS0005534, RS0125721, RS0121886); die unter § 382h die Ehewohnung (alt § 382h, heute § 382j).

* § 382f, OGH **RS0005225** (`ECLI:AT:OGH0002:1972:RS0005225`, 1Ob29/72; 1Ob75/73; 7Ob290/74; 1Ob684/76; 1Ob673/78; 1Ob628/80; 7Ob561/82; 1Ob694/82; 8Ob566/83; 8Ob506/91; 3Ob262/05h; 4Ob47/06z; 8Ob88/06h; 4Ob86/07m; 5Ob130/15a; 3Ob31/16d; 18OCg2/19x (18OCg3/19v); 4Ob80/22a; 5Ob96/22m; 2Ob196/25z; 2025-12-18): »Voraussetzung dafür, dass ein Gericht zur Frage, ob ein Anspruch in genügendem Maß bescheinigt oder glaubhaft gemacht ist, Stellung zu nehmen hat, ist es, dass die gefährdete Partei überhaupt die erforderlichen Tatsachenbehauptungen aufgestellt hat. Der Anspruch muss dabei von der gefährdeten Partei seinem Gegenstand und seinem Rechtsgrund nach genau bezeichnet sein. Das Verfahren ist auf den von der gefährdeten Partei zur Individualisierung des zu sichernden Anspruches herangezogenen Rechtsgrund zu beschränken. Fehlt es an der genauen Bezeichnung des gefährdeten Anspruches, ist der Antrag auf EV abzuweisen.« Einordnung: Allgemein zum Sicherungsantrag (Behauptungslast), nicht modelliert.
* § 382f, OGH **RS0005452** (`ECLI:AT:OGH0002:1972:RS0005452`, 1Ob29/72; 1Ob75/73; 8Ob253/73; 5Ob202/74; 4Ob342/75; 1Ob684/76; 4Ob386/79; 1Ob628/80; 7Ob561/82; 7Ob645/82; 7Ob740/82; 1Ob694/82; 5Ob555/83; 8Ob566/83; 5Ob27/85; 2Ob556/88; 9ObA92/90; 2Ob562/91; 4Ob2097/96b; 6Ob148/97a; 9Ob402/97a; 1Ob175/98m; 1Ob293/99s; 7Ob322/01f; 1Ob138/02d; 4Ob251/02v; 16Ok9/03; 3Ob262/05h; 6Ob299/05x; 8Ob88/06h; 4Ob204/06p; 7Ob183/07y; 8Ob50/07x; 4Ob37/08g; 4Ob44/09p; 17Ob7/09t; 4Ob178/09v; 3Ob217/09x; 2Ob141/10i; 8ObA44/11w; 17Ob6/11y; 4Ob152/11y; 4Ob2/12s; 4Ob56/12g; 4Ob15/13d; 4Ob153/13y; 3Ob25/14v; 1Ob84/14f; 4Ob140/14p; 4Ob148/14i; 5Ob130/15a; 4Ob235/15k; 7Ob26/16y; 3Ob31/16d; 8Ob91/16i; 6Ob241/16h; 9ObA51/16i; 6Ob228/18z; 9Ob6/19a; 6Ob149/19h; 6Ob214/19t; 4Ob137/21g; 4Ob80/22a; 5Ob96/22m; 6Ob124/22m; 4Ob156/23d; 1Ob130/24k; 1Ob107/24b; 2025-03-25): »Die Behauptungen der gefährdeten Partei sind die Grenzen, in deren Rahmen zu prüfen ist, inwieweit eine einstweilige Verfügung erlassen werden kann. Keineswegs ist es Sache des Gerichtes, von Amts wegen auf die Stoffsammlung oder ergänzendes Vorbringen zu dringen (Vgl SZ 4/14; SZ 10/171; RZ 1954,28).« Einordnung: Allgemein, nicht modelliert.
* § 382f, OGH **RS0005433** (`ECLI:AT:OGH0002:1982:RS0005433`, 4Ob367/82; 4Ob362/86; 9Ob153/04x; 8Ob88/06h; 6Ob199/20p; 6Ob124/22m; 2022-12-21): »Es widerspricht dem Wesen des auf rasche Entscheidung abgestellten Provisorialverfahrens, eine Entscheidung aufzuheben, um der klagenden Partei in einem zweiten Rechtsgang die Möglichkeit zu geben, ein unbestimmtes Sicherungsbegehren zu verbessern. Dieser Grundsatz hat auch dann zu gelten, wenn nur ein Teil des Sicherungsbegehrens unbestimmt ist, und die übrigen Teile der Provisorialentscheidung aus anderen Gründen ohnehin aufgehoben werden müssen.« Einordnung: Allgemein, nicht modelliert.
* § 382f, OGH **RS0132650** (`ECLI:AT:OGH0002:2019:RS0132650`, 9Ob17/19v; 2019-05-15): »§ 382f EO macht die Möglichkeit, einen einstweiligen Mietzins aufzuerlegen, vom Vorliegen eines Hauptmietverhältnisses abhängig. Im Hinblick darauf, dass nicht zu unterstellen ist, dass dem Gesetzgeber die Existenz von Untermietverhältnissen nicht bekannt war, ist nicht von einer planwidrigen Unvollständigkeit des Gesetzes auszugehen.« Einordnung: Betrifft heute § 382k (`Mietzins382k`).
* § 382f, OGH **RS0120410** (`ECLI:AT:OGH0002:2005:RS0120410`, 8Ob100/05x; 7Ob116/08x; 2008-06-11): »Mit dem Antrag auf Erlassung einer einstweiligen Verfügung nach § 382f EO wird die Schaffung einer zeitlich nicht exakt begrenzten Zahlungsverpflichtung - im Regelfall bis zur rechtskräftigen Beendigung des Kündigungs- oder Räumungsstreits - begehrt. Die Bewertung hat daher nach der zwingenden Vorschrift des § 58 Abs 1 JN zu erfolgen.« Einordnung: Betrifft heute § 382k (`Mietzins382k`).
* § 382f, LG für ZRS Wien **RWZ0000106** (`ECLI:AT:LG00003:2005:RWZ0000106`, 40R279/05h; 2005-11-29): »Einstweiliger Mietzins nur für nach Antragstellung fällige Mietzinse festzusetzen.« Einordnung: Betrifft heute § 382k (`Mietzins382k`).
* § 382f, LG für ZRS Wien **RWZ0000107** (`ECLI:AT:LG00003:2005:RWZ0000107`, 40R279/05h; 2005-11-29): »Vermieter hat seine Kosten und auch jene des erfolgreichen Rekursverfahrens vorläufig selbst zu tragen. Der siegreiche Mieter hat einen sofortigen Kostenersatzanspruch. Die Bemessungsgrundlage richtet sich nicht nach § 13 lit b RATG oder § 14 RATG, sondern wegen der strikten Bindung an das Räumungsverfahren und die bloße Hilfsfunktion, deren Wert nicht höher sein kann als jener des gesamten Bestandverhältnisses nach § 10 Z 2 RATG. Der Mieter, der hier eine Aberkennung des einstweiligen Mietzinses für ein halbes Jahr ersiegte, hat, wegen der anzunehmenden Verfahrensdauer von bis zu 2 Jahren, einen Ersatzanspruch von einem Viertel der Rekurskosten. Keine Gegenüberstellung der Erfolgsquoten, weil ein Kostenersatz des Vermieters ja nicht in Frage kommt.« Einordnung: Betrifft heute § 382k (`Mietzins382k`).
* § 382f, OGH **RS0120411** (`ECLI:AT:OGH0002:2005:RS0120411`, 8Ob100/05x; 2005-11-16): »Bestehen für einen Bestandgegenstand trotz Vorliegens der Voraussetzungen des § 1 Abs 4 Z 1 MRG wegen der Vorschreibung von Erhaltungs- und Verbesserungsbeiträgen im Haus gesetzliche Mietzinsbildungsvorschriften, gebietet der Zweck des § 382f EO dessen Anwendung, obwohl das Mietverhältnis dem MRG nicht „gänzlich" unterliegt.« Einordnung: Betrifft heute § 382k (`Mietzins382k`).
* § 382f, OGH **RS0120412** (`ECLI:AT:OGH0002:2005:RS0120412`, 8Ob100/05x; 2005-11-16): »Der einstweilige Mietzins nach § 382f EO dient der Regelung einer künftigen Leistung für die Dauer des anhängigen Kündigungs- oder Räumungsverfahrens. Er ist nicht für die Vergangenheit bestimmt. Der Tag der Antragstellung ist der maßgebende (früheste) Zeitpunkt für den Zuspruch von einstweiligem Mietzins.« Einordnung: Betrifft heute § 382k (`Mietzins382k`).
* § 382h, OGH **RS0006012** (`ECLI:AT:OGH0002:1977:RS0006012`, 1Ob615/77 (1Ob616/77); 5Ob721/79 (5Ob722/79); 7Ob760/80; 1Ob661/81 (1Ob662/81); 4Ob608/87; 4Ob278/98f; 9Ob286/01a; 7Ob86/03b; 2Ob72/05k; 4Ob150/09a; 2Ob173/09v; 3Ob235/09v; 9Ob30/10t; 1Ob67/11a; 1Ob6/13h; 7Ob6/13b; 8Ob91/12h; 7Ob77/16y; 7Ob7/17f; 6Ob194/20b; 7Ob161/23m; 2023-10-24): »Ein dringendes Wohnbedürfnis des gefährdeten Ehegatten ist nur dann zu verneinen, wenn ihm eine ausreichende und gleichwertige Unterkunft zur Verfügung steht; er darf nicht auf die Möglichkeit der Deckung seines Wohnbedürfnisses bei seinen Eltern verwiesen werden.« Einordnung: Betrifft heute § 382j bzw. das dringende Wohnbedürfnis (`Ehewohnung382j`).
* § 382h, OGH **RS0005961** (`ECLI:AT:OGH0002:1987:RS0005961`, 3Ob520/87; 8Ob540/91; 1Ob368/98v; 4Ob49/01m; 9Ob226/02d; 7Ob100/04p; 3Ob231/04y; 7Ob151/06s; 4Ob55/07b; 2Ob173/09v; 1Ob67/11a; 6Ob40/18b; 1Ob10/19f; 4Ob71/23d; 2023-06-27): »Der wohnungsbedürftige Ehegatte hat nach § 97 ABGB gegen den anderen, soweit dieser über "die Wohnung verfügungsberechtigt" ist, nicht bloß einen Anspruch auf Unterlassung und bei schuldhafter Pflichtverletzung auf Schadenersatz, sondern auch einen Leistungsanspruch.« Einordnung: Betrifft heute § 382j (`Ehewohnung382j`).
* § 382h, OGH **RS0133512** (`ECLI:AT:OGH0002:2021:RS0133512`, 2Ob2/21i; 2021-02-25): »Sind beide Ehegatten Mieter der Wohnung, kommt ein Unterlassungsanspruch auf der Grundlage des § 97 ABGB, der nach § 382h EO gesichert werden könnte, nicht in Betracht.« Einordnung: Betrifft heute § 382j (`Ehewohnung382j`).
* § 382h, OGH **RS0115045** (`ECLI:AT:OGH0002:2001:RS0115045`, 3Ob21/01m; 9Ob226/02d; 1Ob62/03d; 7Ob86/03b; 3Ob231/04y; 8Ob39/04z; 2Ob164/04p; 7Ob230/09p; 2Ob140/10t; 1Ob67/11a; 6Ob84/11p; 8Ob108/13k; 1Ob189/14x; 3Ob67/16y; 7Ob159/20p; 2020-11-02): »Eine einstweilige Verfügung gemäß § 382e EO zur Sicherung des Wohnungserhaltungsanspruchs ist nach § 97 ABGB anspruchsgebunden. Das bedeutet, dass eine solche Sicherungsmaßnahme gemäß § 391 Abs 2 EO mit einer Fristsetzung zur Einbringung einer Rechtfertigungsklage zu verknüpfen ist. Die Erhebung des Sicherungsbegehrens innerhalb eines Verfahrens über eine Ehescheidungsklage hat nur zur Folge, dass der Sicherungswerber eine konkrete Gefährdung des Wohnungserhaltungsanspruchs nicht bescheinigen muss.« Einordnung: Betrifft heute § 382j (`Ehewohnung382j`).
* § 382h, OGH **RS0042789** (`ECLI:AT:OGH0002:1990:RS0042789`, 8Ob637/90; 6Ob512/93; 7Ob533/94; 9Ob331/00t; 9Ob286/01a; 7Ob195/08i; 9Ob88/08v; 2Ob173/09v; 4Ob192/09b; 1Ob72/11m; 7Ob6/13b; 4Ob187/13y; 7Ob7/17f; 4Ob210/17m; 5Ob49/19w; 6Ob140/19k; 6Ob194/20b; 2020-10-22): »Die Beurteilung der Frage, ob das dringende Wohnbedürfnis des Eintrittsberechtigten nach den im vorliegenden Einzelfall festgestellten Umständen zu bejahen ist oder nicht, ist keine solche von erheblicher Bedeutung im Sinne des § 502 Abs 4 Z 1 ZPO.« Einordnung: Dringendes Wohnbedürfnis im Mietrecht, nicht modelliert.
* § 382h, OGH **RS0085176** (`ECLI:AT:OGH0002:1995:RS0085176`, 6Ob611/95; 6Ob151/97t; 9Ob226/02d; 4Ob55/07b; 4Ob71/09h; 4Ob61/10i; 7Ob135/11w; 6Ob84/11p; 10Ob62/18t; 2018-07-17): »Trotz Fehlens eines Geldunterhaltsanspruchs (nach der sogenannten 40 Prozent-Bemessungsregel) können dem auf die Ehewohnung angewiesenen Ehegatten zur Sicherung seines Vorkehrungsanspruchs nach § 97 ABGB auf Erhaltung der Ehewohnung die vom anderen Ehegatten monatlich zu zahlenden Kreditrückzahlungsraten auf den für die Wohnung aufgenommenen Kredit zugesprochen werden, wenn der in der Wohnung verbliebene und auf diese angewiesene Ehegatte nicht in der Lage ist, diese Raten ohne Gefährdung seiner über die Wohnbedürfnisse hinausgehenden übrigen Unterhaltsbedürfnisse zu leisten.« Einordnung: Betrifft heute § 382j (`Ehewohnung382j`).
* § 382h, OGH **RS0127000** (`ECLI:AT:OGH0002:2011:RS0127000`, 1Ob67/11a; 8Ob108/13k; 1Ob189/14x; 3Ob67/16y; 2016-05-18): »Bei einem Antrag auf Erlassung einer einstweiligen Verfügung nach § 382h EO muss der Antragsteller über die Tatsache des eingeleiteten Scheidungsverfahrens hinaus kein zusätzliches Tatsachenvorbringen zur Gefährdung seines Anspruchs erstatten. Dem Antragsgegner steht die Widerlegung der Rechtsvermutung frei, sei es nun bei seiner Anhörung im Sicherungsverfahren selbst (§ 382h Abs 3 EO) oder im Fall des einseitigen Sicherungsverfahrens im Widerspruchsverfahren.« Einordnung: Betrifft heute § 382j (`Ehewohnung382j`).
* § 382h, OGH **RS0119482** (`ECLI:AT:OGH0002:2004:RS0119482`, 3Ob231/04y; 4Ob55/07b; 2Ob173/09v; 6Ob84/11p; 1Ob200/14i; 2014-11-27): »Der Anspruch nach § 97 ABGB iVm § 382e EO umfasst nicht die Bezahlung der Kosten für Strom und Gas einer Wohnung (in casu: Einfamilienhaus).« Einordnung: Betrifft heute § 382j (`Ehewohnung382j`).
* § 382h, OGH **RS0014672** (`ECLI:AT:OGH0002:1994:RS0014672`, 4Ob503/94; 6Ob325/97f; 9Ob286/01a; 4Ob10/05g (4Ob11/05d); 2Ob173/09v; 2Ob240/09x; 1Ob189/14x; 2014-11-27): »Die Beweislast dafür, dass die Ehewohnung nicht der Befriedigung eines dringenden Wohnbedürfnisses eines Ehegatten dient, trifft den Beklagten. Er hat den Ausnahmefall der anderweitigen Deckung des Wohnbedürfnisses eines Ehegatten zu beweisen (SZ 54/37). Die Bescheinigungslast im Provisorialverfahren ist gleich zu verteilen wie die Beweislast im Hauptverfahren (vgl SZ 51/39); auch im Provisorialverfahren ist daher der Beklagte dafür bescheinigungspflichtig, dass seine Ehegattin nicht auf die Ehewohnung angewiesen ist.« Einordnung: Betrifft heute § 382j (`Ehewohnung382j`).
* § 382h, OGH **RS0125641** (`ECLI:AT:OGH0002:2009:RS0125641`, 2Ob173/09v; 2Ob140/10t; 2010-12-02): »§ 382e EO (seit Inkrafttreten des 2.GeSchG, BGBl I 2009/40, mit 1.6.2009: § 382h EO) umfasst sowohl Ansprüche eines Ehegatten auf Befriedigung seines dringenden Wohnbedürfnisses als auch Ansprüche, die aus der Verletzung dieses Wohnungserhaltungsanspruchs resultieren. Dies können neben Unterlassungs- auch Leistungsansprüche sein.« Einordnung: Betrifft heute § 382j (`Ehewohnung382j`).

## Spannungen

Keine mit Rechtssatz: kein gelesener Rechtssatz betrifft die §§ 382f bis 382h in ihrer heutigen Zählung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚binnen fünf Tagen ab Erlassung‘ (§ 382f Abs 4 Satz 1):** Die Frist läuft ab der Erlassung, nicht ab der Zustellung an den Antragsgegner; das Modell folgt dem Wortlaut. Wird die Verfügung erst später zugestellt, ist die Frist womöglich schon abgelaufen.
* **‚bis dem Gericht eine Abgabestelle bekanntgegeben wird‘ (§ 382g Satz 2):** Ob am Tag der Bekanntgabe noch ohne Zustellversuch hinterlegt werden darf, sagt der Text nicht: `hinterlegungOhneVersuch382g` gibt für diesen Tag offen.
* **‚Zustellung … durch das Vollstreckungsorgan‘ (§ 382f Abs 3 Satz 1):** Beantragt der Antragsteller etwas anderes, sagt der Text nicht, wie zugestellt wird (‚nicht geregelt‘).

## Befunde

* **§ 382f Abs 4 Satz 1 (`kontaktfrist382f_wie_alt`, `kontaktfrist382f_beispiele`):** Die fünf Tage enden für jeden Kalender und Tag wie nach `EO.Gewaltschutz.kontaktfristVerschoben`. Der 24. Dezember ist kein gesetzlicher Feiertag: Bei Erlassung am 19. Dezember 2026 endet die Frist am Donnerstag, 24. Dezember.
* **§ 382f Abs 4 Satz 2 gegen § 38a Abs 8 SPG (`erstberatung382f_ab_spg`):** Was nach dem SPG rechtzeitig ist (14 Tage ab Kontaktaufnahme), ist es auch nach der EO; die Verschiebung an freien Tagen verlängert nur.
* **§ 382f Abs 2 Satz 3 (`zustellungAntrag382f_beispiele`):** Die Pflicht zur unverzüglichen Zustellung des Antrags hängt am Betretungsverbot, das `SPG.Betretungsverbot.aufrecht` rechnet.
* **§ 382g (`zustellung382g_ohne_versuch`):** Ist die Befugnis gegeben und die Hinterlegung angeordnet, gilt das Dokument mit dem ersten Tag als zugestellt (§ 23 Abs 4 ZustG).

**Annahmen:**

* **Übergangsrecht:** Der Antrag auf die einstweilige Verfügung ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 7 EO, `Uebergang502`). Für ältere Anträge gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht. Den Beratungsauftrag kann das Gericht auch in Verfahren erteilen, die vor dem 1. Juli 2022 eingeleitet wurden (§ 503 EO).
* Kodierung: ‚können‘ und ‚kann‘ = Befugnis; ‚ist … abzusehen‘ und ‚hat … zu‘ = Pflicht; ‚insbesondere‘ = nicht abschließend (ohne die genannte Bedingung ‚nicht geregelt‘); ‚unverzüglich‘ = Wertung; kein Umkehrschluss, außer ein Text nennt das Ende (‚so lange … bis‘).
* Tage sind Kalendertage. Die Fünf- und die Vierzehntagefrist des § 382f Abs 4 gelten einer Handlung gegenüber der Beratungsstelle, nicht gegenüber dem Gericht. Das Modell rechnet sie als materielle Fristen (`Fristart78.Art78.materiell`), wie in `EO.Gewaltschutz`: Ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach § 903 Satz 3 ABGB mit Art 5 EuFrÜb auf den nächsten Werktag, am Karfreitag bleibt das offen. Eine Entscheidung zu § 382f Abs 4 ist nicht gefunden. Gegenlesart: Das Gericht trägt die Handlung auf, die Frist ist eine richterliche nach § 126 ZPO über § 78 Abs 1 EO; dann rückte auch der Karfreitag fest.
* Geeignetheit der Einrichtung, drohende Gefährdung, Minderjährigkeit, Unverzüglichkeit sind Wertungen oder Tatsachen.

## Mutationstest

`tools/mutiere.py`: 54 Mutanten, 45 gültig, 43 getötet, 2 überlebt, 9 ungültig (Fehler in einer Definition). Beide überlebenden sind gleichwertig: Vertauschungen der Argumente von `Wertung.und` (`unverzueglichErfuellt382f`) und `Wertung.oder` (`verstaendigung382h`), die symmetrisch sind. Handmutanten (4 von 4 getötet) für `vertretung382f` und `absehenVonAnhoerung382f`, die keinen gültigen Mutanten haben, und zwei von zwei für die Regel in `kontaktfrist382f` (Kalender des § 33 AVG, keine Verschiebung). Jeder Satz wird von mindestens einem Mutanten gebrochen.

## Nicht modelliert

* @nicht-modelliert p382f/abs6: Ermächtigung der Bundesministerin für Justiz, Einrichtungen für Täterarbeit zu beauftragen (Förderverträge); keine Rechtsfolge im Verfahren.
* Die aktive Teilnahme an der Beratung, ihre Inhalte und die Folgen eines Verstoßes gegen den Auftrag (§ 382f Abs 4).
* Zustellung und Hinterlegung im Übrigen (`ZustG`), Bewilligung und Anfechtung der Verfügungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 382f bis 382h EO | `kontaktfrist382f_wie_alt`, `erstberatung382f_ab_spg`, `zustellung382g_ohne_versuch`

namespace AustrianLawLean.EO.Gewaltschutzverfahren382f

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Gewaltschutz (Art beratungAuftragbar kontaktfristVerschoben)
open AustrianLawLean.EO.Gewaltschutz382b (le_ende_frueh382e)
open AustrianLawLean.SPG.Betretungsverbot (Gericht aufrecht beratungRechtzeitig)
open AustrianLawLean.ZustG.Zustellung (Zustellung)
open AustrianLawLean.ZustG.Sonderzustellung (zustellungOhneVersuch)

/-- **‚unverzüglich‘ (mehrfach in §§ 382f und 382h):** Ist eine Pflicht zur unverzüglichen Handlung erfüllt? Gehandelt und ohne Verzug (Wertung).
    * Keine Stelle des Gesetzes; Baustein. -/
def unverzueglichErfuellt382f (gehandelt : Bool) (unverzueglich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool gehandelt) unverzueglich

/-! ## Vertretung (§ 382f Abs 1) -/

/-- Der Verfahrensschritt, für den sich die gefährdete Partei vertreten lassen will. -/
inductive Schritt382f where
  /-- Antrag auf eine Verfügung nach §§ 382b, 382c oder 382d. -/
  | antrag
  /-- Weiterer Schriftsatz im Verfahren erster Instanz. -/
  | weitererSchriftsatzErsteInstanz
  /-- Ein anderer Schritt, etwa ein Rechtsmittel. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 382f Abs 1 Satz 1 (Befugnis):** Kann sich die gefährdete Partei durch eine Opferschutzeinrichtung vertreten lassen? Beim Antrag und bei Schriftsätzen in erster Instanz, wenn die Einrichtung geeignet ist (§ 25 Abs 3 SPG, Wertung). Für andere Schritte sagt die Norm nichts.
    * @key p382f/abs1/satz1 -/
def vertretung382f (s : Schritt382f) (geeignet : Wertung) : Ausgang :=
  match s with
  | .sonst => .nichtGeregelt
  | _ => folgeWenn geeignet

/-- **§ 382f Abs 1 Satz 2 (Befugnis):** Kann sich die Einrichtung auf die Vollmacht berufen? Wenn eine erteilt ist.
    * @key p382f/abs1/satz2 -/
def vollmachtBerufen382f (vollmachtErteilt : Bool) : Ausgang :=
  if vollmachtErteilt then .besteht else .nichtGeregelt

/-! ## Anhörung, Bericht, Zustellung (§ 382f Abs 2 und 3) -/

/-- **§ 382f Abs 2 Satz 1 (Pflicht, ‚insbesondere‘):** Ist von der Anhörung des Antragsgegners vor Erlassung abzusehen? Beim Schutz vor Gewalt (§§ 382b, 382c), wenn eine weitere Gefährdung unmittelbar droht (Wertung). Andere Gründe und die Privatsphäre regelt der Satz nicht.
    * @key p382f/abs2/satz1 -/
def absehenVonAnhoerung382f (a : Art) (gefaehrdungDroht : Wertung) : Ausgang :=
  match a with
  | .privatsphaere => .nichtGeregelt
  | _ => folgeWenn gefaehrdungDroht

/-- **§ 382f Abs 2 Satz 2 (Pflicht des Gerichts):** Hat das Gericht den Bericht der Sicherheitsbehörde von Amts wegen beizuschaffen? Beim Schutz vor Gewalt, wenn ein Bericht besteht.
    * @key p382f/abs2/satz2 -/
def berichtBeischaffen382f (a : Art) (berichtBesteht : Bool) : Ausgang :=
  match a with
  | .privatsphaere => .nichtGeregelt
  | _ => if berichtBesteht then .besteht else .nichtGeregelt

/-- **§ 382f Abs 2 Satz 2 (Pflicht der Sicherheitsbehörde):** Ist die Pflicht zur unverzüglichen Übersendung des Berichts erfüllt?
    * @key p382f/abs2/satz2 -/
def berichtUebersandt382f (uebersandt : Bool) (unverzueglich : Wertung) : Wertung :=
  unverzueglichErfuellt382f uebersandt unverzueglich

/-- **§ 382f Abs 2 Satz 3 (Pflicht):** Ist der Antrag dem Antragsgegner unverzüglich zuzustellen? Wird er bei aufrechtem Betretungs- und Annäherungsverbot gestellt (§ 38a Abs 10 SPG, `SPG.Betretungsverbot.aufrecht`); sonst sagt der Satz nichts. ‚Der Antrag‘ ist wie in Satz 1 der auf Schutz vor Gewalt (§§ 382b, 382c).
    * @key p382f/abs2/satz3 -/
def zustellungAntrag382f (a : Art) (anordnung : KalenderTag) (g : Gericht) (antragTag : KalenderTag) : Ausgang :=
  match a with
  | .privatsphaere => .nichtGeregelt
  | _ => if aufrecht anordnung.val.toTag g antragTag.val.toTag then .besteht else .nichtGeregelt

/-- **§ 382f Abs 3 Satz 1 (Pflicht, Vorbehalt):** Ist der Auftrag zum Verlassen der Wohnung durch das Vollstreckungsorgan beim Vollzug zuzustellen? Ja, wenn der Antragsteller nichts anderes beantragt; sonst sagt der Satz nichts.
    * @key p382f/abs3/satz1 -/
def zustellungAuftragBeimVollzug382f (anderesBeantragt : Bool) : Ausgang :=
  if anderesBeantragt then .nichtGeregelt else .besteht

/-- **§ 382f Abs 3 Satz 2 (Pflicht):** Ist dem Antragsteller dieser Zeitpunkt mitzuteilen? ‚Dieser‘ ist der Zeitpunkt der Zustellung beim Vollzug.
    * @key p382f/abs3/satz2 -/
def mitteilungZeitpunkt382f (anderesBeantragt : Bool) : Ausgang :=
  if zustellungAuftragBeimVollzug382f anderesBeantragt = .besteht then .besteht else .nichtGeregelt

/-! ## Gewaltpräventionsberatung (§ 382f Abs 4 und 5) -/

/-- **§ 382f Abs 4 Satz 1 (Befugnis):** Kann das Gericht den Antragsgegner zur Beratung beauftragen? In Verfahren nach §§ 382b und 382c, auf Antrag oder von Amts wegen, wenn er noch nicht an einer Beratung nach § 38a Abs 8 SPG teilgenommen hat (`EO.Gewaltschutz.beratungAuftragbar`); ein Antrag ist darum keine Voraussetzung.
    * @key p382f/abs4/satz1 -/
def beratungsAuftrag382f (a : Art) (schonTeilgenommen : Bool) : Ausgang :=
  match a with
  | .privatsphaere => .nichtGeregelt
  | _ => if beratungAuftragbar schonTeilgenommen then .besteht else .nichtGeregelt

/-- **§ 382f Abs 4 Satz 1 (Fristende):** Das Ende der fünf Tage zur Kontaktaufnahme ab Erlassung. Der Kontakt geht an die Beratungsstelle, nicht an das Gericht: materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
    * @key p382f/abs4/satz1 -/
def kontaktfrist382f (k : Fristkalender) (erlassung : KalenderTag) : Ende :=
  Fristart78.ende78 .materiell k (erlassung.val.toTag + 5)

/-- **§ 382f Abs 4 Satz 2:** Findet die erste Beratung innerhalb von 14 Tagen ab Kontaktaufnahme statt? Materielle Frist wie bei Satz 1. Eine Beratung vor der Kontaktaufnahme ist unmöglich: none.
    * @key p382f/abs4/satz2 -/
def erstberatung382f (k : Fristkalender) (kontakt beratung : KalenderTag) : Option Wertung :=
  if beratung.val.toTag < kontakt.val.toTag then none
  else some ((Fristart78.ende78 .materiell k (kontakt.val.toTag + 14)).rechtzeitig beratung.val.toTag)

/-- **§ 382f Abs 5 Satz 1:** Wer trägt die Kosten? Der Bund, für eine Beratung nach Abs 4.
    * @key p382f/abs5/satz1 -/
def bundTraegtKosten382f (beratungNachAbs4 : Bool) : Ausgang :=
  if beratungNachAbs4 then .besteht else .nichtGeregelt

/-- **§ 382f Abs 5 Satz 2 (Pflicht):** Hat der Antragsgegner dem Gericht eine Bestätigung vorzulegen? Nach der Teilnahme an einer Beratung nach Abs 4.
    * @key p382f/abs5/satz2 -/
def bestaetigungVorlegen382f (beratungNachAbs4 teilgenommen : Bool) : Ausgang :=
  if beratungNachAbs4 && teilgenommen then .besteht else .nichtGeregelt

/-! ## Abgabestelle (§ 382g) -/

/-- **§ 382g Satz 1:** Gilt die den Organen bekanntgegebene Abgabestelle für das Verfahren über die beantragte Verfügung dieser Art? Wenn eine Verfügung zum Schutz vor Gewalt (§§ 382b, 382c) beantragt wurde und der Antragsgegner sie aus Anlass eines Betretungsverbots bekanntgegeben hat.
    * @key p382g/t1/satz1 -/
def abgabestelleGilt382g (a : Art) (beiBetretungsverbotBekanntgegeben : Bool) : Ausgang :=
  match a with
  | .privatsphaere => .nichtGeregelt
  | _ => if beiBetretungsverbotBekanntgegeben then .besteht else .nichtGeregelt

/-- **§ 382g Satz 2 (Befugnis):** Darf ohne vorausgehenden Zustellversuch durch Hinterlegung zugestellt werden? Beim Schutz vor Gewalt, wenn die Bekanntgabe trotz Hinweises auf die Rechtsfolgen unterblieben ist, ‚so lange … bis‘ dem Gericht eine Abgabestelle bekanntgegeben wird: danach ‚ausgeschlossen‘, am Tag der Bekanntgabe offen.
    * @key p382g/t1/satz2 -/
def hinterlegungOhneVersuch382g (a : Art) (hinweisErfolgt beiBetretungsverbotBekanntgegeben : Bool)
    (demGerichtBekanntAm : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match a with
  | .privatsphaere => .nichtGeregelt
  | _ =>
    if !hinweisErfolgt || beiBetretungsverbotBekanntgegeben then .nichtGeregelt
    else match demGerichtBekanntAm with
      | none => .besteht
      | some b =>
        if tag.val.toTag < b.val.toTag then .besteht
        else if tag.val.toTag = b.val.toTag then .offen
        else .ausgeschlossen

/-- **§ 382g Satz 2 mit §§ 8 und 23 ZustG:** Die Zustellung am ersten Tag der Hinterlegung: mit Befugnis und Anordnung (`ZustG.Sonderzustellung.zustellungOhneVersuch`).
    * @key p382g/t1/satz2 -/
def zustellung382g (a : Art) (hinweisErfolgt beiBetretungsverbotBekanntgegeben : Bool) (demGerichtBekanntAm : Option KalenderTag)
    (angeordnet : Bool) (ersterTag : KalenderTag) : Zustellung :=
  zustellungOhneVersuch
    (angeordnet && decide (hinterlegungOhneVersuch382g a hinweisErfolgt beiBetretungsverbotBekanntgegeben demGerichtBekanntAm ersterTag = .besteht))
    ersterTag.val.toTag

/-! ## Verständigungen (§ 382h) -/

/-- Was das Gericht mitzuteilen hat. -/
inductive Anlass382h where
  /-- Einbringung des Antrags (und sein Umfang). -/
  | einbringung
  /-- Zurückziehung des Antrags. -/
  | zurueckziehung
  /-- Beschluss, mit dem über den Antrag entschieden wird. -/
  | entscheidung
  /-- Beschluss, mit dem die Verfügung aufgehoben wird. -/
  | aufhebung
  deriving DecidableEq, Repr

/-- Die Stellen, die verständigt werden. -/
inductive Empfaenger382h where
  /-- Die örtlich zuständige Sicherheitsbehörde. -/
  | sicherheitsbehoerde
  /-- Der örtlich zuständige Kinder- und Jugendhilfeträger. -/
  | kinderJugendhilfe
  /-- Das Pflegschaftsgericht. -/
  | pflegschaftsgericht
  deriving DecidableEq, Repr

/-- **§ 382h Abs 1 und 2 (Pflicht, je Empfänger):** Ist diese Stelle zu verständigen? Von Antrag und Zurückziehung (Abs 1) nur die Sicherheitsbehörde und nur beim Schutz vor Gewalt (§§ 382b, 382c). Von Entscheidung und Aufhebung (Abs 2) die Sicherheitsbehörde immer, Kinder- und Jugendhilfeträger und Pflegschaftsgericht, wenn eine Partei minderjährig ist oder sich aus der Aktenlage ergibt, dass eine minderjährige Person in der **erfassten** Wohnung wohnt (ohne erfasste Wohnung nur die erste Bedingung).
    * @key p382h/abs1
    * @key p382h/abs2/satz1
    * @key p382h/abs2/z1
    * @key p382h/abs2/z2
    * @key p382h/abs2/s1 -/
def verstaendigung382h (anlass : Anlass382h) (a : Art) (parteiMinderjaehrig wohnungErfasst minderjaehrigeWohntDort : Wertung)
    (e : Empfaenger382h) : Ausgang :=
  match anlass with
  | .einbringung | .zurueckziehung =>
    match a, e with
    | .privatsphaere, _ => .nichtGeregelt
    | _, .sicherheitsbehoerde => .besteht
    | _, _ => .nichtGeregelt
  | .entscheidung | .aufhebung =>
    match e with
    | .sicherheitsbehoerde => .besteht
    | _ => folgeWenn (Wertung.oder parteiMinderjaehrig (Wertung.und wohnungErfasst minderjaehrigeWohntDort))

/-- Die Sicherheitsbehörde, die nach § 382h Abs 2 Z 1 zu verständigen ist. -/
inductive Behoerde382h where
  /-- Die Landespolizeidirektion. -/
  | landespolizeidirektion
  /-- Die örtlich zuständige Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- **§ 382h Abs 2 Z 1:** Im Gemeindegebiet, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, diese, sonst die Bezirksverwaltungsbehörde.
    * @key p382h/abs2/z1 -/
def sicherheitsbehoerde382h (lpdIstErsteInstanz : Bool) : Behoerde382h :=
  if lpdIstErsteInstanz then .landespolizeidirektion else .bezirksverwaltungsbehoerde

/-! ## Sätze -/

/-- **‚unverzüglich‘ (Beispiele):** Nicht gehandelt: nein; ohne Verzug: ja; offen bleibt offen. -/
theorem unverzueglich382f_beispiele :
    unverzueglichErfuellt382f false .ja = .nein ∧ unverzueglichErfuellt382f true .ja = .ja ∧
    unverzueglichErfuellt382f true .nein = .nein ∧ unverzueglichErfuellt382f true .offen = .offen ∧
    berichtUebersandt382f true .ja = .ja ∧ berichtUebersandt382f false .ja = .nein := by decide

/-- **§ 382f Abs 1 (Beispiele):** Geeignete Einrichtung beim Antrag und in erster Instanz; bei Rechtsmitteln nichts geregelt; ohne Eignung nichts geregelt. -/
theorem vertretung382f_beispiele :
    vertretung382f .antrag .ja = .besteht ∧ vertretung382f .weitererSchriftsatzErsteInstanz .ja = .besteht ∧
    vertretung382f .sonst .ja = .nichtGeregelt ∧ vertretung382f .antrag .nein = .nichtGeregelt ∧
    vertretung382f .antrag .offen = .offen ∧
    vollmachtBerufen382f true = .besteht ∧ vollmachtBerufen382f false = .nichtGeregelt := by decide

/-- **§ 382f Abs 2 (Anhörung und Bericht, Beispiele):** Bei drohender Gefährdung nicht anhören (Wohnung und allgemein); Privatsphäre: nichts geregelt. Den Bericht beischaffen, wenn er besteht. -/
theorem absehen382f_beispiele :
    absehenVonAnhoerung382f .wohnung .ja = .besteht ∧ absehenVonAnhoerung382f .allgemein .ja = .besteht ∧
    absehenVonAnhoerung382f .privatsphaere .ja = .nichtGeregelt ∧ absehenVonAnhoerung382f .wohnung .nein = .nichtGeregelt ∧
    absehenVonAnhoerung382f .wohnung .offen = .offen ∧
    berichtBeischaffen382f .wohnung true = .besteht ∧ berichtBeischaffen382f .allgemein true = .besteht ∧
    berichtBeischaffen382f .wohnung false = .nichtGeregelt ∧ berichtBeischaffen382f .privatsphaere true = .nichtGeregelt := by decide

/-- **§ 382f Abs 2 Satz 3 (Beispiele):** Antrag am 14. Tag nach der Anordnung ohne Information an die Sicherheitsbehörde: Verbot aufrecht, zuzustellen. Am 15. Tag nicht. Vor der Anordnung auch nicht. Ist das Gericht informiert, reicht das Verbot bis zur Zustellung, höchstens vier Wochen. Für einen Antrag nur zur Privatsphäre sagt der Satz nichts. -/
theorem zustellungAntrag382f_beispiele :
    zustellungAntrag382f .wohnung (kt 2026 3 1) .keinAntrag (kt 2026 3 15) = .besteht ∧
    zustellungAntrag382f .allgemein (kt 2026 3 1) .keinAntrag (kt 2026 3 15) = .besteht ∧
    zustellungAntrag382f .privatsphaere (kt 2026 3 1) .keinAntrag (kt 2026 3 15) = .nichtGeregelt ∧
    zustellungAntrag382f .wohnung (kt 2026 3 1) .keinAntrag (kt 2026 3 16) = .nichtGeregelt ∧
    zustellungAntrag382f .wohnung (kt 2026 3 1) .keinAntrag (kt 2026 2 28) = .nichtGeregelt ∧
    zustellungAntrag382f .wohnung (kt 2026 3 1) (.antrag (kt 2026 3 2).val.toTag (kt 2026 3 20).val.toTag) (kt 2026 3 20) = .besteht ∧
    zustellungAntrag382f .wohnung (kt 2026 3 1) (.antrag (kt 2026 3 2).val.toTag (kt 2026 3 20).val.toTag) (kt 2026 3 21) = .nichtGeregelt := by decide +kernel

/-- **§ 382f Abs 3 (Beispiele):** Ohne anderen Antrag beim Vollzug zuzustellen und der Zeitpunkt mitzuteilen; mit anderem Antrag sagt die Norm nichts. -/
theorem zustellungAuftrag382f_beispiele :
    zustellungAuftragBeimVollzug382f false = .besteht ∧ mitteilungZeitpunkt382f false = .besteht ∧
    zustellungAuftragBeimVollzug382f true = .nichtGeregelt ∧ mitteilungZeitpunkt382f true = .nichtGeregelt := by decide

/-- **§ 382f Abs 4 Satz 1 und Abs 5 (Beispiele):** Auftrag bei §§ 382b und 382c, nur ohne frühere Teilnahme; bei § 382d nichts geregelt. Kosten trägt der Bund; Bestätigung nach der Teilnahme. -/
theorem beratung382f_beispiele :
    beratungsAuftrag382f .wohnung false = .besteht ∧ beratungsAuftrag382f .allgemein false = .besteht ∧
    beratungsAuftrag382f .wohnung true = .nichtGeregelt ∧ beratungsAuftrag382f .privatsphaere false = .nichtGeregelt ∧
    bundTraegtKosten382f true = .besteht ∧ bundTraegtKosten382f false = .nichtGeregelt ∧
    bestaetigungVorlegen382f true true = .besteht ∧ bestaetigungVorlegen382f true false = .nichtGeregelt ∧
    bestaetigungVorlegen382f false true = .nichtGeregelt := by decide

/-- **§ 382f Abs 4 Satz 1 gegen `EO.Gewaltschutz.kontaktfristVerschoben` (für alle Kalender und Tage):** Beide Module geben dasselbe Ende der fünf Tage. -/
theorem kontaktfrist382f_wie_alt (k : Fristkalender) (e : KalenderTag) :
    kontaktfrist382f k e = kontaktfristVerschoben k e.val.toTag := rfl

/-- **§ 382f Abs 4 Satz 1 (Beispiele):** Erlassung am Montag, 2. 3. 2026: fünf Tage sind Samstag, 7. 3., also Montag, 9. 3. Erlassung am 19. 12. 2026: Donnerstag, 24. 12. 2026, denn der 24. Dezember ist kein gesetzlicher Feiertag; ebenso 2027 (Freitag). Erlassung am 29. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4.; ob es auf Dienstag, 7. 4. rückt, ist offen. -/
theorem kontaktfrist382f_beispiele :
    kontaktfrist382f argKalender (kt 2026 3 2) = .am (kt 2026 3 9).val.toTag ∧
    kontaktfrist382f argKalender (kt 2026 12 19) = .am (kt 2026 12 24).val.toTag ∧
    kontaktfrist382f argKalender (kt 2027 12 19) = .am (kt 2027 12 24).val.toTag ∧
    kontaktfrist382f argKalender (kt 2026 3 29) = .offen (kt 2026 4 3).val.toTag (kt 2026 4 7).val.toTag := by decide +kernel

/-- **§ 382f Abs 4 Satz 2 (Beispiele):** Kontakt am 2. 3. 2026: 14 Tage enden am Montag, 16. 3.; der 17. ist verspätet; eine Beratung vor dem Kontakt ist unmöglich. Kontakt am 24. 11. 2026: das Ende rückt vom Feiertag 8. 12. auf den 9. 12.; Kontakt am 20. 3. 2026: Ende am Karfreitag, 3. 4., eine Beratung am 7. 4. `offen`, am 8. 4. verspätet. -/
theorem erstberatung382f_beispiele :
    erstberatung382f argKalender (kt 2026 3 2) (kt 2026 3 16) = some .ja ∧
    erstberatung382f argKalender (kt 2026 3 2) (kt 2026 3 17) = some .nein ∧
    erstberatung382f argKalender (kt 2026 3 2) (kt 2026 3 2) = some .ja ∧
    erstberatung382f argKalender (kt 2026 3 2) (kt 2026 3 1) = none ∧
    erstberatung382f argKalender (kt 2026 11 24) (kt 2026 12 9) = some .ja ∧
    erstberatung382f argKalender (kt 2026 11 24) (kt 2026 12 10) = some .nein ∧
    erstberatung382f argKalender (kt 2026 3 20) (kt 2026 4 7) = some .offen ∧
    erstberatung382f argKalender (kt 2026 3 20) (kt 2026 4 8) = some .nein := by decide +kernel

/-- **§ 382f Abs 4 Satz 2 gegen § 38a Abs 8 Satz 2 SPG (für alle Kalender und Tage):** Ist die erste Beratung nach dem SPG rechtzeitig und nicht vor dem Kontakt, ist sie es auch nach der EO. -/
theorem erstberatung382f_ab_spg (k : Fristkalender) (kontakt beratung : KalenderTag)
    (hv : kontakt.val.toTag ≤ beratung.val.toTag)
    (h : beratungRechtzeitig kontakt.val.toTag beratung.val.toTag = true) :
    erstberatung382f k kontakt beratung = some .ja := by
  have hz : beratung.val.toTag ≤ kontakt.val.toTag + 14 := of_decide_eq_true h
  have hf := le_ende_frueh382e Regel.zivilrecht k (kontakt.val.toTag + 14)
  have hx := Nat.le_trans hz hf
  unfold erstberatung382f
  simp only [Fristart78.ende78]
  rw [ite_eq_right (Nat.not_lt.2 hv)]
  congr 1
  generalize Regel.zivilrecht.ende k (kontakt.val.toTag + 14) = e at hx
  cases e with
  | am t => simp [Ende.rechtzeitig, Wertung.ofBool, show beratung.val.toTag ≤ t from hx]
  | offen f s => simp [Ende.rechtzeitig, show beratung.val.toTag ≤ f from hx]

/-- **§ 382g Satz 1 (Beispiele):** Gilt bei §§ 382b und 382c nach Bekanntgabe; nicht geregelt ohne sie oder bei § 382d. -/
theorem abgabestelle382g_beispiele :
    abgabestelleGilt382g .wohnung true = .besteht ∧ abgabestelleGilt382g .allgemein true = .besteht ∧
    abgabestelleGilt382g .wohnung false = .nichtGeregelt ∧ abgabestelleGilt382g .privatsphaere true = .nichtGeregelt := by decide

/-- **§ 382g Satz 2 (Beispiele):** Nach Hinweis und unterbliebener Bekanntgabe zulässig, bis zum Tag vor der Bekanntgabe an das Gericht; an diesem Tag offen, danach ausgeschlossen. Ohne Hinweis oder mit Bekanntgabe beim Verbot nichts geregelt. -/
theorem hinterlegung382g_beispiele :
    hinterlegungOhneVersuch382g .wohnung true false none (kt 2026 3 2) = .besteht ∧
    hinterlegungOhneVersuch382g .allgemein true false (some (kt 2026 3 10)) (kt 2026 3 9) = .besteht ∧
    hinterlegungOhneVersuch382g .wohnung true false (some (kt 2026 3 10)) (kt 2026 3 10) = .offen ∧
    hinterlegungOhneVersuch382g .wohnung true false (some (kt 2026 3 10)) (kt 2026 3 11) = .ausgeschlossen ∧
    hinterlegungOhneVersuch382g .wohnung false false none (kt 2026 3 2) = .nichtGeregelt ∧
    hinterlegungOhneVersuch382g .wohnung true true none (kt 2026 3 2) = .nichtGeregelt ∧
    hinterlegungOhneVersuch382g .privatsphaere true false none (kt 2026 3 2) = .nichtGeregelt := by decide +kernel

/-- **§ 382g Satz 2 mit § 23 ZustG (für alle Arten und Tage):** Ist die Hinterlegung zulässig und angeordnet, gilt am ersten Tag zugestellt. -/
theorem zustellung382g_ohne_versuch (a : Art) (hw bk : Bool) (bg : Option KalenderTag) (t : KalenderTag)
    (h : hinterlegungOhneVersuch382g a hw bk bg t = .besteht) :
    zustellung382g a hw bk bg true t = .zugestellt t.val.toTag := by
  simp [zustellung382g, h, zustellungOhneVersuch]

/-- **§ 382g Satz 2 (ohne Befugnis oder Anordnung):** Ohne Anordnung oder ohne Befugnis greift die Regel nicht. -/
theorem zustellung382g_beispiele :
    zustellung382g .wohnung true false none false (kt 2026 3 2) = .nichtZugestellt ∧
    zustellung382g .wohnung false false none true (kt 2026 3 2) = .nichtZugestellt ∧
    zustellung382g .wohnung true false (some (kt 2026 3 10)) true (kt 2026 3 10) = .nichtZugestellt := by decide +kernel

/-- **§ 382h (Beispiele):** Vom Antrag nur die Sicherheitsbehörde und nur beim Gewaltschutz. Von der Entscheidung immer die Sicherheitsbehörde (auch Privatsphäre), Jugendhilfe und Pflegschaftsgericht bei minderjähriger Partei oder minderjähriger Person in der erfassten Wohnung; ohne erfasste Wohnung genügt das Wohnen nicht. -/
theorem verstaendigung382h_beispiele :
    verstaendigung382h .einbringung .wohnung .nein .ja .nein .sicherheitsbehoerde = .besteht ∧
    verstaendigung382h .zurueckziehung .allgemein .nein .nein .nein .sicherheitsbehoerde = .besteht ∧
    verstaendigung382h .einbringung .privatsphaere .nein .nein .nein .sicherheitsbehoerde = .nichtGeregelt ∧
    verstaendigung382h .einbringung .wohnung .ja .ja .ja .kinderJugendhilfe = .nichtGeregelt ∧
    verstaendigung382h .zurueckziehung .wohnung .ja .ja .ja .pflegschaftsgericht = .nichtGeregelt ∧
    verstaendigung382h .entscheidung .privatsphaere .nein .nein .nein .sicherheitsbehoerde = .besteht ∧
    verstaendigung382h .aufhebung .wohnung .nein .nein .nein .sicherheitsbehoerde = .besteht ∧
    verstaendigung382h .entscheidung .wohnung .ja .nein .nein .kinderJugendhilfe = .besteht ∧
    verstaendigung382h .aufhebung .wohnung .nein .ja .ja .pflegschaftsgericht = .besteht ∧
    verstaendigung382h .entscheidung .allgemein .nein .nein .ja .kinderJugendhilfe = .nichtGeregelt ∧
    verstaendigung382h .entscheidung .wohnung .nein .ja .nein .kinderJugendhilfe = .nichtGeregelt ∧
    verstaendigung382h .entscheidung .wohnung .offen .nein .nein .pflegschaftsgericht = .offen := by decide

/-- **§ 382h Abs 2 Z 1 (Beispiele):** Die Landespolizeidirektion, wo sie erste Instanz ist, sonst die Bezirksverwaltungsbehörde. -/
theorem sicherheitsbehoerde382h_beispiele :
    sicherheitsbehoerde382h true = .landespolizeidirektion ∧ sicherheitsbehoerde382h false = .bezirksverwaltungsbehoerde := by decide

end AustrianLawLean.EO.Gewaltschutzverfahren382f
