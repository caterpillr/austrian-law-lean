import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Geschaeftsfuehrer15
import AustrianLawLean.UGB.EigenkapitalGuV
import AustrianLawLean.AktG.VerkehrsunternehmenBauvereinigungen259
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Geschäftsführung, Rechnungswesen, Wettbewerbsverbot und Auskunft (§§ 21 bis 24a GmbHG)

Das Modul erfasst die Geschäftsführung durch mehrere Geschäftsführer mit Gefahr im Verzug und Widerspruch (§ 21), Rechnungswesen, Abschriften und das Einsichtsrecht der Gesellschafter mit seiner Frist von vierzehn Tagen (§ 22), den Verweis für große Gesellschaften auf § 229 Abs 4 bis 7 UGB und § 260 AktG (§ 23, gerechnet über `UGB.EigenkapitalGuV`), das Wettbewerbsverbot mit Einwilligung, Ansprüchen und Erlöschensfrist (§ 24) und die Auskunftspflicht nach dem Ausscheiden (§ 24a).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 21 (`NOR12023008`), § 22 (`NOR12039464`), § 23 (`NOR40152068`), § 24 (`NOR12023011`), § 24a (`NOR12160326`).

Zitate:
* **§ 21 GmbHG:**
  * § 21 Abs 1: „Sind mehrere Geschäftsführer vorhanden, so darf, wenn im Gesellschaftsvertrage nicht etwas anderes bestimmt ist, keiner allein die zur Geschäftsführung gehörenden Handlungen vornehmen, es sei denn, daß Gefahr im Verzug ist.“
  * § 21 Abs 2: „Ist nach dem Gesellschaftsvertrage jeder Geschäftsführer für sich allein zur Geschäftsführung berufen, so muß, wenn einer unter ihnen gegen die Vornahme einer zur Geschäftsführung gehörenden Handlung Widerspruch erhebt, dieselbe unterbleiben, es sei denn, daß der Gesellschaftsvertrag etwas anderes bestimmt.“
* **§ 22 GmbHG:**
  * § 22 Abs 1: „Die Geschäftsführer haben dafür zu sorgen, daß ein Rechnungswesen und ein internes Kontrollsystem geführt werden, die den Anforderungen des Unternehmens entsprechen.“
  * § 22 Abs 2 Satz 1: „Jedem Gesellschafter sind ohne Verzug nach Aufstellung des Jahresabschlusses samt Lagebericht und des Konzernabschlusses samt Konzernlagebericht Abschriften zuzusenden.“
  * § 22 Abs 2 Satz 2: „Er kann innerhalb von vierzehn Tagen vor der zur Prüfung des Jahresabschlusses berufenen Versammlung der Gesellschafter oder vor Ablauf der für die schriftliche Abstimmung festgesetzten Frist in die Bücher und Schriften der Gesellschaft Einsicht nehmen.“
  * § 22 Abs 2 Satz 3: „Eine Bestimmung, daß den Gesellschaftern das Einsichtsrecht nicht zustehe, oder daß es innerhalb einer kürzeren Frist auszuüben oder sonstigen Beschränkungen unterworfen sei, darf in den Gesellschaftsvertrag nur aufgenommen werden, wenn ein Aufsichtsrat zu bestellen ist.“
  * § 22 Abs 3: „Ist das Einsichtsrecht der Gesellschafter gemäß Abs. 2 ausgeschlossen, die hiefür bestehende gesetzliche Frist verkürzt oder sonstigen Beschränkungen unterworfen worden, so sind der Lagebericht, der Vorschlag der Geschäftsführer für die Gewinnverteilung, der Prüfungsbericht und der Konzernprüfungsbericht jedem Gesellschafter unverzüglich zuzusenden.“
* **§ 23 GmbHG:**
  * § 23: „Auf große Gesellschaften (§ 221 UGB) sind § 229 Abs. 4 bis 7 UGB und § 260 AktG sinngemäß anzuwenden.“
* **§ 24 GmbHG:**
  * § 24 Abs 1: „Die Geschäftsführer dürfen ohne Einwilligung der Gesellschaft weder Geschäfte in deren Geschäftszweige für eigene oder fremde Rechnung machen, noch bei einer Gesellschaft des gleichen Geschäftszweiges als persönlich haftende Gesellschafter sich beteiligen oder eine Stelle im Vorstande oder Aufsichtsrate oder als Geschäftsführer bekleiden.“
  * § 24 Abs 2 Satz 1: „Die Einwilligung kann hinsichtlich der zu Geschäftsführern bestellten Gesellschafter im Gesellschaftsvertrage allgemein ausgesprochen sein.“
  * § 24 Abs 2 Satz 2: „Sie ist außerdem schon dann anzunehmen, wenn bei Bestellung eines Gesellschafters zum Geschäftsführer den übrigen Gesellschaftern eine solche Tätigkeit oder Teilnahme desselben bekannt war und gleichwohl deren Aufgebung nicht ausdrücklich bedungen wurde.“
  * § 24 Abs 2 Satz 3: „Die Einwilligung ist jederzeit widerruflich.“
  * § 24 Abs 3 Satz 1: „Die Bestellung von Geschäftsführern, die das im ersten Absatze ausgesprochene Verbot übertreten, kann ohne Verpflichtung zur Leistung einer Entschädigung widerrufen werden.“
  * § 24 Abs 3 Satz 2: „Die Gesellschaft kann überdies Schadenersatz fordern oder statt dessen verlangen, daß die für Rechnung des Geschäftsführers gemachten Geschäfte als für ihre Rechnung geschlossen angesehen werden.“
  * § 24 Abs 3 Satz 3: „Bezüglich der für fremde Rechnung geschlossenen Geschäfte kann sie die Herausgabe der hiefür bezogenen Vergütung oder Abtretung des Anspruches auf die Vergütung begehren.“
  * § 24 Abs 4: „Die vorstehend bezeichneten Rechte der Gesellschaft erlöschen in drei Monaten von dem Tage, an dem sämtliche Mitglieder des Aufsichtsrates oder, wenn kein Aufsichtsrat besteht, die übrigen Geschäftsführer von der sie begründenden Tatsache Kenntnis erlangt haben, jedenfalls aber in fünf Jahren von ihrem Entstehen an.“
* **§ 24a GmbHG:**
  * § 24a: „Geschäftsführer sind der Gesellschaft gegenüber für die Dauer von fünf Jahren nach Beendigung ihrer Organstellung verpflichtet, im Rahmen des Zumutbaren Auskunft über die Geschäfte und Vermögenswerte der Gesellschaft aller Art zu geben.“
* **Verweisziel des § 23 (AktG, Gesetzesnummer `10002070`, `NOR40109419`):**
  * § 260 AktG: „Für Aktiengesellschaften, die auf Grund der hiefür geltenden gesetzlichen Bestimmungen als gemeinnützige Bauvereinigungen anerkannt sind, gelten die §§ 201 bis 211, 260, 274 und 275 UGB sinngemäß, die §§ 268 bis 273 und 276 UGB gelten nicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 21 (9 Treffer), § 22 (27 Treffer), § 23 (3 Treffer), § 24 (14 Treffer), § 24a (0 Treffer). Bei § 22 und § 24 sind nur die ersten zehn Treffer gelesen, bei § 21 und § 23 alle. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 21, OGH **RS0023825** (`ECLI:AT:OGH0002:1979:RS0023825`, 3Ob622/79; 8Ob517/81; 3Ob633/81; 9Os142/82; 11Os73/84; 1Ob608/87; 1Ob526/89; 2Ob574/88; 4Ob615/89; 6Ob14/00b; 6Ob77/00t; 6Ob5/00d; 6Ob124/05m; 3Ob230/12p; 10Ob58/12w; 10Ob56/12a; 3Ob231/12k; 6Ob88/13d; 6Ob112/25a; 2026-06-30): »Eine Arbeitsaufteilung zwischen mehreren Geschäftsführern bewirkt nicht, dass ein Geschäftsführer sich nur noch auf sein eigenes Arbeitsgebiet beschränken darf und sich um die Tätigkeit der anderen Geschäftsführer nicht mehr zu kümmern braucht. Auch bei einer - zulässigen - Geschäftsverteilung obliegt jedem Geschäftsführer die Pflicht zur Überwachung der anderen. Von den jedem Geschäftsführer obliegenden gesetzlichen zwingenden Pflichten kann eine Geschäftsverteilung niemals befreien. Hierher gehören die Pflicht der Geschäftsführer, für die Führung der erforderlichen Bücher der Gesellschaft Sorge zu tragen sowie die Pflichten zur Aufstellung des Geschäftsabschlusses (§ 22 Abs 1 GmbHG) und zur rechtzeitigen Anmeldung eines Insolvenzverfahrens nach § 85 Abs 1 GmbHG.« Einordnung: Eine Geschäftsverteilung befreit keinen Geschäftsführer von den zwingenden Pflichten, darunter die Sorge für die Bücher (§ 22 Abs 1); der Hinweis auf die ‚Aufstellung des Geschäftsabschlusses (§ 22 Abs 1 GmbHG)‘ betrifft eine frühere Fassung des § 22 Abs 1. Bestätigt, dass die Pflicht jeden Geschäftsführer trifft (`rechnungswesenPflichtErfuellt22` hat keinen Parameter für die Geschäftsverteilung); die Überwachungspflicht ist nicht modelliert.
