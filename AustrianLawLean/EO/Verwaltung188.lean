import AustrianLawLean.EO.Termin177
import AustrianLawLean.EO.Einstellung148
import AustrianLawLean.EO.Aufschiebung153
import AustrianLawLean.EO.Schaetzung140
import AustrianLawLean.EO.Versteigerung84a
import AustrianLawLean.EO.Zwangsverwalter106
import AustrianLawLean.EO.Fristart78

/-!
# Versagter Zuschlag, Wirkungen des Zuschlags und einstweilige Verwaltung (§§ 188, 189, 190, 191, 192 EO)

Das Modul erfasst die Folgen der rechtskräftigen Versagung des Zuschlags: die Rückgabe des Vadiums und die Aufhebung des Verbots nach § 180 Abs 3 (über `Termin177.Vadium180`, `Termin177.erlagGenuegt180` und `Termin177.verbot180`, im Anschluss an die Verwahrung nach `Termin177.verwahrung180`), den neuen Termin oder die Einstellung (mit der Fortsetzung zugunsten der übrigen Gläubiger über `Einstellung148.fortsetzungNach150`) und den weiteren Termin, wenn das geringste Gebot nicht erreicht wird, binnen zwei Jahren (über `Termin177.Termin177`, `Termin177.meistbot177` und `Fristart78.ende78`), samt Herabsetzung des geringsten Gebots (§ 188); den Bestand der Rechte des Erstehers und den Ausschluss der Gewährleistung (§ 189); den Antrag auf einstweilige Verwaltung bis zur Übergabe (§ 190); die einstweilige Verwaltung selbst mit dem Ersteher als Verwalter (über `Zwangsverwalter106.bestellbar106`), der Einflussnahme (über `Zwangsverwalter106.einvernehmung112` und `Verwalter79.antrag80c`), dem Ende und den Aufträgen nach § 130 (über `Einstellung128.einstellungsfolge130`), der Berichtigung aus den Erträgnissen (über `Ertraege113.unmittelbar120`) und deren Verwendung sowie dem anderen Verwalter (§ 191); und die Fortdauer, die Abnahme und den neuen Ersteher als Verwalter nach Wegfall des Zuschlags (§ 192). Was nur die Liegenschaft nennt, gilt für Anteil, Superädifikat und Baurecht über `Versteigerung133.liegenschaft238`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 188 (`NOR40233728`), § 189 (`NOR40234080`), § 190 (`NOR40233715`), § 191 (`NOR40233716`), § 192 (`NOR40233717`).

Zitierte Normen außerhalb dieser Paragraphen (nur zitiert, nicht vollständig abgebildet; gleiche Gesetzesnummer): § 80c EO (`NOR40233613`, abgebildet in `EO.Verwalter79`), § 85 EO (`NOR40233627`, abgebildet in `EO.Versteigerung84a`), § 106 EO (`NOR40233675`) und § 112 EO (`NOR40237086`, abgebildet in `EO.Zwangsverwalter106`), § 120 EO (`NOR40233685`, abgebildet in `EO.Ertraege113`), § 130 EO (`NOR40234060`, abgebildet in `EO.Einstellung128`), § 146 EO (`NOR40163859`, abgebildet in `EO.Schaetzung140`), § 150 EO (`NOR40233738`, abgebildet in `EO.Einstellung148`), § 180 EO (`NOR40233699`, abgebildet in `EO.Termin177`), § 238 EO (`NOR40233749`).

Frühere Gliederung (gelesen, nur zum Einordnen der Rechtsprechung, gleiche Gesetzesnummer): Die §§ 190, 191 und 192 standen bis 30. Juni 2021 als §§ 158, 159 und 160 in der EO (RIS-Anmerkung ‚früher § …‘ bei den geltenden Paragraphen; Fassung vom 30. Juni 2021: § 158 `NOR40009530`, § 159 `NOR40009531`, § 160 `NOR40009532`, gleich lautend bis auf die inneren Verweise: § 156 Abs 2 statt § 207 Abs 2, § 158 statt § 190, § 159 statt § 191). § 188 Abs 1 bis 3 und § 189 standen in derselben Fassung unter gleicher Nummer (§ 188 `NOR40009561`, Verweis auf § 148 Abs 3 statt § 180 Abs 3, ohne Abs 4; § 189 `NOR40009562`, bis auf die Schreibweise gleich lautend). Die Neugliederung erfolgte durch BGBl. I Nr. 86/2021.

Zitate:
* **§ 188 EO:**
  * § 188 Abs 1: „Nach Rechtskraft des den Zuschlag versagenden Beschlusses ist die vom Meistbietenden geleistete Sicherheit auf dessen Antrag oder von Amts wegen zurückgegeben oder im Fall des § 180 Abs. 3 das gegen den Meistbietenden erlassene Verbot aufzuheben und die bücherliche Anmerkung zu löschen.“
  * § 188 Abs 2: „Ist eine neuerliche Versteigerung zulässig, so ist von Amts wegen oder auf Antrag des betreibenden Gläubigers nach Eintritt der Rechtskraft der Zuschlagsversagung neuerlich ein Versteigerungstermin anzuberaumen.“
  * § 188 Abs 3: „Kann die Versteigerung nach rechtskräftiger Versagung des Zuschlages nicht erneuert werden, so hat das Gericht das Versteigerungsverfahren einzustellen.“
  * § 188 Abs 4 Satz 1: „Wird im Versteigerungstermin weniger geboten, als das geringste Gebot beträgt, so ist auf einen binnen zwei Jahren zu stellenden Antrag ein weiterer Versteigerungstermin anzuberaumen.“
  * § 188 Abs 4 Satz 2: „Die neuerliche Versteigerung ist unter entsprechender Anwendung der für die erste Versteigerung geltenden Vorschriften durchzuführen.“
  * § 188 Abs 4 Satz 3: „Lag der ersten Versteigerung ein höheres geringstes Gebot als der halbe Schätzwert zugrunde, so kann gleichzeitig beantragt werden, dass dieses auf den gesetzlich vorgeschriebenen Betrag herabgesetzt wird.“
* **§ 189 EO:**
  * § 189 Abs 1: „Die durch rechtskräftige Erteilung des Zuschlages erworbenen Rechte des Erstehers können nicht deshalb angefochten werden, weil der Exekutionstitel, auf welchem die Bewilligung der Zwangsversteigerung beruht, aufgehoben worden ist oder nachträglich aufgehoben wird.“
  * § 189 Abs 2: „Der Ersteher kann wegen Unrichtigkeit der Angaben, die im Versteigerungsedikt oder in den vor der Versteigerung mitgeteilten Akten über die versteigerte Liegenschaft oder über deren Zubehör enthalten waren, keinen Anspruch auf Gewährleistung erheben.“
* **§ 190 EO:**
  * § 190 Abs 1: „Ab Zuschlagserteilung, jedoch nur solange die zur Versteigerung gelangte Liegenschaft dem Ersteher noch nicht übergeben wurde, können der betreibende Gläubiger, jeder auf der Liegenschaft pfandrechtlich sichergestellte Gläubiger sowie der Ersteher, wenn er mit dem Erlag des Meistbotes nicht säumig ist, beim Exekutionsgericht den Antrag auf Anordnung einer einstweiligen Verwaltung der versteigerten Liegenschaft stellen.“
  * § 190 Abs 2: „Eine einstweilige Verwaltung ist auch dann zulässig, wenn der Zuschlag auf Grund landesgesetzlicher Grundverkehrsgesetze noch nicht rechtswirksam ist.“
* **§ 191 EO:**
  * § 191 Satz 1: „Auf diese einstweilige Verwaltung sind die Vorschriften über die Zwangsverwaltung mit folgenden Abweichungen sinngemäß anzuwenden:“
  * § 191 Z 1: „Sofern nicht im einzelnen Falle mit Rücksicht auf die Person des Erstehers oder aus anderen wichtigen Gründen dagegen Bedenken obwalten, kann der Ersteher zum Verwalter ernannt werden;“
  * § 191 Z 2: „die dem betreibenden Gläubiger eingeräumte Einflussnahme auf die Verwaltung gebührt in gleichem Maß dem Gläubiger, der die Verwaltung nach der Versteigerung beantragt hat, sowie, wenn er nicht selbst Verwalter ist, dem Ersteher, so lange er mit dem Erlag des Meistbots nicht säumig ist;“
  * § 191 Z 3: „die Verwaltung endet mit rechtskräftiger Einstellung des Versteigerungsverfahrens oder mit Übergabe der Liegenschaft an den Ersteher (§ 207 Abs. 2); das Exekutionsgericht hat in diesen Fällen die nach § 130 erforderlichen Aufträge zu erlassen, außer der Ersteher wurde im zweiten Fall zum Verwalter bestellt;“
  * § 191 Z 4: „aus den Erträgnissen sind nur die Kosten der Verwaltung und die in § 120 Abs. 2 Z 1 bis 3 bezeichneten Auslagen, soweit sie während der Verwaltung fällig werden, zu berichtigen; die danach erübrigenden Erträgnisse sind gerichtlich zu erlegen und werden dem Ersteher erst nach dem Erlag des gesamten Meistbots ausgefolgt; wenn der Zuschlag früher rechtskräftig aufgehoben wird oder wenn er infolge der Anordnung der Wiederversteigerung oder der gerichtlichen Annahme eines Überbots seine Wirksamkeit verliert, fallen die gerichtlich erlegten Erträgnisse in die Verteilungsmasse;“
  * § 191 Z 5: „anstelle des Erstehers kann von Amts wegen oder auf Antrag ein anderer Verwalter ernannt werden, wenn der Ersteher mit dem Erlag des Meistbots säumig wird oder wenn die Abnahme der Verwaltung aus anderen erheblichen Gründen notwendig oder zweckmäßig erscheint.“
* **§ 192 EO:**
  * § 192 Satz 1: „Eine gemäß § 190 angeordnete Verwaltung hat, wenn der Zuschlag rechtskräftig aufgehoben wird oder wenn er infolge der Anordnung der Wiederversteigerung oder der gerichtlichen Annahme eines Überbots seine Wirksamkeit verliert, bis zur Übergabe der Liegenschaft an den neuen Ersteher fortzudauern.“
  * § 192 Satz 2: „Dem früheren Ersteher ist die Verwaltung abzunehmen.“
  * § 192 Satz 3: „Wenn auf Grund landesgesetzlicher Grundverkehrsgesetze die erneute Versteigerung bewilligt wird, so ist dem Meistbietenden der ersten Versteigerung die einstweilige Verwaltung erst dann abzunehmen, wenn im neuerlichen Versteigerungstermin einem anderen Bieter der Zuschlag erteilt worden ist.“
  * § 192 Satz 4: „Anstelle des früheren Verwalters kann unter den in § 191 Z 1 angegebenen Voraussetzungen der neue Ersteher auf seinen Antrag zum Verwalter ernannt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, unter der geltenden Nummer: § 188 (3 Treffer), § 189 (8 Treffer), § 190 (0 Treffer), § 191 (0 Treffer), § 192 (0 Treffer). Abgefragt am 21. Dezember 2026, Justiz, mit Text, unter der früheren Nummer: EO § 158 (18 Treffer), § 159 (11 Treffer), § 160 (2 Treffer); alle gelesen (Rechtssätze, die unter mehreren Nummern stehen, einmal). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

