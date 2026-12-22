import AustrianLawLean.EO.Bestellung99
import AustrianLawLean.EO.Weiterer94
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Fristart78

/-!
# Verteilungstagsatzung, Einstellung der Zwangsverwaltung, Anteile und Rekurs (§§ 128, 129, 130, 131, 132 EO)

Das Modul erfasst die Verhandlung über die Ansprüche bei der Tagsatzung zur Verteilung der Ertragsüberschüsse, die Verweisung von Widersprüchen auf den Rechtsweg, die Befugnis zum Widerspruch und den Verweis auf die Meistbotsverteilung mit §§ 212 Abs 2, 214 Abs 2 und 231 Abs 2 (§ 128); die Einstellung der Zwangsverwaltung nach Tilgung, wegen unzureichender Erträgnisse oder Kosten und auf Antrag des betreibenden Gläubigers, auch bei mehreren Gläubigern (§ 129); die Verständigung von der Einstellung und ihre Folgen (§ 130, das Original zu `Bestellung99.folge130`); die Anwendung auf Liegenschaftsanteile, Superädifikate und Baurechte (§ 131, neben `Weiterer94.verweis96`); und den Ausschluss des Rekurses (§ 132, mit `Rekurs65.rekurs65`). Die Präklusion rechnet über `Saeumnis55a.praeklusion57`, die Empfänger über `Bestellung99.zustellung99`, die bücherliche Anmerkung über `Zwangsverwaltung97.anmerkung98`, die Rechtskraft über `Rekurs65.rekursfristEnde65`, das Fristende über `Fristart78.ende78`, der Abgleich mit § 97 Abs 4 über `Zwangsverwaltung97.abs4_97` und mit § 39 Abs 1 Z 8 über `Einstellung39.tatbestand39`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 128 (`NOR40237161`), § 129 (`NOR40234059`), § 130 (`NOR40234060`), § 131 (`NOR40233690`), § 132 (`NOR40233691`).

Verweisziele des § 128 Abs 4 (gleiche Gesetzesnummer, sinngemäß gerechnet, nicht vollständig abgebildet): § 212 Abs 2 (`NOR40237097`) in `verhandlung128`, § 214 Abs 2 erster Halbsatz (`NOR40234091`) in `einverstaendnis128`, § 231 Abs 2 Satz 1 (`NOR40237107`) in `ausfuehrung128`.

Zitate:
* **§ 128 EO:**
  * § 128 Abs 1: „Bei der Tagsatzung ist über die erfolgten Anmeldungen und die von amtswegen zu beachtenden Ansprüche, sowie über die Reihenfolge und Art ihrer Befriedigung zu verhandeln.“
  * § 128 Abs 2: „Widersprüche, die hiebei gegen die Bezahlung einzelner angemeldeter oder von amtswegen zu berücksichtigender Forderungen oder ihrer Zinsen aus den Ertragsüberschüssen, gegen die beantragte Reihenfolge der Bezahlung, gegen die Höhe der auszufolgenden Beträge oder gegen die Berechtigung zur Empfangnahme der Zahlungen erhoben werden, sind nur dann auf den Rechtsweg zu verweisen, wenn die Entscheidung über den Widerspruch von der Ermittlung und Feststellung streitiger Tatsachen abhängt.“
  * § 128 Abs 3 Satz 1: „Zur Erhebung von Widersprüchen sind alle Gläubiger befugt, deren Ansprüche beim Ausfallen des bestrittenen Rechtes aus den Ertragsüberschüssen zum Zug kommen könnten; die Befugnis zum Widerspruche steht unter dieser Voraussetzung insbesondere auch den Afterpfandgläubigern zu.“
  * § 128 Abs 3 Satz 2: „Der Verpflichtete kann nur gegen die Berücksichtigung solcher Ansprüche Widerspruch erheben, für welche ein Exekutionstitel nicht vorliegt.“
  * § 128 Abs 4 Satz 1: „Das weitere Verfahren bei Erhebung von Widersprüchen, die Rechtsfolgen der versäumten Klagsanbringung, die Erlassung des Verteilungsbeschlusses, die Ausfolgung der zugewiesenen Beträge an die Berechtigten und der Einfluss anhängiger Widerspruchsprozesse auf die Ausführung des Verteilungsbeschlusses bestimmen sich nach den für die Meistbotsverteilung aufgestellten Vorschriften.“
  * § 128 Abs 4 Satz 2: „§ 212 Abs. 2 und § 214 Abs. 2 erster Halbsatz gelten sinngemäß.“
  * Verweisziel § 212 Abs 2 (`NOR40237097`): „Ansprüche, welche selbst beim Ausfallen vorausgehender bestrittener Ansprüche aus dem Versteigerungserlös nicht zum Zug kommen würden, sind in die Verhandlung nicht einzubeziehen.“
  * Verweisziel § 214 Abs 2 (`NOR40234091`): „Soweit die im einzelnen Falle davon betroffenen berechtigten Personen einig sind, erfolgt die Verteilung nach Maßgabe dieses Einverständnisses; andernfalls sind dabei die nachfolgenden Vorschriften zu beobachten.“
  * Verweisziel § 231 Abs 2 Satz 1 (`NOR40237107`): „Wer infolge Widerspruches auf den Rechtsweg verwiesen ist, muss sich binnen einem Monat nach Zustellung des Verteilungsbeschlusses darüber ausweisen, dass er das zur Erledigung des Widerspruches notwendige Streitverfahren bereits anhängig gemacht habe, widrigens der Verteilungsbeschluss auf Antrag eines jeden durch den Widerspruch betroffenen Berechtigten ohne Rücksicht auf den Widerspruch ausgeführt wird.“
* **§ 129 EO:**
  * § 129 Abs 1: „Die Zwangsverwaltung ist von Amts wegen oder auf Antrag des Verpflichteten einzustellen, wenn sämtliche Forderungen samt Nebengebühren getilgt sind, zu deren Hereinbringung die Zwangsverwaltung bewilligt wurde.“
  * § 129 Abs 2: „Das Exekutionsgericht hat die Einstellung der Zwangsverwaltung von Amts wegen oder auf Antrag anzuordnen, wenn die Fortsetzung der Zwangsverwaltung besondere Kosten erfordern würde, die aus den Einkünften der Liegenschaft nicht bestritten werden können, und der betreibende Gläubiger den nötigen Geldbetrag nicht vorschießt, oder wenn nach den Verhältnissen die Erzielung von Erträgnissen, die zur Befriedigung des führenden betreibenden Gläubigers verwendet werden könnten, überhaupt nicht oder doch innerhalb eines Jahres nicht zu erwarten ist oder diese Erträgnisse nicht einmal 25% der laufenden Zinsen des betriebenen Kapitals decken.“
  * § 129 Abs 3: „Der Einstellung hat eine Einvernehmung der Parteien und des Verwalters vorauszugehen.“
  * § 129 Abs 4 Satz 1: „Die Zwangsverwaltung ist ferner jederzeit auf Antrag des betreibenden Gläubigers einzustellen.“
  * § 129 Abs 4 Satz 2: „Findet gleichzeitig zu Gunsten mehrerer Gläubiger Zwangsverwaltung statt, so hat der nur von einem derselben gestellte Antrag auf Einstellung der Zwangsverwaltung bloß die Wirkung, dass dieser Gläubiger die Rechte und Pflichten eines betreibenden Gläubigers verliert, die zu seinen Gunsten vollzogene Anmerkung der Zwangsverwaltung gelöscht wird und die Forderung dieses Gläubigers künftighin lediglich nach Maßgabe ihrer sonstigen Sicherstellung (§§ 120 Abs. 2 Z 5, 124 Z 3 und 126) bei den Verteilungen der Erträgnisse berücksichtigt wird.“
* **§ 130 EO:**
  * § 130 Abs 1: „Von der Einstellung einer Zwangsverwaltung sind der Verpflichtete und der betreibende Gläubiger sowie nach Eintritt der Rechtskraft der Verwalter die in § 99 Abs. 2 genannten öffentlichen Organe und die dort genannten Miteigentümer der Liegenschaft zu verständigen.“
  * § 130 Abs 2 Satz 1: „Mit Rechtskraft des Einstellungsbeschlusses erlangt der Verpflichtete wieder die Befugnis zur Bewirtschaftung und Benützung der Liegenschaft, zur Einziehung der Erträgnisse und zur Verfügung über dieselben.“
  * § 130 Abs 2 Satz 2: „Das Exekutionsgericht hat die bücherliche Löschung der Anmerkung der Zwangsverwaltung von amtswegen zu veranlassen und den Verwalter zur Übergabe der Liegenschaft an den Verpflichteten, zur Verständigung jener Personen, die gemäß § 110 zur Zahlung an den Verwalter aufgefordert wurden, sowie zur Erstattung der Schlussrechnung anzuweisen.“
  * § 130 Abs 2 Satz 3: „Ein aus der Schlussrechnung sich ergebender Restbetrag ist dem Verpflichteten herauszugeben, sofern der betreibende Gläubiger mit Zustimmung des Verpflichteten nichts anderes beantragt.“
* **§ 131 EO:**
  * § 131: „Soweit das Gesetz nichts anderes bestimmt, sind die Bestimmungen über die Zwangsverwaltung von Liegenschaften auch auf einzelne Liegenschaftsanteile, Superädifikate und Baurechte anzuwenden.“
* **§ 132 EO:**
  * § 132 Satz 1: „Gegen die in den §§ 99 und 100 bezeichneten Beschlüsse und gegen die Beschlüsse, durch welche:“
  * § 132 Z 1: „die bücherliche Anmerkung der Einleitung der Zwangsverwaltung angeordnet wird (§ 98) und“
  * § 132 Z 2 Satz 1: „der Zeitpunkt der Verteilung der Ertragsüberschüsse bestimmt wird (§ 122).“
  * § 132 Schlussteil: „findet ein Rekurs nicht statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 128 (4 Treffer, alle gelesen), § 129 (16 Treffer, nur die ersten zehn gelesen, die übrigen sechs nicht gelesen), § 130 (5 Treffer, alle gelesen), § 131 (2 Treffer, beide gelesen), § 132 (17 Treffer, nur die ersten zehn gelesen, die übrigen sieben nicht gelesen). VwGH und VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 128, OGH **RS0002650** (`ECLI:AT:OGH0002:1981:RS0002650`, 3Ob125/80; 3Ob76/85; 3Ob127/89 (3Ob128/89 -3Ob133/89); 3Ob81/98b; 3Ob228/97v; 3Ob217/99d; 8Ob271/00m; 3Ob113/02t; 3Ob162/02y; 8Ob219/02t; 3Ob258/08z; 3Ob2/20w; 2020-05-27): »Es genügt nicht, daß in der Verteilungstagsatzung lediglich die Anmeldungen protokolliert werden. Der Verhandlungsleiter hat alle seiner Ansicht nach zum Zug gelangenden Ansprüche ziffernmäßig genau festzustellen und im Tagsatzungsprotokoll anzuführen. Bei Ansprüchen, die nur auf Anmeldung zu berücksichtigen sind, hat das Gericht bei Unklarheiten der Anmeldung den Anmeldenden iSd § 78 EO und § 182 Abs 1 ZPO zu einem präzisen Vorbringen anzuleiten. Wenn sich das Gericht infolge gegensätzlichen Auffassungen der Beteiligten hinsichtlich der Anmeldung darauf beschränkt, den Widerspruch auf den Rechtsweg zu verweisen, ist das Verfahren mangelhaft geblieben.« Einordnung: Über den Wortlaut des Abs 1 hinaus (ziffernmäßige Feststellung, Anleitung; siehe Spannungen), gerechnet in `handlungNach128`; der letzte Satz deckt sich mit Abs 2 (ohne streitige Tatsachen keine Verweisung, `rechtsweg128`).
