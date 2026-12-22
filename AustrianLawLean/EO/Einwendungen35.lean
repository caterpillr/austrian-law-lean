import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Exekutionstitel1
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.JN.Zustaendigkeit


/-!
# Einwendungen gegen den Anspruch und die Bewilligung, Widerspruch Dritter (§§ 35, 36, 37, 38 EO)

Das Modul erfasst die Oppositionsklage (§ 35: Einwendungen nur aus Tatsachen nach der Entstehung des Titels oder nach dem Zeitpunkt des Satzes 2 bei gerichtlichen Entscheidungen, die Stelle der Geltendmachung je Sache und Titel, die Pflicht zur gleichzeitigen Geltendmachung mit der Ausnahme in Unterhaltssachen, die Einstellung nach rechtskräftiger Stattgebung), die Impugnationsklage (§ 36: Bestreitung der Fälligkeit oder Vollstreckbarkeit, der Rechtsnachfolge und der Wertsicherung, Verzicht des Gläubigers; Klage, falls kein Rekurs möglich ist; Stelle; Verweis auf § 35 Abs 3 Satz 1), die Widerspruchsklage Dritter (§ 37: Recht am Gegenstand, Streitgenossen, Gericht vor und nach Beginn des Vollzugs) und die Zuständigkeit für diese Klagen (§ 38: Bezirksgericht unabhängig vom Wert, inländische Gerichtsbarkeit nach § 104 JN). Die Titel rechnen über `Exekutionstitel1.Akt1`, die Sichten über `Zustaendigkeit5b.Sicht5b` und `Zustaendigkeit5b.beide5b`, die Fälligkeit über `Bewilligung7.eingetreten7`, die offenen Fristenden über `Bewilligung7.rahmen7`, die Zuständigkeit über `JN.Zustaendigkeit.sachlichZustaendig` und `JN.Zustaendigkeit.prorogationWirksam`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 35 (`NOR40233549`), § 36 (`NOR40234033`), § 37 (`NOR40237068`), § 38 (`NOR40233550`).

Zitate:
* **§ 35 EO:**
  * § 35 Abs 1 Satz 1: „Gegen den Anspruch, zu dessen Gunsten Exekution bewilligt wurde, können im Zuge des Exekutionsverfahrens nur insofern Einwendungen erhoben werden, als diese auf den Anspruch aufhebenden oder hemmenden Tatsachen beruhen, die erst nach Entstehung des diesem Verfahren zugrunde liegenden Exekutionstitels eingetreten sind.“
  * § 35 Abs 1 Satz 2: „Falls jedoch dieser Exekutionstitel in einer gerichtlichen Entscheidung besteht, ist der Zeitpunkt maßgebend, bis zu welchem der Verpflichtete von den bezüglichen Tatsachen im vorausgegangenen gerichtlichen Verfahren wirksam Gebrauch machen konnte.“
  * § 35 Abs 2 Satz 1: „Diese Einwendungen sind, unbeschadet eines allfälligen Rekurses gegen die Exekutionsbewilligung, im Wege der Klage bei dem Gericht geltend zu machen, das die Exekution in erster Instanz bewilligt hat.“
  * § 35 Abs 2 Satz 2: „Ist der Exekutionstitel in einer Arbeitsrechtssache nach § 50 ASGG ergangen, so sind die Einwendungen bei dem Gericht geltend zu machen, bei dem der Prozess in erster Instanz anhängig war.“
  * § 35 Abs 2 Satz 3: „Ist der Exekutionstitel in einer Unterhaltssache ergangen, so sind die Einwendungen bei dem für diese Sache zuständigen Gericht in der dafür vorgesehenen Verfahrensart geltend zu machen.“
  * § 35 Abs 2 Satz 4: „Ist für die Unterhaltssache kein österreichisches Gericht zuständig, so ist für solche Einwendungen, wenn sich aus Unions- oder Völkerrecht nichts Abweichendes ergibt, das Gericht zuständig, das die Exekution in erster Instanz bewilligt hat.“
  * § 35 Abs 2 Satz 5: „Einwendungen gegen einen Anspruch, der sich auf einen der im § 1 Z 10 und 12 bis 14 angeführten Exekutionstitel stützt, sind bei jener Behörde anzubringen, von welcher der Exekutionstitel ausgegangen ist.“
  * § 35 Abs 3 Satz 1: „Alle Einwendungen, die die verpflichtete Partei zur Zeit der Geltendmachung bei Gericht oder zur Zeit des Einschreitens bei einer der in Abs. 2 bezeichneten Behörden vorzubringen imstande war, müssen bei sonstigem Ausschluss gleichzeitig geltend gemacht werden.“
  * § 35 Abs 3 Satz 2: „Dies gilt nicht für Unterhaltssachen, soweit die zum Unterhalt verpflichtete Person eine Änderung der Verhältnisse einwendet, aufgrund derer der Anspruch ganz oder teilweise erloschen oder gehemmt ist.“
  * § 35 Abs 4: „Wenn den Einwendungen rechtskräftig stattgegeben wird, ist die Exekution einzustellen.“
* **§ 36 EO:**
  * § 36 Abs 1 Satz 1: „Wenn der Verpflichtete bestreitet:“
  * § 36 Abs 1 Z 1: „dass die für die Fälligkeit oder Vollstreckbarkeit des Anspruches maßgebenden Tatsachen (§ 7 Abs. 2) oder die angenommene Rechtsnachfolge (§ 9) eingetreten seien;“
  * § 36 Abs 1 Z 2: „dass sich der Anspruch, zu dessen Hereinbringung die Exekution bewilligt wurde, auf Grund einer Wertsicherungsklausel ergibt;“
  * § 36 Abs 1 Z 3: „wenn er behauptet, dass der betreibende Gläubiger auf die Einleitung der Exekution überhaupt oder für eine einstweilen noch nicht abgelaufene Frist verzichtet hat,“
  * § 36 Abs 1 Satz 1: „so hat er seine bezüglichen Einwendungen, falls sie nicht mittels Rekurs gegen die Exekutionsbewilligung angebracht werden können, im Wege der Klage geltend zu machen.“
  * § 36 Abs 2 Satz 1: „Die Klage ist bei dem Gericht anzubringen, das die Exekution in erster Instanz bewilligt hat.“
  * § 36 Abs 2 Satz 2: „Ist der Exekutionstitel in einer Arbeitsrechtssache nach § 50 ASGG ergangen, so ist die Klage bei dem Gericht anzubringen, bei dem der Prozess in erster Instanz anhängig war.“
  * § 36 Abs 2 Satz 3: „Ist der Exekutionstitel in einer Unterhaltssache ergangen, so sind die Einwendungen bei dem für diese Sache zuständigen Gericht in der dafür vorgesehenen Verfahrensart geltend zu machen.“
  * § 36 Abs 2 Satz 4: „§ 35 Abs. 3 erster Satz über die Verbindung aller Einwendungen, die die verpflichtete Partei zur Zeit der Geltendmachung vorzubringen imstande war, ist anzuwenden.“
  * § 36 Abs 3: „Wenn den Einwendungen rechtskräftig stattgegeben wird, ist die Exekution einzustellen.“
* **§ 37 EO:**
  * § 37 Abs 1: „Gegen die Exekution kann auch von einer dritten Person Widerspruch erhoben werden, wenn dieselbe an einem durch die Exekution betroffenen Gegenstande, an einem Teil eines solchen oder an einzelnen Gegenständen des Zubehöres einer in Exekution gezogenen Liegenschaft ein Recht behauptet, welches die Vornahme der Exekution unzulässig machen würde.“
  * § 37 Abs 2: „Ein solcher Widerspruch ist mittels Klage geltend zu machen; die Klage kann zugleich gegen den betreibenden Gläubiger und gegen den Verpflichteten gerichtet werden, welche in diesem Fall als Streitgenossen zu behandeln sind.“
  * § 37 Abs 3: „Für diese Klage ist, je nachdem sie vor oder nach Beginn des Exekutionsvollzugs angebracht wird, das Gericht, bei dem die Bewilligung der Exekution in erster Instanz beantragt wurde, oder das Exekutionsgericht zuständig.“
  * § 37 Abs 4: „Wenn der Klage rechtskräftig stattgegeben wird, ist die Exekution einzustellen.“
* **§ 38 EO:**
  * § 38 Abs 1: „Muss eine der in den §§ 35, 36 und 37 bezeichneten Klagen im Sinne der vorstehenden Bestimmungen bei einem Bezirksgerichte angebracht werden, so ist dieses Gericht zur Verhandlung und Entscheidung über die Klage zuständig, wenngleich die Streitsache sonst zur sachlichen Zuständigkeit eines Gerichtshofes gehören würde.“
  * § 38 Abs 2: „Für Verfahren nach den §§ 35, 36 und 37 kann die inländische Gerichtsbarkeit nach § 104 Abs. 1 oder 3 JN nicht begründet werden.“
  * § 38 Abs 3: „Der Abs. 2 ist insoweit zur Gänze oder zum Teil nicht anzuwenden, als nach Völkerrecht oder besonderen gesetzlichen Anordnungen ausdrücklich anderes bestimmt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 35 (444 Treffer), § 36 (190 Treffer), § 37 (245 Treffer), § 38 (1 Treffer, gelesen). Zu §§ 35, 36 und 37 sind nur die ersten zehn Treffer gelesen, die übrigen nicht (434, 180 und 235). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 35, OGH **RS0012385** (`ECLI:AT:OGH0002:1993:RS0012385`, 3Ob51/93; 3Ob163/02w; 3Ob111/03z; 3Ob206/15p; 3Ob87/26d; 3Ob124/26w; 2026-09-29): »Beendet ist eine Exekution, wenn sie durch Vollzugsmaßnahmen zum vollen Erfolg geführt, der Gläubiger bei der Forderungsexekution demnach durch Zahlung des Drittschuldners volle Befriedigung erlangt hat; dem kann nicht gleichgestellt werden, dass die Exekution wegen Austrittes des Verpflichteten aus dem Dienstverhältnis oder wegen Beendigung des Leistungsanspruches ins Leere geht.« Einordnung: Wann eine Exekution beendet ist; die Beendigung ist Eingabe von `anhaengig35` (Wertung, ob die Exekution beendet ist; nach der Rechtsprechung schließt sie die Oppositionsklage aus).