* § 188, OGH **RS0003143** (`ECLI:AT:OGH0002:1983:RS0003143`, 3Ob144/82; 1983-06-15): »Hat das Rekursgericht den dem säumigen Ersteher im Wiederversteigerungsverfahren zu Unrecht erteilten Zuschlag aufgehoben, darf es nicht sofort den Zuschlag an den Bieter erteilen, der im Versteigerungstermin des Wiederversteigerungsverfahren das nach dem säumigen Ersteher soweit höchste Anbot gestellt hat. Ein neuerlicher Zuschlag kann vielmehr nach dem Ergebnis des Versteigerungstermines nur auf Grund eines neuen Termins erteilt werden.« Einordnung: Spannung ‚Zuschlag an den nächsthöheren Bieter‘ (Ergänzung, `folgeNach188`, `folge188_wortlaut_und_rechtsprechung`); zur früheren Fassung des § 188 Abs 2, die bis auf den Verweis gleich lautet.
* § 188, OGH **RS0112771** (`ECLI:AT:OGH0002:1999:RS0112771`, 3Ob266/99k; 1999-10-20): »1. Im Falle der Erteilung des Zuschlags einer landwirtschaftlichen und forstwirtschaftlichen Liegenschaft ist gemäß § 17 Abs 2 NöGVG - vor dessen Ausfertigung und Verlautbarung - eine Entscheidung der Grundverkehrs-Bezirkskommission einzuholen, ob die Eigentumsübertragung an den Meistbietenden diesem Gesetz widerspricht. 2. Grundlage einer solchen Entscheidung ist die sinngemäße Anwendung des § 3 NöGVG. Danach hat die Grundverkehrsbehörde einem Zuschlag ihre Zustimmmung zu versagen, wenn der dadurch bewirkte Eigentumserwerb dem Interesse an der Erhaltung, Stärkung oder Schaffung eines leistungsfähigen Bauernstands beziehungsweise eines wirtschaftlich gesunden landwirtschaftlichen oder forstwirtschaftlichen Grundbesitzes widerstreitet. Nach § 3 Abs 2 lit a NöGVG ist ein solcher Widerstreit jedenfalls dann gegeben, wenn der Meistbietende kein Landwirt ist und ein oder mehrere Interessenten - so etwa Landwirte im Sinne des § 1 Z 3 lit a NöGVG - vorhanden sind. Gemäß § 1 Z 2 NöGVG ist aber Landwirt nicht bloß jemand, der bereits einen landwirtschaftlichen oder forstwirtschaftlichen Betrieb persönlich bewirtschaftet, sondern auch jemand, der nach dem Erwerb einer landwirtschaftlichen oder forstwirtschaftlichen Liegenschaft einen solchen Betrieb persönlich bewirtschaften will und die weiteren Voraussetzungen nach § 1 Z 2 lit b aa und bb NöGVG erfüllt. 3. § 17 NöGVG enthält jedoch keine Sonderbestimmungen für die neuerliche Versteigerung einer landwirtschaftlichen oder forstwirtschaftlichen Liegenschaft, wenn die Grundverkehrsbehörde zuvor schon einmal aussprach, daß die Übertragung des Eigentums an den Meistbietenden diesem Gesetz widerspricht, und vom Exekutionsgericht danach der Zuschlag aufgehoben wurde. Die neuerliche Versteigerung ist vielmehr nach den insoweit durch das Niederösterreichische Grundverkehrsgesetz nicht modifizierten Bestimmungen der Exekutionsordnung durchzuführen. Diese sehen für den Fall der (neuerlichen) Versteigerung einer landwirtschaftlichen oder forstwirtschaftlichen Liegenschaft nicht vor, daß bestimmte Kauflustige vom Mitbieten ausgeschlossen werden, weil sie (noch) nicht Landwirte im Sinne des Niederösterreichischen Grundverkehrsgesetzes sind.« Einordnung: Quelle, nicht abgebildet: Grundverkehr nach dem NöGVG (Landesrecht, nicht modelliert); bestätigt, dass die neuerliche Versteigerung nach der EO durchzuführen ist (`entsprechend188`).
* § 188, OGH **RS0002898** (`ECLI:AT:OGH0002:1928:RS0002898`, 2Ob320/28; 1928-04-19): »Bei blosser Verschiebung des Versteigerungstermines sind keine neuen Gläubigeranmeldungen erforderlich.« Einordnung: Quelle, nicht abgebildet: bloße Verschiebung des Termins (nicht Gegenstand des § 188).
* § 189, OGH **RS0002904** (`ECLI:AT:OGH0002:1987:RS0002904`, 1Ob679/86; 1987-01-14): »Der Ersteher kann weder Willensmängel noch Verletzung über die Hälfte geltend machen.« Einordnung: Spannung ‚Willensmängel und Verkürzung‘ (Ergänzung, `anspruchNach189`, `anspruch189_beispiele`).
* § 189, OGH **RS0002805** (`ECLI:AT:OGH0002:1988:RS0002805`, 3Ob158/88 (3Ob159/88-3Ob162/88); 3Ob77/26h; 2026-06-23): »Auch bei erheblichen Verschlechterungen des Wertes der Liegenschaft vor dem Übergang der Gefahr hat der Ersteher nur die Möglichkeit, eine Aufhebung des Zuschlags zu begehren; er kann hingegen keine Minderung seines Meistbots verlangen.« Einordnung: Spannung ‚Verschlechterung vor dem Gefahrübergang‘ (Ergänzung, `anspruchNach189`); 2026 bestätigt (3Ob77/26h), lebende Rechtsprechung.
* § 189, OGH **RS0002902** (`ECLI:AT:OGH0002:1984:RS0002902`, 6Ob601/82; 1984-06-07): »Der normierte Gewährleistungsausschuß des § 189 Abs 2 EO berührt die auf Verschulden gegründeten Schadenersatzansprüche nicht.« Einordnung: Bestätigt: Abs 2 berührt den Schadenersatz aus Verschulden nicht (`anspruchNach189` gibt in beiden Sichten ‚nicht geregelt‘).
* § 189, OGH **RS0002772** (`ECLI:AT:OGH0002:1976:RS0002772`, 3Ob156/76; 3Ob158/88 (3Ob159/88-3Ob162/88); 3Ob77/26h; 2026-06-23): »Zum Anspruch des Erstehers aus einer zwischen Schätzung und Zuschlagserteilung eingetretenen Verschlechterung wegen Fehlens von Zubehörgegenständen (Vergütungsanspruch allenfalls aus § 156 Abs 1 EO, keinesfalls aber ableitbar aus den Bestimmungen der §§ 209 ff EO).« Einordnung: Quelle, nicht abgebildet: Vergütungsanspruch wegen fehlenden Zubehörs (§ 156 der früheren Gliederung, §§ 209 ff), nicht Gegenstand des § 189.
* § 189, OGH **RS0002841** (`ECLI:AT:OGH0002:1984:RS0002841`, 6Ob601/82; 8Ob25/97b; 1Ob79/00z; 9Ob56/11t; 2012-05-29): »Den im Liegenschaftszwangsversteigerungsverfahren gerichtlich bestellten Schätzungsgutachter trifft gegenüber dem späteren Ersteher in Ansehung der gutächtlichen Äußerung zur Schätzwertermittlung keine besondere Sorgfaltspflicht. Selbst auf Fahrlässigkeit beruhende Abweichungen des vom Sachverständigen im Liegenschaftszwangsversteigerungsverfahren ermittelten Schätzwertes von dem unter Beachtung der Schätzungsgrundsätze und dem Wissen und den Erfahrungen der Branchenkundigen zu erwartenden Näherungswert einschließlich einer Toleranzgrenze begründeten mangels Rechtswidrigkeitszusammenhanges keinen Schadenersatzanspruch des späteren Erstehers für Nachteile, die diesem im Vertrauen auf eine weitgehende Annäherung des Schätzwertes an den Verkehrswert der versteigerten Liegenschaft erwachsen sein mögen.« Einordnung: Quelle, nicht abgebildet: Haftung des Sachverständigen (Schadenersatzrecht).
* § 189, OGH **RS0002822** (`ECLI:AT:OGH0002:1984:RS0002822`, 6Ob601/82; 1984-06-07): »Trifft das Gericht als dem behördlichen Veräußerer im Liegenschaftszwangsversteigerungsverfahren gegenüber dem späteren Ersteher keine Rechtspflicht zur Festsetzung eines objektiv gerechtfertigten geringsten Gebotes, können auch diesbezüglich keine Sorgfaltspflichten des vom Gericht zur Schätzwertermittlung beigezogenen Sachverständigen gegenüber dem späteren Ersteher anerkannt werden. Anders dagegen ist die in erster Linie zur Information der Kauflustigen durch Angabe des Umfanges und der wesentlichen Eigenschaften des Veräußerungsgegenstandes bestimmte Beschreibung der zu versteigernden Liegenschaft zu beurteilen.« Einordnung: Quelle, nicht abgebildet: Haftung des Sachverständigen für die Beschreibung (Schadenersatzrecht).
* § 189, OGH **RS0002839** (`ECLI:AT:OGH0002:1984:RS0002839`, 6Ob601/82; 1984-06-07): »Ein im Liegenschaftszwangsversteigerungsverfahren zur Schätzung beigezogener Gutachter, dem aus der Aktenlage bekannt ist, daß die gemäß § 144 Abs 1 EO dem Vollstreckungsorgan obliegende Beschreibung durch den Befund im Schätzungsgutachten ersetzt werden soll, hat nicht nur seine gutächtliche Bewertung zu erläutern, sondern auch die für eine vollständige Beschreibung wesentlichen Umstände festzuhalten.« Einordnung: Quelle, nicht abgebildet: Pflichten des Sachverständigen nach § 144.
* § 189, OGH **RS0002847** (`ECLI:AT:OGH0002:1984:RS0002847`, 6Ob601/82; 1984-06-07): »Dem Ersteher ist lediglich ein schutzwürdiges Interesse an einer klaren Umschreibung der in das Austauschverhältnis zu setzenden gegenseitigen Leistungen in den Versteigerungsbedingungen zuzubilligen. Er hat keinen Anspruch auf einen Zuschlag zu einem objektiv gerechtfertigten Meistbot. Das Gesetz kennt ein geringes Gebot, aber kein höchstes Gebot. Der spätere Ersteher hat als Kauflustiger keinen Anspruch auf die in Zwangsversteigerung gezogene Liegenschaft, er hat nur einen im Verfahrensrecht begründeten Anspruch nicht ungünstiger behandelt zu werden als andere Kauflustige.« Einordnung: Quelle, nicht abgebildet: kein Anspruch auf ein objektiv gerechtfertigtes Meistbot; das Modell kennt keinen solchen Anspruch.
* früher § 158 (heute § 190), § 159 (heute § 191), OGH **RS0123598** (`ECLI:AT:OGH0002:2008:RS0123598`, 3Ob14/08t; 2008-05-08): »Der Ersteher kann auch vor vollständiger Erfüllung der Versteigerungsbedingungen den Antrag stellen, ihn zum einstweiligen Verwalter zu bestellen. Eine Säumnis mit dem Erlag des Meistbots steht aber der Bewilligung seines Antrags entgegen.« Einordnung: Spannung ‚säumiger Ersteher‘ (Ergänzung, `antragNach190`, `antrag190_wortlaut_und_rechtsprechung`); der erste Satz bestätigt, dass der Antrag vor der Erfüllung der Versteigerungsbedingungen zulässig ist.
* früher § 158 (heute § 190), § 159 (heute § 191), § 160 (heute § 192), OGH **RS0002895** (`ECLI:AT:OGH0002:1978:RS0002895`, 3Ob115/77; 5Ob117/98m; 1998-12-22): »Die einstweilige Verwaltung geht im Falle der Bestellung des Erstehers zum Verwalter mit dem Zeitpunkt der Erfüllung der Versteigerungsbedingungen - ohne Übergabeakt des Verpflichteten oder des Exekutionsgerichtes - von selbst in die Verwaltung kraft Eigentumsrechtes über und ist damit beendet (Ablehnung von ÖRZ 1956,92).« Einordnung: Spannung ‚Ende mit der Erfüllung‘ (Ergänzung, `endetNach191`, `endet191_beispiele`).
* früher § 158 (heute § 190), § 159 (heute § 191), OGH **RS0003039** (`ECLI:AT:OGH0002:1978:RS0003039`, 3Ob115/77; 1978-09-12): »Eine Beendigung der einstweiligen Verwaltung durch Richterspruch ist der Exekutionsordnung fremd. Die Beendigung der Verwaltung muß nicht ausgesprochen werden; sie tritt kraft Gesetzes ein.« Einordnung: Bestätigt: Das Ende nach Z 3 tritt kraft Gesetzes ein (`endet191` als Rechtsfolge `besteht`, kein Beschluss als Eingabe).
* früher § 158 (heute § 190), § 159 (heute § 191), § 160 (heute § 192), OGH **RS0002894** (`ECLI:AT:OGH0002:1978:RS0002894`, 3Ob115/77; 1978-09-12): »Eine Beendigung der einstweiligen Verwaltung durch Richterspruch ist der Exekutionsordnung fremd. Die Beendigung der Verwaltung muß nicht ausgesprochen werden; sie tritt kraft Gesetzes ein.« Einordnung: Wie RS0003039 (gleicher Wortlaut, anderer Rechtssatz).
* früher § 158 (heute § 190), OGH **RS0002393** (`ECLI:AT:OGH0002:1978:RS0002393`, 3Ob115/77; 1978-09-12): »Die Interessen und Rechte der betreibenden Gläubiger werden weder durch die Übergabe der Liegenschaft noch eine hiedurch herbeigeführte Beendigung der einstweiligen Verwaltung berührt, da zufolge Erfüllung der Versteigerungsbedingungen nur die Ersteherin Anspruch auf die Erträgnisse der einstweiligen Verwaltung hat.« Einordnung: Bestätigt: Nach der Erfüllung der Versteigerungsbedingungen gebühren die Erträgnisse dem Ersteher (`verwendung191`).
* früher § 158 (heute § 190), OGH **RS0002429** (`ECLI:AT:OGH0002:1978:RS0002429`, 3Ob115/77; 1978-09-12): »Hinsichtlich des Ausspruches, daß eine Rechnungslegung der Ersteherin entfällt, fehlt dem Verpflichteten das für die Rechtsmittelzulässigkeit erforderliche Rechtsschutzinteresse, da er zufolge Erfüllung der Versteigerungsbedingungen keinen Anspruch auf die Erträgnisse der einstweiligen Verwaltung hat.« Einordnung: Quelle, nicht abgebildet: Rechtsmittelinteresse des Verpflichteten; Folgerung wie RS0002393.
* früher § 158 (heute § 190), § 159 (heute § 191), OGH **RS0123599** (`ECLI:AT:OGH0002:2008:RS0123599`, 3Ob14/08t; 2008-05-08): »Ein Interesse der Gläubiger an einer einstweiligen Verwaltung durch eine andere Person als den Ersteher kann nur dann bestehen, wenn sie dem Ersteher misstrauen. Ein solches Misstrauen könnte sich etwa darauf gründen, dass der Ersteher von schlechter Bonität wäre und die Gefahr gesehen würde, dass er den Wert der Liegenschaft eigenmächtig verringern könne, was im Falle einer Wiederversteigerung nach § 154 EO zu einem Ausfall führen könnte.« Einordnung: Quelle für die Wertung ‚aus anderen wichtigen Gründen‘ (§ 191 Z 1) und ‚aus anderen erheblichen Gründen‘ (Z 5); Wertung, keine Regel.
* früher § 158 (heute § 190), OGH **RS0123597** (`ECLI:AT:OGH0002:2008:RS0123597`, 3Ob14/08t; 2008-05-08): »Der Erwerber einer Liegenschaft im Zwangsversteigerungsverfahren tritt mit dem Zuschlag in den Bestandvertrag ein und hat ab diesem Zeitpunkt auch alle Gestaltungsrechte. Sofern nicht eine vom Ersteher verschiedene Person zum einstweiligen Verwalter bestellt wird, ist der Ersteher ab Erteilung des Zuschlags zur Aufkündigung und zur Einbringung von Räumungsklagen berechtigt.« Einordnung: Quelle, nicht abgebildet: Bestandverträge und Gestaltungsrechte des Erstehers (§ 1121 ABGB).
* früher § 158 (heute § 190), § 159 (heute § 191), OGH **RS0002837** (`ECLI:AT:OGH0002:1987:RS0002837`, 3Ob71/87 (3Ob72/87); 5Ob303/98i; 3Ob14/08t; 2008-05-08): »Nach Wirksamwerden der einstweiligen Verwaltung iSd §§ 158 ff EO (spätestens ab der Zustellung des Verfügungsverbotes nach § 99 Abs 1 EO) kann der Verpflichtete keine auch für den Ersteher verbindlichen Bestandverträge mehr abschließen. Der Abschluss neuer Bestandverträge obliegt gem § 109 Abs 2 und 3 EO ausschließlich dem einstweiligen Verwalter.« Einordnung: Quelle, nicht abgebildet: Bestandverträge während der Verwaltung (über § 109 der Zwangsverwaltung, § 191 Satz 1).
* früher § 158 (heute § 190), OGH **RS0105477** (`ECLI:AT:OGH0002:1996:RS0105477`, 3Ob2196/96d; 1996-10-09): »Die grundverkehrsbehördliche Genehmigung des Zuschlages ist aufschiebende Bedingung für den resolutiv bedingten Eigentumserwerb des Erstehers. Wird vor der Genehmigung rechtskräftig eine einstweilige Verwaltung angeordnet, kommt dem Verpflichteten bei Anträgen auf Umbestellung des einstweiligen Verwalters und auf Erteilung von Weisungen an diesen Parteistellung zu.« Einordnung: Quelle, nicht abgebildet: Parteistellung des Verpflichteten bei der Verwaltung vor der grundverkehrsbehördlichen Genehmigung; § 191 Z 2 nennt ihn nicht (`einfluss191` gibt ‚nicht geregelt‘).
* früher § 158 (heute § 190), OGH **RS0120626** (`ECLI:AT:OGH0002:2006:RS0120626`, 1Ob151/05w; 2006-03-07): »Die Exekution auf einen Anspruch des Verpflichteten auf Herausgabe oder Leistung einer unbeweglichen Sache vollzieht sich in mehreren Etappen. … Das Gesetz regelt diese Verwaltung nicht, sodass auf die Tätigkeit dieses Verwalters die Vorschriften der §§ 158 ff EO über die vorläufige Verwaltung sinngemäß anzuwenden sind. …« Einordnung: Quelle, nicht abgebildet: sinngemäße Anwendung der Bestimmungen über die einstweilige Verwaltung (damals §§ 158 ff, heute §§ 190 ff) auf den Verwalter nach § 328 Abs 1; das Modul rechnet nur die einstweilige Verwaltung nach der Versteigerung.
* früher § 158 (heute § 190), OGH **RS0002887** (`ECLI:AT:OGH0002:1988:RS0002887`, 3Ob158/88 (3Ob159/88 - 3Ob162/88); 3Ob265/00t; 2001-02-26): »Bei Rechtsmitteln gegen die Einführung des einstweiligen Verwalters ist der Betrag des Meistbotes als Wert des Beschwerdegegenstandes anzusehen.« Einordnung: Quelle, nicht abgebildet: Wert des Beschwerdegegenstands.
* früher § 158 (heute § 190), OGH **RS0112554** (`ECLI:AT:OGH0002:1999:RS0112554`, 3Ob94/99s; 1999-08-25): »Die bewilligte Zwangsverwaltung ist gemäß § 161 Abs 1 EO bereits mit dem Tag, an dem der Zuschlag im Versteigerungstermin verkündet wurde, in eine (einstweilige) Verwaltung zugunsten des Erstehers übergegangen.« Einordnung: Quelle, nicht abgebildet: Übergang einer Zwangsverwaltung in die einstweilige Verwaltung nach dem früheren § 161.
* früher § 158 (heute § 190), OGH **RS0002899** (`ECLI:AT:OGH0002:1992:RS0002899`, 3Ob112/92 (3Ob113/92); 1992-11-25): »Wurde dem Ersteher keine einstweilige Verwaltung eingeräumt, konnte er einem Dritten, mit dem er einen Kaufvertrag abschloß, keinen Besitz übertragen.« Einordnung: Quelle, nicht abgebildet: Besitzübertragung ohne einstweilige Verwaltung.
* früher § 158 (heute § 190), OGH **RS0002714** (`ECLI:AT:OGH0002:1985:RS0002714`, 6Ob633/85; 8Ob1521/88; 3Ob134/88; 5Ob60/89; 1989-07-14): »Durch die Einleitung des Versteigerungsverfahrens tritt keine Beschlagnahme der Liegenschaft mit der Wirkung ein, daß der Verpflichtete in der Verwaltung der Liegenschaft beschränkt würde.« Einordnung: Quelle, nicht einschlägig: keine Beschlagnahme durch die Einleitung der Versteigerung.
* früher § 158 (heute § 190), OGH **RS0002892** (`ECLI:AT:OGH0002:1929:RS0002892`, 4Ob419/29; 3Ob71/87 (3Ob72/87); 1987-09-09): »Der nach § 158 EO bestellte einstweilige Verwalter einer versteigerten Liegenschaft ist an die bestehenden Miet- und Pachtverträge gebunden.« Einordnung: Quelle, nicht abgebildet: Bindung des Verwalters an Bestandverträge.
* früher § 158 (heute § 190), OGH **RS0002891** (`ECLI:AT:OGH0002:1985:RS0002891`, 6Ob633/85; 1985-10-03): »Der Mieter einer versteigerten Liegenschaft hat den Bestandzins an den bestellten einstweiligen Verwalter (hier der Ersteher selbst) abzuführen.« Einordnung: Quelle, nicht abgebildet: Zahlung des Bestandzinses an den Verwalter.
* früher § 158 (heute § 190), OGH **RS0002889** (`ECLI:AT:OGH0002:1985:RS0002889`, 6Ob633/85; 1985-10-03): »Die einstweilige Verwaltung benimmt zwar dem Verpflichteten die Verwaltung der Liegenschaft, sie kann aber den Rechten des Fruchtnießers keinen Abbruch tun.« Einordnung: Quelle, nicht abgebildet: Rechte des Fruchtnießers.
* früher § 159 (heute § 191), OGH **RS0002782** (`ECLI:AT:OGH0002:1967:RS0002782`, 6Ob259/67; 5Ob57/91; 5Ob117/98m; 5Ob95/09w; 5Ob81/10p; 1Ob222/13y; 2014-02-27): »Durch die Zuschlagserteilung verliert der Liegenschaftseigentümer sein Eigentum; er kann daher nur noch gemäß den §§ 213, 230 EO vorgehen, aber keine Hypothekenlöschung mehr begehren und hat auch kein Verfügungsrecht nach § 469 ABGB, letzteres steht zumindest hinsichtlich der in Anrechnung auf das Meistbot übernommenen Hypotheken dem Ersteher zu. In der Zeit zwischen Erteilung des Zuschlages und Verbücherung des Eigentumsrechtes handelt diesbezüglich im Interesse der Liegenschaft erforderlichenfalls ein einstweiliger Verwalter.« Einordnung: Quelle, nicht abgebildet: Rechtsstellung des Verpflichteten nach dem Zuschlag.
* früher § 159 (heute § 191), OGH **RS0002602** (`ECLI:AT:OGH0002:1987:RS0002602`, 3Ob152/87; 3Ob177/00a; 2001-03-21): »Zu den in erster Linie vorzugsweise aus dem Meistbot zu befriedigenden Ansprüchen gehören die Kosten der Verwaltung, Erhaltung und notwendigen Verbesserung der Liegenschaft und die zur Bestreitung dieser Auslagen geleisteten Vorschüsse während der Zeit, in der die Verwaltung zugunsten der Verteilungsmasse (§ 159 Z 4 EO) geführt wird.« Einordnung: Quelle, nicht abgebildet: Vorzugsweise Befriedigung aus dem Meistbot (Verteilung, nicht die Berichtigung aus den Erträgnissen nach Z 4).
* früher § 159 (heute § 191), OGH **RS0002878** (`ECLI:AT:OGH0002:1984:RS0002878`, 3Ob139/83 (3Ob140/83); 1984-01-25): »Aus den Bestimmungen der §§ 157 Abs 2, 159 Z 4 EO kann nicht abgeleitet werden, daß die Liegenschaft selbst nicht mehr dem Vermögen des Verpflichteten zugerechnet werden kann, sondern sozusagen in das Eigentum der dann als selbständiges Rechtssubjekt zu denkenden Verteilungsmasse übergegangen wäre.« Einordnung: Quelle, nicht abgebildet: Die Verteilungsmasse ist kein Rechtssubjekt.
* früher § 159 (heute § 191), OGH **RS0002901** (`ECLI:AT:OGH0002:1978:RS0002901`, 5Ob506/78; 1978-01-24): »Für einen Anspruch auf Abrechnung zwischen dem Ersteher einer Liegenschaft und den von ihm mit deren Bewirtschaftung auf seine Rechnung vertraglich vertrauten Personen ist jedenfalls der Rechtsweg zulässig.« Einordnung: Quelle, nicht abgebildet: Rechtsweg bei der Abrechnung mit Dritten.
* früher § 159 (heute § 191), OGH **RS0002538** (`ECLI:AT:OGH0002:1932:RS0002538`, 2Ob737/32; 1932-07-20): »Dem Ersteher, der bei der Tagsatzung zur Prüfung der Verwaltungsrechnung zwar erschien, aber gegen die Rechnung keine Einwendung erhob, steht kein Rekursrecht gegen den Beschluß zu, womit die Rechnung genehmigt wurde.« Einordnung: Quelle, nicht abgebildet: Rekursrecht gegen die Genehmigung der Verwaltungsrechnung.