* § 128, OGH **RS0002634** (`ECLI:AT:OGH0002:1985:RS0002634`, 3Ob76/85; 1985-07-03): »Die bei sonstigem Ausschluß von der jeweils in Frage stehenden Verteilung nach § 127 Abs 2 EO spätestens bei der Tagsatzung zur Verteilung der Ertragsüberschüsse vorzunehmende Anmeldung nicht betreibender Gläubiger hat die im § 124 Z 3 EO bezeichneten Leistungen aus Forderungen und Rechten, die auf der Liegenschaft sichergestellt sind, so aufgeschlüsselt anzugeben, daß die Anmeldung auch überprüfbar ist, weil nur dann bei der Tagsatzung über die erfolgten Anmeldungen und die von Amts wegen zu beachtenden Ansprüche, sowie über deren Reihenfolge und Art ihrer Befriedigung verhandelt werden kann (§ 128 Abs 1 EO).« Einordnung: Betrifft die Anmeldung nach § 127 Abs 2 (Modul `Verteilung122`); für § 128 Abs 1 nur Quelle (zitiert den Wortlaut).
* § 128, OGH **RS0002656** (`ECLI:AT:OGH0002:1975:RS0002656`, 3Ob145/75; 1975-06-24): »Diese Bestimmungen bezwecken, dem Verpflichteten wegen allfälliger Einwendungen gegen einen durch Exekutionstitel gedeckten Anspruch iSd § 35 EO kein die Erlösverteilung hemmendes Widerspruchsrecht einzuräumen.« Einordnung: Zweck des Abs 3 Satz 2; bestätigt den Wortlaut (Quelle), gerechnet in `widerspruch128` (mit Titel ausgeschlossen).
* § 128, OGH **RS0002653** (`ECLI:AT:OGH0002:1957:RS0002653`, 7Ob566/56; 1957-01-23): »Zum Widerspruchsrecht des geschädigten Eigentümers, dem rückgestellt wurde, im Exekutionsverfahren gegen den Erwerber.« Einordnung: Nur ein Hinweis auf das Thema (Rückstellung); kein Inhalt zum geltenden Text, nicht modelliert.
* § 129, OGH **RS0002669** (`ECLI:AT:OGH0002:1957:RS0002669`, 1Ob514/57; 3Ob37/82; 8Ob5/04z; 6Ob236/17z; 2018-01-17): »Unzulässigkeit eines Rekurses gemäß § 528 ZPO gegen einen Beschluß des Rekursgerichtes, mit dem der Rekurs des Betreibenden gegen den Beschluß des Erstgerichtes, der ihm dem Erlag eines Kostenvorschusses unter Androhung der allfälligen Einstellung der Zwangsverwaltung aufträgt, zurückgewiesen wurde.« Einordnung: Rechtsmittel gegen den Auftrag zum Kostenvorschuss (§ 528 ZPO); nicht modelliert.
* § 129, OGH **RS0002666** (`ECLI:AT:OGH0002:1953:RS0002666`, 3Ob265/53; 3Ob203/88; 3Ob71/11d; 2011-05-11): »Zur Einstellung der Zwangsverwaltung nach dieser Gesetzesstelle.« Einordnung: Nur ein Hinweis auf das Thema, ohne Inhalt; nicht modelliert.
* § 129, OGH **RS0126772** (`ECLI:AT:OGH0002:2011:RS0126772`, 3Ob71/11d; 2011-05-11): »Für eine Einstellung der Exekution müssen die beiden in § 129 Abs 2 EO geregelten Einstellungsgründe (keine Kostendeckung, keine Forderungstilgung) nicht kumulativ vorliegen.« Einordnung: Bestätigt das ‚oder‘ des Abs 2 (Quelle); `einstellung129abs2_jeder_fall`.
* § 129, OGH **RS0124638** (`ECLI:AT:OGH0002:2009:RS0124638`, 3Ob47/09x; 2009-03-25): »Die Zwangsverwaltung kann schon dann nach § 129 Abs 2 zweiter Fall EO eingestellt werden, wenn aus den tatsächlichen oder zu erwartenden Erträgnissen bei der Verteilung der (führende) betreibende Gläubiger nach den Zuweisungen an vorrangige, etwa an die auf der Liegenschaft sichergestellten, Gläubiger, voraussichtlich weniger als 25 % der jährlichen Zinsen der betriebenen Forderung erhalten könnte.« Einordnung: Auslegung des Abs 2 (Erträgnisse nach den Zuweisungen an Vorrangige, jährliche Zinsen); gerechnet in `ertragsfall129` (Eingaben: Erträgnisse nach den Vorrangigen und Jahreszinsen). Der Rechtssatz nennt den Fall ‚zweiter Fall‘, das Modell zählt die Kosten als ersten und die 25 % als dritten Fall.
* § 129, OGH **RS0002662** (`ECLI:AT:OGH0002:1927:RS0002662`, 1Ob460/27; 3Ob203/88; 3Ob140/07w; 2007-10-23): »Einstellung der Zwangsverwaltung bei Unmöglichkeit der Bezahlung eines nennenswerten Teiles der Zinsen der Forderung des betreibenden Gläubigers.« Einordnung: Bestätigt den dritten Fall des Abs 2 (Quelle); die Grenze von 25 % rechnet `ertragsfall129`.
* § 129, OGH **RS0121993** (`ECLI:AT:OGH0002:2007:RS0121993`, 3Ob18/07d; 2007-03-29): »Anlässlich der Bewilligung der Exekution durch Zwangsverwaltung ist deren Aussicht auf Erfolg idR nicht zu prüfen.« Einordnung: Betrifft die Bewilligung (§ 97, `Zwangsverwaltung97.bewilligung97`); hier nicht modelliert.
* § 129, OGH **RS0121903** (`ECLI:AT:OGH0002:2007:RS0121903`, 5Ob9/07w; 2007-03-20): »§ 103 Abs 2 EO bezieht sich nur auf die Einheitlichkeit des Verwertungsverfahrens. Keinesfalls kann darin die Normierung einer Änderung der bücherlichen Rangordnung des zeitlich und daher in der bücherlichen Rangordnung nachfolgenden betreibenden Gläubigers erblickt werden. Der Beitritt weiterer Gläubiger zu einer Zwangsverwaltung schafft eigene Befriedigungsrechte im Rang der jeweiligen bücherlichen Anmerkungen.« Einordnung: Betrifft § 103 und den Rang mehrerer betreibender Gläubiger (§ 125 Abs 1 Satz 2, Modul `Verteilung122`); für § 129 Abs 4 Satz 2 nur Hintergrund (eigene Befriedigungsrechte je Gläubiger); nicht modelliert.
* § 129, LG Eisenstadt (Gericht zweiter Instanz, nicht OGH) **RES0000108** (`ECLI:AT:LG00309:2006:RES0000108`, 13R288/05h; 2006-10-30): »1. Eine Zwangsverwaltung ist auch von Anteilen an Liegenschaften möglich. Die Bewilligung einer Zwangsverwaltung eines Anteils bildet gegenüber der Bewilligung der Zwangsverwaltung der gesamten Liegenschaft ein Minus. Ein Hälfteeigentümer kann die Zwangsverwaltung der gesamten Liegenschaft nur hinsichtlich seines Anteils bekämpfen. 2. Weder ein Veräußerungs- und Belastungsverbot noch ein Nachlegat hindert die Bewilligung der Zwangsverwaltung. Das trifft auch auf die fideikommissarische Substitution zu.« Einordnung: Zur Bewilligung (§ 97, schon in `Zwangsverwaltung97.wegenLast97`); Punkt 1 deckt sich mit § 131 (Anteile, Quelle).
* § 129, OGH **RS0002674** (`ECLI:AT:OGH0002:1990:RS0002674`, 3Ob152/89 (3Ob153/89); 1990-02-07): »Erfolgt die Einstellung der Zwangsverwaltung auf Antrag des betreibenden Gläubigers oder ist aus anderen Gründen ein Rekurs gegen den Einstellungsbeschluß von vornherein nicht zu erwarten, empfiehlt es sich, den die Rechtswirkungen der Einstellung durchführenden Beschluß mit dem Einstellungsbeschluß zu verbinden.« Einordnung: Eine Empfehlung ohne Rechtsfolge; Folgerung: Den Zeitpunkt der Maßnahmen nach § 130 Abs 2 Satz 2 legt der Text nicht fest (`einstellungsfolge130` liest dafür die Rechtskraft nicht); nicht modelliert.
* § 129, OGH **RS0002561** (`ECLI:AT:OGH0002:1973:RS0002561`, 3Ob64/73 (3Ob65/73); 1973-04-24): »Die Zwangsverwaltung ist trotz rechtsgültiger Verfügung des Hauseigentümers iS des § 42 Abs 2 MG aufrecht zu erhalten, wenn außer den abgetretenen Hauptmietzinsen noch andere Nutzungen und Einkünfte der verwalteten Liegenschaft vorhanden sind oder wenn der betreibende Gläubiger auf die abgetretenen Hauptmietzinse zumindest für die Dauer der Zwangsverwaltung ausdrücklich oder konkludent verzichtet; in diesen beiden Fällen muß noch die weitere Voraussetzung gegeben sein, daß von diesen durch die Zession nicht oder nicht mehr betroffenen Erträgnissen nach Berichtigung der im § 120 EO angeführten Verwaltungsauslagen, zu denen die durch die Abtretung der Hauptmietzinse sichergestellten Darlehensrückzahlungen für die vor der Zwangsverwaltung durchgeführten Instandhaltungsarbeiten nicht gehören, noch etwas zur zumindest teilweisen Befriedigung der betreibenden Gläubigerin übrig bleibt.« Einordnung: Rechtssatz zu früherer Rechtslage (§ 42 Abs 2 MG, vor dem MRG; Folgerung, Fassungsgeschichte nicht gelesen); nicht modelliert.
* § 130, OGH **RS0002678** (`ECLI:AT:OGH0002:1957:RS0002678`, 3Ob382/57; 3Ob91/12x; 2012-06-14): »Der Zwangsverwalter ist berechtigt, die bis zur Einstellung der Zwangsverwaltung fällig gewordenen Leistung einzuklagen, mag auch die Zwangsverwaltung inzwischen eingestellt worden sein. § 130 Abs 2 EO bezieht sich nur auf die Erträgnisse, die nach Einstellung der Zwangsverwaltung anfallen.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); gerechnet in `befugnisNach130` und `verwalterNach130`.
* § 130, OGH **RS0002559** (`ECLI:AT:OGH0002:1973:RS0002559`, 3Ob66/73; 3Ob152/89 (3Ob153/89); 5Ob209/99t; 5Ob211/99m; 3Ob258/08z; 3Ob91/12x; 2012-06-14): »Die dem Verwalter nach §§ 109 bis 112 EO eingeräumten Befugnisse und Berechtigungen treten mit der Übergabe des den Gegenstand der Zwangsverwaltung bildenden Vermögens an den Verwalter in Kraft (Pollak, System 2. Aufl 947; SZ 10/296; 28/140) und enden mit der rechtskräftigen Einstellung der Zwangsverwaltung (Heller-Berger-Stix, Komm z EO 4. Aufl, 1069). Denn damit erlangt der Verpflichtete nach § 130 Abs 2 EO wieder die Befugnis zur Bewirtschaftung und Benützung seines Vermögens sowie zur Einziehung und Verfügung über die Erträgnisse desselben. Die vorgenannte Gesetzesbestimmung ist allerdings in der Weise ausdehnend auszulegen, daß dem Zwangsverwalter wirtschaftlicher Unternehmungen noch eine angemessene Frist zu deren Übergabe einzuräumen ist. Ab Beendigung der Tätigkeit des Zwangsverwalters gehen nicht nur die Rechte auf die an die Zwangsverwaltungsmasse zu erbringenden Leistungen, sondern auch alle Verpflichtungen, die aus der Masse zu erfüllen sind, auf den Verpflichteten über. Dieser tritt somit von selbst in sämtliche Verbindlichkeiten ein, die während der Zwangsverwaltung vom Verwalter begründet worden sind (Heller-Berger-Stix, Komm z EO 4. Aufl; 1069; ÖRZ 1937,152). Wenn der Zwangsverwalter nach Beendigung der Zwangsverwaltung weiterhin Zahlungen aus Mitteln der Zwangsverwaltungsmasse leistet, so erfüllt er damit Schuldverbindlichkeiten, zu deren Berichtigung er nicht mehr berechtigt ist, er ist daher zum Ersatz des hiedurch bewirkten Abganges verpflichtet (Heller-Berger-Stix, Komm z EO 4. Aufl, 1018). Für die dem Verwalter aufgetragenen Ersätze sieht aber die EO eine Verzinsung nicht vor.« Einordnung: Über den Wortlaut hinaus (Ende der Befugnisse des Verwalters, Frist beim Unternehmen; siehe Spannungen), gerechnet in `verwalterNach130`; der Übergang der Verbindlichkeiten und die Ersatzpflicht sind nicht modelliert.
* § 130, OGH **RS0002573** (`ECLI:AT:OGH0002:1973:RS0002573`, 3Ob66/73; 3Ob91/12x; 2012-06-14): »Ab Übergabe des Gegenstandes der Zwangsverwaltung nach Beendigung der Zwangsverwaltung an den Verpflichteten ist der Zwangsverwalter nicht mehr berechtigt, irgendwelche Verwaltungshandlungen vorzunehmen, insbesondere Zahlungen zu leisten oder soche entgegenzunehmen.« Einordnung: Über den Wortlaut hinaus; gerechnet in `verwalterNach130` (nach der Übergabe `ausgeschlossen`).
* § 130, OGH **RS0002674** (`ECLI:AT:OGH0002:1990:RS0002674`, 3Ob152/89 (3Ob153/89); 1990-02-07): »Erfolgt die Einstellung der Zwangsverwaltung auf Antrag des betreibenden Gläubigers oder ist aus anderen Gründen ein Rekurs gegen den Einstellungsbeschluß von vornherein nicht zu erwarten, empfiehlt es sich, den die Rechtswirkungen der Einstellung durchführenden Beschluß mit dem Einstellungsbeschluß zu verbinden.« Einordnung: wie bei § 129 (Empfehlung, nicht modelliert).
* § 130, OGH **RS0002701** (`ECLI:AT:OGH0002:1972:RS0002701`, 5Ob2/72; 1972-02-01): »Solange die Anordnung der Verwaltung aufrecht ist, können weder die Parteien noch das Gericht auf die ordnungsgemäße Durchführung der Verwaltung, zu der auch die Rechnungslegung des Verwalters gehört, verzichten.« Einordnung: Betrifft die Rechnungslegung während der Verwaltung; Folgerung für die Schlussrechnung (§ 130 Abs 2 Satz 2), die `einstellungsfolge130` ohnehin stets verlangt; nicht eigens modelliert.
* § 131, LG Eisenstadt (Gericht zweiter Instanz, nicht OGH) **RES0000021** (`ECLI:AT:LG00309:2004:RES0000021`, 13R86/04a; 2004-04-07): »Bei der zwangsweisen Pfandrechtsbegründung kommt als Verpflichteter nur jemand in Frage, der im Grundbuch als Eigentümer aufscheint. Für eine Realexekution reicht außerbücherliches Eigentum nicht aus; maßgebens ist somit der Grundbuchsstrand.« Einordnung: Betrifft die zwangsweise Pfandrechtsbegründung; für die Zwangsverwaltung regelt § 98 Abs 4 den nicht eingetragenen Verpflichteten (`Zwangsverwaltung97.eigentum98`); hier nicht modelliert.
* § 131, OGH **RS0002848** (`ECLI:AT:OGH0002:1938:RS0002848`, 3Ob191/38; 1938-03-22): »Wurde vor Bewilligung der Zwangsverwaltung eines Hausanteiles eine große Instandhaltungsarbeit an dem Haus durchgeführt und deren Bezahlung in der Art geregelt, daß sie aus den künftig abreifenden Hauserträgnissen erfolgen soll, so kann der Zwangsverwalter die Ausfolgung von Erträgnissen nur begehren, soweit nach der vereinbarungsgemäßen Bezahlung der geleisteten Instandhaltungsarbeiten noch etwas erübrigt.« Einordnung: Setzt die Zwangsverwaltung eines Hausanteils voraus (deckt sich mit § 131, Quelle); die Bindung an die Vereinbarung ist nicht modelliert.
* § 132, OGH **RS0002682** (`ECLI:AT:OGH0002:1928:RS0002682`, 4Ob450/28; 3Ob12/02i (3Ob13/02m); 3Ob233/09z; 5Ob3/11v; 5Ob211/13k; 5Ob221/14g; 2015-01-27): »Unanfechtbarkeit des Beschlusses des Rekursgerichtes auf Enthebung des Zwangsverwalters.« Einordnung: Rechtssatz zu früheren Fassungen (Folgerung: der geltende § 132 nennt die Enthebung nicht, Z 3 und 4 sind durch BGBl. I Nr. 86/2021 aufgehoben; die Fassungsgeschichte ist nicht gelesen); `rekurs132` gibt für die Enthebung ‚nicht geregelt‘ (sonstiger Beschluss); nicht modelliert.
* § 132, OGH **RS0130072** (`ECLI:AT:OGH0002:2015:RS0130072`, 5Ob221/14g; 2015-01-27): »Die Revisionsrekurszulässigkeit gegen einen Sachbeschluss, mit dem die Ausdehnung einer schon bewilligten Zwangsverwaltung auf weitere Erhaltungsarbeiten bewilligt wird, richtet sich nicht nach § 132 EO, sondern nach § 6 Abs 2 iVm § 37 Abs 3 Z 16 MRG.« Einordnung: Grenzt den Anwendungsbereich ab (Zwangsverwaltung nach § 6 Abs 2 MRG); deckt sich damit, dass § 132 für andere Beschlüsse nichts sagt (`rekurs132`, sonstiger Beschluss); MRG nicht modelliert.
* § 132, LG Eisenstadt (Gericht zweiter Instanz, nicht OGH) **RES0000107** (`ECLI:AT:LG00309:2006:RES0000107`, 13R118/05h; 2006-10-30): »1. Der Rekurs gegen einen Beschluss, durch welchen dem Zwangsverwalter Anweisungen über die Art und Weise der Verwaltung erteilt werden, ist unzulässig. Wenn das Erstgericht den Zwangsverwalter anweist, eine Bestandzinsklage einzubringen, handelt es sich um eine Anweisung im Sinne der § 109 Z 4 EO bzw. § 132 Z 3 EO. 2. Für die klagsweise Geltendmachung von fälligen Mietzinsen durch den Zwangsverwalter ist die Genehmigung des Exekutionsgerichts nicht erforderlich.« Einordnung: Rechtssatz zu einer früheren Fassung (nennt § 132 Z 3, den es nicht mehr gibt); nicht modelliert.
* § 132, OGH **RS0116289** (`ECLI:AT:OGH0002:2002:RS0116289`, 3Ob12/02i (3Ob13/02m); 2002-03-20): »Die vom Exekutionsgericht verfügte Änderung des Termins der dem Zwangsverwalter obliegenden Rechnungslegung (§ 115 EO) ist jedenfalls zufolge § 132 Z 5 EO unanfechtbar.« Einordnung: Rechtssatz zu einer früheren Fassung (nennt § 132 Z 5, den es nicht mehr gibt); nicht modelliert.
* § 132, OGH **RS0010765** (`ECLI:AT:OGH0002:1993:RS0010765`, 5Ob1071/93; 1993-10-12): »Gemäß § 109 Abs 1 EO treten die dem Verwalter zustehenden geschäftlichen Befugnisse und Berechtigungen mit der Übergabe der Liegenschaft an ihn in Kraft. Sowohl deswegen als auch nach der Bestimmung des § 132 Z 1 EO, die ein Rekursrecht gegen Beschlüsse nach § 110 EO ( Aufforderung an Dritte, denen Leistungen an den Verpflichteten obliegen, die rückständigen sowie die bis zur Einstellung der Zwangsverwaltung fällig werdenden Leistungen an den Verwalter zu entrichten ) ausschließt, steht dem bestellten Verwalter, dem die Liegenschaft noch nicht übergeben wurde, kein Rekursrecht gegen einen - gar nicht an ihn gerichteten und seine Rechtsstellung nicht beeinträchtigenden - Beschluß gem § 110 EO zu.« Einordnung: Rechtssatz zu einer früheren Fassung (der geltende § 132 Z 1 betrifft die Anmerkung nach § 98, nicht Beschlüsse nach § 110); nicht modelliert.
* § 132, OGH **RS0002639** (`ECLI:AT:OGH0002:1989:RS0002639`, 3Ob112/89 (3Ob113/89, 3Ob114/89); 1989-11-29): »Die Anweisungen über die Art und Weise der Zwangsverwaltung können den Betrieb und die Art der Rechnungsführung, die Gebarung mit den Geldern sowie den Wirtschaftsplan betreffen.« Einordnung: Inhalt der Anweisungen an den Verwalter (früher § 132 Z 3, Folgerung); nicht modelliert.
* § 132, OGH **RS0002684** (`ECLI:AT:OGH0002:1933:RS0002684`, 2Ob264/33; 7Ob88/55; 3Ob99/86; 1986-10-22): »Ein im Exekutionsverfahren durch Zwangsverwaltung der Mietrechte des Verpflichteten ergangener Beschluß des Exekutionsgerichtes über den Umfang der der verpflichteten Partei zu überlassenden Wohnräume ist unanfechtbar.« Einordnung: Rechtssatz zu einer früheren Fassung (Folgerung: der geltende § 132 nennt Beschlüsse über die Wohnräume nicht); nicht modelliert.
* § 132, OGH **RS0002833** (`ECLI:AT:OGH0002:1971:RS0002833`, 3Ob81/71; 3Ob67/79; 3Ob99/86; 1986-10-22): »Gegen den Beschluß über die Ernennung des Zwangsverwalters ist ein Rekurs unzulässig.« Einordnung: Deckt sich mit dem geltenden § 132 (Beschluss nach § 99) und mit § 79 Abs 3: Quelle (`rekurs132_wie_79`).
* § 132, OGH **RS0002539** (`ECLI:AT:OGH0002:1955:RS0002539`, 7Ob88/55; 3Ob84/84; 3Ob99/86; 1986-10-22): »Der Rekurs gegen Entscheidung über den Umfang der dem Verpflichteten zu überlassenden Wohnräume bei Exekution auf Bestandrecht ist unzulässig (ebenso bereits SZ 15/77).« Einordnung: wie RS0002684 (frühere Fassung, Folgerung); nicht modelliert.
* § 132, OGH **RS0002646** (`ECLI:AT:OGH0002:1984:RS0002646`, 3Ob178/83; 1984-01-11): »Dem Eigentümer der mit dem zwangsverwalteten Nutzungsrecht belasteten Liegenschaft steht nicht die Befugnis zu, wegen der geltend gemachten Unterlassung der Berichtigung von Auslagen im Sinne des § 120 EO, die Genehmigung der Rechnungslegung anzufechten (SZ 20/28).« Einordnung: Anfechtung der Genehmigung der Rechnungslegung (§§ 117, 120); nicht modelliert.