* § 21, OGH **RS0019588** (`ECLI:AT:OGH0002:1979:RS0019588`, 5Ob764/78; 9ObA136/99m; 6Ob14/23m; 2023-03-24): »Ungeachtet der Rechtsnatur des Anstellungsvertrages des Geschäftsführers einer Gesellschaft mit beschränkter Haftung (blosser Anstellungsvertrag freier oder echter Dienstvertrag) treffen den Geschäftsführer in allen Fällen aus diesem Vertragsverhältnis gegenüber der Gesellschaft auch die sich nach den Vorschriften des Auftrages (§§ 1002 ff ABGB) ergebenden Pflichten, also auch die Herausgabepflicht gemäß § 1009 ABGB.« Einordnung: Pflichten aus dem Anstellungsvertrag nach Auftragsrecht (Herausgabepflicht nach § 1009 ABGB); nicht modelliert.
* § 21, OGH **RS0059970** (`ECLI:AT:OGH0002:1977:RS0059970`, 3Ob533/77; 6Ob532/81; 8Ob130/17a; 2018-05-29): »Bei kollektiver Vertretungsbefugnis und tatsächlicher kollektiver Vertretung genügt die Kenntnis eines der beiden kollektiv handelnden Vertreter, um dessen Kenntnis der vertretenen Gesellschaft zuzurechnen.« Einordnung: Wissenszurechnung bei kollektiver Vertretung; nicht modelliert (betrifft die Vertretung, nicht § 21).
* § 21, OGH **RS0059832** (`ECLI:AT:OGH0002:1979:RS0059832`, 3Ob622/78; 8Ob517/81; 8Ob82/83; 1Ob55/06d; 6Ob139/15g; 2015-07-31): »Die Geschäftsführung kann einem Geschäftsführer nicht ganz genommen werden. Sie kann auch nicht so weit reduziert werden, dass der Geschäftsführer mit Vertretung ohne Geschäftsführung, sohin mit Vollmacht ohne Auftrag, dasteht. Eine Vereinbarung, durch die ein Geschäftsführer von jeder Mitwirkung an der Geschäftsführung ausgeschlossen würde, ist unwirksam.« Einordnung: Siehe `Vertretung18.einhaltungspflicht20`; hier nicht eigens modelliert.
* § 21, OGH **RS0023840** (`ECLI:AT:OGH0002:1979:RS0023840`, 3Ob622/78; 2Ob526/93; 10Ob137/00w; 1Ob55/06d; 2006-05-16): »Sind mehrere Geschäftsführer bestellt, können die Aufgaben der Geschäftsführung, unter ihnen verteilt werden. Eine zulässige Geschäftsverteilung wirkt sich jedenfalls im Innenverhältnis auf die Verantwortlichkeit der einzelnen Geschäftsführer aus, denn jeder Geschäftsführer trägt dann zunächst für sein ihm zugewiesenes Arbeitsgebiet die volle Verantwortung. Hinsichtlich der einem anderen Geschäftsführer zugewiesenen Bereiche tritt insofern eine Entlastung ein, als es dem Geschäftsführer auf Grund der Geschäftsverteilung verwehrt ist, in den anderen Geschäftsführern zugewiesenen Tätigkeitsbereich einzugreifen.« Einordnung: Geschäftsverteilung unter mehreren Geschäftsführern (zulässig nach § 21 Abs 1 ‚wenn im Gesellschaftsvertrage nicht etwas anderes bestimmt ist‘); fällt unter den abweichenden Vertrag in `alleinHandelnWortlaut21`. Die Wirkung auf die Verantwortlichkeit ist nicht modelliert (§ 25).
* § 21, OGH **RS0059882** (`ECLI:AT:OGH0002:1995:RS0059882`, 1Ob538/95; 1995-04-25): »Wenn sich die Geschäftsführer die Aufgaben nach Ressorts teilen, wird dies häufig auch als Ermächtigung oder als Erteilung einer Handlungsvollmacht (§ 28 Abs 1 GmbHG) aufzufassen sein.« Einordnung: Eine Ressortverteilung kann als Ermächtigung oder Handlungsvollmacht aufzufassen sein; betrifft die Vertretung (siehe `Vertretung18.wirksamVertretenMitErmaechtigung18`), nicht modelliert.
* § 21, OGH **RS0060045** (`ECLI:AT:OGH0002:1982:RS0060045`, 3Ob604/82; 1982-12-01): »Bei Gefahr im Verzug kann auch nur einer von mehreren Geschäftsführern handeln; dies gilt ganz besonders, wenn es um die Enthebung eines von zwei kollektiv vertretungsbefugten Geschäftsführern geht. Hier steht im Zweifel auch dem sonst nur kollektiv vertretungsbefugten Geschäftsführer das Einberufungsrecht zu.« Einordnung: Bei Gefahr im Verzug kann auch einer von mehreren Geschäftsführern handeln; bestätigt die Ausnahme des § 21 Abs 1 (Quelle für `alleinHandelnWortlaut21`). Das Einberufungsrecht ist nicht modelliert.
* § 21, OGH **RS0059965** (`ECLI:AT:OGH0002:1977:RS0059965`, 3Ob533/77; 2Ob531/82; 1982-07-13): »Die Einladung zur Generalversammlung an einen bekanntermaßen abwesenden Gesellschafter, der also hiervon nicht rechtzeitig Notiz nehmen kann, entspricht als Einhaltung einer leeren Form nicht dem Gesetz.« Einordnung: Einladung an einen bekanntermaßen abwesenden Gesellschafter; betrifft die Einberufung der Generalversammlung, nicht modelliert.
* § 21, OGH **RS0060040** (`ECLI:AT:OGH0002:1953:RS0060040`, 4Ob184/53; 4Ob17/65; 1965-02-09): »Das Widerspruchsrecht eines von mehreren zur kollektiven Geschäftsführung berufenen Geschäftsführern bleibt auch bei Gefahr im Verzug wirksam. § 21 GmbHG betrifft nicht die Vertretung der GmbH.« Einordnung: Der Widerspruch eines Kollektivgeschäftsführers bleibt auch bei Gefahr im Verzug wirksam (Entscheidungen von 1953 bis 1965); schränkt die Ausnahme des § 21 Abs 1 ein (siehe Spannungen, `alleinHandeln21`). Der zweite Satz trennt § 21 von der Vertretung.
* § 22, OGH **RS0060098** (`ECLI:AT:OGH0002:1990:RS0060098`, 6Ob17/90; 6Ob18/91; 6Ob27/95; 6Ob7/96; 6Ob215/97d; 6Ob323/98p; 6Ob210/99x; 6Ob245/99v; 6Ob69/03w; 6Ob112/03v; 6Ob73/05m; 6Ob72/05i; 3Ob138/06z; 6Ob11/08y; 6Ob178/09h; 6Ob175/10v; 6Ob96/13f; 6Ob198/12d; 6Ob128/16s; 6Ob167/19f; 6Ob166/19h; 6Ob11/20s; 6Ob191/20m; 6Ob65/24p; 6Ob163/25a; 2026-10-20): »Dem GmbH-Gesellschafter steht ein nicht näher zu begründender umfassender Informationsanspruch gegen die Gesellschaft zu. Ein ausgeschiedener Gesellschafter hat sein Informationsinteresse schon bei außergerichtlicher Geltendmachung konkret darzulegen. Informationsansprüche sind als selbständiges Individualrecht nicht nur vom Gesellschafter mit aufrechter Mitgliedschaft, sondern auch vom ausgeschiedenen Gesellschafter im Verfahren außer Streitsachen zu verfolgen.« Einordnung: Umfassender Informationsanspruch des Gesellschafters, auch des ausgeschiedenen, im Verfahren außer Streitsachen; geht über das befristete Einsichtsrecht des § 22 Abs 2 Satz 2 hinaus, das ihn nicht ausschließt (`einsichtsrecht22` gibt außerhalb der vierzehn Tage ‚nicht geregelt‘). Der allgemeine Anspruch ist nicht modelliert.
* § 22, OGH **RS0060051** (`ECLI:AT:OGH0002:1992:RS0060051`, 6Ob18/91; 6Ob7/96; 6Ob197/00i; 10Ob63/01i; 6Ob11/20s; 6Ob163/25a; 2026-10-20): »Dem Gesellschafter einer zu einhundert Prozent an einer Tochtergesellschaft beteiligten Muttergesellschaft stehen Auskunftsrechte und Einsichtsrechte hinsichtlich der Tochtergesellschaft zu.« Einordnung: Auskunft und Einsicht hinsichtlich einer hundertprozentigen Tochter; nicht modelliert (allgemeiner Informationsanspruch).
* § 22, OGH **RS0105318** (`ECLI:AT:OGH0002:1996:RS0105318`, 6Ob7/96; 6Ob215/97d; 6Ob323/98p; 6Ob210/99x; 6Ob197/00i; 6Ob72/05i; 6Ob11/08y; 6Ob178/09h; 6Ob175/10v; 6Ob198/12d; 3Ob117/18d; 6Ob11/20s; 6Ob191/20m; 6Ob65/24p; 6Ob163/25a; 2026-10-20): »Der Informationsanspruch, der grundsätzlich alle rechtlichen und wirtschaftlichen Verhältnisse innerhalb der Gesellschaft mit beschränkter Haftung und gegenüber Dritten erfasst, ist vom Verhältnismäßigkeitsgrundsatz beherrscht.« Einordnung: Verhältnismäßigkeit des Informationsanspruchs; nicht modelliert.
* § 22, OGH **RS0105319** (`ECLI:AT:OGH0002:1996:RS0105319`, 6Ob7/96; 6Ob222/01t; 6Ob11/20s; 6Ob65/24p; 6Ob163/25a; 2026-10-20): »Da Gegenstand des Informationsrechtes die Angelegenheiten der Gesellschaft, alle rechtlichen und gesellschaftlichen Verhältnisse innerhalb der Gesellschaft mit beschränkter Haftung und gegenüber Dritten ist, können auch Angelegenheiten von Unternehmen, an denen die Gesellschaft beteiligt ist (verbundene Unternehmen) der Informationspflicht unterliegen. Diese ist grundsätzlich zu bejahen, weil das Informationsrecht sonst durch Ausgliederung bisheriger Aktivitäten des Gesellschaftsunternehmens ausgehöhlt werden könnte. Schuldnerin des Informationsanspruches aber ist die Gesellschaft mit beschränkter Haftung, nicht das verbundene Unternehmen. Der Gesellschafter kann daher nur Auskunft über das verbundene Unternehmen verlangen, mit Ausnahme einer hundertprozentigen Tochtergesellschaft, bei welcher Interessen Dritter nicht berührt werden (6 Ob 18/91), nicht aber Bucheinsicht nehmen. Ein Informationsrecht besteht nur insoweit, als nur die für das herrschende Unternehmen objektiv relevanten Informationen begehrt werden können und das Erfordernis eines Informationsinteresses der Informationspflicht der Gesellschaft Grenzen setzt.« Einordnung: Informationsrecht über verbundene Unternehmen; nicht modelliert.
* § 22, OGH **RS0142784** (`ECLI:AT:OGH0002:2026:RS0142784`, 6Ob206/25z; 2026-02-24): »Die Verweigerung der Einsicht nach § 22 Abs 2 GmbHG rechtfertigt die erfolgreiche Anfechtung des Beschlusses über die Feststellung des Jahresabschlusses (vgl § 35 Abs 1 Z 1 GmbHG).« Einordnung: Die verweigerte Einsicht nach § 22 Abs 2 rechtfertigt die Anfechtung des Feststellungsbeschlusses (Entscheidung von 2026); der Text nennt diese Folge nicht (siehe Spannungen, `feststellungsbeschlussAnfechtbar22`).
* § 22, OGH **RS0133337** (`ECLI:AT:OGH0002:2020:RS0133337`, 6Ob191/20m; 6Ob81/21m; 6Ob64/21m; 6Ob109/25k; 6Ob97/25w; 2025-07-03): »Die Frage, ob die begehrte Informationserteilung rechtsmissbräuchlich verlangt wird oder unmöglich ist, kann regelmäßig nur aufgrund der besonderen Umstände des Einzelfalls beantwortet werden. Darin liegt daher im Allgemeinen keine erhebliche Rechtsfrage im Sinne des § 62 Abs 1 AußStrG.« Einordnung: Rechtsmissbrauch oder Unmöglichkeit der Information als Einzelfallfrage; nicht modelliert.
* § 22, OGH **RS0107752** (`ECLI:AT:OGH0002:1997:RS0107752`, 6Ob33/97i; 6Ob215/97d; 6Ob323/98p; 6Ob210/99x; 6Ob245/99v; 6Ob222/01t; 6Ob73/05m; 6Ob72/05i; 3Ob138/06z; 6Ob11/08y; 6Ob178/09h; 6Ob175/10v; 6Ob198/12d; 6Ob128/16s; 6Ob166/19h; 6Ob11/20s; 6Ob81/21m; 4Ob97/22a; 6Ob109/25k; 2025-07-03): »Die Inanspruchnahme des Individualrechtes des Gesellschafters auf Information ist dann rechtsmissbräuchlich, wenn damit gesellschaftsfremde, die Gesellschaft schädigende Interessen verfolgt werden.« Einordnung: Rechtsmissbräuchliche Inanspruchnahme des Informationsrechts; nicht modelliert.
* § 22, OGH **RS0133798** (`ECLI:AT:OGH0002:2021:RS0133798`, 8ObA109/20t; 2021-08-03): »Das Ziel eines internen Kontrollsystems ist es, das Vermögen zu sichern, die Genauigkeit und Zuverlässigkeit der Abrechnung zu gewährleisten und die Einhaltung der Geschäftspolitik zu unterstützen. Ziel sind die Sicherheit, Ordnungsmäßigkeit und Wirtschaftlichkeit. Regelmäßig basiert es wohl auf Überwachungsmaßnahmen organisatorischer und EDV-technischer Art, wie Unterschriftenregelungen, EDV-Zugriffsbeschränkungen oder Arbeitsanweisungen und Kontrollmaßnahmen, die manuell oder automatisationsunterstützt, etwa Plausibilitätsprüfungen in der Buchhaltungssoftware, durchgeführt werden. Hinzu kommen Richtlinien und Regelwerke zur Definition von Standardprozessen sowie deren Dokumentation und eine interne Revision, die in diesem Zusammenhang die Aufgabe hat, bei wiederkehrenden Prüfungen die Effizienz eines IKS zu kontrollieren.« Einordnung: Ziel und übliche Mittel eines internen Kontrollsystems; Maßstab für die Wertung, ob das System den Anforderungen entspricht (`rechnungswesenPflichtErfuellt22`).
* § 22, OGH **RS0111743** (`ECLI:AT:OGH0002:1999:RS0111743`, 6Ob323/98p; 6Ob69/03w; 6Ob128/16s; 2016-07-20): »Auch dem ausgeschiedenen Gesellschafter einer Gesellschaft mbH steht ein Bucheinsichtsrecht für den Zeitraum bis zum Zeitpunkt seines Ausscheidens zu, wenn er vermögensrechtliche Ansprüche aus dem Gesellschaftsverhältnis verfolgt. Dazu gehören die aus einer möglichen Anfechtung (wegen Irrtums oder List) eines anläßlich des Ausscheidens (über die Beendigung einer in der Satzung verankerten Betriebsvereinbarung) abgeschlossenen Vergleiches resultierenden Ansprüche.« Einordnung: Bucheinsicht des ausgeschiedenen Gesellschafters; nicht modelliert (allgemeiner Informationsanspruch).
* § 22, OGH **RS0005796** (`ECLI:AT:OGH0002:1990:RS0005796`, 2Ob612/90; 1Ob518/91; 6Ob1039/95; 6Ob33/97i; 10Ob269/98a; 6Ob155/11d; 2012-01-12): »Der behauptete Anspruch eines Gesellschafters gegen eine Gesellschaft mit beschränkter Haftung auf Aufstellung und Übersendung von Jahresabschlüssen ist im außerstreitigen Verfahren geltend zu machen.« Einordnung: Verfahren (außer Streitsachen) für den Anspruch auf Aufstellung und Übersendung der Jahresabschlüsse; nicht modelliert.
* § 23, OGH **RS0010087** (`ECLI:AT:OGH0002:1980:RS0010087`, 5Ob649/80; 5Ob577/81; 1Ob690/88; 8Ob247/98a; 2Ob189/01k; 2Ob220/06a; 6Ob25/12p; 6Ob64/13z; 16Ok9/15g; 6Ob246/20z; 6Ob113/21t; 2021-08-06): »Eine rechtliche vorgeschriebene Methode der Bewertung von Handelsunternehmen - von deren Wert bei der Bewertung eines Geschäftsanteils ausgegangen werden muss - gibt es nicht. Die richtige Methode zu ermitteln, ist ein Problem der Betriebswirtschaftslehre, doch muss das von ihr gewählte System der vom Gericht gestellten Aufgabe adäquat sein.« Einordnung: Unternehmensbewertung; betrifft § 23 nicht (Treffer über die Normenliste), nicht modelliert.
* § 23, OGH **RS0010086** (`ECLI:AT:OGH0002:1980:RS0010086`, 5Ob649/80; 5Ob577/81; 5Ob512/83; 1Ob722/85; 6Ob2/86; 1Ob690/88; 9Ob32/10m; 2011-01-21): »In der Betriebswirtschaftslehre besteht heute Einigkeit darüber, dass der Ertragswert bei der Bewertung lebender Unternehmen eine mehr oder weniger wichtige, wenn nicht überhaupt die entscheidende Rolle spielt, weil sich Käufer und Verkäufer mit ihren Preisvorstellungen wesentlich an dem zu erwartenden Nutzen zu orientieren pflegen. Gedankliche Basis ist heute der Zahlungstrom, den der Unternehmens- oder Anteilseigner aufgrund seines Engagements zu erwarten hat. Allgemeine Grundlage der Unternehmensbewertung ist demnach der Ertragswert und nicht der Substanzwert. Die Aufgabenadäquanz der vom Sachverständigen gewählten Bewertungsmethode und das Bewertungsergebnis sind jedenfalls vom Gericht frei zu würdigen; dabei wird das Gewicht der angeführten Gründe maßgebliche Bedeutung haben.« Einordnung: Ertragswert bei der Unternehmensbewertung; betrifft § 23 nicht, nicht modelliert.
* § 23, OGH **RS0019511** (`ECLI:AT:OGH0002:1985:RS0019511`, 3Ob51/85; 1985-07-03): »Die Prüfung und Genehmigung des Jahresabschlusses ist an sich gleichbedeutend mit der Anerkennung der inneren Richtigkeit der Bilanz und würde daher bedeuten, daß die Generalversammlung die Aufnahme eines strittigen Ölgemäldes als Anlagegut und die Art der Bewertung desselben in der Bilanz genehmigte. Trotzdem schließt eine solche Genehmigung durch die neuen Gesellschafter einer Gesellschaft mit beschränkter Haftung noch nicht konkludent die Genehmigung des Kaufes dieses Bildes vom alleinigen Geschäftsführer und früher auch alleinigen Gesellschafter in sich.« Einordnung: Genehmigung des Jahresabschlusses und konkludente Genehmigung eines Geschäfts; betrifft § 23 nicht, nicht modelliert.
* § 24, OGH **RS0049423** (`ECLI:AT:OGH0002:1985:RS0049423`, 3Ob555/85; 2Ob516/89; 4Ob52/95; 6Ob43/19w; 6Ob154/25b; 2026-06-30): »Bei der Beurteilung eines Verstoßes gegen das Wettbewerbsverbot ist nicht nur eine rein formale, sondern eine wirtschaftliche Betrachtungsweise anzuwenden.« Einordnung: Wirtschaftliche Betrachtung beim Verstoß; steckt in der Wertung zum gleichen Geschäftszweig (`verstoss24`).
* § 24, OGH **RS0060115** (`ECLI:AT:OGH0002:1992:RS0060115`, 4Ob30/92; 4Ob123/07b; 8Ob141/08f; 6Ob99/11v; 6Ob119/19x; 6Ob146/24z; 6Ob154/25b; 2026-06-30): »Der abberufene Geschäftsführer unterliegt - auch wenn er weiterhin Gesellschafter ist - keinem gesetzlichen Wettbewerbsverbot.« Einordnung: Der abberufene Geschäftsführer unterliegt keinem gesetzlichen Wettbewerbsverbot; bestätigt den Wortlaut (‚Die Geschäftsführer‘), `verstoss24` gibt dafür ‚nicht geregelt‘.
* § 24, OGH **RS0049436** (`ECLI:AT:OGH0002:1985:RS0049436`, 3Ob555/85; 4Ob52/95; 6Ob71/21s; 2021-09-14): »Die Einwilligung der übrigen Gesellschafter oder der zuständigen Organe zur Konkurrenztätigkeit eines Geschäftsführers kann konkludent erteilt werden.« Einordnung: Die Einwilligung kann konkludent erteilt werden; steckt in der Wertung zur erteilten Einwilligung (`einwilligung24`).
* § 24, OGH **RS0088259** (`ECLI:AT:OGH0002:1995:RS0088259`, 4Ob52/95; 6Ob213/07b; 7Ob23/10y; 6Ob43/19w; 2019-03-21): »Zu den Ansprüchen nach § 24 Abs 3 GmbHG gehört auch der Anspruch auf Unterlassung der dem Wettbewerbsverbot widersprechenden geschäftlichen Tätigkeit.« Einordnung: Auch der Unterlassungsanspruch gehört zu den Ansprüchen nach § 24 Abs 3 (Entscheidungen von 1995 bis 2019); der Text nennt ihn nicht (siehe Spannungen, `anspruchPasst24`).
* § 24, OGH **RS0060112** (`ECLI:AT:OGH0002:1989:RS0060112`, 2Ob516/89; 4Ob52/95; 7Ob23/10y; 2010-04-21): »Auf Ansprüche der Gesellschaft nach § 24 Abs 3 GmbHG, die aus einem Verstoß des Geschäftsführers gegen ein ihm obliegendes Wettbewerbsverbot im Sinne des § 24 Abs 1 GmbHG abzuleiten sind, ist nicht die Verjährungsvorschrift des § 25 Abs 6 GmbHG anzuwenden; derartige auf Zahlung von Geld gerichtete Leistungsansprüche im Sinne des § 24 Abs 3 GmbHG unterliegen vielmehr der im § 24 Abs 4 GmbHG vorgesehenen zeitlichen Beschränkung.« Einordnung: Für Ansprüche nach § 24 Abs 3 gilt die Frist des Abs 4, nicht § 25 Abs 6; bestätigt den Wortlaut (Quelle für `erloeschensfrist24`).
* § 24, OGH **RS0060121** (`ECLI:AT:OGH0002:1985:RS0060121`, 3Ob555/85; 7Ob23/10y; 2010-04-21): »Für den Lauf der Frist ist positives Wissen erforderlich, während bloßes Wissenmüssen oder bloße Vermutungen nicht genügen.« Einordnung: Für den Lauf der Frist ist positives Wissen nötig; Annahme der Eingabe zur Kenntnis (`kenntnisSaemtlicher24`).
* § 24, OGH **RS0088260** (`ECLI:AT:OGH0002:1995:RS0088260`, 4Ob52/95; 7Ob23/10y; 2010-04-21): »Auch für die Klage auf künftige Unterlassung gilt die kurze Verjährungsfrist des § 24 Abs 4 GmbHG, weil der für sie maßgebende Grund - nämlich das Interesse an rascher Klärung der Rechtslage - auch hier zutrifft.« Einordnung: Auch für die Klage auf künftige Unterlassung gilt die Frist des § 24 Abs 4 (Entscheidungen von 1995 bis 2010); Teil der Spannung zum Unterlassungsanspruch (`fristGilt24`).
* § 24, OGH **RS0059674** (`ECLI:AT:OGH0002:1985:RS0059674`, 3Ob555/85; 6Ob213/07b; 2008-12-17): »Ein Verstoß gegen das Wettbewerbsverbot nach § 24 Abs 1 erster Fall GmbHG stellt einen wichtigen Grund im Sinne des § 16 Abs 3 GmbHG zur Abberufung eines Geschäftsführers dar.« Einordnung: Ein Verstoß nach § 24 Abs 1 erster Fall ist wichtiger Grund nach § 16 Abs 3; gerechnet in `widerrufNach16BeiVerstoss24` mit `Geschaeftsfuehrer15.widerrufZulaessig16`. Geht nicht über den Text hinaus (§ 24 Abs 3 Satz 1 erlaubt den Widerruf ohnehin).
* § 24, OGH **RS0088257** (`ECLI:AT:OGH0002:1995:RS0088257`, 4Ob52/95; 6Ob213/07b; 2008-12-17): »Nach § 24 Abs 1 GmbHG sind Aktivitäten der Geschäftsführer im gleichen Geschäftszweig verboten, worunter nicht nur der im Gesellschaftsvertrag umschriebene Unternehmensgegenstand, sondern auch die tatsächlichen Betätigungsfelder der Gesellschaft, das heißt, deren faktisch ausgeübte Tätigkeit, zu verstehen sind.« Einordnung: Zum Geschäftszweig gehört auch die tatsächlich ausgeübte Tätigkeit; steckt in der Wertung zum gleichen Geschäftszweig (`verstoss24`).
* § 24, OGH **RS0111527** (`ECLI:AT:OGH0002:1999:RS0111527`, 4Ob27/99w; 4Ob123/07b; 2007-07-10): »Hat sich ein Gesellschafter - wenn auch nur als Minderheitsgesellschafter - in zwischen der GmbH und Dritte bestehende laufende Geschäftsbeziehungen hineingedrängt, indem er diese Geschäftsbeziehungen (für Folgegeschäfte) auf sich selbst oder eine unter seinem beherrschenden Einfluß stehende Konkurrenzgesellschaft überleitet, und damit besondere Handlungsmöglichkeiten ausgenützt, die ihm, wenngleich nicht allein aufgrund seiner Gesellschafterstellung, bekannt geworden sind, ist sein Vorgehen treuwidrig.« Einordnung: Treuwidriges Überleiten von Geschäftsbeziehungen durch einen Gesellschafter; Treuepflicht des Gesellschafters, nicht § 24, nicht modelliert.