## Spannungen

### Kein sofortiger Zuschlag an den nächsthöheren Bieter
**Art:** Ergänzung

**Wortlaut:** § 188 Abs 2 EO: „Ist eine neuerliche Versteigerung zulässig, so ist von Amts wegen oder auf Antrag des betreibenden Gläubigers nach Eintritt der Rechtskraft der Zuschlagsversagung neuerlich ein Versteigerungstermin anzuberaumen.“

**Rechtsprechung:** OGH RS0003143, 3Ob144/82, 1983-06-15 (zur gleich lautenden früheren Fassung): »Ein neuerlicher Zuschlag kann vielmehr nach dem Ergebnis des Versteigerungstermines nur auf Grund eines neuen Termins erteilt werden.«

**Modell:** `folgeNach188` gibt nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung im Wiederversteigerungsverfahren `ausgeschlossen` (`folge188_wortlaut_und_rechtsprechung`; Einzelentscheidung von 1983, der Rechtssatz ist auf die Wiederversteigerung beschränkt).

### Weder Willensmängel noch Verkürzung über die Hälfte
**Art:** Ergänzung

**Wortlaut:** § 189 Abs 2 EO: „Der Ersteher kann wegen Unrichtigkeit der Angaben, die im Versteigerungsedikt oder in den vor der Versteigerung mitgeteilten Akten über die versteigerte Liegenschaft oder über deren Zubehör enthalten waren, keinen Anspruch auf Gewährleistung erheben.“

**Rechtsprechung:** OGH RS0002904, 1Ob679/86, 1987-01-14: »Der Ersteher kann weder Willensmängel noch Verletzung über die Hälfte geltend machen.«