## Spannungen

### Der Verhandlungsleiter hat die Ansprüche ziffernmäßig festzustellen
**Art:** Ergänzung

**Wortlaut:** § 128 Abs 1 EO: „Bei der Tagsatzung ist über die erfolgten Anmeldungen und die von amtswegen zu beachtenden Ansprüche, sowie über die Reihenfolge und Art ihrer Befriedigung zu verhandeln.“ (`NOR40237161`)

**Rechtsprechung:** OGH RS0002650, 3Ob125/80, 3Ob2/20w, 2020-05-27: »Der Verhandlungsleiter hat alle seiner Ansicht nach zum Zug gelangenden Ansprüche ziffernmäßig genau festzustellen und im Tagsatzungsprotokoll anzuführen.«

**Modell:** `handlungNach128` rechnet beide Sichten: Nach dem Wortlaut ist zu verhandeln, zu Feststellung und Anleitung sagt Abs 1 nichts; nach der Rechtsprechung ist jeder nach Ansicht des Leiters zum Zug gelangende Anspruch ziffernmäßig festzustellen und bei unklarer Anmeldung anzuleiten. `handlung128_wortlaut_und_rechtsprechung` zeigt den Unterschied (beide Sichten `offen`).

### § 130 Abs 2 erfasst nur die Erträgnisse nach der Einstellung
**Art:** Einschränkung

**Wortlaut:** § 130 Abs 2 Satz 1 EO: „Mit Rechtskraft des Einstellungsbeschlusses erlangt der Verpflichtete wieder die Befugnis zur Bewirtschaftung und Benützung der Liegenschaft, zur Einziehung der Erträgnisse und zur Verfügung über dieselben.“ (`NOR40234060`)

**Rechtsprechung:** OGH RS0002678, 3Ob382/57, 3Ob91/12x, 2012-06-14: »Der Zwangsverwalter ist berechtigt, die bis zur Einstellung der Zwangsverwaltung fällig gewordenen Leistung einzuklagen, mag auch die Zwangsverwaltung inzwischen eingestellt worden sein. § 130 Abs 2 EO bezieht sich nur auf die Erträgnisse, die nach Einstellung der Zwangsverwaltung anfallen.«

**Modell:** `befugnisNach130` gibt nach dem Wortlaut die Befugnis für alle Erträgnisse, nach der Rechtsprechung nicht für die bis zur Einstellung fällig gewordenen (‚nicht geregelt‘); `verwalterNach130` lässt den Verwalter sie einklagen. `befugnis130_wortlaut_und_rechtsprechung` zeigt den Unterschied (`offen`).

### Die Befugnisse des Verwalters enden mit der rechtskräftigen Einstellung, beim Unternehmen nach angemessener Frist
**Art:** Ergänzung

**Wortlaut:** § 130 Abs 2 Satz 2 EO: „Das Exekutionsgericht hat die bücherliche Löschung der Anmerkung der Zwangsverwaltung von amtswegen zu veranlassen und den Verwalter zur Übergabe der Liegenschaft an den Verpflichteten, zur Verständigung jener Personen, die gemäß § 110 zur Zahlung an den Verwalter aufgefordert wurden, sowie zur Erstattung der Schlussrechnung anzuweisen.“ (`NOR40234060`)

**Rechtsprechung:** OGH RS0002559, 3Ob66/73, 3Ob91/12x, 2012-06-14: »Die vorgenannte Gesetzesbestimmung ist allerdings in der Weise ausdehnend auszulegen, daß dem Zwangsverwalter wirtschaftlicher Unternehmungen noch eine angemessene Frist zu deren Übergabe einzuräumen ist.«

**Modell:** `verwalterNach130` sagt nach dem Wortlaut nichts über die Befugnisse des Verwalters nach der Einstellung; nach der Rechtsprechung sind seine Verwaltungshandlungen ab der Rechtskraft ausgeschlossen, beim Unternehmen erst nach einer angemessenen Frist (Wertung), nach der Übergabe stets (RS0002573). `verwalter130_beispiele` zeigt die Fälle.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚zum Zug kommen könnten‘ (§ 128 Abs 3 Satz 1, § 212 Abs 2):** Das Modell rechnet mit Summen: Ein Anspruch kommt zum Zug, wenn die vorausgehenden Ansprüche (ohne das bestrittene Recht) die Ertragsüberschüsse nicht erschöpfen. Wer auch ohne das Ausfallen zum Zug käme, ist nach dem Wortlaut ebenfalls befugt; ob ihm das Interesse fehlt, sagt der Text nicht (`widerspruch128`, `widerspruch128_wie_verhandlung`).
* **‚Der Einstellung‘ (§ 129 Abs 3):** Ob die Einvernehmung auch der Einstellung auf Antrag des Gläubigers (Abs 4, nach Abs 3 und mit ‚ferner‘) vorauszugehen hat, sagt der Text nicht: Lesart als Eingabe (`Lesart129`, `einvernehmung129_beispiele`).
* **‚nur von einem derselben‘ (§ 129 Abs 4 Satz 2):** Ob Satz 2 auch gilt, wenn mehrere, aber nicht alle Gläubiger beantragen: Lesart als Eingabe (`LesartAntrag129`, `antrag129_beispiele`). Beantragen alle, wird eingestellt (Folgerung aus Satz 1).
* **Zeitpunkt der Maßnahmen (§ 130 Abs 2 Satz 2):** Satz 2 sagt nicht, ob Löschung und Anweisung erst nach der Rechtskraft zu treffen sind; `einstellungsfolge130` liest dafür die Rechtskraft nicht (wie `Bestellung99.folge130`).
* **‚bücherliche Löschung‘ beim Superädifikat (§ 130 Abs 2 Satz 2 mit § 131):** Beim Superädifikat gibt es keine bücherliche Anmerkung (§ 98 Abs 1 nur bei Objekten im öffentlichen Buch, § 102 Abs 2): `einstellungsfolge130` gibt ‚nicht geregelt‘, § 131 ohne andere Bestimmung `besteht` (`folge130_wie_131`).
* **Rechtskraft bei erhobenem Rekurs (§ 130):** Die Erledigung des Rekurses ist nicht modelliert: `rechtskraft130` gibt dann `offen`.

## Befunde

Das Modul `Einstellung128` bildet §§ 128 bis 132 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 212 Abs 2 sinngemäß (`verhandlung128_grenze`, `widerspruch128_wie_verhandlung`):** Überschüsse 1 000 Euro, 999,99 Euro gehen unbestritten vor: zu verhandeln, bei 1 000 Euro nicht einzubeziehen. Für alle Beträge ist ein erschienener Gläubiger genau dann zum Widerspruch befugt, wenn über seinen angemeldeten Anspruch bei derselben Summe zu verhandeln wäre.
* **Präklusion (`widerspruch128_beispiele`):** Wer gehörig geladen war und nicht erschienen ist, kann nach § 57 Abs 1 Satz 2 nicht widersprechen; im Beispiel kann der Verpflichtete gegen einen Anspruch mit Exekutionstitel nicht widersprechen.
* **Klagsanbringung (`ausfuehrung128_feiertag`):** Verteilungsbeschluss zugestellt am 8. 11. 2026, Monatsfrist des § 231 Abs 2 bis 9. 12. (8. 12. Feiertag): ohne Ausweis auf Antrag am 10. 12. ohne Rücksicht auf den Widerspruch auszuführen, am 9. 12. noch nicht.
* **Einstellung mangels Erträgnissen (`einstellung129abs2_zinsen`, `einstellung129abs2_kosten`, `einstellung129abs2_jeder_fall`):** Jahreszinsen 100 Euro: 25 Euro Erträgnisse genügen, 24,99 Euro nicht. Kosten 500 Euro, Einkünfte 200 Euro: Vorschuss 300 Euro genügt, 299,99 Euro nicht. Für alle Eingaben genügt jeder Fall allein (RS0126772).
* **§ 129 Abs 2 und § 97 Abs 4 (`einstellung129_und_97`, `einstellung129_und_97_beispiel`):** Nach einer Einstellung im zweiten Fall (keine Erträgnisse) verlangt eine neue Bewilligung innerhalb eines Jahres die Bescheinigung (Beispiel); nach dem dritten Fall (unter 25 % der Zinsen) ist für alle Tage und Wertungen nichts zu bescheinigen, obwohl auch dann kaum Erträgnisse zu erwarten sind.
* **§ 129 Abs 2 und § 39 Abs 1 Z 8 (`einstellung129_und_39`, `einstellung129_und_39_abweichung`):** Ohne zu erwartende Erträgnisse führen für alle Eingaben beide Bestimmungen zur Einstellung; § 129 Abs 2 reicht weiter: 200 Euro Erträgnisse bei 100 Euro Kosten und 1 000 Euro Zinsen sind kein Fall der Z 8, aber einer des § 129 Abs 2.
* **Mehrere Gläubiger (`antrag129_einer`, `antrag129_beispiele`):** Beantragt von mehreren genau einer die Einstellung, ist die Einstellung der ganzen Zwangsverwaltung für alle Zahlen und Lesarten ausgeschlossen; er verliert seine Stellung als betreibender Gläubiger.
* **§ 130 und `Bestellung99.folge130` (`folge130_wie_99`, `folge130_und_99c`):** Für alle Eingaben rechnet das Original wie die sinngemäße Fassung in `Bestellung99` (deren ‚anderer Antrag‘ ist der Antrag des Gläubigers mit Zustimmung des Verpflichteten), auch beim Superädifikat, ohne nach § 110 Aufgeforderte und ohne Restbetrag; § 99c rechnet jede Folge außer der Löschung wie das Original. Die früheren Abweichungen (dort `besteht`, hier ‚nicht geregelt‘) sind in `Bestellung99` nachgezogen.
* **Rechtskraft (`rechtskraft130_feiertag`, `folgeAm130_satz2_und_3`):** Zustellung am 24. 11. 2026, Rekursfrist bis 9. 12. (8. 12. Feiertag): Den Verwalter zu verständigen ist am 10. 12. Pflicht, am 9. 12. noch nicht. Die Herausgabe des Restbetrags und die Anweisung zur Verständigung der nach § 110 Aufgeforderten hängen für alle Tage nicht von der Rechtskraft ab.
* **§ 131 neben § 96 (`verweis131_wie_96`, `wirkung98_wie_131`, `verweis131_wirkung98`, `folge130_wie_131`):** Für alle Eingaben rechnet § 131 bei Anteil und Baurecht wie § 96 und erfasst zusätzlich das Superädifikat. Die Rechnung für ‚Liegenschaft‘ in `EO.Zwangsverwaltung97` (`Zwangsverwaltung97.liegenschaft131`, verwendet von `anmerkung98`, `wirkung98`, `unwirksam98a` und `Wirkung102.vorrang104`) rechnet für alle Eingaben wie `verweis131` (`liegenschaft131_wie_verweis131`); ob das Gesetz anderes bestimmt, ist dort wie hier Eingabe ohne Voreinstellung. `Zwangsverwaltung97.wirkung98` rechnet für alle Wertungen, Einleitungen und Ränge beim Anteil und beim Baurecht wie `verweis131` aus dem Ausgang für die Liegenschaft (`wirkung98_wie_131`), die Löschung der Anmerkung in `einstellungsfolge130` ebenso (`folge130_wie_131`). Die frühere Abweichung (dort fest `offen`) ist nachgezogen.
* **Rekurs (`rekurs132_mit_65`, `rekurs132_wie_79`):** Gegen die in § 132 genannten Beschlüsse ist der Rekurs für alle Sichten und Wertungen ausgeschlossen; gegen die Bestellung des Zwangsverwalters rechnen § 132 und § 79 Abs 3 gleich.
* **Verweisung auf den Rechtsweg (nachgezogen mit EO Paket 12):** `rechtsweg128` rechnet nur § 128 Abs 2 (notwendige Bedingung, bei streitigen Tatsachen ‚nicht geregelt‘). Die Verweisung über Abs 4 Satz 1 mit § 231 Abs 1 rechnet `Verteilungsbeschluss229.rechtswegNach128`: wo `rechtsweg128` ausschließt, bleibt es ausgeschlossen, mit streitigen Tatsachen `besteht` (`Verteilungsbeschluss229.verweisung231_wie_128`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚nur‘, ‚nur dann … wenn‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`, sonst ‚nicht geregelt‘); ‚nicht einzubeziehen‘, ‚findet ein Rekurs nicht statt‘, ‚bloß die Wirkung‘ (für die Einstellung) = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Ertragsüberschüsse, vorausgehende Ansprüche, Forderungen und Tilgungen, Kosten, Einkünfte, Vorschuss, Restbetrag sind Eingaben; die Erträgnisse im nächsten Jahr sind eine Prognose (Eingabe, nach den Zuweisungen an Vorrangige, RS0124638). Ob Kosten ‚besondere‘ sind und ob ein Anspruch nach Ansicht des Leiters zum Zug gelangt, sind Wertungen.
* Tage als `KalenderTag`. Rechtskraft (Tatsache oder aus `rechtskraft130`), Zustellung, Ausweis, Antrag, Zustimmung, Ladung, Erscheinen, Exekutionstitel, Übergabe, Unternehmen und Einigkeit sind Tatsachen. Zählweise der Monatsfrist: Monat nach `Grundlagen.Datum.plusMonate` (gleicher Monatstag, sonst Monatsende); Verschiebung nach § 126 Abs 2 ZPO über § 78 EO (Verfahrensfrist, `Fristart78`).
* Unmögliche Eingaben ergeben `none`: keine Forderung, Forderung null oder mehr getilgt als geschuldet (`einstellung129abs1`), kein Gläubiger oder mehr Antragsteller als Gläubiger (`antrag129`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`. Erster Lauf: 147 Mutanten, 121 gültig, 98 getötet, 23 überlebt, 26 ungültig. Danach `folgeAm130_satz2_und_3`. Zweiter Lauf: 147 Mutanten, 121 gültig, 110 getötet, 11 überlebt, 26 ungültig (in beiden Läufen dieselben, Typfehler in der Definition, kein paralleler Build). Alle elf Überlebenden sind gleichwertig:

* `einvernehmung129`, `antrag129` und `befugnis130` mit vertauschten Sichten oder Lesarten: `beide5b` ist symmetrisch.
* `handlung128` mit verneinter Unklarheit in der Wortlaut-Sicht: der Wortlaut liest sie nicht.
* `verwalter130` mit verneinter Rechtskraft, Übergabe oder Unternehmen (fünf Mutanten): Die Wortlaut-Sicht gibt stets ‚nicht geregelt‘; die Rechtsprechungs-Sicht gibt nach der Rechtskraft nie ‚nicht geregelt‘, mit `beide5b` also stets `offen`, gleich wie die Übergabe und das Unternehmen stehen.
* `ausfuehrung128` mit `<` statt `≤`: Am Tag des Ausweises werten beide Zweige denselben Tag.
* `kosten129` mit `≤` statt `<`: Sind Einkünfte und Kosten gleich, ist der Fehlbetrag null, und kein Vorschuss liegt darunter.

Für `grund97` und `einvernehmungNach129` erzeugt das Werkzeug keinen gültigen Mutanten. Handmutanten (Kopien unter `~/scratch/eo/tmp-Einstellung128/`): `grund97` mit vertauschten Fällen (zwei Mutanten) bricht `einstellung129_und_97` oder `einstellung129_und_97_beispiel`; `einvernehmungNach129` mit `besteht` statt ‚nicht geregelt‘ oder mit der anderen Lesart bricht `einvernehmung129_beispiele`. Sätze ohne brechenden Mutanten des Werkzeugs (`einstellung129_und_97`, `einstellung129_und_97_beispiel`, `verweis131_wirkung98`, `folge130_wie_131`, `rekurs132_wie_79`) gleichen mit Definitionen anderer Module ab oder lesen nur `grund97`.

Nachlauf nach dem Review (`Bestellung99.folge130` nachgezogen, `Anweisung130` nach `Bestellung99` verlegt, `folge130_wie_99` für alle Eingaben, `folge130_abweichungen` entfallen), `--def` für `Einstellungsfolge130.nach99c` und `einstellungsfolge130`, `-j 1`: 15 Mutanten, 13 gültig, 13 getötet, 0 überlebt, 2 ungültig (Typfehler im Mutanten).

Nachlauf in Paket 9 (`einstellungsfolge130` und `folgeAm130` mit der Wertung nach § 131 für die Löschung der Anmerkung; neu `liegenschaft131_wie_verweis131`, `wirkung98_wie_131` und `folge130_wie_131` für alle Wertungen), `--def` für beide, `-j 1`: 30 Mutanten, 27 gültig, 27 getötet, 0 überlebt, 3 ungültig (Fehler in einer Definition).

## Nicht modelliert

Alle Stellen der §§ 128 bis 132 sind mit `@key` abgebildet, außer:

* @nicht-modelliert p132/z2/satz2: Kein Normtext, nur der Vermerk der Aufhebung der Z 3 und 4 durch BGBl. I Nr. 86/2021.

Von den Verweiszielen des § 128 Abs 4 Satz 1 ist nur die Rechtsfolge der versäumten Klagsanbringung (§ 231 Abs 2 Satz 1) gerechnet; das weitere Verfahren bei Widersprüchen (§ 213 Abs 2), die Erlassung des Verteilungsbeschlusses (§ 231 Abs 1, § 214 Abs 1), die Ausfolgung (§ 236 Abs 1) und der Einfluss anhängiger Prozesse (§ 236 Abs 3) sind im Projekt nicht modelliert; § 214 Abs 2 zweiter Halbsatz gilt nach Abs 4 Satz 2 nicht. Nicht abgebildet sind außerdem die Rechtsmittel gegen den Auftrag zum Kostenvorschuss (RS0002669), der Übergang der Verbindlichkeiten auf den Verpflichteten und die Ersatzpflicht des Verwalters (RS0002559), die Erledigung eines Rekurses gegen die Einstellung und die Inhalte der Anweisungen an den Verwalter (RS0002639).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 128, 129, 130, 131, 132 EO, OGH RS0002650, RS0002678, RS0002559, RS0124638 | `widerspruch128_wie_verhandlung`, `ausfuehrung128_feiertag`, `einstellung129abs2_jeder_fall`, `einstellung129_und_97`, `antrag129_einer`, `folge130_wie_99`, `folge130_und_99c`, `liegenschaft131_wie_verweis131`, `wirkung98_wie_131`, `rekurs132_mit_65`

namespace AustrianLawLean.EO.Einstellung128

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026 argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Rekursverfahren521 (Beschlussart521)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97 Einleitung97 buecherlich97)
open AustrianLawLean.EO.Bestellung99 (Empfaenger99 Folge99c Anweisung130)