## Spannungen

### Widerspruch wirkt auch bei Gefahr im Verzug
**Art:** Einschränkung

**Wortlaut:** § 21 Abs 1 GmbHG: „Sind mehrere Geschäftsführer vorhanden, so darf, wenn im Gesellschaftsvertrage nicht etwas anderes bestimmt ist, keiner allein die zur Geschäftsführung gehörenden Handlungen vornehmen, es sei denn, daß Gefahr im Verzug ist.“ (`NOR12023008`)

**Rechtsprechung:** OGH RS0060040, Entscheidungen von 1953 bis 1965: »Das Widerspruchsrecht eines von mehreren zur kollektiven Geschäftsführung berufenen Geschäftsführern bleibt auch bei Gefahr im Verzug wirksam.«

**Modell:** `alleinHandelnWortlaut21` folgt dem Wortlaut (bei Gefahr im Verzug `besteht`), `alleinHandeln21` gibt bei Widerspruch eines anderen Geschäftsführers `ausgeschlossen` (`alleinHandeln21_rechtsprechung`); ohne Widerspruch rechnen beide gleich (`alleinHandeln21_ohne_widerspruch`, für alle Eingaben).

### Verweigerte Einsicht rechtfertigt die Anfechtung
**Art:** Ergänzung

**Wortlaut:** § 22 Abs 2 Satz 2 GmbHG: „Er kann innerhalb von vierzehn Tagen vor der zur Prüfung des Jahresabschlusses berufenen Versammlung der Gesellschafter oder vor Ablauf der für die schriftliche Abstimmung festgesetzten Frist in die Bücher und Schriften der Gesellschaft Einsicht nehmen.“ (`NOR12039464`)

**Rechtsprechung:** OGH RS0142784, Entscheidung von 2026: »Die Verweigerung der Einsicht nach § 22 Abs 2 GmbHG rechtfertigt die erfolgreiche Anfechtung des Beschlusses über die Feststellung des Jahresabschlusses (vgl § 35 Abs 1 Z 1 GmbHG).«

**Modell:** `feststellungsbeschlussAnfechtbar22` mit der Sicht nach dem Wortlaut (‚nicht geregelt‘) und nach der Rechtsprechung (`besteht`, wenn die Einsicht im Fenster verweigert wird); `anfechtung22_wortlaut_und_rechtsprechung` zeigt den Unterschied. Die Anfechtung selbst (§ 41) rechnet das Modul nicht.

### Unterlassungsanspruch neben den Rechten des § 24 Abs 3
**Art:** Ergänzung

**Wortlaut:** § 24 Abs 3 Satz 2 GmbHG: „Die Gesellschaft kann überdies Schadenersatz fordern oder statt dessen verlangen, daß die für Rechnung des Geschäftsführers gemachten Geschäfte als für ihre Rechnung geschlossen angesehen werden.“ (`NOR12023011`)

**Rechtsprechung:** OGH RS0088259, Entscheidungen von 1995 bis 2019: »Zu den Ansprüchen nach § 24 Abs 3 GmbHG gehört auch der Anspruch auf Unterlassung der dem Wettbewerbsverbot widersprechenden geschäftlichen Tätigkeit.« Dazu OGH RS0088260, Entscheidungen von 1995 bis 2010: »Auch für die Klage auf künftige Unterlassung gilt die kurze Verjährungsfrist des § 24 Abs 4 GmbHG, weil der für sie maßgebende Grund - nämlich das Interesse an rascher Klärung der Rechtslage - auch hier zutrifft.«