* § 35, OGH **RS0000072** (`ECLI:AT:OGH0002:1979:RS0000072`, 3Ob88/79; 3Ob172/09d; 3Ob201/12y; 3Ob89/14f; 3Ob242/14f; 3Ob85/26k; 3Ob95/26f; 2026-09-29): »Die Frage, ob die Exekutionsbewilligung durch den Exekutionstitel gedeckt ist, kann nicht Gegenstand einer Impugnationsklage sein; diese ist vielmehr auf die im § 36 Abs 1 EO angeführten Einwendungen beschränkt.« Einordnung: Die Impugnationsklage ist auf die Gründe des § 36 Abs 1 beschränkt (siehe Spannungen); gerechnet in `klage36` mit `Grund36.deckung7Abs1`.
* § 35, OGH **RS0000653** (`ECLI:AT:OGH0002:1990:RS0000653`, 2Ob155/89; 2Ob79/97z; 2Ob27/16h; 2Ob142/16w; 9Ob59/20x; 2Ob48/26m; 2026-07-28): »Rentenansprüche unterliegen wie sonstige Unterhaltsansprüche der clausula rebus sic stantibus (SZ 36/132 ua). Künftige Veränderungen, die sich zB aus einem höheren Rentenanspruch des Klägers wegen Vermehrung seiner Bedürfnisse oder infolge inflationärer Entwicklung ergeben können, rechtfertigen eine Rentenanpassung, müssen aber gesondert eingeklagt werden. Sollte einer Herabsetzung der geschuldeten Rente berechtigt sein, müssten dies die Beklagten mit Oppositionsklage geltend machen (hier: Veränderungen im Bereich des Hilflosenzuschusses). Eine Berücksichtigung derartiger Änderungen bereits im Titel ist mangels Bestimmtheit (§ 7 Abs 1 EO) nicht möglich.« Einordnung: Umstandsklausel bei Rentenansprüchen; materielles Unterhaltsrecht; nicht modelliert.
* § 35, OGH **RS0000833** (`ECLI:AT:OGH0002:1963:RS0000833`, 8Ob348/62; 7Ob206/71; 8Ob529/84; 4Ob7/02m; 4Ob17/11w; 2Ob219/11m; 10Ob62/12h; 3Ob190/13g; 5Ob55/24k; 3Ob211/25p; 5Ob113/25s; 2026-07-14): »Eine negative Feststellungsklage (Klage auf Herabsetzung der Unterhaltsleistung) ist bei anhängiger Exekution wegen denselben Unterhaltsraten unzulässig. Nur die Oppositionsklage kann erhoben werden (vgl auch SZ 26/1).« Einordnung: Verhältnis der Oppositionsklage zur negativen Feststellungsklage; nicht modelliert.
* § 35, OGH **RS0000841** (`ECLI:AT:OGH0002:1985:RS0000841`, 8Ob529/84; 4Ob7/02m; 9Ob73/07m; 5Ob55/24k; 5Ob113/25s; 2026-07-14): »Nachträgliche Änderungen des Sachverhalts ermöglichen gegen Unterhaltstitel eine neue Klage. Diese ist auf Aufhebung bzw Teilaufhebung eines Exekutionstitels gerichtet und daher keine gewöhnliche Feststellungsklage, sondern ein besonderer Rechtsbehelf in Bezug auf die Sonderregelung des § 406 Satz 2 ZPO.« Einordnung: Klage gegen Unterhaltstitel wegen Änderung der Verhältnisse; die Änderung ist Eingabe von `gleichzeitig35` (§ 35 Abs 3 Satz 2); die Klage nach § 406 ZPO ist nicht modelliert.
* § 35, OGH **RS0131661** (`ECLI:AT:OGH0002:2017:RS0131661`, 3Ob70/17s; 4Ob128/18d; 11Os2/26t; 2026-06-30): »Die Rechtskraft des Bestätigungsbeschlusses bewirkt einerseits, dass die persönlichen Verbindlichkeiten des Gemeinschuldners bei ordnungsgemäßer Erfüllung dauerhaft herabgesetzt bleiben; andererseits löst sie eine konkursüberdauernde Inhaltsveränderung der von §§ 14 und 15 KO erfassten Forderungen aus. Ein Zurückgreifen auf den ursprünglichen Forderungsinhalt ist daher nach rechtskräftiger Bestätigung des Zahlungsplans nicht möglich. Das in der Folge eingetretene Wiederaufleben iSd § 156 Abs 4 iVm § 193 Abs 1 S 2 KO nach Konkursaufhebung berührt die bereits eingetretene Forderungsveränderung nicht. Es besteht kein Wahlrecht des Gläubigers, wenn er für eine Forderung iSd §§ 14, 15 KO einen alten Titel hat, der die Forderung in ihrer ursprünglichen Gestalt vollstreckbar macht und die Eintragung in das Anmeldungsverzeichnis die Forderung in ihrer konkursbedingt veränderten Gestalt tituliert. Der Gläubiger kann nur noch aufgrund des „neuen“, konkursspezifischen Titels Exekution führen. Eine Exekution aufgrund des „alten“ Titels ist mit Oppositionsklage (§ 35 EO) zu bekämpfen.« Einordnung: Wirkung der Bestätigung eines Sanierungsplans; ob eine Tatsache den Anspruch aufhebt oder hemmt, ist Wertung der Eingabe von `einwendung35`. Nicht modelliert.
* § 35, OGH **RS0001465** (`ECLI:AT:OGH0002:1937:RS0001465`, 2Ob578/37; 1Ob338/51; 3Ob83/63; 3Ob39/66; 3Ob131/67; 3Ob130/69; 5Ob152/70 (5Ob153/70); 3Ob76/73 (3Ob77/73-3Ob81/73); 3Ob37/81; 3Ob123/82; 3Ob229/01z; 3Ob39/02k; 3Ob213/02y; 3Ob57/03h; 3Ob111/03z; 3Ob115/05s; 3Ob44/10g; 3Ob242/15g; 3Ob205/17v; 3Ob100/20g; 3Ob87/26d; 2026-06-23): »Die Vollstreckungsgegenklage bekämpft den Anspruch nur im Zusammenhang mit einer diesen Anspruch verfolgenden Exekution, sie setzt daher die Anhängigkeit einer solchen voraus.« Einordnung: Die Oppositionsklage setzt eine anhängige Exekution voraus (siehe Spannungen); gerechnet in `anhaengig35`.
* § 35, OGH **RS0001454** (`ECLI:AT:OGH0002:1973:RS0001454`, 3Ob184/73; 3Ob170/74; 3Ob82/77; 3Ob50/80; 3Ob127/80; 3Ob72/98d; 3Ob213/02y; 3Ob57/03h; 3Ob232/03v; 3Ob111/03z; 3Ob115/05s; 3Ob292/05w; 9ObA68/08b; 3Ob44/10g; 3Ob64/12a; 3Ob167/13z; 3Ob206/15p; 3Ob242/15g; 3Ob86/16t; 3Ob205/17v; 3Ob61/19w; 3Ob240/19v; 3Ob100/20g; 3Ob184/20k; 3Ob87/26d; 2026-06-23): »Nach § 35 Abs 1 EO können Einwendungen im Zuge eines Exekutionsverfahrens nur gegen den Anspruch erhoben werden, zu dessen Gunsten die Exekution bewilligt wurde. Maßgeblicher Zeitpunkt ist der Schluss der mündlichen Verhandlung in erster Instanz; spätestens in diesem Augenblick muss die Exekution in Ansehung des nach § 35 EO bekämpften Anspruches bewilligt sein (§ 406 ZPO), widrigens die Klage abzuweisen ist.« Einordnung: Maßgeblich ist der Schluss der mündlichen Verhandlung erster Instanz (siehe Spannungen); gerechnet in `anhaengig35` (`anhaengig35_sichten`).
* § 35, OGH **RS0001477** (`ECLI:AT:OGH0002:1963:RS0001477`, 6Ob319/62; 1Ob580/83; 7Ob79/08f; 1Ob49/09a; 1Ob221/14b; 10Ob94/15v; 14Os20/17y (14Os67/17k); 7Ob93/22k; 4Ob62/23f; 1Ob48/26d; 2026-05-27): »Unzulässigkeit einer Feststellungsklage bezüglich eines Rechtskomplexes, der für eine ausschließlich dem Verwaltungsverfahren vorbehaltene Entscheidung maßgebend ist (hier: negatives Feststellungsbegehren bezüglich eines Oppositionsgrundes gegenüber einem durch Verwaltungsbescheid begründeten Entschädigungsanspruch).« Einordnung: Feststellungsklage zu einem Behördentitel; Rechtsweg; die Stelle für Einwendungen gegen Behördentitel rechnet `stelle35`. Die Feststellungsklage ist nicht modelliert.
* § 35, OGH **RS0116779** (`ECLI:AT:OGH0002:2002:RS0116779`, 1Ob48/02v; 1Ob66/11d; 6Ob26/26f; 2026-05-26): »Eine einstweilige Verfügung, mit der dem Gegner der gefährdeten Partei der Gebrauch eines Exekutionstitels untersagt werden soll, ist dann nicht zu erlassen, wenn ein näherer Rechtsbehelf, nämlich der Aufschiebungsantrag, zu Gebote steht, und nicht glaubhaft gemacht wird, dass die Anspruchsgefährdung schon vor der Möglichkeit, einen Aufschiebungsantrag zu stellen, einzutreten droht.« Einordnung: Einstweilige Verfügung neben dem Aufschiebungsantrag (§ 42); nicht modelliert.
* § 36, OGH **RS0000938** (`ECLI:AT:OGH0002:1990:RS0000938`, 3Ob102/90; 4Ob165/90; 3Ob292/05w; 3Ob95/26f; 2026-09-29): »Eine Exekutionsbewilligung kann bei Fehlen der Voraussetzungen des § 7 Abs 2 (nicht Abs 1 !) und § 9 EO auch dann mit Klage nach § 36 Abs 1 Z 1 EO bekämpft werden, wenn die entsprechenden Einwendungen mittels Rekurses gegen die Exekutionsbewilligung hätten angebracht werden können.« Einordnung: Klage nach § 36 Abs 1 Z 1 auch, wenn der Rekurs möglich wäre (siehe Spannungen); gerechnet in `klage36`.
* § 36, OGH **RS0107694** (`ECLI:AT:OGH0002:1997:RS0107694`, 3Ob135/97t; 7Ob150/97b; 3Ob91/98y; 3Ob92/98w; 3Ob254/03d; 3Ob261/03h; 3Ob54/04v; 7Ob261/04i; 10Ob119/05f; 3Ob159/06p; 3Ob107/07t; 3Ob129/08d; 3Ob272/09k; 3Ob120/10h; 3Ob133/10w; 3Ob151/10t; 3Ob190/11d; 3Ob220/11s; 3Ob19/12h; 3Ob11/12g; 3Ob115/13b; 4Ob71/14s; 3Ob12/14g; 3Ob89/14f; 3Ob242/14f; 3Ob74/16b; 3Ob129/16s; 3Ob132/17h; 3Ob1/18w; 3Ob219/17b; 3Ob226/18h; 3Ob183/19m; 8Ob121/21h; 8Ob84/24x; 3Ob95/26f; 2026-09-29): »Der Verpflichtete kann die Aufhebung eines Strafbeschlusses mit Impugnationsklage unter anderem dann erreichen, wenn er im Prozess dartut, ein Unterlassungsgebot ohne jedes Verschulden verletzt zu haben (so schon SZ 68/151).« Einordnung: Impugnationsklage bei der Exekution nach § 355 (Unterlassung, Strafbeschlüsse); § 355 steht in `Unterlassung355`; hier nicht modelliert.
* § 36, OGH **RS0123123** (`ECLI:AT:OGH0002:2007:RS0123123`, 3Ob205/07d; 3Ob172/09d; 3Ob206/09d; 3Ob195/09m; 3Ob127/10p; 3Ob235/10w; 3Ob237/10i; 3Ob236/10t; 3Ob100/11v; 4Ob88/11m; 3Ob240/11g; 3Ob75/12v (3Ob87/12h); 3Ob201/12y; 3Ob115/13b; 4Ob71/14s; 3Ob12/14g; 3Ob89/14f; 3Ob242/14f; 3Ob262/15y; 3Ob263/15w; 4Ob30/17s; 3Ob132/17h; 3Ob162/17w; 3Ob219/17b; 3Ob132/18k; 3Ob180/18v; 3Ob226/18h; 3Ob161/19a; 3Ob183/19m; 3Ob57/20h; 3Ob230/19y; 3Ob210/20h; 3Ob211/20f; 3Ob85/26k; 3Ob95/26f; 2026-09-29): »Bestreitet der Verpflichtete, dass der behauptete Sachverhalt rechtlich ein Zuwiderhandeln gegen das titelmäßige Duldungs- oder Unterlassungsgebot darstellt, steht ihm dafür nur der Rekurs, nicht auch die Impugnationsklage zur Verfügung. Bestreitet er hingegen, den als Zuwiderhandlung behaupteten Sachverhalt verwirklicht zu haben, kann er sowohl gegen die Exekutionsbewilligung als auch gegen den Strafbeschluss Impugnationsklage nach § 36 Abs 1 Z 1 EO erheben.« Einordnung: Impugnationsklage bei der Exekution nach § 355 (Unterlassung, Strafbeschlüsse); § 355 steht in `Unterlassung355`; hier nicht modelliert.
* § 36, OGH **RS0000072** (`ECLI:AT:OGH0002:1979:RS0000072`, 3Ob88/79; 3Ob172/09d; 3Ob201/12y; 3Ob89/14f; 3Ob242/14f; 3Ob85/26k; 3Ob95/26f; 2026-09-29): »Die Frage, ob die Exekutionsbewilligung durch den Exekutionstitel gedeckt ist, kann nicht Gegenstand einer Impugnationsklage sein; diese ist vielmehr auf die im § 36 Abs 1 EO angeführten Einwendungen beschränkt.« Einordnung: Wie zu § 35 (siehe Spannungen); gerechnet in `klage36`.
* § 36, OGH **RS0116292** (`ECLI:AT:OGH0002:2002:RS0116292`, 3Ob317/01s; 3Ob254/03d; 3Ob261/03h; 3Ob195/04d; 3Ob159/06p; 3Ob192/06s; 3Ob54/07y; 3Ob195/09m; 3Ob133/10w; 3Ob151/10t; 3Ob219/17b; 3Ob180/18v; 3Ob85/26k; 2026-06-23): »Der Impugnationsklage gegen eine Unterlassungsexekution ist soweit stattzugeben, als der Verpflichtete die der Exekutionsbewilligung beziehungsweise Strafbeschlüssen zugrunde liegenden titelwidrigen Verhaltensweisen nicht realisierte, also die betreibende Partei insofern einen in Wahrheit nicht bestehenden Vollstreckungsanspruch für sich in Anspruch nahm.« Einordnung: Impugnationsklage bei der Exekution nach § 355 (Unterlassung, Strafbeschlüsse); § 355 steht in `Unterlassung355`; hier nicht modelliert.
* § 36, OGH **RS0000939** (`ECLI:AT:OGH0002:1972:RS0000939`, 3Ob76/72; 3Ob3/77; 3Ob21/77; 3Ob80/84; 3Ob185/94; 3Ob153/94; 3Ob246/01z; 3Ob54/04v; 7Ob261/04i; 3Ob12/06w; 10Ob119/05f; 3Ob219/17b; 3Ob180/18v; 3Ob132/25w; 3Ob85/26k; 2026-06-23): »Impugnationsklage, wenn nur die Voraussetzungen für die Erlassung einer Strafverfügung nach § 355 EO bestritten werden (Neumann-Lichtblau 4. Aufl, 343, SZ 6/30).« Einordnung: Impugnationsklage bei der Exekution nach § 355 (Unterlassung, Strafbeschlüsse); § 355 steht in `Unterlassung355`; hier nicht modelliert.
* § 36, OGH **RS0000709** (`ECLI:AT:OGH0002:1978:RS0000709`, 3Ob130/77; 3Ob147/80; 3Ob162/83; 3Ob80/84; 3Ob22/87; 3Ob82/88; 3Ob51/89; 3Ob64/89; 4Ob125/89; 3Ob17/90; 3Ob3/90; 4Ob17/91; 3Ob64/90 (3Ob65/90; 3Ob66/90; 3Ob67/90); 3Ob77/91; 3Ob65/93; 3Ob134/93; 3Ob178/93; 3Ob90/95 (3Ob91/95); 3Ob2169/96h; 3Ob199/97d; 3Ob136/97i; 3Ob311/97z; 3Ob164/98h; 3Ob319/98b (3Ob320/98z); 3Ob85/99t; 16Ok3/00; 3Ob317/01s; 3Ob215/02t (3Ob321/02f); 3Ob177/03f; 3Ob162/03z (3Ob163/03x); 3Ob26/04a; 3Ob252/04m; 3Ob72/05t (3Ob73/05i; 3Ob74/05m); 3Ob162/05b; 3Ob64/06t; 3Ob225/06v; 3Ob205/07d; 3Ob257/08b; 3Ob226/10x; 3Ob125/11w; 3Ob8/12s; 3Ob98/12a; 3Ob152/13v; 4Ob71/14s; 3Ob41/15y; 3Ob154/16t; 3Ob223/16i; 3Ob191/16h; 3Ob197/18v; 3Ob121/19v; 3Ob210/20h; 3Ob211/20f; 3Ob42/26m; 2026-05-12): »Der betreibende Gläubiger muss das Zuwiderhandeln, auf das er sein Exekutionsrecht stützt, konkret und schlüssig im Exekutionsantrag behaupten. Der Verpflichtete muss nämlich genau wissen, welches Zuwiderhandeln ihm vorgeworfen wird, und so in der Lage sein, allenfalls seine Einwendungen gegen die Exekutionsbewilligung nach § 36 Abs 1 Z 1 EO erheben zu können.« Einordnung: Impugnationsklage bei der Exekution nach § 355 (Unterlassung, Strafbeschlüsse); § 355 steht in `Unterlassung355`; hier nicht modelliert.
* § 36, OGH **RS0000762** (`ECLI:AT:OGH0002:1953:RS0000762`, 3Ob750/53 (3Ob751/53); 3Ob59/54; 1Ob927/54; 3Ob605/57; 3Ob337/58; 3Ob338/58; 3Ob58/54; 3Ob167/59; 3Ob100/61; 3Ob2/63; 3Ob18/64; 3Ob67/64; 4Ob304/67; 3Ob63/67; 3Ob4/68; 3Ob103/68; 3Ob138/69; 3Ob122/71; 3Ob104/72; 3Ob239/75; 3Ob245/75; 3Ob172/76; 3Ob163/76; 4Ob397/76; 7Ob562/77; 3Ob130/77; 3Ob42/78 (3Ob43/78); 3Ob92/78; 4Ob381/79; 3Ob49/81; 3Ob136/81; 4Ob380/82; 3Ob85/82; 3Ob80/84; 3Ob4/85; 3Ob8/94; 3Ob215/02t (3Ob321/02f); 3Ob30/05s; 3Ob8/07h; 3Ob8/12s; 3Ob32/12w; 3Ob41/15y; 3Ob132/25w; 2025-11-26): »Für die Bewilligung einer Exekution nach § 355 EO genügt die Behauptung, die verpflichtet Partei habe dem im Exekutionstitel erteilten Auftrag oder Verbot zuwidergehandelt; dem Verpflichteten bleibt es vorbehalten, das Nichtvorhandensein der Voraussetzungen für den Bewilligungsbeschluß mit Klage nach § 36 Z 1 EO geltend zu machen. Zur Bedeutung der von der betreibenden Partei zum Beweise der Richtigkeit ihrer Behauptung angeschlossenen Urkunden.« Einordnung: Impugnationsklage bei der Exekution nach § 355 (Unterlassung, Strafbeschlüsse); § 355 steht in `Unterlassung355`; hier nicht modelliert.
* § 36, OGH **RS0000989** (`ECLI:AT:OGH0002:1973:RS0000989`, 3Ob76/73 (3Ob77/73-3Ob81/73); 3Ob4/74; 3Ob131/75; 3Ob44/77; 3Ob164/79; 3Ob205/07d; 3Ob127/10p; 3Ob132/25w; 2025-11-26): »Die Klage nach § 36 Abs 1 Z 1 EO ist nur aus dem angeführten Grunde (§§ 7 Abs 2, 9 EO) berechtigt, nicht aber, wenn bei der Exekutionsbewilligung sonstige Grundsätze des § 7 EO verletzt wurden und aus diesem Grund Einwendungen nach § 36 EO erhoben werden.« Einordnung: Die Klage nach § 36 Abs 1 Z 1 nur aus den Gründen der §§ 7 Abs 2 und 9 (siehe Spannungen); gerechnet in `klage36` (`Grund36.faelligkeit7Abs2`, `Grund36.rechtsnachfolge9`, `Grund36.anderer`).
* § 36, OGH **RS0000756** (`ECLI:AT:OGH0002:1984:RS0000756`, 3Ob80/84; 4Ob124/93; 3Ob185/94; 3Ob162/00w; 3Ob106/99f; 3Ob19/01t; 3Ob153/03a; 3Ob254/03d; 3Ob261/03h; 7Ob261/04i; 3Ob45/05x; 3Ob131/05v; 3Ob159/06p; 3Ob205/07d; 3Ob129/08d; 3Ob219/09s; 3Ob151/10t; 3Ob235/10w; 3Ob237/10i; 3Ob236/10t; 3Ob190/11d; 3Ob19/12h; 3Ob11/12g; 3Ob133/12y; 3Ob115/13b; 3Ob89/14f; 3Ob242/14f; 3Ob129/16s; 3Ob191/16h; 3Ob118/17z; 3Ob119/17x; 3Ob117/17b; 3Ob1/18w; 3Ob132/25w; 2025-11-26): »Im Impugnationsstreit ist es in erster Linie Sache des Beklagten, das im Exekutionsantrag behauptete Zuwiderhandeln des Verpflichteten zu beweisen. Dies entspricht der Grundregel der Beweislast, dass jede Partei die für ihren Rechtsstandpunkt günstigen Tatsachen beweisen muss. Wer ein Recht für sich in Anspruch nimmt, muss alle rechtsbegründenden Tatsache beweisen. Wer sich hingegen darauf beruft, dass ein Recht nicht wirksam oder wieder beseitigt worden sei, muss die rechtshindernden oder vernichtenden Tatsachen beweisen (Grundsatz der sog. "subjektiven Günstigkeit der Norm").« Einordnung: Beweislast im Impugnationsstreit; nicht modelliert.
* § 37, OGH **RS0001245** (`ECLI:AT:OGH0002:1980:RS0001245`, 3Ob74/80; 3Ob12/87; 3Ob1086/91; 3Ob72/98d; 3Ob233/00m; 3Ob78/02w; 3Ob96/13h; 3Ob206/15p; 4Ob29/16t; 3Ob87/26d; 3Ob124/26w; 2026-09-29): »Eine Beendigung der Exekution liegt dann vor, wenn die Exekution durch Vollzugsmaßnahmen zum vollen Erfolg geführt hat.« Einordnung: Wann eine Exekution beendet ist; Eingabe von `anhaengig35` (Wertung, ob die Exekution beendet ist). Für § 37 nicht modelliert.
* § 37, OGH **RS0001252** (`ECLI:AT:OGH0002:1971:RS0001252`, 3Ob152/70; 3Ob61/71; 3Ob108/71; 3Ob187/73; 5Ob566/76; 7Ob673/78; 7Ob504/79; 3Ob128/80; 6Ob547/81; 3Ob119/81; 3Ob142/83; 3Ob1021/84; 5Ob302/85; 1Ob662/87; 1Ob666/90; 9ObA225/93 (9ObA226/93); 9ObA101/94; 4Ob40/95; 8Ob38/95; 8Ob269/98m; 3Ob197/97k; 8Ob330/99h; 4Ob274/01z; 1Ob138/02d; 8ObA56/03y; 8Ob19/04h; 8Ob11/06k; 7Ob148/08b; 17Ob7/09t; 7Ob268/08z; 7Ob155/09h; 10Ob10/10h; 4Ob207/11m; 5Ob37/13x; 2Ob73/13v; 4Ob197/15x; 7Ob31/16h; 9ObA160/16v; 4Ob109/17h; 7Ob28/18w; 7Ob152/22m; 7Ob56/23w; 7Ob191/23y; 8Ob1/24s; 7Ob58/26v; 2026-06-24): »Zur Schlüssigkeit der Klage bedarf es der Behauptung der rechtserzeugenden Tatsachen in ihr. Der Hinweis auf angeschlossene urkundliche Belege genügt nicht.« Einordnung: Schlüssigkeit der Klage (allgemeines Prozessrecht); nicht modelliert.
* § 37, OGH **RS0022840** (`ECLI:AT:OGH0002:1955:RS0022840`, 1Ob7/54 (1Ob8/54); 5Ob16/71; 7Ob21/73; 4Ob573/78; 1Ob641/81 (1Ob642/81; 1Ob643/81); 7Ob549/82; 1Ob563/84; 2Ob647/84 (2Ob648/84); 4Ob148/84 (4Ob149/84); 1Ob600/86; 7Ob583/92; 4Ob168/93; 4Ob61/95; 1Ob1571/95; 10Ob1535/96; 6Ob167/98x; 6Ob305/98s; 3Ob161/97s; 1Ob198/99w; 10Ob104/00t; 1Ob228/02i; 7Ob251/02s; 3Ob260/02k; 5Ob261/02x; 1Ob223/03f; 8Ob3/07k; 4Ob114/07d; 7Ob218/07w; 10ObS142/07s; 6Ob18/08b; 8ObA43/08v; 1Ob71/09m; 17Ob9/11i; 4Ob8/11x; 5Ob62/11w; 7Ob92/11x; 1Ob153/11y; 9ObA52/12f; 3Ob169/12t; 3Ob90/13a; 10Ob27/15s; 4Ob37/16v; 6Ob129/16p; 9Ob37/17g; 3Ob29/18p; 3Ob160/20f; 4Ob179/23m; 2Ob197/25x; 2025-12-18): »Das Verhalten desjenigen, der sich in einen Prozess eingelassen hat, obwohl er bei nötiger Aufmerksamkeit (§ 1297 ABGB) hätte erkennen müssen, dass der Prozess aussichtslos ist, ist seiner Natur nach rechtswidrig und schuldhaft, sodass es zum Schadenersatz gemäß §§ 1295 ff ABGB verpflichtet.« Einordnung: Schadenersatz wegen aussichtsloser Prozessführung; nicht modelliert.
* § 37, OGH **RS0000907** (`ECLI:AT:OGH0002:1971:RS0000907`, 1Ob42/71; 7Ob152/71; 1Ob570/80 (1Ob571/80); 4Ob503/81; 3Ob134/82; 3Ob136/83; 3Ob87/85; 3Ob58/86; 3Ob29/89; 5Ob33/02t; 3Ob32/04h; 3Ob77/22b; 1Ob240/22h; 3Ob87/25b; 2025-09-24): »Nach ständiger Rechtsprechung umfaßt der Räumungsvollzug alle Personen, die Rechte an dem zu räumenden Bestandgegenstand lediglich vom Verpflichteten ableiten. Gleiches gilt für andere Räumungsverpflichtungen. Nur solche Personen fallen nicht unter § 568 ZPO, die selbständige Rechte auf Grund eines zwischen ihnen und der betreibenden Partei bestehenden direkten Rechtsverhältnissen haben. Aber auch ihnen steht nur die Möglichkeit offen, dem Räumungsvollzug mit einer Widerspruchsklage nach § 37 EO zu begegnen.« Einordnung: Personen, die der Räumungsvollzug erfasst (§ 349); nicht modelliert.
* § 37, OGH **RS0001266** (`ECLI:AT:OGH0002:1932:RS0001266`, 3Ob140/32; 7Ob139/75; 3Ob28/77; 3Ob114/82; 3Ob90/91; 3Ob33/07k; 3Ob32/07p; 3Ob16/13v; 3Ob32/25i; 2025-06-24): »Die Entscheidung über die Unzulässigkeit der Exekution hat nur die Beseitigung der Exekution zum Gegenstande, nicht aber das materielle Recht des Widerspruchsklägers. Hat das als Exekutionsgericht einschreitende Bezirksgericht im Widerspruchsstreit auch über einen mit geltend gemachten Ausfolgungsanspruch entschieden, so ist das Verfahren trotz § 51 EO nicht nichtig.« Einordnung: Gegenstand der Entscheidung ist nur die Beseitigung der Exekution: Folge ist die Einstellung (`einstellungNachKlage35`); der Ausfolgungsanspruch ist nicht modelliert.
* § 37, OGH **RS0001308** (`ECLI:AT:OGH0002:1973:RS0001308`, 6Ob6/73; 5Ob599/84; 1Ob220/99f; 7Ob99/22t; 2022-08-24): »Der Anspruch des Eigentümers einer beim Verpflichteten gepfändeten Sache gegen den Gläubiger, der aus dieser Sache Befriedigung erlangt hat, ist nach § 1041 ABGB zu beurteilen. Die Unterlassung der Widerspruchsklage gem § 37 EO bewirkt nicht den Verlust aller Ansprüche desjenigen, dessen Eigentum zu Unrecht im Exekutionsverfahren verwertet worden ist.« Einordnung: Bereicherungsanspruch des Eigentümers ohne Widerspruchsklage; nicht modelliert.
* § 37, OGH **RS0112648** (`ECLI:AT:OGH0002:1999:RS0112648`, 3Ob270/99y (3Ob271/99w, 3Ob272/99t); 3Ob112/20x; 2020-10-08): »Haben die Vorinstanzen über einen Aufschiebungsantrag entschieden, der nicht vom Verpflichteten, sondern gemäß § 42 Abs 1 Z 5 EO von einer Exszindierungsklägerin (§ 37 EO) gestellt worden war, ist der Verpflichtete nicht zu einem Rechtsmittel legitimiert, wenn der überhaupt nicht von ihm gestellte Aufschiebungsantrag teilweise abgewiesen wurde.« Einordnung: Rechtsmittellegitimation beim Aufschiebungsantrag der Widerspruchsklägerin (§ 42 Abs 1 Z 5); nicht modelliert.
* § 37, OGH **RS0001807** (`ECLI:AT:OGH0002:1982:RS0001807`, 3Ob152/82; 3Ob100/20g; 2020-09-02): »Unter "Einstellung" der Anlaßexekution ist die rechtskräftig gewordene Einstellung der Exekution zu verstehen. Das Rechtsschutzinteresse fällt erst durch den Eintritt der Rechtskraft des Einstellungsbeschlusses weg (hier: Exekution nach § 36 EO).« Einordnung: ‚Einstellung‘ der Anlassexekution ist die rechtskräftige; Rechtsschutzinteresse an der Klage; nicht modelliert.
* § 37, OGH **RS0133102** (`ECLI:AT:OGH0002:2020:RS0133102`, 3Ob22/20m; 2020-04-08): »Die auf § 149 IO gestützte Behauptung, das Zwangspfandrecht sei zu löschen, weil die Sachhaftung des Verpflichteten für die betriebene Forderung wegen eines vorrangigen Pfandrechts im Wert der Liegenschaft überhaupt keine Deckung finde, kann nicht mit Einstellungsantrag, sondern mit Oppositionsklage geltend gemacht werden.« Einordnung: Ein Grund nach § 149 IO ist mit Oppositionsklage geltend zu machen (`einwendung35`; ob er den Anspruch aufhebt, ist Wertung der Eingabe). Nicht eigens modelliert.
* § 38, OGH **RS0000988** (`ECLI:AT:OGH0002:1929:RS0000988`, 2Ob1017/29; 1929-11-05): »Die auf ein Versprechen, eine bestimmte Sache nicht in Exektuion zu ziehen, gegründete Klage auf Unzulässigkeit der Exekution ist keine Klage nach § 37 EO.« Einordnung: Unter § 38 verzeichnet, betrifft § 37 (siehe Spannungen); gerechnet in `widerspruch37` mit `Grundlage37.versprechen`.