/-! ## Verteilungstagsatzung (§ 128) -/

/-- Woher ein Anspruch in die Verteilungstagsatzung kommt (§ 128 Abs 1). -/
inductive Herkunft128 where
  /-- Er ist angemeldet (‚die erfolgten Anmeldungen‘). -/
  | anmeldung
  /-- Er ist von Amts wegen zu beachten. -/
  | vonAmtsWegen
  /-- Weder angemeldet noch von Amts wegen zu beachten. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 128 Abs 1 mit § 212 Abs 2 (sinngemäß nach § 128 Abs 4 Satz 2):** Ist über den Anspruch bei der Verteilungstagsatzung zu verhandeln (auch über die Reihenfolge und Art seiner Befriedigung)? Ertragsüberschüsse und die Summe der dem Anspruch vorausgehenden, nicht bestrittenen Ansprüche in Cent. Ein Anspruch, der ‚selbst beim Ausfallen vorausgehender bestrittener Ansprüche‘ aus den Ertragsüberschüssen ‚nicht zum Zug kommen‘ würde (die vorausgehenden unbestrittenen Ansprüche erschöpfen die Überschüsse), ist ‚in die Verhandlung nicht einzubeziehen‘: `ausgeschlossen`, vor Abs 1. Sonst sind angemeldete und von Amts wegen zu beachtende Ansprüche zu verhandeln (`besteht`); über andere sagt Abs 1 nichts (welche nur auf Anmeldung zählen, sagt § 127 Abs 1).
    * @key p128/abs1
    * @key p128/abs4/satz2 -/
def verhandlung128 (h : Herkunft128) (ueberschuss vorgehendUnbestritten : Nat) : Ausgang :=
  if ueberschuss ≤ vorgehendUnbestritten then .ausgeschlossen
  else match h with
    | .keine => .nichtGeregelt
    | _ => .besteht

/-- Was der Verhandlungsleiter bei der Verteilungstagsatzung mit einem Anspruch tun könnte (§ 128 Abs 1, OGH RS0002650). -/
inductive Handlung128 where
  /-- Über ihn verhandeln (Abs 1). -/
  | verhandeln
  /-- Ihn ziffernmäßig genau feststellen und im Protokoll anführen (RS0002650). -/
  | ziffernmaessigFeststellen
  /-- Den Anmeldenden bei Unklarheiten der Anmeldung zu einem präzisen Vorbringen anleiten (RS0002650, § 78 EO und § 182 Abs 1 ZPO). -/
  | anleiten
  deriving DecidableEq, Repr

/-- **§ 128 Abs 1 (je Sicht):** Hat der Verhandlungsleiter die Handlung vorzunehmen? Verhandeln: nach `verhandlung128` (beide Sichten). Nach dem **Wortlaut** sagt Abs 1 zu den übrigen Handlungen nichts. Nach der **Rechtsprechung** genügt die Protokollierung der Anmeldungen nicht: Der Verhandlungsleiter hat ‚alle seiner Ansicht nach zum Zug gelangenden Ansprüche ziffernmäßig genau festzustellen‘ (OGH RS0002650; ob der Anspruch nach seiner Ansicht zum Zug gelangt, ist eine Wertung; Ansprüche, über die nicht zu verhandeln ist, erfasst der Rechtssatz nicht), und er hat bei Unklarheiten einer Anmeldung, wo der Anspruch nur auf Anmeldung zu berücksichtigen ist, den Anmeldenden anzuleiten (Unklarheit als Tatsache).
    * @key p128/abs1 -/
def handlungNach128 (s : Sicht5b) (x : Handlung128) (h : Herkunft128) (ueberschuss vorgehendUnbestritten : Nat)
    (zumZugNachAnsicht : Wertung) (unklar : Bool) : Ausgang :=
  let v := verhandlung128 h ueberschuss vorgehendUnbestritten
  match x, s with
  | .verhandeln, _ => v
  | _, .wortlaut => .nichtGeregelt
  | .ziffernmaessigFeststellen, .rechtsprechung => if v = .besteht then folgeWenn zumZugNachAnsicht else .nichtGeregelt
  | .anleiten, .rechtsprechung => if v = .besteht && h = .anmeldung && unklar then .besteht else .nichtGeregelt

/-- **§ 128 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p128/abs1 -/
def handlung128 (x : Handlung128) (h : Herkunft128) (ueberschuss vorgehendUnbestritten : Nat) (zumZugNachAnsicht : Wertung)
    (unklar : Bool) : Ausgang :=
  beide5b (handlungNach128 .wortlaut x h ueberschuss vorgehendUnbestritten zumZugNachAnsicht unklar)
    (handlungNach128 .rechtsprechung x h ueberschuss vorgehendUnbestritten zumZugNachAnsicht unklar)

/-- Wogegen sich ein Widerspruch bei der Verteilungstagsatzung richtet (§ 128 Abs 2). -/
inductive Widerspruch128 where
  /-- Gegen die Bezahlung einzelner Forderungen oder ihrer Zinsen aus den Ertragsüberschüssen. -/
  | bezahlung
  /-- Gegen die beantragte Reihenfolge der Bezahlung. -/
  | reihenfolge
  /-- Gegen die Höhe der auszufolgenden Beträge. -/
  | hoehe
  /-- Gegen die Berechtigung zur Empfangnahme der Zahlungen. -/
  | berechtigung
  /-- Gegen etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 128 Abs 2:** Ist der Widerspruch auf den Rechtsweg zu verweisen? Widersprüche gegen Bezahlung, Reihenfolge, Höhe oder Berechtigung ‚sind nur dann auf den Rechtsweg zu verweisen, wenn die Entscheidung über den Widerspruch von der Ermittlung und Feststellung streitiger Tatsachen abhängt‘ (Wertung): notwendige Bedingung, ohne sie `ausgeschlossen` (das Gericht entscheidet selbst), mit ihr ‚nicht geregelt‘. Andere Widersprüche nennt Abs 2 nicht. Die Verweisung selbst folgt aus Abs 4 Satz 1 mit § 231 Abs 1, gerechnet in `Verteilungsbeschluss229.rechtswegNach128`.
    * @key p128/abs2 -/
def rechtsweg128 (w : Widerspruch128) (streitigeTatsachen : Wertung) : Ausgang :=
  if w = .anderes then .nichtGeregelt else notwendigeBedingung streitigeTatsachen

/-- Wer bei der Verteilungstagsatzung Widerspruch erheben will (§ 128 Abs 3). -/
inductive Person128 where
  /-- Ein Gläubiger. -/
  | glaeubiger
  /-- Ein Afterpfandgläubiger (‚insbesondere auch‘). -/
  | afterpfandglaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 128 Abs 3 mit § 57 Abs 1 Satz 2 (`Saeumnis55a.praeklusion57`):** Ist die Person zum Widerspruch befugt? Wer zur Tagsatzung gehörig geladen war und nicht erschienen ist, kann den Widerspruch ‚nachträglich nicht mehr‘ erheben (§ 57 Abs 1 Satz 2: `ausgeschlossen`, vor allem anderen). Sonst: Gläubiger, auch Afterpfandgläubiger (Satz 1), deren Ansprüche ‚beim Ausfallen des bestrittenen Rechtes aus den Ertragsüberschüssen zum Zug kommen könnten‘ (Ertragsüberschüsse und Summe der vorausgehenden Ansprüche ohne das bestrittene Recht in Cent; zum Zug, wenn die Summe kleiner ist), `besteht`; sonst sagt Satz 1 nichts (kein ‚nur‘). Der Verpflichtete ‚kann nur gegen die Berücksichtigung solcher Ansprüche Widerspruch erheben, für welche ein Exekutionstitel nicht vorliegt‘ (Satz 2, Tatsache): mit Titel `ausgeschlossen`, ohne Titel ‚nicht geregelt‘ (notwendige Bedingung). Andere nennt Abs 3 nicht.
    * @key p128/abs3/satz1
    * @key p128/abs3/satz2 -/
def widerspruch128 (p : Person128) (ueberschuss vorgehendOhneBestrittenes : Nat) (exekutionstitel gehoerigGeladen erschienen : Bool) :
    Ausgang :=
  if Saeumnis55a.praeklusion57 .widerspruch gehoerigGeladen erschienen = .ausgeschlossen then .ausgeschlossen
  else match p with
    | .glaeubiger | .afterpfandglaeubiger => if vorgehendOhneBestrittenes < ueberschuss then .besteht else .nichtGeregelt
    | .verpflichteter => notwendigeBedingung (Wertung.ofBool !exekutionstitel)
    | .sonstiger => .nichtGeregelt

/-- **§ 128 Abs 4 Satz 2 mit § 214 Abs 2 erster Halbsatz (sinngemäß):** Erfolgt die Verteilung nach Maßgabe des Einverständnisses der betroffenen berechtigten Personen? ‚Soweit … einig‘ (Tatsache): `besteht`; sonst ‚nicht geregelt‘ (der zweite Halbsatz des § 214 Abs 2 gilt nicht sinngemäß).
    * @key p128/abs4/satz2 -/
def einverstaendnis128 (einig : Bool) : Ausgang :=
  if einig then .besteht else .nichtGeregelt

/-- **§ 128 Abs 4 Satz 1 mit § 231 Abs 2 Satz 1 (sinngemäß), Fristende:** Ende der Frist, binnen der sich ausweisen muss, wer auf den Rechtsweg verwiesen ist: ‚binnen einem Monat nach Zustellung des Verteilungsbeschlusses‘ (Monat nach `Grundlagen.Datum.plusMonate`); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (Verfahrensfrist, `Fristart78.ende78`).
    * @key p128/abs4/satz1 -/