**Modell:** `anspruchNach189` gibt für Willensmangel und Verkürzung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen` (`anspruch189_beispiele`).

### Verschlechterung vor dem Gefahrübergang: nur Aufhebung, keine Minderung
**Art:** Ergänzung

**Wortlaut:** § 189 Abs 2 EO (wie oben); eine Verschlechterung nach der Schätzung ist keine ‚Unrichtigkeit der Angaben‘.

**Rechtsprechung:** OGH RS0002805, 3Ob158/88, zuletzt 3Ob77/26h, 2026-06-23: »Auch bei erheblichen Verschlechterungen des Wertes der Liegenschaft vor dem Übergang der Gefahr hat der Ersteher nur die Möglichkeit, eine Aufhebung des Zuschlags zu begehren; er kann hingegen keine Minderung seines Meistbots verlangen.«

**Modell:** `anspruchNach189` gibt nach der Rechtsprechung für die Aufhebung `besteht` (Befugnis), für die Minderung `ausgeschlossen`; nach dem Wortlaut beides ‚nicht geregelt‘ (`anspruch189_beispiele`). Das Verfahren dieser Aufhebung bildet das Modul nicht ab (§ 187a betrifft die Aufhebung auf Antrag des Verpflichteten).

### Der säumige Ersteher kann die einstweilige Verwaltung nicht beantragen
**Art:** Ergänzung

**Wortlaut:** § 190 Abs 1 EO: „… können der betreibende Gläubiger, jeder auf der Liegenschaft pfandrechtlich sichergestellte Gläubiger sowie der Ersteher, wenn er mit dem Erlag des Meistbotes nicht säumig ist, beim Exekutionsgericht den Antrag auf Anordnung einer einstweiligen Verwaltung der versteigerten Liegenschaft stellen.“

**Rechtsprechung:** OGH RS0123598, 3Ob14/08t, 2008-05-08 (zum gleich lautenden früheren § 158): »Eine Säumnis mit dem Erlag des Meistbots steht aber der Bewilligung seines Antrags entgegen.«

**Modell:** `antragNach190` gibt für den säumigen Ersteher nach dem Wortlaut ‚nicht geregelt‘ (der Text nennt ihn nur nicht, kein ‚nur‘), nach der Rechtsprechung `ausgeschlossen` (`antrag190_wortlaut_und_rechtsprechung`).

### Ende der Verwaltung mit der Erfüllung der Versteigerungsbedingungen
**Art:** Ergänzung

**Wortlaut:** § 191 Z 3 EO: „die Verwaltung endet mit rechtskräftiger Einstellung des Versteigerungsverfahrens oder mit Übergabe der Liegenschaft an den Ersteher (§ 207 Abs. 2)“

**Rechtsprechung:** OGH RS0002895, 3Ob115/77, 5Ob117/98m, 1998-12-22 (zum gleich lautenden früheren § 159): »Die einstweilige Verwaltung geht im Falle der Bestellung des Erstehers zum Verwalter mit dem Zeitpunkt der Erfüllung der Versteigerungsbedingungen - ohne Übergabeakt des Verpflichteten oder des Exekutionsgerichtes - von selbst in die Verwaltung kraft Eigentumsrechtes über und ist damit beendet (Ablehnung von ÖRZ 1956,92).«

**Modell:** `endetNach191` gibt für die Erfüllung bei Ersteher als Verwalter nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht` (`endet191_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der zwei Jahre (§ 188 Abs 4 Satz 1):** ‚binnen zwei Jahren‘ nennt keinen Beginn; das Modell rechnet ab dem Versteigerungstermin, in dem weniger geboten wurde (Annahme), mit `Datum.plusJahre`; ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (Verfahrensfrist; `fristEnde188`, `weitererTermin188_feiertag`).
* **Nach Ablauf der zwei Jahre (§ 188 Abs 4 Satz 1):** ‚binnen‘ ohne ‚nur‘ oder ‚bei sonstigem Ausschluss‘; ob ein späterer Antrag ausgeschlossen ist, sagt der Satz nicht (`weitererTermin188` gibt ‚nicht geregelt‘).
* **Gesetzlich vorgeschriebener Betrag (§ 188 Abs 4 Satz 3):** Den herabgesetzten Betrag rechnet das Modell nicht; es prüft nur, ob die Herabsetzung beantragt werden kann (`herabsetzung188_gdw`).
* **Erneuerung und Zulässigkeit (§ 188 Abs 2 und 3):** ‚zulässig‘ und ‚erneuert werden kann‘ als eine Wertung; das Modell lässt beide Absätze nie zugleich eintreten (`folge188_nie_beide`).
* **Einstellung nach § 188 Abs 3 und § 148 Z 2:** Die halbjährige Sperre des § 148 Z 2 knüpft an das Abstehen des Gläubigers, nicht an die Einstellung nach § 188 Abs 3; das Modell verknüpft § 188 Abs 3 nur mit § 150 (`fortsetzungNach188`).
* **‚Ab Zuschlagserteilung‘ (§ 190 Abs 1):** Vor dem Zuschlag sagt § 190 nichts (kein ‚erst‘); nach der Übergabe ‚nur solange‘: `ausgeschlossen` (`antrag190_nach_uebergabe`).
* **Abweichung oder daneben (§ 191 Z 1):** Ob die Anforderungen an den Zwangsverwalter über Satz 1 neben Z 1 gelten, sagt der Text nicht: Lesart (`Lesart191`, `ernennung191_beispiele`).
* **‚früher‘ (§ 191 Z 4):** Bezugspunkt ist der Erlag des gesamten Meistbots; am selben Tag ist die Reihenfolge offen (`verwendung191`).
* **Grundverkehr und Fortdauer (§ 192 Satz 3):** Satz 3 regelt nur die Abnahme; die Fortdauer folgt Satz 1. Satz 3 geht als besondere Regel Satz 2 vor (`abnahme192_beispiele`).

## Befunde

Das Modul `Verwaltung188` bildet §§ 188 bis 192 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 188 Abs 1 nach § 180 (`sicherheit188_nach_verwahrung180`, `sicherheit188_wie_verbot180`):** Für alle Vadien: Mit der rechtskräftigen Versagung endet die Verwahrung nach § 180 Abs 2, das erlegte Vadium ist zurückzugeben; Aufhebung des Verbots und Löschung der Anmerkung genau dort, wo § 180 Abs 3 Satz 1 das Verbot anordnet (beim Anteil `offen`).
* **§ 188 Abs 3 mit § 150 (`fortsetzung188_beispiele`):** Nach der bestimmenden Lesart des § 150 ist zugunsten der übrigen Gläubiger fortzusetzen, nach der verweisenden nur, wenn der Grund nicht gegen alle wirkt.
* **§ 188 Abs 4, Feiertag (`weitererTermin188_feiertag`, `weitererTermin188_am_tag`):** Termin am 6. 5. 2025, die zwei Jahre enden am Feiertag 6. 5. 2027 (Christi Himmelfahrt), verschoben auf den 7. 5. Für alle Kalender und Termine ab 2000 ist ein Antrag am Tag des Termins rechtzeitig.
* **§ 188 Abs 4 Satz 3 und § 85 (`herabsetzung188_grenze`):** Ein erstes geringstes Gebot von genau dem halben Schätzwert ist nicht ‚höher‘; dieselbe Grenze wie das geringste Gebot des § 85 Abs 2 (`Versteigerung84a.geringstesHoechstens85`).
* **§ 190 Abs 2 (`antrag190_vorbehalten_wie_erteilt`):** Für alle Eingaben steht der Zuschlag unter Vorbehalt dem erteilten gleich.
* **§ 191 Z 2 (`einfluss191_wie_betreibender`, `einfluss191_beispiele`):** Antragsteller und nicht säumiger Ersteher, der nicht Verwalter ist, haben für alle Ausgänge dieselbe Einflussnahme wie der betreibende Gläubiger; die Frist für den Enthebungsantrag nach § 80c (24. 11. 2026, Feiertag 8. 12., verschoben auf den 9. 12.).
* **§ 191 Z 3 und § 130 (`auftrag191_wie_130`):** Für alle Anweisungen dieselben Aufträge wie nach der Einstellung der Zwangsverwaltung; bei Übergabe an den Ersteher als Verwalter ‚nicht geregelt‘.
* **§ 191 Z 4 und § 120 (`berichtigung191_teil_von_120`, `berichtigung191_enger_als_120`):** Für alle Posten: Was nach Z 4 zu berichtigen ist, ist auch nach § 120 unmittelbar zu berichtigen; umgekehrt nicht: Rückstände vor der Anordnung und die Erhaltung (§ 120 Abs 2 Z 4) berichtigt die einstweilige Verwaltung nicht (‚nur‘).
* **§ 191 Z 4 (`verwendung191_nie_beide`):** Für alle Tage fallen die Erträgnisse nie zugleich dem Ersteher und der Verteilungsmasse zu.
* **§ 191 Z 5 neben § 80c:** Z 5 gibt eine Befugnis (‚kann‘), § 80c Abs 2 eine Pflicht zur Enthebung aus wichtigen Gründen; Z 5 erweitert die Gründe (Säumnis, ‚notwendig oder zweckmäßig‘). Das Modell rechnet Z 5 eigenständig (`andererVerwalter191`).
* **§ 192 Satz 4 und § 191 Z 1 (`neuerErsteher192_wie_191`):** Für alle Eingaben gelten auf Antrag dieselben Voraussetzungen.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚nur solange‘ und ‚nur die Kosten … soweit‘ = außerhalb `ausgeschlossen`; ‚keinen Anspruch‘ und ‚können nicht … angefochten werden‘ = `ausgeschlossen`; ‚erst dann‘ = vorher `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Rechtskraft, Übergabe, Säumnis, Antrag, Gleichzeitigkeit, Wiederversteigerung, Grundverkehr, Ersteher als Verwalter, Aufgeforderte nach § 110 und Wegfall des Zuschlags sind Tatsachen; Erneuerbarkeit, Bedenken, andere Gründe, Abweichung bei entsprechender Anwendung und die Wertungen der Zwangsverwaltung sind Wertungen. Antrag ‚oder von Amts wegen‘ ist unerheblich und keine Eingabe.
* Tage als `KalenderTag`. Fristberechnung: zwei Jahre ab dem Termin mit `Datum.plusJahre`, Verschiebung nach § 126 Abs 2 ZPO; die Frist des § 80c über `Verwalter79.antrag80c`.
* Unmögliche Eingaben ergeben `none`: mehr erlassen als das Vadium (`sicherheit188`), ein unmöglicher Termin, fallende Gebote, geringstes Gebot null oder ein Antrag vor dem Termin (`weitererTermin188`), Schätzwert oder geringstes Gebot null (`herabsetzung188`), Übergabe vor dem Zuschlag (`antragNach190`), Ende der Verwaltung vor dem Beginn (`berichtigung191`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Verwaltung188`, in drei Läufen über alle Definitionen außer den Beispieldaten (`vadium188`, `termin188`, `posten191`): 155 Mutanten, 114 gültig, 101 getötet, 13 überlebt, 41 ungültig (Typfehler im Mutanten, etwa `Option`-Ersetzungen; kein paralleler Build). Danach neue Fälle in `ernennung191_beispiele` (Kenntnisse offen, mit und ohne Bedenken), `berichtigung191_beispiele` (fällig am ersten und am letzten Tag) und `verwendung191_beispiele` (Ersteher am selben Tag); Nachlauf `--def berichtigung191 --def verwendung191 --def ernennungNach191`: 27 Mutanten, 15 gültig, 14 getötet, 1 überlebt, 12 ungültig. Die verbleibenden neun Überlebenden sind gleichwertig:

* `anspruch189`, `antrag190` und `endet191` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `ernennungNach191` und `andererVerwalter191` mit vertauschten Argumenten von `Wertung.oder`: symmetrisch.
* `folge188` mit verneinter Wiederversteigerung in der Wortlaut-Sicht und `fortsetzungNach188` mit Wiederversteigerung `true`: der Wortlaut und die Einstellung lesen die Wiederversteigerung nicht.
* `endet191` mit verneintem Ersteher als Verwalter in der Wortlaut-Sicht: der Wortlaut liest ihn nicht.
* `einvernehmung191` mit anderer Wertung für ‚wichtig‘: `Zwangsverwalter106.einvernehmung112` liest sie beim betreibenden Gläubiger nicht.

## Nicht modelliert

Alle Stellen der §§ 188 bis 192 sind mit `@key` abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 188, 189, 190, 191, 192 EO, OGH RS0003143, RS0002904, RS0002805, RS0123598, RS0002895 | `sicherheit188_nach_verwahrung180`, `folge188_wortlaut_und_rechtsprechung`, `weitererTermin188_feiertag`, `anspruch189_beispiele`, `antrag190_wortlaut_und_rechtsprechung`, `auftrag191_wie_130`, `berichtigung191_teil_von_120`, `neuerErsteher192_wie_191`

namespace AustrianLawLean.EO.Verwaltung188

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97 Einleitung97)
open AustrianLawLean.EO.Versteigerung133 (liegenschaft238)
open AustrianLawLean.EO.Ertraege113 (Posten120 Auslage120)
open AustrianLawLean.EO.Verwalter79 (Person80)
open AustrianLawLean.EO.Zwangsverwalter106 (Unternehmen106 Eignung106)
open AustrianLawLean.EO.Bestellung99 (Anweisung130)
open AustrianLawLean.EO.Termin177 (Termin177 Vadium180 steigend177 meistbot177)

/-! ## Sicherheit des Meistbietenden nach der Versagung (§ 188 Abs 1) -/

/-- Was nach der rechtskräftigen Versagung des Zuschlags mit der Sicherheit des Meistbietenden zu geschehen hat (§ 188 Abs 1). -/
inductive Massnahme188 where
  /-- Die vom Meistbietenden geleistete Sicherheit ist zurückzugeben. -/
  | rueckgabe
  /-- Das im Fall des § 180 Abs 3 gegen den Meistbietenden erlassene Verbot ist aufzuheben. -/
  | aufhebungVerbot
  /-- Die bücherliche Anmerkung dieses Verbots ist zu löschen. -/
  | loeschungAnmerkung
  deriving DecidableEq, Repr

/-- **§ 188 Abs 1:** Hat das Gericht die Maßnahme zu treffen? ‚Nach Rechtskraft des den Zuschlag versagenden Beschlusses‘ (Tatsache) beim Vadium des Meistbietenden (`Termin177.Vadium180`): die geleistete Sicherheit zurückzugeben, wenn eine erlegt ist (`besteht`); ‚im Fall des § 180 Abs. 3‘ das Verbot aufzuheben und dessen bücherliche Anmerkung zu löschen, so wie § 180 Abs 3 Satz 1 das Verbot anordnet (`Termin177.verbot180` mit dem erlassenen Betrag: über null Cent `besteht`, beim Anteil, beim Superädifikat und beim Baurecht über § 238 `offen`; ohne Erlass ‚nicht geregelt‘). Wurde die Sicherheit nur zum Teil erlassen, treffen beide Fälle zu. ‚auf dessen Antrag oder von Amts wegen‘: Der Antrag ist unerheblich und daher keine Eingabe. Vor der Rechtskraft sagt Abs 1 nichts (kein ‚erst‘; die Verwahrung bis dahin regelt § 180 Abs 2, `Termin177.verwahrung180`). Mehr erlassen als das Vadium (`Termin177.erlagGenuegt180`): unmöglich, `none`.
    * @key p188/abs1 -/
def sicherheit188 (rechtskraeftigVersagt : Bool) (g : Gegenstand97) (v : Vadium180) (m : Massnahme188) : Option Ausgang :=
  match Termin177.erlagGenuegt180 v with
  | none => none
  | some _ =>
    if !rechtskraeftigVersagt then some .nichtGeregelt
    else match m with
      | .rueckgabe => some (if v.erlegt.isSome then .besteht else .nichtGeregelt)
      | .aufhebungVerbot => some (Termin177.verbot180 g v.erlassen)
      | .loeschungAnmerkung => some (Termin177.verbot180 g v.erlassen)

/-! ## Neuer Termin oder Einstellung (§ 188 Abs 2 und 3) -/

/-- Eine Folge der rechtskräftigen Versagung des Zuschlags (§ 188 Abs 2 und 3, OGH RS0003143). -/
inductive Folge188 where
  /-- Neuerlich einen Versteigerungstermin anzuberaumen (Abs 2). -/
  | neuerTermin
  /-- Das Versteigerungsverfahren einzustellen (Abs 3). -/
  | einstellung
  /-- Sofort dem Bieter mit dem nächsthöheren Anbot den Zuschlag zu erteilen (OGH RS0003143). -/
  | zuschlagAnNaechsten
  deriving DecidableEq, Repr

/-- **§ 188 Abs 2 und 3 (je Sicht):** Tritt die Folge ein? Ob die Versteigerung erneuert werden kann (‚Ist eine neuerliche Versteigerung zulässig‘, ‚Kann die Versteigerung … nicht erneuert werden‘; eine Wertung für beide Absätze) ist eine Wertung; die Rechtskraft der Versagung eine Tatsache. Abs 2: ist sie zulässig, ‚nach Eintritt der Rechtskraft der Zuschlagsversagung‘ neuer Termin (`besteht`), ‚von Amts wegen oder auf Antrag des betreibenden Gläubigers‘ (der Antrag ist unerheblich). Abs 3: kann sie nicht erneuert werden, ‚nach rechtskräftiger Versagung‘ einzustellen (`besteht`). Vor der Rechtskraft sagen beide Absätze nichts. Den sofortigen Zuschlag an den nächsthöheren Bieter nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** ist er ausgeschlossen, wenn der Zuschlag im Wiederversteigerungsverfahren aufgehoben wurde (OGH RS0003143; Tatsache, ob es eine Wiederversteigerung ist; für andere Versteigerungen sagt der Rechtssatz nichts).
    * @key p188/abs2
    * @key p188/abs3 -/
def folgeNach188 (s : Sicht5b) (rechtskraeftigVersagt wiederversteigerung : Bool) (erneuerbar : Wertung) : Folge188 → Ausgang
  | .neuerTermin => if rechtskraeftigVersagt then folgeWenn erneuerbar else .nichtGeregelt
  | .einstellung => if rechtskraeftigVersagt then folgeWenn (Wertung.nicht erneuerbar) else .nichtGeregelt
  | .zuschlagAnNaechsten => if s = .rechtsprechung && wiederversteigerung then .ausgeschlossen else .nichtGeregelt

/-- **§ 188 Abs 2 und 3 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p188/abs2
    * @key p188/abs3 -/
def folge188 (rechtskraeftigVersagt wiederversteigerung : Bool) (erneuerbar : Wertung) (f : Folge188) : Ausgang :=
  beide5b (folgeNach188 .wortlaut rechtskraeftigVersagt wiederversteigerung erneuerbar f)
    (folgeNach188 .rechtsprechung rechtskraeftigVersagt wiederversteigerung erneuerbar f)

/-- **§ 188 Abs 3 mit § 150 (je Lesart und Sicht):** Ist das Versteigerungsverfahren nach der Einstellung nach § 188 Abs 3 zugunsten der übrigen betreibenden Gläubiger fortzusetzen? § 150 nennt § 188 in der Klammer (`Einstellung148.Grund150`): gerechnet über `Einstellung148.fortsetzungNach150` mit dem Grund ‚§ 188‘ beim einzelnen Gläubiger, wenn nach `folgeNach188` einzustellen ist; ist die Einstellung `offen`, `offen` (außer § 150 sagt ohnehin nichts); sonst sagt § 150 dazu nichts.
    * @key p188/abs3 -/
def fortsetzungNach188 (l : Einstellung148.Lesart150) (s : Sicht5b) (rechtskraeftigVersagt : Bool) (erneuerbar wirktGegenAlle : Wertung)
    (uebrige : Bool) : Ausgang :=
  let f := Einstellung148.fortsetzungNach150 l s .glaeubiger .p188 wirktGegenAlle uebrige
  match folgeNach188 s rechtskraeftigVersagt false erneuerbar .einstellung with
  | .besteht => f
  | .offen => if f = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- **§ 188 Abs 3 mit § 150 (beide Lesarten und Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p188/abs3 -/
def fortsetzung188 (rechtskraeftigVersagt : Bool) (erneuerbar wirktGegenAlle : Wertung) (uebrige : Bool) : Ausgang :=
  beide5b
    (beide5b (fortsetzungNach188 .klammerBestimmt .wortlaut rechtskraeftigVersagt erneuerbar wirktGegenAlle uebrige)
      (fortsetzungNach188 .klammerBestimmt .rechtsprechung rechtskraeftigVersagt erneuerbar wirktGegenAlle uebrige))
    (beide5b (fortsetzungNach188 .klammerVerweist .wortlaut rechtskraeftigVersagt erneuerbar wirktGegenAlle uebrige)
      (fortsetzungNach188 .klammerVerweist .rechtsprechung rechtskraeftigVersagt erneuerbar wirktGegenAlle uebrige))

/-! ## Weiterer Termin, wenn das geringste Gebot nicht erreicht wird (§ 188 Abs 4) -/

/-- **§ 188 Abs 4 Satz 1 (Fristende):** ‚binnen zwei Jahren‘ ab dem Versteigerungstermin (`Datum.plusJahre`, gleicher Tag zwei Jahre später, beim 29. Februar das Monatsende); ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (Antrag an das Gericht, Verfahrensfrist, `Fristart78.ende78`).
    * @key p188/abs4/satz1 -/
def fristEnde188 (k : Fristkalender) (termin : KalenderTag) : Ende :=
  Fristart78.ende78 .verfahren k (Datum.plusJahre termin.val 2).toTag

/-- **§ 188 Abs 4 Satz 1:** Ist auf den Antrag ein weiterer Versteigerungstermin anzuberaumen? Wird im Versteigerungstermin (`Termin177.Termin177`) ‚weniger geboten, als das geringste Gebot beträgt‘ (die Bietgebote in Cent, in der Reihenfolge ihrer Abgabe; das Meistbot nach `Termin177.meistbot177` unter dem geringsten Gebot in Cent; ohne jedes Gebot ist weniger geboten), ist auf einen ‚binnen zwei Jahren zu stellenden Antrag‘ ein weiterer Termin anzuberaumen: Antrag bis zum Fristende (`fristEnde188`) `besteht`, danach sagt Satz 1 nichts (‚binnen‘ ohne ‚nur‘; ob der Antrag danach ausgeschlossen ist, sagt der Satz nicht). Wird das geringste Gebot erreicht, sagt Abs 4 nichts. Unmöglich (`none`): ein Termin, der nicht möglich ist (`Termin177.Termin177.moeglich`), eine ungültige Folge von Geboten (`Termin177.steigend177`), ein geringstes Gebot null oder ein Antrag vor dem Termin.
    * @key p188/abs4/satz1 -/
def weitererTermin188 (k : Fristkalender) (t : Termin177) (gebote : List Nat) (geringstesGebot : Nat) (antrag : KalenderTag) :
    Option Ausgang :=
  if !t.moeglich || !steigend177 gebote || geringstesGebot = 0 || antrag.val.toTag < t.tag.val.toTag then none
  else
    let weniger : Bool := match meistbot177 gebote with
      | some h => decide (h < geringstesGebot)
      | none => true
    if !weniger then some .nichtGeregelt
    else some (folgeWenn ((fristEnde188 k t.tag).rechtzeitig antrag.val.toTag))

/-- **§ 188 Abs 4 Satz 2 (Verweisfunktion):** Die neuerliche Versteigerung ist ‚unter entsprechender Anwendung der für die erste Versteigerung geltenden Vorschriften durchzuführen‘. Eingabe ist der Ausgang einer Vorschrift für die erste Versteigerung; ob die Eigenart der neuerlichen Versteigerung eine Abweichung gebietet, ist eine Wertung: ohne Abweichung der Ausgang selbst, mit Abweichung sagt Satz 2 nichts, offen `offen` (außer die Vorschrift sagt ohnehin nichts).
    * @key p188/abs4/satz2 -/
def entsprechend188 (abweichungGeboten : Wertung) (fuerErste : Ausgang) : Ausgang :=
  match abweichungGeboten with
  | .nein => fuerErste
  | .ja => .nichtGeregelt
  | .offen => if fuerErste = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 188 Abs 4 Satz 3:** Kann mit dem Antrag nach Satz 1 beantragt werden, dass das geringste Gebot herabgesetzt wird? ‚Lag der ersten Versteigerung ein höheres geringstes Gebot als der halbe Schätzwert zugrunde‘ (geringstes Gebot und Schätzwert in Cent; verglichen ohne Rundung: der Schätzwert ist kleiner als das Doppelte des geringsten Gebots) und wird es ‚gleichzeitig‘ mit dem Antrag nach Satz 1 beantragt (Tatsache): Befugnis (`besteht`); sonst sagt Satz 3 nichts. Den ‚gesetzlich vorgeschriebenen Betrag‘ rechnet das Modell nicht (siehe Kopf). Ein Schätzwert oder ein geringstes Gebot null ist unmöglich: `none`.
    * @key p188/abs4/satz3 -/
def herabsetzung188 (erstes schaetzwert : Nat) (gleichzeitig : Bool) : Option Ausgang :=
  if schaetzwert = 0 || erstes = 0 then none
  else if gleichzeitig && decide (schaetzwert < 2 * erstes) then some .besteht
  else some .nichtGeregelt

/-! ## Rechtsfolgen der Zuschlagserteilung (§ 189) -/

/-- **§ 189 Abs 1:** Können die durch rechtskräftige Erteilung des Zuschlags erworbenen Rechte des Erstehers angefochten werden? Nicht deshalb, ‚weil der Exekutionstitel, auf welchem die Bewilligung der Zwangsversteigerung beruht, aufgehoben worden ist oder nachträglich aufgehoben wird‘ (Tatsache, beide Zeitpunkte): `ausgeschlossen`, wenn der Zuschlag rechtskräftig ist (Tatsache); vor der Rechtskraft und aus anderen Gründen sagt Abs 1 nichts.
    * @key p189/abs1 -/
def anfechtung189 (rechtskraeftig titelAufgehoben : Bool) : Ausgang :=
  if rechtskraeftig && titelAufgehoben then .ausgeschlossen else .nichtGeregelt

/-- Ein Anspruch, den der Ersteher erheben könnte (§ 189 Abs 2, OGH RS0002902, RS0002904, RS0002805). -/
inductive Anspruch189 where
  /-- Gewährleistung; das Feld sagt, ob sie auf die ‚Unrichtigkeit der Angaben, die im Versteigerungsedikt oder in den vor der Versteigerung mitgeteilten Akten über die versteigerte Liegenschaft oder über deren Zubehör enthalten waren‘, gestützt wird. -/
  | gewaehrleistung (unrichtigeAngaben : Bool)
  /-- Schadenersatz aus Verschulden (OGH RS0002902). -/
  | schadenersatz
  /-- Anfechtung wegen eines Willensmangels (OGH RS0002904). -/
  | willensmangel
  /-- Anfechtung wegen Verkürzung über die Hälfte (OGH RS0002904). -/
  | verkuerzung
  /-- Minderung des Meistbots wegen einer Verschlechterung der Liegenschaft vor dem Übergang der Gefahr (OGH RS0002805). -/
  | minderung
  /-- Das Begehren, den Zuschlag wegen einer solchen Verschlechterung aufzuheben (OGH RS0002805). -/
  | aufhebung
  deriving DecidableEq, Repr

/-- **§ 189 Abs 2 (je Sicht):** Kann der Ersteher den Anspruch erheben? Gewährleistung wegen Unrichtigkeit der Angaben: ‚keinen Anspruch‘ (`ausgeschlossen`); auf anderes gestützt sagt Abs 2 nichts. Schadenersatz aus Verschulden: Abs 2 ‚berührt‘ ihn nicht (OGH RS0002902; ‚nicht geregelt‘ in beiden Sichten). Willensmangel und Verkürzung über die Hälfte nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** kann der Ersteher sie nicht geltend machen (OGH RS0002904: `ausgeschlossen`). Bei erheblicher Verschlechterung vor dem Übergang der Gefahr sagt der **Wortlaut** nichts (keine Unrichtigkeit der Angaben); nach der **Rechtsprechung** hat der Ersteher ‚nur die Möglichkeit, eine Aufhebung des Zuschlags zu begehren‘ (Befugnis `besteht`) und kann ‚keine Minderung seines Meistbots verlangen‘ (OGH RS0002805: `ausgeschlossen`). § 189 Abs 2 nennt die ‚versteigerte Liegenschaft‘: beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`).
    * @key p189/abs2 -/
def anspruchNach189 (s : Sicht5b) (g : Gegenstand97) (a : Anspruch189) : Ausgang :=
  liegenschaft238 g (match a, s with
    | .gewaehrleistung true, _ => .ausgeschlossen
    | .gewaehrleistung false, _ => .nichtGeregelt
    | .schadenersatz, _ => .nichtGeregelt
    | .aufhebung, .rechtsprechung => .besteht
    | _, .rechtsprechung => .ausgeschlossen
    | _, .wortlaut => .nichtGeregelt)

/-- **§ 189 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p189/abs2 -/
def anspruch189 (g : Gegenstand97) (a : Anspruch189) : Ausgang :=
  beide5b (anspruchNach189 .wortlaut g a) (anspruchNach189 .rechtsprechung g a)

/-! ## Antrag auf einstweilige Verwaltung (§ 190) -/

/-- Wer den Antrag auf einstweilige Verwaltung stellt (§ 190 Abs 1). -/
inductive Antragsteller190 where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Ein auf der Liegenschaft pfandrechtlich sichergestellter Gläubiger. -/
  | pfandglaeubiger
  /-- Der Ersteher; das Feld sagt, ob er mit dem Erlag des Meistbots säumig ist (Tatsache; die Frist für den Erlag setzt § 201 Abs 1: zwei Monate ab Rechtskraft der Zuschlagserteilung, gerechnet in `Lasten200.rechtzeitig201`). -/
  | ersteher (saeumig : Bool)
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Der Stand des Zuschlags (§ 190, § 183 Abs 1 Satz 4). Gemeinsamer Typ für §§ 182 bis 192. -/
inductive Zuschlag190 where
  /-- Der Zuschlag ist (noch) nicht erteilt. -/
  | nichtErteilt
  /-- Der Zuschlag ist erteilt. -/
  | erteilt
  /-- Der Zuschlag ist unter Vorbehalt erteilt und auf Grund landesgesetzlicher Grundverkehrsgesetze noch nicht rechtswirksam (§ 183 Abs 1 Satz 4, § 190 Abs 2). -/
  | vorbehalten
  deriving DecidableEq, Repr

/-- **§ 190 (je Sicht):** Kann die Person beim Exekutionsgericht die Anordnung einer einstweiligen Verwaltung beantragen? ‚Ab Zuschlagserteilung, jedoch nur solange die … Liegenschaft dem Ersteher noch nicht übergeben wurde‘: nach der Übergabe (Tatsache) `ausgeschlossen` (‚nur solange‘); vor dem Zuschlag sagt Abs 1 nichts (kein ‚erst‘). Ab dem Zuschlag (Abs 2: auch der unter Vorbehalt erteilte, noch nicht rechtswirksame) der betreibende Gläubiger, jeder pfandrechtlich sichergestellte Gläubiger und der Ersteher, ‚wenn er mit dem Erlag des Meistbotes nicht säumig ist‘: Befugnis (`besteht`); andere nennt Abs 1 nicht (kein ‚nur‘). Den säumigen Ersteher nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** steht die Säumnis der Bewilligung entgegen (OGH RS0123598, zum früheren § 158: `ausgeschlossen`). § 190 nennt die ‚Liegenschaft‘: beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Eine Übergabe an den Ersteher vor dem Zuschlag ist unmöglich: `none`.
    * @key p190/abs1
    * @key p190/abs2 -/
def antragNach190 (s : Sicht5b) (g : Gegenstand97) (z : Zuschlag190) (uebergeben : Bool) (a : Antragsteller190) : Option Ausgang :=
  if z = .nichtErteilt && uebergeben then none
  else some (liegenschaft238 g (
    if uebergeben then .ausgeschlossen
    else if z = .nichtErteilt then .nichtGeregelt
    else match a with
      | .betreibenderGlaeubiger => .besteht
      | .pfandglaeubiger => .besteht
      | .ersteher false => .besteht
      | .ersteher true => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt
      | .sonstiger => .nichtGeregelt))

/-- **§ 190 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p190/abs1 -/
def antrag190 (g : Gegenstand97) (z : Zuschlag190) (uebergeben : Bool) (a : Antragsteller190) : Option Ausgang :=
  match antragNach190 .wortlaut g z uebergeben a, antragNach190 .rechtsprechung g z uebergeben a with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-! ## Ersteher als Verwalter (§ 191 Satz 1 und Z 1) -/

/-- Wie sich § 191 Z 1 zu den Anforderungen an den Zwangsverwalter (§§ 80, 80a, 80b, 106 über § 191 Satz 1) verhält (Lesart, keine Voreinstellung). -/
inductive Lesart191 where
  /-- Z 1 ist eine ‚Abweichung‘ und verdrängt für den Ersteher die Anforderungen an den Zwangsverwalter; es zählen nur die Bedenken. -/
  | abweichungVerdraengt
  /-- Die Anforderungen gelten über Satz 1 sinngemäß daneben. -/
  | anforderungenDaneben
  deriving DecidableEq, Repr

/-- **§ 191 Satz 1 und Z 1 (je Lesart):** Kann der Ersteher zum Verwalter ernannt werden? ‚Sofern nicht im einzelnen Falle mit Rücksicht auf die Person des Erstehers oder aus anderen wichtigen Gründen dagegen Bedenken obwalten‘ (je eine Wertung, Kleene-‚oder‘): Befugnis (`besteht`); mit Bedenken sagt Z 1 nichts (‚kann‘, kein ‚nur‘). Nach `Lesart191` gelten daneben die Anforderungen an den Zwangsverwalter (`Zwangsverwalter106.bestellbar106` mit der Person nach `Verwalter79.Person80`, dem Unternehmen und der Eignung; die Wertung, ob für den Zwangsverwalter anderes angeordnet ist, wie dort): fehlt eine, `ausgeschlossen`, ist eine offen, `offen`.
    * @key p191/t1/satz1
    * @key p191/z1 -/
def ernennungNach191 (l : Lesart191) (bedenkenPerson bedenkenAndere andersAngeordnet : Wertung) (p : Person80) (u : Unternehmen106)
    (e : Eignung106) : Ausgang :=
  let z1 := folgeWenn (Wertung.nicht (Wertung.oder bedenkenPerson bedenkenAndere))
  match l with
  | .abweichungVerdraengt => z1
  | .anforderungenDaneben =>
    match Zwangsverwalter106.bestellbar106 andersAngeordnet p u e with
    | .ausgeschlossen => .ausgeschlossen
    | .offen => if z1 = .nichtGeregelt then .nichtGeregelt else .offen
    | _ => z1

/-- **§ 191 Z 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p191/z1 -/
def ernennung191 (bedenkenPerson bedenkenAndere andersAngeordnet : Wertung) (p : Person80) (u : Unternehmen106) (e : Eignung106) : Ausgang :=
  beide5b (ernennungNach191 .abweichungVerdraengt bedenkenPerson bedenkenAndere andersAngeordnet p u e)
    (ernennungNach191 .anforderungenDaneben bedenkenPerson bedenkenAndere andersAngeordnet p u e)

/-! ## Einflussnahme auf die Verwaltung (§ 191 Z 2) -/

/-- Wer an der Verwaltung beteiligt sein könnte (§ 191 Z 2). -/
inductive Beteiligter191 where
  /-- Der betreibende Gläubiger des Versteigerungsverfahrens. -/
  | betreibenderGlaeubiger
  /-- Der Gläubiger, der die Verwaltung nach der Versteigerung beantragt hat. -/
  | antragsteller
  /-- Der Ersteher; die Felder sagen, ob er selbst Verwalter ist und ob er mit dem Erlag des Meistbots säumig ist (Tatsachen). -/
  | ersteher (verwalter saeumig : Bool)
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 191 Satz 1 und Z 2 (Verweisfunktion):** Was eine Vorschrift über die Zwangsverwaltung dem betreibenden Gläubiger an Einflussnahme gibt (eingegeben als ihr Ausgang für ihn), gilt für den Beteiligten: für den betreibenden Gläubiger über Satz 1 (sinngemäß), ‚in gleichem Maß‘ für den Gläubiger, der die Verwaltung beantragt hat, und für den Ersteher, ‚wenn er nicht selbst Verwalter ist‘ und ‚so lange er mit dem Erlag des Meistbots nicht säumig ist‘; sonst sagt Z 2 nichts (‚so lange‘ ohne ‚nur‘).
    * @key p191/t1/satz1
    * @key p191/z2 -/
def einfluss191 (b : Beteiligter191) (fuerBetreibenden : Ausgang) : Ausgang :=
  match b with
  | .betreibenderGlaeubiger => fuerBetreibenden
  | .antragsteller => fuerBetreibenden
  | .ersteher verwalter saeumig => if verwalter || saeumig then .nichtGeregelt else fuerBetreibenden
  | .sonstiger => .nichtGeregelt

/-- **§ 191 Z 2 mit § 112 Abs 2:** Ist der Beteiligte vor der Zustimmung des Gerichts zu einer Verfügung einzuvernehmen? Was § 112 Abs 2 dem betreibenden Gläubiger gibt (`Zwangsverwalter106.einvernehmung112`: Verfügung bedarf der Zustimmung und Einvernahme rechtzeitig möglich, je eine Wertung), über `einfluss191`.
    * @key p191/z2 -/
def einvernehmung191 (b : Beteiligter191) (beduerftig rechtzeitig : Wertung) : Ausgang :=
  einfluss191 b (Zwangsverwalter106.einvernehmung112 .betreibenderGlaeubiger beduerftig .nein rechtzeitig)

/-- **§ 191 Z 2 mit § 80c Abs 1 Satz 1:** Kann der Beteiligte die Enthebung des Verwalters beantragen? Was § 80c Abs 1 dem betreibenden Gläubiger gibt (`Verwalter79.antrag80c`: innerhalb von 14 Tagen nach der Zustellung des Beschlusses über die Bestellung, mit Kalender, Tag der Zustellung und Tag der Einbringung), über `einfluss191`.
    * @key p191/z2 -/
def enthebungsantrag191 (k : Fristkalender) (b : Beteiligter191) (zustellung einbringung : KalenderTag) : Ausgang :=
  einfluss191 b (Verwalter79.antrag80c k .betreibenderGlaeubiger zustellung einbringung)

/-! ## Ende der Verwaltung (§ 191 Z 3) -/

/-- Ein Ereignis, mit dem die einstweilige Verwaltung enden könnte (§ 191 Z 3, OGH RS0002895). -/
inductive Ereignis191 where
  /-- Die Einstellung des Versteigerungsverfahrens; das Feld sagt, ob sie rechtskräftig ist. -/
  | einstellung (rechtskraeftig : Bool)
  /-- Die Übergabe der Liegenschaft an den Ersteher (§ 207 Abs 2). -/
  | uebergabe
  /-- Die Erfüllung der Versteigerungsbedingungen durch den Ersteher, ohne Übergabe (OGH RS0002895). -/
  | erfuellung
  deriving DecidableEq, Repr

/-- **§ 191 Z 3 erster Halbsatz (je Sicht):** Endet die Verwaltung mit dem Ereignis? ‚mit rechtskräftiger Einstellung des Versteigerungsverfahrens oder mit Übergabe der Liegenschaft an den Ersteher‘: `besteht`; eine nicht rechtskräftige Einstellung nennt Z 3 nicht. Die Erfüllung der Versteigerungsbedingungen ohne Übergabe nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** geht die Verwaltung, wenn der Ersteher Verwalter ist (Tatsache), mit der Erfüllung ‚ohne Übergabeakt … von selbst in die Verwaltung kraft Eigentumsrechtes über und ist damit beendet‘ (OGH RS0002895, zum früheren § 158).
    * @key p191/z3 -/
def endetNach191 (s : Sicht5b) (ersteherVerwalter : Bool) : Ereignis191 → Ausgang
  | .einstellung rechtskraeftig => if rechtskraeftig then .besteht else .nichtGeregelt
  | .uebergabe => .besteht
  | .erfuellung => if s = .rechtsprechung && ersteherVerwalter then .besteht else .nichtGeregelt

/-- **§ 191 Z 3 erster Halbsatz (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p191/z3 -/
def endet191 (ersteherVerwalter : Bool) (e : Ereignis191) : Ausgang :=
  beide5b (endetNach191 .wortlaut ersteherVerwalter e) (endetNach191 .rechtsprechung ersteherVerwalter e)

/-- **§ 191 Z 3 zweiter Halbsatz mit § 130 Abs 2 Satz 2:** Hat das Exekutionsgericht den Verwalter anzuweisen (`Bestellung99.Anweisung130`)? ‚in diesen Fällen die nach § 130 erforderlichen Aufträge zu erlassen‘: wie nach der Einstellung der Zwangsverwaltung (`Einstellung128.einstellungsfolge130`: Übergabe und Schlussrechnung stets, die Verständigung der nach § 110 Aufgeforderten, wenn es solche gibt), bei der rechtskräftigen Einstellung und bei der Übergabe an den Ersteher, ‚außer der Ersteher wurde im zweiten Fall zum Verwalter bestellt‘ (dann ‚nicht geregelt‘: die Ausnahme hebt die Pflicht auf, ein Verbot nennt sie nicht). Die Übergabe ‚an den Verpflichteten‘ des § 130 Abs 2 ist im zweiten Fall sinngemäß die an den Ersteher. Bei anderen Ereignissen sagt Z 3 nichts.
    * @key p191/z3 -/
def auftrag191 (e : Ereignis191) (ersteherVerwalter aufgefordert110 : Bool) (a : Anweisung130) : Ausgang :=
  let nach130 := Einstellung128.einstellungsfolge130 true .liegenschaft .nein false false aufgefordert110 0 (.anweisung a)
  match e with
  | .einstellung true => nach130
  | .uebergabe => if ersteherVerwalter then .nichtGeregelt else nach130
  | _ => .nichtGeregelt

/-! ## Erträgnisse (§ 191 Z 4) -/

/-- Wodurch der Zuschlag seine Wirkung verliert (§ 191 Z 4, § 192 Satz 1). -/
inductive Wegfall192 where
  /-- Der Zuschlag wird rechtskräftig aufgehoben. -/
  | aufhebung
  /-- Er verliert seine Wirksamkeit infolge der Anordnung der Wiederversteigerung. -/
  | wiederversteigerung
  /-- Er verliert seine Wirksamkeit infolge der gerichtlichen Annahme eines Überbots. -/
  | ueberbot
  deriving DecidableEq, Repr

/-- **§ 191 Satz 1 und Z 4 erster Halbsatz mit § 120:** Ist die Auslage aus den Erträgnissen der einstweiligen Verwaltung zu berichtigen? ‚nur die Kosten der Verwaltung und die in § 120 Abs. 2 Z 1 bis 3 bezeichneten Auslagen, soweit sie während der Verwaltung fällig werden‘: Fällig vor dem Beginn (Tag der Anordnung) oder nach dem Ende der Verwaltung (keines: sie läuft): `ausgeschlossen` (‚nur‘). Während der Verwaltung: die Kosten der Verwaltung, Steuern und Abgaben (Z 1), Versicherungen (Z 2) und Lohn (Z 3) so, wie § 120 sie bezeichnet (`Ertraege113.unmittelbar120` mit der Verwaltung als Zeitraum, beide Sichten dort): `besteht` und `offen` wie dort, eine von § 120 Abs 2 Z 1 bis 3 nicht bezeichnete Auslage `ausgeschlossen`; alle anderen Auslagen (Erhaltung, Z 5, sonstige) `ausgeschlossen`. Ein Ende vor dem Beginn: `none`.
    * @key p191/t1/satz1
    * @key p191/z4 -/
def berichtigung191 (beginn : KalenderTag) (ende : Option KalenderTag) (p : Posten120) : Option Ausgang :=
  let ein : Einleitung97 := { gegenstand := .liegenschaft, bewilligung := beginn, zustellungVerpflichteter := none, anmerkung := none }
  match Ertraege113.unmittelbar120 ein ende p with
  | none => none
  | some r =>
    let nachEnde : Bool := match ende with
      | some x => decide (x.val.toTag < p.faellig.val.toTag)
      | none => false
    if p.faellig.val.toTag < beginn.val.toTag || nachEnde then some .ausgeschlossen
    else match p.auslage with
      | .kosten | .abgabe _ | .versicherung _ | .lohn _ =>
        some (match r with
          | .besteht => .besteht
          | .offen => .offen
          | _ => .ausgeschlossen)
      | _ => some .ausgeschlossen

/-- Wer die gerichtlich erlegten Erträgnisse erhält (§ 191 Z 4 zweiter und dritter Halbsatz). -/
inductive Empfaenger191 where
  /-- Der Ersteher (Ausfolgung). -/
  | ersteher
  /-- Die Verteilungsmasse. -/
  | verteilungsmasse
  deriving DecidableEq, Repr

/-- **§ 191 Z 4 zweiter und dritter Halbsatz:** Erhält der Empfänger die erübrigenden, gerichtlich erlegten Erträgnisse? Sie ‚werden dem Ersteher erst nach dem Erlag des gesamten Meistbots ausgefolgt‘ (Tag des vollständigen Erlags; noch nicht: `none`): vorher `ausgeschlossen`, danach `besteht`. ‚wenn der Zuschlag früher rechtskräftig aufgehoben wird oder … seine Wirksamkeit verliert‘ (`Wegfall192` mit Tag; noch nicht: `none`), ‚fallen die gerichtlich erlegten Erträgnisse in die Verteilungsmasse‘: Wegfall vor dem Erlag `besteht` für die Masse und `ausgeschlossen` für den Ersteher; Wegfall nach dem Erlag sagt der Halbsatz nichts (‚früher‘). Am selben Tag ist die Reihenfolge offen: `offen`.
    * @key p191/z4 -/
def verwendung191 (vollErlegt : Option KalenderTag) (wegfall : Option (Wegfall192 × KalenderTag)) : Empfaenger191 → Ausgang
  | .ersteher =>
    match vollErlegt, wegfall with
    | none, _ => .ausgeschlossen
    | some _, none => .besteht
    | some e, some (_, t) =>
      if t.val.toTag < e.val.toTag then .ausgeschlossen
      else if e.val.toTag < t.val.toTag then .besteht else .offen
  | .verteilungsmasse =>
    match vollErlegt, wegfall with
    | _, none => .nichtGeregelt
    | none, some _ => .besteht
    | some e, some (_, t) =>
      if t.val.toTag < e.val.toTag then .besteht
      else if e.val.toTag < t.val.toTag then .nichtGeregelt else .offen

/-! ## Anderer Verwalter (§ 191 Z 5) -/

/-- **§ 191 Z 5:** Kann anstelle des Erstehers ein anderer Verwalter ernannt werden? Ist der Ersteher Verwalter (Tatsache) und wird er ‚mit dem Erlag des Meistbots säumig‘ (Tatsache) oder erscheint die Abnahme ‚aus anderen erheblichen Gründen notwendig oder zweckmäßig‘ (Wertung), Kleene-‚oder‘: Befugnis (`besteht`), ‚von Amts wegen oder auf Antrag‘ (der Antrag ist unerheblich). Sonst sagt Z 5 nichts.
    * @key p191/z5 -/
def andererVerwalter191 (ersteherVerwalter saeumig : Bool) (andereGruende : Wertung) : Ausgang :=
  if !ersteherVerwalter then .nichtGeregelt
  else folgeWenn (Wertung.oder (Wertung.ofBool saeumig) andereGruende)

/-! ## Aufhebung oder Unwirksamkeit des Zuschlags (§ 192) -/

/-- **§ 192 Satz 1:** Hat die nach § 190 angeordnete Verwaltung fortzudauern? Wird der Zuschlag rechtskräftig aufgehoben oder verliert er seine Wirksamkeit (`Wegfall192`; noch nicht: `none`), ‚bis zur Übergabe der Liegenschaft an den neuen Ersteher‘ (Tatsache): `besteht`; nach der Übergabe und ohne Wegfall sagt Satz 1 nichts.
    * @key p192/t1/satz1 -/
def fortdauer192 (wegfall : Option Wegfall192) (uebergabeAnNeuen : Bool) : Ausgang :=
  match wegfall with
  | some _ => if uebergabeAnNeuen then .nichtGeregelt else .besteht
  | none => .nichtGeregelt

/-- **§ 192 Satz 2 und 3:** Ist dem früheren Ersteher (Meistbietenden) die Verwaltung abzunehmen? Nur wenn er Verwalter ist (Tatsache; sonst ‚nicht geregelt‘). Satz 3: Ist ‚auf Grund landesgesetzlicher Grundverkehrsgesetze die erneute Versteigerung bewilligt‘ (Tatsache), ‚erst dann …, wenn im neuerlichen Versteigerungstermin einem anderen Bieter der Zuschlag erteilt worden ist‘ (Zuschlag im neuen Termin: an einen anderen `some true`, an ihn selbst `some false`, noch keiner `none`): dann `besteht`, vorher und beim Zuschlag an ihn selbst `ausgeschlossen`. Satz 3 geht als besondere Regel Satz 2 vor. Sonst Satz 2: Ist der Zuschlag weggefallen (`Wegfall192`), `besteht`; ohne Wegfall sagt § 192 nichts.
    * @key p192/t1/satz2
    * @key p192/t1/satz3 -/
def abnahme192 (frueherErsteherVerwalter grundverkehr : Bool) (zuschlagNeu : Option Bool) (wegfall : Option Wegfall192) : Ausgang :=
  if !frueherErsteherVerwalter then .nichtGeregelt
  else if grundverkehr then
    match zuschlagNeu with
    | some true => .besteht
    | _ => .ausgeschlossen
  else match wegfall with
    | some _ => .besteht
    | none => .nichtGeregelt

/-- **§ 192 Satz 4 mit § 191 Z 1:** Kann der neue Ersteher an Stelle des früheren Verwalters zum Verwalter ernannt werden? ‚auf seinen Antrag‘ (Tatsache) ‚unter den in § 191 Z 1 angegebenen Voraussetzungen‘ (`ernennung191`, beide Lesarten); ohne Antrag sagt Satz 4 nichts.
    * @key p192/t1/satz4 -/
def neuerErsteher192 (antrag : Bool) (bedenkenPerson bedenkenAndere andersAngeordnet : Wertung) (p : Person80) (u : Unternehmen106)
    (e : Eignung106) : Ausgang :=
  if antrag then ernennung191 bedenkenPerson bedenkenAndere andersAngeordnet p u e else .nichtGeregelt

/-! ## Sätze -/

/-- Vadium im Beispiel: Schätzwert 200 000 Euro, Vadium 20 000 Euro; der Meistbietende hat eine Sparurkunde über den Betrag erlegt (Cent), erlassen ist der Betrag in Cent. -/
def vadium188 (erlassen erlegt : Nat) : Vadium180 :=
  { bieter := .sonstiger, schaetzwert := 20000000, erlassen := erlassen,
    erlegt := if erlegt = 0 then none else some (.sparurkunde .einfach erlegt) }

/-- **§ 188 Abs 1:** Nach rechtskräftiger Versagung: das erlegte Vadium zurückzugeben; ohne Erlass ist kein Verbot aufzuheben. Bei einem Erlass von 10 000 Euro und einer Sparurkunde über den Rest beides; bei ganzem Erlass nichts zurückzugeben, das Verbot aufzuheben und die Anmerkung zu löschen, beim Anteil `offen` (§ 238). Vor der Rechtskraft sagt Abs 1 nichts; mehr erlassen als das Vadium `none`. -/
theorem sicherheit188_beispiele :
    sicherheit188 true .liegenschaft (vadium188 0 2000000) .rueckgabe = some .besteht ∧
    sicherheit188 true .liegenschaft (vadium188 0 2000000) .aufhebungVerbot = some .nichtGeregelt ∧
    sicherheit188 true .liegenschaft (vadium188 1000000 1000000) .rueckgabe = some .besteht ∧
    sicherheit188 true .liegenschaft (vadium188 1000000 1000000) .aufhebungVerbot = some .besteht ∧
    sicherheit188 true .liegenschaft (vadium188 2000000 0) .rueckgabe = some .nichtGeregelt ∧
    sicherheit188 true .liegenschaft (vadium188 2000000 0) .loeschungAnmerkung = some .besteht ∧
    sicherheit188 true (.anteil true) (vadium188 2000000 0) .loeschungAnmerkung = some .offen ∧
    sicherheit188 false .liegenschaft (vadium188 1000000 1000000) .rueckgabe = some .nichtGeregelt ∧
    sicherheit188 false .liegenschaft (vadium188 1000000 1000000) .aufhebungVerbot = some .nichtGeregelt ∧
    sicherheit188 true .liegenschaft (vadium188 2000001 0) .rueckgabe = none := by decide

/-- **§ 188 Abs 1 nach § 180 Abs 2 (für alle Eingaben):** Mit der rechtskräftigen Versagung endet die Verwahrung des erlegten Vadiums nach § 180 Abs 2 (`Termin177.verwahrung180`), und es ist zurückzugeben (außer bei einer unmöglichen Eingabe). -/
theorem sicherheit188_nach_verwahrung180 (g : Gegenstand97) (v : Vadium180) (hm : Termin177.erlagGenuegt180 v ≠ none)
    (he : v.erlegt.isSome = true) :
    Termin177.verwahrung180 true false true = some .nichtGeregelt ∧ sicherheit188 true g v .rueckgabe = some .besteht := by
  refine ⟨by decide, ?_⟩
  cases h : Termin177.erlagGenuegt180 v with
  | none => exact absurd h hm
  | some _ => simp [sicherheit188, h, he]

/-- **§ 188 Abs 1 mit § 180 Abs 3 (für alle Eingaben):** Nach rechtskräftiger Versagung sind das Verbot aufzuheben und die Anmerkung zu löschen genau dann, wenn § 180 Abs 3 Satz 1 das Verbot anordnet (`Termin177.verbot180`; außer bei einer unmöglichen Eingabe). -/
theorem sicherheit188_wie_verbot180 (g : Gegenstand97) (v : Vadium180) (hm : Termin177.erlagGenuegt180 v ≠ none) :
    sicherheit188 true g v .aufhebungVerbot = some (Termin177.verbot180 g v.erlassen) ∧
    sicherheit188 true g v .loeschungAnmerkung = some (Termin177.verbot180 g v.erlassen) := by
  cases h : Termin177.erlagGenuegt180 v with
  | none => exact absurd h hm
  | some _ => simp [sicherheit188, h]

/-- **§ 188 Abs 2 und 3:** Rechtskräftig versagt: erneuerbar, neuer Termin; nicht erneuerbar, Einstellung; offen, beides `offen`. Vor der Rechtskraft sagen beide nichts. -/
theorem folge188_beispiele :
    folge188 true false .ja .neuerTermin = .besteht ∧ folge188 true false .ja .einstellung = .nichtGeregelt ∧
    folge188 true false .nein .neuerTermin = .nichtGeregelt ∧ folge188 true false .nein .einstellung = .besteht ∧
    folge188 true false .offen .neuerTermin = .offen ∧ folge188 true false .offen .einstellung = .offen ∧
    folge188 false false .ja .neuerTermin = .nichtGeregelt ∧ folge188 false false .nein .einstellung = .nichtGeregelt ∧
    folge188 true false .ja .zuschlagAnNaechsten = .nichtGeregelt := by decide

/-- **Spannung (OGH RS0003143):** Zuschlag im Wiederversteigerungsverfahren aufgehoben: den sofortigen Zuschlag an den nächsthöheren Bieter nennt der Wortlaut nicht, nach der Rechtsprechung ist er ausgeschlossen (beide zusammen `offen`); in einer anderen Versteigerung sagen beide nichts. -/
theorem folge188_wortlaut_und_rechtsprechung :
    folgeNach188 .wortlaut true true .ja .zuschlagAnNaechsten = .nichtGeregelt ∧
    folgeNach188 .rechtsprechung true true .ja .zuschlagAnNaechsten = .ausgeschlossen ∧
    folge188 true true .ja .zuschlagAnNaechsten = .offen ∧
    folge188 true false .ja .zuschlagAnNaechsten = .nichtGeregelt := by decide

/-- **§ 188 Abs 2 und 3 (für alle Eingaben):** Neuer Termin und Einstellung bestehen nie zugleich. -/
theorem folge188_nie_beide (s : Sicht5b) (r w : Bool) (e : Wertung) :
    ¬ (folgeNach188 s r w e .neuerTermin = .besteht ∧ folgeNach188 s r w e .einstellung = .besteht) := by
  cases r <;> cases e <;> simp [folgeNach188, folgeWenn, Wertung.nicht]

/-- **§ 188 Abs 3 mit § 150:** Nicht erneuerbar, übrige betreibende Gläubiger: nach der bestimmenden Lesart fortzusetzen (§ 188 steht in der Klammer), nach der verweisenden nur, wenn der Grund nicht gegen alle wirkt; beide zusammen `offen`, wirkt er nicht gegen alle, fortzusetzen. Erneuerbar oder ohne übrige Gläubiger: ‚nicht geregelt‘; Erneuerbarkeit offen: `offen`. -/
theorem fortsetzung188_beispiele :
    fortsetzungNach188 .klammerBestimmt .wortlaut true .nein .ja true = .besteht ∧
    fortsetzungNach188 .klammerVerweist .wortlaut true .nein .ja true = .nichtGeregelt ∧
    fortsetzung188 true .nein .ja true = .offen ∧
    fortsetzung188 true .nein .nein true = .besteht ∧
    fortsetzung188 true .ja .nein true = .nichtGeregelt ∧
    fortsetzung188 true .nein .nein false = .nichtGeregelt ∧
    fortsetzung188 true .offen .nein true = .offen ∧
    fortsetzung188 false .nein .nein true = .nichtGeregelt := by decide

/-- Termin im Beispiel: Dienstag, 6. 5. 2025, in einer am 2. 4. 2025 bewilligten Zwangsversteigerung (Zustellung an den Verpflichteten am 9. 4. 2025). -/
def termin188 : Termin177 :=
  { einleitung := { Versteigerung133.musterEinleitung133 with bewilligung := kt 2025 4 2, zustellungVerpflichteter := some (kt 2025 4 9) },
    tag := kt 2025 5 6 }

/-- **§ 188 Abs 4 Satz 1, Fristende auf einem Feiertag:** Termin am Dienstag, 6. 5. 2025, geringstes Gebot 100 000 Euro, Meistbot 99 999,99 Euro. Zwei Jahre enden am Donnerstag, 6. 5. 2027 (Christi Himmelfahrt), verschoben auf Freitag, 7. 5. Antrag am Tag des Termins, am 6. und am 7. 5. 2027: anzuberaumen; am 8. 5. sagt Satz 1 nichts mehr. -/
theorem weitererTermin188_feiertag :
    fristEnde188 kalender2026 (kt 2025 5 6) = .am (kt 2027 5 7).val.toTag ∧
    weitererTermin188 kalender2026 termin188 [9000000, 9999999] 10000000 (kt 2025 5 6) = some .besteht ∧
    weitererTermin188 kalender2026 termin188 [9000000, 9999999] 10000000 (kt 2027 5 6) = some .besteht ∧
    weitererTermin188 kalender2026 termin188 [9000000, 9999999] 10000000 (kt 2027 5 7) = some .besteht ∧
    weitererTermin188 kalender2026 termin188 [9000000, 9999999] 10000000 (kt 2027 5 8) = some .nichtGeregelt := by
  decide +kernel

/-- **§ 188 Abs 4 Satz 1, Ende am Karfreitag:** Termin am 3. 4. 2024: zwei Jahre enden rechnerisch am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem fristEnde188_karfreitag :
    fristEnde188 kalender2026 (kt 2024 4 3) = .am (kt 2026 4 7).val.toTag := by
  decide +kernel

/-- **§ 188 Abs 4 Satz 1, Grenze:** Meistbot gleich dem geringsten Gebot: Abs 4 sagt nichts; ohne Gebot: anzuberaumen. Unmöglich (`none`): fallende Gebote, geringstes Gebot null, Antrag vor dem Termin, Termin vor der Bewilligung. -/
theorem weitererTermin188_grenze :
    weitererTermin188 kalender2026 termin188 [9000000, 10000000] 10000000 (kt 2026 6 1) = some .nichtGeregelt ∧
    weitererTermin188 kalender2026 termin188 [] 10000000 (kt 2026 6 1) = some .besteht ∧
    weitererTermin188 kalender2026 termin188 [9999999, 9000000] 10000000 (kt 2026 6 1) = none ∧
    weitererTermin188 kalender2026 termin188 [] 0 (kt 2026 6 1) = none ∧
    weitererTermin188 kalender2026 termin188 [] 10000000 (kt 2025 5 5) = none ∧
    weitererTermin188 kalender2026 { termin188 with tag := kt 2025 4 1 } [] 10000000 (kt 2026 6 1) = none := by
  decide +kernel

/-- **§ 188 Abs 4 Satz 1 (für alle Kalender und Termine ab dem Jahr 2000):** Ein Antrag am Tag des Termins ist rechtzeitig: Wird weniger geboten, ist der weitere Termin anzuberaumen. -/
theorem weitererTermin188_am_tag (k : Fristkalender) (t : Termin177) (gebote : List Nat) (gg : Nat) (h2000 : 2000 ≤ t.tag.val.jahr)
    (hm : t.moeglich = true) (hs : steigend177 gebote = true) (hg : gg ≠ 0) (hw : ∀ m, meistbot177 gebote = some m → m < gg) :
    weitererTermin188 k t gebote gg t.tag = some .besteht := by
  have hle : t.tag.val.toTag ≤ (Datum.plusJahre t.tag.val 2).toTag := by
    have := Datum.plusMonate_mono_monate t.tag.val 0 24 t.tag.property h2000 (by decide)
    rwa [Datum.plusMonate_null t.tag.val t.tag.property] at this
  have h : (fristEnde188 k t.tag).rechtzeitig t.tag.val.toTag = .ja :=
    AustrianLawLean.Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans hle (AustrianLawLean.Grundlagen.Fristende.ende_frueh_nie_frueher .zpo126 k _))
  have hweniger : (match meistbot177 gebote with
      | some h => decide (h < gg)
      | none => true) = true := by
    cases hmb : meistbot177 gebote with
    | none => rfl
    | some m => simpa using hw m hmb
  simp only [weitererTermin188, hm, hs, hg, Nat.lt_irrefl, hweniger, h]
  simp [folgeWenn]

/-- **§ 188 Abs 4 Satz 2 (Umfang des Verweises, für alle Ausgänge):** Ohne gebotene Abweichung gilt die Vorschrift für die erste Versteigerung unverändert; mit Abweichung sagt Satz 2 nichts; offen `offen`, außer die Vorschrift sagt ohnehin nichts. -/
theorem entsprechend188_umfang (a : Ausgang) :
    entsprechend188 .nein a = a ∧ entsprechend188 .ja a = .nichtGeregelt ∧
    (a ≠ .nichtGeregelt → entsprechend188 .offen a = .offen) := by
  refine ⟨rfl, rfl, fun h => ?_⟩
  simp [entsprechend188, h]

/-- **§ 188 Abs 4 Satz 3, Grenze:** Schätzwert 100 000 Euro. Erstes geringstes Gebot 50 000,01 Euro: Herabsetzung beantragbar; genau der halbe Schätzwert (50 000 Euro, nach § 85 Abs 2 erreicht ein solches Gebot das geringste Gebot, `Versteigerung84a.geringstesHoechstens85`): nicht ‚höher‘, Satz 3 sagt nichts; nicht gleichzeitig beantragt: nichts; Schätzwert null `none`. -/
theorem herabsetzung188_grenze :
    herabsetzung188 5000001 10000000 true = some .besteht ∧
    herabsetzung188 5000000 10000000 true = some .nichtGeregelt ∧
    Versteigerung84a.geringstesHoechstens85 .sonstige 10000000 5000000 = true ∧
    herabsetzung188 5000001 10000000 false = some .nichtGeregelt ∧
    herabsetzung188 5000001 0 true = none ∧ herabsetzung188 0 10000000 true = none := by decide

/-- **§ 188 Abs 4 Satz 3 (für alle Beträge):** Die Herabsetzung ist genau dann beantragbar, wenn sie gleichzeitig beantragt wird und das erste geringste Gebot über dem halben Schätzwert liegt (beide über null). -/
theorem herabsetzung188_gdw (erstes schaetzwert : Nat) (gleichzeitig : Bool) :
    herabsetzung188 erstes schaetzwert gleichzeitig = some .besteht ↔
      gleichzeitig = true ∧ schaetzwert ≠ 0 ∧ erstes ≠ 0 ∧ schaetzwert < 2 * erstes := by
  unfold herabsetzung188
  by_cases h1 : schaetzwert = 0 <;> by_cases h2 : erstes = 0 <;> cases gleichzeitig <;>
    by_cases h3 : schaetzwert < 2 * erstes <;> simp [h1, h2, h3]

/-- **§ 189 Abs 1:** Rechtskräftiger Zuschlag, Titel aufgehoben: die Anfechtung deswegen ausgeschlossen; vor der Rechtskraft oder ohne Aufhebung des Titels sagt Abs 1 nichts. -/
theorem anfechtung189_beispiele :
    anfechtung189 true true = .ausgeschlossen ∧ anfechtung189 false true = .nichtGeregelt ∧
    anfechtung189 true false = .nichtGeregelt := by decide

/-- **Spannung (OGH RS0002904, RS0002805, RS0002902):** Gewährleistung wegen unrichtiger Angaben ausgeschlossen, beim Anteil `offen` (§ 238); aus anderem Grund nichts. Willensmangel, Verkürzung über die Hälfte und Minderung wegen Verschlechterung: nach dem Wortlaut nichts, nach der Rechtsprechung ausgeschlossen (beide zusammen `offen`); Aufhebung wegen Verschlechterung: nach der Rechtsprechung befugt; Schadenersatz aus Verschulden: unberührt. -/
theorem anspruch189_beispiele :
    anspruch189 .liegenschaft (.gewaehrleistung true) = .ausgeschlossen ∧
    anspruch189 (.anteil false) (.gewaehrleistung true) = .offen ∧
    anspruch189 .liegenschaft (.gewaehrleistung false) = .nichtGeregelt ∧
    anspruchNach189 .wortlaut .liegenschaft .willensmangel = .nichtGeregelt ∧
    anspruchNach189 .rechtsprechung .liegenschaft .willensmangel = .ausgeschlossen ∧
    anspruch189 .liegenschaft .willensmangel = .offen ∧
    anspruch189 .liegenschaft .verkuerzung = .offen ∧
    anspruchNach189 .rechtsprechung .liegenschaft .minderung = .ausgeschlossen ∧
    anspruchNach189 .rechtsprechung .liegenschaft .aufhebung = .besteht ∧
    anspruch189 .liegenschaft .aufhebung = .offen ∧
    anspruch189 .liegenschaft .schadenersatz = .nichtGeregelt := by decide

/-- **§ 190:** Nach dem Zuschlag, vor der Übergabe: betreibender Gläubiger, Pfandgläubiger und nicht säumiger Ersteher befugt; auch beim Zuschlag unter Vorbehalt (Abs 2); andere: nichts. Nach der Übergabe ausgeschlossen; vor dem Zuschlag nichts; beim Superädifikat `offen` (§ 238); Übergabe vor dem Zuschlag `none`. -/
theorem antrag190_beispiele :
    antrag190 .liegenschaft .erteilt false .betreibenderGlaeubiger = some .besteht ∧
    antrag190 .liegenschaft .erteilt false .pfandglaeubiger = some .besteht ∧
    antrag190 .liegenschaft .vorbehalten false (.ersteher false) = some .besteht ∧
    antrag190 .liegenschaft .erteilt false .sonstiger = some .nichtGeregelt ∧
    antrag190 .liegenschaft .erteilt true .betreibenderGlaeubiger = some .ausgeschlossen ∧
    antrag190 .liegenschaft .nichtErteilt false .betreibenderGlaeubiger = some .nichtGeregelt ∧
    antrag190 .superaedifikat .erteilt false .pfandglaeubiger = some .offen ∧
    antrag190 .liegenschaft .nichtErteilt true .pfandglaeubiger = none := by decide

/-- **Spannung (OGH RS0123598):** Der mit dem Erlag des Meistbots säumige Ersteher: nach dem Wortlaut nichts, nach der Rechtsprechung ausgeschlossen (beide zusammen `offen`). -/
theorem antrag190_wortlaut_und_rechtsprechung :
    antragNach190 .wortlaut .liegenschaft .erteilt false (.ersteher true) = some .nichtGeregelt ∧
    antragNach190 .rechtsprechung .liegenschaft .erteilt false (.ersteher true) = some .ausgeschlossen ∧
    antrag190 .liegenschaft .erteilt false (.ersteher true) = some .offen := by decide

/-- **§ 190 Abs 2 (für alle Eingaben):** Der unter Vorbehalt erteilte Zuschlag steht dem erteilten gleich. -/
theorem antrag190_vorbehalten_wie_erteilt (s : Sicht5b) (g : Gegenstand97) (u : Bool) (a : Antragsteller190) :
    antragNach190 s g .vorbehalten u a = antragNach190 s g .erteilt u a := by
  simp [antragNach190]

/-- **§ 190 Abs 1 ‚nur solange‘ (für alle Eingaben):** Nach der Übergabe an den Ersteher ist der Antrag für jeden ausgeschlossen (beim Anteil, beim Superädifikat und beim Baurecht über § 238). -/
theorem antrag190_nach_uebergabe (s : Sicht5b) (g : Gegenstand97) (z : Zuschlag190) (a : Antragsteller190) (hz : z ≠ .nichtErteilt) :
    antragNach190 s g z true a = some (liegenschaft238 g .ausgeschlossen) := by
  simp [antragNach190, hz]

/-- **§ 191 Z 1:** Ohne Bedenken und mit Eignung: ernennbar; Bedenken in der Person oder aus anderen Gründen: Z 1 sagt nichts; Bedenken offen: `offen`. Ohne Kenntnisse in der Liegenschaftsverwaltung: nach der verdrängenden Lesart ernennbar, nach der anderen ausgeschlossen (beide zusammen `offen`); sind die Kenntnisse offen, nach der anderen `offen`, mit Bedenken ‚nicht geregelt‘. -/
theorem ernennung191_beispiele :
    ernennung191 .nein .nein .nein Zwangsverwalter106.person106 .keines (Zwangsverwalter106.eignung106 .ja .nein .nein .nein) = .besteht ∧
    ernennung191 .ja .nein .nein Zwangsverwalter106.person106 .keines (Zwangsverwalter106.eignung106 .ja .nein .nein .nein) = .nichtGeregelt ∧
    ernennung191 .nein .ja .nein Zwangsverwalter106.person106 .keines (Zwangsverwalter106.eignung106 .ja .nein .nein .nein) = .nichtGeregelt ∧
    ernennung191 .offen .nein .nein Zwangsverwalter106.person106 .keines (Zwangsverwalter106.eignung106 .ja .nein .nein .nein) = .offen ∧
    ernennungNach191 .abweichungVerdraengt .nein .nein .nein Zwangsverwalter106.person106 .keines
      (Zwangsverwalter106.eignung106 .nein .nein .nein .nein) = .besteht ∧
    ernennungNach191 .anforderungenDaneben .nein .nein .nein Zwangsverwalter106.person106 .keines
      (Zwangsverwalter106.eignung106 .nein .nein .nein .nein) = .ausgeschlossen ∧
    ernennung191 .nein .nein .nein Zwangsverwalter106.person106 .keines (Zwangsverwalter106.eignung106 .nein .nein .nein .nein) = .offen ∧
    ernennungNach191 .anforderungenDaneben .nein .nein .nein Zwangsverwalter106.person106 .keines
      (Zwangsverwalter106.eignung106 .offen .nein .nein .nein) = .offen ∧
    ernennungNach191 .anforderungenDaneben .ja .nein .nein Zwangsverwalter106.person106 .keines
      (Zwangsverwalter106.eignung106 .offen .nein .nein .nein) = .nichtGeregelt := by
  decide

/-- **§ 191 Z 2 (für alle Ausgänge):** Der Gläubiger, der die Verwaltung beantragt hat, und der nicht säumige Ersteher, der nicht Verwalter ist, stehen dem betreibenden Gläubiger gleich; der Ersteher als Verwalter oder säumig und andere: Z 2 sagt nichts. -/
theorem einfluss191_wie_betreibender (a : Ausgang) :
    einfluss191 .antragsteller a = a ∧ einfluss191 (.ersteher false false) a = a ∧
    einfluss191 (.ersteher true false) a = .nichtGeregelt ∧ einfluss191 (.ersteher false true) a = .nichtGeregelt ∧
    einfluss191 .sonstiger a = .nichtGeregelt := by
  simp [einfluss191]

/-- **§ 191 Z 2 mit § 112 Abs 2 und § 80c Abs 1:** Zustimmungsbedürftige Verfügung, Einvernahme rechtzeitig möglich: der Ersteher einzuvernehmen, als Verwalter nicht. Bestellung zugestellt am Dienstag, 24. 11. 2026: vierzehn Tage enden am Feiertag 8. 12., verschoben auf den 9. 12.; der Enthebungsantrag des Antragstellers am 8. und 9. 12. rechtzeitig, am 10. 12. ausgeschlossen; säumiger Ersteher: nichts. -/
theorem einfluss191_beispiele :
    einvernehmung191 (.ersteher false false) .ja .ja = .besteht ∧
    einvernehmung191 (.ersteher true false) .ja .ja = .nichtGeregelt ∧
    einvernehmung191 .antragsteller .ja .offen = .offen ∧
    enthebungsantrag191 kalender2026 .antragsteller (kt 2026 11 24) (kt 2026 12 8) = .besteht ∧
    enthebungsantrag191 kalender2026 .antragsteller (kt 2026 11 24) (kt 2026 12 9) = .besteht ∧
    enthebungsantrag191 kalender2026 .antragsteller (kt 2026 11 24) (kt 2026 12 10) = .ausgeschlossen ∧
    enthebungsantrag191 kalender2026 (.ersteher false true) (kt 2026 11 24) (kt 2026 12 8) = .nichtGeregelt := by
  decide +kernel

/-- **Spannung (OGH RS0002895):** Rechtskräftige Einstellung und Übergabe beenden die Verwaltung, eine nicht rechtskräftige Einstellung nicht nach Z 3. Erfüllung der Versteigerungsbedingungen bei Ersteher als Verwalter: nach dem Wortlaut nichts, nach der Rechtsprechung beendet (beide zusammen `offen`); ist er nicht Verwalter, sagen beide nichts. -/
theorem endet191_beispiele :
    endet191 false (.einstellung true) = .besteht ∧ endet191 false (.einstellung false) = .nichtGeregelt ∧
    endet191 true .uebergabe = .besteht ∧
    endetNach191 .wortlaut true .erfuellung = .nichtGeregelt ∧ endetNach191 .rechtsprechung true .erfuellung = .besteht ∧
    endet191 true .erfuellung = .offen ∧ endet191 false .erfuellung = .nichtGeregelt := by decide

/-- **§ 191 Z 3 mit § 130 Abs 2 Satz 2 (für alle Anweisungen):** Nach der rechtskräftigen Einstellung und nach der Übergabe an einen Ersteher, der nicht Verwalter ist, sind die Aufträge dieselben wie nach der Einstellung der Zwangsverwaltung (`Einstellung128.einstellungsfolge130`); ist der Ersteher Verwalter, sagt Z 3 im zweiten Fall nichts. -/
theorem auftrag191_wie_130 (af : Bool) (a : Anweisung130) :
    auftrag191 (.einstellung true) false af a = Einstellung128.einstellungsfolge130 true .liegenschaft .nein false false af 0 (.anweisung a) ∧
    auftrag191 .uebergabe false af a = auftrag191 (.einstellung true) false af a ∧
    auftrag191 .uebergabe true af a = .nichtGeregelt := by
  simp [auftrag191]

/-- **§ 191 Z 3 mit § 130:** Übergabe und Schlussrechnung stets, Verständigung der nach § 110 Aufgeforderten nur, wenn es solche gibt; nach einer nicht rechtskräftigen Einstellung oder der Erfüllung sagt Z 3 nichts. -/
theorem auftrag191_beispiele :
    auftrag191 (.einstellung true) false false .schlussrechnung = .besteht ∧
    auftrag191 .uebergabe false false .verstaendigungAufgeforderter = .nichtGeregelt ∧
    auftrag191 .uebergabe false true .verstaendigungAufgeforderter = .besteht ∧
    auftrag191 (.einstellung false) false false .uebergabe = .nichtGeregelt ∧
    auftrag191 .erfuellung false false .uebergabe = .nichtGeregelt := by decide

/-- Posten im Beispiel: Auslage, fällig am Tag, Betrag 1 000 Euro. -/
def posten191 (a : Auslage120) (faellig : KalenderTag) : Posten120 :=
  { auslage := a, faellig := faellig, betrag := 100000 }

/-- **§ 191 Z 4 erster Halbsatz:** Verwaltung ab 1. 12. 2026, bis 20. 12. 2026. Kosten der Verwaltung (auch fällig am ersten und am letzten Tag), Versicherung, Lohn für das Wohnhaus und die Grundsteuer, fällig am 10. 12.: zu berichtigen; Versicherung offen: `offen`. Die Grundsteuer, fällig am 30. 11. (vor der Verwaltung) oder am 21. 12. (danach): ausgeschlossen. Notwendige Erhaltung: ausgeschlossen (nach § 120 Abs 2 Z 4 bei der Zwangsverwaltung zu berichtigen). Ende vor dem Beginn `none`. -/
theorem berichtigung191_beispiele :
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 .kosten (kt 2026 12 10)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 (.versicherung .ja) (kt 2026 12 10)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 (.versicherung .offen) (kt 2026 12 10)) = some .offen ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 (.lohn .grundstueckOderWohnhaus) (kt 2026 12 10)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 (.lohn .anderes) (kt 2026 12 10)) = some .ausgeschlossen ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 (.abgabe .steuerLiegenschaft) (kt 2026 12 10)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 (.abgabe .steuerLiegenschaft) (kt 2026 11 30)) = some .ausgeschlossen ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 (.abgabe .steuerLiegenschaft) (kt 2026 12 21)) = some .ausgeschlossen ∧
    berichtigung191 (kt 2026 12 1) none (posten191 (.abgabe .steuerLiegenschaft) (kt 2026 12 21)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 (.erhaltung .ja) (kt 2026 12 10)) = some .ausgeschlossen ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 .kosten (kt 2026 12 1)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 12 20)) (posten191 .kosten (kt 2026 12 20)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) (some (kt 2026 11 30)) (posten191 .kosten (kt 2026 12 10)) = none := by
  decide +kernel