**Modell:** `anspruchPasst24` und `fristGilt24` mit zwei Sichten; nach dem Wortlaut ist die Unterlassung kein Recht des Abs 3 und Abs 4 sagt über sie nichts, nach der Rechtsprechung besteht sie und unterliegt der Frist (`unterlassung24_wortlaut_und_rechtsprechung`). Für alle übrigen Ansprüche hängt das Ergebnis nicht von der Sicht ab (`anspruch24_nur_unterlassung_strittig`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Einsichtsfenster (§ 22 Abs 2 Satz 2):** Ob ‚innerhalb von vierzehn Tagen vor‘ den Tag der Versammlung einschließt, sagt der Text nicht (`einsichtsrecht22` am Tag selbst `offen`); fällt der rechnerische Beginn auf einen Sonntag oder Feiertag, ist offen, ob das Recht schon am vorangehenden Werktag beginnt (`einsicht22_feiertag`).
* **‚ohne Verzug‘ und ‚unverzüglich‘ (§ 22 Abs 2 Satz 1, Abs 3):** keine Zahl von Tagen; Wertung in `zusendungRechtzeitig22`.
* **Widerruf einer im Gesellschaftsvertrag ausgesprochenen Einwilligung (§ 24 Abs 2 Satz 1 und 3):** ‚jederzeit widerruflich‘ sagt nicht, ob der Widerruf ohne Änderung des Vertrags wirkt (`einwilligung24`: `offen`).
* **Mehrere Ansprüche (§ 24 Abs 3 Satz 2 und 3):** Schadenersatz ‚oder statt dessen‘ Eintritt schließen einander aus; ob Schadenersatz neben Herausgabe oder Abtretung der Vergütung tritt und ob diese beiden nebeneinander gehen, sagt der Text nicht (`nebeneinander24`: `offen`).
* **Rahmen der Frist (§ 24 Abs 4):** Ob ein Ende auf einem Samstag, Sonntag oder Feiertag verschoben wird, sagt der Text nicht (`frist24_feiertag`, `frist24_fuenf_jahre`).
* **Einziger Geschäftsführer ohne Aufsichtsrat (§ 24 Abs 4):** Es gibt keine ‚übrigen Geschäftsführer‘; die drei Monate beginnen nicht, es gilt nur die Frist von fünf Jahren (`kenntnis24_beispiele`).
* **Ende der fünf Jahre (§ 24a):** Ob die Pflicht mit dem Beginn oder dem Ablauf des Jahrestags endet, sagt der Text nicht (`auskunft24a_grenze`: am Jahrestag `offen`).

## Befunde

Das Modul `Pflichten21` bildet §§ 21 bis 24a in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Geschäftsführung (`alleinHandeln21_beispiele`, `alleinHandeln21_rechtsprechung`, `alleinHandeln21_ohne_widerspruch`, `unterbleiben21_beispiele`):** Bei mehreren Geschäftsführern kein Alleinhandeln ohne Gefahr im Verzug oder abweichenden Vertrag; bei Einzelgeschäftsführung muss die Handlung nach Widerspruch unterbleiben.
* **Rechnungswesen, Abschriften, Einsicht (`pflichten22_beispiele`, `beschraenkung22_art_unerheblich`, `einsicht22_werktag`, `einsicht22_feiertag`, `anfechtung22_wortlaut_und_rechtsprechung`):** Pflichten nach Abs 1 bis 3; eine Beschränkung der Einsicht ist ohne Pflicht zum Aufsichtsrat für jede Art unzulässig; das Fenster von vierzehn Tagen mit einem Beginn auf Mariä Empfängnis.
* **Große Gesellschaften (`ruecklagen23_wie_ugb`, `ruecklagen23_beispiele`, `bauvereinigung23_grenzen`):** § 23 rechnet die gebundenen Rücklagen über `UGB.EigenkapitalGuV`; für § 229 Abs 4 UGB fügt er für die GmbH nichts hinzu (für alle Größenklassen), weil Abs 4 die große GmbH schon nennt. § 260 AktG ist mit den Grenzen der Paragraphengruppen gerechnet.
* **Wettbewerbsverbot (`einwilligung24_beispiele`, `verstoss24_beispiele`, `einwilligung24_schliesst_aus`, `anspruch24_beispiele`, `widerruf24_wichtiger_grund`):** Einwilligung nach Abs 2 (Vertrag, Kenntnis bei Bestellung, Widerruf), Verstoß nur im Amt, Ansprüche je nach eigener oder fremder Rechnung, Verstoß als wichtiger Grund nach `Geschaeftsfuehrer15.widerrufZulaessig16`.
* **Frist (`kenntnis24_beispiele`, `frist24_werktag`, `frist24_feiertag`, `frist24_fuenf_jahre`, `frist24_karfreitag`, `frist24_unmoeglich`):** Drei Monate ab Kenntnis sämtlicher, jedenfalls fünf Jahre ab Entstehen; Ende auf Mariä Empfängnis und auf einem Sonntag (beide Rahmen verschieben), auf einem Samstag und am Karfreitag (`offen`); Kenntnis oder Geltendmachung vor dem Entstehen ist eine unmögliche Eingabe (`none`; für die Kenntnis für alle Eingaben bewiesen).
* **Auskunft (`auskunft24a_grenze`, `auskunft24a_schaltjahr`):** Fünf Jahre ab Beendigung, am Jahrestag offen; 29. Februar.
* **Abgleich:** Kein älteres Modul bildet §§ 21 bis 24a ab (Suche nach den Paragraphen in `AustrianLawLean`); `GmbHG.Organe` erfasst § 25, nicht diese Paragraphen.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Anspruch gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist notwendige Bedingung (`notwendigeBedingung`).
* Zählweise: Der Beginn des Einsichtsrechts ist der Tag vierzehn Tage vor dem Termin (zurückberechnet mit `Fristfunktion.rueckwaerts`); die drei Monate des § 24 Abs 4 enden am gleichnamigen Tag (`Datum.plusMonate`, Klemmregel zum Monatsende), die fünf Jahre (§ 24 Abs 4, § 24a) am gleichen Tag des Jahres (`Datum.plusJahre`, 29. Februar wird 28. Februar).
* § 24 Abs 4 rechnet die Rahmen `Regel.abgb903` und `Regel.art5` (wie die Verjährung nach § 25 Abs 6) und gibt dazwischen `offen`; § 24a ist bloßer Zeitablauf ohne Verschiebung.
* Kenntnis ist positives Wissen (RS0060121) und als Tag pro Person Eingabe; ‚sämtliche‘ heißt der späteste Tag der Kenntnis.
* Gefahr im Verzug, Anforderungen an Rechnungswesen und Kontrollsystem, ‚ohne Verzug‘, Einwilligung, gleicher Geschäftszweig, wichtiger Grund und Zumutbarkeit sind je eine Wertung ohne Voreinstellung; die Größenklasse ist Eingabe (`UGB.Rechnungslegung.klasse` bestimmt sie).

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, Verzeichnis `~/scratch/mut/gmbhg/Pflichten21`): 166 Mutanten, 132 gültig, 128 getötet, 4 überlebt, 34 ungültig (Fehler in einer Definition). Zwei Überlebende eines früheren Laufs (in `widerrufNach16BeiVerstoss24` der Zweig für einen nicht feststehenden Verstoß, in `erloeschensfristNach24` vertauschte Grenzen) töten jetzt `widerruf24_wichtiger_grund` und `frist24_karfreitag`.

* **Überlebende (4), alle gleichwertig:** In `verstoss24` und `widerrufNach16BeiVerstoss24` sind die Argumente von `Wertung.und` bzw. `Wertung.oder` vertauscht (kommutativ). In `bauvereinigungUgb23` steht `≤ 274` statt `≤ 273` in der Gruppe, die nicht gilt; § 274 fängt schon der Zweig davor (`besteht`), der Mutant erreicht ihn nie. In `kenntnisSaemtlicher24` steht `<` statt `≤`: Bei gleichem Tag ist das Ergebnis dasselbe.
* **Sätze ohne brechenden Mutanten (2 von 27):** `beschraenkung22_art_unerheblich` dokumentiert einen wirkungslosen Parameter (Art der Beschränkung); `anspruch24_nur_unterlassung_strittig` ist ein Allsatz, die Mutanten von `anspruch24` und `anspruchPasst24` brechen `anspruch24_beispiele`.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `widerrufOhneEntschaedigung24` (offener Verstoß `besteht`; feststehender `offen`), `nebeneinander24` (Schadenersatz und Eintritt `offen`; Herausgabe und Abtretung ‚nicht geregelt‘), `rechtzeitig24` (ein Tag verschoben; immer `ja`): alle sechs Handmutanten getötet (`anspruch24_beispiele`, `frist24_werktag`).
* **Definitionen ohne Killer:** keine.
* **Nachlauf nach dem Review (19. Dezember 2026, `-j 2`, `--def erloeschensfrist24 --def rechtzeitig24`, Verzeichnis `~/scratch/mut/gmbhg/p2review`):** 13 Mutanten, 6 gültig, 5 getötet, 1 überlebt, 7 ungültig. Der Überlebende (`≤` statt `<` bei der Geltendmachung vor dem Entstehen in `rechtzeitig24`) ist nicht gleichwertig; die ergänzte Zeile von `frist24_feiertag` (Geltendmachung am Tag des Entstehens) tötet ihn, als Handmutant geprüft.

## Nicht modelliert

Nicht abgebildet sind der allgemeine Informationsanspruch des Gesellschafters mit Verfahren, Grenzen und verbundenen Unternehmen (RS0060098, RS0060051, RS0105318, RS0105319, RS0133337, RS0107752, RS0111743, RS0005796), die Überwachungspflicht bei Geschäftsverteilung und die Verantwortlichkeit (RS0023825, RS0023840; § 25), Auftragsrecht und Wissenszurechnung (RS0019588, RS0059970), die Ressortverteilung als Vollmacht (RS0059882), die Einberufung (RS0060045 zweiter Satz, RS0059965), die Treuepflicht des Gesellschafters (RS0111527) und die Unternehmensbewertung (RS0010087, RS0010086, RS0019511). Bei § 23 rechnet das Modul die Pflicht zu gebundenen Rücklagen, die gebundene Kapitalrücklage, die Mindestzuweisung und die Auflösung über `UGB.EigenkapitalGuV`; den gesonderten Ausweis (§ 229 Abs 5 Satz 2 UGB) und die Verwendung neben freien Rücklagen (§ 229 Abs 7 Satz 2 UGB) rechnet es nicht eigens; sie sind in `UGB.EigenkapitalGuV` modelliert. Von § 260 AktG rechnet es nur, welche Paragraphen des UGB gelten oder nicht gelten; deren Inhalt (Rechnungslegung gemeinnütziger Bauvereinigungen) nicht. Den Widerruf nach § 24 Abs 3 Satz 1 verbindet das Modul nur über den wichtigen Grund mit § 16; Entschädigungsansprüche aus dem Anstellungsvertrag sind nicht modelliert.

Alle Stellen der §§ 21 bis 24a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 22, 23, 24, 24a GmbHG, § 260 AktG, OGH RS0060040, RS0142784, RS0088259, RS0088260, RS0059674 | `alleinHandeln21_rechtsprechung`, `einsicht22_feiertag`, `anfechtung22_wortlaut_und_rechtsprechung`, `ruecklagen23_wie_ugb`, `bauvereinigung23_grenzen`, `einwilligung24_schliesst_aus`, `anspruch24_nur_unterlassung_strittig`, `frist24_feiertag`, `frist24_unmoeglich`, `auskunft24a_grenze`

namespace AustrianLawLean.GmbHG.Pflichten21

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel Fristfunktion kalender2026 argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage)

/-! ## Geschäftsführung durch mehrere Geschäftsführer (§ 21) -/

/-- **§ 21 Abs 1 nach dem Wortlaut:** Sind mehrere Geschäftsführer vorhanden, darf keiner allein die zur Geschäftsführung gehörenden Handlungen vornehmen, wenn der Gesellschaftsvertrag nicht anderes bestimmt, es sei denn, es ist Gefahr im Verzug. Bei weniger als zwei Geschäftsführern oder abweichendem Vertrag regelt Abs 1 nichts (‚nicht geregelt‘). Sonst: Gefahr im Verzug `ja` – das Alleinhandeln `besteht` (darf); `nein` – `ausgeschlossen`; `offen` – `offen`. Die Vertretung nach außen betrifft § 21 nicht (OGH RS0060040: »§ 21 GmbHG betrifft nicht die Vertretung der GmbH.«; dazu `Vertretung18.wirksamVertreten18`).
    * @key 10001720/p21/abs1 -/
def alleinHandelnWortlaut21 (anzahlGeschaeftsfuehrer : Nat) (vertragBestimmtAnderes : Bool) (gefahrImVerzug : Wertung) : Ausgang :=
  if anzahlGeschaeftsfuehrer < 2 || vertragBestimmtAnderes then .nichtGeregelt
  else match gefahrImVerzug with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **§ 21 Abs 1 mit OGH RS0060040:** »Das Widerspruchsrecht eines von mehreren zur kollektiven Geschäftsführung berufenen Geschäftsführern bleibt auch bei Gefahr im Verzug wirksam.« Wo Abs 1 greift (mehrere Geschäftsführer, Vertrag bestimmt nichts anderes) und ein anderer Geschäftsführer widerspricht, ist das Alleinhandeln `ausgeschlossen`, auch bei Gefahr im Verzug; sonst wie der Wortlaut.
    * @key 10001720/p21/abs1 -/
def alleinHandeln21 (anzahlGeschaeftsfuehrer : Nat) (vertragBestimmtAnderes : Bool) (gefahrImVerzug : Wertung) (widerspruchEinesAnderen : Bool) : Ausgang :=
  match alleinHandelnWortlaut21 anzahlGeschaeftsfuehrer vertragBestimmtAnderes gefahrImVerzug with
  | .nichtGeregelt => .nichtGeregelt
  | x => if widerspruchEinesAnderen then .ausgeschlossen else x

/-- **§ 21 Abs 2:** Ist nach dem Gesellschaftsvertrag jeder Geschäftsführer für sich allein zur Geschäftsführung berufen und erhebt einer gegen die Vornahme einer Handlung Widerspruch, muss sie unterbleiben, es sei denn, der Vertrag bestimmt anderes: `besteht` (Pflicht zum Unterbleiben) bei Einzelgeschäftsführung, Widerspruch und ohne abweichende Bestimmung; sonst ‚nicht geregelt‘.
    * @key 10001720/p21/abs2 -/
def mussUnterbleiben21 (jederAlleinBerufen widerspruchErhoben vertragBestimmtAnderes : Bool) : Ausgang :=
  if jederAlleinBerufen && widerspruchErhoben && !vertragBestimmtAnderes then .besteht else .nichtGeregelt

/-! ## Rechnungswesen, Abschriften und Einsicht (§ 22) -/

/-- **§ 22 Abs 1:** Die Geschäftsführer haben dafür zu sorgen, dass ein Rechnungswesen und ein internes Kontrollsystem geführt werden, die den Anforderungen des Unternehmens entsprechen: Ist die Pflicht erfüllt? Fehlt eines der beiden, `nein`; sonst die Wertung, ob beide den Anforderungen entsprechen (Maßstab etwa OGH RS0133798 zum Ziel eines internen Kontrollsystems). Die Pflicht trifft jeden Geschäftsführer; eine Geschäftsverteilung befreit nicht (OGH RS0023825), das Modell hat dafür keinen Parameter.
    * @key 10001720/p22/abs1 -/
def rechnungswesenPflichtErfuellt22 (rechnungswesenGefuehrt kontrollsystemGefuehrt : Bool) (entsprichtDenAnforderungen : Wertung) : Wertung :=
  if rechnungswesenGefuehrt && kontrollsystemGefuehrt then entsprichtDenAnforderungen else .nein

/-- Unterlagen, die jedem Gesellschafter zuzusenden sind (§ 22 Abs 2 Satz 1 und Abs 3). -/
inductive Unterlage22 where
  /-- Jahresabschluss samt Lagebericht (Abs 2 Satz 1). -/
  | jahresabschlussSamtLagebericht
  /-- Konzernabschluss samt Konzernlagebericht (Abs 2 Satz 1). -/
  | konzernabschlussSamtKonzernlagebericht
  /-- Lagebericht (Abs 3). -/
  | lagebericht
  /-- Vorschlag der Geschäftsführer für die Gewinnverteilung (Abs 3). -/
  | vorschlagFuerDieGewinnverteilung
  /-- Prüfungsbericht (Abs 3). -/
  | pruefungsbericht
  /-- Konzernprüfungsbericht (Abs 3). -/
  | konzernpruefungsbericht
  deriving DecidableEq, Repr

/-- **§ 22 Abs 2 Satz 1 und Abs 3:** Ist die Unterlage jedem Gesellschafter zuzusenden?
    * Abs 2 Satz 1: Abschriften des Jahresabschlusses samt Lagebericht und des Konzernabschlusses samt Konzernlagebericht ohne Verzug nach Aufstellung: `besteht`, wenn der Abschluss aufgestellt ist; vorher ‚nicht geregelt‘.
    * Abs 3: Ist das Einsichtsrecht nach Abs 2 ausgeschlossen, die Frist verkürzt oder sonst beschränkt, sind Lagebericht, Vorschlag für die Gewinnverteilung, Prüfungsbericht und Konzernprüfungsbericht unverzüglich zuzusenden: `besteht` bei beschränktem Einsichtsrecht, sonst ‚nicht geregelt‘.
    * @key 10001720/p22/abs2/satz1
    * @key 10001720/p22/abs3 -/