def ausweisfristEnde128 (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Fristart78.ende78 .verfahren k (Datum.plusMonate zustellung.val 1).toTag

/-- **§ 128 Abs 4 Satz 1 mit § 231 Abs 2 Satz 1 (sinngemäß), Rechtsfolge der versäumten Klagsanbringung:** Ist der Verteilungsbeschluss am Tag ohne Rücksicht auf den auf den Rechtsweg verwiesenen Widerspruch auszuführen? Hat sich der Widersprechende nicht binnen der Frist (`ausweisfristEnde128`) ausgewiesen, dass er das Streitverfahren anhängig gemacht hat (Tag des Ausweises, keiner: `none`; ein Ausweis nach dem Ende macht die Frist nicht gewahrt), wird der Beschluss ‚auf Antrag eines jeden durch den Widerspruch betroffenen Berechtigten‘ (Tatsache) ausgeführt: `besteht`; ohne Antrag oder vor dem Ablauf sagt der Satz nichts.
    * @key p128/abs4/satz1 -/
def ausfuehrung128 (k : Fristkalender) (zustellung : KalenderTag) (ausweis : Option KalenderTag) (antrag : Bool) (tag : KalenderTag) :
    Ausgang :=
  let ende := ausweisfristEnde128 k zustellung
  let versaeumt : Wertung := match ausweis with
    | some a => if a.val.toTag ≤ tag.val.toTag then Wertung.nicht (ende.rechtzeitig a.val.toTag)
      else Wertung.nicht (ende.rechtzeitig tag.val.toTag)
    | none => Wertung.nicht (ende.rechtzeitig tag.val.toTag)
  if antrag then folgeWenn versaeumt else .nichtGeregelt

/-! ## Einstellung der Zwangsverwaltung (§ 129) -/

/-- **§ 129 Abs 1:** Ist die Zwangsverwaltung einzustellen? Die betriebenen Forderungen, je mit Betrag samt Nebengebühren und dem getilgten Betrag in Cent. Sind ‚sämtliche Forderungen samt Nebengebühren getilgt‘: `besteht` (‚von Amts wegen oder auf Antrag des Verpflichteten‘; wer den Antrag stellt, ändert nichts, das Gericht stellt von Amts wegen ein). Ist eine nicht getilgt, sagt Abs 1 nichts. Keine Forderung, eine Forderung von null Cent oder mehr getilgt als geschuldet: `none`.
    * @key p129/abs1 -/
def einstellung129abs1 (forderungen : List (Nat × Nat)) : Option Ausgang :=
  if forderungen = [] then none
  else if forderungen.any (fun f => f.1 = 0 || decide (f.1 < f.2)) then none
  else if forderungen.all (fun f => decide (f.1 ≤ f.2)) then some .besteht else some .nichtGeregelt

/-- **§ 129 Abs 2, erster Fall:** Würde die Fortsetzung besondere Kosten erfordern, die aus den Einkünften der Liegenschaft nicht bestritten werden können, und schießt der betreibende Gläubiger den nötigen Geldbetrag nicht vor? Ob es ‚besondere‘ Kosten sind, ist eine Wertung; Kosten, Einkünfte und Vorschuss in Cent: nicht bestreitbar, wenn die Kosten die Einkünfte übersteigen; nicht vorgeschossen, wenn der Vorschuss den Fehlbetrag nicht erreicht (Kleene-‚und‘).
    * @key p129/abs2 -/
def kosten129 (besondereKosten : Wertung) (kosten einkuenfte vorschuss : Nat) : Wertung :=
  Wertung.und besondereKosten (Wertung.ofBool (decide (einkuenfte < kosten ∧ vorschuss < kosten - einkuenfte)))

/-- Der Fall des § 129 Abs 2 über die Erträgnisse. -/
inductive Ertragsfall129 where
  /-- Zweiter Fall: Erträgnisse zur Befriedigung des führenden betreibenden Gläubigers ‚überhaupt nicht oder doch innerhalb eines Jahres nicht zu erwarten‘. -/
  | keineErtraegnisse
  /-- Dritter Fall: sie decken ‚nicht einmal 25% der laufenden Zinsen des betriebenen Kapitals‘. -/
  | unterEinemViertel
  deriving DecidableEq, Repr

/-- **§ 129 Abs 2, zweiter und dritter Fall:** Welcher Fall liegt nach der Prognose vor? Die im nächsten Jahr zu erwartenden Erträgnisse, die zur Befriedigung des führenden betreibenden Gläubigers verwendet werden könnten, das heißt nach den Zuweisungen an vorrangige Gläubiger (OGH RS0124638), und die jährlichen Zinsen des betriebenen Kapitals (RS0124638: ‚der jährlichen Zinsen‘), beide in Cent. Null Cent: zweiter Fall; weniger als ein Viertel der Zinsen (viermal die Erträgnisse kleiner als die Zinsen): dritter Fall; sonst keiner (`none`).
    * @key p129/abs2 -/
def ertragsfall129 (ertraegnisseImJahr zinsenImJahr : Nat) : Option Ertragsfall129 :=
  if ertraegnisseImJahr = 0 then some .keineErtraegnisse
  else if 4 * ertraegnisseImJahr < zinsenImJahr then some .unterEinemViertel
  else none

/-- **§ 129 Abs 2:** Hat das Exekutionsgericht die Einstellung anzuordnen? ‚von Amts wegen oder auf Antrag‘ (wer den Anstoß gibt, ändert nichts), wenn der erste Fall (`kosten129`) ‚oder‘ ein Fall über die Erträgnisse (`ertragsfall129`) vorliegt: `besteht`; die Fälle müssen nicht zusammen vorliegen (OGH RS0126772). Liegt keiner vor, sagt Abs 2 nichts.
    * @key p129/abs2 -/
def einstellung129abs2 (besondereKosten : Wertung) (kosten einkuenfte vorschuss ertraegnisseImJahr zinsenImJahr : Nat) : Ausgang :=
  folgeWenn (Wertung.oder (kosten129 besondereKosten kosten einkuenfte vorschuss)
    (Wertung.ofBool (ertragsfall129 ertraegnisseImJahr zinsenImJahr).isSome))

/-- **§ 129 Abs 2 und § 97 Abs 4:** Als welcher Grund des § 97 Abs 4 (`Zwangsverwaltung97.Einstellung97`) zählt die Einstellung nach dem Fall? Der zweite Fall hat denselben Wortlaut wie § 97 Abs 4 (‚überhaupt nicht oder doch innerhalb eines Jahres nicht zu erwarten‘): `keineErtraegnisse`. Den dritten Fall nennt § 97 Abs 4 nicht: anderer Grund.
    * @key p129/abs2 -/
def grund97 : Ertragsfall129 → Zwangsverwaltung97.Einstellung97
  | .keineErtraegnisse => .keineErtraegnisse
  | .unterEinemViertel => .andererGrund

/-- Nach welchem Absatz des § 129 eingestellt wird. -/
inductive Grund129 where
  /-- Abs 1: Tilgung sämtlicher Forderungen. -/
  | tilgung
  /-- Abs 2: Kosten oder Erträgnisse. -/
  | unwirtschaftlich
  /-- Abs 4 Satz 1: Antrag des betreibenden Gläubigers. -/
  | antragDesGlaeubigers
  deriving DecidableEq, Repr

/-- Worauf sich ‚Der Einstellung‘ in § 129 Abs 3 bezieht (Lesart, keine Voreinstellung). -/
inductive Lesart129 where
  /-- Auf die Einstellung nach Abs 1 und 2, vor denen Abs 3 steht. -/
  | absaetze1und2
  /-- Auf jede Einstellung nach § 129, auch nach Abs 4 (‚ferner‘). -/
  | jedeEinstellung
  deriving DecidableEq, Repr

/-- **§ 129 Abs 3 (je Lesart):** Hat der Einstellung eine Einvernehmung der Parteien und des Verwalters vorauszugehen? Nach Abs 1 und 2: `besteht`. Nach Abs 4 nur in der Lesart `Lesart129.jedeEinstellung`; sonst ‚nicht geregelt‘.
    * @key p129/abs3 -/
def einvernehmungNach129 (l : Lesart129) (g : Grund129) : Ausgang :=
  match g, l with
  | .antragDesGlaeubigers, .absaetze1und2 => .nichtGeregelt
  | _, _ => .besteht

/-- **§ 129 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p129/abs3 -/
def einvernehmung129 (g : Grund129) : Ausgang :=
  beide5b (einvernehmungNach129 .absaetze1und2 g) (einvernehmungNach129 .jedeEinstellung g)

/-- Die Folgen eines Antrags des betreibenden Gläubigers (§ 129 Abs 4). -/
inductive Folge129 where
  /-- Die Zwangsverwaltung wird eingestellt (Satz 1). -/
  | einstellung
  /-- Der Antragsteller verliert die Rechte und Pflichten eines betreibenden Gläubigers (Satz 2). -/
  | verlustDerRechte
  /-- Die zu seinen Gunsten vollzogene Anmerkung wird gelöscht (Satz 2). -/
  | loeschungSeinerAnmerkung
  /-- Seine Forderung wird künftig nur nach ihrer sonstigen Sicherstellung berücksichtigt (§§ 120 Abs 2 Z 5, 124 Z 3 und 126; Satz 2). -/
  | nurNachSicherstellung
  deriving DecidableEq, Repr

/-- Was ‚der nur von einem derselben gestellte Antrag‘ (§ 129 Abs 4 Satz 2) erfasst (Lesart, keine Voreinstellung). -/
inductive LesartAntrag129 where
  /-- Genau einer der Gläubiger stellt den Antrag. -/
  | genauEiner
  /-- Nicht alle Gläubiger stellen den Antrag (jeder Antragsteller für sich). -/
  | nichtAlle
  deriving DecidableEq, Repr

/-- **§ 129 Abs 4 (je Lesart):** Tritt die Folge ein, wenn von den betreibenden Gläubigern (Zahl) so viele (Zahl der Antragsteller) die Einstellung beantragen? Kein Antrag: Abs 4 sagt nichts. Ein einziger Gläubiger, der beantragt, oder alle: ‚jederzeit‘ einzustellen (Satz 1, `besteht`; bei mehreren, die alle beantragen, Folgerung); die Folgen des Satzes 2 sind dann ‚nicht geregelt‘ (es gilt § 130). Findet die Zwangsverwaltung zu Gunsten mehrerer statt und beantragt nur einer (in der Lesart `LesartAntrag129.nichtAlle`: nicht alle), hat der Antrag ‚bloß die Wirkung‘ des Satzes 2: Einstellung `ausgeschlossen`, die drei Folgen des Satzes 2 `besteht`. Beantragen mehrere, aber nicht alle, in der Lesart `LesartAntrag129.genauEiner`: ‚nicht geregelt‘. Kein Gläubiger oder mehr Antragsteller als Gläubiger: `none`.
    * @key p129/abs4/satz1
    * @key p129/abs4/satz2 -/
def antragNach129 (l : LesartAntrag129) (glaeubiger antragsteller : Nat) (f : Folge129) : Option Ausgang :=
  if glaeubiger = 0 ∨ glaeubiger < antragsteller then none
  else if antragsteller = 0 then some .nichtGeregelt
  else if antragsteller = glaeubiger then some (if f = .einstellung then .besteht else .nichtGeregelt)
  else if antragsteller = 1 || l = .nichtAlle then some (if f = .einstellung then .ausgeschlossen else .besteht)
  else some .nichtGeregelt

/-- **§ 129 Abs 4 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; unmögliche Eingaben `none`.
    * @key p129/abs4/satz1
    * @key p129/abs4/satz2 -/
def antrag129 (glaeubiger antragsteller : Nat) (f : Folge129) : Option Ausgang :=
  match antragNach129 .genauEiner glaeubiger antragsteller f, antragNach129 .nichtAlle glaeubiger antragsteller f with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Verständigung und Folgen der Einstellung (§ 130) -/

/-- Eine Folge der Einstellung der Zwangsverwaltung (§ 130). -/
inductive Einstellungsfolge130 where
  /-- Verständigung des Empfängers von der Einstellung (Abs 1); die Empfänger wie in § 99 Abs 2 (`Bestellung99.Empfaenger99`). -/
  | verstaendigung (e : Empfaenger99)
  /-- Der Verpflichtete erlangt die Befugnis zur Bewirtschaftung, Benützung, Einziehung und Verfügung wieder (Abs 2 Satz 1). -/
  | befugnisDesVerpflichteten
  /-- Bücherliche Löschung der Anmerkung der Zwangsverwaltung (Abs 2 Satz 2). -/
  | loeschungDerAnmerkung
  /-- Anweisung des Verwalters (Abs 2 Satz 2; `Bestellung99.Anweisung130`). -/
  | anweisung (a : Anweisung130)
  /-- Herausgabe des Restbetrags aus der Schlussrechnung an den Verpflichteten (Abs 2 Satz 3). -/
  | herausgabeDesRestbetrags
  deriving DecidableEq, Repr

/-- Die Folge in der Gliederung des § 99c (`Bestellung99.Folge99c`), der § 130 sinngemäß anwendet.
    * Keine Stelle des Gesetzes; Baustein für den Abgleich mit `Bestellung99.folge130`. -/
def Einstellungsfolge130.nach99c : Einstellungsfolge130 → Folge99c
  | .verstaendigung e => .verstaendigung e
  | .befugnisDesVerpflichteten => .befugnisDesVerpflichteten
  | .loeschungDerAnmerkung => .loeschungDerAnmerkung
  | .anweisung a => .anweisungDesVerwalters a
  | .herausgabeDesRestbetrags => .herausgabeDesRestbetrags

/-- Worauf sich die wiedererlangte Befugnis des Verpflichteten bezieht (§ 130 Abs 2 Satz 1, OGH RS0002678). -/
inductive Befugnis130 where
  /-- Bewirtschaftung und Benützung der Liegenschaft. -/
  | bewirtschaftung
  /-- Einziehung von und Verfügung über Erträgnisse; das Feld sagt, ob sie bis zur Einstellung fällig geworden sind. -/
  | ertraegnisse (faelligBisZurEinstellung : Bool)
  deriving DecidableEq, Repr

/-- **§ 130 Abs 2 Satz 1 (je Sicht):** Erlangt der Verpflichtete die Befugnis wieder? ‚Mit Rechtskraft des Einstellungsbeschlusses‘ (Tatsache): nach dem **Wortlaut** `besteht` für Bewirtschaftung, Benützung und alle Erträgnisse; vor der Rechtskraft sagt Satz 1 nichts. Nach der **Rechtsprechung** ‚bezieht sich [§ 130 Abs 2] nur auf die Erträgnisse, die nach Einstellung der Zwangsverwaltung anfallen‘ (OGH RS0002678): für die bis zur Einstellung fällig gewordenen sagt § 130 dann nichts (‚nicht geregelt‘; ihre Einklagung durch den Verwalter rechnet `verwalterNach130`).
    * @key p130/abs2/satz1 -/
def befugnisNach130 (s : Sicht5b) (rechtskraeftig : Bool) (b : Befugnis130) : Ausgang :=
  if !rechtskraeftig then .nichtGeregelt
  else match s, b with
    | .rechtsprechung, .ertraegnisse true => .nichtGeregelt
    | _, _ => .besteht

/-- **§ 130 Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p130/abs2/satz1 -/
def befugnis130 (rechtskraeftig : Bool) (b : Befugnis130) : Ausgang :=
  beide5b (befugnisNach130 .wortlaut rechtskraeftig b) (befugnisNach130 .rechtsprechung rechtskraeftig b)

/-- **§ 130 (Originalnorm):** Tritt die Folge der Einstellung ein? Rechtskraft des Einstellungsbeschlusses, Exekutionsobjekt, Antrag des betreibenden Gläubigers auf etwas anderes, Zustimmung des Verpflichteten und ob nach § 110 jemand aufgefordert wurde sind Tatsachen; der Restbetrag aus der Schlussrechnung in Cent.
    * Abs 1: Verpflichteter und betreibender Gläubiger stets `besteht`; Verwalter, Abgabenorgane und Miteigentümer ‚nach Eintritt der Rechtskraft‘ wie in § 99 Abs 2 (`Bestellung99.zustellung99`: Miteigentümer beim Anteil ohne Wohnungseigentum), vorher ‚nicht geregelt‘; andere ‚nicht geregelt‘.
    * Abs 2 Satz 1: über `befugnis130` für die Bewirtschaftung.
    * Abs 2 Satz 2: Die ‚bücherliche Löschung der Anmerkung‘ setzt eine bücherliche Anmerkung voraus: wo § 98 Abs 1 sie anordnet (`Zwangsverwaltung97.anmerkung98`) `besteht`, beim Superädifikat ‚nicht geregelt‘ (dort Anmerkung im Protokoll, § 102 Abs 2). Anweisung zur Übergabe und zur Schlussrechnung `besteht`; zur Verständigung ‚jener Personen, die gemäß § 110 … aufgefordert wurden‘, nur wenn es solche gibt. Den Zeitpunkt nennt Satz 2 nicht (die Rechtskraft wird nicht gelesen).
    * Abs 2 Satz 3: Restbetrag größer null: herauszugeben (`besteht`), ‚sofern der betreibende Gläubiger mit Zustimmung des Verpflichteten nichts anderes beantragt‘ (Antrag und Zustimmung: ‚nicht geregelt‘); kein Restbetrag: ‚nicht geregelt‘.
    * @key p130/abs1
    * @key p130/abs2/satz1
    * @key p130/abs2/satz2
    * @key p130/abs2/satz3 -/
def einstellungsfolge130 (rechtskraeftig : Bool) (g : Gegenstand97) (andersBestimmt : Wertung) (andererAntrag zustimmung aufgefordert110 : Bool) (restbetrag : Nat) :
    Einstellungsfolge130 → Ausgang
  | .verstaendigung .betreibenderGlaeubiger => .besteht
  | .verstaendigung .verpflichteter => .besteht
  | .verstaendigung .sonstiger => .nichtGeregelt
  | .verstaendigung e => if rechtskraeftig then Bestellung99.zustellung99 g e else .nichtGeregelt
  | .befugnisDesVerpflichteten => befugnis130 rechtskraeftig .bewirtschaftung
  | .loeschungDerAnmerkung => Zwangsverwaltung97.anmerkung98 andersBestimmt g
  | .anweisung .verstaendigungAufgeforderter => if aufgefordert110 then .besteht else .nichtGeregelt
  | .anweisung _ => .besteht
  | .herausgabeDesRestbetrags =>
    if restbetrag = 0 then .nichtGeregelt
    else if andererAntrag && zustimmung then .nichtGeregelt else .besteht

/-- **§ 130 mit § 65 und § 521 ZPO:** Ist der Einstellungsbeschluss am Tag rechtskräftig? Ohne Rekurs nach dem Ende der Rekursfrist ab der letzten Zustellung an einen Rekursberechtigten (`Rekurs65.rekursfristEnde65`, Sicht, Kalender und Art des Beschlusses als Eingabe): bis zum Ende `nein`, danach `ja`. Ist ein Rekurs erhoben, hängt die Rechtskraft von seiner Erledigung ab (nicht modelliert): `offen`.
    * @key p130/abs1
    * @key p130/abs2/satz1 -/
def rechtskraft130 (s : Sicht5b) (k : Fristkalender) (art : Beschlussart521) (zustellung : KalenderTag) (rekursErhoben : Bool)
    (tag : KalenderTag) : Wertung :=
  if rekursErhoben then .offen
  else if tag.val.toTag ≤ Rekurs65.rekursfristEnde65 s k art zustellung then .nein else .ja

/-- **§ 130 am Tag:** die Folge mit der Rechtskraft nach `rechtskraft130`; ist sie `offen`, gleich, dann dieser Ausgang, sonst `offen`.
    * @key p130/abs1
    * @key p130/abs2/satz1 -/
def folgeAm130 (s : Sicht5b) (k : Fristkalender) (art : Beschlussart521) (zustellung : KalenderTag) (rekursErhoben : Bool)
    (tag : KalenderTag) (g : Gegenstand97) (andersBestimmt : Wertung) (andererAntrag zustimmung aufgefordert110 : Bool) (restbetrag : Nat) (f : Einstellungsfolge130) :
    Ausgang :=
  match rechtskraft130 s k art zustellung rekursErhoben tag with
  | .ja => einstellungsfolge130 true g andersBestimmt andererAntrag zustimmung aufgefordert110 restbetrag f
  | .nein => einstellungsfolge130 false g andersBestimmt andererAntrag zustimmung aufgefordert110 restbetrag f
  | .offen => beide5b (einstellungsfolge130 true g andersBestimmt andererAntrag zustimmung aufgefordert110 restbetrag f)
      (einstellungsfolge130 false g andersBestimmt andererAntrag zustimmung aufgefordert110 restbetrag f)

/-- Was der Verwalter nach der Einstellung tun will (OGH RS0002678, RS0002559, RS0002573). -/
inductive Handlung130 where
  /-- Eine Verwaltungshandlung, etwa Zahlungen leisten oder entgegennehmen. -/
  | verwaltung
  /-- Eine bis zur Einstellung fällig gewordene Leistung einklagen. -/
  | klageAufAltleistung
  deriving DecidableEq, Repr

/-- **§ 130 Abs 2 (je Sicht), Befugnis des Verwalters:** Darf der Verwalter die Handlung vornehmen? Vor der Rechtskraft der Einstellung sagt § 130 nichts. Nach dem **Wortlaut** sagt § 130 auch danach nichts über die Befugnisse des Verwalters (er ist nur anzuweisen). Nach der **Rechtsprechung** enden seine Befugnisse ‚mit der rechtskräftigen Einstellung‘ (OGH RS0002559): Verwaltungshandlungen `ausgeschlossen`; nur dem Zwangsverwalter wirtschaftlicher Unternehmungen ist ‚noch eine angemessene Frist zu deren Übergabe einzuräumen‘ (Unternehmen als Tatsache, innerhalb der Frist als Wertung; Folgerung: innerhalb der Frist `besteht`); nach der Übergabe an den Verpflichteten ‚nicht mehr berechtigt, irgendwelche Verwaltungshandlungen vorzunehmen‘ (RS0002573: `ausgeschlossen`). Bis zur Einstellung fällig gewordene Leistungen darf er einklagen (RS0002678: `besteht`); ob das nach der Übergabe noch gilt, sagen die beiden Rechtssätze nicht übereinstimmend (`offen`).
    * @key p130/abs2/satz1 -/
def verwalterNach130 (s : Sicht5b) (rechtskraeftig uebergeben unternehmen : Bool) (innerhalbAngemessenerFrist : Wertung)
    (h : Handlung130) : Ausgang :=
  if !rechtskraeftig then .nichtGeregelt
  else match s, h with
    | .wortlaut, _ => .nichtGeregelt
    | .rechtsprechung, .klageAufAltleistung => if uebergeben then .offen else .besteht
    | .rechtsprechung, .verwaltung =>
      if uebergeben then .ausgeschlossen
      else if unternehmen then
        match innerhalbAngemessenerFrist with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen
      else .ausgeschlossen

/-- **§ 130 Abs 2, Befugnis des Verwalters (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p130/abs2/satz1 -/
def verwalter130 (rechtskraeftig uebergeben unternehmen : Bool) (innerhalbAngemessenerFrist : Wertung) (h : Handlung130) : Ausgang :=
  beide5b (verwalterNach130 .wortlaut rechtskraeftig uebergeben unternehmen innerhalbAngemessenerFrist h)
    (verwalterNach130 .rechtsprechung rechtskraeftig uebergeben unternehmen innerhalbAngemessenerFrist h)

/-! ## Liegenschaftsanteile, Superädifikate und Baurechte (§ 131) -/

/-- **§ 131:** Der Ausgang einer Bestimmung über die Zwangsverwaltung von Liegenschaften (eingegeben als ihr Ausgang für eine Liegenschaft) für den Gegenstand. Für einen Liegenschaftsanteil, ein Superädifikat oder ein Baurecht gilt dieser Ausgang, ‚soweit das Gesetz nichts anderes bestimmt‘ (Wertung): bestimmt es nichts anderes, der Ausgang für die Liegenschaft; bestimmt es anderes, sagt § 131 nichts; offen: `offen`, außer § 131 sagte ohnehin nichts. Für die Liegenschaft selbst sagt § 131 nichts. Gleich aufgebaut wie § 96 (`Weiterer94.verweis96`), der das Superädifikat nicht nennt (`verweis131_wie_96`).
    * @key p131/t1 -/
def verweis131 (andersBestimmt : Wertung) (fuerLiegenschaft : Ausgang) (g : Gegenstand97) : Ausgang :=
  match g with
  | .liegenschaft => .nichtGeregelt
  | _ =>
    match andersBestimmt with
    | .nein => fuerLiegenschaft
    | .ja => .nichtGeregelt
    | .offen => if fuerLiegenschaft = .nichtGeregelt then .nichtGeregelt else .offen

/-! ## Rekurs (§ 132) -/

/-- Wogegen sich der Rekurs richtet (§ 132). -/
inductive Beschluss132 where
  /-- Ein in § 99 bezeichneter Beschluss (Bestellung des Verwalters, Verständigung, Auftrag zur Übergabe, Übergabe durch das Vollstreckungsorgan). -/
  | nach99
  /-- Ein in § 100 bezeichneter Beschluss (Auftrag an den Verwalter beim Beitritt). -/
  | nach100
  /-- Die Anordnung der bücherlichen Anmerkung der Einleitung der Zwangsverwaltung (§ 98; Z 1). -/
  | anmerkung98
  /-- Die Bestimmung des Zeitpunkts der Verteilung der Ertragsüberschüsse (§ 122; Z 2). -/
  | zeitpunkt122
  /-- Ein anderer Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 132:** Findet gegen den Beschluss ein Rekurs statt? Gegen die in §§ 99 und 100 bezeichneten Beschlüsse und gegen die nach Z 1 und Z 2 ‚findet ein Rekurs nicht statt‘ (`ausgeschlossen`); andere nennt § 132 nicht.
    * @key p132/t1/satz1
    * @key p132/z1
    * @key p132/z2/satz1
    * @key p132/s1 -/
def rekurs132 (b : Beschluss132) : Ausgang :=
  if b = .sonstiger then .nichtGeregelt else .ausgeschlossen

/-- **§ 132 mit § 65 Abs 1 (`Rekurs65.rekurs65`, je Sicht):** Ist der Rekurs zulässig? § 132 erklärt die Beschlüsse für unanfechtbar (Kleene-‚oder‘ mit einer Unanfechtbarkeit nach anderen Bestimmungen, Wertung); ob ein abgesondertes Rechtsmittel versagt ist, Beschwer und Rechtsschutzinteresse wie in `Rekurs65.rekurs65`.
    * @key p132/s1 -/
def rekursMit65 (s : Sicht5b) (b : Beschluss132) (sonstUnanfechtbar abgesondertVersagt beschwer rechtsschutzinteresse : Wertung) :
    Ausgang :=
  Rekurs65.rekurs65 s (Wertung.oder (Wertung.ofBool (rekurs132 b = .ausgeschlossen)) sonstUnanfechtbar) abgesondertVersagt beschwer
    rechtsschutzinteresse

/-! ## Sätze zu § 128 -/

/-- **Grenze (§ 128 Abs 1 mit § 212 Abs 2):** Überschüsse 1 000 Euro: Gehen 999,99 Euro unbestritten vor, ist über den angemeldeten Anspruch zu verhandeln; gehen 1 000 Euro vor, ist er nicht einzubeziehen; ein weder angemeldeter noch von Amts wegen zu beachtender Anspruch ‚nicht geregelt‘. -/
theorem verhandlung128_grenze :
    verhandlung128 .anmeldung 100000 99999 = .besteht ∧ verhandlung128 .vonAmtsWegen 100000 99999 = .besteht ∧
    verhandlung128 .anmeldung 100000 100000 = .ausgeschlossen ∧ verhandlung128 .vonAmtsWegen 100000 100000 = .ausgeschlossen ∧
    verhandlung128 .keine 100000 99999 = .nichtGeregelt ∧ verhandlung128 .keine 100000 100000 = .ausgeschlossen := by decide

/-- **Satz (§ 128 Abs 3 und § 212 Abs 2, für alle Beträge):** Ein erschienener Gläubiger ist genau dann zum Widerspruch befugt, wenn über seinen angemeldeten Anspruch nach § 212 Abs 2 zu verhandeln wäre, sofern die vorausgehenden Ansprüche ohne das bestrittene Recht dieselbe Summe bilden: beide fragen, ob er beim Ausfallen bestrittener Rechte zum Zug kommen könnte. -/
theorem widerspruch128_wie_verhandlung (u v : Nat) (t g : Bool) :
    (widerspruch128 .glaeubiger u v t g true = .besteht) ↔ (verhandlung128 .anmeldung u v = .besteht) := by
  have hp : Saeumnis55a.praeklusion57 .widerspruch g true = .nichtGeregelt := by cases g <;> decide
  by_cases h : v < u
  · have h' : ¬ u ≤ v := by omega
    simp [widerspruch128, verhandlung128, hp, h, h']
  · have h' : u ≤ v := by omega
    simp [widerspruch128, verhandlung128, hp, h, h']

/-- **§ 128 Abs 3 mit § 57 Abs 1 Satz 2:** Überschüsse 1 000 Euro, vorausgehend ohne das bestrittene Recht 999,99 Euro: Gläubiger und Afterpfandgläubiger befugt; bei 1 000 Euro ‚nicht geregelt‘. Gehörig geladen und nicht erschienen: ausgeschlossen, auch für den Verpflichteten; nicht gehörig geladen und nicht erschienen: befugt. Verpflichteter gegen einen Anspruch mit Titel ausgeschlossen, ohne Titel ‚nicht geregelt‘; andere ‚nicht geregelt‘. -/
theorem widerspruch128_beispiele :
    widerspruch128 .glaeubiger 100000 99999 true true true = .besteht ∧
    widerspruch128 .afterpfandglaeubiger 100000 99999 true true true = .besteht ∧
    widerspruch128 .glaeubiger 100000 100000 false true true = .nichtGeregelt ∧
    widerspruch128 .glaeubiger 100000 99999 true true false = .ausgeschlossen ∧
    widerspruch128 .glaeubiger 100000 99999 true false false = .besteht ∧
    widerspruch128 .verpflichteter 100000 99999 false true false = .ausgeschlossen ∧
    widerspruch128 .verpflichteter 0 0 true true true = .ausgeschlossen ∧
    widerspruch128 .verpflichteter 0 0 false true true = .nichtGeregelt ∧
    widerspruch128 .sonstiger 100000 0 false true true = .nichtGeregelt := by decide

/-- **Spannung (OGH RS0002650):** Angemeldeter Anspruch, über den zu verhandeln ist: nach dem Wortlaut nur verhandeln, nach der Rechtsprechung auch ziffernmäßig feststellen (wenn er nach Ansicht des Leiters zum Zug gelangt) und bei Unklarheit anleiten; beide Sichten `offen`. Ohne Unklarheit, bei einem von Amts wegen zu beachtenden Anspruch und bei einem nicht einzubeziehenden Anspruch keine Anleitung. -/
theorem handlung128_wortlaut_und_rechtsprechung :
    handlungNach128 .wortlaut .ziffernmaessigFeststellen .anmeldung 100000 0 .ja true = .nichtGeregelt ∧
    handlungNach128 .rechtsprechung .ziffernmaessigFeststellen .anmeldung 100000 0 .ja true = .besteht ∧
    handlungNach128 .rechtsprechung .ziffernmaessigFeststellen .anmeldung 100000 0 .offen true = .offen ∧
    handlungNach128 .rechtsprechung .ziffernmaessigFeststellen .anmeldung 100000 100000 .ja true = .nichtGeregelt ∧
    handlung128 .ziffernmaessigFeststellen .anmeldung 100000 0 .ja true = .offen ∧
    handlung128 .ziffernmaessigFeststellen .anmeldung 100000 0 .nein true = .nichtGeregelt ∧
    handlungNach128 .rechtsprechung .anleiten .anmeldung 100000 0 .ja true = .besteht ∧
    handlungNach128 .rechtsprechung .anleiten .anmeldung 100000 0 .ja false = .nichtGeregelt ∧
    handlungNach128 .rechtsprechung .anleiten .vonAmtsWegen 100000 0 .ja true = .nichtGeregelt ∧
    handlungNach128 .rechtsprechung .anleiten .anmeldung 100000 100000 .ja true = .nichtGeregelt ∧
    handlung128 .anleiten .anmeldung 100000 0 .ja true = .offen ∧
    handlung128 .verhandeln .anmeldung 100000 0 .nein false = .besteht ∧
    handlung128 .verhandeln .anmeldung 100000 100000 .nein false = .ausgeschlossen := by decide

/-- **§ 128 Abs 2:** Ohne streitige Tatsachen keine Verweisung auf den Rechtsweg (je Art des Widerspruchs), mit ihnen ‚nicht geregelt‘, offen `offen`; andere Widersprüche ‚nicht geregelt‘. -/
theorem rechtsweg128_beispiele :
    rechtsweg128 .bezahlung .nein = .ausgeschlossen ∧ rechtsweg128 .reihenfolge .nein = .ausgeschlossen ∧
    rechtsweg128 .hoehe .nein = .ausgeschlossen ∧ rechtsweg128 .berechtigung .nein = .ausgeschlossen ∧
    rechtsweg128 .bezahlung .ja = .nichtGeregelt ∧ rechtsweg128 .hoehe .offen = .offen ∧
    rechtsweg128 .anderes .nein = .nichtGeregelt := by decide

/-- **§ 128 Abs 4 Satz 2 mit § 214 Abs 2:** Einig: nach dem Einverständnis; sonst ‚nicht geregelt‘. -/
theorem einverstaendnis128_beispiele :
    einverstaendnis128 true = .besteht ∧ einverstaendnis128 false = .nichtGeregelt := by decide

/-- **§ 128 Abs 4 Satz 1 mit § 231 Abs 2, Fristende auf einem Feiertag:** Verteilungsbeschluss zugestellt am 8. 11. 2026: ein Monat endet am Feiertag 8. 12., nach § 126 Abs 2 ZPO am 9. 12. Ohne Ausweis und auf Antrag: am 8. und 9. 12. ‚nicht geregelt‘, am 10. 12. auszuführen; ohne Antrag ‚nicht geregelt‘. Ausweis am 8. oder 9. 12.: nicht auszuführen; am 10. 12. zu spät. -/
theorem ausfuehrung128_feiertag :
    ausweisfristEnde128 (argKalender .offen) (kt 2026 11 8) = .am (kt 2026 12 9).val.toTag ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) none true (kt 2026 12 8) = .nichtGeregelt ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) none true (kt 2026 12 9) = .nichtGeregelt ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) none true (kt 2026 12 10) = .besteht ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) none false (kt 2026 12 10) = .nichtGeregelt ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) (some (kt 2026 12 8)) true (kt 2026 12 15) = .nichtGeregelt ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) (some (kt 2026 12 9)) true (kt 2026 12 15) = .nichtGeregelt ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) (some (kt 2026 12 10)) true (kt 2026 12 15) = .besteht ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) (some (kt 2026 12 20)) true (kt 2026 12 15) = .besteht ∧
    ausfuehrung128 (argKalender .offen) (kt 2026 11 8) none true (kt 2026 11 8) = .nichtGeregelt := by decide +kernel