/-- **Abweichung von § 120 (OGH-frei, Wortlaut):** Eine vor der Anordnung fällig gewordene Grundsteuer wäre bei der Zwangsverwaltung nach § 120 Abs 2 Z 1 zu berichtigen (`Ertraege113.unmittelbar120`, Rückstände der letzten drei Jahre), bei der einstweiligen Verwaltung nach § 191 Z 4 nicht (‚soweit sie während der Verwaltung fällig werden‘); ebenso die notwendige Erhaltung (§ 120 Abs 2 Z 4). -/
theorem berichtigung191_enger_als_120 :
    Ertraege113.unmittelbar120 { gegenstand := .liegenschaft, bewilligung := kt 2026 12 1, zustellungVerpflichteter := none, anmerkung := none }
      none (posten191 (.abgabe .steuerLiegenschaft) (kt 2026 6 30)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) none (posten191 (.abgabe .steuerLiegenschaft) (kt 2026 6 30)) = some .ausgeschlossen ∧
    Ertraege113.unmittelbar120 { gegenstand := .liegenschaft, bewilligung := kt 2026 12 1, zustellungVerpflichteter := none, anmerkung := none }
      none (posten191 (.erhaltung .ja) (kt 2026 12 10)) = some .besteht ∧
    berichtigung191 (kt 2026 12 1) none (posten191 (.erhaltung .ja) (kt 2026 12 10)) = some .ausgeschlossen := by
  decide +kernel