def zusendungspflicht22 (u : Unterlage22) (abschlussAufgestellt einsichtsrechtBeschraenkt : Bool) : Ausgang :=
  match u with
  | .jahresabschlussSamtLagebericht | .konzernabschlussSamtKonzernlagebericht =>
    if abschlussAufgestellt then .besteht else .nichtGeregelt
  | _ => if einsichtsrechtBeschraenkt then .besteht else .nichtGeregelt

/-- **§ 22 Abs 2 Satz 1 und Abs 3 (Zeit):** Ist die Zusendung rechtzeitig? ‚ohne Verzug‘ (Abs 2) und ‚unverzüglich‘ (Abs 3) nennen keine Zahl von Tagen: nicht zugesandt `nein`, sonst die Wertung, ob ohne Verzug.
    * @key 10001720/p22/abs2/satz1
    * @key 10001720/p22/abs3 -/
def zusendungRechtzeitig22 (zugesandt : Bool) (ohneVerzug : Wertung) : Wertung :=
  if zugesandt then ohneVerzug else .nein

/-- **§ 22 Abs 2 Satz 2 (Beginn des Einsichtsrechts):** Der Gesellschafter kann innerhalb von vierzehn Tagen vor der Versammlung zur Prüfung des Jahresabschlusses (oder vor Ablauf der Frist für die schriftliche Abstimmung, `termin`) Einsicht nehmen. Der rechnerische Beginn ist der Tag vierzehn Tage vor dem Termin (Annahme zur Zählweise). Fällt er auf einen Sonntag oder Feiertag, sagt der Text nicht, ob das Recht schon am vorangehenden Werktag beginnt: Das Modell rechnet die zurückberechnete Frist mit `Fristfunktion.rueckwaerts` (Ende zwischen dem vorangehenden Werktag und dem rechnerischen Tag, offen dazwischen).
    * @key 10001720/p22/abs2/satz2 -/
def einsichtBeginn22 (k : Fristkalender) (termin : Tag) : Ende :=
  Fristfunktion.rueckwaerts.ende k (termin - 14)

/-- **§ 22 Abs 2 Satz 2:** Besteht das Einsichtsrecht am Tag `tag`? Ab dem rechnerischen Beginn bis zum Tag vor dem Termin `besteht` es; zwischen dem vorangehenden Werktag und dem rechnerischen Beginn `offen`; am Tag des Termins `offen` (ob ‚vor der Versammlung‘ den Tag der Versammlung einschließt, sagt der Text nicht); davor und danach regelt Satz 2 nichts (‚nicht geregelt‘: der allgemeine Informationsanspruch des Gesellschafters nach OGH RS0060098 bleibt unberührt, kein Umkehrschluss).
    * @key 10001720/p22/abs2/satz2 -/
def einsichtsrecht22 (k : Fristkalender) (termin tag : Tag) : Ausgang :=
  let b := einsichtBeginn22 k termin
  if termin < tag then .nichtGeregelt
  else if tag = termin then .offen
  else if tag < b.frueh then .nichtGeregelt
  else if tag < b.spaet then .offen
  else .besteht

/-- **§ 22 Abs 2 Satz 2, Folge der verweigerten Einsicht (zwei Sichten):** Der Text nennt keine Folge (`nachRechtsprechung = false`: ‚nicht geregelt‘). Nach OGH RS0142784: »Die Verweigerung der Einsicht nach § 22 Abs 2 GmbHG rechtfertigt die erfolgreiche Anfechtung des Beschlusses über die Feststellung des Jahresabschlusses (vgl § 35 Abs 1 Z 1 GmbHG).« (`nachRechtsprechung = true`): Wird die Einsicht verweigert, während das Recht `besteht`, ist die Anfechtung gerechtfertigt (`besteht`); bei offenem Recht `offen`; sonst ‚nicht geregelt‘.
    * @key 10001720/p22/abs2/satz2 -/
def feststellungsbeschlussAnfechtbar22 (nachRechtsprechung : Bool) (einsichtsrecht : Ausgang) (einsichtVerweigert : Bool) : Ausgang :=
  if !nachRechtsprechung || !einsichtVerweigert then .nichtGeregelt
  else match einsichtsrecht with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- Wie der Gesellschaftsvertrag das Einsichtsrecht beschränkt (§ 22 Abs 2 Satz 3). -/
inductive Einsichtsbeschraenkung22 where
  /-- Das Einsichtsrecht steht den Gesellschaftern nicht zu. -/
  | ausgeschlossen
  /-- Es ist innerhalb einer kürzeren Frist auszuüben. -/
  | kuerzereFrist
  /-- Es ist sonstigen Beschränkungen unterworfen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 22 Abs 2 Satz 3:** Eine Bestimmung, die das Einsichtsrecht ausschließt, die Frist verkürzt oder es sonst beschränkt, darf in den Gesellschaftsvertrag ‚nur aufgenommen werden, wenn ein Aufsichtsrat zu bestellen ist‘: notwendige Bedingung, für jede der drei Arten (`beschraenkung22_art_unerheblich`). Ohne Aufsichtsratspflicht `ausgeschlossen`; mit ihr folgt aus Satz 3 allein nichts (‚nicht geregelt‘).
    * @key 10001720/p22/abs2/satz3 -/
def beschraenkungZulaessig22 (_art : Einsichtsbeschraenkung22) (aufsichtsratZuBestellen : Bool) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool aufsichtsratZuBestellen)

/-! ## Große Gesellschaften (§ 23) -/

/-- **§ 23 mit § 229 Abs 4 UGB:** Auf große Gesellschaften (§ 221 UGB) ist § 229 Abs 4 bis 7 UGB sinngemäß anzuwenden: gebundene Rücklagen (`UGB.EigenkapitalGuV.gebundeneRuecklagenPflicht` für die GmbH). Für nicht große Gesellschaften sagt § 23 nichts (‚nicht geregelt‘). Die Größenklasse ist Eingabe (`UGB.Rechnungslegung.klasse` bestimmt sie aus den Merkmalen des § 221 UGB).
    * @key 10001720/p23/t1 -/
def gebundeneRuecklagen23 (k : Klasse) : Regelungslage :=
  if k = .gross then UGB.EigenkapitalGuV.gebundeneRuecklagenPflicht .gmbh k else .nichtGeregelt

/-- **§ 23 mit § 229 Abs 5 Satz 1 UGB:** Welche Beträge sind in die gebundene Kapitalrücklage einer großen Gesellschaft einzustellen? Die Zuordnung aus `UGB.EigenkapitalGuV.gebundeneKapitalruecklage` (Abs 2 Z 1 bis 4: `besteht`; Z 5 und andere: ‚nicht geregelt‘); für nicht große Gesellschaften ‚nicht geregelt‘.
    * @key 10001720/p23/t1 -/
def gebundeneKapitalruecklage23 (k : Klasse) (z : UGB.EigenkapitalGuV.Zufluss) : Regelungslage :=
  if k = .gross then UGB.EigenkapitalGuV.gebundeneKapitalruecklage z else .nichtGeregelt

/-- **§ 23 mit § 229 Abs 6 UGB:** Mindestzuweisung zur gesetzlichen Rücklage in Cent (`UGB.EigenkapitalGuV.mindestzuweisung`) für eine große Gesellschaft; sonst `none` (§ 23 sagt nichts).
    * @key 10001720/p23/t1 -/
def mindestzuweisung23 (k : Klasse) (jahresueberschuss : Int) (verlustvortrag gebundeneRuecklagen nennkapital satzungPromille : Nat) : Option Nat :=
  if k = .gross then UGB.EigenkapitalGuV.mindestzuweisung .gmbh k jahresueberschuss verlustvortrag gebundeneRuecklagen nennkapital satzungPromille else none

/-- **§ 23 mit § 229 Abs 7 Satz 1 UGB:** Dürfen die gebundenen Rücklagen aufgelöst werden? Für eine große Gesellschaft die Wertung aus `UGB.EigenkapitalGuV.aufloesungZulaessig` (`nein` ohne auszugleichenden Bilanzverlust, sonst `offen`: notwendige Bedingung); sonst `none`.
    * @key 10001720/p23/t1 -/
def aufloesungZulaessig23 (k : Klasse) (bilanzverlustOhneAufloesung : Int) : Option Wertung :=
  if k = .gross then some (UGB.EigenkapitalGuV.aufloesungZulaessig bilanzverlustOhneAufloesung) else none

/-- **§ 23 mit § 260 AktG (sinngemäß):** § 260 AktG ordnet für gemeinnützige Bauvereinigungen an, dass die §§ 201 bis 211, 260, 274 und 275 UGB sinngemäß gelten und die §§ 268 bis 273 und 276 UGB nicht gelten. Für eine große Gesellschaft, die als gemeinnützige Bauvereinigung anerkannt ist: `besteht` (gilt) für die erste Gruppe, `ausgeschlossen` für die zweite, für andere Paragraphen ‚nicht geregelt‘; für andere Gesellschaften ‚nicht geregelt‘. Paragraphen mit Buchstaben (etwa § 206a) unterscheidet das Modell nicht (Eingabe ist die Nummer). Die Inhalte der genannten Paragraphen des UGB rechnet dieses Modul nicht.
    * @key 10001720/p23/t1 -/
def bauvereinigungUgb23 (k : Klasse) (gemeinnuetzigeBauvereinigung : Bool) (ugbParagraph : Nat) : Ausgang :=
  if k ≠ .gross then .nichtGeregelt
  else AktG.VerkehrsunternehmenBauvereinigungen259.bauvereinigungRegel260 gemeinnuetzigeBauvereinigung ugbParagraph

/-! ## Wettbewerbsverbot (§ 24) -/

/-- Die Tätigkeit des Geschäftsführers (§ 24 Abs 1). -/
inductive Taetigkeit24 where
  /-- Geschäft im Geschäftszweig der Gesellschaft für eigene Rechnung. -/
  | geschaeftFuerEigeneRechnung
  /-- Geschäft im Geschäftszweig der Gesellschaft für fremde Rechnung. -/
  | geschaeftFuerFremdeRechnung
  /-- Beteiligung als persönlich haftender Gesellschafter an einer Gesellschaft des gleichen Geschäftszweiges. -/
  | beteiligungAlsPersoenlichHaftender
  /-- Eine Stelle im Vorstand einer solchen Gesellschaft. -/
  | stelleImVorstand
  /-- Eine Stelle im Aufsichtsrat einer solchen Gesellschaft. -/
  | stelleImAufsichtsrat
  /-- Eine Stelle als Geschäftsführer einer solchen Gesellschaft. -/
  | stelleAlsGeschaeftsfuehrer
  /-- Eine andere Tätigkeit (etwa eine bloße Kapitalbeteiligung). -/
  | andere
  deriving DecidableEq, Repr

/-- Was zur Einwilligung der Gesellschaft feststeht (§ 24 Abs 1 und 2). Keine Voreinstellungen.
    * `erteilt`: ob die Gesellschaft (ausdrücklich oder schlüssig, OGH RS0049436) eingewilligt hat (Wertung);
    * `istGesellschafter`, `imGesellschaftsvertragAllgemein`: Abs 2 Satz 1;
    * `taetigkeitBeiBestellungBekannt`, `aufgabeAusdruecklichBedungen`: Abs 2 Satz 2;
    * `widerrufen`: Abs 2 Satz 3. -/
structure Einwilligung24 where
  erteilt : Wertung
  istGesellschafter : Bool
  imGesellschaftsvertragAllgemein : Bool
  taetigkeitBeiBestellungBekannt : Bool
  aufgabeAusdruecklichBedungen : Bool
  widerrufen : Bool
  deriving DecidableEq, Repr

/-- **§ 24 Abs 2:** Liegt die Einwilligung vor?
    * Satz 1: Für einen Gesellschafter-Geschäftsführer kann sie im Gesellschaftsvertrag allgemein ausgesprochen sein: `ja`.
    * Satz 2: Sie ist anzunehmen, wenn den übrigen Gesellschaftern bei seiner Bestellung die Tätigkeit bekannt war und deren Aufgabe nicht ausdrücklich bedungen wurde: `ja`.
    * Satz 3: Sie ist jederzeit widerruflich: nach dem Widerruf `nein`. Ob das auch für die im Gesellschaftsvertrag ausgesprochene Einwilligung gilt (ohne Änderung des Vertrags), sagt der Text nicht: dann `offen`.
    * Sonst die Wertung, ob die Gesellschaft eingewilligt hat.
    * @key 10001720/p24/abs2/satz1
    * @key 10001720/p24/abs2/satz2
    * @key 10001720/p24/abs2/satz3 -/
def einwilligung24 (e : Einwilligung24) : Wertung :=
  let vertraglich := e.istGesellschafter && e.imGesellschaftsvertragAllgemein
  let angenommen := e.istGesellschafter && e.taetigkeitBeiBestellungBekannt && !e.aufgabeAusdruecklichBedungen
  if e.widerrufen then (if vertraglich then .offen else .nein)
  else if vertraglich || angenommen then .ja
  else e.erteilt

/-- **§ 24 Abs 1:** Verstößt der Geschäftsführer gegen das Wettbewerbsverbot? Er darf ohne Einwilligung der Gesellschaft weder Geschäfte in deren Geschäftszweig für eigene oder fremde Rechnung machen noch sich bei einer Gesellschaft des gleichen Geschäftszweiges als persönlich haftender Gesellschafter beteiligen oder dort eine Stelle im Vorstand, Aufsichtsrat oder als Geschäftsführer bekleiden.
    * Nur für Geschäftsführer im Amt; für einen abberufenen sagt § 24 nichts (‚nicht geregelt‘; OGH RS0060115: »Der abberufene Geschäftsführer unterliegt - auch wenn er weiterhin Gesellschafter ist - keinem gesetzlichen Wettbewerbsverbot.«).
    * Andere Tätigkeiten: ‚nicht geregelt‘.
    * Mit Einwilligung (`ja`): Verstoß `ausgeschlossen`.
    * Sonst `besteht` der Verstoß, wenn der gleiche Geschäftszweig feststeht und die Einwilligung feststehend fehlt; ‚nicht geregelt‘, wenn feststeht, dass es nicht der gleiche Geschäftszweig ist; sonst `offen`. Der Geschäftszweig ist eine Wertung (wirtschaftliche Betrachtung, OGH RS0049423; auch die tatsächlich ausgeübte Tätigkeit, RS0088257).
    * @key 10001720/p24/abs1 -/