## Spannungen

### Die Oppositionsklage setzt eine bei Schluss der Verhandlung bewilligte, nicht beendete Exekution voraus
**Art:** Ergänzung

**Wortlaut:** § 35 Abs 1 Satz 1 EO: „Gegen den Anspruch, zu dessen Gunsten Exekution bewilligt wurde, können im Zuge des Exekutionsverfahrens nur insofern Einwendungen erhoben werden, als diese auf den Anspruch aufhebenden oder hemmenden Tatsachen beruhen, die erst nach Entstehung des diesem Verfahren zugrunde liegenden Exekutionstitels eingetreten sind.“ (`NOR40233549`)

**Rechtsprechung:** OGH RS0001465, zuletzt 2026: »Die Vollstreckungsgegenklage bekämpft den Anspruch nur im Zusammenhang mit einer diesen Anspruch verfolgenden Exekution, sie setzt daher die Anhängigkeit einer solchen voraus.« OGH RS0001454, zuletzt 2026: »Nach § 35 Abs 1 EO können Einwendungen im Zuge eines Exekutionsverfahrens nur gegen den Anspruch erhoben werden, zu dessen Gunsten die Exekution bewilligt wurde. Maßgeblicher Zeitpunkt ist der Schluss der mündlichen Verhandlung in erster Instanz; spätestens in diesem Augenblick muss die Exekution in Ansehung des nach § 35 EO bekämpften Anspruches bewilligt sein (§ 406 ZPO), widrigens die Klage abzuweisen ist.«

**Modell:** `anhaengig35` rechnet beide Sichten: Der Wortlaut nennt keinen Zeitpunkt und keine Folge (‚nicht geregelt‘); nach der Rechtsprechung ist die Klage abzuweisen (`ausgeschlossen`), wenn die Exekution am Schluss der Verhandlung nicht bewilligt oder schon beendet ist (Beendigung nach RS0012385), am selben Tag `offen` (`anhaengig35_sichten`).

### Impugnationsklage auch, wenn der Rekurs möglich wäre
**Art:** Ergänzung

**Wortlaut:** § 36 Abs 1 Satz 1 EO: „so hat er seine bezüglichen Einwendungen, falls sie nicht mittels Rekurs gegen die Exekutionsbewilligung angebracht werden können, im Wege der Klage geltend zu machen.“ (`NOR40234033`)

**Rechtsprechung:** OGH RS0000938, zuletzt 2026: »Eine Exekutionsbewilligung kann bei Fehlen der Voraussetzungen des § 7 Abs 2 (nicht Abs 1 !) und § 9 EO auch dann mit Klage nach § 36 Abs 1 Z 1 EO bekämpft werden, wenn die entsprechenden Einwendungen mittels Rekurses gegen die Exekutionsbewilligung hätten angebracht werden können.«

**Modell:** `klage36` rechnet beide Sichten: Für die Gründe der §§ 7 Abs 2 und 9 sagt der Wortlaut bei möglichem Rekurs nichts (‚nicht geregelt‘), nach der Rechtsprechung ist die Klage gegeben (`besteht`); `klageBeide36` gibt `offen` (`klage36_sichten`).

### Die Impugnationsklage ist auf die Gründe des § 36 Abs 1 beschränkt
**Art:** Einschränkung

**Wortlaut:** § 36 Abs 1 Satz 1 EO: „Wenn der Verpflichtete bestreitet:“ (`NOR40234033`), mit den Gründen der Z 1 bis 3.

**Rechtsprechung:** OGH RS0000072, zuletzt 2026: »Die Frage, ob die Exekutionsbewilligung durch den Exekutionstitel gedeckt ist, kann nicht Gegenstand einer Impugnationsklage sein; diese ist vielmehr auf die im § 36 Abs 1 EO angeführten Einwendungen beschränkt.« OGH RS0000989, zuletzt 2025: »Die Klage nach § 36 Abs 1 Z 1 EO ist nur aus dem angeführten Grunde (§§ 7 Abs 2, 9 EO) berechtigt, nicht aber, wenn bei der Exekutionsbewilligung sonstige Grundsätze des § 7 EO verletzt wurden und aus diesem Grund Einwendungen nach § 36 EO erhoben werden.« Ebenso OGH RS0000327 (Verstoß gegen § 7 Abs 1 nur mit Rekurs oder Einstellungsantrag).

**Modell:** Für einen nicht genannten Grund, auch die Deckung der Bewilligung durch den Titel (`Grund36.deckung7Abs1`), sagt der Wortlaut nichts (‚nicht geregelt‘); nach der Rechtsprechung ist die Klage `ausgeschlossen` (`klage36`, `klage36_sichten`). Die Einstellung nach § 39 Abs 1 Z 10 rechnet `Einstellung39.einstellung39`.

### Ein Versprechen, nicht zu exekutieren, begründet keine Widerspruchsklage
**Art:** Einschränkung