/-- **§ 191 Z 4 erster Halbsatz (‚nur‘, für alle Posten):** Was nach § 191 Z 4 zu berichtigen ist, ist auch nach § 120 unmittelbar zu berichtigen (die einstweilige Verwaltung berichtigt nie mehr als die Zwangsverwaltung). -/
theorem berichtigung191_teil_von_120 (beginn : KalenderTag) (ende : Option KalenderTag) (p : Posten120)
    (h : berichtigung191 beginn ende p = some .besteht) :
    Ertraege113.unmittelbar120 { gegenstand := .liegenschaft, bewilligung := beginn, zustellungVerpflichteter := none, anmerkung := none }
      ende p = some .besteht := by
  unfold berichtigung191 at h
  cases hu : Ertraege113.unmittelbar120 { gegenstand := .liegenschaft, bewilligung := beginn, zustellungVerpflichteter := none, anmerkung := none } ende p with
  | none => simp [hu] at h
  | some r =>
    simp only [hu] at h
    cases r with
    | besteht => rfl
    | _ => split at h <;> (try split at h) <;> (try split at h) <;> simp_all

/-- **§ 191 Z 4 zweiter und dritter Halbsatz:** Meistbot ganz erlegt am 10. 12. 2026: dem Ersteher auszufolgen; noch nicht erlegt: nicht. Zuschlag am 9. 12. aufgehoben (vor dem Erlag): in die Verteilungsmasse, dem Ersteher nicht; Überbot am 11. 12. (nach dem Erlag): dem Ersteher, der Halbsatz sagt zur Masse nichts; am selben Tag für beide `offen`. -/
theorem verwendung191_beispiele :
    verwendung191 (some (kt 2026 12 10)) none .ersteher = .besteht ∧
    verwendung191 none none .ersteher = .ausgeschlossen ∧
    verwendung191 (some (kt 2026 12 10)) (some (.aufhebung, kt 2026 12 9)) .verteilungsmasse = .besteht ∧
    verwendung191 (some (kt 2026 12 10)) (some (.aufhebung, kt 2026 12 9)) .ersteher = .ausgeschlossen ∧
    verwendung191 none (some (.wiederversteigerung, kt 2026 12 9)) .verteilungsmasse = .besteht ∧
    verwendung191 (some (kt 2026 12 10)) (some (.ueberbot, kt 2026 12 11)) .ersteher = .besteht ∧
    verwendung191 (some (kt 2026 12 10)) (some (.ueberbot, kt 2026 12 11)) .verteilungsmasse = .nichtGeregelt ∧
    verwendung191 (some (kt 2026 12 10)) (some (.ueberbot, kt 2026 12 10)) .verteilungsmasse = .offen ∧
    verwendung191 (some (kt 2026 12 10)) (some (.ueberbot, kt 2026 12 10)) .ersteher = .offen := by
  decide +kernel