def verstoss24 (imAmt : Bool) (t : Taetigkeit24) (gleicherGeschaeftszweig einwilligung : Wertung) : Ausgang :=
  if !imAmt then .nichtGeregelt
  else match t with
    | .andere => .nichtGeregelt
    | _ =>
      if einwilligung = .ja then .ausgeschlossen
      else folgeWenn (Wertung.und gleicherGeschaeftszweig (Wertung.nicht einwilligung))

/-- **§ 24 Abs 3 Satz 1:** Die Bestellung eines Geschäftsführers, der das Verbot übertritt, kann ohne Verpflichtung zur Leistung einer Entschädigung widerrufen werden: `besteht` bei feststehendem Verstoß, `offen` bei offenem, sonst ‚nicht geregelt‘ (dann gelten § 16 und die Verträge).
    * @key 10001720/p24/abs3/satz1 -/
def widerrufOhneEntschaedigung24 (verstoss : Ausgang) : Ausgang :=
  match verstoss with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 24 Abs 1 erster Fall mit § 16 Abs 3 und OGH RS0059674:** »Ein Verstoß gegen das Wettbewerbsverbot nach § 24 Abs 1 erster Fall GmbHG stellt einen wichtigen Grund im Sinne des § 16 Abs 3 GmbHG zur Abberufung eines Geschäftsführers dar.« Ein Verstoß durch Geschäfte im Geschäftszweig (erster Fall) ist danach ein wichtiger Grund für den Widerruf nach `Geschaeftsfuehrer15.widerrufZulaessig16`; für die übrigen Fälle sagt der Rechtssatz nichts, dort zählt nur der sonst geltend gemachte wichtige Grund (Wertung).
    * @key 10001720/p24/abs1
    * @key 10001720/p24/abs3/satz1 -/
def widerrufNach16BeiVerstoss24 (vonKoerperschaftBestellt bestellungImVertrag aufWichtigeGruendeBeschraenkt : Bool)
    (t : Taetigkeit24) (verstoss : Ausgang) (sonstigerWichtigerGrund : Wertung) : Ausgang :=
  let ersterFall : Bool := t == .geschaeftFuerEigeneRechnung || t == .geschaeftFuerFremdeRechnung
  let ausVerstoss : Wertung :=
    if !ersterFall then .nein
    else match verstoss with
      | .besteht => .ja
      | .offen => .offen
      | _ => .nein
  Geschaeftsfuehrer15.widerrufZulaessig16 vonKoerperschaftBestellt bestellungImVertrag aufWichtigeGruendeBeschraenkt
    (Wertung.oder ausVerstoss sonstigerWichtigerGrund)

/-- Die Rechte der Gesellschaft nach § 24 Abs 3 (und der Unterlassungsanspruch nach OGH RS0088259). -/
inductive Anspruch24 where
  /-- Widerruf der Bestellung ohne Entschädigung (Abs 3 Satz 1). -/
  | widerrufOhneEntschaedigung
  /-- Schadenersatz (Abs 3 Satz 2). -/
  | schadenersatz
  /-- Eintritt: die für Rechnung des Geschäftsführers gemachten Geschäfte gelten als für Rechnung der Gesellschaft geschlossen (Abs 3 Satz 2). -/
  | eintritt
  /-- Herausgabe der für Geschäfte für fremde Rechnung bezogenen Vergütung (Abs 3 Satz 3). -/
  | herausgabeDerVerguetung
  /-- Abtretung des Anspruchs auf die Vergütung (Abs 3 Satz 3). -/
  | abtretungDesVerguetungsanspruchs
  /-- Unterlassung der verbotenen Tätigkeit (nicht im Text; OGH RS0088259). -/
  | unterlassung
  deriving DecidableEq, Repr

/-- **§ 24 Abs 3 (Art des Anspruchs):** Passt der Anspruch zur Tätigkeit? Widerruf und Schadenersatz für jede verbotene Tätigkeit; Eintritt nur für Geschäfte für eigene Rechnung (Satz 2: ‚für Rechnung des Geschäftsführers gemachten Geschäfte‘); Herausgabe und Abtretung der Vergütung nur für Geschäfte für fremde Rechnung (Satz 3). Unterlassung: nach dem Wortlaut nicht (`nachRechtsprechung = false`), nach OGH RS0088259 (»Zu den Ansprüchen nach § 24 Abs 3 GmbHG gehört auch der Anspruch auf Unterlassung der dem Wettbewerbsverbot widersprechenden geschäftlichen Tätigkeit.«) für jede verbotene Tätigkeit.
    * @key 10001720/p24/abs3/satz1
    * @key 10001720/p24/abs3/satz2
    * @key 10001720/p24/abs3/satz3 -/
def anspruchPasst24 (nachRechtsprechung : Bool) (t : Taetigkeit24) (a : Anspruch24) : Bool :=
  match a with
  | .widerrufOhneEntschaedigung | .schadenersatz => true
  | .eintritt => t == .geschaeftFuerEigeneRechnung
  | .herausgabeDerVerguetung | .abtretungDesVerguetungsanspruchs => t == .geschaeftFuerFremdeRechnung
  | .unterlassung => nachRechtsprechung

/-- **§ 24 Abs 3:** Hat die Gesellschaft den Anspruch? `besteht`, wenn der Verstoß feststeht und der Anspruch zur Tätigkeit passt (`anspruchPasst24`); `offen` bei offenem Verstoß; sonst ‚nicht geregelt‘. Die Frist des Abs 4 rechnet `erloeschensfrist24`.
    * @key 10001720/p24/abs3/satz1
    * @key 10001720/p24/abs3/satz2
    * @key 10001720/p24/abs3/satz3 -/
def anspruch24 (nachRechtsprechung : Bool) (verstoss : Ausgang) (t : Taetigkeit24) (a : Anspruch24) : Ausgang :=
  if !anspruchPasst24 nachRechtsprechung t a then .nichtGeregelt
  else match verstoss with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- **§ 24 Abs 3 Satz 2 und 3 (Wahl):** Können zwei Ansprüche nebeneinander geltend gemacht werden? Schadenersatz ‚oder statt dessen‘ Eintritt: nebeneinander `ausgeschlossen`. Ob Schadenersatz (‚überdies‘) neben Herausgabe oder Abtretung der Vergütung tritt und ob Herausgabe und Abtretung nebeneinander gehen (‚oder‘), sagt der Text nicht: `offen`. Der Widerruf (Satz 1) tritt ‚überdies‘ neben jeden Anspruch des Satzes 2 (‚nicht geregelt‘: keine Schranke). Ein Anspruch mit sich selbst und Paare mit der Unterlassung: ‚nicht geregelt‘.
    * @key 10001720/p24/abs3/satz2
    * @key 10001720/p24/abs3/satz3 -/
def nebeneinander24 (a b : Anspruch24) : Ausgang :=
  match a, b with
  | .schadenersatz, .eintritt | .eintritt, .schadenersatz => .ausgeschlossen
  | .schadenersatz, .herausgabeDerVerguetung | .herausgabeDerVerguetung, .schadenersatz => .offen
  | .schadenersatz, .abtretungDesVerguetungsanspruchs | .abtretungDesVerguetungsanspruchs, .schadenersatz => .offen
  | .herausgabeDerVerguetung, .abtretungDesVerguetungsanspruchs | .abtretungDesVerguetungsanspruchs, .herausgabeDerVerguetung => .offen
  | _, _ => .nichtGeregelt

/-- **§ 24 Abs 4 (sämtliche Mitglieder):** Der Tag, an dem sämtliche Personen der Liste Kenntnis erlangt haben: der späteste Tag; hat einer noch keine Kenntnis (`none`) oder ist die Liste leer, `none` (die drei Monate beginnen nicht; es gilt nur die Frist von fünf Jahren). Kenntnis ist positives Wissen (OGH RS0060121: »Für den Lauf der Frist ist positives Wissen erforderlich, während bloßes Wissenmüssen oder bloße Vermutungen nicht genügen.«; Annahme der Eingabe).
    * @key 10001720/p24/abs4 -/
def kenntnisSaemtlicher24 : List (Option Datum) → Option Datum
  | [] => none
  | [t] => t
  | t :: rest =>
    match t, kenntnisSaemtlicher24 rest with
    | some d, some e => some (if d.toTag ≤ e.toTag then e else d)
    | _, _ => none

/-- **§ 24 Abs 4 (wessen Kenntnis):** sämtliche Mitglieder des Aufsichtsrats; wenn kein Aufsichtsrat besteht, die übrigen Geschäftsführer.
    * @key 10001720/p24/abs4 -/
def massgeblicheKenntnis24 (aufsichtsratBesteht : Bool) (mitgliederDesAufsichtsrats uebrigeGeschaeftsfuehrer : List (Option Datum)) : Option Datum :=
  if aufsichtsratBesteht then kenntnisSaemtlicher24 mitgliederDesAufsichtsrats else kenntnisSaemtlicher24 uebrigeGeschaeftsfuehrer

/-- **§ 24 Abs 4 (ein Rahmen):** Das Ende der Frist, in der die Rechte erlöschen, nach dem Rahmen `r` der Verschiebung: drei Monate ab dem Tag der Kenntnis (`Datum.plusMonate`, Klemmregel), jedenfalls aber fünf Jahre ab dem Entstehen (`Datum.plusJahre`); maßgeblich ist das frühere Ende. Ohne Kenntnis nur die fünf Jahre.
    * @key 10001720/p24/abs4 -/
def erloeschensfristNach24 (r : Regel) (k : Fristkalender) (entstehen : Datum) (kenntnis : Option Datum) : Ende :=
  let fuenf := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate r k entstehen (fun d => Datum.plusJahre d 5)
  match kenntnis with
  | none => fuenf
  | some d =>
    let drei := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate r k d (fun x => Datum.plusMonate x 3)
    Ende.aus (min drei.frueh fuenf.frueh) (min drei.spaet fuenf.spaet)

/-- **§ 24 Abs 4 (offene Lesart des Rahmens):** Ob ein Ende auf einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt der Text nicht. RS0088260 nennt die Frist eine ‚kurze Verjährungsfrist‘; für Verjährungsfristen dehnt OGH RS0017550 § 903 Satz 3 ABGB aus (Sonntag und Feiertag verschieben), ob auch ein Samstag verschiebt (Art 5 EuFrÜb), entscheidet kein gelesener Rechtssatz. Das Modell rechnet deshalb wie bei den fünf Jahren des § 25 Abs 6 (`Haftung25.fuenfJahreAb25`) die Rahmen `Regel.abgb903` und `Regel.art5` und gibt dazwischen `offen`. Eine Kenntnis vor dem Entstehen ist eine unmögliche Eingabe (die Kenntnis betrifft die begründende Tatsache): `none`.
    * @key 10001720/p24/abs4 -/
def erloeschensfrist24 (k : Fristkalender) (entstehen : Datum) (kenntnis : Option Datum) : Option Ende :=
  let unmoeglich : Bool :=
    match kenntnis with
    | some d => decide (d.toTag < entstehen.toTag)
    | none => false
  if unmoeglich then none
  else
    let a := erloeschensfristNach24 .abgb903 k entstehen kenntnis
    let b := erloeschensfristNach24 .art5 k entstehen kenntnis
    some (Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet))

/-- **§ 24 Abs 4:** Ist die Geltendmachung am Tag `tag` rechtzeitig (noch nicht erloschen)? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, dazwischen `offen`; `none` bei unmöglicher Eingabe (Kenntnis oder Geltendmachung vor dem Entstehen; dieselbe Linie wie für die Klage vor dem Beginn in §§ 25, 26, 30f und 33). Die Frist gilt für die ‚vorstehend bezeichneten Rechte‘; den Unterlassungsanspruch erfasst sie nach OGH RS0088260 ebenso (»Auch für die Klage auf künftige Unterlassung gilt die kurze Verjährungsfrist des § 24 Abs 4 GmbHG«; `fristGilt24`).
    * @key 10001720/p24/abs4 -/
def rechtzeitig24 (k : Fristkalender) (entstehen : Datum) (kenntnis : Option Datum) (tag : Datum) : Option Wertung :=
  if tag.toTag < entstehen.toTag then none
  else (erloeschensfrist24 k entstehen kenntnis).map (fun e => e.rechtzeitig tag.toTag)

/-- **§ 24 Abs 4 (welche Rechte):** Gilt die Frist für den Anspruch? Für die Rechte des Abs 3 ja; für die Unterlassung nur nach der Rechtsprechung (RS0088260), nach dem Wortlaut ist sie kein ‚vorstehend bezeichnetes Recht‘ (`none`: der Wortlaut sagt nichts).
    * @key 10001720/p24/abs4 -/
def fristGilt24 (nachRechtsprechung : Bool) (a : Anspruch24) : Option Bool :=
  match a with
  | .unterlassung => if nachRechtsprechung then some true else none
  | _ => some true

/-! ## Auskunftspflicht nach dem Ausscheiden (§ 24a) -/

/-- **§ 24a:** Geschäftsführer sind der Gesellschaft gegenüber für die Dauer von fünf Jahren nach Beendigung ihrer Organstellung verpflichtet, im Rahmen des Zumutbaren Auskunft über die Geschäfte und Vermögenswerte der Gesellschaft zu geben.
    * Organstellung nicht beendet (`none`) oder Stichtag vor der Beendigung: ‚nicht geregelt‘ (§ 24a betrifft die Zeit danach).
    * Ab dem Tag der Beendigung bis vor den Tag fünf Jahre danach (`Datum.plusJahre`, Annahme zur Zählweise): `besteht`, soweit zumutbar (Wertung; feststehend nicht zumutbar: ‚nicht geregelt‘).
    * Am Tag fünf Jahre nach der Beendigung: `offen` (ob die Dauer mit dem Beginn oder dem Ablauf dieses Tages endet, sagt der Text nicht; bloßer Zeitablauf, keine Verschiebung auf einen Werktag); danach ‚nicht geregelt‘.
    * @key 10001720/p24a/t1 -/