/-- **§ 128 Abs 4 mit § 231 Abs 2, Ende am Karfreitag:** Zustellung am 3. 3. 2026: der Monat endet rechnerisch am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem ausweisfrist128_karfreitag :
    ausweisfristEnde128 (argKalender .offen) (kt 2026 3 3) = .am (kt 2026 4 7).val.toTag := by
  decide +kernel

/-! ## Sätze zu § 129 -/

/-- **§ 129 Abs 1:** Zwei Forderungen, beide getilgt: einzustellen; eine um einen Cent nicht getilgt: ‚nicht geregelt‘. Keine Forderung, Forderung null oder mehr getilgt als geschuldet: `none`. -/
theorem einstellung129abs1_grenze :
    einstellung129abs1 [(100000, 100000), (5000, 5000)] = some .besteht ∧
    einstellung129abs1 [(100000, 99999), (5000, 5000)] = some .nichtGeregelt ∧
    einstellung129abs1 [(100000, 100000), (5000, 4999)] = some .nichtGeregelt ∧
    einstellung129abs1 [] = none ∧ einstellung129abs1 [(0, 0)] = none ∧
    einstellung129abs1 [(100000, 100001)] = none := by decide

/-- **Grenze (§ 129 Abs 2, dritter Fall):** Jährliche Zinsen 100 Euro: Erträgnisse 25 Euro decken ein Viertel (keine Einstellung), 24,99 Euro nicht; null Erträgnisse: zweiter Fall. -/
theorem einstellung129abs2_zinsen :
    ertragsfall129 2500 10000 = none ∧ ertragsfall129 2499 10000 = some .unterEinemViertel ∧
    ertragsfall129 0 10000 = some .keineErtraegnisse ∧ ertragsfall129 0 0 = some .keineErtraegnisse ∧
    einstellung129abs2 .nein 0 0 0 2500 10000 = .nichtGeregelt ∧
    einstellung129abs2 .nein 0 0 0 2499 10000 = .besteht ∧
    einstellung129abs2 .nein 0 0 0 0 10000 = .besteht := by decide