/-- **§ 191 Z 4 (für alle Eingaben):** Die Erträgnisse fallen nie zugleich dem Ersteher und der Verteilungsmasse zu. -/
theorem verwendung191_nie_beide (e : Option KalenderTag) (w : Option (Wegfall192 × KalenderTag)) :
    ¬ (verwendung191 e w .ersteher = .besteht ∧ verwendung191 e w .verteilungsmasse = .besteht) := by
  rcases e with _ | e <;> rcases w with _ | ⟨_, t⟩ <;> simp [verwendung191] <;> split <;> simp_all <;> split <;> simp_all <;> omega

/-- **§ 191 Z 5:** Ersteher als Verwalter, säumig: anderer Verwalter ernennbar; nicht säumig, andere Gründe offen: `offen`; ohne Gründe: nichts; ist der Ersteher nicht Verwalter: nichts. -/
theorem andererVerwalter191_beispiele :
    andererVerwalter191 true true .nein = .besteht ∧ andererVerwalter191 true false .ja = .besteht ∧
    andererVerwalter191 true false .offen = .offen ∧ andererVerwalter191 true false .nein = .nichtGeregelt ∧
    andererVerwalter191 false true .ja = .nichtGeregelt := by decide

/-- **§ 192 Satz 1:** Nach Wegfall des Zuschlags dauert die Verwaltung bis zur Übergabe an den neuen Ersteher fort; danach und ohne Wegfall sagt Satz 1 nichts. -/
theorem fortdauer192_beispiele :
    fortdauer192 (some .ueberbot) false = .besteht ∧ fortdauer192 (some .aufhebung) true = .nichtGeregelt ∧
    fortdauer192 none false = .nichtGeregelt := by decide