def auskunftspflicht24a (beendigung : Option Datum) (stichtag : Datum) (zumutbar : Wertung) : Ausgang :=
  match beendigung with
  | none => .nichtGeregelt
  | some b =>
    let ende := (Datum.plusJahre b 5).toTag
    let pflicht := folgeWenn zumutbar
    if stichtag.toTag < b.toTag then .nichtGeregelt
    else if stichtag.toTag < ende then pflicht
    else if stichtag.toTag = ende then (if pflicht = .besteht then .offen else pflicht)
    else .nichtGeregelt

/-! ## Sätze zu § 21 -/

/-- § 21 Abs 1: Grenze an der Zahl der Geschäftsführer (einer: nicht geregelt, zwei: Abs 1 greift), Gefahr im Verzug, abweichender Vertrag. -/
theorem alleinHandeln21_beispiele :
    alleinHandelnWortlaut21 1 false .nein = .nichtGeregelt ∧
    alleinHandelnWortlaut21 2 false .nein = .ausgeschlossen ∧
    alleinHandelnWortlaut21 2 false .ja = .besteht ∧
    alleinHandelnWortlaut21 2 false .offen = .offen ∧
    alleinHandelnWortlaut21 3 true .nein = .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung (§ 21 Abs 1, RS0060040):** Bei Gefahr im Verzug darf nach dem Wortlaut einer allein handeln; widerspricht ein anderer Geschäftsführer, ist es nach der Rechtsprechung ausgeschlossen. Ohne Widerspruch rechnen beide gleich (für alle Eingaben: `alleinHandeln21_ohne_widerspruch`). -/
theorem alleinHandeln21_rechtsprechung :
    alleinHandelnWortlaut21 2 false .ja = .besteht ∧
    alleinHandeln21 2 false .ja true = .ausgeschlossen ∧
    alleinHandeln21 2 false .offen true = .ausgeschlossen ∧
    alleinHandeln21 2 true .ja true = .nichtGeregelt ∧
    alleinHandeln21 1 false .ja true = .nichtGeregelt := by decide

/-- **Satz (ohne Widerspruch wie der Wortlaut):** für alle Eingaben. -/
theorem alleinHandeln21_ohne_widerspruch (n : Nat) (v : Bool) (g : Wertung) :
    alleinHandeln21 n v g false = alleinHandelnWortlaut21 n v g := by
  unfold alleinHandeln21
  split <;> simp_all

/-- § 21 Abs 2: Widerspruch bei Einzelgeschäftsführung. -/
theorem unterbleiben21_beispiele :
    mussUnterbleiben21 true true false = .besteht ∧
    mussUnterbleiben21 true true true = .nichtGeregelt ∧
    mussUnterbleiben21 true false false = .nichtGeregelt ∧
    mussUnterbleiben21 false true false = .nichtGeregelt := by decide

/-! ## Sätze zu § 22 -/

/-- § 22 Abs 1, Abs 2 Satz 1 und 3, Abs 3. -/
theorem pflichten22_beispiele :
    rechnungswesenPflichtErfuellt22 true true .ja = .ja ∧
    rechnungswesenPflichtErfuellt22 true false .ja = .nein ∧
    rechnungswesenPflichtErfuellt22 false true .ja = .nein ∧
    rechnungswesenPflichtErfuellt22 true true .offen = .offen ∧
    zusendungspflicht22 .jahresabschlussSamtLagebericht true false = .besteht ∧
    zusendungspflicht22 .konzernabschlussSamtKonzernlagebericht false false = .nichtGeregelt ∧
    zusendungspflicht22 .pruefungsbericht true false = .nichtGeregelt ∧
    zusendungspflicht22 .pruefungsbericht false true = .besteht ∧
    zusendungspflicht22 .vorschlagFuerDieGewinnverteilung true true = .besteht ∧
    zusendungRechtzeitig22 true .ja = .ja ∧ zusendungRechtzeitig22 false .ja = .nein ∧
    beschraenkungZulaessig22 .ausgeschlossen false = .ausgeschlossen ∧
    beschraenkungZulaessig22 .kuerzereFrist true = .nichtGeregelt := by decide

/-- **Satz (Satz 3 gilt für jede Art der Beschränkung):** Ausschluss, kürzere Frist und sonstige Beschränkung werden gleich behandelt. -/
theorem beschraenkung22_art_unerheblich (a b : Einsichtsbeschraenkung22) (ar : Bool) :
    beschraenkungZulaessig22 a ar = beschraenkungZulaessig22 b ar := rfl

/-- **Einsichtsfenster an einem Werktag (§ 22 Abs 2 Satz 2):** Versammlung am Montag, 30. 11. 2026: rechnerischer Beginn Montag, 16. 11. (ein Werktag). Am 15. 11. ‚nicht geregelt‘, vom 16. bis 29. 11. `besteht`, am 30. 11. `offen`, am 1. 12. ‚nicht geregelt‘. -/
theorem einsicht22_werktag :
    einsichtBeginn22 kalender2026 (tagNr 2026 11 30) = .am (tagNr 2026 11 16) ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 11 30) (tagNr 2026 11 15) = .nichtGeregelt ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 11 30) (tagNr 2026 11 16) = .besteht ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 11 30) (tagNr 2026 11 29) = .besteht ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 11 30) (tagNr 2026 11 30) = .offen ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 11 30) (tagNr 2026 12 1) = .nichtGeregelt := by decide

/-- **Beginn auf einem Feiertag (§ 22 Abs 2 Satz 2):** Versammlung am Dienstag, 22. 12. 2026: rechnerischer Beginn Dienstag, 8. 12. (Mariä Empfängnis). Ob das Recht schon am Montag, 7. 12., besteht, ist offen; ab 8. 12. `besteht` es, am 6. 12. ist es nicht geregelt. -/
theorem einsicht22_feiertag :
    einsichtBeginn22 kalender2026 (tagNr 2026 12 22) = .offen (tagNr 2026 12 7) (tagNr 2026 12 8) ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 12 22) (tagNr 2026 12 6) = .nichtGeregelt ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 12 22) (tagNr 2026 12 7) = .offen ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 12 22) (tagNr 2026 12 8) = .besteht ∧
    einsichtsrecht22 kalender2026 (tagNr 2026 12 22) (tagNr 2026 12 21) = .besteht := by decide

/-- **Wortlaut und Rechtsprechung (§ 22 Abs 2 Satz 2, RS0142784):** Wird die Einsicht im Fenster verweigert, ist die Anfechtung des Feststellungsbeschlusses nach der Rechtsprechung gerechtfertigt; der Wortlaut nennt keine Folge. Außerhalb des Fensters oder ohne Verweigerung nicht geregelt. -/
theorem anfechtung22_wortlaut_und_rechtsprechung :
    feststellungsbeschlussAnfechtbar22 false .besteht true = .nichtGeregelt ∧
    feststellungsbeschlussAnfechtbar22 true .besteht true = .besteht ∧
    feststellungsbeschlussAnfechtbar22 true .offen true = .offen ∧
    feststellungsbeschlussAnfechtbar22 true .nichtGeregelt true = .nichtGeregelt ∧
    feststellungsbeschlussAnfechtbar22 true .besteht false = .nichtGeregelt ∧
    feststellungsbeschlussAnfechtbar22 true
      (einsichtsrecht22 kalender2026 (tagNr 2026 11 30) (tagNr 2026 11 20)) true = .besteht := by decide

/-! ## Sätze zu § 23 -/

/-- **Satz (§ 23 deckt sich mit § 229 Abs 4 UGB):** Für jede Größenklasse ordnet § 23 für die GmbH dieselbe Pflicht zu gebundenen Rücklagen an wie § 229 Abs 4 UGB selbst (der dort schon die große GmbH nennt); § 23 fügt für Abs 4 nichts hinzu. -/
theorem ruecklagen23_wie_ugb (k : Klasse) :
    gebundeneRuecklagen23 k = UGB.EigenkapitalGuV.gebundeneRuecklagenPflicht .gmbh k := by
  cases k <;> rfl

/-- § 23 mit § 229 Abs 4 bis 7 UGB: Agio (Abs 2 Z 1) gebunden, sonstige Zuzahlung (Z 5) nicht; große Gesellschaft mit Jahresüberschuss 100 000 Euro, ohne Verlustvortrag und Rücklagen, Nennkapital 35 000 Euro: Zuweisung 3 500 Euro (bis ein Zehntel des Nennkapitals; der Zwanzigstel wären 5 000 Euro); eine mittelgroße: `none`. -/
theorem ruecklagen23_beispiele :
    gebundeneRuecklagen23 .gross = .besteht ∧ gebundeneRuecklagen23 .mittel = .nichtGeregelt ∧
    gebundeneKapitalruecklage23 .gross .agio = .besteht ∧ gebundeneKapitalruecklage23 .gross .sonstigeZuzahlung = .nichtGeregelt ∧
    gebundeneKapitalruecklage23 .mittel .agio = .nichtGeregelt ∧
    mindestzuweisung23 .gross 10000000 0 0 3500000 0 = some 350000 ∧
    mindestzuweisung23 .gross 4000000 0 0 3500000 0 = some 200000 ∧
    mindestzuweisung23 .mittel 10000000 0 0 3500000 0 = none ∧
    aufloesungZulaessig23 .gross 0 = some .nein ∧ aufloesungZulaessig23 .gross 1 = some .offen ∧
    aufloesungZulaessig23 .klein 1 = none := by decide

/-- § 23 mit § 260 AktG: Grenzen der Gruppen (§ 201 und § 211 gelten, § 200 und § 212 nicht geregelt; § 268 und § 273 gelten nicht, § 274 gilt). -/
theorem bauvereinigung23_grenzen :
    bauvereinigungUgb23 .gross true 200 = .nichtGeregelt ∧
    bauvereinigungUgb23 .gross true 201 = .besteht ∧
    bauvereinigungUgb23 .gross true 211 = .besteht ∧
    bauvereinigungUgb23 .gross true 212 = .nichtGeregelt ∧
    bauvereinigungUgb23 .gross true 260 = .besteht ∧
    bauvereinigungUgb23 .gross true 267 = .nichtGeregelt ∧
    bauvereinigungUgb23 .gross true 268 = .ausgeschlossen ∧
    bauvereinigungUgb23 .gross true 273 = .ausgeschlossen ∧
    bauvereinigungUgb23 .gross true 274 = .besteht ∧
    bauvereinigungUgb23 .gross true 275 = .besteht ∧
    bauvereinigungUgb23 .gross true 276 = .ausgeschlossen ∧
    bauvereinigungUgb23 .gross true 277 = .nichtGeregelt ∧
    bauvereinigungUgb23 .gross false 268 = .nichtGeregelt ∧
    bauvereinigungUgb23 .mittel true 268 = .nichtGeregelt := by decide

/-! ## Sätze zu § 24 -/

/-- Einwilligung, die weder im Vertrag steht noch angenommen wird. -/
def keineEinwilligung24 (erteilt : Wertung) : Einwilligung24 :=
  { erteilt := erteilt, istGesellschafter := true, imGesellschaftsvertragAllgemein := false,
    taetigkeitBeiBestellungBekannt := false, aufgabeAusdruecklichBedungen := false, widerrufen := false }

/-- § 24 Abs 2: Einwilligung im Vertrag, angenommen bei Kenntnis ohne bedungene Aufgabe, nicht bei bedungener Aufgabe, nicht für Nicht-Gesellschafter; Widerruf. -/
theorem einwilligung24_beispiele :
    einwilligung24 (keineEinwilligung24 .nein) = .nein ∧
    einwilligung24 (keineEinwilligung24 .offen) = .offen ∧
    einwilligung24 { keineEinwilligung24 .nein with imGesellschaftsvertragAllgemein := true } = .ja ∧
    einwilligung24 { keineEinwilligung24 .nein with imGesellschaftsvertragAllgemein := true, istGesellschafter := false } = .nein ∧
    einwilligung24 { keineEinwilligung24 .nein with taetigkeitBeiBestellungBekannt := true } = .ja ∧
    einwilligung24 { keineEinwilligung24 .nein with taetigkeitBeiBestellungBekannt := true, aufgabeAusdruecklichBedungen := true } = .nein ∧
    einwilligung24 { keineEinwilligung24 .ja with widerrufen := true } = .nein ∧
    einwilligung24 { keineEinwilligung24 .nein with taetigkeitBeiBestellungBekannt := true, widerrufen := true } = .nein ∧
    einwilligung24 { keineEinwilligung24 .nein with imGesellschaftsvertragAllgemein := true, widerrufen := true } = .offen := by decide

/-- § 24 Abs 1: Verstoß bei gleichem Geschäftszweig ohne Einwilligung; mit Einwilligung ausgeschlossen; anderer Geschäftszweig und andere Tätigkeit nicht geregelt; der abberufene Geschäftsführer (RS0060115) nicht geregelt. -/
theorem verstoss24_beispiele :
    verstoss24 true .geschaeftFuerEigeneRechnung .ja .nein = .besteht ∧
    verstoss24 true .stelleImAufsichtsrat .ja .nein = .besteht ∧
    verstoss24 true .geschaeftFuerEigeneRechnung .ja .ja = .ausgeschlossen ∧
    verstoss24 true .geschaeftFuerEigeneRechnung .nein .nein = .nichtGeregelt ∧
    verstoss24 true .geschaeftFuerEigeneRechnung .ja .offen = .offen ∧
    verstoss24 true .geschaeftFuerEigeneRechnung .offen .nein = .offen ∧
    verstoss24 true .geschaeftFuerEigeneRechnung .nein .offen = .nichtGeregelt ∧
    verstoss24 true .andere .ja .nein = .nichtGeregelt ∧
    verstoss24 false .geschaeftFuerEigeneRechnung .ja .nein = .nichtGeregelt := by decide