/-- **Grenze (§ 129 Abs 2, erster Fall):** Besondere Kosten 500 Euro, Einkünfte 200 Euro: ein Vorschuss von 300 Euro deckt den Fehlbetrag (keine Einstellung), 299,99 Euro nicht; decken die Einkünfte die Kosten, keine Einstellung; ob es besondere Kosten sind, offen: `offen`; keine besonderen Kosten: ‚nicht geregelt‘. -/
theorem einstellung129abs2_kosten :
    einstellung129abs2 .ja 50000 20000 30000 100000 10000 = .nichtGeregelt ∧
    einstellung129abs2 .ja 50000 20000 29999 100000 10000 = .besteht ∧
    einstellung129abs2 .ja 50000 50000 0 100000 10000 = .nichtGeregelt ∧
    einstellung129abs2 .ja 50000 49999 0 100000 10000 = .besteht ∧
    einstellung129abs2 .offen 50000 20000 0 100000 10000 = .offen ∧
    einstellung129abs2 .nein 50000 20000 0 100000 10000 = .nichtGeregelt ∧
    einstellung129abs2 .offen 50000 20000 0 0 10000 = .besteht := by decide

/-- **Satz (§ 129 Abs 2, OGH RS0126772, für alle Eingaben):** Die Fälle müssen nicht zusammen vorliegen: Liegt der erste Fall vor, ist einzustellen, wie immer die Erträgnisse sind; liegt ein Fall über die Erträgnisse vor, ist einzustellen, wie immer die Kosten sind. -/
theorem einstellung129abs2_jeder_fall (b : Wertung) (k e v x z : Nat) :
    (kosten129 b k e v = .ja → einstellung129abs2 b k e v x z = .besteht) ∧
    ((ertragsfall129 x z).isSome = true → einstellung129abs2 b k e v x z = .besteht) := by
  constructor
  · intro h
    simp only [einstellung129abs2, h]
    cases (ertragsfall129 x z).isSome <;> rfl
  · intro h
    simp only [einstellung129abs2, h]
    cases kosten129 b k e v <;> rfl

/-- **Abgleich mit `EO.Zwangsverwaltung97` (§ 129 Abs 2 und § 97 Abs 4, für alle Tage und Wertungen):** Nach einer Einstellung im dritten Fall (Erträgnisse unter einem Viertel der Zinsen) setzt eine neue Bewilligung keine Bescheinigung voraus (§ 97 Abs 4 sagt nichts); nach einer Einstellung im zweiten Fall (keine Erträgnisse) innerhalb des letzten Jahres ohne Bescheinigung ist sie ausgeschlossen. -/
theorem einstellung129_und_97 (t a b : KalenderTag) (w : Wertung) (h : a.val.toTag ≤ b.val.toTag) :
    Zwangsverwaltung97.abs4_97 (some (t, grund97 .unterEinemViertel)) a b w = some .nichtGeregelt := by
  have : ¬ b.val.toTag < a.val.toTag := by omega
  simp [Zwangsverwaltung97.abs4_97, grund97, this]

/-- **§ 129 Abs 2 und § 97 Abs 4, Beispiel:** Eingestellt am 1. 6. 2026; Antrag und Bewilligung am 1. 12. 2026 ohne Bescheinigung: nach dem zweiten Fall ausgeschlossen, nach dem dritten ‚nicht geregelt‘. -/
theorem einstellung129_und_97_beispiel :
    Zwangsverwaltung97.abs4_97 (some (kt 2026 6 1, grund97 .keineErtraegnisse)) (kt 2026 12 1) (kt 2026 12 1) .nein = some .ausgeschlossen ∧
    Zwangsverwaltung97.abs4_97 (some (kt 2026 6 1, grund97 .unterEinemViertel)) (kt 2026 12 1) (kt 2026 12 1) .nein
      = some .nichtGeregelt := by decide +kernel

/-- **Abgleich mit `EO.Einstellung39` (§ 129 Abs 2 und § 39 Abs 1 Z 8, für alle Kosten, Zinsen, Sichten und Tage):** Sind keine Erträgnisse zu erwarten, ist die Zwangsverwaltung nach § 129 Abs 2 einzustellen, und auch der Tatbestand des § 39 Abs 1 Z 8 (kein die Kosten übersteigender Ertrag) liegt vor. -/
theorem einstellung129_und_39 (b : Wertung) (k e v z kosten : Nat) (s : Sicht5b) (kal : Fristkalender) (bew tag : KalenderTag) :
    einstellung129abs2 b k e v 0 z = .besteht ∧ Einstellung39.tatbestand39 s kal bew tag (.z8 0 kosten) = .ja := by
  refine ⟨(einstellung129abs2_jeder_fall b k e v 0 z).2 rfl, ?_⟩
  simp [Einstellung39.tatbestand39, Wertung.ofBool]

/-- **§ 129 Abs 2 und § 39 Abs 1 Z 8, Abweichung:** Erträgnisse von 200 Euro im Jahr bei Kosten der Exekution von 100 Euro und Zinsen von 1 000 Euro: § 39 Abs 1 Z 8 liegt nicht vor (der Ertrag übersteigt die Kosten), § 129 Abs 2 verlangt trotzdem die Einstellung (unter einem Viertel der Zinsen). -/
theorem einstellung129_und_39_abweichung :
    Einstellung39.tatbestand39 .wortlaut kalender2026 (kt 2026 1 2) (kt 2026 12 1) (.z8 20000 10000) = .nein ∧
    einstellung129abs2 .nein 0 0 0 20000 100000 = .besteht := by decide +kernel

/-- **§ 129 Abs 3, Lesarten:** Nach Abs 1 und 2 ist einzuvernehmen; nach Abs 4 nur in einer Lesart, beide zusammen `offen`. -/
theorem einvernehmung129_beispiele :
    einvernehmung129 .tilgung = .besteht ∧ einvernehmung129 .unwirtschaftlich = .besteht ∧
    einvernehmungNach129 .absaetze1und2 .antragDesGlaeubigers = .nichtGeregelt ∧
    einvernehmungNach129 .jedeEinstellung .antragDesGlaeubigers = .besteht ∧
    einvernehmung129 .antragDesGlaeubigers = .offen := by decide

/-- **§ 129 Abs 4:** Ein Gläubiger beantragt: einzustellen. Drei Gläubiger, einer beantragt: keine Einstellung, Verlust der Rechte, Löschung seiner Anmerkung, nur nach Sicherstellung. Alle drei: einzustellen (Folgerung). Zwei von drei: nach der einen Lesart wie Satz 2, nach der anderen ‚nicht geregelt‘, zusammen `offen`. Kein Antrag ‚nicht geregelt‘; kein Gläubiger oder mehr Antragsteller als Gläubiger `none`. -/
theorem antrag129_beispiele :
    antrag129 1 1 .einstellung = some .besteht ∧ antrag129 1 1 .verlustDerRechte = some .nichtGeregelt ∧
    antrag129 3 1 .einstellung = some .ausgeschlossen ∧ antrag129 3 1 .verlustDerRechte = some .besteht ∧
    antrag129 3 1 .loeschungSeinerAnmerkung = some .besteht ∧ antrag129 3 1 .nurNachSicherstellung = some .besteht ∧
    antrag129 3 3 .einstellung = some .besteht ∧
    antragNach129 .nichtAlle 3 2 .einstellung = some .ausgeschlossen ∧ antragNach129 .genauEiner 3 2 .einstellung = some .nichtGeregelt ∧
    antrag129 3 2 .einstellung = some .offen ∧ antrag129 3 2 .verlustDerRechte = some .offen ∧
    antrag129 3 0 .einstellung = some .nichtGeregelt ∧
    antrag129 0 0 .einstellung = none ∧ antrag129 2 3 .einstellung = none := by decide

/-- **Satz (§ 129 Abs 4 Satz 2, für alle Lesarten und Zahlen):** Beantragt bei mehreren Gläubigern genau einer die Einstellung, ist die Einstellung der ganzen Zwangsverwaltung ausgeschlossen. -/
theorem antrag129_einer (l : LesartAntrag129) (n : Nat) (h : 2 ≤ n) :
    antragNach129 l n 1 .einstellung = some .ausgeschlossen := by
  have h0 : n ≠ 0 := by omega
  have h1 : ¬ n < 1 := by omega
  have h2 : (1 : Nat) ≠ n := by omega
  simp [antragNach129, h0, h1, h2]

/-! ## Sätze zu § 130 -/

/-- **Abgleich mit `Bestellung99.folge130` (§ 130 sinngemäß über § 99c, für alle Eingaben):** `einstellungsfolge130` rechnet jede Folge wie `Bestellung99.folge130`, wenn dessen anderer Antrag der Antrag des Gläubigers mit Zustimmung des Verpflichteten ist; auch beim Superädifikat, ohne nach § 110 Aufgeforderte und ohne Restbetrag. -/
theorem folge130_wie_99 (r : Bool) (g : Gegenstand97) (w : Wertung) (a z auf : Bool) (rest : Nat) (f : Einstellungsfolge130) :
    einstellungsfolge130 r g w a z auf rest f = Bestellung99.folge130 r g w (a && z) auf rest f.nach99c := by
  cases f with
  | verstaendigung e => cases e <;> cases r <;> rfl
  | befugnisDesVerpflichteten => cases r <;> rfl
  | loeschungDerAnmerkung => rfl
  | anweisung x => cases x <;> rfl
  | herausgabeDesRestbetrags => rfl

/-- **Satz (§ 99c Satz 3 mit § 130, für alle Eingaben):** Bei bestehender Aufschiebung nach § 45a rechnet `Bestellung99.folge99c` jede Folge des § 130 außer der Löschung wie das Original; die Löschung verdrängt § 99c Satz 2 (`ausgeschlossen`). -/
theorem folge130_und_99c (r : Bool) (g : Gegenstand97) (w : Wertung) (a z auf : Bool) (rest : Nat)
    (f : Einstellungsfolge130) (hf : f ≠ .loeschungDerAnmerkung) :
    Bestellung99.folge99c .besteht r g w (a && z) auf rest f.nach99c = einstellungsfolge130 r g w a z auf rest f ∧
    Bestellung99.folge99c .besteht r g w (a && z) auf rest Folge99c.loeschungDerAnmerkung = .ausgeschlossen := by
  refine ⟨?_, rfl⟩
  rw [folge130_wie_99 r g w a z auf rest f]
  cases f with
  | verstaendigung e => cases e <;> rfl
  | befugnisDesVerpflichteten => rfl
  | loeschungDerAnmerkung => exact absurd rfl hf
  | anweisung x => rfl
  | herausgabeDesRestbetrags => rfl

/-- **§ 130:** Liegenschaft, nicht rechtskräftig: Gläubiger und Verpflichteter zu verständigen, Verwalter noch nicht; rechtskräftig: auch Verwalter und Abgabenorgane, Miteigentümer beim Anteil ohne Wohnungseigentum; Befugnis des Verpflichteten erst mit Rechtskraft; Löschung bei der Liegenschaft und beim Baurecht; Anweisungen; Restbetrag 500 Euro herauszugeben, auf Antrag des Gläubigers mit Zustimmung nicht, ohne Zustimmung doch. -/
theorem folge130_beispiele :
    einstellungsfolge130 false .liegenschaft .nein false false true 50000 (.verstaendigung .betreibenderGlaeubiger) = .besteht ∧
    einstellungsfolge130 false .liegenschaft .nein false false true 50000 (.verstaendigung .verpflichteter) = .besteht ∧
    einstellungsfolge130 false .liegenschaft .nein false false true 50000 (.verstaendigung .verwalter) = .nichtGeregelt ∧
    einstellungsfolge130 true .liegenschaft .nein false false true 50000 (.verstaendigung .verwalter) = .besteht ∧
    einstellungsfolge130 true .liegenschaft .nein false false true 50000 (.verstaendigung .abgabenorgan) = .besteht ∧
    einstellungsfolge130 true (.anteil false) .nein false false true 50000 (.verstaendigung .miteigentuemer) = .besteht ∧
    einstellungsfolge130 true (.anteil true) .nein false false true 50000 (.verstaendigung .miteigentuemer) = .nichtGeregelt ∧
    einstellungsfolge130 true .liegenschaft .nein false false true 50000 (.verstaendigung .sonstiger) = .nichtGeregelt ∧
    einstellungsfolge130 false .liegenschaft .nein false false true 50000 .befugnisDesVerpflichteten = .nichtGeregelt ∧
    einstellungsfolge130 true .liegenschaft .nein false false true 50000 .befugnisDesVerpflichteten = .besteht ∧
    einstellungsfolge130 false .baurecht .nein false false true 50000 .loeschungDerAnmerkung = .besteht ∧
    einstellungsfolge130 false .liegenschaft .nein false false true 50000 (.anweisung .uebergabe) = .besteht ∧
    einstellungsfolge130 false .liegenschaft .nein false false false 50000 (.anweisung .schlussrechnung) = .besteht ∧
    einstellungsfolge130 false .liegenschaft .nein false false true 50000 (.anweisung .verstaendigungAufgeforderter) = .besteht ∧
    einstellungsfolge130 true .liegenschaft .nein false false true 50000 .herausgabeDesRestbetrags = .besteht ∧
    einstellungsfolge130 true .liegenschaft .nein true true true 50000 .herausgabeDesRestbetrags = .nichtGeregelt ∧
    einstellungsfolge130 true .liegenschaft .nein true false true 50000 .herausgabeDesRestbetrags = .besteht ∧
    einstellungsfolge130 true .liegenschaft .nein false true true 50000 .herausgabeDesRestbetrags = .besteht ∧
    einstellungsfolge130 true .liegenschaft .nein false false true 1 .herausgabeDesRestbetrags = .besteht := by decide