**Wortlaut:** § 37 Abs 1 EO: „Gegen die Exekution kann auch von einer dritten Person Widerspruch erhoben werden, wenn dieselbe an einem durch die Exekution betroffenen Gegenstande, an einem Teil eines solchen oder an einzelnen Gegenständen des Zubehöres einer in Exekution gezogenen Liegenschaft ein Recht behauptet, welches die Vornahme der Exekution unzulässig machen würde.“ (`NOR40237068`)

**Rechtsprechung:** OGH RS0000988, Entscheidung von 1929: »Die auf ein Versprechen, eine bestimmte Sache nicht in Exektuion zu ziehen, gegründete Klage auf Unzulässigkeit der Exekution ist keine Klage nach § 37 EO.«

**Modell:** `widerspruch37` rechnet beide Sichten: Nach dem Wortlaut entscheidet die Wertung, ob das behauptete Recht die Exekution unzulässig machen würde; nach der Rechtsprechung ist die auf ein Versprechen gestützte Klage keine nach § 37 (‚nicht geregelt‘, `widerspruch37_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gerichtliche Entscheidung (§ 35 Abs 1 Satz 2):** Ob die gerichtliche Aufkündigung und der Schiedsspruch gerichtliche Entscheidungen sind, sagt der Text nicht (`gerichtlich35`: `offen`); ebenso bei den Titeln nach § 1 Z 12 und 14, die neben Bescheiden der Verwaltungsbehörden auch Erkenntnisse und Beschlüsse der Verwaltungsgerichte, des VwGH und des VfGH bzw. Entscheidungen eines Gerichts umfassen (`Exekutionstitel1.Akt1.verwaltungsakt`, `Exekutionstitel1.Akt1.verwaltungsstrafe`). Weichen die Zeitpunkte ab, ist das Ergebnis `offen` (`einwendung35_beispiele`).
* **Behörde, von der der Titel ausgegangen ist (§ 35 Abs 2 Satz 5):** Ob ein Verwaltungsgericht, der VwGH, der VfGH oder ein Gericht eine solche ‚Behörde‘ ist, sagt der Text nicht: Für die Titel nach § 1 Z 12 und 14 ist `behoerdentitel35` `offen`; die Stelle ist dann bei der Behörde und beim Bewilligungsgericht `offen` (`stelle35_beispiele`, `behoerdentitel35_einteilung`).
* **Behördentitel in einer Arbeitsrechts- oder Unterhaltssache (§ 35 Abs 2):** Welcher Satz vorgeht, sagt der Text nicht (`stelle35`: `offen`).
* **§ 36 Abs 2 und § 35 Abs 2:** § 36 nennt weder die Behörde noch das Bewilligungsgericht für eine Unterhaltssache ohne zuständiges österreichisches Gericht (`stelle35_und_36`); für die übrigen Titel rechnen beide gleich (`stelle36_wie_35`).
* **Bezugstag des Verzichts ‚für eine einstweilen noch nicht abgelaufene Frist‘ (§ 36 Abs 1 Z 3):** An welchem Tag die Frist noch laufen muss, sagt der Text nicht: am Tag der Bewilligung oder am Tag der Entscheidung über die Klage (Lesart `Bezugstag35`, ohne Voreinstellung); gerechnet werden beide, wo sie abweichen `offen` (`verzichtBeide35`, `verzichtBezugstag35_beispiel`). Ebenso in § 39 Abs 1 Z 6 und § 40 Abs 1 (`Einstellung39`).
* **Verzicht und Fälligkeit an einem Feiertag (§ 36 Abs 1 Z 1 und 3):** Ob sich ein vereinbartes Ende verschiebt, sagt der Text nicht: offener Rahmen bis § 903 ABGB (`verzichtWirkt35_feiertag`); für die Fälligkeit wie § 7 Abs 2 (`faelligkeitBestritten36_feiertag`).
* **Derselbe Tag (§ 35 Abs 1, Abs 3, § 37 Abs 3):** Ob eine Tatsache am Tag der Entstehung des Titels, der ersten Geltendmachung oder des Vollzugsbeginns davor oder danach liegt, ist nicht Eingabe (`nachTag35`: `offen`).
* **‚wenngleich die Streitsache sonst zur sachlichen Zuständigkeit eines Gerichtshofes gehören würde‘ (§ 38 Abs 1):** Muss die Klage beim Bezirksgericht angebracht werden, ist es zuständig, auch wenn die Jurisdiktionsnorm den Gerichtshof bestimmte (`sachlich38_bezirksgericht`, `sachlich38_gegen_jn`).

## Befunde

Das Modul `Einwendungen35` bildet §§ 35 bis 38 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Zeitpunkt (`nachTag35_grenze`, `einwendung35_beispiele`):** Gerichtlicher Vergleich vom 1. 6. 2026: Zahlung am 31. 5. präkludiert (`ausgeschlossen`), am 1. 6. `offen`, am 2. 6. nicht. Urteil vom 1. 6. 2026 nach Schluss der Verhandlung am 15. 5.: Zahlung am 20. 5. nicht präkludiert (Satz 2), beim Vergleich mit denselben Tagen schon.
* **Stelle (`stelle35_beispiele`, `stelle35_und_36`, `stelle36_wie_35`):** Für alle Titel, die keine Behördentitel sind, alle Sachen und Stellen rechnen § 35 Abs 2 und § 36 Abs 2 gleich, außer in einer Unterhaltssache ohne zuständiges österreichisches Gericht. Rückstandsausweis: Opposition bei der Behörde, Impugnation beim Bewilligungsgericht. Bescheid oder Erkenntnis nach § 1 Z 12 in einer anderen Sache: bei der Behörde und beim Bewilligungsgericht `offen`.
* **Gleichzeitige Geltendmachung (`gleichzeitig35_grenze`, `gleichzeitig35_unterhalt`, `gleichzeitig35_ausser_unterhalt`):** Erste Klage am 10. 11. 2026: eine nicht gleichzeitig erhobene Einwendung aus einer Tatsache vom 9. 11. ist ausgeschlossen, vom 10. 11. `offen`, vom 11. 11. nicht. In Unterhaltssachen nimmt § 35 Abs 3 Satz 2 die Änderung der Verhältnisse aus, § 36 Abs 2 Satz 4 (nur der erste Satz) nicht.
* **Bezugstag des Verzichts (`verzichtBezugstag35_beispiel`, `klage36_sichten`):** Verzicht bis Montag, 30. 11. 2026, Bewilligung am 20. 11., Entscheidung über die Klage am 15. 12.: zur Bewilligung läuft die Frist noch, zur Entscheidung ist sie abgelaufen; die Impugnationsklage ist ohne Rekurs `offen`. Entscheidung am 30. 11.: `besteht`.
* **Verzicht und Fälligkeit mit Feiertag (`verzichtWirkt35_feiertag`, `faelligkeitBestritten36_feiertag`):** Verzicht bis Dienstag, 8. 12. 2026: am 8. 12. wirksam, am 9. 12. `offen`, am 10. 12. nicht. Fällig laut Titel am 8. 12. 2026: Bewilligung am 7. 12. begründet die Einwendung, am 8. und 9. 12. `offen`, am 10. 12. nicht.
* **Widerspruch (`widerspruch37_sichten`, `streitgenossen37_beispiele`, `gericht37_grenze`):** Vollzugsbeginn am 10. 11. 2026: Klage am 9. 11. beim Gericht der Bewilligung, am 11. 11. beim Exekutionsgericht, am 10. 11. bei beiden `offen` (außer sie sind dasselbe).
* **Zuständigkeit mit der Jurisdiktionsnorm (`sachlich38_gegen_jn`, `gerichtsbarkeit38_beispiele`):** Streitwert 20 000 Euro: nach der Jurisdiktionsnorm der Gerichtshof, nach § 38 Abs 1 das Bezirksgericht. Eine wirksame Vereinbarung nach § 104 Abs 1 JN begründet die inländische Gerichtsbarkeit nicht, außer nach Abs 3 ist ausdrücklich anderes bestimmt; ebenso die Einlassung nach § 104 Abs 3 JN.
* **Einstellung (`einstellungNachKlage35_beispiele`):** Nach §§ 35 Abs 4, 36 Abs 3 und 37 Abs 4 nur nach rechtskräftiger ganzer Stattgebung; bei teilweiser Stattgebung schränkt § 41 Abs 1 ein (`Einstellung39.massnahme41`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = `besteht`, ‚nur insofern‘, ‚bei sonstigem Ausschluss‘ und ‚nicht anzuwenden‘ = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. Ob eine Tatsache den Anspruch aufhebt oder hemmt, ob ein Recht die Exekution unzulässig machen würde und ob Unions- oder Völkerrecht abweicht, sind Wertungen der Eingabe.
* Der Bezugstag des Verzichts nach § 36 Abs 1 Z 3 ist Lesart (Tag der Bewilligung oder der Entscheidung, beide gerechnet); dass die Entscheidung nicht vor der Bewilligung liegt, wird nicht geprüft. Tage als `KalenderTag`; die Reihenfolge innerhalb eines Tages ist nicht Eingabe.
* Für § 38 Abs 1 gilt im Übrigen die Jurisdiktionsnorm (`JN.Zustaendigkeit.sachlichZustaendig`); die Gerichtsstandsvereinbarung und die Einlassung nach § 104 JN sind über `JN.Zustaendigkeit.Gerichtsstandslage` Eingabe.

## Mutationstest

Nachlauf nach dem Review (voller Lauf, `tools/mutiere.py` mit `-j 2`): 131 Mutanten, 116 gültig, 113 getötet, 3 überlebt, 15 ungültig. Die drei Überlebenden sind gleichwertig (siehe unten); die geänderten Definitionen `gerichtlich35`, `behoerdentitel35`, `stelle35`, `genannt36`, `klage36`, `klageBeide36` und die neue `verzichtBeide35` haben keinen weiteren Überlebenden.

Erster Lauf (vor dem Review): `tools/mutiere.py` mit `-j 1`: 120 Mutanten, 108 gültig, 88 getötet, 20 überlebt, 12 ungültig. Danach getötet mit neuen Teilsätzen: die 16 Überlebenden in `gerichtlich35` (eine andere Einteilung eines Titels, die in keinem Beispiel vorkam; `gerichtlich35_einteilung` nennt jetzt jeden Konstruktor von `Exekutionstitel1.Akt1`) und die verneinte Belehrung in `gerichtsbarkeit38` (`gerichtsbarkeit38_beispiele`, Einlassung nach Belehrung ohne Vertretung). Nachprüfung als Handmutanten (Kopien unter `~/scratch/eo/tmp-Einwendungen35/`): getötet.

Gleichwertig und deshalb überlebend im Nachlauf (3): `einwendung35` und `anhaengig35` mit vertauschten Gliedern des Kleene-‚und‘ (kommutativ), `genannt36` mit vertauschtem Tag der Bewilligung und der Entscheidung (`verzichtBeide35` ist in den beiden Tagen symmetrisch: Vertauschen tauscht nur die beiden Lesarten, und gleich oder `offen` hängt nicht von der Reihenfolge ab). Im ersten Lauf überlebte statt `genannt36` noch `klageBeide36` mit vertauschten Sichten (`Zustaendigkeit5b.beide5b` ist symmetrisch).

Handmutanten für `verzichtLesart35`, das keinen gültigen Werkzeug-Mutanten hat: vertauschte Tage der beiden Lesarten und der Tag der Bewilligung für beide Lesarten; beide getötet (`verzichtBezugstag35_beispiel`, Kopien unter `~/scratch/eo/tmp-Einwendungen35/`). Handmutanten für `faelligkeitBestritten36`, das ebenfalls keinen gültigen Werkzeug-Mutanten hat: ohne die Verneinung von `Bewilligung7.eingetreten7` und mit festem `offen`; beide getötet (`faelligkeitBestritten36_feiertag`).

## Nicht modelliert

Alle Stellen der §§ 35 bis 38 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Als Eingabe statt gerechnet: ob eine Tatsache den Anspruch aufhebt oder hemmt, wann der Verpflichtete von ihr im Titelverfahren Gebrauch machen konnte, ob die Partei zur Zeit der ersten Geltendmachung imstande war, sie vorzubringen, und ob ein Rekurs gegen die Bewilligung möglich ist.

Nicht abgebildet sind der Rekurs neben der Oppositionsklage, die Impugnationsklage bei der Exekution nach § 355 (sieben Rechtssätze zu § 36), die Beweislast, der Schadenersatz und die Bereicherung, das Verhältnis zur Feststellungsklage und die übrigen als ‚nicht modelliert‘ eingeordneten Rechtssätze.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 36, 37, 38 EO, OGH RS0001465, RS0001454, RS0000938, RS0000072, RS0000989, RS0000988 | `einwendung35_beispiele`, `anhaengig35_sichten`, `stelle35_und_36`, `gleichzeitig35_unterhalt`, `klage36_sichten`, `widerspruch37_sichten`, `sachlich38_gegen_jn`

namespace AustrianLawLean.EO.Einwendungen35

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Exekutionstitel1 (Akt1)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsart Gerichtsstandslage Sonderzuweisung)

/-! ## Zeitpunkt der Tatsachen (§ 35 Abs 1) -/

/-- Ist der Tag `tag` nach dem Stichtag `stichtag`? Danach `ja`, davor `nein`, am selben Tag `offen` (die Reihenfolge innerhalb eines Tages ist nicht Eingabe).
    * Keine Stelle des Gesetzes; Baustein zu § 35 Abs 1, § 37 Abs 3 und § 40 Abs 1. -/
def nachTag35 (stichtag tag : KalenderTag) : Wertung :=
  if stichtag.val.toTag < tag.val.toTag then .ja
  else if tag.val.toTag < stichtag.val.toTag then .nein
  else .offen

/-- **§ 35 Abs 1 Satz 2 (Verweis auf `Exekutionstitel1.Akt1`):** Besteht der Exekutionstitel in einer gerichtlichen Entscheidung? Urteile und Beschlüsse der Zivilgerichte, Zahlungsauftrag, Unterlassungsauftrag, Zahlungsbefehl, Übergabeauftrag, Beschlüsse außer Streitsachen und im Insolvenz- und Restrukturierungsverfahren, Erkenntnisse der Strafgerichte und Geldstrafen der Gerichte: `ja`. Vergleiche, Notariatsakt, Eintragung in das Anmeldungsverzeichnis, die Entscheidung einer Verwaltungsbehörde über einen privatrechtlichen Anspruch (§ 1 Z 10), der Bescheid eines Versicherungsträgers, Zahlungsauftrag und Rückstandsausweis über Abgaben (Z 13): `nein`. `offen` (Wortlautfrage): die gerichtliche Aufkündigung (eine Erklärung des Bestandgebers durch das Gericht), der Spruch eines Schiedsgerichts, die Titel nach § 1 Z 12 (`Akt1.verwaltungsakt`: auch Erkenntnisse und Beschlüsse der Verwaltungsgerichte, des VwGH und des VfGH) und Z 14 (`Akt1.verwaltungsstrafe`: auch Entscheidungen eines Gerichts über Geldstrafe, Geldbuße oder Kostenersatz); der Konstruktor unterscheidet nicht, ob eine Verwaltungsbehörde oder ein Gericht entschieden hat, und ob die Entscheidung eines Verwaltungsgerichts eine ‚gerichtliche Entscheidung‘ im Sinn des Satzes 2 ist, sagt der Text nicht.
    * @key p35/abs1/satz2 -/
def gerichtlich35 : Akt1 → Wertung
  | .urteil _ _ => .ja
  | .zahlungsauftragWechsel _ => .ja
  | .unterlassungsauftrag _ _ => .ja
  | .zahlungsbefehl _ => .ja
  | .aufkuendigung _ _ => .offen
  | .uebergabeauftrag _ => .ja
  | .vergleichVorGericht _ _ => .nein
  | .ausserstreitbeschluss _ => .ja
  | .insolvenzbeschluss _ _ => .ja
  | .anmeldungsverzeichnis _ => .nein
  | .strafgerichtserkenntnis _ _ => .ja
  | .geldstrafeDesGerichts _ => .ja
  | .verwaltungsentscheidungPrivatrecht _ _ => .nein
  | .bescheidDesVersicherungstraegers => .nein
  | .verwaltungsakt _ _ => .offen
  | .zahlungsauftragAbgaben _ => .nein
  | .rueckstandsausweis _ _ => .nein
  | .verwaltungsstrafe _ _ => .offen
  | .vergleichVorOrgan _ => .nein
  | .schiedsspruch _ => .offen
  | .schiedsvergleich => .nein
  | .notariatsakt _ => .nein
  | .restrukturierungsbeschluss _ => .ja

/-- **§ 35 Abs 1:** Ist die Tatsache vom Tag `tatsache` ‚erst nach‘ dem maßgeblichen Zeitpunkt eingetreten? Maßgeblich ist die Entstehung des Titels (Satz 1, Tag `entstehung`); besteht der Titel in einer gerichtlichen Entscheidung (`gerichtlich35`), der Tag `gebrauchBis`, bis zu dem der Verpflichtete von der Tatsache im vorausgegangenen Verfahren wirksam Gebrauch machen konnte (Satz 2). Ist offen, ob eine gerichtliche Entscheidung vorliegt, gilt das Ergebnis beider Zeitpunkte, wenn es gleich ist, sonst `offen`.
    * @key p35/abs1/satz1
    * @key p35/abs1/satz2 -/
def nachStichtag35 (a : Akt1) (entstehung gebrauchBis tatsache : KalenderTag) : Wertung :=
  match gerichtlich35 a with
  | .ja => nachTag35 gebrauchBis tatsache
  | .nein => nachTag35 entstehung tatsache
  | .offen =>
    if nachTag35 gebrauchBis tatsache = nachTag35 entstehung tatsache then nachTag35 entstehung tatsache else .offen

/-- **§ 35 Abs 1 Satz 1:** Kann die Einwendung gegen den Anspruch erhoben werden? ‚nur insofern‘, als sie auf den Anspruch aufhebenden oder hemmenden Tatsachen beruht (Wertung), die erst nach dem maßgeblichen Zeitpunkt eingetreten sind (`nachStichtag35`): notwendige Bedingung; fehlt eines, `ausgeschlossen`, sonst ‚nicht geregelt‘ (ob die Einwendung begründet ist, entscheidet der Prozess). Ein Mangel beim Zustandekommen des Titels liegt nie nach seiner Entstehung (vgl. OGH RS0001889).
    * @key p35/abs1/satz1
    * @key p35/abs1/satz2 -/
def einwendung35 (a : Akt1) (entstehung gebrauchBis tatsache : KalenderTag) (aufhebendOderHemmend : Wertung) : Ausgang :=
  notwendigeBedingung (Wertung.und aufhebendOderHemmend (nachStichtag35 a entstehung gebrauchBis tatsache))

/-- **OGH RS0001465 und RS0001454 (zu § 35 Abs 1, je Sicht):** Setzt die Oppositionsklage eine anhängige Exekution voraus? Nach der **Rechtsprechung** muss die Exekution spätestens am Schluss der mündlichen Verhandlung erster Instanz (Tag `schluss`) bewilligt sein (Tag `bewilligtAm`, `none`: nicht bewilligt), sonst ist die Klage abzuweisen (`ausgeschlossen`); am selben Tag `offen`. Ist die Exekution beendet (zum vollen Erfolg geführt, OGH RS0012385; Wertung), ist sie nicht mehr anhängig (Folgerung aus beiden Rechtssätzen): `ausgeschlossen`. Der **Wortlaut** des § 35 Abs 1 setzt die Bewilligung voraus (‚zu dessen Gunsten Exekution bewilligt wurde‘), nennt aber keinen Zeitpunkt und keine Folge: ‚nicht geregelt‘.
    * Keine eigene Stelle; Rechtssätze zu § 35 Abs 1 Satz 1. -/
def anhaengig35 (s : Sicht5b) (bewilligtAm : Option KalenderTag) (schluss : KalenderTag) (beendet : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    let bewilligt : Wertung := match bewilligtAm with
      | none => .nein
      | some b => Wertung.nicht (nachTag35 schluss b)
    notwendigeBedingung (Wertung.und bewilligt (Wertung.nicht beendet))

/-! ## Gericht und Weg (§ 35 Abs 2, § 36 Abs 2) -/

/-- In welcher Sache der Exekutionstitel ergangen ist (§ 35 Abs 2, § 36 Abs 2). -/
inductive Sache35 where
  /-- In einer Arbeitsrechtssache nach § 50 ASGG. -/
  | arbeitsrecht50ASGG
  /-- In einer Unterhaltssache; ob für sie ein österreichisches Gericht zuständig ist (Tatfrage). -/
  | unterhalt (oesterreichischesGerichtZustaendig : Bool)
  /-- In einer anderen Sache. -/
  | andere
  deriving DecidableEq, Repr

/-- Wo die Einwendungen geltend zu machen sind (§ 35 Abs 2, § 36 Abs 2). -/
inductive Stelle35 where
  /-- Das Gericht, das die Exekution in erster Instanz bewilligt hat. -/
  | bewilligungsgericht
  /-- Das Gericht, bei dem der Prozess in erster Instanz anhängig war. -/
  | prozessgericht
  /-- Das für die Unterhaltssache zuständige Gericht, in der dafür vorgesehenen Verfahrensart. -/
  | unterhaltsgericht
  /-- Die Behörde, von der der Exekutionstitel ausgegangen ist. -/
  | behoerde
  deriving DecidableEq, Repr

/-- **§ 35 Abs 2 Satz 5 (Verweis auf § 1 Z 10 und 12 bis 14):** Stützt sich der Anspruch auf einen der dort angeführten Titel, der von einer ‚Behörde‘ ausgegangen ist, bei der die Einwendungen anzubringen sind? Gerechnet über die Konstruktoren von `Exekutionstitel1.Akt1`: Entscheidung einer Verwaltungsbehörde über einen privatrechtlichen Anspruch (Z 10), Zahlungsauftrag und Rückstandsausweis (Z 13): `ja`. Bescheid, Erkenntnis oder Beschluss (Z 12, `Akt1.verwaltungsakt`) und Geldstrafe, Geldbuße oder Kostenersatz (Z 14, `Akt1.verwaltungsstrafe`): `offen`, denn diese Konstruktoren umfassen auch Entscheidungen der Verwaltungsgerichte, des VwGH und des VfGH bzw. eines Gerichts, und ob ein Gericht die ‚Behörde, von welcher der Exekutionstitel ausgegangen ist‘ sein kann, sagt der Text nicht. Alle anderen Titel: `nein`.
    * @key p35/abs2/satz5 -/
def behoerdentitel35 : Akt1 → Wertung
  | .verwaltungsentscheidungPrivatrecht _ _ => .ja
  | .verwaltungsakt _ _ => .offen
  | .zahlungsauftragAbgaben _ => .ja
  | .rueckstandsausweis _ _ => .ja
  | .verwaltungsstrafe _ _ => .offen
  | _ => .nein

/-- **§ 35 Abs 2:** Sind die Einwendungen bei der Stelle `bei` geltend zu machen? Behördentitel (Satz 5, `behoerdentitel35`): bei der Behörde, von der der Titel ausgegangen ist. Arbeitsrechtssache nach § 50 ASGG (Satz 2): beim Prozessgericht erster Instanz. Unterhaltssache (Satz 3): beim für diese Sache zuständigen Gericht; ist kein österreichisches Gericht zuständig (Satz 4), beim Bewilligungsgericht, wenn sich aus Unions- oder Völkerrecht nichts Abweichendes ergibt (`abweichend`: Wertung; `ja`: das Unions- oder Völkerrecht entscheidet, ‚nicht geregelt‘). Sonst (Satz 1) beim Bewilligungsgericht im Wege der Klage, unbeschadet eines Rekurses gegen die Bewilligung (der Rekurs ist hier nicht modelliert). Ein Behördentitel in einer Arbeitsrechts- oder Unterhaltssache: welcher Satz vorgeht, sagt der Text nicht (`offen` für beide Stellen). Ist offen, ob ein Behördentitel vorliegt (`behoerdentitel35`), gilt das Ergebnis beider Rechnungen, wenn es gleich ist, sonst `offen`. Für jede nicht genannte Stelle ‚nicht geregelt‘.
    * @key p35/abs2/satz1
    * @key p35/abs2/satz2
    * @key p35/abs2/satz3
    * @key p35/abs2/satz4
    * @key p35/abs2/satz5 -/
def stelle35 (a : Akt1) (sache : Sache35) (abweichend : Wertung) (bei : Stelle35) : Ausgang :=
  let nachSache : Stelle35 → Ausgang := fun b => match sache with
    | .arbeitsrecht50ASGG => if b = .prozessgericht then .besteht else .nichtGeregelt
    | .unterhalt true => if b = .unterhaltsgericht then .besteht else .nichtGeregelt
    | .unterhalt false =>
      if b = .bewilligungsgericht then
        (match abweichend with
          | .ja => .nichtGeregelt
          | .nein => .besteht
          | .offen => .offen)
      else .nichtGeregelt
    | .andere => if b = .bewilligungsgericht then .besteht else .nichtGeregelt
  let alsBehoerde : Ausgang :=
    if sache = .andere then (if bei = .behoerde then .besteht else .nichtGeregelt)
    else if bei = .behoerde ∨ nachSache bei ≠ .nichtGeregelt then .offen else .nichtGeregelt
  match behoerdentitel35 a with
  | .ja => alsBehoerde
  | .nein => nachSache bei
  | .offen => if alsBehoerde = nachSache bei then alsBehoerde else .offen

/-- **§ 36 Abs 2 Satz 1 bis 3:** Ist die Klage bei der Stelle `bei` anzubringen? Beim Bewilligungsgericht (Satz 1), in einer Arbeitsrechtssache nach § 50 ASGG beim Prozessgericht (Satz 2), in einer Unterhaltssache beim für diese Sache zuständigen Gericht (Satz 3). Anders als § 35 Abs 2 nennt § 36 weder die Behörde noch das Bewilligungsgericht für eine Unterhaltssache ohne zuständiges österreichisches Gericht: dann ‚nicht geregelt‘.
    * @key p36/abs2/satz1
    * @key p36/abs2/satz2
    * @key p36/abs2/satz3 -/
def stelle36 (sache : Sache35) (bei : Stelle35) : Ausgang :=
  match sache with
  | .arbeitsrecht50ASGG => if bei = .prozessgericht then .besteht else .nichtGeregelt
  | .unterhalt true => if bei = .unterhaltsgericht then .besteht else .nichtGeregelt
  | .unterhalt false => .nichtGeregelt
  | .andere => if bei = .bewilligungsgericht then .besteht else .nichtGeregelt

/-! ## Gleichzeitige Geltendmachung (§ 35 Abs 3, § 36 Abs 2 Satz 4) -/

/-- **§ 35 Abs 3 Satz 1:** War die verpflichtete Partei imstande, die Einwendung zur Zeit der ersten Geltendmachung bei Gericht oder des Einschreitens bei der Behörde (Tag `erste`) vorzubringen? Ist die Tatsache (Tag `tatsache`) erst danach eingetreten, `nein`; am selben Tag `offen`; davor entscheidet die Wertung `sonstImstande` (etwa Kenntnis).
    * @key p35/abs3/satz1 -/
def imstande35 (erste tatsache : KalenderTag) (sonstImstande : Wertung) : Wertung :=
  match nachTag35 erste tatsache with
  | .ja => .nein
  | .offen => Wertung.und .offen sonstImstande
  | .nein => sonstImstande

/-- **§ 35 Abs 3 Satz 1, auch nach § 36 Abs 2 Satz 4:** Ist eine Einwendung ausgeschlossen, weil sie nicht gleichzeitig mit den anderen geltend gemacht wurde? Wurde sie gleichzeitig geltend gemacht, ‚nicht geregelt‘; sonst ‚bei sonstigem Ausschluss‘: `ausgeschlossen`, wenn die Partei sie zur Zeit der ersten Geltendmachung vorzubringen imstande war (`imstande35`). § 36 Abs 2 Satz 4 wendet nur diesen ersten Satz auf die Impugnationsklage an (ohne die Ausnahme des Satzes 2).
    * @key p35/abs3/satz1
    * @key p36/abs2/satz4 -/
def gleichzeitig35Satz1 (gleichzeitigGeltendGemacht : Bool) (erste tatsache : KalenderTag) (sonstImstande : Wertung) : Ausgang :=
  if gleichzeitigGeltendGemacht then .nichtGeregelt else ausschlussWenn (imstande35 erste tatsache sonstImstande)

/-- **§ 35 Abs 3 (beide Sätze):** wie `gleichzeitig35Satz1`; das gilt nicht (Satz 2) in Unterhaltssachen, soweit die zum Unterhalt verpflichtete Person eine Änderung der Verhältnisse einwendet, aufgrund derer der Anspruch ganz oder teilweise erloschen oder gehemmt ist (`aenderungDerVerhaeltnisse`): dann ‚nicht geregelt‘.
    * @key p35/abs3/satz1
    * @key p35/abs3/satz2 -/
def gleichzeitig35 (sache : Sache35) (aenderungDerVerhaeltnisse gleichzeitigGeltendGemacht : Bool) (erste tatsache : KalenderTag)
    (sonstImstande : Wertung) : Ausgang :=
  match sache with
  | .unterhalt _ => if aenderungDerVerhaeltnisse then .nichtGeregelt
      else gleichzeitig35Satz1 gleichzeitigGeltendGemacht erste tatsache sonstImstande
  | _ => gleichzeitig35Satz1 gleichzeitigGeltendGemacht erste tatsache sonstImstande

/-! ## Einstellung nach der Klage (§ 35 Abs 4, § 36 Abs 3, § 37 Abs 4) -/

/-- Wie über die Klage entschieden wurde. -/
inductive Urteil35 where
  /-- Der Klage wurde ganz stattgegeben. -/
  | ganzStattgegeben
  /-- Der Klage wurde zum Teil stattgegeben (Einschränkung nach § 41, `Einstellung39`). -/
  | teilweiseStattgegeben
  /-- Die Klage wurde abgewiesen. -/
  | abgewiesen
  deriving DecidableEq, Repr

/-- **§ 35 Abs 4, § 36 Abs 3, § 37 Abs 4:** Ist die Exekution einzustellen? Wenn den Einwendungen (der Klage) rechtskräftig (ganz) stattgegeben wird: `besteht`. Bei teilweiser Stattgebung sagen diese Absätze nichts (§ 41 Abs 1: Einschränkung); vor der Rechtskraft oder bei Abweisung ‚nicht geregelt‘.
    * @key p35/abs4
    * @key p36/abs3
    * @key p37/abs4 -/
def einstellungNachKlage35 (rechtskraeftig : Bool) (u : Urteil35) : Ausgang :=
  if rechtskraeftig ∧ u = .ganzStattgegeben then .besteht else .nichtGeregelt

/-! ## Impugnationsklage (§ 36 Abs 1) -/

/-- **§ 36 Abs 1 Z 3, § 40 Abs 1 (Verzicht für eine Frist):** Wirkt der Verzicht auf die Einleitung der Exekution am Tag `tag` noch? Verzicht überhaupt (`none`): `ja`. Verzicht bis zum Tag `ende`: die Frist ist ‚einstweilen noch nicht abgelaufen‘, solange der Tag nicht nach ihrem Ende liegt; ob sich ein vereinbartes Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der Text nicht: offener Rahmen zwischen keiner Verschiebung und § 903 ABGB (`Bewilligung7.rahmen7`).
    * @key p36/abs1/z3 -/
def verzichtWirkt35 (k : Fristkalender) (ende : Option KalenderTag) (tag : KalenderTag) : Wertung :=
  match ende with
  | none => .ja
  | some e => (Bewilligung7.rahmen7 .keine .abgb903 k e.val.toTag).rechtzeitig tag.val.toTag

/-- An welchem Tag die Frist eines Verzichts ‚einstweilen noch nicht abgelaufen‘ sein muss (§ 36 Abs 1 Z 3, § 39 Abs 1 Z 6, § 40 Abs 1 Satz 1; Lesart, keine Voreinstellung): Der Text nennt den Bezugstag nicht. -/
inductive Bezugstag35 where
  /-- Am Tag der Bewilligung der Exekution. -/
  | bewilligung
  /-- Am Tag der Entscheidung über die Klage oder den Antrag. -/
  | entscheidung
  deriving DecidableEq, Repr

/-- **§ 36 Abs 1 Z 3, § 39 Abs 1 Z 6, § 40 Abs 1 Satz 1 (je Lesart):** Läuft die Frist des Verzichts (`verzichtWirkt35`, Ende `ende`) am Bezugstag nach `Bezugstag35` noch: am Tag `bewilligung` der Bewilligung oder am Tag `entscheidung` der Entscheidung über die Klage oder den Antrag?
    * @key p36/abs1/z3 -/
def verzichtLesart35 (l : Bezugstag35) (k : Fristkalender) (ende : Option KalenderTag) (bewilligung entscheidung : KalenderTag) : Wertung :=
  verzichtWirkt35 k ende (match l with
    | .bewilligung => bewilligung
    | .entscheidung => entscheidung)

/-- **§ 36 Abs 1 Z 3, § 39 Abs 1 Z 6, § 40 Abs 1 Satz 1 (beide Lesarten des Bezugstags):** Gehen beide Lesarten von `verzichtLesart35` gleich aus, dieses Ergebnis; sonst `offen`. Die Reihenfolge der Tage (die Entscheidung liegt nicht vor der Bewilligung) prüft die Funktion nicht; die Lesarten rechnen jede für sich mit ihrem Tag.
    * @key p36/abs1/z3 -/
def verzichtBeide35 (k : Fristkalender) (ende : Option KalenderTag) (bewilligung entscheidung : KalenderTag) : Wertung :=
  let b := verzichtLesart35 .bewilligung k ende bewilligung entscheidung
  let e := verzichtLesart35 .entscheidung k ende bewilligung entscheidung
  if b = e then b else .offen

/-- Was der Verpflichtete mit der Klage nach § 36 bestreitet oder behauptet. -/
inductive Grund36 where
  /-- Z 1: den Eintritt der für die Fälligkeit oder Vollstreckbarkeit maßgebenden Tatsachen (§ 7 Abs 2). -/
  | faelligkeit7Abs2
  /-- Z 1: den Eintritt der angenommenen Rechtsnachfolge (§ 9). -/
  | rechtsnachfolge9
  /-- Z 2: dass sich der Anspruch auf Grund einer Wertsicherungsklausel ergibt. -/
  | wertsicherung
  /-- Z 3: Verzicht des Gläubigers auf die Einleitung der Exekution, überhaupt (`none`) oder bis zum Tag `ende`. -/
  | verzicht (ende : Option KalenderTag)
  /-- Dass die Exekutionsbewilligung nicht durch den Titel gedeckt ist (§ 7 Abs 1). -/
  | deckung7Abs1
  /-- Ein anderer Grund. -/
  | anderer
  deriving DecidableEq

/-- Liegt ein Grund des § 36 Abs 1 vor? Z 1 und 2: `ja`; Z 3: wenn der Verzicht am Bezugstag noch wirkt; ob das der Tag `bewilligung` der Bewilligung oder der Tag `entscheidung` der Entscheidung über die Klage ist, sagt der Text nicht (`verzichtBeide35`: beide Lesarten, `offen` wo sie abweichen); sonst `nein`.
    * @key p36/abs1/satz1
    * @key p36/abs1/z1
    * @key p36/abs1/z2
    * @key p36/abs1/z3 -/
def genannt36 (k : Fristkalender) (bewilligung entscheidung : KalenderTag) : Grund36 → Wertung
  | .faelligkeit7Abs2 => .ja
  | .rechtsnachfolge9 => .ja
  | .wertsicherung => .ja
  | .verzicht e => verzichtBeide35 k e bewilligung entscheidung
  | .deckung7Abs1 => .nein
  | .anderer => .nein

/-- **§ 36 Abs 1 (je Sicht):** Hat der Verpflichtete die Einwendung im Wege der Klage geltend zu machen? Für die Gründe der Z 1 bis 3 (`genannt36`; den Verzicht der Z 3 am Tag `bewilligung` oder `entscheidung`, beide Lesarten nach `verzichtBeide35`), ‚falls sie nicht mittels Rekurs gegen die Exekutionsbewilligung angebracht werden können‘ (`rekursMoeglich`): ohne Rekurs `besteht`; ist der Rekurs möglich, sagt der **Wortlaut** nichts (‚nicht geregelt‘). Nach der **Rechtsprechung** kann die Bewilligung bei Fehlen der Voraussetzungen des § 7 Abs 2 und § 9 auch dann mit Klage bekämpft werden, wenn der Rekurs möglich wäre (OGH RS0000938: `besteht`), und die Klage ist auf die Einwendungen des Abs 1 beschränkt (OGH RS0000072, RS0000989): für andere Gründe, auch die Deckung durch den Titel (OGH RS0000327), `ausgeschlossen`; der Wortlaut sagt dazu nichts.
    * @key p36/abs1/satz1
    * @key p36/abs1/z1
    * @key p36/abs1/z2
    * @key p36/abs1/z3 -/
def klage36 (s : Sicht5b) (k : Fristkalender) (bewilligung entscheidung : KalenderTag) (g : Grund36) (rekursMoeglich : Bool) : Ausgang :=
  let ausserhalb : Ausgang := match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen
  let innerhalb : Ausgang :=
    if !rekursMoeglich then .besteht
    else match s, g with
      | .rechtsprechung, .faelligkeit7Abs2 => .besteht
      | .rechtsprechung, .rechtsnachfolge9 => .besteht
      | _, _ => .nichtGeregelt
  match genannt36 k bewilligung entscheidung g with
  | .ja => innerhalb
  | .nein => ausserhalb
  | .offen => if innerhalb = ausserhalb then innerhalb else .offen

/-- **§ 36 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p36/abs1/satz1 -/
def klageBeide36 (k : Fristkalender) (bewilligung entscheidung : KalenderTag) (g : Grund36) (rekursMoeglich : Bool) : Ausgang :=
  beide5b (klage36 .wortlaut k bewilligung entscheidung g rekursMoeglich)
    (klage36 .rechtsprechung k bewilligung entscheidung g rekursMoeglich)

/-- **§ 36 Abs 1 Z 1 mit § 7 Abs 2 (`Bewilligung7.eingetreten7`):** Ist die Einwendung, die für die Fälligkeit oder Vollstreckbarkeit maßgebenden Tatsachen seien nicht eingetreten, für den Tag der Bewilligung begründet? Genau dann, wenn sie nach § 7 Abs 2 Satz 1 an diesem Tag nicht eingetreten waren (Verneinung von `Bewilligung7.eingetreten7`); `none` wie dort.
    * @key p36/abs1/z1 -/
def faelligkeitBestritten36 (k : Fristkalender) (t : Bewilligung7.Termin7) (bewilligung : KalenderTag) : Option Wertung :=
  (Bewilligung7.eingetreten7 k t bewilligung).map Wertung.nicht

/-! ## Widerspruch Dritter (§ 37) -/

/-- Woran die dritte Person ein Recht behauptet (§ 37 Abs 1). -/
inductive Bezug37 where
  /-- An einem durch die Exekution betroffenen Gegenstand. -/
  | gegenstand
  /-- An einem Teil eines solchen. -/
  | teil
  /-- An einzelnen Gegenständen des Zubehörs einer in Exekution gezogenen Liegenschaft. -/
  | zubehoer
  /-- An etwas anderem. -/
  | anderes
  deriving DecidableEq, Repr

/-- Worauf die dritte Person sich stützt. -/
inductive Grundlage37 where
  /-- Auf ein Recht am Gegenstand (Eigentum, Pfandrecht und dergleichen). -/
  | rechtAmGegenstand
  /-- Auf ein Versprechen, die Sache nicht in Exekution zu ziehen (OGH RS0000988). -/
  | versprechen
  deriving DecidableEq, Repr

/-- **§ 37 Abs 1 und 2 (je Sicht):** Kann die dritte Person Widerspruch mittels Klage erheben? Wenn sie (keine Partei, `dritter`) an einem Gegenstand nach `Bezug37` (nicht `Bezug37.anderes`) ein Recht behauptet (`behauptet`), welches die Vornahme der Exekution unzulässig machen würde (Wertung): `besteht` (‚kann … erhoben werden‘, ‚mittels Klage‘). Sonst sagt § 37 nichts. Nach der **Rechtsprechung** ist die auf ein Versprechen, die Sache nicht in Exekution zu ziehen, gestützte Klage keine Klage nach § 37 (OGH RS0000988, 1929): ‚nicht geregelt‘; der **Wortlaut** entscheidet über die Wertung.
    * @key p37/abs1
    * @key p37/abs2 -/
def widerspruch37 (s : Sicht5b) (dritter behauptet : Bool) (b : Bezug37) (g : Grundlage37) (unzulaessigMachend : Wertung) : Ausgang :=
  if !dritter || !behauptet || b = .anderes then .nichtGeregelt
  else match s, g with
    | .rechtsprechung, .versprechen => .nichtGeregelt
    | _, _ => folgeWenn unzulaessigMachend

/-- **§ 37 Abs 2, zweiter Halbsatz:** Sind betreibender Gläubiger und Verpflichteter als Streitgenossen zu behandeln? Wenn die Klage zugleich gegen beide gerichtet ist: `besteht`; sonst sagt der Text nichts.
    * @key p37/abs2 -/
def streitgenossen37 (gegenGlaeubiger gegenVerpflichteten : Bool) : Ausgang :=
  if gegenGlaeubiger && gegenVerpflichteten then .besteht else .nichtGeregelt

/-- **§ 37 Abs 3:** Ist das Gericht `g` für die Widerspruchsklage zuständig? Vor Beginn des Exekutionsvollzugs das Gericht, bei dem die Bewilligung in erster Instanz beantragt wurde (`beantragtBei`), nach Beginn das Exekutionsgericht. Der Vollzug hat noch nicht begonnen (`none`) oder am Tag `beginn`; die Klage wird am Tag `klage` angebracht; am Tag des Beginns ist offen, ob davor oder danach (`offen`, außer beide Gerichte sind dasselbe).
    * @key p37/abs3 -/
def gericht37 (beantragtBei exekutionsgericht : Nat) (beginn : Option KalenderTag) (klage : KalenderTag) (g : Nat) : Ausgang :=
  let vor : Wertung := match beginn with
    | none => .ja
    | some b => nachTag35 klage b
  match vor with
  | .ja => if g = beantragtBei then .besteht else .nichtGeregelt
  | .nein => if g = exekutionsgericht then .besteht else .nichtGeregelt
  | .offen =>
    if g = beantragtBei ∧ g = exekutionsgericht then .besteht
    else if g = beantragtBei ∨ g = exekutionsgericht then .offen
    else .nichtGeregelt

/-! ## Sachliche Zuständigkeit und inländische Gerichtsbarkeit (§ 38) -/

/-- **§ 38 Abs 1 mit §§ 49, 50 JN (`JN.Zustaendigkeit.sachlichZustaendig`):** Welches Gericht ist sachlich zuständig? Muss die Klage nach §§ 35 bis 37 bei einem Bezirksgericht angebracht werden (`beiBezirksgericht`), ist dieses zuständig, ‚wenngleich die Streitsache sonst zur sachlichen Zuständigkeit eines Gerichtshofes gehören würde‘; sonst bleibt es bei der Jurisdiktionsnorm (Annahme: § 38 Abs 1 regelt nur diesen Fall).
    * @key p38/abs1 -/
def sachlich38 (beiBezirksgericht : Bool) (sonder : Option Sonderzuweisung) (gerichtshofZugewiesen : Bool) (wert : Nat) : Gerichtsart :=
  if beiBezirksgericht then .bezirksgericht
  else JN.Zustaendigkeit.sachlichZustaendig sonder gerichtshofZugewiesen wert

/-- **§ 38 Abs 2 und 3 mit § 104 Abs 1 und 3 JN (`JN.Zustaendigkeit.prorogationWirksam`, `JN.Zustaendigkeit.einlassungHeilt`):** Ist die inländische Gerichtsbarkeit für ein Verfahren nach §§ 35 bis 37 durch Vereinbarung (§ 104 Abs 1 JN) oder Einlassung (§ 104 Abs 3 JN) begründet? Ergäbe § 104 JN sie nicht, sagt § 38 nichts (‚nicht geregelt‘). Ergäbe er sie, kann sie nach Abs 2 nicht begründet werden (`ausgeschlossen`), außer soweit nach Völkerrecht oder besonderen gesetzlichen Anordnungen ausdrücklich anderes bestimmt ist (Abs 3, Wertung `andersBestimmt`: dann gilt § 104 JN, `besteht`).
    * @key p38/abs2
    * @key p38/abs3 -/
def gerichtsbarkeit38 (l : Gerichtsstandslage) (gewaehlt sachlich : Gerichtsart) (ausschliesslichGerichtshof : Bool)
    (eingelassen einredeErhoben anwaltOderNotar belehrtUndProtokolliert : Bool) (andersBestimmt : Wertung) : Ausgang :=
  if JN.Zustaendigkeit.prorogationWirksam l gewaehlt sachlich ausschliesslichGerichtshof
      || JN.Zustaendigkeit.einlassungHeilt eingelassen einredeErhoben anwaltOderNotar belehrtUndProtokolliert then
    match andersBestimmt with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  else .nichtGeregelt


/-! ## Sätze -/

/-- **Stichtag (§ 35 Abs 1), für alle Tage:** Am Stichtag selbst ist offen, ob die Tatsache ‚erst nach‘ ihm eingetreten ist. -/
theorem nachTag35_selbst (t : KalenderTag) : nachTag35 t t = .offen := by
  simp [nachTag35]

/-- **Stichtag (§ 35 Abs 1), Grenze:** Stichtag 8. 12. 2026: Tatsache am 7. 12. `nein`, am 8. 12. `offen`, am 9. 12. `ja`. -/
theorem nachTag35_grenze :
    nachTag35 (kt 2026 12 8) (kt 2026 12 7) = .nein ∧ nachTag35 (kt 2026 12 8) (kt 2026 12 8) = .offen ∧
    nachTag35 (kt 2026 12 8) (kt 2026 12 9) = .ja := by decide

/-- **§ 35 Abs 1 Satz 2, Einteilung der Titel:** Urteil und Zahlungsbefehl sind gerichtliche Entscheidungen, Vergleich vor Gericht, Notariatsakt und Rückstandsausweis nicht; Aufkündigung, Schiedsspruch, Bescheid oder Erkenntnis nach § 1 Z 12 und Geldstrafe nach § 1 Z 14 sind offen. -/
theorem gerichtlich35_beispiele :
    gerichtlich35 (.urteil .ja .nein) = .ja ∧ gerichtlich35 (.zahlungsbefehl .ja) = .ja ∧
    gerichtlich35 (.vergleichVorGericht .ja false) = .nein ∧ gerichtlich35 (.notariatsakt .ja) = .nein ∧
    gerichtlich35 (.rueckstandsausweis .ja .ja) = .nein ∧
    gerichtlich35 (.aufkuendigung .ja .ja) = .offen ∧ gerichtlich35 (.schiedsspruch .ja) = .offen ∧
    gerichtlich35 (.verwaltungsakt .ja .ja) = .offen ∧ gerichtlich35 (.verwaltungsstrafe .ja .ja) = .offen := by decide

/-- **§ 35 Abs 1 Satz 2, alle Titel des § 1:** Gerichtliche Entscheidungen sind Urteile, Zahlungs-, Unterlassungs- und Übergabeaufträge, Zahlungsbefehle, Beschlüsse außer Streitsachen, im Insolvenz- und Restrukturierungsverfahren, Erkenntnisse der Strafgerichte und Geldstrafen der Gerichte; keine sind Vergleiche, Anmeldungsverzeichnis, Entscheidungen der Verwaltungsbehörden über privatrechtliche Ansprüche (§ 1 Z 10), Bescheide der Versicherungsträger, Zahlungsaufträge und Rückstandsausweise über Abgaben (§ 1 Z 13), Schiedsvergleich und Notariatsakt; offen sind Aufkündigung, Schiedsspruch, Bescheide und Erkenntnisse nach § 1 Z 12 (auch der Verwaltungsgerichte, des VwGH und des VfGH) und Geldstrafen nach § 1 Z 14 (auch eines Gerichts) (für alle Eingaben der Konstruktoren). -/
theorem gerichtlich35_einteilung :
    (∀ x y, gerichtlich35 (.urteil x y) = .ja) ∧ (∀ x, gerichtlich35 (.zahlungsauftragWechsel x) = .ja) ∧
    (∀ x y, gerichtlich35 (.unterlassungsauftrag x y) = .ja) ∧ (∀ x, gerichtlich35 (.zahlungsbefehl x) = .ja) ∧
    (∀ x y, gerichtlich35 (.aufkuendigung x y) = .offen) ∧ (∀ x, gerichtlich35 (.uebergabeauftrag x) = .ja) ∧
    (∀ x y, gerichtlich35 (.vergleichVorGericht x y) = .nein) ∧ (∀ x, gerichtlich35 (.ausserstreitbeschluss x) = .ja) ∧
    (∀ x y, gerichtlich35 (.insolvenzbeschluss x y) = .ja) ∧ (∀ x, gerichtlich35 (.anmeldungsverzeichnis x) = .nein) ∧
    (∀ x y, gerichtlich35 (.strafgerichtserkenntnis x y) = .ja) ∧ (∀ x, gerichtlich35 (.geldstrafeDesGerichts x) = .ja) ∧
    (∀ x y, gerichtlich35 (.verwaltungsentscheidungPrivatrecht x y) = .nein) ∧
    gerichtlich35 .bescheidDesVersicherungstraegers = .nein ∧
    (∀ x y, gerichtlich35 (.verwaltungsakt x y) = .offen) ∧ (∀ x, gerichtlich35 (.zahlungsauftragAbgaben x) = .nein) ∧
    (∀ x y, gerichtlich35 (.rueckstandsausweis x y) = .nein) ∧ (∀ x y, gerichtlich35 (.verwaltungsstrafe x y) = .offen) ∧
    (∀ x, gerichtlich35 (.vergleichVorOrgan x) = .nein) ∧ (∀ x, gerichtlich35 (.schiedsspruch x) = .offen) ∧
    gerichtlich35 .schiedsvergleich = .nein ∧ (∀ x, gerichtlich35 (.notariatsakt x) = .nein) ∧
    (∀ x, gerichtlich35 (.restrukturierungsbeschluss x) = .ja) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> rfl

/-- **§ 35 Abs 1 Satz 1 und 2:** Gerichtlicher Vergleich vom 1. 6. 2026: Zahlung am 31. 5. `ausgeschlossen`, am 1. 6. `offen`, am 2. 6. ‚nicht geregelt‘ (die Einwendung kann erhoben werden). Urteil vom 1. 6. 2026 nach Schluss der Verhandlung am 15. 5.: Zahlung am 20. 5. ‚nicht geregelt‘ (nach dem Zeitpunkt des Satzes 2), beim Vergleich mit denselben Tagen `ausgeschlossen`. Keine aufhebende oder hemmende Tatsache: `ausgeschlossen`. Bei der Aufkündigung (offen, ob gerichtliche Entscheidung) `offen`, wo die Zeitpunkte verschieden ausgehen. -/
theorem einwendung35_beispiele :
    einwendung35 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 5 31) .ja = .ausgeschlossen ∧
    einwendung35 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 1) .ja = .offen ∧
    einwendung35 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) .ja = .nichtGeregelt ∧
    einwendung35 (.urteil .ja .nein) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 5 20) .ja = .nichtGeregelt ∧
    einwendung35 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 5 20) .ja = .ausgeschlossen ∧
    einwendung35 (.urteil .ja .nein) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 5 14) .ja = .ausgeschlossen ∧
    einwendung35 (.urteil .ja .nein) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) .nein = .ausgeschlossen ∧
    einwendung35 (.urteil .ja .nein) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) .offen = .offen ∧
    einwendung35 (.aufkuendigung .ja .ja) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 5 20) .ja = .offen ∧
    einwendung35 (.aufkuendigung .ja .ja) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) .ja = .nichtGeregelt := by decide

/-- **OGH RS0001465 und RS0001454 (je Sicht):** Schluss der Verhandlung am 10. 11. 2026. Nach der Rechtsprechung: bewilligt am 9. 11. ‚nicht geregelt‘, am 10. 11. `offen`, am 11. 11. oder nie `ausgeschlossen`, beendete Exekution `ausgeschlossen`. Der Wortlaut nennt keine Folge (‚nicht geregelt‘). -/
theorem anhaengig35_sichten :
    anhaengig35 .rechtsprechung (some (kt 2026 11 9)) (kt 2026 11 10) .nein = .nichtGeregelt ∧
    anhaengig35 .rechtsprechung (some (kt 2026 11 10)) (kt 2026 11 10) .nein = .offen ∧
    anhaengig35 .rechtsprechung (some (kt 2026 11 11)) (kt 2026 11 10) .nein = .ausgeschlossen ∧
    anhaengig35 .rechtsprechung none (kt 2026 11 10) .nein = .ausgeschlossen ∧
    anhaengig35 .rechtsprechung (some (kt 2026 11 9)) (kt 2026 11 10) .ja = .ausgeschlossen ∧
    anhaengig35 .rechtsprechung (some (kt 2026 11 9)) (kt 2026 11 10) .offen = .offen ∧
    anhaengig35 .wortlaut none (kt 2026 11 10) .ja = .nichtGeregelt := by decide

/-- **§ 35 Abs 2:** Je Sache die Stelle: Urteil in einer anderen Sache beim Bewilligungsgericht, in einer Arbeitsrechtssache beim Prozessgericht, in einer Unterhaltssache beim Unterhaltsgericht; ohne zuständiges österreichisches Gericht beim Bewilligungsgericht, außer das Unions- oder Völkerrecht weicht ab (‚nicht geregelt‘) oder das ist offen. Rückstandsausweis: bei der Behörde; Behördentitel in einer Unterhaltssache: `offen`. Bescheid oder Erkenntnis nach § 1 Z 12 und Geldstrafe nach § 1 Z 14 in einer anderen Sache (offen, ob von einer Behörde ausgegangen): bei der Behörde und beim Bewilligungsgericht `offen`, beim Prozessgericht ‚nicht geregelt‘. -/
theorem stelle35_beispiele :
    stelle35 (.urteil .ja .nein) .andere .nein .bewilligungsgericht = .besteht ∧
    stelle35 (.urteil .ja .nein) .andere .nein .prozessgericht = .nichtGeregelt ∧
    stelle35 (.urteil .ja .nein) .arbeitsrecht50ASGG .nein .prozessgericht = .besteht ∧
    stelle35 (.urteil .ja .nein) .arbeitsrecht50ASGG .nein .bewilligungsgericht = .nichtGeregelt ∧
    stelle35 (.ausserstreitbeschluss .ja) (.unterhalt true) .nein .unterhaltsgericht = .besteht ∧
    stelle35 (.ausserstreitbeschluss .ja) (.unterhalt false) .nein .bewilligungsgericht = .besteht ∧
    stelle35 (.ausserstreitbeschluss .ja) (.unterhalt false) .ja .bewilligungsgericht = .nichtGeregelt ∧
    stelle35 (.ausserstreitbeschluss .ja) (.unterhalt false) .offen .bewilligungsgericht = .offen ∧
    stelle35 (.ausserstreitbeschluss .ja) (.unterhalt false) .nein .unterhaltsgericht = .nichtGeregelt ∧
    stelle35 (.rueckstandsausweis .ja .ja) .andere .nein .behoerde = .besteht ∧
    stelle35 (.rueckstandsausweis .ja .ja) .andere .nein .bewilligungsgericht = .nichtGeregelt ∧
    stelle35 (.verwaltungsakt .ja .ja) (.unterhalt true) .nein .behoerde = .offen ∧
    stelle35 (.verwaltungsakt .ja .ja) (.unterhalt true) .nein .unterhaltsgericht = .offen ∧
    stelle35 (.verwaltungsakt .ja .ja) (.unterhalt true) .nein .bewilligungsgericht = .nichtGeregelt ∧
    stelle35 (.verwaltungsentscheidungPrivatrecht .ja .ja) (.unterhalt true) .nein .behoerde = .offen ∧
    stelle35 (.verwaltungsentscheidungPrivatrecht .ja .ja) (.unterhalt true) .nein .bewilligungsgericht = .nichtGeregelt ∧
    stelle35 (.verwaltungsakt .ja .ja) .andere .nein .behoerde = .offen ∧
    stelle35 (.verwaltungsakt .ja .ja) .andere .nein .bewilligungsgericht = .offen ∧
    stelle35 (.verwaltungsakt .ja .ja) .andere .nein .prozessgericht = .nichtGeregelt ∧
    stelle35 (.verwaltungsstrafe .ja .ja) .andere .nein .behoerde = .offen ∧
    stelle35 (.verwaltungsstrafe .ja .ja) .andere .nein .unterhaltsgericht = .nichtGeregelt := by decide

/-- **§ 35 Abs 2 Satz 5, Einteilung (für alle Eingaben der Konstruktoren):** Die Titel der § 1 Z 10 und 13 sind Behördentitel; bei denen der Z 12 und 14 ist offen, ob sie von einer Behörde ausgegangen sind (sie umfassen auch Entscheidungen der Verwaltungsgerichte, des VwGH, des VfGH und eines Gerichts); der Bescheid eines Versicherungsträgers (Z 11), das Urteil und der gerichtliche Vergleich nicht. -/
theorem behoerdentitel35_einteilung :
    (∀ x y, behoerdentitel35 (.verwaltungsentscheidungPrivatrecht x y) = .ja) ∧
    (∀ x y, behoerdentitel35 (.verwaltungsakt x y) = .offen) ∧
    (∀ x, behoerdentitel35 (.zahlungsauftragAbgaben x) = .ja) ∧ (∀ x y, behoerdentitel35 (.rueckstandsausweis x y) = .ja) ∧
    (∀ x y, behoerdentitel35 (.verwaltungsstrafe x y) = .offen) ∧
    behoerdentitel35 .bescheidDesVersicherungstraegers = .nein ∧
    (∀ x y, behoerdentitel35 (.urteil x y) = .nein) ∧ (∀ x y, behoerdentitel35 (.vergleichVorGericht x y) = .nein) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> rfl

/-- **Abgleich § 35 Abs 2 mit § 36 Abs 2 (für alle Titel, Wertungen und Stellen):** Für einen Titel, der kein Behördentitel ist, rechnen beide gleich, außer in einer Unterhaltssache ohne zuständiges österreichisches Gericht (dort nennt nur § 35 Abs 2 Satz 4 das Bewilligungsgericht). -/
theorem stelle36_wie_35 (a : Akt1) (sache : Sache35) (w : Wertung) (bei : Stelle35)
    (ha : behoerdentitel35 a = .nein) (hs : sache ≠ .unterhalt false) :
    stelle35 a sache w bei = stelle36 sache bei := by
  cases sache with
  | arbeitsrecht50ASGG => simp [stelle35, stelle36, ha]
  | unterhalt b => cases b <;> simp_all [stelle35, stelle36]
  | andere => simp [stelle35, stelle36, ha]

/-- **Abweichung § 35 Abs 2 und § 36 Abs 2:** Unterhaltssache ohne zuständiges österreichisches Gericht: Opposition beim Bewilligungsgericht, Impugnation ‚nicht geregelt‘. Rückstandsausweis: Opposition bei der Behörde, Impugnation beim Bewilligungsgericht. -/
theorem stelle35_und_36 :
    stelle35 (.ausserstreitbeschluss .ja) (.unterhalt false) .nein .bewilligungsgericht = .besteht ∧
    stelle36 (.unterhalt false) .bewilligungsgericht = .nichtGeregelt ∧
    stelle35 (.rueckstandsausweis .ja .ja) .andere .nein .behoerde = .besteht ∧
    stelle36 .andere .bewilligungsgericht = .besteht ∧ stelle36 .andere .behoerde = .nichtGeregelt := by decide

/-- **§ 35 Abs 3 Satz 1, Grenze:** Erste Klage am 10. 11. 2026; nicht gleichzeitig geltend gemachte Einwendung: Tatsache am 9. 11. (Partei imstande) `ausgeschlossen`, am 10. 11. `offen`, am 11. 11. ‚nicht geregelt‘; nicht imstande (Wertung `nein`) ‚nicht geregelt‘; gleichzeitig geltend gemacht ‚nicht geregelt‘. -/
theorem gleichzeitig35_grenze :
    gleichzeitig35Satz1 false (kt 2026 11 10) (kt 2026 11 9) .ja = .ausgeschlossen ∧
    gleichzeitig35Satz1 false (kt 2026 11 10) (kt 2026 11 10) .ja = .offen ∧
    gleichzeitig35Satz1 false (kt 2026 11 10) (kt 2026 11 10) .nein = .nichtGeregelt ∧
    gleichzeitig35Satz1 false (kt 2026 11 10) (kt 2026 11 11) .ja = .nichtGeregelt ∧
    gleichzeitig35Satz1 false (kt 2026 11 10) (kt 2026 11 9) .nein = .nichtGeregelt ∧
    gleichzeitig35Satz1 false (kt 2026 11 10) (kt 2026 11 9) .offen = .offen ∧
    gleichzeitig35Satz1 true (kt 2026 11 10) (kt 2026 11 9) .ja = .nichtGeregelt := by decide

/-- **§ 35 Abs 3 Satz 2 und § 36 Abs 2 Satz 4:** In einer Unterhaltssache ist die Einwendung einer Änderung der Verhältnisse nach § 35 nicht ausgeschlossen (‚nicht geregelt‘), nach § 36 Abs 2 Satz 4 (nur der erste Satz) schon; ohne Änderung der Verhältnisse rechnen beide gleich. -/
theorem gleichzeitig35_unterhalt :
    gleichzeitig35 (.unterhalt true) true false (kt 2026 11 10) (kt 2026 11 9) .ja = .nichtGeregelt ∧
    gleichzeitig35Satz1 false (kt 2026 11 10) (kt 2026 11 9) .ja = .ausgeschlossen ∧
    gleichzeitig35 (.unterhalt true) false false (kt 2026 11 10) (kt 2026 11 9) .ja = .ausgeschlossen ∧
    gleichzeitig35 .andere true false (kt 2026 11 10) (kt 2026 11 9) .ja = .ausgeschlossen := by decide

/-- **§ 35 Abs 3, für alle Sachen außer Unterhalt:** Die Ausnahme des Satzes 2 greift nur in Unterhaltssachen; sonst gilt Satz 1, auch wenn eine Änderung der Verhältnisse eingewendet wird. -/
theorem gleichzeitig35_ausser_unterhalt (sache : Sache35) (h : ∀ b, sache ≠ .unterhalt b) (aenderung gleichzeitig : Bool)
    (erste tatsache : KalenderTag) (w : Wertung) :
    gleichzeitig35 sache aenderung gleichzeitig erste tatsache w = gleichzeitig35Satz1 gleichzeitig erste tatsache w := by
  cases sache with
  | unterhalt b => exact absurd rfl (h b)
  | _ => rfl

/-- **§ 35 Abs 4, § 36 Abs 3, § 37 Abs 4:** Einstellung nur nach rechtskräftiger ganzer Stattgebung. -/
theorem einstellungNachKlage35_beispiele :
    einstellungNachKlage35 true .ganzStattgegeben = .besteht ∧
    einstellungNachKlage35 false .ganzStattgegeben = .nichtGeregelt ∧
    einstellungNachKlage35 true .teilweiseStattgegeben = .nichtGeregelt ∧
    einstellungNachKlage35 true .abgewiesen = .nichtGeregelt := by decide

/-- **§ 36 Abs 1 Z 3, Verzicht bis zu einem Feiertag:** Verzicht bis Dienstag, 8. 12. 2026 (Feiertag; nach § 903 ABGB am 9. 12.): am 8. 12. wirkt er (`ja`), am 9. 12. `offen`, am 10. 12. nicht mehr (`nein`). Verzicht bis Sonntag, 6. 12.: am 7. 12. `offen`. Verzicht überhaupt: `ja`. -/
theorem verzichtWirkt35_feiertag :
    verzichtWirkt35 kalender2026 (some (kt 2026 12 8)) (kt 2026 12 8) = .ja ∧
    verzichtWirkt35 kalender2026 (some (kt 2026 12 8)) (kt 2026 12 9) = .offen ∧
    verzichtWirkt35 kalender2026 (some (kt 2026 12 8)) (kt 2026 12 10) = .nein ∧
    verzichtWirkt35 kalender2026 (some (kt 2026 12 6)) (kt 2026 12 7) = .offen ∧
    verzichtWirkt35 kalender2026 (some (kt 2026 12 7)) (kt 2026 12 7) = .ja ∧
    verzichtWirkt35 kalender2026 (some (kt 2026 12 7)) (kt 2026 12 8) = .nein ∧
    verzichtWirkt35 kalender2026 none (kt 2026 12 10) = .ja := by decide

/-- **§ 36 Abs 1 (je Sicht):** Fälligkeit bestritten, Rekurs möglich: Wortlaut ‚nicht geregelt‘, Rechtsprechung `besteht` (RS0000938), beide `offen`. Ohne Rekurs: beide `besteht`. Wertsicherung mit Rekurs: beide ‚nicht geregelt‘. Deckung durch den Titel: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen`. Verzicht bis 8. 12. 2026, Bewilligung und Entscheidung am selben Tag: am 8. 12. `besteht`, am 9. 12. im Rahmen `offen`, am 10. 12. je Sicht ‚nicht geregelt‘ bzw. `ausgeschlossen`. Bewilligung am 8. 12., Entscheidung am 10. 12.: die Lesarten des Bezugstags gehen auseinander, `offen`. -/
theorem klage36_sichten :
    klage36 .wortlaut kalender2026 (kt 2026 12 9) (kt 2026 12 9) .faelligkeit7Abs2 true = .nichtGeregelt ∧
    klage36 .rechtsprechung kalender2026 (kt 2026 12 9) (kt 2026 12 9) .faelligkeit7Abs2 true = .besteht ∧
    klageBeide36 kalender2026 (kt 2026 12 9) (kt 2026 12 9) .faelligkeit7Abs2 true = .offen ∧
    klage36 .rechtsprechung kalender2026 (kt 2026 12 9) (kt 2026 12 9) .rechtsnachfolge9 true = .besteht ∧
    klageBeide36 kalender2026 (kt 2026 12 9) (kt 2026 12 9) .faelligkeit7Abs2 false = .besteht ∧
    klageBeide36 kalender2026 (kt 2026 12 9) (kt 2026 12 9) .wertsicherung true = .nichtGeregelt ∧
    klageBeide36 kalender2026 (kt 2026 12 9) (kt 2026 12 9) .wertsicherung false = .besteht ∧
    klage36 .wortlaut kalender2026 (kt 2026 12 9) (kt 2026 12 9) .deckung7Abs1 false = .nichtGeregelt ∧
    klage36 .rechtsprechung kalender2026 (kt 2026 12 9) (kt 2026 12 9) .deckung7Abs1 false = .ausgeschlossen ∧
    klage36 .rechtsprechung kalender2026 (kt 2026 12 9) (kt 2026 12 9) .anderer false = .ausgeschlossen ∧
    klage36 .wortlaut kalender2026 (kt 2026 12 8) (kt 2026 12 8) (.verzicht (some (kt 2026 12 8))) false = .besteht ∧
    klage36 .wortlaut kalender2026 (kt 2026 12 9) (kt 2026 12 9) (.verzicht (some (kt 2026 12 8))) false = .offen ∧
    klage36 .rechtsprechung kalender2026 (kt 2026 12 9) (kt 2026 12 9) (.verzicht (some (kt 2026 12 8))) false = .offen ∧
    klage36 .rechtsprechung kalender2026 (kt 2026 12 10) (kt 2026 12 10) (.verzicht (some (kt 2026 12 8))) false = .ausgeschlossen ∧
    klage36 .wortlaut kalender2026 (kt 2026 12 10) (kt 2026 12 10) (.verzicht (some (kt 2026 12 8))) false = .nichtGeregelt ∧
    klage36 .wortlaut kalender2026 (kt 2026 12 9) (kt 2026 12 9) (.verzicht (some (kt 2026 12 8))) true = .nichtGeregelt ∧
    klage36 .wortlaut kalender2026 (kt 2026 12 8) (kt 2026 12 10) (.verzicht (some (kt 2026 12 8))) false = .offen ∧
    klage36 .rechtsprechung kalender2026 (kt 2026 12 8) (kt 2026 12 10) (.verzicht (some (kt 2026 12 8))) false = .offen := by decide

/-- **Bezugstag der ‚einstweilen noch nicht abgelaufenen Frist‘ (§ 36 Abs 1 Z 3, je Lesart):** Verzicht bis Montag, 30. 11. 2026 (Werktag), Bewilligung am 20. 11., Entscheidung über die Klage am 15. 12.: am Tag der Bewilligung läuft die Frist noch (`ja`), am Tag der Entscheidung ist sie abgelaufen (`nein`); beide Lesarten zusammen `offen`, die Impugnationsklage ist daher ohne Rekurs `offen`. Entscheidung am 30. 11.: beide `ja`. Bewilligung und Entscheidung nach dem 30. 11.: beide `nein`. Verzicht überhaupt: beide `ja`. -/
theorem verzichtBezugstag35_beispiel :
    verzichtLesart35 .bewilligung kalender2026 (some (kt 2026 11 30)) (kt 2026 11 20) (kt 2026 12 15) = .ja ∧
    verzichtLesart35 .entscheidung kalender2026 (some (kt 2026 11 30)) (kt 2026 11 20) (kt 2026 12 15) = .nein ∧
    verzichtBeide35 kalender2026 (some (kt 2026 11 30)) (kt 2026 11 20) (kt 2026 12 15) = .offen ∧
    klageBeide36 kalender2026 (kt 2026 11 20) (kt 2026 12 15) (.verzicht (some (kt 2026 11 30))) false = .offen ∧
    verzichtBeide35 kalender2026 (some (kt 2026 11 30)) (kt 2026 11 20) (kt 2026 11 30) = .ja ∧
    klageBeide36 kalender2026 (kt 2026 11 20) (kt 2026 11 30) (.verzicht (some (kt 2026 11 30))) false = .besteht ∧
    verzichtBeide35 kalender2026 (some (kt 2026 11 30)) (kt 2026 12 1) (kt 2026 12 15) = .nein ∧
    verzichtBeide35 kalender2026 none (kt 2026 11 20) (kt 2026 12 15) = .ja := by decide

/-- **§ 36 Abs 1 Z 1 mit § 7 Abs 2 (Feiertag):** Fällig laut Titel am Dienstag, 8. 12. 2026 (Feiertag): Bewilligung am 7. 12.: Einwendung begründet (`ja`); am 8. und 9. 12. `offen` (Rahmen bis § 903 ABGB); am 10. 12. nicht begründet. -/
theorem faelligkeitBestritten36_feiertag :
    faelligkeitBestritten36 kalender2026 (.faelligAm (kt 2026 12 8)) (kt 2026 12 7) = some .ja ∧
    faelligkeitBestritten36 kalender2026 (.faelligAm (kt 2026 12 8)) (kt 2026 12 8) = some .offen ∧
    faelligkeitBestritten36 kalender2026 (.faelligAm (kt 2026 12 8)) (kt 2026 12 9) = some .offen ∧
    faelligkeitBestritten36 kalender2026 (.faelligAm (kt 2026 12 8)) (kt 2026 12 10) = some .nein ∧
    faelligkeitBestritten36 kalender2026 .sofort (kt 2026 12 7) = some .nein := by decide

/-- **§ 37 Abs 1 (je Sicht):** Eigentum eines Dritten an der gepfändeten Sache, das die Exekution unzulässig machen würde: `besteht`; am Zubehör ebenso; ohne Behauptung, als Partei oder an etwas anderem ‚nicht geregelt‘. Versprechen, nicht zu exekutieren: Wortlaut nach der Wertung, Rechtsprechung ‚nicht geregelt‘ (RS0000988). -/
theorem widerspruch37_sichten :
    widerspruch37 .wortlaut true true .gegenstand .rechtAmGegenstand .ja = .besteht ∧
    widerspruch37 .rechtsprechung true true .zubehoer .rechtAmGegenstand .ja = .besteht ∧
    widerspruch37 .wortlaut true true .teil .rechtAmGegenstand .offen = .offen ∧
    widerspruch37 .wortlaut true true .gegenstand .rechtAmGegenstand .nein = .nichtGeregelt ∧
    widerspruch37 .wortlaut false true .gegenstand .rechtAmGegenstand .ja = .nichtGeregelt ∧
    widerspruch37 .wortlaut true false .gegenstand .rechtAmGegenstand .ja = .nichtGeregelt ∧
    widerspruch37 .wortlaut true true .anderes .rechtAmGegenstand .ja = .nichtGeregelt ∧
    widerspruch37 .wortlaut true true .gegenstand .versprechen .ja = .besteht ∧
    widerspruch37 .rechtsprechung true true .gegenstand .versprechen .ja = .nichtGeregelt := by decide

/-- **§ 37 Abs 2:** Streitgenossen nur, wenn die Klage zugleich gegen beide gerichtet ist. -/
theorem streitgenossen37_beispiele :
    streitgenossen37 true true = .besteht ∧ streitgenossen37 true false = .nichtGeregelt ∧
    streitgenossen37 false true = .nichtGeregelt := by decide

/-- **§ 37 Abs 3, Grenze:** Antrag beim Gericht 1, Exekutionsgericht 2, Vollzugsbeginn am 10. 11. 2026: Klage am 9. 11. beim Gericht 1, am 11. 11. beim Gericht 2; am 10. 11. bei beiden `offen`; ohne Vollzugsbeginn beim Gericht 1; ist es dasselbe Gericht, am 10. 11. `besteht`. -/
theorem gericht37_grenze :
    gericht37 1 2 (some (kt 2026 11 10)) (kt 2026 11 9) 1 = .besteht ∧
    gericht37 1 2 (some (kt 2026 11 10)) (kt 2026 11 9) 2 = .nichtGeregelt ∧
    gericht37 1 2 (some (kt 2026 11 10)) (kt 2026 11 11) 2 = .besteht ∧
    gericht37 1 2 (some (kt 2026 11 10)) (kt 2026 11 11) 1 = .nichtGeregelt ∧
    gericht37 1 2 (some (kt 2026 11 10)) (kt 2026 11 10) 1 = .offen ∧
    gericht37 1 2 (some (kt 2026 11 10)) (kt 2026 11 10) 2 = .offen ∧
    gericht37 1 2 (some (kt 2026 11 10)) (kt 2026 11 10) 3 = .nichtGeregelt ∧
    gericht37 1 2 none (kt 2026 11 10) 1 = .besteht ∧
    gericht37 1 1 (some (kt 2026 11 10)) (kt 2026 11 10) 1 = .besteht := by decide

/-- **§ 38 Abs 1 (für alle Zuweisungen und Werte):** Muss die Klage beim Bezirksgericht angebracht werden, ist es zuständig, was immer die Jurisdiktionsnorm sonst sagte. -/
theorem sachlich38_bezirksgericht (sonder : Option Sonderzuweisung) (gerichtshofZugewiesen : Bool) (wert : Nat) :
    sachlich38 true sonder gerichtshofZugewiesen wert = .bezirksgericht := rfl

/-- **§ 38 Abs 1 gegen § 49 JN:** Streitwert 20 000 Euro: nach der Jurisdiktionsnorm der Gerichtshof, nach § 38 das Bezirksgericht; 15 000 Euro: nach beiden das Bezirksgericht; nicht beim Bezirksgericht anzubringen: die Jurisdiktionsnorm. -/
theorem sachlich38_gegen_jn :
    JN.Zustaendigkeit.sachlichZustaendig none false 2000000 = .gerichtshofErsterInstanz ∧
    sachlich38 true none false 2000000 = .bezirksgericht ∧
    sachlich38 false none false 2000000 = .gerichtshofErsterInstanz ∧
    sachlich38 false none false 1500000 = .bezirksgericht := by decide

/-- Gerichtsstandslage mit wirksam vereinbartem Gericht 5 (für die Beispiele). -/
def musterVereinbarung38 : Gerichtsstandslage :=
  { vereinbart := some 5, vereinbartUrkundlich := true, vereinbartBestimmt := true }

/-- **§ 38 Abs 2 und 3:** Wirksame Vereinbarung nach § 104 Abs 1 JN: ohne andere ausdrückliche Bestimmung `ausgeschlossen`, mit ihr `besteht`, offen `offen`. Einlassung nach § 104 Abs 3 JN (vertreten oder belehrt, ohne Einrede): ebenso `ausgeschlossen`; weder vertreten noch belehrt: ‚nicht geregelt‘. Weder Vereinbarung noch Einlassung: ‚nicht geregelt‘. -/
theorem gerichtsbarkeit38_beispiele :
    gerichtsbarkeit38 musterVereinbarung38 .bezirksgericht .bezirksgericht false false false false false .nein = .ausgeschlossen ∧
    gerichtsbarkeit38 musterVereinbarung38 .bezirksgericht .bezirksgericht false false false false false .ja = .besteht ∧
    gerichtsbarkeit38 musterVereinbarung38 .bezirksgericht .bezirksgericht false false false false false .offen = .offen ∧
    gerichtsbarkeit38 {} .bezirksgericht .bezirksgericht false true false true false .nein = .ausgeschlossen ∧
    gerichtsbarkeit38 {} .bezirksgericht .bezirksgericht false true true true false .nein = .nichtGeregelt ∧
    gerichtsbarkeit38 {} .bezirksgericht .bezirksgericht false true false false true .nein = .ausgeschlossen ∧
    gerichtsbarkeit38 {} .bezirksgericht .bezirksgericht false true false false false .nein = .nichtGeregelt ∧
    gerichtsbarkeit38 {} .bezirksgericht .bezirksgericht false false false false false .nein = .nichtGeregelt := by decide

end AustrianLawLean.EO.Einwendungen35