/-- **§ 192 Satz 2 und 3:** Früherer Ersteher als Verwalter, Wiederversteigerung angeordnet: abzunehmen. Erneute Versteigerung nach den Grundverkehrsgesetzen: erst, wenn einem anderen Bieter der Zuschlag erteilt ist; vorher und beim Zuschlag an ihn selbst ausgeschlossen. Nicht Verwalter: nichts. -/
theorem abnahme192_beispiele :
    abnahme192 true false none (some .wiederversteigerung) = .besteht ∧
    abnahme192 true false none none = .nichtGeregelt ∧
    abnahme192 true true (some true) (some .wiederversteigerung) = .besteht ∧
    abnahme192 true true none (some .wiederversteigerung) = .ausgeschlossen ∧
    abnahme192 true true (some false) (some .wiederversteigerung) = .ausgeschlossen ∧
    abnahme192 false false none (some .ueberbot) = .nichtGeregelt := by decide

/-- **§ 192 Satz 4 mit § 191 Z 1 (für alle Eingaben):** Auf Antrag des neuen Erstehers gelten die Voraussetzungen des § 191 Z 1 unverändert; ohne Antrag sagt Satz 4 nichts. -/
theorem neuerErsteher192_wie_191 (b1 b2 a : Wertung) (p : Person80) (u : Unternehmen106) (e : Eignung106) :
    neuerErsteher192 true b1 b2 a p u e = ernennung191 b1 b2 a p u e ∧ neuerErsteher192 false b1 b2 a p u e = .nichtGeregelt := by
  simp [neuerErsteher192]

end AustrianLawLean.EO.Verwaltung188