/-- **Rechtskraft (§ 130 mit § 65), Fristende auf einem Feiertag:** Einstellungsbeschluss zuletzt zugestellt am Dienstag, 24. 11. 2026, 14 Tage: das Ende fiele auf den Feiertag 8. 12. und rückt auf den 9. 12. Am 9. 12. nicht rechtskräftig, am 10. 12. schon; mit Rekurs `offen`. Den Verwalter zu verständigen: am 9. 12. ‚nicht geregelt‘, am 10. 12. `besteht`, mit Rekurs `offen`; Gläubiger stets. -/
theorem rechtskraft130_feiertag :
    Rekurs65.rekursfristEnde65 .wortlaut kalender2026 .anderer (kt 2026 11 24) = (kt 2026 12 9).val.toTag ∧
    rechtskraft130 .wortlaut kalender2026 .anderer (kt 2026 11 24) false (kt 2026 11 24) = .nein ∧
    rechtskraft130 .wortlaut kalender2026 .anderer (kt 2026 11 24) false (kt 2026 12 9) = .nein ∧
    rechtskraft130 .wortlaut kalender2026 .anderer (kt 2026 11 24) false (kt 2026 12 10) = .ja ∧
    rechtskraft130 .wortlaut kalender2026 .anderer (kt 2026 11 24) true (kt 2026 12 10) = .offen ∧
    folgeAm130 .wortlaut kalender2026 .anderer (kt 2026 11 24) false (kt 2026 12 9) .liegenschaft .nein false false true 100
      (.verstaendigung .verwalter) = .nichtGeregelt ∧
    folgeAm130 .wortlaut kalender2026 .anderer (kt 2026 11 24) false (kt 2026 12 10) .liegenschaft .nein false false true 100
      (.verstaendigung .verwalter) = .besteht ∧
    folgeAm130 .wortlaut kalender2026 .anderer (kt 2026 11 24) true (kt 2026 12 10) .liegenschaft .nein false false true 100
      (.verstaendigung .verwalter) = .offen ∧
    folgeAm130 .wortlaut kalender2026 .anderer (kt 2026 11 24) true (kt 2026 12 10) .liegenschaft .nein false false true 100
      (.verstaendigung .betreibenderGlaeubiger) = .besteht := by decide +kernel

/-- **§ 130 Abs 2 Satz 2 und 3 am Tag (für alle Sichten, Kalender, Beschlussarten, Zustellungen, Rekurse, Tage, Gegenstände und Restbeträge über null):** Beantragt der betreibende Gläubiger mit Zustimmung des Verpflichteten anderes, sagt Satz 3 nichts; ohne seinen Antrag ist der Restbetrag herauszugeben, auch wenn der Verpflichtete zustimmt; ohne nach § 110 Aufgeforderte sagt Satz 2 zu ihrer Verständigung nichts, sonst ist der Verwalter dazu anzuweisen. Die Rechtskraft am Tag ändert daran nichts. -/
theorem folgeAm130_satz2_und_3 (s : Sicht5b) (k : Fristkalender) (art : Beschlussart521) (zustellung : KalenderTag)
    (rekurs : Bool) (tag : KalenderTag) (g : Gegenstand97) (w : Wertung) (rest : Nat) (hr : 0 < rest) :
    folgeAm130 s k art zustellung rekurs tag g w true true false rest .herausgabeDesRestbetrags = .nichtGeregelt ∧
    folgeAm130 s k art zustellung rekurs tag g w false true false rest .herausgabeDesRestbetrags = .besteht ∧
    folgeAm130 s k art zustellung rekurs tag g w false false false rest (.anweisung .verstaendigungAufgeforderter)
      = .nichtGeregelt ∧
    folgeAm130 s k art zustellung rekurs tag g w false false true rest (.anweisung .verstaendigungAufgeforderter)
      = .besteht := by
  have h0 : rest ≠ 0 := by omega
  unfold folgeAm130
  cases rechtskraft130 s k art zustellung rekurs tag <;> simp [einstellungsfolge130, h0, beide5b]

/-- **Spannung (OGH RS0002678):** Nach Rechtskraft: Bewirtschaftung nach beiden Sichten; die nach der Einstellung fälligen Erträgnisse nach beiden; die bis zur Einstellung fälligen nur nach dem Wortlaut (beide zusammen `offen`). Vor der Rechtskraft ‚nicht geregelt‘. -/
theorem befugnis130_wortlaut_und_rechtsprechung :
    befugnis130 true .bewirtschaftung = .besteht ∧ befugnis130 true (.ertraegnisse false) = .besteht ∧
    befugnisNach130 .wortlaut true (.ertraegnisse true) = .besteht ∧
    befugnisNach130 .rechtsprechung true (.ertraegnisse true) = .nichtGeregelt ∧
    befugnis130 true (.ertraegnisse true) = .offen ∧ befugnis130 false .bewirtschaftung = .nichtGeregelt := by decide

/-- **Spannung (OGH RS0002559, RS0002573, RS0002678):** Nach Rechtskraft, vor der Übergabe: Verwaltung ausgeschlossen, beim Unternehmen innerhalb angemessener Frist erlaubt, danach nicht, offen `offen`; Einklagen alter Leistungen erlaubt, nach der Übergabe `offen`; nach der Übergabe Verwaltung ausgeschlossen. Nach dem Wortlaut ‚nicht geregelt‘; beide Sichten daher `offen`. Vor der Rechtskraft ‚nicht geregelt‘. -/
theorem verwalter130_beispiele :
    verwalterNach130 .rechtsprechung true false false .ja .verwaltung = .ausgeschlossen ∧
    verwalterNach130 .rechtsprechung true false true .ja .verwaltung = .besteht ∧
    verwalterNach130 .rechtsprechung true false true .nein .verwaltung = .ausgeschlossen ∧
    verwalterNach130 .rechtsprechung true false true .offen .verwaltung = .offen ∧
    verwalterNach130 .rechtsprechung true true true .ja .verwaltung = .ausgeschlossen ∧
    verwalterNach130 .rechtsprechung true false false .nein .klageAufAltleistung = .besteht ∧
    verwalterNach130 .rechtsprechung true true false .nein .klageAufAltleistung = .offen ∧
    verwalterNach130 .wortlaut true false false .nein .verwaltung = .nichtGeregelt ∧
    verwalter130 true false false .nein .verwaltung = .offen ∧
    verwalter130 false false true .ja .verwaltung = .nichtGeregelt := by decide

/-! ## Sätze zu § 131 -/

/-- **Abgleich mit `Weiterer94.verweis96` (§ 131 und § 96, für alle Eingaben):** Für Liegenschaft, Anteil und Baurecht rechnet § 131 wie § 96; beim Superädifikat sagt § 96 nichts, § 131 überträgt die Regel für die Liegenschaft. -/
theorem verweis131_wie_96 (w : Wertung) (a : Ausgang) (g : Gegenstand97) :
    (g ≠ .superaedifikat → verweis131 w a g = Weiterer94.verweis96 w a g) ∧
    Weiterer94.verweis96 w a .superaedifikat = .nichtGeregelt ∧ verweis131 .nein a .superaedifikat = a := by
  refine ⟨fun h => ?_, rfl, rfl⟩
  cases g <;> cases w <;> simp_all [verweis131, Weiterer94.verweis96]

/-- **Satz (§ 131 und `Zwangsverwaltung97.liegenschaft131`, für alle Eingaben):** Die gemeinsame Rechnung für ‚Liegenschaft‘ in `EO.Zwangsverwaltung97` rechnet bei Anteil, Superädifikat und Baurecht wie `verweis131`, bei der Liegenschaft gibt sie den Ausgang selbst. -/
theorem liegenschaft131_wie_verweis131 (w : Wertung) (g : Gegenstand97) (x : Ausgang) :
    Zwangsverwaltung97.liegenschaft131 w g x = if g = .liegenschaft then x else verweis131 w x g := by
  cases g <;> rfl

/-- **Satz (§ 131 und § 98 Abs 2, für alle Wertungen, Einleitungen, Ränge und Gegenstände):** `Zwangsverwaltung97.wirkung98` rechnet beim Anteil und beim Baurecht wie `verweis131` mit derselben Wertung aus dem Ausgang für die Liegenschaft. -/
theorem wirkung98_wie_131 (w : Wertung) (e : Einleitung97) (he : e.gegenstand = .liegenschaft)
    (ro : Option GBG.Rangordnung.Anmerkung) (x : Nat) (g : Gegenstand97) (hg : g = .baurecht ∨ ∃ u, g = .anteil u) :
    Zwangsverwaltung97.wirkung98 w { e with gegenstand := g } ro x = verweis131 w (Zwangsverwaltung97.wirkung98 w e ro x) g := by
  obtain ⟨gg, b, zv, an⟩ := e
  simp only at he
  subst he
  rcases hg with h | ⟨u, h⟩ <;> subst h <;> cases an <;> cases w <;>
    simp [Zwangsverwaltung97.wirkung98, Zwangsverwaltung97.liegenschaft131, verweis131] <;>
    split <;> simp_all

/-- **§ 131 und § 98 Abs 2:** Die angemerkte Zwangsverwaltung eines Baurechts (Rang 100) wirkt gegen einen Erwerber mit Rang 101, wenn das Gesetz nichts anderes bestimmt (`besteht`, wie bei der Liegenschaft); bestimmt es anderes, ‚nicht geregelt‘; ist das offen, `offen`. Dasselbe rechnet `verweis131`. -/
theorem verweis131_wirkung98 :
    Zwangsverwaltung97.wirkung98 .nein { Zwangsverwaltung97.musterEinleitung97 with gegenstand := .baurecht } none 101 = .besteht ∧
    Zwangsverwaltung97.wirkung98 .offen { Zwangsverwaltung97.musterEinleitung97 with gegenstand := .baurecht } none 101 = .offen ∧
    Zwangsverwaltung97.wirkung98 .ja { Zwangsverwaltung97.musterEinleitung97 with gegenstand := .baurecht } none 101 = .nichtGeregelt ∧
    verweis131 .nein (Zwangsverwaltung97.wirkung98 .nein Zwangsverwaltung97.musterEinleitung97 none 101) .baurecht = .besteht ∧
    verweis131 .nein (Zwangsverwaltung97.wirkung98 .nein Zwangsverwaltung97.musterEinleitung97 none 101) (.anteil true) = .besteht ∧
    verweis131 .ja (Zwangsverwaltung97.wirkung98 .ja Zwangsverwaltung97.musterEinleitung97 none 101) .baurecht = .nichtGeregelt ∧
    verweis131 .nein .besteht .liegenschaft = .nichtGeregelt := by decide +kernel

/-- **§ 131 und § 130 (Befund):** Die Löschung der bücherlichen Anmerkung beim Superädifikat: aus der Regel für die Liegenschaft über § 131 `besteht`, wenn das Gesetz nichts anderes bestimmt; § 130 selbst setzt eine bücherliche Anmerkung voraus (`einstellungsfolge130`: ‚nicht geregelt‘), weil § 102 Abs 2 beim Superädifikat die Anmerkung im Protokoll vorsieht. Für die übrigen Folgen außer der Verständigung der Miteigentümer (§ 99 Abs 2 Satz 3 bestimmt anderes) rechnet `einstellungsfolge130` bei Anteil und Baurecht wie § 131 ohne andere Bestimmung. -/
theorem folge130_wie_131 (r a z q : Bool) (rest : Nat) (g : Gegenstand97) (hg : g = .baurecht ∨ ∃ w, g = .anteil w) (f : Einstellungsfolge130)
    (hf : f ≠ .verstaendigung .miteigentuemer) :
    verweis131 .nein (einstellungsfolge130 r .liegenschaft .nein a z q rest f) g = einstellungsfolge130 r g .nein a z q rest f ∧
    verweis131 .nein (einstellungsfolge130 r .liegenschaft .nein a z q rest .loeschungDerAnmerkung) .superaedifikat = .besteht ∧
    einstellungsfolge130 r .superaedifikat .nein a z q rest .loeschungDerAnmerkung = .nichtGeregelt ∧
    ∀ w : Wertung, einstellungsfolge130 r g w a z q rest .loeschungDerAnmerkung =
      verweis131 w (einstellungsfolge130 r .liegenschaft w a z q rest .loeschungDerAnmerkung) g := by
  refine ⟨?_, rfl, rfl, fun w => ?_⟩
  case refine_2 => rcases hg with h | ⟨u, h⟩ <;> subst h <;> cases w <;> rfl
  rcases hg with h | ⟨w, h⟩ <;> subst h <;>
    cases f with
    | verstaendigung e => cases e <;> cases r <;> simp_all [verweis131, einstellungsfolge130, Bestellung99.zustellung99]
    | anweisung x => cases x <;> rfl
    | _ => rfl

/-! ## Sätze zu § 132 -/

/-- **Satz (§ 132 mit § 65, für alle Sichten und Wertungen):** Gegen die in § 132 genannten Beschlüsse ist der Rekurs ausgeschlossen, wie immer Beschwer, Rechtsschutzinteresse und andere Bestimmungen liegen. Für andere Beschlüsse rechnet § 65 allein (`Rekurs65.rekurs65`). -/
theorem rekurs132_mit_65 (s : Sicht5b) (b : Beschluss132) (u a be r : Wertung) :
    (b ≠ .sonstiger → rekursMit65 s b u a be r = .ausgeschlossen) ∧
    rekursMit65 s .sonstiger u a be r = Rekurs65.rekurs65 s u a be r := by
  constructor
  · intro h
    cases b <;> simp at h <;> cases s <;> cases be <;> cases r <;> rfl
  · cases u <;> rfl

/-- **§ 132:** Bestellung nach § 99, Beitritt nach § 100, Anmerkung (Z 1) und Zeitpunkt der Verteilung (Z 2): kein Rekurs; andere ‚nicht geregelt‘. -/
theorem rekurs132_beispiele :
    rekurs132 .nach99 = .ausgeschlossen ∧ rekurs132 .nach100 = .ausgeschlossen ∧ rekurs132 .anmerkung98 = .ausgeschlossen ∧
    rekurs132 .zeitpunkt122 = .ausgeschlossen ∧ rekurs132 .sonstiger = .nichtGeregelt ∧
    rekursMit65 .wortlaut .sonstiger .nein .nein .ja .ja = .besteht := by decide

/-- **Abgleich mit `EO.Verwalter79` (§ 132 und § 79 Abs 3, für alle Sichten und Wertungen):** Gegen die Bestellung des Zwangsverwalters (ein in § 99 bezeichneter Beschluss) schließen § 132 und § 79 Abs 3 (über `Verwalter79.rekurs79`) den Rekurs gleichermaßen aus. -/
theorem rekurs132_wie_79 (s : Sicht5b) (u a be r : Wertung) :
    rekursMit65 s .nach99 u a be r = Verwalter79.rekurs79 s .bestellung u a be r := by
  rw [(rekurs132_mit_65 s .nach99 u a be r).1 (by decide),
    Verwalter79.rekurs79_bestellung s .bestellung (Or.inl rfl) u a be r]

end AustrianLawLean.EO.Einstellung128