/-- **Satz (Einwilligung schließt jeden Verstoß aus):** Liegt die Einwilligung vor, ist ein Verstoß des Geschäftsführers im Amt für jede genannte Tätigkeit und jeden Geschäftszweig ausgeschlossen. -/
theorem einwilligung24_schliesst_aus (t : Taetigkeit24) (g : Wertung) (ht : t ≠ .andere) :
    verstoss24 true t g .ja = .ausgeschlossen := by
  cases t <;> simp_all [verstoss24]

/-- § 24 Abs 3: Ansprüche je nach Rechnung; Unterlassung nur nach der Rechtsprechung (RS0088259); Widerruf ohne Entschädigung; Wahl zwischen Schadenersatz und Eintritt. -/
theorem anspruch24_beispiele :
    anspruch24 false .besteht .geschaeftFuerEigeneRechnung .eintritt = .besteht ∧
    anspruch24 false .besteht .geschaeftFuerFremdeRechnung .eintritt = .nichtGeregelt ∧
    anspruch24 false .besteht .geschaeftFuerFremdeRechnung .herausgabeDerVerguetung = .besteht ∧
    anspruch24 false .besteht .geschaeftFuerEigeneRechnung .abtretungDesVerguetungsanspruchs = .nichtGeregelt ∧
    anspruch24 false .besteht .stelleAlsGeschaeftsfuehrer .schadenersatz = .besteht ∧
    anspruch24 false .offen .stelleAlsGeschaeftsfuehrer .schadenersatz = .offen ∧
    anspruch24 false .ausgeschlossen .stelleAlsGeschaeftsfuehrer .schadenersatz = .nichtGeregelt ∧
    anspruch24 false .besteht .stelleAlsGeschaeftsfuehrer .unterlassung = .nichtGeregelt ∧
    anspruch24 true .besteht .stelleAlsGeschaeftsfuehrer .unterlassung = .besteht ∧
    widerrufOhneEntschaedigung24 .besteht = .besteht ∧ widerrufOhneEntschaedigung24 .offen = .offen ∧
    widerrufOhneEntschaedigung24 .ausgeschlossen = .nichtGeregelt ∧
    nebeneinander24 .schadenersatz .eintritt = .ausgeschlossen ∧ nebeneinander24 .eintritt .schadenersatz = .ausgeschlossen ∧
    nebeneinander24 .herausgabeDerVerguetung .abtretungDesVerguetungsanspruchs = .offen ∧
    nebeneinander24 .schadenersatz .herausgabeDerVerguetung = .offen ∧
    nebeneinander24 .widerrufOhneEntschaedigung .schadenersatz = .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung zur Unterlassung (§ 24 Abs 3 und 4, RS0088259 und RS0088260):** Nach dem Wortlaut gehört die Unterlassung nicht zu den Rechten des Abs 3, und Abs 4 sagt über sie nichts; nach der Rechtsprechung besteht der Anspruch, und die Frist des Abs 4 gilt für ihn. -/
theorem unterlassung24_wortlaut_und_rechtsprechung :
    anspruch24 false .besteht .geschaeftFuerEigeneRechnung .unterlassung = .nichtGeregelt ∧
    anspruch24 true .besteht .geschaeftFuerEigeneRechnung .unterlassung = .besteht ∧
    fristGilt24 false .unterlassung = none ∧ fristGilt24 true .unterlassung = some true ∧
    fristGilt24 false .schadenersatz = some true := by decide

/-- **Satz (Wortlaut und Rechtsprechung decken sich außer bei der Unterlassung):** Für jeden anderen Anspruch hängt das Ergebnis nicht von der Sicht ab. -/
theorem anspruch24_nur_unterlassung_strittig (v : Ausgang) (t : Taetigkeit24) (a : Anspruch24) (ha : a ≠ .unterlassung) :
    anspruch24 true v t a = anspruch24 false v t a := by
  cases a <;> simp_all [anspruch24, anspruchPasst24]

/-- **§ 24 Abs 1 erster Fall mit § 16 Abs 3 (RS0059674):** Ist die Abberufung im Gesellschaftsvertrag auf wichtige Gründe beschränkt, macht ein feststehender Verstoß durch ein Geschäft im Geschäftszweig den Widerruf zulässig, auch wenn sonst kein wichtiger Grund feststeht; bei einem Verstoß durch eine Aufsichtsratsstelle sagt der Rechtssatz nichts, es bleibt beim sonst geltend gemachten Grund. -/
theorem widerruf24_wichtiger_grund :
    widerrufNach16BeiVerstoss24 false true true .geschaeftFuerEigeneRechnung .besteht .nein = .besteht ∧
    Geschaeftsfuehrer15.widerrufZulaessig16 false true true .nein = .ausgeschlossen ∧
    widerrufNach16BeiVerstoss24 false true true .geschaeftFuerFremdeRechnung .offen .nein = .offen ∧
    widerrufNach16BeiVerstoss24 false true true .stelleImAufsichtsrat .besteht .nein = .ausgeschlossen ∧
    widerrufNach16BeiVerstoss24 false true true .stelleImAufsichtsrat .besteht .offen = .offen ∧
    widerrufNach16BeiVerstoss24 true true true .geschaeftFuerEigeneRechnung .besteht .nein = .nichtGeregelt ∧
    widerrufNach16BeiVerstoss24 false true true .geschaeftFuerEigeneRechnung .nichtGeregelt .nein = .ausgeschlossen ∧
    widerrufNach16BeiVerstoss24 false true true .geschaeftFuerFremdeRechnung .ausgeschlossen .nein = .ausgeschlossen := by decide

/-- § 24 Abs 4, sämtliche Mitglieder: maßgeblich ist der späteste Tag; fehlt einer, beginnen die drei Monate nicht. -/
theorem kenntnis24_beispiele :
    kenntnisSaemtlicher24 [some ⟨2026, 3, 10⟩, some ⟨2026, 5, 2⟩, some ⟨2026, 4, 1⟩] = some ⟨2026, 5, 2⟩ ∧
    kenntnisSaemtlicher24 [some ⟨2026, 3, 10⟩, none] = none ∧
    kenntnisSaemtlicher24 [] = none ∧
    massgeblicheKenntnis24 true [some ⟨2026, 3, 10⟩] [some ⟨2026, 1, 5⟩] = some ⟨2026, 3, 10⟩ ∧
    massgeblicheKenntnis24 false [some ⟨2026, 3, 10⟩] [some ⟨2026, 1, 5⟩] = some ⟨2026, 1, 5⟩ := by decide

/-- **Drei Monate, Ende an einem Werktag (§ 24 Abs 4):** Entstehen am 2. 3. 2026, Kenntnis am 15. 6. 2026: Ende Dienstag, 15. 9. 2026 (Werktag, beide Rahmen gleich). Am 15. 9. rechtzeitig, am 16. 9. nicht mehr. -/
theorem frist24_werktag :
    erloeschensfrist24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 6, 15⟩) = some (.am (tagNr 2026 9 15)) ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 6, 15⟩) ⟨2026, 9, 15⟩ = some .ja ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 6, 15⟩) ⟨2026, 9, 16⟩ = some .nein := by decide +kernel

/-- **Drei Monate, Ende auf einem Feiertag und einem Samstag (§ 24 Abs 4, Rahmen offen):** Kenntnis am Dienstag, 8. 9. 2026: rechnerisches Ende Dienstag, 8. 12. 2026 (Mariä Empfängnis); beide Rahmen verschieben auf Mittwoch, 9. 12.: am 9. 12. rechtzeitig, am 10. 12. nicht mehr. Kenntnis am 12. 9. 2026: rechnerisches Ende Samstag, 12. 12. 2026; nach § 903 Satz 3 ABGB bleibt es der Samstag, nach Art 5 EuFrÜb Montag, 14. 12.: am 12. 12. rechtzeitig, am 14. 12. offen, am 15. 12. nicht mehr. Eine Geltendmachung vor dem Entstehen ist unmöglich (`none`), am Tag des Entstehens rechtzeitig. -/
theorem frist24_feiertag :
    erloeschensfrist24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 8⟩) = some (.am (tagNr 2026 12 9)) ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 8⟩) ⟨2026, 12, 9⟩ = some .ja ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 8⟩) ⟨2026, 12, 10⟩ = some .nein ∧
    erloeschensfrist24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 12⟩) = some (.offen (tagNr 2026 12 12) (tagNr 2026 12 14)) ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 12⟩) ⟨2026, 12, 12⟩ = some .ja ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 12⟩) ⟨2026, 12, 14⟩ = some .offen ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 12⟩) ⟨2026, 12, 15⟩ = some .nein ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 12⟩) ⟨2026, 3, 1⟩ = none ∧
    rechtzeitig24 (argKalender) ⟨2026, 3, 2⟩ (some ⟨2026, 9, 12⟩) ⟨2026, 3, 2⟩ = some .ja := by decide +kernel

/-- **Fünf Jahre gehen vor (§ 24 Abs 4: ‚jedenfalls aber‘):** Entstehen am Montag, 3. 4. 2028, Kenntnis erst am 1. 3. 2033: Die drei Monate enden am 1. 6. 2033, die fünf Jahre rechnerisch am Sonntag, 3. 4. 2033, in beiden Rahmen verschoben auf Montag, 4. 4.; maßgeblich ist das frühere Ende. Ohne Kenntnis ebenso. Kenntnis vor dem Entstehen: `none`; Kenntnis am Tag des Entstehens: drei Monate bis 3. 7. 2028. -/
theorem frist24_fuenf_jahre :
    erloeschensfrist24 (argKalender) ⟨2028, 4, 3⟩ (some ⟨2033, 3, 1⟩) = some (.am (tagNr 2033 4 4)) ∧
    erloeschensfrist24 (argKalender) ⟨2028, 4, 3⟩ none = some (.am (tagNr 2033 4 4)) ∧
    erloeschensfrist24 (argKalender) ⟨2028, 4, 3⟩ (some ⟨2028, 4, 2⟩) = none ∧
    erloeschensfrist24 (argKalender) ⟨2028, 4, 3⟩ (some ⟨2028, 4, 3⟩) = some (.am (tagNr 2028 7 3)) := by decide +kernel

/-- **Drei Monate, Ende am Karfreitag (§ 24 Abs 4):** Kenntnis am 26. 12. 2026: rechnerisches Ende Freitag, 26. 3. 2027 (Karfreitag; ob er nach Art 5 EuFrÜb zählt, hängt an der Notifikation, im Kalender offen), danach Ostermontag 29. 3.; frühestes Ende 26. 3., spätestes Dienstag, 30. 3. -/
theorem frist24_karfreitag :
    erloeschensfrist24 (argKalender) ⟨2026, 12, 1⟩ (some ⟨2026, 12, 26⟩) = some (.offen (tagNr 2027 3 26) (tagNr 2027 3 30)) := by decide +kernel

/-- **Satz (unmögliche Eingabe):** Liegt die Kenntnis vor dem Entstehen, liefert das Modell kein Fristende, für alle Kalender und Tage. -/
theorem frist24_unmoeglich (k : Fristkalender) (e d : Datum) (h : d.toTag < e.toTag) :
    erloeschensfrist24 k e (some d) = none := by
  simp [erloeschensfrist24, h]

/-! ## Sätze zu § 24a -/

/-- **Grenze fünf Jahre (§ 24a):** Beendigung am 15. 3. 2026: am 14. 3. 2026 noch Organ (‚nicht geregelt‘), vom 15. 3. 2026 bis 14. 3. 2031 Pflicht, soweit zumutbar; am 15. 3. 2031 offen; am 16. 3. 2031 ‚nicht geregelt‘. Nicht zumutbar: nicht geregelt; Organstellung nicht beendet: nicht geregelt. -/
theorem auskunft24a_grenze :
    auskunftspflicht24a (some ⟨2026, 3, 15⟩) ⟨2026, 3, 14⟩ .ja = .nichtGeregelt ∧
    auskunftspflicht24a (some ⟨2026, 3, 15⟩) ⟨2026, 3, 15⟩ .ja = .besteht ∧
    auskunftspflicht24a (some ⟨2026, 3, 15⟩) ⟨2031, 3, 14⟩ .ja = .besteht ∧
    auskunftspflicht24a (some ⟨2026, 3, 15⟩) ⟨2031, 3, 15⟩ .ja = .offen ∧
    auskunftspflicht24a (some ⟨2026, 3, 15⟩) ⟨2031, 3, 16⟩ .ja = .nichtGeregelt ∧
    auskunftspflicht24a (some ⟨2026, 3, 15⟩) ⟨2028, 1, 1⟩ .offen = .offen ∧
    auskunftspflicht24a (some ⟨2026, 3, 15⟩) ⟨2028, 1, 1⟩ .nein = .nichtGeregelt ∧
    auskunftspflicht24a (some ⟨2026, 3, 15⟩) ⟨2031, 3, 15⟩ .nein = .nichtGeregelt ∧
    auskunftspflicht24a none ⟨2028, 1, 1⟩ .ja = .nichtGeregelt := by decide

/-- § 24a mit dem 29. Februar: Beendigung am 29. 2. 2028, die fünf Jahre enden am 28. 2. 2033 (Klemmregel, Annahme). -/
theorem auskunft24a_schaltjahr :
    auskunftspflicht24a (some ⟨2028, 2, 29⟩) ⟨2033, 2, 27⟩ .ja = .besteht ∧
    auskunftspflicht24a (some ⟨2028, 2, 29⟩) ⟨2033, 2, 28⟩ .ja = .offen ∧
    auskunftspflicht24a (some ⟨2028, 2, 29⟩) ⟨2033, 3, 1⟩ .ja = .nichtGeregelt := by decide

/-- Frühjahr 2020 (§ 2 1. COVID-19-JuBG): Kenntnis am 2. Jänner 2020: die drei Monate enden rechnerisch am 2. April, mit den 40 Tagen am 12. Mai. -/
theorem erloeschensfrist24_fruehjahr2020 :
    erloeschensfrist24 (argKalender) ⟨2019, 6, 1⟩ (some ⟨2020, 1, 2⟩) = some (.am (tagNr 2020 5 12)) := by decide +kernel

end AustrianLawLean.GmbHG.Pflichten21
